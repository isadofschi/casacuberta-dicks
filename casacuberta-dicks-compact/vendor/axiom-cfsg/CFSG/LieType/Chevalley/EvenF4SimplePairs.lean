/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/EvenF4SimplePairs.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: TauCeti `Coxeter.Geometric` split into `Geometric.{Basic,Integral,RankTwo,Sign,Transport}`.

import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Assembly.Defs
import CFSG.Assembly.GL83LieDefs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
import CFSG.CharacterTheory.Semidihedral.CentralHall
import CFSG.CharacterTheory.Semidihedral.CentralQuotients
import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
import CFSG.CharacterTheory.Semidihedral.NormalForm
import CFSG.CharacterTheory.Semidihedral.Presentation
import CFSG.ClassicalGroups.Orthogonal.Basic
import CFSG.ClassicalGroups.Unitary.Form
import CFSG.ClassicalGroups.UnitaryFlag.GroupData
import CFSG.ClassicalInvolution.Generic.Frame
import CFSG.ClassicalInvolution.Generic.InductionLocal
import CFSG.ClassicalInvolution.Generic.QuadraticNorm
import CFSG.ClassicalInvolution.Generic.Weyl
import CFSG.ClassicalInvolution.Models.LinearPairs.RootSL2
import CFSG.ClassicalInvolution.Q3.Basic
import CFSG.ClassicalInvolution.Q3.LieSystem
import CFSG.ClassicalInvolution.SL2Facts
import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
import CFSG.GroupActions.ExchangeMatsumoto
import CFSG.GroupTheory.LocalCores.Layer
import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
import CFSG.GroupTheory.SolvableHallNodes
import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Components
import CFSG.HardMathSupport.Timmesfeld.ComponentBalance.I_11_3_TablesA
import CFSG.HardMathSupport.Timmesfeld.Steinberg.ThreeChar
import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
import CFSG.LieType.AlgebraicGroups.GLCoordDomain
import CFSG.LieType.AlgebraicGroups.GLCoordHopf
import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
import CFSG.LieType.AlgebraicGroups.TangentSpace
import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
import CFSG.LieType.BorelTits.Families
public import CFSG.LieType.Chevalley.BorelCoreCenter
public import CFSG.LieType.Chevalley.BorelOvergroups
public import CFSG.LieType.Chevalley.BorelSelfNormalizer
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BorelWeylGeneration
public import CFSG.LieType.Chevalley.Braid
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.BruhatDecomposition
import CFSG.LieType.Chevalley.C2E6MinusSixDefs
import CFSG.LieType.Chevalley.C2E6MinusSixPoints
import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
import CFSG.LieType.Chevalley.C2E6UnitaryFourImages
import CFSG.LieType.Chevalley.C2E6UnitaryFourLines
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
import CFSG.LieType.Chevalley.ConnectedDiagram
import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
import CFSG.LieType.Chevalley.EvenTrialityTorusCoordinates
import CFSG.LieType.Chevalley.ExceptionalFieldFourCoverEdge
import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedIntrinsicPairs
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.IntrinsicSimplePairs
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.MinimalBorelOvergroups
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OppositeBorel
import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedRootData
import CFSG.LieType.Chevalley.OrthogonalSemilinearFixedUnipotent
public import CFSG.LieType.Chevalley.RankOneBruhat
public import CFSG.LieType.Chevalley.RankOneCentralImage
public import CFSG.LieType.Chevalley.ReducedWordBorel
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Cert.F4
public import CFSG.LieType.Chevalley.RootOps.Cover
public import CFSG.LieType.Chevalley.RootOps.Data.F4Comm
public import CFSG.LieType.Chevalley.RootOps.Family
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
import CFSG.LieType.Chevalley.RootWeightFiltrationData
import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
import CFSG.LieType.Chevalley.SignKernelStabilizer
import CFSG.LieType.Chevalley.SignKernelWitnessCert
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.SimpleRootSubgroups
import CFSG.LieType.Chevalley.SimplyLacedFieldTwoCoverDecomp
public import CFSG.LieType.Chevalley.StandardParabolic
public import CFSG.LieType.Chevalley.StandardParabolicCells
public import CFSG.LieType.Chevalley.SylowOpposition
import CFSG.LieType.Chevalley.ToralCentralizerQuotient
import CFSG.LieType.Chevalley.TrialityAllCharTorusCoordinates
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRootTransport
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Duality
import CFSG.LieType.Ree.Endo
import CFSG.LieType.Ree.ReeTorus
import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.RootSystem.Positivity
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
import CFSG.LieType.Steinberg.Bruhat
import CFSG.LieType.Steinberg.BruhatTwist
import CFSG.LieType.Steinberg.BruhatWeyl
import CFSG.LieType.Steinberg.CentralExt.PerfectCover
import CFSG.LieType.Steinberg.CentralExt.SUThree
import CFSG.LieType.Steinberg.CentralExt.UnitaryThreeLift
import CFSG.LieType.Steinberg.Classical.Symplectic.Basic
public import CFSG.LieType.Steinberg.Collection
import CFSG.LieType.Steinberg.CoreTorus
import CFSG.LieType.Steinberg.Minuscule.CertInputs
import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
import CFSG.LieType.Steinberg.TwistedE6.Generation
import CFSG.LieType.TitsSimplicity.Core
import CFSG.LieType.TitsSimplicity.Descent
import CFSG.LieType.TitsSimplicity.Indecomposable
import CFSG.LieType.TitsSimplicity.Simplicity
import CFSG.LieType.TitsSimplicity.Unipotent
import CFSG.LieType.Universal.Catalog
import CFSG.LieType.Universal.SpecialLinear
import CFSG.LieType.Universal.SpecialLinearExtras
import CFSG.LieType.Universal.Spin.Action
import CFSG.LieType.Universal.SymplecticRoots
import CFSG.LieType.Universal.Unitary.Extras.Torus
import CFSG.LieType.Universal.Unitary.Roots.Levels
import CFSG.LieType.Universal.Unitary.Roots.Monomial
import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.AGLEmbeddingD2.Tits.MsideParabolicEscape.F4AdjointCert
public import CFSG.LocalAnalysis.AGLEmbeddingD2.Tits.MsideParabolicEscape.F4AdjointModel
import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearInnerParameters
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixCount
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixGenerators
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenLongCentralizer
import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
import CFSG.LocalAnalysis.ComponentClassification.UniversalOrbitBlock
import CFSG.LocalAnalysis.ComponentInitial.BinarySymplecticSixCoverCore
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
import CFSG.LocalAnalysis.ComponentInitial.LiftOddQuotient
import CFSG.LocalAnalysis.ComponentInitial.LinearFieldFourRoots
import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
import CFSG.LocalAnalysis.ComponentInitial.LinearHigherBruhat
import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionAlternating
import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionSymmetric
import CFSG.LocalAnalysis.ComponentInitial.OrthogonalSplitRootData
import CFSG.LocalAnalysis.GLTheoremB.BlockDefs
import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImageCompletion
import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPreimages
import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.BruhatNo117Part2
import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.BruhatUnique
import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.PairStabilizerNativePart1
import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.Sp6Port419ReadyPart26
import CFSG.Monster.B.Classical.E6AdjointTable
import CFSG.Monster.B.E6.StdF4LeviRank
import CFSG.Monster.B.Geometry.F4Weyl
import CFSG.Monster.B.Geometry.ReducedWords
import CFSG.Open.ClassicalInvolutionTheoremMilestoneDefs
import CFSG.Open.FusionDefs
import CFSG.Open.GLADefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
import CFSG.Quasithin.Background.A4Defs
import CFSG.Quasithin.Background.BlueprintB2Bridge
import CFSG.Quasithin.Background.SmithCurtisChevAmb
import CFSG.RankThree.CentralLiftU.UnitaryThreeCoprime
import CFSG.RankThree.CentralLiftU.UnitaryThreeHeisenberg
import CFSG.RankThree.CentralLiftU.UnitaryThreeSplit
import CFSG.RankThree.E6.CoxeterSquareEisensteinLines
import CFSG.RankThree.Lattice.SteinbergBIE6EvenFixedRootData
import CFSG.RankThree.Lattice.SteinbergBIE6OrderThree
import CFSG.RankThree.Lattice.SteinbergBIGenFixedRootData
import CFSG.RankThree.Lattice.SteinbergBIGenUnipotent
import CFSG.RankThree.Lattice.SteinbergBIListMatrix
import CFSG.RankThree.PartOne.KE6.Phi3Kernel
import CFSG.RankThree.PartOne.KF4.MinNative
import CFSG.RankThree.PartOne.KF4.StrNative
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection11.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection12.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_14
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_16
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_18
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_19
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_Common
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_14
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_16
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Field
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Quotient
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_SourceData
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_CalT
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Correction
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Delta
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_Conclusion
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_c
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_a
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
import CFSG.Timmesfeld.Orders.ExceptionalTwistedWeyl
public import Mathlib
public import Mathlib.Algebra.AffineMonoid.Basic
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Intervals
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Category.Grp.Injective
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DualNumber
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Ext
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Basic
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Eval
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Aut
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.AlgebraicGeometry.Group.Affine
public import Mathlib.AlgebraicGeometry.Group.Smooth
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Action.Concrete
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Bipartite
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
public import Mathlib.Data.Fintype.Prod
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Matrix.Basic
public import Mathlib.Data.Matrix.ColumnRowPartitioned
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Digits.Defs
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Factorial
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
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.TranscendentalSeparable
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Coxeter.Basic
public import Mathlib.GroupTheory.Coxeter.Length
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Basic
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.NoncommPiCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Basic
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.PresentedGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.BilinearForm.Properties
public import Mathlib.LinearAlgebra.BilinearMap
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Charpoly.ToMatrix
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.CardQuotient
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Adjugate
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Determinant.Basic
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.IsDiag
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Projectivization.PSL.Stabilizer
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.Span.Defs
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LegendreSymbol.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticReciprocity
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.NumberField.House
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.SupIndep
public import Mathlib.RepresentationTheory.AlgebraRepresentation.Basic
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Etale.Kaehler
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Finiteness.ModuleFinitePresentation
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Jacobson.Ring
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.LocalRing.ResidueField.Ideal
public import Mathlib.RingTheory.Localization.Away.Basic
public import Mathlib.RingTheory.Localization.InvSubmonoid
public import Mathlib.RingTheory.MvPolynomial.Basic
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Nilpotent.Exp
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RingHom.Etale
public import Mathlib.RingTheory.RingHom.FaithfullyFlat
public import Mathlib.RingTheory.RingHom.Smooth
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.Smooth.Local
public import Mathlib.RingTheory.Spectrum.Prime.Chevalley
public import Mathlib.RingTheory.Spectrum.Prime.Jacobson
public import Mathlib.RingTheory.Spectrum.Prime.RingHom
public import Mathlib.RingTheory.Spectrum.Prime.Topology
public import Mathlib.RingTheory.TensorProduct.Free
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeFree
public import Mathlib.RingTheory.TensorProduct.Nontrivial
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Unramified.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Measurability.Init
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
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
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.JacobsonSpace
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Geometric.Basic
public import TauCeti.GroupTheory.Coxeter.Geometric.Integral
public import TauCeti.GroupTheory.Coxeter.Geometric.RankTwo
public import TauCeti.GroupTheory.Coxeter.Geometric.Sign
public import TauCeti.GroupTheory.Coxeter.Geometric.Transport
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.BilinearForm.Isometry
public import TauCeti.LinearAlgebra.BilinearForm.SymplecticBasis
public import TauCeti.LinearAlgebra.CliffordAlgebra.PBW
public import TauCeti.LinearAlgebra.CliffordAlgebra.Spin.Kernel
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Diagonal.Bruhat
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.QuadraticForm.CartanDieudonne.Basic
public import TauCeti.LinearAlgebra.QuadraticForm.OrthogonalGroup.Basic
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin
public import TauCeti.RepresentationTheory.Spin.Structure
public import TauCeti.RingTheory.FiniteType.PointSeparation
public import TauCeti.RingTheory.TensorProduct.PointSeparation


