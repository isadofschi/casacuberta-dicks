/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Maximal subgroups

Maximal subgroups are the coatoms of the subgroup lattice.

* `Subgroup.maximal_ne_top_iff`: the maximal elements of the proper subgroups are the coatoms;
* `Subgroup.exists_isCoatom_le`: in a coatomic subgroup lattice (e.g. `G` finite) every proper
  subgroup lies in a maximal subgroup;
* `Subgroup.isCoatom_of_card`: in a finite group, a proper subgroup at least as large as every
  maximal subgroup containing it is maximal.
-/

namespace Subgroup

variable {G : Type*} [Group G]

theorem maximal_ne_top_iff {M : Subgroup G} :
    Maximal (· ∈ {H : Subgroup G | H ≠ ⊤}) M ↔ IsCoatom M := by
  constructor
  · rintro ⟨hM, hmax⟩
    refine ⟨hM, fun b hb => ?_⟩
    by_contra hbt
    exact absurd (hmax hbt hb.le) (not_le_of_gt hb)
  · rintro ⟨hM, hcoat⟩
    refine ⟨hM, fun y hy hle => ?_⟩
    rcases hle.lt_or_eq with hlt | rfl
    · exact absurd (hcoat y hlt) hy
    · exact le_rfl

theorem exists_isCoatom_le [IsCoatomic (Subgroup G)] {H : Subgroup G} (hH : H ≠ ⊤) :
    ∃ M : Subgroup G, IsCoatom M ∧ H ≤ M :=
  (IsCoatomic.eq_top_or_exists_le_coatom H).resolve_left hH

theorem isCoatom_of_card [Finite G] {M : Subgroup G} (hMt : M ≠ ⊤)
    (h : ∀ Co : Subgroup G, IsCoatom Co → M ≤ Co → Nat.card Co ≤ Nat.card M) : IsCoatom M := by
  obtain ⟨Co, hCo, hle⟩ := exists_isCoatom_le hMt
  rwa [eq_of_le_of_card_ge hle (h Co hCo hle)]

end Subgroup
