/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/PrimeValueHull.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CentralizerImages
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleSubgroups
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedNormalizedPrimeHull
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
public import CFSG.LocalAnalysis.SignalizerFunctor.Helpers
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctorValues
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.SignalizerFunctorTheoremMilestoneDefs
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

open CFSG.Open

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]

theorem invariant_subgroup_map_normalized (actor target : Subgroup GroupType)
    (normalized : actor ≤ Subgroup.normalizer (target : Set GroupType))
    (internal : Subgroup target)
    (invariant : let _action := conjugationAction actor target normalized
      ∀ actorElement : actor, ∀ element ∈ internal, actorElement • element ∈ internal) :
    actor ≤ Subgroup.normalizer (internal.map target.subtype : Set GroupType) := by
  let _action := conjugationAction actor target normalized
  apply Subgroup.le_normalizer_iff.mpr
  intro actorElement actor_member element member
  obtain ⟨representative, representative_member, rfl⟩ := member
  exact ⟨(⟨actorElement, actor_member⟩ : actor) • representative,
    invariant ⟨actorElement, actor_member⟩ representative representative_member, rfl⟩

theorem signalizer_prime_value_eq_fixed_hull [Finite GroupType]
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (values : Subgroup GroupType → Subgroup GroupType) (primes : Set ℕ)
    (balanced : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      ∀ other ∈ signalizerFunctorEk prime rank actor,
        values subgroup ⊓ Subgroup.centralizer (other : Set GroupType) ≤ values other)
    (selected : Subgroup GroupType) (member : selected ∈ signalizerFunctorEk prime rank actor)
    (coprime : Nat.Coprime prime (Nat.card (values selected)))
    (normalized : actor ≤ Subgroup.normalizer (values selected : Set GroupType))
    (solvable : Group.IsSolvable (values selected)) :
    let _action := conjugationAction actor (values selected) normalized
    signalizerPrimeValue prime rank actor values primes selected =
      (fixedNormalizedPrimeHull (ActorType := actor) (GroupType := values selected) primes).map
        (values selected).subtype := by
  let target := values selected
  let := solvable
  let _action := conjugationAction actor target normalized
  let hull := fixedNormalizedPrimeHull (ActorType := actor) (GroupType := target) primes
  change signalizerPrimeValue prime rank actor values primes selected = hull.map target.subtype
  have hull_properties := fixed_normalized_prime_hull_properties prime prime_prime
    (elementary_abelian_isPGroup prime actor elementary) coprime primes
  have fixed_equal := signalizer_value_common_fixed prime rank actor values balanced member
  apply le_antisymm
  · apply iSup_le
    intro candidate
    apply iSup_le
    intro property
    have internal_supported : primeSupported primes (Nat.card (candidate.subgroupOf target)) := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe property.1).toEquiv]
      exact property.2.1
    have internal_le := fixed_normalized_prime_hull_contains primes (candidate.subgroupOf target)
      internal_supported
      (normalized_subgroupOf_invariant actor target candidate normalized property.2.2.1)
      (normalized_subgroupOf_fixed_normalized actor target candidate _ normalized
        (le_of_eq fixed_equal) property.2.2.2)
    have mapped_le := Subgroup.map_mono (f := target.subtype) internal_le
    rwa [Subgroup.map_subgroupOf_eq_of_le property.1] at mapped_le
  · have mapped_supported : primeSupported primes (Nat.card (hull.map target.subtype)) := by
      rw [Subgroup.card_map_of_injective target.subtype_injective]
      exact hull_properties.1
    have mapped_normalized := invariant_subgroup_map_normalized actor target normalized hull
      hull_properties.2.1
    have fixed_normalizes := normalizer_image_le target.subtype
      (FixedPoints.subgroup actor target) hull hull_properties.2.2
    rw [conjugation_fixed_subgroup_map actor target normalized] at fixed_normalizes
    have common_normalizes : signalizerCommonFixed prime rank actor values ≤
        Subgroup.normalizer (hull.map target.subtype : Set GroupType) := by
      rw [← fixed_equal]
      exact fixed_normalizes
    exact signalizer_prime_value_contains prime rank actor values primes selected
      (hull.map target.subtype) (Subgroup.map_subtype_le hull) mapped_supported mapped_normalized
      common_normalizes

end CFSG.SignalizerFunctor.Helpers
