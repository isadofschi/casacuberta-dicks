/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Foundations/SolvablePerfectTrivial.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import Mathlib.GroupTheory.IsPerfect

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open Group _root_.Subgroup

variable (G : Type*) [Group G]

theorem Subgroup.derivedSeries_eq_top_of_commutator_eq_top (h : _root_.commutator G = ⊤) (n : ℕ) :
    Subgroup.derivedSeries G n = ⊤ := by
  induction n with
  | zero => exact Subgroup.derivedSeries_zero G
  | succ n ih => rw [Subgroup.derivedSeries_succ, ih, ← _root_.commutator_def, h]

theorem subsingleton_of_isSolvable_of_commutator_eq_top [Group.IsSolvable G]
    (h : _root_.commutator G = ⊤) : Subsingleton G := by
  rw [← not_nontrivial_iff_subsingleton]
  intro _
  have : Group.IsPerfect G := Group.isPerfect_def.mpr h
  exact Group.IsPerfect.not_isSolvable G ‹Group.IsSolvable G›

theorem top_eq_bot_of_isSolvable_of_commutator_eq_top [Group.IsSolvable G]
    (h : _root_.commutator G = ⊤) : (⊤ : Subgroup G) = ⊥ := by
  have := subsingleton_of_isSolvable_of_commutator_eq_top G h
  exact Subsingleton.elim _ _

end CFSG.FeitThompson
