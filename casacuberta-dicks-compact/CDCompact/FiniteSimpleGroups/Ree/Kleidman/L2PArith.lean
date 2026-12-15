/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Rep.HullArith

/-!
# `reeSocleL2PCase`: arithmetic

For `q = 3ⁿ`,
`n = 2m+1`:

* `odd_and_mod_of_pow_mod`: `p^f ≡ ±3 (mod 8)` ⇒ `f` odd and `p ≡ ±3 (mod 8)`;
* `thirteen_not_dvd_qq`: `13 ∤ q² − q + 1` (`3³ ≡ 1 (mod 13)`);
* `not_dvd_three_pow_add_one`: `11, 13, 29 ∤ 3ⁿ + 1` for `n` odd;
* `exists_o`: the odd number `o` with `2o ∣ p − 1` and `p ∈ {2o+1, 4o+1}` (`p ≡ ±3 (mod 8)`);
* `p_cases_of_o_le`: `o ≤ 7` ⇒ `p ∈ {11, 13, 29}`; `p_eq_13_of_o_eq_3`.
-/

namespace CDCompact.ReeKleidman.L2P

open CDCompact.ReeRep

/-- Residues of `a^k b` modulo `M` stay in a set `S` closed under multiplication by `a`. -/
lemma pow_mul_mod_mem (a b M : ℕ) (S : Finset ℕ) (h0 : b % M ∈ S)
    (hstep : ∀ r ∈ S, a * r % M ∈ S) : ∀ k, a ^ k * b % M ∈ S := by
  intro k
  induction k with
  | zero => simpa using h0
  | succ k ih =>
    have := hstep _ ih
    rwa [Nat.mul_mod, Nat.mod_mod, ← Nat.mul_mod, ← mul_assoc, ← pow_succ'] at this

lemma three_pow_mod_eleven (n : ℕ) : 3 ^ n % 11 ∈ ({1, 3, 9, 5, 4} : Finset ℕ) := by
  simpa using pow_mul_mod_mem 3 1 11 {1, 3, 9, 5, 4} (by decide) (by decide) n

lemma three_pow_mod_thirteen (n : ℕ) : 3 ^ n % 13 ∈ ({1, 3, 9} : Finset ℕ) := by
  simpa using pow_mul_mod_mem 3 1 13 {1, 3, 9} (by decide) (by decide) n

lemma three_pow_odd_mod_29 (k : ℕ) :
    3 ^ (2 * k + 1) % 29 ∈ ({3, 27, 11, 12, 21, 15, 19, 26, 2, 18, 17, 8, 14, 10} : Finset ℕ) := by
  have h := pow_mul_mod_mem 9 3 29 {3, 27, 11, 12, 21, 15, 19, 26, 2, 18, 17, 8, 14, 10}
    (by decide) (by decide) k
  rwa [show (9 : ℕ) ^ k * 3 = 3 ^ (2 * k + 1) by rw [pow_succ, pow_mul]; norm_num] at h

/-- `p^f ≡ ±3 (mod 8)` ⇒ `f` odd and `p ≡ ±3 (mod 8)`. -/
lemma odd_and_mod_of_pow_mod {p f : ℕ} (h8 : p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) :
    Odd f ∧ (p % 8 = 3 ∨ p % 8 = 5) := by
  have hsq : p ^ 2 % 8 = 0 ∨ p ^ 2 % 8 = 1 ∨ p ^ 2 % 8 = 4 := by
    rw [Nat.pow_mod]
    have h := Nat.mod_lt p (show 8 > 0 by norm_num)
    generalize p % 8 = r at h ⊢
    interval_cases r <;> decide
  rcases Nat.even_or_odd f with ⟨k, rfl⟩ | ⟨k, rfl⟩
  · exfalso
    have h := pow_mul_mod_mem (p ^ 2 % 8) 1 8 {0, 1, 4} (by decide)
      (by rcases hsq with h | h | h <;> rw [h] <;> decide) k
    rw [← two_mul, pow_mul, Nat.pow_mod] at h8
    simp only [mul_one, Finset.mem_insert, Finset.mem_singleton] at h
    generalize (p ^ 2 % 8) ^ k % 8 = r at h h8
    omega
  · refine ⟨⟨k, rfl⟩, ?_⟩
    rcases Nat.even_or_odd p with hpe | hpo
    · exfalso
      have := (Nat.even_pow.mpr ⟨hpe, by omega⟩ : Even (p ^ (2 * k + 1)))
      rw [Nat.even_iff] at this
      generalize p ^ (2 * k + 1) = Q at this h8
      omega
    · have h1 : p ^ 2 % 8 = 1 := by
        rw [Nat.pow_mod]
        have h := Nat.mod_lt p (show 8 > 0 by norm_num)
        have h2 : p % 8 % 2 = 1 := by rw [Nat.mod_mod_of_dvd _ (by norm_num)]; exact Nat.odd_iff.mp hpo
        generalize p % 8 = r at h h2 ⊢
        interval_cases r <;> simp_all
      have h := pow_mul_mod_mem (p ^ 2 % 8) (p % 8) 8 {p % 8}
        (by simp) (by intro r hr; rw [Finset.mem_singleton] at hr ⊢; rw [hr, h1, one_mul, Nat.mod_mod]) k
      rw [Finset.mem_singleton] at h
      rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod] at h8
      rw [Nat.mod_mul_mod] at h8
      rw [h] at h8
      exact h8

