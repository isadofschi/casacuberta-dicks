/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/OddOrder/InversionClosurePrimeBound.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.FeitThompson.Foundations.PolynomialRootCountDegree
public import CFSG.FeitThompson.OddOrder.NormPolynomialManyRoots
public import CFSG.FeitThompson.OddOrder.ShiftedInversionIteration
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Positivity.Finset

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open Polynomial

variable {p q m : ℕ} {F : Type*} [Field F]

theorem le_of_mem_normOneShiftSet_of_ne_one [Fact p.Prime] [Finite F] [CharP F p]
    (hq : q.Prime) (hcard : Nat.card F = p ^ q) (hmdef : m = (p ^ q - 1) / (p - 1))
    (_hcop : Nat.Coprime m (p - 1))
    (hinv : ∀ z ∈ normOneShiftSet F m, z⁻¹ ∈ normOneShiftSet F m)
    {a : F} (ha : a ∈ normOneShiftSet F m) (ha1 : a ≠ 1) : p ≤ q :=
  calc p ≤ {x : F | (normPoly p q a).IsRoot x}.ncard :=
        p_le_ncard_setOf_isRoot_normPoly hq hcard hmdef hinv ha
    _ ≤ (normPoly p q a).natDegree :=
        ncard_setOf_eval_eq_zero_le_natDegree (normPoly_ne_zero ha1 hq.ne_zero)
    _ = q := natDegree_normPoly ha1 hq.ne_zero

theorem le_of_exists_ne_one_mem_normOneShiftSet [Fact p.Prime] [Finite F] [CharP F p]
    (hq : q.Prime) (hcard : Nat.card F = p ^ q) (hmdef : m = (p ^ q - 1) / (p - 1))
    (hcop : Nat.Coprime m (p - 1))
    (hinv : ∀ z ∈ normOneShiftSet F m, z⁻¹ ∈ normOneShiftSet F m)
    (hE : ∃ a ∈ normOneShiftSet F m, a ≠ 1) : p ≤ q := by
  obtain ⟨a, ha, ha1⟩ := hE
  exact le_of_mem_normOneShiftSet_of_ne_one hq hcard hmdef hcop hinv ha ha1

theorem normOneShiftSet_eq_singleton_one [Fact p.Prime] [Finite F] [CharP F p]
    (hq : q.Prime) (hqp : q < p) (hcard : Nat.card F = p ^ q)
    (hmdef : m = (p ^ q - 1) / (p - 1)) (hcop : Nat.Coprime m (p - 1))
    (hinv : ∀ z ∈ normOneShiftSet F m, z⁻¹ ∈ normOneShiftSet F m) :
    normOneShiftSet F m = {1} := by
  refine Set.eq_singleton_iff_unique_mem.2 ⟨one_mem_normOneShiftSet, fun z hz => ?_⟩
  by_contra hz1
  exact absurd (le_of_mem_normOneShiftSet_of_ne_one hq hcard hmdef hcop hinv hz hz1) (by omega)

end

end CFSG.FeitThompson
