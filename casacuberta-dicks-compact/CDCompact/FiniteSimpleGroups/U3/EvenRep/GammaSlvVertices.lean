/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvC

/-!
# `gamma_slv`: the even order maximal solvable subgroups

When every sub-index is `1`, an even order maximal solvable subgroup `V` of `G` is a conjugate of
`M1`, of `M3`, an automorphic image of `M4 1`, or a conjugate of `M2' = M2C × D_{2(q−1)}`
(`gs_classify`): `V` lies in a coatom; solvable coatoms equal `V`; `M5` has odd order; inside
`M2 = M2C × L₂(q)`, `V ≤ M2C × π_L(V)` and Dickson (`gs_cover`) leaves `M2C × B^l ≤ M1^g` (C1),
`M2C × Np^l ≤ M3^g` (C2) and `M2C × N^l`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_inv_conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one isSolvable_conjugateBy_iff mem_conjugateBy)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)
include S

/-- `M2' = M2C × N`, `N = D_{2(q−1)}`. -/
noncomputable abbrev gsM2' : Subgroup G := gsK S (monomial (GaloisField 2 k))

lemma gs_isSolvable_M2' (g : G) : Group.IsSolvable (conjugateBy g (gsM2' S)) :=
  isSolvable_conjugateBy_iff.mpr (isSolvable_gsK S (PSL2Even.isSolvable_monomial (gs_F_four S)))

lemma gs_card_M2' : Nat.card (gsM2' S) = Nat.card S.M2C * (2 * (2 ^ k - 1)) := by
  rw [card_gsK, gs_card_N S]

