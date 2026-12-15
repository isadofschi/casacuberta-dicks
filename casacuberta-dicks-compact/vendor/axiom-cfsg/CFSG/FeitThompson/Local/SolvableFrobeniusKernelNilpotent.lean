/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SolvableFrobeniusKernelNilpotent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import Mathlib.GroupTheory.Nilpotent
import CFSG.FeitThompson.Local.SolvableKernelFixedFreePrimeNilpotent
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G]

theorem inf_centralizer_zpowers_eq_bot {H : Subgroup G} {e : G}
    (h : H ⊓ centralizer ({e} : Set G) = ⊥) :
    H ⊓ centralizer ((zpowers e : Subgroup G) : Set G) = ⊥ := by
  rwa [zpowers_eq_closure, centralizer_closure]

theorem isNilpotent_of_isSolvable_of_inf_centralizer_eq_bot [Finite G] {H E : Subgroup G}
    [H.Normal] [Group.IsSolvable ↥H] (hinf : H ⊓ E = ⊥) (hE : E ≠ ⊥)
    (hC : ∀ e ∈ E, e ≠ 1 → H ⊓ centralizer ({e} : Set G) = ⊥) : Group.IsNilpotent ↥H := by
  obtain ⟨p, hp, hpdvd⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥E)
    fun h => hE (Subgroup.eq_bot_of_card_eq E h)
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := ↥E) p hpdvd
  have hmem : (x : G) ∈ E := x.2
  have horder : orderOf (x : G) = p := by rw [Subgroup.orderOf_coe, hx]
  have hne : (x : G) ≠ 1 := by
    intro h
    rw [h, orderOf_one] at horder
    exact hp.one_lt.ne horder
  set R : Subgroup G := zpowers (x : G) with hR
  have hHR : H ⊓ R = ⊥ :=
    le_antisymm (hinf.le.trans' (inf_le_inf_left H (zpowers_le.2 hmem))) bot_le
  have hCR : H ⊓ centralizer (R : Set G) = ⊥ := inf_centralizer_zpowers_eq_bot (hC _ hmem hne)
  have hcardR : Nat.card (R.subgroupOf (H ⊔ R)) = p := by
    rw [Nat.card_eq_of_bijective _ (subgroupOfEquivOfLe (le_sup_right (a := H) (b := R))).bijective,
      hR, Nat.card_zpowers, horder]
  have hsol : Group.IsSolvable ↥(H.subgroupOf (H ⊔ R)) :=
    Group.isSolvable_of_isSolvable_injective
      (f := (subgroupOfEquivOfLe (le_sup_left (a := H) (b := R))).toMonoidHom)
      (by simpa using (subgroupOfEquivOfLe (le_sup_left (a := H) (b := R))).injective)
  have hnil := isNilpotent_of_isSolvable_of_natCard_eq_prime
    (H := H.subgroupOf (H ⊔ R)) (R := R.subgroupOf (H ⊔ R))
    coe_subgroupOf_mul_coe_subgroupOf_eq_univ
    (subgroupOf_inf_subgroupOf_eq_bot (H := H) (L := H) (R := R) hHR le_rfl) hp hcardR
    (subgroupOf_inf_centralizer_eq_bot (H := H) (L := H) (R := R) hCR le_rfl)
  exact Group.nilpotent_of_mulEquiv (_h := hnil) (subgroupOfEquivOfLe (le_sup_left (a := H)))

theorem isNilpotent_of_isSolvable_of_forall_inf_centralizer_eq_bot [Finite G] {H E : Subgroup G}
    [H.Normal] [Group.IsSolvable ↥H] (_hprod : (H : Set G) * (E : Set G) = Set.univ)
    (hinf : H ⊓ E = ⊥) (_hH : H ≠ ⊥) (hE : E ≠ ⊥)
    (hC : ∀ e ∈ E, e ≠ 1 → H ⊓ centralizer ({e} : Set G) = ⊥) : Group.IsNilpotent ↥H :=
  isNilpotent_of_isSolvable_of_inf_centralizer_eq_bot hinf hE hC

theorem exists_central_series_of_isSolvable_of_inf_centralizer_eq_bot [Finite G] {H E : Subgroup G}
    [H.Normal] [Group.IsSolvable ↥H] (hprod : (H : Set G) * (E : Set G) = Set.univ)
    (hinf : H ⊓ E = ⊥) (hH : H ≠ ⊥) (hE : E ≠ ⊥)
    (hC : ∀ e ∈ E, e ≠ 1 → H ⊓ centralizer ({e} : Set G) = ⊥) :
    ∃ (n : ℕ) (X : ℕ → Subgroup ↥H), X 0 = ⊥ ∧ X n = ⊤ ∧ Monotone X ∧ (∀ i, (X i).Normal) ∧
      ∀ i, ⁅(⊤ : Subgroup ↥H), X (i + 1)⁆ ≤ X i := by
  have : Group.IsNilpotent ↥H :=
    isNilpotent_of_isSolvable_of_forall_inf_centralizer_eq_bot hprod hinf hH hE hC
  obtain ⟨n, hn⟩ := Group.IsNilpotent.nilpotent ↥H
  refine ⟨n, Subgroup.upperCentralSeries ↥H, Subgroup.upperCentralSeries_zero ↥H, hn,
    Subgroup.upperCentralSeries_mono ↥H, fun i => inferInstance, fun i => ?_⟩
  rw [commutator_comm]
  exact Subgroup.commutator_upperCentralSeries_top_le ↥H i

end CFSG.FeitThompson
