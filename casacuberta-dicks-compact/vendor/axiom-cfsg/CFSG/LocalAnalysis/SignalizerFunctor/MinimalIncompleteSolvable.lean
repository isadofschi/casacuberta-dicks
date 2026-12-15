/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/MinimalIncompleteSolvable.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.Helpers
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctorValues
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeTransitivity
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerConditions
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImageIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImageLifting
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerRestriction
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerSpectrum
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerSubgroupIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerSubgroups
public import CFSG.LocalAnalysis.SignalizerFunctor.SolvableCompatibility
public import CFSG.LocalAnalysis.SignalizerFunctor.SolvableImageLifting
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.SignalizerFunctorTheoremMilestoneDefs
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
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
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
public import Mathlib.GroupTheory.Schreier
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

open CFSG.Open

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

omit [Finite GroupType] in
theorem solvable_signalizer_subgroup_completion_iff (prime rank : ℕ)
    (actor ambient : Subgroup GroupType) (contained : actor ≤ ambient)
    (values : Subgroup GroupType → Subgroup GroupType) :
    solvableSignalizerCompatible prime rank (actor.subgroupOf ambient)
      (signalizerSubgroupValues ambient values)
      (⨆ selected ∈ signalizerFunctorEk prime rank (actor.subgroupOf ambient),
        signalizerSubgroupValues ambient values selected) ↔
    solvableSignalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerRestriction values ambient selected) := by
  have image_formula := signalizer_subgroup_completion prime rank actor ambient contained values
  have compatible_iff := signalizer_subgroup_completion_compatible_iff prime rank actor ambient
    contained values
  have solvable_iff : Group.IsSolvable
      (⨆ selected ∈ signalizerFunctorEk prime rank (actor.subgroupOf ambient),
        signalizerSubgroupValues ambient values selected : Subgroup ambient) ↔
      Group.IsSolvable (⨆ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerRestriction values ambient selected : Subgroup GroupType) := by
    rw [← image_formula]
    let target := ⨆ selected ∈ signalizerFunctorEk prime rank (actor.subgroupOf ambient),
      signalizerSubgroupValues ambient values selected
    constructor
    · intro solvable
      let := solvable
      exact Group.isSolvable_of_surjective (subgroup_image_hom_surjective ambient.subtype target)
    · intro solvable
      let := solvable
      exact Group.isSolvable_of_isSolvable_injective
        (f := (target.equivMapOfInjective ambient.subtype ambient.subtype_injective).toMonoidHom)
        (target.equivMapOfInjective ambient.subtype ambient.subtype_injective).injective
  exact and_congr compatible_iff solvable_iff

@[expose] def solvableSignalizerLocallyComplete (prime rank : ℕ) (actor : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) : Prop :=
  (∀ target : Subgroup GroupType, target ≠ ⊥ →
    solvableSignalizerCompatible prime rank actor values target →
    solvableSignalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerRestriction values (Subgroup.normalizer (target : Set GroupType)) selected)) ∧
  (∀ groupPrime ∈ signalizerSpectrum prime rank actor values,
    solvableSignalizerCompatible prime rank actor
      (signalizerPrimeValue prime rank actor values
        (signalizerSpectrum prime rank actor values \ {groupPrime}))
      (⨆ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerPrimeValue prime rank actor values
          (signalizerSpectrum prime rank actor values \ {groupPrime}) selected))

