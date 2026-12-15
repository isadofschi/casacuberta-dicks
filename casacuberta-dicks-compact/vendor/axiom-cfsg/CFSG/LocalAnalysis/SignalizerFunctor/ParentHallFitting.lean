/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/SignalizerFunctor/ParentHallFitting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.SignalizerFunctor.FittingCore
public import CFSG.LocalAnalysis.SignalizerFunctor.HallProductFitting
public import CFSG.LocalAnalysis.SignalizerFunctor.SignalizerParentCore
public import CFSG.LocalAnalysis.SignalizerFunctor.SolvableFitting
public import CFSG.LocalAnalysis.SignalizerFunctor.SubgroupProductCardinality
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

omit [Finite GroupType] in
theorem fitting_subgroup_subgroupOf_map (parent target : Subgroup GroupType) (target_le : target ≤ parent) :
    ((fittingSubgroup (GroupType := target.subgroupOf parent)).map (target.subgroupOf parent).subtype).map
      parent.subtype = (fittingSubgroup (GroupType := target)).map target.subtype := by
  let equivalence := Subgroup.subgroupOfEquivOfLe target_le
  have equal := fitting_subgroup_map_isomorphism equivalence
  have mapped_eq := congrArg (Subgroup.map target.subtype) equal
  rw [Subgroup.map_map] at mapped_eq
  rw [Subgroup.map_map]
  have hom_eq : target.subtype.comp equivalence.toMonoidHom =
      parent.subtype.comp (target.subgroupOf parent).subtype := by
    ext element
    rfl
  rwa [hom_eq] at mapped_eq

theorem parent_corefree_hall_product_normalized_complement_trivial
    (prime : ℕ) (prime_prime : prime.Prime) (parent complement factor target : Subgroup GroupType)
    (complement_le : complement ≤ parent) (factor_le : factor ≤ parent) (target_le : target ≤ parent)
    (complement_coprime : Nat.Coprime prime (Nat.card complement))
    (factor_pgroup : IsPGroup prime factor) (whole : subgroupProduct complement factor = (parent : Set GroupType))
    (corefree : (complement.subgroupOf parent).normalCore = ⊥)
    (target_coprime : Nat.Coprime prime (Nat.card target))
    (normalized : factor ≤ Subgroup.normalizer (target : Set GroupType)) : target = ⊥ := by
  have internal_normalized : factor.subgroupOf parent ≤
      Subgroup.normalizer (target.subgroupOf parent : Set parent) := by
    apply Subgroup.le_normalizer_iff.mpr
    intro factorElement factor_member element member
    exact Subgroup.le_normalizer_iff.mp normalized factorElement.val factor_member element.val member
  have internal_coprime : Nat.Coprime prime (Nat.card (complement.subgroupOf parent)) := by
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe complement_le).toEquiv]
  have internal_target_coprime : Nat.Coprime prime (Nat.card (target.subgroupOf parent)) := by
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe target_le).toEquiv]
  have internal_pgroup := factor_pgroup.of_equiv (Subgroup.subgroupOfEquivOfLe factor_le).symm
  have trivial := corefree_hall_product_normalized_complement_trivial prime prime_prime
    (complement.subgroupOf parent) (factor.subgroupOf parent) (target.subgroupOf parent) internal_coprime
    internal_pgroup (parent_subgroup_product_whole parent complement factor complement_le factor_le whole)
    corefree internal_target_coprime internal_normalized
  have mapped_eq := congrArg (Subgroup.map parent.subtype) trivial
  rwa [Subgroup.map_subgroupOf_eq_of_le target_le, Subgroup.map_bot] at mapped_eq

theorem parent_corefree_hall_product_fitting_le_factor
    (prime : ℕ) (prime_prime : prime.Prime) (parent complement factor target : Subgroup GroupType)
    (complement_le : complement ≤ parent) (factor_le : factor ≤ parent) (target_le : target ≤ parent)
    (complement_coprime : Nat.Coprime prime (Nat.card complement))
    (factor_pgroup : IsPGroup prime factor) (whole : subgroupProduct complement factor = (parent : Set GroupType))
    (corefree : (complement.subgroupOf parent).normalCore = ⊥) (factor_target : factor ≤ target) :
    (fittingSubgroup (GroupType := target)).map target.subtype ≤ factor := by
  have internal_coprime : Nat.Coprime prime (Nat.card (complement.subgroupOf parent)) := by
    rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe complement_le).toEquiv]
  have internal_pgroup := factor_pgroup.of_equiv (Subgroup.subgroupOfEquivOfLe factor_le).symm
  have internal_le : factor.subgroupOf parent ≤ target.subgroupOf parent :=
    Subgroup.comap_mono factor_target
  have contained := corefree_hall_product_fitting_le_factor prime prime_prime (complement.subgroupOf parent)
    (factor.subgroupOf parent) (target.subgroupOf parent) internal_coprime internal_pgroup
    (parent_subgroup_product_whole parent complement factor complement_le factor_le whole) corefree internal_le
  have mapped_le := Subgroup.map_mono (f := parent.subtype) contained
  rwa [fitting_subgroup_subgroupOf_map parent target target_le, Subgroup.map_subgroupOf_eq_of_le factor_le] at mapped_le

theorem parent_corefree_abelian_hall_product_fitting_eq_factor
    (prime : ℕ) (prime_prime : prime.Prime) (parent complement factor target : Subgroup GroupType)
    (complement_le : complement ≤ parent) (factor_le : factor ≤ parent) (target_le : target ≤ parent)
    (complement_coprime : Nat.Coprime prime (Nat.card complement))
    (factor_pgroup : IsPGroup prime factor) (whole : subgroupProduct complement factor = (parent : Set GroupType))
    (corefree : (complement.subgroupOf parent).normalCore = ⊥) (factor_target : factor ≤ target)
    (abelian : IsMulCommutative factor) (solvable : Group.IsSolvable target) :
    (fittingSubgroup (GroupType := target)).map target.subtype = factor ∧
      (factor.subgroupOf target).Normal := by
  let := solvable
  let := abelian
  have fitting_le := parent_corefree_hall_product_fitting_le_factor prime prime_prime parent complement factor target
    complement_le factor_le target_le complement_coprime factor_pgroup whole corefree factor_target
  have factor_le_fitting : factor ≤ (fittingSubgroup (GroupType := target)).map target.subtype := by
    intro element member
    have centralizes : (⟨element, factor_target member⟩ : target) ∈
        Subgroup.centralizer (fittingSubgroup (GroupType := target) : Set target) := by
      apply Subgroup.mem_centralizer_iff.mpr
      intro other other_member
      apply Subtype.ext
      exact Subgroup.mem_centralizer_iff.mp (Subgroup.le_centralizer factor member) other.val
        (fitting_le (Subgroup.mem_map_of_mem target.subtype other_member))
    exact Subgroup.mem_map_of_mem target.subtype (solvable_fitting_centralizer_le centralizes)
  have equal := le_antisymm fitting_le factor_le_fitting
  refine ⟨equal, ?_⟩
  have internal_eq : factor.subgroupOf target = fittingSubgroup := by
    apply Subgroup.map_subtype_inj.mp
    rw [Subgroup.map_subgroupOf_eq_of_le factor_target]
    exact equal.symm
  rw [internal_eq]
  exact fitting_subgroup_normal

end CFSG.SignalizerFunctor.Helpers
