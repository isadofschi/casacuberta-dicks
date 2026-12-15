/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/ReciprocalTypeThreeLowFamilyBound.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.CoprimeActionNonnilpotentFixedSection
import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.CyclicCentralizerFactorRestriction
import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.PCoreLinearAlternativePConfiguration
import CFSG.FeitThompson.Local.PLengthOneNormalSeries
import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SmallAbelianizationChiefFactor
import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.TypeIIHallCoreElementaryAbelian
import CFSG.FeitThompson.Local.TypeIIIIVChiefData
import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ActualPairedSupportSaturation
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.CoprimeInvariantCharacterInduction
import CFSG.FeitThompson.Representations.CyclicTIAxesNonrealConjugatePairs
import CFSG.FeitThompson.Representations.CyclicTIIsometryExistence
import CFSG.FeitThompson.Representations.CyclicTIIsometryUnique
public import CFSG.FeitThompson.Representations.DegreeZeroIsometryDisjointConjPairs
import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.InvariantDetectingCharsQuotientDegree
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalCoreCharacterVanishing
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherent
import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherentSupport
import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.QuotientFrobeniusNoncoherentChiefReduction
import CFSG.FeitThompson.Representations.RealBridgeLowFamilySupport
public import CFSG.FeitThompson.Representations.RealBridgeOddFamilyBound
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegree
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeCount
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeSupport
import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherent
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentAxis
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentLines
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentScalar
import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
import CFSG.FeitThompson.Representations.TwoCoordinateWeightKernelIntersections
import CFSG.FeitThompson.Representations.TwoDegreesRemainingIrreducibleCount
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIIIIVProperCoherentIndexBound
import CFSG.FeitThompson.Representations.TypeIIIIVTwoCoherentLayers
import CFSG.FeitThompson.Representations.TypeIIIVCoherentCrossedRowData
import CFSG.FeitThompson.Representations.TypeIIIVExtendedDadeSupport
import CFSG.FeitThompson.Representations.TypeIINonfrobeniusCrossedColumnData
import CFSG.FeitThompson.Representations.TypeIPBridgeOrthogonality
import CFSG.FeitThompson.Representations.TypeIPBridgeParity
import CFSG.FeitThompson.Representations.TypePComplementaryFittingNorm
import CFSG.FeitThompson.Representations.TypePOrientedCoreFamily
import CFSG.FeitThompson.Representations.TypeThreeFourInnerComplementCyclic
import CFSG.FeitThompson.Representations.TypeThreeFourSecondDerivedFitting
public import CFSG.FeitThompson.Representations.UnitInnerProductSignedPair
import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.ModEq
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
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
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
public import Mathlib.Analysis.Complex.ExponentialBounds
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
public import Mathlib.Data.Rat.Defs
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
public import Mathlib.RingTheory.Norm.Defs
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
public import Mathlib.Tactic.IntervalCases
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

namespace CFSG.FeitThompson

universe u

open _root_.Subgroup
open scoped ComplexConjugate

open scoped Classical in
noncomputable def typeIIILayerOne {G : Type u} [Group G] [Fintype G] (T V : Subgroup G) :
    Set (↥T → ℂ) :=
  CFSG.FeitThompson.Prep06.indFamKer T (CFSG.FeitThompson.Prep06.derivedOf T)
    ((CFSG.FeitThompson.Prep06.hallCoreIn T ⊔
      (V ⊓ centralizer ((CFSG.FeitThompson.Prep06.hallCoreIn T : Subgroup G) : Set G)) :
        Subgroup G).subgroupOf T)

open scoped Classical in
theorem typeIIILayerOne_eq {G : Type u} [Group G] [Fintype G] (T V : Subgroup G) :
    typeIIILayerOne T V =
      CFSG.FeitThompson.Prep06.indFamKer T (CFSG.FeitThompson.Prep06.derivedOf T)
        ((CFSG.FeitThompson.Prep06.hallCoreIn T ⊔
          (V ⊓ centralizer ((CFSG.FeitThompson.Prep06.hallCoreIn T : Subgroup G) : Set G)) :
            Subgroup G).subgroupOf T) := (rfl)

