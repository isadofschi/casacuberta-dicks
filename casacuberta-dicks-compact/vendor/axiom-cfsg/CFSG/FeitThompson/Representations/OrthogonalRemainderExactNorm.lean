/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/OrthogonalRemainderExactNorm.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.DadeBetaIntegralDegreeZero
public import CFSG.FeitThompson.Representations.DadeBetaProjectionIntegralParameter
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.DisjointAntirealBlocksOrthogonal
public import CFSG.FeitThompson.Representations.IrreducibleCharacterOrthogonality
public import CFSG.FeitThompson.Representations.NormalInducedFamilyWeightedNorm
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.ProjectionCoefficientsDistinctFamilies
import CFSG.FeitThompson.Representations.RealBridgeRemainderProjectionBound
public import CFSG.FeitThompson.Representations.UnitInnerProductSignedPair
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
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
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

namespace NormalInducedFamily

open ComplexConjugate
open CrossFamilyProjection (coherentImage coherentImage_apply)
open NormalInducedWeightedNorm (weightedCoherentSum weightedCoherentSum_apply)

theorem cfInner_self_add_of_cfInner_eq_zero {X : Type*} [Fintype X] {u v : X → ℂ}
    (huv : cfInner u v = 0) (hvu : cfInner v u = 0) :
    cfInner (u + v) (u + v) = cfInner u u + cfInner v v := by
  rw [cfInner_add_left, cfInner_add_right, cfInner_add_right, huv, hvu]
  ring

variable {G : Type*} [Group G] [Fintype G] {L : Subgroup G} [Fintype ↥L] {A : Set G}
  {R : G → Subgroup G} {H : Subgroup ↥L} [H.Normal] {ι : Type*} [Fintype ι] {ξ : ι → (↥L → ℂ)}
  {τ : charSpanZero (Set.range ξ) →+ virtualChars G}
  {ν : Submodule.span ℤ (Set.range ξ) →+ virtualChars G} {k₀ : ι}

variable (hD : IsDadeData L A R)
  (hA : A = (fun x : ↥L => (x : G)) '' ((H : Set ↥L) \ {1}))
  (hS : Set.range ξ = indFam H (Irr ↥H \ {1}))
  (hinj : Function.Injective ξ)
  (hν : IsCoherentWith (Set.range ξ) τ ν)
  (hτ : ∀ (f : charSpanZero (Set.range ξ)) (F : dadeDomain L A),
    (f : ↥L → ℂ) = (F : ↥L → ℂ) → (τ f : G → ℂ) = ((dadeMap hD F : classFun G) : G → ℂ))
  (hζIrr : ξ k₀ ∈ Irr ↥L) (hζ1 : ξ k₀ 1 = (H.index : ℂ))

include hD hA hS hinj hν hτ hζIrr hζ1 in
theorem cfInner_dadeBetaRemainder_weightedCoherentSum (hS2 : (Set.range ξ).Nontrivial) :
    cfInner (dadeBetaRemainder A R H ξ ν k₀) (weightedCoherentSum ξ ν (H.index : ℂ)) = 0 := by
  rw [weightedCoherentSum_apply, cfInner_sum_right]
  refine Finset.sum_eq_zero fun l _ => ?_
  rw [cfInner_smul_right,
    cfInner_dadeBetaRemainder_coherentImage hD hA hS hinj hν hτ hζIrr hζ1 hS2 l, mul_zero]

