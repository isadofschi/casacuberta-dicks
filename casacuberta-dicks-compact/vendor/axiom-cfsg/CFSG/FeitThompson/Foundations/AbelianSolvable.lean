/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Foundations/AbelianSolvable.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import Mathlib.GroupTheory.Solvable

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {G : Type*} [Group G]

theorem commutator_eq_closure_inv_commutators (A B : Subgroup G) :
    ⁅A, B⁆ = Subgroup.closure {g | ∃ a ∈ A, ∃ b ∈ B, a⁻¹ * b⁻¹ * a * b = g} := by
  rw [Subgroup.commutator_def]
  congr 1
  ext g
  simp only [Set.mem_ofPred_eq, commutatorElement_def]
  constructor
  · rintro ⟨a, ha, b, hb, rfl⟩
    exact ⟨a⁻¹, inv_mem ha, b⁻¹, inv_mem hb, by simp⟩
  · rintro ⟨a, ha, b, hb, rfl⟩
    exact ⟨a⁻¹, inv_mem ha, b⁻¹, inv_mem hb, by simp⟩

theorem Subgroup.derivedSeries_one_eq_bot [IsMulCommutative G] : Subgroup.derivedSeries G 1 = ⊥ := by
  rw [Subgroup.derivedSeries_one, commutator_eq_bot]

theorem isSolvable_of_isMulCommutative [IsMulCommutative G] : Group.IsSolvable G :=
  (Group.isSolvable_def G).2 ⟨1, Subgroup.derivedSeries_one_eq_bot⟩

end CFSG.FeitThompson
