/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.RankOneData

/-!
# Arithmetic of `q = 2^k` for `U₃(q)`

* `d = u3d q = gcd(3, q + 1) ∈ {1, 3}`: `u3_d_dvd_three`, `u3_d_pos`, `u3_d_le_three`,
  `u3_d_odd`, `u3_d_eq_one_or_three`, `u3_d_eq_three_iff`;
* cancelling `d` from cardinality equations: `u3_dvd_of_mul_u3d` (for factors coprime to `3`),
  `u3_eq_of_mul_u3d`;
* `u3_not_three_mul_d_dvd`: `3d ∤ q² − q + 1`, i.e. `3 ∤ |M5C|` ([OS02, (1)]);
* `u3_bound`: `9 |U₃(q₀)| < q(q² − 1)(q + 1)` when `q₀³ ≤ q` (the coatoms `M1`, `M2` are
  larger than every `M4 j`);
* `IsU3SubIndex` facts: `u3_subIndex_pos`, `u3_subIndex_lt`, `u3_subIndex_cube_le`.
-/

open CDCompact.RankOne

namespace CDCompact.U3EvenRep

/-! ### `d = gcd(3, q + 1)` -/

lemma u3_d_dvd_three (q : ℕ) : u3d q ∣ 3 := Nat.gcd_dvd_left 3 (q + 1)

lemma u3_d_pos (q : ℕ) : 0 < u3d q := Nat.gcd_pos_of_pos_left _ (by norm_num)

lemma u3_d_eq_one_or_three (q : ℕ) : u3d q = 1 ∨ u3d q = 3 :=
  (Nat.dvd_prime Nat.prime_three).mp (u3_d_dvd_three q)

lemma u3_d_le_three (q : ℕ) : u3d q ≤ 3 := Nat.le_of_dvd (by norm_num) (u3_d_dvd_three q)

lemma u3_d_odd (q : ℕ) : Odd (u3d q) := by
  rcases u3_d_eq_one_or_three q with h | h <;> rw [h] <;> decide

lemma u3_d_eq_three_iff (q : ℕ) : u3d q = 3 ↔ 3 ∣ q + 1 := by
  unfold u3d
  constructor
  · intro h; rw [← h]; exact Nat.gcd_dvd_right _ _
  · intro h; exact Nat.gcd_eq_left h

lemma u3_d_eq_one_iff (q : ℕ) : u3d q = 1 ↔ ¬ 3 ∣ q + 1 := by
  rw [← u3_d_eq_three_iff]
  rcases u3_d_eq_one_or_three q with h | h <;> rw [h] <;> decide

lemma u3_coprime_d_two_pow (q a : ℕ) : Nat.Coprime (u3d q) (2 ^ a) :=
  Nat.Coprime.pow_right _ (Nat.Coprime.coprime_dvd_left (u3_d_dvd_three q) (by norm_num))

/-- `m ∣ n·d`, `gcd(m, 3) = 1` ⇒ `m ∣ n`. -/
lemma u3_dvd_of_mul_u3d {m n q : ℕ} (hm : Nat.Coprime m 3) (h : m ∣ n * u3d q) : m ∣ n :=
  (Nat.Coprime.coprime_dvd_right (u3_d_dvd_three q) hm).dvd_of_dvd_mul_right h

lemma u3_eq_of_mul_u3d {n m q : ℕ} (h1 : n * u3d q = m * u3d q) : n = m :=
  Nat.eq_of_mul_eq_mul_right (u3_d_pos q) h1

lemma u3_even_of_mul_u3d {n m q : ℕ} (h : n * u3d q = m) (hm : Even m) : Even n := by
  rw [← h] at hm
  rcases Nat.even_mul.mp hm with h' | h'
  · exact h'
  · exact absurd h' (Nat.not_even_iff_odd.mpr (u3_d_odd q))

lemma u3_odd_of_mul_u3d {n m q : ℕ} (h : n * u3d q = m) (hm : Odd m) : Odd n := by
  rw [← h] at hm
  exact (Nat.odd_mul.mp hm).1

/-! ### `3 ∤ |M5C|` -/

