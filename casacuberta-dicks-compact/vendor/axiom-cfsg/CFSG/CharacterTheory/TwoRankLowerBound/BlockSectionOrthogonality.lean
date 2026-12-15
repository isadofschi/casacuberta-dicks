/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/BlockSectionOrthogonality.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralSummandBimoduleTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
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
public import Mathlib.RingTheory.Ideal.NatInt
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

theorem localizedComplexIntegerRing_residue_charP (ideal : Ideal ComplexAlgebraicIntegers)
    [ideal.IsMaximal] (prime : ℕ) [Fact prime.Prime]
    [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime] :
    CharP (IsLocalRing.ResidueField (localizedComplexIntegerRing ideal)) prime := by
  apply (CharP.charP_iff_prime_eq_zero (Fact.out : prime.Prime)).mpr
  have hnotunit : ¬ IsUnit (prime : localizedComplexIntegerRing ideal) := by
    intro hunit
    have hresidue := (localizedComplexIntegerResidue_isUnit_iff ideal _).mp hunit
    rw [map_natCast] at hresidue
    exact hresidue (CharP.cast_eq_zero_iff (ComplexAlgebraicIntegers ⧸ ideal) prime prime |>.mpr (dvd_refl prime))
  have hzero : IsLocalRing.residue (localizedComplexIntegerRing ideal)
      (prime : localizedComplexIntegerRing ideal) = 0 := by
    exact Classical.not_not.mp
      (mt (IsLocalRing.residue_ne_zero_iff_isUnit _).mp hnotunit)
  simpa only [map_natCast] using hzero

theorem rootOfUnity_mem_localizedComplexIntegerRing (ideal : Ideal ComplexAlgebraicIntegers)
    [ideal.IsPrime] (period : ℕ) (hpositive : 0 < period) (root : ℂ) (hroot : root ^ period = 1) :
    root ∈ localizedComplexIntegerRing ideal :=
  complexAlgebraicInteger_mem_localized_ring ideal
    ⟨root, rootOfUnity_mem_complexAlgebraicIntegers root period hpositive hroot⟩

theorem admissible_character_section_column_orthogonality {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group) (ideal : Ideal ComplexAlgebraicIntegers)
    [ideal.IsMaximal] (prime : ℕ) [Fact prime.Prime]
    [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime] (support : Finset basis.index)
    (hadmissible : characterSubsetAdmissible basis (localizedComplexIntegerRing ideal) support)
    (leftPrimary rightPrimary leftRegular rightRegular : group) (leftExponent rightExponent : ℕ)
    (hleftPrimary : orderOf leftPrimary ∣ prime ^ leftExponent)
    (hrightPrimary : orderOf rightPrimary ∣ prime ^ rightExponent)
    (hleftRegular : Nat.Coprime prime (orderOf leftRegular))
    (hrightRegular : Nat.Coprime prime (orderOf rightRegular))
    (hleftCommute : Commute leftPrimary leftRegular) (hrightCommute : Commute rightPrimary rightRegular)
    (hnotconjugate : ¬ IsConj leftPrimary rightPrimary) :
    (∑ label ∈ support, (basis.representation label).character (leftPrimary * leftRegular) *
      (basis.representation label).character (rightPrimary * rightRegular)⁻¹) = 0 := by
  let := localizedComplexIntegerRing_residue_charP ideal prime
  rw [← characterSubsetIdempotent_twoSided_trace]
  exact complex_local_central_idempotent_section_trace_zero (localizedComplexIntegerRing ideal) prime
    (characterSubsetIdempotent basis support) hadmissible
    (characterIdempotentExpansion_central basis _) (characterSubsetIdempotent_isIdempotent basis support)
    leftPrimary rightPrimary leftRegular rightRegular leftExponent rightExponent
    hleftPrimary hrightPrimary hleftRegular hrightRegular hleftCommute hrightCommute hnotconjugate
    (rootOfUnity_mem_localizedComplexIntegerRing ideal _
      (Nat.mul_pos (orderOf_pos leftRegular) (orderOf_pos rightRegular)))

theorem coefficientBlock_section_column_orthogonality {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group) (ideal : Ideal ComplexAlgebraicIntegers)
    [ideal.IsMaximal] (prime : ℕ) [Fact prime.Prime]
    [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime] (blockLabel : basis.index)
    (leftPrimary rightPrimary leftRegular rightRegular : group) (leftExponent rightExponent : ℕ)
    (hleftPrimary : orderOf leftPrimary ∣ prime ^ leftExponent)
    (hrightPrimary : orderOf rightPrimary ∣ prime ^ rightExponent)
    (hleftRegular : Nat.Coprime prime (orderOf leftRegular))
    (hrightRegular : Nat.Coprime prime (orderOf rightRegular))
    (hleftCommute : Commute leftPrimary leftRegular) (hrightCommute : Commute rightPrimary rightRegular)
    (hnotconjugate : ¬ IsConj leftPrimary rightPrimary) :
    (∑ label ∈ coefficientBlock basis (localizedComplexIntegerRing ideal) blockLabel,
      (basis.representation label).character (leftPrimary * leftRegular) *
        (basis.representation label).character (rightPrimary * rightRegular)⁻¹) = 0 :=
  admissible_character_section_column_orthogonality basis ideal prime _
    (coefficientBlock_admissible basis (localizedComplexIntegerRing ideal) blockLabel)
    leftPrimary rightPrimary leftRegular rightRegular leftExponent rightExponent
    hleftPrimary hrightPrimary hleftRegular hrightRegular hleftCommute hrightCommute hnotconjugate

end CFSG.TwoRankLowerBound.Helpers
