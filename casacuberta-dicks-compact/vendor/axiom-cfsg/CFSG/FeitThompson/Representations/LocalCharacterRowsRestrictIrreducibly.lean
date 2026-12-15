/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/LocalCharacterRowsRestrictIrreducibly.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
import CFSG.FeitThompson.Representations.AbelianQuotientExtensionInducedFamily
public import CFSG.FeitThompson.Representations.CharacterMultiplicitiesIrreducibility
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
import CFSG.FeitThompson.Representations.DadeInverseConstantOffExceptionalFamily
import CFSG.FeitThompson.Representations.DisjointAntirealBlocksOrthogonal
import CFSG.FeitThompson.Representations.EqualDegreeZeroLatticeBasis
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
import CFSG.FeitThompson.Representations.InducedRectangleDifferencesNormThree
import CFSG.FeitThompson.Representations.InductionIntegerIsometryTISupport
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.LinearCharactersSeparateElements
public import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
public import CFSG.FeitThompson.Representations.LinearTwistCyclicTIIsometry
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalRestrictionSingleConstituentOrbit
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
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

variable {L : Type*} [Group L] {K W₁ W₂ : Subgroup L}
  {σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L}

theorem mem_Irr_resClassFun_of_cfInner_self_eq_one (K : Subgroup L) [Fintype ↥K] {χ : L → ℂ}
    (hχ : χ ∈ Irr L) (h1 : cfInner (resClassFun K χ) (resClassFun K χ) = 1) :
    resClassFun K χ ∈ Irr ↥K := by
  obtain ⟨V, -, rfl⟩ := mem_Irr.1 hχ
  rw [resClassFun_fdRepCharacter] at h1 ⊢
  exact character_mem_Irr_of_isIrreducible _ ((isIrreducible_iff_cfInner_self_eq_one _).2 h1)

theorem toFinset_Irr_eq_irrFinset (G : Type*) [Group G] [Finite G] [Fintype ↑(Irr G)] :
    (Irr G).toFinset = irrFinset G := by
  ext χ
  rw [Set.mem_toFinset, mem_irrFinset]

namespace IsPrimeCyclicTIHyp

noncomputable def primeTIres (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L) (j : Irr ↥W₂) : ↥K → ℂ :=
  resClassFun K (h.primeTIirr σ (principalIrr ↥W₁) j)

theorem primeTIres_def (h : IsPrimeCyclicTIHyp K W₁ W₂) (j : Irr ↥W₂) :
    h.primeTIres σ j = resClassFun K (h.primeTIirr σ (principalIrr ↥W₁) j) := (rfl)

theorem primeTIres_apply (h : IsPrimeCyclicTIHyp K W₁ W₂) (j : Irr ↥W₂) (x : ↥K) :
    h.primeTIres σ j x = h.primeTIirr σ (principalIrr ↥W₁) j (x : L) := by
  rw [primeTIres_def, resClassFun_apply]

theorem primeTIres_one (h : IsPrimeCyclicTIHyp K W₁ W₂) (j : Irr ↥W₂) :
    h.primeTIres σ j 1 = h.primeTIirr σ (principalIrr ↥W₁) j 1 := by
  rw [primeTIres_apply]
  norm_num

