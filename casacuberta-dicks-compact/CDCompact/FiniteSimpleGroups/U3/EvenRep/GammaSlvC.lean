/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvBase

/-!
# `gamma_slv`: (C1) and (C2) in terms of `gsK`

* `gs_cover`: Dickson for solvable subgroups of `L₂(q)` (`B`, `N = D_{2(q−1)}`, `Np = D_{2(q+1)}`);
* `gs_C1`: `M2C × lBl⁻¹ ≤` a conjugate of `M1` (from `M1_M2`: `|M2L ∩ M1^g| = q(q−1)` forces a
  Borel subgroup);
* `gs_C2`: `M2C × l Np l⁻¹ ≤` a conjugate of `M3` (from `M3_M2`: `M3^g ∩ M2` has order
  `2(q+1)²/d`; its image in `L₂(q)` has order `≥ 2(q+1)` and divides `2(q+1)²`, so it is a
  conjugate of `Np`, and `M3^g ∩ M2 = M2C × Np^l` by orders).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inf conjugateBy_inv_conjugateBy conjugateBy_mono conjugateBy_mul)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2 PSL2.Inter

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)
include S

/-- Dickson for solvable subgroups of `L₂(q)`. -/
lemma gs_cover {H : Subgroup PSL(2, GaloisField 2 k)} (hH : Group.IsSolvable H) :
    (∃ l, H ≤ conjugateBy l (borel (GaloisField 2 k))) ∨ (∃ l, H ≤ conjugateBy l (monomial (GaloisField 2 k))) ∨
      ∃ l, H ≤ conjugateBy l (nonsplitNormalizer (GaloisField 2 k)) := by
  rcases PSL2Even.cover_even (gs_F_card S) (gs_F_four S) H with ⟨i, l, hl⟩ | h
  · fin_cases i
    · exact Or.inl ⟨l, hl⟩
    · exact Or.inr (Or.inl ⟨l, hl⟩)
    · exact Or.inr (Or.inr ⟨l, hl⟩)
  · exact absurd hH h

lemma gs_card_B : Nat.card (borel (GaloisField 2 k)) = 2 ^ k * (2 ^ k - 1) := by
  rw [card_borel₂ (gs_F_char S), gs_F_card S]

lemma gs_card_N : Nat.card (monomial (GaloisField 2 k)) = 2 * (2 ^ k - 1) := by
  rw [card_monomial₂ (gs_F_char S) (gs_F_four S), gs_F_card S]

lemma gs_card_Np : Nat.card (nonsplitNormalizer (GaloisField 2 k)) = 2 * (2 ^ k + 1) := by
  rw [card_nonsplitNormalizer₂ (gs_F_char S), gs_F_card S]

lemma gs_two_pow_mod_two : 2 ^ k % 2 = 0 :=
  Nat.even_iff.mp (Nat.even_pow.mpr ⟨even_two, std_k_ne_zero S⟩)

lemma gs_cop_B : Nat.Coprime (2 ^ k * (2 ^ k - 1)) ((2 ^ k + 1) ^ 2) :=
  Nat.Coprime.pow_right 2 (Nat.coprime_mul_iff_left.mpr ⟨(coprime_add_one_self _).symm,
    (coprime_add_one_sub_one (gs_two_pow_mod_two S) (by have := std_four_le S; omega)).symm⟩)

lemma gs_cop_N : Nat.Coprime (2 * (2 ^ k - 1)) ((2 ^ k + 1) ^ 2) :=
  Nat.Coprime.pow_right 2 (Nat.coprime_mul_iff_left.mpr ⟨(coprime_add_one_two (gs_two_pow_mod_two S)).symm,
    (coprime_add_one_sub_one (gs_two_pow_mod_two S) (by have := std_four_le S; omega)).symm⟩)

/-- `e(Y)` for `Y ≤ M2L`. -/
noncomputable def gsImg (Y : Subgroup G) : Subgroup PSL(2, GaloisField 2 k) :=
  (Y.subgroupOf S.M2L).map (gsE S).toMonoidHom

lemma card_gsImg {Y : Subgroup G} (hY : Y ≤ S.M2L) : Nat.card (gsImg S Y) = Nat.card Y := by
  rw [gsImg, Subgroup.card_map_of_injective (gsE S).injective]
  exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe hY).toEquiv

lemma isSolvable_gsImg {Y : Subgroup G} (hY : Y ≤ S.M2L) (h : Group.IsSolvable Y) :
    Group.IsSolvable (gsImg S Y) := by
  have : Group.IsSolvable (Y.subgroupOf S.M2L) :=
    Group.isSolvable_of_surjective (f := (Subgroup.subgroupOfEquivOfLe hY).symm.toMonoidHom)
      (MulEquiv.surjective _)
  exact Group.isSolvable_of_surjective (f := (gsE S).toMonoidHom.subgroupMap _)
    ((gsE S).toMonoidHom.subgroupMap_surjective _)

