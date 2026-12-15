/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.Basic

/-!
# Arithmetic for the hull clauses of `²G₂(q)` ((A1)–(A3))

`q = 3^(2m+1)`, `s = 3^(m+1)`, `qq m = q² − q + 1 = (q + s + 1)(q − s + 1)`. For a prime
`r ∣ qq m` (computations in `ZMod r`, where `q ≢ 0, 1, −1`):

* `r` divides none of `6`, `|M1| = q³(q−1)`, `|M2| = q(q²−1)`, `|M3| = 6(q+1)`;
* `r` divides exactly one of the torus orders `q ± s + 1`, and not the index of that torus;
* (A3) `dvd_qq_of_sub`: if `r` also divides `|²G₂(q₀)|`, `q = q₀^b` with `b` odd, then
  `r ∣ qq j` (if `r ∣ q₀ ∓ 1` then `q ≡ ±1` and `qq ≡ 1, 3`).
-/

namespace CDCompact.ReeRep

open CDCompact.RankOne

/-- `q² − q + 1` for `q = 3^(2m+1)`. -/
def qq (m : ℕ) : ℕ := (3 ^ (2 * m + 1)) ^ 2 - 3 ^ (2 * m + 1) + 1

section Generic

variable {q r : ℕ}

lemma cast_sq_sub (R : Type*) [CommRing R] (q : ℕ) :
    (((q ^ 2 - q + 1 : ℕ)) : R) = (q : R) ^ 2 - q + 1 := by
  rw [Nat.cast_add, Nat.cast_sub (Nat.le_self_pow two_ne_zero q)]
  push_cast; ring

/-- The basic facts for a prime `r ∣ q² − q + 1`, `3 ∣ q`. -/
structure QQPrime (q r : ℕ) : Prop where
  prime : r.Prime
  dvd : r ∣ q ^ 2 - q + 1
  three_dvd : 3 ∣ q
  odd : q % 2 = 1

namespace QQPrime

variable (Z : QQPrime q r)
include Z

lemma fact : Fact r.Prime := ⟨Z.prime⟩

lemma eq_zero : ((q : ZMod r)) ^ 2 - q + 1 = 0 := by
  rw [← cast_sq_sub, ZMod.natCast_eq_zero_iff]; exact Z.dvd

lemma ne_two : r ≠ 2 := by
  rintro rfl
  have h := Z.dvd
  have h1 : q ^ 2 % 2 = 1 := by rw [Nat.pow_mod, Z.odd]
  have h2 := Nat.le_self_pow two_ne_zero q
  have h3 := Z.odd
  generalize q ^ 2 = Q at h h1 h2
  omega

lemma ne_three : r ≠ 3 := by
  rintro rfl
  have h := Z.dvd
  obtain ⟨c, hc⟩ := Z.three_dvd
  have h2 : 3 ∣ q ^ 2 := Dvd.dvd.pow Z.three_dvd two_ne_zero
  have h4 := Nat.le_self_pow two_ne_zero q
  obtain ⟨d, hd⟩ := h2
  generalize q ^ 2 = Q at h hd h4
  omega

lemma x_ne_zero : (q : ZMod r) ≠ 0 := by
  have := Z.fact
  intro h; have h0 := Z.eq_zero; rw [h] at h0; norm_num at h0

lemma x_ne_one : (q : ZMod r) ≠ 1 := by
  have := Z.fact
  intro h; have h0 := Z.eq_zero; rw [h] at h0; norm_num at h0

lemma two_ne_zero' : (2 : ZMod r) ≠ 0 := by
  intro h
  have : ((2 : ℕ) : ZMod r) = 0 := by exact_mod_cast h
  rw [ZMod.natCast_eq_zero_iff] at this
  exact Z.ne_two ((Nat.prime_dvd_prime_iff_eq Z.prime Nat.prime_two).mp this)

lemma three_ne_zero' : (3 : ZMod r) ≠ 0 := by
  intro h
  have : ((3 : ℕ) : ZMod r) = 0 := by exact_mod_cast h
  rw [ZMod.natCast_eq_zero_iff] at this
  exact Z.ne_three ((Nat.prime_dvd_prime_iff_eq Z.prime Nat.prime_three).mp this)

lemma x_add_one_ne_zero : (q : ZMod r) + 1 ≠ 0 := by
  intro h
  have hx : (q : ZMod r) = -1 := eq_neg_of_add_eq_zero_left h
  have := Z.eq_zero
  rw [hx] at this
  apply Z.three_ne_zero'
  linear_combination this

lemma six_ne_zero' : (6 : ZMod r) ≠ 0 := by
  have := Z.fact
  rw [show (6 : ZMod r) = 2 * 3 by norm_num]
  exact mul_ne_zero Z.two_ne_zero' Z.three_ne_zero'

lemma not_dvd_six : ¬ r ∣ 6 := by
  intro h
  apply Z.six_ne_zero'
  have := (ZMod.natCast_eq_zero_iff 6 r).mpr h
  exact_mod_cast this

