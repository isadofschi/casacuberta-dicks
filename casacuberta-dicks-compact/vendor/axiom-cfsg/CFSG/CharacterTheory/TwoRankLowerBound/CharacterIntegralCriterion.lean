/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CharacterIntegralCriterion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.InductionPairing
public import CFSG.CharacterTheory.TwoRankLowerBound.RootInduction
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.VirtualPairingIntegral
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem virtualCharacter_iff_integer_basis_pairings {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (function : G → ℂ)
    (hclass : ∀ element conjugator : G, function (conjugator * element * conjugator⁻¹) = function element) :
    function ∈ virtualCharacters G ↔
      ∀ label, ∃ integer : ℤ, characterPairing function (basis.representation label).character = integer := by
  constructor
  · intro hvirtual label
    exact characterPairing_virtual_irreducible_integer function hvirtual (basis.representation label)
      (basis.irreducible label)
  · intro hpairings
    choose coefficient hcoefficient using hpairings
    have hexpansion : function = ∑ label, coefficient label • (basis.representation label).character := by
      funext element
      simp only [Finset.sum_apply, Pi.smul_apply]
      simpa only [zsmul_eq_mul, hcoefficient] using
        finiteIrreducibleCharacterBasis_reconstruction basis function hclass element
    rw [hexpansion]
    apply Submodule.sum_mem
    intro label _
    exact Submodule.smul_mem _ (coefficient label) (character_mem_virtualCharacters _)

theorem characterPairing_comm {G : Type*} [Group G] [Fintype G] (left right : G → ℂ) :
    characterPairing left right = characterPairing right left := by
  unfold characterPairing
  congr 1
  apply Fintype.sum_equiv (Equiv.inv G)
  intro element
  simp only [Equiv.inv_apply, inv_inv, mul_comm]

theorem characterPairing_inducedFunction_right {G : Type*} [Group G] [Fintype G]
    (subgroup : Subgroup G) (function : subgroup → ℂ) (classFunction : G → ℂ)
    (hclass : ∀ element conjugator : G,
      classFunction (conjugator * element * conjugator⁻¹) = classFunction element) :
    characterPairing classFunction (inducedFunction subgroup function) =
      characterPairing (fun element : subgroup => classFunction element) function := by
  rw [characterPairing_comm, characterPairing_inducedFunction_left subgroup function classFunction hclass,
    characterPairing_comm]

theorem inducedFunction_projection_formula {G : Type*} [Group G] [Fintype G]
    (subgroup : Subgroup G) (function : subgroup → ℂ) (classFunction : G → ℂ)
    (hclass : ∀ element conjugator : G,
      classFunction (conjugator * element * conjugator⁻¹) = classFunction element) :
    classFunction * inducedFunction subgroup function =
      inducedFunction subgroup (fun member => classFunction member * function member) := by
  funext element
  simp only [Pi.mul_apply, inducedFunction]
  rw [← mul_assoc, mul_comm (classFunction element), mul_assoc, Finset.mul_sum]
  congr 1
  apply Finset.sum_congr rfl
  intro conjugator _
  split_ifs with hmember
  · have hequal := hclass element conjugator⁻¹
    simp only [inv_inv] at hequal
    rw [hequal]
  · simp only [mul_zero]

end CFSG.TwoRankLowerBound.Helpers
