/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4Def

/-!
# Arithmetic for the subfield lemmas SN2 and M4Listed

* `exists_pow_eq_of_pow_eq_one`: in a cyclic group of order divisible by `a * b`, every `z` with
  `z ^ a = 1` is `e ^ b` for some `e` with `e ^ (a * b) = 1` (used for the norm `F₀ → F_{q₀}`).
* `pow_eq_one_of_coprime`: `u ^ (3m) = 1`, `u ^ (m r) = 1`, `gcd(3, r) = 1` give `u ^ m = 1`.
* `coprime_ratio`: for `IsU3SubIndex k j` outside the `PGU` case (`¬ (k/j = 3 ∧ d = 3)`),
  `2^k + 1 = (2^j + 1) r` with `gcd(3, r) = 1`. (For `j` odd, `r ≡ k/j (mod 3)`.)
-/

open CDCompact.U3EvenConcrete CDCompact.RankOne

namespace CDCompact.HartleyCover

theorem exists_pow_eq_of_pow_eq_one {G : Type*} [Group G] [IsCyclic G] [Finite G] {a b : ℕ}
    (ha : 0 < a) (hab : a * b ∣ Nat.card G) {z : G} (hz : z ^ a = 1) :
    ∃ e : G, e ^ (a * b) = 1 ∧ e ^ b = z := by
  obtain ⟨g, hg⟩ := IsCyclic.exists_ofOrder_eq_natCard (α := G)
  have htop : Subgroup.zpowers g = ⊤ :=
    Subgroup.eq_top_of_card_eq _ (by rw [Nat.card_zpowers, hg])
  have hz' : z ∈ Submonoid.powers g := by
    rw [mem_powers_iff_mem_zpowers, htop]; exact Subgroup.mem_top z
  obtain ⟨t, rfl⟩ := hz'
  have h1 : Nat.card G ∣ t * a := by
    rw [← hg, orderOf_dvd_iff_pow_eq_one, pow_mul, hz]
  have hbt : b ∣ t := by
    have : a * b ∣ a * t := by rw [mul_comm a t]; exact hab.trans h1
    exact Nat.dvd_of_mul_dvd_mul_left ha this
  obtain ⟨s, rfl⟩ := hbt
  refine ⟨g ^ s, ?_, ?_⟩
  · rw [← pow_mul, show s * (a * b) = b * s * a by ring, ← orderOf_dvd_iff_pow_eq_one, hg]
    exact h1
  · rw [← pow_mul, mul_comm]

theorem pow_eq_one_of_coprime {M : Type*} [Monoid M] {u : M} {m r : ℕ} (h3 : u ^ (3 * m) = 1)
    (hn : u ^ (m * r) = 1) (hc : Nat.Coprime 3 r) : u ^ m = 1 := by
  rw [← orderOf_dvd_iff_pow_eq_one] at h3 hn ⊢
  have := Nat.dvd_gcd h3 hn
  rwa [mul_comm 3 m, Nat.gcd_mul_left, hc, mul_one] at this

theorem exists_ratio_mod_three {x : ℤ} (hx : (x : ZMod 3) = 2) (t : ℕ) :
    ∃ R : ℤ, x ^ (2 * t + 1) + 1 = (x + 1) * R ∧ (R : ZMod 3) = 2 * t + 1 := by
  induction t with
  | zero => exact ⟨1, by ring, by simp⟩
  | succ t ih =>
    obtain ⟨R, hR, hR3⟩ := ih
    refine ⟨x ^ 2 * R - x + 1, ?_, ?_⟩
    · have e : x ^ (2 * (t + 1) + 1) = x ^ 2 * x ^ (2 * t + 1) := by ring
      rw [e]
      linear_combination x ^ 2 * hR
    · have h3 : (3 : ZMod 3) = 0 := by decide
      push_cast
      rw [hx, hR3]
      linear_combination (2 * (t : ZMod 3)) * h3

/-- For `IsU3SubIndex k j` outside the `PGU` case, `2^k + 1 = (2^j + 1) r` with `gcd(3, r) = 1`. -/
theorem coprime_ratio {k j : ℕ} (h : IsU3SubIndex k j) (hn : ¬ (k / j = 3 ∧ u3d (2 ^ k) = 3)) :
    ∃ r, 2 ^ k + 1 = (2 ^ j + 1) * r ∧ Nat.Coprime 3 r := by
  set p := k / j with hp
  have hk : k = j * p := (Nat.mul_div_cancel' h.1).symm
  have hpo : Odd p := subIdx_odd h
  obtain ⟨r, hr⟩ : 2 ^ j + 1 ∣ 2 ^ k + 1 := by
    rw [hk, pow_mul]; simpa using Odd.nat_add_dvd_pow_add_pow (2 ^ j) 1 hpo
  refine ⟨r, hr, ?_⟩
  rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
  intro h3r
  have h3k : 3 ∣ 2 ^ k + 1 := hr ▸ Dvd.dvd.mul_left h3r _
  by_cases hje : Even j
  · have hke : Even k := (subIdx_even_iff h).1 hje
    have hd := u3d_two_pow k
    rw [if_pos hke] at hd
    unfold u3d at hd
    rw [Nat.gcd_eq_left h3k] at hd
    exact absurd hd (by norm_num)
  · have hjo : Odd j := Nat.not_even_iff_odd.1 hje
    have hko : ¬ Even k := fun he => hje ((subIdx_even_iff h).2 he)
    have hd : u3d (2 ^ k) = 3 := by rw [u3d_two_pow, if_neg hko]
    have hp3 : p ≠ 3 := fun e => hn ⟨e, hd⟩
    obtain ⟨t, ht⟩ := hpo
    have hx : (((2 : ℤ) ^ j : ℤ) : ZMod 3) = 2 := by
      have e := two_pow_mod_three_of_odd hjo
      have e' : ((2 ^ j : ℕ) : ZMod 3) = ((3 * (2 ^ j / 3) + 2 : ℕ) : ZMod 3) := by rw [← e]
      have h3 : (3 : ZMod 3) = 0 := by decide
      push_cast at e' ⊢
      rw [e', h3, zero_mul, zero_add]
    obtain ⟨R, hR, hR3⟩ := exists_ratio_mod_three hx t
    have hRr : R = r := by
      have e1 : ((2 : ℤ) ^ j) ^ (2 * t + 1) + 1 = ((2 : ℤ) ^ j + 1) * r := by
        rw [← pow_mul, ← ht, ← hk]; exact_mod_cast hr
      have : ((2 : ℤ) ^ j + 1) * R = ((2 : ℤ) ^ j + 1) * r := by rw [← hR, e1]
      exact mul_left_cancel₀ (by positivity) this
    have hr0 : (r : ZMod 3) = 0 := (ZMod.natCast_eq_zero_iff r 3).2 h3r
    have hp0 : (p : ZMod 3) = 0 := by
      rw [ht]; push_cast
      rw [← hR3, hRr]; exact_mod_cast hr0
    have h3p : 3 ∣ p := (ZMod.natCast_eq_zero_iff p 3).1 hp0
    exact hp3 ((Nat.prime_dvd_prime_iff_eq Nat.prime_three h.2.1).1 h3p).symm

end CDCompact.HartleyCover
