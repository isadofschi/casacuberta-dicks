/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/SylowNormalizerPromotion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.TwoStageAmbientNormalizers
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

universe groupUniverse

namespace CFSG.SignalizerFunctor.Helpers

variable {GroupType : Type groupUniverse} [Group GroupType] [Finite GroupType]

theorem sylow_of_normalizer_containment (prime : ℕ) (prime_prime : prime.Prime)
    (parent : Subgroup GroupType) (internalSylow : Sylow prime parent)
    (normalizer_le : Subgroup.normalizer
      (((internalSylow : Subgroup parent).map parent.subtype : Subgroup GroupType) : Set GroupType) ≤ parent) :
    ∃ ambientSylow : Sylow prime GroupType,
      (ambientSylow : Subgroup GroupType) = (internalSylow : Subgroup parent).map parent.subtype := by
  let : Fact prime.Prime := ⟨prime_prime⟩
  let target := (internalSylow : Subgroup parent).map parent.subtype
  have target_pgroup : IsPGroup prime target := internalSylow.isPGroup.map parent.subtype
  obtain ⟨ambientSylow, target_le⟩ := target_pgroup.exists_le_sylow
  have equal : target = (ambientSylow : Subgroup GroupType) := by
    let internal := target.subgroupOf (ambientSylow : Subgroup GroupType)
    let _nilpotent : Group.IsNilpotent (ambientSylow : Subgroup GroupType) := ambientSylow.isPGroup.isNilpotent
    have internal_normalizer_le : Subgroup.normalizer (internal : Set (ambientSylow : Subgroup GroupType)) ≤ internal := by
      have mapped_le : (Subgroup.normalizer (internal : Set (ambientSylow : Subgroup GroupType))).map
          (ambientSylow : Subgroup GroupType).subtype ≤ target := by
        have normalizer_formula := normalizer_subtype_map (ambientSylow : Subgroup GroupType) internal
        rw [Subgroup.map_subgroupOf_eq_of_le target_le] at normalizer_formula
        have mapped_parent : (Subgroup.normalizer (internal : Set (ambientSylow : Subgroup GroupType))).map
            (ambientSylow : Subgroup GroupType).subtype ≤ parent := by
          rw [normalizer_formula]
          exact inf_le_right.trans normalizer_le
        have mapped_pgroup : IsPGroup prime
            ((Subgroup.normalizer (internal : Set (ambientSylow : Subgroup GroupType))).map
              (ambientSylow : Subgroup GroupType).subtype) :=
          (ambientSylow.isPGroup.to_subgroup _).map (ambientSylow : Subgroup GroupType).subtype
        let mapped := (Subgroup.normalizer (internal : Set (ambientSylow : Subgroup GroupType))).map
          (ambientSylow : Subgroup GroupType).subtype
        have mapped_internal_pgroup : IsPGroup prime (mapped.subgroupOf parent) :=
          mapped_pgroup.of_equiv (Subgroup.subgroupOfEquivOfLe mapped_parent).symm
        have target_normalizer : target ≤ mapped := by
          change target ≤ (Subgroup.normalizer (internal : Set (ambientSylow : Subgroup GroupType))).map
            (ambientSylow : Subgroup GroupType).subtype
          rw [normalizer_formula]
          exact le_inf target_le Subgroup.le_normalizer
        have sylow_le : (internalSylow : Subgroup parent) ≤ mapped.subgroupOf parent := by
          intro element member
          exact target_normalizer (Subgroup.mem_map_of_mem parent.subtype member)
        have internal_eq := internalSylow.maximal_isPGroup.eq_of_ge mapped_internal_pgroup sylow_le
        have mapped_eq := congrArg (Subgroup.map parent.subtype) internal_eq
        rw [Subgroup.map_subgroupOf_eq_of_le mapped_parent] at mapped_eq
        exact mapped_eq.le
      apply Subgroup.map_subtype_le_map_subtype.mp
      rw [Subgroup.map_subgroupOf_eq_of_le target_le]
      exact mapped_le
    have internal_eq : internal = ⊤ :=
      (normalizerCondition_iff_only_full_group_self_normalizing.mp
        (Group.normalizerCondition_of_isNilpotent (G := (ambientSylow : Subgroup GroupType)))) internal
        (le_antisymm internal_normalizer_le Subgroup.le_normalizer)
    have mapped_eq := congrArg (Subgroup.map (ambientSylow : Subgroup GroupType).subtype) internal_eq
    rw [Subgroup.map_subgroupOf_eq_of_le target_le, ← MonoidHom.range_eq_map, Subgroup.range_subtype] at mapped_eq
    exact mapped_eq
  exact ⟨ambientSylow, equal.symm⟩

