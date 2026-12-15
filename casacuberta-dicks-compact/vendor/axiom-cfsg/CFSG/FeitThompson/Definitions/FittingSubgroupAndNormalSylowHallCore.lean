/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Definitions/FittingSubgroupAndNormalSylowHallCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.NormalNilpotentInFitting
import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

variable {X : Type*} [Group X] [Finite X]

theorem isGreatest_fittingRaw (X : Type*) [Group X] [Finite X] :
    IsGreatest {N : Subgroup X | N.Normal ∧ Group.IsNilpotent N} (fittingRaw X) :=
  ⟨⟨fittingRaw_normal X, fittingRaw_isNilpotent X⟩,
    fun _ h => le_fittingRaw_of_normal_of_isNilpotent h.1 h.2⟩

theorem eq_fittingRaw_of_isGreatest {N : Subgroup X}
    (h : IsGreatest {N : Subgroup X | N.Normal ∧ Group.IsNilpotent N} N) : N = fittingRaw X :=
  h.unique (isGreatest_fittingRaw X)

theorem hallCore_eq_fittingRaw_iff :
    hallCore X = fittingRaw X ↔ Nat.Coprime (Nat.card (fittingRaw X)) (fittingRaw X).index :=
  ⟨fun h => h ▸ coprime_natCard_index_hallCore, fun h =>
    le_antisymm hallCore_le_fittingRaw
      (le_hallCore_of_normal_of_isNilpotent_of_coprime (fittingRaw_normal X)
        (fittingRaw_isNilpotent X) h)⟩

end

end CFSG.FeitThompson
