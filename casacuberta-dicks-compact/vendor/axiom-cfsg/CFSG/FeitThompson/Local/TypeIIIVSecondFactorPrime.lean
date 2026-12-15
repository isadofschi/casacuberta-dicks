/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TypeIIIVSecondFactorPrime.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaComplementStructure
import CFSG.FeitThompson.Local.KappaDerivedComplement
import CFSG.FeitThompson.Local.KappaFixedSubgroupDerivedAndHall
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.PConfigurationKappaFactors
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.LocalTypesConjugationInvariant
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
import CFSG.FeitThompson.OddOrder.PTypeClausesIndependentOfComplement
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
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
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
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
public import Mathlib.GroupTheory.GroupAction.Ring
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
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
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
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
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
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Monotonicity.Lemmas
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G] [Finite G] {M E R W₁ W₂ : Subgroup G}

private theorem conj_smul_eq_map_conj_aux {X : Type*} [Group X] (g : X) (S : Subgroup X) :
    MulAut.conj g • S = S.map (MulAut.conj g : X →* X) := by
  rw [Subgroup.pointwise_smul_def]
  rfl

theorem exists_mem_commutator_map_conj_eq_of_sigmaCore_complement
    (hc : IsWitnessedPConfiguration M E W₁ W₂)
    (hHS : (hallCore ↥M).map M.subtype = sigmaCore M)
    (hsup : sigmaCore M ⊔ R = (⁅M, M⁆ : Subgroup G))
    (hdisj : Disjoint (sigmaCore M) R)
    (hsolv : Group.IsSolvable ↥(⁅M, M⁆ : Subgroup G)) :
    ∃ g ∈ (⁅M, M⁆ : Subgroup G), R.map (MulAut.conj g : G →* G) = E := by
  have := hsolv
  have hRle : R ≤ (⁅M, M⁆ : Subgroup G) := by rw [← hsup]; exact le_sup_right
  have hsemi : FreeCore.IsInternalSemidirectProduct (⁅M, M⁆ : Subgroup G) (sigmaCore M) R :=
    ⟨hsup, (Subgroup.commutator_le_self M).trans (le_normalizer_sigmaCore M), hdisj⟩
  have hcardM' : Nat.card ↥(⁅M, M⁆ : Subgroup G) = Nat.card ↥(sigmaCore M) * Nat.card ↥R :=
    hsemi.natCard_eq_mul
  have hcardE : Nat.card ↥(⁅M, M⁆ : Subgroup G) = Nat.card ↥(sigmaCore M) * Nat.card ↥E := by
    rw [hc.natCard_commutator_eq, hHS]
  have hRE : Nat.card ↥R = Nat.card ↥E :=
    Nat.eq_of_mul_eq_mul_left Nat.card_pos (hcardM'.symm.trans hcardE)
  have hEhall : IsHallSubgroup ((Nat.card ↥E).primeFactors : Set ℕ)
      (E.subgroupOf (⁅M, M⁆ : Subgroup G)) := hc.isHallSubgroup_subgroupOf_E rfl
  have hRcard : Nat.card ↥(R.subgroupOf (⁅M, M⁆ : Subgroup G)) = Nat.card ↥E := by
    rw [natCard_subgroupOf hRle, hRE]
  have hidx : (R.subgroupOf (⁅M, M⁆ : Subgroup G)).index = Nat.card ↥(sigmaCore M) := by
    have h := Subgroup.card_mul_index (R.subgroupOf (⁅M, M⁆ : Subgroup G))
    rw [hRcard, hcardE, mul_comm (Nat.card ↥(sigmaCore M))] at h
    exact Nat.eq_of_mul_eq_mul_left Nat.card_pos h
  have hRhall : IsHallSubgroup ((Nat.card ↥E).primeFactors : Set ℕ)
      (R.subgroupOf (⁅M, M⁆ : Subgroup G)) := by
    have hdisjpf := hc.coprime_natCard_hallCore_natCard_E.disjoint_primeFactors
    rw [hHS] at hdisjpf
    refine isHallSubgroup_iff.2 ⟨?_, ?_⟩
    · rw [isPiNumber_iff, hRcard]
      exact fun p hp => by simpa using hp
    · rw [isPiNumber_iff, hidx]
      intro p hp
      simp only [Set.mem_compl_iff, Finset.mem_coe]
      exact Finset.disjoint_left.1 hdisjpf hp
  obtain ⟨x, hx⟩ := exists_conj_smul_eq_of_isHallSubgroup hRhall hEhall
  refine ⟨(x : G), x.2, ?_⟩
  have h := congrArg (Subgroup.map (⁅M, M⁆ : Subgroup G).subtype) hx
  rwa [conj_smul_eq_map_conj_aux, map_subtype_map_conj,
    Subgroup.map_subgroupOf_eq_of_le hRle,
    Subgroup.map_subgroupOf_eq_of_le hc.le_commutator_E] at h

omit [Finite G] in
theorem normalizer_le_of_map_conj_eq {A B C : Subgroup G} {g : G} (hgC : g ∈ C)
    (hmap : A.map (MulAut.conj g : G →* G) = B) (h : normalizer (B : Set G) ≤ C) :
    normalizer (A : Set G) ≤ C := by
  intro x hx
  have h1 : MulAut.conj g x ∈ normalizer (B : Set G) := by
    rw [← hmap, ← map_normalizer_coe (MulAut.conj g) A]
    exact Subgroup.mem_map_of_mem _ hx
  simpa [MulAut.conj_apply, mul_assoc] using
    C.mul_mem (C.mul_mem (C.inv_mem hgC) (h h1)) hgC

end CFSG.FeitThompson

end

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

theorem FPF_type_iii_v_second_factor_prime
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_local_p_nontrivial_U_case.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_prime_overgroup_intersection.{u}) :
    _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u} := by
  intro G _ _ hG M U W₁ W₂ hM htype hc
  have hsimple := hG.simple
  have _fin : Finite G := Finite.of_fintype G
  have hMsolv : Group.IsSolvable ↥M := hG.solvable M hM.1
  have hM'solv : Group.IsSolvable ↥(⁅M, M⁆ : Subgroup G) :=
    Group.isSolvable_of_isSolvable_injective
      (Subgroup.inclusion_injective (Subgroup.commutator_le_self M))
  have hambFBG : IsFBGAmbient G := ⟨hG.odd, hsimple, hG.nonabelian, hG.solvable⟩
  have hamb03 : IsAmbient G := ⟨hG.odd, hsimple, hG.nonabelian, hG.solvable⟩
  have hamb04 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd, hsimple, hG.nonabelian, hG.solvable⟩
  obtain ⟨hκ, hW₁hall, hW₂eq⟩ :=
    FNI_p_configuration_kappa_factors h₂ h₃ G hamb04 M U W₁ W₂ hM hc
  obtain ⟨K, R, hKM, -, hKhall, hRM, hsd1, hsd2, -, hifK⟩ :=
    FBG_kappa_complement_structure h₂ h₃ h₅ G hambFBG M hM
  have hKpi : IsHallPiOf (kappaPrimes M) K M :=
    isHallPiOf_of_isHallSubgroup_subgroupOf hKM (isHallSubgroup_iff_isHallPiSubgroup.2 hKhall)
  have hKbot : K ≠ ⊥ := (h₃ G hamb03 M K hM hκ hKpi).1
  obtain ⟨-, hnormR, -, -⟩ := hifK hKbot
  have hsetupK : IsKappaSetup G M K (cent (sigmaCore M) (K : Set G))
      (K ⊔ cent (sigmaCore M) (K : Set G)) :=
    { ambient := hamb03
      isCoatom := hM
      kappa_nonempty := hκ
      isHall_K := hKpi
      A_eq := rfl
      Z_eq := rfl }
  have hderived : (⁅M, M⁆ : Subgroup G) = sigmaCore M ⊔ R :=
    (FNI_kappa_derived_complement h₂ h₃ G M K _ _ hsetupK).2.2 R
      (isSemidirect_of_isInternalSemidirectProduct hsd1)
      (isSemidirect_of_isInternalSemidirectProduct hsd2)
  have hdisjSR : Disjoint (sigmaCore M) R :=
    hsd1.disjoint.mono_right (le_sup_left : R ≤ R ⊔ K)
  have hRbot : R = ⊥ := by
    by_contra hRne
    have hlocal : IsLocalKappaSetup M K R :=
      { isCoatom := hM
        le_M_K := hKM
        hall_K := hKhall
        le_M_U := hRM
        le_normalizer_U := hsd2.right_le_normalizer
        semidirect_M := hsd1
        semidirect_UK := hsd2 }
    obtain ⟨-, -, -, hHS⟩ := h₁ G hambFBG M K R hlocal hKbot hRne
    have hHS' : (hallCore ↥M).map M.subtype = sigmaCore M := hHS
    rcases htype with htype | htype | htype
    ·
      obtain ⟨-, -, -, hnorm⟩ := htype.clauses_of_isWitnessedPConfiguration hMsolv hc
      obtain ⟨g, hg, hgR⟩ := exists_mem_commutator_map_conj_eq_of_sigmaCore_complement hc hHS'
        hderived.symm hdisjSR hM'solv
      exact hnormR (normalizer_le_of_map_conj_eq (Subgroup.commutator_le_self M hg) hgR hnorm)
    ·
      obtain ⟨-, -, hnorm⟩ := htype.clauses_of_isWitnessedPConfiguration hMsolv hc
      obtain ⟨g, hg, hgR⟩ := exists_mem_commutator_map_conj_eq_of_sigmaCore_complement hc hHS'
        hderived.symm hdisjSR hM'solv
      exact hnormR (normalizer_le_of_map_conj_eq (Subgroup.commutator_le_self M hg) hgR hnorm)
    ·
      obtain ⟨hU, -⟩ := htype.clauses_of_isWitnessedPConfiguration hMsolv hc
      have hM'S : (⁅M, M⁆ : Subgroup G) = sigmaCore M := by
        rw [← hc.sup_hallCore_E, hU, sup_bot_eq, hHS']
      have hRS : R ≤ sigmaCore M := by
        rw [← hM'S, hderived]; exact le_sup_right
      exact hRne (le_bot_iff.1 (le_trans (le_inf hRS le_rfl) (disjoint_iff.1 hdisjSR).le))
  have hM'S : (⁅M, M⁆ : Subgroup G) = sigmaCore M := by rw [hderived, hRbot, sup_bot_eq]
  have hW₁pi : IsHallPiOf (kappaPrimes M) W₁ M :=
    isHallPiOf_of_isHallSubgroup_subgroupOf hc.le_M_W₁
      (isHallSubgroup_iff_isHallPiSubgroup.2 hW₁hall)
  have hsetupW : IsKappaSetup G M W₁ (cent (sigmaCore M) (W₁ : Set G))
      (W₁ ⊔ cent (sigmaCore M) (W₁ : Set G)) :=
    { ambient := hamb03
      isCoatom := hM
      kappa_nonempty := hκ
      isHall_K := hW₁pi
      A_eq := rfl
      Z_eq := rfl }
  have hsemiW : IsSemidirect M (sigmaCore M) W₁ := by
    refine ⟨sigmaCore_le M, hc.le_M_W₁, le_normalizer_sigmaCore M, ?_, ?_⟩
    · rw [← hM'S]; exact hc.sup_commutator_W₁
    · rw [← disjoint_iff]
      exact hc.disjoint_commutator_W₁.mono_left (hM'S ▸ le_rfl)
  obtain ⟨-, -, hAprime, -⟩ := h₄ G M W₁ _ _ hsetupW hsemiW
  rwa [show cent (sigmaCore M) (W₁ : Set G) = W₂ from hW₂eq] at hAprime

end

end CFSG.FeitThompson.Proofs
