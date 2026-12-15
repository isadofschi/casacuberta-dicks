/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/LinearQuotientCharactersLocalArray.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.FeitThompson.Foundations.ComplementsDifferByCrossedHom
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CommonClassLinearCharacterCongruence
import CFSG.FeitThompson.Representations.CyclicTIIsometryExistence
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
import CFSG.FeitThompson.Representations.FixedDegreeCharacterSumVanishing
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LinearTwistCyclicTIIsometry
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.SignedPairInducedBlockSpans
public import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
public import CFSG.FeitThompson.Representations.UnitInnerProductSignedPair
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.Logic.Equiv.Fintype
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

variable {L : Type*} [Group L] {K W₁ W₂ : Subgroup L}

theorem existsUnique_sign_smul_mem_Irr [Finite L] {f : L → ℂ} (hf : f ∈ signedIrr L) :
    ∃! δ : ℂ, (δ = 1 ∨ δ = -1) ∧ δ • f ∈ Irr L := by
  have hno : ∀ g : L → ℂ, g ∈ Irr L → -g ∈ Irr L → False := fun g h1 h2 =>
    ne_neg_of_mem_Irr h2 h1 rfl
  rcases mem_signedIrr.1 hf with hpos | hneg
  · refine ⟨1, ⟨Or.inl rfl, by simpa using hpos⟩, ?_⟩
    rintro δ ⟨hδ | hδ, hmem⟩
    · exact hδ
    · rw [hδ] at hmem
      exact absurd (by simpa using hmem) fun hc => hno f hpos hc
  · refine ⟨-1, ⟨Or.inr rfl, by simpa using hneg⟩, ?_⟩
    rintro δ ⟨hδ | hδ, hmem⟩
    · rw [hδ, one_smul] at hmem
      exact absurd hneg fun hc => hno f hmem hc
    · exact hδ

namespace IsPrimeCyclicTIHyp

theorem isComplement'_left (h : IsPrimeCyclicTIHyp K W₁ W₂) : W₁.IsComplement' K := by
  refine Subgroup.isComplement'_of_disjoint_and_mul_eq_univ ?_ (Set.eq_univ_of_forall fun g => ?_)
  · rw [disjoint_iff, inf_comm]
    exact h.inf_eq_bot
  · obtain ⟨k, hk, w, hw, rfl⟩ := h.exists_decomp g
    have hmem : w⁻¹ * k * w ∈ K := by
      simpa using h.normal.conj_mem _ hk w⁻¹
    exact ⟨w, hw, w⁻¹ * k * w, hmem, by group⟩

noncomputable def projLeft (h : IsPrimeCyclicTIHyp K W₁ W₂) : L →* ↥W₁ :=
  have := h.normal
  h.isComplement'_left.QuotientMulEquiv.toMonoidHom.comp (QuotientGroup.mk' K)

theorem projLeft_apply_mul (h : IsPrimeCyclicTIHyp K W₁ W₂) {k w : L} (hk : k ∈ K)
    (hw : w ∈ W₁) : h.projLeft (k * w) = ⟨w, hw⟩ := by
  have := h.normal
  have hmem : w⁻¹ * k⁻¹ * w ∈ K := by
    simpa using h.normal.conj_mem _ (K.inv_mem hk) w⁻¹
  have hq : (QuotientGroup.mk (k * w) : L ⧸ K) = QuotientGroup.mk ((⟨w, hw⟩ : ↥W₁) : L) := by
    refine QuotientGroup.eq.2 ?_
    have he : (k * w)⁻¹ * w = w⁻¹ * k⁻¹ * w := by group
    rw [he]
    exact hmem
  calc h.projLeft (k * w)
      = h.isComplement'_left.QuotientMulEquiv (QuotientGroup.mk (k * w)) := rfl
    _ = h.isComplement'_left.QuotientMulEquiv
          (QuotientGroup.mk ((⟨w, hw⟩ : ↥W₁) : L)) := by rw [hq]
    _ = ⟨w, hw⟩ := quotientMulEquiv_mk_coe _ _

noncomputable def inflateLeft (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) : L → ℂ :=
  fun g => (i : ↥W₁ → ℂ) (h.projLeft g)

