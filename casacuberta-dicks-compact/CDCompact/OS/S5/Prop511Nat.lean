/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Prop511
import CDCompact.OS.S5.DefsProp511
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# Prop. 5.11♮, a variant of [OS02, Prop. 5.11], chain level

Same proof as `osProp511Chain` (`OS/S5/Prop511.lean`); only Step 1 changes. With `π₂` the
potential of `Δ(F_{[2]})/G` and `Γ H K = π₂ K - ε H K`, we need `Γ ⟨x⟩ M = Γ ⟨x⟩ M'` for even
order maximal `M, M' ∋ x`. Along an edge `A — B` of `Γ_x` with `y ∈ A ∩ B = E` of prime order `p`:

* **switching**: `Γ ⟨x⟩ A - Γ ⟨x⟩ B = Γ E A - Γ E B = Γ ⟨y⟩ A - Γ ⟨y⟩ B`
  (`Γ_red`, additivity of `ε` along `⟨x⟩ ≤ E ≤ A`);
* **Mayer–Vietoris**: if `p = 2`, `Γ ⟨y⟩ A = π₂ ⟨y⟩ = Γ ⟨y⟩ B`; otherwise, with
  `π_p` the potential of `Δ(F_{[p]})/G`, `Γ ⟨y⟩ A = (π₂ - π_p) A + π_p ⟨y⟩`, and `π₂ - π_p` is
  constant along edges and conjugations of `F_{[2p]} = F_{[2]} ∩ F_{[p]}`, hence on
  `OrbitLinked (F_{[2p]})`-classes (`delta_linked`).

Step 2 (`good_succ`) is reused unchanged.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono)
open Finsupp Set CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact.OS5.P511

variable {G : Type} [Group G] [Finite G] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
  (hP : ∀ H ∈ famAbove F ⊥, ∀ g : G, conjugateBy g H ∈ famAbove F ⊥)

section Nat

variable {π₂ : Subgroup G → Aq (famAbove F ⊥) hP} (hπ₂ : IsPot (famAbove F ⊥) hP π₂ (famDiv F 2))

include hπ₂ in
/-- `π₂ - π_p` is constant on `OrbitLinked (F_{[2p]})`-classes. -/
lemma delta_linked {p : ℕ} {π : Subgroup G → Aq (famAbove F ⊥) hP}
    (hπ : IsPot (famAbove F ⊥) hP π (famDiv F p)) {A B : Subgroup G}
    (h : OrbitLinked (famDiv F (2 * p)) A B) : π₂ A - π A = π₂ B - π B := by
  have h2 : ∀ {H : Subgroup G}, H ∈ famDiv F (2 * p) → H ∈ famDiv F 2 :=
    fun hH => ⟨hH.1, (Dvd.intro p rfl).trans hH.2⟩
  have hp : ∀ {H : Subgroup G}, H ∈ famDiv F (2 * p) → H ∈ famDiv F p :=
    fun hH => ⟨hH.1, (Dvd.intro_left 2 rfl).trans hH.2⟩
  induction h with
  | rel H K hHK =>
    obtain ⟨hH, hK, hle | ⟨g, rfl⟩⟩ := hHK
    · have e1 := hπ₂.2 H K (h2 hH) (h2 hK) hle
      have e2 := hπ.2 H K (hp hH) (hp hK) hle
      rw [e1] at e2
      rw [sub_eq_sub_iff_sub_eq_sub] at e2
      exact e2.symm
    · rw [hπ₂.1 H (h2 hH) g (h2 hK), hπ.1 H (hp hH) g (hp hK)]
  | refl => rfl
  | symm _ _ _ ih => exact ih.symm
  | trans _ _ _ _ _ ih1 ih2 => exact ih1.trans ih2

