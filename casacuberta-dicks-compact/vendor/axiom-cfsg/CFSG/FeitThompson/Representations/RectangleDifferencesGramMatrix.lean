/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/RectangleDifferencesGramMatrix.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Nat.Totient
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

variable {G : Type*} [Group G] {W W1 W2 : Subgroup G}

namespace IsCyclicTIPair

open scoped Classical in
theorem cfInner_prodCharAlpha (h : IsCyclicTIPair W W1 W2) [Fintype ↥W]
    {i k : Irr ↥W1} {j l : Irr ↥W2}
    (hi : i ≠ principalIrr ↥W1) (hk : k ≠ principalIrr ↥W1)
    (hj : j ≠ principalIrr ↥W2) (hl : l ≠ principalIrr ↥W2) :
    cfInner (h.prodCharAlpha (i : ↥W1 → ℂ) (j : ↥W2 → ℂ))
        (h.prodCharAlpha (k : ↥W1 → ℂ) (l : ↥W2 → ℂ)) =
      (1 + if i = k then 1 else 0) * (1 + if j = l then 1 else 0) := by
  have e1 : ((principalIrr ↥W1 : Irr ↥W1) : ↥W1 → ℂ) = 1 := coe_principalIrr _
  have e2 : ((principalIrr ↥W2 : Irr ↥W2) : ↥W2 → ℂ) = 1 := coe_principalIrr _
  have hone : (1 : ↥W → ℂ) = h.prodChar ((principalIrr ↥W1 : Irr ↥W1) : ↥W1 → ℂ)
      ((principalIrr ↥W2 : Irr ↥W2) : ↥W2 → ℂ) := by rw [e1, e2, h.prodChar_one_one]
  simp only [prodCharAlpha_eq, hone, ← e1, ← e2, cfInner_sub_left, cfInner_sub_right,
    cfInner_add_left, cfInner_add_right, h.cfInner_prodChar, Prod.mk.injEq]
  simp only [hi, hj, Ne.symm hk, Ne.symm hl, and_false, false_and, ite_false]
  by_cases h1 : i = k
  · by_cases h2 : j = l
    · simp only [h1, h2, and_self, ite_true]
      norm_num
    · simp [h1, h2]
  · by_cases h2 : j = l
    · simp [h1, h2]
    · simp [h1, h2]

open scoped Classical in
theorem cfInner_prodCharAlpha_one (h : IsCyclicTIPair W W1 W2) [Fintype ↥W]
    {i : Irr ↥W1} {j : Irr ↥W2}
    (hi : i ≠ principalIrr ↥W1) (hj : j ≠ principalIrr ↥W2) :
    cfInner (h.prodCharAlpha (i : ↥W1 → ℂ) (j : ↥W2 → ℂ)) (1 : ↥W → ℂ) = 1 := by
  have e1 : ((principalIrr ↥W1 : Irr ↥W1) : ↥W1 → ℂ) = 1 := coe_principalIrr _
  have e2 : ((principalIrr ↥W2 : Irr ↥W2) : ↥W2 → ℂ) = 1 := coe_principalIrr _
  have hone : (1 : ↥W → ℂ) = h.prodChar ((principalIrr ↥W1 : Irr ↥W1) : ↥W1 → ℂ)
      ((principalIrr ↥W2 : Irr ↥W2) : ↥W2 → ℂ) := by rw [e1, e2, h.prodChar_one_one]
  simp only [prodCharAlpha_eq, hone, ← e1, ← e2, cfInner_sub_left, cfInner_add_left,
    h.cfInner_prodChar, Prod.mk.injEq]
  simp [hi, hj]

theorem cfInner_self_prodCharAlpha (h : IsCyclicTIPair W W1 W2) [Fintype ↥W]
    {i : Irr ↥W1} {j : Irr ↥W2} (hi : i ≠ principalIrr ↥W1) (hj : j ≠ principalIrr ↥W2) :
    cfInner (h.prodCharAlpha (i : ↥W1 → ℂ) (j : ↥W2 → ℂ))
      (h.prodCharAlpha (i : ↥W1 → ℂ) (j : ↥W2 → ℂ)) = 4 := by
  classical
  rw [h.cfInner_prodCharAlpha hi hi hj hj]
  norm_num

end IsCyclicTIPair

end CFSG.FeitThompson
