/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Intersections
import CDCompact.FiniteSimpleGroups.PSL2.Subfield
import CDCompact.FiniteSimpleGroups.MaxSolvable.Core
import CDCompact.FiniteSimpleGroups.Data.OSListData
import CDCompact.FiniteSimpleGroups.Data.Groups
import Mathlib.GroupTheory.Sylow
import Mathlib.GroupTheory.Solvable
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.SpecificGroups.Dihedral
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
import Mathlib.LinearAlgebra.UnitaryGroup
import Mathlib.Analysis.Complex.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Generated
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyThree
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.PermutationModel

/-!
# `psl2EvenDataExt`: the group data of `PSL₂(2ⁿ)`

For a finite field `F` with `|F| = q = 2ⁿ ≥ 4` we build `PSL2EvenData PSL(2, F) q`
(`CDCompact.PSL2Even.evenData`) with
`B = borel F`, `U = unipotent F`, `T = splitTorus F`, `Dm = monomial F = N(T)`,
`Dp = nonsplitNormalizer F = N(Tp)` and `c = [!![1, 1; 0, 1]]`, and deduce
**`CDCompact.psl2EvenDataExt`**.

* Maximal solvable subgroups (`SolvList`): `B`, `N`, `Np` are solvable
  (`[B, B] ≤ U` abelian; `T`, `Tp` abelian of index two); every solvable subgroup lies in a
  conjugate of one of them (`cover_even`: Dickson in conjugacy form, `PSL2.dickson_conj`; the
  `A₄` case normalizes its Klein four group, a `2`-group, hence lies in a Borel; the `S₄` case
  is impossible since `PSL₂(2ⁿ)` has no element of order `4`; the order-`6` groups
  `PSL₂(2) ≅ PGL₂(2)` normalize a cyclic group of order `3`; `A₅`, `PSL₂(2ʲ)`, `PGL₂(2ʲ)`,
  `j ≥ 2`, are not solvable); there are no cross-containments (orders, via the rows).
* Intersections (`InterList`): the rows of `FiniteSimpleGroups/PSL2/Intersections.lean`.
* The remaining clauses come from the other files of `FiniteSimpleGroups/PSL2/`.
-/

open Subgroup (conjugateBy conjugateBy_one)
open MulAction OnePoint
open scoped MatrixGroups
open CDCompact.OSExamples
open PSL2 PSL2.Inter

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.PSL2Even

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

/-! ### Small groups -/

/-- In characteristic `2`, `PSL₂(q)` has no element of order `4`. -/
theorem orderOf_ne_four (h2 : ringChar F = 2) (x : PSL(2, F)) : orderOf x ≠ 4 := by
  intro hx
  have hP : IsPGroup (ringChar F) (Subgroup.zpowers x) := by
    rw [h2]; exact IsPGroup.of_card (n := 2) (by rw [Nat.card_zpowers, hx]; norm_num)
  obtain ⟨y, hy⟩ := exists_fixed_of_isPGroup hP
  have hxy : x • y = y := hy x (Subgroup.mem_zpowers x)
  obtain ⟨k, hk⟩ := MulAction.exists_smul_eq PSL(2, F) (∞ : OnePoint F) y
  have hB : k⁻¹ * x * k ∈ borel F := by
    show (k⁻¹ * x * k) • (∞ : OnePoint F) = ∞
    rw [mul_smul, mul_smul, hk, hxy, inv_smul_eq_iff, hk]
  have hord : orderOf (k⁻¹ * x * k) = 4 := by
    have := MulEquiv.orderOf_eq (MulAut.conj k⁻¹) x
    rwa [MulAut.conj_apply, inv_inv, hx] at this
  rcases mem_unipotent_or_exists_fixed hB with hU | ⟨z, hz⟩
  · obtain ⟨t, ht⟩ := mem_unipotent_iff.mp hU
    have hsq : (k⁻¹ * x * k) * (k⁻¹ * x * k) = 1 := by
      rw [← ht, ← AddChar.map_add_eq_mul, ← two_mul, two_eq_zero_of_ringChar h2, zero_mul,
        AddChar.map_zero_eq_one]
    have h := orderOf_dvd_of_pow_eq_one (x := k⁻¹ * x * k) (n := 2) (by rw [sq]; exact hsq)
    rw [hord] at h
    norm_num at h
  · exact not_fix_two_of_dvd_orderOf (h := k⁻¹ * x * k) (by rw [hord, h2]; norm_num)
      (coe_ne_infty z) hz hB

