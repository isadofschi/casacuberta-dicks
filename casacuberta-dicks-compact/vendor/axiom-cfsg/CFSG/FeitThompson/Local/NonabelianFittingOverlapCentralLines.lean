/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/NonabelianFittingOverlapCentralLines.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCentralizerSmall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreInSigmaCore
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
import CFSG.FeitThompson.Local.NonabelianFittingOverlapMaximalPlane
import CFSG.FeitThompson.Local.NonabelianFittingOverlapPrimary
import CFSG.FeitThompson.Local.NoncentralInvariantSylowFixedPointFreePlane
import CFSG.FeitThompson.Local.NonuniqueLinesAlphaCoreTrivial
public import CFSG.FeitThompson.Local.Omega1CentralizerCommutatorBound
import CFSG.FeitThompson.Local.OutsideSigmaKappaCoreFixerCyclic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaConjugateIntersectionCyclic
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.UniquenessTransferCentralizerRankTwo
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.ControlledWitnessCentralTorsion
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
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

open _root_.Subgroup _root_.CFSG.FeitThompson

universe u

variable {G : Type u} [Group G] [Finite G] {M X : Subgroup G} {g : G} {p q : ℕ}

theorem natCard_subgroupCenterTorsionBy_eq_of_isCyclic (hq : q.Prime) {Q : Subgroup G}
    (hQp : IsPGroup q ↥Q) (hQcyc : IsCyclic ↥Q) (hQne : Q ≠ ⊥) :
    Nat.card ↥(subgroupCenterTorsionBy Q q) = q := by
  have := Fact.mk hq
  have hZcyc : IsCyclic ↥(subgroupCenterTorsionBy Q q) :=
    isCyclic_of_le_of_isCyclic subgroupCenterTorsionBy_le hQcyc
  have hZne : subgroupCenterTorsionBy Q q ≠ ⊥ :=
    _root_.CFSG.FeitThompson.Proofs.subgroupCenterTorsionBy_ne_bot_of_isPGroup hq hQp hQne
  have hdvd : Nat.card ↥(subgroupCenterTorsionBy Q q) ∣ q := by
    have := hZcyc
    rw [← IsCyclic.exponent_eq_card]
    refine Monoid.exponent_dvd_of_forall_pow_eq_one fun z => ?_
    exact Subtype.ext (by simpa using (mem_subgroupCenterTorsionBy.1 z.2).2.2)
  rcases hq.eq_one_or_self_of_dvd _ hdvd with h | h
  · exact absurd (Subgroup.card_eq_one.1 h) hZne
  · exact h

theorem pCoreIn_ne_bot_of_mem_primeFactors (hq : q.Prime) {H : Subgroup G}
    (hHnil : Group.IsNilpotent ↥H) (hqH : q ∈ (Nat.card ↥H).primeFactors) :
    pCoreIn q H ≠ ⊥ := by
  have hcard := natCard_pCoreIn_eq_pow_factorization hq H hHnil
  have h1 : 1 ≤ (Nat.card ↥H).factorization q :=
    Nat.Prime.factorization_pos_of_dvd hq Nat.card_pos.ne' (Nat.dvd_of_mem_primeFactors hqH)
  intro h
  rw [h, Subgroup.card_bot] at hcard
  have hle : q ^ 1 ≤ q ^ (Nat.card ↥H).factorization q := Nat.pow_le_pow_right hq.pos h1
  rw [← hcard, pow_one] at hle
  exact absurd hle hq.one_lt.not_ge

theorem pCoreIn_le_pComplCoreIn (hp : p.Prime) (hq : q.Prime) (hqp : q ≠ p) (H : Subgroup G) :
    pCoreIn q H ≤ pComplCoreIn p H := by
  have := Fact.mk hq
  refine le_pComplCoreIn (pCoreIn_le q H) (le_normalizer_pCoreIn q Subgroup.le_normalizer) ?_
  obtain ⟨n, hn⟩ := (isPGroup_pCoreIn hq H).exists_card_eq
  rw [hn]
  intro hdvd
  exact hqp ((Nat.prime_dvd_prime_iff_eq hp hq).1 (hp.dvd_of_dvd_pow hdvd)).symm

theorem characteristic_subgroupOf_subgroupCenterTorsionBy_pCoreIn (hq : q.Prime) {H : Subgroup G}
    (hHnil : Group.IsNilpotent ↥H) :
    ((subgroupCenterTorsionBy (pCoreIn q H) q).subgroupOf H).Characteristic := by
  have := Fact.mk hq
  exact characteristic_subgroupOf_subgroupCenterTorsionBy hHnil (pCoreIn_le q H)
    (natCard_pCoreIn_eq_pow_factorization hq H hHnil)

