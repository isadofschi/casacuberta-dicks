/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonabelianAmbientSingleRankTwoPrime.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.MaximalANormalizedQSubgroups
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.NormalCommuteModIntersection
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
import CFSG.FeitThompson.Local.ElementaryMaximalPLengthOneConstraint
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaPositiveMultipleCoreTrivialResidual
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NarrowSupportedPlaneCentralizesQSubgroup
import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SplitKernelRemovalExponentAbelianSylow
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
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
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

open CFSG.FeitThompson _root_.Subgroup
open CFSG.FeitThompson.Prep03 (IsAmbient IsSemidirect)
open CFSG.FeitThompson.Prep09 (IsMinimalSimpleOddOrder
  IsMaximalElementaryAbelianPlane)

universe u

variable {G : Type u} [Group G]

theorem isOddSimpleMinimal_of_isAmbient [Fintype G] (hG : IsAmbient G) : IsOddSimpleMinimal G :=
  ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.forall_isSolvable⟩

theorem isMinimalSimpleOddOrder_of_isAmbient [Fintype G] (hG : IsAmbient G) :
    IsMinimalSimpleOddOrder G :=
  ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.forall_isSolvable⟩

theorem isElementaryAbelianPlane_map {p : ℕ} {B : Subgroup G} {f : G →* G}
    (hf : Function.Injective f) (h : IsElementaryAbelianPlane p B) :
    IsElementaryAbelianPlane p (B.map f) := by
  obtain ⟨e⟩ := h
  exact ⟨(equivMapOfInjective B f hf).symm.trans e⟩

theorem exists_plane_le_of_mem_tauTwoPrimes [Finite G] {q : ℕ} {M : Subgroup G}
    (h : q ∈ tauTwoPrimes M) : ∃ B : Subgroup G, B ≤ M ∧ IsElementaryAbelianPlane q B := by
  obtain ⟨-, -, ⟨H, hH⟩, -⟩ := mem_tauTwoPrimes_iff_exists_subgroup.1 h
  obtain ⟨e⟩ := hH
  exact ⟨H.map M.subtype, map_subtype_le _,
    ⟨(equivMapOfInjective H M.subtype M.subtype_injective).symm.trans e⟩⟩