theorem exists_perm_orderOf_four : ∃ σ : Equiv.Perm (Fin 4), orderOf σ = 4 :=
  ⟨⟨![1, 2, 3, 0], ![3, 0, 1, 2], by decide, by decide⟩,
    (orderOf_eq_prime_pow (p := 2) (n := 1) (by decide) (by decide)).trans (by norm_num)⟩

theorem not_isSolvable_A5 : ¬ Group.IsSolvable (alternatingGroup (Fin 5)) := by
  intro h
  have : IsMulCommutative (Equiv.Perm (Fin 5) ⧸ alternatingGroup (Fin 5)) :=
    Subgroup.Normal.quotient_commutative_iff_commutator_le.mpr alternatingGroup.commutator_perm_le
  exact Equiv.Perm.not_isSolvable_fin_5
    (Group.isSolvable_of_subgroup_quotient (alternatingGroup (Fin 5)))

/-- A subgroup of order `6` (`≅ S₃`) normalizes a cyclic group of order `3`, so lies in a
conjugate of `N` or `Np`. -/
theorem le_cj_of_card_six (h2 : ringChar F = 2) (hq : 4 ≤ Fintype.card F)
    {H : Subgroup PSL(2, F)} (hH : Nat.card H = 6) :
    (∃ g, H ≤ conjugateBy g (monomial F)) ∨ ∃ g, H ≤ conjugateBy g (nonsplitNormalizer F) := by
  obtain ⟨r, hr⟩ := exists_prime_orderOf_dvd_card' (G := H) 3 (by rw [hH]; norm_num)
  have hr' : orderOf (r : PSL(2, F)) = 3 := by rw [Subgroup.orderOf_coe]; exact hr
  have hRH : Subgroup.zpowers (r : PSL(2, F)) ≤ H := (Subgroup.zpowers_le).mpr r.2
  have hidx : ((Subgroup.zpowers (r : PSL(2, F))).subgroupOf H).index = 2 := by
    have h1 := Subgroup.card_mul_index ((Subgroup.zpowers (r : PSL(2, F))).subgroupOf H)
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hRH).toEquiv, Nat.card_zpowers, hr', hH] at h1
    omega
  have := Subgroup.normal_of_index_eq_two hidx
  have hHN : H ≤ Subgroup.normalizer (Subgroup.zpowers (r : PSL(2, F)) : Set PSL(2, F)) :=
    Subgroup.le_normalizer_of_normal_subgroupOf hRH
  have hr1 : (r : PSL(2, F)) ≠ 1 := by
    intro h; rw [h, orderOf_one] at hr'; omega
  have hcop : Nat.Coprime (orderOf (r : PSL(2, F))) (ringChar F) := by rw [hr', h2]; norm_num
  rcases normalizer_le_conj_of_cyclic hq hr1 hcop with ⟨g, hg⟩ | ⟨g, hg⟩
  · exact Or.inl ⟨g, hHN.trans hg⟩
  · exact Or.inr ⟨g, hHN.trans hg⟩

/-! ### Solvability and covering -/

theorem isSolvable_borel : Group.IsSolvable (borel F) :=
  Subgroup.isSolvable_of_commutator_mem (K := unipotent F) (fun _ hx _ hy => unipotent_comm hx hy)
    (fun _ hx _ hy => commutator_mem_unipotent hx hy)

theorem isSolvable_monomial (hq : 4 ≤ Fintype.card F) : Group.IsSolvable (monomial F) :=
  Subgroup.isSolvable_of_comm_of_card_eq_two_mul splitTorus_le_monomial (card_monomial hq)
    (fun _ hx _ hy => splitTorus_comm hx hy)

theorem isSolvable_nonsplitNormalizer : Group.IsSolvable (nonsplitNormalizer F) :=
  Subgroup.isSolvable_of_comm_of_card_eq_two_mul nonsplitTorus_le_normalizer card_nonsplitNormalizer
    (fun _ hx _ hy => nonsplitTorus_comm hx hy)

/-- **Dickson for `q = 2ⁿ ≥ 4`, solvable form**: every subgroup lies in a conjugate of `B`, `N`
or `Np`, or is not solvable. -/
theorem cover_even {n : ℕ} (hF : Fintype.card F = 2 ^ n) (hq : 4 ≤ Fintype.card F)
    (H : Subgroup PSL(2, F)) :
    (∃ (i : Fin 3) (g : PSL(2, F)),
        H ≤ conjugateBy g (evenMax (borel F) (monomial F) (nonsplitNormalizer F) i)) ∨
      ¬ Group.IsSolvable H := by
  have hn : n ≠ 0 := by rintro rfl; rw [hF] at hq; norm_num at hq
  have h2 : ringChar F = 2 := ringChar_eq_of_card hF hn
  rcases dickson_conj (p := 2) hF (hF ▸ hq) H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | he | he |
      he | ⟨j, hj1, -, he | he⟩
  · exact Or.inl ⟨0, g, hg⟩
  · exact Or.inl ⟨1, g, hg⟩
  · exact Or.inl ⟨2, g, hg⟩
  · -- `A₄`: normalizes its Klein four group
    obtain ⟨e⟩ := he
    left
    have h4 : Nat.card (Fin 4) = 4 := by simp
    let V : Subgroup H := (alternatingGroup.kleinFour (Fin 4)).map e.symm.toMonoidHom
    have hVn : V.Normal := (alternatingGroup.normal_kleinFour h4).map _ e.symm.surjective
    have hVc : Nat.card (V.map H.subtype) = 4 := by
      rw [Subgroup.card_map_of_injective H.subtype_injective,
        Subgroup.card_map_of_injective e.symm.injective,
        alternatingGroup.kleinFour_card_of_card_eq_four h4]
    obtain ⟨g, hg⟩ := exists_le_conj_borel_of_normal_pGroup (E := V.map H.subtype) (H := H)
      (by rw [h2]; exact IsPGroup.of_card (n := 2) (by rw [hVc]; norm_num))
      (by rw [hVc, h2]; norm_num)
      (by
        rintro h hh _ ⟨y, hy, rfl⟩
        exact ⟨⟨h, hh⟩ * y * ⟨h, hh⟩⁻¹, hVn.conj_mem y hy _, rfl⟩)
    exact ⟨0, g, hg⟩
  · -- `S₄`: impossible, no element of order `4`
    obtain ⟨e⟩ := he
    exfalso
    obtain ⟨σ, hσ⟩ := exists_perm_orderOf_four
    apply orderOf_ne_four h2 ((e.symm σ : H) : PSL(2, F))
    rw [Subgroup.orderOf_coe, MulEquiv.orderOf_eq, hσ]
  · obtain ⟨e⟩ := he
    exact Or.inr (Group.not_isSolvable_of_mulEquiv e not_isSolvable_A5)
  · -- `PSL₂(2ʲ)`
    obtain ⟨e⟩ := he
    rcases Nat.lt_or_ge j 2 with hj | hj
    · obtain rfl : j = 1 := by omega
      left
      have h6 : Nat.card H = 6 := by
        rw [Nat.card_congr e.toEquiv]
        have := card_PSL_galois 2 1 one_ne_zero
        norm_num at this
        exact this
      rcases le_cj_of_card_six h2 hq h6 with ⟨g, hg⟩ | ⟨g, hg⟩
      · exact ⟨1, g, hg⟩
      · exact ⟨2, g, hg⟩
    · right
      let _ := Fintype.ofFinite (GaloisField 2 j)
      refine Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PSL _ ?_)
      rw [GaloisField.fintype_card 2 j (by omega)]
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) hj
  · -- `PGL₂(2ʲ)`
    obtain ⟨e⟩ := he
    let _ := Fintype.ofFinite (GaloisField 2 j)
    rcases Nat.lt_or_ge j 2 with hj | hj
    · obtain rfl : j = 1 := by omega
      left
      have h6 : Nat.card H = 6 := by
        rw [Nat.card_congr e.toEquiv,
          card_PGL_of_card (GaloisField 2 1) (GaloisField.fintype_card 2 1 one_ne_zero)]
        norm_num
      rcases le_cj_of_card_six h2 hq h6 with ⟨g, hg⟩ | ⟨g, hg⟩
      · exact ⟨1, g, hg⟩
      · exact ⟨2, g, hg⟩
    · right
      refine Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PGL _ ?_)
      rw [GaloisField.fintype_card 2 j (by omega)]
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) hj

