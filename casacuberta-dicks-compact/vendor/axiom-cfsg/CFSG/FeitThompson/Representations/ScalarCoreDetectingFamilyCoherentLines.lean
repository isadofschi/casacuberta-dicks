/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/ScalarCoreDetectingFamilyCoherentLines.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
public import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
public import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
public import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
public import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
public import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.CharP.CharAndCard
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
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.Positivity.Finset

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace ChiefLineDictionary

open _root_.Subgroup Module ChiefFactorLinearAction ChiefFactorFaithfulImage

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

universe u

variable {p : ℕ} {W : Type u} [AddCommGroup W] [Module (ZMod p) W]

def subgroupOrderIsoSubmodule (p : ℕ) {E : Type*} [Group E] {W : Type*} [AddCommGroup W]
    [Module (ZMod p) W] (e : E ≃* Multiplicative W) : Subgroup E ≃o Submodule (ZMod p) W :=
  (e.comapSubgroup.symm.trans Subgroup.toAddSubgroup').trans (AddSubgroup.toZModSubmodule p)

theorem mem_subgroupOrderIsoSubmodule {E : Type*} [Group E] (e : E ≃* Multiplicative W)
    (X : Subgroup E) (w : W) :
    w ∈ subgroupOrderIsoSubmodule p e X ↔ e.symm (Multiplicative.ofAdd w) ∈ X := by
  simp [subgroupOrderIsoSubmodule, MulEquiv.comapSubgroup]

theorem natCard_subgroupOrderIsoSubmodule {E : Type*} [Group E] (e : E ≃* Multiplicative W)
    (X : Subgroup E) : Nat.card (subgroupOrderIsoSubmodule p e X) = Nat.card X :=
  Nat.card_congr
    { toFun := fun w => ⟨e.symm (Multiplicative.ofAdd (w : W)),
        (mem_subgroupOrderIsoSubmodule e X _).1 w.2⟩
      invFun := fun x => ⟨Multiplicative.toAdd (e (x : E)), by
        rw [mem_subgroupOrderIsoSubmodule]; simp⟩
      left_inv := fun w => by ext; simp
      right_inv := fun x => by ext; simp }

theorem finrank_subgroupOrderIsoSubmodule {E : Type*} [Group E] (hp : p.Prime)
    (e : E ≃* Multiplicative W) {X : Subgroup E} (hX : Nat.card X = p) :
    finrank (ZMod p) (subgroupOrderIsoSubmodule p e X) = 1 := by
  have _hf : Fact p.Prime := ⟨hp⟩
  have hcard : Nat.card (subgroupOrderIsoSubmodule p e X) = p := by
    rw [natCard_subgroupOrderIsoSubmodule, hX]
  have _hfin : Finite (subgroupOrderIsoSubmodule p e X) :=
    Nat.finite_of_card_ne_zero (by rw [hcard]; exact hp.pos.ne')
  have _hft : Fintype (subgroupOrderIsoSubmodule p e X) := Fintype.ofFinite _
  have h := Module.card_eq_pow_finrank (K := ZMod p) (V := subgroupOrderIsoSubmodule p e X)
  rw [ZMod.card, ← Nat.card_eq_fintype_card, hcard] at h
  have h1 : p ^ 1 = p ^ finrank (ZMod p) (subgroupOrderIsoSubmodule p e X) := by
    rw [pow_one]; exact h
  exact ((Nat.pow_right_injective hp.two_le) h1).symm

theorem iSupIndep_subgroupOrderIsoSubmodule {E : Type*} [Group E] {ι : Type*}
    (e : E ≃* Multiplicative W) {X : ι → Subgroup E} (h : iSupIndep X) :
    iSupIndep fun i => subgroupOrderIsoSubmodule p e (X i) :=
  (iSupIndep_map_orderIso_iff (subgroupOrderIsoSubmodule p e)).mpr h

theorem iSup_subgroupOrderIsoSubmodule_eq_top {E : Type*} [Group E] {ι : Type*}
    (e : E ≃* Multiplicative W) {X : ι → Subgroup E} (h : ⨆ i, X i = ⊤) :
    ⨆ i, subgroupOrderIsoSubmodule p e (X i) = ⊤ := by
  have h2 : ⨆ i, subgroupOrderIsoSubmodule p e (X i)
      = subgroupOrderIsoSubmodule p e (⨆ i, X i) :=
    (map_iSup (subgroupOrderIsoSubmodule p e) X).symm
  rw [h2, h, TopHomClass.map_top]

section Equivariance

variable {L : Type u} [Group L] {H H0 : Subgroup L} [H.Normal] [H0.Normal]

theorem conjQuotientAut_eq_factorConjAut' (H H0 : Subgroup L) [H.Normal] [H0.Normal] :
    conjQuotientAut H H0 = factorConjAut H H0 := by
  ext g y
  induction y using QuotientGroup.induction_on with
  | _ h => rw [conjQuotientAut_apply_mk, factorConjAut_mk]

theorem map_subgroupOrderIsoSubmodule (e : (↥H ⧸ H0.subgroupOf H) ≃* Multiplicative W)
    (X : Subgroup (↥H ⧸ H0.subgroupOf H)) (g : L) :
    (subgroupOrderIsoSubmodule p e X).map (factorLinearAut p H H0 e g : W →ₗ[ZMod p] W)
      = subgroupOrderIsoSubmodule p e (Subgroup.map (factorConjAut H H0 g) X) := by
  have key : ∀ w : W, (factorLinearAut p H H0 e g : W →ₗ[ZMod p] W) w
      = Multiplicative.toAdd (e (factorConjAut H H0 g (e.symm (Multiplicative.ofAdd w)))) :=
    fun w => factorLinearAut_apply' p e g w
  ext w
  simp only [Submodule.mem_map, mem_subgroupOrderIsoSubmodule, Subgroup.mem_map]
  constructor
  · rintro ⟨v, hv, rfl⟩
    refine ⟨e.symm (Multiplicative.ofAdd v), hv, e.injective ?_⟩
    rw [MulEquiv.apply_symm_apply, key v]
    rfl
  · rintro ⟨x, hx, hxw⟩
    refine ⟨Multiplicative.toAdd (e x), by simpa using hx, ?_⟩
    rw [key]
    have h : e.symm (Multiplicative.ofAdd (Multiplicative.toAdd (e x))) = x := by simp
    rw [h]
    have hxw' : factorConjAut H H0 g x = e.symm (Multiplicative.ofAdd w) := hxw
    rw [hxw']
    simp

theorem map_subgroupOrderIsoSubmodule_of_map_eq
    (e : (↥H ⧸ H0.subgroupOf H) ≃* Multiplicative W)
    {X : Subgroup (↥H ⧸ H0.subgroupOf H)} {g : L}
    (hg : Subgroup.map (factorConjAut H H0 g) X = X) :
    (subgroupOrderIsoSubmodule p e X).map (factorLinearAut p H H0 e g : W →ₗ[ZMod p] W)
      = subgroupOrderIsoSubmodule p e X := by
  rw [map_subgroupOrderIsoSubmodule, hg]

end Equivariance

end ChiefLineDictionary

end CFSG.FeitThompson
