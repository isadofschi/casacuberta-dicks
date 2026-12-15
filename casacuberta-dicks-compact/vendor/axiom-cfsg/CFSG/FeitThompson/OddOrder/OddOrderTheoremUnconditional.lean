/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/OddOrder/OddOrderTheoremUnconditional.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.CoprimeActionFittingFaithful
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.MinimalNormalSolvableElemAbelian
public import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AbelianFittingOverlapRankTwo
public import CFSG.FeitThompson.Local.AbelianNormalHallFullExponentCycle
public import CFSG.FeitThompson.Local.AbelianPlaneOverlapNormalizerRank
public import CFSG.FeitThompson.Local.AdmissibleTauOnePrimeCentralizerInclusion
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaOrDerivedLineCentralizerUnique
public import CFSG.FeitThompson.Local.BetaPrimeCentralizingSylow
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CanonicalSignalizerFullSupportCoprime
public import CFSG.FeitThompson.Local.CanonicalSignalizerStructure
public import CFSG.FeitThompson.Local.CentralizerOfSigmaCoreElementDichotomy
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeActionNonnilpotentFixedSection
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FiveTypeLocalClassification
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.HallTauTwoSubgroupsAbelian
public import CFSG.FeitThompson.Local.KappaCandidateFamilyCommonFactors
public import CFSG.FeitThompson.Local.KappaCandidateNontrivialResidual
public import CFSG.FeitThompson.Local.KappaComplementStructure
public import CFSG.FeitThompson.Local.KappaFreeAuxiliaryCrossPointCoprime
public import CFSG.FeitThompson.Local.KappaFreeNonfittingPlaneAction
public import CFSG.FeitThompson.Local.KappaFreeNonfittingPrimeAlternative
public import CFSG.FeitThompson.Local.KappaNontrivialComplementStructure
public import CFSG.FeitThompson.Local.KappaNormalizerCentralizerStructure
public import CFSG.FeitThompson.Local.KappaPairReciprocalHallData
public import CFSG.FeitThompson.Local.KappaPositiveCoreDerivedSupportDisjoint
public import CFSG.FeitThompson.Local.KappaPositiveSupportCyclicFrobenius
public import CFSG.FeitThompson.Local.KappaResidualContainingComplementFitting
public import CFSG.FeitThompson.Local.KappaResidualPartnerIntersectionComplement
public import CFSG.FeitThompson.Local.KappaResidualPrimeOvergroupIntersection
public import CFSG.FeitThompson.Local.KappaResidualPrimeOvergroupPosition
public import CFSG.FeitThompson.Local.KappaResidualRankTwoExclusion
public import CFSG.FeitThompson.Local.KappaSemiprimeComplementExistence
public import CFSG.FeitThompson.Local.KappaTrivialResidualPrimeFixedCore
public import CFSG.FeitThompson.Local.LocalInertiaExponentComplement
public import CFSG.FeitThompson.Local.LocalKappaPair
public import CFSG.FeitThompson.Local.LocalNilpotentHallCore
public import CFSG.FeitThompson.Local.LocalPCoreCentralizer
public import CFSG.FeitThompson.Local.LocalPNontrivialUCase
public import CFSG.FeitThompson.Local.LocalPTrivialUAlternative
public import CFSG.FeitThompson.Local.LocalTypeIAlternative
public import CFSG.FeitThompson.Local.LowRankSylowCentralProduct
public import CFSG.FeitThompson.Local.MaximalSubgroupTypeDichotomy
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MinimalSimpleProperSubgroupPLengthOne
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.NilpotentSigmaCoreFittingStructure
public import CFSG.FeitThompson.Local.NonTypeISigmaCoreIdentities
public import CFSG.FeitThompson.Local.NonTypeISupportingMaximumExclusion
public import CFSG.FeitThompson.Local.NonabelianAmbientPrimeKernelComplement
public import CFSG.FeitThompson.Local.NonabelianAmbientUniqueNonregularLine
public import CFSG.FeitThompson.Local.NonabelianFittingOverlapCentralLines
public import CFSG.FeitThompson.Local.NonabelianFittingOverlapMaximalPlane
public import CFSG.FeitThompson.Local.NonabelianFittingOverlapPrimary
public import CFSG.FeitThompson.Local.NonabelianPrimeSubgroupUniqueMaximum
public import CFSG.FeitThompson.Local.NonnilpotentSigmaCoreHallStructure
public import CFSG.FeitThompson.Local.NontrivialKappaSupportResidualWitness
public import CFSG.FeitThompson.Local.NonuniquePlaneLineCentralizerBounds
public import CFSG.FeitThompson.Local.OrderedPairFullSupportingComplement
public import CFSG.FeitThompson.Local.OutsideSigmaPlaneComplementNormalizer
public import CFSG.FeitThompson.Local.OutsideSigmaPlaneCoreDisjoint
public import CFSG.FeitThompson.Local.OutsideSigmaPlaneSylow
public import CFSG.FeitThompson.Local.OverlapKappaFixedLineOrderPosition
public import CFSG.FeitThompson.Local.PConfigurationKappaFactors
public import CFSG.FeitThompson.Local.PCoreLinearAlternativePConfiguration
public import CFSG.FeitThompson.Local.PLengthOneNormalComplementElementSubgroup
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PLengthOneSubgroupInheritance
public import CFSG.FeitThompson.Local.PairedLocalGeometryKappaPair
public import CFSG.FeitThompson.Local.PairedSupportingInnerFullNormOrder
public import CFSG.FeitThompson.Local.PairedSupportingMaximaNonconjugate
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PlaneMaximalOvergroups
public import CFSG.FeitThompson.Local.PlaneNormalizerOverlapAmbientSylows
public import CFSG.FeitThompson.Local.PlaneNormalizerOverlapPrimeMaximum
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.ReflectedPlaneNonsigmaNormalizerOvergroup
public import CFSG.FeitThompson.Local.ResidualPartnerNilpotentNonabelianSylow
public import CFSG.FeitThompson.Local.ResidualRankTwoPlanePartnerFitting
public import CFSG.FeitThompson.Local.SigmaComplementThirdFactorNotFree
public import CFSG.FeitThompson.Local.SigmaCoreNormalHallDerived
public import CFSG.FeitThompson.Local.SigmaCorePlaneStructureOutsidePrime
public import CFSG.FeitThompson.Local.SigmaPrimeNormalizerNarrowRankBound
public import CFSG.FeitThompson.Local.SigmaPrimeSeparation
public import CFSG.FeitThompson.Local.SignalizerAuxiliaryPrimeSupport
public import CFSG.FeitThompson.Local.SignalizerSupportingTypeExterior
public import CFSG.FeitThompson.Local.SignalizerUniqueSupportingMaximum
public import CFSG.FeitThompson.Local.SylowNormalizerDerivedSubgroup
public import CFSG.FeitThompson.Local.Tau12FixedPlaneLineCoreFree
public import CFSG.FeitThompson.Local.TauOneFixedLineCentralizerUnique
public import CFSG.FeitThompson.Local.TauOneThreeNoncentralThirdFactorFree
public import CFSG.FeitThompson.Local.TauOneThreePrimeNormalizerTransfer
public import CFSG.FeitThompson.Local.TauTwoFullCentralHall
public import CFSG.FeitThompson.Local.TypeIComplementStructure
public import CFSG.FeitThompson.Local.TypeICoreKappaIdentity
public import CFSG.FeitThompson.Local.TypeIIHallCoreElementaryAbelian
public import CFSG.FeitThompson.Local.TypeIIIVSecondFactorPrime
public import CFSG.FeitThompson.Local.TypeIISupportingMaximalConfiguration
public import CFSG.FeitThompson.Local.TypePElementaryCoreStructure
public import CFSG.FeitThompson.Local.TypePInnerActionFaithful
public import CFSG.FeitThompson.Local.TypePMaximalPrimeFactors
public import CFSG.FeitThompson.OddOrder.AbelianIrreducibleEnvelopingField
public import CFSG.FeitThompson.OddOrder.ChiefFactorFaithfulLinearImage
public import CFSG.FeitThompson.OddOrder.ChiefFactorFixedLineDimension
public import CFSG.FeitThompson.OddOrder.ChiefFactorIrreducibleComplementModule
public import CFSG.FeitThompson.OddOrder.IrreducibleFieldImageNormOne
public import CFSG.FeitThompson.OddOrder.OddOrderSolvableTheorem
public import CFSG.FeitThompson.OddOrder.PConfigChiefFactorLinearModel
public import CFSG.FeitThompson.OddOrder.PrimeDimAbelianImageTwoModels
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ActualPairedSupportSaturation
public import CFSG.FeitThompson.Representations.ActualTypeICrossedControl
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.CoprimeInvariantCharacterInduction
public import CFSG.FeitThompson.Representations.DerivedKernelLayerUniformlyIrreducible
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.FixedFreeKernelMovingCharacterPair
public import CFSG.FeitThompson.Representations.FrobeniusAbelianKernelInducedCharacters
public import CFSG.FeitThompson.Representations.FrobeniusKernelInductionIrreducible
public import CFSG.FeitThompson.Representations.InvariantDetectingCharsQuotientDegree
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.NormalKernelLayerWeightedDegreeSum
public import CFSG.FeitThompson.Representations.OddDiagonalGroupFixedMovingDualOrbits
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.OrderedPairExclusion
public import CFSG.FeitThompson.Representations.OrderedReciprocalMaximaTypeTwo
public import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherent
public import CFSG.FeitThompson.Representations.PTypeChiefCoreFamilyCoherentSupport
public import CFSG.FeitThompson.Representations.PairedSupportingKernelCollapse
public import CFSG.FeitThompson.Representations.PrimeCentralTorsionCharacteristic
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.QuotientFrobeniusNoncoherentChiefReduction
public import CFSG.FeitThompson.Representations.ReducibleChiefModelEqualDegreePair
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegree
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeCount
public import CFSG.FeitThompson.Representations.ScalarAxisWeightsMinimumDegreeSupport
public import CFSG.FeitThompson.Representations.ScalarCoordinateDegreeDivisibility
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherent
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentAxis
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentLines
public import CFSG.FeitThompson.Representations.ScalarCoreDetectingFamilyCoherentScalar
public import CFSG.FeitThompson.Representations.TwoCoordinateWeightKernelIntersections
public import CFSG.FeitThompson.Representations.TwoDegreesRemainingIrreducibleCount
public import CFSG.FeitThompson.Representations.TypeIDadePacketsAvoidPPackets
public import CFSG.FeitThompson.Representations.TypeIFrobeniusCoherentFamily
public import CFSG.FeitThompson.Representations.TypeIIDerivedFrobeniusOrEqualDegreePair
public import CFSG.FeitThompson.Representations.TypeIIExtendedSupportTI
public import CFSG.FeitThompson.Representations.TypeIIIToVInducedFamilyNoncoherence
public import CFSG.FeitThompson.Representations.TypeIIIVExtendedDadeSupport
public import CFSG.FeitThompson.Representations.TypeIINonfrobeniusCrossedColumnData
public import CFSG.FeitThompson.Representations.TypeIMaximalDadeData
public import CFSG.FeitThompson.Representations.TypeIMaximalSubgroupFrobenius
public import CFSG.FeitThompson.Representations.TypeIPBridgeOrthogonality
public import CFSG.FeitThompson.Representations.TypeIPBridgeParity
public import CFSG.FeitThompson.Representations.TypePActionKernelRatio
public import CFSG.FeitThompson.Representations.TypePActualBridgeRemainder
public import CFSG.FeitThompson.Representations.TypePComplementaryFittingNorm
public import CFSG.FeitThompson.Representations.TypePOrientedCoreFamily
public import CFSG.FeitThompson.Representations.TypePThreeFittingNormBounds
public import CFSG.FeitThompson.Representations.TypeThreeFourCoreElementaryChiefKernelTrivial
public import CFSG.FeitThompson.Representations.TypeThreeFourSecondDerivedFitting
public import CFSG.FeitThompson.Representations.TypeThreeFullSupportTiInduction
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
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
public import Mathlib.Algebra.Order.Chebyshev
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
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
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
public import Mathlib.Data.Fintype.Lattice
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
public import Mathlib.FieldTheory.Finite.Extension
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
public import Mathlib.Tactic.ComputeDegree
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