theorem pgroup_sylow_of_normalizer_pgroups (prime : ℕ) (prime_prime : prime.Prime)
    (target : Subgroup GroupType) (target_pgroup : IsPGroup prime target)
    (contains_pgroups : ∀ subgroup : Subgroup GroupType, IsPGroup prime subgroup →
      subgroup ≤ Subgroup.normalizer (target : Set GroupType) → subgroup ≤ target) :
    ∃ sylow : Sylow prime GroupType, (sylow : Subgroup GroupType) = target := by
  let : Fact prime.Prime := ⟨prime_prime⟩
  obtain ⟨sylow, target_le⟩ := target_pgroup.exists_le_sylow
  let internal := target.subgroupOf (sylow : Subgroup GroupType)
  let _nilpotent : Group.IsNilpotent (sylow : Subgroup GroupType) := sylow.isPGroup.isNilpotent
  have normalizer_le : Subgroup.normalizer (internal : Set (sylow : Subgroup GroupType)) ≤ internal := by
    let normalizer := Subgroup.normalizer (internal : Set (sylow : Subgroup GroupType))
    let embedded := normalizer.map (sylow : Subgroup GroupType).subtype
    have embedded_pgroup : IsPGroup prime embedded :=
      (sylow.isPGroup.to_subgroup normalizer).map (sylow : Subgroup GroupType).subtype
    have normalized : embedded ≤ Subgroup.normalizer (target : Set GroupType) := by
      have formula := normalizer_subtype_map (sylow : Subgroup GroupType) internal
      rw [Subgroup.map_subgroupOf_eq_of_le target_le] at formula
      change normalizer.map (sylow : Subgroup GroupType).subtype ≤ _
      rw [formula]
      exact inf_le_right
    have contained := contains_pgroups embedded embedded_pgroup normalized
    intro element member
    exact contained (Subgroup.mem_map_of_mem (sylow : Subgroup GroupType).subtype member)
  have equal : internal = ⊤ :=
    (normalizerCondition_iff_only_full_group_self_normalizing.mp
      (Group.normalizerCondition_of_isNilpotent (G := (sylow : Subgroup GroupType)))) internal
      (le_antisymm normalizer_le Subgroup.le_normalizer)
  have mapped_eq := congrArg (Subgroup.map (sylow : Subgroup GroupType).subtype) equal
  rw [Subgroup.map_subgroupOf_eq_of_le target_le, ← MonoidHom.range_eq_map, Subgroup.range_subtype] at mapped_eq
  exact ⟨sylow, mapped_eq.symm⟩

omit [Finite GroupType] in
theorem parent_sylow_normalizer_pgroup_le (prime : ℕ) (parent : Subgroup GroupType)
    (sylow : Sylow prime parent) (target : Subgroup GroupType) (target_le : target ≤ parent)
    (target_pgroup : IsPGroup prime target)
    (normalized : target ≤ Subgroup.normalizer
      (((sylow : Subgroup parent).map parent.subtype : Subgroup GroupType) : Set GroupType)) :
    target ≤ (sylow : Subgroup parent).map parent.subtype := by
  let internal := target.subgroupOf parent
  have internal_pgroup : IsPGroup prime internal :=
    target_pgroup.of_equiv (Subgroup.subgroupOfEquivOfLe target_le).symm
  have internal_normalized : internal ≤ Subgroup.normalizer (sylow : Set parent) := by
    have mapped_formula := normalizer_subtype_map parent (sylow : Subgroup parent)
    apply Subgroup.map_subtype_le_map_subtype.mp
    change internal.map parent.subtype ≤
      (Subgroup.normalizer ((sylow : Subgroup parent) : Set parent)).map parent.subtype
    rw [mapped_formula, Subgroup.map_subgroupOf_eq_of_le target_le]
    exact le_inf target_le normalized
  have formula := internal_pgroup.inf_normalizer_sylow sylow
  rw [inf_eq_left.mpr internal_normalized] at formula
  have internal_le : internal ≤ (sylow : Subgroup parent) := formula.le.trans inf_le_right
  have mapped_le := Subgroup.map_mono (f := parent.subtype) internal_le
  rwa [Subgroup.map_subgroupOf_eq_of_le target_le] at mapped_le

end CFSG.SignalizerFunctor.Helpers
