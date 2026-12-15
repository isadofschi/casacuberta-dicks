/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Ree/Bombieri/Stage2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Walter.Ree.Bombieri.F3Poly
public import CFSG.Walter.Ree.Bombieri.Kernel
public import CFSG.Walter.Ree.Bombieri.Lemma2
public import CFSG.Walter.Ree.Bombieri.PExpr
import CFSG.Walter.Ree.Bombieri.Stage2Cert1
import CFSG.Walter.Ree.Bombieri.Stage2Cert2
import CFSG.Walter.Ree.Bombieri.Stage2Cert3
import CFSG.Walter.Ree.Bombieri.Stage2Cert4
import CFSG.Walter.Ree.Bombieri.Stage2Cert5
import CFSG.Walter.Ree.Bombieri.Stage2Cert6
public import CFSG.Walter.Ree.Bombieri.Stage2Comp
public import CFSG.Walter.Ree.Bombieri.Stage2Data
public import CFSG.Walter.Ree.Bombieri.Subst
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.MvPolynomial.CommRing
public import Mathlib.Algebra.MvPolynomial.Degrees
public import Mathlib.Algebra.MvPolynomial.Monad
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Polynomial.Coeff
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.Inductions
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.LinearAlgebra.Matrix.Defs
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.RingTheory.Ideal.Quotient.Defs
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.Positivity.Finset
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG.Walter.Ree.Bombieri

namespace Spec

theorem Hs_ne_zero_of_mem
    {e : Entry} (he : e ∈ allBatches) :
    Elim.Hs e.k e.lam e.neg ≠ 0 := by
  simp only [allBatches, List.mem_append] at he
  rcases he with (((((he | he) | he) | he) | he) | he) | he
  · exact batch9_1_sound e he
  · exact batch9_2_sound e he
  · exact batch9_3_sound e he
  · exact batch9_4_sound e he
  · exact batch9_5_sound e he
  · exact batch8_sound e he
  · exact batch7_sound e he

end Spec

@[expose] def stage2Case (k lam : ℕ) (neg : Bool) : Bool :=
  k ≤ 3 && 1 ≤ lam && lam ≤ 9 && !(k % 2 == 1 && lam % 2 == 0) && !(k == 1 && lam == 1 && !neg)

@[expose] def coverCheck : Bool :=
  (List.range 4).all fun k => (List.range 10).all fun lam => [false, true].all fun neg =>
    !stage2Case k lam neg || (Spec.allBatches.map Spec.Entry.key).contains (k, lam, neg)

theorem coverCheck_eq : coverCheck = true := by decide +kernel

theorem stage2Case_mem {k lam : ℕ} {neg : Bool} (hk : k ≤ 3) (hlam : lam ≤ 9)
    (h : stage2Case k lam neg = true) : (k, lam, neg) ∈ Spec.allBatches.map Spec.Entry.key := by
  have hc := coverCheck_eq
  simp only [coverCheck, List.all_eq_true, List.mem_range] at hc
  have h2 := hc k (by omega) lam (by omega) neg (by cases neg <;> simp)
  rw [h, Bool.not_true, Bool.false_or] at h2
  exact List.contains_iff_mem.mp h2

theorem Hs_ne_zero
    {k lam : ℕ} {neg : Bool} (hk : k ≤ 3) (hlam : lam ≤ 9)
    (h : stage2Case k lam neg = true) : Elim.Hs k lam neg ≠ 0 := by
  obtain ⟨e, he, hkey⟩ := List.mem_map.mp (stage2Case_mem hk hlam h)
  simp only [Spec.Entry.key, Prod.mk.injEq] at hkey
  obtain ⟨rfl, rfl, rfl⟩ := hkey
  exact Spec.Hs_ne_zero_of_mem he

theorem Elim.H_ne_zero :
    Elim.H ≠ 0 :=
  Elim.H_ne_zero_of_Hs_ne_zero (Hs_ne_zero (k := 0) (lam := 1) (neg := false) (by norm_num)
    (by norm_num) (by decide))

end CFSG.Walter.Ree.Bombieri
