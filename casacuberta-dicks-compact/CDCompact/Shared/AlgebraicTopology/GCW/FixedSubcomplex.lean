/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.Topology.CWComplex.Classical.Subcomplex

/-!
# Fixed sets of admissible actions are subcomplexes

For an admissible action (`CDCompact.IsAdmissibleAction`) of `G` on a CW complex `C` and a
subgroup `H`, the fixed set `C^H` is the subcomplex whose cells are the cells mapped to themselves
by `H`. In particular `X^N` is a CW complex on which `G/N` acts (used in the assembly of the main
theorem).
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type*} [Group G]
  {C : Set X} [CWComplex C] [MulAction G C]

/-- The cells of `C` fixed pointwise by every element of `H`. -/
def fixedCells (H : Subgroup G) (n : ℕ) : Set (cell C n) :=
  {i | ∀ h ∈ H, ∀ x : C, (x : X) ∈ openCell n i → h • x = x}

/-- A cell fixed pointwise by `H` has its closed cell inside the fixed set. -/
lemma closedCell_subset_fixedSet (hadm : IsAdmissibleAction G C) (H : Subgroup G) {n : ℕ}
    {i : cell C n} (hi : i ∈ fixedCells (C := C) H n) : closedCell n i ⊆ fixedSet H C := by
  intro z hz
  have hzC : z ∈ C := closedCell_subset_complex n i hz
  refine ⟨⟨z, hzC⟩, fun h hh => ?_, rfl⟩
  have hcl : IsClosed {y : C | h • y = y} :=
    isClosed_eq (hadm.continuous_smul h) continuous_id
  have hsub : Subtype.val ⁻¹' openCell n i ⊆ {y : C | h • y = y} :=
    fun y hy => hi h hh y hy
  have himage : Subtype.val '' (Subtype.val ⁻¹' openCell n i : Set C) = openCell n i :=
    Subtype.image_preimage_coe C _ ▸ inter_eq_right.mpr
      ((openCell_subset_closedCell n i).trans (closedCell_subset_complex n i))
  have hmem : (⟨z, hzC⟩ : C) ∈ closure (Subtype.val ⁻¹' openCell n i : Set C) := by
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image, himage,
      closure_openCell_eq_closedCell]
    exact hz
  exact closure_minimal hsub hcl hmem

omit [T2Space X] in
/-- A point fixed by `H` lies in a cell fixed pointwise by `H`. -/
lemma mem_fixedCells_of_mem (hadm : IsAdmissibleAction G C) (H : Subgroup G) {n : ℕ}
    {i : cell C n} {x : C} (hxi : (x : X) ∈ openCell n i) (hx : ∀ h ∈ H, h • x = x) :
    i ∈ fixedCells (C := C) H n := by
  intro h hh y hy
  obtain ⟨j, hj⟩ := hadm.smul_openCell h n i
  have hxj : ((h • x : C) : X) ∈ openCell n j := hj x hxi
  rw [hx h hh] at hxj
  have hji : (⟨n, j⟩ : Σ n, cell C n) = ⟨n, i⟩ :=
    eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨x, hxj, hxi⟩)
  have : j = i := eq_of_heq (Sigma.mk.inj hji).2
  subst this
  exact hadm.fix_of_smul_openCell h n j y hy (hj y hy)

/-- **The fixed set `C^H` as a subcomplex of `C`.** -/
def fixedSubcomplex (hadm : IsAdmissibleAction G C) (H : Subgroup G) : CWComplex.Subcomplex C :=
  CWComplex.Subcomplex.mk' C (fixedSet H C) (fixedCells H)
    (fun n i => closedCell_subset_fixedSet hadm H i.2)
    (by
      apply Subset.antisymm
      · exact iUnion_subset fun n => iUnion_subset fun i =>
          (openCell_subset_closedCell n i.1).trans (closedCell_subset_fixedSet hadm H i.2)
      · rintro _ ⟨y, hy, rfl⟩
        have hyC : (y : X) ∈ ⋃ (n : ℕ) (j : cell C n), openCell n j := by
          rw [CWComplex.iUnion_openCell_eq_complex]; exact y.2
        simp only [mem_iUnion] at hyC ⊢
        obtain ⟨n, i, hyi⟩ := hyC
        exact ⟨n, ⟨i, mem_fixedCells_of_mem hadm H hyi hy⟩, hyi⟩)

@[simp] lemma coe_fixedSubcomplex (hadm : IsAdmissibleAction G C) (H : Subgroup G) :
    (fixedSubcomplex hadm H : Set X) = fixedSet H C := rfl

end CDCompact
