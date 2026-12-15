/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S5.Lemma510

/-!
# [OS02, Props. 5.13 and 5.14], chain level

* `osProp513Chain`: the chain form of [OS02, Prop. 5.13], from the abstract tree
  argument `OS513.main` (as `osProp513`), with chain-level translations of the hypotheses:
  connectivity (`Nerve.reflTransGen_of_exactAt_one`), `H₁ = 0` ⇒ integral cocycles are
  coboundaries (`Nerve.cobHyp_of_exactAt`), and back (`Nerve.exactAt_of_reflTransGen`).
* `osProp514Perm`: if `(G, F) ∈ 𝒰`, (a) and Lemma 5.10 make `Δ(F_{>1})`
  acyclic, Lemma 1.4 (`qisoAt_famGe`) makes `Δ((F₀)_{>1})` acyclic, maximal members are
  self-normalizing (Lemma 1.1), and Prop. 5.13 for `(F₀)_{>1}` makes every link connected,
  contradicting (b).
-/

open Subgroup (conjugateBy conjugateBy_lt_conjugateBy_iff)
open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Nerve

namespace CDCompact

open Relation OS513 OS5 OS5.L510 Finsupp Smith Nerve

/-- **[OS02, Prop. 5.13]**, chain level. Let `F` be a nonempty family
with `G ∉ F` such that (a) maximal members are self-normalizing; (b) each nonmaximal member lies
in at least two maximal members; (c) `Δ(F)` is connected with `H₁ = 0`. Then `Δ(F_{<M})` is
connected (in particular nonempty) for each maximal `M ∈ F`.

