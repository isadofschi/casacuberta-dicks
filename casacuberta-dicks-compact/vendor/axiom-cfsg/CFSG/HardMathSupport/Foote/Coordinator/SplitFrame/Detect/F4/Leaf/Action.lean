/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/HardMathSupport/Foote/Coordinator/SplitFrame/Detect/F4/Leaf/Action.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroups
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
public import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.CharacterTheory.Semidihedral.SemilinearOuterQuotient
public import CFSG.CharacterTheory.Semidihedral.Subgroups
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupActions.ExchangeMatsumoto
public import CFSG.GroupTheory.LocalCores.Layer
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.F4.LAData
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.F4.RootData
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.CoordSpec
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.Coordinates
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Detect.Heis.Opposite
public import CFSG.HardMathSupport.Timmesfeld.LangTorus.InnerSmallF4Const
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupGL
public import CFSG.LieType.AlgebraicGroups.ConstructibleSubgroupIdeal
public import CFSG.LieType.AlgebraicGroups.ConvolutionPoints
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramComorphism
public import CFSG.LieType.AlgebraicGroups.FrobeniusDiagramRealized
public import CFSG.LieType.AlgebraicGroups.GLCoordBialgebra
public import CFSG.LieType.AlgebraicGroups.GLCoordDomain
public import CFSG.LieType.AlgebraicGroups.GLCoordHopf
public import CFSG.LieType.AlgebraicGroups.HopfTensorPoints
public import CFSG.LieType.AlgebraicGroups.TangentSpace
public import CFSG.LieType.AlgebraicGroups.TorusAffineDomain
public import CFSG.LieType.BorelTits.Families
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.ParabolicRootFactorData
public import CFSG.LieType.Chevalley.RootCommutatorPairs
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.RootWeightStabilizersGrading
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOne
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CentralExt.PerfectCover
public import CFSG.LieType.Steinberg.CentralExt.SUThree
public import CFSG.LieType.Steinberg.CentralExt.UnitaryThreeLift
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.BruhatExtras
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.Unitary.Extras.Basic
public import CFSG.LieType.Universal.Unitary.Extras.RankOne
public import CFSG.LieType.Universal.Unitary.Extras.Torus
public import CFSG.LieType.Universal.Unitary.Extras.Unipotent
public import CFSG.LieType.Universal.Unitary.Roots.Generation
public import CFSG.LieType.Universal.Unitary.Roots.Levels
public import CFSG.LieType.Universal.Unitary.Roots.Monomial
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.SeitzReduction.LongRootPairsRoots
public import CFSG.Monster.B.Geometry.F4Weyl
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.CentralLiftU.UnitaryThreeCoprime
public import CFSG.RankThree.CentralLiftU.UnitaryThreeHeisenberg
public import CFSG.RankThree.CentralLiftU.UnitaryThreeSplit
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
public import CFSG.RankThree.PartOne.KE.CTStatement
public import CFSG.RankThree.PartOne.KF4.MinNative
public import CFSG.RankThree.PartOne.KF4.StrNative
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection11.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection12.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_14
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_15
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_16
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_18
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_19
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_Common
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_14
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_15
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_16
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Field
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Quotient
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_SourceData
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_CalT
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Correction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Delta
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_Conclusion
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_c
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_13
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedWeyl
public import Mathlib
public import Mathlib.Algebra.Algebra.Bilinear
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
public import Mathlib.Algebra.BigOperators.Group.Finset.Basic
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Frobenius
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Ext
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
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
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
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
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.Card
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Powerset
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
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.Separable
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
public import Mathlib.LinearAlgebra.Center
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
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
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
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Bialgebra.Quotient
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Etale.Kaehler
public import Mathlib.RingTheory.FiniteStability
public import Mathlib.RingTheory.FiniteType
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.HopfAlgebra.Convolution
public import Mathlib.RingTheory.HopfAlgebra.Quotient
public import Mathlib.RingTheory.HopfAlgebra.TensorProduct
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Nilpotent
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.Jacobson.Ring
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
public import Mathlib.RingTheory.RingHom.Etale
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
public import Mathlib.RingTheory.TensorProduct.Nontrivial
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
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
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.JacobsonSpace
public import Mathlib.Topology.Sheaves.Init
public import TauCeti.Algebra.AlgebraicGroup.FunctorOfPoints
public import TauCeti.Algebra.AlgebraicGroup.HopfIdeal.Points.Vanishing
public import TauCeti.Algebra.Lie.Presentation.MinusculeWeightTable.Basic
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.LinearAlgebra.Basis.DiagonalTorus.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.SumRootGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.TorusGeneration
public import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Symplectic.Weyl
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Diagonal.Basic
public import TauCeti.LinearAlgebra.Matrix.SpecialLinearGroup.Transvection
public import TauCeti.LinearAlgebra.RootSystem.Coxeter.Matrix
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Basic
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Classical
public import TauCeti.LinearAlgebra.RootSystem.FiniteType.Dynkin

