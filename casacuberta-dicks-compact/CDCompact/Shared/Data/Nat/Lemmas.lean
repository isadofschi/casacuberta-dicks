/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Elementary facts about natural numbers

* `Nat.sq_mod_eight_of_mod_two_eq_one`: the square of an odd number is `1` modulo `8`;
* `Nat.coprime_sub_one_self`: `a - 1` and `a` are coprime;
* `Nat.coprime_pow_of_dvd_sub_one`: `q ^ e` is coprime to every divisor of `q - 1`;
* `Nat.odd_two_pow_sub_one`: `2 ^ n - 1` is odd for `n ≥ 1`;
* `Nat.three_pow_mod_twentyFour_of_odd`: `3 ^ k ≡ 3 (mod 24)` for odd `k`.
-/

namespace Nat

theorem sq_mod_eight_of_mod_two_eq_one {a : ℕ} (ha : a % 2 = 1) : a ^ 2 % 8 = 1 := by
  rw [Nat.pow_mod]
  have : a % 8 < 8 := Nat.mod_lt _ (by norm_num)
  interval_cases h : a % 8 <;> omega

theorem coprime_sub_one_self {a : ℕ} (ha : 1 ≤ a) : Nat.Coprime (a - 1) a := by
  obtain ⟨t, rfl⟩ : ∃ t, a = t + 1 := ⟨a - 1, by omega⟩
  rw [Nat.add_sub_cancel]
  exact Nat.coprime_self_add_right.mpr (Nat.coprime_one_right _)

theorem coprime_pow_of_dvd_sub_one {q a : ℕ} (hq : 1 ≤ q) (ha : a ∣ q - 1) (e : ℕ) :
    (q ^ e).Coprime a := by
  refine Nat.Coprime.pow_left _ (Nat.Coprime.coprime_dvd_right ha ?_)
  rw [Nat.coprime_self_sub_right hq]
  exact Nat.coprime_one_right _

theorem odd_two_pow_sub_one {n : ℕ} (hn : 1 ≤ n) : Odd (2 ^ n - 1) := by
  obtain ⟨k, hk⟩ : Even (2 ^ n) := (Nat.even_pow' (by omega)).mpr even_two
  have : 1 ≤ 2 ^ n := Nat.one_le_two_pow
  exact ⟨k - 1, by omega⟩

theorem three_pow_mod_twentyFour_of_odd {k : ℕ} (hk : Odd k) : 3 ^ k % 24 = 3 := by
  obtain ⟨j, rfl⟩ := hk
  induction j with
  | zero => norm_num
  | succ j ih =>
    rw [show 2 * (j + 1) + 1 = (2 * j + 1) + 2 by ring, pow_add, Nat.mul_mod, ih]
    norm_num

end Nat
