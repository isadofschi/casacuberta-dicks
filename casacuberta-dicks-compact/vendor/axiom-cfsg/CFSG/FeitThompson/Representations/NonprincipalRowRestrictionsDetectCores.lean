/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/NonprincipalRowRestrictionsDetectCores.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.KernelFilteredIrreducibleCharacters
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
public import CFSG.FeitThompson.Representations.FiniteOrderTraceCharacters
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
public import CFSG.FeitThompson.Representations.LinearTwistCyclicTIIsometry
public import CFSG.FeitThompson.Representations.LocalCharacterRowsRestrictIrreducibly
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.PrimeTIDegreeSignCongruence
public import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.RegularRepresentationContainsIrreducibles
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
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
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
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
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Ring.RingNF

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

theorem apply_mul_eq_of_mem_Irr_of_apply_eq_apply_one {L : Type*} [Group L] [Finite L]
    {χ : L → ℂ} (hχ : χ ∈ Irr L) {y : L} (hy : χ y = χ 1) (x : L) : χ (x * y) = χ x := by
  obtain ⟨V, -, rfl⟩ := mem_Irr.1 hχ
  rw [fdRepCharacter_eq] at hy ⊢
  have h1 : Representation.character V.ρ y = (Module.finrank ℂ V.V : ℂ) := by
    rw [hy, Representation.char_one]
  have h2 : V.ρ y = 1 := (Representation.character_eq_finrank_iff_of_finite V.ρ).1 h1
  have h3 : V.ρ (x * y) = V.ρ x := by rw [map_mul, h2, mul_one]
  simp only [Representation.character, h3]

variable {L : Type*} [Group L] {K W₁ W₂ : Subgroup L}
  {σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L}

namespace IsPrimeCyclicTIHyp

variable [Fintype L] [Fintype ↥(W₁ ⊔ W₂)]

theorem exists_mem_right_primeTIres_ne (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    ∃ y : ↥K, (y : L) ∈ W₂ ∧ h.primeTIres σ j y ≠ h.primeTIres σ j 1 := by
  by_contra hcon
  simp only [not_exists, not_and, not_not] at hcon
  have hcomm₂ := h.isCyclicTIPair.isMulCommutative_right
  have hμ : h.primeTIirr σ (principalIrr ↥W₁) j ∈ Irr L :=
    h.primeTIirr_principal_left_mem_Irr hσ j
  have hker : ∀ y : L, y ∈ W₂ → h.primeTIirr σ (principalIrr ↥W₁) j y
      = h.primeTIirr σ (principalIrr ↥W₁) j 1 := by
    intro y hy
    have hval := hcon ⟨y, h.right_le hy⟩ hy
    rwa [h.primeTIres_apply, h.primeTIres_one] at hval
  obtain ⟨x, hx1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 h.left_ne_bot
  have hxW₂ : (x : L) ∉ W₂ := fun hc => hx1 <| Subtype.ext <| by
    have hmem : (x : L) ∈ W₁ ⊓ W₂ := Subgroup.mem_inf.2 ⟨x.2, hc⟩
    rw [h.inf_left_right_eq_bot] at hmem
    simpa using hmem
  have hζ : ∀ y : ↥W₂, (j : ↥W₂ → ℂ) y = 1 := by
    intro y
    have hxy : ((x : L) * (y : L)) ∈ W₁ ⊔ W₂ :=
      mul_mem (le_sup_left (a := W₁) (b := W₂) x.2) (le_sup_right (a := W₁) (b := W₂) y.2)
    have hmemB : ((x : L) * (y : L)) ∈ primeTIset W₁ W₂ :=
      mem_primeTIset.2 ⟨hxy, fun hc => hxW₂ (by simpa using mul_mem hc (W₂.inv_mem y.2))⟩
    have h1 : h.primeTIirr σ (principalIrr ↥W₁) j ((x : L) * (y : L))
        = h.primeTIirr σ (principalIrr ↥W₁) j (x : L) :=
      apply_mul_eq_of_mem_Irr_of_apply_eq_apply_one hμ (hker _ y.2) _
    have h2 : h.primeTIirr σ (principalIrr ↥W₁) j ((x : L) * (y : L))
        = h.primeTISign σ j * ((principalIrr ↥W₁ : Irr ↥W₁) : ↥W₁ → ℂ) x
            * (j : ↥W₂ → ℂ) y := by
      rw [h.primeTIirr_apply_of_mem_primeTIset hσ (principalIrr ↥W₁) j
          (v := ⟨(x : L) * (y : L), hxy⟩) hmemB,
        h.isCyclicTIPair.prodChar_apply_mul _ _ x.2 y.2]
      ring
    have h3 : h.primeTIirr σ (principalIrr ↥W₁) j (x : L)
        = h.primeTISign σ j * ((principalIrr ↥W₁ : Irr ↥W₁) : ↥W₁ → ℂ) x :=
      h.primeTIirr_apply_coe_left hσ _ j hx1
    rw [h2, h3, coe_principalIrr] at h1
    simp only [Pi.one_apply, mul_one] at h1
    rcases h.primeTISign_eq_one_or_eq_neg_one (σ := σ) j with hδ | hδ <;>
      rw [hδ] at h1 <;> simpa using h1
  exact hj (Subtype.ext (by funext y; rw [coe_principalIrr]; simpa using hζ y))

theorem not_subset_charValueKernel_primeTIres_right (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    ¬ ((W₂.subgroupOf K : Set ↥K) ⊆ charValueKernel (h.primeTIres σ j)) := by
  intro hsub
  obtain ⟨y, hyW₂, hy⟩ := h.exists_mem_right_primeTIres_ne hσ hj
  exact hy (mem_charValueKernel.1 (hsub (Subgroup.mem_subgroupOf.2 hyW₂)))

theorem exists_mem_primeTIres_ne (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {H : Subgroup L} (hWH : W₂ ≤ H)
    {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    ∃ y : ↥K, (y : L) ∈ H ∧ h.primeTIres σ j y ≠ h.primeTIres σ j 1 := by
  obtain ⟨y, hyW₂, hy⟩ := h.exists_mem_right_primeTIres_ne hσ hj
  exact ⟨y, hWH hyW₂, hy⟩

theorem not_subset_charValueKernel_primeTIres (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {H : Subgroup L} (hWH : W₂ ≤ H)
    {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    ¬ ((H.subgroupOf K : Set ↥K) ⊆ charValueKernel (h.primeTIres σ j)) := by
  intro hsub
  obtain ⟨y, hyH, hy⟩ := h.exists_mem_primeTIres_ne hσ hWH hj
  exact hy (mem_charValueKernel.1 (hsub (Subgroup.mem_subgroupOf.2 hyH)))

end IsPrimeCyclicTIHyp

end CFSG.FeitThompson
