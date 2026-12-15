/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OddAutomorphismMaximalPlaneDerivedPrimePower.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
import CFSG.FeitThompson.Foundations.HomPreservesGeneratedCommutators
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.FixedLineCharacteristicChainPrimeFactors
import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.HighRankMaximalPlaneCommutatorPrimePower
import CFSG.FeitThompson.Local.OddRankTwoAutomorphismDerivedPrimePower
import CFSG.FeitThompson.Local.RankTwoAutomorphismLinearQuotient
import CFSG.FeitThompson.Local.SecondCenterPlaneCharacteristicCentralizer
import CFSG.FeitThompson.Local.SecondCenterTorsionNoncyclic
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {p n : ℕ} {R : Type*} [Group R]

theorem isPGroup_commutator_subgroup_of_odd_aut_of_isCyclic_or_maximal_plane [Finite R]
    (hp : p.Prime) (hodd : Odd p) (hRp : IsPGroup p R)
    (halt : IsCyclic R ∨
      ∃ E : Subgroup R, Maximal (IsElementaryAbelian p) E ∧ Nat.card E = p ^ 2)
    {B : Subgroup (MulAut R)} (hB : Odd (Nat.card B)) :
    IsPGroup p ↥(⁅B, B⁆ : Subgroup (MulAut R)) := by
  by_cases hrank : elementaryAbelianPRank p R ≤ 2
  · exact isPGroup_commutator_subgroup_of_odd_aut_of_elementaryAbelianPRank_le_two hp hodd hRp
      hrank hB
  · have hrank3 : 3 ≤ elementaryAbelianPRank p R := by omega
    rcases halt with hcyc | ⟨E, hE, hplane⟩
    · exact absurd hcyc (not_isCyclic_of_three_le_elementaryAbelianPRank hp hrank3)
    · exact isPGroup_commutator_of_maximal_plane hp hodd hRp
        (maximal_isElementaryAbelian_iff_maximal.1 hE) hplane hrank3 B

theorem isPGroup_commutator_of_odd_aut_of_isCyclic_or_maximal_plane [Finite R] (hp : p.Prime)
    (hodd : Odd p) (hRp : IsPGroup p R)
    (halt : IsCyclic R ∨
      ∃ E : Subgroup R, Maximal (IsElementaryAbelian p) E ∧ Nat.card E = p ^ 2)
    {B : Subgroup (MulAut R)} (hB : Odd (Nat.card B)) :
    IsPGroup p ↥(_root_.commutator ↥B) := by
  have h := isPGroup_commutator_subgroup_of_odd_aut_of_isCyclic_or_maximal_plane hp hodd hRp halt hB
  rw [← Subgroup.map_subtype_commutator] at h
  exact h.of_equiv
    ((_root_.commutator ↥B).equivMapOfInjective B.subtype B.subtype_injective).symm

theorem isPGroup_closure_setOf_inv_mul_inv_mul_mul_of_odd_aut_of_isCyclic_or_maximal_plane
    [Finite R] (hp : p.Prime) (hodd : Odd p) (hRp : IsPGroup p R)
    (halt : IsCyclic R ∨
      ∃ E : Subgroup R, Maximal (IsElementaryAbelian p) E ∧ Nat.card E = p ^ 2)
    {B : Subgroup (MulAut R)} (hB : Odd (Nat.card B)) :
    IsPGroup p ↥(Subgroup.closure {g : MulAut R | ∃ x ∈ B, ∃ y ∈ B, x⁻¹ * y⁻¹ * x * y = g}) := by
  rw [closure_setOf_inv_mul_inv_mul_mul]
  exact isPGroup_commutator_subgroup_of_odd_aut_of_isCyclic_or_maximal_plane hp hodd hRp halt hB

theorem exists_natCard_commutator_eq_pow_of_odd_aut_of_isCyclic_or_maximal_plane (hp : p.Prime)
    (hodd : Odd p) (hcard : Nat.card R = p ^ n)
    (halt : IsCyclic R ∨
      ∃ E : Subgroup R, Maximal (IsElementaryAbelian p) E ∧ Nat.card E = p ^ 2)
    {B : Subgroup (MulAut R)} (hB : Odd (Nat.card B)) :
    ∃ a : ℕ, Nat.card ↥(⁅B, B⁆ : Subgroup (MulAut R)) = p ^ a := by
  have := Fact.mk hp
  have : Finite R := Nat.finite_of_card_ne_zero (by rw [hcard]; exact pow_ne_zero _ hp.pos.ne')
  exact IsPGroup.iff_card.1 (isPGroup_commutator_subgroup_of_odd_aut_of_isCyclic_or_maximal_plane
    hp hodd (IsPGroup.of_card hcard) halt hB)

end

end CFSG.FeitThompson
