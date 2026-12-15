/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.ExternalTopology
import CDCompact.OS.S1.Defs
import CDCompact.OS.S0.NerveQuillen
import CDCompact.OS.S4.Core

/-!
# [OS02, Lemma 3.1(a)], homology form

`osLemma31aChain`: let `F` be a convex family of subgroups of a finite group and `H ∈ F` a
subgroup that is not an intersection of maximal members of `F`. Then the order complex
`Δ(F_{>H})` is acyclic (exact in every degree, including the augmentation).

Proof ([OS02]): `α(K) = ⋂ {M maximal in F | K ≤ M}` is monotone, `K ≤ α(K)`, idempotent, and maps
`F_{>H}` into itself (convexity). Quillen's retraction (`Nerve.qisoAt_of_retraction`) reduces to
the image `{K ∈ F_{>H} | α(K) = K}`, which has minimum `α(H) ≠ H` and is a cone.

The realization form (contractibility of `|N(F_{>H})|`) is not formalized; as for the
other OS §1 nodes, the chain-level form is what the downstream chain-level statements use.
-/

open CDCompact.Nerve CDCompact.Smith Finsupp

namespace CDCompact

variable {G : Type} [Group G]

/-- The intersection of the maximal members of `F` above `K`. -/
def maxHull (F : Set (Subgroup G)) (K : Subgroup G) : Subgroup G :=
  sInf {M | Maximal (· ∈ F) M ∧ K ≤ M}

lemma le_maxHull (F : Set (Subgroup G)) (K : Subgroup G) : K ≤ maxHull F K :=
  le_sInf fun _ h => h.2

lemma maxHull_mono (F : Set (Subgroup G)) {K K' : Subgroup G} (h : K ≤ K') :
    maxHull F K ≤ maxHull F K' :=
  sInf_le_sInf fun _ hM => ⟨hM.1, h.trans hM.2⟩

lemma maxHull_maxHull (F : Set (Subgroup G)) (K : Subgroup G) :
    maxHull F (maxHull F K) = maxHull F K := by
  unfold maxHull
  congr 1
  ext M
  exact ⟨fun h => ⟨h.1, (le_maxHull F K).trans h.2⟩, fun h => ⟨h.1, sInf_le h⟩⟩

lemma maxHull_mem [Finite G] (F : Set (Subgroup G))
    (hconv : ∀ H H' H'' : Subgroup G, H ∈ F → H'' ∈ F → H ≤ H' → H' ≤ H'' → H' ∈ F)
    {K : Subgroup G} (hK : K ∈ F) : maxHull F K ∈ F := by
  have : Finite (Subgroup G) := Subgroup.instFinite
  obtain ⟨M, hKM, hM⟩ := (Set.toFinite F).exists_le_maximal hK
  exact hconv K _ M hK hM.1 (le_maxHull F K) (sInf_le ⟨hM, hKM⟩)

/-- **[OS02, Lemma 3.1(a)], chain form.**

**[OS02, Lemma 3.1(a)]**, homology of order chains. -/
theorem osLemma31aChain :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)),
      (∀ H H' H'' : Subgroup G, H ∈ F → H'' ∈ F → H ≤ H' → H' ≤ H'' → H' ∈ F) →
      ∀ H ∈ F, (¬ ∃ 𝓜 : Set (Subgroup G), (∀ M ∈ 𝓜, Maximal (· ∈ F) M) ∧ H = sInf 𝓜) →
        ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m := by
  intro G _ _ F hconv H hH hnot m
  set S := famAbove F H
  set T : Set (Subgroup G) := {K | K ∈ S ∧ maxHull F K = K}
  have hTS : T ⊆ S := fun _ h => h.1
  have hHlt : H < maxHull F H := lt_of_le_of_ne (le_maxHull F H)
    fun h => hnot ⟨{M | Maximal (· ∈ F) M ∧ H ≤ M}, fun _ hM => hM.1, h⟩
  have hS : ∀ K ∈ S, maxHull F K ∈ S := fun K hK =>
    ⟨maxHull_mem F hconv hK.1, lt_of_lt_of_le hK.2 (le_maxHull F K)⟩
  have hq := qisoAt_of_retraction S T hTS (maxHull F)
    (fun _ _ _ _ h => maxHull_mono F h) (fun K hK => ⟨hS K hK, maxHull_maxHull F K⟩)
    (fun _ hK => hK.2) (Or.inr fun K _ => le_maxHull F K) m
  refine (exactAt_of_qisoAt_id hTS hq).mp
    (exactAt_cone (P := T) (a := maxHull F H) ⟨⟨maxHull_mem F hconv hH, hHlt⟩,
      maxHull_maxHull F H⟩ (fun K hK => ?_) m)
  rw [← hK.2]
  exact maxHull_mono F hK.1.2.le

/-- A member `K ∈ F` is **critical** (chain form) when `Δ(F_{>K})` is not acyclic. -/
def ChainCritical (F : Set (Subgroup G)) (K : Subgroup G) : Prop :=
  ¬ ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F K) n)) m

/-- **[OS02, Lemma 3.1(b)], chain form.**

**[OS02, Lemma 3.1(b)]**, homology of order chains. `𝓗 = {K ∈ F | K ∩ Ĥ ⊋ H}` is acyclic
(Quillen, `K ↦ K ∩ Ĥ`), and every `a ∈ F_{>H} ∖ 𝓗` is non-critical, with upper link `F_{>a}` in
`F_{>H}`; so `Δ(𝓗) ⊆ Δ(F_{>H})` is a homology isomorphism (Lemma 0.4). No detour through the
critical subfamily or Lemma 1.4 is needed. -/
theorem osLemma31bChain :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)),
      (∀ H H' H'' : Subgroup G, H ∈ F → H'' ∈ F → H ≤ H' → H' ≤ H'' → H' ∈ F) →
      ∀ H ∈ F, ∀ Ĥ ∈ F, H < Ĥ →
        (∀ K ∈ F, H < K → ChainCritical F K → H < K ⊓ Ĥ) →
        ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F H) n)) m := by
  intro G _ _ F hconv H hH Ĥ hĤ hHĤ hcrit m
  have : Finite (Subgroup G) := Subgroup.instFinite
  set S := famAbove F H
  set 𝓗 : Set (Subgroup G) := {K | K ∈ F ∧ H < K ⊓ Ĥ}
  have h𝓗S : 𝓗 ⊆ S := fun K hK => ⟨hK.1, lt_of_lt_of_le hK.2 inf_le_left⟩
  have hex : ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP 𝓗 n)) m :=
    exactAt_of_inf_mem 𝓗 (H₀ := Ĥ) ⟨hĤ, by rwa [inf_idem]⟩ fun K hK =>
      ⟨hconv H _ K hH hK.1 hK.2.le inf_le_left, by rw [inf_assoc, inf_idem]; exact hK.2⟩
  have hq := qisoAt_of_upper _ 𝓗 S h𝓗S (Set.toFinite _) rfl (fun a ha m => by
    obtain ⟨⟨haF, hHa⟩, ha𝓗⟩ := ha
    have hnc : ¬ ChainCritical F a := fun hc => ha𝓗 ⟨haF, hcrit a haF hHa hc⟩
    unfold ChainCritical at hnc
    push_neg at hnc
    have heq : {x | x ∈ S ∧ a < x} = famAbove F a := by
      ext x
      exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, hHa.trans h.2⟩, h.2⟩⟩
    rw [heq]
    exact hnc m) m
  exact (exactAt_of_qisoAt_id h𝓗S hq).mp (hex m)

end CDCompact