public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Ree
open CFSG.AGLEmbeddingD2.Tits.MsideParabolicEscape.F4Adjoint

section

private theorem f4_repsCheck_local : CFSG.LieType.Chevalley.RootOps.repsCheck Tag.F4 CFSG.LieType.Chevalley.RootOps.f4Reps = true := by
  decide +kernel

private theorem f4_coverCheck_local :
    CFSG.LieType.Chevalley.RootOps.coverCheck Tag.F4 CFSG.LieType.Chevalley.RootOps.f4Reps CFSG.LieType.Chevalley.RootOps.f4Cover = true := by
  decide +kernel

private lemma no_root_supported_pair_check :
    ∀ i j : Fin Tag.F4.rank, i ≠ j →
      ¬(i.val + 1 = j.val ∨ j.val + 1 = i.val) →
      ∀ γ ∈ rootFinset Tag.F4,
        ¬(γ i ≠ 0 ∧ γ j ≠ 0 ∧ ∀ k, k ≠ i → k ≠ j → γ k = 0) := by
  decide +kernel

private lemma no_root_supported_pair {i j : Fin Tag.F4.rank} (hij : i ≠ j)
    (hna : ¬(i.val + 1 = j.val ∨ j.val + 1 = i.val)) :
    ¬ ∃ γ : Fin Tag.F4.rank → ℤ, IsRoot Tag.F4 γ ∧ γ i ≠ 0 ∧ γ j ≠ 0 ∧
      ∀ k, k ≠ i → k ≠ j → γ k = 0 := by
  rintro ⟨γ, hγ, hi, hj, hzero⟩
  rw [← mem_rootFinset] at hγ
  exact no_root_supported_pair_check i j hij hna γ hγ ⟨hi, hj, hzero⟩

private lemma no_pos_combo_root {i j : Fin Tag.F4.rank} (hij : i ≠ j)
    (hna : ¬(i.val + 1 = j.val ∨ j.val + 1 = i.val)) (a b : ℕ) (ha : 1 ≤ a) (hb : 1 ≤ b) :
    ¬ IsRoot Tag.F4 (a • (simpleRoot Tag.F4 i).1 + b • (simpleRoot Tag.F4 j).1) := by
  intro hroot
  apply no_root_supported_pair hij hna
  refine ⟨_, hroot, ?_, ?_, ?_⟩
  · have hcoef : (a • (simpleRoot Tag.F4 i).1 + b • (simpleRoot Tag.F4 j).1) i = (a : ℤ) := by
      simp [simpleRoot, Pi.single_eq_same, Pi.single_eq_of_ne hij]
    rw [hcoef]
    exact_mod_cast (Nat.one_le_iff_ne_zero.mp ha)
  · have hcoef : (a • (simpleRoot Tag.F4 i).1 + b • (simpleRoot Tag.F4 j).1) j = (b : ℤ) := by
      simp [simpleRoot, Pi.single_eq_same, Pi.single_eq_of_ne (Ne.symm hij)]
    rw [hcoef]
    exact_mod_cast (Nat.one_le_iff_ne_zero.mp hb)
  · intro k hki hkj
    rw [show (simpleRoot Tag.F4 i).1 = (Pi.single i 1 : Fin Tag.F4.rank → ℤ) from rfl,
      show (simpleRoot Tag.F4 j).1 = (Pi.single j 1 : Fin Tag.F4.rank → ℤ) from rfl]
    simp [Pi.single_eq_of_ne hki, Pi.single_eq_of_ne hkj]

private theorem f4_simple_ringComm {K : Type} [CommRing K]
    {i j : Fin Tag.F4.rank} (hij : i ≠ j)
    :
    (rootOperatorFamily Tag.F4).RingCommContained K (simpleRoot Tag.F4 i) (simpleRoot Tag.F4 j) := by
  have hβ : 0 < height (simpleRoot Tag.F4 j).1 := by
    simp [height, simpleRoot]
  have hne : simpleRoot Tag.F4 j ≠ simpleRoot Tag.F4 i := by
    intro h
    have h' := congrFun (congrArg Subtype.val h) i
    simp [simpleRoot, Ne.symm hij] at h'
  exact CFSG.LieType.Chevalley.RootOps.ringCommContained_of_checks (R := K) (τ := Tag.F4)
    (CFSG.LieType.Chevalley.RootOps.dataChecks_F4).valid (CFSG.LieType.Chevalley.RootOps.dataChecks_F4).tab
    f4_repsCheck_local f4_coverCheck_local i (simpleRoot Tag.F4 j) hβ hne

public theorem f4_nonadjacent_xUnit_commute {K : Type} [Field K] [CharP K 2]
    {i j : Fin Tag.F4.rank} (hij : i ≠ j)
    (hna : ¬(i.val + 1 = j.val ∨ j.val + 1 = i.val)) (c d : K) :
    Commute (xUnit Tag.F4 K i c) (xUnit Tag.F4 K j d) := by
  let F := rootOperatorFamily Tag.F4
  have hRC := f4_simple_ringComm (K := K) hij
  have hno : ∀ γ : Root Tag.F4,
      ¬ ∃ a b : ℕ, 1 ≤ a ∧ 1 ≤ b ∧
        γ.1 = a • (simpleRoot Tag.F4 i).1 + b • (simpleRoot Tag.F4 j).1 := by
    rintro γ ⟨a, b, ha, hb, hγ⟩
    exact no_pos_combo_root hij hna a b ha hb (hγ ▸ γ.2)
  have hbot : (⨆ (γ : Root Tag.F4) (_ : ∃ a b : ℕ, 1 ≤ a ∧ 1 ≤ b ∧
      γ.1 = a • (simpleRoot Tag.F4 i).1 + b • (simpleRoot Tag.F4 j).1),
      F.ringRootSubgroup K γ) = ⊥ := by
    refine iSup_eq_bot.mpr fun γ => ?_
    refine iSup_eq_bot.mpr fun h => ?_
    exact (hno γ h).elim
  have hmem := (RootOperatorFamily.ringCommContained_iff (F := F) (R := K)
    (α := simpleRoot Tag.F4 i) (β := simpleRoot Tag.F4 j)).1 hRC c d
  have hcomm1 : F.eltUnit K (simpleRoot Tag.F4 i) c * F.eltUnit K (simpleRoot Tag.F4 j) d *
      (F.eltUnit K (simpleRoot Tag.F4 i) c)⁻¹ * (F.eltUnit K (simpleRoot Tag.F4 j) d)⁻¹ = 1 := by
    rw [hbot] at hmem
    exact Subgroup.mem_bot.mp hmem
  have hcomm : Commute (F.eltUnit K (simpleRoot Tag.F4 i) c)
      (F.eltUnit K (simpleRoot Tag.F4 j) d) := by
    rw [← commutatorElement_eq_one_iff_commute, commutatorElement_def]
    exact hcomm1
  simpa only [RootOperatorFamily.eltUnit_simple] using hcomm

