/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/OutsideSigmaPlanePrimesTauOneOrTwo.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ConventionForPLengthAtMostOne
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
import CFSG.FeitThompson.Local.AmbientMaximalPlaneDerivedComplement
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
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
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PlaneNormalizerRankTwoPrimesInSigma
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPlaneActionSupport
import CFSG.FeitThompson.Local.SigmaComplementThreeHallFactors
import CFSG.FeitThompson.Local.SigmaTauThreePrimesDerivedContainment
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaSylowIsAmbientSylow
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.DadeSignalizersCanonicalNormalHall
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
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

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup

universe u

variable {G : Type*} [Group G]

theorem exists_isPGroup_le_not_dvd_relIndex [Finite G] {q : ℕ} (hq : q.Prime) (E : Subgroup G) :
    ∃ Q : Subgroup G, Q ≤ E ∧ IsPGroup q ↥Q ∧ (∃ m : ℕ, Nat.card ↥Q = q ^ m) ∧
      ¬ q ∣ Q.relIndex E := by
  have := Fact.mk hq
  let S : Sylow q ↥E := default
  have hP : IsPGroup q ↥((S : Subgroup ↥E).map E.subtype) :=
    S.isPGroup.of_equiv ((S : Subgroup ↥E).equivMapOfInjective E.subtype E.subtype_injective)
  refine ⟨(S : Subgroup ↥E).map E.subtype, Subgroup.map_subtype_le _, hP, hP.exists_card_eq, ?_⟩
  rw [Subgroup.relIndex, subgroupOf_map_subtype]
  exact S.not_dvd_index