lemma mem_of_gsImg {Y : Subgroup G} {l : G} (hl : l ∈ S.M2L) (h : gsE S ⟨l, hl⟩ ∈ gsImg S Y) :
    l ∈ Y := by
  obtain ⟨w, hw, he⟩ := h
  have : w = ⟨l, hl⟩ := (gsE S).injective he
  subst this
  exact hw

/-- **(C1)**: `M2C × lBl⁻¹` lies in a conjugate of `M1`. -/
theorem gs_C1 (l : PSL(2, GaloisField 2 k)) :
    ∃ g : G, gsK S (conjugateBy l (borel (GaloisField 2 k))) ≤ conjugateBy g S.M1 := by
  have := std_finite S
  obtain ⟨g₁, hC, hcard⟩ := S.M1_M2
  set Y := S.M2L ⊓ conjugateBy g₁ S.M1 with hYdef
  have hYL : Y ≤ S.M2L := inf_le_left
  have hcP : Nat.card (gsImg S Y) = 2 ^ k * (2 ^ k - 1) := by rw [card_gsImg S hYL]; exact hcard
  have hsP : Group.IsSolvable (gsImg S Y) :=
    isSolvable_gsImg S hYL (Subgroup.isSolvable_of_le inf_le_right (gs_isSolvable_M1 S g₁))
  have hq := std_four_le S
  have h4 : 4 * (2 ^ k - 1) ≤ 2 ^ k * (2 ^ k - 1) := Nat.mul_le_mul_right _ hq
  have key : ∃ l₀, gsImg S Y = conjugateBy l₀ (borel (GaloisField 2 k)) := by
    rcases gs_cover S hsP with ⟨l₀, h⟩ | ⟨l₀, h⟩ | ⟨l₀, h⟩
    · refine ⟨l₀, Subgroup.eq_of_le_of_card_ge h ?_⟩
      rw [card_conjugateBy, gs_card_B S, hcP]
    · exfalso
      have := Subgroup.card_le_of_le h
      rw [card_conjugateBy, gs_card_N S, hcP] at this
      omega
    · exfalso
      have := Subgroup.card_le_of_le h
      rw [card_conjugateBy, gs_card_Np S, hcP] at this
      omega
  obtain ⟨l₀, hl₀⟩ := key
  have hle : gsK S (conjugateBy l₀ (borel (GaloisField 2 k))) ≤ conjugateBy g₁ S.M1 := by
    intro z hz
    obtain ⟨c, hc, m, hm, rfl, hD⟩ := (mem_gsK_iff S).mp hz
    rw [← hl₀] at hD
    exact (conjugateBy g₁ S.M1).mul_mem (hC hc) (mem_of_gsImg S hm hD).2
  obtain ⟨g, hg⟩ := gsK_conj S (l * l₀⁻¹) (conjugateBy l₀ (borel (GaloisField 2 k)))
  rw [← conjugateBy_mul, inv_mul_cancel_right] at hg
  refine ⟨g * g₁, ?_⟩
  rw [hg, conjugateBy_mul]
  exact conjugateBy_mono hle

