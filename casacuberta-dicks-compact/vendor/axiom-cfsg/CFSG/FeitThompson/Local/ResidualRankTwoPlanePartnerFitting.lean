/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/ResidualRankTwoPlanePartnerFitting.lean`.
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
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.PiSubgroupInHallSolvable
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianHallTauTwoControlsCentralizers
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonPrimeFixedCoreFittingEnvelope
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.FittingFixedFreeDisplacementInFitting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallKappaSubgroupTI
import CFSG.FeitThompson.Local.KappaFixedPrimeCentralizerSylowUnique
import CFSG.FeitThompson.Local.KappaResidualRankTwoExclusion
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NonabelianAmbientPlaneCentralizer
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.QuotientFittingInvariantComplement
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementAbelianNilpotent
import CFSG.FeitThompson.Local.SigmaConjugateIntersectionCyclic
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerCommonFactor
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type*} [Group G]

theorem commutator_eq_bot_of_le_of_isMulCommutative {F X Y : Subgroup G}
    (hF : IsMulCommutative ↥F) (hX : X ≤ F) (hY : Y ≤ F) : ⁅X, Y⁆ = ⊥ := by
  rw [Subgroup.commutator_eq_bot_iff_le_centralizer]
  intro x hx
  refine Subgroup.mem_centralizer_iff.2 fun y hy => ?_
  exact congrArg Subtype.val (hF.is_comm.comm (⟨y, hY hy⟩ : ↥F) ⟨x, hX hx⟩)

theorem fittingOf_eq_fittingOfNormal [Finite G] (M : Subgroup G) :
    Prep08.fittingOf M = fittingOfNormal M := map_fittingRaw_subtype_eq_fittingOfNormal M

theorem FTS_residual_rank_two_plane_partner_fitting
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_local_pair.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_partner_intersection_complement.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_prime_overgroup_position.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_residual_rank_two_plane_partner_fitting.{u} := by
  intro G _ _ hG M K U A Mstar R H r hs _hne
  have hsimple := hG.isSimpleGroup
  have : Fintype G := Fintype.ofFinite G
  have hFT : IsFTAmbient G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hG04 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG02 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hamb : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hqprime, -, -, -, -, -⟩ := h₈ G hG M K U A Mstar R H r hs
  obtain ⟨hHsplit, hKF⟩ :=
    h₇ G hFT r M K U A Mstar R H (isKappaResidualPartner_of_isKappaResidualSetup hs)
  obtain ⟨hSH, -, -⟩ := h₂ G hG02 H hs.isCoatom_H
  obtain ⟨hSMs, -, -⟩ := h₂ G hG02 Mstar hs.isCoatom_Mstar
  have hDle : H ⊓ Mstar ≤ H := inf_le_left
  have hDπ : ∀ s : ℕ, s.Prime → s ∣ Nat.card ↥(H ⊓ Mstar) → s ∉ sigmaPrimes H := fun s hsp hsd =>
    notMem_sigmaPrimes_of_dvd_natCard_complement hSH.2 hHsplit hsp hsd
  have hFDle : fittingOfNormal (H ⊓ Mstar) ≤ H ⊓ Mstar := fittingOfNormal_le _
  have hFDnil : Group.IsNilpotent ↥(fittingOfNormal (H ⊓ Mstar)) := by
    rw [← map_fittingRaw_subtype_eq_fittingOfNormal]
    exact isNilpotent_map_fittingRaw _
  have hFDab : IsMulCommutative ↥(fittingOfNormal (H ⊓ Mstar)) := by
    refine (FBG_sigma_complement_abelian_nilpotent h₂ h₆ G hG02 H hs.isCoatom_H).1
      (fittingOfNormal (H ⊓ Mstar)) (hFDle.trans hDle) hFDnil (isPiSubgroup_iff.2 fun s hs' => ?_)
    exact hDπ s (Nat.prime_of_mem_primeFactors hs')
      ((Nat.dvd_of_mem_primeFactors hs').trans (Subgroup.card_dvd_of_le hFDle))
  have hsetup03 : Prep03.IsKappaSetup G M K A (K ⊔ A) :=
    { ambient := hamb
      isCoatom := hs.isCoatom_M
      kappa_nonempty := hs.kappa_nonempty
      isHall_K := isHallPiOf_of_isHallPiSubgroupOf ⟨hs.isHall_K.1, hs.isHall_K.2⟩
      A_eq := hs.A_eq
      Z_eq := rfl }
  obtain ⟨Mstar₀, -, huniq, -, hAne, hAHall₀, hKeq₀, -⟩ := h₃ G M K A (K ⊔ A) hsetup03
  have hMs : Mstar = Mstar₀ := huniq Mstar hs.isCoatom_Mstar hs.exists_prime_order_le_K
  rw [← hMs] at hAHall₀ hKeq₀
  have hKeq : sigmaCore Mstar ⊓ centralizer (A : Set G) = K := hKeq₀
  have hAHall : IsHallPiSubgroupOf (kappaPrimes Mstar) A Mstar :=
    ⟨hAHall₀.1, isHallPiSubgroup_subgroupOf_of_isHallPiOf hAHall₀⟩
  obtain ⟨s, hsp, hsdvd⟩ := Nat.exists_prime_and_dvd (n := Nat.card ↥A)
    (fun h => hAne (Subgroup.card_eq_one.1 h))
  have hκMs : (kappaPrimes Mstar).Nonempty :=
    ⟨s, hAHall₀.2.1 s (Nat.mem_primeFactors.2 ⟨hsp, hsdvd, Nat.card_pos.ne'⟩)⟩
  have hKS : K ≤ sigmaCore Mstar := by rw [← hKeq]; exact inf_le_left
  have hKbot : K ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hqprime
    exact Nat.not_prime_one hqprime
  have hKpg : IsPGroup (Nat.card ↥K) ↥K := IsPGroup.of_card (n := 1) (by rw [pow_one])
  have hqσMs : Nat.card ↥K ∈ sigmaPrimes Mstar :=
    mem_sigmaPrimes_of_isPGroup_le_sigmaCore hqprime hKbot hKpg hKS
  have hZcard : Nat.card ↥(sigmaCore Mstar ⊓ centralizer (A : Set G)) = Nat.card ↥K := by
    rw [hKeq]
  obtain ⟨hQnormal, hQsylow, hCF, -⟩ :=
    FTS_common_prime_fixed_core_fitting_envelope h₁ h₄ G hFT Mstar
      (mem_maximalSubgroups.2 hs.isCoatom_Mstar) hκMs A hAHall (Nat.card ↥K) hqprime hZcard
  rw [hKeq] at hCF
  have hsetupMs : Prep03.IsKappaSetup G Mstar A K (A ⊔ K) :=
    { ambient := hamb
      isCoatom := hs.isCoatom_Mstar
      kappa_nonempty := hκMs
      isHall_K := hAHall₀
      A_eq := hKeq.symm
      Z_eq := rfl }
  obtain ⟨-, -, huniqSylow⟩ :=
    FNI_kappa_fixed_prime_centralizer_and_sylow_uniqueness h₂ h₄ h₉ G Mstar A K (A ⊔ K) hsetupMs
  obtain ⟨hQuniq', -⟩ := huniqSylow (Nat.card ↥K) (pCoreOf (Nat.card ↥K) Mstar) hqprime
    dvd_rfl ⟨hQsylow.1, hQsylow.2⟩
  have hQuniq : IsUniqueMaximalOvergroup (Prep08.pCoreOfSubgroup (Nat.card ↥K) Mstar) Mstar :=
    ⟨hs.isCoatom_Mstar, hQsylow.1, fun T hT hQT => hQuniq' T hT hQT⟩
  have hQsyl08 :
      Prep08.IsSylowOf (Nat.card ↥K) (Prep08.pCoreOfSubgroup (Nat.card ↥K) Mstar) Mstar :=
    (Prep08.isSylowOf_iff_natCard hqprime (Prep08.pCoreOfSubgroup_le _ _)).2 hQsylow.2
  have hQnorm : Mstar ≤ normalizer
      ((Prep08.pCoreOfSubgroup (Nat.card ↥K) Mstar : Subgroup G) : Set G) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer (pCoreOf_le (Nat.card ↥K) Mstar)).1 hQnormal
  refine ⟨fun p hp B hBD hBplane => ?_, fun p hp => ?_⟩
  ·
    obtain ⟨hpp, hpσH, hprankH⟩ := mem_tauTwoPrimes_iff.1 hp
    have hBH : B ≤ H := hBD.trans inf_le_left
    have hBMs : B ≤ Mstar := hBD.trans inf_le_right
    have hBplane04 : _root_.CFSG.FeitThompson.IsElementaryAbelianPlane p B :=
      nonempty_mulEquiv_pi_of_isElementaryAbelian hpp hBplane.1 hBplane.2
    obtain ⟨hBnormD, -, -, -, -⟩ := h₅ G hG04 p H B (H ⊓ Mstar)
      ⟨hs.isCoatom_H, hpp, hpσH, hBH, hBplane04⟩ ⟨hs.isCoatom_H, hHsplit⟩ hBD
    have hBab : IsMulCommutative ↥B := hBplane.isMulCommutative
    have hBnil : Group.IsNilpotent ↥B := isNilpotent_of_isMulCommutative ↥B
    have hBF : B ≤ fittingOfNormal (H ⊓ Mstar) := by
      rw [← map_fittingRaw_subtype_eq_fittingOfNormal]
      exact le_map_fittingRaw_of_le_normalizer hBD hBnormD hBnil
    have hBK : ⁅B, K⁆ = ⊥ := commutator_eq_bot_of_le_of_isMulCommutative hFDab hBF hKF
    have hKB : ⁅K, B⁆ = ⊥ := commutator_eq_bot_of_le_of_isMulCommutative hFDab hKF hBF
    have hBcard : Nat.card ↥(B.subgroupOf Mstar) = p ^ 2 := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hBMs).toEquiv, hBplane.2]
    have hpσMs : p ∈ sigmaPrimes Mstar := by
      by_contra hpn
      have hsolv : Group.IsSolvable ↥Mstar := hG.isSolvable_of_ne_top Mstar hs.isCoatom_Mstar.1
      have hBπ : IsPiSubgroup ((sigmaPrimes Mstar)ᶜ) (B.subgroupOf Mstar) := by
        refine isPiSubgroup_iff.2 fun t ht => ?_
        have htp : t.Prime := Nat.prime_of_mem_primeFactors ht
        have htd : t ∣ p ^ 2 := hBcard ▸ Nat.dvd_of_mem_primeFactors ht
        rw [(Nat.prime_dvd_prime_iff_eq htp hpp).1 (htp.dvd_of_dvd_pow htd)]
        exact hpn
      obtain ⟨E', hE'hall, hBE'⟩ := exists_isHallSubgroup_ge_of_isPiSubgroup hBπ
      have hEMs : E'.map Mstar.subtype ≤ Mstar := map_subtype_le _
      have hEsub : (E'.map Mstar.subtype).subgroupOf Mstar = E' := by
        rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective Mstar.subtype_injective]
      have hE'hall2 : IsHallSubgroup ((sigmaPrimes Mstar)ᶜ)
          ((E'.map Mstar.subtype).subgroupOf Mstar) := by rw [hEsub]; exact hE'hall
      have hBE : B ≤ E'.map Mstar.subtype := by
        have h2 := Subgroup.map_mono (f := Mstar.subtype) hBE'
        rwa [Subgroup.map_subgroupOf_eq_of_le hBMs] at h2
      obtain ⟨hsup, hinf⟩ := sup_eq_and_inf_eq_bot_of_isHallSubgroup_compl
        (sigmaCore_le Mstar) hEMs (isHallSubgroup_iff_isHallPiSubgroup.2 hSMs.2)
        hE'hall2 (hEMs.trans (le_normalizer_sigmaCore Mstar))
      have hcompl : FreeCore.IsInternalSemidirectProduct Mstar (sigmaCore Mstar)
          (E'.map Mstar.subtype) :=
        ⟨hsup, le_normalizer_sigmaCore Mstar, disjoint_iff.2 hinf⟩
      obtain ⟨-, -, hCB, -, -⟩ := h₅ G hG04 p Mstar B (E'.map Mstar.subtype)
        ⟨hs.isCoatom_Mstar, hpp, hpn, hBMs, hBplane04⟩ ⟨hs.isCoatom_Mstar, hcompl⟩ hBE
      have hKE : K ≤ E'.map Mstar.subtype :=
        le_trans (Subgroup.commutator_eq_bot_iff_le_centralizer.1 hKB) hCB
      have hqmem : Nat.card ↥K
          ∈ (Nat.card ↥((E'.map Mstar.subtype).subgroupOf Mstar)).primeFactors := by
        rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hEMs).toEquiv]
        exact Nat.mem_primeFactors.2 ⟨hqprime, Subgroup.card_dvd_of_le hKE, Nat.card_pos.ne'⟩
      exact isPiNumber_iff.1 hE'hall2.natCard _ hqmem hqσMs
    have hBπMs : IsPiSubgroup (sigmaPrimes Mstar) (B.subgroupOf Mstar) := by
      refine isPiSubgroup_iff.2 fun t ht => ?_
      have htp : t.Prime := Nat.prime_of_mem_primeFactors ht
      have htd : t ∣ p ^ 2 := hBcard ▸ Nat.dvd_of_mem_primeFactors ht
      rw [(Nat.prime_dvd_prime_iff_eq htp hpp).1 (htp.dvd_of_dvd_pow htd)]
      exact hpσMs
    have hBS : B ≤ sigmaCore Mstar := by
      have h1 := hSMs.2.le_of_isPiSubgroup hBπMs
      have h2 := Subgroup.map_mono (f := Mstar.subtype) h1
      rwa [Subgroup.map_subgroupOf_eq_of_le hBMs,
        Subgroup.map_subgroupOf_eq_of_le (sigmaCore_le Mstar)] at h2
    have hBFMs : B ≤ fittingOfNormal Mstar :=
      le_trans (le_inf hBS (Subgroup.commutator_eq_bot_iff_le_centralizer.1 hBK)) hCF
    refine ⟨hqprime, hBK, hpσMs, ?_, hQsyl08, hQnorm, hQuniq⟩
    rw [fittingOf_eq_fittingOfNormal]
    exact hBFMs
  ·
    obtain ⟨hpp, hpσH, hprankH⟩ := mem_tauTwoPrimes_iff.1 hp
    have hfq := Fact.mk hpp
    obtain ⟨P⟩ := (Sylow.nonempty : Nonempty (Sylow p ↥(H ⊓ Mstar)))
    have hP'le : (P : Subgroup ↥(H ⊓ Mstar)).map (H ⊓ Mstar).subtype ≤ H ⊓ Mstar :=
      map_subtype_le _
    have hpS : ¬ p ∣ Nat.card ↥(sigmaCore H) :=
      not_dvd_natCard_sigmaCore_of_notMem_sigmaPrimes hpp hpσH
    have hfac : (Nat.card ↥H).factorization p = (Nat.card ↥(H ⊓ Mstar)).factorization p :=
      factorization_eq_of_isInternalSemidirectProduct hHsplit hpS
    have hP'card : Nat.card ↥((P : Subgroup ↥(H ⊓ Mstar)).map (H ⊓ Mstar).subtype)
        = p ^ (Nat.card ↥H).factorization p := by
      rw [Subgroup.card_subtype, P.card_eq_multiplicity, hfac]
    obtain ⟨B, hBP, hBea, hBcard⟩ :=
      exists_isElementaryAbelian_natCard_eq_sq_le_of_isSylow hpp (hP'le.trans inf_le_left) hP'card
        hprankH
    exact ⟨B, hBP.trans hP'le, hBea, hBcard⟩

end

end CFSG.FeitThompson.Proofs
