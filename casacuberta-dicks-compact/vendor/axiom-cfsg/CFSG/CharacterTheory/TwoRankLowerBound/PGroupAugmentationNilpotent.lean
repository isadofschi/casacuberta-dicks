/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/PGroupAugmentationNilpotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AbelianPGroupAlgebra
public import CFSG.CharacterTheory.TwoRankLowerBound.PGroupAlgebraUnits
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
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

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem p_group_augmentation_le_jacobson {field group : Type*}
    [Field field] [Group group] [Finite group] (prime : ℕ) [Fact prime.Prime] [CharP field prime]
    (hgroup : IsPGroup prime group) :
    RingHom.ker (groupAlgebraAugmentation field group) ≤ Ring.jacobson (MonoidAlgebra field group) := by
  intro value hvalue
  rw [← Ideal.jacobson_bot]
  apply (Ideal.mem_jacobson_iff (I := ⊥)).mpr
  intro multiplier
  have hunit : IsUnit (1 + multiplier * value) := by
    rw [p_group_algebra_isUnit_iff prime hgroup, map_add, map_mul, hvalue, map_one, mul_zero, add_zero]
    exact one_ne_zero
  obtain ⟨unit, hunitValue⟩ := hunit
  refine ⟨(unit⁻¹ : (MonoidAlgebra field group)ˣ), ?_⟩
  apply Ideal.mem_bot.mpr
  have hequal : (unit⁻¹ : (MonoidAlgebra field group)ˣ) * (1 + multiplier * value) = 1 := by
    rw [← hunitValue]
    exact Units.inv_mul unit
  rw [mul_add, mul_one, ← mul_assoc] at hequal
  rw [add_comm] at hequal
  exact sub_eq_zero.mpr hequal

theorem ideal_pow_mono {ring : Type*} [Semiring ring] (left right : Ideal ring)
    (hcontains : left ≤ right) (exponent : ℕ) : left ^ exponent ≤ right ^ exponent := by
  induction exponent with
  | zero => exact le_refl _
  | succ exponent hinduction =>
    change left ^ exponent * left ≤ right ^ exponent * right
    exact Ideal.mul_mono hinduction hcontains

theorem p_group_augmentation_nilpotent {field group : Type*}
    [Field field] [Group group] [Finite group] (prime : ℕ) [Fact prime.Prime] [CharP field prime]
    (hgroup : IsPGroup prime group) :
    IsNilpotent (RingHom.ker (groupAlgebraAugmentation field group)) := by
  let : IsArtinianRing (MonoidAlgebra field group) := IsArtinianRing.of_finite field _
  obtain ⟨exponent, hpower⟩ :=
    IsSemiprimaryRing.isNilpotent (R := MonoidAlgebra field group)
  refine ⟨exponent, ?_⟩
  apply le_antisymm _ bot_le
  exact (ideal_pow_mono _ _ (p_group_augmentation_le_jacobson (field := field) prime hgroup) exponent).trans
    (by simpa only [hpower, Ideal.zero_eq_bot] using (le_refl (⊥ : Ideal (MonoidAlgebra field group))))

theorem p_group_augmentation_element_nilpotent {field group : Type*}
    [Field field] [Group group] [Finite group] (prime : ℕ) [Fact prime.Prime] [CharP field prime]
    (hgroup : IsPGroup prime group) (value : MonoidAlgebra field group)
    (hzero : groupAlgebraAugmentation field group value = 0) : IsNilpotent value := by
  obtain ⟨exponent, hpower⟩ := p_group_augmentation_nilpotent (field := field) prime hgroup
  refine ⟨exponent, ?_⟩
  have hmember := Ideal.pow_mem_pow (I := RingHom.ker (groupAlgebraAugmentation field group)) hzero exponent
  rw [hpower, Ideal.zero_eq_bot, Ideal.mem_bot] at hmember
  exact hmember

end CFSG.TwoRankLowerBound.Helpers
