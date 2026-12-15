/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TauOneIntersectionAsymmetry.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AlphaSigmaPrimeSeparation
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaCoreHallQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CriticalRegularComplementFixedPoints
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerConstrained
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NilpotentDerivedQuotientPrimeCommutator
import CFSG.FeitThompson.Local.NilpotentSigmaPrimeSeparation
import CFSG.FeitThompson.Local.NormalComplementDerivedIntersection
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.RegularTauOneSylowBetaFixedPoints
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TauOneIntersectionRegularSylow
import CFSG.FeitThompson.Local.TauOneLineRegularSylowCentralizerBound
import CFSG.FeitThompson.Local.TwoBetaFixedCoresHallPosition
import CFSG.FeitThompson.Local.TypeIISupportingMaximumExcludesPair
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
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open CFSG.FeitThompson CFSG.FeitThompson
open _root_.Subgroup Pointwise

universe u

theorem ne_conjSubgroup_symm {G : Type*} [Group G] {M L : Subgroup G}
    (h : ∀ g : G, L ≠ conjSubgroup M g) : ∀ g : G, M ≠ conjSubgroup L g := by
  intro g hMg
  refine h g⁻¹ ?_
  rw [hMg]
  exact (conjSubgroup_conjSubgroup_inv L g).symm

