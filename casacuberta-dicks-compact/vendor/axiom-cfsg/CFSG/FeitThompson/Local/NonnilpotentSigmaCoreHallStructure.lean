/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonnilpotentSigmaCoreHallStructure.lean`.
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
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.SolvableHallExistence
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.ExceptionalPrimeFixedConfiguration
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreInSigmaCore
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallCutoffPrimeTorsionNormal
import CFSG.FeitThompson.Local.HallKappaSubgroupTI
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.OutsideSigmaKappaSylowCoreNilpotent
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ResidualComplementNilpotentCore
import CFSG.FeitThompson.Local.SolvableDerivedKernelCommutators
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup
open Pointwise

universe u

variable {G : Type u} [Group G] [Finite G]

theorem kappaPrimes_nonempty
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : Statements.FTS_outside_sigma_plane_structure.{u})
    (hG : IsFBGAmbient G) {M : Subgroup G} (hM : IsCoatom M)
    (hSnotnil : ¬ Group.IsNilpotent ↥(sigmaCore M)) : (kappaPrimes M).Nonempty := by
  have _i : Fintype G := Fintype.ofFinite G
  have hG02 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨hHallOf, -, hSle⟩ := h₁ G hG02 M hM
  have hSM : sigmaCore M ≤ M := sigmaCore_le M
  have hSlt : sigmaCore M < M := by
    refine lt_of_le_of_ne hSM ?_
    intro heq
    have : Group.IsSolvable ↥M := hG.isSolvable M hM.1
    rw [heq] at hSle
    have hMbot : M = ⊥ := eq_bot_of_isSolvable_of_le_commutator_self M hSle
    exact hSnotnil (by rw [heq, hMbot]; infer_instance)
  have hidxne : ((sigmaCore M).subgroupOf M).index ≠ 1 := fun h =>
    absurd (Subgroup.subgroupOf_eq_top.1 (Subgroup.index_eq_one.1 h)) hSlt.not_ge
  obtain ⟨p, hp, hpdvd⟩ := Nat.exists_prime_and_dvd hidxne
  have _fp := Fact.mk hp
  have hpσ : p ∉ sigmaPrimes M := hHallOf.2.notMem_of_mem_primeFactors_index p
    (Nat.mem_primeFactors.2 ⟨hp, hpdvd, Subgroup.index_ne_zero_of_finite⟩)
  have hpM : p ∣ Nat.card ↥M := hpdvd.trans (Subgroup.index_dvd_card _)
  obtain ⟨S₀⟩ : Nonempty (Sylow p ↥M) := inferInstance
  by_contra hempty
  have hpκ : p ∉ kappaPrimes M := fun h => hempty ⟨p, h⟩
  have hGmin : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨-, -, hnil⟩ := FNI_outside_sigma_kappa_sylow_core_nilpotent h₁ h₄ h₅ G hGmin p M
    ((S₀ : Subgroup ↥M).map M.subtype) hM hp hpM
    (by rintro (h | h); exacts [hpσ h, hpκ h]) ⟨S₀, rfl⟩
  exact hSnotnil hnil

theorem hallPiSubgroupOf_kappaPrimes_exists {M : Subgroup G} (hMsolv : Group.IsSolvable ↥M) :
    ∃ K : Subgroup G, IsHallPiSubgroupOf (kappaPrimes M) K M := by
  have := hMsolv
  obtain ⟨K₀, hK₀⟩ := exists_isHallSubgroup (X := ↥M) (kappaPrimes M)
  refine ⟨K₀.map M.subtype, Subgroup.map_subtype_le _, ?_⟩
  rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective M.subtype_injective]
  exact isHallSubgroup_iff_isHallPiSubgroup.1 hK₀

theorem isInternalSemidirectProduct_sigmaCore
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₄ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : Statements.FTS_outside_sigma_plane_structure.{u})
    (hG : IsFBGAmbient G) {M K : Subgroup G} (hM : IsCoatom M)
    (hSnotnil : ¬ Group.IsNilpotent ↥(sigmaCore M)) (hκ : (kappaPrimes M).Nonempty)
    (hK : IsHallPiSubgroupOf (kappaPrimes M) K M) :
    Prep03.IsSemidirect M (sigmaCore M) K ∧ K ≠ ⊥ := by
  have _i : Fintype G := Fintype.ofFinite G
  have hG02 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hamb03 : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hKH : Prep03.IsHallPiOf (kappaPrimes M) K M :=
    CFSG.FeitThompson.isHallPiOf_of_isHallPiSubgroupOf hK
  obtain ⟨hKbot, U, E₁, -, -, hsemiM, hsemiUK, -⟩ := h₂ G hamb03 M K hM hκ hKH
  have hUM : U ≤ M := le_sup_left.trans hsemiM.2.1
  have hHne : hallCoreIn M ≠ sigmaCore M := fun h =>
    hSnotnil ((FBG_normal_hall_core_sigma_containment.{u} G hG M hM).2.1 h)
  have hU : U = ⊥ :=
    (FBG_residual_complement_nilpotent_core h₁ h₄ h₅ G hG02 M hM K U hK hUM
      (CFSG.FeitThompson.isInternalSemidirectProduct_of_isSemidirect hsemiM)
      (CFSG.FeitThompson.isInternalSemidirectProduct_of_isSemidirect
        hsemiUK)).2 hHne
  refine ⟨?_, hKbot⟩
  have h := hsemiM
  rwa [hU, bot_sup_eq] at h

theorem natCard_prime_of_isHallPiSubgroupOf_kappaPrimes
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₃ : Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (h₄ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : Statements.FTS_outside_sigma_plane_structure.{u})
    (hG : IsFBGAmbient G) {M K : Subgroup G} (hM : IsCoatom M)
    (hSnotnil : ¬ Group.IsNilpotent ↥(sigmaCore M)) (hκ : (kappaPrimes M).Nonempty)
    (hK : IsHallPiSubgroupOf (kappaPrimes M) K M) :
    FreeCore.IsInternalSemidirectProduct M (sigmaCore M) K ∧ (Nat.card ↥K).Prime ∧
      (Nat.card ↥(centralizerWithin (sigmaCore M) K)).Prime := by
  have _i : Fintype G := Fintype.ofFinite G
  have hG02 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hamb03 : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hKH : Prep03.IsHallPiOf (kappaPrimes M) K M :=
    CFSG.FeitThompson.isHallPiOf_of_isHallPiSubgroupOf hK
  obtain ⟨hsd, hKbot⟩ :=
    isInternalSemidirectProduct_sigmaCore h₁ h₂ h₄ h₅ hG hM hSnotnil hκ hK
  have hsdFC : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) K :=
    CFSG.FeitThompson.isInternalSemidirectProduct_of_isSemidirect hsd
  have hAeq : Prep03.cent (sigmaCore M) (K : Set G) = centralizerWithin (sigmaCore M) K := rfl
  have hsetup : Prep03.IsKappaSetup G M K (Prep03.cent (sigmaCore M) (K : Set G))
      (K ⊔ Prep03.cent (sigmaCore M) (K : Set G)) :=
    { ambient := hamb03
      isCoatom := hM
      kappa_nonempty := hκ
      isHall_K := hKH
      A_eq := rfl
      Z_eq := rfl }
  obtain ⟨-, -, hAprime, hAall⟩ := h₃ G M K _ _ hsetup hsd
  have hcent : ∀ k ∈ K, k ≠ 1 →
      sigmaCore M ⊓ centralizer ({k} : Set G) = Prep03.cent (sigmaCore M) (K : Set G) := by
    intro k hk hk1
    have hXK : zpowers k ≤ K := zpowers_le.2 hk
    have hXbot : zpowers k ≠ ⊥ := fun h => hk1 (Subgroup.mem_bot.1 (h ▸ mem_zpowers k))
    have hcz : centralizer ({k} : Set G) = centralizer ((zpowers k : Subgroup G) : Set G) := by
      rw [zpowers_eq_closure, Subgroup.centralizer_closure]
    rw [hcz]
    exact hAall (zpowers k) hXK hXbot
  obtain ⟨hKprime, -⟩ :=
    FBG_prime_fixed_exceptional_hall_core h₁ G hG02 M hM K hKbot hK.1 hsdFC hSnotnil _ hAprime
      (Prep03.cent (sigmaCore M) (K : Set G)) rfl rfl hcent (hallCoreIn M) rfl
  exact ⟨hsdFC, hKprime, hAeq ▸ hAprime⟩

theorem hallCore_and_fitting_structure
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₃ : Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (h₄ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : Statements.FTS_outside_sigma_plane_structure.{u})
    (hG : IsFBGAmbient G) {M : Subgroup G} (hM : IsCoatom M)
    (hSnotnil : ¬ Group.IsNilpotent ↥(sigmaCore M)) (hκ : (kappaPrimes M).Nonempty) :
    ⊥ < hallCoreIn M ∧ hallCoreIn M < sigmaCore M ∧ sigmaCore M = ⁅M, M⁆ ∧
      IsNilpotentQuotient (⁅M, M⁆ : Subgroup G) (hallCoreIn M) ∧
      ⁅(⁅M, M⁆ : Subgroup G), (⁅M, M⁆ : Subgroup G)⁆ ≤ mixedFitting M ∧
      ((mixedFitting M : Set G) = (hallCoreIn M : Set G) *
        ((centralizerWithin M (hallCoreIn M) : Subgroup G) : Set G)) ∧
      mixedFitting M < ⁅M, M⁆ ∧
      normalizer (sharp (mixedFitting M)) = M ∧
      ∀ g : G, g ∉ M → sharp (mixedFitting M) ∩ conjSet (sharp (mixedFitting M)) g = ∅ := by
  have _i : Fintype G := Fintype.ofFinite G
  have hG02 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hamb03 : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hMsolv : Group.IsSolvable ↥M := hG.isSolvable M hM.1
  obtain ⟨K, hK⟩ := hallPiSubgroupOf_kappaPrimes_exists hMsolv
  have hKH : Prep03.IsHallPiOf (kappaPrimes M) K M :=
    CFSG.FeitThompson.isHallPiOf_of_isHallPiSubgroupOf hK
  obtain ⟨hsd, hKbot⟩ :=
    isInternalSemidirectProduct_sigmaCore h₁ h₂ h₄ h₅ hG hM hSnotnil hκ hK
  have hsdFC : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) K :=
    CFSG.FeitThompson.isInternalSemidirectProduct_of_isSemidirect hsd
  have hsetup : Prep03.IsKappaSetup G M K (Prep03.cent (sigmaCore M) (K : Set G))
      (K ⊔ Prep03.cent (sigmaCore M) (K : Set G)) :=
    { ambient := hamb03
      isCoatom := hM
      kappa_nonempty := hκ
      isHall_K := hKH
      A_eq := rfl
      Z_eq := rfl }
  obtain ⟨-, -, hAprime, hAall⟩ := h₃ G M K _ _ hsetup hsd
  have hcent : ∀ k ∈ K, k ≠ 1 →
      sigmaCore M ⊓ centralizer ({k} : Set G) = Prep03.cent (sigmaCore M) (K : Set G) := by
    intro k hk hk1
    have hXK : zpowers k ≤ K := zpowers_le.2 hk
    have hXbot : zpowers k ≠ ⊥ := fun h => hk1 (Subgroup.mem_bot.1 (h ▸ mem_zpowers k))
    have hcz : centralizer ({k} : Set G) = centralizer ((zpowers k : Subgroup G) : Set G) := by
      rw [zpowers_eq_closure, Subgroup.centralizer_closure]
    rw [hcz]
    exact hAall (zpowers k) hXK hXbot
  obtain ⟨-, hHbot, hHS, hSeq, hnilq, hcomm, hFeq, hFlt, hnorm, hTI⟩ :=
    FBG_prime_fixed_exceptional_hall_core h₁ G hG02 M hM K hKbot hK.1 hsdFC hSnotnil _ hAprime
      (Prep03.cent (sigmaCore M) (K : Set G)) rfl rfl hcent (hallCoreIn M) rfl
  have hFcoe : CFSG.FeitThompson.fittingIn M = mixedFitting M := by
    rw [mixedFitting_eq]; rfl
  have hsharp : fittingRawSharp M = sharp (mixedFitting M) := by
    rw [fittingRawSharp_eq, mixedFitting_eq]; rfl
  have hHne : hallCoreIn M ≠ sigmaCore M := fun h =>
    hSnotnil ((FBG_normal_hall_core_sigma_containment.{u} G hG M hM).2.1 h)
  rw [hFcoe] at hcomm hFeq hFlt
  refine ⟨bot_lt_iff_ne_bot.2 hHbot, lt_of_le_of_ne hHS hHne, hSeq, hnilq, hcomm, hFeq, hFlt, ?_,
    fun g hg => ?_⟩
  · rw [← hsharp]; exact hnorm
  · rw [← hsharp]; exact hTI g hg

theorem FBG_nonnilpotent_sigma_core_hall_structure
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₃ : Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u})
    (h₄ : Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : Statements.FTS_outside_sigma_plane_structure.{u}) :
    Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u} := by
  intro G _ _ hG M hM hSnotnil
  have hκ : (kappaPrimes M).Nonempty := kappaPrimes_nonempty h₁ h₄ h₅ hG hM hSnotnil
  obtain ⟨h6, h7, h8, h9, h10, h11, h12, h13, h14⟩ :=
    hallCore_and_fitting_structure h₁ h₂ h₃ h₄ h₅ hG hM hSnotnil hκ
  exact ⟨hκ, fun K hKM hKhall => natCard_prime_of_isHallPiSubgroupOf_kappaPrimes h₁ h₂ h₃ h₄ h₅ hG
    hM hSnotnil hκ ⟨hKM, hKhall⟩, h6, h7, h8, h9, h10, h11, h12, h13, h14⟩

end

end CFSG.FeitThompson.Proofs
