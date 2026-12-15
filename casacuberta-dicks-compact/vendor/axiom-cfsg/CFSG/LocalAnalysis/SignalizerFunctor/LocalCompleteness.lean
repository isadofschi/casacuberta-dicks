/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/LocalCompleteness.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleSubgroups
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
public import CFSG.LocalAnalysis.SignalizerFunctor.Helpers
public import CFSG.LocalAnalysis.SignalizerFunctor.InvariantFusion
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctorRestriction
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctorValues
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerConditions
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerRestriction
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerSpectrum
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

@[expose] def signalizerLocallyComplete (prime rank : ℕ) (actor : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) : Prop :=
  (∀ target : Subgroup GroupType, target ≠ ⊥ →
    signalizerCompatible prime rank actor values target →
    signalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerRestriction values (Subgroup.normalizer (target : Set GroupType)) selected)) ∧
  (∀ groupPrime ∈ signalizerSpectrum prime rank actor values,
    signalizerCompatible prime rank actor
      (signalizerPrimeValue prime rank actor values
        (signalizerSpectrum prime rank actor values \ {groupPrime}))
      (⨆ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerPrimeValue prime rank actor values
          (signalizerSpectrum prime rank actor values \ {groupPrime}) selected))

omit [Finite GroupType] in
theorem signalizer_compatible_congr_values (prime rank : ℕ) (actor : Subgroup GroupType)
    (first second : Subgroup GroupType → Subgroup GroupType)
    (equal : ∀ selected ∈ signalizerFunctorEk prime rank actor, first selected = second selected)
    (target : Subgroup GroupType) :
    signalizerCompatible prime rank actor first target ↔
      signalizerCompatible prime rank actor second target := by
  constructor
  · intro compatible
    refine ⟨compatible.1, ?_⟩
    intro selected member
    rw [← equal selected member]
    exact compatible.2 selected member
  · intro compatible
    refine ⟨compatible.1, ?_⟩
    intro selected member
    rw [equal selected member]
    exact compatible.2 selected member

omit [Finite GroupType] in
theorem signalizer_completion_congr_values (prime rank : ℕ) (actor : Subgroup GroupType)
    (first second : Subgroup GroupType → Subgroup GroupType)
    (equal : ∀ selected ∈ signalizerFunctorEk prime rank actor, first selected = second selected) :
    (⨆ selected ∈ signalizerFunctorEk prime rank actor, first selected) =
      ⨆ selected ∈ signalizerFunctorEk prime rank actor, second selected := by
  congr 1
  funext selected
  congr 1
  funext member
  exact equal selected member

omit [Finite GroupType] in
theorem signalizer_restriction_complete_of_compatible (prime rank : ℕ)
    (actor ambient : Subgroup GroupType) (values : Subgroup GroupType → Subgroup GroupType)
    (ambient_normalized : actor ≤ Subgroup.normalizer (ambient : Set GroupType))
    (normalized : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      actor ≤ Subgroup.normalizer (values selected : Set GroupType))
    (complete : signalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected)) :
    signalizerCompatible prime rank actor (signalizerRestriction values ambient)
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, signalizerRestriction values ambient selected) := by
  have completion_le : (⨆ selected ∈ signalizerFunctorEk prime rank actor,
      signalizerRestriction values ambient selected) ≤
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected) ⊓ ambient := by
    apply iSup_le
    intro selected
    apply iSup_le
    intro member
    exact le_inf (inf_le_left.trans (signalizer_value_le_completion prime rank actor values member))
      inf_le_right
  refine ⟨signalizer_completion_normalized prime rank actor (signalizerRestriction values ambient)
    (fun selected member => normalizer_inf_of_le actor _ _ (normalized selected member)
      ambient_normalized), ?_⟩
  intro selected member
  exact le_inf ((inf_le_inf_right _ (completion_le.trans inf_le_left)).trans
    (complete.2 selected member)) (inf_le_left.trans (completion_le.trans inf_le_right))

omit [Finite GroupType] in
theorem signalizer_prime_value_eq_of_prime_support_agrees (prime rank : ℕ)
    (actor : Subgroup GroupType) (values : Subgroup GroupType → Subgroup GroupType)
    (first second : Set ℕ) (selected : Subgroup GroupType)
    (agrees : ∀ candidate ≤ values selected,
      primeSupported first (Nat.card candidate) ↔ primeSupported second (Nat.card candidate)) :
    signalizerPrimeValue prime rank actor values first selected =
      signalizerPrimeValue prime rank actor values second selected := by
  apply le_antisymm
  · apply iSup_le
    intro candidate
    apply iSup_le
    intro property
    exact signalizer_prime_value_contains prime rank actor values second selected candidate property.1
      ((agrees candidate property.1).mp property.2.1) property.2.2.1 property.2.2.2
  · apply iSup_le
    intro candidate
    apply iSup_le
    intro property
    exact signalizer_prime_value_contains prime rank actor values first selected candidate property.1
      ((agrees candidate property.1).mpr property.2.1) property.2.2.1 property.2.2.2

