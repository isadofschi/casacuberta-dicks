/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaMaxSix

/-!
# `U₃(2^k)`: arithmetic of the `M4`-coatoms, group theory

Let `x` have odd prime order `r` and lie in an automorphic image `V` of `M4 j`
(`q = q₀^b`, `q₀ = 2^j`, `b = k/j`). If `r ∤ q₀² − 1`, then `r ≠ 3`, `r ∣ q₀³ + 1`, and
(`gm_m4_arith`): `b ≠ 3`: `r ∣ q² − q + 1`; `b = 3`: `r ∣ q + 1` and `j ≥ 2`. Also the local
form of L3 in `M4`-coatoms (`gm_lr_M4`, `gm_lr_aut`) and `gm_index_T3`.

The exceptional case of `Γ_x` for `F = MAX` (`gm_exc`) is in `OS/S6/U3EvenRep/GammaMaxExc.lean`.
-/

open TauCeti CDCompact.RankOne CDCompact.ReeRep PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G] {k : ℕ}

lemma gm_natCast_eq_zero {r : ℕ} {n : ℕ} (h : (n : ZMod r) = 0) : r ∣ n :=
  (ZMod.natCast_eq_zero_iff _ _).mp h

lemma gm_natCast_eq_zero' {r : ℕ} {n : ℕ} (h : r ∣ n) : (n : ZMod r) = 0 :=
  (ZMod.natCast_eq_zero_iff _ _).mpr h

/-- `r ∣ |M4 j|`, `r ∤ (2^j)² − 1`: `r ≠ 3`, `r ∣ (2^j)³ + 1`, and the dichotomy `b = 3` (then
`r ∣ q + 1`, `j ≥ 2`) / `b ≠ 3` (then `r ∣ q² − q + 1`). -/
lemma gm_m4_arith (S : U3EvenStd G k) {r j : ℕ} (hr : r.Prime) (hr2 : r ≠ 2)
    (hj : IsU3SubIndex k j) (hrM : r ∣ Nat.card (S.M4 j)) (hrj : ¬ r ∣ (2 ^ j) ^ 2 - 1) :
    r ≠ 3 ∧ r ∣ (2 ^ j) ^ 3 + 1 ∧ (k / j = 3 → r ∣ 2 ^ k + 1 ∧ 2 ≤ j) ∧
      (k / j ≠ 3 → r ∣ (2 ^ k) ^ 2 - 2 ^ k + 1) := by
  have hr3 : r ≠ 3 := by rintro rfl; exact hrj (gm_three_dvd_sq_sub j)
  have hj0 : 0 < j := u3_subIndex_pos (std_k_ne_zero S) hj
  have h8 : r ∣ (2 ^ j) ^ 3 + 1 := by
    have h := dvd_mul_of_dvd_left hrM (u3d (2 ^ j))
    rw [S.card_M4 j hj] at h
    rcases (Nat.Prime.dvd_mul hr).mp h with h | h
    · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
      · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
        · rw [← pow_mul] at h
          exact absurd (rb_prime_dvd_two_pow hr h) hr2
        · exact absurd h hrj
      · exact h
    · exact absurd (gm_prime_ne_three_of_dvd_three hr
        (h.trans ((Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three _)))) hr3
  have := Fact.mk hr
  obtain ⟨a, ha⟩ : ∃ a : ZMod r, a = (2 : ZMod r) ^ j := ⟨_, rfl⟩
  have ha3 : a ^ 3 = -1 := by
    have h0 := gm_natCast_eq_zero' (r := r) h8
    push_cast at h0
    rw [ha]; linear_combination h0
  have hkq : (2 : ZMod r) ^ k = a ^ (k / j) := by
    rw [ha, ← pow_mul, u3_subIndex_mul hj]
  refine ⟨hr3, h8, fun hb => ⟨?_, ?_⟩, fun hb => ?_⟩
  · apply gm_natCast_eq_zero
    push_cast
    rw [hkq, hb, ha3]; ring
  · by_contra hj2
    have hj1 : j = 1 := by omega
    subst hj1
    have h9 : r ∣ 3 ^ 2 := by norm_num at h8 ⊢; exact h8
    exact hr3 (gm_prime_ne_three_of_dvd_three hr (hr.dvd_of_dvd_pow h9))
  · have hbp : (k / j).Prime := hj.2.1
    have hb2 : k / j ≠ 2 := hj.2.2
    have ha6 : a ^ 6 = 1 := by
      rw [show 6 = 3 * 2 from rfl, pow_mul, ha3]; norm_num
    have ha1 : a + 1 ≠ 0 := by
      intro h
      have hm : a = -1 := by linear_combination h
      apply hrj
      apply gm_natCast_eq_zero
      rw [Nat.cast_sub (Nat.one_le_pow _ _ (by positivity))]
      push_cast
      rw [← ha, hm]; ring
    have hφ : a ^ 2 - a + 1 = 0 := by
      have : (a + 1) * (a ^ 2 - a + 1) = 0 := by linear_combination ha3
      exact (mul_eq_zero.mp this).resolve_left ha1
    have hmod : k / j % 6 = 1 ∨ k / j % 6 = 5 := by
      have h2 : ¬ 2 ∣ k / j := fun h =>
        hb2 ((Nat.prime_dvd_prime_iff_eq Nat.prime_two hbp).mp h).symm
      have h3 : ¬ 3 ∣ k / j := fun h =>
        hb ((Nat.prime_dvd_prime_iff_eq Nat.prime_three hbp).mp h).symm
      omega
    have hq : (2 : ZMod r) ^ k = a ^ (k / j % 6) := by
      rw [hkq]
      conv_lhs => rw [← Nat.mod_add_div (k / j) 6, pow_add, pow_mul, ha6, one_pow, mul_one]
    have hle : 2 ^ k ≤ (2 ^ k) ^ 2 := Nat.le_self_pow (by norm_num) _
    apply gm_natCast_eq_zero
    rw [Nat.cast_add, Nat.cast_sub hle]
    push_cast
    rw [hq]
    rcases hmod with h | h <;> rw [h]
    · linear_combination hφ
    · linear_combination (a ^ 8 + a ^ 7 - a ^ 5 - a ^ 4 - a ^ 3 + a + 1) * hφ

