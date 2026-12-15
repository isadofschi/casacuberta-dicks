/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TauOneLineRegularSylowCentralizerBound.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
public import CFSG.FeitThompson.Foundations.ProductSubgroupsCardinality
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AlphaSigmaPrimeSeparation
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaCoreHallQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.BetaSubgroupNormalizerInMaximal
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CriticalRegularComplementFixedPoints
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.GlobalMaximalPlaneGeometry
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerConstrained
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NilpotentDerivedQuotientSylowNormalizer
import CFSG.FeitThompson.Local.NormalComplementDerivedIntersection
import CFSG.FeitThompson.Local.NormalPlaneElementCentralizerIndex
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerComplementNoncentral
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TauOnePrimeCentralizerInclusion
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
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
public import Mathlib.Data.Nat.GCD.BigOperators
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
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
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
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup Pointwise

universe u

theorem map_subgroupOf_subgroupOfEquivOfLe {G : Type*} [Group G] {K H A : Subgroup G}
    (hHK : H ≤ K) :
    ((A.subgroupOf K).subgroupOf (H.subgroupOf K)).map
        (Subgroup.subgroupOfEquivOfLe hHK).toMonoidHom = A.subgroupOf H := by
  ext y
  simp only [Subgroup.mem_map, Subgroup.mem_subgroupOf, MulEquiv.coe_toMonoidHom]
  constructor
  · rintro ⟨x, hx, rfl⟩
    simpa [Subgroup.subgroupOfEquivOfLe] using hx
  · intro hy
    refine ⟨(Subgroup.subgroupOfEquivOfLe hHK).symm y, ?_, by simp⟩
    simpa [Subgroup.mem_subgroupOf] using hy

