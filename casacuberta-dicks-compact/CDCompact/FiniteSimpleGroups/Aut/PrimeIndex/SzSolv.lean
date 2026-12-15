/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.SzStruct

/-!
# `Sz(q)`: solvable subgroups meeting `S` and `T`; the Frobenius property of `B`

The clauses `solv_unique` and `frobenius` of
`SzFieldAutData`, inside `Sz(q)`.
-/

open Subgroup (conjugateBy)
open TauCeti TauCeti.Suzuki
open CDCompact.Suzuki.Points (nz tor mem_nz)

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open CDCompact.Suzuki

variable {n : ℕ}

theorem orderOf_dvd_card_cj {K : Subgroup (G n)} {g y : G n} (hy : y ∈ conjugateBy g K) :
    orderOf y ∣ Nat.card K := by
  have h := Subgroup.orderOf_dvd_natCard _ hy
  rwa [Subgroup.card_map_of_injective (MulEquiv.injective _)] at h

theorem coprime_q_sub_one_four_mul {m : ℕ} (hm : m ∣ (2 ^ (2 * n + 1)) ^ 2 + 1) :
    Nat.Coprime (2 ^ (2 * n + 1) - 1) (4 * m) := by
  have hodd : Odd (2 ^ (2 * n + 1) - 1) := odd_q_sub_one
  apply Nat.Coprime.mul_right
  · have : (4 : ℕ) = 2 ^ 2 := by norm_num
    rw [this]
    apply Nat.Coprime.pow_right
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_two]
    exact fun h2 => (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr h2)
  · exact (coprime_q_sub_one_q_sq_add_one n).coprime_dvd_right hm

theorem not_le_conj_of_card {K : Subgroup (G n)} {m : ℕ} (hK : Nat.card K = 4 * m)
    (hm : m ∣ (2 ^ (2 * n + 1)) ^ 2 + 1) {H : Subgroup (G n)} {t : G n} (htH : t ∈ H)
    (htT : t ∈ T n) (ht1 : t ≠ 1) {g : G n} (hg : H ≤ conjugateBy g K) : False := by
  have h1 := orderOf_dvd_card_cj (hg htH)
  rw [hK] at h1
  have h2 : orderOf t ∣ 2 ^ (2 * n + 1) - 1 := by
    have := Subgroup.orderOf_dvd_natCard _ htT
    rwa [card_T] at this
  exact ht1 (orderOf_eq_one_iff.mp
    ((Nat.Coprime.coprime_dvd_left h2 (coprime_q_sub_one_four_mul hm)).eq_one_of_dvd h1))

/-- **Solvable subgroups of `Sz(q)` meeting `S` and `T` nontrivially lie in `B`.** -/
theorem le_B_of_solvable (hn : 1 ≤ n) {H : Subgroup (G n)} (hH : Group.IsSolvable H)
    {s t : G n} (hsH : s ∈ H) (hsS : s ∈ S n) (hs1 : s ≠ 1) (htH : t ∈ H) (htT : t ∈ T n)
    (ht1 : t ≠ 1) : H ≤ B n := by
  rcases (toriData hn).subgroups hn H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ |
      ⟨j, hj, -, he⟩
  · exact le_B_of_le_conj hn hsH hsS hs1 hg
  · exact (not_le_conj_N hn hsH hsS hs1 htH htT ht1 hg).elim
  · exact (not_le_conj_of_card ((toriData hn).card_Mp hn)
      ⟨_, Ovoid.plus_minus_mul n⟩ htH htT ht1 hg).elim
  · exact (not_le_conj_of_card ((toriData hn).card_Mm hn)
      ⟨_, (Ovoid.plus_minus_mul n).trans (mul_comm _ _)⟩ htH htT ht1 hg).elim
  · obtain ⟨e⟩ := he
    exact ((not_isSolvable hj) (Group.isSolvable_of_isSolvable_injective
      (f := e.symm.toMonoidHom) e.symm.injective)).elim

/-- `X ≤ B`, `X ∩ S = 1`, `1 ≠ t ∈ X ∩ T` ⟹ `X ≤ T`. -/
theorem le_T_of_frobenius (hn : 1 ≤ n) {X : Subgroup (G n)} (hXB : X ≤ B n)
    (hXS : X ⊓ S n = ⊥) {t : G n} (htX : t ∈ X) (htT : t ∈ T n) (ht1 : t ≠ 1) :
    X ≤ T n := by
  intro x hx
  have hc : x * t * x⁻¹ * t⁻¹ ∈ X ⊓ S n :=
    ⟨X.mul_mem (X.mul_mem (X.mul_mem hx htX) (X.inv_mem hx)) (X.inv_mem htX),
      commutator_mem_S (hXB hx) (T_le_B htT)⟩
  rw [hXS, Subgroup.mem_bot, mul_inv_eq_one] at hc
  have htT' := htT
  rw [T_eq_tor hn] at htT'
  have hxt : x * t * x⁻¹ ∈ tor (sylowS hn) (sylowS' hn) := by rw [hc]; exact htT'
  have hxB := hXB hx
  rw [B_eq_nz hn, mem_nz] at hxB
  rcases Points.fix_or_swap_of_conj_mem (torusData hn) (sylowS'_ne hn).symm htT' ht1 hxt with
    ⟨h1, h2⟩ | ⟨h1, h2⟩
  · rw [T_eq_tor hn]; exact ⟨mem_nz.mpr h1, mem_nz.mpr h2⟩
  · exact absurd (hxB.symm.trans h1) (sylowS'_ne hn).symm

end CDCompact.AutPrimeIndex

end
