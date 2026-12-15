/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/OddOrder/PConfigComplementCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] [Finite G] {M E W₁ W₂ : Subgroup G}

namespace IsWitnessedPConfiguration

theorem le_centralizer_W₁ (hc : IsWitnessedPConfiguration M E W₁ W₂) :
    W₂ ≤ centralizer (W₁ : Set G) := fun _x hx =>
  mem_centralizer_iff.2 fun _y hy => (hc.commute_W₁_W₂ hy hx).eq

theorem inf_centralizer_W₁_eq_W₂ (hc : IsWitnessedPConfiguration M E W₁ W₂) :
    (⁅M, M⁆ : Subgroup G) ⊓ centralizer (W₁ : Set G) = W₂ := by
  obtain ⟨w, hw, _, hcw⟩ := hc.exists_inf_centralizer_eq_W₂
  refine le_antisymm ?_
    (le_inf (hc.le_hallCore_W₂.trans hc.hallCore_le_commutator) hc.le_centralizer_W₁)
  calc (⁅M, M⁆ : Subgroup G) ⊓ centralizer (W₁ : Set G)
      ≤ (⁅M, M⁆ : Subgroup G) ⊓ centralizer {w} :=
        inf_le_inf_left _ (centralizer_le (by simpa using hw))
    _ = W₂ := hcw

theorem mem_W₂_iff_of_mem_commutator (hc : IsWitnessedPConfiguration M E W₁ W₂) {x : G}
    (hx : x ∈ (⁅M, M⁆ : Subgroup G)) :
    x ∈ W₂ ↔ ∀ w ∈ W₁, w * x = x * w := by
  rw [← hc.inf_centralizer_W₁_eq_W₂, mem_inf]
  simp [hx, mem_centralizer_iff]

end IsWitnessedPConfiguration

theorem IsPConfigurationIIToIV.inf_centralizer_W₁_eq_W₂
    (hc : IsPConfigurationIIToIV M E W₁ W₂) :
    (⁅M, M⁆ : Subgroup G) ⊓ centralizer (W₁ : Set G) = W₂ :=
  hc.isWitnessedPConfiguration.inf_centralizer_W₁_eq_W₂

end

end CFSG.FeitThompson
