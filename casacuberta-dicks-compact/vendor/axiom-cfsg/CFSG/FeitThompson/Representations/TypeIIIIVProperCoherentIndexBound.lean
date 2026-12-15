/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeIIIIVProperCoherentIndexBound.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.WeightedSubcoherenceBlockData
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.SolvableDerivedKernelCommutators
import CFSG.FeitThompson.Local.TypeIIIIVChiefData
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
public import CFSG.FeitThompson.Representations.CentralSectionThresholdWeightedCoherence
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.LinearTwistCyclicTIIsometry
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.TypeIIIAndIVWeightedNormalFamily
import CFSG.FeitThompson.Representations.TypeIIIIVChiefLayerNoncoherence
public import CFSG.FeitThompson.Representations.WeightedFeitInequalityConjugatePairExtension
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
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
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.NoncommRing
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
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup Pointwise NormalInducedFamily CentralSectionCoherence WeightedFeitExtension
open CFSG.FeitThompson.Prep05

universe u

variable {G : Type*} [Group G] [Finite G] {M U W₁ W₂ H₀ : Subgroup G}

omit [Finite G] in
theorem subgroupOf_lt_subgroupOf {A B : Subgroup G} (hAM : A ≤ M) (hBM : B ≤ M) (h : A < B) :
    A.subgroupOf M < B.subgroupOf M := by
  refine lt_of_le_of_ne (Subgroup.subgroupOf_mono M h.le) fun hcon => h.ne ?_
  have h2 := congrArg (Subgroup.map M.subtype) hcon
  rwa [Subgroup.map_subgroupOf_eq_of_le hAM, Subgroup.map_subgroupOf_eq_of_le hBM] at h2

theorem isMinimalSimpleOdd_of_isMinimalOddSimple {X : Type u} [Group X] [Finite X]
    (hX : CFSG.FeitThompson.Prep06.IsMinimalOddSimple X) : IsMinimalSimpleOdd X :=
  ⟨hX.odd, hX.simple, hX.nonabelian, hX.solvable⟩

omit [Finite G] in
open scoped Classical in
theorem indFamKer_eq_kerLayerIndFam [Fintype G] (M : Subgroup G) (K A : Subgroup ↥M) :
    CFSG.FeitThompson.Prep06.indFamKer M K A = kerLayerIndFam A K := by
  ext f
  rw [CFSG.FeitThompson.Prep06.indFamKer_eq, mem_indFam, mem_kerLayerIndFam]
  constructor
  · rintro ⟨θ, ⟨hnp, hker⟩, rfl⟩
    obtain ⟨hirr, hne⟩ := mem_nonprincipalIrr.1 hnp
    exact ⟨θ, mem_kerLayerIrr.2 ⟨hirr, hker, hne⟩, rfl⟩
  · rintro ⟨θ, hθ, rfl⟩
    obtain ⟨hirr, hker, hne⟩ := mem_kerLayerIrr.1 hθ
    exact ⟨θ, ⟨mem_nonprincipalIrr.2 ⟨hirr, hne⟩, hker⟩, rfl⟩

theorem isCoherent_subTauHom_of_hasCoherentMap {X : Type u} [Group X] [Fintype X]
    {N V₁ V₂ : Subgroup X} [Fintype ↥N] {Sfin : Finset (↥N → ℂ)}
    {tau : (↥N → ℂ) → X → ℂ} {R : (↥N → ℂ) → Finset (X → ℂ)}
    (hc : IsSubcoherent Sfin tau R)
    (htau : ∀ f, tau f = CFSG.FeitThompson.Prep06.dadeTau N V₁ V₂ f)
    {S : Set (↥N → ℂ)} (hUS : S ⊆ ↑Sfin)
    (h : CFSG.FeitThompson.Prep06.HasCoherentMap N V₁ V₂ S) :
    IsCoherent S (subTauHom hc hUS) := by
  obtain ⟨ν, hiso, heq⟩ := h
  refine isCoherent_iff.2 ⟨ν, ⟨fun f g => (hiso f g).trans (cfInner_inst _ _ _ _), fun f => ?_⟩⟩
  refine Subtype.ext ?_
  rw [subTauHom_apply, htau]
  exact heq _ (mem_charSpanZero.1 f.2).2

