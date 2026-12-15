/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.ToriValues

/-!
# The exceptional pair `χ, χ̄` (C2(b))

With `η` from `exists_eta`, `β = η − η̄` is a class function of `B` supported on `S^#`. Since `S`
is TI with `N(S) = B` and the elements of `B ∖ S` have odd order, `α = Ind_B^G β` restricts to `β`
on `B` (`ind_beta_restrict`), so `‖α‖² = ‖β‖² = 2` and `α(1) = 0`. Hence `α = χ − χ'` with `χ ≠ χ'`
irreducible; `ᾱ = −α` forces `χ' = χ̄` and `χ ≠ χ̄` (`exists_chi`).
-/

open CDCompact.Suzuki CDCompact.Suzuki.Points CFSG CFSG.TwoRankLowerBound.Helpers
  CDCompact.TIInduction
open scoped BigOperators Classical

noncomputable section

namespace CDCompact.SuzukiChar

variable {n : ℕ}

theorem h_pow (κ : (Fq n)ˣ) (m : ℕ) : h n κ ^ m = h n (κ ^ m) := by
  induction m with
  | zero => simp [h_one]
  | succ m ih => rw [pow_succ, ih, ← h_mul, pow_succ]

theorem orderOf_h_dvd (κ : (Fq n)ˣ) : orderOf (h n κ) ∣ 2 ^ (2 * n + 1) - 1 := by
  apply orderOf_dvd_of_pow_eq_one
  rw [h_pow, ← card_units_Fq, Nat.card_eq_fintype_card, pow_card_eq_one, h_one]
/-- A conjugate of `h(κ)`, `κ ≠ 1`, is not in `S` (odd order). -/
theorem conj_h_not_mem_S {κ : (Fq n)ˣ} (hκ : κ ≠ 1) (g : G n) : g⁻¹ * h n κ * g ∉ S n := by
  intro hS
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp (TauCeti.Suzuki.isPGroup_unipotentSubgroupOf n)) ⟨_, hS⟩
  rw [Subgroup.orderOf_mk] at hk
  have ho : orderOf (g⁻¹ * h n κ * g) = orderOf (h n κ) := by
    rw [show g⁻¹ * h n κ * g = g⁻¹ * h n κ * g⁻¹⁻¹ by rw [inv_inv], ← MulAut.conj_apply,
      MulEquiv.orderOf_eq]
  rw [ho] at hk
  have hd := orderOf_h_dvd κ
  rw [hk] at hd
  have hk0 : k = 0 := by
    rcases k with _ | k
    · rfl
    · exfalso
      have := (dvd_pow_self 2 (Nat.succ_ne_zero k)).trans hd
      exact (Nat.not_even_iff_odd.mpr odd_q_sub_one) (even_iff_two_dvd.mpr this)
  rw [hk0, pow_zero, orderOf_eq_one_iff] at hk
  exact hκ (h_eq_one_iff.mp hk)

theorem conj_hu_not_mem_S {κ : (Fq n)ˣ} (hκ : κ ≠ 1) (hn : 1 ≤ n) (a b : Fq n) (g : G n) :
    g⁻¹ * (h n κ * u n a b) * g ∉ S n := by
  obtain ⟨y, hy⟩ := exists_conj_hu hn hκ a b
  rw [← hy]
  have : g⁻¹ * (y * h n κ * y⁻¹) * g = (y⁻¹ * g)⁻¹ * h n κ * (y⁻¹ * g) := by group
  rw [this]
  exact conj_h_not_mem_S hκ _

theorem mem_S_of_mem_SB {x : ↥(B n)} (hx : x ∈ SB n) : (x : G n) ∈ S n :=
  Subgroup.mem_subgroupOf.mp hx

