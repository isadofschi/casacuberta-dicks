/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/OddOrder/PairOrientationByFactorOrder.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.OddOrder.CyclicDirectProductCoprimeFactors
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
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
public import Mathlib.Data.Nat.Choose.Basic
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] [Finite G] {S T W₁ W₂ : Subgroup G}

namespace IsTypePPair

theorem coprime_natCard (h : IsTypePPair S T W₁ W₂) :
    (Nat.card W₁).Coprime (Nat.card W₂) := by
  have : IsCyclic (W₁ ⊔ W₂ : Subgroup G) := h.isCyclic_sup
  have hinf : W₁.subgroupOf (W₁ ⊔ W₂) ⊓ W₂.subgroupOf (W₁ ⊔ W₂) = ⊥ := by
    rw [Subgroup.subgroupOf, Subgroup.subgroupOf, ← Subgroup.comap_inf, h.inf_W₁_W₂]
    simp
  have hco := coprime_natCard_of_inf_eq_bot hinf
  rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe (le_sup_left : W₁ ≤ W₁ ⊔ W₂)).toEquiv,
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe (le_sup_right : W₂ ≤ W₁ ⊔ W₂)).toEquiv] at hco

theorem natCard_ne (h : IsTypePPair S T W₁ W₂) : Nat.card W₁ ≠ Nat.card W₂ := fun he =>
  h.ne_bot_left (Subgroup.card_eq_one.mp (by simpa [Nat.Coprime, ← he] using h.coprime_natCard))

theorem isTypePPair_and_natCard_lt_or_swap (h : IsTypePPair S T W₁ W₂) :
    (IsTypePPair S T W₁ W₂ ∧ Nat.card W₁ < Nat.card W₂) ∨
      (IsTypePPair T S W₂ W₁ ∧ Nat.card W₂ < Nat.card W₁) :=
  (lt_or_gt_of_ne h.natCard_ne).imp (fun hlt => ⟨h, hlt⟩) fun hlt => ⟨h.symm, hlt⟩

theorem wlog_natCard_lt {P : Subgroup G → Subgroup G → Subgroup G → Subgroup G → Prop}
    (h : IsTypePPair S T W₁ W₂)
    (hswap : ∀ A B C D : Subgroup G, P B A D C → P A B C D)
    (hP : ∀ A B C D : Subgroup G, IsTypePPair A B C D → Nat.card C < Nat.card D → P A B C D) :
    P S T W₁ W₂ :=
  match h.isTypePPair_and_natCard_lt_or_swap with
  | .inl ⟨h', hlt⟩ => hP S T W₁ W₂ h' hlt
  | .inr ⟨h', hlt⟩ => hswap S T W₁ W₂ (hP T S W₂ W₁ h' hlt)

end IsTypePPair

end

end CFSG.FeitThompson
