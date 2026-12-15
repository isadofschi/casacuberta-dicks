/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/CocycleAveraging.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.SignalizerFunctor.IrreducibleAction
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
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init

public section

universe actorUniverse moduleUniverse

namespace CFSG.SignalizerFunctor.Helpers

theorem coprime_additive_cocycle_principal
    (ActorType : Type actorUniverse) [Group ActorType] [Finite ActorType]
    (ModuleType : Type moduleUniverse) [AddCommGroup ModuleType]
    [DistribMulAction ActorType ModuleType]
    (coprime : Nat.Coprime (Nat.card ModuleType) (Nat.card ActorType))
    (cocycle : ActorType → ModuleType)
    (cocycle_law : ∀ first second : ActorType,
      cocycle (first * second) = cocycle first + first • cocycle second) :
    ∃ average : ModuleType, ∀ actorElement : ActorType,
      cocycle actorElement = average - actorElement • average := by
  classical
  let : Fintype ActorType := Fintype.ofFinite ActorType
  let total : ModuleType := ∑ actorElement : ActorType, cocycle actorElement
  have sum_law : ∀ actorElement : ActorType,
      total = Fintype.card ActorType • cocycle actorElement + actorElement • total := by
    intro actorElement
    calc
      total = ∑ other : ActorType, cocycle (actorElement * other) :=
        (Fintype.sum_bijective (Equiv.mulLeft actorElement)
          (Equiv.mulLeft actorElement).bijective _ cocycle (fun _ => rfl)).symm
      _ = ∑ other : ActorType, (cocycle actorElement + actorElement • cocycle other) := by
        apply Finset.sum_congr rfl
        intro other _
        exact cocycle_law actorElement other
      _ = Fintype.card ActorType • cocycle actorElement + actorElement • total := by
        rw [Finset.sum_add_distrib, Finset.sum_const, Finset.card_univ, ← Finset.smul_sum]
  have bijective : Function.Bijective (fun element : ModuleType =>
      Fintype.card ActorType • element) := by
    rw [← Nat.card_eq_fintype_card]
    exact coprime.nsmul_right_bijective
  obtain ⟨average, average_total⟩ := bijective.surjective total
  refine ⟨average, ?_⟩
  intro actorElement
  apply bijective.injective
  change Fintype.card ActorType • cocycle actorElement =
    Fintype.card ActorType • (average - actorElement • average)
  change Fintype.card ActorType • average = total at average_total
  rw [nsmul_sub, average_total]
  have action_nsmul : Fintype.card ActorType • (actorElement • average) =
      actorElement • (Fintype.card ActorType • average) :=
    (map_nsmul (DistribSMul.toAddMonoidHom ModuleType actorElement) _ average).symm
  rw [action_nsmul, average_total]
  exact eq_sub_iff_add_eq.mpr (sum_law actorElement).symm

theorem coprime_multiplicative_cocycle_principal
    (ActorType : Type actorUniverse) [Group ActorType] [Finite ActorType]
    (GroupType : Type moduleUniverse) [CommGroup GroupType]
    [MulDistribMulAction ActorType GroupType]
    (coprime : Nat.Coprime (Nat.card GroupType) (Nat.card ActorType))
    (cocycle : ActorType → GroupType)
    (cocycle_law : ∀ first second : ActorType,
      cocycle (first * second) = cocycle first * (first • cocycle second)) :
    ∃ average : GroupType, ∀ actorElement : ActorType,
      cocycle actorElement = average * (actorElement • average)⁻¹ := by
  let _action := additiveActionOfMultiplicative ActorType GroupType
  let additiveCocycle : ActorType → Additive GroupType := fun element =>
    Additive.ofMul (cocycle element)
  have additive_law : ∀ first second : ActorType,
      additiveCocycle (first * second) = additiveCocycle first + first • additiveCocycle second :=
    cocycle_law
  obtain ⟨average, principal⟩ := coprime_additive_cocycle_principal ActorType
    (Additive GroupType) coprime additiveCocycle additive_law
  refine ⟨average.toMul, ?_⟩
  intro actorElement
  have equality := congrArg Additive.toMul (principal actorElement)
  rw [sub_eq_add_neg] at equality
  exact equality

end CFSG.SignalizerFunctor.Helpers