noncomputable def primeTIrow [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (σ : classFun ↥(W₁ ⊔ W₂) →ₗ[ℂ] classFun L) (j : Irr ↥W₂) : L → ℂ :=
  ∑ i : ↑(Irr ↥W₁), h.primeTIirr σ i j

theorem primeTIrow_def [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂) (j : Irr ↥W₂) :
    h.primeTIrow σ j = ∑ i : ↑(Irr ↥W₁), h.primeTIirr σ i j := (rfl)

theorem primeTIrow_one [Finite L] [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (j : Irr ↥W₂) : h.primeTIrow σ j 1 = (Nat.card ↥W₁ : ℂ) * h.primeTIres σ j 1 := by
  have hcomm := h.isCyclicTIPair.isMulCommutative_left
  calc h.primeTIrow σ j 1
      = ∑ _i : ↑(Irr ↥W₁), h.primeTIirr σ (principalIrr ↥W₁) j 1 := by
        rw [primeTIrow_def, Finset.sum_apply]
        exact Finset.sum_congr rfl fun i _ => h.primeTIirr_one i j
    _ = (Nat.card ↥W₁ : ℂ) * h.primeTIres σ j 1 := by
        rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Nat.card_eq_fintype_card,
          card_Irr_eq_card_of_isMulCommutative, h.primeTIres_one j]

theorem inflateLeft_apply_of_mem (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) {k : L}
    (hk : k ∈ K) : h.inflateLeft i k = 1 := by
  have hcomm := h.isCyclicTIPair.isMulCommutative_left
  have hval := h.inflateLeft_apply_mul i hk W₁.one_mem
  rw [mul_one] at hval
  rw [hval, show (⟨(1 : L), W₁.one_mem⟩ : ↥W₁) = 1 from rfl, apply_one_eq_one_of_mem_Irr i.2]

theorem resClassFun_primeTIirr (h : IsPrimeCyclicTIHyp K W₁ W₂) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    resClassFun K (h.primeTIirr σ i j) = h.primeTIres σ j := by
  funext x
  rw [primeTIres_def, resClassFun_apply, resClassFun_apply, h.primeTIirr_eq_mul i j,
    Pi.mul_apply, h.inflateLeft_apply_of_mem i x.2, one_mul]

theorem sum_inflateLeft [Fintype L] [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂) :
    ∑ i : ↑(Irr ↥W₁), h.inflateLeft i = indClassFun K (1 : ↥K → ℂ) := by
  classical
  have hnormal := h.normal
  have hcomm := h.isCyclicTIPair.isMulCommutative_left
  let _ : CommGroup ↥W₁ := IsMulCommutative.instCommGroup
  have hindex : K.index = Nat.card ↥W₁ := h.isComplement'_left.index_eq_card
  funext g
  obtain ⟨k, hk, w, hw, rfl⟩ := h.exists_decomp g
  have hleft : (∑ i : ↑(Irr ↥W₁), h.inflateLeft i) (k * w)
      = if (⟨w, hw⟩ : ↥W₁) = 1 then (Nat.card ↥W₁ : ℂ) else 0 := by
    rw [Finset.sum_apply]
    calc ∑ i : ↑(Irr ↥W₁), h.inflateLeft i (k * w)
        = ∑ i : ↑(Irr ↥W₁), (i : ↥W₁ → ℂ) ⟨w, hw⟩ :=
          Finset.sum_congr rfl fun i _ => h.inflateLeft_apply_mul i hk hw
      _ = ∑ χ ∈ (Irr ↥W₁).toFinset, χ (⟨w, hw⟩ : ↥W₁) :=
          Finset.sum_set_coe (f := fun χ : ↥W₁ → ℂ => χ (⟨w, hw⟩ : ↥W₁)) (Irr ↥W₁)
      _ = if (⟨w, hw⟩ : ↥W₁) = 1 then (Nat.card ↥W₁ : ℂ) else 0 := by
          rw [toFinset_Irr_eq_irrFinset, sum_Irr_apply_eq_ite]
  rw [hleft]
  by_cases hw1 : (⟨w, hw⟩ : ↥W₁) = 1
  · have hw' : w = 1 := by simpa using congrArg Subtype.val hw1
    rw [ite_eq_left hw1, hw', mul_one, NormalInducedFamily.indClassFun_one_apply_of_mem K hk, hindex]
  · have hwK : w ∉ K := by
      intro hcon
      have hmem : w ∈ K ⊓ W₁ := Subgroup.mem_inf.2 ⟨hcon, hw⟩
      rw [h.inf_eq_bot] at hmem
      exact hw1 (Subtype.ext (Subgroup.mem_bot.1 hmem))
    have hnot : k * w ∉ K := fun hcon => hwK (by simpa using K.mul_mem (K.inv_mem hk) hcon)
    rw [ite_eq_right hw1, indClassFun_eq_zero_of_notMem K 1 hnot]

section Fintype

variable [Fintype L] [Fintype ↥(W₁ ⊔ W₂)]

theorem indClassFun_primeTIres [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) :
    indClassFun K (h.primeTIres σ j) = h.primeTIrow σ j := by
  have hnormal := h.normal
  have hcf : h.primeTIirr σ (principalIrr ↥W₁) j ∈ classFun L :=
    Irr_subset_classFun (h.primeTIirr_principal_left_mem_Irr hσ j)
  have hprod := AbelianQuotientExtension.indClassFun_mul_resClassFun (I := L) (K := K)
    (1 : ↥K → ℂ) hcf
  rw [one_mul] at hprod
  rw [primeTIres_def, hprod, ← sum_inflateLeft h, primeTIrow_def, Finset.sum_mul]
  exact Finset.sum_congr rfl fun i _ => (h.primeTIirr_eq_mul i j).symm

theorem cfInner_primeTIrow_primeTIirr [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) :
    cfInner (h.primeTIrow σ j) (h.primeTIirr σ (principalIrr ↥W₁) j) = 1 := by
  classical
  rw [primeTIrow_def, cfInner_sum_left, Finset.sum_congr rfl
    fun i (_ : i ∈ (Finset.univ : Finset ↑(Irr ↥W₁))) =>
      h.cfInner_primeTIirr hσ i (principalIrr ↥W₁) j j]
  simp

theorem cfInner_primeTIrow_primeTIirr_of_ne [Fintype ↑(Irr ↥W₁)]
    (h : IsPrimeCyclicTIHyp K W₁ W₂) (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ)
    {j k : Irr ↥W₂} (hjk : j ≠ k) :
    cfInner (h.primeTIrow σ j) (h.primeTIirr σ (principalIrr ↥W₁) k) = 0 := by
  classical
  rw [primeTIrow_def, cfInner_sum_left, Finset.sum_congr rfl
    fun i (_ : i ∈ (Finset.univ : Finset ↑(Irr ↥W₁))) =>
      h.cfInner_primeTIirr hσ i (principalIrr ↥W₁) j k]
  simp [hjk]

theorem cfInner_self_primeTIrow [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) :
    cfInner (h.primeTIrow σ j) (h.primeTIrow σ j) = (Nat.card ↥W₁ : ℂ) := by
  classical
  have hcomm := h.isCyclicTIPair.isMulCommutative_left
  have hterm : ∀ i : ↑(Irr ↥W₁), cfInner (h.primeTIirr σ i j) (h.primeTIrow σ j) = 1 := by
    intro i
    rw [primeTIrow_def, cfInner_sum_right, Finset.sum_eq_single_of_mem i (Finset.mem_univ i)
      (fun k _ hki => by rw [h.cfInner_primeTIirr hσ, ite_eq_right (by simp [Ne.symm hki])]),
      h.cfInner_primeTIirr hσ, ite_eq_left ⟨rfl, rfl⟩]
  calc cfInner (h.primeTIrow σ j) (h.primeTIrow σ j)
      = ∑ _i : ↑(Irr ↥W₁), (1 : ℂ) := by
        rw [primeTIrow_def, cfInner_sum_left]
        exact Finset.sum_congr rfl fun i _ => hterm i
    _ = (Nat.card ↥W₁ : ℂ) := by
        rw [Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one, ← Nat.card_eq_fintype_card,
          card_Irr_eq_card_of_isMulCommutative]

theorem cfInner_self_primeTIres [Fintype ↥K] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) :
    cfInner (h.primeTIres σ j) (h.primeTIres σ j) = 1 := by
  have : Fintype ↑(Irr ↥W₁) := Fintype.ofFinite _
  have hcf : h.primeTIirr σ (principalIrr ↥W₁) j ∈ classFun L :=
    Irr_subset_classFun (h.primeTIirr_principal_left_mem_Irr hσ j)
  have hrec := cfInner_indClassFun K (h.primeTIres σ j) hcf
  rw [h.indClassFun_primeTIres hσ, h.cfInner_primeTIrow_primeTIirr hσ] at hrec
  rw [primeTIres_def]
  exact hrec.symm

theorem primeTIres_mem_Irr (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) : h.primeTIres σ j ∈ Irr ↥K := by
  have : Fintype ↥K := Fintype.ofFinite _
  exact mem_Irr_resClassFun_of_cfInner_self_eq_one K
    (h.primeTIirr_principal_left_mem_Irr hσ j) (h.cfInner_self_primeTIres hσ j)

theorem primeTIres_injective (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {j k : Irr ↥W₂}
    (hjk : h.primeTIres σ j = h.primeTIres σ k) : j = k := by
  have : Fintype ↑(Irr ↥W₁) := Fintype.ofFinite _
  by_contra hne
  have hrow : h.primeTIrow σ j = h.primeTIrow σ k := by
    rw [← h.indClassFun_primeTIres hσ, ← h.indClassFun_primeTIres hσ, hjk]
  have h1 := h.cfInner_primeTIrow_primeTIirr hσ k
  rw [← hrow, h.cfInner_primeTIrow_primeTIirr_of_ne hσ hne] at h1
  exact zero_ne_one h1

theorem primeTIres_principal (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) : h.primeTIres σ (principalIrr ↥W₂) = 1 := by
  rw [primeTIres_def, h.primeTIirr_principal hσ, resClassFun_one]

end Fintype

end IsPrimeCyclicTIHyp

end CFSG.FeitThompson
