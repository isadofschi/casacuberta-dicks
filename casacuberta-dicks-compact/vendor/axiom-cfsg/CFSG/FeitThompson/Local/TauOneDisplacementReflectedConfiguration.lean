/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TauOneDisplacementReflectedConfiguration.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianPlaneCentralizerNoncentralOrbit
import CFSG.FeitThompson.Local.AlphaSigmaPrimeSeparation
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaCoreHallQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ControlledNormalElementaryPlane
import CFSG.FeitThompson.Local.ControlledPlaneCentralizersPrimeCore
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingModuleHyperplaneDecomposition
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantComplementFittingSelfCentralizing
public import CFSG.FeitThompson.Local.InvariantHallPiSubgroupExtension
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NormalPlaneElementCentralizerIndex
import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeCentralizerTransitiveHyperplanes
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
import CFSG.FeitThompson.Local.SinglePrimeOrbitFixedLine
import CFSG.FeitThompson.Local.TwoQuadraticElementsPrimePowerAutomorphisms
import CFSG.FeitThompson.OddOrder.ComparisonWordFixedVector
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson

universe u

variable {G : Type*} [Group G]

theorem inf_centralizer_commutator_eq_bot_of_coprime [Finite G] {V R : Subgroup G}
    (hR : R ≤ normalizer (V : Set G)) (hV : IsMulCommutative ↥V)
    (hcop : (Nat.card ↥R).Coprime (Nat.card ↥V)) :
    (⁅V, R⁆ : Subgroup G) ⊓ centralizer (R : Set G) = ⊥ := by
  set W : Subgroup G := V ⊔ R with hW
  have hVW : V ≤ W := le_sup_left
  have hRW : R ≤ W := le_sup_right
  have hWnorm : W ≤ normalizer (V : Set G) := sup_le le_normalizer hR
  have : (V.subgroupOf W).Normal := Subgroup.normal_subgroupOf_of_le_normalizer hWnorm
  have hcomm : (⁅V, R⁆ : Subgroup G) ≤ V := commutator_le_left_of_le_normalizer hR
  have key := inf_centralizer_inf_commutator_eq_bot (L := ↥W) (V.subgroupOf W) (R.subgroupOf W)
    (isMulCommutative_subgroupOf_of_isMulCommutative hV)
    (by rwa [natCard_subgroupOf hRW, natCard_subgroupOf hVW])
  set X : Subgroup G := (⁅V, R⁆ : Subgroup G) ⊓ centralizer (R : Set G) with hX
  have hXW : X ≤ W := (inf_le_left.trans hcomm).trans hVW
  have hsub : X.subgroupOf W ≤
      V.subgroupOf W ⊓ centralizer ((R.subgroupOf W : Subgroup ↥W) : Set ↥W)
      ⊓ ⁅V.subgroupOf W, R.subgroupOf W⁆ := by
    rw [commutator_subgroupOf hVW hRW, centralizer_subgroupOf hRW]
    exact le_inf (le_inf (Subgroup.subgroupOf_mono W (inf_le_left.trans hcomm))
      (Subgroup.subgroupOf_mono W (le_inf hXW inf_le_right)))
      (Subgroup.subgroupOf_mono W inf_le_left)
  have hdisj : Disjoint X W := Subgroup.subgroupOf_eq_bot.1 (le_bot_iff.1 (key ▸ hsub))
  simpa [inf_eq_left.2 hXW] using disjoint_iff.1 hdisj

