/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/QuaternionRelations.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CommutingInvolutions
public import CFSG.CharacterTheory.TwoRankLowerBound.OrderFourOutside
public import CFSG.Open.LocalVocabulary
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

open CFSG.Open

namespace CFSG.TwoRankLowerBound.Helpers

theorem square_mem_center_of_outside_cyclic_index_two (G : Type*) [Group G]
    (cyclic : Subgroup G) [IsCyclic cyclic] (hindex : cyclic.index = 2)
    (element : G) (houtside : element ∉ cyclic) : element ^ 2 ∈ Subgroup.center G := by
  have hsquare : element ^ 2 ∈ cyclic := cyclic.sq_mem_of_index_two hindex element
  have hcommute : ∀ member : G, member ∈ cyclic → Commute member (element ^ 2) := by
    intro member hmember
    have hcentralizer := Subgroup.le_centralizer cyclic
    exact Subgroup.mem_centralizer_iff.mp (hcentralizer hsquare) member hmember
  apply Subgroup.mem_center_iff.mpr
  intro other
  by_cases hother : other ∈ cyclic
  · exact hcommute other hother
  · have hinverseoutside : element⁻¹ ∉ cyclic := by
      intro hinverse
      exact houtside ((cyclic.inv_mem_iff).mp hinverse)
    have hdifference : other * element⁻¹ ∈ cyclic :=
      (Subgroup.mul_mem_iff_of_index_two hindex).mpr ⟨fun h => False.elim (hother h),
        fun h => False.elim (hinverseoutside h)⟩
    have hproductcommute := (hcommute (other * element⁻¹) hdifference).mul_left
      ((Commute.refl element).pow_right 2)
    simpa only [mul_assoc, inv_mul_cancel, mul_one] using hproductcommute.eq

theorem outside_cyclic_index_two_squares_equal (G : Type*) [Group G] [Finite G]
    (htwogroup : IsPGroup 2 G) (hrank : twoRank G ≤ 1)
    (cyclic : Subgroup G) [IsCyclic cyclic] (hindex : cyclic.index = 2)
    (hcenterle : Subgroup.center G ≤ cyclic) (hcentertwo : Nat.card (Subgroup.center G) = 2)
    (left right : G) (hleft : left ∉ cyclic) (hright : right ∉ cyclic) :
    left ^ 2 = right ^ 2 := by
  have hcentral : ∀ element : G, element ∉ cyclic → element ^ 2 ∈ Subgroup.center G :=
    fun element houtside => square_mem_center_of_outside_cyclic_index_two G cyclic hindex
      element houtside
  have hsquarene : ∀ element : G, element ∉ cyclic → element ^ 2 ≠ 1 := by
    intro element houtside hsquare
    have hne : element ≠ 1 := by
      intro hequal
      exact houtside (hequal ▸ cyclic.one_mem)
    exact houtside (hcenterle (involution_mem_center_of_rank_one_two_group G htwogroup hrank
      element (orderOf_eq_prime hsquare hne)))
  have hsquareorder : ∀ element : G, element ∉ cyclic → orderOf (element ^ 2) = 2 := by
    intro element houtside
    have hdivides := (Subgroup.center G).orderOf_dvd_natCard (hcentral element houtside)
    rw [hcentertwo] at hdivides
    obtain hone | htwo := (Nat.dvd_prime Nat.prime_two).mp hdivides
    · exact False.elim (hsquarene element houtside (orderOf_eq_one_iff.mp hone))
    · exact htwo
  exact commuting_involutions_eq_of_twoRank_le_one G hrank (left ^ 2) (right ^ 2)
    (hsquareorder left hleft) (hsquareorder right hright)
    (Subgroup.mem_center_iff.mp (hcentral right hright) (left ^ 2))

theorem outside_cyclic_index_two_conjugates_by_inversion (G : Type*)
    [Group G] [Finite G] (htwogroup : IsPGroup 2 G) (hrank : twoRank G ≤ 1)
    (cyclic : Subgroup G) [IsCyclic cyclic] (hindex : cyclic.index = 2)
    (hcenterle : Subgroup.center G ≤ cyclic) (hcentertwo : Nat.card (Subgroup.center G) = 2)
    (outside : G) (houtside : outside ∉ cyclic) (member : G) (hmember : member ∈ cyclic) :
    outside * member * outside⁻¹ = member⁻¹ := by
  have hproductoutside : member * outside ∉ cyclic := by
    intro hproduct
    exact houtside (((Subgroup.mul_mem_iff_of_index_two hindex).mp hproduct).mp hmember)
  have hsquare := outside_cyclic_index_two_squares_equal G htwogroup hrank cyclic hindex
    hcenterle hcentertwo (member * outside) outside hproductoutside houtside
  have hconjugate := congrArg (fun element : G => member⁻¹ * element * outside⁻¹ * outside⁻¹)
    hsquare
  simpa only [pow_two, mul_assoc, inv_mul_cancel, mul_inv_cancel, mul_one, one_mul,
    inv_mul_cancel_left] using
    hconjugate

end CFSG.TwoRankLowerBound.Helpers
