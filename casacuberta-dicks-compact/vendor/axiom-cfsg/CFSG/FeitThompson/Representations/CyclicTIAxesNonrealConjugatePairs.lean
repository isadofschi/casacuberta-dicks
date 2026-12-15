/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/CyclicTIAxesNonrealConjugatePairs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CyclicTIIsometryConjugation
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
import CFSG.FeitThompson.Representations.DegreeZeroIsometryDisjointConjPairs
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open scoped ComplexConjugate

variable {X : Type*} [Group X]

def starIrr [Finite X] (χ : Irr X) : Irr X := ⟨star (χ : X → ℂ), star_mem_Irr χ.2⟩

@[simp]
theorem coe_starIrr [Finite X] (χ : Irr X) :
    ((starIrr χ : Irr X) : X → ℂ) = star (χ : X → ℂ) := (rfl)

theorem coe_starIrr_eq [Finite X] (χ : Irr X) :
    ((starIrr χ : Irr X) : X → ℂ) = fun x => conj ((χ : X → ℂ) x) := (rfl)

@[simp]
theorem starIrr_starIrr [Finite X] (χ : Irr X) : starIrr (starIrr χ) = χ :=
  Subtype.ext (by simp)

@[simp]
theorem starIrr_principalIrr [Finite X] : starIrr (principalIrr X) = principalIrr X :=
  Subtype.ext (by simp)

theorem coe_ne_one_of_ne_principalIrr {χ : Irr X} (hχ : χ ≠ principalIrr X) :
    (χ : X → ℂ) ≠ 1 := fun h => hχ (Subtype.ext (by rw [h, coe_principalIrr]))

theorem starIrr_ne_self [Finite X] (hodd : Odd (Nat.card X)) {χ : Irr X}
    (hχ : χ ≠ principalIrr X) : starIrr χ ≠ χ := by
  intro he
  refine ne_conj_of_mem_Irr_of_ne_one_of_odd hodd χ.2 (coe_ne_one_of_ne_principalIrr hχ) ?_
  have h := congrArg (fun c : Irr X => (c : X → ℂ)) he
  simp only [coe_starIrr] at h
  exact h.symm

theorem starIrr_ne_principalIrr [Finite X] {χ : Irr X} (hχ : χ ≠ principalIrr X) :
    starIrr χ ≠ principalIrr X := fun he => hχ (by simpa using congrArg starIrr he)

variable {G : Type*} [Group G] {W W1 W2 : Subgroup G}

namespace IsCyclicTIPair

