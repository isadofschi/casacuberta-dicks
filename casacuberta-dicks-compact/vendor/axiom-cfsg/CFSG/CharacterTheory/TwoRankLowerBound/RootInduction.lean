/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/RootInduction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.InvolutionRoots
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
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
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Defs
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
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.TypeStar
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators

namespace CFSG.TwoRankLowerBound.Helpers

@[expose] noncomputable def inducedFunction {G : Type*} [Group G] [Fintype G]
    (subgroup : Subgroup G) (function : subgroup → ℂ) (element : G) : ℂ := by
  classical
  exact (Nat.card subgroup : ℂ)⁻¹ * ∑ conjugator : G,
    if hmember : conjugator⁻¹ * element * conjugator ∈ subgroup then
      function ⟨conjugator⁻¹ * element * conjugator, hmember⟩ else 0

theorem induced_involution_root_supported_function_vanishes
    {G : Type*} [Group G] [Fintype G] (involution : G) (horder : orderOf involution = 2)
    (hunique : ∀ other : G, other ∈ Subgroup.centralizer ({involution} : Set G) →
      orderOf other = 2 → other = involution)
    (subgroup : Subgroup G) (function : subgroup → ℂ)
    (hsupport : ∀ element : subgroup,
      (element : G) ∉ cyclicRootSet involution → function element = 0)
    (left right : G) (hleft : orderOf left = 2) (hright : orderOf right = 2) :
    inducedFunction subgroup function (left * right) = 0 := by
  classical
  unfold inducedFunction
  rw [Finset.sum_eq_zero, mul_zero]
  intro conjugator _
  split_ifs with hmember
  · exact hsupport ⟨conjugator⁻¹ * (left * right) * conjugator, hmember⟩
      (involution_product_not_mem_conjugate_rootSet_of_unique_centralizer_involution
        involution left right conjugator horder hleft hright hunique)
  · rfl

theorem induced_root_supported_function_vanishes_on_involution_products
    {G : Type*} [Group G] [Fintype G] (involution : G) (horder : orderOf involution = 2)
    (hunique : ∀ other : G, other ∈ Subgroup.centralizer ({involution} : Set G) →
      orderOf other = 2 → other = involution)
    (function : Subgroup.centralizer ({involution} : Set G) → ℂ)
    (hsupport : ∀ element : Subgroup.centralizer ({involution} : Set G),
      (element : G) ∉ cyclicRootSet involution → function element = 0)
    (left right : G) (hleft : orderOf left = 2) (hright : orderOf right = 2) :
    inducedFunction (Subgroup.centralizer ({involution} : Set G)) function (left * right) = 0 := by
  classical
  unfold inducedFunction
  rw [Finset.sum_eq_zero, mul_zero]
  intro conjugator _
  split_ifs with hmember
  · exact hsupport ⟨conjugator⁻¹ * (left * right) * conjugator, hmember⟩
      (involution_product_not_mem_conjugate_rootSet_of_unique_centralizer_involution
        involution left right conjugator horder hleft hright hunique)
  · rfl

theorem root_supported_involution_pair_sum_eq_zero {G : Type*} [Group G] [Fintype G]
    (involution : G) (horder : orderOf involution = 2)
    (hunique : ∀ other : G, other ∈ Subgroup.centralizer ({involution} : Set G) →
      orderOf other = 2 → other = involution)
    (function : Subgroup.centralizer ({involution} : Set G) → ℂ)
    (hsupport : ∀ element : Subgroup.centralizer ({involution} : Set G),
      (element : G) ∉ cyclicRootSet involution → function element = 0)
    (involutions : Finset G) (hall : ∀ element ∈ involutions, orderOf element = 2) :
    ∑ left ∈ involutions, ∑ right ∈ involutions,
      inducedFunction (Subgroup.centralizer ({involution} : Set G)) function (left * right) = 0 := by
  apply Finset.sum_eq_zero
  intro left hleft
  apply Finset.sum_eq_zero
  intro right hright
  exact induced_root_supported_function_vanishes_on_involution_products involution horder
    hunique function hsupport left right (hall left hleft) (hall right hright)

end CFSG.TwoRankLowerBound.Helpers