include hD hA hS hinj hν hτ hζIrr hζ1 in
theorem cfInner_self_dadeBetaRemainder (hS2 : (Set.range ξ).Nontrivial) :
    cfInner (dadeBetaRemainder A R H ξ ν k₀) (dadeBetaRemainder A R H ξ ν k₀)
      = (H.index : ℂ) - 1 + 2 * dadeBetaCoeff A R H ξ ν k₀
        - dadeBetaCoeff A R H ξ ν k₀ ^ 2 * (((Nat.card ↥H : ℂ) - 1) / (H.index : ℂ)) := by
  classical
  set a := dadeBetaCoeff A R H ξ ν k₀ with ha
  set Q := weightedCoherentSum ξ ν (H.index : ℂ) with hQdef
  set z := coherentImage ξ ν k₀ with hzdef
  set Γ := dadeBetaRemainder A R H ξ ν k₀ with hΓdef
  have hζS : ξ k₀ ∈ indFam H (Irr ↥H \ {1}) := hS ▸ Set.mem_range_self k₀
  have hac : conj a = a := by
    obtain ⟨n, hn⟩ := exists_int_dadeBetaCoeff hD hA hS hζ1
    rw [ha, hn]; simp
  have hone := cfInner_coherentImage_one hD hA hS hν hτ hζIrr hζ1 hS2
  have h1z : cfInner (1 : G → ℂ) z = 0 := by rw [← conj_cfInner, hzdef, hone k₀, map_zero]
  have hz1 : cfInner z (1 : G → ℂ) = 0 := hone k₀
  have hQ1 : cfInner Q (1 : G → ℂ) = 0 := cfInner_weightedCoherentSum_one hone
  have h1Q : cfInner (1 : G → ℂ) Q = 0 := by rw [← conj_cfInner, hQ1, map_zero]
  have hzz : cfInner z z = 1 := by
    rw [hzdef, NormalInducedWeightedNorm.cfInner_coherentImage_eq_ite H hinj hS hν k₀ k₀,
      ite_eq_left rfl, cfInner_self_of_mem_Irr hζIrr]
  have hQz : cfInner Q z = 1 :=
    NormalInducedWeightedNorm.cfInner_weightedCoherentSum_coherentImage_of_apply_one_eq H hinj hS
      hν hζ1
  have hzQ : cfInner z Q = 1 := by rw [← conj_cfInner, hQz]; simp
  have hQQ : cfInner Q Q = ((Nat.card ↥H : ℂ) - 1) / (H.index : ℂ) :=
    NormalInducedWeightedNorm.cfInner_self_weightedCoherentSum H hinj hS hν
  have h11 : cfInner (1 : G → ℂ) (1 : G → ℂ) = 1 := cfInner_one_one
  have hΓz : cfInner Γ z = 0 :=
    cfInner_dadeBetaRemainder_coherentImage hD hA hS hinj hν hτ hζIrr hζ1 hS2 k₀
  have hΓQ : cfInner Γ Q = 0 :=
    cfInner_dadeBetaRemainder_weightedCoherentSum hD hA hS hinj hν hτ hζIrr hζ1 hS2
  have hΓ1 : cfInner Γ (1 : G → ℂ) = 0 :=
    cfInner_dadeBetaRemainder_one hD hA hS hν hτ hζIrr hζ1 hS2
  have hΓW : cfInner Γ ((1 : G → ℂ) - z + a • Q) = 0 := by
    rw [cfInner_add_right, cfInner_sub_right, cfInner_smul_right, hΓ1, hΓz, hΓQ]; ring
  have hWΓ : cfInner ((1 : G → ℂ) - z + a • Q) Γ = 0 := by
    rw [← conj_cfInner, hΓW, map_zero]
  have hWW : cfInner ((1 : G → ℂ) - z + a • Q) ((1 : G → ℂ) - z + a • Q)
      = 2 - 2 * a + a ^ 2 * (((Nat.card ↥H : ℂ) - 1) / (H.index : ℂ)) := by
    simp only [cfInner_add_left, cfInner_add_right, cfInner_sub_left, cfInner_sub_right,
      cfInner_smul_left, cfInner_smul_right, h11, h1z, hz1, hQ1, h1Q, hzz, hQz, hzQ, hQQ, hac]
    ring
  have hββ : cfInner (dadeBeta A R H (ξ k₀)) (dadeBeta A R H (ξ k₀)) = (H.index : ℂ) + 1 :=
    cfInner_self_dadeBeta hD hA hζS hζ1 hζIrr
  rw [dadeBeta_eq_add_dadeBetaRemainder,
    cfInner_self_add_of_cfInner_eq_zero hWΓ hΓW, hWW] at hββ
  linear_combination hββ

end NormalInducedFamily

end CFSG.FeitThompson
