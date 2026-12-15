/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Foundations/CommutatorMonotone.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.GroupTheory.Commutator.Basic

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup

variable {G : Type*} [Group G]

theorem commutator_eq_closure_inv_mul_inv_mul_mul (A B : Subgroup G) :
    ⁅A, B⁆ = closure {g | ∃ a ∈ A, ∃ b ∈ B, a⁻¹ * b⁻¹ * a * b = g} := by
  rw [Subgroup.commutator_def]
  congr 1
  ext g
  constructor
  · rintro ⟨a, ha, b, hb, h⟩
    exact ⟨a⁻¹, inv_mem ha, b⁻¹, inv_mem hb, by simpa [commutatorElement_def] using h⟩
  · rintro ⟨a, ha, b, hb, h⟩
    exact ⟨a⁻¹, inv_mem ha, b⁻¹, inv_mem hb, by simpa [commutatorElement_def] using h⟩

end CFSG.FeitThompson

