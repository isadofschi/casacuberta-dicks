/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.PartSums

/-!
# The lower bound for the remainder `ζ`

Let `ζ` be a class function of `B` vanishing off `S` with `Σ_B ζ = 0` and
`Σ_b ζ(u(0,b)) ε(b) = 0`. Averaging the last relation over `T` (which acts on `Z^#` through
`b ↦ bκ^θ`, transitively) gives `Σ_{z ∈ Z} ζ(z) = q ζ(1)`, hence `Σ_{S ∖ Z} ζ = −q ζ(1)`, and
Cauchy–Schwarz on `Z` and on `S ∖ Z` gives (`zeta_bound`)
`|ζ(1)|² ≤ (q − 1)² ⟨ζ, ζ⟩_B`.
-/

open CDCompact.Suzuki CFSG CFSG.TwoRankLowerBound.Helpers CDCompact.TIInduction
open scoped BigOperators Classical

noncomputable section

namespace CDCompact.SuzukiChar

variable {n : ℕ}

/-- Cauchy–Schwarz: `‖Σ z‖² ≤ |s| Σ ‖z‖²`. -/
theorem norm_sum_sq_le {ι : Type*} (s : Finset ι) (z : ι → ℂ) :
    ‖∑ i ∈ s, z i‖ ^ 2 ≤ s.card * ∑ i ∈ s, ‖z i‖ ^ 2 := by
  have h1 : ‖∑ i ∈ s, z i‖ ≤ ∑ i ∈ s, ‖z i‖ := norm_sum_le _ _
  have h2 : (∑ i ∈ s, ‖z i‖) ^ 2 ≤ s.card * ∑ i ∈ s, ‖z i‖ ^ 2 := sq_sum_le_card_mul_sum_sq
  have h0 : 0 ≤ ‖∑ i ∈ s, z i‖ := norm_nonneg _
  nlinarith