theorem elementaryAbelianPRank_le_two_of_notMem_sigmaPrimes [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {T : Subgroup G} (hT : IsCoatom T)
    {q : ℕ} (hq : q.Prime) (hqσ : q ∉ sigmaPrimes T) : elementaryAbelianPRank q ↥T ≤ 2 := by
  by_contra h
  exact hqσ (alphaPrimes_subset_sigmaPrimes hna hodd hsolv hT (mem_alphaPrimes.2 ⟨hq, by omega⟩))

theorem le_of_isPGroup_of_relIndex_eq_pow [Finite G] {p q m n : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hqp : q ≠ p) {X D Q : Subgroup G} (hXD : X ≤ normalizer (D : Set G)) (hQX : Q ≤ X)
    (hQcard : Nat.card ↥Q = q ^ m) (hidx : D.relIndex X = p ^ n) : Q ≤ D := by
  have hnormal : (D.subgroupOf X).Normal := Subgroup.normal_subgroupOf_of_le_normalizer hXD
  have hcop : (Nat.card ↥(Q.subgroupOf X)).Coprime (D.subgroupOf X).index := by
    rw [natCard_subgroupOf hQX, hQcard, ← Subgroup.relIndex, hidx]
    exact Nat.Coprime.pow _ _ ((Nat.coprime_primes hq hp).2 hqp)
  have h := le_of_coprime_natCard_index hcop
  intro x hx
  have hmem : (⟨x, hQX hx⟩ : ↥X) ∈ Q.subgroupOf X := hx
  exact h hmem

theorem commutator_le_inf_of_le_normalizer {A D Q : Subgroup G}
    (hQA : Q ≤ normalizer (A : Set G)) (hAD : A ≤ normalizer (D : Set G)) (hQD : Q ≤ D) :
    (⁅A, Q⁆ : Subgroup G) ≤ A ⊓ D :=
  le_inf (Subgroup.le_normalizer_iff_commutator_le_left.1 hQA)
    (by
      rw [Subgroup.commutator_comm]
      exact le_trans (Subgroup.commutator_mono hQD le_rfl)
        (Subgroup.le_normalizer_iff_commutator_le_left.1 hAD))

theorem FNI_plane_normalizer_action_prime_transfer
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_tau_two_hall_abelian.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u}) :
    _root_.CFSG.FeitThompson.Statements.FNI_plane_normalizer_action_prime_transfer.{u} := by
  intro G _ _ hG p M A E T hA hE hAE hT hNT q hq hqdvd
  have := hG.isSimpleGroup
  let _ : Fintype G := Fintype.ofFinite G
  have hfp := Fact.mk hA.prime
  have hG2 : IsOddOrderMinimalSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hG3 : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨hEnormA, -, -, -, -⟩ := h₃ G hG p M A E hA hE hAE
  have hET : E ≤ T := hEnormA.trans hNT
  have hAT : A ≤ T := le_trans le_normalizer hNT
  have hrel0 : (E ⊓ centralizer (A : Set G) : Subgroup G).relIndex E ≠ 0 := by
    rw [Subgroup.relIndex]; exact Subgroup.index_ne_zero_of_finite
  obtain ⟨E₁, E₂, E₃, hsplit, -⟩ := FNI_sigma_complement_three_factors h₁ G hG M E hE
  obtain ⟨-, -, hτ₁⟩ := sigma_complement_plane_action_support h₂ h₃ h₅ hG2 hE.isCoatom hA.prime
    hA.notMem_sigmaPrimes hA.le hA.isElementaryAbelianPlane hE.isInternalSemidirectProduct hAE
    ⟨hsplit.le_E₁, hsplit.isHall_E₁⟩ ⟨hsplit.le_E₂, hsplit.isHall_E₂⟩
    ⟨hsplit.le_E₃, hsplit.isHall_E₃⟩ hsplit.outer hsplit.inner
  have hqτ₁M : q ∈ tau1Primes M := hτ₁ q (Nat.mem_primeFactors.2 ⟨hq, hqdvd, hrel0⟩)
  have hrankp : elementaryAbelianPRank p ↥M = 2 := (h₅ G hG p M A hA).1
  have hqnep : q ≠ p := by
    intro h
    rw [h] at hqτ₁M
    have := elementaryAbelianPRank_eq_one_of_mem_tau1Primes hqτ₁M
    omega
  obtain ⟨Q, hQE, -, ⟨m, hQcard⟩, hQidx⟩ := exists_isPGroup_le_not_dvd_relIndex hq E
  have hQnc : ¬ Q ≤ E ⊓ centralizer (A : Set G) := fun hle =>
    hQidx (dvd_trans hqdvd (Subgroup.relIndex_dvd_of_le_left _ hle))
  have hqdvdT : q ∣ Nat.card ↥T := by
    refine dvd_trans (dvd_trans hqdvd ?_) (Subgroup.card_dvd_of_le hET)
    rw [Subgroup.relIndex]; exact Subgroup.index_dvd_card _
  have hpσT : p ∈ sigmaPrimes T :=
    (FNI_plane_normalizer_rank_two_primes_in_sigma h₁ h₂ h₃ h₄ h₅ h₆ G hG p M A E T
      hA hE hAE hT hNT).2 (mem_tauTwoPrimes_iff.2 ⟨hA.prime, hA.notMem_sigmaPrimes, hrankp⟩)
  have hAT' : A ≤ (⁅T, T⁆ : Subgroup G) :=
    le_trans (le_sigmaCore_of_isPiSubgroup (h₁ G hG2 T hT).1 hAT
      (isPiSubgroup_of_plane hA.prime hpσT hA.isElementaryAbelianPlane)) (h₁ G hG2 T hT).2.2
  obtain ⟨R, hR, hAR⟩ := exists_isSylowSubgroupOf_ge_of_isPGroup_subgroupOf hAT
    (isPGroup_subgroupOf_of_plane hAT hA.isElementaryAbelianPlane)
  have hRcard : Nat.card ↥R = p ^ (Nat.card G).factorization p := by
    rw [(_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hA.prime hR.le).1 hR,
      factorization_eq_of_mem_sigmaPrimes hpσT]
  have hAea : IsElementaryAbelianSubgroup p A :=
    hA.isElementaryAbelianPlane.isElementaryAbelianSubgroup
  have hAmax : Maximal (IsElementaryAbelianSubgroup p) A := (h₅ G hG p M A hA).2.1
  have hArank : elementaryAbelianPRank p ↥A = 2 := by
    have h := card_eq_pow_elementaryAbelianPRank_of_isElementaryAbelianSubgroup hA.prime hAea
    rw [hA.isElementaryAbelianPlane.natCard'] at h
    exact (Nat.pow_right_injective hA.prime.two_le h).symm
  obtain ⟨D, -, hT'D, hpD, n, hidx⟩ :=
    FNI_ambient_maximal_plane_derived_prime_complement G hG3 p R A hA.prime hRcard hAR hAea hArank
      (fun B hB hAB => le_antisymm (hAmax.2 hB hAB) hAB) T (lt_top_iff_ne_top.2 hT.1) hR.le
  by_contra hcon
  rw [not_or] at hcon
  have hqmem : q ∈ sigmaPrimes T ∨ q ∈ tau3Primes T := by
    by_cases hqσT : q ∈ sigmaPrimes T
    · exact Or.inl hqσT
    ·
      have hle2 := elementaryAbelianPRank_le_two_of_notMem_sigmaPrimes hG.not_isMulCommutative
        hG.odd_natCard hG.isSolvable_of_ne_top hT hq hqσT
      have h1 : 1 ≤ elementaryAbelianPRank q ↥T :=
        (one_le_elementaryAbelianPRank_iff hq).2 hqdvdT
      have hne2 : elementaryAbelianPRank q ↥T ≠ 2 := fun h =>
        hcon.2 (mem_tauTwoPrimes_iff.2 ⟨hq, hqσT, h⟩)
      have hmem : q ∈ tau1Primes T ∪ tau3Primes T := by
        rw [tau1Primes_union_tau3Primes]
        exact ⟨hq, hqdvdT, hqσT, by omega⟩
      rcases hmem with h | h
      · exact absurd h hcon.1
      · exact Or.inr h
  have hQT' : Q ≤ (⁅T, T⁆ : Subgroup G) :=
    FNI_sigma_third_primes_derived_containment h₁ G hG q T hT hq hqmem Q (hQE.trans hET)
      ⟨m, hQcard⟩
  have hQD : Q ≤ D := le_of_isPGroup_of_relIndex_eq_pow hA.prime hq hqnep hT'D hQT' hQcard hidx
  have hAD : Disjoint A D := Subgroup.disjoint_of_coprime_natCard (by
    rw [hA.isElementaryAbelianPlane.natCard']
    exact Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hA.prime).2 hpD))
  have hcomm : (⁅A, Q⁆ : Subgroup G) = ⊥ :=
    le_bot_iff.1 (le_trans (commutator_le_inf_of_le_normalizer (hQE.trans hEnormA)
      (hAT'.trans hT'D) hQD) (disjoint_iff.1 hAD).le)
  rw [Subgroup.commutator_comm] at hcomm
  exact hQnc (le_inf hQE (Subgroup.commutator_eq_bot_iff_le_centralizer.1 hcomm))

end

end CFSG.FeitThompson.Proofs
