/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Prop66Base
import CDCompact.OS.S5.Prop511Nat
import CDCompact.OS.S5.Prop514
import CDCompact.OS.S5.Cor57Acyclic
import CDCompact.OS.S3.Lemma31
import CDCompact.OS.S6.U3EvenRep.Defs
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# [OS02, Prop. 6.6], the core argument

`u3_core`: let `G` carry `U3EvenData`, `F` separating with `(G, F) ∈ 𝒰` (chain level), `M₅`
maximal in `F` and the only odd order maximal member up to conjugacy, (1♮) for `F` and
condition (2) for `M₅`. Then a contradiction:

* `Δ(F_{>1})/G` is connected with `H₁ = 0` by Prop. 5.11♮ (`OS5.osProp511NatChain`), with
  [OS02, Cor. 5.7] under `𝒰` (`OS5.osCor57AcyclicPerm`) and condition (2) converted by
  `nerveOrbitImageConnected_of_linked` (zigzag through a `C₃ ≤ M₅`, Sylow in `M₅`);
* with `F₀` = maximal members ∪ critical members, `Lk_{(F₀)_{>1}}(M₅)` is disconnected:
  a critical `1 ≠ H < M₅` has `p ∤ |H|` (else `H ⊇ P`, and `M₅` is the only maximal subgroup
  containing `P`, against Lemma 3.1(a)), and `H ⊄ M5C` (Lemma 3.1(b) with `Ĥ = M₅`); then
  `T5 ⊔ H = T5 ⊔ ⟨y⟩` for every `y ∈ H ∖ M5C`, which is constant along comparabilities and
  changes under conjugation by some `z ∈ M5C`. [OS02, Prop. 5.14] (`osProp514Perm`) concludes.
-/

open Subgroup (conjugateBy conjugateBy_eq_of_mem_normalizer conjugateBy_lt_conjugateBy)
open scoped MatrixGroups
open Finsupp CDCompact.Smith CDCompact.Nerve CDCompact.OS5

namespace CDCompact.RankOne

variable {G : Type} [Group G]

/-- A connected order complex is nonempty. -/
lemma nonempty_of_nerveConnectedIn {α : Type} [PartialOrder α] {S : Set α}
    (h : NerveConnectedIn S) : S.Nonempty := by
  obtain ⟨w, hw, hdw⟩ := h 0 (by norm_num) (single PUnit.unit 1)
    ((mem_supported ℤ _).mpr fun _ _ => Set.mem_univ _) rfl
  by_contra hS
  have hw0 : w = 0 := by
    ext σ
    by_contra hσ
    have := (mem_supported ℤ w).mp hw (Finsupp.mem_support_iff.mpr hσ)
    exact hS ⟨_, this 0⟩
  rw [hw0, map_zero] at hdw
  exact (Finsupp.single_ne_zero.mpr one_ne_zero) hdw.symm

variable [Finite G] {k : ℕ}

lemma U3EvenData.k_ne_zero (D : U3EvenData G k) : k ≠ 0 := by
  have := D.two_le; omega

lemma U3EvenData.card_M5_eq (D : U3EvenData G k) : Nat.card D.M5 = 3 * Nat.card D.M5C := by
  apply Nat.eq_of_mul_eq_mul_right (u3d_pos (2 ^ k))
  rw [D.card_M5, mul_assoc, D.card_M5C]

