/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/PrincipalCyclicTIAxisOddSum.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CyclicTIAxesNonrealConjugatePairs
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
import CFSG.FeitThompson.Representations.CyclicTILinearCharIntegralCoprime
public import CFSG.FeitThompson.Representations.CyclicTITwoColumnHalfSelection
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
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

open scoped ComplexConjugate

theorem even_sum_of_involutive_of_ne {ι : Type*} {s : Finset ι} {n : ι → ℤ} {τ : ι → ι}
    (hmem : ∀ a ∈ s, τ a ∈ s) (hinv : ∀ a ∈ s, τ (τ a) = a) (hne : ∀ a ∈ s, τ a ≠ a)
    (hval : ∀ a ∈ s, n (τ a) = n a) : Even (∑ a ∈ s, n a) := by
  have key : ((∑ a ∈ s, n a : ℤ) : ZMod 2) = 0 := by
    push_cast
    refine Finset.sum_involution (fun a _ => τ a) (fun a ha => ?_) (fun a ha _ => hne a ha)
      hmem hinv
    rw [hval a ha, ← two_mul, show ((2 : ZMod 2)) = 0 from by decide, zero_mul]
  exact even_iff_two_dvd.mpr (by exact_mod_cast (ZMod.intCast_zmod_eq_zero_iff_dvd _ 2).mp key)

variable {G : Type*} [Group G] {W W1 W2 : Subgroup G}

namespace IsCyclicTIPair

theorem prodCharHom_val (hW : IsCyclicTIPair W W1 W2) (ψ₁ : ↥W1 →* ℂˣ) (ψ₂ : ↥W2 →* ℂˣ)
    (x : ↥W) : ((hW.prodCharHom ψ₁ ψ₂ x : ℂ)) =
      (ψ₁ (hW.mulEquivProd.symm x).1 : ℂ) * (ψ₂ (hW.mulEquivProd.symm x).2 : ℂ) :=
  (congrFun (hW.prodChar_coe_coe ψ₁ ψ₂) x).symm.trans (hW.prodChar_apply _ _ x)

variable [Fintype G] [Fintype ↥W] {σ : classFun ↥W →ₗ[ℂ] classFun G}