namespace CFSG.FeitThompson.Results

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

universe u

theorem FBG_sigma_core_normal_hall : Statements.FBG_sigma_core_normal_hall.{u} :=
  Proofs.FBG_sigma_core_normal_hall

theorem FTS_proper_subgroup_p_length_one : Statements.FTS_proper_subgroup_p_length_one.{u} :=
  Proofs.FTS_proper_subgroup_p_length_one

theorem FPL_global_sylow_normalizer_derived :
    Statements.FPL_global_sylow_normalizer_derived.{u} :=
  Proofs.FPL_global_sylow_normalizer_derived FTS_proper_subgroup_p_length_one

theorem FPL_low_rank_sylow_central_product :
    Statements.FPL_low_rank_sylow_central_product.{u} :=
  Proofs.FPL_low_rank_sylow_central_product FTS_proper_subgroup_p_length_one

theorem FTS_beta_prime_centralizing_sylow : Statements.FTS_beta_prime_centralizing_sylow.{u} :=
  Proofs.FTS_beta_prime_centralizing_sylow FBG_sigma_core_normal_hall
    FTS_proper_subgroup_p_length_one

theorem FTS_nonunique_line_centralizer_bounds :
    Statements.FTS_nonunique_line_centralizer_bounds.{u} :=
  Proofs.FTS_nonunique_line_centralizer_bounds FBG_sigma_core_normal_hall
    FPL_global_sylow_normalizer_derived FPL_low_rank_sylow_central_product
    FTS_proper_subgroup_p_length_one

theorem FNI_outside_sigma_plane_sylow : Statements.FNI_outside_sigma_plane_sylow.{u} :=
  Proofs.FNI_outside_sigma_plane_sylow FBG_sigma_core_normal_hall
    FPL_global_sylow_normalizer_derived FPL_low_rank_sylow_central_product
    FTS_nonunique_line_centralizer_bounds FTS_proper_subgroup_p_length_one

theorem FTS_outside_sigma_plane_structure : Statements.FTS_outside_sigma_plane_structure.{u} :=
  Proofs.FTS_outside_sigma_plane_structure FBG_sigma_core_normal_hall
    FPL_global_sylow_normalizer_derived FPL_low_rank_sylow_central_product
    FTS_nonunique_line_centralizer_bounds FTS_proper_subgroup_p_length_one

theorem FTS_plane_maximal_overgroups : Statements.FTS_plane_maximal_overgroups.{u} :=
  Proofs.FTS_plane_maximal_overgroups FBG_sigma_core_normal_hall
    FPL_global_sylow_normalizer_derived FTS_nonunique_line_centralizer_bounds
    FTS_proper_subgroup_p_length_one

theorem FNI_outside_sigma_plane_complement_normalizer :
    Statements.FNI_outside_sigma_plane_complement_normalizer.{u} :=
  Proofs.FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_sylow
    FTS_outside_sigma_plane_structure FTS_plane_maximal_overgroups

