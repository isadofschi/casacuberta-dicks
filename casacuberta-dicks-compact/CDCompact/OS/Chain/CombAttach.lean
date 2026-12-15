/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.ActWalk
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.AttachExact

/-!
# Attaching orbits `G/H` of edges and 2-cells to combinatorial `G`-2-complexes

Let `K` be a combinatorial `G`-2-complex and `H ≤ G`.

* `attachEdges K H ι a b`: attach, for each `i : ι`, an orbit `G/H × {i}` of edges; the edge
  `(q, i)` runs from `q.out • a i` to `q.out • b i`. The endpoints `a i`, `b i` are `H`-fixed;
  loops (`a i = b i`) are allowed.
* `attachCells K H κ bs γ`: attach, for each `j : κ`, an orbit `G/H × {j}` of 2-cells; the cell
  `(q, j)` is attached along the translate by `q.out` of the `H`-fixed closed walk `γ j` at the
  `H`-fixed vertex `bs j`.

**Chain level** (`attachEdges_fixExact_iff`, `attachCells_fixExact_iff`): the augmented cellular
chains `(attach…).perm` agree, up to an equivariant cellular bijection commuting with `d`, with
the chain-level attachment `(K.perm).attachLayer` of orbits
`G/H` in degree `3` (edges, along `δ_{b i} - δ_{a i}`) or `4` (2-cells, along
`walkChain (γ j)`). So `FixExact L` agrees for every `L : Set G`
(`PermComplex.fixExact_iff_of_bijective`). Corollaries:
* `attachEdges_fixExact_iff_of_not_le`, `attachCells_fixExact_iff_of_not_le`: `FixExact L` is
  unchanged when `L` is not subconjugate to `H`;
* finiteness of the new cells;
* the stabilizer of a new cell `(q, i)` is `q.out H q.out⁻¹`.
-/

open Finsupp Set CDCompact.Smith CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.OSChain

noncomputable section

variable {G : Type} [Group G]

/-! ### Cosets and representatives -/

/-- The cells `G/H × ι`, with `G` acting on the coset factor. -/
abbrev CosetCell (H : Subgroup G) (ι : Type) : Type :=
  Smith.PermComplex.OrbCell H (fun _ : ℕ => ι) 0

lemma cosetCell_smul {H : Subgroup G} {ι : Type} (g : G) (x : CosetCell H ι) :
    g • x = (g • x.1, x.2) := rfl

/-- Translating an `H`-fixed walk by coset representatives is equivariant. -/
private lemma map_out_smul_of_fixed {E : Type} [MulAction G E] {H : Subgroup G} (l : List (E × Bool))
    (hl : ∀ p ∈ l, ∀ h ∈ H, h • p.1 = p.1) (g : G) (q : G ⧸ H) :
    l.map (fun p => ((g • q).out • p.1, p.2)) =
      (l.map fun p => (q.out • p.1, p.2)).map fun p => (g • p.1, p.2) := by
  rw [List.map_map]
  refine List.map_congr_left fun p hp => ?_
  show ((g • q).out • p.1, p.2) = (g • q.out • p.1, p.2)
  rw [QuotientGroup.out_smul_smul_eq_smul_out_smul (hl p hp) g q]

/-- The stabilizer of a coset cell is the conjugate `q.out H q.out⁻¹`. -/
lemma cosetCell_smul_eq_iff {H : Subgroup G} {ι : Type} (x : CosetCell H ι) (k : G) :
    k • x = x ↔ k ∈ H.map (MulAut.conj x.1.out).toMonoidHom := by
  rw [← QuotientGroup.smul_eq_self_iff_mem_map_conj_out]
  constructor
  · intro h; exact congrArg Prod.fst h
  · intro h; exact Prod.ext h rfl

lemma finite_cosetCell [Finite G] (H : Subgroup G) (ι : Type) [Finite ι] :
    Finite (CosetCell H ι) := by
  haveI : Finite (G ⧸ H) := Finite.of_surjective _ QuotientGroup.mk_surjective
  exact inferInstanceAs (Finite ((G ⧸ H) × ι))

private lemma inl_bijective {α β : Type} (hβ : β → False) :
    Function.Bijective (Sum.inl : α → α ⊕ β) :=
  ⟨Sum.inl_injective, fun y => by
    rcases y with y | y
    · exact ⟨y, rfl⟩
    · exact (hβ y).elim⟩

