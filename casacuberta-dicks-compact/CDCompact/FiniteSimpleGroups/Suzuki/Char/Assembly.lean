/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.Zeta
import CDCompact.FiniteSimpleGroups.Suzuki.Char.Arith

/-!
# The Suzuki character on the model `Sz(q)`

`model_char`: there is an irreducible character `χ` of `G = Sz(q)` (TauCeti model) with
`χ(1) = (q − 1)2^n`, `χ|_B = η` (so `Σ_B |χ|² = |B|` and `χ(u(0,1)) = −2^n`), and `χ = 0` on the
nonidentity elements of order dividing `q − 1`.

Route: `χ` from `exists_chi`; `χ = 0` on `T^#`, `Σ_S χ = 0` (`linear_orth`); `χ = δᵢ` on the
anisotropic tori (`aniso_const`); write `χ|_B = a₁η + a₂η̄ + ζ` (`a₁ = a₂ + 1`); the partition sums
(`partition_sum`) give (E1), (E2); `zeta_bound` gives (E4); `suzuki_arith` leaves only
`(δ₁, δ₂) = (1, −1)` with `s = ⟨χ|_B, χ|_B⟩ = 1`, whence `ζ = 0`, `a₂ = 0`.
-/

open CDCompact.Suzuki CDCompact.Suzuki.Points CDCompact.Suzuki.Ovoid CFSG
  CFSG.TwoRankLowerBound.Helpers CDCompact.TIInduction
open scoped BigOperators Classical

noncomputable section

namespace CDCompact.SuzukiChar

variable {n : ℕ}

/-! ### Vanishing on the conjugates of `T^#` -/

/-- A class function vanishing on `T^#` vanishes on every nonidentity odd element with a fixed
point. -/
theorem eq_zero_of_tor (hn : 1 ≤ n) {F : G n → ℂ} (hF : ∀ x g : G n, F (g * x * g⁻¹) = F x)
    (hT0 : ∀ κ : (Fq n)ˣ, κ ≠ 1 → F (h n κ) = 0) {g : G n} (hg1 : g ≠ 1)
    (hQ : ¬ ∃ Q : Sylow 2 (G n), g ∈ Q) (hf : ¬ IsFPF g) : F g = 0 := by
  have hG := isSz hn
  have hodd : Odd (orderOf g) := by
    rcases twoPow_or_odd hG g with ⟨k, hk⟩ | hodd
    · exact absurd (exists_sylow_of_twoPow hk) hQ
    · exact hodd
  obtain ⟨P, hP⟩ : ∃ P : Sylow 2 (G n), g • P = P := by
    by_contra h; push Not at h; exact hf h
  obtain ⟨P', hne, hmem⟩ := exists_tor_of_odd_fix hG hg1 hodd hP
  obtain ⟨y, hy1, hy2⟩ := exists_smul_pair hn (Ne.symm hne)
  have htor : tor P P' = Subgroup.conjugateBy y (T n) := by
    rw [← hy1, ← hy2, ← cj_tor, ← T_eq_tor hn]
  rw [htor, mem_cnj] at hmem
  obtain ⟨κ, hκ⟩ := mem_T.mp hmem
  have hκ1 : κ ≠ 1 := by
    rintro rfl
    rw [h_one] at hκ
    apply hg1
    calc g = y * (y⁻¹ * g * y) * y⁻¹ := by group
      _ = 1 := by rw [← hκ]; group
  have e : g = y * h n κ * y⁻¹ := by rw [hκ]; group
  rw [e, hF, hT0 κ hκ1]

theorem coprime_q_sub_one_q2 (n : ℕ) :
    Nat.Coprime (2 ^ (2 * n + 1) - 1) ((2 ^ (2 * n + 1)) ^ 2 + 1) := by
  have h1 : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
  have hodd : Odd (2 ^ (2 * n + 1) - 1) := odd_q_sub_one
  set a := 2 ^ (2 * n + 1) - 1
  have ha : 2 ^ (2 * n + 1) = a + 1 := by omega
  rw [ha]
  have : (a + 1) ^ 2 + 1 = a * (a + 2) + 2 := by ring
  rw [this, Nat.coprime_mul_left_add_right]
  exact Nat.Coprime.symm ((Nat.coprime_two_left).mpr hodd) |>.symm.symm

