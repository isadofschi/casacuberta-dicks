/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/CyclicTILinearCharIntegralCoprime.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
import CFSG.FeitThompson.Foundations.CyclotomicIntegerFactorization
public import CFSG.FeitThompson.Representations.AbelianGroupIrreducibleCharacters
import CFSG.FeitThompson.Representations.CentralScalarInductionDegreeSum
import CFSG.FeitThompson.Representations.CharacterConstantOnCyclicGeneratorsInteger
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoprimePowerPermutesIrreducibles
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
import CFSG.FeitThompson.Representations.CyclicTIIsometryPowerEquivariance
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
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
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Niven
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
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
public import Mathlib.RingTheory.SimpleModule.Isotypic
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

theorem exists_one_le_coprime_modEq_modEq_one {N m M a : ℕ} (hN : N ≠ 0) (hm : m ≠ 0)
    (hM : M ≠ 0) (hNm : N.Coprime m) (ha : a.Coprime N) :
    ∃ k : ℕ, 1 ≤ k ∧ k.Coprime M ∧ k ≡ a [MOD N] ∧ k ≡ 1 [MOD m] := by
  classical
  set S : Finset ℕ := {p ∈ M.primeFactors | ¬ p ∣ N ∧ ¬ p ∣ m} with hS
  set R : ℕ := ∏ p ∈ S, p with hRdef
  have hR0 : R ≠ 0 := Finset.prod_ne_zero_iff.2 fun p hp =>
    (Nat.prime_of_mem_primeFactors (Finset.mem_filter.1 hp).1).pos.ne'
  have hRN : R.Coprime N := Nat.Coprime.prod_left fun p hp =>
    (Nat.prime_of_mem_primeFactors (Finset.mem_filter.1 hp).1).coprime_iff_not_dvd.2
      (Finset.mem_filter.1 hp).2.1
  have hNmR : N.Coprime (m * R) := Nat.Coprime.mul_right hNm hRN.symm
  obtain ⟨k₀, h1, h2⟩ := Nat.chineseRemainder hNmR a 1
  have hc : 0 < N * (m * R) := Nat.pos_of_ne_zero (by simp [hN, hm, hR0])
  have hmodN : k₀ + N * (m * R) ≡ a [MOD N] := by
    have h : k₀ + N * (m * R) ≡ k₀ + 0 [MOD N] :=
      Nat.ModEq.add_left k₀ ((Nat.modEq_zero_iff_dvd).2 (Dvd.intro _ rfl))
    simpa using h.trans h1
  have hmodmR : k₀ + N * (m * R) ≡ 1 [MOD m * R] := by
    have h : k₀ + N * (m * R) ≡ k₀ + 0 [MOD m * R] :=
      Nat.ModEq.add_left k₀ ((Nat.modEq_zero_iff_dvd).2 (Dvd.intro_left _ rfl))
    simpa using h.trans h2
  refine ⟨k₀ + N * (m * R), by omega, ?_, hmodN, hmodmR.of_dvd (Dvd.intro R rfl)⟩
  refine Nat.coprime_of_dvd fun p hp hpk hpM => ?_
  have hpk0 : k₀ + N * (m * R) ≡ 0 [MOD p] := (Nat.modEq_zero_iff_dvd).2 hpk
  have key : p ∣ N ∨ p ∣ m * R := by
    by_cases hpN : p ∣ N
    · exact Or.inl hpN
    by_cases hpm : p ∣ m
    · exact Or.inr (hpm.mul_right R)
    refine Or.inr (Dvd.dvd.mul_left ?_ m)
    exact Finset.dvd_prod_of_mem id (Finset.mem_filter.2 ⟨Nat.mem_primeFactors.2 ⟨hp, hpM, hM⟩,
      hpN, hpm⟩)
  rcases key with hpN | hpmR
  · have h4 : (0 : ℕ) ≡ a [MOD p] := (hpk0.symm).trans (hmodN.of_dvd hpN)
    have hpa : p ∣ a := (Nat.modEq_zero_iff_dvd).1 h4.symm
    exact hp.one_lt.ne' (Nat.dvd_one.1 (ha ▸ Nat.dvd_gcd hpa hpN))
  · have h4 : (0 : ℕ) ≡ 1 [MOD p] := (hpk0.symm).trans (hmodmR.of_dvd hpmR)
    exact hp.one_lt.ne' (Nat.dvd_one.1 ((Nat.modEq_zero_iff_dvd).1 h4.symm))

