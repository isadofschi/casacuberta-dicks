/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/OddOrder/WielandtComplementFixedPoints.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Solvable
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
import CFSG.FeitThompson.Local.CoprimeActionSelfCentralizingFixedPGroup
import CFSG.FeitThompson.Local.FixedOrderMultiplicativityNormal
import CFSG.FeitThompson.Local.FrobeniusWielandtFixedPointOrder
import CFSG.FeitThompson.Local.WielandtFixedPointOrderSolvable
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.Positivity.Finset

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {A K : Type*} [Group A] [Group K] {U W : Subgroup A}

theorem fixedPoints_range_le_fixedPoints_comp_subtype (ρ : A →* MulAut K) (B : Subgroup A) :
    FixedPoints.subgroup ρ.range K ≤ FixedPoints.subgroup (ρ.comp B.subtype).range K := by
  intro v hv
  rw [mem_fixedPoints_comp_subtype_iff]
  exact fun b _ => (mem_fixedPoints_range_iff ρ).mp hv b

section Main

variable [Finite A] [Finite K] [Group.IsSolvable A] [Group.IsSolvable K]

theorem fixedPoints_comp_subtype_ne_bot_of_ne_top (ρ : A →* MulAut K)
    (hcop : (Nat.card A).Coprime (Nat.card K)) (hU : U.Normal)
    (hUW : Subgroup.IsComplement' U W)
    (hC : ∀ w ∈ W, w ≠ 1 → U ⊓ Subgroup.centralizer {w} = ⊥)
    (hUne : FixedPoints.subgroup (ρ.comp U.subtype).range K ≠ ⊤) :
    FixedPoints.subgroup (ρ.comp W.subtype).range K ≠ ⊥ := by
  intro hW
  have hA : FixedPoints.subgroup ρ.range K = ⊥ :=
    le_bot_iff.mp (hW ▸ fixedPoints_range_le_fixedPoints_comp_subtype ρ W)
  have key := natCard_mul_natCard_fixedPoints_range_pow_natCard_eq ρ hcop hU hUW hC
  rw [hA, hW, Subgroup.card_bot, one_pow, mul_one, mul_one] at key
  exact hUne (Subgroup.eq_top_of_card_eq _ key.symm)

theorem exists_ne_one_fixed_of_exists_not_fixed (ρ : A →* MulAut K)
    (hcop : (Nat.card A).Coprime (Nat.card K)) (hU : U.Normal)
    (hUW : Subgroup.IsComplement' U W)
    (hC : ∀ w ∈ W, w ≠ 1 → U ⊓ Subgroup.centralizer {w} = ⊥)
    (hUne : ∃ v : K, ¬ ∀ b ∈ U, ρ b v = v) :
    ∃ v : K, v ≠ 1 ∧ ∀ b ∈ W, ρ b v = v := by
  have hUne' : FixedPoints.subgroup (ρ.comp U.subtype).range K ≠ ⊤ := by
    obtain ⟨v, hv⟩ := hUne
    intro h
    exact hv ((mem_fixedPoints_comp_subtype_iff ρ U).mp (h ▸ Subgroup.mem_top v))
  obtain ⟨v, hv, hv1⟩ := (Subgroup.nontrivial_iff_exists_ne_one _).mp
    ((Subgroup.nontrivial_iff_ne_bot _).mpr
      (fixedPoints_comp_subtype_ne_bot_of_ne_top ρ hcop hU hUW hC hUne'))
  exact ⟨v, hv1, (mem_fixedPoints_comp_subtype_iff ρ W).mp hv⟩

end Main

end CFSG.FeitThompson