theorem FNI_outside_sigma_plane_core_disjoint :
    Statements.FNI_outside_sigma_plane_core_disjoint.{u} :=
  Proofs.FNI_outside_sigma_plane_core_disjoint FBG_sigma_core_normal_hall
    FTS_outside_sigma_plane_structure FTS_plane_maximal_overgroups
    FTS_proper_subgroup_p_length_one

theorem FBG_tau_two_full_central_hall : Statements.FBG_tau_two_full_central_hall.{u} :=
  Proofs.FBG_tau_two_full_central_hall FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_sylow
    FPL_global_sylow_normalizer_derived FTS_proper_subgroup_p_length_one

theorem FBG_tau_two_hall_abelian : Statements.FBG_tau_two_hall_abelian.{u} :=
  Proofs.FBG_tau_two_hall_abelian FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_sylow
    FPL_global_sylow_normalizer_derived FPL_low_rank_sylow_central_product
    FTS_nonunique_line_centralizer_bounds FTS_proper_subgroup_p_length_one

theorem FBG_sigma_prime_normalizer_narrow_rank_bound :
    Statements.FBG_sigma_prime_normalizer_narrow_rank_bound.{u} :=
  Proofs.FBG_sigma_prime_normalizer_narrow_rank_bound FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FTS_beta_prime_centralizing_sylow
    FTS_outside_sigma_plane_structure FTS_plane_maximal_overgroups
    FTS_proper_subgroup_p_length_one

theorem FTS_beta_or_derived_line_centralizer_unique :
    Statements.FTS_beta_or_derived_line_centralizer_unique.{u} :=
  Proofs.FTS_beta_or_derived_line_centralizer_unique FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_sylow FPL_global_sylow_normalizer_derived
    FTS_nonunique_line_centralizer_bounds FTS_plane_maximal_overgroups
    FTS_proper_subgroup_p_length_one

theorem FNI_nonabelian_prime_subgroup_unique_maximum :
    Statements.FNI_nonabelian_prime_subgroup_unique_maximum.{u} :=
  Proofs.FNI_nonabelian_prime_subgroup_unique_maximum FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_sylow FPL_global_sylow_normalizer_derived
    FTS_nonunique_line_centralizer_bounds FTS_plane_maximal_overgroups
    FTS_proper_subgroup_p_length_one

theorem FTS_tau_one_three_prime_normalizer_transfer :
    Statements.FTS_tau_one_three_prime_normalizer_transfer.{u} :=
  Proofs.FTS_tau_one_three_prime_normalizer_transfer FBG_sigma_core_normal_hall
    FBG_sigma_prime_normalizer_narrow_rank_bound FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_core_disjoint FNI_outside_sigma_plane_sylow
    FTS_beta_prime_centralizing_sylow FTS_outside_sigma_plane_structure
    FTS_plane_maximal_overgroups FTS_proper_subgroup_p_length_one

theorem FTS_admissible_tau_one_prime_centralizer_inclusion :
    Statements.FTS_admissible_tau_one_prime_centralizer_inclusion.{u} :=
  Proofs.FTS_admissible_tau_one_prime_centralizer_inclusion FBG_sigma_core_normal_hall
    FNI_nonabelian_prime_subgroup_unique_maximum FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_core_disjoint FTS_beta_prime_centralizing_sylow
    FTS_plane_maximal_overgroups FTS_proper_subgroup_p_length_one
    FTS_tau_one_three_prime_normalizer_transfer

theorem FTS_tau_one_fixed_line_centralizer_unique :
    Statements.FTS_tau_one_fixed_line_centralizer_unique.{u} :=
  Proofs.FTS_tau_one_fixed_line_centralizer_unique FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_sylow FTS_admissible_tau_one_prime_centralizer_inclusion
    FTS_beta_or_derived_line_centralizer_unique FTS_outside_sigma_plane_structure
    FTS_plane_maximal_overgroups FTS_proper_subgroup_p_length_one
    FTS_tau_one_three_prime_normalizer_transfer

theorem FTS_sigma_prime_separation : Statements.FTS_sigma_prime_separation.{u} :=
  Proofs.FTS_sigma_prime_separation FBG_sigma_core_normal_hall
    FBG_sigma_prime_normalizer_narrow_rank_bound FNI_outside_sigma_plane_sylow
    FTS_admissible_tau_one_prime_centralizer_inclusion FTS_beta_prime_centralizing_sylow
    FTS_outside_sigma_plane_structure FTS_plane_maximal_overgroups
    FTS_proper_subgroup_p_length_one FTS_tau_one_fixed_line_centralizer_unique

theorem FNI_nonabelian_ambient_unique_nonregular_line :
    Statements.FNI_nonabelian_ambient_unique_nonregular_line.{u} :=
  Proofs.FNI_nonabelian_ambient_unique_nonregular_line FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FPL_low_rank_sylow_central_product
    FTS_outside_sigma_plane_structure

theorem FNI_nonabelian_ambient_prime_kernel_complement :
    Statements.FNI_nonabelian_ambient_prime_kernel_complement.{u} :=
  Proofs.FNI_nonabelian_ambient_prime_kernel_complement FBG_sigma_core_normal_hall
    FNI_nonabelian_ambient_unique_nonregular_line FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_core_disjoint FNI_outside_sigma_plane_sylow
    FPL_global_sylow_normalizer_derived FPL_low_rank_sylow_central_product
    FTS_outside_sigma_plane_structure FTS_proper_subgroup_p_length_one

theorem FNI_tau12_fixed_plane_line_core_free :
    Statements.FNI_tau12_fixed_plane_line_core_free.{u} :=
  Proofs.FNI_tau12_fixed_plane_line_core_free FBG_sigma_core_normal_hall FBG_tau_two_hall_abelian
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FTS_admissible_tau_one_prime_centralizer_inclusion
    FTS_outside_sigma_plane_structure FTS_tau_one_fixed_line_centralizer_unique

theorem FNI_tau13_noncentral_third_factor_free :
    Statements.FNI_tau13_noncentral_third_factor_free.{u} :=
  Proofs.FNI_tau13_noncentral_third_factor_free FBG_sigma_core_normal_hall
    FBG_sigma_prime_normalizer_narrow_rank_bound FNI_outside_sigma_plane_sylow
    FTS_admissible_tau_one_prime_centralizer_inclusion FTS_beta_prime_centralizing_sylow
    FTS_proper_subgroup_p_length_one FTS_tau_one_fixed_line_centralizer_unique
    FTS_tau_one_three_prime_normalizer_transfer

theorem FNI_tau13_nonfree_third_factor_structure :
    Statements.FNI_tau13_nonfree_third_factor_structure.{u} :=
  Proofs.FNI_tau13_nonfree_third_factor_structure FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FNI_tau13_noncentral_third_factor_free
    FTS_admissible_tau_one_prime_centralizer_inclusion FTS_tau_one_three_prime_normalizer_transfer

theorem FNI_tau13_nonsigma_normalizer_reflected_plane :
    Statements.FNI_tau13_nonsigma_normalizer_reflected_plane.{u} :=
  Proofs.FNI_tau13_nonsigma_normalizer_reflected_plane FBG_sigma_core_normal_hall
    FBG_tau_two_hall_abelian FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_sylow FNI_tau12_fixed_plane_line_core_free
    FNI_tau13_nonfree_third_factor_structure FTS_sigma_prime_separation
    FTS_tau_one_fixed_line_centralizer_unique FTS_tau_one_three_prime_normalizer_transfer

