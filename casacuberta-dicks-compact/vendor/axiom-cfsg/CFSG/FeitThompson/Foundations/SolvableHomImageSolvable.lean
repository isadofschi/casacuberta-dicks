/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Foundations/SolvableHomImageSolvable.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).
public import Mathlib.GroupTheory.Solvable
import CFSG.FeitThompson.Foundations.DerivedSeriesImages
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.Tactic.Group

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {G K : Type*} [Group G] [Group K]

theorem isSolvable_range (f : G →* K) [Group.IsSolvable G] : Group.IsSolvable f.range := by
  obtain ⟨r, hr⟩ := Group.IsSolvable.solvable (G := G)
  refine (Group.isSolvable_def _).2 ⟨r, ?_⟩
  rw [Subgroup.derivedSeries_range_eq f r, hr, Subgroup.map_bot, Subgroup.bot_subgroupOf]

theorem isSolvable_map (f : G →* K) (H : Subgroup G) [Group.IsSolvable H] :
    Group.IsSolvable (H.map f) := by
  have := isSolvable_range (f.comp H.subtype)
  rwa [MonoidHom.range_comp, Subgroup.range_subtype] at this

end CFSG.FeitThompson