public theorem f4_nonadjacent_simplePos_commute
    {K : Type} [Field K] [CharP K 2]
    {i j : Fin Tag.F4.rank} (hij : i ≠ j)
    (hna : ¬(i.val + 1 = j.val ∨ j.val + 1 = i.val)) :
    ∀ x ∈ simplePosSubgroup Tag.F4 K i,
      ∀ y ∈ simplePosSubgroup Tag.F4 K j, Commute x y := by
  intro x hx y hy
  obtain ⟨c, hc⟩ := (mem_simplePosSubgroup (τ := Tag.F4) (K := K)).1 hx
  obtain ⟨d, hd⟩ := (mem_simplePosSubgroup (τ := Tag.F4) (K := K)).1 hy
  have hx' : x = (⟨xUnit Tag.F4 K i c, xUnit_mem_adjointGroup i c⟩ :
      adjointGroup Tag.F4 K) := Subtype.ext hc
  have hy' : y = (⟨xUnit Tag.F4 K j d, xUnit_mem_adjointGroup j d⟩ :
      adjointGroup Tag.F4 K) := Subtype.ext hd
  rw [hx', hy']
  have hcUnit := f4_nonadjacent_xUnit_commute hij hna c d
  refine Subtype.ext ?_
  exact hcUnit.eq

end
private def fin0 : Fin Tag.F4.rank := ⟨0, by decide⟩
private def fin1 : Fin Tag.F4.rank := ⟨1, by decide⟩
private def fin2 : Fin Tag.F4.rank := ⟨2, by decide⟩
private def fin3 : Fin Tag.F4.rank := ⟨3, by decide⟩

section Tables

variable {K : Type} [Field K] [CharP K 2]

private lemma xOp_one_mul_ne_of_bit
    (i j : Fin Tag.F4.rank) (b q : ℕ) (hb : b < 52) (hq : q < 52)
    (hbit : (idxMask (applyX (i : ℕ) (applyX (j : ℕ) [b]))).testBit q ≠
      (idxMask (applyX (j : ℕ) (applyX (i : ℕ) [b]))).testBit q) :
    xOp Tag.F4 K i 1 * xOp Tag.F4 K j 1 ≠
      xOp Tag.F4 K j 1 * xOp Tag.F4 K i 1 := by
  intro heq
  have hL0 : ∀ l ∈ [b], l < 52 := by simpa using hb
  have hLji : ∀ l ∈ applyX (j : ℕ) [b], l < 52 := applyX_lt j hL0
  have hLij : ∀ l ∈ applyX (i : ℕ) [b], l < 52 := applyX_lt i hL0
  have hv := congrArg
    (fun f : Module.End K (RootModule Tag.F4 K) => f (lvec K [b])) heq
  simp only [Module.End.mul_apply] at hv
  rw [xOp_one_lvec j hL0, xOp_one_lvec i hLji,
    xOp_one_lvec i hL0, xOp_one_lvec j hLij] at hv
  have hcoord := congrArg
    (fun v : RootModule Tag.F4 K => v (lab ⟨q, hq⟩)) hv
  rw [← toVec_idxMask, ← toVec_idxMask, toVec_apply_lab, toVec_apply_lab] at hcoord
  by_cases h1 : (idxMask (applyX (i : ℕ) (applyX (j : ℕ) [b]))).testBit q <;>
    by_cases h2 : (idxMask (applyX (j : ℕ) (applyX (i : ℕ) [b]))).testBit q <;>
    simp [h1, h2] at hcoord hbit

private lemma bit_01 :
    (idxMask (applyX (0 : ℕ) (applyX (1 : ℕ) [0]))).testBit 9 ≠
      (idxMask (applyX (1 : ℕ) (applyX (0 : ℕ) [0]))).testBit 9 := by
  decide +kernel

private lemma bit_12 :
    (idxMask (applyX (1 : ℕ) (applyX (2 : ℕ) [0]))).testBit 12 ≠
      (idxMask (applyX (2 : ℕ) (applyX (1 : ℕ) [0]))).testBit 12 := by
  decide +kernel

private lemma bit_23 :
    (idxMask (applyX (2 : ℕ) (applyX (3 : ℕ) [1]))).testBit 14 ≠
      (idxMask (applyX (3 : ℕ) (applyX (2 : ℕ) [1]))).testBit 14 := by
  decide +kernel

private lemma xOp_ncomm_01 :
    xOp Tag.F4 K ⟨0, by decide⟩ 1 * xOp Tag.F4 K ⟨1, by decide⟩ 1 ≠
      xOp Tag.F4 K ⟨1, by decide⟩ 1 * xOp Tag.F4 K ⟨0, by decide⟩ 1 :=
  xOp_one_mul_ne_of_bit (K := K) ⟨0, by decide⟩ ⟨1, by decide⟩ 0 9
    (by norm_num) (by norm_num) bit_01

private lemma xOp_ncomm_12 :
    xOp Tag.F4 K ⟨1, by decide⟩ 1 * xOp Tag.F4 K ⟨2, by decide⟩ 1 ≠
      xOp Tag.F4 K ⟨2, by decide⟩ 1 * xOp Tag.F4 K ⟨1, by decide⟩ 1 :=
  xOp_one_mul_ne_of_bit (K := K) ⟨1, by decide⟩ ⟨2, by decide⟩ 0 12
    (by norm_num) (by norm_num) bit_12

private lemma xOp_ncomm_23 :
    xOp Tag.F4 K ⟨2, by decide⟩ 1 * xOp Tag.F4 K ⟨3, by decide⟩ 1 ≠
      xOp Tag.F4 K ⟨3, by decide⟩ 1 * xOp Tag.F4 K ⟨2, by decide⟩ 1 :=
  xOp_one_mul_ne_of_bit (K := K) ⟨2, by decide⟩ ⟨3, by decide⟩ 1 14
    (by norm_num) (by norm_num) bit_23

omit [CharP K 2] in
private lemma xUnit_ncomm_of_xOp {i j : Fin Tag.F4.rank}
    (h : xOp Tag.F4 K i 1 * xOp Tag.F4 K j 1 ≠
      xOp Tag.F4 K j 1 * xOp Tag.F4 K i 1) :
    ¬ Commute (xUnit Tag.F4 K i 1) (xUnit Tag.F4 K j 1) := by
  intro hc
  apply h
  have hv := congrArg Units.val hc.eq
  simpa [Units.val_mul, coe_xUnit] using hv

private lemma xUnit_ncomm_01 :
    ¬ Commute (xUnit Tag.F4 K ⟨0, by decide⟩ 1) (xUnit Tag.F4 K ⟨1, by decide⟩ 1) :=
  xUnit_ncomm_of_xOp (K := K) (i := ⟨0, by decide⟩) (j := ⟨1, by decide⟩) xOp_ncomm_01

private lemma xUnit_ncomm_12 :
    ¬ Commute (xUnit Tag.F4 K ⟨1, by decide⟩ 1) (xUnit Tag.F4 K ⟨2, by decide⟩ 1) :=
  xUnit_ncomm_of_xOp (K := K) (i := ⟨1, by decide⟩) (j := ⟨2, by decide⟩) xOp_ncomm_12

private lemma xUnit_ncomm_23 :
    ¬ Commute (xUnit Tag.F4 K ⟨2, by decide⟩ 1) (xUnit Tag.F4 K ⟨3, by decide⟩ 1) :=
  xUnit_ncomm_of_xOp (K := K) (i := ⟨2, by decide⟩) (j := ⟨3, by decide⟩) xOp_ncomm_23

end Tables

section CommuteIf

variable {K : Type} [Field K] [CharP K 2]

omit [CharP K 2] in
private lemma xUnit_mem_simplePos (i : Fin Tag.F4.rank) (c : K) :
    (⟨xUnit Tag.F4 K i c, xUnit_mem_adjointGroup i c⟩ : adjointGroup Tag.F4 K) ∈
      simplePosSubgroup Tag.F4 K i :=
  (mem_simplePosSubgroup (τ := Tag.F4) (K := K)).2 ⟨c, rfl⟩

private lemma commute_simplePos_of_nonadjacent
    {i j : Fin Tag.F4.rank} (hij : i ≠ j)
    (hna : ¬(i.val + 1 = j.val ∨ j.val + 1 = i.val)) :
    ∀ x ∈ simplePosSubgroup Tag.F4 K i,
      ∀ y ∈ simplePosSubgroup Tag.F4 K j, Commute x y :=
  f4_nonadjacent_simplePos_commute
    (K := K) hij hna