theorem FNI_kappa_semiprime_complement_existence :
    Statements.FNI_kappa_semiprime_complement_existence.{u} :=
  Proofs.FNI_kappa_semiprime_complement_existence FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FNI_tau12_fixed_plane_line_core_free
    FNI_tau13_nonfree_third_factor_structure FTS_admissible_tau_one_prime_centralizer_inclusion
    FTS_tau_one_three_prime_normalizer_transfer

theorem FNI_kappa_normalizer_centralizer_structure :
    Statements.FNI_kappa_normalizer_centralizer_structure.{u} :=
  Proofs.FNI_kappa_normalizer_centralizer_structure FBG_sigma_core_normal_hall
    FBG_tau_two_full_central_hall FNI_kappa_semiprime_complement_existence
    FNI_nonabelian_ambient_unique_nonregular_line FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_sylow FNI_tau13_nonsigma_normalizer_reflected_plane
    FPL_global_sylow_normalizer_derived FTS_proper_subgroup_p_length_one

theorem FNI_kappa_candidate_family_common_factors :
    Statements.FNI_kappa_candidate_family_common_factors.{u} :=
  Proofs.FNI_kappa_candidate_family_common_factors FBG_sigma_core_normal_hall
    FBG_tau_two_hall_abelian FNI_kappa_normalizer_centralizer_structure
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_core_disjoint
    FTS_sigma_prime_separation FTS_tau_one_fixed_line_centralizer_unique

theorem FNI_plane_normalizer_overlap_prime_maximum :
    Statements.FNI_plane_normalizer_overlap_prime_maximum.{u} :=
  Proofs.FNI_plane_normalizer_overlap_prime_maximum FBG_sigma_core_normal_hall
    FBG_tau_two_hall_abelian FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_core_disjoint FNI_outside_sigma_plane_sylow
    FPL_global_sylow_normalizer_derived FTS_nonunique_line_centralizer_bounds
    FTS_outside_sigma_plane_structure FTS_proper_subgroup_p_length_one

theorem FNI_plane_normalizer_overlap_ambient_sylows :
    Statements.FNI_plane_normalizer_overlap_ambient_sylows.{u} :=
  Proofs.FNI_plane_normalizer_overlap_ambient_sylows FBG_sigma_core_normal_hall
    FBG_tau_two_hall_abelian FNI_nonabelian_ambient_prime_kernel_complement
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FNI_plane_normalizer_overlap_prime_maximum
    FPL_low_rank_sylow_central_product FTS_outside_sigma_plane_structure

theorem FNI_abelian_plane_overlap_normalizer_rank :
    Statements.FNI_abelian_plane_overlap_normalizer_rank.{u} :=
  Proofs.FNI_abelian_plane_overlap_normalizer_rank FBG_sigma_core_normal_hall
    FBG_tau_two_full_central_hall FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_sylow FNI_plane_normalizer_overlap_ambient_sylows
    FNI_plane_normalizer_overlap_prime_maximum FPL_global_sylow_normalizer_derived

theorem FNI_abelian_normal_hall_full_exponent_cycle :
    Statements.FNI_abelian_normal_hall_full_exponent_cycle.{u} :=
  Proofs.FNI_abelian_normal_hall_full_exponent_cycle FBG_sigma_core_normal_hall
    FBG_tau_two_full_central_hall FBG_tau_two_hall_abelian
    FNI_abelian_plane_overlap_normalizer_rank FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_core_disjoint FNI_outside_sigma_plane_sylow
    FPL_global_sylow_normalizer_derived FTS_proper_subgroup_p_length_one

theorem FTS_signalizer_auxiliary_prime_support :
    Statements.FTS_signalizer_auxiliary_prime_support.{u} :=
  Proofs.FTS_signalizer_auxiliary_prime_support FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FTS_beta_prime_centralizing_sylow
    FTS_outside_sigma_plane_structure FTS_plane_maximal_overgroups FTS_sigma_prime_separation

theorem FTS_signalizer_unique_supporting_maximum :
    Statements.FTS_signalizer_unique_supporting_maximum.{u} :=
  Proofs.FTS_signalizer_unique_supporting_maximum FBG_sigma_core_normal_hall
    FBG_tau_two_hall_abelian FNI_outside_sigma_plane_core_disjoint FNI_outside_sigma_plane_sylow
    FNI_tau12_fixed_plane_line_core_free FNI_tau13_nonfree_third_factor_structure
    FTS_outside_sigma_plane_structure FTS_plane_maximal_overgroups
    FTS_signalizer_auxiliary_prime_support

theorem FTS_canonical_signalizer_structure :
    Statements.FTS_canonical_signalizer_structure.{u} :=
  Proofs.FTS_canonical_signalizer_structure FTS_outside_sigma_plane_structure
    FTS_plane_maximal_overgroups FTS_sigma_prime_separation

theorem FNI_kappa_candidate_has_nontrivial_residual :
    Statements.FNI_kappa_candidate_has_nontrivial_residual.{u} :=
  Proofs.FNI_kappa_candidate_has_nontrivial_residual FBG_sigma_core_normal_hall
    FNI_kappa_candidate_family_common_factors FNI_kappa_normalizer_centralizer_structure
    FNI_kappa_semiprime_complement_existence FTS_canonical_signalizer_structure
    FTS_sigma_prime_separation FTS_signalizer_unique_supporting_maximum
    FTS_tau_one_fixed_line_centralizer_unique

theorem FNI_kappa_local_pair : Statements.FNI_kappa_local_pair.{u} :=
  Proofs.FNI_kappa_local_pair FBG_sigma_core_normal_hall FNI_kappa_candidate_family_common_factors
    FNI_kappa_candidate_has_nontrivial_residual FNI_kappa_normalizer_centralizer_structure
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_outside_sigma_plane_structure FTS_proper_subgroup_p_length_one
    FTS_tau_one_fixed_line_centralizer_unique

theorem FNI_kappa_trivial_residual_prime_fixed_core :
    Statements.FNI_kappa_trivial_residual_prime_fixed_core.{u} :=
  Proofs.FNI_kappa_trivial_residual_prime_fixed_core FBG_sigma_core_normal_hall
    FNI_kappa_candidate_family_common_factors FNI_kappa_candidate_has_nontrivial_residual
    FNI_kappa_local_pair FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_outside_sigma_plane_structure FTS_proper_subgroup_p_length_one

theorem FNI_kappa_pair_hall_intersection : Statements.FNI_kappa_pair_hall_intersection.{u} :=
  Proofs.FNI_kappa_pair_hall_intersection FBG_sigma_core_normal_hall FNI_kappa_local_pair
    FNI_kappa_normalizer_centralizer_structure FNI_kappa_semiprime_complement_existence
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FTS_plane_maximal_overgroups FTS_sigma_prime_separation
    FTS_tau_one_fixed_line_centralizer_unique

theorem FBG_nilpotent_sigma_core_fitting_structure :
    Statements.FBG_nilpotent_sigma_core_fitting_structure.{u} :=
  Proofs.FBG_nilpotent_sigma_core_fitting_structure FBG_sigma_core_normal_hall
    FBG_tau_two_hall_abelian FNI_kappa_normalizer_centralizer_structure
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_outside_sigma_plane_structure FTS_tau_one_fixed_line_centralizer_unique

theorem FBG_nonnilpotent_sigma_core_hall_structure :
    Statements.FBG_nonnilpotent_sigma_core_hall_structure.{u} :=
  Proofs.FBG_nonnilpotent_sigma_core_hall_structure FBG_sigma_core_normal_hall
    FNI_kappa_semiprime_complement_existence FNI_kappa_trivial_residual_prime_fixed_core
    FNI_outside_sigma_plane_sylow FTS_outside_sigma_plane_structure

