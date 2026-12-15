/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Subfield
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Explicit
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer

/-!
# The subfield subgroups `M4 j = N(U₃(2^j))`

For `IsU3SubIndex k j` (`k/j` an odd prime), `subSU j ≅ SU₃(2^j)` (`Subfield.lean`) contains the centre.
* if `gcd(k/j, d) = 1`: `M4E j = subSU j Z/Z ≅ U₃(2^j)`;
* if `k/j = d = 3` (`k` odd, `k = 3j`): `M4E j = ⟨subSU j, δ⟩ Z/Z ≅ PGU₃(2^j)`, where
  `δ = diag(λ, λ⁻², λ)` with `λ` of order `3(2^j + 1)`: `λ³ ∈ 𝔽_{4^j}`, `λ ∉ 𝔽_{4^j}`, so `δ`
  normalizes `subSU j` (conjugation multiplies entries by `λ^{±3}`), `δ³ ∈ subSU j`, `δ ∉ subSU j`.

Main results: `card_M4E`, `M4E_iso`, `M4E_pgu`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne

noncomputable section

namespace CDCompact.U3EvenConcrete

/-! ### Arithmetic -/

theorem u3d_two_pow (n : ℕ) : u3d (2 ^ n) = if Even n then 1 else 3 := by
  have h : (2 ^ n + 1) % 3 = if Even n then 2 else 0 := by
    induction n using Nat.strong_induction_on with
    | _ n ih =>
      rcases n with _ | _ | n
      · rfl
      · rfl
      · have := ih n (by omega)
        rw [show 2 ^ (n + 2) + 1 = 3 * 2 ^ n + (2 ^ n + 1) by ring, Nat.add_mod, Nat.mul_mod_right,
          zero_add, Nat.mod_mod, this]
        by_cases he : Even n
        · rw [if_pos he, if_pos (by rw [Nat.even_add_one, Nat.even_add_one, not_not]; exact he)]
        · rw [if_neg he, if_neg (by rw [Nat.even_add_one, Nat.even_add_one, not_not]; exact he)]
  unfold u3d
  rw [Nat.gcd_rec, h]
  split_ifs <;> rfl

theorem subIdx_pos {k j : ℕ} (h : IsU3SubIndex k j) : 0 < j := by
  rcases Nat.eq_zero_or_pos j with h0 | h0
  · subst h0; exact absurd (by simpa using h.2.1) Nat.not_prime_zero
  · exact h0

theorem subIdx_odd {k j : ℕ} (h : IsU3SubIndex k j) : Odd (k / j) :=
  h.2.1.odd_of_ne_two h.2.2

theorem subIdx_even_iff {k j : ℕ} (h : IsU3SubIndex k j) : Even j ↔ Even k := by
  obtain ⟨c, hc⟩ := h.1
  have hc' : k / j = c := by rw [hc, Nat.mul_div_cancel_left _ (subIdx_pos h)]
  have ho := subIdx_odd h
  rw [hc'] at ho
  rw [hc, Nat.even_mul]
  have : ¬ Even c := Nat.not_even_iff_odd.2 ho
  tauto

theorem subIdx_u3d_eq {k j : ℕ} (h : IsU3SubIndex k j) : u3d (2 ^ j) = u3d (2 ^ k) := by
  rw [u3d_two_pow, u3d_two_pow, if_congr (subIdx_even_iff h) rfl rfl]

/-- `gcd(k/j, d) ∈ {1, 3}`, and it is `3` iff `k/j = 3` and `d = 3`. -/
theorem subIdx_gcd_eq {k j : ℕ} (h : IsU3SubIndex k j) :
    Nat.gcd (k / j) (u3d (2 ^ k)) = if k / j = 3 ∧ u3d (2 ^ k) = 3 then 3 else 1 := by
  rw [u3d_two_pow]
  by_cases hk : Even k
  · rw [if_pos hk, if_neg (by norm_num), Nat.gcd_one_right]
  · rw [if_neg hk]
    by_cases h3 : k / j = 3
    · rw [if_pos ⟨h3, rfl⟩, h3]; rfl
    · rw [if_neg (fun h' => h3 h'.1), Nat.Coprime.gcd_eq_one]
      rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
      intro hd
      exact h3 ((Nat.prime_dvd_prime_iff_eq Nat.prime_three h.2.1).1 hd).symm

/-! ### The element `δ` (case `k/j = d = 3`) -/

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)

