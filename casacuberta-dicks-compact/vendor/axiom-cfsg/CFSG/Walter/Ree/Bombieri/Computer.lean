/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Ree/Bombieri/Computer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.Walter.Ree.Bombieri.AppCert1
import CFSG.Walter.Ree.Bombieri.AppCert2
import CFSG.Walter.Ree.Bombieri.AppCert3
import CFSG.Walter.Ree.Bombieri.AppCert4
import CFSG.Walter.Ree.Bombieri.AppCert5
import CFSG.Walter.Ree.Bombieri.AppCert6
public import CFSG.Walter.Ree.Bombieri.AppSpec
public import CFSG.Walter.Ree.Defs
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Polynomial.Coeff
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.Inductions
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.Nat.Bitwise
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Defs
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Defs
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.Positivity.Finset

public section

namespace CFSG.Walter.Ree.Bombieri

variable {K : Type*} [Field K] [Fintype K] [CharP K 3]

theorem sq_eq_frob_of_le_ninetyNine
    {k : ℕ} (hk : 3 ≤ k) (hodd : k % 2 = 1) (hk99 : k ≤ 99)
    (hK : Fintype.card K = 3 ^ k) {σ : K ≃+* K} (hσ : IsThompsonAut K σ) :
    ∀ x, σ (σ x) = x ^ 3 := by
  rcases (by omega : k ≤ 69 ∨ (71 ≤ k ∧ k ≤ 79) ∨ (81 ≤ k ∧ k ≤ 87) ∨ (89 ≤ k ∧ k ≤ 91) ∨
      (93 ≤ k ∧ k ≤ 97) ∨ k = 99) with h | h | h | h | h | h
  · exact sq_eq_frob_of_appRange appOK_3_69 hk hodd hk h hK hσ
  · exact sq_eq_frob_of_appRange appOK_71_79 hk hodd h.1 h.2 hK hσ
  · exact sq_eq_frob_of_appRange appOK_81_87 hk hodd h.1 h.2 hK hσ
  · exact sq_eq_frob_of_appRange appOK_89_91 hk hodd h.1 h.2 hK hσ
  · exact sq_eq_frob_of_appRange appOK_93_97 hk hodd h.1 h.2 hK hσ
  · exact sq_eq_frob_of_appRange appOK_99_99 hk hodd h.ge h.le hK hσ

end CFSG.Walter.Ree.Bombieri
