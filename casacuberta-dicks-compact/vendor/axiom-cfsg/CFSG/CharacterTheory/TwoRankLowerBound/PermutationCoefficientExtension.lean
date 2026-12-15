/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/PermutationCoefficientExtension.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationTraceVanishing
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

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def permutationCoefficientExtension {ring target points : Type*}
    [CommRing ring] [CommRing target] [Fintype points] (embedding : ring →+* target) :
    Module.End ring (MonoidAlgebra ring points) →+* Module.End target (MonoidAlgebra target points) :=
  (LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis points target)).symm.toRingHom.comp
    (embedding.mapMatrix.comp
      (LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis points ring)).toRingHom)

theorem permutationCoefficientExtension_matrix {ring target points : Type*}
    [CommRing ring] [CommRing target] [Fintype points] (embedding : ring →+* target)
    (operator : Module.End ring (MonoidAlgebra ring points)) :
    LinearMap.toMatrix (MonoidAlgebra.basis points target) (MonoidAlgebra.basis points target)
      (permutationCoefficientExtension embedding operator) =
      embedding.mapMatrix (LinearMap.toMatrix (MonoidAlgebra.basis points ring)
        (MonoidAlgebra.basis points ring) operator) := by
  change (LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis points target))
    ((LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis points target)).symm
      (embedding.mapMatrix ((LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis points ring)) operator))) = _
  exact (LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis points target)).apply_symm_apply _

theorem permutationCoefficientExtension_trace {ring target points : Type*}
    [CommRing ring] [CommRing target] [Fintype points] (embedding : ring →+* target)
    (operator : Module.End ring (MonoidAlgebra ring points)) :
    LinearMap.trace target (MonoidAlgebra target points) (permutationCoefficientExtension embedding operator) =
      embedding (LinearMap.trace ring (MonoidAlgebra ring points) operator) := by
  rw [LinearMap.trace_eq_matrix_trace target (MonoidAlgebra.basis points target),
    permutationCoefficientExtension_matrix,
    LinearMap.trace_eq_matrix_trace ring (MonoidAlgebra.basis points ring)]
  simp only [Matrix.trace, RingHom.mapMatrix_apply, Matrix.diag_map, map_sum]
  rfl

theorem permutationCoefficientExtension_translation {ring target group points : Type*}
    [CommRing ring] [CommRing target] [Group group] [MulAction group points] [Fintype points]
    (embedding : ring →+* target) (element : group) :
    permutationCoefficientExtension embedding (Representation.ofMulAction ring group points element) =
      Representation.ofMulAction target group points element := by
  apply (LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis points target)).injective
  change LinearMap.toMatrix (MonoidAlgebra.basis points target) (MonoidAlgebra.basis points target)
    (permutationCoefficientExtension embedding (Representation.ofMulAction ring group points element)) =
      LinearMap.toMatrix (MonoidAlgebra.basis points target) (MonoidAlgebra.basis points target)
        (Representation.ofMulAction target group points element)
  rw [permutationCoefficientExtension_matrix]
  ext row column
  simp only [RingHom.mapMatrix_apply, Matrix.map_apply, LinearMap.toMatrix_apply,
    MonoidAlgebra.basis_apply]
  change embedding (((Representation.ofMulAction ring group points element)
    (MonoidAlgebra.single column 1)).coeff row) =
      ((Representation.ofMulAction target group points element) (MonoidAlgebra.single column 1)).coeff row
  simp only [Representation.ofMulAction_single, MonoidAlgebra.coeff_single, Finsupp.single_apply]
  split_ifs <;> simp

theorem finite_p_action_extended_summand_trace_zero {ring target group points : Type*}
    [CommRing ring] [IsDomain ring] [IsLocalRing ring] [CommRing target]
    [CommGroup group] [Finite group] [MulAction group points] [Fintype points]
    (embedding : ring →+* target) (prime : ℕ) [Fact prime.Prime]
    [CharP (IsLocalRing.ResidueField ring) prime] (hgroup : IsPGroup prime group)
    (element : group) (hfixedpointFree : ∀ point : points, element • point ≠ point)
    (period : ℕ) (periodUnit root : ringˣ) (hunit : (periodUnit : ring) = period)
    (hroot : IsPrimitiveRoot (root : ring) period)
    (operator projection : Module.End ring (MonoidAlgebra ring points))
    (hoperator : ∀ member : group, Commute operator (Representation.ofMulAction ring group points member))
    (hprojection : ∀ member : group, Commute projection (Representation.ofMulAction ring group points member))
    (hperiod : operator ^ period = 1) (hidempotent : IsIdempotentElem projection)
    (hcommute : Commute projection operator) :
    LinearMap.trace target (MonoidAlgebra target points)
      (permutationCoefficientExtension embedding projection * permutationCoefficientExtension embedding operator *
        Representation.ofMulAction target group points element) = 0 := by
  rw [← permutationCoefficientExtension_translation embedding element, ← map_mul, ← map_mul,
    permutationCoefficientExtension_trace,
    finite_p_action_equivariant_summand_trace_zero prime hgroup element hfixedpointFree
      period periodUnit root hunit hroot operator projection hoperator hprojection hperiod hidempotent hcommute,
    map_zero]

end CFSG.TwoRankLowerBound.Helpers