/-! ### The data -/

/-- The involution `c = [!![1, 1; 0, 1]] ∈ U`. -/
def evenC (F : Type) [Field F] : PSL(2, F) :=
  Matrix.ProjectiveSpecialLinearGroup.upperRightHom (R := F) 1

theorem evenC_mem : evenC F ∈ unipotent F := upperRightHom_mem_unipotent 1

theorem evenC_ne_one : evenC F ≠ 1 := fun h =>
  one_ne_zero (upperRightHom_injective' (h.trans (AddChar.map_zero_eq_one _).symm))

theorem evenC_mul_self (h2 : ringChar F = 2) : evenC F * evenC F = 1 := by
  rw [evenC, ← AddChar.map_add_eq_mul, ← two_mul, two_eq_zero_of_ringChar h2, zero_mul,
    AddChar.map_zero_eq_one]

theorem orderOf_evenC (h2 : ringChar F = 2) : orderOf (evenC F) = 2 :=
  orderOf_eq_prime (by rw [sq]; exact evenC_mul_self h2) evenC_ne_one

/-- The maximal representatives. -/
abbrev M (F : Type) [Field F] [Fintype F] [DecidableEq F] : Fin 3 → Subgroup PSL(2, F) :=
  evenMax (borel F) (monomial F) (nonsplitNormalizer F)

/-- The candidates. -/
abbrev Hc (F : Type) [Field F] [Fintype F] [DecidableEq F] : Fin 2 → Subgroup PSL(2, F) :=
  evenCands (splitTorus F) (evenC F)

theorem Good.toInter {X : Subgroup PSL(2, F)} (h : Good (evenC F) X) :
    X = ⊥ ∨ ∃ (j : Fin 2) (g : PSL(2, F)), X = conjugateBy g (Hc F j) := by
  rcases h with h | ⟨g, hg⟩ | ⟨g, hg⟩
  · exact Or.inl h
  · exact Or.inr ⟨0, g, hg⟩
  · exact Or.inr ⟨1, g, hg⟩

section Data

variable (h2 : ringChar F = 2) (hq : 4 ≤ Fintype.card F)
include h2 hq

/-- All two-term rows `M i ⊓ g (M i') g⁻¹`, off the diagonal unconditionally. -/
theorem rowGood (i i' : Fin 3) (g : PSL(2, F)) (h : i ≠ i' ∨ ¬ M F i ≤ conjugateBy g (M F i')) :
    Good (evenC F) (M F i ⊓ conjugateBy g (M F i')) := by
  have hc := orderOf_evenC h2 (F := F)
  have he := card_even h2
  have h1 := Fintype.one_lt_card (α := F)
  have hcopB : Nat.Coprime (Fintype.card F + 1) (Fintype.card F * (Fintype.card F - 1)) :=
    Nat.Coprime.mul_right (coprime_add_one_self _) (coprime_add_one_sub_one he h1)
  have hcopN : Nat.Coprime (Fintype.card F + 1) (2 * (Fintype.card F - 1)) :=
    Nat.Coprime.mul_right (coprime_add_one_two he) (coprime_add_one_sub_one he h1)
  have hB := card_inf_dvd_two h2 hcopB (H := borel F) (by rw [card_borel₂ h2]) g
  have hN := card_inf_dvd_two h2 hcopN (H := monomial F) (by rw [card_monomial₂ h2 hq]) g
  fin_cases i <;> fin_cases i'
  · exact good_borel_borel _ (h.resolve_left (by decide))
  · exact good_borel_monomial hc hq g
  · exact good_of_card_dvd_two hc hB.1
  · exact good_monomial_borel hc hq g
  · exact good_monomial_monomial hc h2 hq (h.resolve_left (by decide))
  · exact good_of_card_dvd_two hc hN.1
  · exact good_of_card_dvd_two hc hB.2
  · exact good_of_card_dvd_two hc hN.2
  · exact good_nonsplit_nonsplit hc h2 hq (h.resolve_left (by decide))

theorem card_M_ne (i : Fin 3) : Nat.card (M F i) ≠ 1 ∧ Nat.card (M F i) ≠ Fintype.card F - 1 ∧
    Nat.card (M F i) ≠ 2 := by
  have hmul : 4 * (Fintype.card F - 1) ≤ Fintype.card F * (Fintype.card F - 1) :=
    Nat.mul_le_mul_right _ hq
  fin_cases i
  · show Nat.card (borel F) ≠ 1 ∧ Nat.card (borel F) ≠ _ ∧ Nat.card (borel F) ≠ 2
    rw [card_borel₂ h2]
    omega
  · show Nat.card (monomial F) ≠ 1 ∧ Nat.card (monomial F) ≠ _ ∧ Nat.card (monomial F) ≠ 2
    rw [card_monomial₂ h2 hq]
    omega
  · show Nat.card (nonsplitNormalizer F) ≠ 1 ∧ Nat.card (nonsplitNormalizer F) ≠ _ ∧
      Nat.card (nonsplitNormalizer F) ≠ 2
    rw [card_nonsplitNormalizer₂ h2]
    omega

theorem solvList : MaxSolvable.SolvList (M F) where
  solv i := by
    fin_cases i
    · exact isSolvable_borel
    · exact isSolvable_monomial hq
    · exact isSolvable_nonsplitNormalizer
  cover := by
    obtain ⟨n, -, hn⟩ := FiniteField.card F (ringChar F)
    rw [h2] at hn
    exact MaxSolvable.cover_of_or (cover_even hn hq)
  not_le i j g hij hle := by
    have hc := orderOf_evenC h2 (F := F)
    have hg := rowGood h2 hq i j g (Or.inl hij)
    rw [inf_eq_left.mpr hle] at hg
    have hcard := hg.card hc
    rw [card_splitTorus₂ h2] at hcard
    obtain ⟨n1, n2, n3⟩ := card_M_ne h2 hq i
    rcases hcard with h | h | h
    · exact n1 h
    · exact n2 h
    · exact n3 h

theorem interList : MaxSolvable.InterList (M F) (Hc F) where
  max_max i i' g hne := Good.toInter (rowGood h2 hq i i' g (Or.inr hne))
  cand_max j i g hne := by
    have hc := orderOf_evenC h2 (F := F)
    fin_cases j
    · fin_cases i
      · exact Or.inl (splitTorus_inf_cj_borel hne)
      · refine Or.inl (splitTorus_inf_cj_monomial hq (odd_card_splitTorus h2)
          (three_le_card_splitTorus h2 hq) fun e => hne ?_)
        change splitTorus F ≤ conjugateBy g (monomial F)
        rw [e]; exact splitTorus_le_monomial
      · exact Or.inl (splitTorus_inf_cj_nonsplit h2 g)
    · rcases Subgroup.inf_eq_bot_or_eq_left_of_prime_card (H := Subgroup.zpowers (evenC F))
        (by rw [Nat.card_zpowers, hc]; exact Nat.prime_two) (conjugateBy g (M F i)) with h | h
      · exact Or.inl h
      · exact Or.inr ⟨1, 1, by rw [conjugateBy_one]; exact h⟩

/-- **`PSL₂(2ⁿ)` carries `PSL2EvenData`** (`|F| = 2ⁿ ≥ 4`). -/
def evenData {n : ℕ} (hF : Fintype.card F = 2 ^ n) : PSL2EvenData PSL(2, F) (2 ^ n) where
  B := borel F
  U := unipotent F
  T := splitTorus F
  Dm := monomial F
  Dp := nonsplitNormalizer F
  c := evenC F
  card_B := by rw [card_borel₂ h2, hF]
  card_U := by rw [card_unipotent, hF]
  card_T := by rw [card_splitTorus₂ h2, hF]
  card_Dm := by rw [card_monomial₂ h2 hq, hF]
  card_Dp := by rw [card_nonsplitNormalizer₂ h2, hF]
  order_c := orderOf_evenC h2
  U_le_B := unipotent_le_borel
  T_le_B := splitTorus_le_borel
  c_mem_U := evenC_mem
  normalizer_T := rfl
  normalizer_c := normalizer_zpowers_unipotent h2 evenC_mem evenC_ne_one
  B_inf_Dm := borel_inf_monomial hq
  Dm_unique g hg := monomial_unique hq (three_le_card_splitTorus h2 hq) hg
  B_c g hg := unipotent_le_conj_borel evenC_mem evenC_ne_one hg
  hallT := by
    rintro L hL ⟨g, rfl⟩
    exact exists_mem_borel_conj_eq hq hL
  Dm_inv x y hx hy hx2 hy2 :=
    involution_conj_monomial hq (odd_card_splitTorus h2) hx hy hx2 hy2
  Dp_inv x y hx hy hx2 hy2 :=
    involution_conj_nonsplitNormalizer (odd_card_nonsplitTorus h2) hx hy hx2 hy2
  T_comm x y hx hy := splitTorus_comm hx hy
  T_cyclic := isCyclic_splitTorus
  core := by
    refine MaxSolvable.osGroupCore_of
      (Matrix.ProjectiveSpecialLinearGroup.isSimpleGroup_of_four_le_natCard (ι := Fin 2)
        (by rwa [Nat.card_eq_fintype_card]))
      (not_isSolvable_PSL F hq) (fun x y hx hy => involution_conj hx hy) isCoatom_borel
      (solvList h2 hq) (interList h2 hq) ?_
    intro j x y hx hy
    fin_cases j
    · exact splitTorus_comm hx hy
    · obtain ⟨a, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
      obtain ⟨b, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
      exact zpow_mul_comm _ a b

end Data

end CDCompact.PSL2Even

/-- **Subgroup data of `PSL₂(q)`, `q` even** (Dickson, [Hu, II.8.27, II.8.3–8.5], [Dornhoff, §38],
Schur–Zassenhaus [Hu, I.18.1], [OS02, Prop 3.3]). For every `n ≥ 2`,
`PSL₂(GF(2ⁿ))` carries `PSL2EvenData` with `q = 2ⁿ`. -/
theorem CDCompact.psl2EvenDataExt :
    ∀ n : ℕ, 2 ≤ n →
      haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      Nonempty (PSL2EvenData (PSL(2, GaloisField 2 n)) (2 ^ n)) := by
  intro n hn
  classical
  let _ := Fintype.ofFinite (GaloisField 2 n)
  have hF : Fintype.card (GaloisField 2 n) = 2 ^ n := GaloisField.fintype_card 2 n (by omega)
  have h2 : ringChar (GaloisField 2 n) = 2 := GaloisField.ringChar_eq 2 n
  have hq : 4 ≤ Fintype.card (GaloisField 2 n) := by
    rw [hF]
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  exact ⟨CDCompact.PSL2Even.evenData h2 hq hF⟩
