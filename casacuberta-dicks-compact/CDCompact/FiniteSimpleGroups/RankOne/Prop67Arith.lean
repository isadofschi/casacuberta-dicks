/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.Shared.NumberTheory.Zsigmondy

/-!
# Arithmetic for [OS02, Prop. 6.7]

`q = 3^(2m+1)`, `s = 3^(m+1)` (`s² = 3q`), so `q² - q + 1 = (q + s + 1)(q - s + 1)`.
A Zsigmondy prime `p` of `3^{6(2m+1)} - 1` (`ZPrime m p`: `p ∣ q⁶ - 1`, `p ∤ 3^i - 1` for
`0 < i < 6(2m+1)`) divides `q + s + 1` or `q - s + 1` (`ZPrime.tor`), and does not divide the
orders of `M1, M2, M3`, of the other `M4`, of any `²G₂(q₀)` with `q₀ < q` (`ZPrime.nd_*`), nor
`q^i - 1` for `1 ≤ i ≤ 5`. Also parity and `(|C|, 6) = 1` for the tori.
-/

namespace CDCompact.RankOne.Ree67

/-- A primitive prime divisor of `3^{6(2m+1)} - 1` (Zsigmondy). -/
structure ZPrime (m p : ℕ) : Prop where
  prime : p.Prime
  dvd : p ∣ 3 ^ (6 * (2 * m + 1)) - 1
  nd : ∀ i, 0 < i → i < 6 * (2 * m + 1) → ¬ p ∣ 3 ^ i - 1

lemma exists_zprime (m : ℕ) : ∃ p, ZPrime m p := by
  obtain ⟨p, hp, hdvd, hmin⟩ := Nat.exists_prime_dvd_pow_sub_one_primitive (a := 3)
    (n := 6 * (2 * m + 1)) (by norm_num) (by omega)
    (by intro h; simp at h)
  exact ⟨p, hp, hdvd, fun i hi hlt => hmin i hi hlt⟩

lemma three_pow_mod_two (n : ℕ) : 3 ^ n % 2 = 1 := by
  rw [Nat.pow_mod]; norm_num

lemma three_pow_mod_three {n : ℕ} (hn : 0 < n) : 3 ^ n % 3 = 0 :=
  Nat.mod_eq_zero_of_dvd (dvd_pow_self 3 hn.ne')

lemma s_le_q (m : ℕ) : 3 ^ (m + 1) ≤ 3 ^ (2 * m + 1) :=
  Nat.pow_le_pow_right (by norm_num) (by omega)

lemma one_le_three_pow (n : ℕ) : 1 ≤ 3 ^ n := Nat.one_le_pow _ _ (by norm_num)

/-- The tori orders are prime to `6`. -/
lemma coprime_six_plus (m : ℕ) : Nat.Coprime (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) 6 := by
  have h1 := three_pow_mod_two (2 * m + 1)
  have h2 := three_pow_mod_two (m + 1)
  have h3 := three_pow_mod_three (n := 2 * m + 1) (by omega)
  have h4 := three_pow_mod_three (n := m + 1) (by omega)
  rw [show (6 : ℕ) = 2 * 3 by norm_num]
  refine Nat.Coprime.mul_right ?_ ?_
  · exact (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega)))
  · exact (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr (by omega)))

lemma coprime_six_minus (m : ℕ) : Nat.Coprime (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) 6 := by
  have h1 := three_pow_mod_two (2 * m + 1)
  have h2 := three_pow_mod_two (m + 1)
  have h3 := three_pow_mod_three (n := 2 * m + 1) (by omega)
  have h4 := three_pow_mod_three (n := m + 1) (by omega)
  have h5 := s_le_q m
  rw [show (6 : ℕ) = 2 * 3 by norm_num]
  refine Nat.Coprime.mul_right ?_ ?_
  · exact (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega)))
  · exact (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr (by omega)))

namespace ZPrime

variable {m p : ℕ} (Z : ZPrime m p)
include Z

lemma not_dvd_pow3 (n : ℕ) : ¬ p ∣ 3 ^ n := by
  intro h
  have h3 := Z.prime.dvd_of_dvd_pow h
  have : p = 3 := (Nat.prime_dvd_prime_iff_eq Z.prime Nat.prime_three).mp h3
  subst this
  have h1 := three_pow_mod_three (n := 6 * (2 * m + 1)) (by omega)
  have h2 := one_le_three_pow (6 * (2 * m + 1))
  have h4 := Z.dvd
  generalize 3 ^ (6 * (2 * m + 1)) = x at h1 h2 h4
  omega

