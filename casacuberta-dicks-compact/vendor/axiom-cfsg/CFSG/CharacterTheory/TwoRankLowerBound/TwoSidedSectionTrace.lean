/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/TwoSidedSectionTrace.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CentralSummandBimoduleTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationCoefficientExtension
public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationCoefficientRing
public import CFSG.CharacterTheory.TwoRankLowerBound.TwoSidedPermutation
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

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem groupTwoSidedPermutation_power {group : Type*} [Group group] (left right : group) (exponent : ℕ) :
    (groupTwoSidedPermutationHom group (left, right)) ^ exponent =
      groupTwoSidedPermutationHom group (left ^ exponent, right ^ exponent) := by
  rw [← map_pow]
  rfl

theorem groupTwoSidedPermutation_no_fixedpoint {group : Type*} [Group group]
    (left right : group) (hnotconjugate : ¬ IsConj left right) (element : group) :
    groupTwoSidedPermutationHom group (left, right) element ≠ element := by
  intro hequal
  change left * element * right⁻¹ = element at hequal
  have hconjugate : left = element * right * element⁻¹ := by
    calc
      _ = (left * element * right⁻¹) * right * element⁻¹ := by group
      _ = _ := by rw [hequal]
  exact hnotconjugate ((isConj_iff.mpr ⟨element, hconjugate.symm⟩).symm)

theorem groupTwoSidedPermutation_prime_power_order {group : Type*} [Group group] [Finite group]
    (prime : ℕ) (hprime : prime.Prime) (left right : group) (leftExponent rightExponent : ℕ)
    (hleft : orderOf left ∣ prime ^ leftExponent) (hright : orderOf right ∣ prime ^ rightExponent) :
    ∃ exponent : ℕ, orderOf (groupTwoSidedPermutationHom group (left, right)) = prime ^ exponent := by
  have hleftPower : left ^ (prime ^ max leftExponent rightExponent) = 1 :=
    orderOf_dvd_iff_pow_eq_one.mp (hleft.trans (Nat.pow_dvd_pow prime (Nat.le_max_left _ _)))
  have hrightPower : right ^ (prime ^ max leftExponent rightExponent) = 1 :=
    orderOf_dvd_iff_pow_eq_one.mp (hright.trans (Nat.pow_dvd_pow prime (Nat.le_max_right _ _)))
  have hperiod : (groupTwoSidedPermutationHom group (left, right)) ^ (prime ^ max leftExponent rightExponent) = 1 := by
    rw [groupTwoSidedPermutation_power, hleftPower, hrightPower]
    exact map_one (groupTwoSidedPermutationHom group)
  obtain ⟨exponent, _, horder⟩ := (Nat.dvd_prime_pow hprime).mp (orderOf_dvd_of_pow_eq_one hperiod)
  exact ⟨exponent, horder⟩