theorem false_of_hall_position_of_regular_tau_one_sylow
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u})
    (h₄ : Statements.FTS_proper_subgroup_p_length_one.{u})
    {G : Type u} [Group G] [Finite G] (hG : IsOddOrderMinimalSimple G)
    {M₀ L₀ P Q H : Subgroup G} {p q s r : ℕ}
    (hM₀ : IsCoatom M₀) (hL₀ : IsCoatom L₀) (hnc : ∀ g : G, L₀ ≠ conjSubgroup M₀ g)
    (hp : p.Prime) (hpM₀ : p ∈ tau1Primes M₀) (hpL₀ : p ∈ tau1Primes L₀)
    (hPML : P ≤ M₀ ⊓ L₀) (hPcard : Nat.card ↥P = p)
    (hq : q.Prime) (hqp : q ≠ p) (hQM : IsSylowSubgroupOf q Q M₀) (hQbot : Q ≠ ⊥)
    (hPQ : P ≤ normalizer (Q : Set G)) (hQfix : Q ⊓ centralizer (P : Set G) = ⊥)
    (hNQL : normalizer (Q : Set G) ≤ L₀) (hqβ : q ∉ betaPrimes ↥M₀)
    (hfix₂ : betaCore M₀ ⊓ centralizer ((P : Set G) * (Q : Set G)) = ⊥)
    (hHle : H ≤ (centralizer (P : Set G) ⊓ M₀ : Subgroup G))
    (hrβ : r ∈ betaPrimes ↥L₀) (hrH : r ∣ Nat.card ↥H)
    (hXne : CFSG.FeitThompson.pCoreIn s H ≠ ⊥) (hXB : CFSG.FeitThompson.pCoreIn s H ≤ betaCore M₀) :
    False := by
  let _i : Fintype G := Fintype.ofFinite G
  have _i2 := hG.isSimpleGroup
  have _iq := Fact.mk hq
  set X : Subgroup G := CFSG.FeitThompson.pCoreIn s H with hXdef
  have hXH : X ≤ H := CFSG.FeitThompson.pCoreIn_le s H
  have hXC : X ≤ centralizer (P : Set G) := (hXH.trans hHle).trans inf_le_left
  have hPM : P ≤ M₀ := hPML.trans inf_le_left
  have hPL : P ≤ L₀ := hPML.trans inf_le_right
  have hQL : Q ≤ L₀ := le_trans Subgroup.le_normalizer hNQL
  have hQM' : Q ≤ M₀ := hQM.1
  have hr : r.Prime := prime_of_mem_betaPrimes hrβ
  have hrC : r ∣ Nat.card ↥(M₀ ⊓ centralizer (P : Set G) : Subgroup G) :=
    hrH.trans (Subgroup.card_dvd_of_le (hHle.trans (le_of_eq (inf_comm _ _))))
  have htrans := FBG_tau_one_fixed_core_transfer h₁ h₂ h₄ G hG M₀ L₀ hM₀ hL₀ hnc p hp hpM₀ hpL₀
    P hPML hPcard q hq hqp Q hQM hQbot hPQ hQfix hNQL r hr hrβ hrC
  have hBS : betaCore M₀ ≤ sigmaCore M₀ :=
    le_sigmaCore (betaCore_le M₀) (betaCore_normal_subgroupOf M₀)
      ((isPiSubgroup_betaCore M₀).mono
        (betaPrimes_subset_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard
          hG.isSolvable_of_ne_top hM₀))
  have hXL : X ≤ L₀ := fun x hx => htrans (Subgroup.mem_inf.2 ⟨hBS (hXB hx), hXC hx⟩)
  set V : Subgroup G := betaCore M₀ ⊓ L₀ with hVdef
  have hXV : X ≤ V := le_inf hXB hXL
  have hVL : V ≤ L₀ := inf_le_right
  have hQnB : Q ≤ normalizer ((betaCore M₀ : Subgroup G) : Set G) :=
    hQM'.trans (le_normalizer_betaCore M₀)
  have hQnV : Q ≤ normalizer ((V : Subgroup G) : Set G) :=
    le_trans (le_inf hQnB (hQL.trans Subgroup.le_normalizer))
      Subgroup.inf_normalizer_le_normalizer_inf
  have hQp : IsPGroup q ↥Q := IsPGroup.of_card hQM.2
  have hMsolv : Group.IsSolvable ↥M₀ := hG.isSolvable_of_ne_top M₀ hM₀.1
  have _i3 : Group.IsSolvable ↥P := isSolvable_of_le_of_isSolvable hPM hMsolv
  have _i4 : Group.IsSolvable ↥Q := isSolvable_of_le_of_isSolvable hQM' hMsolv
  have hcop : (Nat.card ↥P).Coprime (Nat.card ↥Q) := by
    obtain ⟨n, hn⟩ := IsPGroup.iff_card.1 hQp
    rw [hPcard, hn]
    exact Nat.Coprime.pow_right _ ((Nat.coprime_primes hp hq).2 (Ne.symm hqp))
  have hQcomm : Q ≤ (⁅L₀, L₀⁆ : Subgroup G) :=
    (le_commutator_of_coprime_of_inf_centralizer_eq_bot hPQ hcop hQfix).trans
      (Subgroup.commutator_mono hQL hPL)
  have hG6 : _root_.CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    { odd := hG.odd_natCard, simple := hG.isSimpleGroup,
      nonabelian := hG.not_isMulCommutative, solvable := hG.isSolvable_of_ne_top }
  obtain ⟨-, -, hSL⟩ := h₁ G hG L₀ hL₀
  have hBL' : betaCore L₀ ≤ (⁅L₀, L₀⁆ : Subgroup G) := betaCore_le_commutator hG6 hL₀ hSL
  have _i5 : ((betaCore L₀).subgroupOf (⁅L₀, L₀⁆ : Subgroup G)).Normal :=
    normal_subgroupOf_betaCore_commutator hG6 hL₀ hSL
  have hnil0 : Group.IsNilpotent
      (↥(⁅L₀, L₀⁆ : Subgroup G) ⧸ (betaCore L₀).subgroupOf (⁅L₀, L₀⁆ : Subgroup G)) :=
    Group.nilpotent_of_mulEquiv (_h := isNilpotent_quotient_piCore_commutator h₄ hG6 hL₀)
      (QuotientGroup.quotientMulEquivOfEq (subgroupOf_betaCore_commutator hG6 hL₀ hSL).symm)
  have _i6 : ((betaCore L₀).subgroupOf L₀).Normal := betaCore_normal_subgroupOf L₀
  have _i7 : ((⁅L₀, L₀⁆ : Subgroup G).subgroupOf L₀).Normal :=
    CFSG.FeitThompson.normal_subgroupOf_commutator_self L₀
  have _i8 : (((betaCore L₀).subgroupOf L₀).subgroupOf
      ((⁅L₀, L₀⁆ : Subgroup G).subgroupOf L₀)).Normal := Subgroup.Normal.subgroupOf _i6 _
  have hnil : Group.IsNilpotent (↥((⁅L₀, L₀⁆ : Subgroup G).subgroupOf L₀) ⧸
      ((betaCore L₀).subgroupOf L₀).subgroupOf ((⁅L₀, L₀⁆ : Subgroup G).subgroupOf L₀)) :=
    Group.nilpotent_of_mulEquiv (_h := hnil0)
      (QuotientGroup.congr _ _ (Subgroup.subgroupOfEquivOfLe (Subgroup.commutator_le_self L₀))
        (map_subgroupOf_subgroupOfEquivOfLe (Subgroup.commutator_le_self L₀))).symm
  have hcommeq : _root_.commutator ↥L₀ = (⁅L₀, L₀⁆ : Subgroup G).subgroupOf L₀ :=
    commutator_eq_subgroupOf_commutator L₀
  have hDle : (betaCore L₀).subgroupOf L₀ ≤ _root_.commutator ↥L₀ := by
    rw [hcommeq]; exact Subgroup.comap_mono hBL'
  have hnilC : Group.IsNilpotent (↥(_root_.commutator ↥L₀) ⧸
      ((betaCore L₀).subgroupOf L₀).subgroupOf (_root_.commutator ↥L₀)) := by
    rw [hcommeq]; exact hnil
  have hVπ : IsPiSubgroup (betaPrimes ↥M₀) V := (isPiSubgroup_betaCore M₀).of_le inf_le_left
  have hVq : ¬ q ∣ Nat.card ↥V := fun hdvd =>
    hqβ (isPiSubgroup_iff.1 hVπ q (Nat.mem_primeFactors.2 ⟨hq, hdvd, Nat.card_pos.ne'⟩))
  have hVcop : (Nat.card ↥V).Coprime q := ((Nat.Prime.coprime_iff_not_dvd hq).2 hVq).symm
  have hcomm207 := commutator_le_of_isNilpotent_commutator_quotient (L := ↥L₀)
      (q := q) (D := (betaCore L₀).subgroupOf L₀) hDle hnilC
      (Q := Q.subgroupOf L₀) (V := V.subgroupOf L₀)
      (by rw [hcommeq]; exact Subgroup.comap_mono hQcomm)
      hQp.comap_subtype
      (by rw [natCard_subgroupOf_of_le hVL]; exact hVcop)
      (le_normalizer_subgroupOf hQnV)
  have hVQ : ⁅V, Q⁆ ≤ betaCore L₀ := by
    rw [commutator_subgroupOf hVL hQL] at hcomm207
    exact le_of_subgroupOf_le_subgroupOf
      ((Subgroup.commutator_mono hVL hQL).trans (Subgroup.commutator_le_self L₀)) hcomm207
  have hXQ_L : ⁅X, Q⁆ ≤ betaCore L₀ := (Subgroup.commutator_mono hXV le_rfl).trans hVQ
  have hXQ_M : ⁅X, Q⁆ ≤ betaCore M₀ :=
    (Subgroup.commutator_mono hXB le_rfl).trans
      (Subgroup.le_normalizer_iff_commutator_le_left.1 hQnB)
  have hconj : ∀ g : G, MulAut.conj g • M₀ ≠ L₀ := by
    intro g hgl
    refine hnc g⁻¹ ?_
    rw [← hgl]
    simp [CFSG.FeitThompson.conjSubgroup, conj_smul_eq_map_conj]
  have hdisjβ : betaPrimes ↥M₀ ∩ betaPrimes ↥L₀ = ∅ := by
    rw [Set.eq_empty_iff_forall_notMem]
    rintro t ⟨htM, htL⟩
    exact Set.disjoint_left.mp
      (disjoint_sigmaPrimes_alphaPrimes_of_not_conj hG.not_isMulCommutative hG.odd_natCard
        hG.isSolvable_of_ne_top hM₀ hL₀ hconj)
      (betaPrimes_subset_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard
        hG.isSolvable_of_ne_top hM₀ htM)
      (betaPrimes_subset_alphaPrimes htL)
  have hBB : betaCore M₀ ⊓ betaCore L₀ = ⊥ :=
    inf_eq_bot_of_isPiSubgroup (isPiSubgroup_betaCore M₀) (isPiSubgroup_betaCore L₀) hdisjβ
  have hXQbot : ⁅X, Q⁆ = ⊥ :=
    le_bot_iff.1 (by rw [← hBB]; exact le_inf hXQ_M hXQ_L)
  have hXcQ : X ≤ centralizer (Q : Set G) :=
    Subgroup.commutator_eq_bot_iff_le_centralizer.1 hXQbot
  have hfin : X ≤ betaCore M₀ ⊓ centralizer ((P : Set G) * (Q : Set G)) := by
    refine le_inf hXB ?_
    rw [centralizer_coe_mul_coe]
    exact le_inf hXC hXcQ
  rw [hfix₂, le_bot_iff] at hfin
  exact hXne hfin

theorem FBG_tau_one_intersection_asymmetry
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u})
    (h₃ : Statements.FTS_beta_prime_centralizing_sylow.{u})
    (h₄ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_tau_one_intersection_asymmetry.{u} := by
  intro G _ _ hG M L hM hL hnc p hp hpM hpL P hPML hPcard q u hq hu Q U hQ hU hPn hQfix hUfix
    hNQL hNUM
  have _i : Finite G := Finite.of_fintype G
  have hnc' : ∀ g : G, M ≠ conjSubgroup L g := ne_conjSubgroup_symm hnc
  have hPMLsymm : P ≤ L ⊓ M := le_inf (hPML.trans inf_le_right) (hPML.trans inf_le_left)
  have hU' : IsSylowSubgroupOf u U (L ⊓ M) := by
    rw [CFSG.FeitThompson.isSylowSubgroupOf_iff] at hU ⊢
    refine ⟨hU.1.trans (le_of_eq (inf_comm M L)), ?_⟩
    rw [hU.2, inf_comm M L]
  have hPQ : P ≤ normalizer (Q : Set G) := hPn.trans inf_le_left
  have hPU : P ≤ normalizer (U : Set G) := hPn.trans inf_le_right
  obtain ⟨hQbot, hQM, hqp, hqβ, -, hCBM, hfix₂M⟩ :=
    FBG_tau_one_intersection_regular_sylow h₃ G hG M L hM hL hnc p hp hpM P hPML hPcard q hq Q hQ
      hPQ hQfix hNQL
  obtain ⟨hUbot, hUL, hup, huβ, -, hCBL, hfix₂L⟩ :=
    FBG_tau_one_intersection_regular_sylow h₃ G hG L M hL hM hnc' p hp hpL P hPMLsymm hPcard u hu U
      hU' hPU hUfix hNUM
  have hPne : P ≠ ⊥ := by
    intro hbot
    rw [hbot, Subgroup.card_bot] at hPcard
    exact hp.one_lt.ne hPcard
  obtain ⟨M₀, L₀, horient, H, hHle, s, r, -, hrβ, -, -, hrH, hXne, -, hXB⟩ :=
    FBG_two_beta_fixed_cores_hall_position h₁ h₄ G hG M L hM hL hnc P hPML hPne hCBM hCBL
  rcases horient with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
  · exact false_of_hall_position_of_regular_tau_one_sylow h₁ h₂ h₄ hG hM hL hnc hp hpM hpL hPML
      hPcard hq hqp hQM hQbot hPQ hQfix hNQL hqβ hfix₂M hHle hrβ hrH hXne hXB
  · exact false_of_hall_position_of_regular_tau_one_sylow h₁ h₂ h₄ hG hL hM hnc' hp hpL hpM
      hPMLsymm hPcard hu hup hUL hUbot hPU hUfix hNUM huβ hfix₂L hHle hrβ hrH hXne hXB

end

end CFSG.FeitThompson.Proofs
