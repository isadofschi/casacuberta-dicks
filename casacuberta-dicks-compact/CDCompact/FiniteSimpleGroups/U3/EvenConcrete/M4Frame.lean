/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4Incl

/-!
# (C4′) `M4_M3` and (C6) `M4_M4`

* (C4′) For `k` an odd prime, `ω ∈ 𝔽₄` (`omg_cube`), so the frame matrices `P, P⁻¹` have entries in
  `𝔽₄`; the permutation matrices of the frame lie in `SU₃(2) = subSU 1`. A transposition and a
  `3`-cycle give elements of order `2` and `3` of `M4 1 ∩ M3`.
* (C6) For `j ≠ j'` subfield indices, `g = gcd(j, j')` satisfies `k/g = (k/j)(k/j')` odd and
  `subSU g ≤ subSU j ∩ subSU j'`.
-/

open Subgroup (conjugateBy conjugateBy_one)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

local notation "σ" => unitaryInvolution K 2 k

/-! ### (C4′) -/

include hF in
theorem exists_cube_root_trace (hko : Odd k) : ∃ w : K, w ^ 2 + w + 1 = 0 ∧ w + σ w = 1 := by
  have h3 : 3 ∣ Nat.card Kˣ := by
    rw [CFSG.ClassicalGroups.Unitary.card_units_of_card hF, ← pow_mul, mul_comm, pow_mul]
    simpa using Nat.sub_dvd_pow_sub_pow 4 1 k
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨w, hw⟩ := exists_prime_orderOf_dvd_card' 3 h3
  have hw3 : (w : K) ^ 3 = 1 := by
    rw [← Units.val_pow_eq_pow_val, ← hw, pow_orderOf_eq_one, Units.val_one]
  have hw1 : (w : K) ≠ 1 := by
    intro h1
    have : w = 1 := Units.ext h1
    rw [this, orderOf_one] at hw
    norm_num at hw
  have hq : (w : K) ^ 2 + w + 1 = 0 := by
    have : ((w : K) - 1) * ((w : K) ^ 2 + w + 1) = 0 := by linear_combination hw3
    rcases mul_eq_zero.mp this with h | h
    · exact absurd (sub_eq_zero.mp h) hw1
    · exact h
  refine ⟨w, hq, ?_⟩
  have h2 : (2 : K) = 0 := two_eq_zero'
  rw [σ_pow, two_pow_mod_three_of_odd hko, pow_add, pow_mul, hw3, one_pow, one_mul]
  linear_combination hq - h2

theorem omg_mem_F4 (hω : omg hF ^ 2 + omg hF + 1 = 0) : omg hF ∈ fixF K 2 := by
  rw [mem_fixF]
  have h3 : omg hF ^ 3 = 1 := by
    have h2 : (2 : K) = 0 := two_eq_zero'
    linear_combination (omg hF - 1) * hω
  rw [show 2 ^ 2 = 3 + 1 by rfl, pow_succ, h3, one_mul]

/-- Entries of a product of matrices with entries in a subfield. -/
theorem mul_entries_mem {F : Subfield K} {A B : Matrix (Fin 3) (Fin 3) K}
    (hA : ∀ a b, A a b ∈ F) (hB : ∀ a b, B a b ∈ F) : ∀ a b, (A * B) a b ∈ F := by
  intro a b
  rw [Matrix.mul_apply]
  exact sum_mem fun c _ => mul_mem (hA a c) (hB c b)

theorem permMat_entries_mem (F : Subfield K) (s : Equiv.Perm (Fin 3)) (a b : Fin 3) :
    (permMat s : Matrix (Fin 3) (Fin 3) K) a b ∈ F := by
  simp only [permMat, Matrix.of_apply]
  split_ifs
  · exact one_mem F
  · exact zero_mem F

/-- The frame image of a permutation matrix. -/
theorem exists_frame_perm (s : Equiv.Perm (Fin 3)) :
    ∃ t : SUJ K 2 k, t ∈ m3t K k hF ∧ um (frameΦ hF t) = permMat s ∧
      mx t = frameR hF * permMat s * (frameP hF : Matrix (Fin 3) (Fin 3) K) := by
  obtain ⟨A, hA⟩ := permMat_mem (K := K) (k := k) s
  refine ⟨(frameΦ hF).symm A, ?_, ?_, ?_⟩
  · rw [mem_m3t, MulEquiv.apply_symm_apply]
    intro i
    exact ⟨s i, fun l hl => by rw [hA]; simp [permMat, hl]⟩
  · rw [MulEquiv.apply_symm_apply, hA]
  · rw [← hA, ← frameP_inv hF]
    rfl