lemma u3_cast_sq_sub (R : Type*) [CommRing R] (q : ℕ) :
    ((q ^ 2 - q + 1 : ℕ) : R) = (q : R) ^ 2 - q + 1 := by
  have h : q ≤ q ^ 2 := by nlinarith
  push_cast [Nat.cast_sub h]
  ring

/-- `3·gcd(3, q+1) ∤ q² − q + 1` (any `q`): if `3 ∣ q + 1` then `q² − q + 1 ≡ 3 (mod 9)`,
otherwise `q² − q + 1 ≢ 0 (mod 3)`. -/
lemma u3_not_three_mul_d_dvd (q : ℕ) : ¬ 3 * u3d q ∣ q ^ 2 - q + 1 := by
  intro h
  by_cases h3 : 3 ∣ q + 1
  · rw [(u3_d_eq_three_iff q).mpr h3] at h
    obtain ⟨m, hm⟩ := h3
    have h9 : ((q ^ 2 - q + 1 : ℕ) : ZMod 9) = 0 :=
      (ZMod.natCast_eq_zero_iff _ 9).mpr (by simpa using h)
    rw [u3_cast_sq_sub] at h9
    have hq : (q : ZMod 9) + 1 = 3 * (m : ZMod 9) := by exact_mod_cast congrArg (Nat.cast) hm
    have key : ∀ a b : ZMod 9, a + 1 = 3 * b → a ^ 2 - a + 1 ≠ 0 := by decide
    exact key _ _ hq h9
  · rw [(u3_d_eq_one_iff q).mpr h3, mul_one] at h
    have h0 : ((q ^ 2 - q + 1 : ℕ) : ZMod 3) = 0 := (ZMod.natCast_eq_zero_iff _ 3).mpr h
    rw [u3_cast_sq_sub] at h0
    have h1 : (q : ZMod 3) + 1 ≠ 0 := by
      intro e
      apply h3
      exact (ZMod.natCast_eq_zero_iff _ 3).mp (by exact_mod_cast e)
    have key : ∀ a : ZMod 3, a + 1 ≠ 0 → a ^ 2 - a + 1 ≠ 0 := by decide
    exact key _ h1 h0

/-! ### Size bounds -/

/-- `9 q₀³(q₀² − 1)(q₀³ + 1) < q(q² − 1)(q + 1)` for `2 ≤ q₀`, `q₀³ ≤ q`. -/
lemma u3_bound {a q : ℕ} (ha : 2 ≤ a) (hq : a ^ 3 ≤ q) :
    9 * (a ^ 3 * (a ^ 2 - 1) * (a ^ 3 + 1)) < q * (q ^ 2 - 1) * (q + 1) := by
  have h6 : a ^ 6 ≤ q ^ 2 := by
    calc a ^ 6 = (a ^ 3) ^ 2 := by ring
      _ ≤ q ^ 2 := Nat.pow_le_pow_left hq 2
  have h1 : a ^ 3 * (a ^ 6 - 1) * (a ^ 3 + 1) ≤ q * (q ^ 2 - 1) * (q + 1) :=
    Nat.mul_le_mul (Nat.mul_le_mul hq (Nat.sub_le_sub_right h6 1)) (by omega)
  have h2 : 9 * (a ^ 2 - 1) < a ^ 6 - 1 := by
    have ha2 : 4 ≤ a ^ 2 := by nlinarith
    have ha6 : a ^ 6 = a ^ 2 * a ^ 2 * a ^ 2 := by ring
    have : 16 * a ^ 2 ≤ a ^ 6 := by
      rw [ha6]; nlinarith
    omega
  have hpos : 0 < a ^ 3 * (a ^ 3 + 1) := by positivity
  calc 9 * (a ^ 3 * (a ^ 2 - 1) * (a ^ 3 + 1)) = (a ^ 3 * (a ^ 3 + 1)) * (9 * (a ^ 2 - 1)) := by
        ring
    _ < (a ^ 3 * (a ^ 3 + 1)) * (a ^ 6 - 1) := Nat.mul_lt_mul_of_pos_left h2 hpos
    _ = a ^ 3 * (a ^ 6 - 1) * (a ^ 3 + 1) := by ring
    _ ≤ _ := h1

