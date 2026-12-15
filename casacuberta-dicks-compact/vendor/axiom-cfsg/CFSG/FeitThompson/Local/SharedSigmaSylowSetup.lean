/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SharedSigmaSylowSetup.lean`.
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
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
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
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.OvergroupJoinsInvariantPrimeSubgroups
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerMinimalFittingAbelian
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.QuotientFittingInvariantComplement
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementExistsNontrivial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
import CFSG.FeitThompson.OddOrder.SigmaPrimesWellDefined
import CFSG.FeitThompson.OddOrder.SigmaSylowIsAmbientSylow
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson
open CFSG.FeitThompson.Prep08 _root_.Subgroup Pointwise

universe u

variable {G : Type*} [Group G] [Finite G]

theorem factorization_natCard_eq_of_isHallPiSubgroupOf {π : Set ℕ} {K M : Subgroup G}
    (hHall : IsHallPiSubgroupOf π K M) {q : ℕ} (hqp : q.Prime) (hq : q ∈ π) :
    (Nat.card ↥K).factorization q = (Nat.card ↥M).factorization q := by
  obtain ⟨hKM, hHallπ⟩ := hHall
  have hidx : ¬ q ∣ (K.subgroupOf M).index := fun h =>
    hHallπ.notMem_of_mem_primeFactors_index q
      (Nat.mem_primeFactors.2 ⟨hqp, h, Subgroup.index_ne_zero_of_finite⟩) hq
  have hcard : Nat.card ↥M = Nat.card ↥K * (K.subgroupOf M).index := by
    rw [← natCard_subgroupOf hKM]; exact (Subgroup.card_mul_index _).symm
  rw [hcard, Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite]
  simp [Nat.factorization_eq_zero_of_not_dvd hidx]

theorem normalizer_le_of_isSylowOf_of_mem_sigmaPrimes {q : ℕ} {Q M : Subgroup G}
    (hqM : q ∈ sigmaPrimes M) (hQ : IsSylowOf q Q M) : normalizer (Q : Set G) ≤ M := by
  obtain ⟨S, rfl⟩ := hQ
  exact ((mem_sigmaPrimes_iff_forall (prime_of_mem_sigmaPrimes hqM)).1 hqM).2 S

theorem le_sigmaCore_of_isPGroup {q : ℕ} {Q M : Subgroup G} (hqp : q.Prime)
    (hHall : IsHallPiSubgroupOf (sigmaPrimes M) (sigmaCore M) M)
    (hqM : q ∈ sigmaPrimes M) (hQM : Q ≤ M) (hQ : IsPGroup q ↥Q) : Q ≤ sigmaCore M := by
  have := Fact.mk hqp
  obtain ⟨n, hn⟩ := hQ.exists_card_eq
  have hcard : Nat.card ↥(Q.subgroupOf M) = q ^ n := by rw [natCard_subgroupOf hQM, hn]
  have hπ : IsPiSubgroup (sigmaPrimes M) (Q.subgroupOf M) :=
    ((isPiSubgroup_singleton_iff hqp _).2 (IsPGroup.of_card hcard)).mono
      (Set.singleton_subset_iff.2 hqM)
  have hle := hHall.2.le_of_isPiSubgroup hπ
  have h2 := Subgroup.map_mono (f := M.subtype) hle
  rwa [Subgroup.map_subgroupOf_eq_of_le hQM,
    Subgroup.map_subgroupOf_eq_of_le (sigmaCore_le M)] at h2

theorem exists_isSylowOf_sigmaCore_le_normalizer {M E : Subgroup G} {q : ℕ} (hqp : q.Prime)
    (hsolv : Group.IsSolvable ↥M)
    (hsd : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E)
    (hcop : (Nat.card ↥(sigmaCore M)).Coprime (Nat.card ↥E)) :
    ∃ Q : Subgroup G, IsSylowOf q Q (sigmaCore M) ∧ E ≤ normalizer (Q : Set G) := by
  have hsup : Group.IsSolvable ↥(sigmaCore M ⊔ E : Subgroup G) := by rw [hsd.sup_eq]; exact hsolv
  obtain ⟨Q, hQle, hQHall, -, hEQ⟩ :=
    exists_isHallSubgroup_subgroupOf_ge_le_normalizer_of_le_normalizer (D := sigmaCore M) (A := E)
      (R := ⊥) hsup hsd.right_le_normalizer hcop ({q} : Set ℕ) bot_le
      (by simp [isPiNumber_iff]) (by rw [Subgroup.normalizer_eq_top]; exact le_top)
  exact ⟨Q, (isSylowOf_iff_natCard hqp hQle).2
    (natCard_eq_pow_factorization_of_isHallSubgroup_singleton hqp hQle hQHall), hEQ⟩

omit [Finite G] in
theorem eq_conjSubgroup_of_conjSubgroup_eq {Y Z : Subgroup G} {g h : G}
    (hYZ : Prep08.conjSubgroup Y g = Prep08.conjSubgroup Z h) :
    Y = Prep08.conjSubgroup Z (h * g⁻¹) := by
  ext a
  have hmem := SetLike.ext_iff.1 hYZ (g⁻¹ * a * g)
  simp only [mem_conjSubgroup_iff] at hmem ⊢
  have e1 : g * (g⁻¹ * a * g) * g⁻¹ = a := by group
  have e2 : h * (g⁻¹ * a * g) * h⁻¹ = (h * g⁻¹) * a * (h * g⁻¹)⁻¹ := by group
  rw [e1, e2] at hmem
  exact hmem

theorem FTS_shared_sigma_sylow_setup
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u}) :
    _root_.CFSG.FeitThompson.Statements.FTS_shared_sigma_sylow_setup.{u} := by
  intro G _ _ hG M L q hM hL hnc hqM hqL
  have : Fintype G := Fintype.ofFinite G
  have hq : q.Prime := prime_of_mem_sigmaPrimes hqM
  have : Fact q.Prime := ⟨hq⟩
  have hG2 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hHall : ∀ X : Subgroup G, IsCoatom X →
      IsHallPiSubgroupOf (sigmaPrimes X) (sigmaCore X) X := fun X hX => (h₁ G hG2 X hX).1
  obtain ⟨⟨E, hEM, hEbot, hsd⟩, hEprop⟩ :=
    FTS_sigma_complement_exists_nontrivial h₁ G hG M hM
  obtain ⟨-, hcop⟩ := hEprop E hEM hsd
  have hsolvM : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  obtain ⟨Q, hQS, hEQ⟩ := exists_isSylowOf_sigmaCore_le_normalizer hq hsolvM hsd hcop
  have hQSle : Q ≤ sigmaCore M := hQS.le
  have hQM : Q ≤ M := hQSle.trans (sigmaCore_le M)
  have hQcardS : Nat.card ↥Q = q ^ (Nat.card ↥(sigmaCore M)).factorization q :=
    (isSylowOf_iff_natCard hq hQSle).1 hQS
  have hQcardM : Nat.card ↥Q = q ^ (Nat.card ↥M).factorization q := by
    rw [hQcardS, factorization_natCard_eq_of_isHallPiSubgroupOf (hHall M hM) hq hqM]
  have hQsylM : IsSylowOf q Q M := (isSylowOf_iff_natCard hq hQM).2 hQcardM
  have hQcardG : Nat.card ↥Q = q ^ (Nat.card G).factorization q :=
    natCard_eq_pow_factorization_of_mem_sigmaPrimes hqM hQM hQcardM
  have hQsylG : IsSylowOf q Q (⊤ : Subgroup G) :=
    (isSylowOf_top_iff hq).2 ⟨Sylow.ofCard Q hQcardG, Sylow.coe_ofCard _ _⟩
  have hQbot : Q ≠ ⊥ := by
    intro h
    have h1 : Nat.card ↥Q = 1 := by rw [h]; simp
    rw [hQcardM] at h1
    rcases Nat.pow_eq_one.1 h1 with h2 | h2
    · exact hq.ne_one h2
    · exact (hq.factorization_pos_of_dvd Nat.card_pos.ne'
        (dvd_natCard_of_mem_sigmaPrimes hqM)).ne' h2
  have hTcard : Nat.card ↥((((default : Sylow q ↥L) : Subgroup ↥L).map L.subtype : Subgroup G))
      = q ^ (Nat.card G).factorization q :=
    natCard_map_subtype_eq_pow_factorization hqL default
  obtain ⟨c, hc⟩ := exists_conj_smul_eq hTcard hQcardG
  set N : Subgroup G := Prep08.conjSubgroup L c⁻¹ with hNdef
  have hNeq : N = MulAut.conj c • L := by rw [hNdef, Prep08.conjSubgroup, inv_inv]
  have hNcoatom : IsCoatom N := hNeq ▸ isCoatom_conj_smul hL c
  have hQN : Q ≤ N := by
    rw [hNeq, ← hc]
    exact Subgroup.pointwise_smul_le_pointwise_smul_iff.2 (Subgroup.map_subtype_le _)
  have hcardN : Nat.card ↥N = Nat.card ↥L := by rw [hNeq]; exact natCard_conj_smul c L
  have hqN : q ∈ sigmaPrimes N := by rw [hNeq, sigmaPrimes_conj_smul]; exact hqL
  have hfNG : (Nat.card ↥N).factorization q = (Nat.card G).factorization q := by
    rw [hcardN]; exact factorization_eq_of_mem_sigmaPrimes hqL
  have hfN : (Nat.card ↥(sigmaCore N)).factorization q = (Nat.card ↥N).factorization q :=
    factorization_natCard_eq_of_isHallPiSubgroupOf (hHall N hNcoatom) hq hqN
  have hQsylN : IsSylowOf q Q N := (isSylowOf_iff_natCard hq hQN).2 (by rw [hQcardG, hfNG])
  have hQSN : Q ≤ sigmaCore N :=
    le_sigmaCore_of_isPGroup hq (hHall N hNcoatom) hqN hQN (IsPGroup.of_card hQcardG)
  have hQsylSN : IsSylowOf q Q (sigmaCore N) :=
    (isSylowOf_iff_natCard hq hQSN).2 (by rw [hQcardG, hfN, hfNG])
  have hnormM : normalizer (Q : Set G) ≤ M :=
    normalizer_le_of_isSylowOf_of_mem_sigmaPrimes hqM hQsylM
  have hnormN : normalizer (Q : Set G) ≤ N :=
    normalizer_le_of_isSylowOf_of_mem_sigmaPrimes hqN hQsylN
  refine ⟨E, Q, c⁻¹, hEM, hEbot, hsd, hQbot, hQS, hQsylM, hQsylG, hQsylN, hQsylSN, hEQ,
    le_inf hnormM hnormN, le_inf hEM (hEQ.trans hnormN), le_inf hQSle hQSN, fun x hx => ?_⟩
  refine hnc (x * c) ?_
  have := eq_conjSubgroup_of_conjSubgroup_eq (Y := L) (Z := M) (g := c⁻¹) (h := x) hx
  rwa [inv_inv] at this

end

end CFSG.FeitThompson.Proofs