**[OS02, Prop. 5.13], chain level**: from `OS513.main`, with the chain-level translations
`reflTransGen_of_exactAt_one`, `cobHyp_of_exactAt` and `exactAt_of_reflTransGen`. -/
theorem osProp513Chain :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)),
      F.Nonempty → IsConjClosed F → (⊤ : Subgroup G) ∉ F →
      (∀ M, Maximal (· ∈ F) M → Subgroup.normalizer (M : Set G) = M) →
      (∀ H ∈ F, ¬ Maximal (· ∈ F) H →
        ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧ Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧ H ≤ M₁ ∧ H ≤ M₂) →
      NerveConnH1In F →
      ∀ M, Maximal (· ∈ F) M → NerveConnectedIn {K : Subgroup G | K ∈ F ∧ K < M} := by
  intro G _ _ F hFne hconj htop ha hb hconn M hM
  letI : MulAction G F := conjAction F hconj
  have hsmul : ∀ (g : G) (H : F), (g • H).1 = H.1.map (MulAut.conj g).toMonoidHom :=
    fun _ _ => rfl
  have hconn' : ∀ m ≤ 2, ExactAt (C := fun n => oS ↥F n →₀ ℤ) (od ↥F) (fun _ => ⊤) m :=
    fun m hm => (exactAt_inP_iff_subtype F m).mp (hconn m hm)
  have hzz := reflTransGen_of_exactAt_one (hconn' 1 (by norm_num))
  have hcob := cobHyp_of_exactAt (hconn' 1 (by norm_num)) (hconn' 2 le_rfl)
  have hne : Nonempty F := hFne.to_subtype
  haveI : Finite F := Finite.of_injective (fun H : F => ((H.1 : Set G))) (fun a b h =>
    Subtype.ext (SetLike.coe_injective h))
  have hmono : ∀ (k : G) (a b : F), a ≤ b → k • a ≤ k • b := by
    intro k a b hab
    change (k • a).1 ≤ (k • b).1
    rw [hsmul, hsmul]
    exact Subgroup.map_mono hab
  have hb' : ∀ x : F, ¬ IsMax x → ∃ m₁ m₂ : F, IsMax m₁ ∧ IsMax m₂ ∧ m₁ ≠ m₂ ∧ x ≤ m₁ ∧ x ≤ m₂ := by
    intro x hx
    rw [isMax_iff] at hx
    obtain ⟨M₁, M₂, h₁, h₂, hne, hx₁, hx₂⟩ := hb x.1 x.2 hx
    refine ⟨⟨M₁, h₁.1⟩, ⟨M₂, h₂.1⟩, (isMax_iff _).2 h₁, (isMax_iff _).2 h₂,
      fun h => hne (congrArg Subtype.val h), hx₁, hx₂⟩
  have ha1 : ∀ m m' : F, IsMax m → IsMax m' → m ≠ m' → ∃ k : G, k • m' = m' ∧ k • m ≠ m := by
    intro m m' hm hm' hne
    by_contra hcon
    push_neg at hcon
    have hle : m'.1 ≤ m.1 := by
      intro g hg
      have h1 : g • m' = m' := Subtype.ext (by
        rw [hsmul, ← Subgroup.mem_normalizer_iff_conjugateBy_eq]
        exact Subgroup.le_normalizer hg)
      have h2 := hcon g h1
      have h3 : g ∈ Subgroup.normalizer (m.1 : Set G) := by
        rw [Subgroup.mem_normalizer_iff_conjugateBy_eq, Subgroup.conjugateBy, ← hsmul, h2]
      rwa [ha m.1 ((isMax_iff m).1 hm)] at h3
    exact hne (le_antisymm (hm' hle) hle)
  have ha2 : ∀ m : F, IsMax m → ∃ k : G, k • m ≠ m := by
    intro m hm
    by_contra hcon
    push_neg at hcon
    have htop' : Subgroup.normalizer (m.1 : Set G) = ⊤ := by
      rw [eq_top_iff]
      intro g _
      rw [Subgroup.mem_normalizer_iff_conjugateBy_eq, Subgroup.conjugateBy, ← hsmul, hcon g]
    rw [ha m.1 ((isMax_iff m).1 hm)] at htop'
    exact htop (htop' ▸ m.2)
  obtain ⟨⟨x, hx⟩, hZ⟩ := main G hmono hne hzz hcob hb' ha1 ha2 ⟨M, hM.1⟩ ((isMax_iff _).2 hM)
  let S := {K : Subgroup G | K ∈ F ∧ K < M}
  intro m hm
  refine (exactAt_inP_iff_subtype S m).mpr (exactAt_of_reflTransGen ⟨⟨x.1, x.2, hx⟩⟩ ?_ m hm)
  rintro ⟨y₁, hy₁F, hy₁⟩ ⟨y₂, hy₂F, hy₂⟩
  exact Z_lift (m := (⟨M, hM.1⟩ : F)) (β := S) (SymmGen (· ≤ ·))
    (fun a ha => ⟨a.1, a.2, ha⟩) (fun _ _ _ _ h => h)
    (hZ ⟨y₁, hy₁F⟩ ⟨y₂, hy₂F⟩ hy₁ hy₂) hy₁ hy₂

/-- **[OS02, Prop. 5.14]**, chain level. Let `F` be separating and
`F_c ⊆ F₀ ⊆ F` a subfamily in which each nonmaximal member lies in two or more maximal members.
If (a) `Δ(F_{>1})/G` is connected with `H₁ = 0`, and (b) for some maximal `M ∈ F` the link
`Lk_{(F₀)_{>1}}(M) = Δ({H ∈ F₀ | 1 ≠ H ⊊ M})` is not connected, then `(G, F) ∉ 𝒰`.

"Maximal" is maximal in `F` (the maximal members of `F` and `F₀` agree, as `F_c ⊆ F₀`).
"Not connected" includes empty, as for `ConnectedSpace`.

**[OS02, Prop. 5.14]**, chain level. -/
theorem osProp514Perm :
    ∀ (G : Type) [Group G] [Finite G] (F F₀ : Set (Subgroup G)), IsSeparatingFamily F →
      IsConjClosed F₀ → OSChain.Fc F ⊆ F₀ → F₀ ⊆ F →
      (∀ H ∈ F₀, ¬ Maximal (· ∈ F) H →
        ∃ M₁ M₂, Maximal (· ∈ F) M₁ ∧ Maximal (· ∈ F) M₂ ∧ M₁ ≠ M₂ ∧ H ≤ M₁ ∧ H ≤ M₂) →
      ∀ hP : IsConjClosed (famAbove F ⊥), NerveOrbitConnH1 (famAbove F ⊥) hP →
      (∃ M, Maximal (· ∈ F) M ∧ ¬ NerveConnectedIn {H : Subgroup G | H ∈ F₀ ∧ ⊥ < H ∧ H < M}) →
      ¬ OSChain.InUPerm G F := by
  intro G _ _ F F₀ hF hF₀ hc hsub htwo hP ha ⟨M, hM, hlink⟩ hU
  have hb := (osLemma510Perm G F hF hU hP).1.mp ha
  -- Lemma 1.4: `Δ((F₀)_{>1})` is acyclic
  have hup : ∀ H ∈ F, H ∉ F₀ →
      ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m := by
    intro H hH hH0
    by_contra hcr
    exact hH0 (hc ⟨hH, hcr⟩)
  have e₀ : famGe F₀ (famAbove F ⊥) = famAbove F₀ ⊥ := by
    ext K
    exact ⟨fun ⟨hK, _, ⟨_, hbH⟩, hHK⟩ => ⟨hK, lt_of_lt_of_le hbH hHK⟩,
      fun ⟨hK, hbK⟩ => ⟨hK, K, ⟨hsub hK, hbK⟩, le_rfl⟩⟩
  have hb₀ : NerveAcyclicIn (famAbove F₀ ⊥) := by
    intro m
    have hq := qisoAt_famGe hsub hup (famAbove F ⊥) m
    rw [e₀, famGe_famAbove_bot] at hq
    have hm : famAbove F₀ ⊥ ⊆ famAbove F ⊥ := fun K hK => ⟨hsub hK.1, hK.2⟩
    refine (exactAt_iff_of_qisoAt hq (fun x hx => supported_mono (inP_mono hm _) hx)
      (fun x hx => supported_mono (inP_mono hm _) hx) (fun _ _ => rfl) (fun _ _ => rfl)).mpr (hb m)
  set F' := famAbove F₀ ⊥ with hF'
  have hne : F'.Nonempty := nonempty_of_exactAt_zero (hb₀ 0)
  have hmaxF : ∀ K, Maximal (· ∈ F) K → K ∈ F₀ :=
    fun K hK => hc ⟨hK.1, OSChain.chainCritical_of_isMaxIn
      ⟨hK.1, fun L hL hle => le_antisymm (hK.2 hL hle) hle⟩⟩
  -- maximal members of `F'` are maximal in `F`
  have hmax' : ∀ K, Maximal (· ∈ F') K → Maximal (· ∈ F) K := by
    intro K hK
    by_contra hnm
    obtain ⟨M₁, M₂, h₁, h₂, hne12, hle₁, hle₂⟩ := htwo K hK.1.1 hnm
    have hM₁ : M₁ ∈ F' := ⟨hmaxF M₁ h₁, lt_of_lt_of_le hK.1.2 hle₁⟩
    have hM₂ : M₂ ∈ F' := ⟨hmaxF M₂ h₂, lt_of_lt_of_le hK.1.2 hle₂⟩
    exact hne12 ((le_antisymm (hK.2 hM₁ hle₁) hle₁).trans (le_antisymm (hK.2 hM₂ hle₂) hle₂).symm)
  have hmaxF' : ∀ K, Maximal (· ∈ F) K → ⊥ < K → Maximal (· ∈ F') K :=
    fun K hK hbK => ⟨⟨hmaxF K hK, hbK⟩, fun L hL hle => hK.2 (hsub hL.1) hle⟩
  have hMb : ⊥ < M := by
    obtain ⟨K, hK₀, hbK⟩ := hne
    refine bot_lt_iff_ne_bot.mpr fun hM0 => ?_
    subst hM0
    exact hbK.ne' (le_antisymm (hM.2 (hsub hK₀) bot_le) bot_le)
  have hconj' : IsConjClosed F' := by
    intro H hH g
    refine ⟨hF₀ H hH.1 g, ?_⟩
    have := (conjugateBy_lt_conjugateBy_iff (g := g)).mpr hH.2
    rwa [show conjugateBy g (⊥ : Subgroup G) = ⊥ from Subgroup.map_bot _] at this
  have h513 := osProp513Chain G F' hne hconj' (fun h => hF.top_notMem (hsub h.1))
    (fun K hK => normalizer_eq_of_maximal hF (hmax' K hK).1
      (fun L hL hle => le_antisymm ((hmax' K hK).2 hL hle) hle))
    (fun H hH hnm => by
      have hnF : ¬ Maximal (· ∈ F) H := fun h => hnm ⟨hH, fun L hL hle => h.2 (hsub hL.1) hle⟩
      obtain ⟨M₁, M₂, h₁, h₂, hne12, hle₁, hle₂⟩ := htwo H hH.1 hnF
      exact ⟨M₁, M₂, hmaxF' M₁ h₁ (lt_of_lt_of_le hH.2 hle₁),
        hmaxF' M₂ h₂ (lt_of_lt_of_le hH.2 hle₂), hne12, hle₁, hle₂⟩)
    (fun m _ => hb₀ m) M (hmaxF' M hM hMb)
  have hS : {K : Subgroup G | K ∈ F' ∧ K < M} = {H : Subgroup G | H ∈ F₀ ∧ ⊥ < H ∧ H < M} := by
    ext K; simp only [hF', famAbove, Set.mem_ofPred_eq, and_assoc]
  rw [hS] at h513
  exact hlink h513

end CDCompact
