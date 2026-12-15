/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/RegularTauOneSylowBetaFixedPoints.lean`.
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
public import CFSG.FeitThompson.Definitions.MaximumElementaryAbelianPrimeRank
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.NilpotentSubgroupNilpotent
import CFSG.FeitThompson.Foundations.NilpotentSylowNormalCharacteristic
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.NormalNilpotentInFitting
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AbelianSylowNormalPrimeCentralizerFitting
import CFSG.FeitThompson.Local.AlphaCoreNormalHall
public import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonSylowNormalizerBetaFactor
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.LowRankFittingDerivedNilpotent
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerConstrained
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NormalComplementDerivedIntersection
import CFSG.FeitThompson.Local.PComplementQuotientSylowRank
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.RegularTauAlphaFixedPoints
import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.RankThreeUniquenessMaximalOvergroup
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
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson _root_.Subgroup
  Pointwise

universe u

variable {G : Type u} [Group G]

theorem centralizer_coe_mul_coe (P Q : Subgroup G) :
    centralizer ((P : Set G) * (Q : Set G))
      = centralizer (P : Set G) ⊓ centralizer (Q : Set G) := by
  refine le_antisymm (le_inf ?_ ?_) ?_
  · exact fun x hx => mem_centralizer_iff.2 fun y hy =>
      (mem_centralizer_iff.1 hx) y ⟨y, hy, 1, Q.one_mem, by simp⟩
  · exact fun x hx => mem_centralizer_iff.2 fun y hy =>
      (mem_centralizer_iff.1 hx) y ⟨1, P.one_mem, y, hy, by simp⟩
  · intro x hx
    rw [Subgroup.mem_inf] at hx
    refine mem_centralizer_iff.2 ?_
    rintro y ⟨a, ha, b, hb, rfl⟩
    have h1 := (mem_centralizer_iff.1 hx.1) a ha
    have h2 := (mem_centralizer_iff.1 hx.2) b hb
    rw [mul_assoc, h2, ← mul_assoc, h1, mul_assoc]

theorem centralizer_coe_sup (P Q : Subgroup G) :
    centralizer ((P ⊔ Q : Subgroup G) : Set G)
      = centralizer (P : Set G) ⊓ centralizer (Q : Set G) := by
  rw [Subgroup.sup_eq_closure, Subgroup.centralizer_closure]
  refine le_antisymm (le_inf (Subgroup.centralizer_le Set.subset_union_left)
    (Subgroup.centralizer_le Set.subset_union_right)) ?_
  intro x hx
  rw [Subgroup.mem_inf] at hx
  refine mem_centralizer_iff.2 ?_
  rintro y (hy | hy)
  · exact (mem_centralizer_iff.1 hx.1) y hy
  · exact (mem_centralizer_iff.1 hx.2) y hy

theorem prime_dvd_natCard_of_natCard_eq_pow {Q : Subgroup G} {q e : ℕ}
    (hQcard : Nat.card ↥Q = q ^ e) (hQbot : Q ≠ ⊥) : q ∣ Nat.card ↥Q := by
  rcases Nat.eq_zero_or_pos e with rfl | he
  · exact absurd (Subgroup.card_eq_one.1 (by simpa using hQcard)) hQbot
  · rw [hQcard]; exact dvd_pow_self q he.ne'

theorem natCard_eq_pow_factorization_commutator [Finite G] {M Q : Subgroup G} {q : ℕ}
    (hq : q.Prime) (hQcard : Nat.card ↥Q = q ^ (Nat.card ↥M).factorization q) (hQC : Q ≤ ⁅M, M⁆) :
    Nat.card ↥Q = q ^ (Nat.card ↥(⁅M, M⁆ : Subgroup G)).factorization q := by
  have h1 : q ^ (Nat.card ↥M).factorization q ∣ Nat.card ↥(⁅M, M⁆ : Subgroup G) := by
    rw [← hQcard]; exact Subgroup.card_dvd_of_le hQC
  have h2 : (Nat.card ↥M).factorization q ≤ (Nat.card ↥(⁅M, M⁆ : Subgroup G)).factorization q :=
    (Nat.Prime.pow_dvd_iff_le_factorization hq Nat.card_pos.ne').1 h1
  have h3 : (Nat.card ↥(⁅M, M⁆ : Subgroup G)).factorization q ≤ (Nat.card ↥M).factorization q :=
    (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').2
      (Subgroup.card_dvd_of_le (Subgroup.commutator_le_self M)) q
  rw [hQcard]; congr 1; omega

theorem elementaryAbelianPRank_eq_of_le_of_natCard_eq_pow_factorization [Finite G] {r : ℕ}
    (hr : r.Prime) {R M : Subgroup G} (hRM : R ≤ M)
    (hcard : Nat.card ↥R = r ^ (Nat.card ↥M).factorization r) :
    elementaryAbelianPRank r ↥R = elementaryAbelianPRank r ↥M := by
  have h1 : Nat.card ↥(R.subgroupOf M) = r ^ (Nat.card ↥M).factorization r := by
    rw [natCard_subgroupOf_of_le' hRM, hcard]
  have h2 := elementaryAbelianPRank_eq_of_natCard_eq_pow_factorization hr h1
  rwa [elementaryAbelianPRank_subgroupOf hr.one_lt hRM] at h2

theorem isSylowSubgroupOf_of_isSylowIn_sigmaCore [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {M : Subgroup G} (hM : IsCoatom M)
    {r : ℕ} (hr : r.Prime) (hrα : r ∈ alphaPrimes ↥M) {R : Subgroup G}
    (hR : Prep06.IsSylowIn r R (sigmaCore M)) : IsSylowSubgroupOf r R M := by
  have hrσ : r ∈ sigmaPrimes M := alphaPrimes_subset_sigmaPrimes hna hodd hsolv hM hrα
  have hfac := factorization_natCard_eq_of_isHallSubgroup
    (isHallSubgroup_subgroupOf_sigmaCore hna hodd hsolv hM) hr hrσ
  rw [natCard_subgroupOf_of_le' (sigmaCore_le M)] at hfac
  exact ⟨hR.1.trans (sigmaCore_le M), by rw [hR.2, ← hfac]⟩

theorem isCoatom_ge_eq_singleton_of_three_le_rank [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {X M Y : Subgroup G}
    (hM : IsCoatom M) (hXM : X ≤ M) (hrank : 3 ≤ maxElementaryAbelianPRank ↥X)
    (hXY : X ≤ Y) (hY : Y ≠ ⊤) : {T : Subgroup G | IsCoatom T ∧ Y ≤ T} = {M} := by
  obtain ⟨N, hN⟩ := exists_isUniqueMaximalOvergroup_of_three_le_maxElementaryAbelianPRank hna hodd
    hsolv (ne_top_of_le_ne_top hM.1 hXM) hrank
  have hNM : N = M := by
    have h := (isUniqueMaximalOvergroup_iff X N).1 hN
    have hmem : M ∈ {T : Subgroup G | IsCoatom T ∧ X ≤ T} := ⟨hM, hXM⟩
    rw [h] at hmem
    exact hmem.symm
  subst hNM
  exact (isUniqueMaximalOvergroup_iff Y N).1 (hN.mono hXY hY)

theorem isCoatom_ge_eq_singleton_of_normalizer_eq {M Q : Subgroup G} (hM : IsCoatom M)
    (hN : normalizer (Q : Set G) = M) :
    {T : Subgroup G | IsCoatom T ∧ normalizer (Q : Set G) ≤ T} = {M} := by
  ext T
  simp only [Set.mem_singleton_iff, hN]
  refine ⟨fun h => ?_, fun h => ?_⟩
  · rcases eq_or_lt_of_le h.2 with h' | h'
    · exact h'.symm
    · exact absurd (hM.2 T h') h.1.1
  · subst h; exact ⟨hM, le_rfl⟩

theorem alphaPrimes_eq_empty_of_alphaCore_eq_bot [Finite G] [IsSimpleGroup G]
    (hna : ¬ IsMulCommutative G) (hodd : Odd (Nat.card G))
    (hsolv : ∀ Y : Subgroup G, Y ≠ ⊤ → Group.IsSolvable ↥Y) {M : Subgroup G} (hM : IsCoatom M)
    (h : alphaCore ↥M = ⊥) : alphaPrimes ↥M = ∅ := by
  have hHall := isHallSubgroup_alphaCore hna hodd hsolv hM
  rw [Set.eq_empty_iff_forall_notMem]
  intro r hr
  have hrp := prime_of_mem_alphaPrimes hr
  have hdvd : r ∣ Nat.card ↥M := Nat.dvd_of_mem_primeFactors (alphaPrimes_subset_primeFactors hr)
  have hidx : (alphaCore ↥M).index = Nat.card ↥M := by rw [h, Subgroup.index_bot]
  have h2 := isPiNumber_compl_iff.1 hHall.index
  rw [hidx] at h2
  exact h2 r (Nat.mem_primeFactors.2 ⟨hrp, hdvd, Nat.card_pos.ne'⟩) hr

theorem isNilpotent_commutator_of_alphaPrimes_eq_empty [Finite G] {M : Subgroup G}
    (hodd : Odd (Nat.card ↥M)) [Group.IsSolvable ↥M] (h : alphaPrimes ↥M = ∅) :
    Group.IsNilpotent ↥(⁅M, M⁆ : Subgroup G) := by
  have hrank : ∀ r : ℕ, r.Prime → elementaryAbelianPRank r ↥(fittingRaw ↥M) ≤ 2 := by
    intro r hr
    have hnot : r ∉ alphaPrimes ↥M := by rw [h]; exact Set.notMem_empty r
    have h3 : ¬ (3 ≤ elementaryAbelianPRank r ↥M) := fun hh => hnot (mem_alphaPrimes.2 ⟨hr, hh⟩)
    exact le_trans (elementaryAbelianPRank_subgroup_le hr.one_lt _) (by omega)
  have hcomm : _root_.commutator ↥M ≤ fittingRaw ↥M := commutator_le_fittingRaw hodd hrank
  rw [commutator_eq_subgroupOf_commutator] at hcomm
  exact (Group.isNilpotent_congr
    (subgroupOfEquivOfLe (Subgroup.commutator_le_self M))).1 (isNilpotent_of_le_fittingRaw hcomm)

theorem le_normalizer_of_isNilpotent_commutator [Finite G] {M Q : Subgroup G} {q : ℕ}
    (hq : q.Prime) (hnil : Group.IsNilpotent ↥(⁅M, M⁆ : Subgroup G)) (hQC : Q ≤ ⁅M, M⁆)
    (hQcard : Nat.card ↥Q = q ^ (Nat.card ↥(⁅M, M⁆ : Subgroup G)).factorization q) :
    M ≤ normalizer (Q : Set G) := by
  have : Fact q.Prime := ⟨hq⟩
  have hc : Nat.card ↥(Q.subgroupOf ⁅M, M⁆)
      = q ^ (Nat.card ↥(⁅M, M⁆ : Subgroup G)).factorization q := by
    rw [natCard_subgroupOf_of_le' hQC, hQcard]
  have hchar : (Q.subgroupOf ⁅M, M⁆).Characteristic := by
    have h := sylow_characteristic_of_isNilpotent (Sylow.ofCard (Q.subgroupOf ⁅M, M⁆) hc)
    rwa [Sylow.coe_ofCard] at h
  have h := le_normalizer_map_subtype_of_characteristic (M := (⁅M, M⁆ : Subgroup G))
    (Q.subgroupOf ⁅M, M⁆) (L := M) (normalizer_commutator_ge_right M M)
  rwa [Subgroup.map_subgroupOf_eq_of_le hQC] at h

theorem FBG_regular_tau_one_sylow_beta_fixed_points
    (h₁ : Statements.FTS_beta_prime_centralizing_sylow.{u}) :
    Statements.FBG_regular_tau_one_sylow_beta_fixed_points.{u} := by
  intro G _ _ hG M hM p q hpq hp hq hptau P hPM hPcard Q hQ hQbot hPnorm hfix hnotuniq
  have hsimple := hG.isSimpleGroup
  have hMsolv : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  have hQM : Q ≤ M := hQ.1
  have hQpg : IsPGroup q ↥Q := IsPGroup.of_card hQ.2
  have hoddM : Odd (Nat.card ↥M) := hG.odd_natCard.of_dvd_nat M.card_subgroup_dvd_card
  have hQnorm : normalizer (Q : Set G) ≠ ⊤ :=
    (normalizer_lt_top_of_isPGroup hG.not_isMulCommutative hq hQbot hQpg).ne
  have hGMOS : Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hQC : Q ≤ ⁅M, M⁆ := by
    have hPs : Group.IsSolvable ↥P := isSolvable_of_le_of_isSolvable hPM hMsolv
    have hQs : Group.IsSolvable ↥Q := isSolvable_of_le_of_isSolvable hQM hMsolv
    have hcop : (Nat.card ↥P).Coprime (Nat.card ↥Q) := by
      rw [hPcard, hQ.2]
      exact Nat.Coprime.pow_right _ ((Nat.coprime_primes hp hq).2 hpq)
    exact (le_commutator_of_coprime_of_inf_centralizer_eq_bot hPnorm hcop hfix).trans
      (Subgroup.commutator_mono hQM hPM)
  have hAne : alphaCoreIn M ≠ ⊥ := by
    intro hbot
    have hcore : alphaCore ↥M = ⊥ := by
      have hb := hbot
      rw [alphaCoreIn, ← Subgroup.map_bot M.subtype] at hb
      exact Subgroup.map_injective M.subtype_injective hb
    have hα := alphaPrimes_eq_empty_of_alphaCore_eq_bot hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hM hcore
    have hnil := isNilpotent_commutator_of_alphaPrimes_eq_empty hoddM hα
    have hMle := le_normalizer_of_isNilpotent_commutator hq hnil hQC
      (natCard_eq_pow_factorization_commutator hq hQ.2 hQC)
    exact hnotuniq (isCoatom_ge_eq_singleton_of_normalizer_eq hM
      (normalizer_eq_of_isCoatom hM hQbot hQM hMle))
  have hqα : q ∉ alphaPrimes ↥M := by
    intro hqa
    have hrank : 3 ≤ elementaryAbelianPRank q ↥Q := by
      rw [elementaryAbelianPRank_eq_of_le_of_natCard_eq_pow_factorization hq hQM hQ.2]
      exact three_le_elementaryAbelianPRank_of_mem_alphaPrimes hqa
    exact hnotuniq (isCoatom_ge_eq_singleton_of_three_le_rank hG.not_isMulCommutative
      hG.odd_natCard hG.isSolvable_of_ne_top hM hQM
      (hrank.trans (elementaryAbelianPRank_le_maxElementaryAbelianPRank hq))
      Subgroup.le_normalizer hQnorm)
  have hqβ : q ∉ betaPrimes ↥M := fun h => hqα (betaPrimes_subset_alphaPrimes h)
  have hqodd : Odd q := hG.odd_natCard.of_dvd_nat
    ((prime_dvd_natCard_of_natCard_eq_pow hQ.2 hQbot).trans
      ((Subgroup.card_dvd_of_le hQM).trans M.card_subgroup_dvd_card))
  have hαβ : alphaPrimes ↥M = betaPrimes ↥M := by
    refine le_antisymm (fun r hr => ?_) betaPrimes_subset_alphaPrimes
    by_contra hrβ
    have hrp : r.Prime := prime_of_mem_alphaPrimes hr
    have hrq : r ≠ q := fun h => hqα (h ▸ hr)
    have hrodd : Odd r := hG.odd_natCard.of_dvd_nat
      ((Nat.dvd_of_mem_primeFactors (alphaPrimes_subset_primeFactors hr)).trans
        M.card_subgroup_dvd_card)
    obtain ⟨R, hRsyl, hRcomm⟩ := h₁ G hGMOS M hM r q hrp hq hrodd hqodd hrq hrβ hqβ Q
      ((Nat.card ↥M).factorization q) hQM hQ.2 (Or.inl hQC)
    have hRM : IsSylowSubgroupOf r R M := isSylowSubgroupOf_of_isSylowIn_sigmaCore
      hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hM hrp hr hRsyl
    have hrank : 3 ≤ elementaryAbelianPRank r ↥R := by
      rw [elementaryAbelianPRank_eq_of_le_of_natCard_eq_pow_factorization hrp hRM.1 hRM.2]
      exact three_le_elementaryAbelianPRank_of_mem_alphaPrimes hr
    have hRQ : ⁅R, Q⁆ = ⊥ := by rw [Subgroup.commutator_comm]; exact hRcomm
    have hRcent : R ≤ centralizer (Q : Set G) :=
      Subgroup.commutator_eq_bot_iff_le_centralizer.1 hRQ
    exact hnotuniq (isCoatom_ge_eq_singleton_of_three_le_rank hG.not_isMulCommutative
      hG.odd_natCard hG.isSolvable_of_ne_top hM hRM.1
      (hrank.trans (elementaryAbelianPRank_le_maxElementaryAbelianPRank hrp))
      (hRcent.trans (Subgroup.centralizer_le_normalizer _)) hQnorm)
  have hAB : alphaCoreIn M = betaCore M := alphaCoreIn_eq_betaCore_of_alphaPrimes_eq hαβ
  have hset : Prep08.IsRegularTauOneAlphaSetup M P Q p q :=
    { isCoatom_M := hM, mem_tau1 := hptau, prime_q := hq, q_ne := fun h => hpq h.symm
      q_notMem_alpha := hqα, le_P := hPM, natCard_P := hPcard, le_Q := hQM
      Q_ne_bot := hQbot, isPGroup_Q := hQpg, normalized := hPnorm, centralizer_eq := hfix
      not_unique := hnotuniq }
  have hAcoreOf : Prep08.alphaCoreOf M = alphaCoreIn M := rfl
  obtain ⟨hfix1, hfix2⟩ := inf_alphaCoreOf_centralizer_fixed_points hG.not_isMulCommutative
    hG.odd_natCard hG.isSolvable_of_ne_top hset (by rw [hAcoreOf]; exact hAne)
  rw [hAcoreOf, hAB] at hfix1 hfix2
  refine ⟨hαβ, hAB, by rw [← hAB]; exact hAne, hqβ, hfix1, ?_⟩
  rw [centralizer_coe_mul_coe]
  rw [centralizer_coe_sup, inf_comm (centralizer (Q : Set G))] at hfix2
  exact hfix2

end

end CFSG.FeitThompson.Proofs
