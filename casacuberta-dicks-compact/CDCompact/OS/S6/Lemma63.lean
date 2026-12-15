/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma63Core
import CDCompact.FiniteSimpleGroups.RankOne.Prop64Group
import CDCompact.Shared.GroupTheory.Subgroup.Basic
import CDCompact.Shared.Data.Nat.Lemmas

/-!
# [OS02, Lemma 6.3]: the core for `L₂(q) ⋊ A` and `Sz(q) ⋊ A`

`L2FieldAutData.core` (for `p = 2` or `q ≡ ±3 (mod 8)`, `q ≠ 4`) and `SzFieldAutData.core` build
`Core63` from the data. The counting inequality ([OS02, Lemma 5.2]) reduces to
`x + y + z ≤ u` (`arith63`) for `u = [G : T₀ ⋊ ...]` etc.; with `Q = |B₀ : T₀|` (`q₀` resp.
`q₀²`), `t = |T|`, `m = |T₀|` it amounts to `2Qm + 2t + Qt ≤ 2Qt`. For `L₂(2^r)`, `q₀ = 2`,
this does not hold and, as in [OS02], the index of `L₀ ≅ L₂(2)` is used (`|L₀| ≤ 6 < q - 1`).
-/

open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

/-! ### Arithmetic -/

