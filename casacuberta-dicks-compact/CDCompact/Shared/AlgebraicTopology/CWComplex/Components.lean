/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic
import CDCompact.Shared.AlgebraicTopology.Smith.SubcomplexChains
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge
import TauCeti.AlgebraicTopology.Singular.Reduced
import TauCeti.Topology.CWComplex.Classical.DeltaGenerated

/-!
# Connected components of a subcomplex

Let `Z` be a subcomplex of a CW complex `C`, and `z ∈ Z`. The connected component of `z` in `Z`
is a subcomplex `componentSubcomplex Z z`; its cells are the cells of `Z` whose open cell lies in
the component. Open and closed cells are connected, so every cell of `Z` lies in exactly one
component.

* `exactAt_componentSubcomplex_succ`: if `Z` has `H̃_q = 0` for `q ≥ 1`, so does each component.
  A filling in `Z` is cut down to the component, because `∂` preserves components.
* `exactAt_componentSubcomplex_zero`, `exactAt_componentSubcomplex_one`: a component is nonempty
  and connected, hence path-connected (CW complexes are locally path-connected, TauCeti
  `DeltaGenerated`). So `H̃_0 = 0`.
* `exists_connectedComponentIn_ne`: if `H̃_0(Z) ≠ 0`, then `Z` has two distinct components.
-/

open Finsupp CDCompact CDCompact.Smith Set Metric Topology Topology.RelCWComplex
  TauCeti

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

lemma subCells_eq_I (E : CWComplex.Subcomplex C) (n : ℕ) : subCells E (n + 2) = E.I n := by
  ext s
  constructor
  · rintro ⟨t, rfl⟩; exact t.2
  · intro hs; exact ⟨⟨s, hs⟩, rfl⟩

lemma mem_subCells_iff (E : CWComplex.Subcomplex C) {n : ℕ} (s : cell C n) :
    s ∈ subCells E (n + 2) ↔ s ∈ E.I n := by rw [subCells_eq_I]

end CDCompact.Smith

namespace Topology.CWComplex

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-- A connected CW complex has `H̃_0 = 0`. -/
lemma subsingleton_reducedSingularHomology_zero_of_isConnected {Y : Set X} [CWComplex Y]
    (hY : IsConnected Y) :
    Subsingleton ((reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).obj (TopCat.of Y)) := by
  have : ConnectedSpace Y := isConnected_iff_connectedSpace.mp hY
  have : PathConnectedSpace Y := pathConnectedSpace_iff_connectedSpace.mpr inferInstance
  have : PathConnectedSpace (TopCat.of Y) := inferInstanceAs (PathConnectedSpace Y)
  exact (ModuleCat.isZero_iff_subsingleton).mp
    (isZero_reducedSingularHomologyFunctor_zero (ModuleCat.of ℤ ℤ) (TopCat.of Y))

namespace Subcomplex

variable (Z : CWComplex.Subcomplex C)

lemma openCell_subset_connectedComponentIn {n : ℕ} {i : cell C n} (hi : i ∈ Z.I n) {x : X}
    (hx : x ∈ openCell (C := C) n i) :
    openCell (C := C) n i ⊆ connectedComponentIn (Z : Set X) x :=
  (isPreconnected_openCell n i).subset_connectedComponentIn hx
    (RelCWComplex.Subcomplex.openCell_subset_of_mem Z hi)

/-- **The connected component of `z` in `Z`, as a subcomplex.** -/
noncomputable def componentSubcomplex (z : X) : CWComplex.Subcomplex C :=
  CWComplex.Subcomplex.mk' C (connectedComponentIn (Z : Set X) z)
    (fun n => {i | i ∈ Z.I n ∧ openCell (C := C) n i ⊆ connectedComponentIn (Z : Set X) z})
    (fun n i => by
      obtain ⟨x, hx⟩ := nonempty_openCell n i.1
      have hxc : x ∈ connectedComponentIn (Z : Set X) z := i.2.2 hx
      have h := (isPreconnected_closedCell n i.1).subset_connectedComponentIn
        (openCell_subset_closedCell n i.1 hx)
        (RelCWComplex.Subcomplex.closedCell_subset_of_mem Z i.2.1)
      rw [← connectedComponentIn_eq hxc] at h
      exact h)
    (by
      apply Subset.antisymm
      · exact iUnion_subset fun n => iUnion_subset fun i => i.2.2
      · intro x hx
        have hxZ : x ∈ (Z : Set X) := connectedComponentIn_subset _ _ hx
        rw [← CWComplex.Subcomplex.union (E := Z)] at hxZ
        simp only [mem_iUnion] at hxZ ⊢
        obtain ⟨n, i, hxi⟩ := hxZ
        refine ⟨n, ⟨i.1, i.2, ?_⟩, hxi⟩
        have := openCell_subset_connectedComponentIn Z i.2 hxi
        change _ ⊆ connectedComponentIn (Z : Set X) x at this
        change _ ⊆ connectedComponentIn (Z : Set X) z
        rwa [← connectedComponentIn_eq hx] at this)