lemma ne_two : p ≠ 2 := by
  rintro rfl
  exact Z.nd 1 one_pos (by omega) (by norm_num)

lemma ne_three : p ≠ 3 := by
  rintro rfl
  exact Z.not_dvd_pow3 1 (by norm_num)

lemma not_dvd_six : ¬ p ∣ 6 := by
  intro h
  rw [show (6 : ℕ) = 2 * 3 by norm_num] at h
  rcases (Nat.Prime.dvd_mul Z.prime).mp h with h | h
  · exact Z.ne_two ((Nat.prime_dvd_prime_iff_eq Z.prime Nat.prime_two).mp h)
  · exact Z.ne_three ((Nat.prime_dvd_prime_iff_eq Z.prime Nat.prime_three).mp h)

/-- Transfer from `ℤ`. -/
lemma nd_int {n : ℕ} (h0 : 0 < n) (hn : n < 6 * (2 * m + 1)) : ¬ (p : ℤ) ∣ (3 : ℤ) ^ n - 1 := by
  intro h
  have e : (((3 ^ n - 1 : ℕ)) : ℤ) = (3 : ℤ) ^ n - 1 := by
    push_cast [one_le_three_pow n]; ring
  rw [← e] at h
  exact Z.nd n h0 hn (Int.natCast_dvd_natCast.mp h)

lemma prime_int : Prime (p : ℤ) := Nat.prime_iff_prime_int.mp Z.prime

/-- `p` divides one of the two tori `q ± s + 1`. -/
lemma tor : p ∣ 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨ p ∣ 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1 := by
  set Q : ℤ := (3 : ℤ) ^ (2 * m + 1)
  set S : ℤ := (3 : ℤ) ^ (m + 1)
  have hS : S * S = 3 * Q := by
    simp only [S, Q, ← pow_add]
    rw [show m + 1 + (m + 1) = (2 * m + 1) + 1 by omega, pow_succ]; ring
  have hid : Q ^ 6 - 1 = (Q ^ 3 - 1) * (Q + 1) * (Q + S + 1) * (Q - S + 1) := by
    linear_combination (Q ^ 3 - 1) * (Q + 1) * hS
  have hd : (p : ℤ) ∣ Q ^ 6 - 1 := by
    have e : (((3 ^ (6 * (2 * m + 1)) - 1 : ℕ)) : ℤ) = Q ^ 6 - 1 := by
      push_cast [one_le_three_pow (6 * (2 * m + 1))]
      simp only [Q, ← pow_mul]; ring_nf
    rw [← e]; exact Int.natCast_dvd_natCast.mpr Z.dvd
  rw [hid] at hd
  have hP := Z.prime_int
  rcases hP.dvd_or_dvd hd with hd | hd
  · rcases hP.dvd_or_dvd hd with hd | hd
    · rcases hP.dvd_or_dvd hd with hd | hd
      · exfalso
        refine Z.nd_int (n := 3 * (2 * m + 1)) (by omega) (by omega) ?_
        simpa [Q, ← pow_mul, mul_comm] using hd
      · exfalso
        refine Z.nd_int (n := 2 * (2 * m + 1)) (by omega) (by omega) ?_
        have : (3 : ℤ) ^ (2 * (2 * m + 1)) - 1 = (Q + 1) * (Q - 1) := by
          simp only [Q, mul_comm 2, pow_mul]; ring
        rw [this]; exact dvd_mul_of_dvd_left hd _
    · left
      have e : (((3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 : ℕ)) : ℤ) = Q + S + 1 := by push_cast; rfl
      rw [← e] at hd
      exact Int.natCast_dvd_natCast.mp hd
  · right
    have e : (((3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1 : ℕ)) : ℤ) = Q - S + 1 := by
      push_cast [s_le_q m]; rfl
    rw [← e] at hd
    exact Int.natCast_dvd_natCast.mp hd

lemma nd_q_pow {i : ℕ} (h1 : 1 ≤ i) (h5 : i ≤ 5) : ¬ p ∣ (3 ^ (2 * m + 1)) ^ i - 1 := by
  rw [← pow_mul]
  exact Z.nd _ (by positivity) (by nlinarith)