theorem FTS_kappa_free_nonfitting_plane_action :
    Statements.FTS_kappa_free_nonfitting_plane_action.{u} :=
  Proofs.FTS_kappa_free_nonfitting_plane_action FBG_sigma_core_normal_hall
    FBG_tau_two_full_central_hall FNI_nonabelian_ambient_unique_nonregular_line
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FPL_global_sylow_normalizer_derived
    FPL_low_rank_sylow_central_product FTS_proper_subgroup_p_length_one

theorem FTS_kappa_free_nonfitting_prime_alternative :
    Statements.FTS_kappa_free_nonfitting_prime_alternative.{u} :=
  Proofs.FTS_kappa_free_nonfitting_prime_alternative FBG_sigma_core_normal_hall
    FBG_tau_two_hall_abelian FNI_kappa_semiprime_complement_existence
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FTS_kappa_free_nonfitting_plane_action
    FTS_outside_sigma_plane_structure FTS_proper_subgroup_p_length_one

theorem FTS_kappa_residual_prime_overgroup_position :
    Statements.FTS_kappa_residual_prime_overgroup_position.{u} :=
  Proofs.FTS_kappa_residual_prime_overgroup_position FBG_sigma_core_normal_hall
    FNI_kappa_local_pair FNI_kappa_pair_hall_intersection FNI_kappa_semiprime_complement_existence
    FNI_outside_sigma_plane_sylow FTS_outside_sigma_plane_structure
    FTS_proper_subgroup_p_length_one FTS_sigma_prime_separation
    FTS_tau_one_fixed_line_centralizer_unique

theorem FTS_kappa_residual_containing_complement_fitting :
    Statements.FTS_kappa_residual_containing_complement_fitting.{u} :=
  Proofs.FTS_kappa_residual_containing_complement_fitting FBG_sigma_core_normal_hall
    FNI_kappa_local_pair FNI_kappa_semiprime_complement_existence
    FTS_kappa_free_nonfitting_prime_alternative FTS_kappa_residual_prime_overgroup_position
    FTS_tau_one_fixed_line_centralizer_unique

theorem FTS_kappa_residual_partner_intersection_complement :
    Statements.FTS_kappa_residual_partner_intersection_complement.{u} :=
  Proofs.FTS_kappa_residual_partner_intersection_complement FBG_sigma_core_normal_hall
    FNI_kappa_local_pair FNI_kappa_semiprime_complement_existence
    FTS_kappa_free_nonfitting_prime_alternative FTS_kappa_residual_prime_overgroup_position
    FTS_outside_sigma_plane_structure FTS_sigma_prime_separation
    FTS_tau_one_fixed_line_centralizer_unique

theorem FTS_kappa_residual_prime_overgroup_intersection :
    Statements.FTS_kappa_residual_prime_overgroup_intersection.{u} :=
  Proofs.FTS_kappa_residual_prime_overgroup_intersection FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_sylow FTS_kappa_residual_containing_complement_fitting
    FTS_kappa_residual_prime_overgroup_position FTS_outside_sigma_plane_structure
    FTS_sigma_prime_separation

theorem FBG_kappa_complement_structure : Statements.FBG_kappa_complement_structure.{u} :=
  Proofs.FBG_kappa_complement_structure FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FTS_kappa_residual_prime_overgroup_intersection

theorem FTS_residual_rank_two_plane_partner_fitting :
    Statements.FTS_residual_rank_two_plane_partner_fitting.{u} :=
  Proofs.FTS_residual_rank_two_plane_partner_fitting FBG_nonnilpotent_sigma_core_hall_structure
    FBG_sigma_core_normal_hall FNI_kappa_local_pair FNI_kappa_semiprime_complement_existence
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_sylow
    FTS_kappa_residual_partner_intersection_complement FTS_kappa_residual_prime_overgroup_position
    FTS_tau_one_fixed_line_centralizer_unique

theorem FTS_residual_partner_nilpotent_nonabelian_sylow :
    Statements.FTS_residual_partner_nilpotent_nonabelian_sylow.{u} :=
  Proofs.FTS_residual_partner_nilpotent_nonabelian_sylow FBG_nonnilpotent_sigma_core_hall_structure
    FBG_sigma_core_normal_hall FNI_kappa_local_pair FNI_kappa_semiprime_complement_existence
    FNI_outside_sigma_plane_sylow FTS_kappa_residual_prime_overgroup_position
    FTS_outside_sigma_plane_structure FTS_proper_subgroup_p_length_one
    FTS_residual_rank_two_plane_partner_fitting

theorem FTS_kappa_residual_rank_two_exclusion :
    Statements.FTS_kappa_residual_rank_two_exclusion.{u} :=
  Proofs.FTS_kappa_residual_rank_two_exclusion FNI_kappa_local_pair
    FNI_nonabelian_ambient_unique_nonregular_line FNI_outside_sigma_plane_sylow
    FTS_kappa_residual_containing_complement_fitting
    FTS_kappa_residual_partner_intersection_complement FTS_kappa_residual_prime_overgroup_position
    FTS_plane_maximal_overgroups FTS_residual_partner_nilpotent_nonabelian_sylow
    FTS_residual_rank_two_plane_partner_fitting

theorem FTS_nontrivial_kappa_support_residual_witness :
    Statements.FTS_nontrivial_kappa_support_residual_witness.{u} :=
  Proofs.FTS_nontrivial_kappa_support_residual_witness FBG_sigma_core_normal_hall
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_outside_sigma_plane_structure FTS_plane_maximal_overgroups
    FTS_proper_subgroup_p_length_one FTS_signalizer_unique_supporting_maximum

theorem FTS_kappa_positive_support_forces_cyclic_frobenius :
    Statements.FTS_kappa_positive_support_forces_cyclic_frobenius.{u} :=
  Proofs.FTS_kappa_positive_support_forces_cyclic_frobenius
    FBG_nilpotent_sigma_core_fitting_structure FBG_nonnilpotent_sigma_core_hall_structure
    FBG_sigma_core_normal_hall FNI_kappa_local_pair FTS_kappa_residual_prime_overgroup_intersection
    FTS_kappa_residual_prime_overgroup_position FTS_kappa_residual_rank_two_exclusion
    FTS_nontrivial_kappa_support_residual_witness FTS_proper_subgroup_p_length_one

theorem FBG_local_inertia_and_exponent_complement :
    Statements.FBG_local_inertia_and_exponent_complement.{u} :=
  Proofs.FBG_local_inertia_and_exponent_complement FBG_sigma_core_normal_hall
    FNI_abelian_normal_hall_full_exponent_cycle FNI_nonabelian_ambient_prime_kernel_complement
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_sylow
    FPL_global_sylow_normalizer_derived FTS_outside_sigma_plane_structure
    FTS_proper_subgroup_p_length_one

theorem FBG_local_nilpotent_hall_core : Statements.FBG_local_nilpotent_hall_core.{u} :=
  Proofs.FBG_local_nilpotent_hall_core FBG_sigma_core_normal_hall FBG_tau_two_hall_abelian
    FNI_kappa_local_pair FNI_kappa_normalizer_centralizer_structure
    FNI_kappa_semiprime_complement_existence FNI_kappa_trivial_residual_prime_fixed_core
    FNI_outside_sigma_plane_sylow FTS_outside_sigma_plane_structure
    FTS_tau_one_fixed_line_centralizer_unique

