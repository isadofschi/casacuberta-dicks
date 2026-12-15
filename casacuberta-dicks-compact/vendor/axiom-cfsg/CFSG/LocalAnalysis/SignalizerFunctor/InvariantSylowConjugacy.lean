/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/InvariantSylowConjugacy.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.LocalAnalysis.SignalizerFunctor.FixedTransporter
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

public section

universe actorUniverse groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

open scoped Pointwise

theorem actor_conjugation_on_sylows
    {ActorType : Type actorUniverse} [Group ActorType]
    {GroupType : Type groupUniverse} [Group GroupType]
    [MulDistribMulAction ActorType GroupType]
    (prime : ℕ) (actorElement : ActorType) (groupElement : GroupType)
    (sylow : Sylow prime GroupType) :
    actorElement • (groupElement • sylow) =
      (actorElement • groupElement) • (actorElement • sylow) := by
  apply Sylow.ext
  change ((sylow : Subgroup GroupType).map (MulAut.conj groupElement).toMonoidHom).map
      (MulDistribMulAction.toMonoidHom GroupType actorElement) =
    ((sylow : Subgroup GroupType).map
      (MulDistribMulAction.toMonoidHom GroupType actorElement)).map
        (MulAut.conj (actorElement • groupElement)).toMonoidHom
  rw [Subgroup.map_map, Subgroup.map_map]
  congr 1
  ext element
  change actorElement • (groupElement * element * groupElement⁻¹) =
    (actorElement • groupElement) * (actorElement • element) *
      (actorElement • groupElement)⁻¹
  rw [MulDistribMulAction.smul_mul, MulDistribMulAction.smul_mul, smul_inv']

theorem invariant_sylows_conjugate_by_fixed_element
    (prime sylowPrime : ℕ) (prime_prime : prime.Prime)
    (sylowPrime_prime : sylowPrime.Prime)
    (ActorType : Type actorUniverse) [Group ActorType]
    (actor_pgroup : IsPGroup prime ActorType)
    (GroupType : Type groupUniverse) [Group GroupType] [Finite GroupType]
    [MulDistribMulAction ActorType GroupType]
    (coprime : Nat.Coprime prime (Nat.card GroupType))
    (first second : Sylow sylowPrime GroupType)
    (first_fixed : ∀ actorElement : ActorType, actorElement • first = first)
    (second_fixed : ∀ actorElement : ActorType, actorElement • second = second) :
    ∃ groupElement : GroupType, groupElement • first = second ∧
      ∀ actorElement : ActorType, actorElement • groupElement = groupElement := by
  let : Fact sylowPrime.Prime := ⟨sylowPrime_prime⟩
  exact fixed_transporter_exists prime prime_prime ActorType actor_pgroup GroupType
    (Sylow sylowPrime GroupType) (actor_conjugation_on_sylows sylowPrime)
    coprime first second first_fixed second_fixed
    (MulAction.exists_smul_eq GroupType first second)

end CFSG.SignalizerFunctor.Helpers