lemma U3EvenData.even_G (D : U3EvenData G k) : Even (Nat.card G) :=
  even_of_u3d D.card_G
    (((Nat.even_pow.mpr ⟨(Nat.even_pow' D.k_ne_zero).mpr even_two, by norm_num⟩).mul_right _).mul_right _)

lemma U3EvenData.odd_M5 (D : U3EvenData G k) : Odd (Nat.card D.M5) :=
  odd_of_u3d D.card_M5 (Odd.mul (by decide) (odd_sq_sub_add ((Nat.even_pow' D.k_ne_zero).mpr even_two)))

/-- A critical non-maximal member lies in two distinct maximal members ([OS02, Lemma 3.1(a)]). -/
lemma two_maximal_of_critical {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {K : Subgroup G}
    (hKF : K ∈ F) (hcrit : ChainCritical F K) (hn : ¬ Maximal (· ∈ F) K) :
    ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧ Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧ K ≤ M₁ ∧ K ≤ M₂ := by
  by_contra hno
  apply hcrit
  refine osLemma31aChain G F (fun H H' H'' _ hH'' _ h2 => hF.le_mem H'' hH'' H' h2) K hKF ?_
  rintro ⟨𝓜, h𝓜, rfl⟩
  by_cases hem : 𝓜 = ∅
  · rw [hem, sInf_empty] at hKF
    exact hF.top_notMem hKF
  obtain ⟨M, hM⟩ := Set.nonempty_iff_ne_empty.mpr hem
  by_cases hall : ∀ M' ∈ 𝓜, M' = M
  · have : sInf 𝓜 = M :=
      le_antisymm (sInf_le hM) (le_sInf fun M' h => (hall M' h).symm ▸ le_rfl)
    rw [this] at hn
    exact hn (h𝓜 M hM)
  · push Not at hall
    obtain ⟨M', hM', hne⟩ := hall
    exact hno ⟨M', M, h𝓜 M' hM', h𝓜 M hM, hne, sInf_le hM', sInf_le hM⟩

/-- **[OS02, Prop. 6.6], core**. -/
theorem u3_core (D : U3EvenData G k) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hU : OSChain.InUPerm G F) (hM5 : Maximal (· ∈ F) D.M5)
    (hodd : ∀ M, Maximal (· ∈ F) M → Odd (Nat.card M) → ∃ g : G, conjugateBy g D.M5 = M)
    (h1 : Hyp1Nat F) (hc2 : U3Cond2 D.M5 F) : False := by
  classical
  have hEven := D.even_G
  have hM5odd := D.odd_M5
  have hprime : ∀ ℓ : ℕ, ℓ.Prime → ℓ ∣ Nat.card G → ∀ hQ : IsConjClosed (famDiv F ℓ),
      NerveOrbitConnH1 (famDiv F ℓ) hQ := by
    intro ℓ hℓ hdvd hQ m _
    have := osCor57AcyclicPerm G F hF hU ℓ 1 hℓ (by rwa [pow_one])
    rw [pow_one] at this
    exact this hQ m
  have hP : IsConjClosed (famAbove F ⊥) := fun H hH g =>
    ⟨hF.conj_mem H hH.1 g,
      bot_lt_iff_ne_bot.mpr (Subgroup.conjugateBy_ne_bot (g := g) hH.2.ne')⟩
  -- condition (2)
  obtain ⟨⟨c, hcM5, hc3, Mc, hMc, hMce, hcMc⟩, hcov⟩ := hc2
  have hc1 : (orderOf c).Prime := hc3 ▸ Nat.prime_three
  have hcond2 : ∀ i : Fin 1, NerveOrbitImageConnected (famAbove F ⊥) hP
      (famAbove {H : Subgroup G | H ≤ D.M5 ∧
        ((∃ M' : Subgroup G, Maximal (· ∈ F) M' ∧ Even (Nat.card M') ∧ H ≤ M') ∨
          ∃ j < i, ∃ g : G, H ≤ D.M5.map (MulAut.conj g).toMonoidHom)} ⊥) := by
    intro i
    set Q := famAbove {H : Subgroup G | H ≤ D.M5 ∧
        ((∃ M' : Subgroup G, Maximal (· ∈ F) M' ∧ Even (Nat.card M') ∧ H ≤ M') ∨
          ∃ j < i, ∃ g : G, H ≤ D.M5.map (MulAut.conj g).toMonoidHom)} ⊥ with hQdef
    have memQ : ∀ v : Subgroup G, v ≤ D.M5 → ∀ M, Maximal (· ∈ F) M → Even (Nat.card M) →
        v ≤ M → ⊥ < v → v ∈ (famAbove F ⊥) ∧ v ∈ Q := fun v hv M hM hMe hvM hb =>
      ⟨⟨hF.le_mem M hM.1 v hvM, hb⟩, ⟨hv, Or.inl ⟨M, hM, hMe, hvM⟩⟩, hb⟩
    have hv₀ := memQ _ (Subgroup.zpowers_le.mpr hcM5) Mc hMc hMce
      (Subgroup.zpowers_le.mpr hcMc) (bot_lt_iff_ne_bot.mpr
          (Subgroup.zpowers_ne_bot_of_prime_orderOf hc1))
    -- members of order divisible by `3` reach `⟨c⟩`
    have key : ∀ K : Subgroup G, K ≤ D.M5 → ∀ M, Maximal (· ∈ F) M → Even (Nat.card M) →
        K ≤ M → ⊥ < K → 3 ∣ Nat.card K →
        Relation.ReflTransGen (LinkStep (famAbove F ⊥) Q) K (Subgroup.zpowers c) := by
      intro K hK M hM hMe hKM hKb h3
      obtain ⟨c', hc'K,
          hc'3⟩ := Subgroup.exists_mem_orderOf_eq_of_prime_dvd_card K Nat.prime_three h3
      have hc'1 : (orderOf c').Prime := hc'3 ▸ Nat.prime_three
      have hC'K : Subgroup.zpowers c' ≤ K := Subgroup.zpowers_le.mpr hc'K
      have hC' := memQ _ (hC'K.trans hK) M hM hMe (hC'K.trans hKM)
        (bot_lt_iff_ne_bot.mpr (Subgroup.zpowers_ne_bot_of_prime_orderOf hc'1))
      obtain ⟨g, hg⟩ := D.rep.M5_three c' (hK hc'K) c hcM5 hc'3 hc3
      exact Relation.ReflTransGen.head
        ⟨memQ K hK M hM hMe hKM hKb, hC', Or.inr (Or.inl hC'K)⟩
        (Relation.ReflTransGen.single ⟨hC', hv₀, Or.inr (Or.inr ⟨g, hg.symm⟩)⟩)
    refine nerveOrbitImageConnected_of_linked _ hP Q hv₀.1 hv₀.2 ?_
    rintro v ⟨hvF, hvb⟩ ⟨⟨hvM5, hor⟩, -⟩
    obtain ⟨M, hM, hMe, hvM⟩ : ∃ M : Subgroup G, Maximal (· ∈ F) M ∧
        Even (Nat.card M) ∧ v ≤ M := by
      rcases hor with h | ⟨j, hj, -⟩
      · exact h
      · exact absurd (show (j : ℕ) < i from hj) (by have := i.isLt; omega)
    by_cases h3 : 3 ∣ Nat.card v
    · exact key v hvM5 M hM hMe hvM hvb h3
    · obtain ⟨K, hvK, hKM5, h3K, M', hM', hM'e, hKM'⟩ :=
        hcov v hvM5 hvb.ne' h3 ⟨M, hM, hMe, hvM⟩
      have hKb : ⊥ < K := lt_of_lt_of_le hvb hvK
      exact Relation.ReflTransGen.head
        ⟨memQ v hvM5 M hM hMe hvM hvb, memQ K hKM5 M' hM' hM'e hKM' hKb, Or.inl hvK⟩
        (key K hKM5 M' hM' hM'e hKM' hKb h3K)
  have hconn : NerveOrbitConnH1 (famAbove F ⊥) hP :=
    osProp511NatChain G F hEven hF hprime h1 1 (fun _ => D.M5) (fun _ => ⟨hM5, hM5odd⟩)
      (fun i j _ _ => Subsingleton.elim i j)
      (fun M hM ho => by obtain ⟨g, hg⟩ := hodd M hM ho; exact ⟨0, g, hg⟩) hP hcond2
  -- the family `F₀` and [OS02, Prop. 5.14]
  set F₀ : Set (Subgroup G) := {H | Maximal (· ∈ F) H ∨ H ∈ OSChain.Fc F} with hF₀
  have hF₀conj : IsConjClosed F₀ := by
    rintro H (hmax | ⟨hHF, hcrit⟩) g
    · exact Or.inl (maximal_cj hF hmax g)
    · exact Or.inr ⟨hF.conj_mem H hHF g, (OSChain.chainCritical_conj hF H g).mpr hcrit⟩
  have hF₀F : F₀ ⊆ F := by
    rintro H (hmax | ⟨hHF, -⟩)
    · exact hmax.1
    · exact hHF
  have hFc : OSChain.Fc F ⊆ F₀ := fun K hK => Or.inr hK
  have hnonmax : ∀ H ∈ F₀, ¬ Maximal (· ∈ F) H →
      ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧ Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧ H ≤ M₁ ∧ H ≤ M₂ := by
    rintro H (hmax | ⟨hHF, hcrit⟩) hn
    · exact absurd hmax hn
    · exact two_maximal_of_critical hF hHF hcrit hn
  -- the link of `M₅`
  obtain ⟨p, P, T5, -, -, -, hPuniq, hPin, hreg, -, hT5p, hnn⟩ := D.rep.zsig
  have hne_top : ∀ K ∈ F, K ≠ ⊤ := fun K hK h => hF.top_notMem (h ▸ hK)
  set L : Set (Subgroup G) := {H | H ∈ F₀ ∧ ⊥ < H ∧ H < D.M5}
  have hLnm : ∀ H ∈ L, ¬ Maximal (· ∈ F) H := fun H hH hmax =>
    hH.2.2.ne (Maximal.eq_of_le hmax hM5.1 hH.2.2.le)
  have hLcrit : ∀ H ∈ L, H ∈ F ∧ ChainCritical F H := by
    intro H hH
    rcases hH.1 with hmax | hc
    · exact absurd hmax (hLnm H hH)
    · exact hc
  have hLp : ∀ H ∈ L, ¬ p ∣ Nat.card H := by
    intro H hH hpd
    have hPH := hPin H hH.2.2.le hpd
    obtain ⟨M₁, M₂, h1', h2', hne, hle1, hle2⟩ :=
      two_maximal_of_critical hF (hLcrit H hH).1 (hLcrit H hH).2 (hLnm H hH)
    have e1 := Maximal.eq_of_le h1' hM5.1 (hPuniq M₁ (hne_top M₁ h1'.1) (hPH.trans hle1))
    have e2 := Maximal.eq_of_le h2' hM5.1 (hPuniq M₂ (hne_top M₂ h2'.1) (hPH.trans hle2))
    exact hne (e1.trans e2.symm)
  have hLC : ∀ H ∈ L, ¬ H ≤ D.M5C := by
    intro H hH hle
    apply (hLcrit H hH).2
    exact osLemma31bChain G F (fun H H' H'' _ hH'' _ h2 => hF.le_mem H'' hH'' H' h2) H
      (hLcrit H hH).1 D.M5 hM5.1 hH.2.2 (fun K hKF hHK _ =>
        hreg H hle hH.2.1.ne' (hLp H hH) K (hne_top K hKF) hHK)
  have hspan : ∀ H ∈ L, ∀ y ∈ H, y ∉ D.M5C → T5 ⊔ H = T5 ⊔ Subgroup.zpowers y := by
    intro H hH y hyH hyC
    have hHM5 := hH.2.2.le
    refine le_antisymm (sup_le le_sup_left fun x hx => ?_)
      (sup_le le_sup_left ((Subgroup.zpowers_le.mpr hyH).trans le_sup_right))
    obtain ⟨w, hwC, i, rfl⟩ := D.rep.M5_gen y (hHM5 hyH) hyC x (hHM5 hx)
    have hwH : w ∈ H := (Subgroup.mul_mem_cancel_right H (pow_mem hyH i)).mp hx
    have hwT : w ∈ T5 := hT5p w hwC fun hp =>
      hLp H hH (hp.trans (Subgroup.orderOf_dvd_natCard H hwH))
    exact mul_mem (Subgroup.mem_sup_left hwT)
      (Subgroup.mem_sup_right (pow_mem (Subgroup.mem_zpowers y) i))
  have hlink : ¬ NerveConnectedIn {H : Subgroup G | H ∈ F₀ ∧ ⊥ < H ∧ H < D.M5} := by
    intro hc
    obtain ⟨H₀, hH₀⟩ := nonempty_of_nerveConnectedIn hc
    obtain ⟨y, hyH, hyC⟩ := SetLike.not_le_iff_exists.mp (hLC H₀ hH₀)
    obtain ⟨z, hzC, hz⟩ := hnn y (hH₀.2.2.le hyH) hyC
    have hzM5 : z ∈ D.M5 := D.M5C_le hzC
    have hcjM5 : conjugateBy z D.M5 = D.M5 := conjugateBy_eq_of_mem_normalizer (Subgroup.le_normalizer hzM5)
    have hb : conjugateBy z H₀ ∈ L := ⟨hF₀conj H₀ hH₀.1 z,
      bot_lt_iff_ne_bot.mpr (Subgroup.conjugateBy_ne_bot (g := z) hH₀.2.1.ne'),
      hcjM5 ▸ conjugateBy_lt_conjugateBy hH₀.2.2⟩
    refine not_nerveConnectedIn_of_split L (fun X => T5 ⊔ X = T5 ⊔ H₀) ?_ hH₀ hb rfl ?_ hc
    · intro a ha b hb' hab
      obtain ⟨y', hy'a, hy'C⟩ := SetLike.not_le_iff_exists.mp (hLC a ha)
      rw [hspan a ha y' hy'a hy'C, hspan b hb' y' (hab.le hy'a) hy'C]
    · intro h
      have hmem : z * y * z⁻¹ ∈ T5 ⊔ conjugateBy z H₀ :=
        Subgroup.mem_sup_right ⟨y, hyH, by simp [MulAut.conj_apply]⟩
      rw [h, hspan H₀ hH₀ y hyH hyC] at hmem
      exact hz hmem
  exact osProp514Perm G F F₀ hF hF₀conj hFc hF₀F hnonmax hP hconn ⟨D.M5, hM5, hlink⟩ hU

end CDCompact.RankOne