theorem FBG_local_p_core_centralizer : Statements.FBG_local_p_core_centralizer.{u} :=
  Proofs.FBG_local_p_core_centralizer FBG_nilpotent_sigma_core_fitting_structure
    FBG_nonnilpotent_sigma_core_hall_structure FBG_sigma_core_normal_hall FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FNI_kappa_trivial_residual_prime_fixed_core
    FNI_outside_sigma_plane_sylow FTS_outside_sigma_plane_structure

theorem FBG_local_p_nontrivial_U_case : Statements.FBG_local_p_nontrivial_U_case.{u} :=
  Proofs.FBG_local_p_nontrivial_U_case FBG_nilpotent_sigma_core_fitting_structure
    FBG_nonnilpotent_sigma_core_hall_structure FBG_sigma_core_normal_hall FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_outside_sigma_plane_structure FTS_proper_subgroup_p_length_one

theorem FBG_abelian_fitting_overlap_rank_two :
    Statements.FBG_abelian_fitting_overlap_rank_two.{u} :=
  Proofs.FBG_abelian_fitting_overlap_rank_two FBG_nilpotent_sigma_core_fitting_structure
    FBG_nonnilpotent_sigma_core_hall_structure FBG_sigma_core_normal_hall FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FNI_kappa_trivial_residual_prime_fixed_core
    FNI_nonabelian_prime_subgroup_unique_maximum FTS_proper_subgroup_p_length_one

theorem FBG_nonabelian_fitting_overlap_central_lines :
    Statements.FBG_nonabelian_fitting_overlap_central_lines.{u} :=
  Proofs.FBG_nonabelian_fitting_overlap_central_lines FBG_nilpotent_sigma_core_fitting_structure
    FBG_nonnilpotent_sigma_core_hall_structure FBG_sigma_core_normal_hall
    FNI_nonabelian_prime_subgroup_unique_maximum FPL_low_rank_sylow_central_product
    FTS_beta_or_derived_line_centralizer_unique FTS_plane_maximal_overgroups
    FTS_proper_subgroup_p_length_one

theorem FBG_nonabelian_fitting_overlap_maximal_plane :
    Statements.FBG_nonabelian_fitting_overlap_maximal_plane.{u} :=
  Proofs.FBG_nonabelian_fitting_overlap_maximal_plane FBG_nilpotent_sigma_core_fitting_structure
    FBG_nonnilpotent_sigma_core_hall_structure FBG_sigma_core_normal_hall
    FNI_nonabelian_prime_subgroup_unique_maximum FPL_low_rank_sylow_central_product
    FTS_beta_or_derived_line_centralizer_unique FTS_plane_maximal_overgroups
    FTS_proper_subgroup_p_length_one

theorem FBG_nonabelian_fitting_overlap_primary :
    Statements.FBG_nonabelian_fitting_overlap_primary.{u} :=
  Proofs.FBG_nonabelian_fitting_overlap_primary FBG_nilpotent_sigma_core_fitting_structure
    FBG_nonnilpotent_sigma_core_hall_structure FBG_sigma_core_normal_hall
    FNI_nonabelian_prime_subgroup_unique_maximum FTS_beta_or_derived_line_centralizer_unique
    FTS_plane_maximal_overgroups FTS_proper_subgroup_p_length_one

theorem FBG_overlap_kappa_fixed_line_order_position :
    Statements.FBG_overlap_kappa_fixed_line_order_position.{u} :=
  Proofs.FBG_overlap_kappa_fixed_line_order_position FBG_nonabelian_fitting_overlap_central_lines
    FBG_nonabelian_fitting_overlap_primary FBG_nonnilpotent_sigma_core_hall_structure
    FNI_kappa_local_pair FNI_kappa_semiprime_complement_existence
    FNI_kappa_trivial_residual_prime_fixed_core

theorem FBG_local_p_trivial_U_alternative : Statements.FBG_local_p_trivial_U_alternative.{u} :=
  Proofs.FBG_local_p_trivial_U_alternative FBG_abelian_fitting_overlap_rank_two
    FBG_local_nilpotent_hall_core FBG_nonabelian_fitting_overlap_central_lines
    FBG_nonabelian_fitting_overlap_maximal_plane FBG_overlap_kappa_fixed_line_order_position
    FNI_kappa_trivial_residual_prime_fixed_core FTS_proper_subgroup_p_length_one

theorem FBG_local_type_I_alternative : Statements.FBG_local_type_I_alternative.{u} :=
  Proofs.FBG_local_type_I_alternative FBG_abelian_fitting_overlap_rank_two
    FBG_local_inertia_and_exponent_complement FBG_local_nilpotent_hall_core
    FBG_nilpotent_sigma_core_fitting_structure FBG_nonabelian_fitting_overlap_central_lines
    FBG_nonnilpotent_sigma_core_hall_structure FBG_sigma_core_normal_hall
    FTS_proper_subgroup_p_length_one

theorem FBG_paired_local_geometry : Statements.FBG_paired_local_geometry.{u} :=
  Proofs.FBG_paired_local_geometry FBG_sigma_core_normal_hall FNI_kappa_local_pair
    FNI_kappa_normalizer_centralizer_structure FNI_kappa_semiprime_complement_existence
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FTS_plane_maximal_overgroups FTS_sigma_prime_separation
    FTS_tau_one_fixed_line_centralizer_unique

theorem FBG_maximal_type_dichotomy : Statements.FBG_maximal_type_dichotomy.{u} :=
  Proofs.FBG_maximal_type_dichotomy FBG_kappa_complement_structure
    FBG_local_inertia_and_exponent_complement FBG_local_nilpotent_hall_core
    FBG_local_p_core_centralizer FBG_local_p_nontrivial_U_case FBG_local_p_trivial_U_alternative
    FBG_local_type_I_alternative FBG_paired_local_geometry

theorem FBG_five_type_local_classification :
    Statements.FBG_five_type_local_classification.{u} :=
  _root_.CFSG.FeitThompson.Proofs.FBG_five_type_local_classification
    FBG_kappa_complement_structure FBG_local_inertia_and_exponent_complement
    FBG_local_nilpotent_hall_core FBG_local_p_core_centralizer FBG_local_p_nontrivial_U_case
    FBG_local_p_trivial_U_alternative FBG_local_type_I_alternative FBG_paired_local_geometry

theorem FTS_type_I_core_kappa_identity : Statements.FTS_type_I_core_kappa_identity.{u} :=
  Proofs.FTS_type_I_core_kappa_identity FBG_kappa_complement_structure
    FBG_local_inertia_and_exponent_complement FBG_local_nilpotent_hall_core
    FBG_local_p_core_centralizer FBG_local_p_nontrivial_U_case FBG_local_p_trivial_U_alternative
    FBG_local_type_I_alternative FBG_paired_local_geometry

theorem FBG_kappa_nontrivial_complement_structure :
    Statements.FBG_kappa_nontrivial_complement_structure.{u} :=
  Proofs.FBG_kappa_nontrivial_complement_structure FBG_sigma_core_normal_hall
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_outside_sigma_plane_structure FTS_proper_subgroup_p_length_one

theorem FTS_kappa_free_auxiliary_cross_point_coprimality :
    Statements.FTS_kappa_free_auxiliary_cross_point_coprimality.{u} :=
  Proofs.FTS_kappa_free_auxiliary_cross_point_coprimality FBG_sigma_core_normal_hall
    FBG_tau_two_full_central_hall FBG_tau_two_hall_abelian
    FNI_nonabelian_ambient_unique_nonregular_line FNI_outside_sigma_plane_complement_normalizer
    FNI_outside_sigma_plane_sylow FPL_global_sylow_normalizer_derived
    FTS_beta_or_derived_line_centralizer_unique FTS_proper_subgroup_p_length_one

