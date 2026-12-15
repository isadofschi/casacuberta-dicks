/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/CharacterTheory/TwoRankLowerBound/RankOne.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CommutingInvolutions
public import CFSG.CharacterTheory.TwoRankLowerBound.RankTransport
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

theorem exists_central_involution_of_two_group (G : Type*) [Group G] [Finite G]
    [Nontrivial G] (htwogroup : IsPGroup 2 G) :
    ∃ involution : G, orderOf involution = 2 ∧ involution ∈ Subgroup.center G := by
  have := htwogroup.center_nontrivial
  have hcenter : IsPGroup 2 (Subgroup.center G) := htwogroup.to_subgroup _
  have hcardne : Nat.card (Subgroup.center G) ≠ 1 := by
    intro hone
    have hsubsingleton := (Nat.card_eq_one_iff_unique.mp hone).1
    obtain ⟨first, second, hne⟩ := exists_pair_ne (Subgroup.center G)
    exact hne (hsubsingleton.elim first second)
  obtain hcard | hdivides := hcenter.card_eq_or_dvd
  · exact False.elim (hcardne hcard)
  · obtain ⟨involution, horder⟩ := exists_prime_orderOf_dvd_card' 2 hdivides
    exact ⟨involution, (Subgroup.orderOf_coe involution).trans horder,
      involution.property⟩

theorem exists_unique_involution_of_rank_one_two_group (G : Type*) [Group G] [Finite G]
    [Nontrivial G] (htwogroup : IsPGroup 2 G) (hrank : twoRank G ≤ 1) :
    ∃ involution : G, orderOf involution = 2 ∧
      ∀ other : G, orderOf other = 2 → other = involution := by
  obtain ⟨involution, horder, hcentral⟩ := exists_central_involution_of_two_group G htwogroup
  refine ⟨involution, horder, ?_⟩
  intro other hother
  apply commuting_involutions_eq_of_twoRank_le_one G hrank other involution hother horder
  exact Subgroup.mem_center_iff.mp hcentral other

theorem exists_unique_involution_of_rank_one_sylow (G : Type*) [Group G] [Finite G]
    (heven : Even (Nat.card G)) (hrank : twoRank G ≤ 1) (sylow : Sylow 2 G) :
    ∃ involution : G, involution ∈ sylow ∧ orderOf involution = 2 ∧
      ∀ other : G, other ∈ sylow → orderOf other = 2 → other = involution := by
  have : Nontrivial (sylow : Subgroup G) :=
    (Subgroup.nontrivial_iff_ne_bot _).mpr
      (sylow.ne_bot_of_dvd_card (even_iff_two_dvd.mp heven))
  obtain ⟨involution, horder, hunique⟩ :=
    exists_unique_involution_of_rank_one_two_group (sylow : Subgroup G)
      sylow.isPGroup ((twoRank_subgroup_le _).trans hrank)
  refine ⟨involution, involution.property,
    (Subgroup.orderOf_coe involution).trans horder, ?_⟩
  intro other hmember hother
  have hequal := hunique ⟨other, hmember⟩
    ((Subgroup.orderOf_coe ⟨other, hmember⟩).symm.trans hother)
  exact congrArg Subtype.val hequal

end CFSG.TwoRankLowerBound.Helpers