def linearCharClassFun {X : Type*} [Group X] (w : X →* ℂˣ) : classFun X :=
  ⟨fun x => (w x : ℂ), Irr_subset_classFun (monoidHom_mem_Irr ((Units.coeHom ℂ).comp w))⟩

@[simp]
theorem coe_linearCharClassFun {X : Type*} [Group X] (w : X →* ℂˣ) :
    (linearCharClassFun w : X → ℂ) = fun x => (w x : ℂ) := (rfl)

@[simp]
theorem linearCharClassFun_apply {X : Type*} [Group X] (w : X →* ℂˣ) (x : X) :
    (linearCharClassFun w : X → ℂ) x = (w x : ℂ) := (rfl)

theorem linearCharClassFun_mem_Irr {X : Type*} [Group X] (w : X →* ℂˣ) :
    (linearCharClassFun w : X → ℂ) ∈ Irr X :=
  monoidHom_mem_Irr ((Units.coeHom ℂ).comp w)

theorem linearCharClassFun_mem_virtualChars {X : Type*} [Group X] (w : X →* ℂˣ) :
    (linearCharClassFun w : X → ℂ) ∈ virtualChars X :=
  mem_virtualChars_of_mem_span_Irr (Submodule.subset_span (linearCharClassFun_mem_Irr w))

theorem coe_linearCharClassFun_eq_linearCharFun {A : Type*} [CommGroup A] (w : A →* ℂˣ) :
    (linearCharClassFun w : A → ℂ) = linearCharFun w :=
  funext fun x => (linearCharFun_apply w x).symm

theorem powOpₗ_linearCharClassFun {X : Type*} [Group X] {w : X →* ℂˣ} {m k : ℕ}
    (hw : ∀ x : X, w x ^ m = 1) (hk : k ≡ 1 [MOD m]) (hk1 : 1 ≤ k) :
    classFun.powOpₗ X k (linearCharClassFun w) = linearCharClassFun w := by
  obtain ⟨t, ht⟩ : m ∣ k - 1 := (Nat.modEq_iff_dvd' hk1).1 hk.symm
  refine Subtype.ext (funext fun x => ?_)
  rw [classFun.coe_powOpₗ_apply, coe_linearCharClassFun, powOp_apply]
  have hkk : k = 1 + m * t := by omega
  rw [hkk, map_pow, pow_add, pow_one, pow_mul, hw x, one_pow, mul_one]

variable {G : Type*} [Group G] [Fintype G] {W W1 W2 : Subgroup G} [Fintype W]
  {σ : classFun ↥W →ₗ[ℂ] classFun G}

theorem exists_int_apply_linearCharClassFun (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) (w : ↥W →* ℂˣ) {m : ℕ} (hm1 : 1 ≤ m)
    (hw : ∀ x : ↥W, w x ^ m = 1) {g : G} (hgm : (orderOf g).Coprime m) :
    ∃ n : ℤ, (σ (linearCharClassFun w) : G → ℂ) g = n := by
  have hspan : (σ (linearCharClassFun w) : G → ℂ) ∈ Submodule.span ℤ (Irr G) :=
    mem_span_Irr_of_mem_virtualChars
      (hσ.map_virtualChars _ (linearCharClassFun_mem_virtualChars w))
  refine exists_int_apply_of_apply_pow_eq hspan g fun a ha => ?_
  obtain ⟨ha1, haN, haco⟩ := mem_coprimeIndices.1 ha
  obtain ⟨k, hk1, hkG, hkN, hkm⟩ := exists_one_le_coprime_modEq_modEq_one
    (isOfFinOrder_of_finite g).orderOf_pos.ne' (by omega) (Nat.card_pos (α := G)).ne' hgm haco
  have hga : g ^ k = g ^ a := pow_eq_pow_iff_modEq.2 hkN
  have hkey := hσ.apply_powOpₗ_apply hW hk1 hkG (linearCharClassFun w) g
  rw [powOpₗ_linearCharClassFun hw hkm hk1] at hkey
  rw [← hga]
  exact hkey.symm

end CFSG.FeitThompson