private lemma arith63 (x y z u t m Q : ℕ) (ht : 0 < t) (hQ : 0 < Q) (hx : x * t = u * m)
    (hy : y * Q = u) (hz : 2 * z = u) (h : 2 * Q * m + 2 * t + Q * t ≤ 2 * Q * t) :
    x + y + z ≤ u := by
  have key : ((x + y + z) * (2 * Q * t) : ℤ) = u * (2 * Q * m + 2 * t + Q * t) := by
    have hx' : (x * t : ℤ) = u * m := by exact_mod_cast hx
    have hy' : (y * Q : ℤ) = u := by exact_mod_cast hy
    have hz' : (2 * z : ℤ) = u := by exact_mod_cast hz
    linear_combination (2 * (Q : ℤ)) * hx' + (2 * (t : ℤ)) * hy' + ((Q : ℤ) * t) * hz'
  have key' : (x + y + z) * (2 * Q * t) = u * (2 * Q * m + 2 * t + Q * t) := by exact_mod_cast key
  have hpos : 0 < 2 * Q * t := by positivity
  refine Nat.le_of_mul_le_mul_right ?_ hpos
  rw [key']
  exact Nat.mul_le_mul_left u h

private lemma arith_odd (m t : ℕ) (hm : 0 < m) (h : (2 * m + 1) ^ 3 ≤ 2 * t + 1) :
    2 * (2 * m + 1) * m + 2 * t + (2 * m + 1) * t ≤ 2 * (2 * m + 1) * t := by
  have e : (2 * m + 1) ^ 3 = 8 * m ^ 3 + 12 * m ^ 2 + 6 * m + 1 := by ring
  rw [e] at h
  have hmt : t ≤ m * t := Nat.le_mul_of_pos_left t hm
  nlinarith

private lemma odd_pow_of_odd {p : ℕ} (hp : p % 2 = 1) (j : ℕ) : p ^ j % 2 = 1 := by
  rw [Nat.pow_mod, hp, one_pow]; norm_num

private lemma gcd_two_odd {a : ℕ} (ha : a % 2 = 1) : Nat.gcd 2 (a - 1) = 2 :=
  Nat.gcd_eq_left (Nat.dvd_of_mod_eq_zero (by omega))

private lemma gcd_two_even {a : ℕ} (ha : a % 2 = 0) (h1 : 1 ≤ a) : Nat.gcd 2 (a - 1) = 1 :=
  (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr (by omega)

variable {G : Type} [Group G] [Finite G]

/-! ### `L₂(q) ⋊ A` -/

namespace L2FieldAutData

variable {p k : ℕ} [Fact p.Prime] (D : L2FieldAutData G p k)
include D

lemma k_pos : 0 < k := by
  rcases Nat.eq_zero_or_pos k with h | h
  · have := D.four_le
    rw [h] at this
    simp at this
  · exact h

lemma r_le_k : D.r ≤ k := Nat.le_of_dvd D.k_pos D.r_dvd

lemma kr_pos : 0 < k / D.r := Nat.div_pos D.r_le_k D.r_prime.pos

lemma q_eq : p ^ k = (p ^ (k / D.r)) ^ D.r := by
  rw [← pow_mul, Nat.div_mul_cancel D.r_dvd]

lemma k_odd (hp : p ≠ 2) (h8 : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) : k % 2 = 1 := by
  by_contra hk
  have hk2 : k = 2 * (k / 2) := by omega
  have hpo : p % 2 = 1 := Nat.odd_iff.mp ((Fact.out : p.Prime).odd_of_ne_two hp)
  have : p ^ k % 8 = 1 := by
    rw [hk2, pow_mul']
    exact Nat.sq_mod_eight_of_mod_two_eq_one (odd_pow_of_odd hpo _)
  omega

/-- The count of [OS02, Lemma 5.2] for `L₂(q) ⋊ A`. -/
lemma count (hg : p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) (h4 : p ^ k ≠ 4) :
    D.T.index + (D.L0 ⊓ D.B).index + (D.L0 ⊓ D.N).index ≤
      (D.L0 ⊓ D.T).index + D.L0.index + D.N.index := by
  set q := p ^ k with hqdef
  set q0 := p ^ (k / D.r) with hq0def
  set δ0 := (if p ≠ 2 ∧ D.r = 2 then 1 else Nat.gcd 2 (p ^ (k / D.r) - 1)) with hδ0
  have hδ0pos : 0 < δ0 := by
    rw [hδ0]; split_ifs
    · exact one_pos
    · exact Nat.gcd_pos_of_pos_left _ two_pos
  have hT0 := D.card_L0_T
  have hB0 := D.card_L0_B
  have hN0 := D.card_L0_N
  rw [← hδ0] at hT0 hB0 hN0
  set m := Nat.card ↥(D.L0 ⊓ D.T) with hm
  have hmB : Nat.card ↥(D.L0 ⊓ D.B) = q0 * m := by
    apply Nat.eq_of_mul_eq_mul_right hδ0pos
    rw [hB0, mul_assoc, hT0]
  have hmN : Nat.card ↥(D.L0 ⊓ D.N) = 2 * m := by
    apply Nat.eq_of_mul_eq_mul_right hδ0pos
    rw [hN0, mul_assoc, hT0]
  have hp1 : 2 ≤ p := (Fact.out : p.Prime).two_le
  have hq0ge : p ≤ q0 := Nat.le_self_pow D.kr_pos.ne' p
  have hmpos : 0 < m := Nat.card_pos
  set t := Nat.card D.T with ht
  have htpos : 0 < t := Nat.card_pos
  set n := Nat.card G
  have ix := Subgroup.index_mul_card D.T
  have iu := Subgroup.index_mul_card (D.L0 ⊓ D.T)
  have iy := Subgroup.index_mul_card (D.L0 ⊓ D.B)
  have iz := Subgroup.index_mul_card (D.L0 ⊓ D.N)
  rw [hmB] at iy
  rw [hmN] at iz
  set x := D.T.index
  set u := (D.L0 ⊓ D.T).index
  set y := (D.L0 ⊓ D.B).index
  set z := (D.L0 ⊓ D.N).index
  have hy : y * q0 = u := by
    apply Nat.eq_of_mul_eq_mul_right hmpos
    rw [mul_assoc, iy, iu]
  have hz : 2 * z = u := by
    apply Nat.eq_of_mul_eq_mul_right hmpos
    rw [mul_comm 2 z, mul_assoc, iz, iu]
  have hx : x * t = u * m := by rw [ix, iu]
  have hqq : q = q0 ^ D.r := D.q_eq
  have hTc := D.card_T
  rcases hg with hp2 | h8
  · -- `p = 2`
    subst hp2
    have hq0e : q0 % 2 = 0 := by
      rw [hq0def, Nat.pow_mod]; simp [Nat.zero_pow D.kr_pos]
    have hqe : q % 2 = 0 := by
      rw [hqdef, Nat.pow_mod]; simp [Nat.zero_pow D.k_pos]
    have hq1 : 1 ≤ q := Nat.one_le_two_pow
    rw [gcd_two_even hqe hq1, mul_one] at hTc
    have hδ01 : δ0 = 1 := by
      rw [hδ0, if_neg (by simp)]
      exact gcd_two_even hq0e (by omega)
    rw [hδ01, mul_one] at hT0
    have hr2 : 2 ≤ D.r := D.r_prime.two_le
    rcases Nat.lt_or_ge q0 3 with hq0 | hq0
    · -- `q₀ = 2`: use `|L₀| ≤ 6 < q - 1`
      have hq02 : q0 = 2 := by omega
      have hkr : k / D.r = 1 := by
        have := Nat.pow_right_injective le_rfl (show 2 ^ (k / D.r) = 2 ^ 1 by rw [← hq0def, hq02])
        exact this
      have hk : k = D.r := by
        have := Nat.div_mul_cancel D.r_dvd
        rw [hkr, one_mul] at this
        exact this.symm
      have hr3 : 3 ≤ D.r := by
        rcases Nat.lt_or_ge D.r 3 with h | h
        · exfalso; apply h4; rw [hqdef, hk, show D.r = 2 by omega]; norm_num
        · exact h
      have hq8 : 8 ≤ q := by
        rw [hqdef, hk]
        calc 8 = 2 ^ 3 := by norm_num
          _ ≤ 2 ^ D.r := Nat.pow_le_pow_right (by norm_num) hr3
      have hL0 : Nat.card D.L0 ≤ 6 := by
        obtain ⟨e⟩ := D.L0_iso.2 (by simp)
        rw [Nat.card_congr e.toEquiv]
        have h1 := card_PSL_dvd_SL (K := GaloisField 2 (k / D.r))
        rw [card_SL2_field, GaloisField.card 2 (k / D.r) D.kr_pos.ne'] at h1
        have h6 : 2 ^ (k / D.r) * ((2 ^ (k / D.r)) ^ 2 - 1) = 6 := by rw [hkr]; norm_num
        rw [h6] at h1
        exact Nat.le_of_dvd (by norm_num) h1
      have iw := Subgroup.index_mul_card D.L0
      have hxw : x ≤ D.L0.index := by
        have hl0pos : 0 < Nat.card D.L0 := Nat.card_pos
        have h1 : x * Nat.card D.L0 ≤ D.L0.index * Nat.card D.L0 := by
          rw [iw]
          calc x * Nat.card D.L0 ≤ x * t := Nat.mul_le_mul_left x (by omega)
            _ = n := ix
        exact Nat.le_of_mul_le_mul_right h1 hl0pos
      rw [hq02] at hy
      omega
    · -- `q₀ ≥ 4`
      have hq04 : 4 ≤ q0 := by
        rcases Nat.lt_or_ge q0 4 with h | h
        · exfalso; interval_cases q0 <;> omega
        · exact h
      have hqsq : q0 ^ 2 ≤ q := by
        rw [hqq]; exact Nat.pow_le_pow_right (by omega) hr2
      refine le_trans (arith63 x y z u t m q0 htpos (by omega) hx hy hz ?_) (by omega)
      have em : m = q0 - 1 := hT0
      have et : t = q - 1 := hTc
      have hq0m : q0 = m + 1 := by omega
      have h3 : 3 * t ≤ m * t := Nat.mul_le_mul_right t (by omega)
      have ht2 : (m + 1) ^ 2 ≤ t + 1 := by rw [← hq0m]; omega
      rw [hq0m]
      nlinarith
  · -- `p` odd, `q ≡ ±3 (8)`
    have hp2 : p ≠ 2 := by
      rintro rfl
      have : 2 ^ k % 8 = 3 ∨ 2 ^ k % 8 = 5 := h8
      have h2 : 2 ^ k % 2 = 0 := by rw [Nat.pow_mod]; simp [Nat.zero_pow D.k_pos]
      omega
    have hpo : p % 2 = 1 := Nat.odd_iff.mp ((Fact.out : p.Prime).odd_of_ne_two hp2)
    have hko := D.k_odd hp2 h8
    have hro : D.r % 2 = 1 := by
      obtain ⟨c, hc⟩ := D.r_dvd
      have ho : Odd k := Nat.odd_iff.mpr hko
      rw [hc] at ho
      exact Nat.odd_iff.mp (Nat.odd_mul.mp ho).1
    have hr3 : 3 ≤ D.r := by have := D.r_prime.two_le; omega
    have hq0o : q0 % 2 = 1 := odd_pow_of_odd hpo _
    have hqo : q % 2 = 1 := odd_pow_of_odd hpo _
    rw [gcd_two_odd hqo] at hTc
    have hδ02 : δ0 = 2 := by
      rw [hδ0, if_neg (by omega)]
      exact gcd_two_odd hq0o
    rw [hδ02] at hT0
    have hq03 : 3 ≤ q0 := by omega
    have hqcube : q0 ^ 3 ≤ q := by
      rw [hqq]; exact Nat.pow_le_pow_right (by omega) hr3
    refine le_trans (arith63 x y z u t m q0 htpos (by omega) hx hy hz ?_) (by omega)
    have hq0m : q0 = 2 * m + 1 := by omega
    have hqt : q = 2 * t + 1 := by omega
    have hc : (2 * m + 1) ^ 3 ≤ 2 * t + 1 := by rw [← hq0m, ← hqt]; exact hqcube
    rw [hq0m]
    exact arith_odd m t hmpos hc

/-- `Core63` for `L₂(q) ⋊ A`, `p = 2` or `q ≡ ±3 (mod 8)`, `q ≠ 4`. -/
def core (hg : p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) (h4 : p ^ k ≠ 4) : Core63 G where
  L := D.L
  A := D.A
  S := D.S
  T := D.T
  B := D.B
  N := D.N
  L0 := D.L0
  L_normal := D.L_normal
  L_inf_A := D.L_inf_A
  L_sup_A := D.L_sup_A
  A_prime := D.card_A ▸ D.r_prime
  B_le_L := D.B_le_L
  N_le_L := D.N_le_L
  S_le_B := D.S_le_B
  T_le_B := D.T_le_B
  S_inf_T := D.S_inf_T
  S_sup_T := D.S_sup_T
  B_inf_N := D.B_inf_N
  A_le_nrm_S := D.A_le_nrm_S
  A_le_nrm_T := D.A_le_nrm_T
  A_le_nrm_N := D.A_le_nrm_N
  L0_eq := D.L0_eq
  BA_coatom := D.BA_coatom
  normalizer_BA := D.normalizer_BA
  normalizer_TA := D.normalizer_TA
  normalizer_A := D.normalizer_A
  B_solvable := D.B_solvable
  solv_unique := D.solv_unique hg
  frobenius := D.frobenius
  S_ne := Subgroup.ne_bot_of_one_lt_card (by
    rw [D.card_S]; exact Nat.one_lt_pow D.k_pos.ne' (Fact.out : p.Prime).one_lt)
  T_ne := Subgroup.ne_bot_of_one_lt_card (by
    have h := D.card_T
    have hg2 : Nat.gcd 2 (p ^ k - 1) ≤ 2 := Nat.le_of_dvd two_pos (Nat.gcd_dvd_left _ _)
    have := D.four_le
    by_contra hc
    push_neg at hc
    have : Nat.card D.T * Nat.gcd 2 (p ^ k - 1) ≤ 1 * 2 := Nat.mul_le_mul hc hg2
    omega)
  N_ne := fun h => by
    have h1 := D.card_N
    have h2 := D.card_T
    rw [h] at h1
    have := D.four_le
    omega
  coprime := by
    rw [D.card_S]
    have hq1 : 1 ≤ p ^ k := Nat.one_le_pow _ _ (Fact.out : p.Prime).pos
    simpa using Nat.coprime_pow_of_dvd_sub_one (q := p ^ k) (a := Nat.card D.T) hq1
      (Dvd.intro _ D.card_T) 1
  count := D.count hg h4

end L2FieldAutData

/-! ### `Sz(q) ⋊ A` -/

namespace SzFieldAutData

variable {n : ℕ} (D : SzFieldAutData G n)
include D

lemma r_odd : D.r % 2 = 1 := by
  obtain ⟨c, hc⟩ := D.r_dvd
  have ho : Odd (2 * n + 1) := odd_two_mul_add_one n
  rw [hc] at ho
  exact Nat.odd_iff.mp (Nat.odd_mul.mp ho).1

lemma count : D.T.index + (D.L0 ⊓ D.B).index + (D.L0 ⊓ D.N).index ≤
    (D.L0 ⊓ D.T).index + D.L0.index + D.N.index := by
  set e := (2 * n + 1) / D.r with he
  set q0 := 2 ^ e with hq0def
  have hrle : D.r ≤ 2 * n + 1 := Nat.le_of_dvd (by omega) D.r_dvd
  have hepos : 0 < e := Nat.div_pos hrle D.r_prime.pos
  have hq02 : 2 ≤ q0 := Nat.le_self_pow hepos.ne' 2
  have hT0 := D.card_L0_T
  have hB0 := D.card_L0_B
  have hN0 := D.card_L0_N
  rw [← he, ← hq0def] at hT0 hB0 hN0
  set m := Nat.card ↥(D.L0 ⊓ D.T) with hm
  have hmpos : 0 < m := Nat.card_pos
  have hmB : Nat.card ↥(D.L0 ⊓ D.B) = q0 ^ 2 * m := by rw [hB0, hT0]
  have hmN : Nat.card ↥(D.L0 ⊓ D.N) = 2 * m := by rw [hN0, hT0]
  set t := Nat.card D.T with ht
  have htpos : 0 < t := Nat.card_pos
  have ix := Subgroup.index_mul_card D.T
  have iu := Subgroup.index_mul_card (D.L0 ⊓ D.T)
  have iy := Subgroup.index_mul_card (D.L0 ⊓ D.B)
  have iz := Subgroup.index_mul_card (D.L0 ⊓ D.N)
  rw [hmB] at iy
  rw [hmN] at iz
  set x := D.T.index
  set u := (D.L0 ⊓ D.T).index
  set y := (D.L0 ⊓ D.B).index
  set z := (D.L0 ⊓ D.N).index
  have hy : y * q0 ^ 2 = u := by
    apply Nat.eq_of_mul_eq_mul_right hmpos
    rw [mul_assoc, iy, iu]
  have hz : 2 * z = u := by
    apply Nat.eq_of_mul_eq_mul_right hmpos
    rw [mul_comm 2 z, mul_assoc, iz, iu]
  have hx : x * t = u * m := by rw [ix, iu]
  have hr3 : 3 ≤ D.r := by have := D.r_prime.two_le; have := D.r_odd; omega
  have hqq : 2 ^ (2 * n + 1) = q0 ^ D.r := by
    rw [hq0def, ← pow_mul, he, Nat.div_mul_cancel D.r_dvd]
  have hqcube : q0 ^ 3 ≤ 2 ^ (2 * n + 1) := by
    rw [hqq]; exact Nat.pow_le_pow_right (by omega) hr3
  have hTc : t = 2 ^ (2 * n + 1) - 1 := D.card_T
  refine le_trans (arith63 x y z u t m (q0 ^ 2) htpos (by positivity) hx hy hz ?_) (by omega)
  have em : m = q0 - 1 := hT0
  have hq0m : q0 = m + 1 := by omega
  have hcube : (m + 1) ^ 3 ≤ t + 1 := by rw [← hq0m]; omega
  have h4 : 4 * t ≤ (m + 1) ^ 2 * t := Nat.mul_le_mul_right t (by nlinarith)
  rw [hq0m]
  nlinarith

/-- `Core63` for `Sz(q) ⋊ A`. -/
def core : Core63 G where
  L := D.L
  A := D.A
  S := D.S
  T := D.T
  B := D.B
  N := D.N
  L0 := D.L0
  L_normal := D.L_normal
  L_inf_A := D.L_inf_A
  L_sup_A := D.L_sup_A
  A_prime := D.card_A ▸ D.r_prime
  B_le_L := D.B_le_L
  N_le_L := D.N_le_L
  S_le_B := D.S_le_B
  T_le_B := D.T_le_B
  S_inf_T := D.S_inf_T
  S_sup_T := D.S_sup_T
  B_inf_N := D.B_inf_N
  A_le_nrm_S := D.A_le_nrm_S
  A_le_nrm_T := D.A_le_nrm_T
  A_le_nrm_N := D.A_le_nrm_N
  L0_eq := D.L0_eq
  BA_coatom := D.BA_coatom
  normalizer_BA := D.normalizer_BA
  normalizer_TA := D.normalizer_TA
  normalizer_A := D.normalizer_A
  B_solvable := D.B_solvable
  solv_unique := D.solv_unique
  frobenius := D.frobenius
  S_ne := Subgroup.ne_bot_of_one_lt_card (by
    rw [D.card_S]
    have : 2 ≤ 2 ^ (2 * n + 1) := Nat.le_self_pow (by omega) 2
    nlinarith)
  T_ne := Subgroup.ne_bot_of_one_lt_card (by
    rw [D.card_T]
    have : 8 ≤ 2 ^ (2 * n + 1) := by
      calc 8 = 2 ^ 3 := by norm_num
        _ ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by have := D.one_le; omega)
    omega)
  N_ne := fun h => by
    have h1 := D.card_N
    have h2 := D.card_T
    rw [h] at h1
    have : 2 ≤ 2 ^ (2 * n + 1) := Nat.le_self_pow (by omega) 2
    omega
  coprime := by
    rw [D.card_S, D.card_T]
    have hq1 : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
    exact Nat.coprime_pow_of_dvd_sub_one hq1 dvd_rfl 2
  count := D.count

end SzFieldAutData

end CDCompact.RankOne