public noncomputable section

namespace CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.DetectF4

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.SeitzReduction
open Heis

set_option linter.unusedSectionVars false


namespace ActionAux

theorem three_smul_not_root :
    ∀ γ ∈ rootFinset .F4, γ 0 = 0 → ∀ μ ∈ rootFinset .F4, μ 0 = 1 →
      3 • γ + μ ∉ rootFinset .F4 := by
  decide +kernel

theorem ne_of_deg {γ μ : Fin Tag.F4.rank → ℤ} (hγ0 : γ 0 = 0) (hμ1 : μ 0 = 1) :
    γ ≠ μ ∧ γ ≠ -μ := by
  constructor
  · intro h
    rw [h] at hγ0
    omega
  · intro h
    rw [h] at hγ0
    simp [hμ1] at hγ0

theorem commPairs_cases {γ μ : Fin Tag.F4.rank → ℤ} (hγ0 : γ 0 = 0) (hμ1 : μ 0 = 1)
    (h3 : 3 • γ + μ ∉ rootFinset .F4) {p : ℕ × ℕ} (hp : p ∈ commPairs .F4 γ μ) :
    p = (1, 1) ∨ p = (2, 1) ∨ p.2 = 2 := by
  obtain ⟨hc, hr⟩ := mem_commPairs.1 hp
  obtain ⟨⟨h1, h1'⟩, h2, h2'⟩ := mem_commCandidates.1 hc
  have hdeg : (p.1 • γ + p.2 • μ) 0 = p.2 := by simp [hγ0, hμ1]
  have hb := (deg_bounds _ (mem_rootFinset.2 hr)).2
  rw [hdeg] at hb
  rcases p with ⟨a, b⟩
  simp only at h1 h1' h2 h2' hb
  have hb' : b = 1 ∨ b = 2 := by omega
  rcases hb' with rfl | rfl
  · have ha : a = 1 ∨ a = 2 ∨ a = 3 := by omega
    rcases ha with rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl rfl)
    · exact absurd (by simpa using mem_rootFinset.2 hr) h3
  · exact Or.inr (Or.inr rfl)

theorem list_sum_two {α M : Type*} [AddCommMonoid M] [DecidableEq α] :
    ∀ (l : List α), l.Nodup → ∀ (f : α → M) (a b : α), a ≠ b →
      (∀ x ∈ l, x ≠ a → x ≠ b → f x = 0) →
      (l.map f).sum = (if a ∈ l then f a else 0) + (if b ∈ l then f b else 0)
  | [], _, f, a, b, _, _ => by simp
  | x :: l, hnd, f, a, b, hab, h => by
    obtain ⟨hx, hnd'⟩ := List.nodup_cons.1 hnd
    have ih := list_sum_two l hnd' f a b hab (fun y hy => h y (List.mem_cons_of_mem _ hy))
    rw [List.map_cons, List.sum_cons, ih]
    by_cases hxa : x = a
    · subst hxa
      have hxb : x ≠ b := hab
      have hbx : b ≠ x := fun e => hxb e.symm
      simp [hx, hbx]
    · by_cases hxb : x = b
      · subst hxb
        have hax : a ≠ x := fun e => hxa e.symm
        simp [hx, hax, add_comm]
      · have h0 := h x List.mem_cons_self hxa hxb
        have hax : a ≠ x := fun e => hxa e.symm
        have hbx : b ≠ x := fun e => hxb e.symm
        simp [h0, hax, hbx]