theorem natCard_typeIIILayerOne_mul_eq
    (h₅ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_iv_second_derived_fitting.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₉ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u})
    {G : Type u} [Group G] [Fintype G] (hG : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G)
    {T V W₁ W₂ : Subgroup G} (hT : IsCoatom T) (hIII : IsTypeIII T)
    (hcT : IsWitnessedPConfiguration T V W₂ W₁) :
    Nat.card (typeIIILayerOne T V) * Nat.card W₂ = Nat.card V - 1 := by
  have hcyc := (_root_.CFSG.FeitThompson.Proofs.FPF_type_iii_iv_inner_complement_cyclic
    h₅ h₆ h₇ h₈ h₉ G hG T V W₂ W₁ hT (Or.inl hIII) hcT).1
  obtain ⟨-, hCeq, -, -, -, -, -, -, -, -, -, -, n, hn, -, -, hnp⟩ :=
    _root_.CFSG.FeitThompson.Proofs.FPF_type_iii_iv_two_coherent_layers h₅ h₆ h₇ h₈ h₉ G hG T V W₂ W₁
      hT (Or.inl hIII) hcT _ rfl _ _ rfl rfl
  have hcomm : ⁅V, V⁆ = (⊥ : Subgroup G) := by
    have : IsMulCommutative V := hcyc.isMulCommutative
    exact (Subgroup.commutator_eq_bot_iff_le_centralizer).2 (Subgroup.le_centralizer V)
  rw [hCeq, hcomm, Subgroup.relIndex_bot_left] at hnp
  rw [typeIIILayerOne, hn]
  exact hnp