theorem exists_isCoherentAt_of_isCoherent_subTauHom {X : Type u} [Group X] [Finite X] [Fintype X]
    {N V₁ V₂ : Subgroup X} [Fintype ↥N] {Sfin : Finset (↥N → ℂ)}
    {tau : (↥N → ℂ) → X → ℂ} {R : (↥N → ℂ) → Finset (X → ℂ)}
    (hc : IsSubcoherent Sfin tau R)
    (htau : ∀ f, tau f = CFSG.FeitThompson.Prep06.dadeTau N V₁ V₂ f)
    {S S₀ : Set (↥N → ℂ)} (hUS : S ⊆ ↑Sfin) (hS : S = S₀)
    (h : IsCoherent S (subTauHom hc hUS)) :
    ∃ ν : Submodule.span ℤ S₀ →+ (X → ℂ), IsCoherentAt N S₀ (tauDerived N V₁ V₂) ν := by
  subst hS
  obtain ⟨ν, hν⟩ := isCoherent_iff.1 h
  refine ⟨AddMonoidHom.mk' (fun f => (ν f : X → ℂ)) (fun a b => by simp), ?_, ?_, ?_⟩
  · intro f; exact (ν f).2
  · intro f g
    rw [cfIP_eq_cfInner_of_finite, cfIP_eq_cfInner_of_finite]
    exact (hν.inner_eq f g).trans (cfInner_inst _ _ _ _)
  · intro f hf1
    have hfz : (f : ↥N → ℂ) ∈ charSpanZero S := mem_charSpanZero.2 ⟨f.2, hf1⟩
    have h2 := hν.eq_on_zero ⟨(f : ↥N → ℂ), hfz⟩
    rw [show Submodule.inclusion (charSpanZero_le S) ⟨(f : ↥N → ℂ), hfz⟩ = f from rfl] at h2
    change (ν f : X → ℂ) = _
    rw [h2, subTauHom_apply, htau, tauDerived_eq_dadeTau]

theorem commutator_fittingOf_le_sup
    (hdir : IsInternalDirectProduct (fittingOf M) (hallCoreOf M) (centralizerIn U (hallCoreOf M)))
    (hHH : ⁅hallCoreOf M, hallCoreOf M⁆ ≤ H₀) :
    ⁅(fittingOf M : Subgroup G), (fittingOf M : Subgroup G)⁆
      ≤ H₀ ⊔ centralizerIn U (hallCoreOf M) := by
  rw [Subgroup.commutator_le]
  intro x hx y hy
  have hx' : x ∈ (hallCoreOf M : Set G) * (centralizerIn U (hallCoreOf M) : Set G) := by
    rw [← hdir.coe_eq_mul]; exact hx
  have hy' : y ∈ (hallCoreOf M : Set G) * (centralizerIn U (hallCoreOf M) : Set G) := by
    rw [← hdir.coe_eq_mul]; exact hy
  obtain ⟨a₁, ha₁, b₁, hb₁, rfl⟩ := hx'
  obtain ⟨a₂, ha₂, b₂, hb₂, rfl⟩ := hy'
  rw [commutatorElement_mul_mul_of_forall_commute (fun _ ha _ hb => hdir.commute ha hb)
    ha₁ ha₂ hb₁ hb₂]
  refine Subgroup.mul_mem _
    (Subgroup.mem_sup_left (hHH (Subgroup.commutator_mem_commutator ha₁ ha₂)))
    (Subgroup.mem_sup_right ?_)
  rw [commutatorElement_def]
  exact mul_mem (mul_mem (mul_mem hb₁ hb₂) (inv_mem hb₁)) (inv_mem hb₂)

