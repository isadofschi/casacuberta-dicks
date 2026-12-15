/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvMinus
import CDCompact.OS.S6.U3EvenRep.GammaSlvMinusAux

/-!
# `gamma_slv`, the case `r ∤ q + 1`

`x` of odd prime order `r ∤ q + 1`. The vertices are `M1`-, `M2'`-vertices and, for `r = 3`
(then `k` is even), `M3`-vertices; no `M4 1`-vertex (it would force `r = 3` and `k` odd). Hub: the
`M1`-vertices (pairwise conjugate).

* `M2'`-vertex: adjacent to an `M1`-vertex (`gs_Ia`).
* `M3`-vertex `A` (`r = 3`, `k` even): an element `u ∈ A` of even order inverts `x`
  (`gs_frattini`); `x` lies in an `M2'`-conjugate `B''` (Sylow), `B'' ≤ N(⟨x⟩) ∋ u`. A coatom over
  `N(⟨x⟩)` is not an `M3`- (`gs_M2'_not_le_M3`), `M4`-, `M5`-conjugate; if it is an `M1`-conjugate
  it is a vertex meeting `A` in even order; if it is an `M2`-conjugate, `⟨x, u⟩` lies in
  `M2C × B^l ≤ M1^g` (an `M1`-vertex meeting `A` evenly) or in `M2C × N^l` (an `M2'`-conjugate,
  whose maximal solvable overgroup is an `M1`- or `M2'`-vertex meeting `A` evenly); `Np` is
  excluded by `3 ∤ 2(q + 1)`.

Split off `FiniteSimpleGroups/U3/EvenRep/GammaSlvMinus.lean`, which keeps the group-theoretic lemmas
(no reference to [OS02] notions); this file has the steps that mention the graphs `Γ_x`, the
linking relations or the conditions of [OS02, Prop. 5.11].
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_mono conjugateBy_mul isSolvable_conjugateBy_iff)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)
include S

/-! ### `M3`-vertices for `r = 3`, `k` even -/

