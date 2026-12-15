/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.L2Class
import CDCompact.OS.S1.Families

/-!
# Separating families in `L₂(q)` and `PGL₂(q)`: helpers for [OS02, Lemma 6.1]

Split off `FiniteSimpleGroups/PSL2/L2Basic.lean` and `L2Class.lean` (the group-theoretic
facts stay there):

* solvable subgroups lie in every separating family (`mem_of_solvable`); index-`2` subgroups and
  `G` itself do not (`not_mem_of_index_two`, `not_mem_of_card_eq`); conjugates of maximal members
  are maximal (`maximal_cj`);
* `L2Data.nonsolvable_member`: under the hypothesis of [OS02, Lemma 6.1] (no nonsolvable
  `L₂(q₀)`, `PGL₂(q₀)`, `q₀ < q`), every nonsolvable member of a separating family is `A₅`.
-/

open Subgroup (conjugateBy conjugateBy_inv_conjugateBy conjugateBy_mono conjugateBy_mul conjugateBy_one isSolvable_conjugateBy)
open Subgroup (isSolvable_of_le)
open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

/-! ### Separating families -/

section Families

variable {G : Type} [Group G]

lemma mem_of_solvable {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (H : Subgroup G)
    (hH : Group.IsSolvable H) : H ∈ F := by
  obtain ⟨K, hK⟩ := hF.nonempty
  have h0 : (⊥ : Subgroup G) ∈ F := hF.le_mem K hK ⊥ bot_le
  exact hF.ext_mem ⊥ h0 H bot_le (by rw [Subgroup.bot_subgroupOf]; infer_instance)
    inferInstance

variable [Finite G]

/-- A subgroup of index `2` is not in a separating family. -/
lemma not_mem_of_index_two {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {H : Subgroup G}
    (hH : Nat.card H * 2 = Nat.card G) : H ∉ F := by
  intro hmem
  have hidx : H.index = 2 := by
    have := H.card_mul_index
    have hpos : 0 < Nat.card H := Nat.card_pos
    exact Nat.eq_of_mul_eq_mul_left hpos (this.trans hH.symm)
  haveI := Subgroup.normal_of_index_eq_two hidx
  apply hF.top_notMem
  refine hF.ext_mem H hmem ⊤ le_top inferInstance ?_
  apply Group.isSolvable_of_prime_card
  rw [← Subgroup.index, show (H.subgroupOf ⊤).index = H.relIndex ⊤ from rfl,
    Subgroup.relIndex_top_right, hidx]
  exact Nat.prime_two

lemma not_mem_of_card_eq {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {H : Subgroup G}
    (hH : Nat.card H = Nat.card G) : H ∉ F := by
  intro hmem
  rw [Subgroup.card_eq_iff_eq_top] at hH
  exact hF.top_notMem (hH ▸ hmem)

/-- Conjugates of maximal members are maximal. -/
lemma maximal_cj {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {M : Subgroup G}
    (hM : Maximal (· ∈ F) M) (g : G) : Maximal (· ∈ F) (conjugateBy g M) := by
  refine ⟨hF.conj_mem M hM.1 g, fun H hH hle => ?_⟩
  have h1 : M ≤ conjugateBy g⁻¹ H := by
    have := conjugateBy_mono (g := g⁻¹) hle
    rwa [conjugateBy_inv_conjugateBy] at this
  have h2 := hM.2 (hF.conj_mem H hH g⁻¹) h1
  have := conjugateBy_mono (g := g) h2
  rwa [← conjugateBy_mul, mul_inv_cancel, conjugateBy_one] at this

end Families

namespace L2Data

variable {G : Type} [Group G] [Finite G] {p k : ℕ} [Fact p.Prime] {pgl : Bool}
  (D : L2Data G p k pgl)
include D

/-- No member of a separating family is isomorphic to `L₂(q)` or `PGL₂(q)` itself. -/
lemma not_mem_of_iso_top (hp2 : p ≠ 2) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    {H : Subgroup G} (hH : H ∈ F)
    (hiso : Nonempty (H ≃* PSL(2, GaloisField p k)) ∨ Nonempty (H ≃* PGL2 (GaloisField p k))) :
    False := by
  have hle := Subgroup.card_le_card_group H
  have hpos : 0 < Nat.card G := Nat.card_pos
  rcases hiso with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
  · have hc : Nat.card H * 2 = p ^ k * (p ^ (2 * k) - 1) := by
      rw [Nat.card_congr e.toEquiv, card_PSL2_GF p hp2 k (k_ne_zero D)]
    rcases card_G_cases D hp2 with ⟨-, hG⟩ | ⟨-, hG⟩
    · exact not_mem_of_card_eq hF (Nat.eq_of_mul_eq_mul_right two_pos (hc.trans hG.symm)) hH
    · exact not_mem_of_index_two hF (hc.trans hG.symm) hH
  · have hc : Nat.card H = p ^ k * (p ^ (2 * k) - 1) := by
      rw [Nat.card_congr e.toEquiv, card_PGL2_GF p k (k_ne_zero D)]
    rcases card_G_cases D hp2 with ⟨-, hG⟩ | ⟨-, hG⟩
    · omega
    · exact not_mem_of_card_eq hF (hc.trans hG.symm) hH

/-- **Nonsolvable members are `A₅`** under the hypotheses of [OS02, Lemma 6.1]. -/
theorem nonsolvable_member (hp2 : p ≠ 2) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hyp : ∀ H ∈ F, ¬ Group.IsSolvable H → ∀ j, 1 ≤ j → j < k →
      IsEmpty (H ≃* PSL(2, GaloisField p j)) ∧ IsEmpty (H ≃* PGL2 (GaloisField p j)))
    {H : Subgroup G} (hH : H ∈ F) (hns : ¬ Group.IsSolvable H) :
    Nonempty (H ≃* alternatingGroup (Fin 5)) := by
  rcases D.dickson H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩ | h5 | ⟨j, hj1, hjk, hj⟩
  · exact absurd (isSolvable_of_le hg (isSolvable_conjugateBy g D.B_solvable)) hns
  · exact absurd (isSolvable_of_le hg (isSolvable_conjugateBy g D.N_solvable)) hns
  · exact absurd (isSolvable_of_le hg (isSolvable_conjugateBy g (Np_solvable D))) hns
  · exact absurd (Group.isSolvable_of_mulEquiv e (alternatingGroup.isSolvable (by simp))) hns
  · exact absurd (Group.isSolvable_of_mulEquiv e (Equiv.Perm.isSolvable (by simp))) hns
  · exact h5
  · exfalso
    have hjle : j ≤ k := Nat.le_of_dvd (Nat.pos_of_ne_zero (k_ne_zero D)) hjk
    rcases lt_or_eq_of_le hjle with hlt | rfl
    · obtain ⟨h1, h2⟩ := hyp H hH hns j hj1 hlt
      rcases hj with ⟨⟨e⟩⟩ | ⟨⟨e⟩⟩
      · exact h1.false e
      · exact h2.false e
    · exact not_mem_of_iso_top D hp2 hF hH hj

end L2Data

end CDCompact.RankOne
