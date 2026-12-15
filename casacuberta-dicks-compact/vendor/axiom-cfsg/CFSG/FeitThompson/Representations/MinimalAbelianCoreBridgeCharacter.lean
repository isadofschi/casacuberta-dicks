/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/MinimalAbelianCoreBridgeCharacter.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Representations.AbelianInertiaInducedBlock
import CFSG.FeitThompson.Representations.ClassFunctionInductionTransitivity
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoprimeInvariantCharacterInduction
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
public import CFSG.FeitThompson.Representations.FreeCentralSectionTISylowRestriction
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
public import CFSG.FeitThompson.Representations.LinearTwistCyclicTIIsometry
public import CFSG.FeitThompson.Representations.LocalCharacterRowsRestrictIrreducibly
import CFSG.FeitThompson.Representations.NonprincipalRowRestrictionsDetectCores
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelInducedIndexDegree
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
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
public import Mathlib.Basic.Finite.Defs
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
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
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
public import Mathlib.Tactic.Abel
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

open _root_.Subgroup

variable {L : Type*} [Group L] {K W₁ W₂ H U : Subgroup L}
  {σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L}

structure IsMinimalAbelianCore (K W₁ W₂ H U : Subgroup L) : Prop where
  normal : H.Normal
  isMulCommutative_core : IsMulCommutative ↥H
  isMulCommutative_compl : IsMulCommutative ↥U
  right_le : W₂ ≤ H
  sup_eq : H ⊔ U = K
  inf_eq_bot : H ⊓ U = ⊥
  le_normalizer : W₁ ≤ normalizer (U : Set L)
  prime_natCard : (Nat.card ↥W₁).Prime
  minimal : ∀ M ≤ H, U ≤ normalizer (M : Set L) → W₁ ≤ normalizer (M : Set L) → M = ⊥ ∨ M = H

theorem coreProduct_eq_core_of_coreCentralizer_eq_bot [H.Normal]
    (hC : coreCentralizer H U = ⊥) : coreProduct H U = H := by
  refine SetLike.coe_injective ?_
  rw [coe_coreProduct, hC]
  simp

theorem relIndex_coreCentralizer_eq_natCard (hC : coreCentralizer H U = ⊥) :
    (coreCentralizer H U).relIndex U = Nat.card ↥U := by
  rw [hC, Subgroup.relIndex_bot_left]

namespace IsMinimalAbelianCore

theorem core_le (hc : IsMinimalAbelianCore K W₁ W₂ H U) : H ≤ K := hc.sup_eq ▸ le_sup_left

theorem compl_le (hc : IsMinimalAbelianCore K W₁ W₂ H U) : U ≤ K := hc.sup_eq ▸ le_sup_right

theorem coreProduct_le (hc : IsMinimalAbelianCore K W₁ W₂ H U) : coreProduct H U ≤ K :=
  hc.sup_eq ▸ coreProduct_le_sup H U

theorem core_ne_bot (h : IsPrimeCyclicTIHyp K W₁ W₂) (hc : IsMinimalAbelianCore K W₁ W₂ H U) :
    H ≠ ⊥ := fun hH => h.right_ne_bot (le_bot_iff.1 (hH ▸ hc.right_le))

theorem sup_left_eq_top (h : IsPrimeCyclicTIHyp K W₁ W₂) : K ⊔ W₁ = ⊤ := by
  refine (Subgroup.eq_top_iff' _).2 fun g => ?_
  obtain ⟨k, hk, w, hw, rfl⟩ := h.exists_decomp g
  exact mul_mem ((le_sup_left : K ≤ K ⊔ W₁) hk) ((le_sup_right : W₁ ≤ K ⊔ W₁) hw)

theorem coprime_natCard_compl [Finite L] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hc : IsMinimalAbelianCore K W₁ W₂ H U) : (Nat.card ↥W₁).Coprime (Nat.card ↥U) :=
  h.coprime_natCard.symm.coprime_dvd_right (Subgroup.card_dvd_of_le hc.compl_le)

theorem primeTIres_conj_eq [Fintype L] [Fintype ↥(W₁ ⊔ W₂)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) (t : L) (x y : ↥K)
    (hxy : (y : L) = t⁻¹ * (x : L) * t) : h.primeTIres σ j y = h.primeTIres σ j x := by
  have hcf : h.primeTIirr σ (principalIrr ↥W₁) j ∈ classFun L :=
    Irr_subset_classFun (h.primeTIirr_principal_left_mem_Irr hσ j)
  rw [h.primeTIres_apply, h.primeTIres_apply, hxy]
  simpa using classFun.apply_conj hcf (x : L) t⁻¹

section Main

variable [Fintype L] [Fintype ↥(W₁ ⊔ W₂)]