theorem FTS_canonical_signalizer_full_support_coprimality :
    Statements.FTS_canonical_signalizer_full_support_coprimality.{u} :=
  Proofs.FTS_canonical_signalizer_full_support_coprimality
    FBG_kappa_nontrivial_complement_structure FNI_kappa_local_pair FNI_kappa_pair_hall_intersection
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_beta_or_derived_line_centralizer_unique FTS_canonical_signalizer_structure
    FTS_kappa_free_auxiliary_cross_point_coprimality FTS_signalizer_unique_supporting_maximum

theorem FNI_p_configuration_kappa_factors : Statements.FNI_p_configuration_kappa_factors.{u} :=
  Proofs.FNI_p_configuration_kappa_factors FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence

theorem FTS_core_centralizing_external_element_dichotomy :
    Statements.FTS_core_centralizing_external_element_dichotomy.{u} :=
  Proofs.FTS_core_centralizing_external_element_dichotomy FBG_sigma_core_normal_hall
    FBG_tau_two_hall_abelian FNI_outside_sigma_plane_core_disjoint FNI_outside_sigma_plane_sylow
    FNI_tau12_fixed_plane_line_core_free FNI_tau13_nonfree_third_factor_structure
    FTS_outside_sigma_plane_structure FTS_plane_maximal_overgroups
    FTS_tau_one_fixed_line_centralizer_unique

theorem FPF_kappa_positive_core_derived_support_disjoint :
    Statements.FPF_kappa_positive_core_derived_support_disjoint.{u} :=
  Proofs.FPF_kappa_positive_core_derived_support_disjoint FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FTS_canonical_signalizer_full_support_coprimality
    FTS_canonical_signalizer_structure FTS_core_centralizing_external_element_dichotomy
    FTS_kappa_positive_support_forces_cyclic_frobenius FTS_sigma_prime_separation

theorem FPF_non_type_i_sigma_core_identities :
    Statements.FPF_non_type_i_sigma_core_identities.{u} :=
  Proofs.FPF_non_type_i_sigma_core_identities FBG_five_type_local_classification
    FBG_local_p_core_centralizer FBG_sigma_core_normal_hall FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_kappa_residual_prime_overgroup_intersection FTS_outside_sigma_plane_structure

theorem FPF_type_iii_v_second_factor_prime : Statements.FPF_type_iii_v_second_factor_prime.{u} :=
  Proofs.FPF_type_iii_v_second_factor_prime FBG_local_p_nontrivial_U_case FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FNI_kappa_trivial_residual_prime_fixed_core
    FTS_kappa_residual_prime_overgroup_intersection

theorem FPF_type_iii_v_extended_dade_support :
    Statements.FPF_type_iii_v_extended_dade_support.{u} :=
  Proofs.FPF_type_iii_v_extended_dade_support FNI_p_configuration_kappa_factors
    FPF_non_type_i_sigma_core_identities FTS_canonical_signalizer_full_support_coprimality
    FTS_canonical_signalizer_structure

theorem FTS_type_II_extended_support_ti : Statements.FTS_type_II_extended_support_ti.{u} :=
  Proofs.FTS_type_II_extended_support_ti FBG_five_type_local_classification
    FBG_local_p_core_centralizer FBG_sigma_core_normal_hall FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FNI_outside_sigma_plane_sylow
    FTS_core_centralizing_external_element_dichotomy FTS_kappa_residual_prime_overgroup_intersection
    FTS_outside_sigma_plane_structure

theorem FPF_type_iii_v_induced_family_noncoherence :
    Statements.FPF_type_iii_v_induced_family_noncoherence.{u} :=
  Proofs.FPF_type_iii_v_induced_family_noncoherence FBG_five_type_local_classification
    FBG_maximal_type_dichotomy FNI_p_configuration_kappa_factors
    FPF_kappa_positive_core_derived_support_disjoint FPF_non_type_i_sigma_core_identities
    FPF_type_iii_v_second_factor_prime FTS_canonical_signalizer_full_support_coprimality
    FTS_canonical_signalizer_structure FTS_type_II_extended_support_ti

theorem FPF_type_iii_iv_second_derived_fitting :
    Statements.FPF_type_iii_iv_second_derived_fitting.{u} :=
  Proofs.FPF_type_iii_iv_second_derived_fitting FPF_type_iii_v_extended_dade_support
    FPF_type_iii_v_induced_family_noncoherence FPF_type_iii_v_second_factor_prime

theorem FPF_type_iii_iv_core_elementary_chief_kernel_trivial :
    Statements.FPF_type_iii_iv_core_elementary_chief_kernel_trivial.{u} :=
  Proofs.FPF_type_iii_iv_core_elementary_chief_kernel_trivial
    FPF_type_iii_iv_second_derived_fitting FPF_type_iii_v_second_factor_prime

theorem FPF_non_type_i_supporting_maximum_exclusion :
    Statements.FPF_non_type_i_supporting_maximum_exclusion.{u} :=
  Proofs.FPF_non_type_i_supporting_maximum_exclusion FPF_non_type_i_sigma_core_identities
    FPF_type_iii_iv_core_elementary_chief_kernel_trivial FPF_type_iii_iv_second_derived_fitting
    FPF_type_iii_v_extended_dade_support FPF_type_iii_v_induced_family_noncoherence
    FPF_type_iii_v_second_factor_prime

theorem FNI_type_p_prime_factors : Statements.FNI_type_p_prime_factors.{u} :=
  Proofs.FNI_type_p_prime_factors FBG_five_type_local_classification FBG_maximal_type_dichotomy
    FNI_kappa_local_pair FNI_kappa_semiprime_complement_existence
    FPF_type_iii_v_extended_dade_support FPF_type_iii_v_induced_family_noncoherence
    FPF_type_iii_v_second_factor_prime FTS_type_I_core_kappa_identity

theorem FNI_type_p_elementary_core_structure :
    Statements.FNI_type_p_elementary_core_structure.{u} :=
  Proofs.FNI_type_p_elementary_core_structure FBG_five_type_local_classification
    FNI_p_configuration_kappa_factors FNI_type_p_prime_factors
    FPF_type_iii_iv_core_elementary_chief_kernel_trivial FPF_type_iii_iv_second_derived_fitting
    FPF_type_iii_v_extended_dade_support FPF_type_iii_v_induced_family_noncoherence
    FPF_type_iii_v_second_factor_prime FTS_type_I_core_kappa_identity

theorem FCH_type_p_action_kernel_ratio : Statements.FCH_type_p_action_kernel_ratio.{u} :=
  Proofs.FCH_type_p_action_kernel_ratio FNI_p_configuration_kappa_factors
    FNI_type_p_elementary_core_structure FNI_type_p_prime_factors
    FPF_non_type_i_sigma_core_identities FTS_canonical_signalizer_full_support_coprimality
    FTS_canonical_signalizer_structure FTS_type_II_extended_support_ti

theorem FCH_type_p_actual_bridge_remainder :
    Statements.FCH_type_p_actual_bridge_remainder.{u} :=
  Proofs.FCH_type_p_actual_bridge_remainder FCH_type_p_action_kernel_ratio
    FNI_p_configuration_kappa_factors FNI_type_p_elementary_core_structure
    FPF_non_type_i_sigma_core_identities FTS_canonical_signalizer_full_support_coprimality
    FTS_canonical_signalizer_structure FTS_type_II_extended_support_ti