theorem exists_prime_isElementaryAbelian_natCard_eq_sq_of_not_isCyclic (hodd : Odd (Nat.card G))
    {R : Subgroup G} (hRab : IsMulCommutative ↥R) (hRnc : ¬ IsCyclic ↥R) :
    ∃ r : ℕ, r.Prime ∧ ∃ B ≤ R, IsElementaryAbelian r B ∧ Nat.card ↥B = r ^ 2 := by
  have hz : ¬ IsZGroup ↥R := fun h =>
    hRnc (_root_.CFSG.FeitThompson.Proofs.isCyclic_of_isMulCommutative_of_isZGroup hRab h)
  rw [isZGroup_iff] at hz
  simp only [not_forall] at hz
  obtain ⟨r, hr, S, hScyc⟩ := hz
  set S' : Subgroup G := (S : Subgroup ↥R).map R.subtype with hS'
  have he : ↥(S : Subgroup ↥R) ≃* ↥S' := Subgroup.equivMapOfInjective _ _ R.subtype_injective
  have hS'p : IsPGroup r ↥S' := S.isPGroup.of_equiv he
  have hS'nc : ¬ IsCyclic ↥S' := fun h => hScyc ((MulEquiv.isCyclic he).2 h)
  have hS'R : S' ≤ R := Subgroup.map_subtype_le _
  have hS'ne : S' ≠ ⊥ := by
    intro h
    rw [h] at hS'nc
    exact hS'nc inferInstance
  have := Fact.mk hr
  obtain ⟨n, hn⟩ := hS'p.exists_card_eq
  have hrdvd : r ∣ Nat.card ↥S' := by
    rcases Nat.eq_zero_or_pos n with rfl | hpos
    · rw [pow_zero] at hn
      exact absurd (Subgroup.card_eq_one.1 hn) hS'ne
    · rw [hn]; exact dvd_pow_self r hpos.ne'
  have hrodd : Odd r :=
    Odd.of_dvd_nat hodd (hrdvd.trans (Subgroup.card_subgroup_dvd_card S'))
  obtain ⟨B, hBS, hBea, hBcard⟩ :=
    _root_.CFSG.FeitThompson.Proofs.exists_le_isElementaryAbelian_natCard_eq_sq_of_not_isCyclic hr hrodd
      hS'p hS'nc
  exact ⟨r, hr, B, hBS.trans hS'R, hBea, hBcard⟩

theorem isCyclic_pComplCoreIn_of_isFittingOverlapSetup
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_plane_maximal_overgroups.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : IsFBGAmbient G) (hsetup : IsFittingOverlapSetup M X g)
    (hnab : ¬ IsMulCommutative ↥(hallCoreIn M)) (hp : p ∈ (Nat.card ↥X).primeFactors) :
    IsCyclic ↥(pComplCoreIn p (hallCoreIn M)) := by
  have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
  have := Fact.mk hpp
  have := hG.isSimpleGroup
  have hHnil : Group.IsNilpotent ↥(hallCoreIn M) := isNilpotent_hallCoreIn M
  obtain ⟨-, -, hXP, hPnab, hRab, hprod, -⟩ :=
    nonabelian_fitting_overlap_primary_of_isFittingOverlapSetup h₁ h₂ h₃ h₄ h₆ h₇ h₈ hG hsetup
      hnab hp
  obtain ⟨L, hLX, hLcard⟩ := _root_.CFSG.FeitThompson.Proofs.exists_le_natCard_eq_of_prime_dvd hpp
    (Nat.dvd_of_mem_primeFactors hp)
  have hLP : L ≤ pCoreIn p (hallCoreIn M) := hLX.trans hXP
  obtain ⟨-, -, -, hnu, -⟩ :=
    centralizerWithin_hallCoreIn_properties_of_isFittingOverlapSetup h₁ h₂ h₃ h₄ h₈ hG hsetup
      hpp hLX hLcard
  by_contra hRnc
  obtain ⟨r, hr, B, hBR, hBea, hBcard⟩ :=
    exists_prime_isElementaryAbelian_natCard_eq_sq_of_not_isCyclic hG.odd_natCard hRab hRnc
  have hPne : pCoreIn p (hallCoreIn M) ≠ ⊥ := by
    intro h
    rw [h] at hPnab
    exact hPnab inferInstance
  obtain ⟨a, ha⟩ := (isPGroup_pCoreIn hpp (hallCoreIn M)).exists_card_eq
  have ha1 : 1 ≤ a := by
    rcases Nat.eq_zero_or_pos a with rfl | hpos
    · rw [pow_zero] at ha
      exact absurd (Subgroup.card_eq_one.1 ha) hPne
    · exact hpos
  have hGm : _root_.CFSG.FeitThompson.IsOddSimpleMinimal G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable⟩
  obtain ⟨N, ⟨hN, hPN⟩, huniq⟩ := h₄ G hGm p a _ hpp ha1 ha hPnab
  have hPuniq : IsUniqueMaximalOvergroup (pCoreIn p (hallCoreIn M)) N :=
    ⟨hN, hPN, fun N' hN' hPN' => huniq N' ⟨hN', hPN'⟩⟩
  have hRP : pComplCoreIn p (hallCoreIn M) ≤
      centralizer ((pCoreIn p (hallCoreIn M) : Subgroup G) : Set G) := by
    refine Subgroup.commutator_eq_bot_iff_le_centralizer.1 ?_
    rw [Subgroup.commutator_comm]
    exact hprod.commutator_eq_bot
  have hBuniq : IsUniqueMaximalOvergroup B N :=
    isUniqueMaximalOvergroup_of_le_centralizer hr hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable (bot_lt_iff_ne_bot.2 hPne) hPuniq (hBR.trans hRP)
      (hBea.le_elementaryAbelianPRank hr hBcard le_rfl)
  have hBC : B ≤ centralizerWithin (hallCoreIn M) L :=
    hBR.trans (pComplCoreIn_le_centralizerWithin hpp (hallCoreIn M) hHnil hLP)
  have hCtop : centralizerWithin (hallCoreIn M) L ≠ ⊤ := fun h =>
    hsetup.isCoatom.1 (top_le_iff.1 (h ▸ (centralizerWithin_le _ _).trans (hallCoreIn_le M)))
  exact hnu ⟨N, hBuniq.mono hBC hCtop⟩

theorem nonabelian_fitting_overlap_central_lines_of_isFittingOverlapSetup
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FPL_low_rank_sylow_central_product.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_plane_maximal_overgroups.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : IsFBGAmbient G) (hsetup : IsFittingOverlapSetup M X g)
    (hnab : ¬ IsMulCommutative ↥(hallCoreIn M)) :
    (Nat.card ↥X).Prime ∧
      IsCyclic ↥(pComplCoreIn (Nat.card ↥X) (hallCoreIn M)) ∧
      ∀ q ∈ (Nat.card ↥(hallCoreIn M)).primeFactors, ∃ Z₀ : Subgroup G,
        (Z₀ : Set G) = pTorsionSet q (centreIn (pCoreIn q (hallCoreIn M))) ∧
          (Z₀.subgroupOf (hallCoreIn M)).Characteristic ∧ Nat.card ↥Z₀ = q := by
  have hHnil : Group.IsNilpotent ↥(hallCoreIn M) := isNilpotent_hallCoreIn M
  have hXne : Nat.card ↥X ≠ 1 := fun h => hsetup.ne_bot (Subgroup.card_eq_one.1 h)
  obtain ⟨p, hpp, hpdvd⟩ := Nat.exists_prime_and_dvd hXne
  have hpmem : p ∈ (Nat.card ↥X).primeFactors :=
    Nat.mem_primeFactors.2 ⟨hpp, hpdvd, Nat.card_pos.ne'⟩
  obtain ⟨L, hLX, hLcard⟩ := _root_.CFSG.FeitThompson.Proofs.exists_le_natCard_eq_of_prime_dvd hpp hpdvd
  obtain ⟨-, -, ⟨Z, hZcoe, -, hZcard, -⟩, -, hXcard⟩ :=
    nonabelian_fitting_overlap_maximal_plane_of_isFittingOverlapSetup h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ hG
      hsetup hnab hpmem hLX hLcard
  have hZeq : Z = subgroupCenterTorsionBy (pCoreIn p (hallCoreIn M)) p := by
    refine SetLike.coe_injective ?_
    rw [hZcoe, coe_subgroupCenterTorsionBy_eq_pTorsionSet_centreIn]
  have hRcyc : IsCyclic ↥(pComplCoreIn p (hallCoreIn M)) :=
    isCyclic_pComplCoreIn_of_isFittingOverlapSetup h₁ h₂ h₃ h₄ h₆ h₇ h₈ hG hsetup hnab hpmem
  refine ⟨by rw [hXcard]; exact hpp, by rw [hXcard]; exact hRcyc, fun r hr => ?_⟩
  have hrp : r.Prime := Nat.prime_of_mem_primeFactors hr
  refine ⟨subgroupCenterTorsionBy (pCoreIn r (hallCoreIn M)) r,
    coe_subgroupCenterTorsionBy_eq_pTorsionSet_centreIn _ _,
    characteristic_subgroupOf_subgroupCenterTorsionBy_pCoreIn hrp hHnil, ?_⟩
  by_cases hrpe : r = p
  ·
    subst hrpe
    rw [← hZeq]
    exact hZcard
  ·
    refine natCard_subgroupCenterTorsionBy_eq_of_isCyclic hrp (isPGroup_pCoreIn hrp _) ?_
      (pCoreIn_ne_bot_of_mem_primeFactors hrp hHnil hr)
    exact isCyclic_of_le_of_isCyclic (pCoreIn_le_pComplCoreIn hpp hrp hrpe _) hRcyc

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open CFSG.FeitThompson

universe u

theorem FBG_nonabelian_fitting_overlap_central_lines
    (h₁ : Statements.FBG_nilpotent_sigma_core_fitting_structure.{u})
    (h₂ : Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u})
    (h₃ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₄ : Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u})
    (h₅ : Statements.FPL_low_rank_sylow_central_product.{u})
    (h₆ : Statements.FTS_beta_or_derived_line_centralizer_unique.{u})
    (h₇ : Statements.FTS_plane_maximal_overgroups.{u})
    (h₈ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_nonabelian_fitting_overlap_central_lines.{u} :=
  fun _ _ _ hG _ _ _ hsetup hnab =>
    nonabelian_fitting_overlap_central_lines_of_isFittingOverlapSetup h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ hG
      hsetup hnab

end

end CFSG.FeitThompson.Proofs