section Coord

variable {K : Type} [Field K]

theorem heisCoord_pinnedX_of_pos {ρ : Fin Tag.F4.rank → ℤ} (hρ : ρ ∈ rootFinset .F4)
    (hpos : 1 ≤ ρ 0) (z : K) :
    heisCoord .F4 K (pinnedX .F4 K ρ z) = if ρ 0 = 1 then Pi.single ρ z else 0 := by
  by_cases h1 : ρ 0 = 1
  · rw [ite_eq_left h1]
    exact (heisCoord_spec .F4 K).pinnedX_deg1 ρ ⟨mem_rootFinset.1 hρ, h1⟩ z
  · rw [ite_eq_right h1]
    have h2 : ρ = highRoot .F4 := deg_eq_two ρ hρ (by have := (deg_bounds ρ hρ).2; omega)
    subst h2
    exact (heisCoord_spec .F4 K).pinnedX_highRoot z

theorem pinnedX_mem_Qθ_of_pos {ρ : Fin Tag.F4.rank → ℤ} (hρ : ρ ∈ rootFinset .F4)
    (hpos : 1 ≤ ρ 0) (z : K) : pinnedX .F4 K ρ z ∈ Qθ .F4 K := by
  refine pinnedX_mem_rootSpan (S := parabolicRadicalRoots .F4 (Jθ .F4)) ?_ z
  rw [CoordAux.mem_radRoots_iff]
  by_cases h1 : ρ 0 = 1
  · exact Or.inl ⟨mem_rootFinset.1 hρ, h1⟩
  · exact Or.inr (deg_eq_two ρ hρ (by have := (deg_bounds ρ hρ).2; omega))

theorem heisCoord_list_prod {ι : Type*} (l : List ι) (f : ι → ModGL .F4 K)
    (hf : ∀ i ∈ l, f i ∈ Qθ .F4 K) :
    heisCoord .F4 K (l.map f).prod = (l.map fun i => heisCoord .F4 K (f i)).sum := by
  induction l with
  | nil => simp [heisCoord_one]
  | cons i l ih =>
    simp only [List.map_cons, List.prod_cons, List.sum_cons]
    have hl : (l.map f).prod ∈ Qθ .F4 K :=
      Subgroup.list_prod_mem _ fun x hx => by
        obtain ⟨j, hj, rfl⟩ := List.mem_map.1 hx
        exact hf j (List.mem_cons_of_mem _ hj)
    rw [(heisCoord_spec .F4 K).mul _ (hf i List.mem_cons_self) _ hl,
      ih fun j hj => hf j (List.mem_cons_of_mem _ hj)]

end Coord

open Classical in
def f4CommConst (γ μ : Fin Tag.F4.rank → ℤ) : ℕ × ℕ → ℤ :=
  if h : IsRoot .F4 γ ∧ IsRoot .F4 μ ∧ γ ≠ μ ∧ γ ≠ -μ then
    Classical.choose (exists_pinnedX_commFormula_F4_exact h.1 h.2.1 h.2.2.1 h.2.2.2)
  else fun _ => 0

