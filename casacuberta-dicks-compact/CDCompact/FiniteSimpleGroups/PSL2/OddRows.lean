/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.KleinFour
import CDCompact.FiniteSimpleGroups.PSL2.Subfield
import CDCompact.FiniteSimpleGroups.PSL2.Intersections
import CDCompact.Shared.GroupTheory.Subgroup.Card
import CDCompact.Shared.GroupTheory.KleinFour

/-!
# Rows of `PSL2OddData` for `PSL₂(q)`, `q ≡ ±3 (8)`

Shared lemmas for the `oddData` package (the generic group theory is in
`CDCompact.Shared.GroupTheory.SylowConj`, `…Subgroup.DihedralCard` and `…KleinFour`):

* `PSL₂(F)` facts: the element trichotomy (every element lies in a conjugate of `T`, `Tp` or `U`),
  `|B|` and `|Tp|` coprime, the Klein four frame `klein_frame` (the `W` of `klein_rows` with its
  generators), `PSL₂(F) ≅ A₄` for `|F| = 3`.
-/

open Subgroup (conjugateBy conjugateBy_conjugateBy_inv conjugateBy_mono conjugateBy_one mem_conjugateBy)
open MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

noncomputable section

namespace PSL2

/-! ### `PSL₂(q)`, `q ≡ ±3 (8)` -/

section Odd

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