lemma coe_componentSubcomplex (z : X) :
    (componentSubcomplex Z z : Set X) = connectedComponentIn (Z : Set X) z := rfl

lemma componentSubcomplex_I (z : X) (n : ℕ) :
    (componentSubcomplex Z z).I n =
      {i | i ∈ Z.I n ∧ openCell (C := C) n i ⊆ connectedComponentIn (Z : Set X) z} := rfl

/-- Every cell of `Z` lies in the component of any point of its open cell. -/
lemma mem_componentSubcomplex_I {n : ℕ} {i : cell C n} (hi : i ∈ Z.I n) {x : X}
    (hx : x ∈ openCell (C := C) n i) : i ∈ (componentSubcomplex Z x).I n :=
  ⟨hi, openCell_subset_connectedComponentIn Z hi hx⟩

/-- Distinct components share no cell. -/
lemma connectedComponentIn_eq_of_mem_I {n : ℕ} {i : cell C n} {z z' : X}
    (hi : i ∈ (componentSubcomplex Z z).I n) (hi' : i ∈ (componentSubcomplex Z z').I n) :
    connectedComponentIn (Z : Set X) z = connectedComponentIn (Z : Set X) z' := by
  obtain ⟨x, hx⟩ := nonempty_openCell n i
  have h1 : x ∈ connectedComponentIn (Z : Set X) z := hi.2 hx
  have h2 : x ∈ connectedComponentIn (Z : Set X) z' := hi'.2 hx
  rw [connectedComponentIn_eq h1, connectedComponentIn_eq h2]

/-! ### Exactness of a component -/

/-- **Components inherit `H̃_q = 0` for `q ≥ 1`.** -/
theorem exactAt_componentSubcomplex_succ (z : X) (k : ℕ)
    (hZ : ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells Z n)) (k + 2)) :
    ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells (componentSubcomplex Z z) n))
      (k + 2) := by
  classical
  intro c hc hdc
  have hsub : ∀ m, subCells (componentSubcomplex Z z) (m + 2) ⊆ subCells Z (m + 2) :=
    fun m s hs => by rw [subCells_eq_I] at hs ⊢; exact hs.1
  obtain ⟨w, hw, hdw⟩ := hZ c (supported_mono (hsub (k + 1)) hc) hdc
  set S := subCells (componentSubcomplex Z z) (k + 4)
  set wK := w.filter (· ∈ S)
  refine ⟨wK, (mem_supported ℤ _).mpr fun s hs => ?_, ?_⟩
  · exact (Finsupp.mem_support_iff.mp hs |> fun h => by
      by_contra hn; exact h (Finsupp.filter_apply_neg _ _ hn))
  -- the rest of `w` has boundary outside the component
  have hrest : ∀ s ∈ (w - wK).support, ∀ t ∈ (cd C ℤ (k + 3) (single s 1)).support,
      t ∉ subCells (componentSubcomplex Z z) (k + 3) := by
    intro s hs t ht htK
    have hsw : s ∈ w.support := by
      by_contra h
      rw [Finsupp.notMem_support_iff] at h
      apply Finsupp.mem_support_iff.mp hs
      rw [Finsupp.sub_apply, h, Finsupp.filter_apply]
      split_ifs <;> simp [h]
    have hsS : s ∉ S := by
      intro h
      apply Finsupp.mem_support_iff.mp hs
      rw [Finsupp.sub_apply, Finsupp.filter_apply_pos _ _ h, sub_self]
    have hsZ : s ∈ Z.I (k + 2) :=
      (mem_subCells_iff Z (n := k + 2) s).mp ((mem_supported ℤ w).mp hw hsw)
    obtain ⟨x, hx⟩ := nonempty_openCell (k + 2) s
    have hsx : s ∈ (componentSubcomplex Z x).I (k + 2) := mem_componentSubcomplex_I Z hsZ hx
    have hbd : cd C ℤ (k + 3) (single s 1) ∈
        supported ℤ ℤ (subCells (componentSubcomplex Z x) (k + 3)) :=
      CDCompact.Smith.cd_mem_subCells (componentSubcomplex Z x) (k + 3)
        (single_mem_supported ℤ 1 ((mem_subCells_iff _ (n := k + 2) s).mpr hsx))
    have htx : t ∈ (componentSubcomplex Z x).I (k + 1) :=
      (mem_subCells_iff _ (n := k + 1) t).mp ((mem_supported ℤ _).mp hbd ht)
    have htK' : t ∈ (componentSubcomplex Z z).I (k + 1) :=
      (mem_subCells_iff _ (n := k + 1) t).mp htK
    apply hsS
    refine (mem_subCells_iff (componentSubcomplex Z z) (n := k + 2) s).mpr ⟨hsZ, ?_⟩
    rw [connectedComponentIn_eq_of_mem_I Z htK' htx]
    exact hsx.2
  -- compare coefficients on the component
  ext t
  by_cases htK : t ∈ subCells (componentSubcomplex Z z) (k + 3)
  · have h1 : cd C ℤ (k + 3) (w - wK) t = 0 := by
      rw [← Finsupp.sum_single (w - wK), map_finsuppSum]
      simp only [Finsupp.sum, Finsupp.finsetSum_apply]
      refine Finset.sum_eq_zero fun s hs => ?_
      rw [← smul_single_one, map_zsmul, Finsupp.smul_apply]
      have : t ∉ (cd C ℤ (k + 3) (single s 1)).support := fun ht => hrest s hs t ht htK
      rw [Finsupp.notMem_support_iff.mp this, smul_zero]
    have h2 : cd C ℤ (k + 3) wK + cd C ℤ (k + 3) (w - wK) = c := by
      rw [← map_add, add_sub_cancel, hdw]
    rw [← h2, Finsupp.add_apply, h1, add_zero]
  · have h3 : cd C ℤ (k + 3) wK ∈
        supported ℤ ℤ (subCells (componentSubcomplex Z z) (k + 3)) :=
      CDCompact.Smith.cd_mem_subCells (componentSubcomplex Z z) (k + 3)
        ((mem_supported ℤ _).mpr fun s hs => by
          by_contra hn
          exact Finsupp.mem_support_iff.mp hs (Finsupp.filter_apply_neg _ _ hn))
    rw [Finsupp.notMem_support_iff.mp (fun h => htK ((mem_supported ℤ _).mp h3 h)),
      Finsupp.notMem_support_iff.mp (fun h => htK ((mem_supported ℤ _).mp hc h))]

/-- A component is nonempty: exactness in degree `0`. -/
theorem exactAt_componentSubcomplex_zero {z : X} (hz : z ∈ (Z : Set X)) :
    ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells (componentSubcomplex Z z) n)) 0 := by
  rw [← exactAt_subcomplex_iff, exactAt_cd_zero_iff ℤ]
  exact nonempty_iff_cell_zero.mp ⟨z, mem_connectedComponentIn hz⟩

