/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Statement.GroupListB
import CDCompact.OS.S6.Prop64Main
import CDCompact.OS.S4.CombProp44
import CDCompact.CD.Reduction.CombRefinement
import CDCompact.Shared.Algebra.ChainComplex.PermComplex.WeylFacts

/-!
# `FixSolvable` for `PSL₂(q)` and `Sz(q)` ([SC25, Lemma 2.4 + Prop. 2.5])

For a finite acyclic combinatorial `G`-2-complex `K` without fixed vertex, the family
`{H | K.HasFixed H}` is separating (Segev + [OS02, Lemma 4.3]-type argument for solvable
extensions) and `K.perm` witnesses `InUPerm`; by `prop64_simple` ([OS02, Prop. 6.4], quoted as
[SC25, Prop. 2.5]) it is `SLV` when `G` is `PSL₂(q)`, `q ≥ 4`, or `Sz(2^(2n+1))`, `n ≥ 1`
(`fixSolvable_of_isPSL2_or_isSuzuki`). In particular this holds for the groups of [SC25, Theorem B]
(`fixSolvable_of_isThmBGroup`).

## Source

[SC25, Lemma 2.4 + Prop. 2.5]; Prop. 2.5 is [OS02, Prop. 6.4] as quoted in [SC25]. [PSC25] uses the
same
input for `PSL₂(q)`, `q ≡ 5, 13 mod 24` (`fixSolvable_of_isPSL2_or_isSuzuki` covers both papers).
-/

open Finsupp CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.RankOne

variable {G : Type} [Group G]

variable [Finite G] {K : CombComplex G}

/-- A subgroup `M` normalizing-above a subgroup `H` with fixed vertices, with solvable `M / H`,
has fixed vertices. -/
lemma hasFixed_ext (hK : K.Acyclic) {H M : Subgroup G} (hHM : H ≤ M)
    (hN : (H.subgroupOf M).Normal) (hs : Group.IsSolvable (M ⧸ H.subgroupOf M))
    (hH : K.HasFixed H) : K.HasFixed M := by
  have hex : (K.res M).perm.FixExact ((H.subgroupOf M : Subgroup M) : Set M) := by
    have := fixExact_of_hasFixed hK H hH
    unfold Smith.PermComplex.FixExact at this ⊢
    simp only [fixOf_res_subgroupOf K M H hHM]
    exact this
  haveI := hN
  have hac : ((K.res M).fixSub (H.subgroupOf M)).Acyclic :=
    (acyclic_fixSub_iff (K.res M) (H.subgroupOf M)).mpr hex
  have hq := (combSegev (M ⧸ H.subgroupOf M) _ hac).2 hs
  have hv := (((K.res M).fixSub (H.subgroupOf M))).exists_fixed_vertex hq
  obtain ⟨v, hv⟩ := (hasFixedVertex_fixSub_iff (K.res M) (H.subgroupOf M)).mp
    (by obtain ⟨w, hw⟩ := hv; exact ⟨w, fun g => hw g trivial⟩)
  exact ⟨v, fun g hg => hv ⟨g, hg⟩⟩

theorem sep_hasFixed (hK : K.Acyclic) (h0 : ¬ K.HasFixedVertex) :
    IsSeparatingFamily {H : Subgroup G | K.HasFixed H} where
  nonempty := ⟨⊥, hasFixed_bot hK⟩
  conj_mem H hH g := hasFixed_map_conj g hH
  top_notMem := fun ⟨v, hv⟩ => h0 ⟨v, fun g => hv g trivial⟩
  le_mem H hH K' hle := hasFixed_mono hle hH
  ext_mem H hH M hHM hN hs := hasFixed_ext hK hHM hN hs hH

theorem inUPerm_hasFixed [Finite K.V] [Finite K.E] [Finite K.F] (hK : K.Acyclic) :
    OSChain.InUPerm G {H : Subgroup G | K.HasFixed H} := by
  refine ⟨K.perm, K.perm_isAug, K.perm_isFin, ?_, K.perm_bounded, ?_, ?_⟩
  · intro e
    refine ⟨K.src e, K.tgt e, ?_⟩
    show CDCompact.Tree.bd K.src K.tgt (single e 1) = _
    simp [CDCompact.Tree.bd]
  · intro n s
    match n, s with
    | 0, s => exact ⟨s, fun g hg => MulAction.mem_stabilizer_iff.mp hg⟩
    | 1, s => exact ⟨K.src s, fun g hg => by
        rw [← K.smul_src, MulAction.mem_stabilizer_iff.mp hg]⟩
    | 2, s => exact ⟨K.base s, fun g hg => by
        rw [← K.smul_base, MulAction.mem_stabilizer_iff.mp hg]⟩
    | _ + 3, s => exact PEmpty.elim s
  · intro H hH
    exact fixExact_of_hasFixed hK H hH

/-- **`FixSolvable`** for `PSL₂(q)`, `q ≥ 4`, and `Sz(2^(2n+1))`, `n ≥ 1`. -/
theorem fixSolvable_of_isPSL2_or_isSuzuki
    (hG : (∃ p k, 4 ≤ p ^ k ∧ IsPSL2 G p k) ∨ ∃ n, 1 ≤ n ∧ IsSuzuki G n) : FixSolvable G := by
  intro K _ _ _ hK h0 H hH
  have : {H : Subgroup G | K.HasFixed H} = SLV G :=
    prop64_simple hG (sep_hasFixed hK h0) (inUPerm_hasFixed hK)
  have hmem : H ∈ {H : Subgroup G | K.HasFixed H} := hH
  rw [this] at hmem
  exact hmem

omit [Finite G] in
/-- The groups of Theorem B are `PSL₂(q)`, `q ≥ 4`, or `Sz(2^(2n+1))`, `n ≥ 1`. -/
theorem isPSL2_or_isSuzuki_of_isThmBGroup (hG : IsThmBGroup G) :
    (∃ p k, 4 ≤ p ^ k ∧ IsPSL2 G p k) ∨ ∃ n, 1 ≤ n ∧ IsSuzuki G n := by
  rcases hG with ⟨k, hk, h⟩ | ⟨k, hk, -, h⟩ | ⟨p, k, hpk, h⟩ | hSz
  · exact Or.inl ⟨2, k, by
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk, h⟩
  · exact Or.inl ⟨3, k, by
      calc 4 ≤ 3 ^ 3 := by norm_num
        _ ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk, h⟩
  · exact Or.inl ⟨p, k, by omega, h⟩
  · exact Or.inr hSz

/-- **`FixSolvable`** for the groups of [SC25, Theorem B]. -/
theorem fixSolvable_of_isThmBGroup (hG : IsThmBGroup G) : FixSolvable G :=
  fixSolvable_of_isPSL2_or_isSuzuki (isPSL2_or_isSuzuki_of_isThmBGroup hG)

end CDCompact.RankOne
