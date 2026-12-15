/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S4.Core
import Mathlib.GroupTheory.Solvable
import CDCompact.Shared.AlgebraicTopology.GCW.QuotientAction
import CDCompact.OS.S4.NormalFixingSubgroup
import CDCompact.OS.Defs
import CDCompact.OS.S4.Thm41.Core
import CDCompact.OS.S4.CombOSB

/-!
# [OS02, §4] reductions for CW complexes

* `lemma43_at`: [OS02, Lemma 4.3] for one complex, from [OS02, Cor. 4.2] for that complex
  (`Cor42At`; Segev's theorem is proved).

[OS02, Prop. 4.4] (`osProp44`, `OS/ThmA/Infinite.lean`) follows from Lemma 4.3 and [OS02, Thm. B]
through the group-theoretic core `OSCore.prop44_core`.

The combinatorial forms of Cor. 4.2, Lemma 4.3 and Thm. B are proved (`Comb.cor42`,
`Comb.CombComplex.lemma43a/b`, `oliverSegevB`); the remaining CW input is Cor. 4.2.
-/

open Set Topology

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

/-- Cor. 4.2 for one complex `C`, for the restricted actions of all subgroups of `G`. -/
def Cor42At (G : Type) [Group G] (C : Set X) [CWComplex C] [MulAction G C] : Prop :=
  ∀ (L : Subgroup G) (A B : CWComplex.Subcomplex C),
    IsInvariantSet L C (A : Set X) → IsInvariantSet L C (B : Set X) →
    IsAcyclic (A : Set X) → IsAcyclic (B : Set X) →
    fixedSet L C ⊆ (A : Set X) ∪ (B : Set X) → ((A : Set X) ∩ (B : Set X)).Nonempty

/-- **[OS02, Lemma 4.3] for one complex**, from Cor. 4.2 for that complex and Segev's theorem. -/
theorem lemma43_at {G : Type} [Group G] [Finite G] {C : Set X}
    [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hdim : DimLE C 2)
    (hacyc : IsAcyclic C) (h42 : Cor42At G C) :
    (∀ H K : Subgroup G, H ≤ Subgroup.normalizer (K : Set G) →
      (fixedSet H C).Nonempty → (fixedSet K C).Nonempty → (fixedSet (H ⊔ K) C).Nonempty) ∧
    (∀ H : Subgroup G, fixedSet H C = ∅ →
      (fixedSet (Subgroup.centralizer (H : Set G)) C).Nonempty) := by
  have key : ∀ (L M M' : Subgroup G),
      (∀ l ∈ L, ∀ p ∈ M, l⁻¹ * p * l ∈ M) → (∀ l ∈ L, ∀ p ∈ M', l⁻¹ * p * l ∈ M') →
      (fixedSet M C).Nonempty → (fixedSet M' C).Nonempty →
      fixedSet L C ⊆ fixedSet M C ∪ fixedSet M' C →
      (fixedSet (M ⊔ M') C).Nonempty := by
    intro L M M' hM hM' hMne hM'ne hcov
    have := h42 L (fixedSubcomplex hadm M)
      (fixedSubcomplex hadm M') (isInvariantSet_fixedSet hM) (isInvariantSet_fixedSet hM')
      (isAcyclic_fixedSet hadm hdim hacyc M hMne)
      (isAcyclic_fixedSet hadm hdim hacyc M' hM'ne) hcov
    exact this.mono (fixedSet_inter_subset_sup M M')
  refine ⟨fun H K hHK hH hK => ?_, fun H hH => ?_⟩
  · exact key H H K (fun l hl p hp => H.mul_mem (H.mul_mem (H.inv_mem hl) hp) hl)
      (fun l hl p hp => (Subgroup.mem_normalizer_iff''.mp (hHK hl) p).mp hp) hH hK
      subset_union_left
  · -- strong induction on `|H|`, as in `Comb.CombComplex.lemma43b`
    induction hn : Nat.card H using Nat.strong_induction_on generalizing H with
    | _ n ih =>
    by_cases hmin : ∃ H' : Subgroup G, H' < H ∧ fixedSet H' C = ∅
    · obtain ⟨H', hlt, hH'⟩ := hmin
      have hc : Nat.card H' < n := hn ▸ Subgroup.card_lt_of_lt hlt
      exact (ih _ hc H' hH' rfl).mono (fixedSet_anti (Subgroup.centralizer_le hlt.le) C)
    push Not at hmin
    have hns : ¬ Group.IsSolvable H := by
      intro hs
      have := ((Segev.segevAcyclicFixedSet H X C (hadm.restrict H) hdim hacyc).2 hs).1
      rw [fixedSet_top_subgroup, hH] at this
      exact this.ne_empty rfl
    have hcyc : ∀ g ∈ H, Subgroup.zpowers g ≠ H := by
      intro g _ he
      apply hns
      refine Group.isSolvable_of_comm fun a b => ?_
      have ha : (a : G) ∈ Subgroup.zpowers g := he ▸ a.2
      have hb : (b : G) ∈ Subgroup.zpowers g := he ▸ b.2
      obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp ha
      obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp hb
      exact Subtype.ext (by simp only [Subgroup.coe_mul, ← hi, ← hj, zpow_mul_comm])
    have hne : H ≠ ⊥ := by
      rintro rfl
      obtain ⟨x, hx⟩ := hacyc.1
      have : (x : X) ∈ fixedSet (⊥ : Subgroup G) C :=
        ⟨⟨x, hx⟩, fun g hg => by rw [Subgroup.mem_bot.mp hg, one_smul], rfl⟩
      rw [hH] at this
      exact this
    obtain ⟨M, M', hM, hM', hsup⟩ :=
      Subgroup.exists_lt_lt_sup_eq_of_forall_zpowers_ne hcyc hne
    by_contra hC
    rw [not_nonempty_iff_eq_empty] at hC
    have hnorm : ∀ {P : Subgroup G}, P ≤ H →
        ∀ l ∈ Subgroup.centralizer (H : Set G), ∀ h ∈ P, l⁻¹ * h * l ∈ P := by
      intro P hP l hl h hh
      have hcomm := Subgroup.mem_centralizer_iff.mp hl h (hP hh)
      rw [mul_assoc, hcomm, ← mul_assoc, inv_mul_cancel, one_mul]
      exact hh
    have := key _ M M' (hnorm hM.le) (hnorm hM'.le)
      (hmin M hM) (hmin M' hM')
      (by rw [hC]; exact empty_subset _)
    rw [hsup, hH] at this
    exact this.ne_empty rfl

end CDCompact
