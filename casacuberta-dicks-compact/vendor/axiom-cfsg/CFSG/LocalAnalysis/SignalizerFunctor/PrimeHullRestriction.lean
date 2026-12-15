/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/PrimeHullRestriction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedNormalizedPrimeHull
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
public import CFSG.LocalAnalysis.SignalizerFunctor.HallTransport
public import CFSG.LocalAnalysis.SignalizerFunctor.InvariantActions
public import CFSG.LocalAnalysis.SignalizerFunctor.InvariantHallIntersection
public import CFSG.LocalAnalysis.SignalizerFunctor.NormalizedHallIntersections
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

variable {ActorType : Type actorUniverse} [Group ActorType] [Finite ActorType]
variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]
variable [Group.IsSolvable GroupType] [MulDistribMulAction ActorType GroupType]

theorem invariant_hall_intersection_restriction
    (prime : ℕ) (prime_prime : prime.Prime) (actor_pgroup : IsPGroup prime ActorType)
    (coprime : Nat.Coprime prime (Nat.card GroupType)) (primes : Set ℕ)
    (target : Subgroup GroupType)
    (invariant : ∀ actorElement : ActorType, ∀ element ∈ target, actorElement • element ∈ target)
    (fixed_normalized : FixedPoints.subgroup ActorType GroupType ≤
      Subgroup.normalizer (target : Set GroupType)) :
    let _action := invariantSubgroupAction target invariant
    (invariantHallIntersection (ActorType := ActorType) (GroupType := target) primes).map
      target.subtype = invariantHallIntersection (ActorType := ActorType)
        (GroupType := GroupType) primes ⊓ target := by
  let _action := invariantSubgroupAction target invariant
  change (invariantHallIntersection (ActorType := ActorType) (GroupType := target) primes).map
    target.subtype = invariantHallIntersection (ActorType := ActorType)
      (GroupType := GroupType) primes ⊓ target
  apply le_antisymm
  · refine le_inf ?_ (Subgroup.map_subtype_le _)
    apply le_iInf
    intro hall
    apply le_iInf
    intro property
    have restricted_hall := invariant_hall_normalized_intersection prime prime_prime ActorType
      actor_pgroup coprime primes hall target property.1 property.2 invariant fixed_normalized
    have restricted_invariant : ∀ actorElement : ActorType, ∀ element ∈ hall.subgroupOf target,
        actorElement • element ∈ hall.subgroupOf target := by
      intro actorElement element member
      exact property.2 actorElement element.val member
    exact (Subgroup.map_mono (invariant_hall_intersection_le primes (hall.subgroupOf target)
      restricted_hall.1 restricted_invariant)).trans
        (by rw [Subgroup.subgroupOf_map_subtype]; exact inf_le_left)
  · intro element member
    refine ⟨⟨element, member.2⟩, ?_, rfl⟩
    apply Subgroup.mem_iInf.mpr
    intro internalHall
    apply Subgroup.mem_iInf.mpr
    intro property
    let embedded := internalHall.map target.subtype
    have embedded_supported : primeSupported primes (Nat.card embedded) := by
      rw [Subgroup.card_map_of_injective target.subtype_injective]
      exact property.1.1
    have embedded_invariant : ∀ actorElement : ActorType, ∀ representative ∈ embedded,
        actorElement • representative ∈ embedded := by
      intro actorElement representative representative_member
      obtain ⟨original, original_member, rfl⟩ := representative_member
      exact ⟨actorElement • original, property.2 actorElement original original_member, rfl⟩
    obtain ⟨hall, contains_embedded, hall_property, hall_invariant⟩ :=
      invariant_hall_subgroup_containing prime prime_prime ActorType actor_pgroup GroupType coprime
        primes embedded embedded_supported embedded_invariant
    have embedded_internal : embedded.subgroupOf target = internalHall :=
      Subgroup.comap_map_eq_self_of_injective target.subtype_injective _
    have intersection_equal : hall.subgroupOf target = internalHall := by
      apply hall_supported_overgroup_eq primes internalHall (hall.subgroupOf target) property.1
      · rw [← embedded_internal]
        exact Subgroup.subgroupOf_mono target contains_embedded
      · exact prime_supported_of_dvd primes hall_property.1
          (Subgroup.card_comap_dvd_of_injective hall target.subtype target.subtype_injective)
    rw [← intersection_equal]
    exact invariant_hall_intersection_le primes hall hall_property hall_invariant member.1

theorem fixed_normalized_prime_hull_restriction
    (prime : ℕ) (prime_prime : prime.Prime) (actor_pgroup : IsPGroup prime ActorType)
    (coprime : Nat.Coprime prime (Nat.card GroupType)) (primes : Set ℕ)
    (target : Subgroup GroupType)
    (invariant : ∀ actorElement : ActorType, ∀ element ∈ target, actorElement • element ∈ target)
    (fixed_normalized : FixedPoints.subgroup ActorType GroupType ≤
      Subgroup.normalizer (target : Set GroupType)) :
    let _action := invariantSubgroupAction target invariant
    (fixedNormalizedPrimeHull (ActorType := ActorType) (GroupType := target) primes).map
      target.subtype = fixedNormalizedPrimeHull (ActorType := ActorType)
        (GroupType := GroupType) primes ⊓ target := by
  let _action := invariantSubgroupAction target invariant
  change (fixedNormalizedPrimeHull (ActorType := ActorType) (GroupType := target) primes).map
    target.subtype = fixedNormalizedPrimeHull (ActorType := ActorType)
      (GroupType := GroupType) primes ⊓ target
  have target_coprime : Nat.Coprime prime (Nat.card target) :=
    coprime.of_dvd_right (Subgroup.card_subgroup_dvd_card target)
  rw [fixed_normalized_prime_hull_eq_invariant_hall_intersection prime prime_prime actor_pgroup
    target_coprime primes,
    fixed_normalized_prime_hull_eq_invariant_hall_intersection prime prime_prime actor_pgroup
      coprime primes]
  exact invariant_hall_intersection_restriction prime prime_prime actor_pgroup coprime primes
    target invariant fixed_normalized

end CFSG.SignalizerFunctor.Helpers