open Classical in
theorem f4CommConst_spec {γ μ : Fin Tag.F4.rank → ℤ} (hγ : IsRoot .F4 γ) (hμ : IsRoot .F4 μ)
    (hne : γ ≠ μ) (hne' : γ ≠ -μ) :
    (∀ p ∈ commPairs .F4 γ μ,
      |f4CommConst γ μ p| = if p = (1, 1) ∧ IsRoot .F4 (μ - γ) then 2 else 1) ∧
    ∀ (R : Type) [CommRing R] (c d : R),
      pinnedX .F4 R γ c * pinnedX .F4 R μ d * pinnedX .F4 R γ (-c) * pinnedX .F4 R μ (-d) =
        ((commPairs .F4 γ μ).map fun p =>
          pinnedX .F4 R (p.1 • γ + p.2 • μ)
            ((f4CommConst γ μ p : R) * c ^ p.1 * d ^ p.2)).prod := by
  have h : IsRoot .F4 γ ∧ IsRoot .F4 μ ∧ γ ≠ μ ∧ γ ≠ -μ := ⟨hγ, hμ, hne, hne'⟩
  have hC : f4CommConst γ μ =
      Classical.choose (exists_pinnedX_commFormula_F4_exact h.1 h.2.1 h.2.2.1 h.2.2.2) := by
    unfold f4CommConst
    exact dite_eq_left h
  rw [hC]
  exact Classical.choose_spec (exists_pinnedX_commFormula_F4_exact h.1 h.2.1 h.2.2.1 h.2.2.2)

def a1fun (γ μ : Fin Tag.F4.rank → ℤ) : ℤ :=
  if (1, 1) ∈ commPairs .F4 γ μ then f4CommConst γ μ (1, 1) else 0

def a2fun (γ μ : Fin Tag.F4.rank → ℤ) : ℤ :=
  if (2, 1) ∈ commPairs .F4 γ μ then f4CommConst γ μ (2, 1) else 0

section Act

variable {K : Type} [Field K]

theorem actFun_add (a1 a2 : (Fin Tag.F4.rank → ℤ) → (Fin Tag.F4.rank → ℤ) → ℤ)
    (γ : Fin Tag.F4.rank → ℤ) (t : K) (c c' : (Fin Tag.F4.rank → ℤ) → K) :
    actFun a1 a2 γ t (c + c') = actFun a1 a2 γ t c + actFun a1 a2 γ t c' := by
  funext ν
  simp only [actFun, Pi.add_apply]
  ring

theorem actFun_zero (a1 a2 : (Fin Tag.F4.rank → ℤ) → (Fin Tag.F4.rank → ℤ) → ℤ)
    (γ : Fin Tag.F4.rank → ℤ) (t : K) :
    actFun a1 a2 γ t (0 : (Fin Tag.F4.rank → ℤ) → K) = 0 := by
  funext ν
  simp [actFun]

theorem actFun_neg (a1 a2 : (Fin Tag.F4.rank → ℤ) → (Fin Tag.F4.rank → ℤ) → ℤ)
    (γ : Fin Tag.F4.rank → ℤ) (t : K) (c : (Fin Tag.F4.rank → ℤ) → K) :
    actFun a1 a2 γ t (-c) = -actFun a1 a2 γ t c := by
  funext ν
  simp only [actFun, Pi.neg_apply]
  ring

theorem shift_single (s : K) (g : (Fin Tag.F4.rank → ℤ) → K) (δ μ : Fin Tag.F4.rank → ℤ) (c : K)
    (ν : Fin Tag.F4.rank → ℤ) :
    s * g (ν - δ) * (Pi.single μ c : (Fin Tag.F4.rank → ℤ) → K) (ν - δ) =
      (Pi.single (μ + δ) (s * g μ * c) : (Fin Tag.F4.rank → ℤ) → K) ν := by
  by_cases h : ν - δ = μ
  · have h' : ν = μ + δ := sub_eq_iff_eq_add.1 h
    subst h'
    rw [h]
    simp
  · have h' : ν ≠ μ + δ := fun e => h (sub_eq_iff_eq_add.2 e)
    rw [Pi.single_eq_of_ne h, Pi.single_eq_of_ne h']
    simp

theorem actFun_single (a1 a2 : (Fin Tag.F4.rank → ℤ) → (Fin Tag.F4.rank → ℤ) → ℤ)
    (γ μ : Fin Tag.F4.rank → ℤ) (t c : K) :
    actFun a1 a2 γ t (Pi.single μ c : (Fin Tag.F4.rank → ℤ) → K) =
      (Pi.single μ c : (Fin Tag.F4.rank → ℤ) → K) +
        (Pi.single (μ + γ) (t * (a1 γ μ : K) * c) : (Fin Tag.F4.rank → ℤ) → K) +
        (Pi.single (μ + 2 • γ) (t ^ 2 * (a2 γ μ : K) * c) : (Fin Tag.F4.rank → ℤ) → K) := by
  funext ν
  have h2 : t * (a1 γ (ν - γ) : K) * (Pi.single μ c : (Fin Tag.F4.rank → ℤ) → K) (ν - γ) =
      (Pi.single (μ + γ) (t * (a1 γ μ : K) * c) : (Fin Tag.F4.rank → ℤ) → K) ν :=
    shift_single t (fun x => (a1 γ x : K)) γ μ c ν
  have h3 : t ^ 2 * (a2 γ (ν - 2 • γ) : K) *
      (Pi.single μ c : (Fin Tag.F4.rank → ℤ) → K) (ν - 2 • γ) =
      (Pi.single (μ + 2 • γ) (t ^ 2 * (a2 γ μ : K) * c) : (Fin Tag.F4.rank → ℤ) → K) ν :=
    shift_single (t ^ 2) (fun x => (a2 γ x : K)) (2 • γ) μ c ν
  simp only [actFun, Pi.add_apply]
  rw [h2, h3]

end Act

section Gen

variable {K : Type} [Field K]

theorem conj_gen_deg1 {γ μ : Fin Tag.F4.rank → ℤ} (hγ : γ ∈ rootFinset .F4) (hγ0 : γ 0 = 0)
    (hμ : μ ∈ rootFinset .F4) (hμ1 : μ 0 = 1) (t c : K) :
    pinnedX .F4 K γ t * pinnedX .F4 K μ c * (pinnedX .F4 K γ t)⁻¹ ∈ Qθ .F4 K ∧
    heisCoord .F4 K (pinnedX .F4 K γ t * pinnedX .F4 K μ c * (pinnedX .F4 K γ t)⁻¹) =
      actFun a1fun a2fun γ t (heisCoord .F4 K (pinnedX .F4 K μ c)) := by
  obtain ⟨hne, hne'⟩ := ne_of_deg hγ0 hμ1
  obtain ⟨hC, hF⟩ := f4CommConst_spec (mem_rootFinset.1 hγ) (mem_rootFinset.1 hμ) hne hne'
  have h3 := three_smul_not_root γ hγ hγ0 μ hμ hμ1
  have hform := hF K t c
  rw [← pinnedX_neg .F4 K γ t, ← pinnedX_neg .F4 K μ c] at hform
  have hconj : pinnedX .F4 K γ t * pinnedX .F4 K μ c * (pinnedX .F4 K γ t)⁻¹ =
      ((commPairs .F4 γ μ).map fun p => pinnedX .F4 K (p.1 • γ + p.2 • μ)
        ((f4CommConst γ μ p : K) * t ^ p.1 * c ^ p.2)).prod * pinnedX .F4 K μ c := by
    rw [← hform]
    group
  have hdeg : ∀ p : ℕ × ℕ, (p.1 • γ + p.2 • μ) 0 = p.2 := fun p => by simp [hγ0, hμ1]
  have hpos : ∀ p ∈ commPairs .F4 γ μ, 1 ≤ (p.1 • γ + p.2 • μ) 0 := fun p hp => by
    rw [hdeg]
    have := (mem_commCandidates.1 (mem_commPairs.1 hp).1).2.1
    omega
  have hfac : ∀ p ∈ commPairs .F4 γ μ, pinnedX .F4 K (p.1 • γ + p.2 • μ)
      ((f4CommConst γ μ p : K) * t ^ p.1 * c ^ p.2) ∈ Qθ .F4 K := fun p hp =>
    pinnedX_mem_Qθ_of_pos (mem_rootFinset.2 (mem_commPairs.1 hp).2) (hpos p hp) _
  have hμQ : pinnedX .F4 K μ c ∈ Qθ .F4 K := pinnedX_mem_Qθ_of_pos hμ (by omega) c
  have hPQ : ((commPairs .F4 γ μ).map fun p => pinnedX .F4 K (p.1 • γ + p.2 • μ)
        ((f4CommConst γ μ p : K) * t ^ p.1 * c ^ p.2)).prod ∈ Qθ .F4 K :=
    Subgroup.list_prod_mem _ fun x hx => by
      obtain ⟨p, hp, rfl⟩ := List.mem_map.1 hx
      exact hfac p hp
  refine ⟨hconj ▸ mul_mem hPQ hμQ, ?_⟩
  let f : ℕ × ℕ → (Fin Tag.F4.rank → ℤ) → K := fun p =>
    if (p.1 • γ + p.2 • μ) 0 = 1 then
      Pi.single (p.1 • γ + p.2 • μ) ((f4CommConst γ μ p : K) * t ^ p.1 * c ^ p.2) else 0
  have hmap : ((commPairs .F4 γ μ).map fun p => heisCoord .F4 K (pinnedX .F4 K (p.1 • γ + p.2 • μ)
      ((f4CommConst γ μ p : K) * t ^ p.1 * c ^ p.2))) = (commPairs .F4 γ μ).map f :=
    List.map_congr_left fun p hp =>
      heisCoord_pinnedX_of_pos (mem_rootFinset.2 (mem_commPairs.1 hp).2) (hpos p hp) _
  have hzero : ∀ x ∈ commPairs .F4 γ μ, x ≠ (1, 1) → x ≠ (2, 1) → f x = 0 := by
    intro x hx h1 h2
    have hx2 : x.2 = 2 := by
      rcases commPairs_cases hγ0 hμ1 h3 hx with h | h | h
      · exact absurd h h1
      · exact absurd h h2
      · exact h
    have : (x.1 • γ + x.2 • μ) 0 ≠ 1 := by
      rw [hdeg, hx2]
      norm_num
    exact ite_eq_right this
  have hsum := list_sum_two (commPairs .F4 γ μ) (commPairs_nodup γ μ) f (1, 1) (2, 1)
    (by decide) hzero
  have e11 : f (1, 1) = Pi.single (γ + μ) ((f4CommConst γ μ (1, 1) : K) * t * c) := by
    simp [f, hγ0, hμ1]
  have e21 : f (2, 1) = Pi.single (2 • γ + μ) ((f4CommConst γ μ (2, 1) : K) * t ^ 2 * c) := by
    simp [f, hγ0, hμ1]
  have hA : (if (1, 1) ∈ commPairs .F4 γ μ then f (1, 1) else 0) =
      (Pi.single (μ + γ) (t * (a1fun γ μ : K) * c) : (Fin Tag.F4.rank → ℤ) → K) := by
    by_cases hm : (1, 1) ∈ commPairs .F4 γ μ
    · rw [ite_eq_left hm, e11, a1fun, ite_eq_left hm, add_comm γ μ]
      congr 1
      ring
    · rw [ite_eq_right hm, a1fun, ite_eq_right hm]
      simp
  have hB : (if (2, 1) ∈ commPairs .F4 γ μ then f (2, 1) else 0) =
      (Pi.single (μ + 2 • γ) (t ^ 2 * (a2fun γ μ : K) * c) : (Fin Tag.F4.rank → ℤ) → K) := by
    by_cases hm : (2, 1) ∈ commPairs .F4 γ μ
    · rw [ite_eq_left hm, e21, a2fun, ite_eq_left hm, add_comm (2 • γ) μ]
      congr 1
      ring
    · rw [ite_eq_right hm, a2fun, ite_eq_right hm]
      simp
  rw [hconj, (heisCoord_spec .F4 K).mul _ hPQ _ hμQ, heisCoord_list_prod _ _ hfac, hmap, hsum,
    hA, hB, heisCoord_pinnedX_of_pos hμ (by omega) c, ite_eq_left hμ1, actFun_single]
  abel

end Gen

theorem deg1Roots_data : ∀ μ ∈ deg1Roots, μ ∈ rootFinset .F4 ∧ μ 0 = 1 := by
  decide +kernel

theorem mem_commPairs_one_one {γ μ : Fin Tag.F4.rank → ℤ} :
    (1, 1) ∈ commPairs .F4 γ μ ↔ γ + μ ∈ rootFinset .F4 := by
  rw [mem_commPairs, mem_rootFinset]
  simp [commCandidates]

theorem mem_commPairs_two_one {γ μ : Fin Tag.F4.rank → ℤ} :
    (2, 1) ∈ commPairs .F4 γ μ ↔ 2 • γ + μ ∈ rootFinset .F4 := by
  rw [mem_commPairs, mem_rootFinset]
  simp [commCandidates]

theorem adm1 : Adm1 a1fun := by
  intro γ hγ hγ0 μ hμ
  obtain ⟨hμr, hμ1⟩ := deg1Roots_data μ hμ
  obtain ⟨hne, hne'⟩ := ne_of_deg hγ0 hμ1
  obtain ⟨hC, -⟩ := f4CommConst_spec (mem_rootFinset.1 hγ) (mem_rootFinset.1 hμr) hne hne'
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have hm := mem_commPairs_one_one.2 h
    rw [a1fun, ite_eq_left hm, hC _ hm]
    by_cases hr : μ - γ ∈ rootFinset .F4
    · rw [ite_eq_left hr, ite_eq_left ⟨rfl, mem_rootFinset.1 hr⟩]
    · rw [ite_eq_right hr, ite_eq_right fun h' => hr (mem_rootFinset.2 h'.2)]
  · have hm : (1, 1) ∉ commPairs .F4 γ μ := fun h' => h (mem_commPairs_one_one.1 h')
    rw [a1fun, ite_eq_right hm]

theorem adm2 : Adm2 a2fun := by
  intro γ hγ hγ0 μ hμ
  obtain ⟨hμr, hμ1⟩ := deg1Roots_data μ hμ
  obtain ⟨hne, hne'⟩ := ne_of_deg hγ0 hμ1
  obtain ⟨hC, -⟩ := f4CommConst_spec (mem_rootFinset.1 hγ) (mem_rootFinset.1 hμr) hne hne'
  refine ⟨fun h => ?_, fun h => ?_⟩
  · have hm := mem_commPairs_two_one.2 h
    rw [a2fun, ite_eq_left hm, hC _ hm, ite_eq_right fun h' => absurd h'.1 (by decide)]
  · have hm : (2, 1) ∉ commPairs .F4 γ μ := fun h' => h (mem_commPairs_two_one.1 h')
    rw [a2fun, ite_eq_right hm]

section Main

variable {K : Type} [Field K]

def actGood (γ : Fin Tag.F4.rank → ℤ) (t : K) : Subgroup (ModGL .F4 K) where
  carrier := {q | q ∈ Qθ .F4 K ∧ pinnedX .F4 K γ t * q * (pinnedX .F4 K γ t)⁻¹ ∈ Qθ .F4 K ∧
    heisCoord .F4 K (pinnedX .F4 K γ t * q * (pinnedX .F4 K γ t)⁻¹) =
      actFun a1fun a2fun γ t (heisCoord .F4 K q)}
  mul_mem' := by
    rintro q q' ⟨hq, hcq, hqe⟩ ⟨hq', hcq', hq'e⟩
    have e : pinnedX .F4 K γ t * (q * q') * (pinnedX .F4 K γ t)⁻¹ =
        (pinnedX .F4 K γ t * q * (pinnedX .F4 K γ t)⁻¹) *
          (pinnedX .F4 K γ t * q' * (pinnedX .F4 K γ t)⁻¹) := by group
    refine ⟨mul_mem hq hq', ?_, ?_⟩
    · rw [e]
      exact mul_mem hcq hcq'
    · rw [e, (heisCoord_spec .F4 K).mul _ hcq _ hcq', hqe, hq'e,
        (heisCoord_spec .F4 K).mul _ hq _ hq', actFun_add]
  one_mem' := by
    refine ⟨one_mem _, ?_, ?_⟩
    · rw [mul_one, mul_inv_cancel]
      exact one_mem _
    · rw [mul_one, mul_inv_cancel, heisCoord_one, actFun_zero]
  inv_mem' := by
    rintro q ⟨hq, hcq, hqe⟩
    have e : pinnedX .F4 K γ t * q⁻¹ * (pinnedX .F4 K γ t)⁻¹ =
        (pinnedX .F4 K γ t * q * (pinnedX .F4 K γ t)⁻¹)⁻¹ := by group
    refine ⟨inv_mem hq, ?_, ?_⟩
    · rw [e]
      exact inv_mem hcq
    · rw [e, heisCoord_inv hcq, hqe, heisCoord_inv hq, actFun_neg]

theorem commute_theta {γ : Fin Tag.F4.rank → ℤ} (hγ : γ ∈ rootFinset .F4) (hγ0 : γ 0 = 0)
    (t c : K) : Commute (pinnedX .F4 K γ t) (pinnedX .F4 K (highRoot .F4) c) := by
  obtain ⟨hne, hne'⟩ := theta_ne_of_deg γ hγ (Or.inl hγ0)
  have hnil : commPairs .F4 theta γ = [] :=
    List.eq_nil_iff_forall_not_mem.2 fun p hp =>
      commCandidates_theta_data γ hγ (Or.inl hγ0) p (mem_commPairs.1 hp).1
        (mem_rootFinset.2 (mem_commPairs.1 hp).2)
  exact (commute_pinnedX_of_commPairs_nil .F4 K (mem_rootFinset.1 theta_mem)
    (mem_rootFinset.1 hγ) hne hne' hnil c t).symm

end Main

end ActionAux

theorem exists_action_data (K : Type) [Field K] :
    ∃ a1 a2 : (Fin Tag.F4.rank → ℤ) → (Fin Tag.F4.rank → ℤ) → ℤ, Adm1 a1 ∧ Adm2 a2 ∧
      ∀ γ ∈ rootFinset .F4, γ 0 = 0 → ∀ t : K, ∀ q ∈ Qθ Tag.F4 K,
        heisCoord Tag.F4 K (pinnedX Tag.F4 K γ t * q * (pinnedX Tag.F4 K γ t)⁻¹) =
          actFun a1 a2 γ t (heisCoord Tag.F4 K q) := by
  refine ⟨ActionAux.a1fun, ActionAux.a2fun, ActionAux.adm1, ActionAux.adm2, ?_⟩
  intro γ hγ hγ0 t q hq
  have hle : Qθ Tag.F4 K ≤ ActionAux.actGood γ t := by
    show rootSpan Tag.F4 K (parabolicRadicalRoots Tag.F4 (Jθ Tag.F4)) ≤ _
    refine iSup₂_le fun α hα => ?_
    intro g hg
    obtain ⟨c, rfl⟩ := mem_rootSubgroup.1 hg
    rcases (CoordAux.mem_radRoots_iff α).1 hα with h | h
    · have hαf : α ∈ rootFinset .F4 := mem_rootFinset.2 (CoordAux.mem_Deg1.1 h).1
      have hα1 : α 0 = 1 := (CoordAux.mem_Deg1.1 h).2
      obtain ⟨hmem, heq⟩ := ActionAux.conj_gen_deg1 hγ hγ0 hαf hα1 t c
      exact ⟨ActionAux.pinnedX_mem_Qθ_of_pos hαf (by omega) c, hmem, heq⟩
    · subst h
      have hc := ActionAux.commute_theta hγ hγ0 t c
      have hconj : pinnedX Tag.F4 K γ t * pinnedX Tag.F4 K (highRoot .F4) c *
          (pinnedX Tag.F4 K γ t)⁻¹ = pinnedX Tag.F4 K (highRoot .F4) c := by
        rw [hc.eq, mul_assoc, mul_inv_cancel, mul_one]
      have hQ : pinnedX Tag.F4 K (highRoot .F4) c ∈ Qθ Tag.F4 K := pinnedX_mem_rootSpan hα c
      refine ⟨hQ, ?_, ?_⟩
      · rw [hconj]
        exact hQ
      · rw [hconj, (heisCoord_spec _ K).pinnedX_highRoot, ActionAux.actFun_zero]
  exact (hle hq).2.2

end CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.DetectF4
