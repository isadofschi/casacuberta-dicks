/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/TypeThreeFourScalarCoordinateIndexCollapse.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CoherentExtensionOfACharacterFamilyMap
import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalInducedCharacterFamily
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
public import CFSG.FeitThompson.Definitions.WeightedSubcoherenceBlockData
import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.CoprimeActionNonnilpotentFixedSection
import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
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
import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SmallAbelianizationChiefFactor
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
import CFSG.FeitThompson.Representations.ClassFunctionCauchySchwarzProjection
import CFSG.FeitThompson.Representations.ClassFunctionInductionTransitivity
public import CFSG.FeitThompson.Representations.ClassFunctionInnerProductNorms
import CFSG.FeitThompson.Representations.CoherentInducedFamilyOrthogonalPrincipal
import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
import CFSG.FeitThompson.Representations.CoprimeInvariantCharacterInduction
import CFSG.FeitThompson.Representations.CyclicTIIsometryExistence
import CFSG.FeitThompson.Representations.CyclicTITwoColumnHalfSelection
import CFSG.FeitThompson.Representations.DadeBetaProjectionIntegralParameter
import CFSG.FeitThompson.Representations.DadeMapPreservesGenChars
import CFSG.FeitThompson.Representations.DadeMapPreservesInnerProduct
public import CFSG.FeitThompson.Representations.DadeMapWellDefinedLinear
public import CFSG.FeitThompson.Representations.DegreeZeroIsometryDisjointConjPairs
import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
public import CFSG.FeitThompson.Representations.DisjointAntirealBlocksOrthogonal
import CFSG.FeitThompson.Representations.EqualDegreeZeroLatticeBasis
import CFSG.FeitThompson.Representations.ExteriorImageProportionalCentralCoefficients
import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
import CFSG.FeitThompson.Representations.IndexCollapseSupport
import CFSG.FeitThompson.Representations.InducedCharacterTraceFormula
import CFSG.FeitThompson.Representations.InvariantDetectingCharsQuotientDegree
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
import CFSG.FeitThompson.Representations.LinearQuotientCharactersLocalArray
import CFSG.FeitThompson.Representations.LocalCharacterRowsRestrictIrreducibly
import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
import CFSG.FeitThompson.Representations.NormalInducedCharactersOrthogonal
import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.NormalSubgroupInduction
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.OrientedSeparationFullCoreDadeSupports
import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherent
import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherentSupport
import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
import CFSG.FeitThompson.Representations.PrimeDadePrincipalRowSmallComplement
import CFSG.FeitThompson.Representations.PrimeFixedTIPGroupCoherence
import CFSG.FeitThompson.Representations.PrimeTIEnlargedInduction
import CFSG.FeitThompson.Representations.PrincipalColumnProjectionGluesFamilies
import CFSG.FeitThompson.Representations.PrincipalColumnProjectionNormalizedPivot
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
import CFSG.FeitThompson.Representations.ProjectionCoefficientsDistinctFamilies
import CFSG.FeitThompson.Representations.QuotientFrobeniusNoncoherentChiefReduction
import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
import CFSG.FeitThompson.Representations.RegularRepresentationContainsIrreducibles
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegree
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeCount
import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeSupport
import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherent
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentAxis
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentLines
import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentScalar
import CFSG.FeitThompson.Representations.TINormalCentralSectionGeometry
public import CFSG.FeitThompson.Representations.TIRectangleCoefficientExchange
import CFSG.FeitThompson.Representations.TISetDadeData
import CFSG.FeitThompson.Representations.TwoCoordinateWeightKernelIntersections
import CFSG.FeitThompson.Representations.TwoDegreesRemainingIrreducibleCount
import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
import CFSG.FeitThompson.Representations.TypeIIIIVRowDegreeKernel
import CFSG.FeitThompson.Representations.TypeIIIIVTwoCoherentLayers
import CFSG.FeitThompson.Representations.TypeIIIToVCoherenceFrobeniusPartner
import CFSG.FeitThompson.Representations.TypeIIIVCoherentCrossedRowData
import CFSG.FeitThompson.Representations.TypeIIIVExtendedDadeSupport
import CFSG.FeitThompson.Representations.TypeIIIVLocalCharacterConstants
import CFSG.FeitThompson.Representations.TypeIINonfrobeniusCrossedColumnData
import CFSG.FeitThompson.Representations.TypePComplementaryFittingNorm
import CFSG.FeitThompson.Representations.TypePOrientedCoreFamily
import CFSG.FeitThompson.Representations.TypeThreeFourPrincipalRowProjection
import CFSG.FeitThompson.Representations.TypeThreeFourSecondDerivedFitting
import CFSG.FeitThompson.Representations.TypeVMaximalExclusion
import CFSG.FeitThompson.Representations.TypeVTwoFamilyCoherenceJoining
import CFSG.FeitThompson.Representations.UniformLocalBridgePuncturedSupportNorm
public import CFSG.FeitThompson.Representations.UnitInnerProductSignedPair
import CFSG.FeitThompson.Representations.VirtualCharacterIntegerCoefficients
import CFSG.FeitThompson.Representations.WeightedFeitInequalityConjugatePairExtension
import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
import CFSG.FeitThompson.Statements.SignalizerTypeStatements
import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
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

