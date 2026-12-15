/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/InducedFamilyIrreducibleRowOrthogonal.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.CyclicTIIsometryMixedSetValues
import CFSG.FeitThompson.Representations.DisjointAntirealBlocksOrthogonal
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
public import CFSG.FeitThompson.Representations.IrreducibleCharacterOrthogonality
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
public import CFSG.FeitThompson.Representations.LocalCharacterRowsRestrictIrreducibly
public import CFSG.FeitThompson.Representations.NormalCoreCharacterVanishing
import CFSG.FeitThompson.Representations.NormalInducedCharactersOrthogonal
import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.PrimeTILocalTransporterTISet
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

namespace IsPrimeCyclicTIHyp

variable [Fintype L] [Fintype ↥(W₁ ⊔ W₂)]

theorem cfInner_primeTIirr_primeTIrow [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    cfInner (h.primeTIirr σ i j) (h.primeTIrow σ j) = 1 := by
  classical
  rw [primeTIrow_def, cfInner_sum_right, Finset.sum_eq_single_of_mem i (Finset.mem_univ i)
    (fun k _ hki => by rw [h.cfInner_primeTIirr hσ, ite_eq_right (by simp [Ne.symm hki])]),
    h.cfInner_primeTIirr hσ, ite_eq_left ⟨rfl, rfl⟩]

theorem primeTIrow_mem_indFam [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) (j : Irr ↥W₂) :
    h.primeTIrow σ j ∈ indFam K (Irr ↥K) := by
  rw [← h.indClassFun_primeTIres hσ j]
  exact indClassFun_mem_indFam K (h.primeTIres_mem_Irr hσ j)

theorem ne_primeTIirr_of_mem_indFam (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {ζ : L → ℂ}
    (hζS : ζ ∈ indFam K (Irr ↥K)) (hζ : ζ ∈ Irr L) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    ζ ≠ h.primeTIirr σ i j := by
  have : Fintype ↑(Irr ↥W₁) := Fintype.ofFinite _
  have hnormal := h.normal
  intro hEq
  have h1 : cfInner ζ (h.primeTIrow σ j) = 1 := by
    rw [hEq]; exact h.cfInner_primeTIirr_primeTIrow hσ i j
  by_cases hne : ζ = h.primeTIrow σ j
  ·
    have hnorm := h.cfInner_self_primeTIrow hσ j
    rw [← hne, cfInner_self_of_mem_Irr hζ] at hnorm
    exact h.left_ne_bot (Subgroup.card_eq_one.1 (by exact_mod_cast hnorm.symm))
  · rw [NormalInducedFamily.cfInner_eq_zero_of_mem_indFam K hζS
      (h.primeTIrow_mem_indFam hσ j) hne] at h1
    exact zero_ne_one h1

theorem cfInner_primeTIirr_eq_zero_of_mem_indFam (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {ζ : L → ℂ}
    (hζS : ζ ∈ indFam K (Irr ↥K)) (hζ : ζ ∈ Irr L) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    cfInner ζ (h.primeTIirr σ i j) = 0 :=
  cfInner_eq_zero_of_mem_Irr hζ (h.primeTIirr_mem_Irr hσ i j)
    (h.ne_primeTIirr_of_mem_indFam hσ hζS hζ i j)

theorem cfInner_primeTIrow_eq_zero_of_mem_indFam [Fintype ↑(Irr ↥W₁)]
    (h : IsPrimeCyclicTIHyp K W₁ W₂) (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {ζ : L → ℂ}
    (hζS : ζ ∈ indFam K (Irr ↥K)) (hζ : ζ ∈ Irr L) (j : Irr ↥W₂) :
    cfInner ζ (h.primeTIrow σ j) = 0 := by
  rw [primeTIrow_def, cfInner_sum_right]
  exact Finset.sum_eq_zero fun i _ => h.cfInner_primeTIirr_eq_zero_of_mem_indFam hσ hζS hζ i j

theorem cfInner_primeTIirr_eq_zero (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {ζ : L → ℂ}
    (hζS : ζ ∈ indFam K (Irr ↥K \ {1})) (hζ : ζ ∈ Irr L)
    (_hζ1 : ζ 1 = (Nat.card ↥W₁ : ℂ)) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    cfInner ζ (h.primeTIirr σ i j) = 0 :=
  h.cfInner_primeTIirr_eq_zero_of_mem_indFam hσ (indFam_mono K (fun _ (hθ : _ ∈ Irr ↥K \ {1}) => hθ.1) hζS) hζ i j

theorem cfInner_primeTIrow_eq_zero [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {ζ : L → ℂ}
    (hζS : ζ ∈ indFam K (Irr ↥K \ {1})) (hζ : ζ ∈ Irr L)
    (_hζ1 : ζ 1 = (Nat.card ↥W₁ : ℂ)) (j : Irr ↥W₂) :
    cfInner ζ (h.primeTIrow σ j) = 0 :=
  h.cfInner_primeTIrow_eq_zero_of_mem_indFam hσ (indFam_mono K (fun _ (hθ : _ ∈ Irr ↥K \ {1}) => hθ.1) hζS) hζ j

theorem isOrthogonal_primeTIirr (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {ζ : L → ℂ}
    (hζS : ζ ∈ indFam K (Irr ↥K \ {1})) (hζ : ζ ∈ Irr L)
    (hζ1 : ζ 1 = (Nat.card ↥W₁ : ℂ)) (i : Irr ↥W₁) (j : Irr ↥W₂) :
    IsOrthogonal ζ (h.primeTIirr σ i j) :=
  isOrthogonal_iff.2 (h.cfInner_primeTIirr_eq_zero hσ hζS hζ hζ1 i j)

theorem isOrthogonal_primeTIrow [Fintype ↑(Irr ↥W₁)] (h : IsPrimeCyclicTIHyp K W₁ W₂)
    (hσ : IsCyclicTIIsometry (W₁ ⊔ W₂) W₁ W₂ σ) {ζ : L → ℂ}
    (hζS : ζ ∈ indFam K (Irr ↥K \ {1})) (hζ : ζ ∈ Irr L)
    (hζ1 : ζ 1 = (Nat.card ↥W₁ : ℂ)) (j : Irr ↥W₂) :
    IsOrthogonal ζ (h.primeTIrow σ j) :=
  isOrthogonal_iff.2 (h.cfInner_primeTIrow_eq_zero hσ hζS hζ hζ1 j)

end IsPrimeCyclicTIHyp

end CFSG.FeitThompson