theorem eq_zero_of_orderOf_dvd (hn : 1 ≤ n) {F : G n → ℂ} (hF : ∀ x g : G n, F (g * x * g⁻¹) = F x)
    (hT0 : ∀ κ : (Fq n)ˣ, κ ≠ 1 → F (h n κ) = 0) {g : G n} (hg1 : g ≠ 1)
    (hd : orderOf g ∣ 2 ^ (2 * n + 1) - 1) : F g = 0 := by
  have hG := isSz hn
  apply eq_zero_of_tor hn hF hT0 hg1
  · rintro ⟨Q, hQ⟩
    obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp Q.isPGroup) ⟨g, hQ⟩
    rw [Subgroup.orderOf_mk] at hk
    rw [hk] at hd
    have hk0 : k = 0 := by
      rcases k with _ | k
      · rfl
      · exfalso
        have := (dvd_pow_self 2 (Nat.succ_ne_zero k)).trans hd
        exact (Nat.not_even_iff_odd.mpr odd_q_sub_one) (even_iff_two_dvd.mpr this)
    rw [hk0, pow_zero, orderOf_eq_one_iff] at hk
    exact hg1 hk
  · intro hf
    obtain ⟨-, hd2⟩ := (fpf_iff hG).mp hf
    have := Nat.eq_one_of_dvd_coprimes (coprime_q_sub_one_q2 n) hd hd2
    exact hg1 (orderOf_eq_one_iff.mp this)

/-! ### Sums over `covA` -/

theorem sum_covA_const {A : Subgroup (G n)} {F : G n → ℂ}
    (hF : ∀ x g : G n, F (g * x * g⁻¹) = F x) {c : ℂ} (hc : ∀ a ∈ A, a ≠ 1 → F a = c) :
    ∑ g ∈ Finset.univ.filter (· ∈ covA A), F g = c * (covA A).ncard := by
  have e : ∀ g ∈ Finset.univ.filter (· ∈ covA A), F g = c := by
    intro g hg
    obtain ⟨x, -, a, ha, -, h1, rfl⟩ := (Finset.mem_filter.mp hg).2
    rw [hF, hc a ha h1]
  rw [Finset.sum_congr rfl e, Finset.sum_const, nsmul_eq_mul, mul_comm]
  rw [← Set.ncard_coe_finset, Finset.coe_filter_univ, Set.ofPred_mem_eq]

theorem bip_smul_right {X : Type} [Group X] [Fintype X] (c : ℂ) (f g : X → ℂ) :
    BlocksInnerProduct f (c • g) = starRingEnd ℂ c * BlocksInnerProduct f g := by
  simp only [BlocksInnerProduct, Pi.smul_apply, smul_eq_mul, map_mul, Finset.mul_sum]
  refine Finset.sum_congr rfl fun x _ => ?_
  ring

/-! ### The main theorem on the model -/

local notation "qR" => ((2 : ℝ) ^ (2 * n + 1))
local notation "rR" => ((2 : ℝ) ^ (n + 1))

