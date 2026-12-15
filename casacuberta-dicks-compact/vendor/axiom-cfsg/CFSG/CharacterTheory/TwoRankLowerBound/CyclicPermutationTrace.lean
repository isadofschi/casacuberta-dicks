/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/CyclicPermutationTrace.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.PermutationCoefficientExtension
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

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem cyclicPermutation_summand_trace_zero {ring points : Type*}
    [CommRing ring] [IsDomain ring] [IsLocalRing ring] [Fintype points]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (primary complement : Equiv.Perm points) (exponent : ℕ)
    (hprimary : orderOf primary = prime ^ exponent)
    (hfixedpointFree : ∀ point : points, primary point ≠ point)
    (hparts : Commute primary complement) (period : ℕ) (hcomplement : complement ^ period = 1)
    (periodUnit root : ringˣ) (hunit : (periodUnit : ring) = period)
    (hroot : IsPrimitiveRoot (root : ring) period)
    (projection : Module.End ring (MonoidAlgebra ring points))
    (hidempotent : IsIdempotentElem projection)
    (hprojectionPrimary : Commute projection (Representation.ofMulAction ring (Equiv.Perm points) points primary))
    (hprojectionComplement : Commute projection (Representation.ofMulAction ring (Equiv.Perm points) points complement)) :
    LinearMap.trace ring (MonoidAlgebra ring points)
      (projection * Representation.ofMulAction ring (Equiv.Perm points) points (complement * primary)) = 0 := by
  let group := Subgroup.zpowers primary
  let : CommGroup group := IsCyclic.commGroup
  have hgroup : IsPGroup prime group := IsPGroup.of_card (by rw [Nat.card_zpowers, hprimary])
  let element : group := ⟨primary, Subgroup.mem_zpowers primary⟩
  let representation := Representation.ofMulAction ring (Equiv.Perm points) points
  let operator := representation complement
  have hrepresentation : ∀ member : group,
      Representation.ofMulAction ring group points member = representation member.val := by
    intro member
    apply LinearMap.ext
    intro value
    ext point
    change ((Representation.ofMulAction ring group points member) value).coeff point =
      ((Representation.ofMulAction ring (Equiv.Perm points) points member.val) value).coeff point
    simp only [Representation.coeff_ofMulAction]
    rfl
  have hprojection : ∀ member : group,
      Commute projection (Representation.ofMulAction ring group points member) := by
    intro member
    obtain ⟨power, hmember, hequal⟩ := Finset.mem_image.mp
      (((isOfFinOrder_of_finite primary).mem_zpowers_iff_mem_range_orderOf).mp member.property)
    rw [hrepresentation, ← hequal, map_pow]
    exact hprojectionPrimary.pow_right power
  have hoperator : ∀ member : group,
      Commute operator (Representation.ofMulAction ring group points member) := by
    intro member
    obtain ⟨power, hmember, hequal⟩ := Finset.mem_image.mp
      (((isOfFinOrder_of_finite primary).mem_zpowers_iff_mem_range_orderOf).mp member.property)
    rw [hrepresentation, ← hequal, map_pow]
    exact (hparts.symm.map representation).pow_right power
  have hperiod : operator ^ period = 1 := by
    change (representation complement) ^ period = 1
    rw [← map_pow, hcomplement, map_one]
  have htrace := finite_p_action_equivariant_summand_trace_zero prime hgroup element hfixedpointFree
    period periodUnit root hunit hroot operator projection hoperator hprojection hperiod hidempotent
      hprojectionComplement
  rw [hrepresentation] at htrace
  change LinearMap.trace ring (MonoidAlgebra ring points)
    (projection * representation complement * representation primary) = 0 at htrace
  rw [mul_assoc, ← map_mul] at htrace
  exact htrace

theorem cyclicPermutation_extended_summand_trace_zero {ring target points : Type*}
    [CommRing ring] [IsDomain ring] [IsLocalRing ring] [CommRing target] [Fintype points]
    (embedding : ring →+* target) (prime : ℕ) [Fact prime.Prime]
    [CharP (IsLocalRing.ResidueField ring) prime]
    (primary complement : Equiv.Perm points) (exponent : ℕ)
    (hprimary : orderOf primary = prime ^ exponent)
    (hfixedpointFree : ∀ point : points, primary point ≠ point)
    (hparts : Commute primary complement) (period : ℕ) (hcomplement : complement ^ period = 1)
    (periodUnit root : ringˣ) (hunit : (periodUnit : ring) = period)
    (hroot : IsPrimitiveRoot (root : ring) period)
    (projection : Module.End ring (MonoidAlgebra ring points))
    (hidempotent : IsIdempotentElem projection)
    (hprojectionPrimary : Commute projection (Representation.ofMulAction ring (Equiv.Perm points) points primary))
    (hprojectionComplement : Commute projection (Representation.ofMulAction ring (Equiv.Perm points) points complement)) :
    LinearMap.trace target (MonoidAlgebra target points)
      (permutationCoefficientExtension embedding projection *
        Representation.ofMulAction target (Equiv.Perm points) points (complement * primary)) = 0 := by
  rw [← permutationCoefficientExtension_translation embedding, ← map_mul,
    permutationCoefficientExtension_trace,
    cyclicPermutation_summand_trace_zero prime primary complement exponent hprimary hfixedpointFree
      hparts period hcomplement periodUnit root hunit hroot projection hidempotent
      hprojectionPrimary hprojectionComplement,
    map_zero]

end CFSG.TwoRankLowerBound.Helpers
