/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Lemma32
import CDCompact.Shared.Algebra.ChainComplex.IsolatedNerve
import CDCompact.OS.S3.Lemma31
import CDCompact.OS.S1.Lemma14
import CDCompact.Shared.GroupTheory.Subgroup.ConjAction

/-!
# [OS02, Lemma 3.2], existence, chain level

`osLemma32Perm`: let `F` be separating, and call `K ∈ F` critical when `Δ(F_{>K})` is not acyclic
(`ChainCritical`). Suppose that for every nontrivial nonmaximal critical `H`:
* `N(H) ∈ F`;
* `K ∩ N(H) ⊋ H` for every nonmaximal critical `K ⊋ H`.

Then, given [OS02, Prop. 1.7], there is a finite combinatorial `G`-`2`-complex whose chain complex
is H-universal for `F`. `inU_osLemma32` is the topological form, via `combRealization`.

Proof, as in [OS02]: apply `osProp18D1Two` to the critical subfamily `Fc`. The hypotheses are:
* maximal members are critical (`chainCritical_of_isMaxIn`);
* criticality is conjugation-invariant (`chainCritical_conj`);
* non-critical members have acyclic nerves (by definition);
* for nontrivial nonmaximal critical `H`, `Δ((Fc)_{>H})` is homologically `0`-dimensional
  (`nerveHomDimLE_critAbove`). Its comparable pairs lie in `𝓗 = {K critical | K ∩ N(H) ⊋ H}`,
  which is acyclic (Quillen with `K ↦ K ∩ N(H)`, then Lemma 0.4 to drop non-critical members,
  `exactAt_critInf`). The remaining points are isolated maximal members
  (`nerveHomDimLE_zero_of_isolated`).
-/

open Subgroup (conjugateByOrderIso)
open Set Finsupp CDCompact.Smith CDCompact.Nerve

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

/-- The critical members. -/
def Fc (F : Set (Subgroup G)) : Set (Subgroup G) := {K | K ∈ F ∧ ChainCritical F K}

omit [Finite G] in
lemma chainCritical_of_isMaxIn {F : Set (Subgroup G)} {M : Subgroup G} (hM : IsMaxIn F M) :
    ChainCritical F M := fun h => by
  obtain ⟨K, hKF, hMK⟩ := nonempty_of_exactAt_zero (h 0)
  exact hMK.ne (hM.2 K hKF hMK.le).symm

lemma famAbove_conj {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (H : Subgroup G) (g : G) :
    famAbove F (conjugateByOrderIso g H) = conjugateByOrderIso g '' famAbove F H := by
  ext K
  constructor
  · rintro ⟨hKF, hlt⟩
    refine ⟨(conjugateByOrderIso g).symm K,
      ⟨hF.conj_mem K hKF g⁻¹, (conjugateByOrderIso g).lt_symm_apply.mpr hlt⟩,
      (conjugateByOrderIso g).apply_symm_apply K⟩
  · rintro ⟨K', ⟨hK'F, hlt⟩, rfl⟩
    exact ⟨hF.conj_mem K' hK'F g, (conjugateByOrderIso g).lt_iff_lt.mpr hlt⟩

/-- **Criticality is conjugation-invariant.** -/
lemma chainCritical_conj {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (H : Subgroup G)
    (g : G) : ChainCritical F (H.map (MulAut.conj g).toMonoidHom) ↔ ChainCritical F H := by
  unfold ChainCritical
  refine not_congr (forall_congr' fun m => ?_)
  have := exactAt_inP_orderIso_iff (conjugateByOrderIso g) (famAbove F H) m
  rw [← famAbove_conj hF] at this
  exact this.symm

/-- **`𝓗 = {K critical | K ∩ N ⊋ H}` is acyclic** for `N ∈ F` with `H < N`. -/
theorem exactAt_critInf {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {H N : Subgroup G}
    (hNF : N ∈ F) (hHN : H < N) (m : ℕ) :
    ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP {K | K ∈ Fc F ∧ H < K ⊓ N} n)) m := by
  have : Finite (Subgroup G) := Subgroup.instFinite
  set 𝓗 : Set (Subgroup G) := {K | K ∈ F ∧ H < K ⊓ N}
  set 𝓗c : Set (Subgroup G) := {K | K ∈ Fc F ∧ H < K ⊓ N}
  have hsub : 𝓗c ⊆ 𝓗 := fun K hK => ⟨hK.1.1, hK.2⟩
  have hex : ∀ m, ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP 𝓗 n)) m :=
    exactAt_of_inf_mem 𝓗 (H₀ := N) ⟨hNF, by rwa [inf_idem]⟩ fun K hK =>
      ⟨hF.le_mem K hK.1 _ inf_le_left, by rw [inf_assoc, inf_idem]; exact hK.2⟩
  have hq := qisoAt_of_upper _ 𝓗c 𝓗 hsub (Set.toFinite _) rfl (fun a ha m => by
    obtain ⟨⟨haF, hHa⟩, hac⟩ := ha
    have hnc : ¬ ChainCritical F a := fun hc => hac ⟨⟨haF, hc⟩, hHa⟩
    unfold ChainCritical at hnc
    push_neg at hnc
    have heq : {x | x ∈ 𝓗 ∧ a < x} = famAbove F a := by
      ext x
      exact ⟨fun h => ⟨h.1.1, h.2⟩, fun h => ⟨⟨h.1, lt_of_lt_of_le hHa
        (inf_le_inf_right _ h.2.le)⟩, h.2⟩⟩
    rw [heq]
    exact hnc m) m
  exact (exactAt_of_qisoAt_id hsub hq).mpr (hex m)

