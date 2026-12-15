/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/ScalarCoreDetectingFamilyCoherentAxis.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.KernelFilteredIrreducibleCharacters
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
public import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
public import CFSG.FeitThompson.Local.CoprimeActionNonnilpotentFixedSection
public import CFSG.FeitThompson.Representations.ClassFunctionInductionTransitivity
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
public import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FreeCentralSectionInducedLayerIrreducible
public import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
public import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.FrobeniusReciprocityClassFunctions
public import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
public import CFSG.FeitThompson.Representations.InducedIrreducibleNormOrbitFormula
public import CFSG.FeitThompson.Representations.InvariantDetectingCharsQuotientDegree
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalRestrictionSingleConstituentOrbit
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegree
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeCount
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeSupport
public import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
public import CFSG.FeitThompson.Representations.SolvableFrobeniusKernelInducedIndexDegree
public import CFSG.FeitThompson.Representations.TwoCoordinateWeightKernelIntersections
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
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
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Topology.Sheaves.Init

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

namespace ScalarCoordinateSystem

open SemidirectProduct

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent

open NormalInduction (conjClassFun)

variable {p q : ℕ} [Fact p.Prime] {V U : Type*} [AddCommGroup V] [Module (ZMod p) V] [Group U]
  (S : ScalarCoordinateSystem p q V U) [Finite U]

