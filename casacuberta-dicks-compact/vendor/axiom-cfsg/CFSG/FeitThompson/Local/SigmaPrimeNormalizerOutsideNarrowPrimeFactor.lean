/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaPrimeNormalizerOutsideNarrowPrimeFactor.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianHallTauTwoControlsCentralizers
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.AuxiliaryOppositeTauTwoRankOne
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaPrimeLineFixedEquivalence
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankThreeNormalAbelianSelfCentralizing
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeData
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerEmbeddingSylows
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerOutsideComplement
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.ExponentComplementCyclicHallAction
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

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson

universe u

variable {G : Type u} [Group G]

theorem not_dvd_natCard_of_mem_sigmaPrimes [Finite G] {M E : Subgroup G}
    (hHall : IsHallPiSubgroupOf (sigmaPrimes M) (sigmaCore M) M)
    (hsd : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E) {p : ℕ}
    (hp : p ∈ sigmaPrimes M) : ¬ p ∣ Nat.card ↥E := by
  intro hdvd
  refine hHall.2.notMem_of_mem_primeFactors_index p ?_ hp
  rw [index_subgroupOf_left_eq hsd]
  exact Nat.mem_primeFactors.2 ⟨prime_of_mem_sigmaPrimes hp, hdvd, Nat.card_pos.ne'⟩

theorem natCard_sigmaCore_mul_index [Finite G] (M : Subgroup G) :
    Nat.card ↥(sigmaCore M) * ((sigmaCore M).subgroupOf M).index = Nat.card ↥M := by
  have hK : Nat.card ↥((sigmaCore M).subgroupOf M) = Nat.card ↥(sigmaCore M) :=
    Nat.card_congr (subgroupOfEquivOfLe (sigmaCore_le M)).toEquiv
  rw [← hK]
  exact Subgroup.card_mul_index _

theorem not_dvd_index_subgroupOf_sigmaCore [Finite G] {M : Subgroup G}
    (hHall : IsHallPiSubgroupOf (sigmaPrimes M) (sigmaCore M) M) {p : ℕ}
    (hp : p ∈ sigmaPrimes M) : ¬ p ∣ ((sigmaCore M).subgroupOf M).index := fun hd =>
  hHall.2.notMem_of_mem_primeFactors_index p
    (Nat.mem_primeFactors.2 ⟨prime_of_mem_sigmaPrimes hp, hd, Subgroup.index_ne_zero_of_finite⟩) hp

theorem dvd_natCard_sigmaCore [Finite G] {M : Subgroup G}
    (hHall : IsHallPiSubgroupOf (sigmaPrimes M) (sigmaCore M) M) {p : ℕ}
    (hp : p ∈ sigmaPrimes M) : p ∣ Nat.card ↥(sigmaCore M) := by
  have hpp : p.Prime := prime_of_mem_sigmaPrimes hp
  have hmul := natCard_sigmaCore_mul_index M
  have hdvd : p ∣ Nat.card ↥(sigmaCore M) * ((sigmaCore M).subgroupOf M).index := by
    rw [hmul]; exact dvd_natCard_of_mem_sigmaPrimes hp
  exact ((Nat.Prime.dvd_mul hpp).1 hdvd).resolve_right (not_dvd_index_subgroupOf_sigmaCore hHall hp)

theorem factorization_natCard_sigmaCore_eq [Finite G] {M : Subgroup G}
    (hHall : IsHallPiSubgroupOf (sigmaPrimes M) (sigmaCore M) M) {p : ℕ}
    (hp : p ∈ sigmaPrimes M) :
    (Nat.card ↥(sigmaCore M)).factorization p = (Nat.card ↥M).factorization p := by
  rw [← natCard_sigmaCore_mul_index M,
    Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite]
  simp [Nat.factorization_eq_zero_of_not_dvd (not_dvd_index_subgroupOf_sigmaCore hHall hp)]

