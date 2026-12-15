/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/AbelianAmbientNormalHallInertiaExponent.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.SolvableHallExistence
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.DerivedComplementCentralizesBetaPrimeHall
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallComponentsFixedPointFreeSubgroup
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallCutoffPrimeTorsionNormal
import CFSG.FeitThompson.Local.KappaHallThirdFactorSupportedComplement
import CFSG.FeitThompson.Local.KappaPositiveMultipleCoreTrivialResidual
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NonabelianAmbientNormalHallFreeComplement
import CFSG.FeitThompson.Local.NormalHallInertiaContainer
import CFSG.FeitThompson.Local.OutsideSigmaKappaSylowCoreNilpotent
import CFSG.FeitThompson.Local.PComplementQuotientSylowRank
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankOnePrimesRegularKappaComplement
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
import CFSG.FeitThompson.Local.TauTwoFullCentralHall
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
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

variable {G : Type u} [Group G]

theorem factorization_natCard_eq_of_isHallPiSubgroup_mem {X : Type*} [Group X] [Finite X]
    {π : Set ℕ} {H : Subgroup X} (hH : IsHallPiSubgroup π H) {p : ℕ} (hp : p.Prime) (hpπ : p ∈ π) :
    (Nat.card ↥H).factorization p = (Nat.card X).factorization p :=
  factorization_natCard_eq_of_not_dvd_index fun hd =>
    hH.notMem_of_mem_primeFactors_index p
      (Nat.mem_primeFactors.2 ⟨hp, hd, Subgroup.index_ne_zero_of_finite⟩) hpπ

theorem exponent_subgroupOf_eq_exponent {X Y : Subgroup G} (h : Y ≤ X) :
    Monoid.exponent ↥(Y.subgroupOf X) = Monoid.exponent ↥Y :=
  Monoid.exponent_eq_of_mulEquiv (subgroupOfEquivOfLe h)

theorem le_normalizer_inf_of_le_normalizer {X A B : Subgroup G}
    (hA : X ≤ normalizer (A : Set G)) (hB : X ≤ normalizer (B : Set G)) :
    X ≤ normalizer ((A ⊓ B : Subgroup G) : Set G) := by
  intro g hg
  simp only [Subgroup.mem_normalizer_iff] at hA hB ⊢
  intro n
  exact ⟨fun h => ⟨(hA hg n).1 h.1, (hB hg n).1 h.2⟩,
    fun h => ⟨(hA hg n).2 h.1, (hB hg n).2 h.2⟩⟩

