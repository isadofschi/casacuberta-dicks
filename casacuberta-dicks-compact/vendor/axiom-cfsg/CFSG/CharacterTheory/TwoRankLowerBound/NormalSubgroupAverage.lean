/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/NormalSubgroupAverage.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.AbelianPGroupAlgebra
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
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.SimpleRing.Principal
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

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def normalSubgroupAverage {ring group : Type*} [CommRing ring] [Group group]
    (subgroup : Subgroup group) [Fintype subgroup] (cardUnit : ringˣ) : MonoidAlgebra ring group :=
  (cardUnit⁻¹ : ringˣ) • ∑ element : subgroup, MonoidAlgebra.single element.val 1

theorem normalSubgroupAverage_mul_single {ring group : Type*} [CommRing ring] [Group group]
    (subgroup : Subgroup group) [Fintype subgroup] (cardUnit : ringˣ) (element : subgroup) :
    normalSubgroupAverage subgroup cardUnit * MonoidAlgebra.single element.val 1 =
      normalSubgroupAverage subgroup cardUnit := by
  unfold normalSubgroupAverage
  rw [smul_mul_assoc, Finset.sum_mul]
  congr 1
  simp only [MonoidAlgebra.single_mul_single, mul_one, ← Subgroup.coe_mul]
  exact (Equiv.sum_comp (Equiv.mulRight element) (fun member : subgroup =>
    MonoidAlgebra.single member.val 1))

theorem single_mul_normalSubgroupAverage {ring group : Type*} [CommRing ring] [Group group]
    (subgroup : Subgroup group) [Fintype subgroup] (cardUnit : ringˣ) (element : subgroup) :
    MonoidAlgebra.single element.val 1 * normalSubgroupAverage subgroup cardUnit =
      normalSubgroupAverage subgroup cardUnit := by
  unfold normalSubgroupAverage
  rw [mul_smul_comm, Finset.mul_sum]
  congr 1
  simp only [MonoidAlgebra.single_mul_single, one_mul, ← Subgroup.coe_mul]
  exact (Equiv.sum_comp (Equiv.mulLeft element) (fun member : subgroup =>
    MonoidAlgebra.single member.val 1))

theorem normalSubgroupAverage_idempotent {ring group : Type*} [CommRing ring] [Group group]
    (subgroup : Subgroup group) [Fintype subgroup] (cardUnit : ringˣ)
    (hcard : (cardUnit : ring) = Nat.card subgroup) :
    IsIdempotentElem (normalSubgroupAverage subgroup cardUnit) := by
  change normalSubgroupAverage subgroup cardUnit * normalSubgroupAverage subgroup cardUnit = _
  conv_lhs => rhs; unfold normalSubgroupAverage
  rw [mul_smul_comm, Finset.mul_sum]
  simp only [normalSubgroupAverage_mul_single, Finset.sum_const, Finset.card_univ]
  rw [← Nat.card_eq_fintype_card, ← Nat.cast_smul_eq_nsmul ring, ← hcard]
  change ((cardUnit⁻¹ : ringˣ) : ring) • ((cardUnit : ring) • normalSubgroupAverage subgroup cardUnit) = _
  rw [smul_smul, Units.inv_mul, one_smul]

theorem normalSubgroupAverage_central {ring group : Type*} [CommRing ring] [Group group]
    [Fintype group]
    (subgroup : Subgroup group) [subgroup.Normal] [Fintype subgroup] (cardUnit : ringˣ) :
    ∀ value : MonoidAlgebra ring group, Commute (normalSubgroupAverage subgroup cardUnit) value := by
  intro value
  have hsingle : ∀ element : group,
      Commute (normalSubgroupAverage subgroup cardUnit) (MonoidAlgebra.single element 1) := by
    intro element
    change normalSubgroupAverage subgroup cardUnit * MonoidAlgebra.single element 1 =
      MonoidAlgebra.single element 1 * normalSubgroupAverage subgroup cardUnit
    unfold normalSubgroupAverage
    rw [smul_mul_assoc, mul_smul_comm, Finset.sum_mul, Finset.mul_sum]
    congr 1
    simp only [MonoidAlgebra.single_mul_single, mul_one]
    apply Fintype.sum_equiv (MulAut.conjNormal (H := subgroup) element⁻¹).toEquiv
    intro member
    congr 1
    change member.val * element = element * ((MulAut.conjNormal (H := subgroup) element⁻¹) member).val
    rw [MulAut.conjNormal_apply]
    group
  conv_rhs => rw [← groupAlgebra_sum_single value]
  apply Commute.sum_right
  intro element _
  have hequal : MonoidAlgebra.single element (value.coeff element) =
      value.coeff element • (MonoidAlgebra.single element 1 : MonoidAlgebra ring group) := by
    rw [MonoidAlgebra.smul_single, smul_eq_mul, mul_one]
  rw [hequal]
  exact (hsingle element).smul_right _

end CFSG.TwoRankLowerBound.Helpers
