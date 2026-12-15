/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/FittingMonoNormal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import Mathlib.GroupTheory.Nilpotent
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.NormalNilpotentInFitting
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
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Sylow
public import Mathlib.Order.Setoid.Partition
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

variable {G : Type*} [Group G] [Finite G]

theorem normal_map_subtype_fittingRaw {N : Subgroup G} (hN : N.Normal) :
    ((fittingRaw N).map N.subtype).Normal :=
  have : N.Normal := hN
  ConjAct.normal_of_characteristic_of_normal

theorem isNilpotent_map_subtype_fittingRaw (N : Subgroup G) :
    Group.IsNilpotent ((fittingRaw N).map N.subtype) :=
  Group.nilpotent_of_mulEquiv
    (Subgroup.equivMapOfInjective (fittingRaw N) N.subtype N.subtype_injective)

theorem map_subtype_fittingRaw_le_fittingRaw {N : Subgroup G} (hN : N.Normal) :
    (fittingRaw N).map N.subtype ≤ fittingRaw G :=
  le_fittingRaw_of_normal_of_isNilpotent (normal_map_subtype_fittingRaw hN)
    (isNilpotent_map_subtype_fittingRaw N)

theorem fittingRaw_le_subgroupOf_fittingRaw {N : Subgroup G} (hN : N.Normal) :
    fittingRaw N ≤ (fittingRaw G).subgroupOf N := fun _ hx =>
  map_subtype_fittingRaw_le_fittingRaw hN ⟨_, hx, rfl⟩

theorem subgroupOf_fittingRaw_le_fittingRaw (N : Subgroup G) :
    (fittingRaw G).subgroupOf N ≤ fittingRaw N := by
  have hnorm : ((fittingRaw G).subgroupOf N).Normal := inferInstance
  have hnil : Group.IsNilpotent ((fittingRaw G).subgroupOf N) := by
    have h : Group.IsNilpotent (((fittingRaw G).subgroupOf N).map N.subtype) := by
      apply isNilpotent_of_le_fittingRaw
      rw [Subgroup.subgroupOf_map_subtype]
      exact inf_le_left
    exact Group.nilpotent_of_mulEquiv
      (Subgroup.equivMapOfInjective _ N.subtype N.subtype_injective).symm
  exact le_fittingRaw_of_normal_of_isNilpotent hnorm hnil

theorem fittingRaw_eq_subgroupOf_fittingRaw {N : Subgroup G} (hN : N.Normal) :
    fittingRaw N = (fittingRaw G).subgroupOf N :=
  le_antisymm (fittingRaw_le_subgroupOf_fittingRaw hN) (subgroupOf_fittingRaw_le_fittingRaw N)

theorem map_subtype_fittingRaw_eq_inf {N : Subgroup G} (hN : N.Normal) :
    (fittingRaw N).map N.subtype = fittingRaw G ⊓ N := by
  rw [fittingRaw_eq_subgroupOf_fittingRaw hN, Subgroup.subgroupOf_map_subtype]

theorem fittingRaw_eq_top_of_le_fittingRaw {N : Subgroup G} (hN : N.Normal)
    (h : N ≤ fittingRaw G) : fittingRaw N = ⊤ := by
  rw [fittingRaw_eq_subgroupOf_fittingRaw hN, Subgroup.subgroupOf_eq_top]
  exact h

end

end CFSG.FeitThompson
