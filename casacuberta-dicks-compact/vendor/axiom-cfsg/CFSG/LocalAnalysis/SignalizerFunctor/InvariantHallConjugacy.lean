/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/InvariantHallConjugacy.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleConjugation
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedTransporter
public import CFSG.LocalAnalysis.SignalizerFunctor.HallConjugacy
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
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

open scoped Pointwise

theorem invariant_subgroup_pointwise_fixed
    {ActorType : Type actorUniverse} [Group ActorType]
    {GroupType : Type groupUniverse} [Group GroupType]
    [MulDistribMulAction ActorType GroupType]
    (subgroup : Subgroup GroupType)
    (invariant : ∀ actorElement : ActorType, ∀ element ∈ subgroup,
      actorElement • element ∈ subgroup) :
    ∀ actorElement : ActorType, actorElement • subgroup = subgroup := by
  intro actorElement
  rw [Subgroup.pointwise_smul_def]
  apply le_antisymm
  · rintro element ⟨representative, member, rfl⟩
    exact invariant actorElement representative member
  · intro element member
    exact ⟨actorElement⁻¹ • element, invariant actorElement⁻¹ element member,
      smul_inv_smul actorElement element⟩

theorem actor_conjugation_on_subgroups
    {ActorType : Type actorUniverse} [Group ActorType]
    {GroupType : Type groupUniverse} [Group GroupType]
    [MulDistribMulAction ActorType GroupType]
    (actorElement : ActorType) (groupElement : GroupType) (subgroup : Subgroup GroupType) :
    actorElement • (MulAut.conj groupElement • subgroup) =
      MulAut.conj (actorElement • groupElement) • (actorElement • subgroup) := by
  change (subgroup.map (MulAut.conj groupElement).toMonoidHom).map
      (MulDistribMulAction.toMonoidHom GroupType actorElement) =
    (subgroup.map (MulDistribMulAction.toMonoidHom GroupType actorElement)).map
      (MulAut.conj (actorElement • groupElement)).toMonoidHom
  rw [Subgroup.map_map, Subgroup.map_map]
  congr 1
  ext element
  change actorElement • (groupElement * element * groupElement⁻¹) =
    (actorElement • groupElement) * (actorElement • element) * (actorElement • groupElement)⁻¹
  rw [MulDistribMulAction.smul_mul, MulDistribMulAction.smul_mul, smul_inv']

theorem invariant_hall_subgroups_conjugate_by_fixed_element
    (prime : ℕ) (prime_prime : prime.Prime)
    (ActorType : Type actorUniverse) [Group ActorType]
    (actor_pgroup : IsPGroup prime ActorType)
    (GroupType : Type groupUniverse) [Group GroupType] [Finite GroupType]
    [Group.IsSolvable GroupType] [MulDistribMulAction ActorType GroupType]
    (coprime : Nat.Coprime prime (Nat.card GroupType))
    (primes : Set ℕ) (first second : Subgroup GroupType)
    (first_hall : IsHallSubgroup primes first) (second_hall : IsHallSubgroup primes second)
    (first_invariant : ∀ actorElement : ActorType, ∀ element ∈ first,
      actorElement • element ∈ first)
    (second_invariant : ∀ actorElement : ActorType, ∀ element ∈ second,
      actorElement • element ∈ second) :
    ∃ element : GroupType, conjugateSubgroup element first = second ∧
      ∀ actorElement : ActorType, actorElement • element = element := by
  let _groupAction : MulAction GroupType (Subgroup GroupType) :=
    MulAction.compHom (Subgroup GroupType) (MulAut.conj (G := GroupType))
  have compatible : ∀ actorElement : ActorType, ∀ groupElement : GroupType,
      ∀ subgroup : Subgroup GroupType,
      actorElement • (groupElement • subgroup) =
        (actorElement • groupElement) • (actorElement • subgroup) :=
    actor_conjugation_on_subgroups
  have conjugate : ∃ element : GroupType, element • first = second :=
    solvable_hall_subgroups_conjugate GroupType primes first second first_hall second_hall
  exact fixed_transporter_exists prime prime_prime ActorType actor_pgroup GroupType
    (Subgroup GroupType) compatible coprime first second
    (invariant_subgroup_pointwise_fixed first first_invariant)
    (invariant_subgroup_pointwise_fixed second second_invariant) conjugate

end CFSG.SignalizerFunctor.Helpers