theorem exists_plane_le_of_isInternalSemidirectProduct [Finite G] {q : ℕ} {M E : Subgroup G}
    (hq : q ∈ tauTwoPrimes M)
    (hdecomp : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E) :
    ∃ B : Subgroup G, B ≤ E ∧ IsElementaryAbelianPlane q B := by
  have hqp : q.Prime := prime_of_mem_tauTwoPrimes hq
  have : Fact q.Prime := ⟨hqp⟩
  have hqS : ¬ q ∣ Nat.card ↥(sigmaCore M) := fun hdvd =>
    notMem_sigmaPrimes_of_mem_tauTwoPrimes hq
      (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) q
        (Nat.mem_primeFactors.2 ⟨hqp, hdvd, Nat.card_pos.ne'⟩))
  have hfact : (Nat.card ↥M).factorization q = (Nat.card ↥E).factorization q := by
    rw [hdecomp.natCard_eq_mul, Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne']
    simp [Nat.factorization_eq_zero_of_not_dvd hqS]
  obtain ⟨B', hB'M, hB'plane⟩ := exists_plane_le_of_mem_tauTwoPrimes hq
  set S₀ : Sylow q ↥E := default with hS₀
  have hTE : ((S₀ : Subgroup ↥E)).map E.subtype ≤ E := map_subtype_le _
  have hTcard : Nat.card ↥(((S₀ : Subgroup ↥E)).map E.subtype)
      = q ^ (Nat.card ↥M).factorization q := by
    rw [card_subtype, S₀.card_eq_multiplicity, hfact]
  obtain ⟨S, hS⟩ := (exists_sylow_map_subtype_eq_iff hqp
    (P := ((S₀ : Subgroup ↥E)).map E.subtype)).2 ⟨hTE.trans hdecomp.right_le, hTcard⟩
  have hB'pg : IsPGroup q ↥(B'.subgroupOf M) := by
    refine IsPGroup.of_card (n := 2) ?_
    rw [Nat.card_congr (subgroupOfEquivOfLe hB'M).toEquiv]
    exact hB'plane.natCard'
  obtain ⟨m, -, hle⟩ := exists_mem_map_conj_le_sylow hB'M hB'pg S
  exact ⟨B'.map (MulAut.conj m : G →* G), (hS ▸ hle).trans hTE,
    isElementaryAbelianPlane_map (MulAut.conj m).injective hB'plane⟩

theorem le_centralizer_of_normal_of_coprime {E A B : Subgroup G} (hAE : A ≤ E) (hBE : B ≤ E)
    (hA : E ≤ normalizer (A : Set G)) (hB : E ≤ normalizer (B : Set G))
    (hcop : (Nat.card ↥A).Coprime (Nat.card ↥B)) : B ≤ centralizer (A : Set G) := by
  have hnA : (A.subgroupOf E).Normal := (normal_subgroupOf_iff_le_normalizer hAE).2 hA
  have hnB : (B.subgroupOf E).Normal := (normal_subgroupOf_iff_le_normalizer hBE).2 hB
  have hcop' : (Nat.card ↥(A.subgroupOf E)).Coprime (Nat.card ↥(B.subgroupOf E)) := by
    rwa [Nat.card_congr (subgroupOfEquivOfLe hAE).toEquiv,
      Nat.card_congr (subgroupOfEquivOfLe hBE).toEquiv]
  intro b hb
  refine mem_centralizer_iff.2 fun a ha => ?_
  have h := mul_comm_of_normal_of_coprime_natCard (A.subgroupOf E) (B.subgroupOf E) hcop'
    (a := ⟨a, hAE ha⟩) (b := ⟨b, hBE hb⟩) (mem_subgroupOf.2 ha) (mem_subgroupOf.2 hb)
  exact congrArg (fun z : ↥E => (z : G)) h

theorem FNI_nonabelian_ambient_single_rank_two_prime
    (h₁ : Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₂ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₄ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FNI_nonabelian_ambient_single_rank_two_prime.{u} := by
  intro G _ _ hG p M A E hsetup hnonab
  have hG' : IsOddSimpleMinimal G := isOddSimpleMinimal_of_isAmbient hG
  have hGm : IsMinimalSimpleOddOrder G := isMinimalSimpleOddOrder_of_isAmbient hG
  have hp : p.Prime := hsetup.prime
  have : Fact p.Prime := ⟨hp⟩
  have hdecomp : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E :=
    isInternalSemidirectProduct_of_isSemidirect hsetup.decomp
  have hAplane : IsElementaryAbelianPlane p A := hsetup.isPlane
  have hosA : IsOutsideSigmaPlane p M A :=
    ⟨hsetup.isCoatom, hp, hsetup.notMem_sigma, hsetup.le_M_A, hAplane⟩
  have hsc : IsSigmaComplement M E := ⟨hsetup.isCoatom, hdecomp⟩
  have hAE : A ≤ E := hsetup.le_E_A
  have hrankA := (h₂ G hG' p M A hosA).1
  have hpτ : p ∈ tauTwoPrimes M := mem_tauTwoPrimes_iff.2 ⟨hp, hsetup.notMem_sigma, hrankA⟩
  refine Set.eq_singleton_iff_unique_mem.2 ⟨hpτ, fun q hq => ?_⟩
  by_contra hqp
  have hqprime : q.Prime := prime_of_mem_tauTwoPrimes hq
  have : Fact q.Prime := ⟨hqprime⟩
  obtain ⟨B, hBE, hBplane⟩ := exists_plane_le_of_isInternalSemidirectProduct hq hdecomp
  have hosB : IsOutsideSigmaPlane q M B :=
    ⟨hsetup.isCoatom, hqprime, notMem_sigmaPrimes_of_mem_tauTwoPrimes hq,
      hBE.trans hdecomp.right_le, hBplane⟩
  obtain ⟨hnormB, -, hCB, -, -⟩ := h₁ G hG' q M B E hosB hsc hBE
  obtain ⟨hnormA, -, -, -, -⟩ := h₁ G hG' p M A E hosA hsc hAE
  have hAcard : Nat.card ↥A = p ^ 2 := hAplane.natCard'
  have hBcard : Nat.card ↥B = q ^ 2 := hBplane.natCard'
  have hcop : (Nat.card ↥A).Coprime (Nat.card ↥B) := by
    rw [hAcard, hBcard]
    exact Nat.Coprime.pow _ _ ((Nat.coprime_primes hp hqprime).2 (Ne.symm hqp))
  have hBcentA : B ≤ centralizer (A : Set G) :=
    le_centralizer_of_normal_of_coprime hAE hBE hnormA hnormB hcop
  have hqdvdC : q ∣ Nat.card ↥(centralizer (A : Set G)) :=
    (dvd_pow_self q two_ne_zero).trans (hBcard ▸ card_dvd_of_le hBcentA)
  have hAmax : Maximal (IsElementaryAbelianSubgroup p) A := (h₂ G hG' p M A hosA).2.1
  have hBmax : Maximal (IsElementaryAbelianSubgroup q) B := (h₂ G hG' q M B hosB).2.1
  have hAmp : IsMaximalElementaryAbelianPlane p A := ⟨hAmax, hAcard⟩
  have hBpg : IsPGroup q ↥B := IsPGroup.of_card hBcard
  have hAnB : A ≤ normalizer (B : Set G) := hAE.trans hnormB
  obtain ⟨Q, hQmem, hBQ⟩ := exists_mem_maximalNormalizedPSubgroups_ge hBpg hAnB
  have hQpg : IsPGroup q ↥Q := (mem_maximalNormalizedPSubgroups_iff.1 hQmem).1.1
  have hAnQ : A ≤ normalizer (Q : Set G) := le_normalizer_of_mem hQmem
  have halt : IsCyclic ↥Q ∨ ∃ B' : Subgroup ↥Q, IsMaximalElementaryAbelianPlane q B' :=
    Or.inr ⟨B.subgroupOf Q, maximal_isElementaryAbelianSubgroup_subgroupOf hBmax hBQ,
      by rw [Nat.card_congr (subgroupOfEquivOfLe hBQ).toEquiv, hBcard]⟩
  obtain ⟨P, -, -, -, hPQ⟩ :=
    FTS_supported_plane_narrow_centralization h₃ h₄ G hGm p q hp hqprime (Ne.symm hqp) A hAmp
      Q hQpg hAnQ hQmem hqdvdC halt
  have hPC : (P : Subgroup G) ≤ centralizer (Q : Set G) :=
    commutator_eq_bot_iff_le_centralizer.1 hPQ
  have hPE : (P : Subgroup G) ≤ E :=
    hPC.trans ((centralizer_le (SetLike.coe_subset_coe.2 hBQ)).trans hCB)
  have hPM : (P : Subgroup G) ≤ M := hPE.trans hdecomp.right_le
  have hPcard : Nat.card ↥(P : Subgroup G) = p ^ (Nat.card G).factorization p :=
    P.card_eq_multiplicity
  have hPcardM : Nat.card ↥(P : Subgroup G) = p ^ (Nat.card ↥M).factorization p :=
    natCard_eq_pow_factorization_of_le hp hPM hPcard
  have hPsyl : IsSylowIn p M (P : Subgroup G) :=
    (exists_sylow_map_subtype_eq_iff hp).2 ⟨hPM, hPcardM⟩
  have hPab : IsMulCommutative ↥(P : Subgroup G) :=
    ((h₂ G hG' p M A hosA).2.2.1 (P : Subgroup G) hPsyl).1
  obtain ⟨R, hRcard, hRnonab⟩ := hnonab
  exact hRnonab (isMulCommutative_of_natCard_eq_pow_factorization hPab hPcard hRcard)

end

end CFSG.FeitThompson.Proofs
