/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/BrauerMismatchTrace.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerBimoduleReduction
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerEqualPrimaryTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerNonconjugateTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
public import CFSG.CharacterTheory.TwoRankLowerBound.LeftTranslationBimoduleTransport
public import CFSG.CharacterTheory.TwoRankLowerBound.SubgroupCoefficientProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.TwoSidedPermutation
public import CFSG.CharacterTheory.TwoRankLowerBound.TwoSidedSectionTrace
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem subgroupBimodule_mismatch_section_trace_zero {ring group : Type*}
    [CommRing ring] [IsDomain ring] [IsLocalRing ring] [Group group] [Fintype group]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (rightPrimary leftPrimary leftRegular : group)
    (rightRegular : Subgroup.centralizer (Subgroup.zpowers rightPrimary : Set group))
    (leftExponent rightExponent : ℕ)
    (hleftPrimary : orderOf leftPrimary ∣ prime ^ leftExponent)
    (hrightPrimary : orderOf rightPrimary ∣ prime ^ rightExponent)
    (hleftCommute : Commute leftPrimary leftRegular)
    (period : ℕ) (periodUnit root : ringˣ) (hunit : (periodUnit : ring) = period)
    (hroot : IsPrimitiveRoot (root : ring) period)
    (hleftPeriod : leftRegular ^ period = 1) (hrightPeriod : rightRegular.val ^ period = 1)
    (left : MonoidAlgebra ring group)
    (right : MonoidAlgebra ring (Subgroup.centralizer (Subgroup.zpowers rightPrimary : Set group)))
    (hleft : ∀ element : group, Commute left (MonoidAlgebra.single element 1))
    (hright : ∀ element : Subgroup.centralizer (Subgroup.zpowers rightPrimary : Set group),
      Commute right (MonoidAlgebra.single element 1))
    (hleftIdempotent : IsIdempotentElem left) (hrightIdempotent : IsIdempotentElem right)
    (hzero : MonoidAlgebra.mapRingHom (Subgroup.centralizer (Subgroup.zpowers rightPrimary : Set group))
      (IsLocalRing.residue ring)
      (subgroupCoefficientProjection (Subgroup.centralizer (Subgroup.zpowers rightPrimary : Set group)) left * right) = 0) :
    LinearMap.trace ring (MonoidAlgebra ring group)
      (subgroupBimoduleProjection (Subgroup.centralizer (Subgroup.zpowers rightPrimary : Set group)) left right *
        Representation.ofMulAction ring (Equiv.Perm group) group
          (groupTwoSidedPermutationHom group (leftPrimary * leftRegular, rightPrimary * rightRegular.val))) = 0 := by
  by_cases hconjugate : IsConj rightPrimary leftPrimary
  · obtain ⟨conjugator, hconjugator⟩ := isConj_iff.mp hconjugate
    let conjugated := (MulAut.conj conjugator⁻¹) leftRegular
    have hprimaryTransport : (MulAut.conj conjugator⁻¹) leftPrimary = rightPrimary := by
      rw [← hconjugator]
      change conjugator⁻¹ * (conjugator * rightPrimary * conjugator⁻¹) * (conjugator⁻¹)⁻¹ = rightPrimary
      group
    have hcommute : Commute rightPrimary conjugated := by
      have hequal := hleftCommute.map (MulAut.conj conjugator⁻¹)
      rw [hprimaryTransport] at hequal
      exact hequal
    have hperiod : conjugated ^ period = 1 := by
      change ((MulAut.conj conjugator⁻¹) leftRegular) ^ period = 1
      rw [← map_pow, hleftPeriod, map_one]
    have hregularPeriod : (groupTwoSidedPermutationHom group (conjugated, rightRegular.val)) ^ period = 1 := by
      rw [groupTwoSidedPermutation_power, hperiod, hrightPeriod]
      exact map_one (groupTwoSidedPermutationHom group)
    have htrace := brauerBimodule_equal_primary_trace_zero prime rightPrimary rightExponent hrightPrimary
      left right hleft hright hleftIdempotent hrightIdempotent hzero conjugated rightRegular
      hcommute period periodUnit root hunit hroot hregularPeriod
    have htransport := subgroupBimodule_twoSided_trace_conjugate_left
      (Subgroup.centralizer (Subgroup.zpowers rightPrimary : Set group)) left right hleft
      (leftPrimary * leftRegular) (rightPrimary * rightRegular.val) conjugator⁻¹
    have hproduct : conjugator⁻¹ * (leftPrimary * leftRegular) * (conjugator⁻¹)⁻¹ =
        rightPrimary * conjugated := by
      change (MulAut.conj conjugator⁻¹) (leftPrimary * leftRegular) = rightPrimary * conjugated
      rw [map_mul, hprimaryTransport]
    rw [hproduct] at htransport
    exact htransport.symm.trans htrace
  · have hregularPeriod : (groupTwoSidedPermutationHom group (leftRegular, rightRegular.val)) ^ period = 1 := by
      rw [groupTwoSidedPermutation_power, hleftPeriod, hrightPeriod]
      exact map_one (groupTwoSidedPermutationHom group)
    exact subgroupBimodule_nonconjugate_primary_trace_zero prime rightPrimary leftPrimary leftRegular rightRegular
      leftExponent rightExponent hleftPrimary hrightPrimary hleftCommute
      (fun hequal => hconjugate hequal.symm) period periodUnit root hunit hroot hregularPeriod
      left right hleft hright hleftIdempotent hrightIdempotent

end CFSG.TwoRankLowerBound.Helpers