/-- `q(q² − 1)(q + 1) ≤ q³(q² − 1)` for `q ≥ 2` (`|M2| ≤ |M1|`). -/
lemma u3_M2_le_M1 {q : ℕ} (hq : 2 ≤ q) : q * (q ^ 2 - 1) * (q + 1) < q ^ 3 * (q ^ 2 - 1) := by
  have h1 : 1 ≤ q ^ 2 - 1 := by
    have : 4 ≤ q ^ 2 := by nlinarith
    omega
  have h2 : q * (q + 1) < q ^ 3 := by
    have : q + 1 < q * q := by nlinarith
    calc q * (q + 1) < q * (q * q) := Nat.mul_lt_mul_of_pos_left this (by omega)
      _ = q ^ 3 := by ring
  calc q * (q ^ 2 - 1) * (q + 1) = (q * (q + 1)) * (q ^ 2 - 1) := by ring
    _ < q ^ 3 * (q ^ 2 - 1) := Nat.mul_lt_mul_of_pos_right h2 (by omega)

lemma u3_four_le_two_pow {k : ℕ} (hk : 2 ≤ k) : 4 ≤ 2 ^ k :=
  calc 4 = 2 ^ 2 := by norm_num
    _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk

/-! ### `q = 2^k` modulo `3` -/

lemma u3_pow_mod_three_even {k : ℕ} (hk : Even k) : 2 ^ k % 3 = 1 := by
  obtain ⟨m, rfl⟩ := hk
  rw [← two_mul, pow_mul, Nat.pow_mod]; norm_num

lemma u3_pow_mod_three_odd {k : ℕ} (hk : Odd k) : 2 ^ k % 3 = 2 := by
  obtain ⟨m, rfl⟩ := hk
  rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]; norm_num

lemma u3_not_three_dvd_succ {k : ℕ} (hk : Even k) : ¬ 3 ∣ 2 ^ k + 1 := by
  have := u3_pow_mod_three_even hk; omega

lemma u3_three_dvd_succ {k : ℕ} (hk : Odd k) : 3 ∣ 2 ^ k + 1 := by
  have := u3_pow_mod_three_odd hk; omega

lemma u3_odd_of_three_dvd_succ {k : ℕ} (h : 3 ∣ 2 ^ k + 1) : Odd k :=
  Nat.not_even_iff_odd.mp fun hk => u3_not_three_dvd_succ hk h

/-- `k` even: `d = 1`. -/
lemma u3_d_even {k : ℕ} (hk : Even k) : u3d (2 ^ k) = 1 :=
  (u3_d_eq_one_iff _).mpr (u3_not_three_dvd_succ hk)

/-! ### Sub-indices -/

lemma u3_subIndex_pos {k j : ℕ} (hk : k ≠ 0) (hj : IsU3SubIndex k j) : 0 < j := by
  rcases Nat.eq_zero_or_pos j with rfl | h
  · exact absurd (zero_dvd_iff.mp hj.1) hk
  · exact h

lemma u3_subIndex_mul {k j : ℕ} (hj : IsU3SubIndex k j) : j * (k / j) = k :=
  Nat.mul_div_cancel' hj.1

lemma u3_subIndex_three_le {k j : ℕ} (hj : IsU3SubIndex k j) : 3 ≤ k / j := by
  have := hj.2.1.two_le
  have := hj.2.2
  omega

/-- `q₀³ ≤ q` for `q₀ = 2^j`, `q = 2^k`, `k/j ≥ 3`. -/
lemma u3_subIndex_cube_le {k j : ℕ} (hj : IsU3SubIndex k j) : (2 ^ j) ^ 3 ≤ 2 ^ k := by
  rw [← pow_mul]
  apply Nat.pow_le_pow_right (by norm_num)
  have h := u3_subIndex_mul hj
  have h3 := u3_subIndex_three_le hj
  calc j * 3 ≤ j * (k / j) := Nat.mul_le_mul_left _ h3
    _ = k := h

lemma u3_subIndex_lt {k j : ℕ} (hk : k ≠ 0) (hj : IsU3SubIndex k j) : j < k := by
  have hj0 := u3_subIndex_pos hk hj
  have h := u3_subIndex_mul hj
  have h3 := u3_subIndex_three_le hj
  calc j < j * 3 := by omega
    _ ≤ j * (k / j) := Nat.mul_le_mul_left _ h3
    _ = k := h

end CDCompact.U3EvenRep
