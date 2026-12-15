/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Simple32
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Connected

/-!
# Connectivity of `Δ(F_{>1})` from the maximal members

* `MaxGraphConn F` (condition (1′)): the graph on the maximal members of `F`, with `M ~ M'` iff
  `M ∩ M' ≠ 1`, is connected.
* `exactAt_one_famAbove_bot`: for `F` closed under subgroups, `MaxGraphConn F` gives
  `H̃_0(Δ(F_{>1})) = 0`.
* `osLemma32Simple'`: the simple-group clause of [OS02, Lemma 3.2] with (1′) in place of
  connectivity of the nerve. (1′) is a condition on the maximal members of `F` that can
  be checked from the subgroup structure.
-/

open Set Finsupp CDCompact.Smith CDCompact.Nerve

namespace CDCompact.OSChain


/-! ### Condition (1′) on the maximal members -/

variable {G : Type} [Group G] [Finite G]

/-- **(1′)**: the graph on the maximal members of `F`, with `M ~ M'` iff `M ∩ M' ≠ 1`, is
connected. -/
def MaxGraphConn (F : Set (Subgroup G)) : Prop :=
  ∀ M M', IsMaxIn F M → IsMaxIn F M' →
    Relation.EqvGen (fun A B => IsMaxIn F A ∧ IsMaxIn F B ∧ A ⊓ B ≠ ⊥) M M'

/-- **(1′) makes `Δ(F_{>1})` connected** (`F` closed under subgroups). -/
theorem exactAt_one_famAbove_bot {F : Set (Subgroup G)}
    (hsub : ∀ K ∈ F, ∀ K' : Subgroup G, K' ≤ K → K' ∈ F) (h : MaxGraphConn F) :
    ExactAt (od (Subgroup G)) (fun n => supported ℤ ℤ (inP (famAbove F ⊥) n)) 1 := by
  set P := famAbove F ⊥
  let R := fun x y : Subgroup G => x ∈ P ∧ y ∈ P ∧ x < y
  have up : ∀ K ∈ P, ∀ M, IsMaxIn F M → K ≤ M → Relation.EqvGen R K M := by
    intro K hK M hM hle
    rcases eq_or_lt_of_le hle with rfl | hlt
    · exact Relation.EqvGen.refl _
    · exact Relation.EqvGen.rel _ _ ⟨hK, ⟨hM.1, lt_of_lt_of_le hK.2 hle⟩, hlt⟩
  have hmax : ∀ A B, Relation.EqvGen (fun A B => IsMaxIn F A ∧ IsMaxIn F B ∧ A ⊓ B ≠ ⊥) A B →
      Relation.EqvGen R A B := by
    intro A B hAB
    induction hAB with
    | rel A B hAB =>
      obtain ⟨hA, hB, hI⟩ := hAB
      have hIP : A ⊓ B ∈ P := ⟨hsub A hA.1 _ inf_le_left, bot_lt_iff_ne_bot.mpr hI⟩
      exact Relation.EqvGen.trans _ _ _ (Relation.EqvGen.symm _ _ (up _ hIP A hA inf_le_left))
        (up _ hIP B hB inf_le_right)
    | refl => exact Relation.EqvGen.refl _
    | symm _ _ _ ih => exact Relation.EqvGen.symm _ _ ih
    | trans _ _ _ _ _ ih1 ih2 => exact Relation.EqvGen.trans _ _ _ ih1 ih2
  refine exactAt_one_of_eqvGen P fun a ha b hb => ?_
  obtain ⟨Ma, hMa, haM⟩ := P18.exists_isMaxIn (F := F) ha.1
  obtain ⟨Mb, hMb, hbM⟩ := P18.exists_isMaxIn (F := F) hb.1
  exact Relation.EqvGen.trans _ _ _ (up a ha Ma hMa haM)
    (Relation.EqvGen.trans _ _ _ (hmax _ _ (h Ma Mb hMa hMb))
      (Relation.EqvGen.symm _ _ (up b hb Mb hMb hbM)))

/-- **[OS02, Lemma 3.2], simple-group clause, with (1′).** -/
theorem osLemma32Simple' [IsSimpleGroup G]
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hN : ∀ H ∈ F, H ≠ ⊥ → ChainCritical F H → ¬ IsMaxIn F H → OS32Cond F H)
    (h1 : MaxGraphConn F) (hi : eulerIndex F ⊥ = 1) :
    ∃ K : Comb.CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.perm.HUniv F ∧
      AllStabD K (R32s F) ∧ (orbTypeCount K.perm ⊥ 2 : ℚ) = eulerIndex F ⊥ :=
  osLemma32Simple hF hN (exactAt_one_famAbove_bot hF.le_mem h1) hi

end CDCompact.OSChain