/-- **(3.8.2) `M3` — hub**: for `x` of order `3`, `k` even, an `M3`-vertex is connected to an
`M1`-vertex. -/
theorem gs_Ib (hall : ∀ j, IsU3SubIndex k j → j = 1) (hk : Even k) {g x : G}
    (hA : gsV x (conjugateBy g S.M3)) (h3 : orderOf x = 3) :
    ∃ g₁, x ∈ conjugateBy g₁ S.M1 ∧ gsC x (conjugateBy g S.M3) (conjugateBy g₁ S.M1) := by
  have := std_finite S
  have hodd : Odd (orderOf x) := by rw [h3]; decide
  obtain ⟨u, huA, hu2, hux⟩ := gs_frattini S hk hA.2.2 h3
  have hedge : ∀ V, gsV x V → u ∈ V → gsR x (conjugateBy g S.M3) V := fun V hV huV =>
    gs_edge_even hV (Subgroup.even_card_of_two_dvd_orderOf ⟨huA, huV⟩ hu2)
  have hk' : ¬ IsU3SubIndex k 1 := fun h1 =>
    (Nat.not_even_iff_odd.mpr (gs_k_odd_of_sub S h1)) hk
  obtain ⟨h, hxB⟩ := gs_three_in_M2' S hk h3
  have hBN := gs_M2'_le_nrm S hk hxB h3
  have huN : u ∈ Subgroup.normalizer (Subgroup.zpowers x : Set G) :=
    Subgroup.mem_normalizer_zpowers_of_conj_mem (by rw [hux]; exact Subgroup.inv_mem _ (Subgroup.mem_zpowers x))
  have hNtop : Subgroup.normalizer (Subgroup.zpowers x : Set G) ≠ ⊤ := by
    intro htop
    have hn : (Subgroup.zpowers x).Normal := Subgroup.normalizer_eq_top_iff.mp htop
    have := S.simple
    have := hn
    rcases S.simple.eq_bot_or_eq_top_of_normal (Subgroup.zpowers x) with e | e
    · have := Subgroup.zpowers_eq_bot.mp e
      rw [this, orderOf_one] at h3; omega
    · have hs := gs_isSolvable_zpowers S x
      rw [e] at hs
      exact gs_not_solvable_top S hs
  obtain ⟨M, hM, hNM⟩ := gs_exists_coatom S hNtop
  have hxM : x ∈ M := hNM (Subgroup.le_normalizer (Subgroup.mem_zpowers x))
  have huM := hNM huN
  have hBe := gs_even_M2' S h
  rcases S.max_cover M hM with ⟨g₁, rfl⟩ | ⟨g₂, rfl⟩ | ⟨g₃, rfl⟩ | ⟨g₅, rfl⟩ | ⟨j, hj, -⟩
  · exact ⟨g₁, hxM, gsC_of_R (hedge _ (gs_V_M1 S hxM) huM)⟩
  · set H := Subgroup.closure ({x, u} : Set G) with hHdef
    have hxH : x ∈ H := Subgroup.subset_closure (by simp)
    have huH : u ∈ H := Subgroup.subset_closure (by simp)
    have hHA : H ≤ conjugateBy g S.M3 := by
      refine (Subgroup.closure_le _).mpr ?_
      intro z hz
      rcases hz with rfl | hz
      · exact hA.2.2
      · rw [Set.mem_singleton_iff] at hz; subst hz; exact huA
    have hHM : H ≤ conjugateBy g₂ S.M2 := by
      refine (Subgroup.closure_le _).mpr ?_
      intro z hz
      rcases hz with rfl | hz
      · exact hxM
      · rw [Set.mem_singleton_iff] at hz; subst hz; exact huM
    set H' := conjugateBy g₂⁻¹ H with hH'def
    have hH'M : H' ≤ S.M2 := by
      rw [hH'def, gs_conjS_le_iff, inv_inv]; exact hHM
    have hHH : H = conjugateBy g₂ H' := by rw [hH'def, conjugateBy_conjugateBy_inv]
    set P := (H'.subgroupOf S.M2).map (gsPL S)
    have hH'P := le_gsK S hH'M
    have hsP : Group.IsSolvable P := by
      have h1 : Group.IsSolvable H' :=
        isSolvable_conjugateBy_iff.mpr (Subgroup.isSolvable_of_le hHA (gs_isSolvable_M3 S g))
      have : Group.IsSolvable (H'.subgroupOf S.M2) :=
        Group.isSolvable_of_surjective
          (f := (Subgroup.subgroupOfEquivOfLe hH'M).symm.toMonoidHom) (MulEquiv.surjective _)
      exact Group.isSolvable_of_surjective (f := (gsPL S).subgroupMap _)
        ((gsPL S).subgroupMap_surjective _)
    rcases gs_cover S hsP with ⟨l, hl⟩ | ⟨l, hl⟩ | ⟨l, hl⟩
    · obtain ⟨g₁, hg₁⟩ := gs_C1 S l
      have hHV : H ≤ conjugateBy (g₂ * g₁) S.M1 := by
        rw [hHH, conjugateBy_mul]; exact conjugateBy_mono (hH'P.trans ((gsK_mono S hl).trans hg₁))
      have hxV := hHV hxH
      exact ⟨g₂ * g₁, hxV, gsC_of_R (hedge _ (gs_V_M1 S hxV) (hHV huH))⟩
    · obtain ⟨g₄, hg₄⟩ := gsK_conj S l (monomial (GaloisField 2 k))
      have hHB : H ≤ conjugateBy (g₂ * g₄) (gsM2' S) := by
        rw [hHH, conjugateBy_mul, ← hg₄]; exact conjugateBy_mono (hH'P.trans (gsK_mono S hl))
      obtain ⟨V, hBV, hVmax⟩ := gs_exists_max S (gs_isSolvable_M2' S (g₂ * g₄))
      have hxV : x ∈ V := hBV (hHB hxH)
      have huV : u ∈ V := hBV (hHB huH)
      have hVe : Even (Nat.card V) := even_iff_two_dvd.mpr
        ((even_iff_two_dvd.mp (gs_even_M2' S (g₂ * g₄))).trans (Subgroup.card_dvd_of_le hBV))
      have hV : gsV x V := ⟨hVmax, hVe, hxV⟩
      have e1 := hedge V hV huV
      rcases gs_classify S hall hVmax hVe with ⟨g₁, rfl⟩ | ⟨g₆, rfl⟩ | ⟨h1, -⟩ | ⟨g₇, rfl⟩
      · exact ⟨g₁, hxV, gsC_of_R e1⟩
      · exact (gs_M2'_not_le_M3 S hk hBV).elim
      · exact (hk' h1).elim
      · obtain ⟨g₁, hx1, hc⟩ := gs_Ia S hV hodd
        exact ⟨g₁, hx1, gsC_trans (gsC_of_R e1) hc⟩
    · exfalso
      have hx0 : g₂⁻¹ * x * g₂ ∈ gsK S (conjugateBy l (nonsplitNormalizer (GaloisField 2 k))) := by
        refine gsK_mono S hl (hH'P ?_)
        rw [hH'def, gs_mem_conjS_inv]
        convert hxH using 1; group
      have ho : orderOf (g₂⁻¹ * x * g₂) = 3 := by
        have := orderOf_conj g₂⁻¹ x; rw [inv_inv] at this; rw [this, h3]
      have hcop : Nat.Coprime (orderOf (g₂⁻¹ * x * g₂))
          (Nat.card (conjugateBy l (nonsplitNormalizer (GaloisField 2 k)))) := by
        rw [ho, card_conjugateBy, gs_card_Np S]
        refine (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr fun h3' => ?_
        have hm := u3_pow_mod_three_even hk
        omega
      have hC := gs_mem_C_of_coprime S hx0 hcop
      exact gs_not_three_dvd_C S hk (ho ▸ Subgroup.orderOf_dvd_natCard _ hC)
  · exact (gs_M2'_not_le_M3 S hk (hBN.trans hNM)).elim
  · exfalso
    have := Subgroup.card_dvd_of_le (hBN.trans hNM)
    have hd2 : 2 ∣ Nat.card (conjugateBy g₅ S.M5) := (even_iff_two_dvd.mp hBe).trans this
    rw [card_conjugateBy] at hd2
    exact (Nat.not_even_iff_odd.mpr (odd_card_M5 S)) (even_iff_two_dvd.mpr hd2)
  · exact (hk' (hall j hj ▸ hj)).elim

/-! ### The case `r ∤ q + 1` -/

theorem gs_minus (hall : ∀ j, IsU3SubIndex k j → j = 1) {x : G} (hp : (orderOf x).Prime)
    (hodd : Odd (orderOf x)) (hr : ¬ orderOf x ∣ 2 ^ k + 1) {M M' : Subgroup G}
    (hM : gsV x M) (hM' : gsV x M') : gsC x M M' := by
  have := std_finite S
  have hub : ∀ V, gsV x V → ∃ g, x ∈ conjugateBy g S.M1 ∧ gsC x V (conjugateBy g S.M1) := by
    intro V hV
    rcases gs_classify S hall hV.1 hV.2.1 with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨h1, σ, hσ⟩ | ⟨h, rfl⟩
    · exact ⟨g, hV.2.2, gsC_refl _ _⟩
    · have h3 : orderOf x = 3 := gs_three_of_M3 S hV.2.2 hp hodd hr
      have hk : Even k := by
        by_contra hk'
        exact hr (h3 ▸ u3_three_dvd_succ (Nat.not_even_iff_odd.mp hk'))
      exact gs_Ib S hall hk hV h3
    · exfalso
      have h3 := gs_three_of_M4 S h1 hσ hV.2.2 hp hodd
      exact hr (h3 ▸ u3_three_dvd_succ (gs_k_odd_of_sub S h1))
    · exact gs_Ia S hV hodd
  obtain ⟨g, hg, h1⟩ := hub M hM
  obtain ⟨g', hg', h2⟩ := hub M' hM'
  have e := gs_conn_conj (gs_V_M1 S hg) (gs_V_M1 S hg')
    ⟨g' * g⁻¹, by rw [← conjugateBy_mul, inv_mul_cancel_right]⟩ hp hodd
  exact gsC_trans h1 (gsC_trans e (gsC_symm hM' h2))

end CDCompact.U3EvenRep
