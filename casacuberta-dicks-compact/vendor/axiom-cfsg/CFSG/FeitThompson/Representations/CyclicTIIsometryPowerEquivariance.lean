/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/CyclicTIIsometryPowerEquivariance.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CoprimePowerPermutesIrreducibles
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
import CFSG.FeitThompson.Representations.CyclicTIIsometryUnique
import CFSG.FeitThompson.Representations.InductionCoprimePowerCommutes
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.PowerOperationsPreserveVirtualChars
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

variable {G : Type*} [Group G] {W W1 W2 : Subgroup G} {k b : ℕ}

@[simp]
theorem classFun.powOpₗ_principalClassFun (X : Type*) [Group X] (k : ℕ) :
    classFun.powOpₗ X k (principalClassFun X) = principalClassFun X :=
  Subtype.ext <| by rw [classFun.coe_powOpₗ_apply, coe_principalClassFun, powOp_one_fun]

theorem classFun.powOpₗ_powOpₗ_eq_self [Finite G] (hkb : k * b ≡ 1 [MOD Nat.card G])
    (f : classFun G) : classFun.powOpₗ G b (classFun.powOpₗ G k f) = f :=
  Subtype.ext <| by
    rw [classFun.coe_powOpₗ_apply, classFun.coe_powOpₗ_apply, powOp_powOp_eq_self hkb]

theorem classFun.powOpₗ_powOpₗ_eq_self' [Finite G] (hkb : k * b ≡ 1 [MOD Nat.card G])
    (f : classFun G) : classFun.powOpₗ G k (classFun.powOpₗ G b f) = f :=
  classFun.powOpₗ_powOpₗ_eq_self (mul_comm k b ▸ hkb) f

theorem pow_mem_cyclicTIDiff_iff (hk : (Nat.card G).Coprime k) {x : G} (hx : x ∈ W) :
    x ^ k ∈ cyclicTIDiff W W1 W2 ↔ x ∈ cyclicTIDiff W W1 W2 := by
  simp only [mem_cyclicTIDiff]
  rw [pow_mem_iff_of_coprime_natCard W1 hk, pow_mem_iff_of_coprime_natCard W2 hk]
  simp [W.pow_mem hx, hx]

variable [Fintype G] [Fintype W] {σ : classFun ↥W →ₗ[ℂ] classFun G}

theorem IsCyclicTIIsometry.powOpₗ_comp (hσ : IsCyclicTIIsometry W W1 W2 σ)
    (hk1 : 1 ≤ k) (hk : k.Coprime (Nat.card G)) (hb1 : 1 ≤ b)
    (hkb : k * b ≡ 1 [MOD Nat.card G]) :
    IsCyclicTIIsometry W W1 W2
      ((classFun.powOpₗ G b).comp (σ.comp (classFun.powOpₗ ↥W k))) := by
  have hkW : k.Coprime (Nat.card ↥W) :=
    Nat.Coprime.coprime_dvd_right (Subgroup.card_subgroup_dvd_card W) hk
  have hb : b.Coprime (Nat.card G) := coprime_right_of_mul_modEq_one hkb
  constructor
  ·
    intro f h
    simp only [LinearMap.comp_apply]
    rw [cfInner_powOpₗ_powOpₗ hb, hσ.inner_eq, cfInner_powOpₗ_powOpₗ hkW]
  ·
    intro f hf
    simp only [LinearMap.comp_apply, classFun.coe_powOpₗ_apply]
    refine mem_virtualChars_of_mem_span_Irr (powOp_mem_span_Irr hb1 ?_)
    refine mem_span_Irr_of_mem_virtualChars (hσ.map_virtualChars _ ?_)
    rw [classFun.coe_powOpₗ_apply]
    exact mem_virtualChars_of_mem_span_Irr
      (powOp_mem_span_Irr hk1 (mem_span_Irr_of_mem_virtualChars hf))
  ·
    simp only [LinearMap.comp_apply]
    rw [classFun.powOpₗ_principalClassFun, hσ.map_principalClassFun,
      classFun.powOpₗ_principalClassFun]
  ·
    intro f hf
    simp only [LinearMap.comp_apply, classFun.coe_powOpₗ_apply]
    have hvan : ∀ x : ↥W, (x : G) ∉ cyclicTIDiff W W1 W2 →
        (classFun.powOpₗ ↥W k f : ↥W → ℂ) x = 0 := by
      intro x hx
      rw [classFun.coe_powOpₗ_apply, powOp_apply]
      refine hf _ fun hmem => hx ?_
      rw [SubgroupClass.coe_pow] at hmem
      exact (pow_mem_cyclicTIDiff_iff hk.symm x.2).1 hmem
    rw [hσ.eq_indClassFun _ hvan, classFun.coe_powOpₗ_apply,
      ← powOp_indClassFun W hk.symm, powOp_powOp_eq_self hkb]

theorem IsCyclicTIIsometry.apply_powOpₗ (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) (hk1 : 1 ≤ k) (hk : k.Coprime (Nat.card G))
    (f : classFun ↥W) :
    σ (classFun.powOpₗ ↥W k f) = classFun.powOpₗ G k (σ f) := by
  obtain ⟨b, hb1, hkb⟩ := exists_one_le_mul_modEq_one (G := G) hk1 hk
  have heq := hσ.apply_eq_of_isCyclicTIIsometry hW (hσ.powOpₗ_comp hk1 hk hb1 hkb) f
  simp only [LinearMap.comp_apply] at heq
  rw [heq, classFun.powOpₗ_powOpₗ_eq_self' hkb]

theorem IsCyclicTIIsometry.comp_powOpₗ (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) (hk1 : 1 ≤ k) (hk : k.Coprime (Nat.card G)) :
    σ.comp (classFun.powOpₗ ↥W k) = (classFun.powOpₗ G k).comp σ :=
  LinearMap.ext fun f => hσ.apply_powOpₗ hW hk1 hk f

theorem IsCyclicTIIsometry.coe_apply_powOpₗ (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) (hk1 : 1 ≤ k) (hk : k.Coprime (Nat.card G))
    (f : classFun ↥W) :
    (σ (classFun.powOpₗ ↥W k f) : G → ℂ) = powOp k (σ f : G → ℂ) := by
  rw [hσ.apply_powOpₗ hW hk1 hk f, classFun.coe_powOpₗ_apply]

theorem IsCyclicTIIsometry.apply_powOpₗ_apply (hW : IsCyclicTIPair W W1 W2)
    (hσ : IsCyclicTIIsometry W W1 W2 σ) (hk1 : 1 ≤ k) (hk : k.Coprime (Nat.card G))
    (f : classFun ↥W) (x : G) :
    (σ (classFun.powOpₗ ↥W k f) : G → ℂ) x = (σ f : G → ℂ) (x ^ k) := by
  rw [hσ.coe_apply_powOpₗ hW hk1 hk f, powOp_apply]

end CFSG.FeitThompson
