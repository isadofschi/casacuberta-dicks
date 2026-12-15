/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaResidualPrimeOvergroupPosition.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.NilpotentSylowNormalCharacteristic
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonSylowNormalizerBetaFactor
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaFixedCoreMeetsNoConjugateMaximal
import CFSG.FeitThompson.Local.KappaGlobalPairExhaustion
import CFSG.FeitThompson.Local.KappaNontrivialComplementStructure
import CFSG.FeitThompson.Local.KappaResidualComplementNormalizerEscape
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaPrimesWellDefined
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson
open CFSG.FeitThompson.Prep03

universe u

variable {G : Type*} [Group G]

theorem conjBy_eq_prep08_conjSubgroup (Y : Subgroup G) (g : G) :
    conjBy Y g = Prep08.conjSubgroup Y g := (rfl)

theorem conjSub_eq_prep08_conjSubgroup (Y : Subgroup G) (g : G) :
    conjSub Y g = Prep08.conjSubgroup Y g := (conj_smul_eq_map_conj g⁻¹ Y).symm

theorem prep09_conjSub_eq_prep08_conjSubgroup (Y : Subgroup G) (g : G) :
    Prep09.conjSub g Y = Prep08.conjSubgroup Y g := (conj_smul_eq_map_conj g⁻¹ Y).symm

theorem natCard_prep08_conjSubgroup (Y : Subgroup G) (g : G) :
    Nat.card ↥(Prep08.conjSubgroup Y g) = Nat.card ↥Y := natCard_conj_smul g⁻¹ Y

theorem sigmaPrimes_prep08_conjSubgroup [Finite G] (M : Subgroup G) (g : G) :
    sigmaPrimes (Prep08.conjSubgroup M g) = sigmaPrimes M := sigmaPrimes_conj_smul M g⁻¹

theorem prep08_conjSubgroup_eq_self_of_mem {M : Subgroup G} {g : G} (hg : g ∈ M) :
    Prep08.conjSubgroup M g = M := Subgroup.conj_smul_eq_self_of_mem (inv_mem hg)

theorem natCard_eq_mul_of_isDirect [Finite G] {Z K A : Subgroup G} (h : IsDirect Z K A) :
    Nat.card ↥Z = Nat.card ↥K * Nat.card ↥A := by
  have hAK : A ≤ normalizer ((K : Subgroup G) : Set G) := by
    refine le_trans ?_ (Subgroup.centralizer_le_normalizer _)
    rw [← Subgroup.commutator_eq_bot_iff_le_centralizer, Subgroup.commutator_comm]
    exact h.2.2.2.2
  rw [← h.2.2.1]
  exact natCard_sup_eq_mul_of_le_normalizer hAK h.2.2.2.1