theorem inflateLeft_apply_mul (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) {k w : L}
    (hk : k ∈ K) (hw : w ∈ W₁) :
    h.inflateLeft i (k * w) = (i : ↥W₁ → ℂ) ⟨w, hw⟩ := by
  rw [inflateLeft, h.projLeft_apply_mul hk hw]

theorem inflateLeft_principal (h : IsPrimeCyclicTIHyp K W₁ W₂) :
    h.inflateLeft (principalIrr ↥W₁) = 1 := by
  funext g
  rw [inflateLeft, coe_principalIrr]
  rfl

theorem inflateLeft_mem_Irr (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) :
    h.inflateLeft i ∈ Irr L := by
  have := h.isCyclicTIPair.isMulCommutative_left
  obtain ⟨ψ, hψ⟩ := exists_monoidHom_coe_eq_of_mem_Irr i.2
  have hmul := mul_mem_Irr (ψ.comp h.projLeft) (one_mem_Irr (G := L))
  refine (show (fun x : L => ((ψ.comp h.projLeft) x : ℂ) * (1 : L → ℂ) x)
    = h.inflateLeft i from ?_) ▸ hmul
  funext g
  rw [Pi.one_apply, mul_one, inflateLeft, ← hψ]
  rfl

theorem inflateLeft_one (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) :
    h.inflateLeft i 1 = 1 := by
  have := h.isCyclicTIPair.isMulCommutative_left
  rw [inflateLeft, map_one, apply_one_eq_one_of_mem_Irr i.2]

noncomputable def inflateLeftCF (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) : classFun L :=
  ⟨h.inflateLeft i, Irr_subset_classFun (h.inflateLeft_mem_Irr i)⟩

@[simp]
theorem coe_inflateLeftCF (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) :
    (h.inflateLeftCF i : L → ℂ) = h.inflateLeft i := (rfl)

theorem resClassFun_inflateLeft (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) :
    resClassFun (W₁ ⊔ W₂) (h.inflateLeft i)
      = h.isCyclicTIPair.prodChar (i : ↥W₁ → ℂ) 1 := by
  have hW := h.isCyclicTIPair
  funext x
  set p := hW.mulEquivProd.symm x with hp
  have hx : (x : L) = (p.1 : L) * (p.2 : L) := by
    have h2 := hW.coe_mulEquivProd_apply p
    rw [hp, MulEquiv.apply_symm_apply] at h2
    exact h2
  have hcomm : (p.1 : L) * (p.2 : L) = (p.2 : L) * (p.1 : L) :=
    hW.commute_of_mem p.1.2 p.2.2
  rw [resClassFun_apply, hx, hcomm,
    h.inflateLeft_apply_mul i (h.right_le p.2.2) p.1.2, hW.prodChar_apply, ← hp]
  simp

theorem resMul_inflateLeftCF_basisProdIrr (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁)
    (j : Irr ↥W₂) :
    classFun.resMul (W₁ ⊔ W₂) (h.inflateLeftCF i)
        (h.isCyclicTIPair.basisProdIrr (principalIrr ↥W₁, j))
      = h.isCyclicTIPair.basisProdIrr (i, j) := by
  have hW := h.isCyclicTIPair
  refine Subtype.ext ?_
  rw [classFun.coe_resMul, coe_inflateLeftCF, h.resClassFun_inflateLeft,
    IsCyclicTIPair.coe_basisProdIrr_apply, IsCyclicTIPair.coe_basisProdIrr_apply, coe_principalIrr,
    hW.prodChar_mul_prodChar]