theorem signalizer_normalized_restriction_locally_complete
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor ambient : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (conditions : SolvableSignalizerConditions prime rank actor values)
    (locally_complete : signalizerLocallyComplete prime rank actor values)
    (ambient_normalized : actor ≤ Subgroup.normalizer (ambient : Set GroupType))
    (common_normalized : signalizerCommonFixed prime rank actor values ≤
      Subgroup.normalizer (ambient : Set GroupType)) :
    signalizerLocallyComplete prime rank actor (signalizerRestriction values ambient) := by
  let restrictedValues := signalizerRestriction values ambient
  have restricted_properties := signalizer_restriction_properties prime rank actor ambient values
    ambient_normalized conditions.central conditions.coprime conditions.normalized conditions.balanced
  have spectrum_subset := signalizer_spectrum_of_le prime rank actor values restrictedValues
    (fun _ _ => inf_le_left)
  refine ⟨?_, ?_⟩
  · intro target nontrivial compatible
    have original_compatible := (signalizer_restriction_compatible_iff prime rank prime_prime actor
      ambient target elementary large values conditions.coprime).mp compatible
    let normalizer := Subgroup.normalizer (target : Set GroupType)
    let normalizerValues := signalizerRestriction values normalizer
    have original_complete := locally_complete.1 target nontrivial original_compatible.1
    have normalizer_complete : signalizerCompatible prime rank actor normalizerValues
        (⨆ selected ∈ signalizerFunctorEk prime rank actor, normalizerValues selected) :=
      (signalizer_restriction_compatible_of_le prime rank actor normalizer _ values
        (iSup_le fun _ => iSup_le fun _ => inf_le_right)).mpr original_complete
    have normalizer_normalized := normalizer_normalized actor target original_compatible.1.1
    have doubly_complete := signalizer_restriction_complete_of_compatible prime rank actor ambient
      normalizerValues ambient_normalized
      (fun selected member => normalizer_inf_of_le actor _ _ (conditions.normalized selected member)
        normalizer_normalized) normalizer_complete
    have value_equal : ∀ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerRestriction normalizerValues ambient selected =
          signalizerRestriction restrictedValues normalizer selected := by
      intro selected _
      change (values selected ⊓ normalizer) ⊓ ambient = (values selected ⊓ ambient) ⊓ normalizer
      exact inf_right_comm (values selected) normalizer ambient
    rw [signalizer_completion_congr_values prime rank actor _ _ value_equal] at doubly_complete
    have rewritten := (signalizer_compatible_congr_values prime rank actor _ _ value_equal _).mp
      doubly_complete
    exact (signalizer_restriction_compatible_of_le prime rank actor normalizer _ restrictedValues
      (iSup_le fun _ => iSup_le fun _ => inf_le_right)).mp rewritten
  · intro groupPrime prime_member
    let originalPrimes := signalizerSpectrum prime rank actor values \ {groupPrime}
    let restrictedPrimes := signalizerSpectrum prime rank actor restrictedValues \ {groupPrime}
    let originalPrimeValues := signalizerPrimeValue prime rank actor values originalPrimes
    let restrictedPrimeValues := signalizerPrimeValue prime rank actor restrictedValues restrictedPrimes
    have original_complete := locally_complete.2 groupPrime (spectrum_subset prime_member)
    have original_prime_conditions := solvable_signalizer_prime_subfunctor_conditions prime rank
      prime_prime actor elementary values conditions originalPrimes
    have restricted_complete := signalizer_restriction_complete_of_compatible prime rank actor ambient
      originalPrimeValues ambient_normalized original_prime_conditions.normalized original_complete
    have value_equal : ∀ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerRestriction originalPrimeValues ambient selected = restrictedPrimeValues selected := by
      intro selected member
      rw [show signalizerRestriction originalPrimeValues ambient selected =
        originalPrimeValues selected ⊓ ambient from rfl,
        ← signalizer_prime_subfunctor_restriction prime rank prime_prime actor ambient elementary values
          conditions ambient_normalized common_normalized originalPrimes selected member]
      apply signalizer_prime_value_eq_of_prime_support_agrees
      intro candidate contained
      constructor
      · intro supported groupDivisor divisor_prime divides
        have original_member := supported groupDivisor divisor_prime divides
        exact ⟨⟨divisor_prime, selected, member,
          divides.trans (Subgroup.card_dvd_of_le contained)⟩, original_member.2⟩
      · intro supported groupDivisor divisor_prime divides
        have restricted_member := supported groupDivisor divisor_prime divides
        exact ⟨spectrum_subset restricted_member.1, restricted_member.2⟩
    rw [signalizer_completion_congr_values prime rank actor _ _ value_equal] at restricted_complete
    exact (signalizer_compatible_congr_values prime rank actor _ _ value_equal _).mp restricted_complete

end CFSG.SignalizerFunctor.Helpers
