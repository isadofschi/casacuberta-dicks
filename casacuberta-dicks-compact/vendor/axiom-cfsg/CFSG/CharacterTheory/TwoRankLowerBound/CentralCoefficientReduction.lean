/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralCoefficientReduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import Mathlib
public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.GroupAlgebraUnitResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.TwoSidedPermutation
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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

@[expose] noncomputable def centralCoefficientLiftHom {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) : centralCoefficientSubring (G := G) ring →+* MonoidAlgebra ring G where
  toFun value := liftGroupAlgebraCoefficients ring value.val
    (centralCoefficientSubring_coefficients ring value)
  map_one' := by
    apply groupAlgebraCoefficientEmbedding_injective ring
    rw [liftGroupAlgebraCoefficients_map, map_one]
    rfl
  map_mul' left right := by
    apply groupAlgebraCoefficientEmbedding_injective ring
    rw [liftGroupAlgebraCoefficients_map, map_mul, liftGroupAlgebraCoefficients_map,
      liftGroupAlgebraCoefficients_map]
    rfl
  map_zero' := by
    apply groupAlgebraCoefficientEmbedding_injective ring
    rw [liftGroupAlgebraCoefficients_map, map_zero]
    rfl
  map_add' left right := by
    apply groupAlgebraCoefficientEmbedding_injective ring
    rw [liftGroupAlgebraCoefficients_map, map_add, liftGroupAlgebraCoefficients_map,
      liftGroupAlgebraCoefficients_map]
    rfl

theorem centralCoefficientLiftHom_map {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) (value : centralCoefficientSubring (G := G) ring) :
    MonoidAlgebra.mapRingHom G ring.subtype (centralCoefficientLiftHom ring value) = value.val :=
  liftGroupAlgebraCoefficients_map ring value.val (centralCoefficientSubring_coefficients ring value)

theorem centralCoefficientLiftHom_injective {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) : Function.Injective (centralCoefficientLiftHom (G := G) ring) := by
  intro left right hequal
  apply Subtype.ext
  have hembedded := congrArg (MonoidAlgebra.mapRingHom G ring.subtype) hequal
  rwa [centralCoefficientLiftHom_map, centralCoefficientLiftHom_map] at hembedded

theorem centralCoefficientLiftHom_scalar {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) :
    (centralCoefficientLiftHom (G := G) ring).comp (centralCoefficientScalarHom ring) =
      algebraMap ring (MonoidAlgebra ring G) := by
  apply RingHom.ext
  intro scalar
  apply groupAlgebraCoefficientEmbedding_injective ring
  rw [RingHom.comp_apply, centralCoefficientLiftHom_map]
  change algebraMap ℂ (MonoidAlgebra ℂ G) scalar.val =
    MonoidAlgebra.mapRingHom G ring.subtype (MonoidAlgebra.single 1 scalar)
  rw [MonoidAlgebra.mapRingHom_single]
  rfl

@[expose] noncomputable def centralCoefficientReductionHom {G : Type*} [Group G] [Fintype G]
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal] :
    centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal) →+*
      MonoidAlgebra (ComplexAlgebraicIntegers ⧸ ideal) G :=
  (MonoidAlgebra.mapRingHom G (localizedComplexIntegerResidue ideal)).comp
    (centralCoefficientLiftHom _)

theorem groupAlgebra_leftMultiplicationCharpoly_map {ring target group : Type*}
    [CommRing ring] [CommRing target] [Group group] [Fintype group]
    (reduction : ring →+* target) (value : MonoidAlgebra ring group) :
    Polynomial.map reduction (LinearMap.charpoly (Algebra.lmul ring (MonoidAlgebra ring group) value)) =
      LinearMap.charpoly (Algebra.lmul target (MonoidAlgebra target group)
        (MonoidAlgebra.mapRingHom group reduction value)) := by
  rw [← LinearMap.charpoly_toMatrix _ (MonoidAlgebra.basis group ring),
    ← LinearMap.charpoly_toMatrix _ (MonoidAlgebra.basis group target), ← Matrix.charpoly_map]
  congr 1
  exact groupAlgebra_leftMultiplicationMatrix_map reduction value

theorem centralCoefficientLiftHom_charpoly_annihilates {G : Type*}
    [Group G] [Fintype G] (ring : Subring ℂ)
    (value : centralCoefficientSubring (G := G) ring) :
    Polynomial.eval₂ (centralCoefficientScalarHom ring) value
      (LinearMap.charpoly (Algebra.lmul ring (MonoidAlgebra ring G)
        (centralCoefficientLiftHom ring value))) = 0 := by
  apply centralCoefficientLiftHom_injective ring
  rw [Polynomial.hom_eval₂, centralCoefficientLiftHom_scalar, map_zero]
  exact Algebra.aeval_self_charpoly_lmul (centralCoefficientLiftHom ring value)

theorem centralCharacterResidueHom_zero_of_coefficient_reduction_zero {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal))
    (hzero : centralCoefficientReductionHom ideal value = 0) (label : basis.index) :
    centralCharacterResidueHom basis ideal label value = 0 := by
  let lifted := centralCoefficientLiftHom (localizedComplexIntegerRing ideal) value
  let polynomial := LinearMap.charpoly
    (Algebra.lmul (localizedComplexIntegerRing ideal)
      (MonoidAlgebra (localizedComplexIntegerRing ideal) G) lifted)
  have hannihilates := centralCoefficientLiftHom_charpoly_annihilates
    (localizedComplexIntegerRing ideal) value
  have hscalar := congrArg (centralCharacterResidueHom basis ideal label) hannihilates
  rw [Polynomial.hom_eval₂, map_zero] at hscalar
  have hcomposition : (centralCharacterResidueHom basis ideal label).comp
      (centralCoefficientScalarHom (localizedComplexIntegerRing ideal)) =
      localizedComplexIntegerResidue ideal := by
    apply RingHom.ext
    exact centralCharacterResidueHom_scalar basis ideal label
  rw [hcomposition] at hscalar
  have hpolynomial : Polynomial.map (localizedComplexIntegerResidue ideal) polynomial =
      Polynomial.X ^ Fintype.card G := by
    rw [groupAlgebra_leftMultiplicationCharpoly_map]
    change MonoidAlgebra.mapRingHom G (localizedComplexIntegerResidue ideal) lifted = 0 at hzero
    rw [hzero, map_zero,
      LinearMap.charpoly_zero (R := ComplexAlgebraicIntegers ⧸ ideal)
        (M := MonoidAlgebra (ComplexAlgebraicIntegers ⧸ ideal) G)]
    congr 1
    exact Module.finrank_eq_card_basis (MonoidAlgebra.basis G (ComplexAlgebraicIntegers ⧸ ideal))
  rw [← Polynomial.eval_map, hpolynomial, Polynomial.eval_pow, Polynomial.eval_X] at hscalar
  let : Field (ComplexAlgebraicIntegers ⧸ ideal) := Ideal.Quotient.field ideal
  exact (pow_eq_zero_iff Fintype.card_ne_zero).mp hscalar

theorem centralCoefficientReduction_kernel_le_characterResidue_kernel {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal] (label : basis.index) :
    RingHom.ker (centralCoefficientReductionHom (G := G) ideal) ≤
      RingHom.ker (centralCharacterResidueHom basis ideal label) := by
  intro value hvalue
  exact centralCharacterResidueHom_zero_of_coefficient_reduction_zero basis ideal value hvalue label

end CFSG.TwoRankLowerBound.Helpers