/-- `13 ∤ q² − q + 1`. -/
lemma thirteen_not_dvd_qq (m : ℕ) : ¬ 13 ∣ qq m := by
  intro h
  have hQ := three_pow_mod_thirteen (2 * m + 1)
  have h2 : (3 ^ (2 * m + 1)) ^ 2 % 13 = (3 ^ (2 * m + 1) % 13) ^ 2 % 13 := Nat.pow_mod _ _ _
  have hle : 3 ^ (2 * m + 1) ≤ (3 ^ (2 * m + 1)) ^ 2 := Nat.le_self_pow two_ne_zero _
  unfold qq at h
  simp only [Finset.mem_insert, Finset.mem_singleton] at hQ
  generalize 3 ^ (2 * m + 1) = Q at h h2 hle hQ
  generalize Q ^ 2 = Q2 at h h2 hle
  rcases hQ with h' | h' | h' <;> rw [h'] at h2 <;> norm_num at h2 <;> omega

/-- `11, 13, 29 ∤ 3ⁿ + 1` for `n` odd. -/
lemma not_dvd_three_pow_add_one {n : ℕ} (hn : Odd n) {p : ℕ} (hp : p = 11 ∨ p = 13 ∨ p = 29) :
    ¬ p ∣ 3 ^ n + 1 := by
  intro h
  rcases hp with rfl | rfl | rfl
  · have := three_pow_mod_eleven n
    simp only [Finset.mem_insert, Finset.mem_singleton] at this
    generalize 3 ^ n = Q at this h
    omega
  · have := three_pow_mod_thirteen n
    simp only [Finset.mem_insert, Finset.mem_singleton] at this
    generalize 3 ^ n = Q at this h
    omega
  · obtain ⟨k, rfl⟩ := hn
    have := three_pow_odd_mod_29 k
    simp only [Finset.mem_insert, Finset.mem_singleton] at this
    generalize 3 ^ (2 * k + 1) = Q at this h
    omega

/-- For `p ≡ ±3 (mod 8)`: the odd part `o` of `(p − 1)/2`, with `2o ∣ p − 1`. -/
lemma exists_o {p : ℕ} (h8 : p % 8 = 3 ∨ p % 8 = 5) :
    ∃ o : ℕ, Odd o ∧ 2 * o ∣ p - 1 ∧ (p = 2 * o + 1 ∨ p = 4 * o + 1) := by
  rcases h8 with h | h
  · refine ⟨(p - 1) / 2, ⟨(p - 3) / 4, by omega⟩, ⟨1, by omega⟩, Or.inl (by omega)⟩
  · refine ⟨(p - 1) / 4, ⟨(p - 5) / 8, by omega⟩, ⟨2, by omega⟩, Or.inr (by omega)⟩

/-- `o ≤ 7` ⇒ `p ∈ {11, 13, 29}`. -/
lemma p_cases_of_o_le {p o : ℕ} (hp : p.Prime) (hp7 : 7 ≤ p) (h8 : p % 8 = 3 ∨ p % 8 = 5)
    (ho : Odd o) (hpo : p = 2 * o + 1 ∨ p = 4 * o + 1) (ho7 : o ≤ 7) :
    p = 11 ∨ p = 13 ∨ p = 29 := by
  obtain ⟨j, rfl⟩ := ho
  have : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by omega
  rcases this with rfl | rfl | rfl | rfl <;> rcases hpo with rfl | rfl <;>
    first | omega | (exfalso; norm_num at hp)

/-- `o = 3` ⇒ `p = 13`. -/
lemma p_eq_13_of_o_eq_3 {p : ℕ} (hp7 : 7 ≤ p) (h8 : p % 8 = 3 ∨ p % 8 = 5)
    (hpo : p = 2 * 3 + 1 ∨ p = 4 * 3 + 1) : p = 13 := by
  omega

end CDCompact.ReeKleidman.L2P
