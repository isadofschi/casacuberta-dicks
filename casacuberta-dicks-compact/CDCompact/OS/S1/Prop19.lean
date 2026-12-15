/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Chain.Nerve
import CDCompact.OS.S1.Lemma16

/-!
# [OS02, Prop. 1.9] (a ⇒ d) and [OS02, Cor. 1.10] (⇒) for chain-level complexes, any dimension

If `C` is an augmented H-universal `(G, F)`-complex of dimension `≤ p + 1` and `1 ∈ F`, then
every `Δ(F_{≥𝓗})` is homologically `p`-dimensional (`permNerveHomDimLE_famGe`). The proof is
the one of `nerveHomDimLE_famGe` (`p = 1`, CW):
* Prop. 1.3 (`permProp13_qiso`) identifies the order chains of `F_{≥𝓗}` with the cells of
  `C^𝓗` up to homology;
* Lemma 1.6 in dimension `p + 1` (`homDimLE_of_exact`) shows that those cells are homologically
  `p`-dimensional.

`osCor110Perm_forward`: the forward half of Cor. 1.10 for the chain-level class `InUPerm`.
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Nerve

namespace CDCompact.Smith.PermComplex

variable {G : Type} [Group G] {C : PermComplex.{0} G ℤ}

/-- **[OS02, Prop. 1.9] (a ⇒ d), chain level, any dimension.** -/
theorem permNerveHomDimLE_famGe (hA : C.IsAug) {F : Set (Subgroup G)}
    (hbot : (⊥ : Subgroup G) ∈ F) (hU : C.HUniv F) {p : ℕ} (hdim : C.DimLE (p + 1))
    (𝓗 : Set (Subgroup G)) : NerveHomDimLE (famGe F 𝓗) p := by
  rcases (famGe F 𝓗).eq_empty_or_nonempty with he | hne
  · have : IsEmpty (famGe F 𝓗) := by rw [he]; infer_instance
    exact nerveHomDimLE_of_isEmpty _ p
  have hC : C.Exact := fixExact_bot_iff.mp (hU.2 ⊥ hbot)
  have hD := homDimLE_of_exact hC hdim (gCov (famCov C F 𝓗))
  refine ⟨fun k hk => (permProp13_exact_iff hA hU 𝓗 hne (k + 1)).mpr (hD.1 k hk), ?_⟩
  obtain ⟨ψ, hψ, hchain, hq⟩ := permProp13_qiso hA hU 𝓗 hne
  have e := homEquivOfQIsoAt (P := fun _ => ⊤)
    (PB := fun n => supported ℤ ℤ (gCov (famCov C F 𝓗) n)) ψ (hq (p + 1))
    (fun x _ => hψ _ x) (fun v _ => hψ _ v) (fun x _ => hchain _ x) (fun v _ => hchain _ v)
  have := hD.2
  exact Module.Free.of_equiv e.symm

end CDCompact.Smith.PermComplex

namespace CDCompact.OSChain

open Smith.PermComplex

variable {G : Type} [Group G]

/-- **[OS02, Cor. 1.10], forward half, for the chain-level class `𝒰`.** -/
theorem osCor110Perm_forward {F : Set (Subgroup G)} (hbot : (⊥ : Subgroup G) ∈ F)
    (hU : InUPerm G F) :
    (∀ H ∈ F, NerveHomDimLE (famAbove F H) 1) ∧ ∀ 𝓗, NerveHomDimLE (famGe F 𝓗) 1 := by
  obtain ⟨C, hA, -, -, hdim, hUC⟩ := hU
  have h𝓗 : ∀ 𝓗, NerveHomDimLE (famGe F 𝓗) 1 :=
    fun 𝓗 => permNerveHomDimLE_famGe hA hbot hUC hdim 𝓗
  refine ⟨fun H _ => ?_, h𝓗⟩
  rw [famAbove_eq_famGe]
  exact h𝓗 _

end CDCompact.OSChain
