/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ComponentClassification/TwoRankTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
import CFSG.GroupTheory.ElementaryAbelianTransport
public import CFSG.LocalAnalysis.ComponentClassification.Helpers
import CFSG.LocalAnalysis.SectionRank.PRank
import CFSG.LocalAnalysis.SectionRank.SubgroupRank
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.OrderForm
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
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

namespace CFSG.ComponentClassification.TwoRankTransport

theorem bounded {G : Type*} [Group G] [Finite G] (subgroup : Subgroup G) :
    BddAbove {rank | ∃ elementary : Subgroup G, elementary ≤ subgroup ∧
      IsElemAbelian 2 elementary ∧ Nat.card elementary = 2 ^ rank} := by
  refine ⟨Nat.card G, ?_⟩
  rintro rank ⟨elementary, _, _, hcard⟩
  have hle := elementary.card_le_card_group
  rw [hcard] at hle
  exact (Nat.lt_two_pow_self (n := rank)).le.trans hle

theorem witness {G : Type*} [Group G] [Finite G] (subgroup : Subgroup G) :
    ∃ elementary : Subgroup G, elementary ≤ subgroup ∧ IsElemAbelian 2 elementary ∧
      Nat.card elementary = 2 ^ pRank 2 subgroup :=
  CFSG.SectionRank.exists_pRank one_lt_two subgroup

theorem rank_le {G : Type*} [Group G] [Finite G] (subgroup elementary : Subgroup G)
    (hle : elementary ≤ subgroup) (helementary : IsElemAbelian 2 elementary)
    (rank : ℕ) (hcard : Nat.card elementary = 2 ^ rank) : rank ≤ pRank 2 subgroup :=
  CFSG.SectionRank.le_pRank (by norm_num) hle helementary hcard

theorem elementary_map {G H : Type*} [Group G] [Group H]
    (homomorphism : G →* H) (subgroup : Subgroup G) (helementary : IsElemAbelian 2 subgroup) :
    IsElemAbelian 2 (subgroup.map homomorphism) := CFSG.Open.IsElemAbelian.map helementary _

theorem injective {G H : Type*} [Group G] [Group H] [Finite G] [Finite H]
    (homomorphism : G →* H) (hinjective : Function.Injective homomorphism) : twoRank G ≤ twoRank H := by
  obtain ⟨elementary, helementary, hcard⟩ := Helpers.twoRank_witness G
  apply rank_le (⊤ : Subgroup H) (elementary.map homomorphism) le_top
    (elementary_map homomorphism elementary helementary)
  rw [Subgroup.card_map_of_injective hinjective]
  exact hcard

theorem mono {G : Type*} [Group G] [Finite G] {first second : Subgroup G}
    (hle : first ≤ second) : pRank 2 first ≤ pRank 2 second :=
  CFSG.SectionRank.pRank_mono one_lt_two hle

theorem subgroup {G : Type*} [Group G] [Finite G] (subgroup : Subgroup G) :
    twoRank subgroup = pRank 2 subgroup :=
  (CFSG.SectionRank.pRank_eq_pRank_top_subgroup subgroup).symm

theorem equiv_map {G H : Type*} [Group G] [Group H] [Finite G] [Finite H]
    (subgroup : Subgroup G) (equivalence : G ≃* H) :
    pRank 2 (subgroup.map equivalence.toMonoidHom) = pRank 2 subgroup := by
  rw [← TwoRankTransport.subgroup, ← TwoRankTransport.subgroup]
  let restricted := subgroup.equivMapOfInjective equivalence.toMonoidHom equivalence.injective
  exact le_antisymm (injective restricted.symm.toMonoidHom restricted.symm.injective)
    (injective restricted.toMonoidHom restricted.injective)

end CFSG.ComponentClassification.TwoRankTransport
