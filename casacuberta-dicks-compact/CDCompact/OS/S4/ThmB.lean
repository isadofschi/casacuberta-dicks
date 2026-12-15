/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S4.CW
import CDCompact.OS.S4.Essential
import CDCompact.Shared.AlgebraicTopology.GCW.Acyclic

/-!
# Oliver–Segev Theorem B from Lemma 4.3 (CW form)

`thmB_at`: [OS02, Thm. B] for one complex, from [OS02, Lemma 4.3](a) for that complex (Segev's
theorem is proved), the step of [OS02, §4]. Theorem B itself is `oliverSegevB` (any cardinality,
`OS/ThmA/Infinite.lean`) and `Bridge.oliverSegevBFin` (finite complexes, `OS/S4/Cor42.lean`).

* The normal subgroups with fixed points are closed under `⊔`, by 4.3(a). A maximal one (by
  order) contains all the others, so it equals `N = normalFixingSubgroup G C`. Hence `X^N ≠ ∅`,
  and `X^N` is acyclic by Segev.
* If `N ≠ 1`, every inclusion `X^{H ⊔ N} ⊆ X^H` is a homology equivalence. When `X^H = ∅` it is
  an equality. Otherwise both sides are nonempty (4.3(a)) and acyclic (Segev), and an inclusion of
  acyclic sets is a homology equivalence (`IsHomologyEquivInclusion.of_isAcyclic`).
* If `N = 1` and `N'` is as in the definition of essentiality, `H = 1` gives a homology
  equivalence `X^{N'} ⊆ X`, so `X^{N'} ≠ ∅` (`not_isHomologyEquivInclusion_of_empty`) and
  `N' ≤ N = 1`.

The homology input: for acyclic `A ⊆ B`, the inclusion is an isomorphism on `H₀` by the natural
splitting `H₀ ≅ H̃₀ ⊞ ℤ` (TauCeti `singularHomology₀SplitIso`), and on `Hₙ₊₁` because both sides
vanish.
-/

open Set Topology CategoryTheory Limits MulAction

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- **Theorem B for one complex**, from Lemma 4.3(a) for that complex and Segev's theorem. -/
theorem thmB_at {G : Type} [Group G] [Finite G] {C : Set X}
    [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hacyc : IsAcyclic C)
    (h43a : ∀ H K : Subgroup G, H ≤ Subgroup.normalizer (K : Set G) →
      (fixedSet H C).Nonempty → (fixedSet K C).Nonempty → (fixedSet (H ⊔ K) C).Nonempty) :
    IsAcyclic (fixedSet (normalFixingSubgroup G C) C) ∧
    (IsEssential G C ↔ normalFixingSubgroup G C = ⊥) ∧
    (∀ M : Subgroup G, M.Normal → normalFixingSubgroup G C < M → fixedSet M C = ∅) := by
  classical
  have hCne : (fixedSet (⊥ : Subgroup G) C).Nonempty := by
    obtain ⟨z, hz⟩ := hacyc.1
    exact ⟨z, ⟨⟨z, hz⟩, fun h hh => by rw [Subgroup.mem_bot.mp hh, one_smul], rfl⟩⟩
  -- the normal subgroups with fixed points
  set S : Set (Subgroup G) := {M | M.Normal ∧ (fixedSet M C).Nonempty} with hS
  have hSsup : ∀ M ∈ S, ∀ M' ∈ S, M ⊔ M' ∈ S := by
    rintro M ⟨hMn, hMf⟩ M' ⟨hM'n, hM'f⟩
    refine ⟨Subgroup.sup_normal M M', h43a M M' ?_ hMf hM'f⟩
    rw [Subgroup.normalizer_eq_top_iff.mpr hM'n]
    exact le_top
  have : Finite S := Set.toFinite S
  have : Nonempty S := ⟨⟨⊥, Subgroup.normal_bot, hCne⟩⟩
  obtain ⟨⟨M, hMS⟩, hMmax⟩ := Finite.exists_max (fun M : S => Nat.card (M : Subgroup G))
  have hle : ∀ M' ∈ S, M' ≤ M := by
    intro M' hM'
    have hsup := hSsup M hMS M' hM'
    have hcard := hMmax ⟨M ⊔ M', hsup⟩
    have heq : M = M ⊔ M' := Subgroup.eq_of_le_of_card_ge le_sup_left hcard
    rw [heq]
    exact le_sup_right
  have hNM : normalFixingSubgroup G C = M := by
    refine le_antisymm (iSup_le fun M' => iSup_le fun hn => iSup_le fun hf => hle M' ⟨hn, hf⟩) ?_
    exact le_iSup_of_le M (le_iSup_of_le hMS.1 (le_iSup_of_le hMS.2 le_rfl))
  obtain ⟨hMn, hMf⟩ := hMS
  rw [hNM]
  refine ⟨isAcyclic_fixedSet hadm hdim hacyc M hMf,
    ⟨fun hess => ?_, fun hbot => ?_⟩, ?_⟩
  · -- essential ⇒ `M = 1`
    by_contra hne
    refine hess ⟨M, hMn, hne, fun H => ?_⟩
    by_cases hH : (fixedSet H C).Nonempty
    · have hHM : (fixedSet (H ⊔ M) C).Nonempty := h43a H M (by
        rw [Subgroup.normalizer_eq_top_iff.mpr hMn]; exact le_top) hH hMf
      exact IsHomologyEquivInclusion.of_isAcyclic _
        (isAcyclic_fixedSet hadm hdim hacyc _ hHM)
        (isAcyclic_fixedSet hadm hdim hacyc _ hH)
    · rw [Set.not_nonempty_iff_eq_empty] at hH
      refine IsHomologyEquivInclusion.of_eq _ ?_
      rw [hH]
      exact Set.subset_eq_empty (fixedSet_anti le_sup_left C) hH
  · -- `M = 1` ⇒ essential
    rintro ⟨N', hN'n, hN'ne, hequiv⟩
    refine not_isHomologyEquivInclusion_of_empty _ ?_ hCne (hequiv ⊥)
    rw [bot_sup_eq]
    by_contra hN'f
    rw [← ne_eq, ← Set.nonempty_iff_ne_empty] at hN'f
    exact hN'ne (eq_bot_iff.mpr (hbot ▸ hle N' ⟨hN'n, hN'f⟩))
  · -- no normal subgroup strictly above `M` has fixed points
    intro M' hM'n hlt
    by_contra hM'f
    rw [← ne_eq, ← Set.nonempty_iff_ne_empty] at hM'f
    exact (lt_irrefl M) (lt_of_lt_of_le hlt (hle M' ⟨hM'n, hM'f⟩))

end CDCompact
