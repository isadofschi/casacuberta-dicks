/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Group.Nat.Even
import Mathlib.Tactic.NormNum

/-!
# Powers of `3` modulo `8`

`Nat.three_pow_mod_eight`: `3 ^ k ≡ 1 (mod 8)` for `k` even and `3 ^ k ≡ 3 (mod 8)` for `k` odd;
`Nat.three_pow_mod_eight_of_even`, `Nat.three_pow_mod_eight_of_odd` are the two cases.
-/

namespace Nat

theorem three_pow_mod_eight (k : ℕ) : 3 ^ k % 8 = if Even k then 1 else 3 := by
  induction k with
  | zero => simp
  | succ k ih =>
    rw [pow_succ, Nat.mul_mod, ih]
    rcases Nat.even_or_odd k with h | h
    · have : ¬ Even (k + 1) := by simpa [Nat.even_add_one] using h
      simp [h, this]
    · have h' : ¬ Even k := Nat.not_even_iff_odd.mpr h
      have : Even (k + 1) := by simpa [Nat.even_add_one] using h'
      simp [h', this]

theorem three_pow_mod_eight_of_even {k : ℕ} (hk : Even k) : 3 ^ k % 8 = 1 := by
  rw [three_pow_mod_eight, if_pos hk]

theorem three_pow_mod_eight_of_odd {k : ℕ} (hk : Odd k) : 3 ^ k % 8 = 3 := by
  rw [three_pow_mod_eight, if_neg (Nat.not_even_iff_odd.mpr hk)]

end Nat
