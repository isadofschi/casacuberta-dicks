/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaMaxExc

/-!
# `U₃(2^k)`: coatoms containing an element of order `r ∣ q² − q + 1`, group theory

`x` of odd prime order `r ≠ 3`, `r ∣ q² − q + 1`: `r` divides none of `|M1|, |M2|, |M3|`, and
`r ∤ (2^j)² − 1` (`gm_caseA_arith`); so every even order coatom containing `x` is a `G`-conjugate
of some `M4 j` with `k/j ≠ 3` and `r ∣ (2^j)³ + 1` (`gm_caseA_vertex`).

The condition (1♮) for `F = MAX` (`gamma_max_of`) is in `OS/S6/U3EvenRep/GammaMax.lean`.
-/

open Subgroup (card_conjugateBy conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ}

/-! ### Case A: `r ∣ q² − q + 1`, `r ≠ 3` -/

/-- Case A arithmetic: `r` is odd and divides neither `q + 1` nor `q² − 1`. -/
lemma gm_caseA_arith (hk : 0 < k) {r : ℕ} (hr : r.Prime) (hr3 : r ≠ 3)
    (hA : r ∣ (2 ^ k) ^ 2 - 2 ^ k + 1) :
    r ≠ 2 ∧ ¬ r ∣ 2 ^ k + 1 ∧ ¬ r ∣ (2 ^ k) ^ 2 - 1 := by
  have := Fact.mk hr
  have hle : 2 ^ k ≤ (2 ^ k) ^ 2 := Nat.le_self_pow (by norm_num) _
  have h0 : ((2 : ZMod r) ^ k) ^ 2 - (2 : ZMod r) ^ k + 1 = 0 := by
    have h := gm_natCast_eq_zero' (r := r) hA
    rw [Nat.cast_add, Nat.cast_sub hle] at h
    push_cast at h
    exact h
  have hq1 : ¬ r ∣ 2 ^ k + 1 := by
    intro h
    have h1 : (2 : ZMod r) ^ k = -1 := by
      have := gm_natCast_eq_zero' (r := r) h
      push_cast at this
      linear_combination this
    rw [h1] at h0
    have h3 : ((3 : ℕ) : ZMod r) = 0 := by push_cast; linear_combination h0
    exact hr3 (gm_prime_ne_three_of_dvd_three hr (gm_natCast_eq_zero h3))
  refine ⟨?_, hq1, ?_⟩
  · rintro rfl
    exact Nat.not_even_iff_odd.mpr (rb_B_odd k hk) (even_iff_two_dvd.mpr hA)
  · intro h
    rw [rb_sq_sub_one (rb_one_le_two_pow k)] at h
    rcases (Nat.Prime.dvd_mul hr).mp h with h | h
    · exact hq1 h
    · have h1 : (2 : ZMod r) ^ k = 1 := by
        have := gm_natCast_eq_zero' (r := r) h
        rw [Nat.cast_sub (rb_one_le_two_pow k)] at this
        push_cast at this
        linear_combination this
      rw [h1] at h0
      norm_num at h0

/-- Case A: every vertex is a conjugate of some `M4 j` with `r ∣ (2^j)³ + 1`. -/
lemma gm_caseA_vertex (S : U3EvenStd G k) {x : G} {r : ℕ} (hr : r.Prime) (hxr : orderOf x = r)
    (hr3 : r ≠ 3) (hA : r ∣ (2 ^ k) ^ 2 - 2 ^ k + 1) {V : Subgroup G} (hV : IsCoatom V)
    (hVe : Even (Nat.card V)) (hxV : x ∈ V) :
    ∃ j, IsU3SubIndex k j ∧ r ∣ (2 ^ j) ^ 3 + 1 ∧ ∃ g, V = conjugateBy g (S.M4 j) := by
  obtain ⟨hr2, hq1, hsq⟩ := gm_caseA_arith (rb_k_pos S) hr hr3 hA
  have hrV : r ∣ Nat.card V := hxr ▸ Subgroup.orderOf_dvd_natCard V hxV
  have hq : ¬ r ∣ 2 ^ k := fun h => hr2 (rb_prime_dvd_two_pow hr h)
  have hmul : ∀ {n m : ℕ}, r ∣ n → n * u3d (2 ^ k) = m → r ∣ m := fun h e =>
    e ▸ dvd_mul_of_dvd_left h _
  rcases S.max_cover V hV with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | h | ⟨j, hj, σ, hσ⟩
  · rw [card_conjugateBy] at hrV
    have := hmul hrV S.card_M1
    rcases (Nat.Prime.dvd_mul hr).mp this with h | h
    · exact absurd (hr.dvd_of_dvd_pow h) hq
    · exact absurd h hsq
  · rw [card_conjugateBy] at hrV
    have := hmul hrV S.card_M2
    rcases (Nat.Prime.dvd_mul hr).mp this with h | h
    · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
      · exact absurd h hq
      · exact absurd h hsq
    · exact absurd h hq1
  · rw [card_conjugateBy] at hrV
    have := hmul hrV S.card_M3
    rcases (Nat.Prime.dvd_mul hr).mp this with h | h
    · have h6 : r ∣ 2 * 3 := h
      rcases (Nat.Prime.dvd_mul hr).mp h6 with h | h
      · exact absurd ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp h) hr2
      · exact absurd (gm_prime_ne_three_of_dvd_three hr h) hr3
    · exact absurd (hr.dvd_of_dvd_pow h) hq1
  · exact absurd h (gm_not_M5_of_even S hVe)
  · have hrM : r ∣ Nat.card (S.M4 j) := by rw [← hσ, Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact hrV
    have hrj : ¬ r ∣ (2 ^ j) ^ 2 - 1 := fun h => hsq (h.trans (rb_sq_sub_dvd hj.1))
    obtain ⟨-, h8, hb3, -⟩ := gm_m4_arith S hr hr2 hj hrM hrj
    have hb : k / j ≠ 3 := fun hb => hq1 (hb3 hb).1
    have hgcd : Nat.gcd (k / j) (u3d (2 ^ k)) = 1 := by
      rcases u3_d_eq_one_or_three (2 ^ k) with hd | hd
      · rw [hd, Nat.gcd_one_right]
      · rw [hd]; exact (Nat.coprime_primes hj.2.1 Nat.prime_three).mpr hb
    exact ⟨j, hj, h8, S.M4_class j hj hgcd V σ hσ⟩

end CDCompact.U3EvenRep
