/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/NormalAverageQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.NormalSubgroupAverage
public import CFSG.CharacterTheory.TwoRankLowerBound.PGroupAlgebraUnits
public import CFSG.CharacterTheory.TwoRankLowerBound.QuotientGroupAlgebraEndomorphisms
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
public import Mathlib.RingTheory.PiTensorProduct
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

open scoped BigOperators Classical

namespace CFSG.TwoRankLowerBound.Helpers

theorem normalSubgroupAverage_single_eq_of_quotient_eq {ring source target : Type*}
    [CommRing ring] [Group source] [Fintype source] [Group target]
    (quotient : source →* target) [Fintype quotient.ker] (cardUnit : ringˣ)
    (left right : source) (hequal : quotient left = quotient right) :
    normalSubgroupAverage quotient.ker cardUnit * MonoidAlgebra.single left 1 =
      normalSubgroupAverage quotient.ker cardUnit * MonoidAlgebra.single right 1 := by
  let difference : quotient.ker := ⟨right * left⁻¹, by
    change quotient (right * left⁻¹) = 1
    rw [map_mul, map_inv, hequal, mul_inv_cancel]⟩
  have hright : right = difference.val * left := by
    dsimp only [difference]
    group
  rw [hright, ← show MonoidAlgebra.single difference.val 1 *
    MonoidAlgebra.single left 1 = (MonoidAlgebra.single (difference.val * left) 1 :
      MonoidAlgebra ring source) by simp only [MonoidAlgebra.single_mul_single, one_mul], ← mul_assoc,
    normalSubgroupAverage_mul_single quotient.ker cardUnit difference]

noncomputable def normalAverageQuotientSection {ring source target : Type*}
    [CommRing ring] [Group source] [Fintype source] [Group target]
    (quotient : source →* target) (hsurjective : Function.Surjective quotient)
    [Fintype quotient.ker] (cardUnit : ringˣ) :
    MonoidAlgebra ring target →ₗ[ring] MonoidAlgebra ring source :=
  (MonoidAlgebra.basis target ring).constr ring (fun element =>
    normalSubgroupAverage quotient.ker cardUnit *
      MonoidAlgebra.single (Classical.choose (hsurjective element)) 1)

theorem normalAverageQuotientSection_single {ring source target : Type*}
    [CommRing ring] [Group source] [Fintype source] [Group target]
    (quotient : source →* target) (hsurjective : Function.Surjective quotient)
    [Fintype quotient.ker] (cardUnit : ringˣ) (element : target) :
    normalAverageQuotientSection quotient hsurjective cardUnit (MonoidAlgebra.single element 1) =
      normalSubgroupAverage quotient.ker cardUnit *
        MonoidAlgebra.single (Classical.choose (hsurjective element)) 1 := by
  exact (MonoidAlgebra.basis target ring).constr_basis ring _ element

theorem normalAverageQuotientSection_mapDomain {ring source target : Type*}
    [CommRing ring] [Group source] [Fintype source] [Group target]
    (quotient : source →* target) (hsurjective : Function.Surjective quotient)
    [Fintype quotient.ker] (cardUnit : ringˣ) (value : MonoidAlgebra ring source) :
    normalAverageQuotientSection quotient hsurjective cardUnit
        (MonoidAlgebra.mapDomainRingHom ring quotient value) =
      normalSubgroupAverage quotient.ker cardUnit * value := by
  have hequal : (normalAverageQuotientSection quotient hsurjective cardUnit).comp
      (MonoidAlgebra.mapDomainAlgHom ring ring quotient).toLinearMap =
        Algebra.lmul ring (MonoidAlgebra ring source) (normalSubgroupAverage quotient.ker cardUnit) := by
    apply (MonoidAlgebra.basis source ring).ext
    intro element
    change normalAverageQuotientSection quotient hsurjective cardUnit
      (MonoidAlgebra.mapDomainRingHom ring quotient (MonoidAlgebra.single element 1)) = _
    rw [MonoidAlgebra.mapDomainRingHom_apply, MonoidAlgebra.mapDomain_single,
      normalAverageQuotientSection_single]
    exact normalSubgroupAverage_single_eq_of_quotient_eq quotient cardUnit _ element
      (Classical.choose_spec (hsurjective (quotient element)))
  exact congrArg (fun operator : Module.End ring (MonoidAlgebra ring source) => operator value) hequal