theorem basisProdIrr_mem_Irr (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    ((h.isCyclicTIPair.basisProdIrr (i, j) : classFun ↥(W₁ ⊔ W₂)) : ↥(W₁ ⊔ W₂) → ℂ)
      ∈ Irr ↥(W₁ ⊔ W₂) := by
  rw [IsCyclicTIPair.coe_basisProdIrr_apply]
  exact h.isCyclicTIPair.prodChar_mem_Irr i.2 j.2

open scoped Classical in
noncomputable def primeTISign (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L) (j : Irr ↥W₂) : ℂ :=
  if (σ (h.isCyclicTIPair.basisProdIrr (principalIrr ↥W₁, j)) : L → ℂ) ∈ Irr L then 1 else -1

variable {σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L}

theorem primeTISign_eq_one_or_eq_neg_one (h : IsPrimeCyclicTIHyp K W₁ W₂) (j : Irr ↥W₂) :
    h.primeTISign σ j = 1 ∨ h.primeTISign σ j = -1 := by
  classical
  rw [primeTISign]
  split
  · exact Or.inl rfl
  · exact Or.inr rfl

theorem primeTISign_mul_self (h : IsPrimeCyclicTIHyp K W₁ W₂) (j : Irr ↥W₂) :
    h.primeTISign σ j * h.primeTISign σ j = 1 := by
  rcases h.primeTISign_eq_one_or_eq_neg_one (σ := σ) j with hδ | hδ <;> rw [hδ] <;> ring

theorem conj_primeTISign (h : IsPrimeCyclicTIHyp K W₁ W₂) (j : Irr ↥W₂) :
    (starRingEnd ℂ) (h.primeTISign σ j) = h.primeTISign σ j := by
  rcases h.primeTISign_eq_one_or_eq_neg_one (σ := σ) j with hδ | hδ <;> rw [hδ] <;> simp

noncomputable def primeTIirr (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L) (i : Irr ↥W₁) (j : Irr ↥W₂) : L → ℂ :=
  h.inflateLeft i *
    (h.primeTISign σ j • (σ (h.isCyclicTIPair.basisProdIrr (principalIrr ↥W₁, j)) : L → ℂ))

theorem primeTIirr_principal_left (h : IsPrimeCyclicTIHyp K W₁ W₂) (j : Irr ↥W₂) :
    h.primeTIirr σ (principalIrr ↥W₁) j
      = h.primeTISign σ j • (σ (h.isCyclicTIPair.basisProdIrr (principalIrr ↥W₁, j)) : L → ℂ) := by
  rw [primeTIirr, h.inflateLeft_principal, one_mul]

theorem primeTIirr_eq_mul (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    h.primeTIirr σ i j = h.inflateLeft i * h.primeTIirr σ (principalIrr ↥W₁) j := by
  rw [h.primeTIirr_principal_left, primeTIirr]

theorem primeTIirr_one (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    h.primeTIirr σ i j 1 = h.primeTIirr σ (principalIrr ↥W₁) j 1 := by
  rw [h.primeTIirr_eq_mul i j, Pi.mul_apply, h.inflateLeft_one, one_mul]

section Fintype

variable [Fintype L] [Fintype ↥(W₁ ⊔ W₂)]

theorem exists_isCyclicTIIsometry (h : IsPrimeCyclicTIHyp K W₁ W₂) :
    ∃ τ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L, IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ τ :=
  h.isCyclicTIPair.exists_isCyclicTIIsometry

theorem coe_apply_basisProdIrr (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    (σ (h.isCyclicTIPair.basisProdIrr (i, j)) : L → ℂ)
      = h.inflateLeft i * (σ (h.isCyclicTIPair.basisProdIrr (principalIrr ↥W₁, j)) : L → ℂ) := by
  have hW := h.isCyclicTIPair
  have hkey := IsCyclicTIIsometry.apply_resMul hW hσ (lam := h.inflateLeftCF i)
    (by rw [coe_inflateLeftCF]; exact h.inflateLeft_mem_Irr i)
    (by rw [coe_inflateLeftCF]; exact h.inflateLeft_one i)
    (h.basisProdIrr_mem_Irr (principalIrr ↥W₁) j)
  rw [h.resMul_inflateLeftCF_basisProdIrr i j] at hkey
  rw [hkey, coe_inflateLeftCF]

theorem primeTIirr_eq_smul_apply (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    h.primeTIirr σ i j
      = h.primeTISign σ j • (σ (h.isCyclicTIPair.basisProdIrr (i, j)) : L → ℂ) := by
  rw [primeTIirr, h.coe_apply_basisProdIrr hσ i j]
  funext g
  simp only [Pi.mul_apply, Pi.smul_apply, smul_eq_mul]
  ring

theorem coe_apply_basisProdIrr_eq_smul_primeTIirr (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    (σ (h.isCyclicTIPair.basisProdIrr (i, j)) : L → ℂ)
      = h.primeTISign σ j • h.primeTIirr σ i j := by
  rw [h.primeTIirr_eq_smul_apply hσ, smul_smul, h.primeTISign_mul_self, one_smul]

theorem primeTIirr_principal_left_mem_Irr (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) :
    h.primeTIirr σ (principalIrr ↥W₁) j ∈ Irr L := by
  classical
  rw [h.primeTIirr_principal_left, primeTISign]
  split
  · rwa [one_smul]
  · rename_i hc
    have hs := hσ.apply_mem_signedIrr (h.basisProdIrr_mem_Irr (principalIrr ↥W₁) j)
    rcases mem_signedIrr.1 hs with hpos | hneg
    · exact absurd hpos hc
    · simpa using hneg

theorem primeTIirr_mem_Irr (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    h.primeTIirr σ i j ∈ Irr L := by
  rw [h.primeTIirr_eq_mul i j]
  exact mul_mem_Irr_of_apply_one_eq_one (h.inflateLeft_mem_Irr i) (h.inflateLeft_one i)
    (h.primeTIirr_principal_left_mem_Irr hσ j)

theorem existsUnique_primeTISign (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) :
    ∃! δ : ℂ, (δ = 1 ∨ δ = -1) ∧
      δ • (σ (h.isCyclicTIPair.basisProdIrr (principalIrr ↥W₁, j)) : L → ℂ) ∈ Irr L :=
  existsUnique_sign_smul_mem_Irr
    (hσ.apply_mem_signedIrr (h.basisProdIrr_mem_Irr (principalIrr ↥W₁) j))

theorem primeTISign_principal (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) :
    h.primeTISign σ (principalIrr ↥W₂) = 1 := by
  classical
  rw [primeTISign, ite_eq_left]
  rw [h.isCyclicTIPair.basisProdIrr_principal, hσ.map_principalClassFun, coe_principalClassFun]
  exact one_mem_Irr

theorem primeTIirr_principal (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) :
    h.primeTIirr σ (principalIrr ↥W₁) (principalIrr ↥W₂) = 1 := by
  rw [h.primeTIirr_principal_left, h.primeTISign_principal hσ, one_smul,
    h.isCyclicTIPair.basisProdIrr_principal, hσ.map_principalClassFun, coe_principalClassFun]

theorem primeTIirr_principal_right (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (i : Irr ↥W₁) :
    h.primeTIirr σ i (principalIrr ↥W₂) = h.inflateLeft i := by
  rw [h.primeTIirr_eq_mul i, h.primeTIirr_principal hσ, mul_one]

open scoped Classical in
theorem cfInner_primeTIirr (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (i k : Irr ↥W₁) (j l : Irr ↥W₂) :
    cfInner (h.primeTIirr σ i j) (h.primeTIirr σ k l) = if i = k ∧ j = l then 1 else 0 := by
  rw [h.primeTIirr_eq_smul_apply hσ, h.primeTIirr_eq_smul_apply hσ, cfInner_smul_left,
    cfInner_smul_right, hσ.inner_eq, h.isCyclicTIPair.cfInner_basisProdIrr, h.conj_primeTISign]
  by_cases hjl : j = l
  · subst hjl
    by_cases hik : i = k
    · subst hik
      rw [ite_eq_left rfl, ite_eq_left ⟨rfl, rfl⟩, mul_one, h.primeTISign_mul_self]
    · rw [ite_eq_right (by simp [Prod.ext_iff, hik]), ite_eq_right (by simp [hik])]
      ring
  · rw [ite_eq_right (by simp [Prod.ext_iff, hjl]), ite_eq_right (by simp [hjl])]
    ring

open scoped Classical in
theorem cfInner_primeTIirr_eq_ite (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (p q : Irr ↥W₁ × Irr ↥W₂) :
    cfInner (h.primeTIirr σ p.1 p.2) (h.primeTIirr σ q.1 q.2) = if p = q then 1 else 0 := by
  rw [h.cfInner_primeTIirr hσ]
  exact if_congr Prod.ext_iff.symm rfl rfl

end Fintype

end IsPrimeCyclicTIHyp

end CFSG.FeitThompson