theorem FTS_signalizer_supporting_type_exterior :
    Statements.FTS_signalizer_supporting_type_exterior.{u} :=
  Proofs.FTS_signalizer_supporting_type_exterior FBG_five_type_local_classification
    FBG_sigma_core_normal_hall FNI_kappa_local_pair FNI_kappa_semiprime_complement_existence
    FTS_kappa_residual_prime_overgroup_intersection FTS_outside_sigma_plane_structure
    FTS_signalizer_unique_supporting_maximum

theorem FTS_type_I_complement_structure : Statements.FTS_type_I_complement_structure.{u} :=
  Proofs.FTS_type_I_complement_structure FBG_sigma_core_normal_hall
    FNI_outside_sigma_plane_complement_normalizer FNI_outside_sigma_plane_core_disjoint
    FNI_outside_sigma_plane_sylow FPL_global_sylow_normalizer_derived
    FPL_low_rank_sylow_central_product FTS_nonunique_line_centralizer_bounds
    FTS_proper_subgroup_p_length_one FTS_type_I_core_kappa_identity

theorem FTS_type_I_dade_support : Statements.FTS_type_I_dade_support.{u} :=
  Proofs.FTS_type_I_dade_support FTS_canonical_signalizer_structure
    FTS_kappa_free_auxiliary_cross_point_coprimality FTS_outside_sigma_plane_structure
    FTS_plane_maximal_overgroups FTS_sigma_prime_separation
    FTS_signalizer_supporting_type_exterior FTS_signalizer_unique_supporting_maximum
    FTS_type_I_complement_structure FTS_type_I_core_kappa_identity

theorem FPF_type_I_frobenius : Statements.FPF_type_I_frobenius.{u} :=
  Proofs.FPF_type_I_frobenius FBG_five_type_local_classification FNI_p_configuration_kappa_factors
    FPF_non_type_i_supporting_maximum_exclusion FTS_canonical_signalizer_structure
    FTS_kappa_positive_support_forces_cyclic_frobenius FTS_sigma_prime_separation
    FTS_type_I_complement_structure FTS_type_I_core_kappa_identity FTS_type_I_dade_support

theorem FCH_type_I_frobenius_coherent_family :
    Statements.FCH_type_I_frobenius_coherent_family.{u} :=
  Proofs.FCH_type_I_frobenius_coherent_family FPF_type_I_frobenius FTS_type_I_dade_support

theorem FCH_type_I_P_packet_separation : Statements.FCH_type_I_P_packet_separation.{u} :=
  Proofs.FCH_type_I_P_packet_separation FBG_five_type_local_classification
    FNI_type_p_elementary_core_structure FNI_type_p_prime_factors FPF_type_I_frobenius
    FTS_sigma_prime_separation FTS_type_I_dade_support

theorem FCH_actual_type_I_crossed_control : Statements.FCH_actual_type_I_crossed_control.{u} :=
  Proofs.FCH_actual_type_I_crossed_control FPF_type_I_frobenius FTS_canonical_signalizer_structure
    FTS_sigma_prime_separation FTS_type_I_dade_support

theorem FCH_actual_paired_support_saturation :
    Statements.FCH_actual_paired_support_saturation.{u} :=
  Proofs.FCH_actual_paired_support_saturation FCH_type_I_P_packet_separation
    FCH_type_I_frobenius_coherent_family FCH_type_p_actual_bridge_remainder
    FNI_type_p_elementary_core_structure FPF_type_I_frobenius FTS_type_I_dade_support

theorem FBG_type_II_supporting_maximal_configuration :
    Statements.FBG_type_II_supporting_maximal_configuration.{u} :=
  Proofs.FBG_type_II_supporting_maximal_configuration FCH_type_p_action_kernel_ratio
    FNI_type_p_elementary_core_structure FPF_type_I_frobenius FTS_sigma_prime_separation

theorem FNI_paired_supporting_maxima_nonconjugate :
    Statements.FNI_paired_supporting_maxima_nonconjugate.{u} :=
  Proofs.FNI_paired_supporting_maxima_nonconjugate FCH_type_p_action_kernel_ratio
    FNI_type_p_elementary_core_structure FTS_type_II_extended_support_ti

theorem FNI_paired_supporting_kernel_collapse :
    Statements.FNI_paired_supporting_kernel_collapse.{u} :=
  Proofs.FNI_paired_supporting_kernel_collapse FCH_actual_type_I_crossed_control
    FCH_type_I_P_packet_separation FCH_type_I_frobenius_coherent_family
    FCH_type_p_action_kernel_ratio FCH_type_p_actual_bridge_remainder
    FNI_paired_supporting_maxima_nonconjugate FNI_type_p_elementary_core_structure
    FPF_type_I_frobenius FTS_type_I_dade_support FTS_type_II_extended_support_ti

theorem FNI_ordered_pair_full_supporting_complement :
    Statements.FNI_ordered_pair_full_supporting_complement.{u} :=
  Proofs.FNI_ordered_pair_full_supporting_complement FBG_type_II_supporting_maximal_configuration
    FCH_type_I_P_packet_separation FCH_type_I_frobenius_coherent_family
    FCH_type_p_actual_bridge_remainder FNI_type_p_elementary_core_structure
    FPF_type_iii_iv_core_elementary_chief_kernel_trivial FPF_type_iii_iv_second_derived_fitting
    FPF_type_iii_v_extended_dade_support FPF_type_iii_v_induced_family_noncoherence
    FPF_type_iii_v_second_factor_prime

theorem FPF_type_iii_full_support_ti_induction :
    Statements.FPF_type_iii_full_support_ti_induction.{u} :=
  Proofs.FPF_type_iii_full_support_ti_induction FNI_kappa_local_pair
    FNI_kappa_semiprime_complement_existence FPF_non_type_i_sigma_core_identities
    FPF_type_I_frobenius FPF_type_iii_v_extended_dade_support
    FTS_kappa_positive_support_forces_cyclic_frobenius FTS_signalizer_supporting_type_exterior
    FTS_signalizer_unique_supporting_maximum FTS_type_I_dade_support

theorem FPF_ordered_reciprocal_maxima_type_two :
    Statements.FPF_ordered_reciprocal_maxima_type_two.{u} :=
  Proofs.FPF_ordered_reciprocal_maxima_type_two FCH_type_p_action_kernel_ratio
    FCH_type_p_actual_bridge_remainder FNI_type_p_elementary_core_structure
    FNI_type_p_prime_factors FPF_type_iii_full_support_ti_induction
    FPF_type_iii_iv_core_elementary_chief_kernel_trivial FPF_type_iii_iv_second_derived_fitting
    FPF_type_iii_v_extended_dade_support FPF_type_iii_v_induced_family_noncoherence
    FPF_type_iii_v_second_factor_prime

theorem FPF_ordered_pair_exclusion : Statements.FPF_ordered_pair_exclusion.{u} :=
  Proofs.FPF_ordered_pair_exclusion FBG_five_type_local_classification
    FBG_type_II_supporting_maximal_configuration FCH_actual_paired_support_saturation
    FCH_type_I_frobenius_coherent_family FCH_type_p_action_kernel_ratio
    FNI_ordered_pair_full_supporting_complement FNI_paired_supporting_kernel_collapse
    FNI_type_p_elementary_core_structure FPF_ordered_reciprocal_maxima_type_two
    FTS_type_II_extended_support_ti

theorem FT_odd_order_solvable : Statements.FT_odd_order_solvable.{u} :=
  Proofs.FT_odd_order_solvable FBG_maximal_type_dichotomy FBG_sigma_core_normal_hall
    FPF_ordered_pair_exclusion FPF_type_I_frobenius FTS_canonical_signalizer_structure
    FTS_sigma_prime_separation FTS_type_I_core_kappa_identity FTS_type_I_dade_support

end

end CFSG.FeitThompson.Results
