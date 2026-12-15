/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/NormalPCentralResidueVanishing.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AbelianPGroupAlgebra
public import CFSG.CharacterTheory.TwoRankLowerBound.AlgebraicIntegerResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerBimoduleReduction
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCoefficientReduction
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralSubgroupProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
public import CFSG.CharacterTheory.TwoRankLowerBound.PGroupInvariantSum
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

theorem groupAlgebra_quotient_coeff_sum {ring source target : Type*}
    [CommRing ring] [Group source] [Fintype source] [Group target]
    (quotient : source →* target) (value : MonoidAlgebra ring source) (element : target) :
    (MonoidAlgebra.mapDomainRingHom ring quotient value).coeff element =
      ∑ member : source, if quotient member = element then value.coeff member else 0 := by
  conv_lhs => rw [← groupAlgebra_sum_single value]
  simp only [map_sum, MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_single,
    MonoidAlgebra.coeff_sum, Finsupp.finsetSum_apply, MonoidAlgebra.coeff_single, Finsupp.single_apply]

set_option backward.isDefEq.respectTransparency false in
theorem normal_p_invariant_quotient_zero_of_outside_centralizer {field group : Type*}
    [Field field] [Group group] [Fintype group] (prime : ℕ) [Fact prime.Prime] [CharP field prime]
    (subgroup : Subgroup group) [subgroup.Normal] (hgroup : IsPGroup prime subgroup)
    (value : MonoidAlgebra field group) (hinvariant : subgroupConjugationInvariant subgroup value)
    (hzero : ∀ element ∈ Subgroup.centralizer (subgroup : Set group), value.coeff element = 0) :
    MonoidAlgebra.mapDomainRingHom field (QuotientGroup.mk' subgroup) value = 0 := by
  ext element
  rw [groupAlgebra_quotient_coeff_sum, MonoidAlgebra.coeff_zero, Finsupp.zero_apply]
  let : MulAction subgroup group := subgroupConjugationAction subgroup
  let weight : group → field := fun member =>
    if QuotientGroup.mk' subgroup member = element then value.coeff member else 0
  have hweight : ∀ (conjugator : subgroup) (member : group), weight (conjugator • member) = weight member := by
    intro conjugator member
    change (if QuotientGroup.mk' subgroup (conjugator.val * member * conjugator.val⁻¹) = element then
      value.coeff (conjugator.val * member * conjugator.val⁻¹) else 0) = _
    have hconjugator : QuotientGroup.mk' subgroup conjugator.val = 1 :=
      (QuotientGroup.eq_one_iff conjugator.val).mpr conjugator.property
    rw [hinvariant conjugator member, map_mul, map_mul, map_inv, hconjugator, inv_one, one_mul, mul_one]
  have hsum := p_group_invariant_sum_fixedPoints prime hgroup weight hweight
  calc
    _ = ∑ member : group, weight member := by
      apply Finset.sum_congr rfl
      intro member _
      dsimp only [weight]
      split_ifs <;> rfl
    _ = 0 := hsum.trans ?_
  apply Finset.sum_eq_zero
  intro member _
  by_cases hfixed : member ∈ MulAction.fixedPoints subgroup group
  · rw [ite_eq_left hfixed]
    have hcentral := (conjugation_fixedPoints_iff_centralizer subgroup member).mp hfixed
    simp only [weight, hzero member hcentral, ite_self]
  · rw [ite_eq_right hfixed]

theorem centralCharacterResidueHom_zero_of_reduction_nilpotent {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal))
    (hnilpotent : IsNilpotent (centralCoefficientReductionHom ideal value)) (label : basis.index) :
    centralCharacterResidueHom basis ideal label value = 0 := by
  let : Field (ComplexAlgebraicIntegers ⧸ ideal) := Ideal.Quotient.field ideal
  obtain ⟨exponent, hpower⟩ := hnilpotent
  have hzero : centralCoefficientReductionHom ideal (value ^ exponent) = 0 := by
    rw [map_pow, hpower]
  have hresidue := centralCharacterResidueHom_zero_of_coefficient_reduction_zero basis ideal
    (value ^ exponent) hzero label
  rw [map_pow] at hresidue
  exact IsNilpotent.eq_zero ⟨exponent, hresidue⟩

theorem normal_p_central_residue_zero_of_outside_centralizer {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (subgroup : Subgroup G) [subgroup.Normal] (hgroup : IsPGroup prime subgroup)
    (value : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal))
    (hzero : ∀ element ∈ Subgroup.centralizer (subgroup : Set G), value.val.coeff element = 0)
    (label : basis.index) : centralCharacterResidueHom basis ideal label value = 0 := by
  let : Field (ComplexAlgebraicIntegers ⧸ ideal) := Ideal.Quotient.field ideal
  apply centralCharacterResidueHom_zero_of_reduction_nilpotent basis ideal value _ label
  apply normal_p_quotient_zero_element_nilpotent prime subgroup hgroup
  apply normal_p_invariant_quotient_zero_of_outside_centralizer prime subgroup hgroup
    (centralCoefficientReductionHom ideal value)
    (centralCoefficientReductionHom_conjugationInvariant ideal value subgroup)
  intro element hcentral
  simp only [centralCoefficientReductionHom, RingHom.comp_apply, MonoidAlgebra.coeff_mapRingHom,
    centralCoefficientLiftHom_coeff]
  have hcoefficient : (⟨value.val.coeff element, centralCoefficientSubring_coefficients _ value element⟩ :
      localizedComplexIntegerRing ideal) = 0 := Subtype.ext (hzero element hcentral)
  rw [hcoefficient, map_zero]

theorem normal_p_central_residue_determined_by_projection {G : Type*}
    [Group G] [Fintype G] (basis : FiniteIrreducibleCharacterBasis G)
    (ideal : Ideal ComplexAlgebraicIntegers) [ideal.IsMaximal]
    (prime : ℕ) [Fact prime.Prime] [CharP (ComplexAlgebraicIntegers ⧸ ideal) prime]
    (subgroup : Subgroup G) [subgroup.Normal] (hgroup : IsPGroup prime subgroup)
    (left right : centralCoefficientSubring (G := G) (localizedComplexIntegerRing ideal))
    (hequal : centralSubgroupCoefficientProjection (localizedComplexIntegerRing ideal)
      (Subgroup.centralizer (subgroup : Set G)) left =
        centralSubgroupCoefficientProjection (localizedComplexIntegerRing ideal)
          (Subgroup.centralizer (subgroup : Set G)) right)
    (label : basis.index) :
    centralCharacterResidueHom basis ideal label left = centralCharacterResidueHom basis ideal label right := by
  have hzero := normal_p_central_residue_zero_of_outside_centralizer basis ideal prime subgroup hgroup
    (left - right) (fun element hcentral => by
      have hcoefficient := congrArg (fun value => value.val.coeff
        (⟨element, hcentral⟩ : Subgroup.centralizer (subgroup : Set G))) hequal
      rw [centralSubgroupCoefficientProjection_val, centralSubgroupCoefficientProjection_val,
        subgroupCoefficientProjection_coeff, subgroupCoefficientProjection_coeff] at hcoefficient
      change (left.val - right.val).coeff element = 0
      rw [MonoidAlgebra.coeff_sub, Finsupp.sub_apply, hcoefficient, sub_self]) label
  rwa [map_sub, sub_eq_zero] at hzero

end CFSG.TwoRankLowerBound.Helpers