theorem groupTwoSidedPermutation_complement_period {group : Type*} [Group group] [Finite group]
    (left right : group) :
    (groupTwoSidedPermutationHom group (left, right)) ^ (orderOf left * orderOf right) = 1 := by
  rw [groupTwoSidedPermutation_power]
  have hleft : left ^ (orderOf left * orderOf right) = 1 := by
    rw [pow_mul, pow_orderOf_eq_one, one_pow]
  have hright : right ^ (orderOf left * orderOf right) = 1 := by
    rw [pow_mul', pow_orderOf_eq_one, one_pow]
  rw [hleft, hright]
  exact map_one (groupTwoSidedPermutationHom group)

theorem complex_local_central_idempotent_section_trace_zero {group : Type*} [Group group] [Fintype group]
    (ring : Subring ℂ) [IsLocalRing ring] (prime : ℕ) [Fact prime.Prime]
    [CharP (IsLocalRing.ResidueField ring) prime]
    (coefficient : MonoidAlgebra ℂ group) (hintegral : ∀ element, coefficient.coeff element ∈ ring)
    (hcentral : ∀ other, Commute coefficient other) (hidempotent : IsIdempotentElem coefficient)
    (leftPrimary rightPrimary leftRegular rightRegular : group) (leftExponent rightExponent : ℕ)
    (hleftPrimary : orderOf leftPrimary ∣ prime ^ leftExponent)
    (hrightPrimary : orderOf rightPrimary ∣ prime ^ rightExponent)
    (hleftRegular : Nat.Coprime prime (orderOf leftRegular))
    (hrightRegular : Nat.Coprime prime (orderOf rightRegular))
    (hleftCommute : Commute leftPrimary leftRegular) (hrightCommute : Commute rightPrimary rightRegular)
    (hnotconjugate : ¬ IsConj leftPrimary rightPrimary)
    (hroots : ∀ root : ℂ, root ^ (orderOf leftRegular * orderOf rightRegular) = 1 → root ∈ ring) :
    LinearMap.trace ℂ (MonoidAlgebra ℂ group)
      (groupAlgebraTwoSidedOperator coefficient (leftPrimary * leftRegular) (rightPrimary * rightRegular)) = 0 := by
  let integralCoefficient := liftGroupAlgebraCoefficients ring coefficient hintegral
  have hembedding := liftGroupAlgebraCoefficients_map ring coefficient hintegral
  have hintegralCentral : ∀ other, Commute integralCoefficient other := by
    intro other
    apply groupAlgebraCoefficientEmbedding_injective ring
    rw [map_mul, map_mul, hembedding]
    exact (hcentral _).eq
  have hintegralIdempotent : IsIdempotentElem integralCoefficient := by
    change integralCoefficient * integralCoefficient = integralCoefficient
    apply groupAlgebraCoefficientEmbedding_injective ring
    rw [map_mul, hembedding]
    exact hidempotent.eq
  let projection := Algebra.lmul ring (MonoidAlgebra ring group) integralCoefficient
  let primary := groupTwoSidedPermutationHom group (leftPrimary, rightPrimary)
  let complement := groupTwoSidedPermutationHom group (leftRegular, rightRegular)
  obtain ⟨exponent, hprimaryOrder⟩ := groupTwoSidedPermutation_prime_power_order prime Fact.out
    leftPrimary rightPrimary leftExponent rightExponent hleftPrimary hrightPrimary
  have hparts : Commute primary complement :=
    (Commute.prod hleftCommute hrightCommute).map (groupTwoSidedPermutationHom group)
  have htrace := complex_local_cyclicPermutation_summand_trace_zero ring prime primary complement exponent
    hprimaryOrder (groupTwoSidedPermutation_no_fixedpoint leftPrimary rightPrimary hnotconjugate)
    hparts (orderOf leftRegular * orderOf rightRegular)
    (Nat.mul_pos (orderOf_pos leftRegular) (orderOf_pos rightRegular))
    ((Fact.out : prime.Prime).coprime_iff_not_dvd.mp (hleftRegular.mul_right hrightRegular))
    (groupTwoSidedPermutation_complement_period leftRegular rightRegular) hroots projection
    (by
      change projection * projection = projection
      rw [← map_mul]
      exact congrArg (Algebra.lmul ring (MonoidAlgebra ring group)) hintegralIdempotent.eq)
    (central_groupAlgebra_projection_commute_twoSided integralCoefficient hintegralCentral leftPrimary rightPrimary)
    (central_groupAlgebra_projection_commute_twoSided integralCoefficient hintegralCentral leftRegular rightRegular)
  have hproduct : complement * primary = groupTwoSidedPermutationHom group
      (leftPrimary * leftRegular, rightPrimary * rightRegular) := by
    rw [hparts.eq.symm, ← map_mul]
    rfl
  change LinearMap.trace ℂ (MonoidAlgebra ℂ group)
    (permutationCoefficientExtension ring.subtype
      (Algebra.lmul ring (MonoidAlgebra ring group) integralCoefficient) *
      Representation.ofMulAction ℂ (Equiv.Perm group) group (complement * primary)) = 0 at htrace
  rw [permutationCoefficientExtension_leftMultiplication, hembedding, hproduct,
    groupTwoSidedPermutation_representation, ← mul_assoc] at htrace
  exact htrace

end CFSG.TwoRankLowerBound.Helpers