theorem index_fittingRaw_eq_mul
    (hsemi₁ : FreeCore.IsInternalSemidirectProduct M (hallCoreOf M) (U ⊔ W₁))
    (hsemi₂ : FreeCore.IsInternalSemidirectProduct (U ⊔ W₁) U W₁)
    (hdir : IsInternalDirectProduct (fittingOf M) (hallCoreOf M)
      (centralizerIn U (hallCoreOf M))) :
    (fittingRaw ↥M).index = Nat.card ↥W₁ * (centralizerIn U (hallCoreOf M)).relIndex U := by
  have hcardF : Nat.card ↥(fittingRaw ↥M) = Nat.card ↥(fittingOf M) := by
    rw [fittingOf_eq]
    exact Nat.card_congr (Subgroup.equivMapOfInjective _ _ M.subtype_injective).toEquiv
  have hcardC : Nat.card ↥(centralizerIn U (hallCoreOf M)) *
      (centralizerIn U (hallCoreOf M)).relIndex U = Nat.card ↥U := by
    have h := Subgroup.card_mul_index ((centralizerIn U (hallCoreOf M)).subgroupOf U)
    rw [Nat.card_congr
      (Subgroup.subgroupOfEquivOfLe (centralizerIn_le U (hallCoreOf M))).toEquiv] at h
    exact h
  have hMcard : Nat.card ↥M = Nat.card ↥(hallCoreOf M) * (Nat.card ↥U * Nat.card ↥W₁) := by
    rw [hsemi₁.natCard_eq_mul, hsemi₂.natCard_eq_mul]
  have hidx := Subgroup.index_mul_card (fittingRaw ↥M)
  rw [hcardF, hdir.card_eq_mul, hMcard] at hidx
  have hkey : (fittingRaw ↥M).index *
      (Nat.card ↥(hallCoreOf M) * Nat.card ↥(centralizerIn U (hallCoreOf M)))
      = (Nat.card ↥W₁ * (centralizerIn U (hallCoreOf M)).relIndex U) *
        (Nat.card ↥(hallCoreOf M) * Nat.card ↥(centralizerIn U (hallCoreOf M))) := by
    rw [hidx, ← hcardC]; ring
  exact Nat.eq_of_mul_eq_mul_right (Nat.mul_pos Nat.card_pos Nat.card_pos) hkey

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson
open CFSG.FeitThompson.Prep05
open CFSG.FeitThompson.NormalInducedFamily
open CFSG.FeitThompson.CentralSectionCoherence
open CFSG.FeitThompson.WeightedFeitExtension

universe u

