/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/PrincipalBrauerImage.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AbelianPGroupAlgebra
public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerPrincipalCorner
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterResidueCriterion
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCoefficientReduction
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralNormalizerProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralSubgroupProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CoefficientBlocks
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.GroupAlgebraUnitResidue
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

theorem centralCharacterScalar_principal {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G) (principal : basis.index)
    (hprincipal : (basis.representation principal).character = 1)
    (value : MonoidAlgebra ℂ G) :
    centralCharacterScalar basis value principal = groupAlgebraAugmentation ℂ G value := by
  unfold centralCharacterScalar
  rw [hprincipal, characterPairing, groupAlgebraAugmentation_sum]
  simp only [Pi.one_apply, mul_one, div_one]
  rw [← mul_assoc, mul_inv_cancel₀ (Nat.cast_ne_zero.mpr Nat.card_pos.ne'), one_mul]
  exact Equiv.sum_comp (Equiv.inv G) value.coeff

theorem localCentralCharacterHom_principal {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsPrime]
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal)) :
    localCentralCharacterHom basis ideal principal value =
      groupAlgebraAugmentation (localizedComplexIntegerRing ideal) G
        (centralCoefficientLiftHom _ value) := by
  apply Subtype.ext
  rw [localCentralCharacterHom_coe, centralCharacterScalar_principal basis principal hprincipal]
  have hequal := groupAlgebraAugmentation_map (localizedComplexIntegerRing ideal).subtype
    (centralCoefficientLiftHom _ value)
  rw [centralCoefficientLiftHom_map] at hequal
  exact hequal

theorem centralCharacterResidueHom_principal {G : Type*} [Group G] [Fintype G]
    (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal)) :
    centralCharacterResidueHom basis ideal principal value =
      groupAlgebraAugmentation (ComplexAlgebraicIntegers ⧸ ideal) G
        (centralCoefficientReductionHom ideal value) := by
  change localizedComplexIntegerResidue ideal (localCentralCharacterHom basis ideal principal value) = _
  rw [localCentralCharacterHom_principal basis ideal principal hprincipal]
  exact (groupAlgebraAugmentation_map (localizedComplexIntegerResidue ideal)
    (centralCoefficientLiftHom _ value)).symm

theorem normalizerCentralizerCoefficientProjection_augmentation {ring G : Type*}
    [CommRing ring] [Group G] [Fintype G] (subgroup intermediate : Subgroup G)
    (hcontains : Subgroup.centralizer (subgroup : Set G) ≤ intermediate)
    (value : MonoidAlgebra ring G) :
    groupAlgebraAugmentation ring intermediate
      (normalizerCentralizerCoefficientProjection subgroup intermediate hcontains value) =
      groupAlgebraAugmentation ring (Subgroup.centralizer (subgroup : Set G))
        (subgroupCoefficientProjection (Subgroup.centralizer (subgroup : Set G)) value) := by
  rw [groupAlgebraAugmentation_sum, groupAlgebraAugmentation_sum]
  simp only [normalizerCentralizerCoefficientProjection_coeff, subgroupCoefficientProjection_coeff]
  rw [← Finset.sum_filter]
  let equivalence : Subgroup.centralizer (subgroup : Set G) ≃
      {element : intermediate // element.val ∈ Subgroup.centralizer (subgroup : Set G)} :=
    { toFun member := ⟨⟨member.val, hcontains member.property⟩, member.property⟩
      invFun member := ⟨member.val.val, member.property⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  rw [Finset.sum_subtype (p := fun element : intermediate =>
    element.val ∈ Subgroup.centralizer (subgroup : Set G)) _ (fun element => by
    simp only [Finset.mem_filter, Finset.mem_univ, true_and])]
  exact (equivalence.sum_comp (fun member => value.coeff member.val.val)).symm

theorem brauerNormalizer_principal_residue_image {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (subgroup : Subgroup G) (hgroup : IsPGroup prime subgroup) (intermediate : Subgroup G)
    (hcontains : Subgroup.centralizer (subgroup : Set G) ≤ intermediate)
    (hnormalizes : intermediate ≤ Subgroup.normalizer (subgroup : Set G))
    (localBasis : FiniteIrreducibleCharacterBasis intermediate)
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (localPrincipal : localBasis.index)
    (hlocalPrincipal : (localBasis.representation localPrincipal).character = 1) :
    brauerNormalizerCharacterResidueHom ideal prime subgroup hgroup intermediate hcontains hnormalizes
      localBasis localPrincipal = centralCharacterResidueHom basis ideal principal := by
  let : Field (ComplexAlgebraicIntegers ⧸ ideal) := Ideal.Quotient.field ideal
  apply RingHom.ext
  intro value
  change centralCharacterResidueHom localBasis ideal localPrincipal
    (centralNormalizerCoefficientProjection _ subgroup intermediate hcontains hnormalizes value) = _
  rw [centralCharacterResidueHom_principal localBasis ideal localPrincipal hlocalPrincipal,
    centralNormalizerCoefficientProjection_reduction, normalizerCentralizerCoefficientProjection_augmentation,
    centralCharacterResidueHom_principal basis ideal principal hprincipal]
  exact p_centralizer_projection_augmentation prime subgroup hgroup _
    (centralCoefficientReductionHom_conjugationInvariant ideal value subgroup)

theorem brauerNormalizer_principal_block_image {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (subgroup : Subgroup G) (hgroup : IsPGroup prime subgroup) (intermediate : Subgroup G)
    (hcontains : Subgroup.centralizer (subgroup : Set G) ≤ intermediate)
    (hnormalizes : intermediate ≤ Subgroup.normalizer (subgroup : Set G))
    (localBasis : FiniteIrreducibleCharacterBasis intermediate)
    (principal : basis.index) (hprincipal : (basis.representation principal).character = 1)
    (localPrincipal : localBasis.index)
    (hlocalPrincipal : (localBasis.representation localPrincipal).character = 1)
    (imageLabel : basis.index)
    (himage : brauerNormalizerCharacterResidueHom ideal prime subgroup hgroup intermediate hcontains
      hnormalizes localBasis localPrincipal = centralCharacterResidueHom basis ideal imageLabel) :
    imageLabel ∈ coefficientBlock basis (localizedComplexIntegerRing ideal) principal := by
  apply (coefficientBlock_mem_iff _ _ _ _).mpr
  apply (sameCoefficientBlock_iff_centralCharacterResidueHom_eq basis ideal principal imageLabel).mpr
  exact (brauerNormalizer_principal_residue_image basis ideal prime subgroup hgroup intermediate hcontains
    hnormalizes localBasis principal hprincipal localPrincipal hlocalPrincipal).symm.trans himage

end CFSG.TwoRankLowerBound.Helpers
