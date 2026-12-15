/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Prop64Simple
import CDCompact.FiniteSimpleGroups.PSL2.Data.L2
import CDCompact.FiniteSimpleGroups.Suzuki.SzData.Main

/-!
# [OS02, Prop. 6.4] for `PSL₂(q)` and `Sz(q)`

`prop64_simple`: if `G ≅ PSL₂(q)` (`q ≥ 4`) or `G ≅ Sz(2^(2n+1))` (`n ≥ 1`) and `F` is a
separating family with `InUPerm G F`, then `F = SLV G`.
-/

open Subgroup (isSolvable_conjugateBy)
open Subgroup (isSolvable_of_le)
open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

section Sz

variable {G : Type} [Group G] [Finite G] {n : ℕ}

theorem Sz_all_solvable (D : SzSubgroupData G n) {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F) : ∀ H ∈ F, Group.IsSolvable H := by
  by_contra hcon
  push Not at hcon
  obtain ⟨H, hH, hns⟩ := hcon
  rcases D.subgroups H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨j, hj1, hj, hiso⟩
  · exact hns (isSolvable_of_le hg (isSolvable_conjugateBy g D.B_solvable))
  · exact hns (isSolvable_of_le hg (isSolvable_conjugateBy g D.N_solvable))
  · exact hns (isSolvable_of_le hg (isSolvable_conjugateBy g D.Mp_solvable))
  · exact hns (isSolvable_of_le hg (isSolvable_conjugateBy g D.Mm_solvable))
  · exact osLemma62Perm.2 G n D F hF ⟨H, hH, j, hj1, hj, hiso⟩ hU

end Sz

variable {G : Type} [Group G] [Finite G]

/-- Transport of the `L₂` case to an abstract `G ≅ PSL₂(p^k)`. -/
theorem solvable_of_psl2 (p k : ℕ) [Fact p.Prime]
    (e : G ≃* PSL(2, GaloisField p k)) (h4 : 4 ≤ p ^ k)
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F) :
    ∀ H ∈ F, Group.IsSolvable H := by
  obtain ⟨D⟩ := l2DataPSLExt p k h4
  haveI : Finite PSL(2, GaloisField p k) := Finite.of_equiv G e.toEquiv
  have := L2_all_solvable D (sep_famEquiv e hF) (inUPerm_famEquiv e hU)
  intro H hH
  have hmem : H.map e.toMonoidHom ∈ famEquiv e F := by
    rw [mem_famEquiv, Subgroup.comap_map_eq_self_of_injective e.injective]
    exact hH
  exact Group.isSolvable_of_mulEquiv (Subgroup.equivMapOfInjective H e.toMonoidHom e.injective) (this _ hmem)

theorem solvable_of_suzuki (n : ℕ) (hn : 1 ≤ n)
    (e : G ≃* TauCeti.suzukiGroup n)
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F) :
    ∀ H ∈ F, Group.IsSolvable H := by
  obtain ⟨D⟩ := szSubgroupDataExt n hn
  haveI : Finite (TauCeti.suzukiGroup n) := Finite.of_equiv G e.toEquiv
  have := Sz_all_solvable D (sep_famEquiv e hF) (inUPerm_famEquiv e hU)
  intro H hH
  have hmem : H.map e.toMonoidHom ∈ famEquiv e F := by
    rw [mem_famEquiv, Subgroup.comap_map_eq_self_of_injective e.injective]
    exact hH
  exact Group.isSolvable_of_mulEquiv (Subgroup.equivMapOfInjective H e.toMonoidHom e.injective) (this _ hmem)

/-- **[OS02, Prop. 6.4], `G = L`, only-if direction**, for `G ≅ PSL₂(q)` (`q ≥ 4`) or
`G ≅ Sz(2^(2n+1))` (`n ≥ 1`). -/
theorem prop64_simple
    (hG : (∃ p k, 4 ≤ p ^ k ∧ IsPSL2 G p k) ∨ ∃ n, 1 ≤ n ∧ IsSuzuki G n)
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (hU : OSChain.InUPerm G F) :
    F = SLV G := by
  have key : ∀ H ∈ F, Group.IsSolvable H := by
    rcases hG with ⟨p, k, h4, hp, ⟨e⟩⟩ | ⟨n, hn, ⟨e⟩⟩
    · haveI := Fact.mk hp
      exact solvable_of_psl2 p k e h4 hF hU
    · exact solvable_of_suzuki n hn e hF hU
  ext H
  exact ⟨key H, fun h => mem_of_solvable hF H h⟩

end CDCompact.RankOne
