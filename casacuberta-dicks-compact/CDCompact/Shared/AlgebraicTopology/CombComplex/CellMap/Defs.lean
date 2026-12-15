/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Connectivity

/-!
# Combinatorial 2-complexes: connectivity, π₁, H₂, cell maps, coverings, asphericity

This file has only definitions; lemmas about them are in the other files of
`CombComplex/CellMap/`.

We work with `CDCompact.Comb.CombComplex G`: vertices, oriented edges and
2-cells, each a `G`-set, where every 2-cell is attached along a closed edge walk. Orientations are
`G`-invariant by construction, so the action is admissible.

* `Connected`, `SimplyConnected`, `H2Zero` are in `CDCompact/Shared/AlgebraicTopology/
  CombComplex/Connectivity.lean`. `Contractible` means simply connected and
  acyclic. Fixed point freeness is `¬ K.HasFixedVertex` (no vertex is fixed by all of
  `G`; for an admissible action this is the same as having no fixed cell).
* `CellMap K K'`: a combinatorial map. Vertices go to vertices and edges to edges, preserving
  orientation. A 2-cell either goes to a 2-cell with the same (mapped) attaching walk, or is
  **collapsed** (`none`), in which case its mapped attaching walk freely reduces to the empty
  word. Collapsed cells replace the disc diagrams of the tex.
* `IsEmbedding`, `IsCovering`, `IsUniversalCover`, `Aspherical`. A connected complex is
  aspherical when every universal cover of it has `H₂ = 0`. We quantify over all universal covers
  and their acting groups, so the tower can use the cover that carries the lifted `G`-action.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb

variable {G G' G'' : Type} [Group G] [Group G'] [Group G'']

/-! ### Connectivity, `π₁`, homology -/

/-- `K` is combinatorially contractible: simply connected and acyclic. (By Whitehead's theorem
its realization is contractible; that is bridge material.) -/
def Contractible (K : CombComplex G) : Prop :=
  SimplyConnected K ∧ K.Acyclic

/-- `K` has finitely many cells. -/
def IsFinite (K : CombComplex G) : Prop :=
  Finite K.V ∧ Finite K.E ∧ Finite K.F

/-- The number of cells of `K` (meaningful for finite `K`). -/
noncomputable def cellCount (K : CombComplex G) : ℕ :=
  Nat.card K.V + Nat.card K.E + Nat.card K.F

/-! ### Cell maps -/

/-- A combinatorial map `K → K'`. It does not have to be equivariant, and the groups may differ. -/
structure CellMap (K : CombComplex G) (K' : CombComplex G') where
  /-- Vertex map. -/
  fV : K.V → K'.V
  /-- Edge map (orientation preserving). -/
  fE : K.E → K'.E
  /-- 2-cell map; `none` means that the cell is collapsed into the 1-skeleton. -/
  fF : K.F → Option K'.F
  src_fE : ∀ e, K'.src (fE e) = fV (K.src e)
  tgt_fE : ∀ e, K'.tgt (fE e) = fV (K.tgt e)
  base_fF : ∀ σ τ, fF σ = some τ → K'.base τ = fV (K.base σ)
  walk_fF : ∀ σ τ, fF σ = some τ → K'.walk τ = (K.walk σ).map (mapStep fE)
  /-- A collapsed 2-cell has a freely trivial image of its attaching walk. -/
  collapse : ∀ σ, fF σ = none → FreeGroup.Red ((K.walk σ).map (mapStep fE)) []

namespace CellMap

variable {K : CombComplex G} {K' : CombComplex G'}

/-- `f` commutes with the actions (same group on both sides). -/
structure Equivariant {K₁ K₂ : CombComplex G} (f : CellMap K₁ K₂) : Prop where
  fV : ∀ (g : G) v, f.fV (g • v) = g • f.fV v
  fE : ∀ (g : G) e, f.fE (g • e) = g • f.fE e
  fF : ∀ (g : G) σ, f.fF (g • σ) = (f.fF σ).map (g • ·)

/-- `f` identifies `K` with a subcomplex of `K'`: injective on cells and collapses nothing. -/
structure IsEmbedding (f : CellMap K K') : Prop where
  injV : Function.Injective f.fV
  injE : Function.Injective f.fE
  injF : Function.Injective f.fF
  noCollapse : ∀ σ, f.fF σ ≠ none

/-- `f` is surjective on cells. -/
structure IsSurjective (f : CellMap K K') : Prop where
  surjV : Function.Surjective f.fV
  surjE : Function.Surjective f.fE
  surjF : ∀ τ : K'.F, ∃ σ, f.fF σ = some τ

/-- `p` is a combinatorial covering map. It is surjective on vertices and collapses nothing.
Every edge leaving or entering `p ṽ`, and every 2-cell based at `p ṽ`, has exactly one lift
leaving or entering `ṽ`, respectively based at `ṽ`. -/
structure IsCovering (p : CellMap K K') : Prop where
  surjV : Function.Surjective p.fV
  noCollapse : ∀ σ, p.fF σ ≠ none
  liftSrc : ∀ (v : K.V) (e : K'.E), K'.src e = p.fV v → ∃! e' : K.E, K.src e' = v ∧ p.fE e' = e
  liftTgt : ∀ (v : K.V) (e : K'.E), K'.tgt e = p.fV v → ∃! e' : K.E, K.tgt e' = v ∧ p.fE e' = e
  liftFace : ∀ (v : K.V) (τ : K'.F), K'.base τ = p.fV v →
    ∃! σ : K.F, K.base σ = v ∧ p.fF σ = some τ

/-- `p` is a universal covering: a covering with simply connected total space. -/
def IsUniversalCover (p : CellMap K K') : Prop :=
  IsCovering p ∧ SimplyConnected K

end CellMap

/-! ### Asphericity -/

/-- `K` is **aspherical**: it is connected, and every universal cover of `K` (with any acting
group) has `H₂ = 0`. For 2-complexes this says `π₂ = 0` (Hurewicz on the universal cover). -/
def Aspherical (K : CombComplex G) : Prop :=
  Connected K ∧ ∀ (Γ : Type) [Group Γ] (K' : CombComplex Γ) (p : CellMap K' K),
    p.IsUniversalCover → H2Zero K'

end CDCompact.Comb

namespace CDCompact.Comb.CellMap

open CDCompact.Comb

variable {G G' G'' : Type} [Group G] [Group G'] [Group G'']
  {K : CombComplex G} {K' : CombComplex G'} {K'' : CombComplex G''}

/-- `h = f' ∘ f`, cell by cell. (We do not build composites; stating the relation is enough.) -/
structure IsComp (h : CellMap K K'') (f : CellMap K K') (f' : CellMap K' K'') : Prop where
  fV : ∀ v, h.fV v = f'.fV (f.fV v)
  fE : ∀ e, h.fE e = f'.fE (f.fE e)
  fF : ∀ σ, h.fF σ = (f.fF σ).bind f'.fF

end CDCompact.Comb.CellMap
