/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaResidualLocalNormalizer.lean`.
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
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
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
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallCutoffPrimeTorsionNormal
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NormalProductCoprimeNormalizerFactorization
import CFSG.FeitThompson.Local.OutsideSigmaKappaSylowCoreNilpotent
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SharedSigmaSylowSetup
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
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
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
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
import Mathlib.Tactic.Group
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type u} [Group G]

theorem mem_normalizer_subgroupOf_iff {M U : Subgroup G} (hUM : U ≤ M) (x : ↥M) :
    x ∈ normalizer ((U.subgroupOf M : Subgroup ↥M) : Set ↥M) ↔
      (x : G) ∈ normalizer (U : Set G) := by
  simp only [Subgroup.mem_normalizer_iff]
  refine ⟨fun h g => ⟨fun hg => ?_, fun hg => ?_⟩, fun h n => ?_⟩
  · have := (h ⟨g, hUM hg⟩).1 ((Subgroup.mem_subgroupOf).2 hg)
    simpa [Subgroup.mem_subgroupOf] using this
  · have hgM : g ∈ M := by
      have h1 : (x : G) * g * (x : G)⁻¹ ∈ M := hUM hg
      have h2 : g = (x : G)⁻¹ * ((x : G) * g * (x : G)⁻¹) * (x : G) := by group
      rw [h2]
      exact M.mul_mem (M.mul_mem (M.inv_mem x.2) h1) x.2
    have := (h ⟨g, hgM⟩).2 ((Subgroup.mem_subgroupOf).2 hg)
    simpa [Subgroup.mem_subgroupOf] using this
  · simpa [Subgroup.mem_subgroupOf] using h (n : G)

theorem mem_centralizer_subgroupOf_iff {M U : Subgroup G} (hUM : U ≤ M) (x : ↥M) :
    x ∈ centralizer ((U.subgroupOf M : Subgroup ↥M) : Set ↥M) ↔
      (x : G) ∈ centralizer (U : Set G) := by
  simp only [Subgroup.mem_centralizer_iff]
  exact ⟨fun h g hg => congrArg Subtype.val
      (h (⟨g, hUM hg⟩ : ↥M) ((Subgroup.mem_subgroupOf).2 hg)),
    fun h n hn => Subtype.ext (h (n : G) ((Subgroup.mem_subgroupOf).1 hn))⟩

section

open CFSG.FeitThompson

theorem exists_isSylowSubgroupOf_le [Finite G] {M U : Subgroup G} {r : ℕ} (hr : r.Prime)
    (hU : IsHallPiSubgroupOf {q : ℕ | q.Prime ∧ q ∉ sigmaPrimes M ∧ q ∉ kappaPrimes M} U M)
    (hrU : r ∣ Nat.card ↥U) :
    ∃ R : Subgroup G, R ≤ U ∧ _root_.CFSG.FeitThompson.IsSylowIn r M R := by
  have := Fact.mk hr
  have hrπ : r ∈ {q : ℕ | q.Prime ∧ q ∉ sigmaPrimes M ∧ q ∉ kappaPrimes M} :=
    isPiSubgroup_iff.1 hU.isPiSubgroup r (Nat.mem_primeFactors.2 ⟨hr, hrU, Nat.card_pos.ne'⟩)
  obtain ⟨S⟩ : Nonempty (Sylow r ↥U) := inferInstance
  refine ⟨(S : Subgroup ↥U).map U.subtype, Subgroup.map_subtype_le _, ?_⟩
  rw [_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hr
      ((Subgroup.map_subtype_le _).trans hU.le),
    Subgroup.card_subtype, S.card_eq_multiplicity,
    factorization_natCard_eq_of_isHallPiSubgroupOf hU hr hrπ]

theorem coprime_natCard_sigmaCore_of_isHallPiSubgroupOf [Finite G] {M U : Subgroup G}
    (hU : IsHallPiSubgroupOf {q : ℕ | q.Prime ∧ q ∉ sigmaPrimes M ∧ q ∉ kappaPrimes M} U M) :
    Nat.Coprime (Nat.card ↥(sigmaCore M)) (Nat.card ↥U) := by
  refine (Nat.disjoint_primeFactors Nat.card_pos.ne' Nat.card_pos.ne').1
    (Finset.disjoint_left.2 fun q hq hq' => ?_)
  exact (isPiSubgroup_iff.1 hU.isPiSubgroup q hq').2.1
    (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) q hq)

theorem inf_centralizer_eq_bot_of_isKappaResidualConfig [Finite G]
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (hG : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G) {M K U : Subgroup G}
    (hcfg : IsKappaResidualConfig M K U) (hUbot : U ≠ ⊥) :
    sigmaCore M ⊓ centralizer (U : Set G) = ⊥ := by
  have hone : Nat.card ↥U ≠ 1 := fun h => hUbot (Subgroup.card_eq_one.1 h)
  obtain ⟨r, hr, hrU⟩ := Nat.exists_prime_and_dvd hone
  obtain ⟨R, hRU, hR⟩ := exists_isSylowSubgroupOf_le hr hcfg.isHallCompl hrU
  have hrπ : r ∈ {q : ℕ | q.Prime ∧ q ∉ sigmaPrimes M ∧ q ∉ kappaPrimes M} :=
    isPiSubgroup_iff.1 hcfg.isHallCompl.isPiSubgroup r
      (Nat.mem_primeFactors.2 ⟨hr, hrU, Nat.card_pos.ne'⟩)
  have hrM : r ∣ Nat.card ↥M := hrU.trans (Subgroup.card_dvd_of_le hcfg.isHallCompl.le)
  obtain ⟨-, ⟨A, hAset, -, -, hAC⟩, -⟩ :=
    _root_.CFSG.FeitThompson.Proofs.sylow_outside_sigma_kappa h₂ h₃ hG hcfg.isCoatom hr hrM
      hrπ.2.1 hrπ.2.2 hR
  have hAU : A ≤ U := fun x hx => hRU (hAset ▸ hx : x ∈ {y ∈ (R : Set G) | y ^ r = 1}).1
  exact le_bot_iff.1 ((inf_le_inf_left _ (Subgroup.centralizer_le hAU)).trans hAC.le)

theorem normalizer_inf_eq_of_inf_centralizer_eq_bot [Finite G] {M K U : Subgroup G}
    (hsolv : Group.IsSolvable ↥M) (hcfg : IsKappaResidualConfig M K U)
    (hC : sigmaCore M ⊓ centralizer (U : Set G) = ⊥) :
    normalizer (U : Set G) ⊓ M = U ⊔ K := by
  have := hsolv
  have hUM : U ≤ M := hcfg.isHallCompl.le
  have hUKM : U ⊔ K ≤ M := hcfg.isInternalSemidirectProduct.right_le
  have hSM : sigmaCore M ≤ M := sigmaCore_le M
  have hDJ : (sigmaCore M).subgroupOf M ⊔ (U ⊔ K).subgroupOf M = ⊤ := by
    rw [← Subgroup.subgroupOf_sup hSM hUKM,
      hcfg.isInternalSemidirectProduct.sup_eq, Subgroup.subgroupOf_self]
  have hU'J : U.subgroupOf M ≤ (U ⊔ K).subgroupOf M := Subgroup.comap_mono le_sup_left
  have hcop : Nat.Coprime (Nat.card ↥((sigmaCore M).subgroupOf M))
      (Nat.card ↥(U.subgroupOf M)) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hSM).toEquiv,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hUM).toEquiv]
    exact coprime_natCard_sigmaCore_of_isHallPiSubgroupOf hcfg.isHallCompl
  have hDC : (sigmaCore M).subgroupOf M ⊓
      centralizer ((U.subgroupOf M : Subgroup ↥M) : Set ↥M) = ⊥ := by
    refine le_bot_iff.1 fun x hx => ?_
    obtain ⟨hxD, hxC⟩ := Subgroup.mem_inf.1 hx
    have hx1 : (x : G) = 1 := by
      rw [← Subgroup.mem_bot (G := G), ← hC]
      exact Subgroup.mem_inf.2
        ⟨(Subgroup.mem_subgroupOf).1 hxD, (mem_centralizer_subgroupOf_iff hUM x).1 hxC⟩
    exact Subgroup.mem_bot.2 (Subtype.ext hx1)
  have hJN : (U ⊔ K).subgroupOf M ≤ normalizer ((U.subgroupOf M : Subgroup ↥M) : Set ↥M) := by
    intro x hx
    rw [mem_normalizer_subgroupOf_iff hUM]
    exact hcfg.isInternalSemidirectProduct_complement.le_normalizer
      ((Subgroup.mem_subgroupOf).1 hx)
  have hform := CFSG.FeitThompson.normalizer_eq_inf_centralizer_sup_inf_normalizer
    (D := (sigmaCore M).subgroupOf M) (J := (U ⊔ K).subgroupOf M) (U := U.subgroupOf M)
    hDJ hU'J hcop
  rw [hDC, inf_eq_left.2 hJN, bot_sup_eq] at hform
  refine le_antisymm (fun x hx => ?_) (le_inf ?_ hUKM)
  · obtain ⟨hxN, hxM⟩ := Subgroup.mem_inf.1 hx
    have h1 : (⟨x, hxM⟩ : ↥M) ∈ normalizer ((U.subgroupOf M : Subgroup ↥M) : Set ↥M) :=
      (mem_normalizer_subgroupOf_iff hUM ⟨x, hxM⟩).2 hxN
    rw [hform] at h1
    exact (Subgroup.mem_subgroupOf).1 h1
  · exact hcfg.isInternalSemidirectProduct_complement.le_normalizer

theorem kappa_residual_local_normalizer [Finite G]
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (hG : IsFTAmbient G) {M K U : Subgroup G}
    (hcfg : IsKappaResidualConfig M K U) (hUbot : U ≠ ⊥) :
    sigmaCore M ⊓ centralizer (U : Set G) = ⊥ ∧ normalizer (U : Set G) ⊓ M = U ⊔ K := by
  have hG04 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  have hC : sigmaCore M ⊓ centralizer (U : Set G) = ⊥ :=
    inf_centralizer_eq_bot_of_isKappaResidualConfig h₂ h₃ hG04 hcfg hUbot
  exact ⟨hC, normalizer_inf_eq_of_inf_centralizer_eq_bot
    (hG.isSolvable M hcfg.isCoatom.1) hcfg hC⟩

theorem FTS_kappa_residual_local_normalizer
    (_h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_kappa_residual_local_normalizer.{u} := by
  intro G _ _ hG M K U hcfg hUbot
  exact kappa_residual_local_normalizer h₂ h₃ hG hcfg hUbot

end

end

end CFSG.FeitThompson.Proofs