theorem minimal_incomplete_solvable_completion_local
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (large : prime ^ (rank + 2) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (conditions : SolvableSignalizerConditions prime rank actor values)
    (incomplete : ¬ solvableSignalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected))
    (smaller_complete : ∀ (SmallerType : Type groupUniverse) [Group SmallerType] [Finite SmallerType]
      (smallerActor : Subgroup SmallerType), IsElemAbelian prime smallerActor →
      prime ^ (rank + 2) ≤ Nat.card smallerActor →
      ∀ smallerValues : Subgroup SmallerType → Subgroup SmallerType,
        SolvableSignalizerConditions prime rank smallerActor smallerValues →
        Nat.card SmallerType + (signalizerSpectrum prime rank smallerActor smallerValues).ncard <
          Nat.card GroupType + (signalizerSpectrum prime rank actor values).ncard →
        solvableSignalizerCompatible prime rank smallerActor smallerValues
          (⨆ selected ∈ signalizerFunctorEk prime rank smallerActor, smallerValues selected)) :
    (∀ normal : Subgroup GroupType, normal.Normal →
      solvableSignalizerCompatible prime rank actor values normal → normal = ⊥) ∧
    solvableSignalizerLocallyComplete prime rank actor values := by
  have generation_large : prime ^ (rank + 1) ≤ Nat.card actor := by
    apply le_trans _ large
    rw [show rank + 2 = (rank + 1) + 1 by omega, pow_succ]
    exact Nat.le_mul_of_pos_right _ prime_prime.pos
  have rank_large : prime ^ rank ≤ Nat.card actor := by
    apply le_trans _ generation_large
    rw [pow_succ]
    exact Nat.le_mul_of_pos_right _ prime_prime.pos
  have spectrum_finite := signalizer_spectrum_finite prime rank actor values
  have no_normal : ∀ normal : Subgroup GroupType, normal.Normal →
      solvableSignalizerCompatible prime rank actor values normal → normal = ⊥ := by
    intro normal normal_normal compatible
    by_contra nontrivial
    let := normal_normal
    let projection := QuotientGroup.mk' normal
    have kernel_compatible : solvableSignalizerCompatible prime rank actor values projection.ker := by
      change solvableSignalizerCompatible prime rank actor values (QuotientGroup.mk' normal).ker
      rwa [QuotientGroup.ker_mk']
    have kernel_coprime := signalizer_subgroup_coprime prime rank prime_prime actor elementary
      rank_large values conditions.coprime projection.ker kernel_compatible.1.1 kernel_compatible.1.2
    have actor_injective := actor_image_injective_of_coprime_kernel prime prime_prime projection
      actor (elementary_abelian_isPGroup prime actor elementary) kernel_coprime
    have actor_card := subgroup_image_card_of_injective projection actor actor_injective
    have quotient_conditions := solvable_signalizer_image_conditions prime rank prime_prime
      projection actor elementary actor_injective values conditions
    have quotient_spectrum_subset := signalizer_image_spectrum prime rank projection actor
      actor_injective values
    have spectrum_card_le := Set.ncard_le_ncard quotient_spectrum_subset spectrum_finite
    have quotient_card_lt := normal_quotient_card_strict normal nontrivial
    have quotient_complete := smaller_complete (GroupType ⧸ normal) (actor.map projection)
      (elementary_abelian_image prime projection actor elementary) (by rwa [actor_card])
      (signalizerImageValues projection actor values) quotient_conditions (by omega)
    exact incomplete ((solvable_signalizer_image_completion_iff prime rank prime_prime projection
      actor elementary generation_large values conditions.coprime conditions.normalized
      kernel_compatible).mpr quotient_complete)
  refine ⟨no_normal, ?_, ?_⟩
  · intro target nontrivial compatible
    let ambient := Subgroup.normalizer (target : Set GroupType)
    have ambient_ne_top : ambient ≠ ⊤ := by
      intro equal
      exact nontrivial (no_normal target (Subgroup.normalizer_eq_top_iff.mp equal) compatible)
    have ambient_card_lt : Nat.card ambient < Nat.card GroupType := by
      have proper : ambient < ⊤ := lt_top_iff_ne_top.mpr ambient_ne_top
      simpa only [Subgroup.card_top] using subgroup_card_strict_mono proper
    have actor_contained : actor ≤ ambient := compatible.1.1
    have actor_card := Nat.card_congr (Subgroup.subgroupOfEquivOfLe actor_contained).toEquiv
    have ambient_conditions := solvable_signalizer_subgroup_conditions prime rank actor ambient
      actor_contained values conditions
    have ambient_spectrum_subset := signalizer_subgroup_spectrum prime rank actor ambient
      actor_contained values
    have spectrum_card_le := Set.ncard_le_ncard ambient_spectrum_subset spectrum_finite
    have ambient_complete := smaller_complete ambient (actor.subgroupOf ambient)
      (elementary_abelian_subgroupOf prime actor ambient elementary) (by rwa [actor_card])
      (signalizerSubgroupValues ambient values) ambient_conditions (by omega)
    exact (solvable_signalizer_subgroup_completion_iff prime rank actor ambient actor_contained
      values).mp ambient_complete
  · intro groupPrime prime_member
    let primes := signalizerSpectrum prime rank actor values \ {groupPrime}
    let primeValues := signalizerPrimeValue prime rank actor values primes
    have prime_conditions := solvable_signalizer_prime_subfunctor_conditions prime rank prime_prime
      actor elementary values conditions primes
    have prime_spectrum_subset := signalizer_prime_subfunctor_spectrum prime rank prime_prime actor
      elementary values primes conditions.coprime conditions.normalized conditions.balanced
      conditions.solvable
    have spectrum_subset : signalizerSpectrum prime rank actor primeValues ⊆
        signalizerSpectrum prime rank actor values := fun _ member => (prime_spectrum_subset member).1
    have prime_not_member : groupPrime ∉ signalizerSpectrum prime rank actor primeValues := by
      intro member
      exact (prime_spectrum_subset member).2.2 (Set.mem_singleton groupPrime)
    have spectrum_strict : signalizerSpectrum prime rank actor primeValues ⊂
        signalizerSpectrum prime rank actor values :=
      (Set.ssubset_iff_of_subset spectrum_subset).mpr ⟨groupPrime, prime_member, prime_not_member⟩
    have spectrum_card_lt := Set.ncard_lt_ncard spectrum_strict spectrum_finite
    exact smaller_complete GroupType actor elementary large primeValues prime_conditions (by omega)

end CFSG.SignalizerFunctor.Helpers