lemma nd_M1 : ¬ p ∣ (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) - 1) := by
  intro h
  rcases (Nat.Prime.dvd_mul Z.prime).mp h with h | h
  · rw [← pow_mul] at h; exact Z.not_dvd_pow3 _ h
  · exact Z.nd _ (by omega) (by omega) h

lemma nd_q_sq : ¬ p ∣ (3 ^ (2 * m + 1)) ^ 2 - 1 := Z.nd_q_pow (i := 2) (by norm_num) (by norm_num)

lemma nd_M2 : ¬ p ∣ 3 ^ (2 * m + 1) * ((3 ^ (2 * m + 1)) ^ 2 - 1) := by
  intro h
  rcases (Nat.Prime.dvd_mul Z.prime).mp h with h | h
  · exact Z.not_dvd_pow3 _ h
  · exact Z.nd_q_sq h

lemma nd_q_add_one : ¬ p ∣ 3 ^ (2 * m + 1) + 1 := by
  intro h
  apply Z.nd_q_sq
  have e : (3 ^ (2 * m + 1)) ^ 2 - 1 = (3 ^ (2 * m + 1) + 1) * (3 ^ (2 * m + 1) - 1) := by
    have := one_le_three_pow (2 * m + 1)
    zify [this, Nat.one_le_pow 2 _ (one_le_three_pow (2 * m + 1))]
    ring
  rw [e]; exact dvd_mul_of_dvd_left h _

lemma nd_M3 : ¬ p ∣ 6 * (3 ^ (2 * m + 1) + 1) := by
  intro h
  rcases (Nat.Prime.dvd_mul Z.prime).mp h with h | h
  · exact Z.not_dvd_six h
  · exact Z.nd_q_add_one h

lemma not_both (h1 : p ∣ 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1)
    (h2 : p ∣ 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) : False := by
  have hsq := s_le_q m
  have h3 := Nat.dvd_sub h1 h2
  rw [show 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 - (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) =
    2 * 3 ^ (m + 1) by omega] at h3
  rcases (Nat.Prime.dvd_mul Z.prime).mp h3 with h | h
  · exact Z.ne_two ((Nat.prime_dvd_prime_iff_eq Z.prime Nat.prime_two).mp h)
  · exact Z.not_dvd_pow3 _ h

lemma nd_Mm (h : p ∣ 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) :
    ¬ p ∣ 6 * (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) := by
  intro h'
  rcases (Nat.Prime.dvd_mul Z.prime).mp h' with h' | h'
  · exact Z.not_dvd_six h'
  · exact Z.not_both h h'

lemma nd_Mp (h : p ∣ 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) :
    ¬ p ∣ 6 * (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) := by
  intro h'
  rcases (Nat.Prime.dvd_mul Z.prime).mp h' with h' | h'
  · exact Z.not_dvd_six h'
  · exact Z.not_both h' h

omit Z in
lemma lt_of_sub {j : ℕ} (hj : IsReeSubIndex m j) : 2 * j + 1 < 2 * m + 1 := by
  have := hj.2
  omega

lemma nd_M5 {j : ℕ} (hj : IsReeSubIndex m j) :
    ¬ p ∣ (3 ^ (2 * j + 1)) ^ 3 * ((3 ^ (2 * j + 1)) ^ 3 + 1) * (3 ^ (2 * j + 1) - 1) := by
  have hlt := ZPrime.lt_of_sub hj
  intro h
  rcases (Nat.Prime.dvd_mul Z.prime).mp h with h | h
  · rcases (Nat.Prime.dvd_mul Z.prime).mp h with h | h
    · rw [← pow_mul] at h; exact Z.not_dvd_pow3 _ h
    · refine Z.nd_int (n := 6 * (2 * j + 1)) (by omega) (by omega) ?_
      have e : (3 : ℤ) ^ (6 * (2 * j + 1)) - 1 =
          (((3 ^ (2 * j + 1)) ^ 3 + 1 : ℕ) : ℤ) * ((3 : ℤ) ^ (3 * (2 * j + 1)) - 1) := by
        push_cast
        rw [show 6 * (2 * j + 1) = 3 * (2 * j + 1) + 3 * (2 * j + 1) by ring, pow_add,
          show 3 * (2 * j + 1) = (2 * j + 1) * 3 by ring, pow_mul]
        ring
      rw [e]; exact dvd_mul_of_dvd_left (Int.natCast_dvd_natCast.mpr h) _
  · exact Z.nd _ (by omega) (by omega) h

end ZPrime

end CDCompact.RankOne.Ree67
