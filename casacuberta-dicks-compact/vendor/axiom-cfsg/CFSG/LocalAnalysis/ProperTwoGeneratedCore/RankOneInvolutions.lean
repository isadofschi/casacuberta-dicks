/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/RankOneInvolutions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.CharacterTheory.TwoRankLowerBound.CommutingInvolutions
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.CoprimeQuotientRank
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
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

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore

open CFSG.Open CFSG.TwoRankLowerBound.Helpers
open CFSG.RankThreeCoreUniqueness.Helpers

universe u

theorem rank_one_twoGroup_involutions_eq
    (T : Type u) [Group T] [Finite T] (hT : IsPGroup 2 T)
    (hrank : twoRank T ≤ 1) (a b : T) (ha : orderOf a = 2) (hb : orderOf b = 2) :
    a = b := by
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have haone : a ≠ 1 := (orderOf_eq_prime_iff.mp ha).2
  let : Nontrivial T := ⟨⟨a, 1, haone⟩⟩
  let : Nontrivial (Subgroup.center T) := hT.center_nontrivial
  have hZ : IsPGroup 2 (Subgroup.center T) := hT.to_subgroup _
  have hZcard : 2 ∣ Nat.card (Subgroup.center T) :=
    hZ.card_eq_or_dvd.resolve_left (by have := Finite.one_lt_card (α := Subgroup.center T); omega)
  obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card' 2 hZcard
  have hzorder : orderOf (z : T) = 2 := (Subgroup.orderOf_coe z).trans hz
  have haz : a = z := commuting_involutions_eq_of_twoRank_le_one T hrank
    a z ha hzorder (Subgroup.mem_center_iff.mp z.property a)
  have hbz : b = z := commuting_involutions_eq_of_twoRank_le_one T hrank
    b z hb hzorder (Subgroup.mem_center_iff.mp z.property b)
  exact haz.trans hbz.symm

variable {G : Type u} [Group G] [Finite G]

theorem rank_one_twoGroup_normalizer_fixes_involution
    (Q : Subgroup G) (hQ : IsPGroup 2 Q) (hrank : pRank 2 Q ≤ 1)
    (t : G) (htQ : t ∈ Q) (ht : orderOf t = 2)
    (h : G) (hh : h ∈ Subgroup.normalizer (Q : Set G)) : h⁻¹ * t * h = t := by
  have himage : h⁻¹ * t * h ∈ Q := by
    simpa only [inv_inv] using
      (Subgroup.mem_normalizer_iff.mp ((Subgroup.normalizer (Q : Set G)).inv_mem hh) t).mp htQ
  have himageorder : orderOf (h⁻¹ * t * h) = 2 := by
    simpa only [MulAut.conj_apply, inv_inv, ht] using (MulAut.conj h⁻¹).orderOf_eq t
  have hrankQ : twoRank Q ≤ 1 := by
    rw [twoRank, ← pRank_subgroup_eq_internal_top 2 (by decide)]
    exact hrank
  exact congrArg Subtype.val
    (rank_one_twoGroup_involutions_eq Q hQ hrankQ
      ⟨h⁻¹ * t * h, himage⟩ ⟨t, htQ⟩
      ((Subgroup.orderOf_coe _).symm.trans himageorder)
      ((Subgroup.orderOf_coe _).symm.trans ht))

end CFSG.ProperTwoGeneratedCore