/-- **TI restriction.** For a class function `β` of `B` vanishing off `S`, with `β(1) = 0`,
`Ind_B^G β` restricts to `β` on `B`. -/
theorem ind_beta_restrict (hn : 1 ≤ n) (β : ↥(B n) → ℂ) (hβ : BlocksIsClassFunction β)
    (hβ0 : ∀ x : ↥(B n), x ∉ SB n → β x = 0) (hβ1 : β 1 = 0) (b : ↥(B n)) :
    inducedFunction (B n) β b = β b := by
  by_cases hbS : (b : G n) ∈ S n
  · by_cases hb1 : (b : G n) = 1
    · have : b = 1 := Subtype.ext hb1
      rw [this, OneMemClass.coe_one, inducedFunction_one, hβ1, mul_zero]
    · rw [inducedFunction_eq_sum_of_TI (B n) (B n) Subgroup.le_normalizer β b.2
        (fun g hg => mem_B_of_conj_S hn hbS hb1 hg)]
      have : ∀ x : ↥(B n), β ⟨(x : G n)⁻¹ * b * x, (B n).mul_mem ((B n).mul_mem
          ((B n).inv_mem x.2) b.2) x.2⟩ = β b := by
        intro x
        have e : (⟨(x : G n)⁻¹ * b * x, (B n).mul_mem ((B n).mul_mem
          ((B n).inv_mem x.2) b.2) x.2⟩ : ↥(B n)) = x⁻¹ * b * x⁻¹⁻¹ := by
          apply Subtype.ext; simp
        rw [e, hβ]
      simp only [this, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Nat.card_eq_fintype_card]
      rw [← mul_assoc, inv_mul_cancel₀ (by exact_mod_cast Nat.card_pos.ne'), one_mul]
  · have hb : b ∉ SB n := fun h => hbS (mem_S_of_mem_SB h)
    rw [hβ0 b hb]
    obtain ⟨κ, a, c, hx⟩ := mem_B.mp b.2
    have hκ : κ ≠ 1 := by
      rintro rfl
      apply hbS
      rw [← hx, h_one, one_mul]
      exact u_mem_S a c
    apply inducedFunction_eq_zero_of_support_avoids_conjugates (B n) (S n : Set (G n)) β
      (fun x hx => hβ0 x (fun h => hx (mem_S_of_mem_SB h)))
    intro g
    rw [← hx]
    exact conj_hu_not_mem_S hκ hn a c g

/-- **The pair `χ, χ̄`.** -/
theorem exists_chi (hn : 1 ≤ n) {η : ↥(B n) → ℂ} (hη : η ∈ BlocksIrr ↥(B n))
    (hη0 : ∀ x : ↥(B n), x ∉ SB n → η x = 0) {x₀ : ↥(B n)}
    (hηr : η x₀ ≠ starRingEnd ℂ (η x₀)) :
    ∃ χ : G n → ℂ, χ ∈ BlocksIrr (G n) ∧ (χ ≠ fun g => starRingEnd ℂ (χ g)) ∧
      ∀ b : ↥(B n), χ b - starRingEnd ℂ (χ b) = η b - starRingEnd ℂ (η b) := by
  have hηv : η ∈ BlocksVChar ↥(B n) := AddSubgroup.subset_closure hη
  have hηb : (fun x => starRingEnd ℂ (η x)) ∈ BlocksIrr ↥(B n) :=
    CFSG.DirectProduct.star_comp_mem_blocksIrr hη
  have hne : η ≠ fun x => starRingEnd ℂ (η x) := fun h => hηr (congrFun h x₀)
  set β : ↥(B n) → ℂ := η - fun x => starRingEnd ℂ (η x) with hβ
  have hβv : β ∈ BlocksVChar ↥(B n) :=
    (BlocksVChar ↥(B n)).sub_mem hηv (AddSubgroup.subset_closure hηb)
  have hβcl : BlocksIsClassFunction β := blocksVChar_isClassFunction hβv
  have hβ0 : ∀ x : ↥(B n), x ∉ SB n → β x = 0 := by
    intro x hx; simp [hβ, hη0 x hx]
  obtain ⟨d, -, hd⟩ := blocksIrr_one_eq_nat hη
  have hβ1 : β 1 = 0 := by simp [hβ, hd]
  set α := inducedFunction (B n) β with hα
  have hαv : α ∈ BlocksVChar (G n) := inducedFunction_mem_blocksVChar _ hβv
  have hres : (fun b : ↥(B n) => α b) = β := funext (ind_beta_restrict hn β hβcl hβ0 hβ1)
  have hαcl : BlocksIsClassFunction α := fun x g => inducedFunction_conjugate _ _ x g
  -- `‖α‖² = 2`
  have hηη := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hη
  have hηbηb := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hηb
  have hηηb : BlocksInnerProduct η (fun x => starRingEnd ℂ (η x)) = 0 := by
    rw [CFSG.DirectProduct.blocksInnerProduct_of_mem hη hηb, ite_eq_right hne]
  have hηbη : BlocksInnerProduct (fun x => starRingEnd ℂ (η x)) η = 0 := by
    rw [CFSG.DirectProduct.blocksInnerProduct_of_mem hηb hη, ite_eq_right (Ne.symm hne)]
  have hββ : BlocksInnerProduct β β = 2 := by
    rw [hβ, bip_sub_left, bip_sub_right, bip_sub_right, hηη, hηbηb, hηηb, hηbη]; ring
  have hαα : BlocksInnerProduct α α = 2 := by
    have hfr := blocksInnerProduct_inducedFunction_left (B n) β α hαcl
    rw [← hα] at hfr
    rw [hfr, hres, hββ]
  have hα1 : α 1 = 0 := by rw [hα, inducedFunction_one, hβ1, mul_zero]
  obtain ⟨θ₁, θ₂, ε, hθ, hε, -, hexp⟩ :=
    blocksVChar_degree_zero_norm_two_signed_difference hαv hαα hα1
  -- `α = χ − χ'`
  obtain ⟨χ, χ', hχχ', hχ, hχ', hαχ⟩ : ∃ χ χ' : G n → ℂ, χ ≠ χ' ∧ χ ∈ BlocksIrr (G n) ∧
      χ' ∈ BlocksIrr (G n) ∧ α = χ - χ' := by
    rcases hε with rfl | rfl
    · refine ⟨θ₁, θ₂, fun h => hθ (Subtype.ext h), θ₁.2, θ₂.2, ?_⟩
      rw [hexp]; simp
    · refine ⟨θ₂, θ₁, fun h => hθ (Subtype.ext h.symm), θ₂.2, θ₁.2, ?_⟩
      rw [hexp]; funext g; simp; ring
  -- `ᾱ = −α`
  have hαbar : (fun g => starRingEnd ℂ (α g)) = -α := by
    funext g
    rw [hα, conj_inducedFunction, Pi.neg_apply]
    have : (fun h => starRingEnd ℂ (β h)) = -β := by
      funext x; simp [hβ]
    rw [this]
    simp only [inducedFunction, Pi.neg_apply]
    rw [← mul_neg, ← Finset.sum_neg_distrib]
    congr 1
    refine Finset.sum_congr rfl fun y _ => ?_
    split_ifs <;> simp
  have hχb : (fun g => starRingEnd ℂ (χ g)) ∈ BlocksIrr (G n) :=
    CFSG.DirectProduct.star_comp_mem_blocksIrr hχ
  -- `⟨α, χ⟩ = 1` and `⟨α, χ̄⟩ = −1`
  have h1 : BlocksInnerProduct α χ = 1 := by
    rw [hαχ, bip_sub_left, CFSG.DirectProduct.blocksInnerProduct_self_of_mem hχ,
      CFSG.DirectProduct.blocksInnerProduct_of_mem hχ' hχ, ite_eq_right (Ne.symm hχχ'), sub_zero]
  have h2 : BlocksInnerProduct α (fun g => starRingEnd ℂ (χ g)) = -1 := by
    have := bip_conj_conj α χ
    rw [hαbar, h1, map_one] at this
    have e : BlocksInnerProduct (-α) (fun g => starRingEnd ℂ (χ g)) =
        -BlocksInnerProduct α (fun g => starRingEnd ℂ (χ g)) := by
      rw [show -α = (-1 : ℂ) • α by funext; simp, bip_smul_left]; ring
    rw [e] at this
    linear_combination -this
  rw [hαχ, bip_sub_left, CFSG.DirectProduct.blocksInnerProduct_of_mem hχ hχb,
    CFSG.DirectProduct.blocksInnerProduct_of_mem hχ' hχb] at h2
  have hnr : χ ≠ fun g => starRingEnd ℂ (χ g) := by
    intro h
    rw [ite_eq_left h] at h2
    split_ifs at h2 with h'
    · exact hχχ' (h.trans h'.symm)
    · norm_num at h2
  have hχ'b : χ' = fun g => starRingEnd ℂ (χ g) := by
    rw [ite_eq_right hnr] at h2
    by_contra h
    rw [ite_eq_right h] at h2
    norm_num at h2
  refine ⟨χ, hχ, hnr, fun b => ?_⟩
  have := congrFun hres b
  rw [hαχ, hχ'b] at this
  simpa [hβ] using this

end CDCompact.SuzukiChar

end