theorem exists_mem_axisWeightFinset_of_apply_one_eq {a : ℕ}
    (hinf : ∀ i j : Fin q, i ≠ j → a < (S.lineCentralizer i ⊓ S.lineCentralizer j).index)
    {θ : S.grp → ℂ} (hθ : θ ∈ Irr S.grp)
    (hker : ¬ (S.base : Set S.grp) ⊆ charValueKernel θ) (hdeg : θ 1 = (a : ℂ)) :
    ∃ i, θ ∈ S.axisWeightFinset i := by
  classical
  have : Finite V := S.finite_of_finite_line
  obtain ⟨e, he, -, hres⟩ := exists_pos_resClassFun_eq_nsmul_sum (N := S.base) hθ
  set T := resConstituents S.base θ with hT
  have hval : ∀ x : S.base, θ (x : S.grp) = (e : ℂ) * ∑ lam ∈ T, lam x := by
    intro x
    have h := congrFun hres x
    rw [resClassFun_apply] at h
    rw [h]
    simp [Finset.sum_apply]
  have hone : ∀ lam ∈ T, lam (1 : S.base) = 1 := fun lam hl =>
    S.apply_one_eq_one_of_mem_Irr_base (resConstituents_subset_Irr (Finset.mem_coe.2 hl))
  have hdeg' : e * T.card = a := by
    have h := hval 1
    rw [Subgroup.coe_one, Finset.sum_congr rfl hone, hdeg] at h
    simp only [Finset.sum_const, nsmul_eq_mul, mul_one] at h
    exact_mod_cast h.symm
  obtain ⟨lam, hlamT, x₀, hx₀⟩ : ∃ lam ∈ T, ∃ x : S.base, lam x ≠ 1 := by
    by_contra hprinc
    push Not at hprinc
    refine hker fun g hg => ?_
    have hconst : ∀ x : S.base, θ (x : S.grp) = (e : ℂ) * (T.card : ℂ) := by
      intro x
      rw [hval x, Finset.sum_congr rfl fun lam hl => hprinc lam hl x]
      simp
    rw [mem_charValueKernel]
    calc θ g = θ ((⟨g, hg⟩ : S.base) : S.grp) := rfl
      _ = (e : ℂ) * (T.card : ℂ) := hconst _
      _ = θ ((1 : S.base) : S.grp) := (hconst 1).symm
      _ = θ 1 := by rw [Subgroup.coe_one]
  have hlamIrr : lam ∈ Irr S.base := (mem_resConstituents.1 hlamT).1
  obtain ⟨χ, rfl⟩ := S.exists_baseChar_eq hlamIrr
  have hexne : ∃ y : Multiplicative V, χ y ≠ 1 := by
    refine ⟨S.baseEquiv.symm x₀, fun hcon => hx₀ ?_⟩
    have h := S.baseChar_apply χ (S.baseEquiv.symm x₀)
    rw [← S.baseEquiv_apply, MulEquiv.apply_symm_apply, hcon] at h
    simpa using h
  obtain ⟨i, v, hvline, hvne⟩ : ∃ i, ∃ v ∈ S.line i, χ (Multiplicative.ofAdd v) ≠ 1 := by
    by_contra hall
    push Not at hall
    obtain ⟨y, hy⟩ := hexne
    exact hy (S.forall_apply_eq_one χ hall (Multiplicative.toAdd y))
  set I := inertiaGroup S.base (S.baseChar χ) with hI
  have hbaseI : S.base ≤ I := le_inertiaGroup S.base (Irr_subset_classFun hlamIrr)
  have hWle : ∀ k, ∀ w ∈ S.line k, χ (Multiplicative.ofAdd w) ≠ 1 →
      I.map (rightHom : S.grp →* U) ≤ S.lineCentralizer k := by
    intro k w hwline hwne
    rintro z ⟨g, hgI, rfl⟩
    have hinr : (inr (rightHom g) : S.grp) ∈ I := by
      have hg : (inl g.left : S.grp) * inr g.right = g := inl_left_mul_inr_right g
      have h1 : (inl g.left : S.grp) ∈ I := hbaseI (S.inl_mem_base _)
      have h2 : (inr g.right : S.grp) = (inl g.left)⁻¹ * g := eq_inv_mul_of_mul_eq hg
      rw [rightHom_eq_right, h2]
      exact I.mul_mem (I.inv_mem h1) hgI
    have hfix : conjClassFun S.base (inr (rightHom g)) (S.baseChar χ) = S.baseChar χ :=
      mem_inertiaGroup.1 hinr
    have hkey : χ (Multiplicative.ofAdd (S.act (rightHom g)⁻¹ w))
        = χ (Multiplicative.ofAdd w) := by
      refine Units.ext ?_
      have h := congrFun hfix (S.baseHom (Multiplicative.ofAdd w))
      rw [S.conjClassFun_inr_apply _ (rightHom g) (Multiplicative.ofAdd w),
        S.mulAutHom_apply, S.baseChar_apply, S.baseChar_apply] at h
      exact h
    have hinv : (rightHom g)⁻¹ ∈ S.lineCentralizer k :=
      S.mem_lineCentralizer_of_apply_eq χ hwline hwne hkey
    simpa using (S.lineCentralizer k).inv_mem hinv
  have hindex : (I.map (rightHom : S.grp →* U)).index = I.index := by
    refine Subgroup.index_map_eq I rightHom_surjective ?_
    rw [← range_inl_eq_ker_rightHom, ← S.base_eq_range_inl]
    exact hbaseI
  have hcard : I.index = T.card := by
    rw [Subgroup.index_eq_card, hI]
    exact natCard_quotient_inertiaGroup_eq_card hθ hlamT
  have hTpos : 0 < T.card := Finset.card_pos.2 ⟨_, hlamT⟩
  refine ⟨i, (S.mem_axisWeightFinset_iff_baseChar).2 ⟨hθ, χ, isAxisChar_of ⟨v, hvline, hvne⟩
    fun j hj w hw => ?_, hlamT⟩⟩
  by_contra hwne
  have hle : I.map (rightHom : S.grp →* U) ≤ S.lineCentralizer i ⊓ S.lineCentralizer j :=
    le_inf (hWle i v hvline hvne) (hWle j w hw hwne)
  have hdvd := Subgroup.index_dvd_of_le hle
  rw [hindex, hcard] at hdvd
  have h1 := Nat.le_of_dvd hTpos hdvd
  have h2 := hinf i j (Ne.symm hj)
  have h3 : T.card ≤ a := by
    rw [← hdeg']; exact Nat.le_mul_of_pos_left _ he
  omega

end ScalarCoordinateSystem

namespace ScalarAxis

open SemidirectProduct

universe u

variable {p q : ℕ} [Fact p.Prime] {V U B : Type u} [AddCommGroup V] [Module (ZMod p) V]
  [Group U] [Group B]

namespace AxisSystem

variable (S : AxisSystem p q V U B) [Finite U]

theorem indClassFun_pushChar_mem_Irr {θ : S.scalar.grp → ℂ} (hθ : θ ∈ S.axisIrr) :
    indClassFun S.core (S.pushChar θ) ∈ Irr S.amb := by
  obtain ⟨-, i, hi⟩ := (S.mem_axisIrr_iff).1 hθ
  exact indClassFun_mem_Irr_of_inertiaGroup_eq (S.pushChar_mem_Irr (S.axisIrr_subset_Irr hθ))
    (S.inertiaGroup_pushChar_eq_core hi)

theorem exists_axisIrr_transversal_covering :
    ∃ T : Finset (S.scalar.grp → ℂ), (∀ θ ∈ T, θ ∈ S.axisIrr) ∧
      (∀ θ ∈ T, ∀ ψ ∈ T, indClassFun S.core (S.pushChar θ)
        = indClassFun S.core (S.pushChar ψ) → θ = ψ) ∧
      (∀ θ ∈ S.axisIrr, ∃ ψ ∈ T, indClassFun S.core (S.pushChar ψ)
        = indClassFun S.core (S.pushChar θ)) ∧
      T.card * S.a ^ 2 = (p - 1) * (commutator U).index := by
  classical
  have hfin : S.axisFamily.Finite := S.axisFamily_finite
  have hcard : hfin.toFinset.card = Nat.card S.axisFamily := by
    rw [← Set.ncard_eq_toFinset_card S.axisFamily hfin]
    rfl
  have hchoice : ∀ f ∈ hfin.toFinset, ∃ θ, θ ∈ S.axisIrr ∧
      indClassFun S.core (S.pushChar θ) = f := fun f hf =>
    (S.mem_axisFamily).1 (hfin.mem_toFinset.1 hf)
  choose! g hg1 hg2 using hchoice
  refine ⟨hfin.toFinset.image g, ?_, ?_, ?_, ?_⟩
  · intro θ hθ
    obtain ⟨f, hf, rfl⟩ := Finset.mem_image.1 hθ
    exact hg1 f hf
  · intro θ hθ ψ hψ h
    obtain ⟨f, hf, rfl⟩ := Finset.mem_image.1 hθ
    obtain ⟨f', hf', rfl⟩ := Finset.mem_image.1 hψ
    rw [hg2 f hf, hg2 f' hf'] at h
    rw [h]
  · intro θ hθ
    have hf : indClassFun S.core (S.pushChar θ) ∈ hfin.toFinset :=
      hfin.mem_toFinset.2 (S.indClassFun_mem_axisFamily hθ)
    exact ⟨g _, Finset.mem_image_of_mem g hf, hg2 _ hf⟩
  · rw [Finset.card_image_of_injOn, hcard]
    · exact S.natCard_axisFamily_mul_sq
    · intro f hf f' hf' h
      rw [← hg2 f hf, ← hg2 f' hf', h]

theorem exists_axisIrr_transversal :
    ∃ T : Finset (S.scalar.grp → ℂ), (∀ θ ∈ T, θ ∈ S.axisIrr) ∧
      (∀ θ ∈ T, ∀ ψ ∈ T, indClassFun S.core (S.pushChar θ)
        = indClassFun S.core (S.pushChar ψ) → θ = ψ) ∧
      T.card * S.a ^ 2 = (p - 1) * (commutator U).index := by
  obtain ⟨T, h1, h2, -, h4⟩ := S.exists_axisIrr_transversal_covering
  exact ⟨T, h1, h2, h4⟩

theorem exists_apply_inl_ne_of_mem_axisIrr {θ : S.scalar.grp → ℂ} (hθ : θ ∈ S.axisIrr) :
    ∃ v : Multiplicative V, θ (inl v) ≠ θ 1 := by
  obtain ⟨y, hy, hyker⟩ := Set.not_subset.1 (S.not_subset_charValueKernel_of_mem_axisIrr hθ)
  have hy2 : y ∈ S.scalar.base := SetLike.mem_coe.1 hy
  refine ⟨S.scalar.baseEquiv.symm ⟨y, hy2⟩, fun h => hyker (mem_charValueKernel.2 ?_)⟩
  have hcoe : ((S.scalar.baseHom (S.scalar.baseEquiv.symm ⟨y, hy2⟩) : S.scalar.grp)) = y := by
    rw [← S.scalar.baseEquiv_apply, MulEquiv.apply_symm_apply]
  rw [← hcoe, S.scalar.coe_baseHom_apply, h]

section Transport

variable {M : Type u} [Group M] {Kbar : Subgroup M} (e : S.amb ≃* M)
  (hK : Subgroup.map (e : S.amb →* M) S.core = Kbar)

noncomputable def grpMulEquivOfIso : S.scalar.grp ≃* ↥Kbar :=
  S.coreMulEquiv.trans ((MulEquiv.subgroupMap e S.core).trans (MulEquiv.subgroupCongr hK))

omit [Finite U] in
@[simp] theorem coe_grpMulEquivOfIso_apply (x : S.scalar.grp) :
    ((S.grpMulEquivOfIso e hK x : ↥Kbar) : M) = e (inl x) := by
  change ((MulEquiv.subgroupCongr hK (MulEquiv.subgroupMap e S.core (S.coreMulEquiv x))) : M) = _
  rw [MulEquiv.subgroupCongr_apply]
  change e ((S.coreMulEquiv x : S.amb)) = _
  rw [S.coe_coreMulEquiv_apply]

omit [Finite U] in
theorem grpMulEquivOfIso_symm_eq {x : S.scalar.grp} {y : ↥Kbar} (h : (y : M) = e (inl x)) :
    (S.grpMulEquivOfIso e hK).symm y = x := by
  refine (MulEquiv.symm_apply_eq _).2 (Subtype.ext ?_).symm
  rw [h, S.coe_grpMulEquivOfIso_apply e hK]

omit [Finite U] in
include hK in
theorem mem_core_iff_mem_Kbar (z : S.amb) : z ∈ S.core ↔ e z ∈ Kbar := by
  refine ⟨fun hz => hK ▸ ⟨z, hz, rfl⟩, fun hz => ?_⟩
  rw [← hK] at hz
  obtain ⟨w, hw, hwz⟩ := hz
  rwa [show z = w from e.injective hwz.symm]

noncomputable def transportChar (θ : S.scalar.grp → ℂ) : ↥Kbar → ℂ :=
  θ ∘ (S.grpMulEquivOfIso e hK).symm

omit [Finite U] in
theorem transportChar_apply (θ : S.scalar.grp → ℂ) {x : S.scalar.grp} {y : ↥Kbar}
    (h : (y : M) = e (inl x)) : S.transportChar e hK θ y = θ x := by
  rw [transportChar, Function.comp_apply, S.grpMulEquivOfIso_symm_eq e hK h]

omit [Finite U] in
@[simp] theorem transportChar_one (θ : S.scalar.grp → ℂ) : S.transportChar e hK θ 1 = θ 1 := by
  rw [transportChar, Function.comp_apply, map_one]

omit [Finite U] in
theorem transportChar_mem_Irr {θ : S.scalar.grp → ℂ} (hθ : θ ∈ Irr S.scalar.grp) :
    S.transportChar e hK θ ∈ Irr ↥Kbar :=
  FrobeniusInduction.mem_Irr_comp_mulEquiv hθ (S.grpMulEquivOfIso e hK).symm

omit [Finite U] in
theorem transportChar_injective : Function.Injective (S.transportChar e hK) := fun θ ψ h =>
  funext fun x => by
    have h2 := congrFun h (S.grpMulEquivOfIso e hK x)
    rwa [transportChar, transportChar, Function.comp_apply, Function.comp_apply,
      MulEquiv.symm_apply_apply] at h2

theorem indClassFun_transportChar_comp [Fintype M] (θ : S.scalar.grp → ℂ) :
    indClassFun Kbar (S.transportChar e hK θ) ∘ e = indClassFun S.core (S.pushChar θ) := by
  refine indClassFun_comp_mulEquiv e (S.mem_core_iff_mem_Kbar e hK) ?_
  intro x y hxy
  rw [S.transportChar_apply e hK θ (x := S.coreMulEquiv.symm x)
      (by rw [hxy]; congr 1; rw [← S.coe_coreMulEquiv_apply, MulEquiv.apply_symm_apply]),
    ← S.pushChar_apply θ (S.coreMulEquiv.symm x), MulEquiv.apply_symm_apply]

theorem indClassFun_transportChar_mem_Irr [Fintype M] {θ : S.scalar.grp → ℂ}
    (hθ : θ ∈ S.axisIrr) : indClassFun Kbar (S.transportChar e hK θ) ∈ Irr M := by
  have h := S.indClassFun_pushChar_mem_Irr hθ
  rw [← S.indClassFun_transportChar_comp e hK θ] at h
  have h2 := FrobeniusInduction.mem_Irr_comp_mulEquiv h e.symm
  rwa [show (indClassFun Kbar (S.transportChar e hK θ) ∘ e) ∘ e.symm
    = indClassFun Kbar (S.transportChar e hK θ) from funext fun _ => by simp] at h2

end Transport

end AxisSystem

end ScalarAxis

end CFSG.FeitThompson