open scoped Classical in
theorem FPF_type_iii_iv_proper_coherent_index_bound
    (h₁ : Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₂ : Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₃ : Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    Statements.FPF_type_iii_iv_proper_coherent_index_bound.{u} := by
  classical
  intro G _ _ hG M U W₁ W₂ hM htype hc H₀ hH₀norm hH₀ hH₀lt hH₀max N hNnorm hNlt hNcoh
  have hG5 : IsMinimalSimpleOdd G := isMinimalSimpleOdd_of_isMinimalOddSimple hG
  have hsolvM : Group.IsSolvable ↥M := hG5.isSolvable_of_ne_top M hM.1
  have hlayer : IsChiefLayer M H₀ (hallCoreOf M) := by
    refine ⟨hH₀norm, hH₀lt, fun N' hN' hle hle' => ?_⟩
    by_cases h1 : N' = H₀
    · exact Or.inl h1
    by_cases h2 : N' = hallCoreOf M
    · exact Or.inr h2
    exact absurd ⟨lt_of_le_of_ne hle (Ne.symm h1), lt_of_le_of_ne hle' h2⟩ (hH₀max N' hN')
  obtain ⟨-, hq, -, -, -, hUne, hsemi₁, hsemi₂, -, -, -, -, hdir, -, -, hlayers⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_chief_data h₃ G hG5 M U W₁ W₂ hM htype hc _ _ rfl rfl
  obtain ⟨⟨-, hHH, -, -⟩, -, hnormB, -, -, -, -⟩ := hlayers H₀ hH₀ hlayer
  obtain ⟨hchar, hstar, hstarne, horth, htauC, ⟨R, hR, hRR⟩, -⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_weighted_normal_family h₁ h₂ G hG M U W₁ W₂ hM htype hc
      _ rfl
  have hfin :
      (CFSG.FeitThompson.Prep06.indFamNonprincipal M (CFSG.FeitThompson.Prep06.derivedOf M)).Finite := by
    rw [← kerLayerIndFam_bot_eq_indFamNonprincipal M]
    exact finite_kerLayerIndFam
  have hsub := isSubcoherent_of_weighted (M := M) (W₁ := W₁) (W₂ := W₂) hfin
    (fun f hf => ⟨(hchar f hf).1, (hchar f hf).2⟩) hstar hstarne horth htauC hR hRR
  have hStar : (hfin.toFinset : Set (↥M → ℂ))
      = kerLayerIndFam (⊥ : Subgroup ↥M) (CFSG.FeitThompson.Prep06.derivedOf M) := by
    rw [hfin.coe_toFinset, ← subgroupOf_commutator_self M,
      kerLayerIndFam_bot_eq_indFamNonprincipal M, subgroupOf_commutator_self]
  have hSeq : kerLayerIndFam ((H₀ ⊔ centralizerIn U (hallCoreOf M)).subgroupOf M)
      (CFSG.FeitThompson.Prep06.derivedOf M)
      = derivedIndFamKer M (H₀ ⊔ centralizerIn U (hallCoreOf M)) := by
    rw [derivedIndFamKer_eq_kerLayerIndFam M (H₀ ⊔ centralizerIn U (hallCoreOf M)),
      subgroupOf_commutator_self]
    exact kerLayerIndFam_inst _ _ _ _
  set K : Subgroup ↥M := CFSG.FeitThompson.Prep06.derivedOf M with hK
  set A : Subgroup ↥M := N.subgroupOf M with hA
  set B : Subgroup ↥M := (H₀ ⊔ centralizerIn U (hallCoreOf M)).subgroupOf M with hB
  set F : Subgroup ↥M := fittingRaw ↥M with hF
  have hKnormal : K.Normal := by rw [hK, CFSG.FeitThompson.Prep06.derivedOf_eq]; infer_instance
  have hKsolv : Group.IsSolvable ↥K := by
    rw [hK, CFSG.FeitThompson.Prep06.derivedOf_eq]; infer_instance
  have hAnormal : A.Normal := Subgroup.normal_subgroupOf_of_le_normalizer hNnorm
  have hBnormal : B.Normal := Subgroup.normal_subgroupOf_of_le_normalizer hnormB
  have hNM : N ≤ M := hNlt.le.trans (Subgroup.commutator_le_self M)
  have hAK : A < K := by
    rw [hA, hK, ← subgroupOf_commutator_self M]
    exact subgroupOf_lt_subgroupOf hNM (Subgroup.commutator_le_self M) hNlt
  have hBD : B ≤ F := by
    rw [hB, hF, ← subgroupOf_fittingOf M]
    exact Subgroup.subgroupOf_mono M (sup_le_fittingOf hc hsolvM hq hUne hlayer)
  have hCK : F ≤ K := hF ▸ fittingRaw_le_derivedOf hc
  have hcomm : ⁅F, F⁆ ≤ B := by
    rw [hF, hB, ← subgroupOf_fittingOf M]
    exact commutator_subgroupOf_le (commutator_fittingOf_le_sup hdir hHH)
  have hAS : kerLayerIndFam A K ⊆ (hfin.toFinset : Set (↥M → ℂ)) := by
    rw [hStar]; exact kerLayerIndFam_subset_bot _ _
  have hBS : kerLayerIndFam B K ⊆ (hfin.toFinset : Set (↥M → ℂ)) := by
    rw [hStar]; exact kerLayerIndFam_subset_bot _ _
  have hUS : kerLayerIndFam A K ∪ kerLayerIndFam B K ⊆ (hfin.toFinset : Set (↥M → ℂ)) :=
    Set.union_subset hAS hBS
  have hcohA : IsCoherent (kerLayerIndFam A K) (subTauHom hsub hAS) := by
    refine isCoherent_subTauHom_of_hasCoherentMap hsub (fun _ => rfl) hAS ?_
    rw [← indFamKer_eq_kerLayerIndFam M K A]
    exact hNcoh
  have hnB : ¬ IsCoherent (kerLayerIndFam B K) (subTauHom hsub hBS) := by
    intro hcoh
    obtain ⟨ν, hν⟩ := exists_isCoherentAt_of_isCoherent_subTauHom hsub (fun _ => rfl) hBS hSeq hcoh
    exact CFSG.FeitThompson.Proofs.FPF_type_iii_iv_chief_layer_noncoherence h₁ h₂ h₃ G hG5 M U W₁ W₂
      hM htype hc H₀ hH₀ hlayer ⟨ν, hν⟩
  have hbound := le_two_mul_index_mul_sqrt_of_not_isCoherent (D := F) (C := F)
    hsub hAK hBD le_rfl hCK hcomm hAS hBS hUS hcohA hnB
  rw [Subgroup.relIndex_self, Nat.cast_one, Real.sqrt_one, mul_one] at hbound
  rw [hF, index_fittingRaw_eq_mul hsemi₁ hsemi₂ hdir] at hbound
  have hAeq : A.relIndex K = N.relIndex (⁅M, M⁆ : Subgroup G) := by
    rw [hA, hK, ← subgroupOf_commutator_self M,
      Subgroup.relIndex_subgroupOf (Subgroup.commutator_le_self M)]
  rw [hAeq] at hbound
  push_cast at hbound
  have hcast : ((N.relIndex (⁅M, M⁆ : Subgroup G) : ℝ))
      ≤ ((2 * Nat.card ↥W₁ * (centralizerIn U (hallCoreOf M)).relIndex U + 1 : ℕ) : ℝ) := by
    push_cast
    linarith
  exact Nat.cast_le.1 hcast

end CFSG.FeitThompson.Proofs