theorem two_pow_mod_three_of_odd {j : ℕ} (hj : Odd j) : 2 ^ j = 3 * (2 ^ j / 3) + 2 := by
  have h := u3d_two_pow j
  rw [if_neg (Nat.not_even_iff_odd.2 hj)] at h
  have h3 : 3 ∣ 2 ^ j + 1 := by
    have := Nat.gcd_dvd_right 3 (2 ^ j + 1)
    unfold u3d at h; rwa [h] at this
  omega

include hF in
/-- For `k = 3j`, `j` odd: some `λ ∈ μ_{q+1}` with `λ³ ∈ 𝔽_{4^j}`, `λ ∉ 𝔽_{4^j}` (any `λ` of order
`3(2^j + 1)`). -/
theorem exists_pgu_root {j : ℕ} (hkj : k = 3 * j) (hjo : Odd j) :
    ∃ l : Kˣ, l ^ (2 ^ k + 1) = 1 ∧ (l : K) ^ 3 ∈ fixF K (2 * j) ∧ (l : K) ∉ fixF K (2 * j) := by
  set q₀ := 2 ^ j with hq₀
  set s := 2 ^ j / 3
  have hs : q₀ = 3 * s + 2 := two_pow_mod_three_of_odd hjo
  have hq : 2 ^ k + 1 = 3 * (q₀ + 1) * (3 * s ^ 2 + 3 * s + 1) := by
    rw [hkj, pow_mul', ← hq₀, hs]; ring
  have hq0sq : 2 ^ (2 * j) = (q₀ + 1) * (3 * s + 1) + 1 := by
    rw [pow_mul', ← hq₀, hs]; ring
  obtain ⟨g, hg⟩ := IsCyclic.exists_ofOrder_eq_natCard (α := Kˣ)
  have hN : Nat.card Kˣ = (2 ^ k - 1) * (2 ^ k + 1) := by
    rw [CFSG.ClassicalGroups.Unitary.card_units_of_card hF]
    have : 1 ≤ 2 ^ k := Nat.one_le_two_pow
    zify [this, Nat.one_le_pow 2 (2 ^ k) (by omega)]
    ring
  have hmN : 3 * (q₀ + 1) ∣ orderOf g := by
    rw [hg, hN, hq]
    exact Dvd.dvd.mul_left (Dvd.intro _ rfl) _
  have hg0 : orderOf g ≠ 0 := by rw [hg]; exact Nat.card_pos.ne'
  set l := g ^ (orderOf g / (3 * (q₀ + 1)))
  have hl : orderOf l = 3 * (q₀ + 1) := orderOf_pow_orderOf_div hg0 hmN
  refine ⟨l, ?_, ?_, ?_⟩
  · rw [← orderOf_dvd_iff_pow_eq_one, hl, hq]; exact Dvd.intro _ rfl
  · have hl3 : (l ^ 3) ^ (q₀ + 1) = 1 := by rw [← pow_mul, ← hl, pow_orderOf_eq_one]
    have h' : (l ^ 3) ^ (2 ^ (2 * j)) = l ^ 3 := by
      rw [hq0sq, pow_succ, pow_mul, hl3, one_pow, one_mul]
    rw [mem_fixF]
    have := congrArg Units.val h'
    push_cast at this
    exact this
  · intro hmem
    rw [mem_fixF, ← Units.val_pow_eq_pow_val] at hmem
    have h1 : l ^ (2 ^ (2 * j)) = l := Units.ext hmem
    have h2 : l ^ ((q₀ + 1) * (3 * s + 1)) = 1 := by
      rw [hq0sq, pow_succ] at h1
      exact mul_eq_right.1 h1
    have h3 : l ^ ((q₀ + 1) * (3 * (3 * s ^ 2 + 3 * s + 1))) = 1 := by
      rw [← orderOf_dvd_iff_pow_eq_one, hl]
      exact ⟨3 * s ^ 2 + 3 * s + 1, by ring⟩
    set u := l ^ (q₀ + 1)
    have hu1 : u ^ (3 * s + 1) = 1 := by rw [← pow_mul]; exact h2
    have hu2 : u ^ (3 * (3 * s ^ 2 + 3 * s + 1)) = 1 := by rw [← pow_mul]; exact h3
    have hu : u = 1 := by
      have e : 3 * (3 * s ^ 2 + 3 * s + 1) = (3 * s + 1) * (3 * s + 2) + 1 := by ring
      rw [e, pow_succ, pow_mul, hu1, one_pow, one_mul] at hu2
      exact hu2
    have : orderOf l ∣ q₀ + 1 := orderOf_dvd_of_pow_eq_one hu
    rw [hl] at this
    have := Nat.le_of_dvd (by omega) this
    omega

end CDCompact.U3EvenConcrete
