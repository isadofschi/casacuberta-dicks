/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Basic
import CDCompact.Shared.AlgebraicTopology.GCW.FixedSubcomplex

/-!
# Cells, skeleta and isotropy for admissible actions

* skeleta of `C` are `G`-invariant subcomplexes (`skeleton_invariant`, `skeletonLT_invariant`);
* the restricted action `subAction` on an invariant subcomplex is admissible
  (`isAdmissible_sub`), and its fixed sets are the intersections `C^H ∩ A` (`fixedSet_sub`);
* the isotropy group `cellStab` of a cell fixes the closed cell pointwise, and is the stabilizer
  of every point of the open cell (`stabilizer_eq_cellStab`).
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact.Equivariant

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]
  {C : Set X} [CWComplex C] [MulAction G C]

/-! ### Skeleta -/

lemma skeletonLT_invariant (hadm : IsAdmissibleAction G C) (n : ℕ∞) :
    IsInvariantSubcomplex G (skeletonLT C n) := by
  intro g x hx
  rw [SetLike.mem_coe, CWComplex.mem_skeletonLT_iff] at hx ⊢
  obtain ⟨m, hm, j, hj⟩ := hx
  exact ⟨m, hm, Smith.cellSmul hadm g j, Smith.cellSmul_spec hadm g j x hj⟩

lemma skeleton_invariant (hadm : IsAdmissibleAction G C) (n : ℕ∞) :
    IsInvariantSubcomplex G (skeleton C n) :=
  skeletonLT_invariant hadm _

/-! ### Restricted action -/

section Sub

variable (A : CWComplex.Subcomplex C) (hA : IsInvariantSubcomplex G A)

omit [T2Space X] in
lemma continuous_subToC : Continuous (subToC A) :=
  Continuous.subtype_mk continuous_subtype_val _

omit [T2Space X] in
/-- The inclusion of a subcomplex, as a continuous map. -/
def subIncl : C((A : Set X), C) := ⟨subToC A, continuous_subToC A⟩

omit [T2Space X] in
@[simp] lemma subIncl_apply (a : (A : Set X)) : subIncl A a = subToC A a := rfl

omit [T2Space X] in
@[simp] lemma coe_subToC (z : (A : Set X)) : ((subToC A z : C) : X) = z := rfl

omit [T2Space X] in
@[simp] lemma coe_smul_sub (g : G) (z : (A : Set X)) :
    (@HSMul.hSMul G (A : Set X) (A : Set X) (@instHSMul _ _ (subAction A hA).toSMul) g z : X)
      = ((g • subToC A z : C) : X) := rfl

omit [T2Space X] in
lemma subToC_smul (g : G) (z : (A : Set X)) :
    subToC A (@HSMul.hSMul G (A : Set X) (A : Set X) (@instHSMul _ _ (subAction A hA).toSMul) g z)
      = g • subToC A z := rfl

lemma isAdmissible_sub (hadm : IsAdmissibleAction G C) :
    @IsAdmissibleAction X _ G _ (A : Set X) (subAction A hA) _ := by
  let _ := subAction A hA
  refine ⟨fun g => ?_, fun g n i => ?_, fun g n i x hx hgx => ?_⟩
  · exact (Continuous.subtype_mk (continuous_subtype_val.comp ((hadm.continuous_smul g).comp (continuous_subToC A)))
      (fun x => hA g _ x.2) : Continuous fun x : (A : Set X) => (⟨_, hA g _ x.2⟩ : (A : Set X)))
  · obtain ⟨j, hj⟩ := hadm.smul_openCell g n i.1
    have hjA : j ∈ A.I n := by
      by_contra hjn
      obtain ⟨x, hx⟩ : (openCell n i.1).Nonempty := ⟨_, map_zero_mem_openCell n i.1⟩
      have hxA : x ∈ (A : Set X) := CWComplex.Subcomplex.openCell_subset_of_mem A i.2 hx
      have := hj ⟨x, A.subset_complex hxA⟩ hx
      exact Set.disjoint_left.mp (CWComplex.Subcomplex.disjoint_openCell_subcomplex_of_notMem A hjn)
        this (hA g ⟨x, A.subset_complex hxA⟩ hxA)
    exact ⟨⟨j, hjA⟩, fun x hx => hj (subToC A x) hx⟩
  · exact Subtype.ext (show ((g • subToC A x : C) : X) = x from congrArg Subtype.val
      (hadm.fix_of_smul_openCell g n i.1 (subToC A x) hx hgx))

omit [T2Space X] in
lemma fixedSet_sub (hA : IsInvariantSubcomplex G A) (H : Subgroup G) :
    @fixedSet X G _ H (A : Set X) (subAction A hA) = fixedSet H C ∩ (A : Set X) := by
  ext z
  constructor
  · rintro ⟨y, hy, rfl⟩
    refine ⟨⟨subToC A y, fun h hh => ?_, rfl⟩, y.2⟩
    exact Subtype.ext (show ((h • subToC A y : C) : X) = y from congrArg Subtype.val (hy h hh))
  · rintro ⟨⟨y, hy, rfl⟩, hzA⟩
    refine ⟨⟨y, hzA⟩, fun h hh => ?_, rfl⟩
    exact Subtype.ext (show ((h • y : C) : X) = y from congrArg Subtype.val (hy h hh))

end Sub

/-! ### Isotropy of cells -/

section Stab

variable (hadm : IsAdmissibleAction G C)

lemma mem_cellStab_iff {n : ℕ} {g : G} {j : cell C n} :
    g ∈ cellStab hadm j ↔ Smith.cellSmul hadm g j = j := Iff.rfl

lemma fix_of_mem_cellStab {n : ℕ} {g : G} {j : cell C n} (hg : g ∈ cellStab hadm j)
    (x : C) (hx : (x : X) ∈ closedCell n j) : g • x = x :=
  Smith.fix_ccell hadm hg x hx

lemma stabilizer_eq_cellStab {n : ℕ} {j : cell C n} {x : C} (hx : (x : X) ∈ openCell n j) :
    MulAction.stabilizer G x = cellStab hadm j := by
  ext g
  rw [MulAction.mem_stabilizer_iff, mem_cellStab_iff]
  constructor
  · intro h
    have h1 : ((g • x : C) : X) ∈ openCell n (Smith.cellSmul hadm g j) :=
      Smith.cellSmul_spec hadm g j x hx
    rw [h] at h1
    have : (⟨n, Smith.cellSmul hadm g j⟩ : Σ n, cell C n) = ⟨n, j⟩ :=
      eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨x, h1, hx⟩)
    exact eq_of_heq (Sigma.mk.inj this).2
  · intro h
    exact hadm.fix_of_smul_openCell g n j x hx (by
      have := Smith.cellSmul_spec hadm g j x hx
      rwa [h] at this)

end Stab

end CDCompact.Equivariant