theorem exists_int_prodCharEta_row (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {g : G}
    (hg : (orderOf g).Coprime (Nat.card ↥W1)) (i : Irr ↥W1) :
    ∃ n : ℤ, hW.prodCharEta σ i (principalIrr ↥W2) g = (n : ℂ) := by
  have hfin := hW.finite_left
  have hcomm := hW.isMulCommutative_left
  obtain ⟨ψ, hψ⟩ := exists_monoidHom_coe_eq_of_mem_Irr i.2
  have hbasis : linearCharClassFun (hW.prodCharHom ψ 1)
      = hW.basisProdIrr (i, principalIrr ↥W2) := by
    refine Subtype.ext ?_
    rw [coe_linearCharClassFun, coe_basisProdIrr_apply, coe_principalIrr, ← hψ]
    funext x
    rw [hW.prodCharHom_val ψ 1 x, hW.prodChar_apply]
    simp
  have hw : ∀ x : ↥W, (hW.prodCharHom ψ 1) x ^ Nat.card ↥W1 = 1 := by
    intro x
    have hp : (ψ ((hW.mulEquivProd.symm x).1)) ^ Nat.card ↥W1 = 1 := by
      rw [← map_pow, pow_card_eq_one', map_one]
    refine Units.val_eq_one.mp ?_
    rw [Units.val_pow_eq_pow_val, hW.prodCharHom_val ψ 1 x]
    simp only [MonoidHom.one_apply, Units.val_one, mul_one, ← Units.val_pow_eq_pow_val, hp]
  obtain ⟨n, hn⟩ := exists_int_apply_linearCharClassFun hW hσ (hW.prodCharHom ψ 1)
    hW.odd_natCard_left.pos hw hg
  refine ⟨n, ?_⟩
  have he : hW.prodCharEta σ i (principalIrr ↥W2) g
      = (σ (linearCharClassFun (hW.prodCharHom ψ 1)) : G → ℂ) g := by
    rw [hbasis, prodCharEta_eq_coe_apply]
  rw [he, hn]

theorem exists_odd_int_prodCharEtaColSum (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {g : G} (hg : (orderOf g).Coprime (Nat.card ↥W1)) :
    ∃ m : ℤ, Odd m ∧ hW.prodCharEtaColSum σ (principalIrr ↥W2) g = (m : ℂ) := by
  classical
  have hfin := hW.finite_left
  have : Fintype (Irr ↥W1) := Fintype.ofFinite _
  choose n hn using hW.exists_int_prodCharEta_row hσ hg
  have h0 : n (principalIrr ↥W1) = 1 := by
    have h1 := hn (principalIrr ↥W1)
    rw [hW.prodCharEta_principal hσ, Pi.one_apply] at h1
    exact_mod_cast h1.symm
  have hstar : ∀ i : Irr ↥W1, n (starIrr i) = n i := by
    intro i
    have hc := congrFun (hW.conj_prodCharEta_row hσ (k := starIrr i) (coe_starIrr_eq i)) g
    rw [hn i, hn (starIrr i)] at hc
    simp only [map_intCast] at hc
    exact_mod_cast hc.symm
  refine ⟨∑ i : Irr ↥W1, n i, ?_, ?_⟩
  ·
    have hsplit : ∑ i : Irr ↥W1, n i
        = n (principalIrr ↥W1) + ∑ i ∈ Finset.univ.erase (principalIrr ↥W1), n i :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ _)).symm
    have heven : Even (∑ i ∈ Finset.univ.erase (principalIrr ↥W1), n i) := by
      refine even_sum_of_involutive_of_ne (τ := starIrr) (fun a ha => ?_) (fun a _ => ?_)
        (fun a ha => ?_) fun a _ => hstar a
      · exact Finset.mem_erase.2
          ⟨starIrr_ne_principalIrr (Finset.mem_erase.1 ha).1, Finset.mem_univ _⟩
      · exact starIrr_starIrr a
      · exact starIrr_ne_self hW.odd_natCard_left (Finset.mem_erase.1 ha).1
    obtain ⟨k, hk⟩ := heven
    exact ⟨k, by rw [hsplit, h0, hk]; ring⟩
  · rw [hW.prodCharEtaColSum_eq_sum, Finset.sum_apply]
    push_cast
    exact Finset.sum_congr rfl fun i _ => hn i

theorem exists_odd_int_sum_prodCharEta_row [Fintype (Irr ↥W1)] (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {g : G} (hg : (orderOf g).Coprime (Nat.card ↥W1)) :
    ∃ m : ℤ, Odd m ∧ ∑ i : Irr ↥W1, hW.prodCharEta σ i (principalIrr ↥W2) g = (m : ℂ) := by
  obtain ⟨m, hodd, hm⟩ := hW.exists_odd_int_prodCharEtaColSum hσ hg
  refine ⟨m, hodd, ?_⟩
  rwa [hW.prodCharEtaColSum_eq_sum, Finset.sum_apply] at hm

theorem one_le_norm_prodCharEtaColSum (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {g : G} (hg : (orderOf g).Coprime (Nat.card ↥W1)) :
    1 ≤ ‖hW.prodCharEtaColSum σ (principalIrr ↥W2) g‖ := by
  obtain ⟨m, hodd, hm⟩ := hW.exists_odd_int_prodCharEtaColSum hσ hg
  have hm0 : m ≠ 0 := by rintro rfl; simp at hodd
  rw [hm, Complex.norm_intCast]
  exact_mod_cast Int.one_le_abs hm0

theorem prodCharEtaColSum_ne_zero (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) {g : G} (hg : (orderOf g).Coprime (Nat.card ↥W1)) :
    hW.prodCharEtaColSum σ (principalIrr ↥W2) g ≠ 0 := by
  intro he
  have h := hW.one_le_norm_prodCharEtaColSum hσ hg
  rw [he, norm_zero] at h
  exact absurd h (by norm_num)

end IsCyclicTIPair

end CFSG.FeitThompson