set_option maxHeartbeats 1000000 in
theorem model_char (hn : 1 ≤ n) :
    ∃ χ : G n → ℂ, χ ∈ BlocksIrr (G n) ∧
      χ 1 = (((2 ^ (2 * n + 1) - 1) * 2 ^ n : ℕ) : ℂ) ∧
      (∑ x : ↥(B n), ‖χ x‖ ^ 2 = (Nat.card ↥(B n) : ℝ)) ∧
      χ (u n 0 1) = -(2 ^ n : ℂ) ∧
      (∀ g : G n, g ≠ 1 → orderOf g ∣ 2 ^ (2 * n + 1) - 1 → χ g = 0) := by
  have hG := isSz hn
  obtain ⟨η, hηirr, hη1, hη0, hηz, hηr, hηζ⟩ := exists_eta hn
  obtain ⟨χ, hχ, hnr, hdiff⟩ := exists_chi hn hηirr hη0 hηr
  obtain ⟨hT0, hS0⟩ := linear_orth hn hχ hnr
  set D := toriData hn with hD
  obtain ⟨δ₁, hδ₁, hA₁⟩ := aniso_const hn D.isAniso_Ap hχ hnr
  obtain ⟨δ₂, hδ₂, hA₂⟩ := aniso_const hn D.isAniso_Am hχ hnr
  have hχv : χ ∈ BlocksVChar (G n) := AddSubgroup.subset_closure hχ
  have hcl := blocksVChar_isClassFunction hχv
  have hcl' : ∀ x g : G n, χ (g * x * g⁻¹) = χ x := fun x g => hcl x g
  have hηv : η ∈ BlocksVChar ↥(B n) := AddSubgroup.subset_closure hηirr
  have hηb : (fun x => starRingEnd ℂ (η x)) ∈ BlocksIrr ↥(B n) :=
    CFSG.DirectProduct.star_comp_mem_blocksIrr hηirr
  have hne : η ≠ fun x => starRingEnd ℂ (η x) := fun h => hηr (congrFun h (uB 1 0))
  -- `χ` vanishes on `B ∖ S`
  have hχB0 : ∀ x : ↥(B n), x ∉ SB n → χ x = 0 := by
    intro x hx
    obtain ⟨κ, a, b, hab⟩ := mem_B.mp x.2
    have hκ : κ ≠ 1 := by
      rintro rfl
      apply hx
      apply Subgroup.mem_subgroupOf.mpr
      rw [← hab, h_one, one_mul]; exact u_mem_S a b
    obtain ⟨y, hy⟩ := exists_conj_hu hn hκ a b
    rw [← hab, ← hy, hcl, hT0 κ hκ]
  -- the coefficients `a₁ = ⟨χ|_B, η⟩`, `a₂ = ⟨χ|_B, η̄⟩`
  set χB : ↥(B n) → ℂ := fun x => χ x with hχB
  have hχBv : χB ∈ BlocksVChar ↥(B n) := blocksVChar_restrict _ hχv
  have hχBcl : BlocksIsClassFunction χB := blocksVChar_isClassFunction hχBv
  obtain ⟨a₁, ha₁⟩ := bip_int hχBv hηv
  obtain ⟨a₂, ha₂⟩ := bip_int hχBv (AddSubgroup.subset_closure hηb)
  have hηη := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hηirr
  have hηbηb := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hηb
  have hηηb : BlocksInnerProduct η (fun x => starRingEnd ℂ (η x)) = 0 := by
    rw [CFSG.DirectProduct.blocksInnerProduct_of_mem hηirr hηb, ite_eq_right hne]
  have hηbη : BlocksInnerProduct (fun x => starRingEnd ℂ (η x)) η = 0 := by
    rw [CFSG.DirectProduct.blocksInnerProduct_of_mem hηb hηirr, ite_eq_right (Ne.symm hne)]
  have ha : a₁ = a₂ + 1 := by
    have hd : χB - (fun x => starRingEnd ℂ (χB x)) = η - fun x => starRingEnd ℂ (η x) := by
      funext x; simp only [Pi.sub_apply, hχB]; exact hdiff x
    have h1 := congrArg (fun f => BlocksInnerProduct f η) hd
    rw [bip_sub_left, bip_sub_left, hηη, hηbη, ha₁] at h1
    have h2 := bip_conj_conj χB (fun x => starRingEnd ℂ (η x))
    simp only [Complex.conj_conj] at h2
    rw [h2, ha₂, map_intCast] at h1
    have : ((a₁ - a₂ : ℤ) : ℂ) = ((1 : ℤ) : ℂ) := by push_cast; linear_combination h1
    have := Int.cast_injective this
    omega
  -- the remainder `ζ`
  set ζ : ↥(B n) → ℂ := χB - (a₁ : ℂ) • η - (a₂ : ℂ) • (fun x => starRingEnd ℂ (η x)) with hζ
  have hζv : ζ ∈ BlocksVChar ↥(B n) := by
    refine (BlocksVChar ↥(B n)).sub_mem ((BlocksVChar ↥(B n)).sub_mem hχBv ?_) ?_
    · rw [show (a₁ : ℂ) • η = a₁ • η by funext x; simp]
      exact (BlocksVChar ↥(B n)).zsmul_mem hηv a₁
    · rw [show (a₂ : ℂ) • (fun x => starRingEnd ℂ (η x)) = a₂ • (fun x => starRingEnd ℂ (η x)) by
        funext x; simp]
      exact (BlocksVChar ↥(B n)).zsmul_mem (AddSubgroup.subset_closure hηb) a₂
  have hζcl : BlocksIsClassFunction ζ := blocksVChar_isClassFunction hζv
  have hζ0 : ∀ x : ↥(B n), x ∉ SB n → ζ x = 0 := by
    intro x hx
    simp [hζ, hχB, hχB0 x hx, hη0 x hx]
  have hζη : BlocksInnerProduct ζ η = 0 := by
    rw [hζ, bip_sub_left, bip_sub_left, bip_smul_left, bip_smul_left, ha₁, hηη, hηbη]; ring
  have hζηb : BlocksInnerProduct ζ (fun x => starRingEnd ℂ (η x)) = 0 := by
    rw [hζ, bip_sub_left, bip_sub_left, bip_smul_left, bip_smul_left, ha₂, hηηb, hηbηb]; ring
  -- `Σ_B ζ = 0`
  have hsumB : ∀ F : ↥(B n) → ℂ, (∀ x : ↥(B n), x ∉ SB n → F x = 0) →
      ∑ x : ↥(B n), F x = ∑ a : Fq n, ∑ b : Fq n, F (uB a b) := by
    intro F hF
    rw [sum_B, Finset.sum_eq_single (1 : (Fq n)ˣ)]
    · refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
      rw [show hB (1 : (Fq n)ˣ) * uB a b = uB a b from Subtype.ext (by simp [h_one])]
    · intro κ _ hκ
      refine Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => hF _ ?_
      intro h
      have := Subgroup.mem_subgroupOf.mp h
      rw [Subgroup.coe_mul, coe_hB, coe_uB, h_mul_u_mem_S_iff] at this
      exact hκ this
    · intro h; exact absurd (Finset.mem_univ _) h
  have hη1' : (fun _ : ↥(B n) => (1 : ℂ)) ∈ BlocksIrr ↥(B n) :=
    CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (1 : ↥(B n) →* ℂ)
  have hsum_irr : ∀ f : ↥(B n) → ℂ, f ∈ BlocksIrr ↥(B n) → f ≠ (fun _ => 1) →
      ∑ x : ↥(B n), f x = 0 := by
    intro f hf hf1
    have := CFSG.DirectProduct.blocksInnerProduct_of_mem hf hη1'
    rw [ite_eq_right hf1] at this
    simp only [BlocksInnerProduct, map_one, mul_one] at this
    exact (mul_eq_zero.mp this).resolve_left (inv_ne_zero (by exact_mod_cast Nat.card_pos.ne'))
  obtain ⟨dη, hdη0, hdη⟩ := blocksIrr_one_eq_nat hηirr
  have hNη : 2 * dη = (2 ^ (2 * n + 1) - 1) * 2 ^ (n + 1) := by
    have h := hη1
    rw [hdη] at h
    exact_mod_cast h
  have hη1ne : η ≠ fun _ => 1 := by
    intro h
    have e := congrFun h 1
    rw [hdη] at e
    have hd1 : dη = 1 := by exact_mod_cast e
    rw [hd1] at hNη
    have h8 := eight_le_q hn
    have h4 : 4 ≤ 2 ^ (n + 1) := by
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ (n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h7 : 7 ≤ 2 ^ (2 * n + 1) - 1 := by omega
    nlinarith
  have hηb1ne : (fun x => starRingEnd ℂ (η x)) ≠ fun _ => 1 := by
    intro h; apply hη1ne; funext x
    have := congrFun h x
    have h2 : η x = 1 := by rw [← Complex.conj_conj (η x), this, map_one]
    exact h2
  have hζsum : ∑ x : ↥(B n), ζ x = 0 := by
    have e1 : ∑ x : ↥(B n), χB x = 0 := by
      rw [hsumB χB (fun x hx => hχB0 x hx)]
      simpa [hχB] using hS0
    simp only [hζ, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Finset.sum_sub_distrib,
      ← Finset.mul_sum, e1, hsum_irr η hηirr hη1ne, hsum_irr _ hηb hηb1ne, mul_zero, sub_zero]
  -- the bound from `ζ`
  have hzb := zeta_bound hn ζ hζcl hζ0 hζsum (hηζ ζ hζcl hζη hζηb)
  -- `s = ⟨χ|_B, χ|_B⟩ = a₁² + a₂² + ⟨ζ, ζ⟩`
  obtain ⟨s, hs⟩ := bip_int hχBv hχBv
  have hχBdec : χB = ζ + (a₁ : ℂ) • η + (a₂ : ℂ) • (fun x => starRingEnd ℂ (η x)) := by
    rw [hζ]; abel
  have hsdec : BlocksInnerProduct χB χB = BlocksInnerProduct ζ ζ + (a₁ : ℂ) ^ 2 + (a₂ : ℂ) ^ 2 := by
    have hζηc : BlocksInnerProduct η ζ = 0 := by rw [← bip_conj_symm, hζη, map_zero]
    have hζηbc : BlocksInnerProduct (fun x => starRingEnd ℂ (η x)) ζ = 0 := by
      rw [← bip_conj_symm, hζηb, map_zero]
    rw [hχBdec]
    simp only [bip_add_left, bip_add_right, bip_smul_left, bip_smul_right, hζη, hζηb, hζηc,
      hζηbc, hηη, hηηb, hηbη, hηbηb, map_intCast]
    ring
  -- `ζ(1)`
  obtain ⟨dχ, hdχ0, hdχ⟩ := blocksIrr_one_eq_nat hχ
  have hζ1 : ζ 1 = dχ - ((a₁ + a₂ : ℤ) : ℂ) * dη := by
    simp only [hζ, hχB, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, OneMemClass.coe_one, hdχ, hdη,
      map_natCast]
    push_cast; ring
  -- the global sums
  have hp := partition_sum hn D χ hcl' (fun g hg1 hQ hf => eq_zero_of_tor hn hcl' hT0 hg1 hQ hf)
  have hp2 := partition_sum hn D (fun g => χ g * starRingEnd ℂ (χ g))
    (fun x g => by simp only [hcl'])
    (fun g hg1 hQ hf => by simp [eq_zero_of_tor hn hcl' hT0 hg1 hQ hf])
  rw [sum_covA_const hcl' hA₁, sum_covA_const hcl' hA₂, hS0] at hp
  rw [sum_covA_const (c := (δ₁ : ℂ) * starRingEnd ℂ δ₁)
      (fun x g => by simp only [hcl']) (fun a ha h1 => by rw [hA₁ a ha h1]),
    sum_covA_const (c := (δ₂ : ℂ) * starRingEnd ℂ δ₂)
      (fun x g => by simp only [hcl']) (fun a ha h1 => by rw [hA₂ a ha h1])] at hp2
  -- `Σ_G χ = 0`, `Σ_G |χ|² = |G|`
  have h1irr : (fun _ : G n => (1 : ℂ)) ∈ BlocksIrr (G n) :=
    CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (1 : G n →* ℂ)
  have hχ1 : χ ≠ fun _ => 1 := by
    intro h; apply hnr; rw [h]; funext g; simp
  have hsumG : ∑ g : G n, χ g = 0 := by
    have := CFSG.DirectProduct.blocksInnerProduct_of_mem hχ h1irr
    rw [ite_eq_right hχ1] at this
    simp only [BlocksInnerProduct, map_one, mul_one] at this
    exact (mul_eq_zero.mp this).resolve_left (inv_ne_zero (by exact_mod_cast Nat.card_pos.ne'))
  have hsumG2 : ∑ g : G n, χ g * starRingEnd ℂ (χ g) = Nat.card (G n) := by
    have := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hχ
    simp only [BlocksInnerProduct] at this
    have hc : (Nat.card (G n) : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    field_simp at this
    linear_combination this
  -- `Σ_S |χ|² = |B| s`
  have hSs : ∑ a : Fq n, ∑ b : Fq n, χ (u n a b) * starRingEnd ℂ (χ (u n a b)) =
      Nat.card ↥(B n) * s := by
    have := hsumB (fun x => χB x * starRingEnd ℂ (χB x)) (fun x hx => by
      simp [hχB, hχB0 x hx])
    simp only [hχB, coe_uB] at this
    rw [← this]
    have h2 : BlocksInnerProduct χB χB =
        (Nat.card ↥(B n) : ℂ)⁻¹ * ∑ x : ↥(B n), χ x * starRingEnd ℂ (χ x) := rfl
    rw [hs] at h2
    rw [h2]
    have hc : (Nat.card ↥(B n) : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    field_simp
  rw [hsumG2, hSs] at hp2
  -- real equations
  have hq1 : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
  have hrq := r_lt_q hn
  have h8 := eight_le_q hn
  have hqq : 2 ^ (2 * n + 1) ≤ (2 ^ (2 * n + 1)) ^ 2 := Nat.le_self_pow (by norm_num) _
  have hqqr : 2 ^ (n + 1) ≤ (2 ^ (2 * n + 1)) ^ 2 - 2 ^ (2 * n + 1) := by
    have : 2 ^ (2 * n + 1) + 2 ^ (n + 1) ≤ (2 ^ (2 * n + 1)) ^ 2 := by nlinarith
    omega
  have hNp := card_covA_plus hG D.isAniso_Ap D.card_Ap
  have hNm := card_covA_minus hG D.isAniso_Am D.card_Am
  have hNp' : 4 * ((covA D.Ap).ncard : ℂ) = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) *
      ((2 ^ (2 * n + 1)) ^ 2 - 2 ^ (2 * n + 1) + 2 ^ (n + 1)) := by
    have := congrArg (Nat.cast : ℕ → ℂ) hNp
    push_cast [hq1, hqq] at this
    exact this
  have hNm' : 4 * ((covA D.Am).ncard : ℂ) = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) *
      ((2 ^ (2 * n + 1)) ^ 2 - 2 ^ (2 * n + 1) - 2 ^ (n + 1)) := by
    have := congrArg (Nat.cast : ℕ → ℂ) hNm
    push_cast [hq1, hqq, hqqr] at this
    exact this
  have hcardG : (Nat.card (G n) : ℂ) = (2 ^ (2 * n + 1)) ^ 2 * ((2 ^ (2 * n + 1)) ^ 2 + 1) *
      (2 ^ (2 * n + 1) - 1) := by
    rw [card_suzukiGroup hn]; push_cast [hq1]; ring
  have hcardB : (Nat.card ↥(B n) : ℂ) = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) := by
    rw [card_B]; push_cast [hq1]; ring
  rw [hcardG, hcardB] at hp2
  rw [hdχ] at hp hp2
  -- move to `ℝ`
  have hrr : (2 : ℝ) ^ (n + 1) * 2 ^ (n + 1) = 2 * 2 ^ (2 * n + 1) := by
    rw [← pow_add, show n + 1 + (n + 1) = 2 * n + 1 + 1 by ring, pow_succ]; ring
  have hr4 : (4 : ℝ) ≤ 2 ^ (n + 1) := by
    calc (4 : ℝ) = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ (n + 1) := pow_le_pow_right₀ (by norm_num) (by omega)
  have hδconj₁ : (δ₁ : ℂ) * starRingEnd ℂ δ₁ = ((δ₁ ^ 2 : ℤ) : ℂ) := by
    rw [map_intCast]; push_cast; ring
  have hδconj₂ : (δ₂ : ℂ) * starRingEnd ℂ δ₂ = ((δ₂ ^ 2 : ℤ) : ℂ) := by
    rw [map_intCast]; push_cast; ring
  rw [hδconj₁, hδconj₂] at hp2
  have hdχc : (dχ : ℂ) * starRingEnd ℂ (dχ : ℂ) = ((dχ ^ 2 : ℕ) : ℂ) := by
    rw [map_natCast]; push_cast; ring
  rw [hdχc] at hp2
  have hE1 : 4 * (dχ : ℝ) = (qR - 1) * ((qR ^ 2 - qR + rR) * δ₁ + (qR ^ 2 - qR - rR) * δ₂) := by
    have hc : ((4 * (dχ : ℝ) : ℝ) : ℂ) =
        (((qR - 1) * ((qR ^ 2 - qR + rR) * δ₁ + (qR ^ 2 - qR - rR) * δ₂) : ℝ) : ℂ) := by
      push_cast
      have hq2 : ((2 : ℂ) ^ (2 * n + 1)) ^ 2 ≠ 0 := pow_ne_zero _ (pow_ne_zero _ two_ne_zero)
      apply mul_left_cancel₀ hq2
      linear_combination 4 * hp + (δ₁ : ℂ) * hNp' + (δ₂ : ℂ) * hNm' - 4 * hsumG
    exact_mod_cast hc
  have hE2 : 4 * ((qR ^ 2 + 1) * qR ^ 2 * (qR - 1) * s) = 4 * (qR ^ 2 * (qR - 1) * (qR ^ 2 + 1)) +
      4 * (qR ^ 2 * (dχ : ℝ) ^ 2) -
        qR ^ 2 * (qR - 1) * ((qR ^ 2 - qR + rR) * δ₁ ^ 2 + (qR ^ 2 - qR - rR) * δ₂ ^ 2) := by
    have hc : ((4 * ((qR ^ 2 + 1) * qR ^ 2 * (qR - 1) * s) : ℝ) : ℂ) =
        ((4 * (qR ^ 2 * (qR - 1) * (qR ^ 2 + 1)) + 4 * (qR ^ 2 * (dχ : ℝ) ^ 2) -
          qR ^ 2 * (qR - 1) * ((qR ^ 2 - qR + rR) * δ₁ ^ 2 + (qR ^ 2 - qR - rR) * δ₂ ^ 2) : ℝ) :
            ℂ) := by
      push_cast
      push_cast at hp2
      linear_combination (-4 : ℂ) * hp2 - ((δ₁ : ℂ) ^ 2) * hNp' - ((δ₂ : ℂ) ^ 2) * hNm'
    exact_mod_cast hc
  -- (E3), (E4)
  have hdηR : (2 : ℝ) * dη = (qR - 1) * rR := by
    have := congrArg (Nat.cast : ℕ → ℝ) hNη
    push_cast [hq1] at this
    exact this
  set aR : ℝ := ((dχ : ℝ) - ((a₁ + a₂ : ℤ) : ℝ) * dη) / (qR - 1) with haR
  have hq1R : (0 : ℝ) < qR - 1 := by
    have : (8 : ℝ) ≤ 2 ^ (2 * n + 1) := by exact_mod_cast h8
    linarith
  have hmul : (qR - 1) * aR = (dχ : ℝ) - ((a₁ + a₂ : ℤ) : ℝ) * dη := by
    rw [haR]; field_simp
  have hE3 : (dχ : ℝ) = (qR - 1) * (rR / 2 + rR * a₂ + aR) := by
    rw [mul_add, hmul, ha]
    push_cast
    linear_combination ((2 * (a₂ : ℝ) + 1) / 2) * hdηR
  have hζ1R : ζ 1 = ((aR * (qR - 1) : ℝ) : ℂ) := by
    rw [hζ1, mul_comm aR, hmul]
    push_cast; ring
  have hE4 : (1 + (a₂ : ℝ)) ^ 2 + (a₂ : ℝ) ^ 2 + aR ^ 2 ≤ s := by
    have hsR : (s : ℂ) = BlocksInnerProduct ζ ζ + (a₁ : ℂ) ^ 2 + (a₂ : ℂ) ^ 2 := by
      rw [← hs, ← hsdec]
    have hre := congrArg Complex.re hsR
    simp only [Complex.intCast_re, Complex.add_re] at hre
    have e1 : ((a₁ : ℂ) ^ 2).re = (a₁ : ℝ) ^ 2 := by
      rw [← Complex.ofReal_intCast, ← Complex.ofReal_pow, Complex.ofReal_re]
    have e2 : ((a₂ : ℂ) ^ 2).re = (a₂ : ℝ) ^ 2 := by
      rw [← Complex.ofReal_intCast, ← Complex.ofReal_pow, Complex.ofReal_re]
    rw [e1, e2] at hre
    rw [hζ1R, Complex.norm_real, Real.norm_eq_abs, sq_abs] at hzb
    have : aR ^ 2 ≤ (BlocksInnerProduct ζ ζ).re := by
      have hp' : 0 < (qR - 1) ^ 2 := by positivity
      have : (aR * (qR - 1)) ^ 2 = (qR - 1) ^ 2 * aR ^ 2 := by ring
      rw [this] at hzb
      exact le_of_mul_le_mul_left hzb hp'
    rw [ha] at hre
    push_cast at hre
    nlinarith
  have hDpos : (0 : ℝ) < dχ := by exact_mod_cast hdχ0
  obtain ⟨hδ₁1, hδ₂1, hD2, hs1⟩ := suzuki_arith (D := (dχ : ℝ)) (s := (s : ℝ)) (a := aR)
    (b := (a₂ : ℝ)) hr4 hrr (by omega) (by omega) hE1 hE2 hE3 hE4 hDpos
  -- `s = 1` forces `ζ = 0` and `a₂ = 0`
  have hs1' : s = 1 := by exact_mod_cast hs1
  have hζζ : BlocksInnerProduct ζ ζ = 0 ∧ a₂ = 0 := by
    have hsR : (1 : ℂ) = BlocksInnerProduct ζ ζ + (a₁ : ℂ) ^ 2 + (a₂ : ℂ) ^ 2 := by
      rw [← hsdec, hs, hs1']; norm_num
    have hreal : (BlocksInnerProduct ζ ζ).im = 0 := by
      simp only [BlocksInnerProduct]
      have e : ∀ x : ↥(B n), ζ x * starRingEnd ℂ (ζ x) = ((‖ζ x‖ ^ 2 : ℝ) : ℂ) := by
        intro x; rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
      simp only [e, ← Complex.ofReal_sum, ← Complex.ofReal_natCast, ← Complex.ofReal_inv,
        ← Complex.ofReal_mul, Complex.ofReal_im]
    have hnn : 0 ≤ (BlocksInnerProduct ζ ζ).re := by
      simp only [BlocksInnerProduct]
      have e : ∀ x : ↥(B n), ζ x * starRingEnd ℂ (ζ x) = ((‖ζ x‖ ^ 2 : ℝ) : ℂ) := by
        intro x; rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
      simp only [e, ← Complex.ofReal_sum, ← Complex.ofReal_natCast, ← Complex.ofReal_inv,
        ← Complex.ofReal_mul, Complex.ofReal_re]
      positivity
    have hre := congrArg Complex.re hsR
    simp only [Complex.one_re, Complex.add_re] at hre
    have e1 : ((a₁ : ℂ) ^ 2).re = (a₁ : ℝ) ^ 2 := by
      rw [← Complex.ofReal_intCast, ← Complex.ofReal_pow, Complex.ofReal_re]
    have e2 : ((a₂ : ℂ) ^ 2).re = (a₂ : ℝ) ^ 2 := by
      rw [← Complex.ofReal_intCast, ← Complex.ofReal_pow, Complex.ofReal_re]
    rw [e1, e2, ha] at hre
    push_cast at hre
    have hint : (a₂ + 1) ^ 2 + a₂ ^ 2 ≤ 1 := by
      have : ((a₂ + 1) ^ 2 + a₂ ^ 2 : ℝ) ≤ 1 := by nlinarith
      exact_mod_cast this
    have ha₂ : a₂ = 0 ∨ a₂ = -1 := by
      have h1 : -1 ≤ a₂ := by nlinarith
      have h2 : a₂ ≤ 0 := by nlinarith
      omega
    have hz : (BlocksInnerProduct ζ ζ).re = 0 := by
      rcases ha₂ with h | h <;> rw [h] at hre <;> push_cast at hre <;> linarith
    refine ⟨Complex.ext hz hreal, ?_⟩
    rcases ha₂ with h | h
    · exact h
    · exfalso
      -- `χ|_B = −η̄` would give `χ(1) < 0`
      have hζ0' := inner_self_eq_zero (Complex.ext hz hreal)
      have := congrFun hζ0' 1
      rw [hζ1, h, ha, h] at this
      simp only [Pi.zero_apply] at this
      have : (dχ : ℂ) = -(dη : ℂ) := by push_cast at this; linear_combination this
      have : ((dχ + dη : ℕ) : ℂ) = 0 := by push_cast; linear_combination this
      have := Nat.cast_eq_zero.mp this
      omega
  obtain ⟨hζζ0, ha₂0⟩ := hζζ
  have hζz := inner_self_eq_zero hζζ0
  have hχη : ∀ x : ↥(B n), χ x = η x := by
    intro x
    have := congrFun hζz x
    simp only [hζ, hχB, Pi.sub_apply, Pi.smul_apply, smul_eq_mul, Pi.zero_apply, ha, ha₂0] at this
    push_cast at this
    linear_combination this
  refine ⟨χ, hχ, ?_, ?_, ?_, ?_⟩
  · rw [hdχ]
    have : (2 : ℝ) * dχ = 2 * ((2 ^ (2 * n + 1) - 1 : ℝ) * 2 ^ n) := by
      rw [hD2, pow_succ]; ring
    have h' : (dχ : ℝ) = ((2 ^ (2 * n + 1) - 1) * 2 ^ n : ℕ) := by
      push_cast [hq1]; linarith
    exact_mod_cast h'
  · have := hs
    rw [hs1'] at this
    simp only [BlocksInnerProduct, Int.cast_one] at this
    have hc : (Nat.card ↥(B n) : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    have h2 : ∑ x : ↥(B n), χB x * starRingEnd ℂ (χB x) = Nat.card ↥(B n) := by
      field_simp at this; linear_combination this
    have e : ∀ x : ↥(B n), χB x * starRingEnd ℂ (χB x) = ((‖χ x‖ ^ 2 : ℝ) : ℂ) := by
      intro x; rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    simp only [e, ← Complex.ofReal_sum] at h2
    exact_mod_cast h2
  · have := hχη (uB 0 1)
    rw [coe_uB] at this
    rw [this]
    have h2 := hηz 1 one_ne_zero
    rw [pow_succ] at h2
    linear_combination h2 / 2
  · intro g hg1 hd
    exact eq_zero_of_orderOf_dvd hn hcl' hT0 hg1 hd

end CDCompact.SuzukiChar

end