include hF hπ₂ in
/-- **One edge of `Γ_x`** (switching and Mayer–Vietoris). -/
lemma gamma_edge (hC : HypCor57 F) {x : G} (hxp : (orderOf x).Prime) {A B : Subgroup G}
    (hA : Maximal (· ∈ F) A) (hAe : Even (Nat.card A)) (hxA : x ∈ A)
    (hE : GammaEdge F x A B) :
    Γ hP π₂ (Subgroup.zpowers x) A = Γ hP π₂ (Subgroup.zpowers x) B := by
  obtain ⟨hB, hBe, hxB, y, ⟨hyA, hyB⟩, hyp, hy⟩ := hE
  have hA2 : A ∈ famDiv F 2 := ⟨hA.1, even_iff_two_dvd.mp hAe⟩
  have hB2 : B ∈ famDiv F 2 := ⟨hB.1, even_iff_two_dvd.mp hBe⟩
  have hEF : A ⊓ B ∈ F := hF.le_mem A hA.1 _ inf_le_left
  have hCE : Subgroup.zpowers x ≤ A ⊓ B := Subgroup.zpowers_le.mpr ⟨hxA, hxB⟩
  have hDE : Subgroup.zpowers y ≤ A ⊓ B := Subgroup.zpowers_le.mpr ⟨hyA, hyB⟩
  have hCP := memP_of_le hF hEF hCE (Subgroup.zpowers_ne_bot_of_prime_orderOf hxp)
  have hDP := memP_of_le hF hEF hDE (Subgroup.zpowers_ne_bot_of_prime_orderOf hyp)
  have hEP : A ⊓ B ∈ famAbove F ⊥ :=
    memP_of_le hF hA.1 inf_le_left (ne_bot_of_le_ne_bot (Subgroup.zpowers_ne_bot_of_prime_orderOf
        hxp) hCE)
  have e1 := Γ_red hP (π₂ := π₂) hCP hEP hA2 hCE inf_le_left
  have e2 := Γ_red hP (π₂ := π₂) hCP hEP hB2 hCE inf_le_right
  have e3 := Γ_red hP (π₂ := π₂) hDP hEP hA2 hDE inf_le_left
  have e4 := Γ_red hP (π₂ := π₂) hDP hEP hB2 hDE inf_le_right
  suffices hD : Γ hP π₂ (Subgroup.zpowers y) A = Γ hP π₂ (Subgroup.zpowers y) B by
    have : Γ hP π₂ (A ⊓ B) A = Γ hP π₂ (A ⊓ B) B := by rw [e3, e4, hD]
    rw [e1, e2] at this
    exact add_right_cancel this
  rcases hy with h2 | hlink
  · have hD2 : Subgroup.zpowers y ∈ famDiv F 2 := ⟨hDP.1, by rw [Nat.card_zpowers, h2]⟩
    rw [Γ_two hP hπ₂ hD2 hA2 (hDE.trans inf_le_left),
      Γ_two hP hπ₂ hD2 hB2 (hDE.trans inf_le_right)]
  · have hpG : orderOf y ∣ Nat.card G := orderOf_dvd_natCard y
    obtain ⟨π, hπ, -, -⟩ := potp hF hP hC hyp hpG
    have hDp : Subgroup.zpowers y ∈ famDiv F (orderOf y) := ⟨hDP.1, by rw [Nat.card_zpowers]⟩
    have hAp : A ∈ famDiv F (orderOf y) := ⟨hA.1, Subgroup.orderOf_dvd_natCard A hyA⟩
    have hBp : B ∈ famDiv F (orderOf y) := ⟨hB.1, Subgroup.orderOf_dvd_natCard B hyB⟩
    have hδ := delta_linked hP hπ₂ hπ hlink
    unfold Γ
    rw [hπ.2 _ A hDp hAp (hDE.trans inf_le_left), hπ.2 _ B hDp hBp (hDE.trans inf_le_right)]
    have a1 : π₂ A - (π A - π (Subgroup.zpowers y)) = (π₂ A - π A) + π (Subgroup.zpowers y) := by
      abel
    have a2 : π₂ B - (π B - π (Subgroup.zpowers y)) = (π₂ B - π B) + π (Subgroup.zpowers y) := by
      abel
    rw [a1, a2, hδ]