/-- The hypothesis of [OS02, Lemma 3.2] at `H`. -/
def OS32Cond (F : Set (Subgroup G)) (H : Subgroup G) : Prop :=
  Subgroup.normalizer (H : Set G) ∈ F ∧
    ∀ K ∈ F, H < K → ChainCritical F K → ¬ IsMaxIn F K → H < K ⊓ Subgroup.normalizer (H : Set G)

/-- **`Δ((Fc)_{>H})` is homologically `0`-dimensional** under the hypothesis of [OS02, Lemma 3.2]. -/
theorem nerveHomDimLE_critAbove {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    {H : Subgroup G} (hcond : OS32Cond F H) : NerveHomDimLE (famAbove (Fc F) H) 0 := by
  set P := famAbove (Fc F) H
  by_cases hc2 : ∃ K ∈ F, H < K ∧ ChainCritical F K ∧ ¬ IsMaxIn F K
  · obtain ⟨K₀, hK₀F, hHK₀, hK₀c, hK₀m⟩ := hc2
    set N := Subgroup.normalizer (H : Set G)
    have hHN : H < N := lt_of_lt_of_le (hcond.2 K₀ hK₀F hHK₀ hK₀c hK₀m) inf_le_right
    let A : Set P := {x | H < x.1 ⊓ N}
    have hnmax : ∀ x y : P, x < y → ¬ IsMaxIn F x.1 := fun x y hxy hx =>
      (show (x : Subgroup G) < y from hxy).ne (hx.2 y y.2.1.1 (le_of_lt hxy)).symm
    refine nerveHomDimLE_zero_of_isolated A (fun x y hxy => ?_) fun m _ => ?_
    · have hx : x ∈ A := hcond.2 x x.2.1.1 x.2.2 x.2.1.2 (hnmax x y hxy)
      exact ⟨hx, show H < (y : Subgroup G) ⊓ N from lt_of_lt_of_le hx
        (inf_le_inf_right _ (le_of_lt (show (x : Subgroup G) < y from hxy)))⟩
    · rw [exactAt_inP_image_iff (OrderEmbedding.subtype (· ∈ P)) A m]
      have himg : (OrderEmbedding.subtype (· ∈ P)) '' A = {K | K ∈ Fc F ∧ H < K ⊓ N} := by
        ext K
        constructor
        · rintro ⟨x, hx, rfl⟩
          exact ⟨x.2.1, hx⟩
        · rintro ⟨hK, hKN⟩
          exact ⟨⟨K, hK, lt_of_lt_of_le hKN inf_le_left⟩, hKN, rfl⟩
      rw [himg]
      exact exactAt_critInf hF hcond.1 hHN m
  · push_neg at hc2
    refine nerveHomDimLE_zero_of_isolated (∅ : Set P) (fun x y hxy => ?_) fun m hm => ?_
    · have h := (hc2 x x.2.1.1 x.2.2 x.2.1.2).2 y y.2.1.1 (le_of_lt hxy)
      exact absurd (show (x : Subgroup G) < y from hxy) (by rw [h]; exact lt_irrefl _)
    · obtain ⟨m', rfl⟩ : ∃ m', m = m' + 1 := ⟨m - 1, by omega⟩
      intro z hz _
      have hz0 : z = 0 := by
        ext σ
        by_contra hσ
        have := (mem_supported ℤ z).mp hz (Finsupp.mem_support_iff.mpr hσ)
        exact (this 0 : _ ∈ (∅ : Set P))
      exact ⟨0, zero_mem _, by rw [map_zero, hz0]⟩

/-- **[OS02, Lemma 3.2], existence, chain level** (given [OS02, Prop. 1.7]). -/
theorem osLemma32Perm {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, H ≠ ⊥ → ChainCritical F H → ¬ IsMaxIn F H → OS32Cond F H) :
    ∃ K : Comb.CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F :=
  osProp18D1Two hF (F₀ := Fc F) (fun _ h => h.1)
    (fun M hM => ⟨hM.1, chainCritical_of_isMaxIn hM⟩)
    (fun H hH g => ⟨hF.conj_mem H hH.1 g, (chainCritical_conj hF H g).mpr hH.2⟩)
    (fun H hH _ hH0 => by
      have : ¬ ChainCritical F H := fun hc => hH0 ⟨hH, hc⟩
      unfold ChainCritical at this
      exact not_not.mp this)
    (fun H hH h0 hm => nerveHomDimLE_critAbove hF (hN H hH.1 h0 hH.2 hm))

/-- **[OS02, Lemma 3.2], existence, topological form** (given [OS02, Prop. 1.7] and the realization
of combinatorial complexes). -/
theorem inU_osLemma32 {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, H ≠ ⊥ → ChainCritical F H → ¬ IsMaxIn F H → OS32Cond F H) : InU G F := by
  obtain ⟨K, hV, hE, hFc, hU⟩ := osLemma32Perm hF hN
  obtain ⟨X, _, _, C, _, _, hadm, hc, hdim, -, hH⟩ := combRealization G K hV hE hFc
  exact ⟨X, inferInstance, inferInstance, C, inferInstance, inferInstance, hadm, hdim,
    isHUniversal_of_cellPerm hc (hH F hU)⟩

end CDCompact.OSChain