lemma not_dvd_two : ¬ r ∣ 2 := fun h => Z.not_dvd_six (h.trans (by norm_num))

lemma not_dvd_three : ¬ r ∣ 3 := fun h => Z.not_dvd_six (h.trans (by norm_num))

lemma one_le : 1 ≤ q := by
  rcases Nat.eq_zero_or_pos q with h | h
  · have := Z.odd; omega
  · exact h

lemma not_dvd_M1 : ¬ r ∣ q ^ 3 * (q - 1) := by
  have := Z.fact
  intro h
  rw [← ZMod.natCast_eq_zero_iff] at h
  push_cast [Z.one_le] at h
  rcases mul_eq_zero.mp h with h | h
  · exact Z.x_ne_zero (pow_eq_zero_iff (by norm_num) |>.mp h)
  · exact Z.x_ne_one (sub_eq_zero.mp h)

lemma not_dvd_M2 : ¬ r ∣ q * (q ^ 2 - 1) := by
  have := Z.fact
  intro h
  rw [← ZMod.natCast_eq_zero_iff] at h
  push_cast [Nat.one_le_pow 2 q Z.one_le] at h
  rcases mul_eq_zero.mp h with h | h
  · exact Z.x_ne_zero h
  · have : ((q : ZMod r) - 1) * ((q : ZMod r) + 1) = 0 := by linear_combination h
    rcases mul_eq_zero.mp this with h | h
    · exact Z.x_ne_one (sub_eq_zero.mp h)
    · exact Z.x_add_one_ne_zero h

lemma not_dvd_M3 : ¬ r ∣ 6 * (q + 1) := by
  have := Z.fact
  intro h
  rw [← ZMod.natCast_eq_zero_iff] at h
  push_cast at h
  rcases mul_eq_zero.mp h with h | h
  · exact Z.six_ne_zero' h
  · exact Z.x_add_one_ne_zero h

end QQPrime

end Generic

/-! ### The concrete `q = 3^(2m+1)` -/

lemma qPrime_of {m r : ℕ} (hr : r.Prime) (h : r ∣ qq m) : QQPrime (3 ^ (2 * m + 1)) r where
  prime := hr
  dvd := h
  three_dvd := dvd_pow_self 3 (by omega)
  odd := by rw [Nat.pow_mod]; norm_num

lemma s_le_q (m : ℕ) : 3 ^ (m + 1) ≤ 3 ^ (2 * m + 1) :=
  Nat.pow_le_pow_right (by norm_num) (by omega)

lemma s_sq (m : ℕ) : ((3 : ℤ) ^ (m + 1)) ^ 2 = 3 * (3 : ℤ) ^ (2 * m + 1) := by
  rw [← pow_mul, show (m + 1) * 2 = (2 * m + 1) + 1 by ring, pow_succ]; ring

/-- `q² − q + 1 = (q + s + 1)(q − s + 1)`. -/
lemma qq_eq (m : ℕ) : qq m = (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) *
    (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) := by
  have h := s_sq m
  unfold qq
  zify [Nat.le_self_pow two_ne_zero (3 ^ (2 * m + 1)), s_le_q m]
  linear_combination -h

lemma card_G_eq_plus (m : ℕ) :
    (3 ^ (2 * m + 1)) ^ 3 * ((3 ^ (2 * m + 1)) ^ 3 + 1) * (3 ^ (2 * m + 1) - 1) =
      (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) * ((3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) *
        (3 ^ (2 * m + 1) - 1) * (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1)) := by
  have h := s_sq m
  have h1 : 1 ≤ 3 ^ (2 * m + 1) := Nat.one_le_pow _ _ (by norm_num)
  zify [h1, s_le_q m]
  linear_combination -(((3 : ℤ) ^ (2 * m + 1)) ^ 3 * ((3 : ℤ) ^ (2 * m + 1) + 1) *
    ((3 : ℤ) ^ (2 * m + 1) - 1)) * h

lemma card_G_eq_minus (m : ℕ) :
    (3 ^ (2 * m + 1)) ^ 3 * ((3 ^ (2 * m + 1)) ^ 3 + 1) * (3 ^ (2 * m + 1) - 1) =
      (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) * ((3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) *
        (3 ^ (2 * m + 1) - 1) * (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1)) := by
  rw [card_G_eq_plus m]; ring

section Concrete

variable {m r : ℕ}

lemma cast_minus (R : Type*) [CommRing R] (m : ℕ) :
    (((3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1 : ℕ)) : R) =
      ((3 ^ (2 * m + 1) : ℕ) : R) - ((3 ^ (m + 1) : ℕ) : R) + 1 := by
  rw [Nat.cast_add, Nat.cast_sub (s_le_q m)]; push_cast; ring

/-- A prime of `qq m` divides one of the tori. -/
lemma dvd_tor (hr : r.Prime) (h : r ∣ qq m) :
    r ∣ 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1 ∨ r ∣ 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1 := by
  rw [qq_eq] at h; exact (Nat.Prime.dvd_mul hr).mp h