theorem exists_linearChar_primeTIres [Fintype ↥K] [Fintype ↑(Irr ↥W₁)]
    (h : IsPrimeCyclicTIHyp K W₁ W₂) (hc : IsMinimalAbelianCore K W₁ W₂ H U)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    ∃ ψ : ↥(coreProduct H U) → ℂ, ψ ∈ Irr ↥(coreProduct H U) ∧ ψ 1 = 1 ∧
      (∃ x : ↥(coreProduct H U), (x : L) ∈ H ∧ ψ x ≠ 1) ∧
      h.primeTIres σ j = indClassFun ((coreProduct H U).subgroupOf K)
        (ψ ∘ Subgroup.subgroupOfEquivOfLe hc.coreProduct_le) ∧
      h.primeTIrow σ j = indClassFun (coreProduct H U) ψ := by
  have hnormal := hc.normal
  have hcomm₁ := hc.isMulCommutative_core
  have hcomm₂ := hc.isMulCommutative_compl
  have hTK := hc.coreProduct_le
  have hrow := h.indClassFun_primeTIres hσ j
  have hsup := hc.sup_eq
  subst hsup
  obtain ⟨ψ₀, hψ₀Irr, hψ₀1, ⟨x₀, hx₀H, hx₀⟩, hind⟩ :=
    exists_linearChar_eq_indClassFun_coreProduct (N := H) (U := U) (Q := W₁)
      (hc.core_ne_bot h) hc.inf_eq_bot (sup_left_eq_top h) h.inf_eq_bot hc.le_normalizer
      hc.prime_natCard rfl (coprime_natCard_compl h hc) hc.minimal
      (h.primeTIres_mem_Irr hσ j) (h.exists_mem_primeTIres_ne hσ hc.right_le hj)
      (fun t _ x y hxy => primeTIres_conj_eq h hσ j t x y hxy)
  set e := Subgroup.subgroupOfEquivOfLe hTK with he
  refine ⟨ψ₀ ∘ e.symm, ?_, ?_, ⟨e x₀, ?_, ?_⟩, ?_, ?_⟩
  · exact mem_Irr_of_comp_mulEquiv e (by simpa [Function.comp_assoc] using hψ₀Irr)
  · simpa using hψ₀1
  · simpa [he] using hx₀H
  · simpa using hx₀
  · rw [hind]; congr 1
  · rw [← hrow, hind,
      ← AbelianInertiaBlock.indClassFun_indClassFun (H := coreProduct H U) (H ⊔ U) hTK
        (ψ₀ ∘ e.symm)]
    congr 2

theorem primeTIres_one_eq_relIndex (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hc : IsMinimalAbelianCore K W₁ W₂ H U)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂) :
    h.primeTIres σ j 1 = ((coreCentralizer H U).relIndex U : ℂ) := by
  have hnormal := hc.normal
  have hcomm₁ := hc.isMulCommutative_core
  have hcomm₂ := hc.isMulCommutative_compl
  have : Fintype ↥K := Fintype.ofFinite _
  have hsup := hc.sup_eq
  subst hsup
  exact apply_one_eq_relIndex_coreCentralizer (Q := W₁)
    (hc.core_ne_bot h) hc.inf_eq_bot (sup_left_eq_top h) h.inf_eq_bot hc.le_normalizer
    hc.prime_natCard rfl (coprime_natCard_compl h hc) hc.minimal
    (h.primeTIres_mem_Irr hσ j) (h.exists_mem_primeTIres_ne hσ hc.right_le hj)
    (fun t _ x y hxy => primeTIres_conj_eq h hσ j t x y hxy)

theorem primeTIres_eq_zero_of_notMem (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hc : IsMinimalAbelianCore K W₁ W₂ H U)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂)
    {x : ↥K} (hx : (x : L) ∉ coreProduct H U) : h.primeTIres σ j x = 0 := by
  have hnormal := hc.normal
  have hcomm₁ := hc.isMulCommutative_core
  have hcomm₂ := hc.isMulCommutative_compl
  have : Fintype ↥K := Fintype.ofFinite _
  have hsup := hc.sup_eq
  subst hsup
  exact eq_zero_of_notMem_coreProduct (Q := W₁)
    (hc.core_ne_bot h) hc.inf_eq_bot (sup_left_eq_top h) h.inf_eq_bot hc.le_normalizer
    hc.prime_natCard rfl (coprime_natCard_compl h hc) hc.minimal
    (h.primeTIres_mem_Irr hσ j) (h.exists_mem_primeTIres_ne hσ hc.right_le hj)
    (fun t _ x y hxy => primeTIres_conj_eq h hσ j t x y hxy) hx

theorem primeTIres_one_eq_natCard_of_coreCentralizer_eq_bot (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hc : IsMinimalAbelianCore K W₁ W₂ H U)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂)
    (hC : coreCentralizer H U = ⊥) : h.primeTIres σ j 1 = (Nat.card ↥U : ℂ) := by
  rw [primeTIres_one_eq_relIndex h hc hσ hj, relIndex_coreCentralizer_eq_natCard hC]

theorem primeTIres_eq_zero_of_notMem_core_of_coreCentralizer_eq_bot
    (h : IsPrimeCyclicTIHyp K W₁ W₂) (hc : IsMinimalAbelianCore K W₁ W₂ H U)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {j : Irr ↥W₂} (hj : j ≠ principalIrr ↥W₂)
    (hC : coreCentralizer H U = ⊥) {x : ↥K} (hx : (x : L) ∉ H) : h.primeTIres σ j x = 0 := by
  have hnormal := hc.normal
  exact primeTIres_eq_zero_of_notMem h hc hσ hj
    (by rwa [coreProduct_eq_core_of_coreCentralizer_eq_bot hC])

end Main

end IsMinimalAbelianCore

end CFSG.FeitThompson