theorem le_betaCore_of_mem_betaPrimes
    (h₃ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    {G : Type u} [Group G] [Finite G] {T P : Subgroup G}
    (hG : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G) (hT : IsCoatom T)
    (hHall : IsHallPiSubgroup (sigmaPrimes T) ((sigmaCore T).subgroupOf T))
    (hST : sigmaCore T ≤ (⁅T, T⁆ : Subgroup G))
    {p : ℕ} (hp : p.Prime) (hpβ : p ∈ betaPrimes ↥T) (hPT : P ≤ T) (hPcard : Nat.card ↥P = p) :
    P ≤ betaCore T := by
  obtain ⟨hle, hpi, hidx⟩ := isHallPiIn_betaCore h₃ hG hT hHall hST
  have hHallBeta : IsHallPiSubgroup (betaPrimes ↥T) ((betaCore T).subgroupOf T) := by
    refine ⟨isPiSubgroup_iff.2 fun s hs => hpi s ?_, fun s hs => hidx s ?_⟩
    · rwa [natCard_subgroupOf hle] at hs
    · rwa [index_subgroupOf] at hs
  have hPpi : IsPiSubgroup (betaPrimes ↥T) (P.subgroupOf T) := by
    refine isPiSubgroup_iff.2 fun s hs => ?_
    rw [natCard_subgroupOf hPT, hPcard, hp.primeFactors, Finset.mem_singleton] at hs
    exact hs ▸ hpβ
  have h1 := Subgroup.map_mono (f := T.subtype) (hHallBeta.le_of_isPiSubgroup hPpi)
  rwa [Subgroup.map_subgroupOf_eq_of_le hPT, Subgroup.map_subgroupOf_eq_of_le hle] at h1

theorem betaCore_le_alphaCoreIn {G : Type*} [Group G] [Finite G] (T : Subgroup G) :
    betaCore T ≤ CFSG.FeitThompson.Prep09.alphaCoreIn T := by
  rw [betaCore_eq_map_piCore,
    CFSG.FeitThompson.Prep09.alphaCoreIn_def, alphaCore_eq_piCore]
  exact Subgroup.map_mono (piCore_mono betaPrimes_subset_alphaPrimes)

theorem FTS_tau_one_displacement_reflected_configuration
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_three_prime_normalizer_transfer.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_tau_one_displacement_reflected_configuration.{u} := by
  intro G _ _ hG M hM E hEM hsd p r hp hr hpτ P hPE hPcard R hRCE hRcard q a hq V hVCent hVcard
    hRnormV hQne T hT hNT
  have hsimple := hG.isSimpleGroup
  have hG06 : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hHallMof, -, -⟩ :=
    haveI : Fintype G := Fintype.ofFinite G
    h₁ G ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩ M hM
  obtain ⟨hHallTof, -, hSTcomm⟩ :=
    haveI : Fintype G := Fintype.ofFinite G
    h₁ G ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩ T hT
  obtain ⟨hnonconj, hcent, himp⟩ :=
    h₄ G hG M hM E hEM hsd p (Or.inl hpτ) P (hPE.trans hEM) hPcard T hT hNT
  have hVS : V ≤ sigmaCore M := hVCent.trans inf_le_left
  have hVcP : V ≤ centralizer (P : Set G) := hVCent.trans inf_le_right
  have hVT : V ≤ T := (hVcP.trans (centralizer_le_normalizer _)).trans hNT
  have hRE : R ≤ E := hRCE.trans inf_le_left
  have hRcP : R ≤ centralizer (P : Set G) := hRCE.trans inf_le_right
  have hRT : R ≤ T := (hRcP.trans (centralizer_le_normalizer _)).trans hNT
  have hPT : P ≤ T := le_normalizer.trans hNT
  have hQV : (⁅V, R⁆ : Subgroup G) ≤ V := commutator_le_left_of_le_normalizer hRnormV
  have hQST : (⁅V, R⁆ : Subgroup G) ≤ ⁅sigmaCore M ⊓ T, M ⊓ T⁆ :=
    Subgroup.commutator_mono (le_inf hVS hVT) (le_inf (hRE.trans hEM) hRT)
  have hcommne : (⁅sigmaCore M ⊓ T, M ⊓ T⁆ : Subgroup G) ≠ ⊥ := fun h =>
    hQne (le_bot_iff.1 (hQST.trans h.le))
  obtain ⟨hpσT, hpβT'⟩ := himp hcommne
  have hpβT : p ∈ betaPrimes ↥T := hpβT' hpτ
  have hrτT : r ∈ tau1Primes T := by
    by_contra hcon
    have hR : R ≤ centralizer ((sigmaCore M ⊓ T : Subgroup G) : Set G) := by
      refine hcent R (le_inf hRE hRT) fun s hs => ?_
      rw [hRcard, hr.primeFactors, Finset.mem_singleton] at hs
      exact hs ▸ hcon
    have hbot : (⁅sigmaCore M ⊓ T, R⁆ : Subgroup G) = ⊥ :=
      Subgroup.commutator_eq_bot_iff_le_centralizer.2 (le_centralizer_iff.1 hR)
    exact hQne (le_bot_iff.1
      ((Subgroup.commutator_mono (le_inf hVS hVT) le_rfl).trans hbot.le))
  have hVne : V ≠ ⊥ := fun h => hQne (le_bot_iff.1 (hQV.trans h.le))
  have hane : a ≠ 0 := by
    rintro rfl
    exact hVne (Subgroup.card_eq_one.1 (by simpa using hVcard))
  have hqdvdV : q ∣ Nat.card ↥V := by rw [hVcard]; exact dvd_pow_self q hane
  have hqσM : q ∈ sigmaPrimes M :=
    isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) q (Nat.mem_primeFactors.2
      ⟨hq, hqdvdV.trans (Subgroup.card_dvd_of_le hVS), Nat.card_pos.ne'⟩)
  have hnc : ∀ g : G, MulAut.conj g • M ≠ T := by
    intro g hg
    refine hnonconj g⁻¹ ?_
    rw [← hg, CFSG.FeitThompson.Prep09.conjSub_def, inv_inv]
    exact Subgroup.toSubmonoid_inj.mp rfl
  have hqαT : q ∉ alphaPrimes ↥T :=
    Set.disjoint_left.1 (disjoint_sigmaPrimes_alphaPrimes_of_not_conj hG.not_isMulCommutative
      hG.odd_natCard hG.isSolvable_of_ne_top hM hT hnc) hqσM
  have hTM : T ≠ M := fun h =>
    hnonconj 1 (by rw [h, CFSG.FeitThompson.Prep09.conjSub_one])
  have hVab : IsMulCommutative ↥V := by
    by_contra hcon
    obtain ⟨M', -, huniq⟩ := h₂ G
      ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
      q a V hq (Nat.one_le_iff_ne_zero.2 hane) hVcard hcon
    exact hTM ((huniq T ⟨hT, hVT⟩).trans (huniq M ⟨hM, hVS.trans (sigmaCore_le M)⟩).symm)
  have hrσM : r ∉ sigmaPrimes M := by
    have h := hHallMof.2.notMem_of_mem_primeFactors_index
    rw [index_subgroupOf_left_eq hsd] at h
    exact h r (Nat.mem_primeFactors.2
      ⟨hr, hRcard ▸ Subgroup.card_dvd_of_le hRE, Nat.card_pos.ne'⟩)
  have hrq : r ≠ q := fun h => hrσM (h ▸ hqσM)
  have hcop : (Nat.card ↥R).Coprime (Nat.card ↥V) := by
    rw [hRcard, hVcard]
    exact Nat.Coprime.pow_right _ ((Nat.coprime_primes hr hq).2 hrq)
  have hPA : P ≤ CFSG.FeitThompson.Prep09.alphaCoreIn T :=
    (le_betaCore_of_mem_betaPrimes h₃ hG06 hT hHallTof.2 hSTcomm hp hpβT hPT hPcard).trans
      (betaCore_le_alphaCoreIn T)
  have hPc : P ≤ centralizer ((R ⊔ ⁅V, R⁆ : Subgroup G) : Set G) :=
    (le_centralizer_iff.1 (sup_le hVcP hRcP)).trans (centralizer_le (SetLike.coe_subset_coe.2
      (sup_le (le_sup_right : R ≤ V ⊔ R) (hQV.trans le_sup_left))))
  have hPfix : P ≤ CFSG.FeitThompson.Prep09.centIn
      (CFSG.FeitThompson.Prep09.alphaCoreIn T)
      ((R ⊔ ⁅V, R⁆ : Subgroup G) : Set G) := le_inf hPA hPc
  have hPne : P ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hPcard
    exact hp.one_lt.ne hPcard
  exact ⟨hnonconj, hpσT, hpβT, hrτT, hqσM, hqαT, hVab,
    le_normalizer_commutator_of_le_normalizer hRnormV,
    inf_centralizer_commutator_eq_bot_of_coprime hRnormV hVab hcop, hPfix,
    fun h => hPne (le_bot_iff.1 (h ▸ hPfix))⟩

end

end CFSG.FeitThompson.Proofs
