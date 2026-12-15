/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralCharacterResidueCompleteness.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterIdempotents
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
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
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleRing.Principal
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem localCentralCharacterHom_separates {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime]
    (left right : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal))
    (hequal : ∀ label, localCentralCharacterHom basis ideal label left =
      localCentralCharacterHom basis ideal label right) : left = right := by
  apply Subtype.ext
  apply sub_eq_zero.mp
  apply central_groupAlgebra_eq_zero_of_basis_actions basis
  · intro other
    exact (centralCoefficientSubring_commutes _ left other).sub_left
      (centralCoefficientSubring_commutes _ right other)
  · intro label
    rw [map_sub, centralCharacterScalar_action basis _
      (centralCoefficientSubring_commutes _ left), centralCharacterScalar_action basis _
      (centralCoefficientSubring_commutes _ right)]
    have hscalar := congrArg Subtype.val (hequal label)
    rw [localCentralCharacterHom_coe, localCentralCharacterHom_coe] at hscalar
    rw [hscalar, sub_self]

theorem finite_coordinate_prime_contains_kernel {ring coefficient index : Type*}
    [CommRing ring] [CommRing coefficient] [Fintype index]
    (coordinate : index → ring →+* coefficient)
    (hseparates : ∀ left right : ring,
      (∀ label, coordinate label left = coordinate label right) → left = right)
    (ideal : Ideal ring) [ideal.IsPrime] :
    ∃ label, RingHom.ker (coordinate label) ≤ ideal := by
  by_contra hnot
  have hexists : ∀ label, ∃ value : ring,
      value ∈ RingHom.ker (coordinate label) ∧ value ∉ ideal := by
    intro label
    exact Set.not_subset.mp (fun hle => hnot ⟨label, hle⟩)
  choose value hkernel houtside using hexists
  have hproduct : (∏ label, value label) = 0 := by
    apply hseparates
    intro label
    rw [map_prod, map_zero]
    exact Finset.prod_eq_zero (Finset.mem_univ label) (RingHom.mem_ker.mp (hkernel label))
  have hmember : (∏ label, value label) ∈ ideal := hproduct ▸ ideal.zero_mem
  obtain ⟨label, _, hinside⟩ := Ideal.IsPrime.prod_mem_iff.mp hmember
  exact houtside label hinside

theorem finite_coordinate_prime_over_scalar_kernel {ring coefficient residue index : Type*}
    [CommRing ring] [CommRing coefficient] [CommRing residue] [Fintype index]
    (coordinate : index → ring →+* coefficient) (scalar : coefficient →+* ring)
    (reduction : coefficient →+* residue)
    (hscalar : ∀ label coefficientValue, coordinate label (scalar coefficientValue) = coefficientValue)
    (hseparates : ∀ left right : ring,
      (∀ label, coordinate label left = coordinate label right) → left = right)
    (ideal : Ideal ring) [ideal.IsPrime]
    (hcontraction : Ideal.comap scalar ideal = RingHom.ker reduction) :
    ∃ label, ideal = RingHom.ker (reduction.comp (coordinate label)) := by
  obtain ⟨label, hkernel⟩ := finite_coordinate_prime_contains_kernel coordinate hseparates ideal
  refine ⟨label, ?_⟩
  ext value
  have hdifference : value - scalar (coordinate label value) ∈ ideal := by
    apply hkernel
    rw [RingHom.mem_ker, map_sub, hscalar, sub_self]
  have hmembership : value ∈ ideal ↔ scalar (coordinate label value) ∈ ideal := by
    constructor
    · intro hvalue
      have hmember := ideal.sub_mem hvalue hdifference
      simpa only [sub_sub_cancel] using hmember
    · intro hscalarMember
      have hmember := ideal.add_mem hdifference hscalarMember
      simpa only [sub_add_cancel] using hmember
  rw [hmembership]
  change coordinate label value ∈ Ideal.comap scalar ideal ↔ _
  rw [hcontraction]
  rfl

