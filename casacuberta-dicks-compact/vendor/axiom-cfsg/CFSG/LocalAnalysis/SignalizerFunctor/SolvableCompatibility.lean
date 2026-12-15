/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SolvableCompatibility.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleProduct
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleSubgroups
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.LocalCompleteness
public import CFSG.LocalAnalysis.SignalizerFunctor.Maximality
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerConditions
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerRestriction
public import CFSG.LocalAnalysis.SignalizerFunctor.SolvableNormalProducts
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

@[expose] def solvableSignalizerCompatible (prime rank : ℕ) (actor : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) (target : Subgroup GroupType) : Prop :=
  signalizerCompatible prime rank actor values target ∧ Group.IsSolvable target

omit [Finite GroupType] in
theorem solvable_signalizer_compatible_of_le (prime rank : ℕ) (actor : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) (larger smaller : Subgroup GroupType)
    (compatible : solvableSignalizerCompatible prime rank actor values larger)
    (contained : smaller ≤ larger)
    (normalized : actor ≤ Subgroup.normalizer (smaller : Set GroupType)) :
    solvableSignalizerCompatible prime rank actor values smaller := by
  let := compatible.2
  exact ⟨signalizer_compatible_of_le prime rank actor values compatible.1 contained normalized,
    Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective contained)⟩

theorem solvable_signalizer_sup_of_normalizing
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (large : prime ^ rank ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (coprime : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values selected)))
    (normal other : Subgroup GroupType)
    (normal_compatible : solvableSignalizerCompatible prime rank actor values normal)
    (other_compatible : solvableSignalizerCompatible prime rank actor values other)
    (normalizes : other ≤ Subgroup.normalizer (normal : Set GroupType)) :
    solvableSignalizerCompatible prime rank actor values (normal ⊔ other) := by
  have other_coprime := signalizer_subgroup_coprime prime rank prime_prime actor elementary large
    values coprime other other_compatible.1.1 other_compatible.1.2
  exact ⟨signalizer_sup_of_normalizing prime rank prime_prime actor elementary values normal other
    normal_compatible.1.1 other_compatible.1.1 normalizes other_coprime normal_compatible.1.2
    other_compatible.1.2,
    solvable_sup_of_normalizing normal other normalizes normal_compatible.2 other_compatible.2⟩

omit [Finite GroupType] in
theorem solvable_signalizer_value_compatible (prime rank : ℕ)
    (actor : Subgroup GroupType) (values : Subgroup GroupType → Subgroup GroupType)
    (conditions : SolvableSignalizerConditions prime rank actor values)
    (selected : Subgroup GroupType) (member : selected ∈ signalizerFunctorEk prime rank actor) :
    solvableSignalizerCompatible prime rank actor values (values selected) :=
  ⟨signalizer_value_compatible prime rank actor values conditions.normalized conditions.balanced member,
    conditions.solvable selected member⟩

theorem signalizer_normalizer_completion_control
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor target : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (coprime : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values selected)))
    (target_compatible : signalizerCompatible prime rank actor values target)
    (complete : signalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerRestriction values (Subgroup.normalizer (target : Set GroupType)) selected)) :
    let completion := ⨆ selected ∈ signalizerFunctorEk prime rank actor,
      signalizerRestriction values (Subgroup.normalizer (target : Set GroupType)) selected
    signalizerCompatible prime rank actor values completion ∧
      target ≤ completion ∧ (target.subgroupOf completion).Normal ∧
      (∀ other : Subgroup GroupType, signalizerCompatible prime rank actor values other →
        other ≤ Subgroup.normalizer (target : Set GroupType) → other ≤ completion) := by
  let ambient := Subgroup.normalizer (target : Set GroupType)
  let completion := ⨆ selected ∈ signalizerFunctorEk prime rank actor,
    signalizerRestriction values ambient selected
  have completion_contained : completion ≤ ambient :=
    iSup_le fun _ => iSup_le fun _ => inf_le_right
  have contains : ∀ other : Subgroup GroupType, signalizerCompatible prime rank actor values other →
      other ≤ ambient → other ≤ completion := by
    intro other compatible contained
    have restricted_compatible := (signalizer_restriction_compatible_of_le prime rank actor ambient
      other values contained).mpr compatible
    exact signalizer_maximality prime rank prime_prime actor elementary large
      (signalizerRestriction values ambient)
      (fun selected member => (coprime selected member).of_dvd_right
        (Subgroup.card_dvd_of_le inf_le_left)) other restricted_compatible.1 restricted_compatible.2
  have target_contained := contains target target_compatible Subgroup.le_normalizer
  exact ⟨complete, target_contained,
    (Subgroup.normal_subgroupOf_iff_le_normalizer target_contained).mpr completion_contained, contains⟩

theorem solvable_signalizer_restriction_completion
    (prime rank : ℕ) (prime_prime : prime.Prime)
    (actor ambient : Subgroup GroupType) (elementary : IsElemAbelian prime actor)
    (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (conditions : SolvableSignalizerConditions prime rank actor values)
    (ambient_normalized : actor ≤ Subgroup.normalizer (ambient : Set GroupType))
    (complete : solvableSignalizerCompatible prime rank actor values
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected)) :
    solvableSignalizerCompatible prime rank actor (signalizerRestriction values ambient)
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, signalizerRestriction values ambient selected) := by
  let := complete.2
  have formula := signalizer_restriction_completion prime rank prime_prime actor ambient elementary
    large values conditions.coprime conditions.normalized ambient_normalized complete.1.2
  have contained : (⨆ selected ∈ signalizerFunctorEk prime rank actor,
      signalizerRestriction values ambient selected) ≤
      (⨆ selected ∈ signalizerFunctorEk prime rank actor, values selected) := by
    rw [formula]
    exact inf_le_left
  exact ⟨signalizer_restriction_complete_of_compatible prime rank actor ambient values ambient_normalized
    conditions.normalized complete.1,
    Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective contained)⟩

end CFSG.SignalizerFunctor.Helpers
