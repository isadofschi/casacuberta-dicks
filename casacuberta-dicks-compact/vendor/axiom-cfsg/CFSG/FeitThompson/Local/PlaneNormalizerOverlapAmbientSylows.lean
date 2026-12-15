/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/PlaneNormalizerOverlapAmbientSylows.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianHallTauTwoControlsCentralizers
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantHallSubgroupsConjugate
import CFSG.FeitThompson.Local.KappaDerivedComplement
import CFSG.FeitThompson.Local.KappaPairMixedDensity
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NilpotentSigmaPrimeSeparation
import CFSG.FeitThompson.Local.NonabelianAmbientNormalHallFreeComplement
import CFSG.FeitThompson.Local.NonabelianAmbientPlaneCentralizer
import CFSG.FeitThompson.Local.NonabelianAmbientUniqueNonregularLine
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PlaneNormalizerOverlapFrattini
import CFSG.FeitThompson.Local.PlaneNormalizerRankTwoPrimesInSigma
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.PrimeFreeFactorizationFixedSubgroupTransport
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerEmbeddingSylows
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerOutsideComplement
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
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
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson

universe u

variable {G : Type*} [Group G]

theorem eq_bot_of_le_of_isPGroup_of_coprime [Finite G] {q : ℕ} (hq : q.Prime) {K Y : Subgroup G}
    (hYK : Y ≤ K) (hKq : IsPGroup q ↥K) (hcop : Nat.Coprime q (Nat.card ↥Y)) : Y = ⊥ := by
  have := Fact.mk hq
  obtain ⟨n, hn⟩ := hKq.exists_card_eq
  obtain ⟨k, -, hk⟩ := (Nat.dvd_prime_pow hq).1 (hn ▸ Subgroup.card_dvd_of_le hYK)
  match k, hk with
  | 0, hk => exact Subgroup.card_eq_one.1 (by simpa using hk)
  | (k + 1), hk =>
    exact absurd (hcop.eq_one_of_dvd (by rw [hk]; exact dvd_pow_self q k.succ_ne_zero))
      hq.one_lt.ne'

