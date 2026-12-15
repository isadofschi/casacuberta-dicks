/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/RegularFirstPlaneFixedLineEscape.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianAmbientRegularFirstFactorCentral
import CFSG.FeitThompson.Local.AbelianPlaneCentralizerNoncentralOrbit
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingModuleHyperplaneDecomposition
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.OutsideSigmaFixedFreeLineCommutator
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeCentralizerTransitiveHyperplanes
import CFSG.FeitThompson.Local.PrimeExtensionMaximalInvariantSubgroup
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementThreeHallFactors
import CFSG.FeitThompson.Local.SinglePrimeOrbitFixedLine
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TauOneAndDerivedComplementFixedCore
import CFSG.FeitThompson.Local.TauOneDisplacementReflectedConfiguration
import CFSG.FeitThompson.Local.TwoBetaFixedCoresHallPosition
import CFSG.FeitThompson.Local.TwoQuadraticElementsPrimePowerAutomorphisms
import CFSG.FeitThompson.Local.UniqueMaximalOvergroupCentralizerTauOneThree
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
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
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
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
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
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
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
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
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
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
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
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FinCases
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
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup Pointwise

universe u

theorem FNI_regular_first_plane_fixed_line_escape
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_tau_two_full_central_hall.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_ambient_unique_nonregular_line.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_regular_first_plane_fixed_line_escape.{u} := by
  intro G _ _ hG p q M E A Q hsc hp hAE hplane hq hQE hQcard hSQ hAQ
  have hM : IsCoatom M := hsc.isCoatom
  have hEM : E ≤ M := hsc.le
  have hsemi := hsc.isInternalSemidirectProduct
  have hpp : p.Prime := prime_of_mem_tauTwoPrimes hp
  have hpσ : p ∉ sigmaPrimes M := notMem_sigmaPrimes_of_mem_tauTwoPrimes hp
  have hqp : q.Prime := prime_of_mem_tau1Primes hq
  have hqσ : q ∉ sigmaPrimes M := notMem_sigmaPrimes_of_mem_tau1Primes hq
  have hAM : A ≤ M := hAE.trans hEM
  have hosp : _root_.CFSG.FeitThompson.IsOutsideSigmaPlane p M A := ⟨hM, hpp, hpσ, hAM, hplane⟩
  have hGfbg : CFSG.FeitThompson.IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG8 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hpq : p ≠ q := by
    intro h
    have h2 := elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes hp
    have h1 := elementaryAbelianPRank_eq_one_of_mem_tau1Primes hq
    rw [h] at h2
    omega
  have hEnormA : E ≤ normalizer (A : Set G) := (h₄ G hG p M A E hosp hsc hAE).1
  have hQnormA : Q ≤ normalizer (A : Set G) := hQE.trans hEnormA
  have hAab : IsMulCommutative ↥A := hplane.isMulCommutative
  have hAcard : Nat.card ↥A = p ^ 2 := hplane.natCard'
  have hApg : IsPGroup p ↥A := hplane.isElementaryAbelianSubgroup.isPGroup
  have hqA : ¬ q ∣ Nat.card ↥A := by
    rw [hAcard]
    intro h
    exact hpq (((Nat.prime_dvd_prime_iff_eq hqp hpp).1 (hqp.dvd_of_dvd_pow h))).symm
  have hcop : (Nat.card ↥Q).Coprime (Nat.card ↥A) := by
    rw [hQcard, hAcard]
    exact Nat.Coprime.pow_right 2 ((Nat.coprime_primes hqp hpp).2 (Ne.symm hpq))
  obtain ⟨hDS, hcyc, -⟩ :=
    FTS_outside_sigma_fixed_free_line_commutator h₁ h₆ h₇ G hG8 M A Q q hM hqp hqσ hAM hAab
      (fun s hs hdvd => by
        rw [hAcard] at hdvd
        rw [(Nat.prime_dvd_prime_iff_eq hs hpp).1 (hs.dvd_of_dvd_pow hdvd)]
        exact hpσ)
      hqA (le_inf hQnormA (hQE.trans hEM)) hQcard hSQ
  set D : Subgroup G := ⁅A, Q⁆ with hDdef
  have hDA : D ≤ A := commutator_le_left_of_le_normalizer hQnormA
  have hDp : Nat.card ↥D = p := by
    have := hcyc
    have hexp : ∀ x : ↥D, x ^ p = 1 := by
      intro x
      have h := hplane.isElementaryAbelianSubgroup.pow_eq_one (x : G) (hDA x.2)
      exact Subtype.ext (by simpa using h)
    have hdvd : Nat.card ↥D ∣ p := by
      rw [← IsCyclic.exponent_eq_card (α := ↥D)]
      exact Monoid.exponent_dvd_of_forall_pow_eq_one hexp
    rcases (Nat.dvd_prime hpp).1 hdvd with h | h
    · exact absurd (Subgroup.card_eq_one.1 h) hAQ
    · exact h
  set X : Subgroup G := A ⊓ centralizer (Q : Set G) with hXdef
  have hXA : X ≤ A := inf_le_left
  have hsup : X ⊔ D = A := sup_inf_centralizer_commutator_eq_of_le_normalizer hAab hQnormA hcop
  have hDXbot : D ⊓ X = ⊥ := by
    refine le_bot_iff.1 (le_trans (le_inf inf_le_left ?_) (le_of_eq
      (inf_centralizer_commutator_eq_bot_of_coprime hQnormA hAab hcop)))
    exact inf_le_right.trans inf_le_right
  have hDcentX : D ≤ centralizer (X : Set G) :=
    hDA.trans ((Subgroup.le_centralizer_iff_isMulCommutative.2 hAab).trans
      (Subgroup.centralizer_le (SetLike.coe_subset_coe.2 hXA)))
  have hcommDX : ⁅D, X⁆ = ⊥ := Subgroup.commutator_eq_bot_iff_le_centralizer.2 hDcentX
  have hIDP : IsInternalDirectProduct A D X := by
    refine ⟨hDA, hXA, ?_, hDXbot, hcommDX⟩
    have hDnormX : D ≤ normalizer (X : Set G) :=
      hDcentX.trans (Subgroup.centralizer_le_normalizer _)
    have h := Subgroup.coe_mul_of_left_le_normalizer_right D X hDnormX
    rw [show D ⊔ X = A by rw [sup_comm]; exact hsup] at h
    exact h
  have hXcard : Nat.card ↥X = p := by
    have h := hIDP.card_eq_mul
    rw [hAcard, hDp, pow_two] at h
    exact (Nat.eq_of_mul_eq_mul_left hpp.pos h).symm
  have hnonab : ∃ P : Subgroup G, _root_.CFSG.FeitThompson.IsSylowSubgroup p P ∧
      ¬ IsMulCommutative ↥P := by
    obtain ⟨T, hAT⟩ := hApg.exists_le_sylow
    refine ⟨(T : Subgroup G), ⟨T, rfl⟩, fun hTab => absurd ?_ hAQ⟩
    have hEne : E ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hEM))
    have hEsolv : Group.IsSolvable ↥E := hG.isSolvable_of_ne_top E hEne
    obtain ⟨E₁, E₂, E₃, hspl, -⟩ := FNI_sigma_complement_three_factors h₁ G hG M E hsc
    obtain ⟨F₁, hF₁E, hQF₁, hF₁hall⟩ :=
      exists_isHallPiSubgroup_tau1_ge (M := M) hQE
        (isPiSubgroup_subgroupOf_of_natCard_prime hQE hqp hQcard hq)
    obtain ⟨c, hcE, hconj⟩ :=
      exists_mem_conj_smul_eq_of_isHallPiSubgroupOf hEsolv
        ⟨hspl.le_E₁, hspl.isHall_E₁⟩ ⟨hF₁E, hF₁hall⟩
    have hEconj : MulAut.conj c • E = E :=
      conj_smul_eq_self_iff_mem_normalizer.2 (Subgroup.le_normalizer hcE)
    have hdec : CFSG.FeitThompson.IsTauHallDecomposition
        M E (MulAut.conj c • E₁) (MulAut.conj c • E₂) (MulAut.conj c • E₃)
        ((MulAut.conj c • E₂) ⊔ (MulAut.conj c • E₃)) := by
      refine ⟨Subgroup.conj_smul_le_of_le hspl.le_E₁ ⟨c, hcE⟩,
        Subgroup.conj_smul_le_of_le hspl.le_E₂ ⟨c, hcE⟩,
        Subgroup.conj_smul_le_of_le hspl.le_E₃ ⟨c, hcE⟩,
        (isHallPiSubgroupOf_conj_smul ⟨hspl.le_E₁, hspl.isHall_E₁⟩ hcE).2,
        (isHallPiSubgroupOf_conj_smul ⟨hspl.le_E₂, hspl.isHall_E₂⟩ hcE).2,
        (isHallPiSubgroupOf_conj_smul ⟨hspl.le_E₃, hspl.isHall_E₃⟩ hcE).2, ?_, ?_, rfl⟩
      · have h := isInternalSemidirectProduct_conj_smul hspl.outer c
        rwa [hEconj, Subgroup.smul_sup] at h
      · have h := isInternalSemidirectProduct_conj_smul hspl.inner c
        rwa [Subgroup.smul_sup] at h
    have hAsetup : CFSG.FeitThompson.IsAbelianAmbientSetup
        M p A E (T : Subgroup G) :=
      ⟨hM, hpp, hpσ, hAM, hplane, hEM, hsemi, hAE, hTab, ⟨T, rfl⟩, hAT⟩
    have hQE₁ : Q ≤ MulAut.conj c • E₁ := by rw [hconj]; exact hQF₁
    have hcentral :=
      FBG_abelian_ambient_regular_first_factor_central h₁ h₂ h₄ h₅ h₆ h₇ G hGfbg M p A E
        (T : Subgroup G) (MulAut.conj c • E₁) (MulAut.conj c • E₂) (MulAut.conj c • E₃)
        ((MulAut.conj c • E₂) ⊔ (MulAut.conj c • E₃)) hAsetup hdec q hqp Q hQE₁ hQcard hSQ
    have hQcentE : Q ≤ centralizer (E : Set G) :=
      hcentral.trans (centreIn_le_centralizer E)
    exact Subgroup.commutator_eq_bot_iff_le_centralizer.2
      (hAE.trans (Subgroup.le_centralizer_iff.1 hQcentE))
  obtain ⟨A₀, -, hA₀card, -, hother, hA₀eq, -, -⟩ :=
    h₃ G hG p M A E hosp hsc hAE hnonab
  have hDA₀ : D = A₀ := by
    refine eq_of_le_of_natCard_eq ?_ (by rw [hA₀card, hDp])
    rw [hA₀eq]
    exact le_inf hDA hDS
  have hXne : X ≠ A₀ := by
    intro h
    have hDX : D = X := hDA₀.trans h.symm
    rw [hDX, inf_idem] at hDXbot
    rw [hDXbot, Subgroup.card_bot] at hXcard
    exact hpp.ne_one hXcard.symm
  refine ⟨hDp, hXcard, hIDP, hDA₀.trans hA₀eq, ?_⟩
  exact (hother X (hXA.trans hAE) hXcard hXne).2

end

end CFSG.FeitThompson.Proofs
