/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CFSG.ClassicalGroups.Unitary.Finite

/-!
# The computable field `𝔽₂₅ = 𝔽₅[√2]` and its unitary involution

`F25 := QuadraticAlgebra (ZMod 5) 2 0` (Mathlib), with `x ↦ x⁵` the involution `cj25`
(`unitaryInvolution F25 5 1 = cj25`). Everything here is checked by `decide`.
-/

open CFSG.LieType.BorelTits CFSG.ClassicalGroups.Unitary

namespace CDCompact.U3OddConcrete

instance fact_prime_five : Fact (Nat.Prime 5) := ⟨by norm_num⟩

instance not_isSquare_two_five : Fact (¬ IsSquare (2 : ZMod 5)) :=
  ⟨by rintro ⟨r, hr⟩; revert hr; revert r; decide⟩

/-- `𝔽₂₅ = 𝔽₅[√2]`, `s² = 2`. -/
abbrev F25 := QuadraticAlgebra (ZMod 5) 2 0

instance : Fintype F25 := Fintype.ofEquiv _ (QuadraticAlgebra.equivProd (2 : ZMod 5) 0).symm

theorem card_F25 : Fintype.card F25 = 5 ^ 2 := by
  rw [Fintype.card_congr (QuadraticAlgebra.equivProd (2 : ZMod 5) 0), Fintype.card_prod,
    ZMod.card]
  norm_num

theorem natCard_F25 : Nat.card F25 = (5 ^ 1) ^ 2 := by
  rw [Nat.card_eq_fintype_card, card_F25, pow_one]

instance : CharP F25 5 := charP_of_card_sq (p := 5) (f := 1) natCard_F25

/-- Conjugation `x ↦ x⁵` of `𝔽₂₅`. -/
def cj25 (x : F25) : F25 := ⟨x.re, -x.im⟩

theorem pow_five_eq_cj25 : ∀ x : F25, x ^ 5 = cj25 x := by decide +kernel

/-- The unitary involution of `𝔽₂₅`. -/
noncomputable abbrev σ25 : F25 ≃+* F25 := unitaryInvolution F25 5 1

theorem σ25_apply (x : F25) : σ25 x = cj25 x := by
  rw [unitaryInvolution_apply, pow_one, pow_five_eq_cj25]

theorem isUnitaryInvolution_σ25 : IsUnitaryInvolution σ25 :=
  isUnitaryInvolution_unitaryInvolution natCard_F25

end CDCompact.U3OddConcrete
