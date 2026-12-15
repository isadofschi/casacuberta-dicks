/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/PGroupAlgebraUnits.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AbelianPGroupAlgebra
public import CFSG.CharacterTheory.TwoRankLowerBound.GroupAlgebraUnitResidue
public import CFSG.CharacterTheory.TwoRankLowerBound.RegularDeterminantPGroup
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

theorem p_group_algebra_isUnit_iff {field group : Type*}
    [Field field] [Group group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] [CharP field prime] (hgroup : IsPGroup prime group)
    (value : MonoidAlgebra field group) :
    IsUnit value ↔ groupAlgebraAugmentation field group value ≠ 0 := by
  let := Fintype.ofFinite group
  rw [groupAlgebra_isUnit_iff_leftMultiplicationDet,
    groupAlgebra_p_group_leftMultiplicationDet prime hgroup, isUnit_iff_ne_zero]
  exact pow_ne_zero_iff (Nat.card_pos.ne')

theorem local_p_group_algebra_isUnit_iff {ring group : Type*}
    [CommRing ring] [IsLocalRing ring] [Group group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime group) (value : MonoidAlgebra ring group) :
    IsUnit value ↔ IsUnit (groupAlgebraAugmentation ring group value) := by
  rw [← groupAlgebra_isUnit_iff_residue (IsLocalRing.residue ring)
    (fun coefficient => isUnit_iff_ne_zero.trans
      (IsLocalRing.residue_ne_zero_iff_isUnit coefficient)),
    p_group_algebra_isUnit_iff prime hgroup, groupAlgebraAugmentation_map,
    IsLocalRing.residue_ne_zero_iff_isUnit]

theorem local_p_group_algebra_unit_or_complement {ring group : Type*}
    [CommRing ring] [IsLocalRing ring] [Group group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime group) (value : MonoidAlgebra ring group) :
    IsUnit value ∨ IsUnit (1 - value) := by
  rw [local_p_group_algebra_isUnit_iff prime hgroup,
    local_p_group_algebra_isUnit_iff prime hgroup, map_sub, map_one]
  exact IsLocalRing.isUnit_or_isUnit_one_sub_self _

theorem idempotent_eq_zero_or_one_of_unit_or_complement {ring : Type*} [Ring ring]
    (value : ring) (hidempotent : IsIdempotentElem value)
    (hunit : IsUnit value ∨ IsUnit (1 - value)) : value = 0 ∨ value = 1 := by
  rcases hunit with hunit | hunit
  · exact Or.inr (hunit.mul_left_cancel (by simpa only [mul_one] using hidempotent.eq))
  · left
    have hzero : (1 - value) * value = 0 := by
      rw [sub_mul, one_mul, hidempotent.eq, sub_self]
    exact hunit.mul_left_cancel (hzero.trans (mul_zero _).symm)

theorem local_p_group_algebra_idempotent_eq_zero_or_one {ring group : Type*}
    [CommRing ring] [IsLocalRing ring] [Group group] [Finite group]
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime group) (value : MonoidAlgebra ring group)
    (hidempotent : IsIdempotentElem value) : value = 0 ∨ value = 1 :=
  idempotent_eq_zero_or_one_of_unit_or_complement value hidempotent
    (local_p_group_algebra_unit_or_complement prime hgroup value)

end CFSG.TwoRankLowerBound.Helpers
