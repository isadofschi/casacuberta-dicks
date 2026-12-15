/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/RankThreeEvenClassification/RankTransport.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.GroupTheory.ElementaryAbelianTransport
public import CFSG.LocalAnalysis.RankThreeEvenClassification.Helpers
public import CFSG.Open.LocalVocabulary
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

namespace CFSG.RankThreeEvenClassification.Helpers

universe u v

theorem isElemAbelian_map {G : Type u} {otherGroup : Type v}
    [Group G] [Group otherGroup] (prime : ℕ) (homomorphism : G →* otherGroup)
    (elementary : Subgroup G) (hab : IsElemAbelian prime elementary) :
    IsElemAbelian prime (elementary.map homomorphism) := CFSG.Open.IsElemAbelian.map hab _

theorem pRank_le_map_of_injective {G : Type u} {otherGroup : Type v}
    [Group G] [Group otherGroup] [Finite G] [Finite otherGroup]
    (prime : ℕ) (hprime : prime.Prime) (homomorphism : G →* otherGroup)
    (hinjective : Function.Injective homomorphism) (subgroup : Subgroup G) :
    pRank prime subgroup ≤ pRank prime (subgroup.map homomorphism) := by
  obtain ⟨elementary, hle, hab, hcard⟩ := pRank_attained prime hprime subgroup
  apply le_csSup (pRank_bddAbove prime hprime (subgroup.map homomorphism))
  refine ⟨elementary.map homomorphism, Subgroup.map_mono hle,
    isElemAbelian_map prime homomorphism elementary hab, ?_⟩
  exact (Subgroup.card_map_of_injective hinjective).trans hcard

theorem pRank_map_equiv {G : Type u} {otherGroup : Type v}
    [Group G] [Group otherGroup] [Finite G] [Finite otherGroup]
    (prime : ℕ) (hprime : prime.Prime) (equivalence : G ≃* otherGroup)
    (subgroup : Subgroup G) :
    pRank prime (subgroup.map equivalence.toMonoidHom) = pRank prime subgroup := by
  apply le_antisymm
  · have hle := pRank_le_map_of_injective prime hprime equivalence.symm.toMonoidHom
      equivalence.symm.injective (subgroup.map equivalence.toMonoidHom)
    have hcomposition : equivalence.symm.toMonoidHom.comp equivalence.toMonoidHom =
        MonoidHom.id G := by
      ext element
      exact equivalence.symm_apply_apply element
    simpa only [Subgroup.map_map, hcomposition, Subgroup.map_id] using hle
  · exact pRank_le_map_of_injective prime hprime equivalence.toMonoidHom
      equivalence.injective subgroup

theorem pRank_subgroupOf {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (smaller larger : Subgroup G)
    (hle : smaller ≤ larger) : pRank prime (smaller.subgroupOf larger) = pRank prime smaller := by
  apply le_antisymm
  · have hmap := pRank_le_map_of_injective prime hprime larger.subtype
      larger.subtype_injective (smaller.subgroupOf larger)
    simpa only [Subgroup.map_subgroupOf_eq_of_le hle] using hmap
  · obtain ⟨elementary, helementary, hab, hcard⟩ := pRank_attained prime hprime smaller
    have hrestriction := helementary.trans hle
    apply le_csSup (pRank_bddAbove prime hprime (smaller.subgroupOf larger))
    refine ⟨elementary.subgroupOf larger, ?_, ?_, ?_⟩
    · intro element hmem
      exact helementary hmem
    · constructor
      · refine ⟨⟨?_⟩⟩
        intro first second
        apply Subtype.ext
        apply Subtype.ext
        change ((first : larger) : G) * ((second : larger) : G) =
          ((second : larger) : G) * ((first : larger) : G)
        exact congrArg (fun element : elementary => (element : G))
          (isMulCommutative_iff.mp hab.1 (⟨(first : larger), first.property⟩ : elementary)
            (⟨(second : larger), second.property⟩ : elementary))
      · intro element hmem
        apply Subtype.ext
        exact hab.2 element hmem
    · exact (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hrestriction).toEquiv).trans hcard

theorem pRank_top_subgroup {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (subgroup : Subgroup G) :
    pRank prime (⊤ : Subgroup subgroup) = pRank prime subgroup := by
  have hrestriction := pRank_subgroupOf prime hprime subgroup subgroup le_rfl
  simpa only [Subgroup.subgroupOf_self] using hrestriction

theorem pRank_eq_of_subgroup_equiv {G : Type u} {otherGroup : Type v}
    [Group G] [Group otherGroup] [Finite G] [Finite otherGroup]
    (prime : ℕ) (hprime : prime.Prime) (subgroup : Subgroup G)
    (otherSubgroup : Subgroup otherGroup) (equivalence : subgroup ≃* otherSubgroup) :
    pRank prime subgroup = pRank prime otherSubgroup := by
  have hmap := pRank_map_equiv prime hprime equivalence (⊤ : Subgroup subgroup)
  simpa only [Subgroup.map_top_of_surjective equivalence.toMonoidHom equivalence.surjective,
    pRank_top_subgroup prime hprime] using hmap.symm

theorem pRank_eq_sylow {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (sylow : Sylow prime G) :
    pRank prime (sylow : Subgroup G) = pRank prime (⊤ : Subgroup G) := by
  have : Fact prime.Prime := ⟨hprime⟩
  apply le_antisymm (pRank_mono prime hprime le_top)
  obtain ⟨elementary, _, hab, hcard⟩ := pRank_attained prime hprime (⊤ : Subgroup G)
  obtain ⟨otherSylow, hle⟩ := (IsPGroup.of_card hcard).exists_le_sylow
  have hrank : pRank prime (⊤ : Subgroup G) ≤ pRank prime (otherSylow : Subgroup G) := by
    apply le_csSup (pRank_bddAbove prime hprime (otherSylow : Subgroup G))
    exact ⟨elementary, hle, hab, hcard⟩
  exact hrank.trans (le_of_eq (pRank_eq_of_subgroup_equiv prime hprime
    (otherSylow : Subgroup G) (sylow : Subgroup G) (otherSylow.equiv sylow)))

theorem pRank_le_sylow {G : Type u} [Group G] [Finite G]
    (prime : ℕ) (hprime : prime.Prime) (sylow : Sylow prime G)
    (subgroup : Subgroup G) : pRank prime subgroup ≤ pRank prime (sylow : Subgroup G) := by
  rw [pRank_eq_sylow prime hprime sylow]
  exact pRank_mono prime hprime le_top

end CFSG.RankThreeEvenClassification.Helpers
