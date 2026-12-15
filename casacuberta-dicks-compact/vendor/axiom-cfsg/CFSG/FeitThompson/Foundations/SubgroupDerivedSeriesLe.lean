/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Foundations/SubgroupDerivedSeriesLe.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Commutator.Basic

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {G : Type*} [Group G]

theorem map_derivedSeries_subtype_le (H : Subgroup G) (n : ℕ) :
    (Subgroup.derivedSeries H n).map H.subtype ≤ Subgroup.derivedSeries G n :=
  Subgroup.map_derivedSeries_le_derivedSeries H.subtype n

theorem map_derivedSeries_subtype_mono {H K : Subgroup G} (h : H ≤ K) (n : ℕ) :
    (Subgroup.derivedSeries H n).map H.subtype ≤ (Subgroup.derivedSeries K n).map K.subtype := by
  rw [← Subgroup.subtype_comp_inclusion h, ← Subgroup.map_map]
  exact Subgroup.map_mono (Subgroup.map_derivedSeries_le_derivedSeries _ n)

theorem Subgroup.derivedSeries_succ_le (n : ℕ) : Subgroup.derivedSeries G (n + 1) ≤ Subgroup.derivedSeries G n :=
  Subgroup.derivedSeries_antitone G (Nat.le_succ n)

end CFSG.FeitThompson
