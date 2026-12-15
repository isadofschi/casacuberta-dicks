/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/InvariantHallIntersection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleConjugation
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedNormalizedPrimeHull
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
public import CFSG.LocalAnalysis.SignalizerFunctor.HallTransport
public import CFSG.LocalAnalysis.SignalizerFunctor.SemidirectHall
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RingTheory.Radical.NatInt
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
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

universe actorUniverse groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {ActorType : Type actorUniverse} [Group ActorType]
variable {GroupType : Type groupUniverse} [Group GroupType]
variable [MulDistribMulAction ActorType GroupType]

@[expose] def invariantHallIntersection (primes : Set ℕ) : Subgroup GroupType :=
  ⨅ (hall : Subgroup GroupType)
    (_ : IsHallSubgroup primes hall ∧
      ∀ actorElement : ActorType, ∀ element ∈ hall, actorElement • element ∈ hall), hall

theorem invariant_hall_intersection_le (primes : Set ℕ) (hall : Subgroup GroupType)
    (hall_property : IsHallSubgroup primes hall)
    (invariant : ∀ actorElement : ActorType, ∀ element ∈ hall, actorElement • element ∈ hall) :
    invariantHallIntersection (ActorType := ActorType) primes ≤ hall :=
  (iInf_le _ hall).trans (iInf_le _ ⟨hall_property, invariant⟩)

theorem invariant_conjugate_of_fixed (subgroup : Subgroup GroupType)
    (invariant : ∀ actorElement : ActorType, ∀ element ∈ subgroup,
      actorElement • element ∈ subgroup)
    (element : GroupType) (fixed : ∀ actorElement : ActorType, actorElement • element = element) :
    ∀ actorElement : ActorType, ∀ representative ∈ conjugateSubgroup element subgroup,
      actorElement • representative ∈ conjugateSubgroup element subgroup := by
  intro actorElement representative member
  obtain ⟨original, original_member, rfl⟩ := member
  refine ⟨actorElement • original, invariant actorElement original original_member, ?_⟩
  change element * (actorElement • original) * element⁻¹ =
    actorElement • (element * original * element⁻¹)
  rw [MulDistribMulAction.smul_mul, MulDistribMulAction.smul_mul, smul_inv', fixed]

theorem invariant_hall_intersection_invariant (primes : Set ℕ) :
    ∀ actorElement : ActorType,
      ∀ element ∈ invariantHallIntersection (ActorType := ActorType) (GroupType := GroupType) primes,
        actorElement • element ∈ invariantHallIntersection (ActorType := ActorType)
          (GroupType := GroupType) primes := by
  intro actorElement element member
  apply Subgroup.mem_iInf.mpr
  intro hall
  apply Subgroup.mem_iInf.mpr
  intro property
  exact property.2 actorElement element (invariant_hall_intersection_le primes hall property.1
    property.2 member)

theorem invariant_hall_intersection_fixed_normalized (primes : Set ℕ) :
    FixedPoints.subgroup ActorType GroupType ≤ Subgroup.normalizer
      (invariantHallIntersection (ActorType := ActorType) (GroupType := GroupType) primes :
        Set GroupType) := by
  apply Subgroup.le_normalizer_iff.mpr
  intro element fixed representative member
  apply Subgroup.mem_iInf.mpr
  intro hall
  apply Subgroup.mem_iInf.mpr
  intro property
  have inverse_fixed : ∀ actorElement : ActorType, actorElement • element⁻¹ = element⁻¹ := by
    intro actorElement
    rw [smul_inv', fixed actorElement]
  have inverseHall_invariant := invariant_conjugate_of_fixed hall property.2 element⁻¹ inverse_fixed
  have member_inverseHall := invariant_hall_intersection_le primes
    (conjugateSubgroup element⁻¹ hall) (hall_conjugate primes hall element⁻¹ property.1)
    inverseHall_invariant member
  have mapped := Subgroup.mem_map_of_mem (MulAut.conj element).toMonoidHom member_inverseHall
  change element * representative * element⁻¹ ∈
    conjugateSubgroup element (conjugateSubgroup element⁻¹ hall) at mapped
  rwa [conjugate_subgroup_mul, mul_inv_cancel, conjugate_subgroup_one] at mapped

theorem fixed_normalized_prime_hull_eq_invariant_hall_intersection
    [Finite ActorType] [Finite GroupType] [Group.IsSolvable GroupType]
    (prime : ℕ) (prime_prime : prime.Prime) (actor_pgroup : IsPGroup prime ActorType)
    (coprime : Nat.Coprime prime (Nat.card GroupType)) (primes : Set ℕ) :
    fixedNormalizedPrimeHull (ActorType := ActorType) (GroupType := GroupType) primes =
      invariantHallIntersection (ActorType := ActorType) (GroupType := GroupType) primes := by
  apply le_antisymm
  · apply le_iInf
    intro hall
    apply le_iInf
    intro property
    apply iSup_le
    intro subgroup
    apply iSup_le
    intro candidate
    exact fixed_normalized_prime_subgroup_le_invariant_hall prime prime_prime actor_pgroup coprime
      primes subgroup hall candidate.1 candidate.2.1 candidate.2.2 property.1 property.2
  · obtain ⟨hall, _, hall_property, hall_invariant⟩ := invariant_hall_subgroup_containing prime
      prime_prime ActorType actor_pgroup GroupType coprime primes ⊥
      (by rw [Subgroup.card_bot]; exact prime_supported_one primes)
      (by intro actorElement element member; rw [Subgroup.mem_bot.mp member, smul_one];
          exact Subgroup.one_mem _)
    exact fixed_normalized_prime_hull_contains primes _
      (prime_supported_of_dvd primes hall_property.1 (Subgroup.card_dvd_of_le
        (invariant_hall_intersection_le primes hall hall_property hall_invariant)))
      (invariant_hall_intersection_invariant primes)
      (invariant_hall_intersection_fixed_normalized primes)

end CFSG.SignalizerFunctor.Helpers
