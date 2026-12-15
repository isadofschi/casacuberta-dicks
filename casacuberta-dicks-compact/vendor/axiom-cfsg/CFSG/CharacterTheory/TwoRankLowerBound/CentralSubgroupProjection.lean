/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralSubgroupProjection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterResidueCompleteness
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCoefficientReduction
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterIdempotents
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.SubgroupCoefficientProjection
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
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

theorem groupAlgebra_central_of_coeff_conjugation {G : Type*} [Group G] [Fintype G]
    (value : MonoidAlgebra ℂ G)
    (hinvariant : ∀ element conjugator : G,
      value.coeff (conjugator * element * conjugator⁻¹) = value.coeff element) :
    ∀ other : MonoidAlgebra ℂ G, Commute value other := by
  rw [← groupAlgebraClassElement_of_coeff value]
  apply groupAlgebraClassElement_central
  intro element conjugator
  have hinverse : (conjugator * element * conjugator⁻¹)⁻¹ =
      conjugator * element⁻¹ * conjugator⁻¹ := by group
  rw [hinverse]
  exact hinvariant element⁻¹ conjugator

@[expose] noncomputable def centralSubgroupCoefficientProjection {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) (subgroup : Subgroup G) :
    centralCoefficientSubring (G := G) ring →+ centralCoefficientSubring (G := subgroup) ring where
  toFun value := ⟨subgroupCoefficientProjection subgroup value.val, by
    constructor
    · intro element
      rw [subgroupCoefficientProjection_coeff]
      exact centralCoefficientSubring_coefficients ring value element.val
    · apply Subring.mem_center_iff.mpr
      intro other
      apply Commute.symm
      apply groupAlgebra_central_of_coeff_conjugation
      intro element conjugator
      simp only [subgroupCoefficientProjection_coeff, Subgroup.coe_mul, Subgroup.coe_inv]
      exact central_groupAlgebra_coeff_conjugation value.val
        (centralCoefficientSubring_commutes ring value) element.val conjugator.val⟩
  map_zero' := Subtype.ext (map_zero _)
  map_add' left right := Subtype.ext (map_add _ left.val right.val)

theorem centralSubgroupCoefficientProjection_val {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) (subgroup : Subgroup G)
    (value : centralCoefficientSubring (G := G) ring) :
    (centralSubgroupCoefficientProjection ring subgroup value).val =
      subgroupCoefficientProjection subgroup value.val := rfl

theorem centralSubgroupCoefficientProjection_one {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) (subgroup : Subgroup G) :
    centralSubgroupCoefficientProjection ring subgroup 1 = 1 := by
  apply Subtype.ext
  exact subgroupCoefficientProjection_one subgroup

theorem centralSubgroupCoefficientProjection_scalar {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) (subgroup : Subgroup G) (scalar : ring) :
    centralSubgroupCoefficientProjection ring subgroup (centralCoefficientScalarHom ring scalar) =
      centralCoefficientScalarHom ring scalar := by
  apply Subtype.ext
  change subgroupCoefficientProjection subgroup (MonoidAlgebra.single 1 scalar.val) =
    MonoidAlgebra.single 1 scalar.val
  ext element
  rw [subgroupCoefficientProjection_coeff]
  have hequal : (1 : G) = element.val ↔ (1 : subgroup) = element :=
    ⟨fun hequal => Subtype.ext hequal, fun hequal => congrArg Subtype.val hequal⟩
  simp only [MonoidAlgebra.coeff_single, Finsupp.single_apply, hequal]

theorem centralCoefficientLiftHom_coeff {G : Type*} [Group G] [Fintype G]
    (ring : Subring ℂ) (value : centralCoefficientSubring (G := G) ring) (element : G) :
    (centralCoefficientLiftHom ring value).coeff element =
      ⟨value.val.coeff element, centralCoefficientSubring_coefficients ring value element⟩ := by
  apply Subtype.ext
  have hequal := congrArg (fun algebraElement : MonoidAlgebra ℂ G => algebraElement.coeff element)
    (centralCoefficientLiftHom_map ring value)
  exact (MonoidAlgebra.coeff_mapRingHom ring.subtype _ element).symm.trans hequal

theorem centralCoefficientReductionHom_projection {G : Type*} [Group G] [Fintype G]
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal] (subgroup : Subgroup G)
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal)) :
    centralCoefficientReductionHom ideal
      (centralSubgroupCoefficientProjection (localizedComplexIntegerRing ideal) subgroup value) =
      subgroupCoefficientProjection subgroup (centralCoefficientReductionHom ideal value) := by
  ext element
  simp only [centralCoefficientReductionHom, RingHom.comp_apply, MonoidAlgebra.coeff_mapRingHom,
    centralCoefficientLiftHom_coeff, centralSubgroupCoefficientProjection_val,
    subgroupCoefficientProjection_coeff]