theorem frame_not_center (hq : 2 ^ k ≠ 2) {t : SUJ K 2 k} {s : Equiv.Perm (Fin 3)}
    (ht : um (frameΦ hF t) = permMat s) (hs : s 0 ≠ 0) : t ∉ Subgroup.center (SUJ K 2 k) := by
  intro hz
  obtain ⟨c, hc⟩ := (mem_center_iff hF hq).1 hz
  have : (frameΦ hF t : GL (Fin 3) K) = Matrix.GeneralLinearGroup.scalar (Fin 3) c := by
    show frameP hF * (t : GL (Fin 3) K) * (frameP hF)⁻¹ = _
    rw [hc, mul_assoc, ← scalar_commute c (frameP hF)⁻¹, ← mul_assoc, mul_inv_cancel, one_mul]
  have h00 := congrFun (congrFun ht 0) 0
  simp only [um, this, Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply,
    Matrix.diagonal_apply_eq, permMat, Matrix.of_apply] at h00
  rw [if_neg (Ne.symm hs)] at h00
  exact c.ne_zero h00

theorem frame_pow_eq_one {t : SUJ K 2 k} {s : Equiv.Perm (Fin 3)} (ht : um (frameΦ hF t) = permMat s)
    {n : ℕ} (hn : (permMat s : Matrix (Fin 3) (Fin 3) K) ^ n = 1) : t ^ n = 1 := by
  apply (frameΦ hF).injective
  rw [map_pow, map_one]
  apply um_injective
  show (((frameΦ hF t) ^ n : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) = 1
  rw [Units.val_pow_eq_pow_val]
  show um (frameΦ hF t) ^ n = 1
  rw [ht]; exact hn

include hk in
/-- **(C4′)**: `6 ∣ |M4 1 ∩ M3|` (`k` an odd prime). -/
theorem M4E_M3 (h : IsU3SubIndex k 1) :
    ∃ g : PSUJ K 2 k, 6 ∣ Nat.card ↥(M4E K k hF 1 ⊓ conjugateBy g (M3E K k hF)) := by
  have hq := two_pow_ne_two hk
  have hko : Odd k := by simpa using subIdx_odd h
  have hω := omg_cube hF (exists_cube_root_trace hF hko)
  have hωF := omg_mem_F4 hF hω
  have hR : ∀ a b, frameR hF a b ∈ fixF K (2 * 1) := by
    intro a b
    fin_cases a <;> fin_cases b <;> simp [frameR] <;>
      first | exact one_mem _ | exact zero_mem _ | exact hωF | exact add_mem hωF (one_mem _)
  have hP : ∀ a b, (frameP hF : Matrix (Fin 3) (Fin 3) K) a b ∈ fixF K (2 * 1) := by
    intro a b
    fin_cases a <;> fin_cases b <;> simp [frameP] <;>
      first | exact one_mem _ | exact zero_mem _ | exact hωF | exact add_mem hωF (one_mem _)
  have key : ∀ s : Equiv.Perm (Fin 3), ∃ t : SUJ K 2 k, proj K 2 k t ∈
      M4E K k hF 1 ⊓ conjugateBy 1 (M3E K k hF) ∧ um (frameΦ hF t) = permMat s := by
    intro s
    obtain ⟨t, htm, hts, htx⟩ := exists_frame_perm hF s
    refine ⟨t, ⟨subSU_map_le_M4E hF h ⟨t, ?_, rfl⟩, by rw [conjugateBy_one]; exact ⟨t, htm, rfl⟩⟩, hts⟩
    rw [SetLike.mem_coe, mem_subSU, htx]
    exact mul_entries_mem (mul_entries_mem hR (permMat_entries_mem _ s)) hP
  set H := M4E K k hF 1 ⊓ conjugateBy 1 (M3E K k hF)
  -- an element of order 2
  obtain ⟨t2, ht2H, ht2⟩ := key (Equiv.swap 0 1)
  have ho2 : orderOf (proj K 2 k t2) = 2 := by
    apply orderOf_eq_prime
    · rw [← map_pow, frame_pow_eq_one hF ht2 (n := 2) (by
        ext a b; fin_cases a <;> fin_cases b <;>
          simp [permMat, sq, Matrix.mul_apply, Fin.sum_univ_three, Equiv.swap_apply_def]), map_one]
    · rw [Ne, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
      exact frame_not_center hF hq ht2 (by decide)
  -- an element of order 3
  obtain ⟨t3, ht3H, ht3⟩ := key (Equiv.swap 0 1 * Equiv.swap 1 2)
  have ho3 : orderOf (proj K 2 k t3) = 3 := by
    haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    apply orderOf_eq_prime
    · rw [← map_pow, frame_pow_eq_one hF ht3 (n := 3) (by
        ext a b; fin_cases a <;> fin_cases b <;>
          simp [permMat, pow_succ, Matrix.mul_apply, Fin.sum_univ_three, Equiv.swap_apply_def]),
        map_one]
    · rw [Ne, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
      exact frame_not_center hF hq ht3 (by decide)
  refine ⟨1, Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 2 3) ?_ ?_⟩
  · have := Subgroup.orderOf_dvd_natCard H ht2H; rwa [ho2] at this
  · have := Subgroup.orderOf_dvd_natCard H ht3H; rwa [ho3] at this

/-! ### (C6) -/

theorem even_iff_of_odd_div {g k : ℕ} (hg : g ∣ k) (hpos : 0 < g) (hodd : Odd (k / g)) :
    Even g ↔ Even k := by
  obtain ⟨c, rfl⟩ := hg
  rw [Nat.mul_div_cancel_left _ hpos] at hodd
  rw [Nat.even_mul]
  have : ¬ Even c := Nat.not_even_iff_odd.2 hodd
  tauto

/-- `g = gcd(j, j')` for two distinct subfield indices: `g ∣ k`, `k/g` odd, `g ∣ j`, `g ∣ j'`. -/
theorem gcd_subIdx {j j' : ℕ} (h : IsU3SubIndex k j) (h' : IsU3SubIndex k j') (hne : j ≠ j') :
    Nat.gcd j j' ∣ k ∧ 0 < Nat.gcd j j' ∧ Odd (k / Nat.gcd j j') := by
  set b := k / j
  set b' := k / j'
  have hb : j * b = k := Nat.mul_div_cancel' h.1
  have hb' : j' * b' = k := Nat.mul_div_cancel' h'.1
  have hbb : b ≠ b' := by
    intro he
    apply hne
    have hb0 : 0 < b := h.2.1.pos
    apply Nat.eq_of_mul_eq_mul_right hb0
    rw [hb, he, hb']
  have hdvd : b' ∣ j := by
    have : b' ∣ j * b := ⟨j', by rw [hb, ← hb', mul_comm]⟩
    rcases (Nat.Prime.dvd_mul h'.2.1).1 this with h1 | h1
    · exact h1
    · exact absurd ((Nat.prime_dvd_prime_iff_eq h'.2.1 h.2.1).1 h1).symm hbb
  obtain ⟨m, hm⟩ := hdvd
  have hj' : j' = m * b := by
    apply Nat.eq_of_mul_eq_mul_right h'.2.1.pos
    calc j' * b' = k := hb'
      _ = j * b := hb.symm
      _ = m * b * b' := by rw [hm]; ring
  have hg : Nat.gcd j j' = m := by
    rw [hm, hj', mul_comm b' m, Nat.gcd_mul_left, (Nat.coprime_primes h'.2.1 h.2.1).2 hbb.symm,
      mul_one]
  have hk : k = m * (b * b') := by rw [← hb, hm]; ring
  have hm0 : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h0 | h0
    · rw [h0] at hm; exact absurd hm (subIdx_pos h).ne'
    · exact h0
  rw [hg]
  refine ⟨⟨b * b', hk⟩, hm0, ?_⟩
  rw [hk, Nat.mul_div_cancel_left _ hm0]
  exact (subIdx_odd h).mul (subIdx_odd h')

include hk in
/-- **(C6)**: `|U₃(2^g)| ∣ |M4 j ∩ M4 j'|`, `g = gcd(j, j')`. -/
theorem M4E_M4 {j j' : ℕ} (h : IsU3SubIndex k j) (h' : IsU3SubIndex k j') (hne : j ≠ j') :
    ∃ g : PSUJ K 2 k,
      (2 ^ Nat.gcd j j') ^ 3 * ((2 ^ Nat.gcd j j') ^ 2 - 1) * ((2 ^ Nat.gcd j j') ^ 3 + 1) ∣
        Nat.card ↥(M4E K k hF j ⊓ conjugateBy g (M4E K k hF j')) * u3d (2 ^ Nat.gcd j j') := by
  obtain ⟨hgk, hg0, hgo⟩ := gcd_subIdx h h' hne
  set g := Nat.gcd j j'
  have hq := two_pow_ne_two hk
  set S := subSU K hF hgk hgo
  have hle : ∀ {i : ℕ} (hi : IsU3SubIndex k i), g ∣ i →
      S.map (proj K 2 k) ≤ M4E K k hF i := by
    intro i hi hgi
    refine (Subgroup.map_mono ?_).trans (subSU_map_le_M4E hF hi)
    intro x hx
    rw [mem_subSU] at hx ⊢
    exact fun a b => fixF_mono (Nat.mul_dvd_mul_left 2 hgi) (hx a b)
  have hS := card_map_proj' hF hk (center_le_subSU hF hgk hgo hq)
  rw [card_subSU hF hgk hgo hg0] at hS
  refine ⟨1, ?_⟩
  rw [conjugateBy_one, u3d_two_pow, if_congr (even_iff_of_odd_div hgk hg0 hgo) rfl rfl, ← u3d_two_pow,
    ← hS]
  exact Nat.mul_dvd_mul_right (Subgroup.card_dvd_of_le
    (le_inf (hle h (Nat.gcd_dvd_left j j')) (hle h' (Nat.gcd_dvd_right j j')))) _

end CDCompact.U3EvenConcrete
