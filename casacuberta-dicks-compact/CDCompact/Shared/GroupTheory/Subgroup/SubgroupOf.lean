/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Group.Subgroup.Basic
import Mathlib.GroupTheory.Nilpotent

/-!
# Subgroups seen inside a subgroup

For subgroups `A, B, C` of `G`, `A.subgroupOf C` is `A ∩ C` as a subgroup of `C`.

* `Subgroup.subgroupOf_le_normalizer_subgroupOf`: `A ≤ N(B)` gives
  `A ∩ C ≤ N_C(B ∩ C)`.
* `Subgroup.le_map_subtype_subgroupOf`: `A ≤ B` and `A ≤ C` give `A ≤ B ∩ C`, written as the
  image of `B.subgroupOf C` in `G`.
* `Subgroup.eq_top_of_le_map_subtype`: a subgroup `N` of `C` whose image in `G` contains `C` is
  all of `C`.
* `Subgroup.isNilpotent_subgroupOf_of_le`: a nilpotent `A ≤ C` stays nilpotent inside `C`.
-/

namespace Subgroup

variable {M : Type*} [Group M]

theorem subgroupOf_le_normalizer_subgroupOf {A B : Subgroup M} (C : Subgroup M)
    (h : A ≤ Subgroup.normalizer (B : Set M)) :
    A.subgroupOf C ≤ Subgroup.normalizer ((B.subgroupOf C : Subgroup C) : Set C) := by
  intro g hg
  rw [Subgroup.mem_normalizer_iff]
  intro x
  simp only [Subgroup.mem_subgroupOf, Subgroup.coe_mul, Subgroup.coe_inv]
  exact Subgroup.mem_normalizer_iff.mp (h (Subgroup.mem_subgroupOf.mp hg)) x

theorem le_map_subtype_subgroupOf {A B C : Subgroup M} (hAC : A ≤ C) (hAB : A ≤ B) :
    A ≤ (B.subgroupOf C).map C.subtype := by
  rw [Subgroup.subgroupOf_map_subtype]
  exact le_inf hAB hAC

theorem eq_top_of_le_map_subtype {C : Subgroup M} {N : Subgroup C} (h : C ≤ N.map C.subtype) :
    N = ⊤ := by
  rw [eq_top_iff]
  rintro ⟨g, hg⟩ -
  obtain ⟨y, hy, hyg⟩ := h hg
  have hy' : y = ⟨g, hg⟩ := Subtype.ext hyg
  exact hy' ▸ hy

theorem isNilpotent_subgroupOf_of_le {A C : Subgroup M} (hAC : A ≤ C) [Group.IsNilpotent A] :
    Group.IsNilpotent (A.subgroupOf C) :=
  Group.nilpotent_of_surjective (Subgroup.subgroupOfEquivOfLe hAC).symm.toMonoidHom
    (Subgroup.subgroupOfEquivOfLe hAC).symm.surjective

end Subgroup
