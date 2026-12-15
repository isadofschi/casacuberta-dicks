/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/GroupTheory/PGroup/RankTwoCommute.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.ElemAbelianClosure
public import CFSG.GroupTheory.PGroup.ElemAbelianSq
public import CFSG.LocalAnalysis.SectionRank.PRank
public import CFSG.Open.LocalVocabulary
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import Mathlib
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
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

namespace CFSG.GroupTheory

open Subgroup

variable {G : Type*} [Group G] [Finite G]

theorem two_le_pRank_of_commute {p : ℕ} [Fact p.Prime] {H : Subgroup G} {x y : G}
    (hx : x ∈ H) (hy : y ∈ H) (hxp : orderOf x = p) (hyp : orderOf y = p)
    (hxy : Commute x y) (hyx : y ∉ Subgroup.zpowers x) :
    2 ≤ CFSG.Open.pRank p H := by
  have hp := Fact.out (p := p.Prime)
  have hxcard : Nat.card (Subgroup.zpowers x) = p := by
    rw [Nat.card_zpowers, hxp]
  have hcomm : ∀ a ∈ Subgroup.zpowers x, a * y = y * a := by
    intro a ha
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha
    exact (hxy.zpow_left n).eq
  obtain ⟨hea, hcard⟩ :=
    CFSG.GroupTheory.isElemAbelian_sup_zpowers_of_commute hxcard hyp hyx hcomm
  have hle : Subgroup.zpowers x ⊔ Subgroup.zpowers y ≤ H :=
    sup_le (Subgroup.zpowers_le.mpr hx) (Subgroup.zpowers_le.mpr hy)
  exact CFSG.SectionRank.le_pRank hp.one_lt hle hea (by simpa using hcard)

theorem isElemAbelian_sup_zpowers_of_mem_isElemAbelian {p : ℕ} [Fact p.Prime]
    {H : Type*} [Group H] [Finite H] {A : Subgroup H}
    (hA : CFSG.Open.IsElemAbelian p A) {x y : H} (hx : x ∈ A) (hy : y ∈ A)
    (hxord : orderOf x = p) (hyord : orderOf y = p)
    (hxy : y ∉ Subgroup.zpowers x) :
    CFSG.Open.IsElemAbelian p (Subgroup.zpowers x ⊔ Subgroup.zpowers y) ∧
      Nat.card (Subgroup.zpowers x ⊔ Subgroup.zpowers y : Subgroup H) = p ^ 2 := by
  have : IsMulCommutative ↥A := hA.1
  have hcomm : ∀ a ∈ Subgroup.zpowers x, a * y = y * a := by
    intro a ha
    have haA : a ∈ A := Subgroup.zpowers_le.mpr hx ha
    exact congrArg Subtype.val (mul_comm' (⟨a, haA⟩ : A) ⟨y, hy⟩)
  have h := CFSG.GroupTheory.isElemAbelian_sup_zpowers_of_commute
    (r := p) (X := Subgroup.zpowers x) (by rw [Nat.card_zpowers, hxord]) hyord hxy hcomm
  refine ⟨h.1, ?_⟩
  exact h.2

end CFSG.GroupTheory

namespace CFSG.RankTwoShapes

universe u

@[expose] def TwoRankLeTwo (Q : Type u) [Group Q] : Prop :=
  ∀ E : Subgroup Q, IsMulCommutative E → (∀ e ∈ E, e ^ 2 = 1) → Nat.card E ≤ 4

variable {Q : Type u} [Group Q] [Finite Q]

theorem sq_eq_one_mem_of_central_four (hrank : TwoRankLeTwo Q)
    (V : Subgroup Q) (hVZ : V ≤ Subgroup.center Q) (hVexp : ∀ v ∈ V, v ^ 2 = 1)
    (hVcard : Nat.card V = 4) (t : Q) (ht : t ^ 2 = 1) : t ∈ V := by
  by_contra htV
  let E := Subgroup.closure ((V : Set Q) ∪ {t})
  have hpair : ((V : Set Q) ∪ {t}).Pairwise Commute := by
    intro a ha b hb _
    rcases ha with ha | ha <;> rcases hb with hb | hb
    · exact (Subgroup.mem_center_iff.mp (hVZ ha) b).symm
    · rw [Set.mem_singleton_iff] at hb; subst hb
      exact (Subgroup.mem_center_iff.mp (hVZ ha) b).symm
    · rw [Set.mem_singleton_iff] at ha; subst ha
      exact Subgroup.mem_center_iff.mp (hVZ hb) a
    · rw [Set.mem_singleton_iff] at ha hb; subst ha; subst hb; exact Commute.refl _
  have hEcomm : IsMulCommutative E := Subgroup.isMulCommutative_closure hpair
  have hEexp : ∀ w ∈ E, w ^ 2 = 1 := by
    intro w hw
    induction hw using Subgroup.closure_induction with
    | mem w hw =>
      rcases hw with hw | hw
      · exact hVexp w hw
      · rw [Set.mem_singleton_iff] at hw; rw [hw]; exact ht
    | one => exact one_pow 2
    | mul a b ha hb pa pb =>
      have hc : Commute a b :=
        congrArg (fun z : E => (z : Q)) (hEcomm.is_comm.comm ⟨a, ha⟩ ⟨b, hb⟩)
      rw [hc.mul_pow, pa, pb, one_mul]
    | inv a ha pa => rw [inv_pow, pa, inv_one]
  have hVE : V < E := by
    refine lt_of_le_of_ne (fun v hv => Subgroup.subset_closure (Or.inl hv)) ?_
    intro hVeq
    exact htV (hVeq ▸ Subgroup.subset_closure (Or.inr rfl))
  have hlt : Nat.card V < Nat.card E := Subgroup.card_lt_of_lt hVE
  have hle := hrank E hEcomm hEexp
  omega

end CFSG.RankTwoShapes