theorem star_prodChar (hW : IsCyclicTIPair W W1 W2) (lam : ↥W1 → ℂ) (mu : ↥W2 → ℂ) :
    star (hW.prodChar lam mu) = hW.prodChar (star lam) (star mu) := by
  funext z
  simp [prodChar_apply, star_mul']

theorem starₗ_basisProdIrr (hW : IsCyclicTIPair W W1 W2) {i k : Irr ↥W1} {j l : Irr ↥W2}
    (hik : (k : ↥W1 → ℂ) = star (i : ↥W1 → ℂ)) (hjl : (l : ↥W2 → ℂ) = star (j : ↥W2 → ℂ)) :
    classFun.starₗ ↥W (hW.basisProdIrr (i, j)) = hW.basisProdIrr (k, l) := by
  refine Subtype.ext ?_
  rw [classFun.coe_starₗ, coe_basisProdIrr_apply, coe_basisProdIrr_apply, hW.star_prodChar,
    hik, hjl]

theorem odd_card_Irr_left (hW : IsCyclicTIPair W W1 W2) : Odd (Nat.card (Irr ↥W1)) := by
  rw [hW.card_Irr_left]; exact hW.odd_natCard_left

theorem odd_card_Irr_right (hW : IsCyclicTIPair W W1 W2) : Odd (Nat.card (Irr ↥W2)) := by
  rw [hW.card_Irr_right]; exact hW.odd_natCard_right

theorem three_le_card_Irr_left (hW : IsCyclicTIPair W W1 W2) : 3 ≤ Nat.card (Irr ↥W1) := by
  rw [hW.card_Irr_left]; exact hW.three_le_natCard_left

theorem three_le_card_Irr_right (hW : IsCyclicTIPair W W1 W2) : 3 ≤ Nat.card (Irr ↥W2) := by
  rw [hW.card_Irr_right]; exact hW.three_le_natCard_right

theorem exists_conj_index_left (hW : IsCyclicTIPair W W1 W2) {i : Irr ↥W1}
    (hi : i ≠ principalIrr ↥W1) :
    ∃ k : Irr ↥W1, (k : ↥W1 → ℂ) = (fun x => conj ((i : ↥W1 → ℂ) x)) ∧
      k ≠ i ∧ k ≠ principalIrr ↥W1 := by
  have := hW.finite_left
  exact ⟨starIrr i, coe_starIrr_eq i, starIrr_ne_self hW.odd_natCard_left hi,
    starIrr_ne_principalIrr hi⟩

theorem exists_conj_index_right (hW : IsCyclicTIPair W W1 W2) {j : Irr ↥W2}
    (hj : j ≠ principalIrr ↥W2) :
    ∃ l : Irr ↥W2, (l : ↥W2 → ℂ) = (fun y => conj ((j : ↥W2 → ℂ) y)) ∧
      l ≠ j ∧ l ≠ principalIrr ↥W2 := by
  have := hW.finite_right
  exact ⟨starIrr j, coe_starIrr_eq j, starIrr_ne_self hW.odd_natCard_right hj,
    starIrr_ne_principalIrr hj⟩

variable [Fintype G] [Fintype ↥W] {σ : classFun ↥W →ₗ[ℂ] classFun G}

theorem star_prodCharEta (hW : IsCyclicTIPair W W1 W2) (hσ : IsCyclicTIIsometry W W1 W2 σ)
    {i k : Irr ↥W1} {j l : Irr ↥W2}
    (hik : (k : ↥W1 → ℂ) = star (i : ↥W1 → ℂ)) (hjl : (l : ↥W2 → ℂ) = star (j : ↥W2 → ℂ)) :
    star (hW.prodCharEta σ i j) = hW.prodCharEta σ k l := by
  rw [prodCharEta_eq_coe_apply, prodCharEta_eq_coe_apply, ← hW.starₗ_basisProdIrr hik hjl,
    hσ.map_starₗ hW, classFun.coe_starₗ]

open scoped Classical in
theorem cfInner_prodCharEta_row (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) (i i' : Irr ↥W1) :
    cfInner (hW.prodCharEta σ i (principalIrr ↥W2))
      (hW.prodCharEta σ i' (principalIrr ↥W2)) = if i = i' then 1 else 0 := by
  rw [hW.cfInner_prodCharEta hσ]
  simp

open scoped Classical in
theorem cfInner_prodCharEta_col (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) (j j' : Irr ↥W2) :
    cfInner (hW.prodCharEta σ (principalIrr ↥W1) j)
      (hW.prodCharEta σ (principalIrr ↥W1) j') = if j = j' then 1 else 0 := by
  rw [hW.cfInner_prodCharEta hσ]
  simp

theorem conj_prodCharEta_row (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {i k : Irr ↥W1}
    (hik : (k : ↥W1 → ℂ) = fun x => conj ((i : ↥W1 → ℂ) x)) :
    (fun g => conj (hW.prodCharEta σ i (principalIrr ↥W2) g))
      = hW.prodCharEta σ k (principalIrr ↥W2) :=
  hW.star_prodCharEta hσ hik (by simp)

theorem conj_prodCharEta_col (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {j l : Irr ↥W2}
    (hjl : (l : ↥W2 → ℂ) = fun y => conj ((j : ↥W2 → ℂ) y)) :
    (fun g => conj (hW.prodCharEta σ (principalIrr ↥W1) j g))
      = hW.prodCharEta σ (principalIrr ↥W1) l :=
  hW.star_prodCharEta hσ (by simp) hjl

theorem conj_prodCharEta_row_ne (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {i : Irr ↥W1} (hi : i ≠ principalIrr ↥W1) :
    (fun g => conj (hW.prodCharEta σ i (principalIrr ↥W2) g))
      ≠ hW.prodCharEta σ i (principalIrr ↥W2) := by
  have := hW.finite_left
  intro he
  rw [hW.conj_prodCharEta_row hσ (k := starIrr i) (coe_starIrr_eq i)] at he
  have h1 := hW.cfInner_prodCharEta_row hσ (starIrr i) i
  rw [he, ite_eq_right (starIrr_ne_self hW.odd_natCard_left hi), hW.cfInner_prodCharEta_row hσ,
    ite_eq_left rfl] at h1
  exact one_ne_zero h1

theorem conj_prodCharEta_col_ne (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {j : Irr ↥W2} (hj : j ≠ principalIrr ↥W2) :
    (fun g => conj (hW.prodCharEta σ (principalIrr ↥W1) j g))
      ≠ hW.prodCharEta σ (principalIrr ↥W1) j := by
  have := hW.finite_right
  intro he
  rw [hW.conj_prodCharEta_col hσ (l := starIrr j) (coe_starIrr_eq j)] at he
  have h1 := hW.cfInner_prodCharEta_col hσ (starIrr j) j
  rw [he, ite_eq_right (starIrr_ne_self hW.odd_natCard_right hj), hW.cfInner_prodCharEta_col hσ,
    ite_eq_left rfl] at h1
  exact one_ne_zero h1

end IsCyclicTIPair

end CFSG.FeitThompson

end