private lemma elim_bijective {α β : Type} :
    Function.Bijective (Sum.elim Sum.inl Sum.inr : α ⊕ β → α ⊕ β) := by
  rw [Sum.elim_inl_inr]; exact Function.bijective_id

/-! ### Index families concentrated in one degree -/

/-- `ι` in degree `3`, empty elsewhere. -/
def deg3 (ι : Type) : ℕ → Type
  | 0 => PEmpty
  | 1 => PEmpty
  | 2 => PEmpty
  | 3 => ι
  | _ + 4 => PEmpty

/-- `κ` in degree `4`, empty elsewhere. -/
def deg4 (κ : Type) : ℕ → Type
  | 0 => PEmpty
  | 1 => PEmpty
  | 2 => PEmpty
  | 3 => PEmpty
  | 4 => κ
  | _ + 5 => PEmpty

/-! ### Attaching orbits of edges -/

section Edges

variable (K : CombComplex G) (H : Subgroup G) (ι : Type) (a b : ι → K.V)
  (ha : ∀ i, ∀ h ∈ H, h • a i = a i) (hb : ∀ i, ∀ h ∈ H, h • b i = b i)

/-- The source map after attaching edges. -/
abbrev attSrc : K.E ⊕ CosetCell H ι → K.V := Sum.elim K.src fun x => x.1.out • a x.2

/-- The target map after attaching edges. -/
abbrev attTgt : K.E ⊕ CosetCell H ι → K.V := Sum.elim K.tgt fun x => x.1.out • b x.2

/-- **Attaching orbits `G/H × ι` of edges**: the edge `(q, i)` runs from `q.out • a i` to
`q.out • b i`. -/
@[reducible] def attachEdges : CombComplex G where
  V := K.V
  E := K.E ⊕ CosetCell H ι
  F := K.F
  src := attSrc K H ι a
  tgt := attTgt K H ι b
  smul_src g e := by
    rcases e with e | x
    · exact K.smul_src g e
    · exact QuotientGroup.out_smul_smul_eq_smul_out_smul (ha x.2) g x.1
  smul_tgt g e := by
    rcases e with e | x
    · exact K.smul_tgt g e
    · exact QuotientGroup.out_smul_smul_eq_smul_out_smul (hb x.2) g x.1
  base := K.base
  walk σ := (K.walk σ).map (mapStep Sum.inl)
  isWalk σ := (isWalk_map (src' := attSrc K H ι a) (tgt' := attTgt K H ι b) id Sum.inl
    (fun _ => rfl) (fun _ => rfl) Function.injective_id _ _).mpr (K.isWalk σ)
  closed σ := (walkEnd_map (src' := attSrc K H ι a) (tgt' := attTgt K H ι b) id Sum.inl
    (fun _ => rfl) (fun _ => rfl) _ _).trans (K.closed σ)
  smul_base := K.smul_base
  smul_walk g σ := by
    rw [K.smul_walk, List.map_map, List.map_map]
    rfl

/-- The boundary cycles `δ_{b i} - δ_{a i}` of the new edges, in shifted degree `2`. -/
noncomputable def zE : ∀ n, deg3 ι (n + 1) → (K.perm.S n →₀ ℤ)
  | 0, i => PEmpty.elim i
  | 1, i => PEmpty.elim i
  | 2, i => single (b i) 1 - single (a i) 1
  | _ + 3, i => PEmpty.elim i

include ha hb in
lemma zE_mem : ∀ n i, zE K ι a b n i ∈ supported ℤ ℤ (K.perm.FixOf (H : Set G) n)
  | 0, i => PEmpty.elim i
  | 1, i => PEmpty.elim i
  | 2, i => sub_mem (single_mem_supported ℤ 1 fun h hh => hb i h hh)
      (single_mem_supported ℤ 1 fun h hh => ha i h hh)
  | _ + 3, i => PEmpty.elim i

lemma zE_cyc : ∀ m i, K.perm.d m (zE K ι a b (m + 1) i) = 0
  | 0, i => PEmpty.elim i
  | 1, i => by
    change K.d 1 (single (b i) 1 - single (a i) 1) = 0
    rw [d_one_apply]
    simp
  | _ + 2, i => PEmpty.elim i