include hF hπ₂ in
/-- **Step 1 of Prop. 5.11♮**: `Γ H M` does not depend on the even order maximal
`M ⊇ H`. -/
lemma gamma_indep_nat (hC : HypCor57 F) (h1 : Hyp1Nat F) {H M M' : Subgroup G}
    (hH : H ∈ famAbove F ⊥)
    (hM : Maximal (· ∈ F) M) (hMe : Even (Nat.card M)) (hM' : Maximal (· ∈ F) M')
    (hMe' : Even (Nat.card M')) (hHM : H ≤ M) (hHM' : H ≤ M') :
    Γ hP π₂ H M = Γ hP π₂ H M' := by
  have hM2 : M ∈ famDiv F 2 := ⟨hM.1, even_iff_two_dvd.mp hMe⟩
  have hM2' : M' ∈ famDiv F 2 := ⟨hM'.1, even_iff_two_dvd.mp hMe'⟩
  obtain ⟨x, hx, hxp⟩ := Subgroup.exists_mem_prime_orderOf_of_ne_bot (bot_lt_iff_ne_bot.mp hH.2)
  have hCH : Subgroup.zpowers x ≤ H := Subgroup.zpowers_le.mpr hx
  have hCP : Subgroup.zpowers x ∈ famAbove F ⊥ := memP_of_le hF hH.1 hCH
      (Subgroup.zpowers_ne_bot_of_prime_orderOf hxp)
  rw [Γ_red hP (π₂ := π₂) hCP hH hM2 hCH hHM, Γ_red hP (π₂ := π₂) hCP hH hM2' hCH hHM']
  congr 1
  by_cases h2 : orderOf x = 2
  · have hC2 : Subgroup.zpowers x ∈ famDiv F 2 := ⟨hCP.1, by rw [Nat.card_zpowers, h2]⟩
    rw [Γ_two hP hπ₂ hC2 hM2 (hCH.trans hHM), Γ_two hP hπ₂ hC2 hM2' (hCH.trans hHM')]
  · have hodd : Odd (orderOf x) := hxp.odd_of_ne_two h2
    have hpath := h1 x hxp hodd M M' hM hMe (hHM hx) hM' hMe' (hHM' hx)
    have key : ∀ B, Relation.ReflTransGen (GammaEdge F x) M B →
        Maximal (· ∈ F) B ∧ Even (Nat.card B) ∧ x ∈ B ∧
          Γ hP π₂ (Subgroup.zpowers x) M = Γ hP π₂ (Subgroup.zpowers x) B := by
      intro B hB
      induction hB with
      | refl => exact ⟨hM, hMe, hHM hx, rfl⟩
      | tail _ hstep ih =>
        obtain ⟨hA, hAe, hxA, hAeq⟩ := ih
        exact ⟨hstep.1, hstep.2.1, hstep.2.2.1,
          hAeq.trans (gamma_edge hF hP hπ₂ hC hxp hA hAe hxA hstep)⟩
    exact (key M' hpath).2.2.2

end Nat

include hF in
lemma good_zero_nat (hC : HypCor57 F) (h1 : Hyp1Nat F) (hev : Even (Nat.card G)) {k : ℕ}
    (Mo : Fin k → Subgroup G) :
    ∃ H₀ ∈ famDiv F 2, Good hP Mo H₀ 0 := by
  classical
  obtain ⟨π₂, hπ₂, hconn₂, ⟨H₀, hH₀⟩⟩ := potp hF hP hC Nat.prime_two (even_iff_two_dvd.mp hev)
  have hR0 : ∀ H ∈ R F Mo 0, ∃ M, (Maximal (· ∈ F) M ∧ Even (Nat.card M)) ∧ H ≤ M := by
    rintro H ⟨-, ⟨M, hM, hMe, hHM⟩ | ⟨j, hj, -⟩⟩
    · exact ⟨M, ⟨hM, hMe⟩, hHM⟩
    · exact absurd hj (Nat.not_lt_zero _)
  let MH : Subgroup G → Subgroup G := fun H =>
    if h : ∃ M, (Maximal (· ∈ F) M ∧ Even (Nat.card M)) ∧ H ≤ M then h.choose else ⊤
  have hMH : ∀ H ∈ R F Mo 0, (Maximal (· ∈ F) (MH H) ∧ Even (Nat.card (MH H))) ∧ H ≤ MH H := by
    intro H hH
    have hex := hR0 H hH
    simp only [MH, dif_pos hex]
    exact hex.choose_spec
  refine ⟨H₀, hH₀, ⟨fun H => Γ hP π₂ H (MH H), ?_, ?_⟩, ?_⟩
  · intro H hH g hg
    obtain ⟨⟨hM, hMe⟩, hHM⟩ := hMH H hH
    obtain ⟨⟨hM', hMe'⟩, hHM'⟩ := hMH _ hg
    change Γ hP π₂ (conjugateBy g H) (MH (conjugateBy g H)) = Γ hP π₂ H (MH H)
    rw [gamma_indep_nat hF hP hπ₂ hC h1 hg.1 hM' hMe' (maximal_cj hF hM g)
      (by rw [card_conjugateBy]; exact hMe) hHM' (conjugateBy_mono hHM)]
    exact Γ_conj hF hP hπ₂ hH.1 ⟨hM.1, even_iff_two_dvd.mp hMe⟩ g
  · intro H K hH hK hle
    obtain ⟨⟨hM, hMe⟩, hHM⟩ := hMH H hH
    obtain ⟨⟨hK', hKe⟩, hKM⟩ := hMH K hK
    change ε (famAbove F ⊥) hP H K = Γ hP π₂ K (MH K) - Γ hP π₂ H (MH H)
    rw [gamma_indep_nat hF hP hπ₂ hC h1 hH.1 hM hMe hK' hKe hHM (hle.trans hKM)]
    unfold Γ
    have hMP := famDiv_sub Nat.prime_two
      (show MH K ∈ famDiv F 2 from ⟨hK'.1, even_iff_two_dvd.mp hKe⟩)
    rw [ε_tri hH.1 hK.1 hMP hle hKM]
    abel
  · intro H hH
    obtain ⟨⟨hM, hMe⟩, hHM⟩ := hMH H hH
    have hM2 : MH H ∈ famDiv F 2 := ⟨hM.1, even_iff_two_dvd.mp hMe⟩
    have := add_mem (conn_le (hP := hP) hH.1 (famDiv_sub Nat.prime_two hM2) hHM)
      (hconn₂ _ hM2 H₀ hH₀)
    rwa [sub_add_sub_cancel] at this

end CDCompact.OS5.P511

namespace CDCompact.OS5

open P511

/-- **Prop. 5.11♮** (variant of [OS02, Prop. 5.11]), chain level: `osProp511Chain` with the
Step-1 hypothesis (1a)/(1b) replaced by (1♮) (`Hyp1Nat`). The other hypotheses are those of
`osProp511Chain` (the primewise one is [OS02, Cor. 5.7], see there). -/
theorem osProp511NatChain :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), Even (Nat.card G) →
      IsSeparatingFamily F →
      (∀ p : ℕ, p.Prime → p ∣ Nat.card G → ∀ hQ : IsConjClosed (famDiv F p),
        NerveOrbitConnH1 (famDiv F p) hQ) →
      Hyp1Nat F →
      ∀ (k : ℕ) (Mo : Fin k → Subgroup G),
        (∀ i, Maximal (· ∈ F) (Mo i) ∧ Odd (Nat.card (Mo i))) →
        (∀ i j : Fin k, ∀ g : G, (Mo i).map (MulAut.conj g).toMonoidHom = Mo j → i = j) →
        (∀ M : Subgroup G, Maximal (· ∈ F) M → Odd (Nat.card M) →
          ∃ (i : Fin k) (g : G), (Mo i).map (MulAut.conj g).toMonoidHom = M) →
        ∀ hP : IsConjClosed (famAbove F ⊥),
        (∀ i : Fin k, NerveOrbitImageConnected (famAbove F ⊥) hP
          (famAbove {H : Subgroup G | H ≤ Mo i ∧
            ((∃ M' : Subgroup G, Maximal (· ∈ F) M' ∧ Even (Nat.card M') ∧ H ≤ M') ∨
              ∃ j < i, ∃ g : G, H ≤ (Mo j).map (MulAut.conj g).toMonoidHom)} ⊥)) →
        NerveOrbitConnH1 (famAbove F ⊥) hP := by
  intro G _ _ F hev hF hC h1 k Mo hMo _hdist hcover hP h2
  obtain ⟨H₀, hH₀, hg0⟩ := good_zero_nat hF hP hC h1 hev Mo
  have hH₀P : H₀ ∈ famAbove F ⊥ := famDiv_sub Nat.prime_two hH₀
  have hgood : ∀ i ≤ k, Good hP Mo H₀ i := by
    intro i
    induction i with
    | zero => intro _; exact hg0
    | succ i ih =>
      intro hi
      exact good_succ hF hP hC (fun j => (hMo j).1) hH₀P (by omega) (h2 ⟨i, by omega⟩)
        (ih (by omega))
  obtain ⟨⟨π, hπ⟩, hconn⟩ := hgood k le_rfl
  have hRk : R F Mo k = famAbove F ⊥ := by
    ext H
    refine ⟨fun h => h.1, fun hH => ⟨hH, ?_⟩⟩
    have : Finite (Subgroup G) :=
      Finite.of_injective (fun H : Subgroup G => (H : Set G)) SetLike.coe_injective
    obtain ⟨M, hHM, hM⟩ := (Set.toFinite F).exists_le_maximal hH.1
    rcases Nat.even_or_odd (Nat.card M) with he | ho
    · exact Or.inl ⟨M, hM, he, hHM⟩
    · obtain ⟨j, g, hg⟩ := hcover M hM ho
      exact Or.inr ⟨j, j.2, g, by rw [show conjugateBy g (Mo j) = M from hg]; exact hHM⟩
  rw [hRk] at hπ hconn
  intro m hm
  interval_cases m
  · exact exact_zero_of_mem hH₀P
  · exact exact_one_of_conn hH₀P hconn
  · exact exact_two_of_pot hπ

end CDCompact.OS5
