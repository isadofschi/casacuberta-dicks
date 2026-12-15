/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/FiniteSummandExchange.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.BinarySummandExchange
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteSummandCoordinates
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
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ENatToNat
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
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop

public section

open scoped Classical

namespace CFSG.TwoRankLowerBound.Helpers

universe vectorUniverse

theorem finite_local_endomorphism_summand_exchange (ring : Type*) [Ring ring] :
    ∀ (size : ℕ) (vector : Fin size → Type vectorUniverse)
      [∀ label, AddCommGroup (vector label)] [∀ label, Module ring (vector label)],
      (∀ label, ∀ operator : Module.End ring (vector label), IsUnit operator ∨ IsUnit (1 - operator)) →
      ∀ projection : Module.End ring (∀ label, vector label), IsIdempotentElem projection →
        ∃ support : Set (Fin size),
          Nonempty (projection.range ≃ₗ[ring] supportedCoordinateSubmodule (ring := ring) vector support) := by
  intro size
  induction size with
  | zero =>
    intro vector _ _ _ projection _
    exact ⟨∅, ⟨LinearEquiv.ofSubsingleton _ _⟩⟩
  | succ size hinduction =>
    intro vector _ _ hlocal projection hidempotent
    let equivalence := finiteProductConsEquiv (ring := ring) vector
    let productProjection := transportedProjection equivalence projection
    have hproductIdempotent : IsIdempotentElem productProjection :=
      transportedProjection_isIdempotent equivalence projection hidempotent
    obtain ⟨remainder, hremainder, hcases⟩ := binary_local_endomorphism_summand_exchange
      (hlocal 0) productProjection hproductIdempotent
    obtain ⟨support, ⟨tailEquivalence⟩⟩ := hinduction
      (fun label : Fin size => vector label.succ) (fun label => hlocal label.succ) remainder hremainder
    obtain ⟨rangeEquivalence⟩ := transportedProjection_range_equiv equivalence projection
    rcases hcases with hproductEquivalence | hremainderEquivalence
    · obtain ⟨productEquivalence⟩ := hproductEquivalence
      exact ⟨{label | label = 0 ∨ ∃ member ∈ support, member.succ = label},
        ⟨rangeEquivalence.trans (productEquivalence.trans
          ((LinearEquiv.prodCongr (LinearEquiv.refl ring (vector 0)) tailEquivalence).trans
            (supportedCoordinatesConsEquiv vector support).symm))⟩⟩
    · obtain ⟨remainderEquivalence⟩ := hremainderEquivalence
      exact ⟨{label | ∃ member ∈ support, member.succ = label},
        ⟨rangeEquivalence.trans (remainderEquivalence.trans
          (tailEquivalence.trans (supportedCoordinatesTailEquiv vector support).symm))⟩⟩

end CFSG.TwoRankLowerBound.Helpers