theorem dvd_natCard_of_isSylowIn [Finite G] {p : ℕ} (hp : p.Prime) {P X : Subgroup G}
    (hP : Prep06.IsSylowIn p P X) (hdvd : p ∣ Nat.card ↥X) : p ∣ Nat.card ↥P := by
  rw [hP.2]
  exact dvd_pow_self p (hp.factorization_pos_of_dvd Nat.card_pos.ne' hdvd).ne'

theorem dvd_natCard_centralizer_of_commutator_eq_bot [Finite G] {q p : ℕ} (hq : q.Prime)
    {M A P Q : Subgroup G} (hAM : A ≤ M) (hAq : IsPGroup q ↥A) (hQM : Q ≤ M)
    (hQcard : Nat.card ↥Q = q ^ (Nat.card ↥M).factorization q) (hPQ : ⁅P, Q⁆ = ⊥)
    (hpP : p ∣ Nat.card ↥P) : p ∣ Nat.card ↥(centralizer (A : Set G)) := by
  have := Fact.mk hq
  obtain ⟨S, hS⟩ := (exists_sylow_map_subtype_eq_iff hq (P := Q)).2 ⟨hQM, hQcard⟩
  obtain ⟨m, -, hle⟩ := exists_mem_map_conj_le_sylow hAM
    (hAq.comap_of_injective M.subtype M.subtype_injective) S
  rw [hS] at hle
  have hPC : P ≤ centralizer ((A.map (MulAut.conj m : G →* G) : Subgroup G) : Set G) :=
    (Subgroup.commutator_eq_bot_iff_le_centralizer.1 hPQ).trans (Subgroup.centralizer_le hle)
  have hcard : Nat.card ↥(centralizer ((A.map (MulAut.conj m : G →* G) : Subgroup G) : Set G))
      = Nat.card ↥(centralizer (A : Set G)) := by
    rw [← conj_smul_eq_map_conj, centralizer_conj_smul, conj_smul_eq_map_conj]
    exact Subgroup.card_map_of_injective (MulAut.conj m).injective
  exact hcard ▸ hpP.trans (Subgroup.card_dvd_of_le hPC)

theorem FBG_sigma_prime_normalizer_outside_narrow_prime_factor
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_beta_prime_centralizing_sylow.{u})
    (_h₆ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_plane_maximal_overgroups.{u}) :
    _root_.CFSG.FeitThompson.Statements.FBG_sigma_prime_normalizer_outside_narrow_prime_factor.{u} := by
  intro G _ _ hG M T hM hT hMT q hq hqσ Y hYM hY hYq hYT E hE p hp hpE hpβ hqT
  have := hG.isSimpleGroup
  have hG04 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG06 : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hqτ, -, hsdT⟩ := FBG_sigma_prime_normalizer_outside_complement h₂ h₃ h₇ G hG M T
    hM hT hMT q hq hqσ Y hYM hY hYq hYT hqT
  obtain ⟨hHallM, -, -⟩ := h₁ G hG M hM
  obtain ⟨hHallT, -, -⟩ := h₁ G hG T hT
  have hpσM : p ∉ sigmaPrimes M := fun hmem =>
    not_dvd_natCard_of_mem_sigmaPrimes hHallM hE hmem hpE
  have hpq : p ≠ q := fun h => hpσM (h ▸ hqσ)
  have hpM : p ∣ Nat.card ↥M := hpE.trans (Subgroup.card_dvd_of_le hE.right_le)
  have hop : Odd p := hG.odd_natCard.of_dvd_nat (hpM.trans (Subgroup.card_subgroup_dvd_card M))
  have hoq : Odd q :=
    hG.odd_natCard.of_dvd_nat ((dvd_natCard_of_mem_sigmaPrimes hqσ).trans
      (Subgroup.card_subgroup_dvd_card M))
  have hqβG : q ∉ betaPrimes G := notMem_betaPrimes_of_mem_tauTwoPrimes h₄ hG04 hT hqτ
  have hqβM : q ∉ betaPrimes ↥M := fun h =>
    hqβG ((mem_betaPrimes_subgroup_iff_of_mem_sigmaPrimes hqσ).1 h)
  have hqβT : q ∉ betaPrimes ↥T := fun h =>
    hqT (betaPrimes_subset_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hT h)
  have hpβM : p ∉ betaPrimes ↥M := fun h =>
    hpσM (betaPrimes_subset_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hM h)
  have hpβT : p ∉ betaPrimes ↥T := by
    rw [betaPrimes_subgroup_eq_sigmaPrimes_inter hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hT]
    exact fun h => hpβ h.2
  have hpσT : p ∉ sigmaPrimes T := by
    intro hpT
    have hpJ : ¬ p ∣ Nat.card ↥(M ⊓ T) := not_dvd_natCard_of_mem_sigmaPrimes hHallT hsdT hpT
    obtain ⟨-, hsyl, -⟩ := FBG_sigma_prime_normalizer_embedding_sylows h₇ G hG M T hM hT hMT q
      hq hqσ Y hYM hY hYq hYT
    have hYTle : Y ≤ T := Subgroup.le_normalizer.trans hYT
    obtain ⟨S, hYS, hS⟩ := exists_isSylowSubgroupOf_ge hq (le_inf hYM hYTle) hYq
    obtain ⟨-, hST⟩ := hsyl S hS hYS
    have hrank : elementaryAbelianPRank q ↥T = 2 := (mem_tauTwoPrimes_iff.1 hqτ).2.2
    obtain ⟨A, hAS, hAelem, hAcard⟩ :=
      exists_isElementaryAbelian_natCard_eq_sq_le_of_isSylow hq hST.1 hST.2 hrank
    have hAJ : A ≤ M ⊓ T := hAS.trans hS.1
    have hAT : A ≤ T := hAJ.trans inf_le_right
    have hAM : A ≤ M := hAJ.trans inf_le_left
    have hplane : _root_.CFSG.FeitThompson.IsOutsideSigmaPlane q T A :=
      ⟨hT, hq, hqT, hAT, nonempty_mulEquiv_pi_of_isElementaryAbelian hq hAelem hAcard⟩
    have hCA : centralizer (A : Set G) ≤ M ⊓ T :=
      (h₂ G hG04 q T A (M ⊓ T) hplane ⟨hT, hsdT⟩ hAJ).2.2.1
    have hkey : p ∣ Nat.card ↥(centralizer (A : Set G)) := by
      rcases lt_or_gt_of_ne hpq with hlt | hlt
      · obtain ⟨P, hP, hcomm⟩ := h₅ G hG06 T hT p q hp hq hop hoq hpq hpβT hqβT A 2 hAT
          hAcard (Or.inr hlt)
        have hpP : p ∣ Nat.card ↥P :=
          dvd_natCard_of_isSylowIn hp hP (dvd_natCard_sigmaCore hHallT hpT)
        have hPC : P ≤ centralizer (A : Set G) :=
          Subgroup.le_centralizer_iff.1 (Subgroup.commutator_eq_bot_iff_le_centralizer.1 hcomm)
        exact hpP.trans (Subgroup.card_dvd_of_le hPC)
      · have := Fact.mk hp
        obtain ⟨P0⟩ := (Sylow.nonempty : Nonempty (Sylow p ↥M))
        have hPM : (P0 : Subgroup ↥M).map M.subtype ≤ M := Subgroup.map_subtype_le _
        have hPcard : Nat.card ↥((P0 : Subgroup ↥M).map M.subtype)
            = p ^ (Nat.card ↥M).factorization p := by
          rw [Subgroup.card_subtype]; exact P0.card_eq_multiplicity
        obtain ⟨Q, hQ, hcomm⟩ := h₅ G hG06 M hM q p hq hp hoq hop (Ne.symm hpq) hqβM hpβM
          ((P0 : Subgroup ↥M).map M.subtype) ((Nat.card ↥M).factorization p) hPM hPcard
          (Or.inr hlt)
        have hpP : p ∣ Nat.card ↥((P0 : Subgroup ↥M).map M.subtype) := by
          rw [hPcard]
          exact dvd_pow_self p (hp.factorization_pos_of_dvd Nat.card_pos.ne' hpM).ne'
        have hQcard : Nat.card ↥Q = q ^ (Nat.card ↥M).factorization q := by
          rw [hQ.2, factorization_natCard_sigmaCore_eq hHallM hqσ]
        exact dvd_natCard_centralizer_of_commutator_eq_bot hq hAM hAelem.isPGroup
          (hQ.1.trans (sigmaCore_le M)) hQcard hcomm hpP
    exact hpJ (hkey.trans (Subgroup.card_dvd_of_le hCA))
  refine ⟨hpσT, fun hdvd => ?_, hsdT⟩
  exact hpσT (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore T) p
    (Nat.mem_primeFactors.2 ⟨hp, hdvd, Nat.card_pos.ne'⟩))

end

end CFSG.FeitThompson.Proofs
