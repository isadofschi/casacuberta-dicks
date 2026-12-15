/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CentralResidueNilpotence.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterResidueCompleteness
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
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalBlockExistence
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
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

@[expose, instance_reducible] noncomputable def ringHom_range_commRing {source target : Type*}
    [CommRing source] [Ring target] (hom : source →+* target) : CommRing hom.range :=
  { (inferInstance : Ring hom.range) with
    mul_comm := by
      intro left right
      obtain ⟨leftPreimage, hleft⟩ := left.property
      obtain ⟨rightPreimage, hright⟩ := right.property
      apply Subtype.ext
      change left.val * right.val = right.val * left.val
      rw [← hleft, ← hright, ← map_mul, ← map_mul, mul_comm] }

theorem centralCoefficientReductionHom_nilpotent_of_residues_zero {group : Type*}
    [Group group] [Fintype group] (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (value : centralCoefficientSubring (G := group) (localizedComplexIntegerRing ideal))
    (hzero : ∀ label, centralCharacterResidueHom basis ideal label value = 0) :
    IsNilpotent (centralCoefficientReductionHom ideal value) := by
  let scalar := fun label => localCentralCharacterHom basis ideal label value
  have hannihilates : (∏ label : basis.index,
      (value - centralCoefficientScalarHom (localizedComplexIntegerRing ideal) (scalar label))) = 0 := by
    apply localCentralCharacterHom_separates basis ideal
    intro label
    rw [map_prod, map_zero]
    apply Finset.prod_eq_zero (Finset.mem_univ label)
    rw [map_sub, localCentralCharacterHom_scalar, sub_self]
  let reduction := centralCoefficientReductionHom (G := group) ideal
  let : CommRing reduction.range := ringHom_range_commRing reduction
  have hreduced := congrArg reduction.rangeRestrict hannihilates
  rw [map_prod, map_zero] at hreduced
  have hfactor : ∀ label : basis.index,
      reduction.rangeRestrict
        (value - centralCoefficientScalarHom (localizedComplexIntegerRing ideal) (scalar label)) =
          reduction.rangeRestrict value := by
    intro label
    apply Subtype.ext
    change centralCoefficientReductionHom ideal
      (value - centralCoefficientScalarHom (localizedComplexIntegerRing ideal) (scalar label)) =
        centralCoefficientReductionHom ideal value
    rw [map_sub, centralCoefficientReductionHom_scalar]
    have hscalar : localizedComplexIntegerResidue ideal (scalar label) = 0 := hzero label
    rw [hscalar, MonoidAlgebra.single_zero, sub_zero]
  simp only [hfactor, Finset.prod_const, Finset.card_univ] at hreduced
  exact ⟨Fintype.card basis.index, congrArg Subtype.val hreduced⟩

theorem centralCoefficientReductionHom_idempotent_zero_of_residues_zero {group : Type*}
    [Group group] [Fintype group] (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (value : centralCoefficientSubring (G := group) (localizedComplexIntegerRing ideal))
    (hidempotent : IsIdempotentElem (centralCoefficientReductionHom ideal value))
    (hzero : ∀ label, centralCharacterResidueHom basis ideal label value = 0) :
    centralCoefficientReductionHom ideal value = 0 :=
  hidempotent.eq_zero_of_isNilpotent
    (centralCoefficientReductionHom_nilpotent_of_residues_zero basis ideal value hzero)

theorem centralCoefficientReductionHom_projection_block_mismatch_zero {group : Type*}
    [Group group] [Fintype group] (basis : FiniteIrreducibleCharacterBasis group)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (primary : Subgroup group) (hprimary : IsPGroup prime primary)
    (localBasis : FiniteIrreducibleCharacterBasis (Subgroup.centralizer (primary : Set group)))
    (ambientSupport : Finset basis.index)
    (hambient : characterSubsetAdmissible basis (localizedComplexIntegerRing ideal) ambientSupport)
    (localSupport : Finset localBasis.index)
    (hlocal : characterSubsetAdmissible localBasis (localizedComplexIntegerRing ideal) localSupport)
    (hmismatch : ∀ localLabel ∈ localSupport,
      brauerNormalizerCharacterResidueHom ideal prime primary hprimary (Subgroup.centralizer (primary : Set group))
        le_rfl (Subgroup.centralizer_le_normalizer _) localBasis localLabel
          (admissibleCharacterSubsetElement basis _ ambientSupport hambient) = 0) :
    centralCoefficientReductionHom ideal
      (centralSubgroupCoefficientProjection _ (Subgroup.centralizer (primary : Set group))
        (admissibleCharacterSubsetElement basis _ ambientSupport hambient) *
          admissibleCharacterSubsetElement localBasis _ localSupport hlocal) = 0 := by
  let ambient := admissibleCharacterSubsetElement basis (localizedComplexIntegerRing ideal) ambientSupport hambient
  let localElement := admissibleCharacterSubsetElement localBasis (localizedComplexIntegerRing ideal) localSupport hlocal
  let projection := centralSubgroupCoefficientProjection (localizedComplexIntegerRing ideal)
    (Subgroup.centralizer (primary : Set group))
  have hprojection : centralNormalizerCoefficientProjection _ primary (Subgroup.centralizer (primary : Set group))
      le_rfl (Subgroup.centralizer_le_normalizer _) ambient = projection ambient := by
    apply Subtype.ext
    ext element
    rw [centralNormalizerCoefficientProjection_coeff, ite_eq_left element.property]
    exact (subgroupCoefficientProjection_coeff _ ambient.val element).symm
  have hidempotent : IsIdempotentElem (centralCoefficientReductionHom ideal (projection ambient)) := by
    have hleft : IsIdempotentElem ambient :=
      Subtype.ext (characterSubsetIdempotent_isIdempotent basis ambientSupport).eq
    have hmap := hleft.map (reducedBrauerProjectionHom ideal prime primary hprimary
      (Subgroup.centralizer (primary : Set group)) le_rfl (Subgroup.centralizer_le_normalizer _))
    change IsIdempotentElem (centralCoefficientReductionHom ideal
      (centralNormalizerCoefficientProjection _ primary (Subgroup.centralizer (primary : Set group))
        le_rfl (Subgroup.centralizer_le_normalizer _) ambient)) at hmap
    rwa [hprojection] at hmap
  have hlocalIdempotent : IsIdempotentElem (centralCoefficientReductionHom ideal localElement) :=
    (show IsIdempotentElem localElement from
      Subtype.ext (characterSubsetIdempotent_isIdempotent localBasis localSupport).eq).map _
  apply centralCoefficientReductionHom_idempotent_zero_of_residues_zero localBasis ideal
    (projection ambient * localElement)
  · rw [map_mul]
    exact hidempotent.mul_of_commute
      ((Commute.all (projection ambient) localElement).map (centralCoefficientReductionHom ideal)) hlocalIdempotent
  · intro label
    rw [map_mul, centralCharacterResidueHom_subset]
    by_cases hmember : label ∈ localSupport
    · rw [ite_eq_left hmember, mul_one]
      have hequal := hmismatch label hmember
      change centralCharacterResidueHom localBasis ideal label
        (centralNormalizerCoefficientProjection _ primary (Subgroup.centralizer (primary : Set group))
          le_rfl (Subgroup.centralizer_le_normalizer _) ambient) = 0 at hequal
      rwa [hprojection] at hequal
    · rw [ite_eq_right hmember, mul_zero]

end CFSG.TwoRankLowerBound.Helpers
