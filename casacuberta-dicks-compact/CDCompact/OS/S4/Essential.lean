/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.QuotientAction
import CDCompact.Shared.AlgebraicTopology.GCW.HomologyZero

/-!
# Essential actions ([OS02, §4])

`IsEssential G C`: no normal subgroup `N ≠ 1` makes every inclusion
`C^{HN} ⊆ C^H` an integral homology equivalence.

If no normal subgroup strictly containing `N` has fixed points on `C` (the third clause of
`CDCompact.oliverSegevB`) and `C^N` is nonempty, then the action of `G ⧸ N` on `C^N` is essential.
-/

section Defs

open Set Topology Topology.RelCWComplex CategoryTheory

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- The action on `C` is *essential*: there is no normal subgroup
`N ≠ 1` such that every inclusion `C^{HN} ⊆ C^H` is an integral homology equivalence. -/
def IsEssential (G : Type*) [Group G] (C : Set X) [MulAction G C] : Prop :=
  ¬ ∃ N : Subgroup G, N.Normal ∧ N ≠ ⊥ ∧
    ∀ H : Subgroup G, IsHomologyEquivInclusion (fixedSet_anti (le_sup_left : H ≤ H ⊔ N) C)

end CDCompact

end Defs

open Set Topology CategoryTheory Limits

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X]

omit [T2Space X] in
/-- An inclusion of the empty set into a nonempty set is not a homology equivalence. -/
lemma not_isHomologyEquivInclusion_of_empty {A B : Set X} (hAB : A ⊆ B) (hA : A = ∅)
    (hB : B.Nonempty) : ¬ IsHomologyEquivInclusion hAB := by
  intro h
  subst hA
  obtain ⟨b, hb⟩ := hB
  have hiso := h 0
  have : IsEmpty (TopCat.of (∅ : Set X)) := ⟨fun x => x.2⟩
  exact not_isZero_H0 (TopCat.of B) ⟨b, hb⟩
    ((isZero_H0_of_isEmpty (TopCat.of (∅ : Set X))).of_iso
      (asIso (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℤ) 0).obj
        (ModuleCat.of ℤ ℤ)).map (TopCat.ofHom ⟨Set.inclusion hAB, continuous_inclusion hAB⟩))).symm)

variable {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
  {hadm : IsAdmissibleAction G C} {N : Subgroup G} [N.Normal]

/-- **Essentiality of the action of `G ⧸ N` on `C^N`.** -/
theorem isEssential_quotient
    (hmax : ∀ M : Subgroup G, M.Normal → N < M → fixedSet M C = ∅)
    (hne : (fixedSub hadm N).Nonempty) :
    IsEssential (G ⧸ N) (fixedSub hadm N) := by
  rintro ⟨Mbar, hMnormal, hMne, hequiv⟩
  set M := Mbar.comap (QuotientGroup.mk' N) with hM
  have hNM : N < M := by
    refine lt_of_le_of_ne (fun n hn => ?_) (fun hEq => hMne ?_)
    · show (QuotientGroup.mk' N n) ∈ Mbar
      rw [QuotientGroup.mk'_apply, (QuotientGroup.eq_one_iff n).mpr hn]; exact Mbar.one_mem
    · rw [eq_bot_iff]
      intro q hq
      obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
      have hgM : g ∈ M := hq
      rw [← hEq] at hgM
      rw [Subgroup.mem_bot]
      exact (QuotientGroup.eq_one_iff g).mpr hgM
  have hempty : fixedSet M C = ∅ := hmax M (Subgroup.Normal.comap hMnormal _) hNM
  apply not_isHomologyEquivInclusion_of_empty _ ?_ ?_ (hequiv ⊥)
  · rw [bot_sup_eq, Set.eq_empty_iff_forall_notMem]
    intro z hz
    have := mem_fixedSet_comap hz
    rw [← hM, hempty] at this
    exact this
  · obtain ⟨z, hz⟩ := hne
    exact ⟨z, ⟨⟨z, hz⟩, fun h hh => by rw [Subgroup.mem_bot.mp hh, one_smul], rfl⟩⟩

end CDCompact