theorem FTS_kappa_residual_prime_overgroup_position
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_pair_hall_intersection.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_sigma_prime_separation.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_prime_overgroup_position.{u} := by
  have hexh := FNI_kappa_global_pair_exhaustion h₁ h₂ h₄ h₉
  have hdisjK := FTS_kappa_fixed_core_outside_conjugate_disjoint h₁ h₄ h₉
  intro G _ _ hG M K U A Mstar R H r hs
  have : Fintype G := Fintype.ofFinite G
  have hFBG : CFSG.FeitThompson.IsFBGAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hFT : CFSG.FeitThompson.IsFTAmbient G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hamb : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG09 : Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hKM : K ≤ M := hs.isHall_K.1
  have hUM : U ≤ M := hs.isHall_U.1
  have hKhall7 : CFSG.FeitThompson.IsHallPiSubgroupOf (kappaPrimes M) K M :=
    ⟨hs.isHall_K.1, hs.isHall_K.2⟩
  have hKres : CFSG.FeitThompson.IsKappaResidualSetup M K U :=
    { isCoatom := hs.isCoatom_M
      kappaPrimes_nonempty := hs.kappa_nonempty
      le_M_K := hKM
      hall_K := hs.isHall_K.2
      le_M_U := hUM
      ne_bot_U := hs.U_ne_bot
      semidirect_M := hs.semidirect_M
      semidirect_UK := hs.semidirect_UK }
  have hKprime : (Nat.card ↥K).Prime :=
    (FBG_kappa_nontrivial_complement_structure h₁ h₄ h₅ h₆ h₇ G hFBG M K U hKres).1
  have hKbot : K ≠ ⊥ := fun h => by
    rw [h, Subgroup.card_bot] at hKprime; exact hKprime.one_lt.ne' rfl
  have : Fact r.Prime := ⟨hs.prime_r⟩
  have hUab : IsMulCommutative ↥U := hs.isMulCommutative_U
  have hUnil : Group.IsNilpotent ↥U := @isNilpotent_of_isMulCommutative ↥U _ hUab
  obtain ⟨S, hSR⟩ := hs.isSylow_R
  have hSchar : (S : Subgroup ↥U).Characteristic := sylow_characteristic_of_isNilpotent S
  have hUKR : (U ⊔ K : Subgroup G) ≤ normalizer ((R : Subgroup G) : Set G) := by
    rw [← hSR]
    exact le_normalizer_map_subtype_of_characteristic _ hs.semidirect_UK.le_normalizer
  have hUKH : (U ⊔ K : Subgroup G) ≤ H := hUKR.trans hs.normalizer_R_le
  have hKH : K ≤ H := le_sup_right.trans hUKH
  have hUH : U ≤ H := le_sup_left.trans hUKH
  have hrπ : r ∈ {p : ℕ | p.Prime ∧ p ∉ sigmaPrimes M ∧ p ∉ kappaPrimes M} :=
    isPiSubgroup_iff.1 (CFSG.FeitThompson.IsHallPiSubgroupOf.isPiSubgroup ⟨hs.isHall_U.1, hs.isHall_U.2⟩)
      r (Nat.mem_primeFactors.2 ⟨hs.prime_r, hs.r_dvd, Nat.card_pos.ne'⟩)
  have hRU : R ≤ U := hSR ▸ Subgroup.map_subtype_le _
  have hRcardU : Nat.card ↥R = r ^ (Nat.card ↥U).factorization r := by
    rw [← hSR, Subgroup.card_subtype]; exact S.card_eq_multiplicity
  have hfacUM : (Nat.card ↥M).factorization r = (Nat.card ↥U).factorization r :=
    factorization_natCard_eq_of_isHallPiSubgroup_subgroupOf hs.prime_r hs.isHall_U.1
      hs.isHall_U.2 hrπ
  have hRcardM : Nat.card ↥R = r ^ (Nat.card ↥M).factorization r := by
    rw [hRcardU, hfacUM]
  have hrdvdM : r ∣ Nat.card ↥M := hs.r_dvd.trans (Subgroup.card_dvd_of_le hUM)
  have hHM : ∀ g : G, H ≠ Prep08.conjSubgroup M g := by
    intro g hHeq
    have hcard : Nat.card ↥H = Nat.card ↥M := by
      rw [hHeq, natCard_prep08_conjSubgroup]
    have hrσH : r ∈ sigmaPrimes H := by
      rw [mem_sigmaPrimes_iff_exists_subgroup hs.prime_r]
      exact ⟨hcard ▸ hrdvdM, R, hRU.trans hUH, by rw [hRcardM, hcard], hs.normalizer_R_le⟩
    rw [hHeq, sigmaPrimes_prep08_conjSubgroup] at hrσH
    exact hrπ.2.1 hrσH
  have hKsetup : Prep03.IsKappaSetup G M K A (K ⊔ A) :=
    { ambient := hamb
      isCoatom := hs.isCoatom_M
      kappa_nonempty := hs.kappa_nonempty
      isHall_K := isHallPiOf_of_isHallPiSubgroupOf hKhall7
      A_eq := hs.A_eq
      Z_eq := rfl }
  obtain ⟨Ms, ⟨hMsCo, hMsEx⟩, hMsUniq, -, hAne, hAhall, hcentK, hZdir, -, -, -, -, -, -⟩ :=
    h₂ G M K A (K ⊔ A) hKsetup
  have hMsEqStar : Mstar = Ms := hMsUniq Mstar hs.isCoatom_Mstar hs.exists_prime_order_le_K
  subst hMsEqStar
  have hcentK' : sigmaCore Mstar ⊓ centralizer ((A : Subgroup G) : Set G) = K := hcentK
  have hKSMs : K ≤ sigmaCore Mstar := by rw [← hcentK']; exact inf_le_left
  obtain ⟨a, haA⟩ : ∃ a : ℕ, a ∈ (Nat.card ↥A).primeFactors := by
    obtain ⟨a, ha, had⟩ := Nat.exists_prime_and_dvd
      (n := Nat.card ↥A) (fun h => hAne (Subgroup.card_eq_one.1 h))
    exact ⟨a, Nat.mem_primeFactors.2 ⟨ha, had, Nat.card_pos.ne'⟩⟩
  have hκMs : (kappaPrimes Mstar).Nonempty := ⟨a, hAhall.2.1 a haA⟩
  have hAhall7 : CFSG.FeitThompson.IsHallPiSubgroupOf (kappaPrimes Mstar) A Mstar :=
    isHallPiSubgroupOf_of_isHallPiOf hAhall (fun _ _ => Iff.rfl)
  have hHMs : ∀ g : G, H ≠ Prep08.conjSubgroup Mstar g := by
    intro g hHeq
    have hgMs : g ∈ Mstar := by
      by_contra hg
      have hbot := hdisjK G hFT Mstar hMsCo hκMs A hAhall7 g hg
      rw [hcentK'] at hbot
      have hKle : K ≤ conjBy Mstar g := by
        rw [conjBy_eq_prep08_conjSubgroup, ← hHeq]; exact hKH
      exact hKbot (le_bot_iff.1 ((le_inf le_rfl hKle).trans hbot.le))
    rw [prep08_conjSubgroup_eq_self_of_mem hgMs] at hHeq
    subst hHeq
    obtain ⟨-, -, hMinter, -⟩ := h₃ G M K A (K ⊔ A) H hKsetup hMsCo hMsEx hMsUniq
    have hUZ : U ≤ (K ⊔ A : Subgroup G) := hMinter ▸ le_inf hUM hUH
    have hrZ : r ∣ Nat.card ↥K * Nat.card ↥A := by
      rw [← natCard_eq_mul_of_isDirect hZdir]
      exact hs.r_dvd.trans (Subgroup.card_dvd_of_le hUZ)
    rcases (Nat.Prime.dvd_mul hs.prime_r).1 hrZ with hrK | hrA
    · exact hrπ.2.2 (isPiSubgroup_iff.1 hKhall7.isPiSubgroup r
        (Nat.mem_primeFactors.2 ⟨hs.prime_r, hrK, Nat.card_pos.ne'⟩))
    · refine hrπ.2.1 ?_
      have hAS : A ≤ sigmaCore M := hs.A_eq ▸ inf_le_left
      exact isPiSubgroup_iff.1 ((isPiSubgroup_sigmaCore M).of_le hAS) r
        (Nat.mem_primeFactors.2 ⟨hs.prime_r, hrA, Nat.card_pos.ne'⟩)
  have hκH : kappaPrimes H = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem]
    intro p hp
    obtain ⟨g, hg⟩ :=
      hexh G M K A (K ⊔ A) Mstar hKsetup hMsCo hMsEx hMsUniq H hs.isCoatom_H ⟨p, hp⟩
    rcases hg with hg | hg
    · refine hHM g⁻¹ ?_
      rw [← conjSub_eq_prep08_conjSubgroup, ← hg, conjSub_conjSub, mul_inv_cancel, conjSub_one]
    · refine hHMs g⁻¹ ?_
      rw [← conjSub_eq_prep08_conjSubgroup, ← hg, conjSub_conjSub, mul_inv_cancel, conjSub_one]
  refine ⟨hKprime, hUKH, hHM, hHMs, hκH, fun p hp hpK => ?_⟩
  have hqσMs : Nat.card ↥K ∈ sigmaPrimes Mstar :=
    isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore Mstar) _ (Nat.mem_primeFactors.2
      ⟨hKprime, Subgroup.card_dvd_of_le hKSMs, Nat.card_pos.ne'⟩)
  have hpq : p = Nat.card ↥K := (Nat.prime_dvd_prime_iff_eq hp hKprime).1 hpK
  have hsep : sigmaPrimes Mstar ∩ sigmaPrimes H = ∅ :=
    h₈ G hG09 Mstar H hMsCo hs.isCoatom_H
      (fun g => by rw [prep09_conjSub_eq_prep08_conjSubgroup]; exact hHMs g)
  intro hpH
  rw [Set.eq_empty_iff_forall_notMem] at hsep
  exact hsep p ⟨hpq ▸ hqσMs, hpH⟩

end

end CFSG.FeitThompson.Proofs
