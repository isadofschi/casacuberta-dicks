/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonTIFittingCyclicComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CommonPrimeFixedCoreFittingEnvelope
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FiveTypeLocalClassification
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerConstrained
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
import CFSG.FeitThompson.Local.NonTIFittingNilpotentCoreBetaExclusion
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementThreeHallFactors
import CFSG.FeitThompson.Local.SplitPrimeKernelFreeComplement
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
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
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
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
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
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
public import Mathlib.Algebra.Order.Antidiag.Prod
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
public import Mathlib.Algebra.Polynomial.FieldDivision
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
public import Mathlib.Analysis.Normed.Ring.Lemmas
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
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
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
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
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
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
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
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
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
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import Mathlib

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise _root_.CFSG.FeitThompson

universe u

variable {G : Type u} [Group G] {M E : Subgroup G} {g : G} {p : ℕ}

theorem eq_bot_of_isHallPiSubgroup_empty [Finite G] {A : Subgroup G} (hle : A ≤ E)
    (hHall : IsHallPiSubgroup (∅ : Set ℕ) (A.subgroupOf E)) : A = ⊥ := by
  have hcard : Nat.card ↥(A.subgroupOf E) = 1 := by
    have hempty : (Nat.card ↥(A.subgroupOf E)).primeFactors = ∅ := by
      ext q
      simp only [Finset.notMem_empty, iff_false]
      intro hq
      exact isPiSubgroup_iff.1 hHall.isPiSubgroup q hq
    rcases Nat.primeFactors_eq_empty.1 hempty with h | h
    · exact absurd h Nat.card_pos.ne'
    · exact h
  rw [natCard_subgroupOf_eq hle] at hcard
  exact Subgroup.card_eq_one.1 hcard

theorem disjoint_tauTwoPrimes_tau1Primes (M : Subgroup G) :
    Disjoint (tauTwoPrimes M) (tau1Primes M) :=
  Set.disjoint_left.2 fun _ h h' => by
    have h2 := elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes h
    have h1 := elementaryAbelianPRank_eq_one_of_mem_tau1Primes h'
    omega

section SylowProduct

variable [Finite G]

noncomputable def sylowSubgroupIn (X : Subgroup G) (p : ℕ) : Subgroup G :=
  if h : p.Prime then
    have := Fact.mk h
    ((Classical.arbitrary (Sylow p ↥X) : Subgroup ↥X)).map X.subtype
  else ⊥

omit [Finite G] in
theorem sylowSubgroupIn_of_not_prime (X : Subgroup G) (hp : ¬ p.Prime) :
    sylowSubgroupIn X p = ⊥ := by
  rw [sylowSubgroupIn, dite_eq_right hp]

theorem isSylowSubgroupIn_sylowSubgroupIn (X : Subgroup G) (hp : p.Prime) :
    IsSylowSubgroupIn (sylowSubgroupIn X p) X p := by
  have := Fact.mk hp
  refine ⟨?_, ?_⟩
  · rw [sylowSubgroupIn, dite_eq_left hp]
    exact Subgroup.map_subtype_le _
  · rw [sylowSubgroupIn, dite_eq_left hp, Subgroup.card_map_of_injective X.subtype_injective]
    exact Sylow.card_eq_multiplicity _

theorem sylowSubgroupIn_le (X : Subgroup G) (p : ℕ) : sylowSubgroupIn X p ≤ X := by
  by_cases hp : p.Prime
  · exact (isSylowSubgroupIn_sylowSubgroupIn X hp).1
  · rw [sylowSubgroupIn_of_not_prime X hp]
    exact bot_le

theorem natCard_sylowSubgroupIn (X : Subgroup G) (hp : p.Prime) :
    Nat.card ↥(sylowSubgroupIn X p) = p ^ (Nat.card ↥X).factorization p :=
  (isSylowSubgroupIn_sylowSubgroupIn X hp).2

noncomputable def sylowProductOutsideSigma (M : Subgroup G) : Subgroup G :=
  ⨆ p ∈ {p ∈ {p : ℕ | p.Prime ∧ p ∉ sigmaPrimes M} | p ∣ Nat.card ↥(mixedFitting M)},
    sylowSubgroupIn (mixedFitting M) p

theorem isSylowProduct_sylowProductOutsideSigma (M : Subgroup G) :
    IsSylowProduct (sylowProductOutsideSigma M) (mixedFitting M)
      {p : ℕ | p.Prime ∧ p ∉ sigmaPrimes M} :=
  ⟨sylowSubgroupIn (mixedFitting M),
    fun _ hp _ => isSylowSubgroupIn_sylowSubgroupIn (mixedFitting M) hp.1, rfl⟩

