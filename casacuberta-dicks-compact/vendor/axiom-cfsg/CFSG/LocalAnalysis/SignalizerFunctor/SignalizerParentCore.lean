/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SignalizerParentCore.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleParentProducts
public import CFSG.LocalAnalysis.SignalizerFunctor.CompatibleSubgroups
public import CFSG.LocalAnalysis.SignalizerFunctor.Coprime
public import CFSG.LocalAnalysis.SignalizerFunctor.MinimalIncompleteSolvable
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSubfunctorValues
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeValueHull
public import CFSG.LocalAnalysis.SignalizerFunctor.ProductPrimeParts
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerConditions
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerNormalCore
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

universe actorUniverse groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

theorem invariant_normal_core
    {ActorType : Type actorUniverse} [Group ActorType]
    {GroupType : Type groupUniverse} [Group GroupType] [MulDistribMulAction ActorType GroupType]
    (subgroup : Subgroup GroupType)
    (invariant : ∀ actorElement : ActorType, ∀ element ∈ subgroup, actorElement • element ∈ subgroup) :
    ∀ actorElement : ActorType, ∀ element ∈ subgroup.normalCore,
      actorElement • element ∈ subgroup.normalCore := by
  intro actorElement element member
  let equivalence := MulDistribMulAction.toMulEquiv GroupType actorElement
  have subgroup_eq : subgroup.map equivalence.toMonoidHom = subgroup := by
    ext representative
    constructor
    · rintro ⟨preimage, preimage_member, rfl⟩
      exact invariant actorElement preimage preimage_member
    · intro representative_member
      exact ⟨actorElement⁻¹ • representative, invariant actorElement⁻¹ representative representative_member,
        smul_inv_smul actorElement representative⟩
  have core_eq := normal_core_map_automorphism subgroup equivalence
  rw [subgroup_eq] at core_eq
  have mapped_member := Subgroup.mem_map_of_mem equivalence.toMonoidHom member
  rw [core_eq] at mapped_member
  exact mapped_member

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

omit [Finite GroupType] in
theorem parent_normal_core_normalized (actor parent target : Subgroup GroupType)
    (parent_normalized : actor ≤ Subgroup.normalizer (parent : Set GroupType))
    (target_normalized : actor ≤ Subgroup.normalizer (target : Set GroupType)) :
    actor ≤ Subgroup.normalizer
      (((target.subgroupOf parent).normalCore.map parent.subtype : Subgroup GroupType) : Set GroupType) := by
  let _action := conjugationAction actor parent parent_normalized
  have invariant := normalized_subgroupOf_invariant actor parent target parent_normalized target_normalized
  exact invariant_subgroup_map_normalized actor parent parent_normalized _
    (invariant_normal_core _ invariant)

theorem incomplete_full_parent_centralizers_compatible_core_trivial
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor parent target : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType) (coprime : Nat.Coprime prime (Nat.card parent))
    (parent_normalized : actor ≤ Subgroup.normalizer (parent : Set GroupType))
    (full : ∀ selected ∈ signalizerFunctorEk prime rank actor,
      values selected ⊓ parent = parent ⊓ Subgroup.centralizer (selected : Set GroupType))
    (locally_complete : solvableSignalizerLocallyComplete prime rank actor values)
    (incomplete : ¬ solvableSignalizerCompatible prime rank actor values parent)
    (compatible : solvableSignalizerCompatible prime rank actor values target) (target_le : target ≤ parent) :
    (target.subgroupOf parent).normalCore = ⊥ := by
  let core := (target.subgroupOf parent).normalCore
  let embedded := core.map parent.subtype
  have embedded_le : embedded ≤ target :=
    (Subgroup.map_mono (f := parent.subtype) (target.subgroupOf parent).normalCore_le).trans
    (by rw [Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr target_le])
  have embedded_normalized := parent_normal_core_normalized actor parent target parent_normalized compatible.1.1
  have embedded_compatible := solvable_signalizer_compatible_of_le prime rank actor values target embedded
    compatible embedded_le embedded_normalized
  have embedded_internal : embedded.subgroupOf parent = core :=
    Subgroup.comap_map_eq_self_of_injective parent.subtype_injective core
  have embedded_normal : (embedded.subgroupOf parent).Normal := by
    rw [embedded_internal]
    infer_instance
  have trivial := incomplete_full_parent_centralizers_normal_compatible_trivial prime rank prime_prime actor
    parent embedded elementary large values coprime parent_normalized full locally_complete incomplete
    embedded_compatible (Subgroup.map_subtype_le core) embedded_normal
  exact (Subgroup.map_eq_bot_iff_of_injective _ parent.subtype_injective).mp trivial

omit [Finite GroupType] in
theorem parent_subgroup_product_whole (parent first second : Subgroup GroupType)
    (first_le : first ≤ parent) (second_le : second ≤ parent)
    (whole : subgroupProduct first second = (parent : Set GroupType)) :
    subgroupProduct (first.subgroupOf parent) (second.subgroupOf parent) = Set.univ := by
  apply (subgroup_product_eq_univ_iff _ _).mpr
  intro element
  obtain ⟨firstElement, first_member, secondElement, second_member, product⟩ :=
    (subgroup_product_eq_subgroup_iff parent first second first_le second_le).mp whole element.val element.property
  exact ⟨⟨firstElement, first_le first_member⟩, first_member,
    ⟨secondElement, second_le second_member⟩, second_member, Subtype.ext product⟩

theorem incomplete_signalizer_hall_product_corefree
    (prime rank : ℕ) (prime_prime : prime.Prime) (actor parent complement factor : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) (large : prime ^ (rank + 1) ≤ Nat.card actor)
    (values : Subgroup GroupType → Subgroup GroupType)
    (conditions : SolvableSignalizerConditions prime rank actor values)
    (parent_normalized : actor ≤ Subgroup.normalizer (parent : Set GroupType))
    (locally_complete : solvableSignalizerLocallyComplete prime rank actor values)
    (incomplete : ¬ solvableSignalizerCompatible prime rank actor values parent)
    (complement_compatible : solvableSignalizerCompatible prime rank actor values complement)
    (factor_compatible : signalizerCompatible prime rank actor values factor)
    (complement_le : complement ≤ parent)
    (whole : subgroupProduct complement factor = (parent : Set GroupType)) :
    (complement.subgroupOf parent).normalCore = ⊥ := by
  have rank_large : prime ^ rank ≤ Nat.card actor := by
    apply le_trans _ large
    rw [pow_succ]
    exact Nat.le_mul_of_pos_right _ prime_prime.pos
  have coprime := compatible_parent_product_coprime prime rank prime_prime actor parent elementary rank_large
    values conditions.coprime complement factor complement_compatible.1 factor_compatible whole
  have full := compatible_parent_product_full_centralizers prime rank prime_prime actor parent elementary rank_large
    values conditions.central conditions.coprime complement factor complement_compatible.1 factor_compatible whole
  exact incomplete_full_parent_centralizers_compatible_core_trivial prime rank prime_prime actor parent complement
    elementary large values coprime parent_normalized full locally_complete incomplete complement_compatible complement_le

end CFSG.SignalizerFunctor.Helpers
