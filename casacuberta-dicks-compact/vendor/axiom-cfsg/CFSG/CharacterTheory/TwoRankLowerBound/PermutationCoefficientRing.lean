/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/PermutationCoefficientRing.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CyclicPermutationTrace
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

theorem local_residue_prime_complement_unit {ring : Type*} [CommRing ring] [IsLocalRing ring]
    (prime : ℕ) [CharP (IsLocalRing.ResidueField ring) prime] (period : ℕ)
    (hcoprime : ¬ prime ∣ period) : IsUnit (period : ring) := by
  apply (IsLocalRing.residue_ne_zero_iff_isUnit _).mp
  rw [map_natCast]
  exact mt (CharP.cast_eq_zero_iff (IsLocalRing.ResidueField ring) prime period).mp hcoprime

theorem complex_subring_primitiveRoot_unit (ring : Subring ℂ) (period : ℕ)
    (hpositive : 0 < period) (hroots : ∀ root : ℂ, root ^ period = 1 → root ∈ ring) :
    ∃ root : ringˣ, IsPrimitiveRoot (root : ring) period := by
  let complexRoot := Complex.exp (2 * (Real.pi : ℂ) * Complex.I / period)
  have hprimitive : IsPrimitiveRoot complexRoot period := Complex.isPrimitiveRoot_exp period
    (Nat.ne_of_gt hpositive)
  let coefficient : ring := ⟨complexRoot, hroots complexRoot hprimitive.pow_eq_one⟩
  have hcoefficient : IsPrimitiveRoot coefficient period := hprimitive.of_map_of_injective ring.subtype_injective
  have hunit := hcoefficient.isUnit (Nat.ne_of_gt hpositive)
  exact ⟨hunit.unit, by rw [hunit.unit_spec]; exact hcoefficient⟩

theorem complex_local_cyclicPermutation_summand_trace_zero (ring : Subring ℂ) [IsLocalRing ring]
    {points : Type*} [Fintype points] (prime : ℕ) [Fact prime.Prime]
    [CharP (IsLocalRing.ResidueField ring) prime]
    (primary complement : Equiv.Perm points) (exponent : ℕ)
    (hprimary : orderOf primary = prime ^ exponent)
    (hfixedpointFree : ∀ point : points, primary point ≠ point)
    (hparts : Commute primary complement) (period : ℕ) (hpositive : 0 < period)
    (hcoprime : ¬ prime ∣ period) (hcomplement : complement ^ period = 1)
    (hroots : ∀ root : ℂ, root ^ period = 1 → root ∈ ring)
    (projection : Module.End ring (MonoidAlgebra ring points))
    (hidempotent : IsIdempotentElem projection)
    (hprojectionPrimary : Commute projection (Representation.ofMulAction ring (Equiv.Perm points) points primary))
    (hprojectionComplement : Commute projection (Representation.ofMulAction ring (Equiv.Perm points) points complement)) :
    LinearMap.trace ℂ (MonoidAlgebra ℂ points)
      (permutationCoefficientExtension ring.subtype projection *
        Representation.ofMulAction ℂ (Equiv.Perm points) points (complement * primary)) = 0 := by
  obtain ⟨root, hroot⟩ := complex_subring_primitiveRoot_unit ring period hpositive hroots
  have hperiodUnit := local_residue_prime_complement_unit prime period hcoprime (ring := ring)
  exact cyclicPermutation_extended_summand_trace_zero ring.subtype prime primary complement exponent
    hprimary hfixedpointFree hparts period hcomplement hperiodUnit.unit root hperiodUnit.unit_spec hroot
    projection hidempotent hprojectionPrimary hprojectionComplement

end CFSG.TwoRankLowerBound.Helpers