/-- The chain-level attachment of the new edges to `K.perm`. -/
noncomputable abbrev edgeLayer : PermComplex.Layer K.perm :=
  K.perm.attachLayer (zE K ι a b) (zE_mem K H ι a b ha hb) (zE_cyc K ι a b)

/-- The cellular identification. -/
def edgeMap : ∀ n, (attachEdges K H ι a b ha hb).perm.S n →
    (edgeLayer K H ι a b ha hb).ext.S n
  | 0, x => PEmpty.elim x
  | 1, x => Sum.inl x
  | 2, x => Sum.inl x
  | 3, x => Sum.elim Sum.inl Sum.inr x
  | 4, x => Sum.inl x
  | _ + 5, x => PEmpty.elim x

lemma edgeMap_bijective : ∀ n, Function.Bijective (edgeMap K H ι a b ha hb n)
  | 0 => ⟨fun x => PEmpty.elim x, fun y => by
      rcases y with y | y
      · exact PEmpty.elim y
      · exact PEmpty.elim y.2⟩
  | 1 => inl_bijective (by exact fun y => PEmpty.elim y.2)
  | 2 => inl_bijective (by exact fun y => PEmpty.elim y.2)
  | 3 => elim_bijective
  | 4 => inl_bijective (by exact fun y => PEmpty.elim y.2)
  | _ + 5 => ⟨fun x => PEmpty.elim x, fun y => by
      rcases y with y | y
      · exact PEmpty.elim y
      · exact PEmpty.elim y.2⟩

lemma edgeMap_smul : ∀ n (g : G) x,
    letI := (attachEdges K H ι a b ha hb).sAct n
    edgeMap K H ι a b ha hb n (g • x) = g • edgeMap K H ι a b ha hb n x
  | 0, _, x => PEmpty.elim x
  | 1, _, _ => rfl
  | 2, _, _ => rfl
  | 3, _, x => by rcases x with x | x <;> rfl
  | 4, _, _ => rfl
  | _ + 5, _, x => PEmpty.elim x

