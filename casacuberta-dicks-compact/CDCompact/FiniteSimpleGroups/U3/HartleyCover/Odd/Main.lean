/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Diag
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Singer
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Heis

/-!
# (N): normalizers of odd subgroups are listed

`oddNormalizerListed hF hk`, from two cases:

* (N-a) `singerCase` (`Odd/Singer.lean`): `E` elementary abelian, `p ≠ 3`, inside a conjugate of the
  Singer cycle `M5CE`;
* `listed_threeCase` ((N-b)/(N-c) for `p = 3 ∣ q + 1`): `E` elementary abelian `3`-subgroup inside a
  conjugate of `M3E`; the diagonal subcase is `listed_of_le_D3bar`, the non-diagonal one
  `listed_threeCycle` (`Odd/Heis.lean`).

Proof: reduce to `E` elementary abelian (`exists_elemAbelian_normalizer`, Feit–Thompson); by
`prime_cases`, `q ≡ 1`, `q ≡ −1` or `q² − q + 1 ≡ 0 (mod p)`; the corresponding subgroup (`T̄`, `D̄₃`
or `M3E`, `M5CE`) has index prime to `p`, so `E` lies in a conjugate of it
(`IsPGroup.exists_le_conjugateBy_of_not_dvd_index`); the torus cases are `listed_of_le_Tbar`,
`listed_of_le_D3bar`.
-/

