/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/CompletionCriterion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.Helpers
public import CFSG.LocalAnalysis.SignalizerFunctor.Maximality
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
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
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
public import Mathlib.GroupTheory.Schreier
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

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

theorem completion_properties_of_centralizer_bounds (prime rank : ℕ)
    (prime_prime : prime.Prime) (actor : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor)
    (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (central : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      values subgroup ≤ Subgroup.centralizer (subgroup : Set GroupType))
    (values_coprime : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values subgroup)))
    (invariant : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      actor ≤ Subgroup.normalizer (values subgroup : Set GroupType))
    (bounds : ∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected) ⊓
        Subgroup.centralizer (subgroup : Set GroupType) ≤ values subgroup) :
    let completion := ⨆ subgroup ∈ signalizerFunctorEk prime rank actor, values subgroup
    (Nat.Coprime prime (Nat.card completion) ∧
      actor ≤ Subgroup.normalizer (completion : Set GroupType)) ∧
    (∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      completion ⊓ Subgroup.centralizer (subgroup : Set GroupType) = values subgroup) ∧
    (∀ target : Subgroup GroupType,
      actor ≤ Subgroup.normalizer (target : Set GroupType) →
      (∀ subgroup ∈ signalizerFunctorEk prime rank actor,
        target ⊓ Subgroup.centralizer (subgroup : Set GroupType) ≤ values subgroup) →
      target ≤ completion) := by
  let completion := ⨆ subgroup ∈ signalizerFunctorEk prime rank actor, values subgroup
  have normalized := signalizer_completion_normalized prime rank actor values invariant
  have rank_large : prime ^ rank ≤ Nat.card actor := by
    apply le_trans _ large
    rw [pow_succ]
    calc
      prime ^ rank = prime ^ rank * 1 := (mul_one _).symm
      _ ≤ prime ^ rank * prime := Nat.mul_le_mul_left _ prime_prime.one_le
  have coprime := signalizer_subgroup_coprime prime rank prime_prime actor elementary
    rank_large values values_coprime completion normalized bounds
  refine ⟨⟨coprime, normalized⟩, ?_, ?_⟩
  · intro subgroup member
    exact le_antisymm (bounds subgroup member)
      (signalizer_value_le_completion_centralizer prime rank actor values central member)
  · intro target target_normalized target_bounds
    exact signalizer_maximality prime rank prime_prime actor elementary large values
      values_coprime target target_normalized target_bounds

omit [Finite GroupType] in
theorem centralizer_bounds_iff_exists_signalizer_upper_bound (prime rank : ℕ)
    (actor : Subgroup GroupType) (values : Subgroup GroupType → Subgroup GroupType) :
    (∀ subgroup ∈ signalizerFunctorEk prime rank actor,
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected) ⊓
        Subgroup.centralizer (subgroup : Set GroupType) ≤ values subgroup) ↔
    ∃ upper : Subgroup GroupType,
      (∀ subgroup ∈ signalizerFunctorEk prime rank actor, values subgroup ≤ upper) ∧
      (∀ subgroup ∈ signalizerFunctorEk prime rank actor,
        upper ⊓ Subgroup.centralizer (subgroup : Set GroupType) ≤ values subgroup) := by
  constructor
  · intro bounds
    exact ⟨⨆ subgroup ∈ signalizerFunctorEk prime rank actor, values subgroup,
      fun _ member => signalizer_value_le_completion prime rank actor values member, bounds⟩
  · rintro ⟨upper, contains_values, bounds⟩
    have completion_le : (⨆ subgroup ∈ signalizerFunctorEk prime rank actor,
        values subgroup) ≤ upper := by
      apply iSup_le
      intro subgroup
      apply iSup_le
      exact contains_values subgroup
    intro subgroup member
    exact (inf_le_inf_right _ completion_le).trans (bounds subgroup member)

end CFSG.SignalizerFunctor.Helpers
