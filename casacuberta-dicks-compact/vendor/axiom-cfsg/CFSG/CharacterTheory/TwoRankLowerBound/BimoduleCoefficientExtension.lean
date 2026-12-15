/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/BimoduleCoefficientExtension.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.BrauerBimoduleReduction
public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationCoefficientExtension
public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationFixedBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.SubgroupProjectionMultipliers
public import CFSG.CharacterTheory.TwoRankLowerBound.TwoSidedPermutation
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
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
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem groupAlgebra_subgroup_inclusion_map_coefficients {ring target group : Type*}
    [CommRing ring] [CommRing target] [Group group] [Fintype group]
    (embedding : ring →+* target) (subgroup : Subgroup group) (value : MonoidAlgebra ring subgroup) :
    MonoidAlgebra.mapRingHom group embedding (MonoidAlgebra.mapDomainRingHom ring subgroup.subtype value) =
      MonoidAlgebra.mapDomainRingHom target subgroup.subtype (MonoidAlgebra.mapRingHom subgroup embedding value) := by
  ext element
  by_cases hmember : element ∈ subgroup
  · let member : subgroup := ⟨element, hmember⟩
    change (MonoidAlgebra.mapRingHom group embedding
      (MonoidAlgebra.mapDomainRingHom ring subgroup.subtype value)).coeff member.val =
      (MonoidAlgebra.mapDomainRingHom target subgroup.subtype
        (MonoidAlgebra.mapRingHom subgroup embedding value)).coeff member.val
    rw [MonoidAlgebra.coeff_mapRingHom, groupAlgebra_subgroup_inclusion_coeff,
      groupAlgebra_subgroup_inclusion_coeff, MonoidAlgebra.coeff_mapRingHom]
  · rw [MonoidAlgebra.coeff_mapRingHom, groupAlgebra_subgroup_inclusion_coeff_zero _ _ _ hmember,
      groupAlgebra_subgroup_inclusion_coeff_zero _ _ _ hmember, map_zero]

theorem permutationCoefficientExtension_rightMultiplication {group : Type*} [Group group] [Fintype group]
    (ring : Subring ℂ) (coefficient : MonoidAlgebra ring group) :
    permutationCoefficientExtension ring.subtype (LinearMap.mulRight ring coefficient) =
      LinearMap.mulRight ℂ (MonoidAlgebra.mapRingHom group ring.subtype coefficient) := by
  apply (LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis group ℂ)).injective
  change LinearMap.toMatrix (MonoidAlgebra.basis group ℂ) (MonoidAlgebra.basis group ℂ)
    (permutationCoefficientExtension ring.subtype (LinearMap.mulRight ring coefficient)) =
      LinearMap.toMatrix (MonoidAlgebra.basis group ℂ) (MonoidAlgebra.basis group ℂ)
        (LinearMap.mulRight ℂ (MonoidAlgebra.mapRingHom group ring.subtype coefficient))
  rw [permutationCoefficientExtension_matrix]
  ext row column
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, LinearMap.toMatrix_apply,
    MonoidAlgebra.basis_apply, monoidAlgebra_basis_repr_coeff, LinearMap.mulRight_apply,
    MonoidAlgebra.coeff_single_mul_apply, one_mul, MonoidAlgebra.coeff_mapRingHom]

theorem permutationCoefficientExtension_subgroupBimodule {group : Type*} [Group group] [Fintype group]
    (ring : Subring ℂ) (subgroup : Subgroup group) (left : MonoidAlgebra ring group)
    (right : MonoidAlgebra ring subgroup) :
    permutationCoefficientExtension ring.subtype (subgroupBimoduleProjection subgroup left right) =
      subgroupBimoduleProjection subgroup (MonoidAlgebra.mapRingHom group ring.subtype left)
        (MonoidAlgebra.mapRingHom subgroup ring.subtype right) := by
  change permutationCoefficientExtension ring.subtype
    (Algebra.lmul ring (MonoidAlgebra ring group) left *
      LinearMap.mulRight ring (MonoidAlgebra.mapDomainRingHom ring subgroup.subtype right)) = _
  rw [map_mul, permutationCoefficientExtension_leftMultiplication,
    permutationCoefficientExtension_rightMultiplication, groupAlgebra_subgroup_inclusion_map_coefficients]
  rfl

end CFSG.TwoRankLowerBound.Helpers