lemma gs_even_M2' (g : G) : Even (Nat.card (conjugateBy g (gsM2' S))) := by
  rw [card_conjugateBy, gs_card_M2']
  exact (even_two_mul _).mul_left _

/-- A maximal solvable `V` inside a conjugate of a solvable `X` is that conjugate. -/
lemma gs_eq_conj_of_le {V X : Subgroup G} (hV : Maximal (· ∈ (gsF : Set (Subgroup G))) V)
    {g : G} (hX : Group.IsSolvable X) (h : V ≤ conjugateBy g X) : V = conjugateBy g X :=
  (gs_max_eq S hV (isSolvable_conjugateBy_iff.mpr hX) h).symm

/-- **The even order maximal solvable subgroups**. -/
theorem gs_classify (hall : ∀ j, IsU3SubIndex k j → j = 1) {V : Subgroup G}
    (hV : Maximal (· ∈ (gsF : Set (Subgroup G))) V) (he : Even (Nat.card V)) :
    (∃ g, V = conjugateBy g S.M1) ∨ (∃ g, V = conjugateBy g S.M3) ∨
      (IsU3SubIndex k 1 ∧ ∃ σ : G ≃* G, V.map σ.toMonoidHom = S.M4 1) ∨
      ∃ g, V = conjugateBy g (gsM2' S) := by
  have := std_finite S
  obtain ⟨M, hM, hVM⟩ := gs_exists_coatom S (gs_ne_top S hV.1)
  rcases S.max_cover M hM with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨j, hj, σ, hσ⟩
  · exact Or.inl ⟨g, gs_eq_conj_of_le S hV S.M1_solvable hVM⟩
  · -- inside `M2`
    set V' := conjugateBy g⁻¹ V with hV'
    have hV'M : V' ≤ S.M2 := by
      have := conjugateBy_mono (g := g⁻¹) hVM
      rwa [conjugateBy_inv_conjugateBy] at this
    have hVV : V = conjugateBy g V' := by rw [hV', conjugateBy_conjugateBy_inv]
    set P := (V'.subgroupOf S.M2).map (gsPL S)
    have hVP : V' ≤ gsK S P := le_gsK S hV'M
    have hsP : Group.IsSolvable P := by
      have h1 : Group.IsSolvable V' := isSolvable_conjugateBy_iff.mpr hV.1
      have : Group.IsSolvable (V'.subgroupOf S.M2) :=
        Group.isSolvable_of_surjective
          (f := (Subgroup.subgroupOfEquivOfLe hV'M).symm.toMonoidHom) (MulEquiv.surjective _)
      exact Group.isSolvable_of_surjective (f := (gsPL S).subgroupMap _)
        ((gsPL S).subgroupMap_surjective _)
    rcases gs_cover S hsP with ⟨l, h⟩ | ⟨l, h⟩ | ⟨l, h⟩
    · obtain ⟨g₁, hg₁⟩ := gs_C1 S l
      have : V ≤ conjugateBy (g * g₁) S.M1 := by
        rw [hVV, conjugateBy_mul]; exact conjugateBy_mono ((hVP.trans (gsK_mono S h)).trans hg₁)
      exact Or.inl ⟨_, gs_eq_conj_of_le S hV S.M1_solvable this⟩
    · obtain ⟨g₂, hg₂⟩ := gsK_conj S l (monomial (GaloisField 2 k))
      have : V ≤ conjugateBy (g * g₂) (gsM2' S) := by
        rw [hVV, conjugateBy_mul, ← hg₂]; exact conjugateBy_mono (hVP.trans (gsK_mono S h))
      exact Or.inr (Or.inr (Or.inr ⟨_, gs_eq_conj_of_le S hV
        (isSolvable_gsK S (PSL2Even.isSolvable_monomial (gs_F_four S))) this⟩))
    · obtain ⟨g₁, hg₁⟩ := gs_C2 S l
      have : V ≤ conjugateBy (g * g₁) S.M3 := by
        rw [hVV, conjugateBy_mul]; exact conjugateBy_mono ((hVP.trans (gsK_mono S h)).trans hg₁)
      exact Or.inr (Or.inl ⟨_, gs_eq_conj_of_le S hV S.M3_solvable this⟩)
  · exact Or.inr (Or.inl ⟨g, gs_eq_conj_of_le S hV S.M3_solvable hVM⟩)
  · exfalso
    have h2 : 2 ∣ Nat.card (conjugateBy g S.M5) :=
      (even_iff_two_dvd.mp he).trans (Subgroup.card_dvd_of_le hVM)
    rw [card_conjugateBy] at h2
    exact (Nat.not_even_iff_odd.mpr (odd_card_M5 S)) (even_iff_two_dvd.mpr h2)
  · obtain rfl := hall j hj
    have hMs : Group.IsSolvable M := by
      have : Group.IsSolvable (M.map σ.toMonoidHom) := hσ ▸ M4_one_solvable S hj
      exact isSolvable_mapE.mp this
    have hVeq : V = M := (gs_max_eq S hV hMs hVM).symm
    exact Or.inr (Or.inr (Or.inl ⟨hj, σ, hVeq ▸ hσ⟩))

/-- An element of a conjugate of `M2'` of order prime to `2(q−1)` lies in the conjugate of
`M2C`. -/
lemma gs_mem_C_of_M2' {g x : G} (hx : x ∈ conjugateBy g (gsM2' S))
    (hcop : Nat.Coprime (orderOf x) (2 * (2 ^ k - 1))) : x ∈ conjugateBy g S.M2C := by
  rw [mem_conjugateBy] at hx ⊢
  refine gs_mem_C_of_coprime S hx ?_
  have := orderOf_conj g⁻¹ x
  rw [inv_inv] at this
  rw [this, gs_card_N S]; exact hcop

/-- An odd order element of a conjugate of `M2'` lies in the conjugate of `M2C × T`. -/
lemma gs_mem_T_of_M2' {g x : G} (hx : x ∈ conjugateBy g (gsM2' S)) (hodd : Odd (orderOf x)) :
    x ∈ conjugateBy g (gsK S (splitTorus (GaloisField 2 k))) := by
  rw [mem_conjugateBy] at hx ⊢
  have h1 : g⁻¹ * x * g ∈ gsK S (conjugateBy 1 (monomial (GaloisField 2 k))) := by
    rw [conjugateBy_one]; exact hx
  have hodd' : Odd (orderOf (g⁻¹ * x * g)) := by
    have := orderOf_conj g⁻¹ x
    rw [inv_inv] at this
    rw [this]; exact hodd
  have := gs_mem_T_of_odd S h1 hodd'
  rwa [conjugateBy_one] at this

end CDCompact.U3EvenRep
