/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TypePElementaryCoreStructure.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypeI
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.CoprimeActionNonnilpotentFixedSection
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SmallAbelianizationChiefFactor
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TypeIIHallCoreElementaryAbelian
import CFSG.FeitThompson.Local.TypeIIIIVChiefData
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
import CFSG.FeitThompson.OddOrder.PConfigComplementCentralizer
import CFSG.FeitThompson.OddOrder.PConfigCoprimeFrobeniusAction
import CFSG.FeitThompson.OddOrder.PTypeClausesIndependentOfComplement
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.CanonicalPiSetComponent
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.InvariantDetectingCharsQuotientDegree
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.LinearTwistCyclicTIIsometry
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherent
import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherentSupport
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.QuotientFrobeniusNoncoherentChiefReduction
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegree
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeCount
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeSupport
import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherent
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentAxis
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentLines
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentScalar
public import CFSG.FeitThompson.Representations.SymplecticBasesAlternatingForms
import CFSG.FeitThompson.Representations.TwoCoordinateWeightKernelIntersections
import CFSG.FeitThompson.Representations.TwoDegreesRemainingIrreducibleCount
import CFSG.FeitThompson.Representations.TypeThreeFourInnerComplementCyclic
import CFSG.FeitThompson.Representations.TypeVMaximalExclusion
import CFSG.FeitThompson.Representations.TypeVTwoFamilyCoherenceJoining
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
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
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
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
public import Mathlib.GroupTheory.Abelianization.Defs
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
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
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
public import Mathlib.Order.Bounds.Defs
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

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup Pointwise CFSG.FeitThompson

attribute [-instance] instAddCommGroupOfIsSimpleAddGroupOfIsNilpotent
open CFSG.FeitThompson.Prep05

universe u