/-- **(C2)**: `M2C × l Np l⁻¹` lies in a conjugate of `M3`. -/
theorem gs_C2 (l : PSL(2, GaloisField 2 k)) :
    ∃ g : G, gsK S (conjugateBy l (nonsplitNormalizer (GaloisField 2 k))) ≤ conjugateBy g S.M3 := by
  have := std_finite S
  have hq := std_four_le S
  obtain ⟨g₀, h0⟩ := S.M3_M2
  set X := conjugateBy g₀⁻¹ S.M3 ⊓ S.M2 with hXdef
  have hXc : Nat.card X * u3d (2 ^ k) = 2 * (2 ^ k + 1) ^ 2 := by
    have : X = conjugateBy g₀⁻¹ (S.M3 ⊓ conjugateBy g₀ S.M2) := by rw [conjugateBy_inf, conjugateBy_inv_conjugateBy]
    rw [this, card_conjugateBy]; exact h0
  set P := (X.subgroupOf S.M2).map (gsPL S) with hPdef
  have hXP : X ≤ gsK S P := le_gsK S inf_le_right
  have hle := Subgroup.card_le_of_le hXP
  rw [card_gsK] at hle
  have hXsub : Nat.card (X.subgroupOf S.M2) = Nat.card X :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_right).toEquiv
  have hPX : Nat.card P ∣ Nat.card X := hXsub ▸ Subgroup.card_map_dvd _ _
  have hXs : Group.IsSolvable X := Subgroup.isSolvable_of_le inf_le_left (gs_isSolvable_M3 S g₀⁻¹)
  have hsP : Group.IsSolvable P := by
    have : Group.IsSolvable (X.subgroupOf S.M2) :=
      Group.isSolvable_of_surjective
        (f := (Subgroup.subgroupOfEquivOfLe (inf_le_right : X ≤ S.M2)).symm.toMonoidHom)
        (MulEquiv.surjective _)
    exact Group.isSolvable_of_surjective (f := (gsPL S).subgroupMap _)
      ((gsPL S).subgroupMap_surjective _)
  have hC := S.card_M2C
  have hd := u3_d_pos (2 ^ k)
  have hp : 2 * (2 ^ k + 1) ≤ Nat.card P := by
    have e1 : 2 * (2 ^ k + 1) ^ 2 ≤ (2 ^ k + 1) * Nat.card P := by
      calc 2 * (2 ^ k + 1) ^ 2 = Nat.card X * u3d (2 ^ k) := hXc.symm
        _ ≤ Nat.card S.M2C * Nat.card P * u3d (2 ^ k) := Nat.mul_le_mul_right _ hle
        _ = (2 ^ k + 1) * Nat.card P := by rw [← hC]; ring
    have e2 : (2 ^ k + 1) * (2 * (2 ^ k + 1)) ≤ (2 ^ k + 1) * Nat.card P := by
      calc (2 ^ k + 1) * (2 * (2 ^ k + 1)) = 2 * (2 ^ k + 1) ^ 2 := by ring
        _ ≤ _ := e1
    exact Nat.le_of_mul_le_mul_left e2 (Nat.succ_pos _)
  have hpdvd : Nat.card P ∣ 2 * (2 ^ k + 1) ^ 2 := by
    rw [← hXc]; exact hPX.mul_right _
  rcases gs_cover S hsP with ⟨l₀, h⟩ | ⟨l₀, h⟩ | ⟨l₀, h⟩
  · exfalso
    have h1 : Nat.card P ∣ 2 ^ k * (2 ^ k - 1) := by
      have := Subgroup.card_dvd_of_le h; rwa [card_conjugateBy, gs_card_B S] at this
    have h2 : Nat.card P ∣ 2 :=
      (Nat.Coprime.coprime_dvd_left h1 (gs_cop_B S)).dvd_of_dvd_mul_right hpdvd
    have := Nat.le_of_dvd two_pos h2
    omega
  · exfalso
    have h1 : Nat.card P ∣ 2 * (2 ^ k - 1) := by
      have := Subgroup.card_dvd_of_le h; rwa [card_conjugateBy, gs_card_N S] at this
    have h2 : Nat.card P ∣ 2 :=
      (Nat.Coprime.coprime_dvd_left h1 (gs_cop_N S)).dvd_of_dvd_mul_right hpdvd
    have := Nat.le_of_dvd two_pos h2
    omega
  · have hcN : Nat.card (conjugateBy l₀ (nonsplitNormalizer (GaloisField 2 k))) = 2 * (2 ^ k + 1) := by
      rw [card_conjugateBy, gs_card_Np S]
    have hPeq : P = conjugateBy l₀ (nonsplitNormalizer (GaloisField 2 k)) :=
      Subgroup.eq_of_le_of_card_ge h (by rw [hcN]; exact hp)
    have hXeq : X = gsK S P := by
      refine Subgroup.eq_of_le_of_card_ge hXP ?_
      rw [card_gsK, hPeq, hcN]
      apply Nat.le_of_mul_le_mul_right (c := u3d (2 ^ k)) _ hd
      rw [hXc]
      calc Nat.card S.M2C * (2 * (2 ^ k + 1)) * u3d (2 ^ k) =
          2 * (2 ^ k + 1) * (Nat.card S.M2C * u3d (2 ^ k)) := by ring
        _ = 2 * (2 ^ k + 1) ^ 2 := by rw [hC]; ring
        _ ≤ _ := le_rfl
    have hle' : gsK S (conjugateBy l₀ (nonsplitNormalizer (GaloisField 2 k))) ≤ conjugateBy g₀⁻¹ S.M3 := by
      rw [← hPeq, ← hXeq]; exact inf_le_left
    obtain ⟨g, hg⟩ := gsK_conj S (l * l₀⁻¹) (conjugateBy l₀ (nonsplitNormalizer (GaloisField 2 k)))
    rw [← conjugateBy_mul, inv_mul_cancel_right] at hg
    refine ⟨g * g₀⁻¹, ?_⟩
    rw [hg, conjugateBy_mul]
    exact conjugateBy_mono hle'

end CDCompact.U3EvenRep
