/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/BimoduleCharacterTrace.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AbelianPGroupAlgebra
public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerBimoduleReduction
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralIdempotentSpectral
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralSummandBimoduleTrace
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterProjectionConvolution
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterSubsetProjection
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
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
public import Mathlib.GroupTheory.NoncommCoprod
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
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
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

theorem subgroupBimoduleProjection_expansion {ring group : Type*}
    [CommRing ring] [Group group] [Fintype group] (subgroup : Subgroup group)
    (left : MonoidAlgebra ring group) (right : MonoidAlgebra ring subgroup) :
    subgroupBimoduleProjection subgroup left right =
      ∑ member : subgroup, right.coeff member •
        subgroupBimoduleProjection subgroup left (MonoidAlgebra.single member 1) := by
  apply LinearMap.ext
  intro value
  simp only [LinearMap.sum_apply, LinearMap.smul_apply, subgroupBimoduleProjection_apply]
  conv_lhs => rw [← groupAlgebra_sum_single right]
  rw [map_sum, Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro member _
  simp only [MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_single]
  change left * value * MonoidAlgebra.single member.val (right.coeff member) =
    right.coeff member • (left * value * MonoidAlgebra.single member.val 1)
  have hequal : (MonoidAlgebra.single member.val (right.coeff member) : MonoidAlgebra ring group) =
      right.coeff member • MonoidAlgebra.single member.val 1 := by
    rw [MonoidAlgebra.smul_single, smul_eq_mul, mul_one]
  rw [hequal, mul_smul_comm]

theorem subgroupBimoduleProjection_single_twoSided {ring group : Type*}
    [CommRing ring] [Group group] (subgroup : Subgroup group)
    (coefficient : MonoidAlgebra ring group) (member : subgroup) (left right : group) :
    subgroupBimoduleProjection subgroup coefficient (MonoidAlgebra.single member 1) *
      Representation.ofMulAction ring (Equiv.Perm group) group (groupTwoSidedPermutationHom group (left, right)) =
      groupAlgebraTwoSidedOperator coefficient left (member.val⁻¹ * right) := by
  apply LinearMap.ext
  intro value
  rw [Module.End.mul_apply, subgroupBimoduleProjection_apply,
    groupTwoSidedPermutation_representation]
  change (coefficient * (MonoidAlgebra.single left 1 * (value * MonoidAlgebra.single right⁻¹ 1))) *
      MonoidAlgebra.mapDomainRingHom ring subgroup.subtype (MonoidAlgebra.single member 1) =
    coefficient * (MonoidAlgebra.single left 1 * (value * MonoidAlgebra.single (member.val⁻¹ * right)⁻¹ 1))
  rw [MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_single]
  simp only [mul_inv_rev, inv_inv]
  calc
    _ = coefficient * (MonoidAlgebra.single left 1 *
        (value * (MonoidAlgebra.single right⁻¹ 1 * MonoidAlgebra.single member.val 1))) := by
          simp only [mul_assoc]
          rfl
    _ = _ := by rw [MonoidAlgebra.single_mul_single, one_mul]

theorem characterSubsetBimodule_twoSided_trace {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group) (support : Finset basis.index)
    (subgroup : Subgroup group) (rightCoefficient : MonoidAlgebra ℂ subgroup)
    (left : group) (right : subgroup) :
    LinearMap.trace ℂ (MonoidAlgebra ℂ group)
      (subgroupBimoduleProjection subgroup (characterSubsetIdempotent basis support) rightCoefficient *
        Representation.ofMulAction ℂ (Equiv.Perm group) group (groupTwoSidedPermutationHom group (left, right.val))) =
      ∑ label ∈ support, (basis.representation label).character left *
        ∑ member : subgroup, rightCoefficient.coeff member *
          (basis.representation label).character (right.val⁻¹ * member.val) := by
  rw [subgroupBimoduleProjection_expansion, Finset.sum_mul, map_sum]
  simp only [smul_mul_assoc, map_smul, smul_eq_mul, subgroupBimoduleProjection_single_twoSided,
    characterSubsetIdempotent_twoSided_trace, mul_inv_rev, inv_inv]
  simp only [Finset.mul_sum]
  rw [Finset.sum_comm]
  apply Finset.sum_congr rfl
  intro label _
  apply Finset.sum_congr rfl
  intro member _
  ring

theorem characterSubsetBimodule_local_projection_trace {group : Type*} [Group group] [Fintype group]
    (basis : FiniteIrreducibleCharacterBasis group) (support : Finset basis.index)
    (subgroup : Subgroup group) (localBasis : FiniteIrreducibleCharacterBasis subgroup)
    (localSupport : Finset localBasis.index) (left : group) (right : subgroup) :
    LinearMap.trace ℂ (MonoidAlgebra ℂ group)
      (subgroupBimoduleProjection subgroup (characterSubsetIdempotent basis support)
          (characterSubsetIdempotent localBasis localSupport) *
        Representation.ofMulAction ℂ (Equiv.Perm group) group (groupTwoSidedPermutationHom group (left, right.val))) =
      ∑ label ∈ support, (basis.representation label).character left *
        characterSubsetProjection localBasis localSupport
          (fun member : subgroup => (basis.representation label).character member.val) right⁻¹ := by
  rw [characterSubsetBimodule_twoSided_trace]
  apply Finset.sum_congr rfl
  intro label _
  congr 1
  rw [characterSubsetProjection_convolution]
  · rfl
  · intro member conjugator
    change (basis.representation label).representation.character
      (conjugator.val * member.val * conjugator.val⁻¹) = _
    exact Representation.char_conj (basis.representation label).representation member.val conjugator.val

end CFSG.TwoRankLowerBound.Helpers