lemma edgeMap_d : ∀ n (s : (attachEdges K H ι a b ha hb).perm.S (n + 1)),
    (edgeLayer K H ι a b ha hb).ext.d n (single (edgeMap K H ι a b ha hb (n + 1) s) 1) =
      mapDomain (edgeMap K H ι a b ha hb n) ((attachEdges K H ι a b ha hb).perm.d n (single s 1))
  | 0, s => Finsupp.ext fun y => by
    rcases y with y | ⟨_, y⟩
    · exact PEmpty.elim y
    · exact PEmpty.elim y
  | 1, s => (edgeLayer K H ι a b ha hb).extD_single_inl 1 s
  | 2, Sum.inl e => by
    refine ((edgeLayer K H ι a b ha hb).extD_single_inl 2 e).trans ?_
    show mapDomain Sum.inl (Tree.bd K.src K.tgt (single e 1)) =
      mapDomain Sum.inl (Tree.bd (attSrc K H ι a) (attTgt K H ι b) (single (Sum.inl e) 1))
    rw [Tree.bd_single, Tree.bd_single]
    rfl
  | 2, Sum.inr x => by
    refine ((edgeLayer K H ι a b ha hb).extD_single_inr 2 x).trans ?_
    show mapDomain Sum.inl (act ℤ x.1.out (single (b x.2) 1 - single (a x.2) 1)) =
      mapDomain Sum.inl (Tree.bd (attSrc K H ι a) (attTgt K H ι b) (single (Sum.inr x) 1))
    rw [Tree.bd_single, one_smul, map_sub, act_single, act_single]
    rfl
  | 3, σ => by
    refine ((edgeLayer K H ι a b ha hb).extD_single_inl 3 σ).trans ?_
    show mapDomain Sum.inl (K.d 3 (single σ 1)) =
      mapDomain (edgeMap K H ι a b ha hb 3) ((attachEdges K H ι a b ha hb).d 3 (single σ 1))
    rw [d_three_single, d_three_single, one_smul, one_smul]
    show _ = mapDomain _ (walkChain ((K.walk σ).map (mapStep Sum.inl)))
    rw [walkChain_map']
    show mapDomain (Sum.inl : K.E → K.E ⊕ CosetCell H ι) _ =
      mapDomain (Sum.elim Sum.inl Sum.inr) (mapDomain Sum.inl _)
    rw [Sum.elim_inl_inr, mapDomain_id]
  | _ + 4, s => PEmpty.elim s

/-- **Chain-level identification for attached edges.** -/
theorem attachEdges_fixExact_iff (L : Set G) :
    (attachEdges K H ι a b ha hb).perm.FixExact L ↔
      (K.perm.attachLayer (zE K ι a b) (zE_mem K H ι a b ha hb) (zE_cyc K ι a b)).ext.FixExact L :=
  PermComplex.fixExact_iff_of_bijective (edgeMap K H ι a b ha hb) (edgeMap_bijective K H ι a b ha hb)
    (edgeMap_smul K H ι a b ha hb) (edgeMap_d K H ι a b ha hb) L

/-- **Attaching edges of type `G/H` does not change `FixExact L` for `L` not subconjugate to
`H`.** -/
theorem attachEdges_fixExact_iff_of_not_le (L : Subgroup G)
    (hL : ∀ g : G, ¬ L ≤ H.map (MulAut.conj g).toMonoidHom) :
    (attachEdges K H ι a b ha hb).perm.FixExact (L : Set G) ↔ K.perm.FixExact (L : Set G) :=
  (attachEdges_fixExact_iff K H ι a b ha hb L).trans
    (PermComplex.attachLayer_fixExact_iff L hL)

/-- The stabilizer of a new edge `(q, i)` is `q.out H q.out⁻¹`. -/
theorem attachEdges_stabilizer (x : CosetCell H ι) :
    MulAction.stabilizer G (Sum.inr x : (attachEdges K H ι a b ha hb).E) =
      H.map (MulAut.conj x.1.out).toMonoidHom := by
  ext k
  rw [MulAction.mem_stabilizer_iff, ← cosetCell_smul_eq_iff]
  exact ⟨fun h => Sum.inr_injective h, fun h => congrArg Sum.inr h⟩

lemma finite_attachEdges_E [Finite G] [Finite ι] [Finite K.E] :
    Finite (attachEdges K H ι a b ha hb).E := by
  haveI := finite_cosetCell H ι
  exact inferInstanceAs (Finite (K.E ⊕ CosetCell H ι))

lemma finite_attachEdges_V [Finite K.V] : Finite (attachEdges K H ι a b ha hb).V :=
  inferInstanceAs (Finite K.V)

lemma finite_attachEdges_F [Finite K.F] : Finite (attachEdges K H ι a b ha hb).F :=
  inferInstanceAs (Finite K.F)

end Edges

/-! ### Attaching orbits of 2-cells -/

section Cells

variable (K : CombComplex G) (H : Subgroup G) (κ : Type) (bs : κ → K.V)
  (γ : κ → List (K.E × Bool)) (hbs : ∀ j, ∀ h ∈ H, h • bs j = bs j)
  (hγ : ∀ j, ∀ p ∈ γ j, ∀ h ∈ H, h • p.1 = p.1)
  (hw : ∀ j, IsWalk K.src K.tgt (bs j) (γ j))
  (hcl : ∀ j, walkEnd K.src K.tgt (bs j) (γ j) = bs j)

/-- **Attaching orbits `G/H × κ` of 2-cells**: the cell `(q, j)` is attached along
`q.out • γ j`, based at `q.out • bs j`. -/
@[reducible] def attachCells : CombComplex G where
  V := K.V
  E := K.E
  F := K.F ⊕ CosetCell H κ
  src := K.src
  tgt := K.tgt
  smul_src := K.smul_src
  smul_tgt := K.smul_tgt
  base := Sum.elim K.base fun x => x.1.out • bs x.2
  walk := Sum.elim K.walk fun x => (γ x.2).map fun p => (x.1.out • p.1, p.2)
  isWalk σ := by
    rcases σ with σ | x
    · exact K.isWalk σ
    · exact isWalk_smul K x.1.out _ _ (hw x.2)
  closed σ := by
    rcases σ with σ | x
    · exact K.closed σ
    · show walkEnd K.src K.tgt (x.1.out • bs x.2) ((γ x.2).map (mapStep (x.1.out • ·))) = _
      rw [walkEnd_smul, hcl]; rfl
  smul_base g σ := by
    rcases σ with σ | x
    · exact K.smul_base g σ
    · exact QuotientGroup.out_smul_smul_eq_smul_out_smul (hbs x.2) g x.1
  smul_walk g σ := by
    rcases σ with σ | x
    · exact K.smul_walk g σ
    · exact map_out_smul_of_fixed (γ x.2) (hγ x.2) g x.1

/-- The boundary cycles `walkChain (γ j)` of the new 2-cells, in shifted degree `3`. -/
noncomputable def zF : ∀ n, deg4 κ (n + 1) → (K.perm.S n →₀ ℤ)
  | 0, j => PEmpty.elim j
  | 1, j => PEmpty.elim j
  | 2, j => PEmpty.elim j
  | 3, j => walkChain (γ j)
  | _ + 4, j => PEmpty.elim j

include hγ in
lemma zF_mem : ∀ n j, zF K κ γ n j ∈ supported ℤ ℤ (K.perm.FixOf (H : Set G) n)
  | 0, j => PEmpty.elim j
  | 1, j => PEmpty.elim j
  | 2, j => PEmpty.elim j
  | 3, j => supported_mono (by rintro e ⟨_, hb'⟩ h hh; exact hγ j _ hb' h hh)
      (K.mem_supported_walkChain (γ j))
  | _ + 4, j => PEmpty.elim j

include hw hcl in
lemma zF_cyc : ∀ m j, K.perm.d m (zF K κ γ (m + 1) j) = 0
  | 0, j => PEmpty.elim j
  | 1, j => PEmpty.elim j
  | 2, j => by
    change Tree.bd K.src K.tgt (walkChain (γ j)) = 0
    rw [bd_walkChain K _ _ (hw j), hcl j, sub_self]
  | _ + 3, j => PEmpty.elim j

/-- The chain-level attachment of the new 2-cells to `K.perm`. -/
noncomputable abbrev cellLayer : PermComplex.Layer K.perm :=
  K.perm.attachLayer (zF K κ γ) (zF_mem K H κ γ hγ) (zF_cyc K κ bs γ hw hcl)

/-- The cellular identification. -/
def cellMap : ∀ n, (attachCells K H κ bs γ hbs hγ hw hcl).perm.S n →
    (cellLayer K H κ bs γ hγ hw hcl).ext.S n
  | 0, x => PEmpty.elim x
  | 1, x => Sum.inl x
  | 2, x => Sum.inl x
  | 3, x => Sum.inl x
  | 4, x => Sum.elim Sum.inl Sum.inr x
  | _ + 5, x => PEmpty.elim x

lemma cellMap_bijective : ∀ n, Function.Bijective (cellMap K H κ bs γ hbs hγ hw hcl n)
  | 0 => ⟨fun x => PEmpty.elim x, fun y => by
      rcases y with y | y
      · exact PEmpty.elim y
      · exact PEmpty.elim y.2⟩
  | 1 => inl_bijective (by exact fun y => PEmpty.elim y.2)
  | 2 => inl_bijective (by exact fun y => PEmpty.elim y.2)
  | 3 => inl_bijective (by exact fun y => PEmpty.elim y.2)
  | 4 => elim_bijective
  | _ + 5 => ⟨fun x => PEmpty.elim x, fun y => by
      rcases y with y | y
      · exact PEmpty.elim y
      · exact PEmpty.elim y.2⟩

lemma cellMap_smul : ∀ n (g : G) x,
    letI := (attachCells K H κ bs γ hbs hγ hw hcl).sAct n
    cellMap K H κ bs γ hbs hγ hw hcl n (g • x) = g • cellMap K H κ bs γ hbs hγ hw hcl n x
  | 0, _, x => PEmpty.elim x
  | 1, _, _ => rfl
  | 2, _, _ => rfl
  | 3, _, _ => rfl
  | 4, _, x => by rcases x with x | x <;> rfl
  | _ + 5, _, x => PEmpty.elim x

lemma cellMap_d : ∀ n (s : (attachCells K H κ bs γ hbs hγ hw hcl).perm.S (n + 1)),
    (cellLayer K H κ bs γ hγ hw hcl).ext.d n
        (single (cellMap K H κ bs γ hbs hγ hw hcl (n + 1) s) 1) =
      mapDomain (cellMap K H κ bs γ hbs hγ hw hcl n)
        ((attachCells K H κ bs γ hbs hγ hw hcl).perm.d n (single s 1))
  | 0, s => Finsupp.ext fun y => by
    rcases y with y | ⟨_, y⟩
    · exact PEmpty.elim y
    · exact PEmpty.elim y
  | 1, s => (cellLayer K H κ bs γ hγ hw hcl).extD_single_inl 1 s
  | 2, s => (cellLayer K H κ bs γ hγ hw hcl).extD_single_inl 2 s
  | 3, Sum.inl σ => by
    refine ((cellLayer K H κ bs γ hγ hw hcl).extD_single_inl 3 σ).trans ?_
    show mapDomain Sum.inl (K.d 3 (single σ 1)) =
      mapDomain Sum.inl ((attachCells K H κ bs γ hbs hγ hw hcl).d 3 (single (Sum.inl σ) 1))
    rw [d_three_single, d_three_single]
    rfl
  | 3, Sum.inr x => by
    refine ((cellLayer K H κ bs γ hγ hw hcl).extD_single_inr 3 x).trans ?_
    show mapDomain Sum.inl (act ℤ x.1.out (walkChain (γ x.2))) =
      mapDomain Sum.inl ((attachCells K H κ bs γ hbs hγ hw hcl).d 3 (single (Sum.inr x) 1))
    rw [d_three_single, one_smul]
    show _ = mapDomain Sum.inl (walkChain ((γ x.2).map fun p => (x.1.out • p.1, p.2)))
    rw [walkChain_map K]
  | _ + 4, s => PEmpty.elim s

/-- **Chain-level identification for attached 2-cells.** -/
theorem attachCells_fixExact_iff (L : Set G) :
    (attachCells K H κ bs γ hbs hγ hw hcl).perm.FixExact L ↔
      (K.perm.attachLayer (zF K κ γ) (zF_mem K H κ γ hγ)
        (zF_cyc K κ bs γ hw hcl)).ext.FixExact L :=
  PermComplex.fixExact_iff_of_bijective (cellMap K H κ bs γ hbs hγ hw hcl)
    (cellMap_bijective K H κ bs γ hbs hγ hw hcl) (cellMap_smul K H κ bs γ hbs hγ hw hcl)
    (cellMap_d K H κ bs γ hbs hγ hw hcl) L

/-- **Attaching 2-cells of type `G/H` does not change `FixExact L` for `L` not subconjugate to
`H`.** -/
theorem attachCells_fixExact_iff_of_not_le (L : Subgroup G)
    (hL : ∀ g : G, ¬ L ≤ H.map (MulAut.conj g).toMonoidHom) :
    (attachCells K H κ bs γ hbs hγ hw hcl).perm.FixExact (L : Set G) ↔
      K.perm.FixExact (L : Set G) :=
  (attachCells_fixExact_iff K H κ bs γ hbs hγ hw hcl L).trans
    (PermComplex.attachLayer_fixExact_iff L hL)

/-- The stabilizer of a new 2-cell `(q, j)` is `q.out H q.out⁻¹`. -/
theorem attachCells_stabilizer (x : CosetCell H κ) :
    MulAction.stabilizer G (Sum.inr x : (attachCells K H κ bs γ hbs hγ hw hcl).F) =
      H.map (MulAut.conj x.1.out).toMonoidHom := by
  ext k
  rw [MulAction.mem_stabilizer_iff, ← cosetCell_smul_eq_iff]
  exact ⟨fun h => Sum.inr_injective h, fun h => congrArg Sum.inr h⟩

lemma finite_attachCells_F [Finite G] [Finite κ] [Finite K.F] :
    Finite (attachCells K H κ bs γ hbs hγ hw hcl).F := by
  haveI := finite_cosetCell H κ
  exact inferInstanceAs (Finite (K.F ⊕ CosetCell H κ))

lemma finite_attachCells_V [Finite K.V] : Finite (attachCells K H κ bs γ hbs hγ hw hcl).V :=
  inferInstanceAs (Finite K.V)

lemma finite_attachCells_E [Finite K.E] : Finite (attachCells K H κ bs γ hbs hγ hw hcl).E :=
  inferInstanceAs (Finite K.E)

end Cells

end

end CDCompact.OSChain
