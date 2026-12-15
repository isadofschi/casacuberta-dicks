/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SolvableGeneration.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).
-- VENDOR: `Nat.strong_induction_on` case `h` → `ind`.

public import CFSG.LocalAnalysis.SignalizerFunctor.AbelianGeneration
public import CFSG.LocalAnalysis.SignalizerFunctor.GenerationExtension
public import CFSG.LocalAnalysis.SignalizerFunctor.InvariantActions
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
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Index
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
public import Mathlib.GroupTheory.Schreier

public section

universe actorUniverse groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

theorem solvable_cyclic_quotient_generation
    (prime : ℕ) (prime_prime : prime.Prime)
    (ActorType : Type actorUniverse) [CommGroup ActorType] [Finite ActorType]
    (actor_pgroup : IsPGroup prime ActorType)
    (GroupType : Type groupUniverse) [Group GroupType] [Finite GroupType]
    [Group.IsSolvable GroupType] [MulDistribMulAction ActorType GroupType]
    (coprime : Nat.Coprime prime (Nat.card GroupType)) :
    (⨆ (actorSubgroup : Subgroup ActorType) (_ : IsCyclic (ActorType ⧸ actorSubgroup)),
      FixedPoints.subgroup actorSubgroup GroupType) = ⊤ := by
  classical
  suffices general_result : ∀ order : ℕ,
      ∀ (TargetType : Type groupUniverse) [Group TargetType] [Finite TargetType]
        [Group.IsSolvable TargetType] [MulDistribMulAction ActorType TargetType],
        Nat.card TargetType = order → Nat.Coprime prime (Nat.card TargetType) →
          (⨆ (actorSubgroup : Subgroup ActorType)
              (_ : IsCyclic (ActorType ⧸ actorSubgroup)),
            FixedPoints.subgroup actorSubgroup TargetType) = ⊤ by
    exact general_result (Nat.card GroupType) GroupType rfl coprime
  intro order
  induction order using Nat.strong_induction_on with
  | ind order induction_hypothesis =>
    intro TargetType _ _ _ _ target_card target_coprime
    rcases subsingleton_or_nontrivial TargetType with trivial | nontrivial
    · let := trivial
      apply top_unique
      intro element _
      have element_one : element = 1 := Subsingleton.elim _ _
      rw [element_one]
      exact Subgroup.one_mem _
    · let := nontrivial
      let subgroup := commutator TargetType
      have invariant : ∀ actorElement : ActorType, ∀ element ∈ subgroup,
          actorElement • element ∈ subgroup := by
        intro actorElement element member
        have map_le : subgroup ≤ subgroup.comap
            (MulDistribMulAction.toMulEquiv TargetType actorElement).toMonoidHom :=
          Subgroup.characteristic_iff_le_comap.mp inferInstance _
        exact map_le member
      let _subgroupAction := invariantSubgroupAction subgroup invariant
      let _quotientAction := invariantQuotientAction subgroup invariant
      let _quotientCommGroup : CommGroup (TargetType ⧸ subgroup) :=
        inferInstanceAs (CommGroup (Group.Abelianization TargetType))
      have subgroup_coprime : Nat.Coprime prime (Nat.card subgroup) :=
        target_coprime.of_dvd_right (Subgroup.card_subgroup_dvd_card subgroup)
      have quotient_coprime : Nat.Coprime prime (Nat.card (TargetType ⧸ subgroup)) :=
        target_coprime.of_dvd_right (Subgroup.card_quotient_dvd_card subgroup)
      have subgroup_smaller : Nat.card subgroup < order := by
        rw [← target_card]
        apply lt_of_le_of_ne subgroup.card_le_card_group
        intro equal_card
        exact (Group.IsSolvable.commutator_lt_top_of_nontrivial TargetType).ne
          (subgroup.card_eq_iff_eq_top.mp equal_card)
      have subgroup_generated := induction_hypothesis (Nat.card subgroup)
        subgroup_smaller subgroup rfl subgroup_coprime
      have quotient_generated := abelian_cyclic_quotient_generation prime prime_prime
        ActorType actor_pgroup (TargetType ⧸ subgroup) quotient_coprime
      exact cyclic_quotient_generation_of_normal_extension prime prime_prime
        ActorType actor_pgroup TargetType subgroup invariant subgroup_coprime
        subgroup_generated quotient_generated

end CFSG.SignalizerFunctor.Helpers