theorem sylowProductOutsideSigma_le (M : Subgroup G) :
    sylowProductOutsideSigma M ≤ mixedFitting M := by
  rw [sylowProductOutsideSigma]
  exact iSup₂_le fun p _ => sylowSubgroupIn_le _ p

theorem sylowSubgroupIn_le_sylowProductOutsideSigma {M : Subgroup G} (hp : p.Prime)
    (hpσ : p ∉ sigmaPrimes M) (hpd : p ∣ Nat.card ↥(mixedFitting M)) :
    sylowSubgroupIn (mixedFitting M) p ≤ sylowProductOutsideSigma M :=
  le_biSup (f := fun q => sylowSubgroupIn (mixedFitting M) q) ⟨⟨hp, hpσ⟩, hpd⟩

end SylowProduct

theorem tau3Primes_eq_empty_of_inf_conj_mixedFitting_ne_bot [Finite G]
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : IsFBGAmbient G) (hM : IsCoatom M) (hg : g ∉ M)
    (hne : mixedFitting M ⊓ conjSubgroup (mixedFitting M) g ≠ ⊥) :
    tau3Primes M = ∅ := by
  obtain ⟨-, -, -, -, hM'F, hprod, -, hYτ⟩ :=
    _root_.CFSG.FeitThompson.Proofs.FBG_nonti_fitting_nilpotent_core_and_beta_exclusion h₁ h₂ h₃ h₄
      G hG M _ g ⟨hM, hg, rfl, hne⟩ _ (isSylowProduct_sylowProductOutsideSigma M)
  refine Set.eq_empty_iff_forall_notMem.2 fun p hp => ?_
  have hpp : p.Prime := prime_of_mem_tau3Primes hp
  have hpσ : p ∉ sigmaPrimes M := notMem_sigmaPrimes_of_mem_tau3Primes hp
  have hpF : p ∣ Nat.card ↥(mixedFitting M) :=
    (dvd_natCard_commutator_of_mem_tau3Primes hp).trans (Subgroup.card_dvd_of_le hM'F)
  have hpS : ¬ p ∣ Nat.card ↥(sigmaCore M) := fun hd =>
    hpσ (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) p
      (Nat.mem_primeFactors.2 ⟨hpp, hd, Nat.card_pos.ne'⟩))
  rw [hprod.card_eq_mul] at hpF
  have hpY : p ∣ Nat.card ↥(sylowProductOutsideSigma M) :=
    ((Nat.Prime.dvd_mul hpp).1 hpF).resolve_left hpS
  have hpτ₂ : p ∈ tauTwoPrimes M := hYτ (Nat.mem_primeFactors.2 ⟨hpp, hpY, Nat.card_pos.ne'⟩)
  have h1 : elementaryAbelianPRank p ↥M = 1 := elementaryAbelianPRank_eq_one_of_mem_tau3Primes hp
  have h2 : elementaryAbelianPRank p ↥M = 2 :=
    elementaryAbelianPRank_eq_two_of_mem_tauTwoPrimes hpτ₂
  omega

theorem sigmaComplement_tau_hall_structure [Finite G]
    (h₃ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (hG : IsFBGAmbient G) (hM : IsCoatom M) (hτ₃ : tau3Primes M = ∅)
    (hsd : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E) :
    (∀ E₂ : Subgroup G, E₂ ≤ E → IsHallPiSubgroup (tauTwoPrimes M) (E₂.subgroupOf E) →
        (E₂.subgroupOf E).Normal ∧ IsCyclicQuotient E E₂ ∧
          ∀ E₁ : Subgroup G, E₁ ≤ E → IsHallPiSubgroup (tau1Primes M) (E₁.subgroupOf E) →
            FreeCore.IsInternalSemidirectProduct E E₂ E₁ ∧ IsQuotientMulEquivTo E E₂ E₁) ∧
      (tauTwoPrimes M = ∅ → IsCyclic ↥E) ∧
      (∀ E₃ : Subgroup G, E₃ ≤ E → IsHallPiSubgroup (tau3Primes M) (E₃.subgroupOf E) →
        E₃ = ⊥) := by
  have hG2 : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨E₁s, E₂s, E₃s, hsplit, -⟩ :=
    _root_.CFSG.FeitThompson.Proofs.FNI_sigma_complement_three_factors h₃ G hG2 M E ⟨hM, hsd⟩
  have hE₃s : E₃s = ⊥ :=
    eq_bot_of_isHallPiSubgroup_empty hsplit.le_E₃ (hτ₃ ▸ hsplit.isHall_E₃)
  have hsup : E₂s ⊔ E₁s = E := by
    have h := hsplit.outer.sup_eq
    rwa [hE₃s, bot_sup_eq] at h
  have hinner : FreeCore.IsInternalSemidirectProduct E E₂s E₁s := hsup ▸ hsplit.inner
  have hnormal : (E₂s.subgroupOf E).Normal := hinner.normal_subgroupOf
  refine ⟨fun E₂ hE₂ hE₂Hall => ?_, fun hτ₂ => ?_, fun E₃ hE₃ hE₃Hall =>
    eq_bot_of_isHallPiSubgroup_empty hE₃ (hτ₃ ▸ hE₃Hall)⟩
  ·
    have hEeq : E₂ = E₂s := by
      refine eq_of_subgroupOf_eq hE₂ hsplit.le_E₂ (Subgroup.eq_of_le_of_card_ge ?_ ?_)
      · exact hsplit.isHall_E₂.le_of_isPiSubgroup hE₂Hall.isPiSubgroup
      · exact le_of_eq
          (CFSG.FeitThompson.Proofs.natCard_eq_of_isHallPiSubgroup hsplit.isHall_E₂ hE₂Hall)
    subst hEeq
    refine ⟨hnormal, ⟨hnormal, ?_⟩, fun E₁ hE₁ hE₁Hall => ?_⟩
    · exact (((isComplement'_subgroupOf_of_isInternalSemidirectProduct
        hinner).symm.QuotientMulEquiv.trans
          (Subgroup.subgroupOfEquivOfLe hsplit.le_E₁)).isCyclic).2 hsplit.isCyclic_E₁
    ·
      have hcard₁ : Nat.card ↥(E₁.subgroupOf E) = Nat.card ↥E₁s := by
        rw [CFSG.FeitThompson.Proofs.natCard_eq_of_isHallPiSubgroup hE₁Hall hsplit.isHall_E₁,
          natCard_subgroupOf_eq hsplit.le_E₁]
      have hprod : Nat.card ↥(E₂.subgroupOf E) * Nat.card ↥(E₁.subgroupOf E) = Nat.card ↥E := by
        rw [natCard_subgroupOf_eq hE₂, hcard₁, hinner.natCard_eq_mul]
      have hcop : (Nat.card ↥(E₂.subgroupOf E)).Coprime (Nat.card ↥(E₁.subgroupOf E)) :=
        coprime_natCard_of_isPiSubgroup (disjoint_tauTwoPrimes_tau1Primes M)
          hE₂Hall.isPiSubgroup hE₁Hall.isPiSubgroup
      have hcompl : (E₂.subgroupOf E).IsComplement' (E₁.subgroupOf E) :=
        Subgroup.isComplement'_of_coprime hprod hcop
      refine ⟨⟨?_, le_normalizer_of_normal_subgroupOf hE₂ hnormal, ?_⟩, hnormal,
        ⟨hcompl.symm.QuotientMulEquiv.trans (Subgroup.subgroupOfEquivOfLe hE₁)⟩⟩
      · have h := congrArg (Subgroup.map E.subtype) hcompl.sup_eq_top
        rwa [Subgroup.map_sup, Subgroup.map_subgroupOf_eq_of_le hE₂,
          Subgroup.map_subgroupOf_eq_of_le hE₁, _root_.CFSG.FeitThompson.Proofs.map_subtype_top] at h
      · exact _root_.CFSG.FeitThompson.Proofs.disjoint_of_disjoint_subgroupOf hE₂ hcompl.disjoint
  ·
    have hE₂s : E₂s = ⊥ :=
      eq_bot_of_isHallPiSubgroup_empty hsplit.le_E₂ (hτ₂ ▸ hsplit.isHall_E₂)
    rw [hE₂s, bot_sup_eq] at hsup
    exact hsup ▸ hsplit.isCyclic_E₁

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson _root_.Subgroup

universe u

theorem FBG_nonti_fitting_cyclic_complement
    (h₁ : Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_nonti_fitting_cyclic_complement.{u} := by
  intro G _ _ hG M g hM hg hne
  have hτ₃ : tau3Primes M = ∅ :=
    tau3Primes_eq_empty_of_inf_conj_mixedFitting_ne_bot h₁ h₂ h₃ h₄ hG hM hg hne
  exact ⟨hτ₃, fun E _ hsd => sigmaComplement_tau_hall_structure h₃ hG hM hτ₃ hsd⟩

end

end CFSG.FeitThompson.Proofs
