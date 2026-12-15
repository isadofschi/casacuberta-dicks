/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralScalarIntegrality.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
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

theorem groupAlgebraCoefficientSubring_exists_preimage {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) (algebraElement : MonoidAlgebra ℂ G)
    (hcoefficients : algebraElement ∈ groupAlgebraCoefficientSubring ring) :
    ∃ preimage : MonoidAlgebra ring G,
      MonoidAlgebra.mapRingHom G ring.subtype preimage = algebraElement := by
  refine ⟨∑ element : G, MonoidAlgebra.single element
    ⟨algebraElement.coeff element, hcoefficients element⟩, ?_⟩
  ext element
  simp only [map_sum, MonoidAlgebra.mapRingHom_single, MonoidAlgebra.coeff_sum,
    MonoidAlgebra.coeff_single]
  simp

theorem irreducible_scalar_action_isIntegral {G : Type*} [Group G] [Fintype G]
    (data : FiniteComplexRepresentation G) (hirreducible : data.IsIrreducible)
    (ring : Subring ℂ) (algebraElement : MonoidAlgebra ℂ G)
    (hcoefficients : algebraElement ∈ groupAlgebraCoefficientSubring ring)
    (scalar : ℂ)
    (haction : data.representation.asAlgebraHom algebraElement =
      scalar • (1 : Module.End ℂ data.vector)) : IsIntegral ring scalar := by
  let ringAlgebra : Algebra ring (Module.End ℂ data.vector) :=
    Algebra.compHom (Module.End ℂ data.vector) ring.subtype
  let tower : IsScalarTower ring ℂ (Module.End ℂ data.vector) :=
    IsScalarTower.of_algebraMap_eq fun _ => rfl
  obtain ⟨preimage, hpreimage⟩ :=
    groupAlgebraCoefficientSubring_exists_preimage ring algebraElement hcoefficients
  let action : MonoidAlgebra ring G →+* Module.End ℂ data.vector :=
    data.representation.asAlgebraHom.toRingHom.comp (MonoidAlgebra.mapRingHom G ring.subtype)
  have hcompatible : (algebraMap ring (Module.End ℂ data.vector)).comp (RingHom.id ring) =
      action.comp (algebraMap ring (MonoidAlgebra ring G)) := by
    apply RingHom.ext
    intro coefficient
    change (algebraMap ℂ (Module.End ℂ data.vector)) (coefficient : ℂ) =
      data.representation.asAlgebraHom
        (MonoidAlgebra.mapRingHom G ring.subtype (MonoidAlgebra.single 1 coefficient))
    rw [MonoidAlgebra.mapRingHom_single, Representation.asAlgebraHom_single, map_one]
    exact Algebra.algebraMap_eq_smul_one _
  have hintegral : IsIntegral ring (action preimage) :=
    IsIntegral.map_of_comp_eq (RingHom.id ring) action hcompatible
      (IsIntegral.of_finite ring preimage)
  change IsIntegral ring (data.representation.asAlgebraHom
    (MonoidAlgebra.mapRingHom G ring.subtype preimage)) at hintegral
  rw [hpreimage, haction] at hintegral
  have hinjective : Function.Injective (algebraMap ℂ (Module.End ℂ data.vector)) := by
    simpa only [Algebra.algebraMap_eq_smul_one'] using
      irreducible_scalar_identity_injective data hirreducible
  apply (@isIntegral_algebraMap_iff ring ℂ (Module.End ℂ data.vector)
    _ _ _ _ ringAlgebra _ tower scalar
      ((faithfulSMul_iff_algebraMap_injective ℂ (Module.End ℂ data.vector)).mpr hinjective)).mp
  simpa only [Algebra.algebraMap_eq_smul_one] using hintegral

theorem centralCharacterScalar_isIntegral {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (ring : Subring ℂ)
    (algebraElement : MonoidAlgebra ℂ G)
    (hcoefficients : algebraElement ∈ groupAlgebraCoefficientSubring ring)
    (hcentral : ∀ other : MonoidAlgebra ℂ G, Commute algebraElement other)
    (label : basis.index) : IsIntegral ring (centralCharacterScalar basis algebraElement label) := by
  exact irreducible_scalar_action_isIntegral (basis.representation label) (basis.irreducible label)
    ring algebraElement hcoefficients _
    (centralCharacterScalar_action basis algebraElement hcentral label)

theorem localizedComplexIntegerRing_integral_mem
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime] (value : ℂ)
    (hintegral : IsIntegral (localizedComplexIntegerRing ideal) value) :
    value ∈ localizedComplexIntegerRing ideal := by
  let : Algebra (Localization.AtPrime ideal) ℂ :=
    (localizedAlgebraicIntegerEmbedding ideal).toAlgebra
  let : IsScalarTower ComplexAlgebraicIntegers (Localization.AtPrime ideal) ℂ :=
    IsScalarTower.of_algebraMap_eq fun integer =>
      (localizedAlgebraicIntegerEmbedding_constant ideal integer).symm
  have hlocalizedIntegral : IsIntegral (Localization.AtPrime ideal) value := by
    apply IsIntegral.map_of_comp_eq
      (localizedComplexIntegerEquiv ideal).symm.toRingHom (RingHom.id ℂ) _ hintegral
    ext coefficient
    change localizedAlgebraicIntegerEmbedding ideal
      ((localizedComplexIntegerEquiv ideal).symm coefficient) = coefficient.val
    have hequal := congrArg Subtype.val
      ((localizedComplexIntegerEquiv ideal).apply_symm_apply coefficient)
    exact hequal
  obtain ⟨denominator, hmultiple⟩ :=
    IsIntegral.exists_multiple_integral_of_isLocalization ideal.primeCompl value hlocalizedIntegral
  let : Algebra.IsIntegral ℤ ComplexAlgebraicIntegers := complexAlgebraicIntegers_integral
  have hproduct : IsIntegral ℤ ((denominator.val.val : ℂ) * value) := by
    exact isIntegral_trans _ hmultiple
  refine (localizedComplexIntegerRing_mem_iff_fraction ideal value).mpr
    ⟨⟨(denominator.val.val : ℂ) * value, hproduct⟩, denominator.val, denominator.property, ?_⟩
  change value = (denominator.val.val * value) / denominator.val.val
  exact (mul_div_cancel_left₀ value
    (isUnit_iff_ne_zero.mp (algebraicInteger_prime_complement_complex_unit ideal denominator))).symm

theorem centralCharacterScalar_mem_localizedComplexIntegerRing {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime]
    (algebraElement : MonoidAlgebra ℂ G)
    (hcoefficients : algebraElement ∈ groupAlgebraCoefficientSubring
      (localizedComplexIntegerRing ideal))
    (hcentral : ∀ other : MonoidAlgebra ℂ G, Commute algebraElement other)
    (label : basis.index) :
    centralCharacterScalar basis algebraElement label ∈ localizedComplexIntegerRing ideal := by
  exact localizedComplexIntegerRing_integral_mem ideal _
    (centralCharacterScalar_isIntegral basis _ algebraElement hcoefficients hcentral label)

end CFSG.TwoRankLowerBound.Helpers