open Subgroup (conjugateBy mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

theorem isPGroup_of_elemAbelian {G : Type} [Group G] {p : ℕ} {E : Subgroup G}
    (h : IsElemAbelian p E) : IsPGroup p E :=
  fun x => ⟨1, Subtype.ext (by simpa using h.pow x x.2)⟩

theorem dvd_card_of_elemAbelian {G : Type} [Group G] [Finite G] {p : ℕ} {E : Subgroup G}
    (h : IsElemAbelian p E) (hE : E ≠ ⊥) : p ∣ Nat.card E := by
  haveI : Fact p.Prime := ⟨h.prime⟩
  obtain ⟨n, hn⟩ := (isPGroup_of_elemAbelian h).exists_card_eq
  rcases n with _ | n
  · exact absurd (Subgroup.card_eq_one.mp (by rw [hn, pow_zero])) hE
  · rw [hn, pow_succ]; exact dvd_mul_left _ _

theorem three_mod_nine {q : ℕ} (h : (q : ZMod 3) = -1) :
    ((q ^ 3 * (q - 1) * (q ^ 2 - q + 1) : ℕ) : ZMod 9) = 6 := by
  have h3 : q % 3 = 2 := by
    have e : (q : ZMod 3) = ((2 : ℕ) : ZMod 3) := by rw [h]; decide
    exact (ZMod.natCast_eq_natCast_iff' q 2 3).mp e
  have hq1 : 1 ≤ q := by omega
  have hq2 : q ≤ q ^ 2 := Nat.le_self_pow (by norm_num) q
  push_cast [hq1, hq2]
  rw [← ZMod.natCast_mod q 9]
  have hm : q % 9 % 3 = 2 := by rw [Nat.mod_mod_of_dvd q (by norm_num : 3 ∣ 9)]; exact h3
  have hlt : q % 9 < 9 := Nat.mod_lt _ (by norm_num)
  generalize q % 9 = m at hm hlt ⊢
  interval_cases m <;> first | omega | decide

theorem zmod3_no_root : ∀ r : ZMod 3, r ^ 2 - r + 1 = 0 → r ≠ 1 → r ≠ -1 → False := by decide

include hF hk in
theorem not_three_dvd_index_M3E (h : ((2 ^ k : ℕ) : ZMod 3) = -1) :
    ¬ 3 ∣ (M3E K k hF).index := by
  intro ⟨m, hm⟩
  have e := index_M3E hF hk
  rw [hm] at e
  have h9 := three_mod_nine h
  rw [← e] at h9
  push_cast at h9
  have : (m : ZMod 9) * 18 = 0 := by
    rw [show (18 : ZMod 9) = 0 from rfl, mul_zero]
  rw [show (3 : ZMod 9) * m * 6 = m * 18 by ring, this] at h9
  exact absurd h9 (by decide)

include hF hk in
/-- **(N) for `p = 3 ∣ q + 1`**: an elementary abelian `3`-subgroup `E ≠ 1` inside a conjugate of
`M3E` has a listed normalizer (diagonal subcase: `listed_of_le_D3bar`; non-diagonal subcase:
`listed_threeCycle`). -/
theorem listed_threeCase (E : Subgroup (PSUJ K 2 k)) (g' : PSUJ K 2 k) (hEA : IsElemAbelian 3 E)
    (hE : E ≠ ⊥) (hEg : E ≤ conjugateBy g' (M3E K k hF)) :
    Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k))) := by
  obtain ⟨g, rfl⟩ := proj_surjective g'
  have hm : ∀ x, proj K 2 k x ∈ E → g⁻¹ * x * g ∈ m3t K k hF := fun x hx =>
    lift_le_conj ((center_le_d3t hF (two_pow_ne_two hk)).trans (d3t_le_m3t hF)) hEg hx
  by_cases hd : ∀ x, proj K 2 k x ∈ E → g⁻¹ * x * g ∈ d3t K k hF
  · refine listed_of_le_D3bar hF hk hE (g := g) fun e he => ?_
    obtain ⟨x, rfl⟩ := proj_surjective e
    rw [mem_conjugateBy]
    exact ⟨_, hd x he, by simp [map_mul, map_inv]⟩
  · push Not at hd
    exact listed_threeCycle hF hk E g hEA hE hm hd

include hF hk in
/-- **(N)**: normalizers of nontrivial odd-order subgroups are listed. -/
theorem oddNormalizerListed :
    ∀ P : Subgroup (PSUJ K 2 k), Odd (Nat.card P) → P ≠ ⊥ →
      Listed hF hk (Subgroup.normalizer (P : Set (PSUJ K 2 k))) := by
  intro P hodd hP
  obtain ⟨p, E, hEA, hp2, hE, -, hN⟩ := exists_elemAbelian_normalizer hodd hP
  refine Listed.mono hN ?_
  have : Fact p.Prime := ⟨hEA.prime⟩
  have hpg := isPGroup_of_elemAbelian hEA
  have hpG : p ∣ Nat.card (PSUJ K 2 k) :=
    (dvd_card_of_elemAbelian hEA hE).trans (Subgroup.card_subgroup_dvd_card E)
  have hq := two_pow_ne_two hk
  have hpM : p ∣ ((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1) := by
    have h := card_PSUJ (K := K) hF hq
    have h' : p ∣ (2 ^ k) ^ 3 * (((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1)) := by
      rw [← mul_assoc, ← h]; exact hpG.mul_right _
    rcases (Fact.out : p.Prime).dvd_mul.mp h' with h'' | h''
    · exfalso
      rw [← pow_mul] at h''
      exact hp2 ((Nat.prime_dvd_prime_iff_eq hEA.prime Nat.prime_two).mp
        (hEA.prime.dvd_of_dvd_pow h''))
    · exact h''
  obtain ⟨h1, h2, h3'⟩ := q_facts k
  rcases prime_cases h1 hpM with hr | hr | ⟨hr, hr1, hr2⟩
  · -- `p ∣ q − 1`: the torus
    have hidx : ¬ p ∣ (Tbar K k).index := by
      rw [index_Tbar hF hk]
      apply not_dvd_of_zmod
      push_cast
      push_cast at hr
      rw [hr]
      norm_num
      exact two_ne_zero_zmod hp2
    obtain ⟨g', hg'⟩ := IsPGroup.exists_le_conjugateBy_of_not_dvd_index hpg hidx
    obtain ⟨g, rfl⟩ := proj_surjective g'
    exact listed_of_le_Tbar hF hk hE hg'
  · by_cases hp3 : p = 3
    · -- `p = 3 ∣ q + 1`
      subst hp3
      obtain ⟨g, hg⟩ :=
        IsPGroup.exists_le_conjugateBy_of_not_dvd_index hpg (not_three_dvd_index_M3E hF hk hr)
      exact listed_threeCase hF hk E g hEA hE hg
    · -- `p ∣ q + 1`, `p ≠ 3`: the frame torus
      have hidx : ¬ p ∣ (D3bar K k hF).index := by
        rw [index_D3bar hF hk]
        apply not_dvd_of_zmod
        push_cast [h1, h3']
        push_cast at hr
        rw [hr]
        norm_num
        have h6 : ((6 : ℕ) : ZMod p) ≠ 0 := by
          rw [Ne, ZMod.natCast_eq_zero_iff]
          intro hd
          have : p ∣ 2 * 3 := hd
          rcases (Fact.out : p.Prime).dvd_mul.mp this with h | h
          · exact hp2 ((Nat.prime_dvd_prime_iff_eq hEA.prime Nat.prime_two).mp h)
          · exact hp3 ((Nat.prime_dvd_prime_iff_eq hEA.prime Nat.prime_three).mp h)
        push_cast at h6
        intro h0
        apply h6
        linear_combination h0
      obtain ⟨g', hg'⟩ := IsPGroup.exists_le_conjugateBy_of_not_dvd_index hpg hidx
      obtain ⟨g, rfl⟩ := proj_surjective g'
      exact listed_of_le_D3bar hF hk hE hg'
  · -- `p ∣ q² − q + 1`, `p ∤ q² − 1`: the Singer cycle
    have hp3 : p ≠ 3 := by
      rintro rfl
      exact zmod3_no_root _ hr hr1 hr2
    have hidx : ¬ p ∣ (M5CE K k hF hk).index := by
      rw [index_M5CE hF hk]
      apply not_dvd_of_zmod
      push_cast [h2]
      have hr0 : ((2 ^ k : ℕ) : ZMod p) ≠ 0 := two_pow_ne_zero_zmod hp2 k
      push_cast at hr0 hr1 hr2
      refine mul_ne_zero (mul_ne_zero (pow_ne_zero _ hr0) ?_) ?_
      · intro h0
        have : ((2 : ZMod p) ^ k - 1) * ((2 : ZMod p) ^ k + 1) = 0 := by
          linear_combination h0
        rcases mul_eq_zero.mp this with h | h
        · exact hr1 (sub_eq_zero.mp h)
        · exact hr2 (eq_neg_of_add_eq_zero_left h)
      · intro h0
        exact hr2 (eq_neg_of_add_eq_zero_left h0)
    obtain ⟨g, hg⟩ := IsPGroup.exists_le_conjugateBy_of_not_dvd_index hpg hidx
    exact singerCase hF hk p E g hEA hp3 hE hg

end CDCompact.HartleyCover
