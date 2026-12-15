/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CFSG.ClassicalGroups.Unitary.Finite

/-!
# The computable field `𝔽₉ = 𝔽₃[i]` and its unitary involution

`F9 := QuadraticAlgebra (ZMod 3) (-1) 0` (Mathlib), with `x ↦ x³` the involution `cj9`
(`unitaryInvolution F9 3 1 = cj9`). Everything here is checked by `decide`.
-/

open CFSG.LieType.BorelTits CFSG.ClassicalGroups.Unitary

namespace CDCompact.U3OddConcrete

instance fact_prime_three : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩

instance not_isSquare_neg_one_three : Fact (¬ IsSquare (-1 : ZMod 3)) :=
  ⟨by rintro ⟨r, hr⟩; revert hr; revert r; decide⟩

/-- `𝔽₉ = 𝔽₃[i]`, `i² = -1`. -/
abbrev F9 := QuadraticAlgebra (ZMod 3) (-1) 0

instance : Fintype F9 := Fintype.ofEquiv _ (QuadraticAlgebra.equivProd (-1 : ZMod 3) 0).symm

theorem card_F9 : Fintype.card F9 = 3 ^ 2 := by
  rw [Fintype.card_congr (QuadraticAlgebra.equivProd (-1 : ZMod 3) 0), Fintype.card_prod,
    ZMod.card]
  norm_num

theorem natCard_F9 : Nat.card F9 = (3 ^ 1) ^ 2 := by
  rw [Nat.card_eq_fintype_card, card_F9, pow_one]

instance : CharP F9 3 := charP_of_card_sq (p := 3) (f := 1) natCard_F9

/-- Conjugation `x ↦ x³` of `𝔽₉`. -/
def cj9 (x : F9) : F9 := ⟨x.re, -x.im⟩

theorem pow_three_eq_cj9 : ∀ x : F9, x ^ 3 = cj9 x := by decide +kernel

/-- The unitary involution of `𝔽₉`. -/
noncomputable abbrev σ9 : F9 ≃+* F9 := unitaryInvolution F9 3 1

theorem σ9_apply (x : F9) : σ9 x = cj9 x := by
  rw [unitaryInvolution_apply, pow_one, pow_three_eq_cj9]

theorem isUnitaryInvolution_σ9 : IsUnitaryInvolution σ9 :=
  isUnitaryInvolution_unitaryInvolution natCard_F9

end CDCompact.U3OddConcrete
