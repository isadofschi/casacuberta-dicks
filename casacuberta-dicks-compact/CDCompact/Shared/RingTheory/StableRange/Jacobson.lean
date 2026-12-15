/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.RingTheory.StableRange
import TauCeti.RingTheory.Jacobson.Basic

/-!
# Stable range lifts along the Jacobson radical

If `f : R →+* T` is surjective with kernel inside the Jacobson radical of `R`, then
`sr(R) ≤ sr(T)`: shorten the image row in `T`, lift the shortening, and note that the lifted
"sum = 1" relation only holds up to an element of `1 + J(R)`, which is a unit.

Combined with `TauCeti.HasStableRangeLE.of_surjective` this gives `sr(R) = sr(R ⧸ J(R))`.

## Main results

* `TauCeti.HasStableRangeLE.of_surjective_of_ker_le_jacobson`
* `TauCeti.hasStableRangeLE_quotient_jacobson_iff`: `sr(R ⧸ J(R)) ≤ s ↔ sr(R) ≤ s`.
-/

namespace TauCeti

/-- **Stable range lifts along the Jacobson radical.** If `f : R →+* T` is surjective and
`ker f ≤ J(R)`, then `HasStableRangeLE T s → HasStableRangeLE R s`. -/
theorem HasStableRangeLE.of_surjective_of_ker_le_jacobson {R T : Type*} [Ring R] [Ring T]
    {s : ℕ} (hT : HasStableRangeLE T s) {f : R →+* T} (hf : Function.Surjective f)
    (hker : RingHom.ker f ≤ Ring.jacobson R) : HasStableRangeLE R s := by
  refine hasStableRangeLE_iff_exists_sum_eq_one.mpr fun a b hab ↦ ?_
  have hab' : ∑ i, f (a i) * f (b i) = 1 := by
    simpa [map_sum] using congrArg f hab
  obtain ⟨c', d', hcd'⟩ :=
    hasStableRangeLE_iff_exists_sum_eq_one.mp hT (fun i ↦ f (a i)) (fun i ↦ f (b i)) hab'
  choose c hc using fun i ↦ hf (c' i)
  choose d hd using fun i ↦ hf (d' i)
  set y : R := ∑ i, (a (Fin.castSucc i) + a (Fin.last s) * c i) * d i with hy
  have hfy : f y = 1 := by
    simpa [hy, map_sum, hc, hd] using hcd'
  have hmem : y - 1 ∈ Ring.jacobson R := hker (by simp [RingHom.mem_ker, hfy])
  have hunit : IsUnit y := by
    have := (Ring.mem_jacobson_iff_isUnit_one_add_mul_left.mp hmem) 1
    simpa using this
  obtain ⟨u, hu⟩ := hunit
  refine ⟨c, fun i ↦ d i * ↑u⁻¹, ?_⟩
  have : ∑ i, (a (Fin.castSucc i) + a (Fin.last s) * c i) * (d i * ↑u⁻¹) = y * ↑u⁻¹ := by
    rw [hy, Finset.sum_mul]
    exact Finset.sum_congr rfl fun i _ ↦ (mul_assoc _ _ _).symm
  rw [this, ← hu, Units.mul_inv]

/-- `sr(R ⧸ J(R)) ≤ s ↔ sr(R) ≤ s`. -/
theorem hasStableRangeLE_quotient_jacobson_iff {R : Type*} [Ring R] {s : ℕ} :
    HasStableRangeLE (R ⧸ Ring.jacobson R) s ↔ HasStableRangeLE R s :=
  ⟨fun h ↦ h.of_surjective_of_ker_le_jacobson Ideal.Quotient.mk_surjective
      (by rw [Ideal.mk_ker]),
    fun h ↦ h.of_surjective Ideal.Quotient.mk_surjective⟩

end TauCeti
