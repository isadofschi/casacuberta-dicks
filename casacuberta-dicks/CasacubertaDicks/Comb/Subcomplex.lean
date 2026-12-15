/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs

/-!
# `G`-invariant subcomplexes of a combinatorial `G`-2-complex

`GSub K` is a set of vertices, edges and 2-cells of `K` closed under `src`, `tgt`, `base`,
the edges of attaching walks, and the `G`-action. `GSub.toComb` is the resulting `G`-complex
(subtype cells, no quotient; compare `CDCompact.Comb.CombComplex.fixSub`), and
`GSub.incl : CellMap S.toComb K` is the inclusion. Finite sets give a finite complex.
-/

open CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Comb

variable {G : Type} [Group G]

/-- A `G`-invariant subcomplex of `K` (given by sets of cells). -/
structure GSub (K : CombComplex G) where
  /-- Vertices. -/
  V : Set K.V
  /-- Edges. -/
  E : Set K.E
  /-- 2-cells. -/
  F : Set K.F
  src_mem : ∀ e ∈ E, K.src e ∈ V
  tgt_mem : ∀ e ∈ E, K.tgt e ∈ V
  base_mem : ∀ σ ∈ F, K.base σ ∈ V
  walk_mem : ∀ σ ∈ F, ∀ p ∈ K.walk σ, p.1 ∈ E
  smul_V : ∀ (g : G) v, v ∈ V → g • v ∈ V
  smul_E : ∀ (g : G) e, e ∈ E → g • e ∈ E
  smul_F : ∀ (g : G) σ, σ ∈ F → g • σ ∈ F

namespace GSub

variable {K : CombComplex G} (S : GSub K)

instance actV : MulAction G S.V where
  smul g v := ⟨g • v.1, S.smul_V g v.1 v.2⟩
  one_smul v := Subtype.ext (one_smul G v.1)
  mul_smul g h v := Subtype.ext (mul_smul g h v.1)

instance actE : MulAction G S.E where
  smul g v := ⟨g • v.1, S.smul_E g v.1 v.2⟩
  one_smul v := Subtype.ext (one_smul G v.1)
  mul_smul g h v := Subtype.ext (mul_smul g h v.1)

instance actF : MulAction G S.F where
  smul g v := ⟨g • v.1, S.smul_F g v.1 v.2⟩
  one_smul v := Subtype.ext (one_smul G v.1)
  mul_smul g h v := Subtype.ext (mul_smul g h v.1)

/-- Source of an edge of `S`. -/
def srcS (e : S.E) : S.V := ⟨K.src e.1, S.src_mem e.1 e.2⟩
/-- Target of an edge of `S`. -/
def tgtS (e : S.E) : S.V := ⟨K.tgt e.1, S.tgt_mem e.1 e.2⟩
/-- Base of a 2-cell of `S`. -/
def baseS (σ : S.F) : S.V := ⟨K.base σ.1, S.base_mem σ.1 σ.2⟩

/-- The attaching walk of a 2-cell of `S`, through edges of `S`. -/
def walkS (σ : S.F) : List (S.E × Bool) :=
  (K.walk σ.1).attach.map fun p => (⟨p.1.1, S.walk_mem σ.1 σ.2 p.1 p.2⟩, p.1.2)

lemma map_walkS (σ : S.F) :
    (S.walkS σ).map (mapStep (Subtype.val : S.E → K.E)) = K.walk σ.1 := by
  simp only [walkS, mapStep, List.map_map, Function.comp_def]
  exact List.attach_map_subtype_val _

lemma map_injective_walk :
    Function.Injective (List.map (mapStep (Subtype.val : S.E → K.E))) :=
  List.map_injective_iff.mpr fun a b h => Prod.ext_iff.mpr
    ⟨Subtype.ext (by simpa [mapStep] using congrArg Prod.fst h),
      by simpa [mapStep] using congrArg Prod.snd h⟩

/-- **The complex underlying a `G`-invariant subcomplex.** -/
@[reducible] def toComb : CombComplex G where
  V := S.V
  E := S.E
  F := S.F
  src := S.srcS
  tgt := S.tgtS
  smul_src g e := Subtype.ext (K.smul_src g e.1)
  smul_tgt g e := Subtype.ext (K.smul_tgt g e.1)
  base := S.baseS
  walk := S.walkS
  isWalk σ := by
    rw [← isWalk_map (src := S.srcS) (tgt := S.tgtS) (src' := K.src) (tgt' := K.tgt)
      Subtype.val Subtype.val (fun _ => rfl) (fun _ => rfl) Subtype.val_injective,
      map_walkS]
    exact K.isWalk σ.1
  closed σ := by
    apply Subtype.val_injective
    rw [← walkEnd_map (src := S.srcS) (tgt := S.tgtS) (src' := K.src) (tgt' := K.tgt)
      Subtype.val Subtype.val (fun _ => rfl) (fun _ => rfl), map_walkS]
    exact K.closed σ.1
  smul_base g σ := Subtype.ext (K.smul_base g σ.1)
  smul_walk g σ := by
    apply S.map_injective_walk
    rw [map_walkS, List.map_map]
    change K.walk (g • σ.1) = _
    rw [K.smul_walk, ← map_walkS S σ, List.map_map]
    rfl

/-- The inclusion of a subcomplex. -/
def incl : CellMap S.toComb K where
  fV := Subtype.val
  fE := Subtype.val
  fF σ := some σ.1
  src_fE _ := rfl
  tgt_fE _ := rfl
  base_fF σ τ h := by cases h; rfl
  walk_fF σ τ h := by
    cases (Option.some.inj h)
    exact (map_walkS S σ).symm
  collapse σ h := by cases h

theorem incl_isEmbedding : S.incl.IsEmbedding where
  injV := Subtype.val_injective
  injE := Subtype.val_injective
  injF a b h := Subtype.ext (Option.some.inj h)
  noCollapse _ := by simp [incl]

theorem incl_equivariant : S.incl.Equivariant where
  fV _ _ := rfl
  fE _ _ := rfl
  fF _ _ := rfl

/-- Finite sets of cells give a finite complex. -/
theorem toComb_isFinite (hV : S.V.Finite) (hE : S.E.Finite) (hF : S.F.Finite) :
    IsFinite S.toComb :=
  ⟨hV.to_subtype, hE.to_subtype, hF.to_subtype⟩

end GSub

end CasacubertaDicks.Comb