theorem centralCharacterResidueHom_prime_completeness {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (centralIdeal : Ideal (centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal)))
    [centralIdeal.IsPrime]
    (hcontraction : Ideal.comap (centralCoefficientScalarHom (localizedComplexIntegerRing ideal))
      centralIdeal = RingHom.ker (localizedComplexIntegerResidue ideal)) :
    ∃ label : basis.index, centralIdeal = RingHom.ker (centralCharacterResidueHom basis ideal label) := by
  exact finite_coordinate_prime_over_scalar_kernel
    (localCentralCharacterHom basis ideal) (centralCoefficientScalarHom _)
    (localizedComplexIntegerResidue ideal) (localCentralCharacterHom_scalar basis ideal)
    (localCentralCharacterHom_separates basis ideal) centralIdeal hcontraction

theorem scalar_surjective_residue_homs_eq_of_kernel_eq {ring coefficient residue : Type*}
    [CommRing ring] [CommRing coefficient] [CommRing residue]
    (scalar : coefficient →+* ring) (reduction : coefficient →+* residue)
    (hsurjective : Function.Surjective reduction) (left right : ring →+* residue)
    (hleft : left.comp scalar = reduction) (hright : right.comp scalar = reduction)
    (hkernel : RingHom.ker left = RingHom.ker right) : left = right := by
  apply RingHom.ext
  intro value
  obtain ⟨coefficientValue, hvalue⟩ := hsurjective (left value)
  have hleftScalar : left (scalar coefficientValue) = reduction coefficientValue :=
    RingHom.congr_fun hleft coefficientValue
  have hrightScalar : right (scalar coefficientValue) = reduction coefficientValue :=
    RingHom.congr_fun hright coefficientValue
  have hmember : value - scalar coefficientValue ∈ RingHom.ker left := by
    rw [RingHom.mem_ker, map_sub, hleftScalar, hvalue, sub_self]
  rw [hkernel, RingHom.mem_ker, map_sub, hrightScalar, hvalue, sub_eq_zero] at hmember
  exact hmember.symm

theorem centralCharacterResidueHom_completeness {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (hom : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal) →+*
      ComplexAlgebraicIntegers ⧸ ideal)
    (hscalar : hom.comp (centralCoefficientScalarHom (localizedComplexIntegerRing ideal)) =
      localizedComplexIntegerResidue ideal) :
    ∃ label : basis.index, hom = centralCharacterResidueHom basis ideal label := by
  let : Field (ComplexAlgebraicIntegers ⧸ ideal) := Ideal.Quotient.field ideal
  let : (RingHom.ker hom).IsPrime := RingHom.ker_isPrime hom
  have hcontraction : Ideal.comap (centralCoefficientScalarHom (localizedComplexIntegerRing ideal))
      (RingHom.ker hom) = RingHom.ker (localizedComplexIntegerResidue ideal) := by
    ext coefficient
    change hom ((centralCoefficientScalarHom _) coefficient) = 0 ↔ _
    have hequal := RingHom.congr_fun hscalar coefficient
    change hom ((centralCoefficientScalarHom _) coefficient) =
      localizedComplexIntegerResidue ideal coefficient at hequal
    rw [hequal]
    rfl
  obtain ⟨label, hkernel⟩ := centralCharacterResidueHom_prime_completeness basis ideal
    (RingHom.ker hom) hcontraction
  refine ⟨label, scalar_surjective_residue_homs_eq_of_kernel_eq (centralCoefficientScalarHom _)
    (localizedComplexIntegerResidue ideal) (localizedComplexIntegerResidue_surjective ideal)
    hom (centralCharacterResidueHom basis ideal label) hscalar ?_ hkernel⟩
  apply RingHom.ext
  exact centralCharacterResidueHom_scalar basis ideal label

end CFSG.TwoRankLowerBound.Helpers