theorem FBG_tau_one_fixed_core_transfer
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u})
    (h₃ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_tau_one_fixed_core_transfer.{u} := by
  intro G _ _ hG M L hM hL hnc p hp hpM hpL P hPML hPcard q hq hqp Q hQS hQne hPQ hQcent hQL r hr
    hrβL hrC
  have _i : Finite G := Finite.of_fintype G
  have _i2 := hG.isSimpleGroup
  have hsolvM : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  have _i3 := hsolvM
  have hconj : ∀ g : G, MulAut.conj g • M ≠ L := by
    intro g hgl
    refine hnc g⁻¹ ?_
    rw [← hgl]
    simp [CFSG.FeitThompson.conjSubgroup, conj_smul_eq_map_conj]
  obtain ⟨-, -, hpσM, -, hpM'⟩ := mem_tau1Primes_iff.mp hpM
  obtain ⟨-, -, hpσL, -, -⟩ := mem_tau1Primes_iff.mp hpL
  have hrσL : r ∈ sigmaPrimes L :=
    betaPrimes_subset_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hL hrβL
  have hpr : p ≠ r := fun h => hpσL (h ▸ hrσL)
  have hdisj := disjoint_sigmaPrimes_alphaPrimes_of_not_conj hG.not_isMulCommutative
    hG.odd_natCard hG.isSolvable_of_ne_top hM hL hconj
  have hrσM : r ∉ sigmaPrimes M := fun hrM =>
    Set.disjoint_left.mp hdisj hrM (betaPrimes_subset_alphaPrimes hrβL)
  have hrβM : r ∉ betaPrimes ↥M := fun h =>
    hrσM (betaPrimes_subset_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hM h)
  have hrD : ¬ r ∣ Nat.card ↥(betaCore M) := fun hdvd =>
    hrβM (isPiSubgroup_iff.mp (isPiSubgroup_betaCore M) r
      (Nat.mem_primeFactors.2 ⟨hr, hdvd, Nat.card_pos.ne'⟩))
  obtain ⟨hHallM, -, hSM⟩ := h₁ G hG M hM
  have hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M) := hHallM.2
  have hG6 : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    { odd := hG.odd_natCard
      simple := hG.isSimpleGroup
      nonabelian := hG.not_isMulCommutative
      solvable := hG.isSolvable_of_ne_top }
  have hQM : Q ≤ M := hQS.1
  have hQcard : Nat.card ↥Q = q ^ (Nat.card ↥M).factorization q := hQS.2
  have hPM : P ≤ M := hPML.trans inf_le_left
  have _i4 : Group.IsSolvable ↥P := isSolvable_of_le_of_isSolvable hPM hsolvM
  have _i5 : Group.IsSolvable ↥Q := isSolvable_of_le_of_isSolvable hQM hsolvM
  have hcopPQ : (Nat.card ↥P).Coprime (Nat.card ↥Q) := by
    rw [hPcard, hQcard]
    exact Nat.Coprime.pow_right _ ((Nat.coprime_primes hp hq).2 (Ne.symm hqp))
  have hQcomm : Q ≤ (⁅M, M⁆ : Subgroup G) :=
    (le_commutator_of_coprime_of_inf_centralizer_eq_bot hPQ hcopPQ hQcent).trans
      (Subgroup.commutator_mono hQM hPM)
  have hBM' : betaCore M ≤ (⁅M, M⁆ : Subgroup G) := betaCore_le_commutator hG6 hM hSM
  have hNorm := normal_subgroupOf_betaCore_commutator hG6 hM hSM
  have _i6 := hNorm
  have hnil0 : Group.IsNilpotent
      (↥(⁅M, M⁆ : Subgroup G) ⧸ (betaCore M).subgroupOf (⁅M, M⁆ : Subgroup G)) :=
    Group.nilpotent_of_mulEquiv
      (_h := isNilpotent_quotient_piCore_commutator h₃ hG6 hM)
      (QuotientGroup.quotientMulEquivOfEq (subgroupOf_betaCore_commutator hG6 hM hSM).symm)
  have _i7 : ((betaCore M).subgroupOf M).Normal := betaCore_normal_subgroupOf M
  have _i8 : ((⁅M, M⁆ : Subgroup G).subgroupOf M).Normal :=
    CFSG.FeitThompson.normal_subgroupOf_commutator_self M
  have _i9 : (((betaCore M).subgroupOf M).subgroupOf
      ((⁅M, M⁆ : Subgroup G).subgroupOf M)).Normal :=
    Subgroup.Normal.subgroupOf _i7 _
  have hnil : Group.IsNilpotent (↥((⁅M, M⁆ : Subgroup G).subgroupOf M) ⧸
      ((betaCore M).subgroupOf M).subgroupOf ((⁅M, M⁆ : Subgroup G).subgroupOf M)) :=
    Group.nilpotent_of_mulEquiv (_h := hnil0)
      (QuotientGroup.congr _ _ (Subgroup.subgroupOfEquivOfLe (Subgroup.commutator_le_self M))
        (map_subgroupOf_subgroupOfEquivOfLe (Subgroup.commutator_le_self M))).symm
  have hBL : (betaCore M).subgroupOf M ≤ (⁅M, M⁆ : Subgroup G).subgroupOf M :=
    Subgroup.comap_mono hBM'
  have hYL : Q.subgroupOf M ≤ (⁅M, M⁆ : Subgroup G).subgroupOf M := Subgroup.comap_mono hQcomm
  have hYcard : Nat.card ↥(Q.subgroupOf M)
      = q ^ (Nat.card ↥((⁅M, M⁆ : Subgroup G).subgroupOf M)).factorization q := by
    rw [natCard_subgroupOf_of_le hQM, natCard_subgroupOf_of_le (Subgroup.commutator_le_self M)]
    exact natCard_eq_pow_factorization_of_le_of_le hq hQcomm (Subgroup.commutator_le_self M) hQcard
  have hfrat : (betaCore M).subgroupOf M
      ⊔ normalizer ((Q.subgroupOf M : Subgroup ↥M) : Set ↥M) = ⊤ :=
    sup_normalizer_eq_top_of_isNilpotent_quotient hq hBL hnil hYL hYcard
  have hPmcard : Nat.card ↥(P.subgroupOf M) = p := by rw [natCard_subgroupOf_of_le hPM, hPcard]
  have hPmN : P.subgroupOf M ≤
      normalizer ((normalizer ((Q.subgroupOf M : Subgroup ↥M) : Set ↥M) : Subgroup ↥M) : Set ↥M) :=
    le_normalizer_normalizer_of_le (le_normalizer_subgroupOf hPQ)
  have hBcommM : (betaCore M).subgroupOf M ≤ _root_.commutator ↥M := by
    rw [commutator_eq_subgroupOf_commutator]; exact hBL
  have hpcommM : ¬ p ∣ Nat.card ↥(_root_.commutator ↥M) := by
    rw [commutator_eq_subgroupOf_commutator,
      natCard_subgroupOf_of_le (Subgroup.commutator_le_self M)]
    exact hpM'
  have hrDm : ¬ r ∣ Nat.card ↥((betaCore M).subgroupOf M) := by
    rw [natCard_subgroupOf_of_le (betaCore_le M)]; exact hrD
  have hrCm : r ∣ Nat.card ↥(centralizer ((P.subgroupOf M : Subgroup ↥M) : Set ↥M)) := by
    rw [centralizer_subgroupOf hPM, natCard_subgroupOf_of_le (inf_le_left)]
    exact hrC
  obtain ⟨R₀, hR₀le, hR₀card⟩ :=
    exists_le_inf_centralizer_natCard_eq (M := ↥M) hp hr hpr hPmcard hBcommM hPmN hfrat
      hpcommM hrDm hrCm
  have hR₀c : R₀ ≤ centralizer ((P.subgroupOf M : Subgroup ↥M) : Set ↥M) := hR₀le.trans inf_le_left
  have hR₀n : R₀ ≤ normalizer ((Q.subgroupOf M : Subgroup ↥M) : Set ↥M) := hR₀le.trans inf_le_right
  have hRcard : Nat.card ↥(R₀.map M.subtype) = r := by
    rw [Subgroup.card_map_of_injective M.subtype_injective, hR₀card]
  have hRM : R₀.map M.subtype ≤ M := Subgroup.map_subtype_le _
  have hRcent : R₀.map M.subtype ≤ M ⊓ centralizer (P : Set G) := by
    rw [centralizer_subgroupOf hPM] at hR₀c
    calc R₀.map M.subtype
        ≤ ((M ⊓ centralizer (P : Set G)).subgroupOf M).map M.subtype := Subgroup.map_mono hR₀c
      _ = M ⊓ centralizer (P : Set G) := Subgroup.map_subgroupOf_eq_of_le inf_le_left
  have hRQ : R₀.map M.subtype ≤ normalizer (Q : Set G) := by
    rintro y ⟨x, hx, rfl⟩
    exact mem_normalizer_of_mem_normalizer_subgroupOf hQM (hR₀n hx)
  have hRL : R₀.map M.subtype ≤ L := hRQ.trans hQL
  have hRne : R₀.map M.subtype ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hRcard
    exact hr.one_lt.ne hRcard
  have hNRL : normalizer ((R₀.map M.subtype : Subgroup G) : Set G) ≤ L :=
    normalizer_le_of_forall_mem_betaPrimes hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hL hRL hRne (by
        intro s hs hsdvd
        rw [hRcard] at hsdvd
        rwa [(Nat.prime_dvd_prime_iff_eq hs hr).1 hsdvd])
  have hRcentP : R₀.map M.subtype ≤ centralizer (P : Set G) := hRcent.trans inf_le_right
  have hRnormP : R₀.map M.subtype ≤ normalizer (P : Set G) :=
    hRcentP.trans (Subgroup.centralizer_le_normalizer _)
  have hcoeSup : ((P ⊔ R₀.map M.subtype : Subgroup G) : Set G)
      = (P : Set G) * ((R₀.map M.subtype : Subgroup G) : Set G) :=
    Subgroup.coe_mul_of_right_le_normalizer_left P _ hRnormP
  have hcardPR : Nat.card ↥(P ⊔ R₀.map M.subtype : Subgroup G) ∣ p * r := by
    have h := natCard_mul_mul_natCard_inf P (R₀.map M.subtype)
    rw [← hcoeSup, hPcard, hRcard] at h
    exact ⟨Nat.card ↥(P ⊓ R₀.map M.subtype : Subgroup G), h.symm⟩
  have hPRle : (P ⊔ R₀.map M.subtype : Subgroup G) ≤ M := sup_le hPM hRM
  have hPRpi : IsPiSubgroup ((sigmaPrimes M)ᶜ)
      ((P ⊔ R₀.map M.subtype : Subgroup G).subgroupOf M) := by
    refine isPiSubgroup_iff.2 fun s hs => ?_
    rw [natCard_subgroupOf_of_le hPRle] at hs
    have hsp := Nat.prime_of_mem_primeFactors hs
    have hsd : s ∣ p * r := (Nat.dvd_of_mem_primeFactors hs).trans hcardPR
    rcases (Nat.Prime.dvd_mul hsp).1 hsd with h | h
    · rw [Set.mem_compl_iff, (Nat.prime_dvd_prime_iff_eq hsp hp).1 h]; exact hpσM
    · rw [Set.mem_compl_iff, (Nat.prime_dvd_prime_iff_eq hsp hr).1 h]; exact hrσM
  obtain ⟨E₀, hE₀Hall, hWE₀⟩ := exists_isHallSubgroup_ge_of_isPiSubgroup (G := ↥M) hPRpi
  have hsmap : ((sigmaCore M).subgroupOf M).map M.subtype = sigmaCore M :=
    Subgroup.map_subgroupOf_eq_of_le (sigmaCore_le M)
  have hscard : IsPiNumber (sigmaPrimes M) (Nat.card ↥((sigmaCore M).subgroupOf M)) :=
    isPiSubgroup_iff_isPiNumber.1 hHall.isPiSubgroup
  have hsindex : IsPiNumber ((sigmaPrimes M)ᶜ) ((sigmaCore M).subgroupOf M).index :=
    isPiNumber_iff.2 fun t ht => hHall.notMem_of_mem_primeFactors_index t ht
  have hcop1 : (Nat.card ↥((sigmaCore M).subgroupOf M)).Coprime (Nat.card ↥E₀) :=
    hscard.coprime_of_compl hE₀Hall.natCard Nat.card_pos.ne' Nat.card_pos.ne'
  have hcop2 : ((sigmaCore M).subgroupOf M).index.Coprime E₀.index :=
    hsindex.coprime_of_compl hE₀Hall.index Subgroup.index_ne_zero_of_finite
      Subgroup.index_ne_zero_of_finite
  have hprod : Nat.card ↥E₀ * E₀.index
      = Nat.card ↥((sigmaCore M).subgroupOf M) * ((sigmaCore M).subgroupOf M).index := by
    rw [Subgroup.card_mul_index, Subgroup.card_mul_index]
  have hTdvd : Nat.card ↥E₀ ∣ ((sigmaCore M).subgroupOf M).index :=
    hcop1.symm.dvd_of_dvd_mul_left ⟨E₀.index, hprod.symm⟩
  have hidvd : ((sigmaCore M).subgroupOf M).index ∣ Nat.card ↥E₀ :=
    hcop2.dvd_of_dvd_mul_right ⟨Nat.card ↥((sigmaCore M).subgroupOf M),
      by rw [hprod, Nat.mul_comm]⟩
  have hTeq : Nat.card ↥E₀ = ((sigmaCore M).subgroupOf M).index := Nat.dvd_antisymm hTdvd hidvd
  have hcardprod : Nat.card ↥((sigmaCore M).subgroupOf M) * Nat.card ↥E₀ = Nat.card ↥M := by
    rw [hTeq]; exact Subgroup.card_mul_index _
  have hdisj2 : Disjoint ((sigmaCore M).subgroupOf M) E₀ :=
    Subgroup.disjoint_of_coprime_natCard hcop1
  have hsup : (sigmaCore M).subgroupOf M ⊔ E₀ = ⊤ :=
    (Subgroup.isComplement'_of_card_mul_and_disjoint hcardprod hdisj2).sup_eq_top
  have hEM : E₀.map M.subtype ≤ M := Subgroup.map_subtype_le _
  have hsd : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) (E₀.map M.subtype) := by
    refine ⟨?_, le_normalizer_sigmaCore M, ?_⟩
    · calc sigmaCore M ⊔ E₀.map M.subtype
          = (((sigmaCore M).subgroupOf M) ⊔ E₀).map M.subtype := by rw [Subgroup.map_sup, hsmap]
        _ = M := by rw [hsup, ← MonoidHom.range_eq_map, Subgroup.range_subtype]
    · rw [disjoint_iff, ← hsmap, ← Subgroup.map_inf _ _ _ M.subtype_injective,
        disjoint_iff.1 hdisj2, Subgroup.map_bot]
  have hPE : P ≤ E₀.map M.subtype := by
    calc P = (P.subgroupOf M).map M.subtype := (Subgroup.map_subgroupOf_eq_of_le hPM).symm
      _ ≤ E₀.map M.subtype :=
          Subgroup.map_mono ((Subgroup.comap_mono (le_sup_left : P ≤ _)).trans hWE₀)
  have hRE : R₀.map M.subtype ≤ E₀.map M.subtype := by
    calc R₀.map M.subtype
        = ((R₀.map M.subtype).subgroupOf M).map M.subtype :=
          (Subgroup.map_subgroupOf_eq_of_le hRM).symm
      _ ≤ E₀.map M.subtype :=
          Subgroup.map_mono ((Subgroup.comap_mono (le_sup_right : R₀.map M.subtype ≤ _)).trans hWE₀)
  have hG9 : CFSG.FeitThompson.Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hkey := FTS_tau_one_prime_centralizer_inclusion h₂ G hG9 M hM (E₀.map M.subtype) hEM hsd
    p r hp hr hpM P hPE hPcard (R₀.map M.subtype) (le_inf hRE hRcentP) hRcard
  intro x hx
  have hx' : x ∈ sigmaCore M ⊓ centralizer ((R₀.map M.subtype : Subgroup G) : Set G) := hkey hx
  exact hNRL (Subgroup.centralizer_le_normalizer _ (Subgroup.mem_inf.1 hx').2)

end

end CFSG.FeitThompson.Proofs
