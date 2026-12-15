/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/LocalMatrixIdempotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationCoefficientExtension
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

theorem local_matrix_isUnit_iff_residue {ring index : Type*}
    [CommRing ring] [IsLocalRing ring] [Fintype index] [DecidableEq index]
    (matrix : Matrix index index ring) :
    IsUnit ((IsLocalRing.residue ring).mapMatrix matrix) ↔ IsUnit matrix := by
  rw [Matrix.isUnit_iff_isUnit_det, Matrix.isUnit_iff_isUnit_det,
    ← RingHom.map_det, isUnit_iff_ne_zero, IsLocalRing.residue_ne_zero_iff_isUnit]

theorem local_matrix_one_sub_isUnit_of_residue_zero {ring index : Type*}
    [CommRing ring] [IsLocalRing ring] [Fintype index] [DecidableEq index]
    (matrix : Matrix index index ring)
    (hzero : (IsLocalRing.residue ring).mapMatrix matrix = 0) :
    IsUnit (1 - matrix) := by
  apply (local_matrix_isUnit_iff_residue (1 - matrix)).mp
  rw [map_sub, map_one, hzero, sub_zero]
  exact isUnit_one

theorem local_matrix_idempotent_eq_zero_of_residue_zero {ring index : Type*}
    [CommRing ring] [IsLocalRing ring] [Fintype index] [DecidableEq index]
    (matrix : Matrix index index ring) (hidempotent : IsIdempotentElem matrix)
    (hzero : (IsLocalRing.residue ring).mapMatrix matrix = 0) : matrix = 0 := by
  have hunit := local_matrix_one_sub_isUnit_of_residue_zero matrix hzero
  have hequal : (1 - matrix) * matrix = (1 - matrix) * 0 := by
    rw [sub_mul, one_mul, hidempotent.eq, sub_self, mul_zero]
  exact hunit.mul_left_cancel hequal

theorem local_permutation_one_sub_isUnit_of_residue_zero {ring points : Type*}
    [CommRing ring] [IsLocalRing ring] [Fintype points]
    (operator : Module.End ring (MonoidAlgebra ring points))
    (hzero : permutationCoefficientExtension (IsLocalRing.residue ring) operator = 0) :
    IsUnit (1 - operator) := by
  let equivalence := LinearMap.toMatrixAlgEquiv (MonoidAlgebra.basis points ring)
  have hmatrix : (IsLocalRing.residue ring).mapMatrix (equivalence operator) = 0 := by
    have hequal := permutationCoefficientExtension_matrix (IsLocalRing.residue ring) operator
    rw [hzero, map_zero] at hequal
    exact hequal.symm
  have hunit := local_matrix_one_sub_isUnit_of_residue_zero (equivalence operator) hmatrix
  rw [← map_one equivalence, ← map_sub equivalence] at hunit
  exact (MulEquiv.isUnit_map equivalence).mp hunit

end CFSG.TwoRankLowerBound.Helpers
