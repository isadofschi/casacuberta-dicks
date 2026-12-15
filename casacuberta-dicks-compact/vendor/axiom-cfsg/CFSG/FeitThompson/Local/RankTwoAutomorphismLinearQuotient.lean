/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/RankTwoAutomorphismLinearQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.ExponentPrimeFrattiniDimensionTwo
import CFSG.FeitThompson.Local.FixedOrderElementaryAbelianCover
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.OddCriticalExponentSubgroup
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open Matrix _root_.Subgroup

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

variable {p n : ℕ} {P : Type*} [Group P]

def autRestrict (A : Subgroup (MulAut P)) (H : Subgroup P) [H.Characteristic] :
    ↥A →* MulAut ↥H := (MulAut.characteristic H).comp A.subtype

@[simp]
theorem coe_autRestrict_apply_apply (A : Subgroup (MulAut P)) (H : Subgroup P) [H.Characteristic]
    (a : ↥A) (x : ↥H) : (autRestrict A H a x : P) = (a : MulAut P) (x : P) :=
  MulAut.characteristic_apply_apply_coe H _ x

def autFrattiniQuotientRep (A : Subgroup (MulAut P)) (H : Subgroup P) [H.Characteristic] :
    ↥A →* MulAut (↥H ⧸ frattini ↥H) :=
  (frattiniQuotientAut ↥H).comp (autRestrict A H)

@[simp]
theorem autFrattiniQuotientRep_apply_mk (A : Subgroup (MulAut P)) (H : Subgroup P)
    [H.Characteristic] (a : ↥A) (x : ↥H) :
    autFrattiniQuotientRep A H a (QuotientGroup.mk x)
      = (QuotientGroup.mk (autRestrict A H a x) : ↥H ⧸ frattini ↥H) :=
  frattiniQuotientAut_apply_mk _ x

theorem ker_autFrattiniQuotientRep (A : Subgroup (MulAut P)) (H : Subgroup P) [H.Characteristic] :
    (autFrattiniQuotientRep A H).ker = (autKerFrattini ↥H).comap (autRestrict A H) := by
  rw [autFrattiniQuotientRep, autKerFrattini_eq_ker, MonoidHom.comap_ker]

theorem mem_ker_autFrattiniQuotientRep {A : Subgroup (MulAut P)} {H : Subgroup P}
    [H.Characteristic] {a : ↥A} :
    a ∈ (autFrattiniQuotientRep A H).ker ↔ ∀ x : ↥H,
      (QuotientGroup.mk (autRestrict A H a x) : ↥H ⧸ frattini ↥H) = QuotientGroup.mk x := by
  rw [ker_autFrattiniQuotientRep, Subgroup.mem_comap, mem_autKerFrattini]

theorem isPGroup_ker_autRestrict {A : Subgroup (MulAut P)} {H : Subgroup P} [H.Characteristic]
    (hfix : IsPGroup p (fixingSubgroup (MulAut P) (H : Set P))) :
    IsPGroup p (autRestrict A H).ker := by
  have hmem : ∀ a : ↥(autRestrict A H).ker,
      (A.subtype.comp (autRestrict A H).ker.subtype) a ∈
        fixingSubgroup (MulAut P) (H : Set P) := by
    intro a
    rw [mem_fixingSubgroup_iff]
    intro x hx
    have h2 : (autRestrict A H (a : ↥A)) ⟨x, hx⟩ = ⟨x, hx⟩ := by
      rw [MonoidHom.mem_ker.1 a.2]; rfl
    exact congrArg Subtype.val h2
  refine IsPGroup.of_injective hfix (MonoidHom.codRestrict _ _ hmem) fun a b hab => ?_
  simp only [Subtype.ext_iff, MonoidHom.codRestrict_apply, MonoidHom.comp_apply,
    Subgroup.coe_subtype] at hab ⊢
  exact hab

theorem isPGroup_ker_autFrattiniQuotientRep {A : Subgroup (MulAut P)} {H : Subgroup P}
    [H.Characteristic] (hp : p.Prime) (hH : Nat.card ↥H = p ^ n)
    (hfix : IsPGroup p (fixingSubgroup (MulAut P) (H : Set P))) :
    IsPGroup p (autFrattiniQuotientRep A H).ker := by
  rw [ker_autFrattiniQuotientRep]
  exact (isPGroup_autKerFrattini hp hH).comap_of_ker_isPGroup _ (isPGroup_ker_autRestrict hfix)

theorem exists_normal_isPGroup_injective_quotient_toGL_of_elementaryAbelianPRank_le_two
    [Finite P] [Nontrivial P] (hp : p.Prime) (hodd : Odd p) (hP : IsPGroup p P)
    (hrank : elementaryAbelianPRank p P ≤ 2) (A : Subgroup (MulAut P)) :
    ∃ (B : Subgroup ↥A) (_ : B.Normal) (d : ℕ), IsPGroup p ↥B ∧ (d = 1 ∨ d = 2) ∧
      ∃ f : (↥A ⧸ B) →* GL (Fin d) (ZMod p), Function.Injective f := by
  have := Fact.mk hp
  obtain ⟨H, hH⟩ := exists_isOddCriticalExponentSubgroup hp hodd hP
  have hchar := hH.characteristic
  have hnt : Nontrivial ↥H := hH.nontrivial
  obtain ⟨m, hm⟩ := IsPGroup.iff_card.1 (hP.to_subgroup H)
  have hrankH : elementaryAbelianPRank p ↥H ≤ 2 :=
    le_trans (elementaryAbelianPRank_subgroup_le hp.one_lt H) hrank
  obtain ⟨d, hd1, hd2, -, ⟨e⟩⟩ :=
    exists_mulEquiv_quotient_frattini_of_elementaryAbelianPRank_le_two (P := ↥H) hp hrankH
      (fun x => Subtype.ext (by simpa using hH.pow_eq_one x x.2))
  refine ⟨(autFrattiniQuotientRep A H).ker, inferInstance, d,
    isPGroup_ker_autFrattiniQuotientRep hp hm hH.isPGroup_fixingSubgroup, by omega, ?_⟩
  exact ⟨(mulAutMulEquivGL _ (e.trans (MulEquiv.piMultiplicative _).symm)).toMonoidHom.comp
      (QuotientGroup.kerLift _),
    (mulAutMulEquivGL _ _).injective.comp (QuotientGroup.kerLift_injective _)⟩

theorem exists_normal_card_eq_pow_injective_quotient_toGL_of_elementaryAbelianPRank_le_two
    [Nontrivial P] (hp : p.Prime) (hodd : Odd p) (hcard : Nat.card P = p ^ n)
    (hrank : elementaryAbelianPRank p P ≤ 2) (A : Subgroup (MulAut P)) :
    ∃ (B : Subgroup ↥A) (_ : B.Normal) (d k : ℕ), Nat.card ↥B = p ^ k ∧ (d = 1 ∨ d = 2) ∧
      ∃ f : (↥A ⧸ B) →* GL (Fin d) (ZMod p), Function.Injective f := by
  have := Fact.mk hp
  have : Finite P := Nat.finite_of_card_ne_zero (by rw [hcard]; exact pow_ne_zero _ hp.pos.ne')
  obtain ⟨B, hBnormal, d, hBp, hd, f, hf⟩ :=
    exists_normal_isPGroup_injective_quotient_toGL_of_elementaryAbelianPRank_le_two hp hodd
      (IsPGroup.of_card hcard) hrank A
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.1 hBp
  exact ⟨B, hBnormal, d, k, hk, hd, f, hf⟩

end

end CFSG.FeitThompson