lemma not_both (hr : r.Prime) (h : r ∣ qq m) (h1 : r ∣ 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1)
    (h2 : r ∣ 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) : False := by
  have Z := qPrime_of hr h
  have := Z.fact
  rw [← ZMod.natCast_eq_zero_iff] at h1 h2
  rw [cast_minus] at h2
  push_cast at h1 h2
  have hs : 2 * ((3 : ZMod r) ^ (m + 1)) = 0 := by linear_combination h1 - h2
  rcases mul_eq_zero.mp hs with h | h
  · exact Z.two_ne_zero' h
  · apply Z.x_add_one_ne_zero
    push_cast
    linear_combination h1 - h

/-- The index of the torus `C₊` is prime to `r ∣ |C₊|`. -/
lemma not_dvd_index_plus (hr : r.Prime) (h : r ∣ qq m)
    (h1 : r ∣ 3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) :
    ¬ r ∣ (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) *
        (3 ^ (2 * m + 1) - 1) * (3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) := by
  have Z := qPrime_of hr h
  intro hd
  rcases (Nat.Prime.dvd_mul hr).mp hd with hd | hd
  · rcases (Nat.Prime.dvd_mul hr).mp hd with hd | hd
    · rcases (Nat.Prime.dvd_mul hr).mp hd with hd | hd
      · exact Z.not_dvd_M1 (Dvd.dvd.mul_right hd _)
      · exact Z.not_dvd_M3 (Dvd.dvd.mul_left hd _)
    · exact Z.not_dvd_M1 (Dvd.dvd.mul_left hd _)
  · exact not_both hr h h1 hd

lemma not_dvd_index_minus (hr : r.Prime) (h : r ∣ qq m)
    (h1 : r ∣ 3 ^ (2 * m + 1) - 3 ^ (m + 1) + 1) :
    ¬ r ∣ (3 ^ (2 * m + 1)) ^ 3 * (3 ^ (2 * m + 1) + 1) *
        (3 ^ (2 * m + 1) - 1) * (3 ^ (2 * m + 1) + 3 ^ (m + 1) + 1) := by
  have Z := qPrime_of hr h
  intro hd
  rcases (Nat.Prime.dvd_mul hr).mp hd with hd | hd
  · rcases (Nat.Prime.dvd_mul hr).mp hd with hd | hd
    · rcases (Nat.Prime.dvd_mul hr).mp hd with hd | hd
      · exact Z.not_dvd_M1 (Dvd.dvd.mul_right hd _)
      · exact Z.not_dvd_M3 (Dvd.dvd.mul_left hd _)
    · exact Z.not_dvd_M1 (Dvd.dvd.mul_left hd _)
  · exact not_both hr h hd h1

/-- **(A3)**: a prime of `qq m` dividing `|²G₂(q₀)|` (`q = q₀^b`, `b` odd) divides `qq j`. -/
lemma dvd_qq_of_sub {j : ℕ} (hj : IsReeSubIndex m j) (hr : r.Prime) (h : r ∣ qq m)
    (h' : r ∣ (3 ^ (2 * j + 1)) ^ 3 * ((3 ^ (2 * j + 1)) ^ 3 + 1) * (3 ^ (2 * j + 1) - 1)) :
    r ∣ qq j := by
  have Z := qPrime_of hr h
  have := Z.fact
  obtain ⟨⟨b, hb⟩, -⟩ := hj
  have hb0 : b ≠ 0 := by rintro rfl; omega
  have hbodd : Odd b := (Nat.odd_mul.mp (hb ▸ odd_two_mul_add_one m)).2
  have h1 : 1 ≤ 3 ^ (2 * j + 1) := Nat.one_le_pow _ _ (by norm_num)
  rw [← ZMod.natCast_eq_zero_iff] at h'
  push_cast [h1] at h'
  unfold qq
  rw [← ZMod.natCast_eq_zero_iff, cast_sq_sub]
  push_cast
  have hx : ((3 ^ (2 * m + 1) : ℕ) : ZMod r) = ((3 : ZMod r) ^ (2 * j + 1)) ^ b := by
    push_cast; rw [hb, pow_mul]
  set y : ZMod r := (3 : ZMod r) ^ (2 * j + 1) with hy
  rcases mul_eq_zero.mp h' with h' | h'
  · rcases mul_eq_zero.mp h' with h' | h'
    · exfalso; apply Z.x_ne_zero
      rw [hx, pow_eq_zero_iff (by norm_num) |>.mp h', zero_pow hb0]
    · have e : y ^ 3 + 1 = (y + 1) * (y ^ 2 - y + 1) := by ring
      rcases mul_eq_zero.mp (e ▸ h') with h' | h'
      · exfalso; apply Z.x_add_one_ne_zero
        rw [hx, eq_neg_of_add_eq_zero_left h', hbodd.neg_one_pow]; ring
      · exact h'
  · exfalso; apply Z.x_ne_one
    rw [hx, sub_eq_zero.mp h', one_pow]

end Concrete

end CDCompact.ReeRep