theorem FNI_plane_normalizer_overlap_ambient_sylows
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_tau_two_hall_abelian.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_ambient_prime_kernel_complement.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FNI_plane_normalizer_overlap_prime_maximum.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FPL_low_rank_sylow_central_product.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_plane_normalizer_overlap_ambient_sylows.{u} := by
  intro G _ _ hG p M A E T hosp hsc hAE hT hNT q hq hqidx hqcard
  have hp : p.Prime := hosp.prime
  have := hG.isSimpleGroup
  have hqf := Fact.mk hq
  have hFin : Fintype G := Fintype.ofFinite G
  have hG03 : CFSG.FeitThompson.Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG08 : CFSG.FeitThompson.Prep08.IsMinimalSimpleOddOrder G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  set C : Subgroup G := E ⊓ centralizer (A : Set G) with hCdef
  have hCE : C ≤ E := inf_le_left
  obtain ⟨x, hxC, hxord⟩ := exists_mem_orderOf_eq_of_dvd hq hqcard
  set Q₀ : Subgroup G := zpowers x with hQ₀def
  have hQ₀C : Q₀ ≤ C := zpowers_le.2 hxC
  have hQ₀card : Nat.card Q₀ = q := by rw [hQ₀def, Nat.card_zpowers, hxord]
  obtain ⟨hqτT, hQ₀T⟩ :=
    h₇ G hG p M A E T hosp hsc hAE hT hNT q hq hqidx hqcard Q₀ hQ₀C hQ₀card
  have hqσT : q ∉ sigmaPrimes T := (mem_tauTwoPrimes_iff.1 hqτT).2.1
  have hqrankT : elementaryAbelianPRank q ↥T = 2 := (mem_tauTwoPrimes_iff.1 hqτT).2.2
  obtain ⟨B', hB'T, hB'plane⟩ := exists_isPlaneAt_le_of_elementaryAbelianPRank_eq_two hq hqrankT
  obtain ⟨hnilT, -, -⟩ := h₉ G hG08 T B' q hT hq hqσT hB'T hB'plane
  obtain ⟨hrankM, -, -, -⟩ := h₆ G hG p M A hosp
  obtain ⟨-, hτ₂σ⟩ :=
    FNI_plane_normalizer_rank_two_primes_in_sigma h₁ h₂ h₄ h₅ h₆ h₉ G hG p M A E T
      hosp hsc hAE hT hNT
  have hpσT : p ∈ sigmaPrimes T :=
    hτ₂σ (mem_tauTwoPrimes_iff.2 ⟨hp, hosp.notMem_sigmaPrimes, hrankM⟩)
  obtain ⟨P, hPcard, hPnorm⟩ := exists_normalizer_eq_of_mem_sigmaPrimes_of_isNilpotent
    hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hT hnilT hpσT
  have hfirst : ∃ P : Subgroup G, _root_.CFSG.FeitThompson.IsSylowSubgroup p P ∧ P ≤ T ∧
      T ≤ normalizer (P : Set G) :=
    ⟨P, (_root_.CFSG.FeitThompson.isSylowSubgroup_iff_natCard hp).2 hPcard,
      hPnorm ▸ Subgroup.le_normalizer, hPnorm.ge⟩
  have hQ₀E : Q₀ ≤ E := hQ₀C.trans hCE
  have hQ₀p : IsPGroup q ↥Q₀ := IsPGroup.of_card (n := 1) (by rw [hQ₀card, pow_one])
  obtain ⟨S, hS⟩ := (hQ₀p.of_equiv (subgroupOfEquivOfLe hQ₀E).symm).exists_le_sylow
  set Q : Subgroup G := (S : Subgroup ↥E).map E.subtype with hQdef
  have hQ₀Q : Q₀ ≤ Q := fun y hy =>
    ⟨⟨y, hQ₀E hy⟩, hS (show (⟨y, hQ₀E hy⟩ : ↥E) ∈ Q₀.subgroupOf E from hy), rfl⟩
  have hQsyl : _root_.CFSG.FeitThompson.IsSylowIn q E Q := ⟨S, rfl⟩
  have hQcardE : Nat.card Q = q ^ (Nat.card ↥E).factorization q := by
    rw [hQdef, Subgroup.card_subtype]; exact S.card_eq_multiplicity
  obtain ⟨-, hQcyc, -, -, -, -, -⟩ :=
    FNI_plane_normalizer_overlap_frattini h₁ h₂ h₄ h₆ G hG p M A E T hosp hsc hAE hT hNT q hq
      hqidx hqcard Q₀ Q hQ₀C hQ₀card hQsyl hQ₀Q
  have := hQcyc
  have hQabel : IsMulCommutative ↥Q := inferInstance
  have hQT : Q ≤ T :=
    (le_centralizer_of_isMulCommutative_of_le hQabel hQ₀Q).trans
      ((centralizer_le_normalizer _).trans hQ₀T)
  have habel : ∀ R : Subgroup G, _root_.CFSG.FeitThompson.IsSylowSubgroup q R → IsMulCommutative ↥R := by
    intro R hR
    by_contra hRnc
    have hQpi : IsPiSubgroup ((sigmaPrimes T)ᶜ) Q := by
      refine isPiSubgroup_iff.2 fun r hr => ?_
      obtain ⟨hrp, hrd, -⟩ := Nat.mem_primeFactors.1 hr
      rw [hQcardE] at hrd
      exact (Nat.prime_dvd_prime_iff_eq hrp hq).1 (hrp.dvd_of_dvd_pow hrd) ▸ hqσT
    obtain ⟨F, hQF, hFsemi⟩ := exists_isInternalSemidirectProduct_sigmaCore_ge
      hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hT hQT hQpi
    have hFT : F ≤ T := hFsemi.right_le
    have hFhall : IsHallSubgroup ((sigmaPrimes T)ᶜ) (F.subgroupOf T) :=
      isHallSubgroup_subgroupOf_of_isInternalSemidirectProduct
        (isHallSubgroup_subgroupOf_sigmaCore hG.not_isMulCommutative hG.odd_natCard
          hG.isSolvable_of_ne_top hT) hFsemi
    have hfac : (Nat.card ↥F).factorization q = (Nat.card ↥T).factorization q :=
      factorization_eq_of_isHallPiSubgroup hq hqσT hFT hFhall.isHallPiSubgroup
    obtain ⟨P₁, hQP₁, hP₁⟩ := exists_isSylowSubgroupOf_ge hq hQF (IsPGroup.of_card hQcardE)
    have hP₁T : P₁ ≤ T := hP₁.1.trans hFT
    have hP₁card : Nat.card ↥P₁ = q ^ (Nat.card ↥T).factorization q := by rw [hP₁.2, hfac]
    obtain ⟨B, hBP₁, hBelem, hBcard⟩ :=
      exists_isElementaryAbelian_natCard_eq_sq_le_of_isSylow hq hP₁T hP₁card hqrankT
    have hBF : B ≤ F := hBP₁.trans hP₁.1
    have hBT : B ≤ T := hBF.trans hFT
    have hBplane : _root_.CFSG.FeitThompson.IsOutsideSigmaPlane q T B :=
      ⟨hT, hq, hqσT, hBT, nonempty_mulEquiv_pi_of_isElementaryAbelian hq hBelem hBcard⟩
    have hFsc : _root_.CFSG.FeitThompson.IsSigmaComplement T F := ⟨hT, hFsemi⟩
    obtain ⟨B₀, -, -, -, hlines, hB₀eq, -, -⟩ :=
      FNI_nonabelian_ambient_unique_nonregular_line h₁ h₄ h₅ h₆ h₈ h₉ G hG q T B F hBplane hFsc
        hBF ⟨R, hR, hRnc⟩
    have hQ₀F : Q₀ ≤ F := hQ₀Q.trans hQF
    have hQ₀B₀ : Q₀ = B₀ := by
      by_contra hne
      exact (hlines Q₀ hQ₀F hQ₀card hne).2 ((centralizer_le_normalizer _).trans hQ₀T)
    have hsetup : CFSG.FeitThompson.Prep03.IsPlaneSetup G q T B F :=
      ⟨hG03, hT, hq, hqσT, hBT, hBplane.isElementaryAbelianPlane,
        ⟨hFsemi.left_le, hFsemi.right_le, hFsemi.le_normalizer, hFsemi.sup_eq,
          disjoint_iff.1 hFsemi.disjoint⟩, hBF⟩
    obtain ⟨-, -, -, -, F₀, hF₀semi, -, -⟩ :=
      h₃ G hG03 q T B F hsetup
        ⟨R, (_root_.CFSG.FeitThompson.isSylowSubgroup_iff_natCard hq).1 hR, hRnc⟩ Q₀
        (by rw [hQ₀B₀, hB₀eq]; rfl)
    have hQsemi : CFSG.FeitThompson.Prep03.IsSemidirect Q Q₀ (Q ⊓ F₀) :=
      isSemidirect_inf_of_le hF₀semi hQ₀Q hQF
    have hcop : (Nat.card ↥Q₀).Coprime (Nat.card ↥(Q ⊓ F₀)) :=
      coprime_natCard_of_isCyclic_of_inf_eq_bot (Z := Q) hQ₀Q inf_le_left hQsemi.2.2.2.2
    have hQF₀bot : Q ⊓ F₀ = ⊥ :=
      eq_bot_of_le_of_isPGroup_of_coprime hq inf_le_left (IsPGroup.of_card hQcardE)
        (by rwa [hQ₀card] at hcop)
    have hQeq : Q = Q₀ := by
      have h1 := hQsemi.2.2.2.1
      rw [hQF₀bot, sup_bot_eq] at h1
      exact h1.symm
    have hdvd1 : q ^ (Nat.card ↥E).factorization q ∣ Nat.card ↥C := by
      rw [← hQcardE]; exact Subgroup.card_dvd_of_le (hQeq ▸ hQ₀C)
    have hdvd2 : q ^ ((Nat.card ↥E).factorization q + 1) ∣ Nat.card ↥E := by
      have hmul := mul_dvd_mul hdvd1 hqidx
      rw [← pow_succ, natCard_mul_relIndex_of_le hCE] at hmul
      exact hmul
    have hle := (Nat.Prime.pow_dvd_iff_le_factorization hq (Nat.card_pos (α := ↥E)).ne').1 hdvd2
    omega
  obtain ⟨R, hR⟩ := (IsPGroup.of_card hQcardE).exists_le_sylow
  refine ⟨hfirst, (R : Subgroup G), ⟨R, rfl⟩, habel _ ⟨R, rfl⟩, ?_⟩
  exact (le_centralizer_of_isMulCommutative_of_le (habel _ ⟨R, rfl⟩) (hQ₀Q.trans hR)).trans
    ((centralizer_le_normalizer _).trans hQ₀T)

end

end CFSG.FeitThompson.Proofs
