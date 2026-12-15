/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/Chevalley/SteinbergCFOddG2QPlusCentralizers.lean`.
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
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
public import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.CharacterTheory.Semidihedral.Subgroups
public import CFSG.ClassicalGroups.Unitary.Elements
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.Fischer.F4
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LocalCores.Components
public import CFSG.GroupTheory.LocalCores.Layer
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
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
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.E6GraphInvertedRootRotation
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangRootRankOne
public import CFSG.LieType.Chevalley.LangRootRankOneTorus
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.RankOneGaussian
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.TorusCoordinates
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Ops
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
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartB
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.SymplecticRoots
public import CFSG.LieType.Universal.Unitary.Extras.Basic
public import CFSG.LieType.Universal.Unitary.Extras.Torus
public import CFSG.LieType.Universal.Unitary.Roots.Generation
public import CFSG.LieType.Universal.Unitary.Roots.Levels
public import CFSG.LieType.Universal.Unitary.Roots.Monomial
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentInitial.CentralSL2Semilinear
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.CentralLiftU.UnitaryThreeCoprime
public import CFSG.RankThree.CentralLiftU.UnitaryThreeHeisenberg
public import CFSG.RankThree.CentralLiftU.UnitaryThreeSplit
public import CFSG.RankThree.Chevalley.EvenPinnedRootSL2
public import CFSG.RankThree.Chevalley.G2SplitPrimeToralCentralizers
public import CFSG.RankThree.Chevalley.SteinbergBIRootSL2Tools
public import CFSG.RankThree.Chevalley.SteinbergCFOddG2QPlusTorus
public import CFSG.RankThree.Classical.SL2SemilinearRoots
public import CFSG.RankThree.Classical.SteinbergBJUnitaryTwoBlock
public import CFSG.RankThree.SteinbergR3EEvenQuadraticSL2Fixed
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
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
public import CFSG.Timmesfeld.Orders.ExceptionalUntwisted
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
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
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
public import TauCeti.GroupTheory.Coxeter.Dihedral
public import TauCeti.GroupTheory.Coxeter.Matsumoto
public import TauCeti.GroupTheory.Coxeter.Parabolic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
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

namespace CFSG.RankThree.Chevalley

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LocalAnalysis.ComponentInitial
  CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
  CFSG.ComponentClassification.UnbalancedCatalog CFSG.Timmesfeld.ExceptionalOrders
  CFSG.RankThree.QuadraticSL2 CFSG.RankThree.Classical
open scoped Pointwise commutatorElement

section RankOne

variable {τ : Tag} {L : Type} [Field L]

theorem exists_twistedEntrywise_rootSL2 {z : ModGL τ L} (hz : z ∈ monomialSubgroup τ L)
    (hw : ∀ v : Fin τ.rank → ℤ, weylQuotientHom τ L ⟨z, hz⟩ • v = -v) (σ : L ≃+* L)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) :
    ∃ a b : Lˣ,
      (∀ c, twistedEntrywise z (σ : L →+* L) (rootSL2 τ L α (uSL c)) =
        rootSL2 τ L α (vSL (a * σ c))) ∧
      ∀ c, twistedEntrywise z (σ : L →+* L) (rootSL2 τ L α (vSL c)) =
        rootSL2 τ L α (uSL (b * σ c)) := by
  obtain ⟨s, hs, hsz⟩ := exists_unit_zsmul_eq_mul (K := L) (pinnedSign_eq τ α)
  obtain ⟨ε, hε, hv⟩ := exists_rootSL2_vSL_eq (K := L) hα
  obtain ⟨μ, hμ⟩ := conj_pinnedX_of_smul_eq_neg hz hw hα
  obtain ⟨μ', hμ'⟩ := conj_pinnedX_of_smul_eq_neg hz hw (IsRoot.neg hα)
  have hmapu : ∀ c, Matrix.SpecialLinearGroup.map (σ : L →+* L) (uSL c) = uSL (σ c) :=
    fun c => map_sl2Upper σ c
  have hmapv : ∀ c, Matrix.SpecialLinearGroup.map (σ : L →+* L) (vSL c) = vSL (σ c) :=
    fun c => map_sl2Lower σ c
  have hss : (s : L) * s = 1 := by rw [← Units.val_mul, hs, Units.val_one]
  refine ⟨Units.mkOfMulEqOne ε ε hε * μ * s, s * μ' * Units.mkOfMulEqOne ε ε hε,
    fun c => ?_, fun c => ?_⟩
  · rw [twistedEntrywise_apply, entrywise_rootSL2_of_field, hmapu, rootSL2_uSL_eq, hsz, hμ, hv]
    congr 1
    simp only [Units.val_mul, Units.val_mkOfMulEqOne]
    linear_combination (-(μ * s * σ c : L)) * hε
  · rw [twistedEntrywise_apply, entrywise_rootSL2_of_field, hmapv, hv, hμ', neg_neg,
      rootSL2_uSL_eq, hsz]
    congr 1
    simp only [Units.val_mul, Units.val_mkOfMulEqOne]
    linear_combination (-(μ' * ε * σ c : L)) * hss

theorem exists_semilinearConj_rootSL2 {z : ModGL τ L} (hz : z ∈ monomialSubgroup τ L)
    (hw : ∀ v : Fin τ.rank → ℤ, weylQuotientHom τ L ⟨z, hz⟩ • v = -v) (σ : L ≃+* L)
    {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) :
    ∃ M : GL (Fin 2) L, ∀ A, rootSL2 τ L α (semilinearConj M σ A) =
      twistedEntrywise z (σ : L →+* L) (rootSL2 τ L α A) := by
  obtain ⟨a, b, hu, hl⟩ := exists_twistedEntrywise_rootSL2 hz hw σ hα
  have hinj : Function.Injective (rootSL2 τ L α) := rootSL2_injective_of_field α
  have hmem : ∀ A, twistedEntrywise z (σ : L →+* L) (rootSL2 τ L α A) ∈
      (rootSL2 τ L α).range := by
    have hle : (⊤ : Subgroup (SL2 L)) ≤ (rootSL2 τ L α).range.comap
        ((twistedEntrywise z (σ : L →+* L)).comp (rootSL2 τ L α)) := by
      rw [← sl2_closure_upper_lower, Subgroup.closure_le]
      rintro _ (⟨c, rfl⟩ | ⟨c, rfl⟩)
      · exact ⟨vSL (a * σ c), (hu c).symm⟩
      · exact ⟨uSL (b * σ c), (hl c).symm⟩
    exact fun A => hle (Subgroup.mem_top A)
  let T : SL2 L →* SL2 L := (MonoidHom.ofInjective hinj).symm.toMonoidHom.comp
    (((twistedEntrywise z (σ : L →+* L)).comp (rootSL2 τ L α)).codRestrict _ hmem)
  have hT : ∀ A, rootSL2 τ L α (T A) = twistedEntrywise z (σ : L →+* L) (rootSL2 τ L α A) :=
    fun A => by
      rw [← MonoidHom.ofInjective_apply hinj]
      change ((MonoidHom.ofInjective hinj ((MonoidHom.ofInjective hinj).symm _)) :
        ModGL τ L) = _
      rw [MulEquiv.apply_symm_apply]
      rfl
  have hTu : ∀ c, T (sl2Upper L c) = sl2Lower L (a * σ c) := fun c => hinj (by
    rw [hT]
    exact hu c)
  have hTl : ∀ c, T (sl2Lower L c) = sl2Upper L (b * σ c) := fun c => hinj (by
    rw [hT]
    exact hl c)
  obtain ⟨-, M, -, hM⟩ := sl2_semilinear_exchanged_root_compatibility σ a b T hTu hTl
  refine ⟨M, fun A => ?_⟩
  have hTA : T A = semilinearConj M σ A := Subtype.ext (by rw [hM A]; rfl)
  rw [← hTA, hT]

theorem conjSL_toGL (B A : SL2 L) :
    conjSL (Matrix.SpecialLinearGroup.toGL B) A = B * A * B⁻¹ := by
  apply Subtype.ext
  rw [coe_conjSL, ← map_inv, Matrix.SpecialLinearGroup.coe_GL_coe_matrix,
    Matrix.SpecialLinearGroup.coe_GL_coe_matrix, Matrix.SpecialLinearGroup.coe_mul,
    Matrix.SpecialLinearGroup.coe_mul]

theorem exists_conj_rootSL2_eq_conjSL {α : Fin τ.rank → ℤ} (hα : IsRoot τ α) {y : ModGL τ L}
    (hy : y ∈ (torusGroup τ L : Set (ModGL τ L)) * (rootRankOneGroup τ L α : Set (ModGL τ L))) :
    ∃ X : GL (Fin 2) L, ∀ A, y * rootSL2 τ L α A * y⁻¹ = rootSL2 τ L α (conjSL X A) := by
  obtain ⟨h, hh, u, hu, rfl⟩ := hy
  obtain ⟨B, rfl⟩ := MonoidHom.mem_range.1 hu
  obtain ⟨c, rfl⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup hh
  refine ⟨diagUnitOne (rootChar c α) * Matrix.SpecialLinearGroup.toGL B, fun A => ?_⟩
  rw [conjSL_mul, conjSL_toGL, ← rootDiagUnit_conj_rootSL2 c hα, map_mul, map_mul, map_inv]
  group

theorem commute_rootSL2_of_commute_fixed {α : Fin τ.rank → ℤ} (hα : IsRoot τ α)
    {S : Subgroup (SL2 L)}
    (hS : Subgroup.centralizer ((S.map Matrix.SpecialLinearGroup.toGL : Subgroup (GL (Fin 2) L)) :
      Set (GL (Fin 2) L)) = (Matrix.GeneralLinearGroup.scalar (Fin 2)).range)
    {y : ModGL τ L}
    (hy : y ∈ (torusGroup τ L : Set (ModGL τ L)) * (rootRankOneGroup τ L α : Set (ModGL τ L)))
    (hc : ∀ A ∈ S, y * rootSL2 τ L α A = rootSL2 τ L α A * y) (A : SL2 L) :
    y * rootSL2 τ L α A = rootSL2 τ L α A * y := by
  obtain ⟨X, hX⟩ := exists_conj_rootSL2_eq_conjSL hα hy
  have hinj : Function.Injective (rootSL2 τ L α) := rootSL2_injective_of_field α
  have hXS : X ∈ Subgroup.centralizer ((S.map Matrix.SpecialLinearGroup.toGL :
      Subgroup (GL (Fin 2) L)) : Set (GL (Fin 2) L)) := by
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨B, hB, rfl⟩
    have h1 : conjSL X B = B := hinj (by rw [← hX, hc B hB, mul_inv_cancel_right])
    have h2 := commute_of_conjSL_eq X h1
    ext1
    rw [Units.val_mul, Units.val_mul, Matrix.SpecialLinearGroup.coe_GL_coe_matrix]
    exact h2.symm
  rw [hS] at hXS
  obtain ⟨u, rfl⟩ := hXS
  have h := hX A
  rw [conjSL_scalar] at h
  exact mul_inv_eq_iff_eq_mul.1 h

end RankOne

variable {K K₂ : Type} [Field K] [Finite K] [Field K₂] [Algebra K K₂]

theorem rootSL2_comap_fixed_eq (_hK : Odd (Nat.card K)) (hdeg : Module.finrank K K₂ = 2)
    (σ : K₂ ≃+* K₂) (hσ : ∀ c, σ c = c ^ Nat.card K) {g z : ModGL .G2 K₂}
    (hg : g ∈ adjointGroup .G2 K₂)
    (hzdef : z = g * (Units.map (entrywiseHom (σ : K₂ →+* K₂)) g)⁻¹)
    (hz : z ∈ monomialSubgroup .G2 K₂)
    (hw : ∀ v : Fin Tag.G2.rank → ℤ, weylQuotientHom .G2 K₂ ⟨z, hz⟩ • v = -v)
    {α : Fin Tag.G2.rank → ℤ} (hα : IsRoot .G2 α) :
    ∃ P : GL (Fin 2) K₂,
      (rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g).comap (rootSL2 .G2 K₂ α) =
        (Matrix.SpecialLinearGroup.map (algebraMap K K₂)).range.map (conjSL P) ∧
      Subgroup.centralizer ((((rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g).comap
          (rootSL2 .G2 K₂ α)).map Matrix.SpecialLinearGroup.toGL : Subgroup (GL (Fin 2) K₂)) :
            Set (GL (Fin 2) K₂)) =
        (Matrix.GeneralLinearGroup.scalar (Fin 2)).range := by
  obtain ⟨hfin, -, -⟩ := quadratic_frobenius hdeg σ hσ
  have : Finite K₂ := hfin
  obtain ⟨M, hM⟩ := exists_semilinearConj_rootSL2 hz hw σ hα
  have hΓ := conjEntrywiseImage_eq_fixed σ hσ hg hzdef
  have hinv : ∀ c, σ (σ c) = c := (exists_frobenius_eq_neg hdeg σ hσ).1
  have hinj : Function.Injective (rootSL2 .G2 K₂ α) := rootSL2_injective_of_field α
  have hinvol : ∀ A, semilinearConj M σ (semilinearConj M σ A) = A := fun A => hinj (by
    rw [hM, hM, twistedEntrywise_twistedEntrywise (σ := (σ : K₂ →+* K₂)) hinv hzdef])
  have hfix : (semilinearConj M σ).eqLocus (MonoidHom.id _) =
      (rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g).comap (rootSL2 .G2 K₂ α) := by
    ext A
    change semilinearConj M σ A = A ↔
      rootSL2 .G2 K₂ α A ∈ rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g
    rw [hΓ]
    constructor
    · intro h
      refine ⟨⟨A, rfl⟩, (exceptional_Lang_root_rank_one_data .G2 K₂ α).2.2.2.2.1 A, ?_⟩
      change twistedEntrywise z (σ : K₂ →+* K₂) (rootSL2 .G2 K₂ α A) = rootSL2 .G2 K₂ α A
      rw [← hM, h]
    · rintro ⟨-, -, h⟩
      exact hinj (by rw [hM]; exact h)
  obtain ⟨P, -, hP, -, hcent⟩ :=
    even_quadratic_semilinear_SL2_fixed_matrix_group K K₂ hdeg σ hσ M hinvol
  refine ⟨P, ?_, ?_⟩
  · rw [← hfix]
    exact hP
  · rw [← hfix]
    exact hcent

theorem isQuasisimple_of_rootSL2_comap_eq (hK4 : 4 ≤ Nat.card K) {α : Fin Tag.G2.rank → ℤ}
    {R : Subgroup (ModGL .G2 K₂)} (hR : R ≤ rootRankOneGroup .G2 K₂ α) {P : GL (Fin 2) K₂}
    (hRP : R.comap (rootSL2 .G2 K₂ α) =
      (Matrix.SpecialLinearGroup.map (algebraMap K K₂)).range.map (conjSL P)) :
    CFSG.IsQuasisimple R := by
  have hSLinj : Function.Injective (Matrix.SpecialLinearGroup.map (n := Fin 2)
      (algebraMap K K₂)) := by
    intro A B h
    ext i j
    have h1 := congrArg (fun X : SL2 K₂ => (X : Matrix (Fin 2) (Fin 2) K₂) i j) h
    simp only [Matrix.SpecialLinearGroup.map_apply_coe, RingHom.mapMatrix_apply,
      Matrix.map_apply] at h1
    exact (algebraMap K K₂).injective h1
  have hPinj : Function.Injective (conjSL P) := fun A B h => by
    have h1 := congrArg (conjSL P⁻¹) h
    rwa [← conjSL_mul, ← conjSL_mul, inv_mul_cancel, conjSL_one, conjSL_one] at h1
  have hinj : Function.Injective (rootSL2 .G2 K₂ α) := rootSL2_injective_of_field α
  have hmap : (R.comap (rootSL2 .G2 K₂ α)).map (rootSL2 .G2 K₂ α) = R := by
    rw [Subgroup.map_comap_eq]
    exact inf_of_le_right hR
  let e : SL2 K ≃* R :=
    ((((MonoidHom.ofInjective hSLinj).trans (Subgroup.equivMapOfInjective _ _ hPinj)).trans
      (MulEquiv.subgroupCongr hRP.symm)).trans
        (Subgroup.equivMapOfInjective _ _ hinj)).trans (MulEquiv.subgroupCongr hmap)
  exact CFSG.LocalCores.isQuasisimple_of_mulEquiv e
    (isQuasisimple_SL2 (exists_finset_card_four hK4))

theorem comm_and_two_generated_of_injective_torusGroup {L : Type} [Field L] [Finite L]
    {G : Type*} [Group G] (f : G →* ModGL .G2 L) (hf : Function.Injective f)
    (hT : ∀ x, f x ∈ torusGroup .G2 L) (S : Subgroup G) :
    (∀ x y : S, x * y = y * x) ∧ ∃ x y : S, Subgroup.closure {x, y} = ⊤ := by
  obtain ⟨e, -⟩ := G2_F4_torus_coordinates .G2 (Or.inl rfl) L
  have hcod : Function.Injective (f.codRestrict _ hT) := fun a b h => hf (congrArg Subtype.val h)
  exact comm_and_two_generated_of_injective
    (e.symm.toMonoidHom.comp ((f.codRestrict _ hT).comp S.subtype))
    (e.symm.injective.comp (hcod.comp S.subtype_injective))

theorem commutator_self_le {G : Type*} [Group G] (D : Subgroup G) : ⁅D, D⁆ ≤ D :=
  Subgroup.commutator_le.2 fun x hx y hy => by
    rw [commutatorElement_def]
    exact D.mul_mem (D.mul_mem (D.mul_mem hx hy) (D.inv_mem hx)) (D.inv_mem hy)

theorem qplus_prime_element_centralizer (hK : Odd (Nat.card K)) {p : ℕ} (hp : p.Prime)
    (hp3 : 3 < p) (hpq : p ∣ Nat.card K + 1) (hdeg : Module.finrank K K₂ = 2) (σ : K₂ ≃+* K₂)
    (hσ : ∀ c, σ c = c ^ Nat.card K) {g z : ModGL .G2 K₂} (hg : g ∈ adjointGroup .G2 K₂)
    (hzdef : z = g * (Units.map (entrywiseHom (σ : K₂ →+* K₂)) g)⁻¹)
    (hz : z ∈ monomialSubgroup .G2 K₂)
    (hw : ∀ v : Fin Tag.G2.rank → ℤ, weylQuotientHom .G2 K₂ ⟨z, hz⟩ • v = -v)
    (a : Fin Tag.G2.rank → K₂ˣ) (ha : orderOf (rootDiagUnit .G2 a) = p) :
    (rootCharKernel a = ∅ →
      conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a} =
        torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g ∧
      (∀ x ∈ conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a},
        ∀ y ∈ conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a},
          x * y = y * x) ∧
      ∀ S : Sylow 2 (conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a} :
          Subgroup (ModGL .G2 K₂)),
        (∀ x y : S, x * y = y * x) ∧ ∃ x y : S, Subgroup.closure {x, y} = ⊤) ∧
    (rootCharKernel a ≠ ∅ → ∃ α : Fin Tag.G2.rank → ℤ, IsRoot .G2 α ∧
      rootCharKernel a = {α, -α} ∧
      ⁅conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a},
          conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a}⁆ =
        rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g ∧
      (conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a}) ⊓
          Subgroup.centralizer ((rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g :
            Subgroup (ModGL .G2 K₂)) : Set (ModGL .G2 K₂)) =
        (Subgroup.center (conjEntrywiseImage K g ⊓
          Subgroup.centralizer {rootDiagUnit .G2 a} : Subgroup (ModGL .G2 K₂))).map
          (conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a}).subtype ∧
      (Subgroup.center (conjEntrywiseImage K g ⊓
          Subgroup.centralizer {rootDiagUnit .G2 a} : Subgroup (ModGL .G2 K₂))).map
          (conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a}).subtype ≤
        torusGroup .G2 K₂ ∧
      ∀ S : Sylow 2 (Subgroup.center (conjEntrywiseImage K g ⊓
          Subgroup.centralizer {rootDiagUnit .G2 a} : Subgroup (ModGL .G2 K₂))),
        (∀ x y : S, x * y = y * x) ∧ ∃ x y : S, Subgroup.closure {x, y} = ⊤) := by
  classical
  obtain ⟨hfin, -, -⟩ := quadratic_frobenius hdeg σ hσ
  have : Finite K₂ := hfin
  have hq2 := natCard_eq_sq_of_finrank_eq_two hdeg
  have hq1 : 1 ≤ Nat.card K := Nat.card_pos
  have hodd₂ : Odd (Nat.card K₂) := by
    rw [hq2]
    exact hK.pow
  have hpq₂ : p ∣ Nat.card K₂ - 1 := by
    refine hpq.trans ⟨Nat.card K - 1, ?_⟩
    rw [hq2]
    zify [hq1, Nat.one_le_pow 2 _ hq1]
    ring
  have hq4 : 4 ≤ Nat.card K := by
    have := Nat.le_of_dvd (Nat.succ_pos _) hpq
    have := five_le_of_prime_of_three_lt hp hp3
    omega
  have hΓ := conjEntrywiseImage_eq_fixed σ hσ hg hzdef
  have hΓC : conjEntrywiseImage K g ≤ adjointGroup .G2 K₂ := by
    rw [hΓ]
    exact inf_le_left
  have hHcomm := (triangular_borel_structure.{0, 0} .G2 K₂).1
  have hDM : conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a} =
      conjEntrywiseImage K g ⊓ toralCentralizer .G2 K₂ a := by
    rw [toralCentralizer, ← inf_assoc, inf_of_le_left hΓC]
  have hcases := toral_centralizer_cases_G2 K₂ hodd₂ hp hp3 hpq₂ a ha
  set D := conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a} with hDdef
  constructor
  · intro hker
    rcases hcases with ⟨⟨-, hMH, -⟩, -⟩ | ⟨⟨α, -, hα, -⟩, -⟩
    · have hD : D = torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g := by
        rw [hDM, hMH, inf_comm]
      have hDH : ∀ x ∈ D, x ∈ torusGroup .G2 K₂ := fun x hx => by
        rw [hD] at hx
        exact hx.1
      refine ⟨hD, fun x hx y hy => hHcomm x (hDH x hx) y (hDH y hy), fun S => ?_⟩
      exact comm_and_two_generated_of_injective_torusGroup D.subtype D.subtype_injective
        (fun x => hDH x x.2) (S : Subgroup D)
    · exact absurd (hα.symm.trans hker) (Set.insert_nonempty _ _).ne_empty
  · intro hker
    rcases hcases with ⟨⟨hker', -, -⟩, -⟩ |
      ⟨⟨α, hαr, hkerα, hMQ, hMset, -, -, hMcomm, hMZ, hMZH, -⟩, -⟩
    · exact absurd hker' hker
    set M := toralCentralizer .G2 K₂ a with hMdef
    have hL : rootRankOneGroup .G2 K₂ α = rootSubgroup .G2 K₂ α ⊔ rootSubgroup .G2 K₂ (-α) :=
      (exceptional_Lang_root_rank_one_torus_transport .G2 K₂ hαr).1
    rw [← hL] at hMQ hMset hMcomm hMZ
    obtain ⟨P, hPfix, hPcent⟩ := rootSL2_comap_fixed_eq hK hdeg σ hσ hg hzdef hz hw hαr
    set R := rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g with hRdef
    have hRq : CFSG.IsQuasisimple R := isQuasisimple_of_rootSL2_comap_eq hq4 inf_le_left hPfix
    have hRperf : ⁅R, R⁆ = R := Subgroup.isPerfect_iff.1 hRq.1
    have hQM : rootRankOneGroup .G2 K₂ α ≤ M := by
      rw [hMQ]
      exact le_sup_right
    have hDle : D ≤ M := by
      rw [hDM]
      exact inf_le_right
    have hRD : R ≤ D := by
      intro r hr
      rw [hDM]
      exact ⟨hr.2, hQM hr.1⟩
    have hcentM : ∀ y ∈ D, (∀ r ∈ R, r * y = y * r) → y ∈ (Subgroup.center M).map M.subtype := by
      intro y hyD hyR
      have hyM := hDle hyD
      have hyset : y ∈ (torusGroup .G2 K₂ : Set (ModGL .G2 K₂)) *
          (rootRankOneGroup .G2 K₂ α : Set (ModGL .G2 K₂)) := by
        rw [← hMset]
        exact hyM
      have hyQ := commute_rootSL2_of_commute_fixed hαr hPcent hyset
        (fun A hA => (hyR _ hA).symm)
      rw [← hMZ]
      refine ⟨hyM, Subgroup.mem_centralizer_iff.2 fun q hq => ?_⟩
      obtain ⟨A, rfl⟩ := MonoidHom.mem_range.1 hq
      exact (hyQ A).symm
    have hcentD : D ⊓ Subgroup.centralizer (R : Set (ModGL .G2 K₂)) =
        (Subgroup.center D).map D.subtype := by
      refine le_antisymm (fun y hy => ?_) ?_
      · obtain ⟨hyD, hyC⟩ := Subgroup.mem_inf.1 hy
        obtain ⟨m, hm, rfl⟩ := hcentM y hyD fun r hr => Subgroup.mem_centralizer_iff.1 hyC r hr
        refine ⟨⟨m, hyD⟩, Subgroup.mem_center_iff.2 fun d => Subtype.ext ?_, rfl⟩
        have h1 := congrArg Subtype.val (Subgroup.mem_center_iff.1 hm ⟨d, hDle d.2⟩)
        exact h1
      · rintro _ ⟨d, hd, rfl⟩
        refine ⟨d.2, Subgroup.mem_centralizer_iff.2 fun r hr => ?_⟩
        exact congrArg Subtype.val (Subgroup.mem_center_iff.1 hd ⟨r, hRD hr⟩)
    have hZH : (Subgroup.center D).map D.subtype ≤ torusGroup .G2 K₂ := by
      rw [← hcentD]
      intro y hy
      obtain ⟨hyD, hyC⟩ := Subgroup.mem_inf.1 hy
      exact hMZH (hcentM y hyD fun r hr => Subgroup.mem_centralizer_iff.1 hyC r hr)
    refine ⟨α, hαr, hkerα, le_antisymm (le_inf ?_ ?_)
      (hRperf.symm.le.trans (Subgroup.commutator_mono hRD hRD)), hcentD, hZH, fun S => ?_⟩
    · rw [← hMcomm]
      exact Subgroup.commutator_mono hDle hDle
    · exact (commutator_self_le D).trans inf_le_left
    · exact comm_and_two_generated_of_injective_torusGroup
        (D.subtype.comp (Subgroup.center D).subtype)
        (D.subtype_injective.comp (Subgroup.center D).subtype_injective)
        (fun x => hZH ⟨x, x.2, rfl⟩) S.toSubgroup


theorem odd_G2_qplus_toral_Sylow_and_fixed_root_centralizers (K : Type) [Field K] [Finite K]
    (hK : Odd (Nat.card K)) {p : ℕ} (hp : p.Prime) (hp3 : 3 < p) (hpq : p ∣ Nat.card K + 1)
    (K₂ : Type) [Field K₂] [Algebra K K₂] (hdeg : Module.finrank K K₂ = 2) (σ : K₂ ≃+* K₂)
    (hσ : ∀ c, σ c = c ^ Nat.card K) :
    ∃ g z : ModGL .G2 K₂, g ∈ adjointGroup .G2 K₂ ∧ z ∈ adjointGroup .G2 K₂ ∧
      z = g * (Units.map (entrywiseHom (σ : K₂ →+* K₂)) g)⁻¹ ∧
      (∃ hz : z ∈ monomialSubgroup .G2 K₂,
        ∀ v : Fin Tag.G2.rank → ℤ, weylQuotientHom .G2 K₂ ⟨z, hz⟩ • v = -v) ∧
      conjEntrywiseImage K g =
        adjointGroup .G2 K₂ ⊓ (twistedEntrywise z (σ : K₂ →+* K₂)).eqLocus (MonoidHom.id _) ∧
      (∀ y, twistedEntrywise z (σ : K₂ →+* K₂) (twistedEntrywise z (σ : K₂ →+* K₂) y) = y) ∧
      Nonempty ((torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g : Subgroup (ModGL .G2 K₂)) ≃*
        Multiplicative (ZMod (Nat.card K + 1)) × Multiplicative (ZMod (Nat.card K + 1))) ∧
      (∃ S : Sylow p (conjEntrywiseImage K g), (S : Subgroup (conjEntrywiseImage K g)) ≤
        (torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g).subgroupOf (conjEntrywiseImage K g)) ∧
      (∃ E : Subgroup (ModGL .G2 K₂), (∀ h, h ∈ E ↔ h ∈ torusGroup .G2 K₂ ∧ h ^ p = 1) ∧
        E ≤ torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g ∧ Nat.card E = p ^ 2 ∧
        (∀ x ∈ E, ∀ y ∈ E, x * y = y * x) ∧ ∀ x ∈ E, x ^ p = 1) ∧
      (∀ α : Fin Tag.G2.rank → ℤ, IsRoot .G2 α → ∃ P : GL (Fin 2) K₂,
        (rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g).comap (rootSL2 .G2 K₂ α) =
          (Matrix.SpecialLinearGroup.map (algebraMap K K₂)).range.map (conjSL P) ∧
        CFSG.IsQuasisimple
          (rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g : Subgroup (ModGL .G2 K₂))) ∧
      (∀ x ∈ torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g,
        ∃! a : Fin Tag.G2.rank → K₂ˣ, rootDiagUnit .G2 a = x) ∧
      ∀ a : Fin Tag.G2.rank → K₂ˣ,
        rootDiagUnit .G2 a ∈ torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g →
        orderOf (rootDiagUnit .G2 a) = p →
        (rootCharKernel a = ∅ →
          conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a} =
            torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g ∧
          (∀ x ∈ conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a},
            ∀ y ∈ conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a},
              x * y = y * x) ∧
          ∀ S : Sylow 2 (conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a} :
              Subgroup (ModGL .G2 K₂)),
            (∀ x y : S, x * y = y * x) ∧ ∃ x y : S, Subgroup.closure {x, y} = ⊤) ∧
        (rootCharKernel a ≠ ∅ → ∃ α : Fin Tag.G2.rank → ℤ, IsRoot .G2 α ∧
          rootCharKernel a = {α, -α} ∧
          ⁅conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a},
              conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a}⁆ =
            rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g ∧
          (conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a}) ⊓
              Subgroup.centralizer ((rootRankOneGroup .G2 K₂ α ⊓ conjEntrywiseImage K g :
                Subgroup (ModGL .G2 K₂)) : Set (ModGL .G2 K₂)) =
            (Subgroup.center (conjEntrywiseImage K g ⊓
              Subgroup.centralizer {rootDiagUnit .G2 a} : Subgroup (ModGL .G2 K₂))).map
              (conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a}).subtype ∧
          (Subgroup.center (conjEntrywiseImage K g ⊓
              Subgroup.centralizer {rootDiagUnit .G2 a} : Subgroup (ModGL .G2 K₂))).map
              (conjEntrywiseImage K g ⊓ Subgroup.centralizer {rootDiagUnit .G2 a}).subtype ≤
            torusGroup .G2 K₂ ∧
          ∀ S : Sylow 2 (Subgroup.center (conjEntrywiseImage K g ⊓
              Subgroup.centralizer {rootDiagUnit .G2 a} : Subgroup (ModGL .G2 K₂))),
            (∀ x y : S, x * y = y * x) ∧ ∃ x y : S, Subgroup.closure {x, y} = ⊤) := by
  classical
  obtain ⟨hfin, -, -⟩ := quadratic_frobenius hdeg σ hσ
  have : Finite K₂ := hfin
  have : Fact p.Prime := ⟨hp⟩
  have : Finite (Module.End K₂ (RootModule .G2 K₂)) := Module.finite_of_finite K₂
  have hq2 := natCard_eq_sq_of_finrank_eq_two hdeg
  have hq1 : 1 ≤ Nat.card K := Nat.card_pos
  have hdvd₂ : Nat.card K + 1 ∣ Nat.card K₂ - 1 := by
    refine ⟨Nat.card K - 1, ?_⟩
    rw [hq2]
    zify [hq1, Nat.one_le_pow 2 _ hq1]
    ring
  have hq4 : 4 ≤ Nat.card K := by
    have := Nat.le_of_dvd (Nat.succ_pos _) hpq
    have := five_le_of_prime_of_three_lt hp hp3
    omega
  have hodd₂ : Odd (Nat.card K₂) := by
    rw [hq2]
    exact hK.pow
  have h2 : (2 : K₂) ≠ 0 := Ring.two_ne_zero (ringChar_ne_two_of_odd_natCard hodd₂)
  obtain ⟨hinv, ω, hω, hσω⟩ := exists_frobenius_eq_neg hdeg σ hσ
  have hPn := quadraticTorusP_mul_nSL σ hω h2 hσω
  have hρC : ∀ (β : Fin Tag.G2.rank → ℤ) (A : SL2 K₂),
      rootSL2 .G2 K₂ β A ∈ adjointGroup .G2 K₂ :=
    fun β A => (exceptional_Lang_root_rank_one_data .G2 K₂ β).2.2.2.2.1 A
  obtain ⟨g, hgdef⟩ : ∃ g : ModGL .G2 K₂, g = rootSL2 .G2 K₂ g2a (quadraticTorusP ω hω h2)⁻¹ *
      rootSL2 .G2 K₂ g2v (quadraticTorusP ω hω h2)⁻¹ := ⟨_, rfl⟩
  have hg : g ∈ adjointGroup .G2 K₂ := by
    rw [hgdef]
    exact mul_mem (hρC _ _) (hρC _ _)
  obtain ⟨z, hzdef⟩ : ∃ z, z = g * (Units.map (entrywiseHom (σ : K₂ →+* K₂)) g)⁻¹ := ⟨_, rfl⟩
  have hzeq : z = rootWeylSL2 .G2 K₂ g2a (twoMulUnit ω hω h2) *
      rootWeylSL2 .G2 K₂ g2v (twoMulUnit ω hω h2) := by
    rw [hzdef, hgdef]
    exact rootSL2_pair_mul_entrywise_inv_eq (σ : K₂ →+* K₂) hPn
  obtain ⟨hzN, hw⟩ : ∃ hz : z ∈ monomialSubgroup .G2 K₂,
      ∀ v : Fin Tag.G2.rank → ℤ, weylQuotientHom .G2 K₂ ⟨z, hz⟩ • v = -v := by
    rw [hzeq]
    exact rootWeylSL2_pair_mem_monomial _
  have hzC : z ∈ adjointGroup .G2 K₂ := by
    rw [hzeq]
    exact mul_mem (hρC _ _) (hρC _ _)
  have hΓ := conjEntrywiseImage_eq_fixed σ hσ hg hzdef
  have hT := torusGroup_inf_eq_torusTorsion hzN hw (σ : K₂ →+* K₂) hσ hΓ
  have hHcomm := (triangular_borel_structure.{0, 0} .G2 K₂).1
  have hTΓ : torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g ≤ conjEntrywiseImage K g := inf_le_right
  have hcardΓ : Nat.card (conjEntrywiseImage K g) = CFSG.Open.ordG2 (Nat.card K) := by
    rw [natCard_conjEntrywiseImage, card_adjointGroup_G2]
  have hcardT : Nat.card (torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g : Subgroup (ModGL .G2 K₂)) =
      (Nat.card K + 1) ^ 2 := by
    rw [hT]
    exact natCard_torusTorsion hdvd₂
  have hidx : ¬ p ∣ ((torusGroup .G2 K₂ ⊓ conjEntrywiseImage K g).subgroupOf
      (conjEntrywiseImage K g)).index := by
    refine not_dvd_of_sq_mul_eq_ordG2 hq1 hp hp3 hpq ?_
    rw [← hcardΓ, ← hcardT, ← Nat.card_congr (Subgroup.subgroupOfEquivOfLe hTΓ).toEquiv]
    exact Subgroup.card_mul_index _
  refine ⟨g, z, hg, hzC, hzdef, ⟨hzN, hw⟩, hΓ,
    twistedEntrywise_twistedEntrywise (σ := (σ : K₂ →+* K₂)) hinv hzdef, ?_,
    exists_sylow_le_of_not_dvd_index hidx, ?_, fun α hα => ?_, fun x hx => ?_,
    fun a _ ha => qplus_prime_element_centralizer hK hp hp3 hpq hdeg σ hσ hg hzdef hzN hw a ha⟩
  · rw [hT]
    exact nonempty_torusTorsion_mulEquiv hdvd₂
  · have : NeZero p := ⟨hp.ne_zero⟩
    refine ⟨torusTorsion K₂ p, fun h => mem_torusTorsion_iff, ?_, natCard_torusTorsion
      (hpq.trans hdvd₂), fun x hx y hy => hHcomm x (torusTorsion_le_torusGroup p hx) y
        (torusTorsion_le_torusGroup p hy), fun x hx => (mem_torusTorsion_iff.1 hx).2⟩
    rw [hT]
    exact torusTorsion_mono hpq
  · obtain ⟨P, hP, -⟩ := rootSL2_comap_fixed_eq hK hdeg σ hσ hg hzdef hzN hw hα
    exact ⟨P, hP, isQuasisimple_of_rootSL2_comap_eq hq4 inf_le_left hP⟩
  · obtain ⟨a, rfl⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup hx.1
    exact ⟨a, rfl, fun b hb => rootDiagUnit_injective hb⟩

end CFSG.RankThree.Chevalley