theorem zeta_bound (hn : 1 ≤ n) (ζ : ↥(B n) → ℂ) (hcl : BlocksIsClassFunction ζ)
    (hζ0 : ∀ x : ↥(B n), x ∉ SB n → ζ x = 0) (hsum : ∑ x : ↥(B n), ζ x = 0)
    (hprop : ∑ b : Fq n, ζ (uB 0 b) * ε n b = 0) :
    ‖ζ 1‖ ^ 2 ≤ ((2 : ℝ) ^ (2 * n + 1) - 1) ^ 2 * (BlocksInnerProduct ζ ζ).re := by
  set q : ℝ := 2 ^ (2 * n + 1) with hq
  have hq8 : (8 : ℝ) ≤ q := by
    have := eight_le_q hn
    rw [hq]; exact_mod_cast this
  -- `T`-invariance on `Z`
  have hT : ∀ (κ : (Fq n)ˣ) (b : Fq n), ζ (uB 0 (b * (κ : Fq n) ^ 2 ^ (n + 1))) = ζ (uB 0 b) := by
    intro κ b
    have e := hB_inv_conj κ 0 b
    rw [mul_zero, div_sb] at e
    rw [← e]
    have := hcl (uB 0 b) (hB κ)⁻¹
    rwa [inv_inv] at this
  have hμ : ∀ μ : (Fq n)ˣ, ∑ b : Fq n, ζ (uB 0 b) * ε n (b * μ) = 0 := by
    intro μ
    obtain ⟨κ, hκ⟩ := (thetaUnits n).surjective μ
    have hκ' : ((κ : Fq n) ^ 2 ^ (n + 1)) = μ := by
      rw [← hκ]; rfl
    rw [← hκ']
    have hu : IsUnit ((κ : Fq n) ^ 2 ^ (n + 1)) := (Units.isUnit κ).pow _
    rw [← hprop]
    refine Fintype.sum_equiv (Equiv.mulRight₀ _ hu.ne_zero) _ _ (fun b => ?_)
    show ζ (uB 0 b) * ε n (b * _) = ζ (uB 0 (b * _)) * ε n (b * _)
    simp only [Units.val_mk0, hT]
  have hZ : ∑ b : Fq n, ζ (uB 0 b) = (q : ℂ) * ζ 1 := by
    have h0 : ∑ μ : (Fq n)ˣ, ∑ b : Fq n, ζ (uB 0 b) * ε n (b * μ) = 0 :=
      Finset.sum_eq_zero fun μ _ => hμ μ
    rw [Finset.sum_comm] at h0
    simp only [← Finset.mul_sum] at h0
    have hs : ∀ b : Fq n, ∑ μ : (Fq n)ˣ, ε n (b * μ) =
        (if b = 0 then (2 ^ (2 * n + 1) : ℂ) else 0) - 1 := by
      intro b
      rw [sum_units_eq (fun x => ε n (b * x)), sum_ε_mul, mul_zero, ε_zero]
    simp only [hs, mul_sub, mul_one, mul_ite, mul_zero, Finset.sum_sub_distrib,
      Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at h0
    have e1 : uB (0 : Fq n) 0 = 1 := Subtype.ext u_zero_zero
    rw [e1] at h0
    rw [hq]; push_cast
    linear_combination -h0
  -- the sums over `S`
  have hvan : ∀ (κ : (Fq n)ˣ) (a b : Fq n), κ ≠ 1 → ζ (hB κ * uB a b) = 0 := by
    intro κ a b hκ
    apply hζ0
    intro h
    have := Subgroup.mem_subgroupOf.mp h
    rw [Subgroup.coe_mul, coe_hB, coe_uB, h_mul_u_mem_S_iff] at this
    exact hκ this
  have hsplitB : ∀ F : ↥(B n) → ℂ, (∀ (κ : (Fq n)ˣ) (a b : Fq n), κ ≠ 1 → F (hB κ * uB a b) = 0) →
      ∑ x : ↥(B n), F x = ∑ a : Fq n, ∑ b : Fq n, F (uB a b) := by
    intro F hF
    rw [sum_B, Finset.sum_eq_single (1 : (Fq n)ˣ)]
    · refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
      congr 1; apply Subtype.ext; simp [h_one]
    · intro κ _ hκ
      exact Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => hF κ a b hκ
    · intro h; exact absurd (Finset.mem_univ _) h
  have hS : ∑ a : Fq n, ∑ b : Fq n, ζ (uB a b) = 0 := by
    rw [← hsplitB ζ hvan]; exact hsum
  have hrest : ∑ p ∈ (Finset.univ.erase (0 : Fq n)) ×ˢ (Finset.univ : Finset (Fq n)),
      ζ (uB p.1 p.2) = -((q : ℂ) * ζ 1) := by
    rw [Finset.sum_product]
    have := Finset.add_sum_erase Finset.univ (fun a => ∑ b : Fq n, ζ (uB a b)) (Finset.mem_univ 0)
    rw [hS, hZ] at this
    linear_combination this
  -- the norm
  have hnorm : (BlocksInnerProduct ζ ζ).re = (Nat.card ↥(B n) : ℝ)⁻¹ *
      ∑ a : Fq n, ∑ b : Fq n, ‖ζ (uB a b)‖ ^ 2 := by
    simp only [BlocksInnerProduct]
    have e : ∀ x : ↥(B n), ζ x * starRingEnd ℂ (ζ x) = ((‖ζ x‖ ^ 2 : ℝ) : ℂ) := by
      intro x; rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
    simp only [e]
    rw [← Complex.ofReal_sum, ← Complex.ofReal_natCast, ← Complex.ofReal_inv, ← Complex.ofReal_mul,
      Complex.ofReal_re]
    congr 1
    rw [sum_B, Finset.sum_eq_single (1 : (Fq n)ˣ)]
    · refine Finset.sum_congr rfl fun a _ => Finset.sum_congr rfl fun b _ => ?_
      rw [show hB (1 : (Fq n)ˣ) * uB a b = uB a b from Subtype.ext (by simp [h_one])]
    · intro κ _ hκ
      exact Finset.sum_eq_zero fun a _ => Finset.sum_eq_zero fun b _ => by simp [hvan κ a b hκ]
    · intro h; exact absurd (Finset.mem_univ _) h
  have hcardB : (Nat.card ↥(B n) : ℝ) = q ^ 2 * (q - 1) := by
    rw [card_B, hq]
    have : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
    push_cast [this]; ring
  have hcardq : ((Finset.univ : Finset (Fq n)).card : ℝ) = q := by
    rw [Finset.card_univ, ← Nat.card_eq_fintype_card, card_Fq, hq]; push_cast; ring
  -- Cauchy–Schwarz on `Z` and on `S ∖ Z`
  have hcsZ := norm_sum_sq_le Finset.univ (fun b : Fq n => ζ (uB 0 b))
  rw [hZ, hcardq] at hcsZ
  have hcsR := norm_sum_sq_le ((Finset.univ.erase (0 : Fq n)) ×ˢ (Finset.univ : Finset (Fq n)))
    (fun p => ζ (uB p.1 p.2))
  rw [hrest, Finset.card_product, Finset.card_erase_of_mem (Finset.mem_univ _)] at hcsR
  have hcardR : (((Finset.univ : Finset (Fq n)).card - 1) * (Finset.univ : Finset (Fq n)).card :
      ℕ) = (q - 1) * q := by
    have h1 : 1 ≤ (Finset.univ : Finset (Fq n)).card := Finset.card_pos.mpr Finset.univ_nonempty
    push_cast [h1]
    rw [hcardq]
  rw [hcardR] at hcsR
  have hsplit : ∑ a : Fq n, ∑ b : Fq n, ‖ζ (uB a b)‖ ^ 2 = ∑ b : Fq n, ‖ζ (uB 0 b)‖ ^ 2 +
      ∑ p ∈ (Finset.univ.erase (0 : Fq n)) ×ˢ (Finset.univ : Finset (Fq n)),
        ‖ζ (uB p.1 p.2)‖ ^ 2 := by
    rw [Finset.sum_product]
    exact (Finset.add_sum_erase _ (fun a => ∑ b : Fq n, ‖ζ (uB a b)‖ ^ 2) (Finset.mem_univ _)).symm
  have hnz : ‖(q : ℂ) * ζ 1‖ = q * ‖ζ 1‖ := by
    rw [norm_mul, Complex.norm_real, Real.norm_eq_abs, abs_of_pos (by linarith)]
  rw [hnz] at hcsZ
  rw [norm_neg, hnz] at hcsR
  rw [hnorm, hcardB, hsplit]
  set X := ∑ b : Fq n, ‖ζ (uB 0 b)‖ ^ 2
  set Y := ∑ p ∈ (Finset.univ.erase (0 : Fq n)) ×ˢ (Finset.univ : Finset (Fq n)),
    ‖ζ (uB p.1 p.2)‖ ^ 2
  have hq1 : 0 < q - 1 := by linarith
  have hq0 : 0 < q := by linarith
  set t := ‖ζ 1‖ ^ 2 with ht
  have htn : 0 ≤ t := by positivity
  have hX : q * t ≤ X := by
    have : q * (q * t) ≤ q * X := by rw [ht]; nlinarith [hcsZ]
    exact le_of_mul_le_mul_left this hq0
  have hY : q * t ≤ (q - 1) * Y := by
    have : q * (q * t) ≤ q * ((q - 1) * Y) := by rw [ht]; nlinarith [hcsR]
    exact le_of_mul_le_mul_left this hq0
  rw [show (q - 1) ^ 2 * ((q ^ 2 * (q - 1))⁻¹ * (X + Y)) = (q - 1) * (X + Y) / q ^ 2 by
    field_simp]
  rw [le_div_iff₀ (by positivity)]
  nlinarith [mul_le_mul_of_nonneg_left hX hq1.le]

end CDCompact.SuzukiChar

end
