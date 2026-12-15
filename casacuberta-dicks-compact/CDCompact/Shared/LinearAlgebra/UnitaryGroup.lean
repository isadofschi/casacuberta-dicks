/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.LinearAlgebra.UnitaryGroup

/-!
# Conjugation by unitary matrices

* `Matrix.UnitaryGroup.trace_conj`: the trace is invariant under conjugation inside the unitary
  group;
* `Matrix.UnitaryGroup.mul_mul_star_eq_iff_commute`: `u X u* = X` iff `X` commutes with `u`.
-/

namespace Matrix.UnitaryGroup

variable {n α : Type*} [Fintype n] [DecidableEq n] [CommRing α] [StarRing α]

/-- The trace is invariant under conjugation in the unitary group. -/
theorem trace_conj (x y : unitaryGroup n α) :
    trace ((x * y * x⁻¹ : unitaryGroup n α) : Matrix n n α) = trace (y : Matrix n n α) := by
  have h : ((x * y * x⁻¹ : unitaryGroup n α) : Matrix n n α) =
      (x : Matrix n n α) * ((y : Matrix n n α) * ((x⁻¹ : unitaryGroup n α) : Matrix n n α)) := by
    push_cast; rw [mul_assoc]
  rw [h, trace_mul_comm]
  have : ((x⁻¹ : unitaryGroup n α) : Matrix n n α) * (x : Matrix n n α) = 1 := by
    have := congrArg (fun u : unitaryGroup n α => (u : Matrix n n α)) (inv_mul_cancel x)
    simpa using this
  rw [mul_assoc, this, mul_one]

/-- A matrix is fixed by conjugation with a unitary `u` iff it commutes with `u`. -/
theorem mul_mul_star_eq_iff_commute (u : unitaryGroup n α) (X : Matrix n n α) :
    (u : Matrix n n α) * X * star (u : Matrix n n α) = X ↔
      X * (u : Matrix n n α) = (u : Matrix n n α) * X := by
  have h1 : (u : Matrix n n α) * star (u : Matrix n n α) = 1 := Unitary.mul_star_self_of_mem u.2
  have h2 : star (u : Matrix n n α) * (u : Matrix n n α) = 1 := Unitary.star_mul_self_of_mem u.2
  constructor
  · intro h
    calc X * (u : Matrix n n α)
        = ((u : Matrix n n α) * X * star (u : Matrix n n α)) * (u : Matrix n n α) := by rw [h]
      _ = (u : Matrix n n α) * X := by rw [mul_assoc _ (star _), h2, mul_one]
  · intro h
    rw [← h, mul_assoc, h1, mul_one]

end Matrix.UnitaryGroup
