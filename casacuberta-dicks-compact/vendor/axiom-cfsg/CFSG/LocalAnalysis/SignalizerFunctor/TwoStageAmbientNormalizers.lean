/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/TwoStageAmbientNormalizers.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.FixedGrowth
public import CFSG.LocalAnalysis.SignalizerFunctor.PrimeSetCore
public import CFSG.LocalAnalysis.SignalizerFunctor.TwoStageCore
public import CFSG.LocalAnalysis.SignalizerFunctor.TwoStageSylowNormalizers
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

universe groupUniverse imageUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType]

theorem subgroup_center_map_injective {ImageType : Type imageUniverse} [Group ImageType]
    (homomorphism : GroupType →* ImageType) (injective : Function.Injective homomorphism)
    (subgroup : Subgroup GroupType) :
    ((Subgroup.center subgroup).map subgroup.subtype).map homomorphism =
      (Subgroup.center (subgroup.map homomorphism)).map (subgroup.map homomorphism).subtype := by
  let equivalence := subgroup.equivMapOfInjective homomorphism injective
  have center_eq : (Subgroup.center subgroup).map equivalence.toMonoidHom =
      Subgroup.center (subgroup.map homomorphism) := by
    ext element
    constructor
    · rintro ⟨representative, member, rfl⟩
      exact ((Subgroup.centerCongr equivalence) ⟨representative, member⟩).property
    · intro member
      let original := (Subgroup.centerCongr equivalence).symm ⟨element, member⟩
      refine ⟨original.val, original.property, ?_⟩
      exact congrArg Subtype.val
        ((Subgroup.centerCongr equivalence).apply_symm_apply ⟨element, member⟩)
  have mapped_eq := congrArg (Subgroup.map (subgroup.map homomorphism).subtype) center_eq
  rw [Subgroup.map_map] at mapped_eq
  rw [Subgroup.map_map]
  have hom_eq : (subgroup.map homomorphism).subtype.comp equivalence.toMonoidHom =
      homomorphism.comp subgroup.subtype := by
    ext element
    rfl
  rw [hom_eq] at mapped_eq
  exact mapped_eq

theorem normalizer_subtype_map (parent : Subgroup GroupType) (subgroup : Subgroup parent) :
    (Subgroup.normalizer (subgroup : Set parent)).map parent.subtype =
      parent ⊓ Subgroup.normalizer (subgroup.map parent.subtype : Set GroupType) := by
  have equal := normalizer_subgroupOf_map parent (subgroup.map parent.subtype)
    (Subgroup.map_subtype_le _)
  rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective parent.subtype_injective] at equal
  exact equal

variable [Finite GroupType]

theorem two_stage_ambient_sylow_lift (prime : ℕ) (prime_prime : prime.Prime)
    (parent : Subgroup GroupType)
    (sylow : Sylow prime ((twoStageCore (GroupType := parent) prime).map parent.subtype)) :
    ∃ internalSylow : Sylow prime (twoStageCore (GroupType := parent) prime),
      ((internalSylow : Subgroup (twoStageCore (GroupType := parent) prime)).map
        (twoStageCore prime).subtype).map parent.subtype =
          (sylow : Subgroup ((twoStageCore (GroupType := parent) prime).map parent.subtype)).map
            ((twoStageCore (GroupType := parent) prime).map parent.subtype).subtype := by
  let : Fact prime.Prime := ⟨prime_prime⟩
  let core := twoStageCore (GroupType := parent) prime
  let equivalence := core.equivMapOfInjective parent.subtype parent.subtype_injective
  have internalSurjective : Function.Surjective equivalence.symm.toMonoidHom :=
    equivalence.symm.surjective
  let internalSylow := sylow.mapSurjective (f := equivalence.symm.toMonoidHom)
    internalSurjective
  refine ⟨internalSylow, ?_⟩
  change ((sylow.mapSurjective (f := equivalence.symm.toMonoidHom)
    internalSurjective : Subgroup core).map core.subtype).map parent.subtype = _
  rw [Sylow.coe_mapSurjective, Subgroup.map_map, Subgroup.map_map]
  congr 1
  ext element
  have inverse_eq := congrArg (fun value : core.map parent.subtype => value.val)
    (equivalence.apply_symm_apply element)
  exact inverse_eq

theorem two_stage_ambient_sylow_normalizer_factorization
    (prime : ℕ) (prime_prime : prime.Prime) (parent : Subgroup GroupType)
    (sylow : Sylow prime ((twoStageCore (GroupType := parent) prime).map parent.subtype)) :
    parent = (primeSetCore (GroupType := parent) ({prime}ᶜ)).map parent.subtype ⊔
      (parent ⊓ Subgroup.normalizer
        (((sylow : Subgroup ((twoStageCore (GroupType := parent) prime).map parent.subtype)).map
          ((twoStageCore (GroupType := parent) prime).map parent.subtype).subtype) : Set GroupType)) := by
  obtain ⟨internalSylow, mapped_eq⟩ := two_stage_ambient_sylow_lift prime prime_prime parent sylow
  have internal_factorization := two_stage_sylow_normalizer_factorization prime prime_prime internalSylow
  have mapped_factorization := congrArg (Subgroup.map parent.subtype) internal_factorization
  rw [Subgroup.map_sup, normalizer_subtype_map, ← MonoidHom.range_eq_map,
    parent.subtype_range, mapped_eq] at mapped_factorization
  exact mapped_factorization.symm

theorem two_stage_ambient_sylow_center_normalizer_factorization
    (prime : ℕ) (prime_prime : prime.Prime) (parent : Subgroup GroupType)
    (sylow : Sylow prime ((twoStageCore (GroupType := parent) prime).map parent.subtype)) :
    let embedded := (sylow : Subgroup ((twoStageCore (GroupType := parent) prime).map parent.subtype)).map
      ((twoStageCore (GroupType := parent) prime).map parent.subtype).subtype
    parent = (primeSetCore (GroupType := parent) ({prime}ᶜ)).map parent.subtype ⊔
      (parent ⊓ Subgroup.normalizer
        ((Subgroup.center embedded).map embedded.subtype : Set GroupType)) := by
  obtain ⟨internalSylow, mapped_eq⟩ := two_stage_ambient_sylow_lift prime prime_prime parent sylow
  have internal_factorization :=
    two_stage_sylow_center_normalizer_factorization prime prime_prime internalSylow
  have mapped_factorization := congrArg (Subgroup.map parent.subtype) internal_factorization
  rw [Subgroup.map_sup, normalizer_subtype_map, ← MonoidHom.range_eq_map,
    parent.subtype_range, subgroup_center_map_injective parent.subtype parent.subtype_injective,
    mapped_eq] at mapped_factorization
  exact mapped_factorization.symm

end CFSG.SignalizerFunctor.Helpers