theorem normalSubgroupAverage_mapDomain {ring source target : Type*}
    [CommRing ring] [Group source] [Fintype source] [Group target]
    (quotient : source →* target) [Fintype quotient.ker] (cardUnit : ringˣ)
    (hcard : (cardUnit : ring) = Nat.card quotient.ker) :
    MonoidAlgebra.mapDomainRingHom ring quotient (normalSubgroupAverage quotient.ker cardUnit) = 1 := by
  change MonoidAlgebra.mapDomainAlgHom ring ring quotient (normalSubgroupAverage quotient.ker cardUnit) = 1
  have hkernel : ∀ element : quotient.ker, quotient element.val = 1 :=
    fun element => MonoidHom.mem_ker.mp element.property
  unfold normalSubgroupAverage
  change MonoidAlgebra.mapDomainAlgHom ring ring quotient
    (((cardUnit⁻¹ : ringˣ) : ring) • ∑ element : quotient.ker, MonoidAlgebra.single element.val 1) = 1
  rw [map_smul, map_sum]
  simp only [MonoidAlgebra.mapDomainAlgHom_apply, MonoidAlgebra.mapDomain_single, hkernel,
    Finset.sum_const, Finset.card_univ]
  rw [← Nat.card_eq_fintype_card, ← Nat.cast_smul_eq_nsmul ring, ← hcard]
  change ((cardUnit⁻¹ : ringˣ) : ring) • ((cardUnit : ring) • (1 : MonoidAlgebra ring target)) = 1
  rw [smul_smul, Units.inv_mul, one_smul]

theorem normalAverageQuotientSection_rightInverse {ring source target : Type*}
    [CommRing ring] [Group source] [Fintype source] [Group target]
    (quotient : source →* target) (hsurjective : Function.Surjective quotient)
    [Fintype quotient.ker] (cardUnit : ringˣ) (hcard : (cardUnit : ring) = Nat.card quotient.ker) :
    Function.RightInverse (normalAverageQuotientSection quotient hsurjective cardUnit)
      (MonoidAlgebra.mapDomainRingHom ring quotient) := by
  intro value
  obtain ⟨preimage, rfl⟩ := groupAlgebra_mapDomain_surjective quotient hsurjective value
  rw [normalAverageQuotientSection_mapDomain, map_mul, normalSubgroupAverage_mapDomain quotient cardUnit hcard,
    one_mul]

theorem normal_average_idempotent_eq_zero_or_average {ring source target : Type*}
    [CommRing ring] [IsLocalRing ring] [Group source] [Fintype source] [Group target] [Finite target]
    (quotient : source →* target) (hsurjective : Function.Surjective quotient)
    [Fintype quotient.ker] (cardUnit : ringˣ) (hcard : (cardUnit : ring) = Nat.card quotient.ker)
    (prime : ℕ) [Fact prime.Prime] [CharP (IsLocalRing.ResidueField ring) prime]
    (hgroup : IsPGroup prime target) (value : MonoidAlgebra ring source)
    (hidempotent : IsIdempotentElem value)
    (hsupport : normalSubgroupAverage quotient.ker cardUnit * value = value) :
    value = 0 ∨ value = normalSubgroupAverage quotient.ker cardUnit := by
  rcases local_p_group_algebra_idempotent_eq_zero_or_one prime hgroup
    (MonoidAlgebra.mapDomainRingHom ring quotient value)
    (hidempotent.map (MonoidAlgebra.mapDomainRingHom ring quotient)) with hzero | hone
  · left
    rw [← hsupport, ← normalAverageQuotientSection_mapDomain quotient hsurjective cardUnit,
      hzero, map_zero]
  · right
    have haverage := normalAverageQuotientSection_mapDomain quotient hsurjective cardUnit
      (normalSubgroupAverage quotient.ker cardUnit)
    rw [normalSubgroupAverage_mapDomain quotient cardUnit hcard,
      (normalSubgroupAverage_idempotent quotient.ker cardUnit hcard).eq] at haverage
    rw [← hsupport, ← normalAverageQuotientSection_mapDomain quotient hsurjective cardUnit, hone, haverage]

end CFSG.TwoRankLowerBound.Helpers