theorem FNI_abelian_ambient_normal_hall_inertia_and_exponent
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_abelian_normal_hall_full_exponent_cycle.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_abelian_ambient_normal_hall_inertia_and_exponent.{u} := by
  intro G _ _ hG M E K U hsetup hUbot hab
  have hfin : Finite G := Finite.of_fintype G
  have hG2 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.forall_isSolvable⟩
  have hG4 : IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.forall_isSolvable⟩
  obtain ⟨hfreeτ, hUHallE, hEnormU⟩ :=
    FNI_kappa_complement_rank_one_prime_regularity h₁ G hG M E K U hsetup
  obtain ⟨-, hM, hdecomp, hKE, hHallK, hUE, hdecompE⟩ := hsetup
  have hEM : E ≤ M := hdecomp.2.1
  have hUM : U ≤ M := hUE.trans hEM
  have hEtop : E ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hEM))
  have hUtop : U ≠ ⊤ := fun h => hM.1 (top_le_iff.1 (h ▸ hUM))
  have hEsolv : Group.IsSolvable ↥E := hG.forall_isSolvable E hEtop
  have hUsolv : Group.IsSolvable ↥U := hG.forall_isSolvable U hUtop
  obtain ⟨hπE, hrankE, -, -, -, -, -, -⟩ :=
    FNI_sigma_complement_prime_data h₁ G hG4 M E
      ⟨hM, isInternalSemidirectProduct_of_isSemidirect hdecomp⟩
  obtain ⟨X₂, hX₂⟩ := exists_isHallSubgroup (X := ↥E) (tauTwoPrimes M)
  set E₂ : Subgroup G := X₂.map E.subtype with hE₂def
  have hE₂E : E₂ ≤ E := map_subtype_le _
  have hE₂sub : E₂.subgroupOf E = X₂ := comap_map_eq_self_of_injective E.subtype_injective X₂
  have hE₂Hall : IsHallPiSubgroup (tauTwoPrimes M) (E₂.subgroupOf E) := by
    rw [hE₂sub]; exact isHallSubgroup_iff_isHallPiSubgroup.1 hX₂
  have hE₂π : ∀ r ∈ (Nat.card ↥E₂).primeFactors, r ∈ tauTwoPrimes M := by
    intro r hr
    refine isPiSubgroup_iff.1 hE₂Hall.isPiSubgroup r ?_
    rwa [natCard_subgroupOf_eq_natCard_of_le hE₂E]
  have hFBG : ∀ p ∈ tauTwoPrimes M,
      IsMulCommutative ↥E₂ ∧ (E₂.subgroupOf E).Normal ∧
        IsHallPiSubgroup (tauTwoPrimes M) E₂ := by
    intro p hp
    have hfp : Fact p.Prime := ⟨prime_of_mem_tauTwoPrimes hp⟩
    have habp : ∀ R : Sylow p G, IsMulCommutative ↥(R : Subgroup G) := fun R =>
      hab p hp (R : Subgroup G) R.card_eq_multiplicity
    obtain ⟨-, hc1, hc2, hc3⟩ := FBG_tau_two_full_central_hall h₁ h₃ h₄ h₅ h₆ G hG2 M hM E
      (isInternalSemidirectProduct_of_isSemidirect hdecomp) p hp habp E₂ ⟨hE₂E, hE₂Hall⟩
    exact ⟨hc1, hc2, hc3⟩
  have hE₂bot : tauTwoPrimes M = ∅ → E₂ = ⊥ := by
    intro hτ
    refine Subgroup.card_eq_one.1 ?_
    by_contra hne
    obtain ⟨q, hq, hqd⟩ := Nat.exists_prime_and_dvd hne
    have hmem := hE₂π q (Nat.mem_primeFactors.2 ⟨hq, hqd, Nat.card_pos.ne'⟩)
    rw [hτ] at hmem
    exact hmem
  have hE₂ab : IsMulCommutative ↥E₂ := by
    rcases Set.eq_empty_or_nonempty (tauTwoPrimes M) with hτ | ⟨p, hp⟩
    · rw [hE₂bot hτ]; infer_instance
    · exact (hFBG p hp).1
  have hE₂normal : (E₂.subgroupOf E).Normal := by
    rcases Set.eq_empty_or_nonempty (tauTwoPrimes M) with hτ | ⟨p, hp⟩
    · rw [hE₂bot hτ, Subgroup.bot_subgroupOf]; infer_instance
    · exact (hFBG p hp).2.1
  have hEnormE₂ : E ≤ normalizer (E₂ : Set G) :=
    (normal_subgroupOf_iff_le_normalizer hE₂E).1 hE₂normal
  have hUHall' : IsHallPiSubgroup (kappaPrimes M)ᶜ (U.subgroupOf E) :=
    isHallPiSubgroup_subgroupOf_of_isHallPiOf hUHallE
  have hUnormal : (U.subgroupOf E).Normal := (normal_subgroupOf_iff_le_normalizer hUE).2 hEnormU
  set U₁ : Subgroup G := E₂ ⊓ U with hU₁def
  have hU₁U : U₁ ≤ U := inf_le_right
  have hUnormU₁ : U ≤ normalizer (U₁ : Set G) :=
    le_normalizer_inf_of_le_normalizer (hUE.trans hEnormE₂) le_normalizer
  have hU₁Hall : IsHallPiSubgroupOf (tauTwoPrimes M) U₁ U :=
    isHallPiSubgroupOf_inf_of_normal hUE hE₂E hUnormal (isPiSubgroup_iff.2 hUHallE.2.1)
      hUHallE.2.2 (isPiSubgroup_iff.2 hE₂π) hE₂Hall.notMem_of_mem_primeFactors_index
  set A : Subgroup ↥U := U₁.subgroupOf U with hAdef
  have hA : IsHallPiSubgroup (tauTwoPrimes M) A := hU₁Hall.2
  have hAnormal : A.Normal := (normal_subgroupOf_iff_le_normalizer hU₁U).2 hUnormU₁
  have hcardA : Nat.card ↥A = Nat.card ↥U₁ := natCard_subgroupOf_eq_natCard_of_le hU₁U
  have hfree : ∀ q : ℕ, q.Prime → q ∉ tauTwoPrimes M → ∀ v ∈ U, orderOf v = q →
      sigmaCore M ⊓ centralizer ({v} : Set G) = ⊥ := by
    intro q hq hqτ v hv hvq
    have hqU : q ∣ Nat.card ↥U := hvq ▸ Subgroup.orderOf_dvd_natCard U hv
    have hqE : q ∣ Nat.card ↥E := hqU.trans (card_dvd_of_le hUE)
    have hqπE : q ∈ primeDivisorsOf ↥E := ⟨hq, hqE⟩
    have hqπE' : q ∈ primeDivisorsOf ↥M \ sigmaPrimes M := hπE ▸ hqπE
    have hrk1 : elementaryAbelianPRank q ↥M = 1 := by
      obtain ⟨-, hrk2⟩ := hrankE q hqπE
      have hge : 1 ≤ elementaryAbelianPRank q ↥M :=
        (one_le_elementaryAbelianPRank_iff hq).2 hqπE'.1.2
      have hne2 : elementaryAbelianPRank q ↥M ≠ 2 := fun h =>
        hqτ (mem_tauTwoPrimes_iff.2 ⟨hq, hqπE'.2, h⟩)
      omega
    have hmem : q ∈ tau1Primes M ∪ tau3Primes M := by
      rw [tau1Primes_union_tau3Primes]
      exact ⟨hq, hqπE'.1.2, hqπE'.2, hrk1⟩
    exact hfreeτ q hmem v hv hvq
  have hinertia : ∀ h ∈ sigmaCore M, h ≠ 1 → U ⊓ centralizer ({h} : Set G) ≤ U₁ := by
    intro h hh hh1
    have hle := inf_centralizer_le_map_subtype_of_isHallPiSubgroup (π := tauTwoPrimes M)
      (H := sigmaCore M) (U := U) (A := A) hA hfree hh hh1
    rwa [hAdef, map_subgroupOf_eq_of_le hU₁U] at hle
  have hkey : ∀ p : ℕ, ∃ Sp Zp : Subgroup ↥U,
      p ∈ (Nat.card ↥A).primeFactors →
        (Sp ≤ A ∧ Nat.card ↥Sp = p ^ (Nat.card ↥A).factorization p) ∧ Zp ≤ Sp ∧ Zp.Normal ∧
        Monoid.exponent ↥Zp = Monoid.exponent ↥Sp ∧
        ∀ z ∈ Zp, ((z : ↥U) : G) ≠ 1 →
          sigmaCore M ⊓ centralizer ({((z : ↥U) : G)} : Set G) = ⊥ := by
    intro p
    by_cases hp : p ∈ (Nat.card ↥A).primeFactors
    · have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
      have hfp : Fact p.Prime := ⟨hpp⟩
      have hpτ : p ∈ tauTwoPrimes M := isPiSubgroup_iff.1 hA.isPiSubgroup p hp
      obtain ⟨Q, hQ⟩ := Sylow.exists_subgroup_card_pow_prime (G := ↥U₁) p
        (n := (Nat.card ↥U₁).factorization p) (Nat.ordProj_dvd _ _)
      have hPU₁ : Q.map U₁.subtype ≤ U₁ := map_subtype_le _
      set P : Subgroup G := Q.map U₁.subtype with hPdef
      have hPU : P ≤ U := hPU₁.trans hU₁U
      have hPcard : Nat.card ↥P = p ^ (Nat.card ↥U₁).factorization p := by
        rw [hPdef, Subgroup.card_subtype, hQ]
      have hfacU₁ : (Nat.card ↥U₁).factorization p = (Nat.card G).factorization p := by
        have e1 : (Nat.card ↥A).factorization p = (Nat.card ↥U).factorization p :=
          factorization_natCard_eq_of_isHallPiSubgroup_mem hA hpp hpτ
        have hpκ : p ∉ kappaPrimes M :=
          notMem_kappaPrimes_of_elementaryAbelianPRank_eq_two hpp
            (elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes hpτ)
        have e2 : (Nat.card ↥(U.subgroupOf E)).factorization p = (Nat.card ↥E).factorization p :=
          factorization_natCard_eq_of_isHallPiSubgroup_mem hUHall' hpp hpκ
        have e3 : (Nat.card ↥(E₂.subgroupOf E)).factorization p = (Nat.card ↥E).factorization p :=
          factorization_natCard_eq_of_isHallPiSubgroup_mem hE₂Hall hpp hpτ
        have e4 : (Nat.card ↥E₂).factorization p = (Nat.card G).factorization p :=
          factorization_natCard_eq_of_isHallPiSubgroup_mem (hFBG p hpτ).2.2 hpp hpτ
        rw [natCard_subgroupOf_eq_natCard_of_le hUE] at e2
        rw [natCard_subgroupOf_eq_natCard_of_le hE₂E] at e3
        rw [← hcardA, e1, e2, ← e3, e4]
      have hPtop : IsSylowTop p P := by
        change Nat.card ↥P = p ^ (Nat.card G).factorization p
        rw [hPcard, hfacU₁]
      have hPab : IsMulCommutative ↥P := hab p hpτ P hPtop
      have hrkM : elementaryAbelianPRank p ↥M = 2 :=
        elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes hpτ
      have hrkG : 2 ≤ elementaryAbelianPRank p G := by
        obtain ⟨H, hH⟩ := mem_elementaryAbelianRanks.1
          ((le_elementaryAbelianPRank_iff hpp.one_lt).1 hrkM.ge)
        obtain ⟨e⟩ := hH
        refine (le_elementaryAbelianPRank_iff hpp.one_lt).2
          (mem_elementaryAbelianRanks.2 ⟨H.map M.subtype, ?_⟩)
        exact ⟨(H.equivMapOfInjective M.subtype M.subtype_injective).symm.trans e⟩
      have hrkP : 2 ≤ elementaryAbelianPRank p ↥P := by
        rw [elementaryAbelianPRank_eq_of_natCard_eq_pow_factorization hpp hPtop]
        exact hrkG
      obtain ⟨A₀, hA₀P, hA₀plane⟩ := exists_isElementaryAbelianPlane_le hpp hrkP
      have hsetupPlane : IsPlaneSetup G p M A₀ E :=
        ⟨hG, hM, hpp, notMem_sigmaPrimes_of_mem_tauTwoPrimes hpτ,
          (hA₀P.trans hPU).trans hUM, hA₀plane, hdecomp, (hA₀P.trans hPU).trans hUE⟩
      obtain ⟨Z, hZP, hZcyc, hUnormZ, hZexp, hZfree⟩ :=
        h₂ G hG p M A₀ E K U P hsetupPlane hHallK hKE hUE hdecompE hPtop hPab hA₀P hPU
      refine ⟨P.subgroupOf U, Z.subgroupOf U, fun _ => ⟨⟨?_, ?_⟩, ?_, ?_, ?_, ?_⟩⟩
      · exact Subgroup.comap_mono hPU₁
      · rw [natCard_subgroupOf_eq_natCard_of_le hPU, hPcard, hcardA]
      · exact Subgroup.comap_mono hZP
      · exact (normal_subgroupOf_iff_le_normalizer (hZP.trans hPU)).2 hUnormZ
      · rw [exponent_subgroupOf_eq_exponent (hZP.trans hPU), exponent_subgroupOf_eq_exponent hPU]
        exact hZexp
      · intro z hz hz1
        exact hZfree (z : G) (mem_subgroupOf.1 hz) hz1
    · exact ⟨⊥, ⊥, fun hc => absurd hc hp⟩
  choose Sf Zf hSZ using hkey
  obtain ⟨U₀, hU₀U, -, hU₀exp, hU₀free⟩ :=
    exists_le_ne_bot_exponent_eq_of_isHallPiSubgroup (H := sigmaCore M) (U := U) (A := A)
      (S := Sf) (Z := Zf) (π := tauTwoPrimes M) hUbot hA hfree
      (fun p hp => (hSZ p hp).1) (fun p hp => (hSZ p hp).2.1)
      (fun p hp => (hSZ p hp).2.2.1) (fun p hp => (hSZ p hp).2.2.2.1)
      (fun p hp => (hSZ p hp).2.2.2.2)
  exact ⟨U₁, U₀, hU₁U, hU₀U, isMulCommutative_of_le (A := E₂) inf_le_left, hUnormU₁, hinertia,
    hU₀exp, hU₀free⟩

end

end CFSG.FeitThompson.Proofs