/-- A component is path-connected: exactness in degree `1`. -/
theorem exactAt_componentSubcomplex_one {z : X} (hz : z ∈ (Z : Set X)) :
    ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells (componentSubcomplex Z z) n)) 1 := by
  rw [← exactAt_subcomplex_iff,
    exactAt_cd_one_iff ℤ (nonempty_iff_cell_zero (Y := (componentSubcomplex Z z : Set X)) |>.mp
      ⟨z, mem_connectedComponentIn hz⟩)]
  exact subsingleton_reducedSingularHomology_zero_of_isConnected
    (Y := (componentSubcomplex Z z : Set X)) (isConnected_connectedComponentIn_iff.mpr hz)

/-- **Components are acyclic** when `Z` has `H̃_q = 0` for `q ≥ 1`. -/
theorem exactAt_componentSubcomplex {z : X} (hz : z ∈ (Z : Set X))
    (hZ : ∀ k, ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells Z n)) (k + 2)) (m : ℕ) :
    ExactAt (cd C ℤ) (fun n => supported ℤ ℤ (subCells (componentSubcomplex Z z) n)) m :=
  match m with
  | 0 => exactAt_componentSubcomplex_zero Z hz
  | 1 => exactAt_componentSubcomplex_one Z hz
  | k + 2 => exactAt_componentSubcomplex_succ Z z k (hZ k)

/-- **If `H̃_0(Z) ≠ 0`, then `Z` has two distinct components.** -/
theorem exists_connectedComponentIn_ne (hne : (Z : Set X).Nonempty)
    (h : ¬ Subsingleton ((reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 0).obj
      (TopCat.of (Z : Set X)))) :
    ∃ z₁ ∈ (Z : Set X), ∃ z₂ ∈ (Z : Set X),
      connectedComponentIn (Z : Set X) z₁ ≠ connectedComponentIn (Z : Set X) z₂ := by
  by_contra hall
  push Not at hall
  obtain ⟨x, hx⟩ := hne
  have hpre : IsPreconnected (Z : Set X) := isPreconnected_of_forall x fun y hy =>
    ⟨connectedComponentIn (Z : Set X) x, connectedComponentIn_subset _ _,
      mem_connectedComponentIn hx, by rw [hall x hx y hy]; exact mem_connectedComponentIn hy,
      isPreconnected_connectedComponentIn⟩
  exact h (subsingleton_reducedSingularHomology_zero_of_isConnected (Y := (Z : Set X))
    ⟨⟨x, hx⟩, hpre⟩)

end Subcomplex

end Topology.CWComplex
