/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/CompatibleParentProducts.lean`.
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
public import CFSG.LocalAnalysis.SignalizerFunctor.Helpers
public import CFSG.LocalAnalysis.SignalizerFunctor.InvariantFusion
public import CFSG.LocalAnalysis.SignalizerFunctor.LocalCompleteness
public import CFSG.LocalAnalysis.SignalizerFunctor.Maximality
public import CFSG.LocalAnalysis.SignalizerFunctor.MinimalIncompleteSolvable
public import CFSG.LocalAnalysis.SignalizerFunctor.ProductFixedPoints
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerRestriction
public import CFSG.LocalAnalysis.SignalizerFunctor.SolvableCompatibility
public import CFSG.LocalAnalysis.SignalizerFunctor.SubgroupProductCardinality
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

theorem compatible_parent_product_coprime
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor parent : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ rank ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (coprime : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values selected)))
    (first second : Subgroup GroupType)
    (first_compatible : signalizerCompatible prime rank actor values first)
    (second_compatible : signalizerCompatible prime rank actor values second)
    (whole : subgroupProduct first second = (parent : Set GroupType)) :
    Nat.Coprime prime (Nat.card parent) := by
  have first_coprime := signalizer_subgroup_coprime prime rank prime_prime actor elementary large values
    coprime first first_compatible.1 first_compatible.2
  have second_coprime := signalizer_subgroup_coprime prime rank prime_prime actor elementary large values
    coprime second second_compatible.1 second_compatible.2
  have cardinality := subgroup_product_cardinality first second
  rw [whole] at cardinality
  apply prime_prime.coprime_iff_not_dvd.mpr
  intro divides
  have product_divides : prime ∣ Nat.card first * Nat.card second := by
    rw [cardinality]
    exact dvd_mul_of_dvd_left divides _
  exact (prime_prime.not_dvd_mul (prime_prime.coprime_iff_not_dvd.mp first_coprime)
    (prime_prime.coprime_iff_not_dvd.mp second_coprime)) product_divides

theorem compatible_parent_product_full_centralizers
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor parent : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ rank ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (central : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      values selected ≤ Subgroup.centralizer (selected : Set GroupType))
    (coprime : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      Nat.Coprime prime (Nat.card (values selected)))
    (first second : Subgroup GroupType)
    (first_compatible : signalizerCompatible prime rank actor values first)
    (second_compatible : signalizerCompatible prime rank actor values second)
    (whole : subgroupProduct first second = (parent : Set GroupType)) :
    ∀ selected ∈ signalizerFunctorEk prime rank actor,
      values selected ⊓ parent = parent ⊓ Subgroup.centralizer (selected : Set GroupType) := by
  let _ambientAction := ambientConjugationAction actor
  let _ambientBaseAction : MulAction actor GroupType := _ambientAction.toMulAction
  have first_invariant : ∀ actorElement : actor, ∀ element ∈ first, actorElement • element ∈ first := by
    intro actorElement element member
    exact Subgroup.le_normalizer_iff.mp first_compatible.1 actorElement.val actorElement.property element member
  have second_invariant : ∀ actorElement : actor, ∀ element ∈ second, actorElement • element ∈ second := by
    intro actorElement element member
    exact Subgroup.le_normalizer_iff.mp second_compatible.1 actorElement.val actorElement.property element member
  have first_coprime := signalizer_subgroup_coprime prime rank prime_prime actor elementary large values
    coprime first first_compatible.1 first_compatible.2
  intro selected member
  apply le_antisymm (le_inf inf_le_right (inf_le_left.trans (central selected member)))
  intro element fixed
  let internalActor := selected.subgroupOf actor
  let _internalAction : MulDistribMulAction internalActor GroupType :=
    MulDistribMulAction.compHom GroupType internalActor.subtype
  let _internalBaseAction : MulAction internalActor GroupType := _internalAction.toMulAction
  have internal_pgroup : IsPGroup prime internalActor :=
    (elementary_abelian_isPGroup prime selected (elementary_abelian_of_le prime elementary member.1)).of_equiv
      (Subgroup.subgroupOfEquivOfLe member.1).symm
  have internal_fixed : ∀ actorElement : internalActor, actorElement • element = element := by
    intro actorElement
    change actorElement.val.val * element * actorElement.val.val⁻¹ = element
    exact mul_inv_eq_iff_eq_mul.mpr
      (Subgroup.mem_centralizer_iff.mp fixed.2 actorElement.val.val actorElement.property)
  have decomposition : ∃ firstElement ∈ first, ∃ secondElement ∈ second,
      firstElement * secondElement = element := by
    change element ∈ subgroupProduct first second
    rw [whole]
    exact fixed.1
  obtain ⟨firstElement, first_member, secondElement, second_member, product, first_fixed, second_fixed⟩ :=
    fixed_product_decomposition prime prime_prime internalActor internal_pgroup GroupType first second
      (fun actorElement => first_invariant actorElement.val)
      (fun actorElement => second_invariant actorElement.val)
      (first_coprime.of_dvd_right (Subgroup.card_dvd_of_le inf_le_left)) element internal_fixed decomposition
  have first_central : firstElement ∈ Subgroup.centralizer (selected : Set GroupType) := by
    apply Subgroup.mem_centralizer_iff.mpr
    intro actorElement actor_member
    have equality := first_fixed (⟨⟨actorElement, member.1 actor_member⟩, actor_member⟩ : internalActor)
    change actorElement * firstElement * actorElement⁻¹ = firstElement at equality
    exact mul_inv_eq_iff_eq_mul.mp equality
  have second_central : secondElement ∈ Subgroup.centralizer (selected : Set GroupType) := by
    apply Subgroup.mem_centralizer_iff.mpr
    intro actorElement actor_member
    have equality := second_fixed (⟨⟨actorElement, member.1 actor_member⟩, actor_member⟩ : internalActor)
    change actorElement * secondElement * actorElement⁻¹ = secondElement at equality
    exact mul_inv_eq_iff_eq_mul.mp equality
  refine ⟨?_, fixed.1⟩
  rw [← product]
  exact (values selected).mul_mem (first_compatible.2 selected member ⟨first_member, first_central⟩)
    (second_compatible.2 selected member ⟨second_member, second_central⟩)

theorem full_parent_centralizers_restriction_completion
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor parent target : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType) (coprime : Nat.Coprime prime (Nat.card parent))
    (target_le : target ≤ parent) (normalized : actor ≤ Subgroup.normalizer (target : Set GroupType))
    (full : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      values selected ⊓ parent = parent ⊓ Subgroup.centralizer (selected : Set GroupType)) :
    (⨆ selected ∈ signalizerFunctorEk prime rank actor, signalizerRestriction values target selected) = target := by
  have formula := elementary_abelian_centralizer_generation prime rank prime_prime actor target elementary large
    normalized (coprime.of_dvd_right (Subgroup.card_dvd_of_le target_le))
  have equal := signalizer_completion_congr_values prime rank actor (signalizerRestriction values target)
    (fun selected => target ⊓ Subgroup.centralizer (selected : Set GroupType)) (fun selected member => by
      change values selected ⊓ target = _
      calc
        _ = (values selected ⊓ parent) ⊓ target := by rw [inf_assoc, inf_eq_right.mpr target_le]
        _ = (parent ⊓ Subgroup.centralizer (selected : Set GroupType)) ⊓ target := by rw [full selected member]
        _ = _ := by rw [inf_right_comm, inf_eq_right.mpr target_le])
  exact equal.trans formula

theorem full_parent_centralizers_locally_complete_normalizer_solvable
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor parent target : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType) (coprime : Nat.Coprime prime (Nat.card parent))
    (parent_normalized : actor ≤ Subgroup.normalizer (parent : Set GroupType))
    (full : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      values selected ⊓ parent = parent ⊓ Subgroup.centralizer (selected : Set GroupType))
    (locally_complete : solvableSignalizerLocallyComplete prime rank actor values)
    (compatible : solvableSignalizerCompatible prime rank actor values target) (nontrivial : target ≠ ⊥) :
    solvableSignalizerCompatible prime rank actor values
      (parent ⊓ Subgroup.normalizer (target : Set GroupType)) := by
  let parentNormalizer := parent ⊓ Subgroup.normalizer (target : Set GroupType)
  have normalized : actor ≤ Subgroup.normalizer (parentNormalizer : Set GroupType) :=
    normalizer_inf_of_le actor _ _ parent_normalized (normalizer_normalized actor target compatible.1.1)
  have completion := locally_complete.1 target nontrivial compatible
  have contained : parentNormalizer ≤
      ⨆ selected ∈ signalizerFunctorEk prime rank actor,
        signalizerRestriction values (Subgroup.normalizer (target : Set GroupType)) selected := by
    rw [← full_parent_centralizers_restriction_completion prime rank prime_prime actor parent parentNormalizer
      elementary large values coprime inf_le_left normalized full]
    apply iSup_le
    intro selected
    apply iSup_le
    intro member
    exact (inf_le_inf_left _ inf_le_right).trans
      (signalizer_value_le_completion prime rank actor
        (signalizerRestriction values (Subgroup.normalizer (target : Set GroupType))) member)
  exact solvable_signalizer_compatible_of_le prime rank actor values _ parentNormalizer completion contained normalized

theorem incomplete_full_parent_centralizers_normal_compatible_trivial
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor parent target : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType) (coprime : Nat.Coprime prime (Nat.card parent))
    (parent_normalized : actor ≤ Subgroup.normalizer (parent : Set GroupType))
    (full : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      values selected ⊓ parent = parent ⊓ Subgroup.centralizer (selected : Set GroupType))
    (locally_complete : solvableSignalizerLocallyComplete prime rank actor values)
    (incomplete : ¬ solvableSignalizerCompatible prime rank actor values parent)
    (compatible : solvableSignalizerCompatible prime rank actor values target)
    (target_le : target ≤ parent) (normal : (target.subgroupOf parent).Normal) : target = ⊥ := by
  by_contra nontrivial
  have normalizes := (Subgroup.normal_subgroupOf_iff_le_normalizer target_le).mp normal
  have complete := full_parent_centralizers_locally_complete_normalizer_solvable prime rank prime_prime actor
    parent target elementary large values coprime parent_normalized full locally_complete compatible nontrivial
  rw [inf_eq_left.mpr normalizes] at complete
  exact incomplete complete

end CFSG.SignalizerFunctor.Helpers
