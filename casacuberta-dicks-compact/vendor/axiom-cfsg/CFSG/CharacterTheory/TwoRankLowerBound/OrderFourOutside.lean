/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/OrderFourOutside.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CentralQuotientPair
public import CFSG.CharacterTheory.TwoRankLowerBound.CommutingInvolutions
public import CFSG.CharacterTheory.TwoRankLowerBound.CyclicTwoSubgroups
public import CFSG.CharacterTheory.TwoRankLowerBound.RankOne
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

theorem involution_mem_center_of_rank_one_two_group (G : Type*) [Group G] [Finite G]
    (htwogroup : IsPGroup 2 G) (hrank : twoRank G ≤ 1) (involution : G)
    (horder : orderOf involution = 2) : involution ∈ Subgroup.center G := by
  have hne : involution ≠ 1 := (orderOf_eq_prime_iff.mp horder).2
  have : Nontrivial G := nontrivial_of_ne involution 1 hne
  obtain ⟨central, hcentralorder, hcentral⟩ := exists_central_involution_of_two_group G htwogroup
  have hequal := commuting_involutions_eq_of_twoRank_le_one G hrank involution central
    horder hcentralorder (Subgroup.mem_center_iff.mp hcentral involution)
  rw [hequal]
  exact hcentral

theorem exists_order_four_power_of_noncentral_element (G : Type*) [Group G] [Finite G]
    (htwogroup : IsPGroup 2 G) (hrank : twoRank G ≤ 1)
    (hcentertwo : Nat.card (Subgroup.center G) = 2) (element : G)
    (hnoncentral : element ∉ Subgroup.center G) :
    ∃ exponent : ℕ, orderOf (element ^ exponent) = 4 := by
  have hordergt := center_card_lt_orderOf_of_rank_one_two_group G htwogroup hrank element
    hnoncentral
  rw [hcentertwo] at hordergt
  obtain ⟨power, hpower⟩ := htwogroup.exists_orderOf_eq_pow element
  have hpowerge : 2 ≤ power := by
    by_contra hnot
    have hle : power ≤ 1 := by omega
    interval_cases power <;> norm_num [hpower] at hordergt
  refine ⟨orderOf element / 4, orderOf_pow_orderOf_div (ne_of_gt (orderOf_pos element)) ?_⟩
  rw [hpower]
  simpa using Nat.pow_dvd_pow 2 hpowerge

theorem exists_order_four_outside_centralizer_of_cyclic_four_subgroup (G : Type*)
    [Group G] [Finite G] (htwogroup : IsPGroup 2 G) (hrank : twoRank G ≤ 1)
    (normal : Subgroup G) [IsCyclic normal] (hfour : Nat.card normal = 4)
    (hcentertwo : Nat.card (Subgroup.center G) = 2) :
    ∃ element : G, orderOf element = 4 ∧
      element ∉ Subgroup.centralizer (normal : Set G) := by
  classical
  by_contra hnot
  push Not at hnot
  obtain ⟨subgroupGenerator, hsubgroupGenerator⟩ :=
    isCyclic_iff_exists_orderOf_eq_natCard.mp (inferInstance : IsCyclic normal)
  let generator : G := subgroupGenerator
  have hgenerator : Subgroup.zpowers generator = normal := by
    apply Subgroup.eq_of_le_of_card_ge (Subgroup.zpowers_le_of_mem subgroupGenerator.property)
    rw [Nat.card_zpowers, Subgroup.orderOf_coe subgroupGenerator, hsubgroupGenerator]
  have hgeneratororder : orderOf generator = 4 := by
    rw [← Nat.card_zpowers generator, hgenerator, hfour]
  have hnormalcenter : normal ≤ Subgroup.center G := by
    intro member hmember
    apply Subgroup.mem_center_iff.mpr
    intro element
    by_cases hcentral : element ∈ Subgroup.center G
    · exact (Subgroup.mem_center_iff.mp hcentral member).symm
    · obtain ⟨exponent, hpowerorder⟩ := exists_order_four_power_of_noncentral_element G
        htwogroup hrank hcentertwo element hcentral
      have hpowercentralizer := hnot (element ^ exponent) hpowerorder
      have hgeneratornormal : generator ∈ normal := by
        rw [← hgenerator]
        exact Subgroup.mem_zpowers generator
      have hcommute : Commute generator (element ^ exponent) :=
        Subgroup.mem_centralizer_iff.mp hpowercentralizer generator hgeneratornormal
      have hpowers := commuting_elements_same_order_eq_zpowers_of_rank_one_two_group
        G htwogroup hrank generator (element ^ exponent) hcommute
        (hgeneratororder.trans hpowerorder.symm)
      have hmemberpower : member ∈ Subgroup.zpowers (element ^ exponent) := by
        rw [← hpowers, hgenerator]
        exact hmember
      obtain ⟨integerPower, rfl⟩ := Subgroup.mem_zpowers_iff.mp hmemberpower
      exact ((Commute.refl element).pow_right exponent).zpow_right integerPower
  have hcardle := Subgroup.card_le_of_le hnormalcenter
  rw [hfour, hcentertwo] at hcardle
  omega

end CFSG.TwoRankLowerBound.Helpers
