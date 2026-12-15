/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SignalizerSubgroupIndices.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerImageIndices
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerRestriction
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

universe groupUniverse imageUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]
variable {ImageType : Type imageUniverse} [Group ImageType]

theorem centralizer_image_of_injective (homomorphism : GroupType →* ImageType)
    (injective : Function.Injective homomorphism) (actor target : Subgroup GroupType) :
    (target ⊓ Subgroup.centralizer (actor : Set GroupType)).map homomorphism =
      target.map homomorphism ⊓
        Subgroup.centralizer (actor.map homomorphism : Set ImageType) := by
  apply le_antisymm
  · rintro imageElement ⟨element, member, rfl⟩
    refine ⟨Subgroup.mem_map_of_mem homomorphism member.1, Subgroup.mem_centralizer_iff.mpr ?_⟩
    rintro imageActor ⟨actorElement, actor_member, rfl⟩
    simpa only [map_mul] using congrArg homomorphism
      (Subgroup.mem_centralizer_iff.mp member.2 actorElement actor_member)
  · rintro imageElement ⟨⟨element, member, rfl⟩, fixed⟩
    refine ⟨element, ⟨member, Subgroup.mem_centralizer_iff.mpr ?_⟩, rfl⟩
    intro actorElement actor_member
    apply injective
    simpa only [map_mul] using Subgroup.mem_centralizer_iff.mp fixed
      (homomorphism actorElement) (Subgroup.mem_map_of_mem homomorphism actor_member)

theorem normalizer_comap_le (homomorphism : GroupType →* ImageType)
    (actor : Subgroup GroupType) (target : Subgroup ImageType)
    (normalized : actor.map homomorphism ≤ Subgroup.normalizer (target : Set ImageType)) :
    actor ≤ Subgroup.normalizer (target.comap homomorphism : Set GroupType) := by
  apply Subgroup.le_normalizer_iff.mpr
  intro actorElement actor_member element member
  change homomorphism (actorElement * element * actorElement⁻¹) ∈ target
  rw [map_mul, map_mul, map_inv]
  exact Subgroup.le_normalizer_iff.mp normalized (homomorphism actorElement)
    (Subgroup.mem_map_of_mem homomorphism actor_member) (homomorphism element) member

theorem subgroup_actor_map (actor ambient : Subgroup GroupType) (contained : actor ≤ ambient) :
    (actor.subgroupOf ambient).map ambient.subtype = actor := by
  rw [Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr contained]

theorem elementary_abelian_subgroupOf (prime : ℕ) (actor ambient : Subgroup GroupType)
    (elementary : IsElemAbelian prime actor) : IsElemAbelian prime (actor.subgroupOf ambient) := by
  let := elementary.1
  refine ⟨inferInstance, ?_⟩
  intro element member
  apply Subtype.ext
  exact elementary.2 element.val member

theorem signalizer_subgroup_index_member (prime rank : ℕ)
    (actor ambient : Subgroup GroupType) (contained : actor ≤ ambient)
    (selected : Subgroup ambient)
    (member : selected ∈ signalizerFunctorEk prime rank (actor.subgroupOf ambient)) :
    selected.map ambient.subtype ∈ signalizerFunctorEk prime rank actor := by
  have actor_injective : Function.Injective (ambient.subtype.domRestrict (actor.subgroupOf ambient)) :=
    ambient.subtype_injective.comp (actor.subgroupOf ambient).subtype_injective
  have transported := signalizer_image_member prime rank ambient.subtype
    (actor.subgroupOf ambient) actor_injective selected member
  rwa [subgroup_actor_map actor ambient contained] at transported

theorem signalizer_ambient_index_member (prime rank : ℕ)
    (actor ambient : Subgroup GroupType) (contained : actor ≤ ambient)
    (selected : Subgroup GroupType) (member : selected ∈ signalizerFunctorEk prime rank actor) :
    selected.subgroupOf ambient ∈ signalizerFunctorEk prime rank (actor.subgroupOf ambient) := by
  refine ⟨Subgroup.comap_mono member.1, ?_⟩
  exact (Nat.card_congr (Subgroup.subgroupOfEquivOfLe (member.1.trans contained)).toEquiv).trans
    member.2

@[expose] def signalizerSubgroupValues (ambient : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) (selected : Subgroup ambient) :
    Subgroup ambient :=
  (values (selected.map ambient.subtype)).subgroupOf ambient

theorem signalizer_subgroup_value_map (ambient : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) (selected : Subgroup ambient) :
    (signalizerSubgroupValues ambient values selected).map ambient.subtype =
      signalizerRestriction values ambient (selected.map ambient.subtype) :=
  Subgroup.subgroupOf_map_subtype _ _

theorem signalizer_subgroup_value_at_ambient_index (ambient selected : Subgroup GroupType)
    (values : Subgroup GroupType → Subgroup GroupType) (contained : selected ≤ ambient) :
    signalizerSubgroupValues ambient values (selected.subgroupOf ambient) =
      (values selected).subgroupOf ambient := by
  unfold signalizerSubgroupValues
  rw [subgroup_actor_map selected ambient contained]

end CFSG.SignalizerFunctor.Helpers
