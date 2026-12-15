/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.SLV
import CDCompact.OS.S3.MaxGraph

/-!
# [OS02, Lemma 3.2], simple-group clause with all orbit counts

`osLemma32SimpleCounts` combines `osLemma32Simple'` with the counts of `osLemma32Counts`
(chain-level [OS02, Lemma 2.3] `permLemma23`).
-/

open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

namespace CDCompact.OSChain

variable {G : Type} [Group G] [Finite G]

theorem osLemma32SimpleCounts [IsSimpleGroup G]
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, H ≠ ⊥ → ChainCritical F H → ¬ IsMaxIn F H → OS32Cond F H)
    (h1 : MaxGraphConn F) (hi : eulerIndex F ⊥ = 1) :
    ∃ K : Comb.CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F ∧
      AllStabD K (R32s F) ∧ (orbTypeCount K.perm ⊥ 2 : ℚ) = eulerIndex F ⊥ ∧
      (∀ M, IsMaxIn F M → orbTypeCount K.perm M 0 = 1 ∧ orbTypeCount K.perm M 1 = 0) ∧
      (∀ H ∈ F, H ≠ ⊥ → ¬ IsMaxIn F H →
        orbTypeCount K.perm H 0 = 0 ∧ (orbTypeCount K.perm H 1 : ℚ) = - eulerIndex F H) := by
  obtain ⟨K, hV, hE, hFc, hU, hD, hb⟩ := osLemma32Simple' hF hN h1 hi
  have hfin : K.perm.IsFin := CombComplex.perm_isFin K
  have hL23 := fun H hH => permLemma23 (CombComplex.perm_isAug K) hfin
    (N := 3) (CombComplex.perm_bounded K) hU H hH
  have hsum : ∀ H, ∑ n ∈ Finset.range 3, (-1 : ℚ) ^ n * (orbTypeCount K.perm H n : ℚ) =
      orbTypeCount K.perm H 0 - orbTypeCount K.perm H 1 + orbTypeCount K.perm H 2 := fun H => by
    simp [Finset.sum_range_succ]
    ring
  refine ⟨K, hV, hE, hFc, hU, hD, hb, fun M hM => ?_, fun H hH hne hnm => ?_⟩
  · have h1 : orbTypeCount K.perm M 1 = 0 :=
      orbTypeCount_eq_zero _ fun s => not_conj_nonmax_max hF (hD 1 s).1 hM
    have h2 : orbTypeCount K.perm M 2 = 0 :=
      orbTypeCount_eq_zero _ fun s => not_conj_nonmax_max hF (hD 2 s).2 hM
    have h := hL23 M hM.1
    rw [hsum, h1, h2, eulerIndex_max hF hM] at h
    refine ⟨?_, h1⟩
    exact_mod_cast (by linarith : (orbTypeCount K.perm M 0 : ℚ) = 1)
  · have h0 : orbTypeCount K.perm H 0 = 0 :=
      orbTypeCount_eq_zero _ fun s => not_conj_max_nonmax hF (hD 0 s) hnm
    have h2 : orbTypeCount K.perm H 2 = 0 :=
      orbTypeCount_eq_zero _ fun s ⟨g, hg⟩ => hne (by
        rw [← hg, (hD 2 s).1, Subgroup.map_bot])
    have h := hL23 H hH
    rw [hsum, h0, h2] at h
    refine ⟨h0, ?_⟩
    push_cast at h
    linarith

end CDCompact.OSChain
