/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/InvariantSylowAmbient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeValueHull
public import CFSG.LocalAnalysis.SignalizerFunctor.TwoStageCore
public import CFSG.LocalAnalysis.SignalizerFunctor.TwoStageSylowNormalizers
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

open scoped Pointwise

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

omit [Finite GroupType] in
theorem characteristic_subgroup_map_normalized (actor parent : Subgroup GroupType)
    (normalized : actor ≤ Subgroup.normalizer (parent : Set GroupType))
    (internal : Subgroup parent) [internal.Characteristic] :
    actor ≤ Subgroup.normalizer (internal.map parent.subtype : Set GroupType) :=
  normalized.trans (normalizer_le_normalizer_characteristic parent internal)

theorem normalized_subgroup_invariant_sylow
    (prime groupPrime : ℕ) (prime_prime : prime.Prime) (groupPrime_prime : groupPrime.Prime)
    (actor target : Subgroup GroupType) (actor_pgroup : IsPGroup prime actor)
    (normalized : actor ≤ Subgroup.normalizer (target : Set GroupType))
    (coprime : Nat.Coprime prime (Nat.card target)) :
    ∃ sylow : Sylow groupPrime target,
      actor ≤ Subgroup.normalizer
        (((sylow : Subgroup target).map target.subtype : Subgroup GroupType) : Set GroupType) := by
  let _action := conjugationAction actor target normalized
  obtain ⟨sylow, fixed⟩ := invariant_sylow_exists prime groupPrime prime_prime groupPrime_prime
    actor_pgroup coprime
  refine ⟨sylow, invariant_subgroup_map_normalized actor target normalized _ ?_⟩
  change ∀ actorElement : actor, ∀ element ∈ (sylow : Subgroup target),
    actorElement • element ∈ (sylow : Subgroup target)
  intro actorElement element member
  have equal : actorElement • (sylow : Subgroup target) = (sylow : Subgroup target) := by
    rw [← Sylow.pointwise_smul_def, fixed actorElement]
  rw [← equal]
  exact Subgroup.smul_mem_pointwise_smul element actorElement _ member

theorem normalized_subgroup_invariant_sylow_nontrivial
    (prime groupPrime : ℕ) (prime_prime : prime.Prime) (groupPrime_prime : groupPrime.Prime)
    (actor target : Subgroup GroupType) (actor_pgroup : IsPGroup prime actor)
    (normalized : actor ≤ Subgroup.normalizer (target : Set GroupType))
    (coprime : Nat.Coprime prime (Nat.card target)) (divides : groupPrime ∣ Nat.card target) :
    ∃ sylow : Sylow groupPrime target,
      actor ≤ Subgroup.normalizer
        (((sylow : Subgroup target).map target.subtype : Subgroup GroupType) : Set GroupType) ∧
      (sylow : Subgroup target).map target.subtype ≠ ⊥ := by
  obtain ⟨sylow, normalized⟩ := normalized_subgroup_invariant_sylow prime groupPrime prime_prime
    groupPrime_prime actor target actor_pgroup normalized coprime
  refine ⟨sylow, normalized, ?_⟩
  intro trivial
  have cardinality := (Subgroup.eq_bot_iff_card _).mp trivial
  rw [Subgroup.card_map_of_injective target.subtype_injective] at cardinality
  let : Fact groupPrime.Prime := ⟨groupPrime_prime⟩
  have sylow_divides : groupPrime ∣ Nat.card (sylow : Subgroup target) := by
    simpa only [pow_one] using sylow.pow_dvd_card_of_pow_dvd_card (n := 1)
      (by simpa only [pow_one] using divides)
  rw [cardinality] at sylow_divides
  exact groupPrime_prime.not_dvd_one sylow_divides

theorem invariant_two_stage_sylow_nontrivial
    (prime groupPrime : ℕ) (prime_prime : prime.Prime) (groupPrime_prime : groupPrime.Prime)
    (actor target : Subgroup GroupType) (actor_pgroup : IsPGroup prime actor)
    (normalized : actor ≤ Subgroup.normalizer (target : Set GroupType))
    (coprime : Nat.Coprime prime (Nat.card target))
    (solvable : Group.IsSolvable target) (divides : groupPrime ∣ Nat.card target) :
    let embeddedCore := (twoStageCore (GroupType := target) groupPrime).map target.subtype
    ∃ sylow : Sylow groupPrime embeddedCore,
      actor ≤ Subgroup.normalizer
        (((sylow : Subgroup embeddedCore).map embeddedCore.subtype : Subgroup GroupType) : Set GroupType) ∧
      (sylow : Subgroup embeddedCore).map embeddedCore.subtype ≠ ⊥ := by
  let := solvable
  let embeddedCore := (twoStageCore (GroupType := target) groupPrime).map target.subtype
  let _characteristic := two_stage_core_characteristic (GroupType := target) groupPrime
  have core_normalized := characteristic_subgroup_map_normalized actor target normalized
    (twoStageCore (GroupType := target) groupPrime)
  have core_coprime : Nat.Coprime prime (Nat.card embeddedCore) :=
    coprime.of_dvd_right (Subgroup.card_dvd_of_le (Subgroup.map_subtype_le _))
  have core_divides : groupPrime ∣ Nat.card embeddedCore := by
    rw [Subgroup.card_map_of_injective target.subtype_injective]
    exact two_stage_core_has_prime_part groupPrime groupPrime_prime divides
  exact normalized_subgroup_invariant_sylow_nontrivial prime groupPrime prime_prime groupPrime_prime
    actor embeddedCore actor_pgroup core_normalized core_coprime core_divides

end CFSG.SignalizerFunctor.Helpers