/-- **L3 locally at an automorphic image of `M4 j`** (`j ≥ 2`), for `H` of order prime to
`6 · 2^j · ((2^j)² − 1)` (the hypothesis of L3 in `U₃(2^j)`; weaker than `lr_M4`'s). -/
lemma gm_lr_M4 (S : U3EvenStd G k) {j : ℕ} (hj : IsU3SubIndex k j)
    (h2 : 2 ≤ j) {H : Subgroup G} (hHM : H ≤ S.M4 j) (hH : H ≠ ⊥)
    (hcj : Nat.Coprime (Nat.card H) (l3n j)) : LR (S.M4 j) H := by
  have := std_finite S
  have hk0 := rb_k_pos S
  have hj0 : 0 < j := u3_subIndex_pos hk0.ne' hj
  have hv := rb_valid hj0 h2
  have hjk := u3_subIndex_lt hk0.ne' hj
  have h3 : ¬ 3 ∣ Nat.card H := rb_not_three_dvd hcj
  obtain ⟨U, hUM, hUn, hHU, he⟩ : ∃ U : Subgroup G, U ≤ S.M4 j ∧
      (U.subgroupOf (S.M4 j)).Normal ∧ H ≤ U ∧
      Nonempty (U ≃* U3Group ⟨2, j, Nat.prime_two, hj0⟩ hv) := by
    rcases (Nat.dvd_prime Nat.prime_three).mp
        ((Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three (2 ^ k))) with hg | hg
    · obtain ⟨e⟩ := S.M4_iso j hj0 hv hj hg
      refine ⟨S.M4 j, le_rfl, ?_, hHM, ⟨e⟩⟩
      rw [Subgroup.subgroupOf_self]; infer_instance
    · obtain ⟨U, hUM, hUn, hcard, he⟩ := S.M4_pgu j hj0 hv hj hg
      exact ⟨U, hUM, hUn, rb_le_of_index_three hUM hUn hcard hHM h3, he⟩
  obtain ⟨e⟩ := he
  have hL : L3 U (l3n j) := l3_of_equiv e (l3Rec_of k j hj0 hv h2 hjk)
  have hLR := lr_of_l3_sub U hL hHU hH hcj
  refine ⟨hLR.1.trans (Subgroup.card_dvd_of_le (inf_le_inf_right _ hUM)), fun K hKM hHK => ?_⟩
  by_cases hlt : H < K ⊓ U
  · exact (hLR.2 _ inf_le_right hlt).trans_le (inf_le_inf_right _ inf_le_left)
  · have heq : K ⊓ U = H := (eq_of_le_of_not_lt (le_inf hHK.le hHU) hlt).symm
    have hKN : K ≤ Subgroup.normalizer (H : Set G) := by
      intro x hx
      rw [Subgroup.mem_normalizer_iff]
      intro h
      rw [← heq]
      simp only [Subgroup.mem_inf]
      constructor
      · rintro ⟨hK, hU⟩
        exact ⟨K.mul_mem (K.mul_mem hx hK) (K.inv_mem hx), rb_conj_mem hUn hUM (hKM hx) hU⟩
      · rintro ⟨hK, hU⟩
        have e1 : h = x⁻¹ * (x * h * x⁻¹) * x⁻¹⁻¹ := by group
        rw [e1]
        exact ⟨K.mul_mem (K.mul_mem (K.inv_mem hx) hK) (K.inv_mem (K.inv_mem hx)),
          rb_conj_mem hUn hUM ((S.M4 j).inv_mem (hKM hx)) hU⟩
    rwa [inf_eq_left.mpr hKN]

/-- `gm_lr_M4` transported to an automorphic image `V` of `M4 j`. -/
lemma gm_lr_aut (S : U3EvenStd G k) {j : ℕ} (hj : IsU3SubIndex k j)
    (h2 : 2 ≤ j) {V H : Subgroup G} (σ : G ≃* G) (hσ : V.map σ.toMonoidHom = S.M4 j)
    (hHV : H ≤ V) (hH : H ≠ ⊥) (hcj : Nat.Coprime (Nat.card H) (l3n j)) : LR V H := by
  have hle : mapE σ H ≤ S.M4 j := by
    have : mapE σ H ≤ mapE σ V := mapE_le_mapE.mpr hHV
    rwa [show mapE σ V = S.M4 j from hσ] at this
  have hH' : mapE σ H ≠ ⊥ := by rwa [Ne, ← mapE_bot (e := σ), mapE_eq_mapE]
  have h := lr_mapE σ.symm (gm_lr_M4 S hj h2 hle hH' (by rwa [card_mapE]))
  rwa [rb_mapE_symm_of hσ, rb_mapE_symm] at h

/-- `[G : T₃] = q³ (q − 1)(q² − q + 1)`. -/
lemma gm_index_T3 (S : U3EvenStd G k) :
    (T3 S).index = (2 ^ k) ^ 3 * (2 ^ k - 1) * ((2 ^ k) ^ 2 - 2 ^ k + 1) := by
  have := std_finite S
  have h2 := (T3 S).card_mul_index
  have hG := S.card_G
  have hT := card_T3 S
  set q := 2 ^ k with hq
  have hq1 : 1 ≤ q := Nat.one_le_two_pow
  have hle : q ≤ q ^ 2 := Nat.le_self_pow (by norm_num) _
  have f1 : q ^ 2 - 1 = (q - 1) * (q + 1) := by
    zify [hq1, Nat.one_le_pow 2 q hq1]; ring
  have f2 : q ^ 3 + 1 = (q + 1) * (q ^ 2 - q + 1) := by
    zify [hle]; ring
  have hpos : 0 < (q + 1) ^ 2 := by positivity
  apply Nat.eq_of_mul_eq_mul_left hpos
  calc (q + 1) ^ 2 * (T3 S).index = Nat.card (T3 S) * (T3 S).index * u3d q := by rw [← hT]; ring
    _ = Nat.card G * u3d q := by rw [h2]
    _ = q ^ 3 * ((q - 1) * (q + 1)) * ((q + 1) * (q ^ 2 - q + 1)) := by rw [hG, f1, f2]
    _ = _ := by ring

end CDCompact.U3EvenRep