namespace CFSG.FeitThompson

open _root_.Subgroup CFSG.FeitThompson.Prep06

universe u

theorem dvd_relIndex_centralizer_of_le {G : Type*} [Group G] {U E H : Subgroup G} (hEH : E ≤ H) :
    (U ⊓ centralizer (E : Set G)).relIndex U ∣ (U ⊓ centralizer (H : Set G)).relIndex U :=
  relIndex_dvd_of_le_left U (inf_le_inf_left U (centralizer_le hEH))

theorem eq_of_dvd_of_mul_int_eq_one_or_neg_one {a u : ℕ} (hdvd : a ∣ u) {k : ℤ}
    (hk : ((u / a : ℕ) : ℤ) * k = 1 ∨ ((u / a : ℕ) : ℤ) * k = -1) : u = a := by
  have h1 : ((u / a : ℕ) : ℤ) ∣ 1 := by
    rcases hk with hk | hk
    · exact Dvd.intro k hk
    · exact dvd_neg.mp (Dvd.intro k hk)
  have hc : u / a = 1 := Nat.dvd_one.mp (Int.natCast_dvd_natCast.mp h1)
  rw [← Nat.div_mul_cancel hdvd, hc, one_mul]

set_option maxHeartbeats 4000000 in
open scoped Classical in
private theorem indexCollapse_residual
    (h₁ : CFSG.FeitThompson.Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u})
    (h₂ : CFSG.FeitThompson.Statements.FPF_type_iii_iv_second_derived_fitting.{u})
    (h₃ : CFSG.FeitThompson.Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₄ : CFSG.FeitThompson.Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₅ : CFSG.FeitThompson.Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    ∀ (G : Type u) [Group G] [Fintype G], IsMinimalOddSimple G →
      ∀ M U W₁ W₂ : Subgroup G, IsCoatom M → (IsTypeIII M ∨ IsTypeIV M) →
        IsWitnessedPConfiguration M U W₁ W₂ →
        ∀ E : Fin (Nat.card W₁) → Subgroup G, ∀ a : ℕ, ∀ b : G,
          (∀ i, E i ≤ Prep06.hallCoreIn M) →
          (∀ i, Nat.card (E i) = Nat.card W₂) →
          (⨆ i, E i) = Prep06.hallCoreIn M →
          (∀ i, E i ⊓ (⨆ j ∈ ({i}ᶜ : Set (Fin (Nat.card W₁))), E j) = ⊥) →
          (∀ i, U ≤ normalizer ((E i : Subgroup G) : Set G)) →
          (b ∈ W₁ ∧ zpowers b = W₁) →
          (∀ i : Fin (Nat.card W₁),
            Subgroup.map (MulAut.conj b⁻¹ : G ≃* G) (E i) = E (i + 1)) →
          (∀ (i : Fin (Nat.card W₁)) (x : G), x ∈ U → ∃ m : ℕ,
            ∀ y ∈ E i, x⁻¹ * y * x = y ^ m) →
          1 < a →
          (∀ i, (U ⊓ centralizer ((E i : Subgroup G) : Set G)).relIndex U = a) →
          ∃ k : ℤ,
            (((U ⊓ centralizer ((Prep06.hallCoreIn M : Subgroup G) : Set G)).relIndex U / a : ℕ) : ℤ)
                * k = 1 ∨
              (((U ⊓ centralizer ((Prep06.hallCoreIn M : Subgroup G) : Set G)).relIndex U / a : ℕ)
                : ℤ) * k = -1 := by
  intro G _ _ hG M U W₁ W₂ hM htype hc E a b hEH hcard hsup hindep hUnorm hb hconj _hscalar ha hidx
  have hfin : Finite G := Finite.of_fintype G
  have hodd := hG.odd
  have : Fintype ↑(Irr ↥(W₁.subgroupOf M)) := Fintype.ofFinite _
  have : Fintype ↑(Irr ↥W₁) := Fintype.ofFinite _
  have : Fintype ↑(Irr ↥W₂) := Fintype.ofFinite _
  have h := hc.isPrimeCyclicTIHyp_subgroupOf hodd
  have hKn : (derivedOf M).Normal := h.normal
  obtain ⟨σ, hσ⟩ := h.exists_isCyclicTIIsometry
  set w : ↑(Irr ↥(W₁.subgroupOf M)) → ↑(Irr ↥(W₂.subgroupOf M)) →
      ↥(classFun ↥(W₁.subgroupOf M ⊔ W₂.subgroupOf M)) :=
    fun i j => h.isCyclicTIPair.basisProdIrr (i, j) with hw
  set l : ↑(Irr ↥(W₁.subgroupOf M)) → ↥M → ℂ := fun i => h.inflateLeft i with hl
  have hrowD : IsRowData M W₁ W₂ σ w l := by
    refine { isometry := hσ, prod := ?_, infl := ?_ }
    · intro i j x y z hz
      rw [hw, h.isCyclicTIPair.coe_basisProdIrr_apply]
      have h6 := h.isCyclicTIPair.prodChar_apply_mul (i : ↥(W₁.subgroupOf M) → ℂ)
        (j : ↥(W₂.subgroupOf M) → ℂ) x.2 y.2
      convert h6 using 2
      exact Subtype.ext hz
    · intro i k v z hz
      subst hz
      exact h.inflateLeft_apply_mul i k.2 v.2
  set sg : ↑(Irr ↥(W₂.subgroupOf M)) → ℂ := fun j => h.primeTISign σ j with hsg
  set mu : ↑(Irr ↥(W₁.subgroupOf M)) → ↑(Irr ↥(W₂.subgroupOf M)) → ↥M → ℂ :=
    fun i j => h.primeTIirr σ i j with hmu
  have hsetup : IsRowSetup M W₁ W₂ σ w l sg mu := by
    refine { toIsRowData := hrowD, sign := ?_, mu_zero_mem := ?_, mu_eq := ?_ }
    · intro j; exact h.primeTISign_eq_one_or_eq_neg_one j
    · intro j
      have h4 := h.primeTIirr_principal_left_mem_Irr hσ j
      rw [h.primeTIirr_principal_left] at h4
      exact h4
    · intro i j
      change h.primeTIirr σ i j = _
      rw [h.primeTIirr_eq_mul i j, h.primeTIirr_principal_left]
  have hrowsum : ∀ j, (∑ᶠ i : ↑(Irr ↥(W₁.subgroupOf M)), mu i j) = h.primeTIrow σ j := by
    intro j
    rw [finsum_eq_sum_of_fintype, h.primeTIrow_def]
  have hW : IsCyclicTIPair (W₁ ⊔ W₂) W₁ W₂ := CrossedRowData.isCyclicTIPair_sup hodd hc
  obtain ⟨ω, hω⟩ := hW.exists_isCyclicTIIsometry
  have heta := isEtaSetup_basisProdIrr hW hω
  set C : Subgroup G := U ⊓ centralizer ((Prep06.hallCoreIn M : Subgroup G) : Set G) with hCdef
  set S₁ := indFamKer M (derivedOf M) ((Prep06.hallCoreIn M ⊔ C : Subgroup G).subgroupOf M) with hS₁def
  set S₂ := indFamDetectKer M (derivedOf M) (C.subgroupOf M) ((Prep06.hallCoreIn M).subgroupOf M)
    with hS₂def
  obtain ⟨-, hCeq, -, hdisj12, -, hS₂star, -, -, hcoh₂, -, hS₁Irr, hS₁deg, n₁, hn₁card, -, hn₁2,
    -⟩ := CFSG.FeitThompson.Proofs.FPF_type_iii_iv_two_coherent_layers h₁ h₂ h₃ h₄ h₅ G hG M U W₁ W₂
      hM htype hc C rfl S₁ S₂ rfl rfl
  obtain ⟨ζ, hζ⟩ : S₁.Nonempty := by
    by_contra hne
    rw [Set.not_nonempty_iff_eq_empty] at hne
    rw [hne] at hn₁card
    simp at hn₁card
    omega
  have hcard1 : Nat.card ↥(W₁.subgroupOf M) = Nat.card ↥W₁ :=
    natCard_subgroupOf_eq_of_le hc.le_M_W₁
  have hS₁ind : S₁ ⊆ indFam (derivedOf M) (Irr ↥(derivedOf M) \ {1}) := by
    intro f hf
    have := indFamKer_subset_indFamNonprincipal M _ _ hf
    rwa [indFamNonprincipal_eq_indFam_sdiff] at this
  have hS₂ind : S₂ ⊆ indFam (derivedOf M) (Irr ↥(derivedOf M) \ {1}) :=
    indFamDetectKer_subset_indFam_sdiff
  have hζind := hS₁ind hζ
  have hζIrr : ζ ∈ Irr ↥M := hS₁Irr hζ
  have hζ1 : ζ 1 = (Nat.card ↥(W₁.subgroupOf M) : ℂ) := by rw [hcard1]; exact hS₁deg ζ hζ
  obtain ⟨d, n, hB, hrows, -⟩ := exists_isUniformBridgeData_of_isRowSetup h₁ h₂ h₃ h₄ h₅
    hG hM htype hc hsetup h hrowsum (fun _ => rfl) (fun _ _ => rfl) hζind hζIrr hζ1 hcard1
  obtain ⟨d', n', dsign, -, -, -, -, -, hdeg, hsign, hdn⟩ :=
    (CFSG.FeitThompson.Proofs.FPF_type_iii_v_local_character_constants h₅ G hG M U W₁ W₂ hM
      (by tauto) hc).2.2 σ w l sg mu hsetup
  obtain ⟨hrd, -, -, -, -, -⟩ :=
    CFSG.FeitThompson.Proofs.FPF_type_iii_iv_row_degree_and_kernel h₁ h₅ G hG M U W₁ W₂ hM htype hc
      σ w l sg mu hsetup d' n' dsign hdeg hsign hdn
  obtain ⟨-, -, -, hD, -⟩ := h₃ G hG M U W₁ W₂ hM (by tauto) hc
  have hA := CrossedRowData.image_primeTIbridgeSupport_subset_dadeA0 hc
  have hAb := PrimeDadeColumnGluing.image_bridgeSupport_subset hA
  have hA0 : ∀ x ∈ derivedOf M, x ≠ 1 → (x : G) ∈ dadeA0 M W₁ W₂ := fun x hx hx1 =>
    hA ⟨x, mem_primeTIbridgeSupport_of_mem_of_ne_one hx hx1, rfl⟩
  have hF : h.primeTIrow σ (principalIrr ↥(W₂.subgroupOf M)) - ζ
      ∈ dadeDomain M (dadeA0 M W₁ W₂) :=
    mem_dadeDomain.2 ⟨mem_classFun_of_mem_span_Irr (h.primeTIrow_sub_mem_span_Irr hσ hζind),
      fun x hx => h.primeTIrow_sub_apply_eq_zero hσ hζind hζ1 fun hmem => hx (hA0 x hmem.1 hmem.2)⟩
  set ψ : G → ℂ := ((dadeMap hD ⟨_, hF⟩ : classFun G) : G → ℂ) with hψdef
  have hψspan : ψ ∈ Submodule.span ℤ (Irr G) :=
    hD.dadeMap_mem_span_Irr hF (h.primeTIrow_sub_mem_span_Irr hσ hζind)
  let τ₂ := TypeVTwoFamilyJoining.subDadeHom (W₁ := W₁.subgroupOf M) (W₂ := W₂.subgroupOf M)
    hD hS₂ind hAb
  obtain ⟨ν₂, hν₂⟩ := isCoherent_iff.1 (isCoherent_of_hasCoherentMap (τ := τ₂)
      (TypeVTwoFamilyJoining.coe_subDadeHom_eq_dadeMapFun hD hS₂ind hAb) hcoh₂)
  obtain ⟨hproj, -⟩ := CFSG.FeitThompson.Proofs.FPF_type_iii_iv_principal_row_projection h₁ h₂ h₃ h₄ h₅
    G hG M U W₁ W₂ hM htype hc σ w l sg mu hsetup ω _ _ heta
  have hψη : ∀ (i : ↑(Irr ↥W₁)) (j : ↑(Irr ↥W₂)),
      cfInner ψ (hW.prodCharEta ω i j) = if i = principalIrr ↥W₁ then 1 else 0 := by
    intro i j
    have h0 := hproj ζ hζ i j
    have hτ : dadeTau M W₁ W₂
        ((∑ᶠ i' : ↑(Irr ↥(W₁.subgroupOf M)), mu i' (principalIrr ↥(W₂.subgroupOf M))) - ζ) = ψ := by
      rw [hrowsum, dadeTau_eq, hψdef, coe_dadeMap]
    rw [hτ, cfInner_sub_left, sub_eq_zero, finsum_eq_sum_of_fintype, cfInner_sum_left] at h0
    rw [h0]
    simp_rw [hW.cfInner_prodCharEta hω]
    by_cases hi : i = principalIrr ↥W₁
    · subst hi; simp
    · simp [Ne.symm hi, hi]
  have hψP : ∀ j : ↑(Irr ↥W₂), cfInner ψ (hW.prodCharEtaColSum ω j) = 1 := by
    intro j
    rw [hW.prodCharEtaColSum_eq_sum, cfInner_sum_right]
    simp_rw [hψη]
    simp
  have hcfg := isScalarCoreConfig_hallCoreLineFamily h₁ h₃ h₅ hG hM htype hc hEH hcard hsup
    hindep hUnorm hb hconj ha hidx
  have _hNZ : NeZero (Nat.card W₁) := ⟨Nat.card_pos.ne'⟩
  obtain ⟨θ, hθIrr, hθker, hθdet, hθ1, hθind⟩ := hcfg.exists_mem_Irr_axis
  have hUM : U ≤ M := hc.le_M_E
  have hCsub : ∀ x : ↥(derivedOf M), (x : ↥M) ∈ C.subgroupOf M →
      (x : ↥M) ∈ ⁅U.subgroupOf M, U.subgroupOf M⁆ := by
    intro x hx
    rw [Subgroup.mem_subgroupOf, hCeq] at hx
    have hmap : (⁅U.subgroupOf M, U.subgroupOf M⁆).map M.subtype = ⁅U, U⁆ := by
      rw [Subgroup.map_commutator, Subgroup.subgroupOf_map_subtype, inf_eq_left.2 hUM]
    rw [← hmap] at hx
    obtain ⟨y, hy, hyx⟩ := hx
    have : y = (x : ↥M) := Subtype.ext hyx
    rwa [← this]
  set Λ : ↥M → ℂ := indClassFun (derivedOf M) θ with hΛdef
  have hΛS : Λ ∈ S₂ := by
    rw [hS₂def, indFamDetectKer_eq, mem_indFam]
    refine ⟨θ, ⟨by rw [← Irr_eq_irrChar]; exact hθIrr, fun x hx => hθker x (hCsub x hx), ?_⟩, rfl⟩
    obtain ⟨x, hx, hne⟩ := hθdet
    exact ⟨x, by rw [Subgroup.mem_subgroupOf, Prep06.hallCoreIn_eq]; exact ⟨_, hx, rfl⟩, hne⟩
  have hθa : θ 1 = (a : ℂ) := by
    rw [hθ1, lineFixer_hallCoreLineFamily hEH, Subgroup.relIndex_subgroupOf hUM, hidx]
  have hΛ1 : Λ 1 = (Nat.card W₁ : ℂ) * a := by
    rw [hΛdef, hcfg.indClassFun_apply_one_eq, hθa]
  obtain ⟨j, hj⟩ := exists_ne_principalIrr h.right_ne_bot h.isCyclic_right
  set uu : ℕ := C.relIndex U with huu
  have hMj1 : h.primeTIrow σ j 1 = (Nat.card W₁ : ℂ) * uu := by
    rw [← hrowsum j]; exact (hrd j hj).2.2.2.2.2.1
  obtain ⟨j', ε, hε, hνMj⟩ := exists_sign_col_of_isUniformBridgeData
    (CrossedRowData.map_subtype_subgroupOf_sup hc.le_M_W₁ hc.le_M_W₂)
    (Subgroup.map_subgroupOf_eq_of_le hc.le_M_W₁) (Subgroup.map_subgroupOf_eq_of_le hc.le_M_W₂)
    hodd hB hA hD (CrossedRowData.setOf_conj_eq_of_isWitnessedPConfiguration hc)
    (CrossedRowData.inter_eq_empty_of_isWitnessedPConfiguration hc) hW hω hS₂ind hS₂star hν₂
    (fun f F hfF => TypeVTwoFamilyJoining.coe_subDadeHom hD hS₂ind hAb f F hfF.symm)
    hrows hΛS hθind hj
  set x : Submodule.span ℤ S₂ := ⟨h.primeTIrow σ j, Submodule.subset_span (hrows j hj)⟩ with hx
  set y : Submodule.span ℤ S₂ := ⟨Λ, Submodule.subset_span hΛS⟩ with hy
  set f : Submodule.span ℤ S₂ := (a : ℤ) • x - (uu : ℤ) • y with hfdef
  have hfval : (f : ↥M → ℂ) = (a : ℤ) • h.primeTIrow σ j - (uu : ℤ) • Λ := rfl
  have hf1 : (f : ↥M → ℂ) 1 = 0 := by
    rw [hfval, Pi.sub_apply, Pi.smul_apply, Pi.smul_apply, zsmul_eq_mul, zsmul_eq_mul, hMj1, hΛ1]
    push_cast; ring
  have hsub : indFam (derivedOf M) (Irr ↥(derivedOf M) \ {1})
      ⊆ indFam (derivedOf M) (Irr ↥(derivedOf M)) := indFam_mono _ Set.sdiff_subset
  have hfD : (f : ↥M → ℂ) ∈ dadeDomain M (dadeA0 M W₁ W₂) :=
    PrimeDadePivot.mem_dadeDomain_of_mem_span_indFam hA0 (hS₂ind.trans hsub) f.2 hf1
  set fz : charSpanZero S₂ := ⟨(f : ↥M → ℂ), mem_charSpanZero.2 ⟨f.2, hf1⟩⟩ with hfz
  have hνf : ((ν₂ f : virtualChars G) : G → ℂ)
      = ((dadeMap hD ⟨_, hfD⟩ : classFun G) : G → ℂ) := by
    have h1 := hν₂.eq_on_zero fz
    have h2 : Submodule.inclusion (charSpanZero_le S₂) fz = f := Subtype.ext rfl
    rw [h2] at h1
    rw [h1]
    exact TypeVTwoFamilyJoining.coe_subDadeHom hD hS₂ind hAb fz ⟨_, hfD⟩ rfl
  have hzero : cfInner ψ ((ν₂ f : virtualChars G) : G → ℂ) = 0 := by
    rw [hνf, hψdef, cfInner_dadeMap hD]
    change cfInner (h.primeTIrow σ (principalIrr ↥(W₂.subgroupOf M)) - ζ) (f : ↥M → ℂ) = 0
    rw [hfval, h.primeTIrow_principal hσ]
    have e1 : cfInner (indClassFun (derivedOf M) 1) (h.primeTIrow σ j) = 0 :=
      NormalInducedFamily.cfInner_indClassFun_one_left_of_mem_indFam_sdiff (hS₂ind (hrows j hj))
    have e2 : cfInner (indClassFun (derivedOf M) 1) Λ = 0 :=
      NormalInducedFamily.cfInner_indClassFun_one_left_of_mem_indFam_sdiff (hS₂ind hΛS)
    have e3 : cfInner ζ (h.primeTIrow σ j) = 0 :=
      NormalInducedFamily.cfInner_eq_zero_of_mem_indFam _
        (hsub (hS₁ind hζ)) (hsub (hS₂ind (hrows j hj)))
        (fun he => Set.disjoint_left.1 hdisj12 hζ (he ▸ hrows j hj))
    have e4 : cfInner ζ Λ = 0 := NormalInducedFamily.cfInner_eq_zero_of_mem_indFam _
      (hsub (hS₁ind hζ)) (hsub (hS₂ind hΛS)) (fun he => Set.disjoint_left.1 hdisj12 hζ (he ▸ hΛS))
    rw [cfInner_sub_left, cfInner_sub_right, cfInner_sub_right, cfInner_zsmul_right,
      cfInner_zsmul_right, cfInner_zsmul_right, cfInner_zsmul_right, e1, e2, e3, e4]
    ring
  obtain ⟨m, hm⟩ := exists_int_cfInner_of_mem_span_Irr hψspan (coe_mem_span_Irr (ν₂ y))
  have hsplit : ((ν₂ f : virtualChars G) : G → ℂ)
      = (a : ℤ) • ((ν₂ x : virtualChars G) : G → ℂ)
        - (uu : ℤ) • ((ν₂ y : virtualChars G) : G → ℂ) := by
    rw [hfdef, map_sub, map_zsmul, map_zsmul]; rfl
  rw [hsplit, cfInner_sub_right, cfInner_zsmul_right, cfInner_zsmul_right, hνMj,
    cfInner_smul_right, hψP, hm] at hzero
  have ha0 : 0 < a := by omega
  have i₀ : Fin (Nat.card W₁) := ⟨0, Nat.card_pos⟩
  have hdvd : a ∣ uu := by
    rw [← hidx i₀]
    exact dvd_relIndex_centralizer_of_le (hEH i₀)
  refine ⟨m, ?_⟩
  obtain ⟨c, hc'⟩ := hdvd
  rw [hc', Nat.mul_div_cancel_left _ ha0]
  have ha' : (a : ℤ) ≠ 0 := by exact_mod_cast ha0.ne'
  rw [hc'] at hzero
  rcases hε with rfl | rfl
  · left
    have h3 : ((a : ℤ) : ℂ) = ((a * c : ℕ) : ℤ) * (m : ℂ) := by
      simp only [map_one, mul_one] at hzero; linear_combination hzero
    have h2 : (a : ℤ) = ((a * c : ℕ) : ℤ) * m := by exact_mod_cast h3
    push_cast at h2
    apply mul_left_cancel₀ ha'; linear_combination -h2
  · right
    have h3 : -((a : ℤ) : ℂ) = ((a * c : ℕ) : ℤ) * (m : ℂ) := by
      simp only [map_neg, map_one, mul_neg, mul_one] at hzero; linear_combination hzero
    have h2 : -(a : ℤ) = ((a * c : ℕ) : ℤ) * m := by exact_mod_cast h3
    push_cast at h2
    apply mul_left_cancel₀ ha'; linear_combination -h2

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

open _root_.Subgroup CFSG.FeitThompson

universe u

theorem FPF_type_iii_iv_scalar_coordinate_index_collapse
    (h₁ : Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u})
    (h₂ : Statements.FPF_type_iii_iv_second_derived_fitting.{u})
    (h₃ : Statements.FPF_type_iii_v_extended_dade_support.{u})
    (h₄ : Statements.FPF_type_iii_v_induced_family_noncoherence.{u})
    (h₅ : Statements.FPF_type_iii_v_second_factor_prime.{u}) :
    Statements.FPF_type_iii_iv_scalar_coordinate_index_collapse.{u} := by
  intro G _ _ hG M U W₁ W₂ hM htype hc E a b hEH hcard hsup hindep hUnorm hb hconj hscalar ha
    hidx
  obtain ⟨k, hk⟩ := indexCollapse_residual h₁ h₂ h₃ h₄ h₅ G hG M U W₁ W₂ hM htype hc E a b hEH
    hcard hsup hindep hUnorm hb hconj hscalar ha hidx
  have i₀ : Fin (Nat.card W₁) := ⟨0, Nat.card_pos⟩
  have hdvd : a ∣ (U ⊓ centralizer
      ((CFSG.FeitThompson.Prep06.hallCoreIn M : Subgroup G) : Set G)).relIndex U := by
    rw [← hidx i₀]
    exact dvd_relIndex_centralizer_of_le (hEH i₀)
  exact eq_of_dvd_of_mul_int_eq_one_or_neg_one hdvd hk

end CFSG.FeitThompson.Proofs

end