theorem centralCoefficientReductionHom_conjugationInvariant {G : Type*}
    [Group G] [Fintype G] (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal))
    (subgroup : Subgroup G) :
    subgroupConjugationInvariant subgroup (centralCoefficientReductionHom ideal value) := by
  intro conjugator element
  simp only [centralCoefficientReductionHom, RingHom.comp_apply, MonoidAlgebra.coeff_mapRingHom,
    centralCoefficientLiftHom_coeff]
  congr 1
  apply Subtype.ext
  exact central_groupAlgebra_coeff_conjugation value.val
    (centralCoefficientSubring_commutes _ value) element conjugator.val

theorem centralSubgroupProjection_multiplicationDefect_reduction_zero {G : Type*}
    [Group G] [Fintype G] (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (subgroup : Subgroup G) (hgroup : IsPGroup prime subgroup)
    (left right : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal)) :
    centralCoefficientReductionHom ideal
      (centralSubgroupCoefficientProjection (localizedComplexIntegerRing ideal)
          (Subgroup.centralizer (subgroup : Set G)) (left * right) -
        centralSubgroupCoefficientProjection (localizedComplexIntegerRing ideal)
            (Subgroup.centralizer (subgroup : Set G)) left *
          centralSubgroupCoefficientProjection (localizedComplexIntegerRing ideal)
            (Subgroup.centralizer (subgroup : Set G)) right) = 0 := by
  rw [(centralCoefficientReductionHom (G := Subgroup.centralizer (subgroup : Set G)) ideal).map_sub,
    (centralCoefficientReductionHom (G := Subgroup.centralizer (subgroup : Set G)) ideal).map_mul,
    centralCoefficientReductionHom_projection,
    centralCoefficientReductionHom_projection, centralCoefficientReductionHom_projection, map_mul,
    prime_centralizer_coefficientProjection_mul prime subgroup hgroup _ _
      (centralCoefficientReductionHom_conjugationInvariant ideal left subgroup)
      (centralCoefficientReductionHom_conjugationInvariant ideal right subgroup), sub_self]

@[expose] noncomputable def brauerCentralizerCharacterResidueHom {G : Type*}
    [Group G] [Fintype G] (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (subgroup : Subgroup G) (hgroup : IsPGroup prime subgroup)
    (localBasis : FiniteIrreducibleCharacterBasis (Subgroup.centralizer (subgroup : Set G)))
    (label : localBasis.index) :
    centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal) →+*
      ComplexAlgebraicIntegers ⧸ ideal where
  toFun value := centralCharacterResidueHom localBasis ideal label
    (centralSubgroupCoefficientProjection (localizedComplexIntegerRing ideal)
      (Subgroup.centralizer (subgroup : Set G)) value)
  map_one' := by rw [centralSubgroupCoefficientProjection_one, map_one]
  map_zero' := by rw [map_zero, map_zero]
  map_add' left right := by rw [map_add, map_add]
  map_mul' left right := by
    have hzero := centralCharacterResidueHom_zero_of_coefficient_reduction_zero
      localBasis ideal _ (centralSubgroupProjection_multiplicationDefect_reduction_zero
        ideal prime subgroup hgroup left right) label
    rwa [(centralCharacterResidueHom localBasis ideal label).map_sub,
      (centralCharacterResidueHom localBasis ideal label).map_mul, sub_eq_zero] at hzero

theorem brauerCentralizerCharacterResidueHom_scalar {G : Type*}
    [Group G] [Fintype G] (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (subgroup : Subgroup G) (hgroup : IsPGroup prime subgroup)
    (localBasis : FiniteIrreducibleCharacterBasis (Subgroup.centralizer (subgroup : Set G)))
    (label : localBasis.index) :
    (brauerCentralizerCharacterResidueHom ideal prime subgroup hgroup localBasis label).comp
      (centralCoefficientScalarHom (localizedComplexIntegerRing ideal)) =
      localizedComplexIntegerResidue ideal := by
  apply RingHom.ext
  intro scalar
  change centralCharacterResidueHom localBasis ideal label
    (centralSubgroupCoefficientProjection _ _ (centralCoefficientScalarHom _ scalar)) = _
  rw [centralSubgroupCoefficientProjection_scalar, centralCharacterResidueHom_scalar]

theorem brauerCentralizer_block_image_exists {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (subgroup : Subgroup G) (hgroup : IsPGroup prime subgroup)
    (localBasis : FiniteIrreducibleCharacterBasis (Subgroup.centralizer (subgroup : Set G)))
    (localLabel : localBasis.index) :
    ∃ label : basis.index, brauerCentralizerCharacterResidueHom ideal prime subgroup hgroup
      localBasis localLabel = centralCharacterResidueHom basis ideal label := by
  exact centralCharacterResidueHom_completeness basis ideal _
    (brauerCentralizerCharacterResidueHom_scalar ideal prime subgroup hgroup localBasis localLabel)

end CFSG.TwoRankLowerBound.Helpers