theorem gcd_two_odd (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    Nat.gcd 2 (Fintype.card F - 1) = 2 := by
  rw [gcd_two_eq]; split_ifs with h
  · rfl
  · omega

theorem two_mul_card_splitTorus (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    2 * Nat.card (splitTorus F) = Fintype.card F - 1 := by
  have := card_splitTorus (F := F); rw [gcd_two_odd h8] at this; linarith

theorem two_mul_card_nonsplitTorus (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    2 * Nat.card (nonsplitTorus F) = Fintype.card F + 1 := by
  have := card_nonsplitTorus (F := F); rw [gcd_two_odd h8] at this; linarith

theorem coprime_splitTorus_nonsplitTorus
    (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    Nat.Coprime (Nat.card (splitTorus F)) (Nat.card (nonsplitTorus F)) := by
  have h1 := two_mul_card_splitTorus h8
  have h2 := two_mul_card_nonsplitTorus h8
  have : Nat.card (nonsplitTorus F) = Nat.card (splitTorus F) + 1 := by omega
  rw [this]; exact (Inter.coprime_add_one_self _).symm

theorem coprime_borel_nonsplitTorus (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    Nat.Coprime (Nat.card (borel F)) (Nat.card (nonsplitTorus F)) := by
  rw [card_borel_eq]
  have h1 := two_mul_card_splitTorus h8
  have h2 := two_mul_card_nonsplitTorus h8
  set m := Nat.card (splitTorus F)
  have e1 : Nat.card (nonsplitTorus F) = m + 1 := by omega
  have e2 : Fintype.card F = m + (m + 1) := by omega
  rw [e1, e2]
  refine Nat.coprime_mul_iff_left.mpr ⟨Nat.coprime_add_self_left.mpr (Inter.coprime_add_one_self m).symm,
    (Inter.coprime_add_one_self m).symm⟩

/-- **Element trichotomy**: every element lies in a conjugate of `T`, of `Tp` or of `U`. -/
theorem mem_cj_trichotomy (x : PSL(2, F)) :
    (∃ g, x ∈ conjugateBy g (splitTorus F)) ∨ (∃ g, x ∈ conjugateBy g (nonsplitTorus F)) ∨
      ∃ g, x ∈ conjugateBy g (unipotent F) := by
  rcases fixes_or_mem_conj_nonsplitTorus x with ⟨a, ha⟩ | h
  · obtain ⟨g, hg⟩ := MulAction.exists_smul_eq PSL(2, F) (∞ : OnePoint F) a
    have hb : g⁻¹ * x * g ∈ borel F := by
      have : x ∈ conjugateBy g (borel F) := by
        show x ∈ (borel F).map (MulAut.conj g).toMonoidHom
        rw [conj_borel, hg]; exact ha
      exact mem_conjugateBy.mp this
    rcases mem_unipotent_or_exists_fixed hb with hU | ⟨y, hy⟩
    · exact Or.inr (Or.inr ⟨g, mem_conjugateBy.mpr hU⟩)
    · left
      obtain ⟨h, h1, h2⟩ := exists_smul_smul (F := F) (a := ∞) (b := ((0 : F) : OnePoint F))
        (a' := ∞) (b' := (y : OnePoint F)) (infty_ne_coe 0) (infty_ne_coe y)
      have hT : g⁻¹ * x * g ∈ conjugateBy h (splitTorus F) := by
        show _ ∈ (splitTorus F).map (MulAut.conj h).toMonoidHom
        rw [conj_splitTorus, h1, h2]
        exact ⟨hb, hy⟩
      refine ⟨g * h, mem_conjugateBy.mpr ?_⟩
      have := mem_conjugateBy.mp hT
      simpa [mul_assoc] using this
  · exact Or.inr (Or.inl h)

/-- **Borel dichotomy**: an element of `B` lies in `U` or in a conjugate of `T` inside `B`. -/
theorem borel_dichotomy {b : PSL(2, F)} (hb : b ∈ borel F) :
    b ∈ unipotent F ∨ ∃ h, conjugateBy h (splitTorus F) ≤ borel F ∧ b ∈ conjugateBy h (splitTorus F) := by
  rcases mem_unipotent_or_exists_fixed hb with hU | ⟨y, hy⟩
  · exact Or.inl hU
  · right
    obtain ⟨h, h1, h2⟩ := exists_smul_smul (F := F) (a := ∞) (b := ((0 : F) : OnePoint F))
      (a' := ∞) (b' := (y : OnePoint F)) (infty_ne_coe 0) (infty_ne_coe y)
    have e : conjugateBy h (splitTorus F) = borel F ⊓ MulAction.stabilizer PSL(2, F) (y : OnePoint F) := by
      show (splitTorus F).map (MulAut.conj h).toMonoidHom = _
      rw [conj_splitTorus, h1, h2]; rfl
    refine ⟨h, ?_⟩
    rw [e]
    exact ⟨inf_le_left, hb, hy⟩

/-- A nontrivial element of `T ⊓ g T g⁻¹` forces `g N g⁻¹ = N`. -/
theorem cj_monomial_eq_of_mem (hq : 4 ≤ Fintype.card F) (h3 : 3 ≤ Nat.card (splitTorus F))
    {t g : PSL(2, F)} (ht1 : t ≠ 1) (ht : t ∈ splitTorus F) (htg : t ∈ conjugateBy g (splitTorus F)) :
    conjugateBy g (monomial F) = monomial F := by
  have h0 : t ∈ conjugateBy 1 (splitTorus F) := by rw [conjugateBy_one]; exact ht
  have he : conjugateBy g (splitTorus F) = conjugateBy 1 (splitTorus F) := conj_splitTorus_eq_of_mem ht1 h0 htg
  rw [conjugateBy_one] at he
  exact monomial_unique hq h3 (he ▸ conjugateBy_mono splitTorus_le_monomial)

/-- A nontrivial element of `Tp ⊓ g Tp g⁻¹` forces `g Np g⁻¹ = Np`. -/
theorem cj_nonsplitNormalizer_eq_of_mem (h3 : 3 ≤ Nat.card (nonsplitTorus F))
    {t g : PSL(2, F)} (ht1 : t ≠ 1) (ht : t ∈ nonsplitTorus F) (htg : t ∈ conjugateBy g (nonsplitTorus F)) :
    conjugateBy g (nonsplitNormalizer F) = nonsplitNormalizer F := by
  set R := Subgroup.zpowers t
  have hTpR : nonsplitTorus F ≤ Subgroup.normalizer (R : Set PSL(2, F)) := fun s hs =>
    Subgroup.mem_normalizer_zpowers_of_commute (nonsplitTorus_comm hs ht)
  have hR' : conjugateBy g⁻¹ R ≤ nonsplitTorus F := by
    show (Subgroup.zpowers t).map (MulAut.conj g⁻¹).toMonoidHom ≤ _
    rw [Subgroup.zpowers_map_conj, Subgroup.zpowers_le]
    have := mem_conjugateBy.mp htg
    simpa using this
  have hR'1 : conjugateBy g⁻¹ R ≠ ⊥ := by
    rw [Ne, Subgroup.conjugateBy_eq_bot_iff, Subgroup.zpowers_eq_bot]; exact ht1
  have hN := normalizer_le_nonsplitNormalizer hR' hR'1
  have hNR : Subgroup.normalizer (R : Set PSL(2, F)) ≤ conjugateBy g (nonsplitNormalizer F) := by
    have e := Subgroup.normalizer_map_conj (conjugateBy g⁻¹ R) g
    rw [show (conjugateBy g⁻¹ R).map (MulAut.conj g).toMonoidHom = R from conjugateBy_conjugateBy_inv g R] at e
    rw [e]; exact conjugateBy_mono hN
  exact nonsplitNormalizer_unique h3 (hTpR.trans hNR)

/-! #### The Klein four frame -/

/-- **The Klein four frame** (`klein_rows` with explicit generators): `W = {1, c, w, c w}` with
`N(⟨c⟩) = D₊`, `|N(W)| = 12`, `D₊ ⊓ N(W) = W`, `D₊`-conjugacy of Klein fours in `D₊`, and
uniqueness of `N(W)` among its conjugates containing `W`. -/
theorem klein_frame (hq : 4 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    ∃ (c w : PSL(2, F)) (hcc : c * c = 1) (hww : w * w = 1) (hcw : c * w = w * c),
      c ≠ 1 ∧ w ≠ 1 ∧ c ≠ w ∧ orderOf c = 2 ∧ Subgroup.klein c w hcc hww hcw ≤ dplus F ∧
      Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = dplus F ∧
      Nat.card (Subgroup.normalizer ((Subgroup.klein c w hcc hww hcw : Subgroup _) : Set PSL(2, F))) = 12 ∧
      dplus F ⊓ Subgroup.normalizer ((Subgroup.klein c w hcc hww hcw : Subgroup _) : Set PSL(2, F)) =
        Subgroup.klein c w hcc hww hcw ∧
      (∀ L : Subgroup PSL(2, F), L ≤ dplus F →
        (∃ g : PSL(2, F), L = (Subgroup.klein c w hcc hww hcw).map (MulAut.conj g).toMonoidHom) →
        ∃ x ∈ dplus F, (Subgroup.klein c w hcc hww hcw).map (MulAut.conj x).toMonoidHom = L) ∧
      (∀ g : PSL(2, F), Subgroup.klein c w hcc hww hcw ≤
          (Subgroup.normalizer ((Subgroup.klein c w hcc hww hcw : Subgroup _) : Set PSL(2, F))).map
            (MulAut.conj g).toMonoidHom →
        (Subgroup.normalizer ((Subgroup.klein c w hcc hww hcw : Subgroup _) : Set PSL(2, F))).map
            (MulAut.conj g).toMonoidHom =
          Subgroup.normalizer ((Subgroup.klein c w hcc hww hcw : Subgroup _) : Set PSL(2, F))) := by
  obtain ⟨A, w, c, hAc, hw, hw2, hwA, hwD, hD, h4, hcA, hc, hNc⟩ := dplus_frame hq h8
  have hcc := mul_self_eq_one_of_orderOf_eq_two hc
  have hc1 : c ≠ 1 := by rintro rfl; rw [orderOf_one] at hc; omega
  have hw1 : w ≠ 1 := by rintro rfl; exact hwA A.one_mem
  have hcw1 : c ≠ w := by rintro rfl; exact hwA hcA
  have hcw : c * w = w * c := by
    have := hw c hcA
    rw [inv_eq_of_mul_eq_one_right hcc] at this
    calc c * w = w * c * w⁻¹ * w := by rw [this]
      _ = w * c := by group
  set W := Subgroup.klein c w hcc hw2 hcw with hWdef
  have h8G := not_eight_dvd_card_PSL h8
  have hW4 : Nat.card W = 4 := Subgroup.card_klein hc1 hw1 hcw1
  have hWD : W ≤ dplus F := by
    rw [← hNc]
    intro u hu
    exact Subgroup.mem_normalizer_zpowers_of_commute (Subgroup.klein_comm hu Subgroup.left_mem_klein)
  have hDW : dplus F ⊓ Subgroup.normalizer (W : Set PSL(2, F)) ≤ W :=
    Subgroup.dihedral_inf_normalizer_klein hw hw2 hwA hD h4 hcA hcc hc1 hcw
  have h12 : Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) = 12 := by
    refine Subgroup.card_normalizer_klein h8G (fun x y hx hy => involution_conj hx hy) hc1 hw1 hcw1 ?_
    rw [hNc, inf_comm]; exact hDW
  refine ⟨c, w, hcc, hw2, hcw, hc1, hw1, hcw1, hc, hWD, hNc, h12,
    le_antisymm hDW (le_inf hWD Subgroup.le_normalizer), ?_, ?_⟩
  · rintro L hLD ⟨g, rfl⟩
    have hD8 : ¬ 8 ∣ Nat.card (dplus F) :=
      fun h => h8G (h.trans (Subgroup.card_subgroup_dvd_card _))
    have hL4 : Nat.card (W.map (MulAut.conj g).toMonoidHom) = 4 := by
      rw [Subgroup.card_map_of_injective (MulEquiv.injective _), hW4]
    obtain ⟨x, hx, hxe⟩ := Subgroup.exists_conj_of_card_four_in hD8 hWD hLD hW4 hL4
    exact ⟨x, hx, hxe.symm⟩
  · intro g hg
    set K := Subgroup.normalizer ((W.map (MulAut.conj g).toMonoidHom : Subgroup _) : Set PSL(2, F))
    have hK : (Subgroup.normalizer (W : Set PSL(2, F))).map (MulAut.conj g).toMonoidHom = K :=
      (Subgroup.normalizer_map_conj W g).symm
    rw [hK] at hg ⊢
    have hK12 : Nat.card K = 12 := by
      rw [← hK, Subgroup.card_map_of_injective (MulEquiv.injective _), h12]
    have hK8 : ¬ 8 ∣ Nat.card K := by rw [hK12]; norm_num
    have hW'4 : Nat.card (W.map (MulAut.conj g).toMonoidHom) = 4 := by
      rw [Subgroup.card_map_of_injective (MulEquiv.injective _), hW4]
    obtain ⟨x, hxK, hxe⟩ := Subgroup.exists_conj_of_card_four_in hK8 Subgroup.le_normalizer hg hW'4 hW4
    rw [Subgroup.map_conj_eq_of_mem_normalizer hxK] at hxe
    change Subgroup.normalizer ((W.map (MulAut.conj g).toMonoidHom : Subgroup _) : Set PSL(2, F)) = _
    rw [← hxe]

/-- **Centralizers in `Tet`**: in `Tet = N(W)`, an element commuting with a nontrivial element
of `W` lies in `W`. -/
theorem klein_cent (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) {c w : PSL(2, F)}
    {hcc : c * c = 1} {hww : w * w = 1} {hcw : c * w = w * c} (hc1 : c ≠ 1) (hw1 : w ≠ 1)
    (hcw1 : c ≠ w)
    (hDW : Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) ⊓
      Subgroup.normalizer ((Subgroup.klein c w hcc hww hcw : Subgroup _) : Set PSL(2, F)) =
        Subgroup.klein c w hcc hww hcw) :
    ∀ x ∈ Subgroup.klein c w hcc hww hcw, x ≠ 1 →
      ∀ y ∈ Subgroup.normalizer ((Subgroup.klein c w hcc hww hcw : Subgroup _) : Set PSL(2, F)),
        y * x = x * y → y ∈ Subgroup.klein c w hcc hww hcw := by
  set W := Subgroup.klein c w hcc hww hcw
  intro x hx hx1 y hy hxy
  obtain ⟨n, hn, hnx⟩ := Subgroup.exists_normalizer_conj_klein (not_eight_dvd_card_PSL h8)
    (fun x y hx hy => involution_conj hx hy) hc1 hw1 hcw1 hx hx1
  -- `y' = n⁻¹ y n` commutes with `c`
  set y' := n⁻¹ * y * n
  have hy'N : y' ∈ Subgroup.normalizer (W : Set PSL(2, F)) :=
    Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.inv_mem _ hn) hy) hn
  have hy'c : y' * c = c * y' := by
    have hc' : c = n⁻¹ * x * n := by rw [← hnx]; group
    rw [hc']
    calc y' * (n⁻¹ * x * n) = n⁻¹ * (y * x) * n := by simp only [y']; group
      _ = n⁻¹ * (x * y) * n := by rw [hxy]
      _ = n⁻¹ * x * n * y' := by simp only [y']; group
  have hy'W : y' ∈ W := by
    rw [← hDW]; exact ⟨Subgroup.mem_normalizer_zpowers_of_commute hy'c, hy'N⟩
  have : y = n * y' * n⁻¹ := by simp only [y']; group
  rw [this]
  exact (Subgroup.mem_normalizer_iff.mp hn y').mp hy'W

/-! #### `PSL₂(3) ≅ A₄` -/

/-- For `|K| = 3`, `PSL₂(K) ≅ A₄` (faithful action on the four points of `P¹(K)`). -/
theorem nonempty_mulEquiv_A4_of_card_three {K : Type} [Field K] [Fintype K] [DecidableEq K]
    (hK : Fintype.card K = 3) : Nonempty (PSL(2, K) ≃* alternatingGroup (Fin 4)) := by
  classical
  have hcard : Fintype.card (OnePoint K) = 4 := by
    rw [← Nat.card_eq_fintype_card, card_onePoint, hK]
  let e : OnePoint K ≃ Fin 4 := Fintype.equivFinOfCardEq hcard
  let φ : PSL(2, K) →* Equiv.Perm (Fin 4) :=
    (Equiv.permCongrHom e).toMonoidHom.comp (MulAction.toPermHom PSL(2, K) (OnePoint K))
  have h01 : ((0 : K) : OnePoint K) ≠ ((1 : K) : OnePoint K) := by
    rw [Ne, OnePoint.coe_eq_coe]; exact zero_ne_one
  have hφ : Function.Injective φ := by
    rw [injective_iff_map_eq_one]
    intro g hg
    have hfix : ∀ x : OnePoint K, g • x = x := by
      intro x
      have h1 := congrArg (fun τ : Equiv.Perm (Fin 4) => τ (e x)) hg
      have h2 : e (g • x) = e x := by simpa [φ, Equiv.permCongr_apply] using h1
      exact e.injective h2
    exact eq_one_of_fix_three (infty_ne_coe 0) (infty_ne_coe 1) h01 (hfix _) (hfix _) (hfix _)
  set R := φ.range
  have hR : Nat.card R = 12 := by
    rw [← Nat.card_congr (MonoidHom.ofInjective hφ).toEquiv]
    have h := card_PSL (F := K)
    rw [hK] at h
    rw [show Nat.gcd 2 (3 - 1) = 2 by norm_num] at h
    omega
  have hidx : R.index = 2 := by
    have h := R.card_mul_index
    rw [hR, Nat.card_perm, Nat.card_eq_fintype_card, Fintype.card_fin] at h
    norm_num [Nat.factorial] at h
    omega
  exact ⟨(MonoidHom.ofInjective hφ).trans
    (MulEquiv.subgroupCongr (Equiv.Perm.eq_alternatingGroup_of_index_eq_two hidx))⟩

end Odd

end PSL2

end