private lemma adjacent_not_commute
    {i j : Fin Tag.F4.rank}
    (hadj : i.val + 1 = j.val ∨ j.val + 1 = i.val) :
    ¬ (∀ x ∈ simplePosSubgroup Tag.F4 K i,
      ∀ y ∈ simplePosSubgroup Tag.F4 K j, Commute x y) := by
  have hcases : ∀ l l' : Fin Tag.F4.rank, l.val + 1 = l'.val →
      (l = fin0 ∧ l' = fin1) ∨ (l = fin1 ∧ l' = fin2) ∨ (l = fin2 ∧ l' = fin3) := by
    decide +kernel
  have hnc : ∀ l l' : Fin Tag.F4.rank, l.val + 1 = l'.val →
      ¬ Commute (xUnit Tag.F4 K l 1) (xUnit Tag.F4 K l' 1) := by
    intro l l' hll'
    rcases hcases l l' hll' with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩
    exacts [xUnit_ncomm_01 (K := K), xUnit_ncomm_12 (K := K), xUnit_ncomm_23 (K := K)]
  intro h
  have hc : Commute (xUnit Tag.F4 K i 1) (xUnit Tag.F4 K j 1) := by
    have hsub := h ⟨xUnit Tag.F4 K i 1, xUnit_mem_adjointGroup i 1⟩
      (xUnit_mem_simplePos i 1) ⟨xUnit Tag.F4 K j 1, xUnit_mem_adjointGroup j 1⟩
      (xUnit_mem_simplePos j 1)
    have hv := congrArg Subtype.val hsub.eq
    change (xUnit Tag.F4 K i 1 * xUnit Tag.F4 K j 1 : ModGL Tag.F4 K) =
      xUnit Tag.F4 K j 1 * xUnit Tag.F4 K i 1 at hv
    exact hv
  rcases hadj with hadj | hadj
  · exact hnc i j hadj hc
  · exact hnc j i hadj hc.symm

end CommuteIf

section Public


public theorem f4_even_simplePos_commute_iff
    {K : Type} [Field K] [CharP K 2] {i j : Fin Tag.F4.rank} (hij : i ≠ j) :
    (∀ x ∈ simplePosSubgroup Tag.F4 K i,
      ∀ y ∈ simplePosSubgroup Tag.F4 K j, Commute x y) ↔
      ¬(i.val + 1 = j.val ∨ j.val + 1 = i.val) := by
  constructor
  · intro h hadj
    exact adjacent_not_commute hadj h
  · intro hna
    exact commute_simplePos_of_nonadjacent hij hna


public theorem f4_even_simple_pair_perm
    {K : Type} [Field K] [CharP K 2]
    {β : MulAut (adjointGroup Tag.F4 K)}
    {π : Equiv.Perm (Fin Tag.F4.rank)}
    (hπ : ∀ i, (simplePosSubgroup Tag.F4 K i).map β.toMonoidHom =
      simplePosSubgroup Tag.F4 K (π i)) :
    π = 1 ∨ π = ReeTag.F4.perm := by
  have hadj : ∀ i j : Fin Tag.F4.rank, i ≠ j →
      ((i.val + 1 = j.val ∨ j.val + 1 = i.val) ↔
        ((π i).val + 1 = (π j).val ∨ (π j).val + 1 = (π i).val)) := by
    intro i j hij
    have htr :
        (∀ x ∈ simplePosSubgroup Tag.F4 K i, ∀ y ∈ simplePosSubgroup Tag.F4 K j, Commute x y) ↔
          (∀ x ∈ simplePosSubgroup Tag.F4 K (π i),
            ∀ y ∈ simplePosSubgroup Tag.F4 K (π j), Commute x y) := by
      constructor
      · intro h x hx y hy
        rw [← hπ i] at hx
        rw [← hπ j] at hy
        obtain ⟨x0, hx0, rfl⟩ := hx
        obtain ⟨y0, hy0, rfl⟩ := hy
        exact (h x0 hx0 y0 hy0).map β.toMonoidHom
      · intro h x hx y hy
        have h1 := h (β x) (hπ i ▸ ⟨x, hx, rfl⟩) (β y) (hπ j ▸ ⟨y, hy, rfl⟩)
        have h2 := h1.map β.symm.toMonoidHom
        simpa using h2
    rw [f4_even_simplePos_commute_iff hij,
      f4_even_simplePos_commute_iff (π.injective.ne hij)] at htr
    exact not_iff_not.1 htr
  have key : ∀ π : Equiv.Perm (Fin Tag.F4.rank),
      (∀ i j : Fin Tag.F4.rank, i ≠ j →
        ((i.val + 1 = j.val ∨ j.val + 1 = i.val) ↔
          ((π i).val + 1 = (π j).val ∨ (π j).val + 1 = (π i).val))) →
      π = 1 ∨ π = Equiv.swap fin0 fin3 * Equiv.swap fin1 fin2 := by
    decide
  have hperm : ReeTag.F4.perm = Equiv.swap fin0 fin3 * Equiv.swap fin1 fin2 := rfl
  rcases key π hadj with h | h
  · exact Or.inl h
  · exact Or.inr (h.trans hperm.symm)


section OriginalPair

variable {K : Type} [Field K]

namespace F4SimplePairExtraction

open CFSG.StandardType.F4ExplicitPos.BruhatUnique
open CFSG.StandardType.F4ExplicitPos.PairStabilizerNative
open CFSG.StandardType.F4ExplicitPos.BruhatNo117
open scoped Pointwise commutatorElement

private theorem f4_commute_xUnit_yUnit_of_ne' {i j : Fin Tag.F4.rank} (hij : i ≠ j) (c d : K) :
    Commute (xUnit Tag.F4 K i c) (yUnit Tag.F4 K j d) := by
  have hne : (Pi.single i 1 : Fin Tag.F4.rank → ℤ) - Pi.single j 1 ≠ 0 := by
    intro h
    have := congrFun h i
    simp [hij] at this
  have hroot : ¬ IsRoot Tag.F4 (Pi.single i 1 - Pi.single j 1) := by
    intro h
    rcases IsRoot.nonneg_or_nonpos h with h | h
    · have := h j
      simp [hij] at this
    · have := h i
      simp [hij] at this
  have h := f4_commute_pinnedX_of_not_isRoot (K := K) (isRoot_single Tag.F4 i)
    (isRoot_neg_single Tag.F4 j) (by simpa [sub_eq_add_neg] using hne)
    (by simpa [sub_eq_add_neg] using hroot) c d
  simpa only [pinnedX_single, pinnedX_neg_single] using h

private theorem f4_mem_borelGroup_of_conj_posUnipotent_le {g : ModGL Tag.F4 K}
    (hg : g ∈ adjointGroup Tag.F4 K)
    (h : ∀ b ∈ borelGroup Tag.F4 K, ∀ b' ∈ borelGroup Tag.F4 K, ∀ w : WeylGroup Tag.F4,
      b * canonicalRep (coxeterSystem Tag.F4) K w * b' = g →
      ∀ u ∈ posUnipotent Tag.F4 K, canonicalRep (coxeterSystem Tag.F4) K w * u *
        (canonicalRep (coxeterSystem Tag.F4) K w)⁻¹ ∈ borelGroup Tag.F4 K) :
    g ∈ borelGroup Tag.F4 K := by
  have hg' : g ∈ ⋃ w, bruhatCell Tag.F4 K w := by
    rw [← f4_adjointGroup_eq_iUnion_bruhatCell]
    exact hg
  obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hg'
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hw
  have hw1 := eq_one_of_canonicalRep_conj_posUnipotent_le (h b hb b' hb' w rfl)
  subst hw1
  rw [canonicalRep_one, mul_one]
  exact mul_mem hb hb'

private theorem f4_borel_self_normalizers :
    adjointGroup Tag.F4 K ⊓
        Subgroup.normalizer (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) =
      borelGroup Tag.F4 K ∧
    adjointGroup Tag.F4 K ⊓
        Subgroup.normalizer (borelGroup Tag.F4 K : Set (ModGL Tag.F4 K)) =
      borelGroup Tag.F4 K := by
  have hBC : borelGroup Tag.F4 K ≤ adjointGroup Tag.F4 K :=
    ((triangular_borel_structure.{0, 0} Tag.F4 K).2.2.2.2.2.2.2.2.2.2.2 K).1
  have hUB : posUnipotent Tag.F4 K ≤ borelGroup Tag.F4 K := le_sup_right
  have hBN : borelGroup Tag.F4 K ≤
      Subgroup.normalizer (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hUB).1
      (triangular_borel_structure.{0, 0} Tag.F4 K).2.2.2.2.2.2.2.2.1
  refine ⟨le_antisymm (fun g hg => ?_) (le_inf hBC hBN),
    le_antisymm (fun g hg => ?_) (le_inf hBC Subgroup.le_normalizer)⟩
  · obtain ⟨hgC, hgN⟩ := Subgroup.mem_inf.1 hg
    refine f4_mem_borelGroup_of_conj_posUnipotent_le hgC fun b hb b' hb' w hgw u hu => hUB ?_
    have hn : canonicalRep (coxeterSystem Tag.F4) K w = b⁻¹ * g * b'⁻¹ := by
      rw [← hgw]
      group
    have hnN : canonicalRep (coxeterSystem Tag.F4) K w ∈
        Subgroup.normalizer (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) := by
      rw [hn]
      exact mul_mem (mul_mem (inv_mem (hBN hb)) hgN) (inv_mem (hBN hb'))
    exact (Subgroup.mem_normalizer_iff.1 hnN u).1 hu
  · obtain ⟨hgC, hgN⟩ := Subgroup.mem_inf.1 hg
    refine f4_mem_borelGroup_of_conj_posUnipotent_le hgC fun b hb b' hb' w hgw u hu => ?_
    have hn : canonicalRep (coxeterSystem Tag.F4) K w = b⁻¹ * g * b'⁻¹ := by
      rw [← hgw]
      group
    have hnN : canonicalRep (coxeterSystem Tag.F4) K w ∈
        Subgroup.normalizer (borelGroup Tag.F4 K : Set (ModGL Tag.F4 K)) := by
      rw [hn]
      exact mul_mem (mul_mem (inv_mem (Subgroup.le_normalizer hb)) hgN)
        (inv_mem (Subgroup.le_normalizer hb'))
    exact (Subgroup.mem_normalizer_iff.1 hnN u).1 (hUB hu)

private theorem f4_oppositeBorel_normalizer :
    adjointGroup Tag.F4 K ⊓
        Subgroup.normalizer (negUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) =
      oppositeBorel Tag.F4 K := by
  obtain ⟨w₀, hmax, -, himage, -⟩ := weyl_longest_element Tag.F4
  obtain ⟨hS, -, -⟩ := canonical_weyl_root_transport Tag.F4 K
  set n₀ := canonicalRep (coxeterSystem Tag.F4) K w₀
  have hn₀ : n₀ ∈ adjointGroup Tag.F4 K := canonicalRep_mem_adjointGroup _ K w₀
  have hU : (posUnipotent Tag.F4 K).map (MulAut.conj n₀).toMonoidHom =
      negUnipotent Tag.F4 K := by
    rw [posUnipotent, hS w₀ {α | IsRoot Tag.F4 α ∧ 0 < height α} fun α hα => hα.1, himage]
    rfl
  have hB : (borelGroup Tag.F4 K).map (MulAut.conj n₀).toMonoidHom =
      oppositeBorel Tag.F4 K :=
    (opposite_Borel_intersection Tag.F4 K w₀ hmax).2.1
  have hC : (adjointGroup Tag.F4 K).map (MulAut.conj n₀).toMonoidHom =
      adjointGroup Tag.F4 K := by
    ext x
    rw [Subgroup.mem_map_equiv]
    constructor
    · intro hx
      have := mul_mem (mul_mem hn₀ hx) (inv_mem hn₀)
      simpa [mul_assoc] using this
    · intro hx
      exact mul_mem (mul_mem (inv_mem hn₀) hx) hn₀
  rw [← hU, ← hB, ← (f4_borel_self_normalizers).1, Subgroup.map_inf_eq _ _ _
    (MulAut.conj n₀).injective, hC, ← Subgroup.map_equiv_normalizer_eq]

private theorem f4_weylElt_mul_mem_parabolicCells {J : Set (Fin Tag.F4.rank)} {j : Fin Tag.F4.rank}
    (hj : j ∈ J) {x : ModGL Tag.F4 K} (hx : x ∈ parabolicCells Tag.F4 K J) :
    weylElt Tag.F4 K j 1 * x ∈ parabolicCells Tag.F4 K J := by
  obtain ⟨w, hw, hx⟩ := mem_parabolicCells.1 hx
  have hsw : simple Tag.F4 j * w ∈ parabolicWeylGroup Tag.F4 J :=
    mul_mem (Subgroup.subset_closure ⟨j, hj, rfl⟩) hw
  have hn : weylElt Tag.F4 K j 1 ∈ bruhatCell Tag.F4 K (simple Tag.F4 j) := by
    rw [← canonicalRep_simple (coxeterSystem Tag.F4) K j]
    exact canonicalRep_mem_bruhatCell _
  have hmem : weylElt Tag.F4 K j 1 * x ∈ bruhatCell Tag.F4 K (simple Tag.F4 j) *
      bruhatCell Tag.F4 K w := Set.mul_mem_mul hn hx
  rcases f4_bruhatCell_simple_mul_subset j w hmem with hmem | hmem
  · exact mem_parabolicCells.2 ⟨simple Tag.F4 j * w, hsw, hmem⟩
  · exact mem_parabolicCells.2 ⟨w, hw, hmem⟩

private theorem f4_parabolicSubgroup_subset_parabolicCells (J : Set (Fin Tag.F4.rank)) :
    (parabolicSubgroup Tag.F4 K J : Set (ModGL Tag.F4 K)) ⊆ parabolicCells Tag.F4 K J := by
  let M : Subgroup (ModGL Tag.F4 K) :=
    { carrier := {g | (∀ x ∈ parabolicCells Tag.F4 K J, g * x ∈ parabolicCells Tag.F4 K J) ∧
        ∀ x ∈ parabolicCells Tag.F4 K J, g⁻¹ * x ∈ parabolicCells Tag.F4 K J}
      one_mem' := ⟨fun x hx => by rwa [one_mul], fun x hx => by rwa [inv_one, one_mul]⟩
      mul_mem' := fun {a b} ha hb => ⟨fun x hx => by
          rw [mul_assoc]
          exact ha.1 _ (hb.1 x hx), fun x hx => by
          rw [mul_inv_rev, mul_assoc]
          exact hb.2 _ (ha.2 x hx)⟩
      inv_mem' := fun {a} ha => ⟨ha.2, fun x hx => by rw [inv_inv]; exact ha.1 x hx⟩ }
  have hBM : borelGroup Tag.F4 K ≤ M := fun b hb =>
    ⟨fun x hx => borel_mul_mem_parabolicCells hb hx,
      fun x hx => borel_mul_mem_parabolicCells (inv_mem hb) hx⟩
  have hnM : ∀ j ∈ J, weylElt Tag.F4 K j 1 ∈ M := fun j hj => by
    refine ⟨fun x hx => f4_weylElt_mul_mem_parabolicCells hj hx, fun x hx => ?_⟩
    have hsq := weylElt_one_sq (τ := Tag.F4) (R := K) j
    have e : (weylElt Tag.F4 K j 1)⁻¹ =
        weylElt Tag.F4 K j 1 * (torusElt Tag.F4 K j (-1))⁻¹ := by
      rw [← hsq, sq, mul_inv_rev, mul_inv_cancel_left]
    have hd : (torusElt Tag.F4 K j (-1))⁻¹ ∈ borelGroup Tag.F4 K :=
      inv_mem (Subgroup.mem_sup_left (torusElt_mem_torusGroup j (-1)))
    rw [e, mul_assoc]
    exact f4_weylElt_mul_mem_parabolicCells hj (borel_mul_mem_parabolicCells hd hx)
  have hle : parabolicSubgroup Tag.F4 K J ≤ M :=
    sup_le hBM ((Subgroup.closure_le _).2 fun _ ⟨j, hj, he⟩ => he ▸ hnM j hj)
  intro g hg
  have h1 : (1 : ModGL Tag.F4 K) ∈ parabolicCells Tag.F4 K J :=
    mem_parabolicCells.2 ⟨1, one_mem _, one_mem_bruhatCell_one⟩
  simpa using (hle hg).1 1 h1

private theorem f4_parabolicSubgroup_eq_parabolicCells (J : Set (Fin Tag.F4.rank)) :
    (parabolicSubgroup Tag.F4 K J : Set (ModGL Tag.F4 K)) = parabolicCells Tag.F4 K J := by
  refine Set.Subset.antisymm (f4_parabolicSubgroup_subset_parabolicCells J) fun x hx => ?_
  obtain ⟨w, hw, hx⟩ := mem_parabolicCells.1 hx
  exact bruhatCell_subset_parabolicSubgroup hw hx

private theorem f4_weylElt_mem_parabolicSubgroup_iff {J : Set (Fin Tag.F4.rank)}
    {i : Fin Tag.F4.rank} :
    weylElt Tag.F4 K i 1 ∈ parabolicSubgroup Tag.F4 K J ↔ i ∈ J := by
  refine ⟨fun h => ?_, weylElt_mem_parabolicSubgroup⟩
  have h' : weylElt Tag.F4 K i 1 ∈ parabolicCells Tag.F4 K J := by
    rw [← f4_parabolicSubgroup_eq_parabolicCells]
    exact h
  obtain ⟨w, hw, hx⟩ := mem_parabolicCells.1 h'
  have hn : weylElt Tag.F4 K i 1 ∈ bruhatCell Tag.F4 K (simple Tag.F4 i) := by
    rw [← canonicalRep_simple (coxeterSystem Tag.F4) K i]
    exact canonicalRep_mem_bruhatCell _
  by_cases hwi : w = simple Tag.F4 i
  · rw [hwi] at hw
    exact simple_mem_parabolicWeylGroup_iff.1 hw
  · exact absurd hn (Set.disjoint_left.1 (f4_disjoint_bruhatCell hwi) hx)

private theorem f4_standard_parabolic_cells_basic :
    (∀ J : Set (Fin Tag.F4.rank), (parabolicSubgroup Tag.F4 K J : Set (ModGL Tag.F4 K)) =
      ⋃ w ∈ parabolicWeylGroup Tag.F4 J, bruhatCell Tag.F4 K w) ∧
    (∀ w w' : WeylGroup Tag.F4, w ≠ w' →
      Disjoint (bruhatCell Tag.F4 K w) (bruhatCell Tag.F4 K w')) ∧
    (∀ (J : Set (Fin Tag.F4.rank)) (i : Fin Tag.F4.rank),
      weylElt Tag.F4 K i 1 ∈ parabolicSubgroup Tag.F4 K J ↔ i ∈ J) ∧
    (∀ J J' : Set (Fin Tag.F4.rank),
      parabolicSubgroup Tag.F4 K J ≤ parabolicSubgroup Tag.F4 K J' ↔ J ⊆ J') ∧
    parabolicSubgroup Tag.F4 K ∅ = borelGroup Tag.F4 K ∧
    parabolicSubgroup Tag.F4 K Set.univ = adjointGroup Tag.F4 K := by
  refine ⟨fun J => f4_parabolicSubgroup_eq_parabolicCells J,
    fun w w' h => f4_disjoint_bruhatCell h,
    fun J i => f4_weylElt_mem_parabolicSubgroup_iff,
    fun J J' => ⟨fun h j hj => ?_, fun h => ?_⟩, ?_, ?_⟩
  · exact f4_weylElt_mem_parabolicSubgroup_iff.1
      (h (weylElt_mem_parabolicSubgroup hj))
  · exact sup_le_sup_left (Subgroup.closure_mono (Set.image_mono h)) _
  · simp [parabolicSubgroup]
  · rw [(borel_weyl_generation Tag.F4 K).1, parabolicSubgroup, Set.image_univ]

private theorem f4_parabolicSubgroup_le_parabolicSubgroup_iff {J J' : Set (Fin Tag.F4.rank)} :
    parabolicSubgroup Tag.F4 K J ≤ parabolicSubgroup Tag.F4 K J' ↔ J ⊆ J' :=
  (f4_standard_parabolic_cells_basic (K := K)).2.2.2.1 J J'

private theorem f4_parabolicSubgroup_injective :
    Function.Injective (parabolicSubgroup Tag.F4 K) :=
  fun _ _ h => Set.Subset.antisymm
    (f4_parabolicSubgroup_le_parabolicSubgroup_iff.1 h.le)
    (f4_parabolicSubgroup_le_parabolicSubgroup_iff.1 h.ge)

private theorem f4_parabolicSubgroup_empty :
    parabolicSubgroup Tag.F4 K ∅ = borelGroup Tag.F4 K :=
  (f4_standard_parabolic_cells_basic (K := K)).2.2.2.2.1

private theorem f4_borelGroup_lt_parabolicSubgroup {J : Set (Fin Tag.F4.rank)} (hJ : J.Nonempty) :
    borelGroup Tag.F4 K < parabolicSubgroup Tag.F4 K J := by
  refine lt_of_le_of_ne (borelGroup_le_parabolicSubgroup J) fun h => ?_
  rw [← f4_parabolicSubgroup_empty] at h
  exact hJ.ne_empty (f4_parabolicSubgroup_injective h).symm

private theorem f4_nonempty_of_borelGroup_lt {J : Set (Fin Tag.F4.rank)}
    (h : borelGroup Tag.F4 K < parabolicSubgroup Tag.F4 K J) : J.Nonempty := by
  rw [Set.nonempty_iff_ne_empty]
  rintro rfl
  rw [f4_parabolicSubgroup_empty] at h
  exact lt_irrefl _ h

private theorem f4_eq_parabolicSubgroup_of_borelGroup_le {A : Subgroup (ModGL Tag.F4 K)}
    (hB : borelGroup Tag.F4 K ≤ A) (hA : A ≤ adjointGroup Tag.F4 K) :
    A = parabolicSubgroup Tag.F4 K {i | weylElt Tag.F4 K i 1 ∈ A} := by
  refine le_antisymm (fun g hg => ?_) (sup_le hB ((Subgroup.closure_le _).2 ?_))
  · have hg' : g ∈ ⋃ w, bruhatCell Tag.F4 K w := by
      rw [← f4_adjointGroup_eq_iUnion_bruhatCell]
      exact hA hg
    obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hg'
    obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hw
    have hn : canonicalRep (coxeterSystem Tag.F4) K w ∈ A := by
      have := mul_mem (mul_mem (inv_mem (hB hb)) hg) (inv_mem (hB hb'))
      simpa [mul_assoc] using this
    obtain ⟨ω, hω, rfl⟩ := (coxeterSystem Tag.F4).exists_isReduced w
    have hconj : (borelGroup Tag.F4 K).map (MulAut.conj
        (canonicalRep (coxeterSystem Tag.F4) K
          ((coxeterSystem Tag.F4).wordProd ω))).toMonoidHom ≤ A := by
      rintro _ ⟨x, hx, rfl⟩
      exact mul_mem (mul_mem hn (hB hx)) (inv_mem hn)
    have hletters := reduced_word_borel_extraction Tag.F4 K A hB ω hω hconj
    have hwJ := wordProd_mem_parabolicWeylGroup
      (J := {i | weylElt Tag.F4 K i 1 ∈ A}) hletters
    exact bruhatCell_subset_parabolicSubgroup hwJ hw
  · rintro _ ⟨i, hi, rfl⟩
    exact hi

private theorem f4_borel_overgroup_classification :
    (∀ A : Subgroup (ModGL Tag.F4 K), borelGroup Tag.F4 K ≤ A →
      A ≤ adjointGroup Tag.F4 K →
      A = parabolicSubgroup Tag.F4 K {i | weylElt Tag.F4 K i 1 ∈ A}) ∧
    ∀ A : Subgroup (ModGL Tag.F4 K), borelGroup Tag.F4 K ≤ A →
      A ≤ adjointGroup Tag.F4 K →
      ∃! J : Set (Fin Tag.F4.rank), A = parabolicSubgroup Tag.F4 K J := by
  refine ⟨fun A hB hA => f4_eq_parabolicSubgroup_of_borelGroup_le hB hA,
    fun A hB hA => ⟨_, f4_eq_parabolicSubgroup_of_borelGroup_le hB hA, fun J hJ => ?_⟩⟩
  ext i
  simp only [Set.mem_ofPred_eq, hJ, f4_weylElt_mem_parabolicSubgroup_iff]

private theorem f4_borelGroup_covBy_iff {A : Subgroup (ModGL Tag.F4 K)}
    (hA : A ≤ adjointGroup Tag.F4 K) :
    borelGroup Tag.F4 K ⋖ A ↔ ∃ i, A = parabolicSubgroup Tag.F4 K {i} := by
  have hclass := (f4_borel_overgroup_classification (K := K)).2
  constructor
  · rintro ⟨hlt, hmin⟩
    obtain ⟨J, hJ, -⟩ := hclass A hlt.le hA
    obtain ⟨i, hi⟩ := f4_nonempty_of_borelGroup_lt (hJ ▸ hlt)
    refine ⟨i, ?_⟩
    have hle : parabolicSubgroup Tag.F4 K {i} ≤ A := hJ ▸
      f4_parabolicSubgroup_le_parabolicSubgroup_iff.2 (Set.singleton_subset_iff.2 hi)
    by_contra hne
    exact hmin (f4_borelGroup_lt_parabolicSubgroup (Set.singleton_nonempty i))
      (lt_of_le_of_ne hle fun h => hne h.symm)
  · rintro ⟨i, rfl⟩
    refine ⟨f4_borelGroup_lt_parabolicSubgroup (Set.singleton_nonempty i),
      fun A' hBA' hA'P => ?_⟩
    obtain ⟨J', hJ', -⟩ := hclass A' hBA'.le (hA'P.le.trans hA)
    have hsub : J' ⊆ {i} :=
      f4_parabolicSubgroup_le_parabolicSubgroup_iff.1 (hJ' ▸ hA'P.le)
    obtain ⟨j, hj⟩ := f4_nonempty_of_borelGroup_lt (hJ' ▸ hBA')
    have hJ'i : J' = {i} := Set.Subset.antisymm hsub (Set.singleton_subset_iff.2 (by
      have := hsub hj
      rw [Set.mem_singleton_iff] at this
      exact this ▸ hj))
    rw [hJ', hJ'i] at hA'P
    exact lt_irrefl _ hA'P

private theorem f4_parabolicSubgroup_singleton_inf_negUnipotent (i : Fin Tag.F4.rank) :
    parabolicSubgroup Tag.F4 K {i} ⊓ negUnipotent Tag.F4 K =
      rootSubgroup Tag.F4 K (-Pi.single i 1) := by
  refine le_antisymm (fun v hv => ?_) fun v hv => ?_
  · obtain ⟨hvP, hvV⟩ := Subgroup.mem_inf.1 hv
    rw [← SetLike.mem_coe, coe_rootSubgroup_neg_single]
    have hvP' : v ∈ (parabolicSubgroup Tag.F4 K {i} : Set (ModGL Tag.F4 K)) := hvP
    rw [(f4_standard_parabolic_cells_basic (K := K)).1] at hvP'
    obtain ⟨w, hw, hvw⟩ := Set.mem_iUnion₂.1 hvP'
    rcases mem_parabolicWeylGroup_singleton hw with rfl | rfl
    · obtain ⟨b, hb, b', hb', hbb⟩ := mem_bruhatCell.1 hvw
      rw [canonicalRep_one, mul_one] at hbb
      have hvB : v ∈ borelGroup Tag.F4 K := hbb ▸ mul_mem hb hb'
      have : v ∈ borelGroup Tag.F4 K ⊓ negUnipotent Tag.F4 K := Subgroup.mem_inf.2 ⟨hvB, hvV⟩
      rw [borelGroup_inf_negUnipotent, Subgroup.mem_bot] at this
      exact ⟨0, by rw [yUnit_zero, this]⟩
    · obtain ⟨⟨b, u⟩, ⟨hb, hu⟩, rfl⟩ :=
        (f4_bijOn_bruhatCell (K := K) (simple Tag.F4 i)).surjOn hvw
      rw [inversionSet_simple, rootSpan_singleton, coe_rootSubgroup_single] at hu
      obtain ⟨c, rfl⟩ := hu
      simp only [canonicalRep_simple] at hvV ⊢
      by_cases hc : c = 0
      · rw [hc, xUnit_zero, mul_one] at hvV
        exact absurd hvV (mul_weylElt_not_mem_negUnipotent i hb)
      · obtain ⟨b', hb', hb'eq⟩ := (simple_rank_one_bruhat_identity Tag.F4 K).2 K i c hc
        rw [mul_assoc, hb'eq, ← mul_assoc] at hvV ⊢
        have hbb : b * b' ∈ borelGroup Tag.F4 K ⊓ negUnipotent Tag.F4 K := by
          refine Subgroup.mem_inf.2 ⟨mul_mem hb hb', ?_⟩
          have := mul_mem hvV (inv_mem (yUnit_mem_negUnipotent (K := K) i c⁻¹))
          rwa [mul_inv_cancel_right] at this
        rw [borelGroup_inf_negUnipotent, Subgroup.mem_bot] at hbb
        exact ⟨c⁻¹, by rw [hbb, one_mul]⟩
  · rw [← SetLike.mem_coe, coe_rootSubgroup_neg_single] at hv
    obtain ⟨c, rfl⟩ := hv
    exact Subgroup.mem_inf.2 ⟨yUnit_mem_parabolicSubgroup i c, yUnit_mem_negUnipotent i c⟩

private theorem f4_parabolicSubgroup_singleton_eq (i : Fin Tag.F4.rank) :
    parabolicSubgroup Tag.F4 K {i} = borelGroup Tag.F4 K ⊔
      rootSubgroup Tag.F4 K (-Pi.single i 1) := by
  refine le_antisymm (sup_le le_sup_left ((Subgroup.closure_le _).2 ?_))
    (sup_le (borelGroup_le_parabolicSubgroup _) ?_)
  · rintro _ ⟨j, hj, rfl⟩
    rw [Set.mem_singleton_iff] at hj
    subst hj
    change weylElt Tag.F4 K j 1 ∈ _
    rw [weylElt_eq_yUnit_mul]
    have hy : yUnit Tag.F4 K j (-1) ∈ borelGroup Tag.F4 K ⊔
        rootSubgroup Tag.F4 K (-Pi.single j 1) :=
      Subgroup.mem_sup_right (by
        rw [← SetLike.mem_coe, coe_rootSubgroup_neg_single]
        exact ⟨_, rfl⟩)
    exact mul_mem (mul_mem hy (Subgroup.mem_sup_left (xUnit_mem_borelGroup j 1))) hy
  · rw [← f4_parabolicSubgroup_singleton_inf_negUnipotent]
    exact inf_le_left

private theorem f4_exceptional_ordinary_minimal_Borel_intersections :
    (∀ A : Subgroup (ModGL Tag.F4 K), A ≤ adjointGroup Tag.F4 K →
      (borelGroup Tag.F4 K ⋖ A ↔ ∃ i, A = parabolicSubgroup Tag.F4 K {i})) ∧
    Function.Injective (fun i : Fin Tag.F4.rank => parabolicSubgroup Tag.F4 K {i}) ∧
    (∀ i, ((parabolicSubgroup Tag.F4 K {i} ⊓ negUnipotent Tag.F4 K : Subgroup (ModGL Tag.F4 K)) :
      Set (ModGL Tag.F4 K)) = Set.range (yUnit Tag.F4 K i)) ∧
    (∀ A : Subgroup (ModGL Tag.F4 K), A ≤ adjointGroup Tag.F4 K →
      (oppositeBorel Tag.F4 K ⋖ A ↔ ∃ i, A = oppositeMinimalParabolic Tag.F4 K i)) ∧
    Function.Injective (oppositeMinimalParabolic Tag.F4 K) ∧
    ∀ i, ((oppositeMinimalParabolic Tag.F4 K i ⊓ posUnipotent Tag.F4 K :
      Subgroup (ModGL Tag.F4 K)) : Set (ModGL Tag.F4 K)) = Set.range (xUnit Tag.F4 K i) := by
  have hPinj : Function.Injective (fun i : Fin Tag.F4.rank => parabolicSubgroup Tag.F4 K {i}) :=
    fun i j h => Set.singleton_injective (f4_parabolicSubgroup_injective h)
  obtain ⟨n₀, δ, hn₀, hδδ, hB, hV, hY⟩ := exists_opposite_data Tag.F4 K
  set φ : ModGL Tag.F4 K →* ModGL Tag.F4 K := (MulAut.conj n₀).toMonoidHom with hφ
  have hφinj : Function.Injective φ := (MulAut.conj n₀).injective
  have hφsurj : Function.Surjective φ := (MulAut.conj n₀).surjective
  have hP : ∀ i, (parabolicSubgroup Tag.F4 K {i}).map φ =
      oppositeMinimalParabolic Tag.F4 K (δ i) := fun i => by
    rw [f4_parabolicSubgroup_singleton_eq, Subgroup.map_sup, hB, hY,
      oppositeMinimalParabolic, rootSubgroup_single_eq_closure]
  have hQ : ∀ j, oppositeMinimalParabolic Tag.F4 K j =
      (parabolicSubgroup Tag.F4 K {δ j}).map φ :=
    fun j => by rw [hP, hδδ]
  refine ⟨fun A hA => f4_borelGroup_covBy_iff hA, hPinj, fun i => ?_, fun A hA => ?_,
    fun j k h => ?_, fun j => ?_⟩
  · rw [f4_parabolicSubgroup_singleton_inf_negUnipotent, coe_rootSubgroup_neg_single]
  · have hAc : (A.comap φ).map φ = A :=
      Subgroup.map_comap_eq_self_of_surjective hφsurj A
    have hAcC : A.comap φ ≤ adjointGroup Tag.F4 K := fun x hx => by
      have h1 : n₀ * x * n₀⁻¹ ∈ adjointGroup Tag.F4 K := hA hx
      have h2 := mul_mem (mul_mem (inv_mem hn₀) h1) hn₀
      simpa [mul_assoc] using h2
    rw [← hB, ← hAc, covBy_map_conj_iff, f4_borelGroup_covBy_iff hAcC]
    constructor
    · rintro ⟨i, hi⟩
      exact ⟨δ i, by rw [hi, hP]⟩
    · rintro ⟨j, hj⟩
      refine ⟨δ j, Subgroup.map_injective hφinj ?_⟩
      rw [hj, hQ]
  · rw [hQ, hQ] at h
    have := hPinj (Subgroup.map_injective hφinj h)
    rw [← hδδ j, ← hδδ k]
    exact congrArg δ this
  · rw [hQ, ← hV, ← Subgroup.map_inf_eq _ _ φ hφinj,
      f4_parabolicSubgroup_singleton_inf_negUnipotent, hY, hδδ, coe_rootSubgroup_single]


end F4SimplePairExtraction

open F4SimplePairExtraction

public theorem f4_exists_perm_map_simple {β : MulAut (adjointGroup Tag.F4 K)}
    (hβ : β ∈ unipotentPairAut Tag.F4 K) :
    ∃ π : Equiv.Perm (Fin Tag.F4.rank), ∀ i,
      (simplePosSubgroup Tag.F4 K i).map β.toMonoidHom = simplePosSubgroup Tag.F4 K (π i) ∧
      (simpleNegSubgroup Tag.F4 K i).map β.toMonoidHom = simpleNegSubgroup Tag.F4 K (π i) := by
  obtain ⟨hcov, hPinj, hPV, hcov', -, hQU⟩ :=
    f4_exceptional_ordinary_minimal_Borel_intersections (K := K)
  obtain ⟨π, hπ⟩ := exists_perm_map_eq (G := ModGL Tag.F4 K) (C := adjointGroup Tag.F4 K)
    (U := posUnipotent Tag.F4 K) (V := negUnipotent Tag.F4 K) (B := borelGroup Tag.F4 K)
    (B' := oppositeBorel Tag.F4 K) (P := fun i => parabolicSubgroup Tag.F4 K {i})
    (Q := oppositeMinimalParabolic Tag.F4 K) (X := fun i => rootSubgroup Tag.F4 K (Pi.single i 1))
    (Y := fun i => rootSubgroup Tag.F4 K (-Pi.single i 1)) borelGroup_le_adjointGroup'
    oppositeBorel_le_adjointGroup (fun i => parabolicSubgroup_le_adjointGroup Tag.F4 K {i})
    oppositeMinimalParabolic_le_adjointGroup posUnipotent_le_adjointGroup
    negUnipotent_le_adjointGroup (fun i => rootSubgroup_le_adjointGroup _)
    (fun i => rootSubgroup_le_adjointGroup _) hcov hcov' hPinj
    (f4_borel_self_normalizers (K := K)).1
    (f4_oppositeBorel_normalizer (K := K))
    (fun i => SetLike.coe_injective ((hPV i).trans (coe_rootSubgroup_neg_single i).symm))
    (fun i => SetLike.coe_injective ((hQU i).trans (coe_rootSubgroup_single i).symm))
    (fun a b hab x hx y hy => by
      rw [← SetLike.mem_coe, coe_rootSubgroup_single] at hx
      rw [← SetLike.mem_coe, coe_rootSubgroup_neg_single] at hy
      obtain ⟨c, rfl⟩ := hx
      obtain ⟨d, rfl⟩ := hy
      exact f4_commute_xUnit_yUnit_of_ne' hab c d)
    (fun a => ⟨_, mem_rootSubgroup.2 ⟨1, by rw [pinnedX_single]⟩, _,
      mem_rootSubgroup.2 ⟨1, by rw [pinnedX_neg_single]⟩, not_commute_xUnit_yUnit a⟩) hβ.1 hβ.2
  refine ⟨π, fun i => ?_⟩
  have := hπ i
  simp only [subgroupOf_rootSubgroup_single, subgroupOf_rootSubgroup_neg_single] at this
  exact this


open CFSG.StandardType.F4ExplicitPos.BruhatUnique
open CFSG.StandardType.F4ExplicitPos.BruhatNo117
open CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
open scoped Pointwise

private theorem f4_card_negUnipotent {w₀ : WeylGroup Tag.F4}
    (hw₀ : ∀ w, (coxeterSystem Tag.F4).length w ≤ (coxeterSystem Tag.F4).length w₀) :
    Nat.card (negUnipotent Tag.F4 K) =
      Nat.card K ^ {α : Fin Tag.F4.rank → ℤ | IsRoot Tag.F4 α ∧ 0 < height α}.ncard := by
  rw [← map_conj_canonicalRep_longest (K := K) hw₀,
    Subgroup.card_map_of_injective (MulAut.conj _).injective,
    f4_card_posUnipotent]

private theorem f4_isPGroup_and_not_dvd_index [Finite K] (p : ℕ) [Fact p.Prime] [CharP K p]
    {X : Subgroup (ModGL Tag.F4 K)} (hXC : X ≤ adjointGroup Tag.F4 K)
    (hX : Nat.card X =
      Nat.card K ^ {α : Fin Tag.F4.rank → ℤ | IsRoot Tag.F4 α ∧ 0 < height α}.ncard) :
    IsPGroup p (X.subgroupOf (adjointGroup Tag.F4 K)) ∧
      ¬ p ∣ (X.subgroupOf (adjointGroup Tag.F4 K)).index := by
  have : Fintype K := Fintype.ofFinite K
  have := finite_modGL (τ := Tag.F4) (K := K)
  obtain ⟨n, -, hcard⟩ := FiniteField.card K p
  have hqcard : Nat.card K = p ^ (n : ℕ) := by rw [Nat.card_eq_fintype_card, hcard]
  set N := {α : Fin Tag.F4.rank → ℤ | IsRoot Tag.F4 α ∧ 0 < height α}.ncard
  have hXs : Nat.card (X.subgroupOf (adjointGroup Tag.F4 K)) = Nat.card K ^ N := by
    rw [card_subgroupOf_of_le hXC, hX]
  refine ⟨IsPGroup.of_card (n := (n : ℕ) * N) (by rw [hXs, hqcard, ← pow_mul]),
    fun hdvd => ?_⟩
  have hmul := Subgroup.card_mul_index (X.subgroupOf (adjointGroup Tag.F4 K))
  rw [hXs, f4_card_adjointGroup, mul_comm (Nat.card (torusGroup Tag.F4 K)),
    mul_assoc] at hmul
  have hpos : 0 < Nat.card K ^ N := pow_pos Nat.card_pos N
  have hidx := Nat.eq_of_mul_eq_mul_left hpos hmul
  rw [hidx] at hdvd
  rcases (Nat.Prime.dvd_mul Fact.out).1 hdvd with h | h
  · exact not_dvd_card_torusGroup p h
  · exact not_dvd_sum_length p h

public theorem f4_exists_conj_mul_unipotentPair [Finite K] (p : ℕ) [Fact p.Prime] [CharP K p]
    (w₀ : WeylGroup Tag.F4)
    (hw₀ : ∀ w, (coxeterSystem Tag.F4).length w ≤ (coxeterSystem Tag.F4).length w₀)
    (α : MulAut (adjointGroup Tag.F4 K)) :
    ∃ (c : adjointGroup Tag.F4 K) (β : MulAut (adjointGroup Tag.F4 K)),
      β ∈ unipotentPairAut Tag.F4 K ∧ α = MulAut.conj c * β := by
  have hBC : borelGroup Tag.F4 K ≤ adjointGroup Tag.F4 K :=
    ((triangular_borel_structure.{0, 0} Tag.F4 K).2.2.2.2.2.2.2.2.2.2.2 K).1
  have hUC : posUnipotent Tag.F4 K ≤ adjointGroup Tag.F4 K := le_trans le_sup_right hBC
  have hn₀ := canonicalRep_mem_adjointGroup (coxeterSystem Tag.F4) K w₀
  have hVC : negUnipotent Tag.F4 K ≤ adjointGroup Tag.F4 K := by
    rw [← map_conj_canonicalRep_longest (K := K) hw₀]
    rintro _ ⟨u, hu, rfl⟩
    exact mul_mem (mul_mem hn₀ (hUC hu)) (inv_mem hn₀)
  obtain ⟨hUp, hUi⟩ := f4_isPGroup_and_not_dvd_index (K := K) p hUC
    (f4_card_posUnipotent (K := K))
  obtain ⟨hVp, hVi⟩ := f4_isPGroup_and_not_dvd_index (K := K) p hVC
    (f4_card_negUnipotent (K := K) hw₀)
  have hPU := IsPGroup.toSylow_coe hUp hUi
  have hPV := IsPGroup.toSylow_coe hVp hVi
  set PU : Sylow p (adjointGroup Tag.F4 K) := hUp.toSylow hUi
  set PV : Sylow p (adjointGroup Tag.F4 K) := hVp.toSylow hVi
  set UC := (posUnipotent Tag.F4 K).subgroupOf (adjointGroup Tag.F4 K) with hUCdef
  set VC := (negUnipotent Tag.F4 K).subgroupOf (adjointGroup Tag.F4 K) with hVCdef
  have hUV : UC ⊓ VC = ⊥ := by
    refine eq_bot_iff.2 fun x hx => ?_
    have h : (x : ModGL Tag.F4 K) ∈ posUnipotent Tag.F4 K ⊓ negUnipotent Tag.F4 K :=
      Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 hx).1, (Subgroup.mem_inf.1 hx).2⟩
    rw [posUnipotent_inf_negUnipotent, Subgroup.mem_bot] at h
    exact Subgroup.mem_bot.2 (Subtype.ext h)
  have hkey : ∀ S : Sylow p (adjointGroup Tag.F4 K), UC ⊓ S = ⊥ →
      ∃ u ∈ UC, (S : Subgroup (adjointGroup Tag.F4 K)) =
        VC.map (MulAut.conj u).toMonoidHom := by
    intro S hS
    obtain ⟨c, hc⟩ := MulAction.exists_smul_eq (adjointGroup Tag.F4 K) PU S
    have hSc : (S : Subgroup (adjointGroup Tag.F4 K)) =
        UC.map (MulAut.conj c).toMonoidHom := by
      rw [← hc, coe_smul_sylow_eq_map, hPU]
    rw [hSc, map_conj_subgroupOf hUC] at hS ⊢
    have hamb : posUnipotent Tag.F4 K ⊓
        (posUnipotent Tag.F4 K).map (MulAut.conj (c : ModGL Tag.F4 K)).toMonoidHom = ⊥ := by
      refine eq_bot_iff.2 fun x hx => ?_
      have hxC : x ∈ adjointGroup Tag.F4 K := hUC (Subgroup.mem_inf.1 hx).1
      have h : (⟨x, hxC⟩ : adjointGroup Tag.F4 K) ∈ UC ⊓ ((posUnipotent Tag.F4 K).map
          (MulAut.conj (c : ModGL Tag.F4 K)).toMonoidHom).subgroupOf (adjointGroup Tag.F4 K) :=
        Subgroup.mem_inf.2 ⟨(Subgroup.mem_inf.1 hx).1, (Subgroup.mem_inf.1 hx).2⟩
      rw [hS, Subgroup.mem_bot] at h
      exact Subgroup.mem_bot.2 (congrArg Subtype.val h)
    have hcell : (c : ModGL Tag.F4 K) ∈ ⋃ w, bruhatCell Tag.F4 K w := by
      rw [← f4_adjointGroup_eq_iUnion_bruhatCell]
      exact c.2
    obtain ⟨w, hcw⟩ := Set.mem_iUnion.1 hcell
    obtain rfl := (posUnipotent_inf_map_conj_eq_bot_iff (K := K) hw₀ hcw).1 hamb
    obtain ⟨b, hb, b', hb', hbb⟩ := mem_bruhatCell.1 hcw
    have hb'' : b ∈ (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) *
        (torusGroup Tag.F4 K : Set _) := by
      rw [← (triangular_borel_structure.{0, 0} Tag.F4 K).2.2.2.2.2.1]
      exact hb
    obtain ⟨u, hu, h, hh, rfl⟩ := hb''
    have hmapc : (posUnipotent Tag.F4 K).map (MulAut.conj (c : ModGL Tag.F4 K)).toMonoidHom =
        (negUnipotent Tag.F4 K).map (MulAut.conj u).toMonoidHom := by
      rw [← hbb, map_conj_mul, map_conj_mul, map_conj_posUnipotent_of_mem_borelGroup hb',
        map_conj_canonicalRep_longest hw₀, map_conj_mul,
        CFSG.LieType.Chevalley.map_conj_eq_of_mem_normalizer (torusGroup_le_normalizer_negUnipotent hh)]
    refine ⟨⟨u, hUC hu⟩, hu, ?_⟩
    rw [hmapc, map_conj_subgroupOf hVC]
  have hkey' : ∀ S : Sylow p (adjointGroup Tag.F4 K),
      (∃ u ∈ UC, (S : Subgroup (adjointGroup Tag.F4 K)) =
        VC.map (MulAut.conj u).toMonoidHom) → UC ⊓ S = ⊥ := by
    rintro S ⟨u, hu, hS⟩
    rw [hS, ← map_conj_self hu, ← Subgroup.map_inf_eq _ _ _ (MulAut.conj u).injective, hUV,
      Subgroup.map_bot]
  obtain ⟨c, hc⟩ := MulAction.exists_smul_eq (adjointGroup Tag.F4 K) PU (α • PU)
  have hαU : UC.map α.toMonoidHom = UC.map (MulAut.conj c).toMonoidHom := by
    rw [← hPU, ← coe_mulAut_smul_sylow, ← coe_smul_sylow_eq_map, hc]
  set α₁ := (MulAut.conj c)⁻¹ * α with hα₁
  have hα₁U : UC.map α₁.toMonoidHom = UC := by
    rw [map_mulAut_mul, hαU, ← map_mulAut_mul, inv_mul_cancel, map_mulAut_one]
  have hS : UC ⊓ ((α₁ • PV : Sylow p (adjointGroup Tag.F4 K)) :
      Subgroup (adjointGroup Tag.F4 K)) = ⊥ := by
    rw [coe_mulAut_smul_sylow, hPV, ← hα₁U, ← Subgroup.map_inf_eq _ _ _ α₁.injective, hUV,
      Subgroup.map_bot]
  obtain ⟨u, hu, hu'⟩ := hkey _ hS
  rw [coe_mulAut_smul_sylow, hPV] at hu'
  refine ⟨c * u, (MulAut.conj u)⁻¹ * α₁, ⟨?_, ?_⟩, ?_⟩
  · rw [map_mulAut_mul, hα₁U, ← map_inv, map_conj_self (inv_mem hu)]
  · rw [map_mulAut_mul, hu', ← map_mulAut_mul, inv_mul_cancel, map_mulAut_one]
  · rw [hα₁, map_mul]
    group


end OriginalPair

end Public


end CFSG.LieType.Chevalley
