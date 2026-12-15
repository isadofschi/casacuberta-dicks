/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Foundations/SolvableExtensionNormalQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import Mathlib.GroupTheory.Solvable
import CFSG.FeitThompson.Foundations.DerivedSeriesShift
import CFSG.FeitThompson.Foundations.SubgroupDerivedSeriesLe
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.Tactic.Group

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {G : Type*} [Group G]

theorem Subgroup.derivedSeries_le_of_derivedSeries_quotient_eq_bot (N : Subgroup G) [N.Normal] {s : ℕ}
    (hs : Subgroup.derivedSeries (G ⧸ N) s = ⊥) : Subgroup.derivedSeries G s ≤ N := by
  rw [← QuotientGroup.ker_mk' N, ← Subgroup.map_eq_bot_iff,
    Subgroup.map_derivedSeries_eq (QuotientGroup.mk'_surjective N) s]
  exact hs

theorem Subgroup.derivedSeries_add_eq_bot (N : Subgroup G) [N.Normal] {r s : ℕ}
    (hr : Subgroup.derivedSeries N r = ⊥) (hs : Subgroup.derivedSeries (G ⧸ N) s = ⊥) :
    Subgroup.derivedSeries G (r + s) = ⊥ := by
  have hle : Subgroup.derivedSeries G s ≤ N :=
    Subgroup.derivedSeries_le_of_derivedSeries_quotient_eq_bot N hs
  have h := map_derivedSeries_subtype_mono hle r
  rw [hr, Subgroup.map_bot] at h
  rw [add_comm, ← map_subtype_derivedSeries_derivedSeries G s r]
  exact le_bot_iff.mp h

theorem isSolvable_of_normal_of_quotient (N : Subgroup G) [N.Normal] [Group.IsSolvable N]
    [Group.IsSolvable (G ⧸ N)] : Group.IsSolvable G := by
  obtain ⟨r, hr⟩ := Group.IsSolvable.solvable (G := N)
  obtain ⟨s, hs⟩ := Group.IsSolvable.solvable (G := G ⧸ N)
  exact (Group.isSolvable_def G).2 ⟨r + s, Subgroup.derivedSeries_add_eq_bot N hr hs⟩

end CFSG.FeitThompson