theorem FNI_type_p_elementary_core_structure
    (_h₁ : Statements.FBG_five_type_local_classification.{u})
    (_h₂ : Statements.FNI_p_configuration_kappa_factors.{u})
    (h₃ : Statements.FNI_type_p_prime_factors.{u})
    (h₄ : Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u})
    (h₅ : Statements.FPF_type_iii_iv_second_derived_fitting.{u})
    (h₆ : Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₇ : Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₈ : Statements.FPF_type_iii_v_second_factor_prime.{u})
    (_h₉ : Statements.FTS_type_I_core_kappa_identity.{u}) :
    Statements.FNI_type_p_elementary_core_structure.{u} := by
  intro G _ _ hG M U W₁ W₂ hM hc p q hp hq
  obtain ⟨hpp, hqp, hop, hoq, hne, -, -, -, -, -, -, -, htypes, -⟩ :=
    h₃ G hG M U W₁ W₂ hM hc p q hp hq
  subst hp hq
  have : Fintype G := Fintype.ofFinite G
  have hG6 : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hsolvM : Group.IsSolvable ↥M := hG.isSolvable_of_ne_top M hM.1
  have htype : IsTypeII M ∨ IsTypeIII M := by
    rcases htypes with h | h | h | h
    · exact Or.inl h
    · exact Or.inr h
    · exact Or.inr (FPF_type_iii_iv_inner_complement_cyclic h₄ h₅ h₆ h₇ h₈ G hG6 M U W₁ W₂ hM
        (Or.inr h) hc).2.2
    · exact absurd h (FPF_type_v_exclusion h₆ h₇ h₈ G hG6 M hM)
  obtain ⟨hcII, hUne, hUab, hiso, hcard, hCU⟩ :
      IsPConfigurationIIToIV M U W₁ W₂ ∧ U ≠ ⊥ ∧ IsMulCommutative ↥U ∧
        Nonempty (↥(hallCoreOf M) ≃*
          (Fin (Nat.card ↥W₁) → Multiplicative (ZMod (Nat.card ↥W₂)))) ∧
        Nat.card ↥(hallCoreOf M) = Nat.card ↥W₂ ^ Nat.card ↥W₁ ∧
        centralizerIn (hallCoreOf M) U = ⊥ := by
    rcases htype with h | h
    · obtain ⟨h1, h2, h3, -⟩ := h.clauses_of_isWitnessedPConfiguration_of_minimalSimple
        hG.isSimpleGroup hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hM hc
      obtain ⟨hc1, hc2⟩ := h.core_elementary_abelian_of_isWitnessedPConfiguration
        hG.isSimpleGroup hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hM hc hpp
      exact ⟨h1, h2, h3, hc2, hc1,
        h.inf_centralizer_hallCore_eq_bot_of_isWitnessedPConfiguration
          hG.isSimpleGroup hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hM hc⟩
    · obtain ⟨h1, h2, h3, -⟩ := h.clauses_of_isWitnessedPConfiguration_of_minimalSimple
        hG.isSimpleGroup hG.not_isMulCommutative hG.odd_natCard hG.isSolvable_of_ne_top hM hc
      obtain ⟨hi, hcd, -, hcu, -⟩ := h₄ G hG6 M U W₁ W₂ hM (Or.inl h) hc
      exact ⟨h1, h2, h3, hi, hcd, hcu⟩
  have hqprime : (Nat.card ↥W₁).Prime := hqp
  have hUle : U ≤ M := hc.le_M_E
  have hW₁le : W₁ ≤ M := hc.le_M_W₁
  have hsup : hallCoreOf M ⊔ (U ⊔ W₁) = M := by
    rw [hallCoreOf_eq, ← sup_assoc, hc.sup_hallCore_E, hc.sup_commutator_W₁]
  have hmul : ((U ⊔ W₁ : Subgroup G) : Set G) = (U : Set G) * (W₁ : Set G) :=
    Subgroup.coe_mul_of_right_le_normalizer_left U W₁ hc.le_normalizer_E
  have hdisjHU : Disjoint ((hallCore ↥M).map M.subtype) U := hc.disjoint_hallCore_E
  have hdisj : Disjoint (hallCoreOf M) (U ⊔ W₁) := by
    rw [hallCoreOf_eq, Subgroup.disjoint_def]
    intro x hxH hxUW
    have hx : x ∈ (U : Set G) * (W₁ : Set G) :=
      hmul ▸ (hxUW : x ∈ ((U ⊔ W₁ : Subgroup G) : Set G))
    obtain ⟨u, hu, w, hw, hxeq⟩ := hx
    have hxeq' : u * w = x := hxeq
    have hxM' : x ∈ (⁅M, M⁆ : Subgroup G) := hc.hallCore_le_commutator hxH
    have hwM' : w ∈ (⁅M, M⁆ : Subgroup G) := by
      have h := (⁅M, M⁆ : Subgroup G).mul_mem
        (Subgroup.inv_mem _ (hc.le_commutator_E hu)) hxM'
      rw [← hxeq'] at h
      simpa [mul_assoc] using h
    have hw1 : w = 1 := Subgroup.disjoint_def.1 hc.disjoint_commutator_W₁ hwM' hw
    have hxu : x = u := by rw [← hxeq', hw1, mul_one]
    rw [hxu] at hxH
    exact hxu.trans (Subgroup.disjoint_def.1 hdisjHU hxH hu)
  have hcfg := hc.isPTypeConfig hsolvM hqprime hUne
  have hcardH : Nat.card ↥(hallCoreOf M) = Nat.card ↥(hallCore ↥M) := by
    rw [hallCoreOf_eq]
    exact Subgroup.card_map_of_injective M.subtype_injective
  have hcardUW : Nat.card ↥(U.subgroupOf M ⊔ W₁.subgroupOf M) = Nat.card ↥(U ⊔ W₁) := by
    rw [← Subgroup.subgroupOf_sup hUle hW₁le]
    exact natCard_subgroupOf (sup_le hUle hW₁le)
  have hcop : Nat.Coprime (Nat.card ↥(hallCoreOf M)) (Nat.card ↥(U ⊔ W₁)) := by
    rw [hcardH, ← hcardUW]
    exact hcfg.coprime_natCard_H_sup
  have hfpf : IsFixedPointFreeOn U W₁ := by
    intro b hb hb1
    rw [centralizerIn_eq, centralizer_coe_eq_centralizer_singleton (rfl : zpowers b = zpowers b)]
    refine le_antisymm (fun x hx => ?_) bot_le
    obtain ⟨hxU, hxc⟩ := Subgroup.mem_inf.1 hx
    have h1 : x ∈ (⁅M, M⁆ : Subgroup G) ⊓ centralizer ({b} : Set G) :=
      Subgroup.mem_inf.2 ⟨hc.le_commutator_E hxU, hxc⟩
    rw [hc.inf_centralizer_eq_W₂ b hb hb1] at h1
    exact Subgroup.mem_bot.2
      (Subgroup.disjoint_def.1 hdisjHU (hc.le_hallCore_W₂ h1) hxU)
  have hcentH : centralizerIn (hallCoreOf M) W₁ = W₂ := by
    rw [centralizerIn_eq, hallCoreOf_eq]
    refine le_antisymm ?_ (le_inf hc.le_hallCore_W₂ hc.le_centralizer_W₁)
    calc (hallCore ↥M).map M.subtype ⊓ centralizer (W₁ : Set G)
        ≤ (⁅M, M⁆ : Subgroup G) ⊓ centralizer (W₁ : Set G) :=
          inf_le_inf_right _ hc.hallCore_le_commutator
      _ = W₂ := hc.inf_centralizer_W₁_eq_W₂
  obtain ⟨hClt, hIDP, hnormC⟩ := chiefData_fitting_product hsolvM hqprime hUne hc
  have hHcomm : ∀ a ∈ hallCoreOf M, ∀ b ∈ hallCoreOf M, Commute a b := by
    intro a ha b hb
    obtain ⟨e⟩ := hiso
    have h : (⟨a, ha⟩ : ↥(hallCoreOf M)) * ⟨b, hb⟩ = ⟨b, hb⟩ * ⟨a, ha⟩ :=
      e.injective (by rw [map_mul, map_mul, mul_comm])
    exact congrArg Subtype.val h
  have hUcomm : ∀ a ∈ U, ∀ b ∈ U, Commute a b := fun a ha b hb =>
    congrArg Subtype.val (hUab.is_comm.comm (⟨a, ha⟩ : ↥U) ⟨b, hb⟩)
  have hFab : IsMulCommutative ↥(fittingOf M) := by
    refine ⟨⟨fun x y => Subtype.ext ?_⟩⟩
    have hx : (x : G) ∈ (fittingOf M : Set G) := x.2
    have hy : (y : G) ∈ (fittingOf M : Set G) := y.2
    rw [hIDP.coe_eq_mul] at hx hy
    obtain ⟨a, ha, c, hc', hxe⟩ := hx
    obtain ⟨b, hb, d, hd, hye⟩ := hy
    change (x : G) * y = y * x
    rw [← hxe, ← hye]
    have hcU : c ∈ U := centralizerIn_le _ _ hc'
    have hdU : d ∈ U := centralizerIn_le _ _ hd
    exact (Commute.mul_left (Commute.mul_right (hHcomm a ha b hb) (hIDP.commute ha hd))
      (Commute.mul_right (hIDP.commute hb hc').symm (hUcomm c hcU d hdU))).eq
  have hminimal : ∀ N : Subgroup G, N ≤ hallCoreOf M → M ≤ normalizer (N : Set G) →
      N = ⊥ ∨ N = hallCoreOf M := by
    intro N hNH hNn
    by_cases hNeq : N = hallCoreOf M
    · exact Or.inr hNeq
    left
    set s : Set (Subgroup G) :=
      {K | M ≤ normalizer (K : Set G) ∧ N ≤ K ∧ K < hallCoreOf M} with hs
    have hsne : s.Nonempty := ⟨N, hNn, le_rfl, lt_of_le_of_ne hNH hNeq⟩
    obtain ⟨K, hKmax⟩ := s.toFinite.exists_maximal hsne
    obtain ⟨hKn, hNK, hKlt⟩ := hKmax.prop
    have hlayer : IsChiefLayer M K (hallCoreOf M) := by
      refine ⟨hKn, hKlt, fun L hLn hKL hLH => ?_⟩
      by_cases hLeq : L = hallCoreOf M
      · exact Or.inr hLeq
      · exact Or.inl (le_antisymm
          (hKmax.le_of_ge ⟨hLn, hNK.trans hKL, lt_of_le_of_ne hLH hLeq⟩ hKL) hKL)
    obtain ⟨⟨-, -, -, hrel⟩, -⟩ := chiefData_layer_elementary hsolvM hqprime hpp hUne hc _ _
      rfl rfl K (by rw [hCU]; exact bot_le) hlayer
    have hKbot : K = ⊥ := by
      have h1 := (K.subgroupOf (hallCoreOf M)).card_mul_index
      rw [natCard_subgroupOf hKlt.le] at h1
      change Nat.card ↥K * K.relIndex (hallCoreOf M) = _ at h1
      rw [hrel, hcard] at h1
      have hpos : 0 < Nat.card ↥W₂ ^ Nat.card ↥W₁ := pow_pos hpp.pos _
      exact Subgroup.card_eq_one.1 (Nat.eq_of_mul_eq_mul_right hpos (by rw [one_mul]; exact h1))
    rw [hKbot] at hNK
    exact le_bot_iff.1 hNK
  have : Fact (Nat.card ↥W₂).Prime := ⟨hpp⟩
  refine ⟨htype, hpp, hqp, hop, hoq, hne, hUne, hUab,
    { sup_eq := hsup
      le_normalizer := by
        rw [hallCoreOf_eq]; exact le_normalizer_map_subtype_hallCore M
      disjoint := hdisj },
    { sup_eq := rfl
      le_normalizer := sup_le Subgroup.le_normalizer hc.le_normalizer_E
      disjoint := hc.disjoint_commutator_W₁.mono_left hc.le_commutator_E },
    Nat.Coprime.mul_right (Nat.Coprime.coprime_dvd_right (Subgroup.card_dvd_of_le le_sup_left) hcop)
      (Nat.Coprime.coprime_dvd_right (Subgroup.card_dvd_of_le le_sup_right) hcop),
    hfpf, ?_, hcard, hCU, hcentH, hc.hallCore_ne_bot, hminimal, hClt, hnormC, hIDP, hFab, ?_, ?_⟩
  · obtain ⟨e⟩ := hiso
    refine ⟨ULift.{u} (Fin (Nat.card ↥W₁) → ZMod (Nat.card ↥W₂)), inferInstance, inferInstance,
      ?_, ⟨e.trans ((MulEquiv.funMultiplicative _ _).symm.trans
        (AddEquiv.toMultiplicative AddEquiv.ulift.symm))⟩⟩
    rw [LinearEquiv.finrank_eq ULift.moduleEquiv, Module.finrank_fin_fun]
  · rw [coe_hallCoreOf_sdiff]
    exact isTIWithNormalizer_hallCoreSharp_of_fittingRawSharp
      hcII.isTIWithNormalizer_fittingRawSharp hc.hallCoreSharp_nonempty
  · have h := hcII.isTIWithNormalizer_fittingRawSharp
    rwa [fittingRawSharp_eq, ← fittingOf_eq] at h

end CFSG.FeitThompson.Proofs

end