theorem div_le_div_of_mul_eq_sub_one {n p q u v : ℕ} (hp : 0 < p) (hv : 1 ≤ v)
    (hnp : n * p = v - 1) (hle : (n : ℝ) ≤ ((u : ℝ) - 1) / (q : ℝ)) :
    ((v : ℚ) - 1) / (p : ℚ) ≤ ((u : ℚ) - 1) / (q : ℚ) := by
  have hpq : (p : ℚ) ≠ 0 := by exact_mod_cast hp.ne'
  have hv' : ((v : ℚ) - 1) = (n : ℚ) * p := by
    have : ((v - 1 : ℕ) : ℚ) = ((n * p : ℕ) : ℚ) := by rw [hnp]
    push_cast [Nat.cast_sub hv] at this
    linarith
  rw [hv', mul_div_cancel_right₀ _ hpq]
  have : ((n : ℚ) : ℝ) ≤ (((((u : ℚ) - 1) / (q : ℚ)) : ℚ) : ℝ) := by push_cast; exact hle
  exact_mod_cast this

private theorem exists_real_bridge_low_family
    (_h₁ : _root_.CFSG.FeitThompson.Statements.FCH_type_p_actual_bridge_remainder.{u})
    (_h₂ : _root_.CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (_h₃ : _root_.CFSG.FeitThompson.Statements.FNI_type_p_prime_factors.{u})
    (_h₄ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_full_support_ti_induction.{u})
    (_h₅ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u})
    (_h₆ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_iv_second_derived_fitting.{u})
    (_h₇ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_extended_dade_support.{u})
    (_h₈ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (_h₉ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u})
    {G : Type u} [Group G] [Fintype G] (_hG : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G)
    {S T U V W₁ W₂ : Subgroup G} (_hS : IsCoatom S) (_hT : IsCoatom T)
    (_hcS : IsWitnessedPConfiguration S U W₁ W₂) (_hcT : IsWitnessedPConfiguration T V W₂ W₁)
    (_hqp : Nat.card W₁ < Nat.card W₂) (_hIII : IsTypeIII T) :
    ∃ θ Γ : G → ℂ, ∃ v : Fin (Nat.card (typeIIILayerOne T V)) → G → ℂ,
      θ ∈ signedIrr G ∧ (θ ≠ fun x => conj (θ x)) ∧ IsOrthogonal θ (1 : G → ℂ) ∧
      Γ ∈ Submodule.span ℤ (Irr G) ∧ (∀ g, (Γ g).im = 0) ∧ IsOrthogonal Γ (1 : G → ℂ) ∧
      cfInner ((1 : G → ℂ) - θ + Γ) ((1 : G → ℂ) - θ + Γ) =
        ((((Nat.card U : ℝ) - 1) / (Nat.card W₁ : ℝ) : ℝ) : ℂ) + 2 ∧
      IsOrthonormalFamily v ∧ (∀ i, v i ∈ signedIrr G) ∧
      (∀ i, IsOrthogonal (v i) (1 : G → ℂ)) ∧ (∀ i, IsOrthogonal (v i) θ) ∧
      (∀ i, IsOrthogonal (v i) fun x => conj (θ x)) ∧
      ∀ i, ∃ Δ : G → ℂ, Δ ∈ Submodule.span ℤ (Irr G) ∧ (∀ g, (Δ g).im = 0) ∧
        IsOrthogonal Δ (1 : G → ℂ) ∧
        IsOrthogonal ((1 : G → ℂ) - v i + Δ) ((1 : G → ℂ) - θ + Γ) ∧
        IsOrthogonal ((1 : G → ℂ) - v i + Δ) θ := by
  classical
  have hodd := _hG.odd
  have hfin : Finite G := Finite.of_fintype G
  have hW' : IsCyclicTIPair (W₂ ⊔ W₁) W₂ W₁ := CrossedRowData.isCyclicTIPair_sup hodd _hcT
  obtain ⟨τ', hτ'⟩ := hW'.exists_isCyclicTIIsometry
  obtain ⟨j₀, hj₀, Γ, hΓspan, hΓreal, hΓ1, hBnorm, hBsupp⟩ :=
    RealBridgeLowFamily.exists_bridge_of_actualBridgeRemainder _h₁ _hG _hS _hcS hW' hτ'
  set θ := hW'.prodCharEta τ' j₀ (principalIrr ↥W₁) with hθdef
  obtain ⟨v, hvon, hvsigned, hvη, hbr⟩ :=
    RealBridgeLowFamily.exists_low_family_of_typeIII _h₄ _h₅ _h₆ _h₇ _h₈ _h₉ _hG _hT _hIII _hcT
      hW' hτ'
  rw [typeIIILayerOne_eq]
  have h1η : (1 : G → ℂ) = hW'.prodCharEta τ' (principalIrr ↥W₂) (principalIrr ↥W₁) :=
    (hW'.prodCharEta_principal hτ').symm
  obtain ⟨k, hk, -, -⟩ := hW'.exists_conj_index_left hj₀
  have hθbar : (fun x => conj (θ x)) = hW'.prodCharEta τ' k (principalIrr ↥W₁) :=
    hW'.conj_prodCharEta_row hτ' hk
  have hG5 := isMinimalSimpleOdd_of_isMinimalOddSimple _hG
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, -, -, hHcard, -⟩ :=
    _h₂ G hG5 S U W₁ W₂ _hS _hcS (Nat.card W₂) (Nat.card W₁) rfl rfl
  have hcop : (Nat.card W₂).Coprime (Nat.card (⁅T, T⁆ : Subgroup G)) :=
    _hcT.coprime_natCard_W₁_natCard_commutator
  refine ⟨θ, Γ, v, hW'.prodCharEta_mem_signedIrr hτ' _ _,
    Ne.symm (hW'.conj_prodCharEta_row_ne hτ' hj₀), ?_, hΓspan, hΓreal,
    isOrthogonal_iff.2 hΓ1, hBnorm, hvon, hvsigned,
    fun i => by rw [h1η]; exact hvη i _ _, fun i => hvη i _ _,
    fun i => by rw [hθbar]; exact hvη i _ _, fun i => ?_⟩
  · rw [isOrthogonal_iff, h1η, hθdef, hW'.cfInner_prodCharEta hτ']
    simp [hj₀]
  obtain ⟨Δ, hΔspan, hΔreal, hΔ1, hβη, hβsupp⟩ := hbr i
  refine ⟨Δ, hΔspan, hΔreal, hΔ1, ?_, ?_⟩
  ·
    rw [isOrthogonal_iff, cfInner_def]
    refine mul_eq_zero_of_right _ (Finset.sum_eq_zero fun x _ => ?_)
    by_cases hx : ((1 : G → ℂ) - v i + Δ) x = 0
    · rw [hx, zero_mul]
    · obtain ⟨c, hc, hxc⟩ := hβsupp x hx
      have hBx : ((1 : G → ℂ) - θ + Γ) x = 0 := by
        refine hBsupp x fun a ha hxa => ?_
        exact RealBridgeLowFamily.not_isConj_of_mem_mixedSupport _hcS hHcard hcop ha hc
          (hxa.symm.trans hxc)
      rw [hBx, map_zero, mul_zero]
  ·
    rw [isOrthogonal_iff, hβη, ite_eq_right hj₀]

private theorem reciprocalTypeThreeLowFamilyBound_residual
    (_h₁ : _root_.CFSG.FeitThompson.Statements.FCH_type_p_actual_bridge_remainder.{u})
    (_h₂ : _root_.CFSG.FeitThompson.Statements.FNI_type_p_elementary_core_structure.{u})
    (_h₃ : _root_.CFSG.FeitThompson.Statements.FNI_type_p_prime_factors.{u})
    (_h₄ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_full_support_ti_induction.{u})
    (_h₅ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u})
    (_h₆ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_iv_second_derived_fitting.{u})
    (_h₇ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_extended_dade_support.{u})
    (_h₈ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (_h₉ : _root_.CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    _root_.CFSG.FeitThompson.Statements.FPF_reciprocal_type_three_low_family_bound.{u} := by
  classical
  intro G _ _ hG S T U V W₁ W₂ hS hT hcS hcT p q u v hp hq hu hv hqp hIII
  have _ : Fintype G := Fintype.ofFinite G
  have hG6 : CFSG.FeitThompson.Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  subst hp hq hu hv
  obtain ⟨θ, Γ, w, hθ, hθnr, hθ1, hΓ, hΓreal, hΓ1, hB, hw, hwmem, hw1, hwθ, hwθbar, hbr⟩ :=
    exists_real_bridge_low_family _h₁ _h₂ _h₃ _h₄ _h₅ _h₆ _h₇ _h₈ _h₉ hG6 hS hT hcS hcT hqp hIII
  have hr : (0 : ℝ) ≤ ((Nat.card U : ℝ) - 1) / (Nat.card W₁ : ℝ) := by
    have : (1 : ℝ) ≤ Nat.card U := by exact_mod_cast Nat.card_pos
    exact div_nonneg (by linarith) (Nat.cast_nonneg _)
  have hbound := (real_bridge_odd_family_bound hG.odd_natCard hθ hθnr hθ1 hΓ hΓreal hΓ1 hr hB
    hw hwmem hw1 hwθ hwθbar hbr).2
  rw [Fintype.card_fin] at hbound
  exact div_le_div_of_mul_eq_sub_one Nat.card_pos Nat.card_pos
    (natCard_typeIIILayerOne_mul_eq _h₅ _h₆ _h₇ _h₈ _h₉ hG6 hT hIII hcT) hbound

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

universe u

theorem FPF_reciprocal_type_three_low_family_bound
    (h₁ : Statements.FCH_type_p_actual_bridge_remainder.{u})
    (h₂ : Statements.FNI_type_p_elementary_core_structure.{u})
    (h₃ : Statements.FNI_type_p_prime_factors.{u})
    (h₄ : Statements.FPF_type_iii_full_support_ti_induction.{u})
    (h₅ : Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u})
    (h₆ : Statements.FPF_type_iii_iv_second_derived_fitting.{u})
    (h₇ : Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₈ : Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₉ : Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    Statements.FPF_reciprocal_type_three_low_family_bound.{u} :=
  CFSG.FeitThompson.reciprocalTypeThreeLowFamilyBound_residual
    h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ h₉

end CFSG.FeitThompson.Proofs

end
