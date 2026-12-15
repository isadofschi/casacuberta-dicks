/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/F4ExplicitPos/BruhatNo117Part1.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: TauCeti `Coxeter.Geometric` split into `Geometric.{Basic,Integral,RankTwo,Sign,Transport}`.

public import CFSG.Assembly.Defs
public import CFSG.Assembly.GL83LieDefs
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
public import CFSG.Blueprint.ChevalleyUnits
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.CharacterTheory.Semidihedral.CentralHall
public import CFSG.CharacterTheory.Semidihedral.CentralQuotients
public import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
public import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.CharacterTheory.Semidihedral.Subgroups
public import CFSG.ClassicalGroups.Orthogonal.Basic
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalInvolution.Generic.Frame
public import CFSG.ClassicalInvolution.Generic.Induction
public import CFSG.ClassicalInvolution.Generic.InductionLocal
public import CFSG.ClassicalInvolution.Generic.QuadraticNorm
public import CFSG.ClassicalInvolution.Generic.Weyl
public import CFSG.ClassicalInvolution.Models.LinearPairs.RootSL2
public import CFSG.ClassicalInvolution.Q3.Basic
public import CFSG.ClassicalInvolution.Q3.LieSystem
public import CFSG.ClassicalInvolution.SL2Facts
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Foundations.QuasisimpleMulEquiv
public import CFSG.GroupTheory.LocalCores.Layer
public import CFSG.GroupTheory.LocalCores.PrimeSetCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.HardMathSupport.Foote.Coordinator.SplitFrame.Components
public import CFSG.HardMathSupport.Timmesfeld.ComponentBalance.I_11_3_TablesA
public import CFSG.HardMathSupport.Timmesfeld.Steinberg.ThreeChar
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
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.Braid
public import CFSG.LieType.Chevalley.C2E6MinusSixDefs
public import CFSG.LieType.Chevalley.C2E6MinusSixPoints
public import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
public import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
public import CFSG.LieType.Chevalley.C2E6UnitaryFourImages
public import CFSG.LieType.Chevalley.C2E6UnitaryFourLines
public import CFSG.LieType.Chevalley.Canonical
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.EvenTrialityTorusCoordinates
public import CFSG.LieType.Chevalley.ExceptionalFieldFourCoverEdge
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OrthogonalFoldedWeyl
public import CFSG.LieType.Chevalley.RootIdealNormality
public import CFSG.LieType.Chevalley.RootOps.All
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootWeightFiltrationData
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.SimpleRootComplement
public import CFSG.LieType.Chevalley.SimpleWeylComplement
public import CFSG.LieType.Chevalley.SimplyLacedFieldTwoCoverDecomp
public import CFSG.LieType.Chevalley.SylowOpposition
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.TrialityAllCharTorusCoordinates
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CentralExt.PerfectCover
public import CFSG.LieType.Steinberg.CentralExt.SUThree
public import CFSG.LieType.Steinberg.CentralExt.UnitaryThreeLift
public import CFSG.LieType.Steinberg.Classical.Symplectic.Basic
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.Catalog
public import CFSG.LieType.Universal.SpecialLinear
public import CFSG.LieType.Universal.SpecialLinearExtras
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.SymplecticExtras.Matrices
public import CFSG.LieType.Universal.SymplecticRoots
public import CFSG.LieType.Universal.Unitary.Extras.Torus
public import CFSG.LieType.Universal.Unitary.Roots.Levels
public import CFSG.LieType.Universal.Unitary.Roots.Monomial
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearAction
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBHigherLinearInnerParameters
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixCount
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierAlternatingSixGenerators
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenLongCentralizer
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentClassification.UniversalOrbitBlock
public import CFSG.LocalAnalysis.ComponentInitial.BinarySymplecticSixCoverCore
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LiftOddQuotient
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherBruhat
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionAlternating
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionSymmetric
public import CFSG.LocalAnalysis.ComponentInitial.OrthogonalSplitRootData
public import CFSG.LocalAnalysis.GLTheoremB.BlockDefs
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImageCompletion
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPreimages
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.PositiveNo117
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.UnipotentNo117Part2
public import CFSG.Monster.B.Geometry.ReducedWords
public import CFSG.Open.ClassicalInvolutionTheoremMilestoneDefs
public import CFSG.Open.GLADefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.CentralLiftU.UnitaryThreeCoprime
public import CFSG.RankThree.CentralLiftU.UnitaryThreeHeisenberg
public import CFSG.RankThree.CentralLiftU.UnitaryThreeSplit
public import CFSG.RankThree.E6.CoxeterSquareEisensteinLines
public import CFSG.RankThree.Lattice.SteinbergBIE6OrderThree
public import CFSG.RankThree.Lattice.SteinbergBIGenFoldedWeyl
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
public import CFSG.RankThree.PartOne.KE6.Phi3Kernel
public import CFSG.RankThree.PartOne.KF4.MinNative
public import CFSG.RankThree.PartOne.KF4.StrNative
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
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
public import CFSG.Timmesfeld.Orders.ExceptionalTwistedWeyl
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

@[expose] public section

public noncomputable section

namespace CFSG.StandardType.F4ExplicitPos.BruhatNo117

open CFSG CFSG.Blueprint.Chevalley CFSG.LieType CFSG.LieType.Chevalley
  CFSG.LieType.Chevalley.RootOps CFSG.LieType.Steinberg

open CFSG.LocalAnalysis.ComponentInitial CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley

open CFSG.StandardType.F4ExplicitPos.PositiveNo117 CFSG.StandardType.F4ExplicitPos.UnipotentNo117

open scoped Pointwise

variable {K : Type} [Field K]

theorem f4_positive_root_ideal_normality
    (R : Type) [CommRing R]
    {J S : Set (Fin Tag.F4.rank → ℤ)} (hJS : J ⊆ S)
    (hS : ∀ α ∈ S, IsRoot Tag.F4 α ∧ 0 < height α)
    (hclosed : ∀ α ∈ S, ∀ β ∈ J, ∀ a b : ℕ, 1 ≤ a → 1 ≤ b →
      IsRoot Tag.F4 (a • α + b • β) → a • α + b • β ∈ J) :
    rootSpan Tag.F4 R J ≤ rootSpan Tag.F4 R S ∧
      ((rootSpan Tag.F4 R J).subgroupOf (rootSpan Tag.F4 R S)).Normal := by
  set F := rootOperatorFamily Tag.F4
  have hle : rootSpan Tag.F4 R J ≤ rootSpan Tag.F4 R S :=
    iSup₂_le fun β hβ => le_iSup₂_of_le β (hJS hβ) le_rfl
  have hroot_le : ∀ β ∈ J, rootSubgroup Tag.F4 R β ≤ rootSpan Tag.F4 R J := fun β hβ =>
    le_iSup₂_of_le β hβ le_rfl
  have key : ∀ α ∈ S, ∀ (c : R), ∀ β ∈ J, ∀ d : R,
      pinnedX Tag.F4 R α c * pinnedX Tag.F4 R β d * (pinnedX Tag.F4 R α c)⁻¹ ∈
        rootSpan Tag.F4 R J := by
    intro α hα c β hβ d
    by_cases hab : α = β
    · subst hab
      have h : pinnedX Tag.F4 R α c * pinnedX Tag.F4 R α d * (pinnedX Tag.F4 R α c)⁻¹ =
          pinnedX Tag.F4 R α d := by
        rw [mul_inv_eq_iff_eq_mul, ← pinnedX_add, ← pinnedX_add, add_comm]
      rw [h]
      exact hroot_le α hβ (Subgroup.subset_closure ⟨_, rfl⟩)
    obtain ⟨hαr, hαp⟩ := hS α hα
    obtain ⟨hβr, hβp⟩ := hS β (hJS hβ)
    have hne : (⟨α, hαr⟩ : Root Tag.F4) ≠ ⟨β, hβr⟩ := fun h => hab (congrArg Subtype.val h)
    have hcomm := f4_ringCommContained_pos R ⟨α, hαr⟩ ⟨β, hβr⟩ hαp hβp hne
    have hx : pinnedX Tag.F4 R α c ∈ F.ringRootSubgroup R ⟨α, hαr⟩ := by
      rw [← rootSubgroup_eq_ringRootSubgroup R hαr]
      exact Subgroup.subset_closure ⟨_, rfl⟩
    have hy : pinnedX Tag.F4 R β d ∈ F.ringRootSubgroup R ⟨β, hβr⟩ := by
      rw [← rootSubgroup_eq_ringRootSubgroup R hβr]
      exact Subgroup.subset_closure ⟨_, rfl⟩
    have hmem := hcomm _ hx _ hy
    have hcone : (⨆ (γ : Root Tag.F4)
        (_ : ∃ a b : ℕ, 1 ≤ a ∧ 1 ≤ b ∧ γ.1 = a • α + b • β),
        F.ringRootSubgroup R γ) ≤ rootSpan Tag.F4 R J := by
      refine iSup₂_le fun γ ⟨a, b, ha, hb, hγ⟩ => ?_
      rw [← rootSubgroup_eq_ringRootSubgroup R γ.2]
      refine hroot_le γ.1 ?_
      rw [hγ]
      exact hclosed α hα β hβ a b ha hb (hγ ▸ γ.2)
    have h1 := hcone hmem
    have h2 := mul_mem h1 (hroot_le β hβ (Subgroup.subset_closure ⟨d, rfl⟩))
    rwa [inv_mul_cancel_right] at h2
  refine ⟨hle, (Subgroup.normal_subgroupOf_iff_le_normalizer hle).2 ?_⟩
  refine iSup₂_le fun α hα => (Subgroup.closure_le _).2 ?_
  rintro _ ⟨c, rfl⟩
  have hmap : ∀ c : R, rootSpan Tag.F4 R J ≤
      (rootSpan Tag.F4 R J).comap (MulAut.conj (pinnedX Tag.F4 R α c)).toMonoidHom := fun c =>
    iSup₂_le fun β hβ => (Subgroup.closure_le _).2 (by
      rintro _ ⟨d, rfl⟩
      exact key α hα c β hβ d)
  rw [SetLike.mem_coe, Subgroup.mem_normalizer_iff]
  intro y
  refine ⟨fun hy => hmap c hy, fun hy => ?_⟩
  have h := hmap (-c) hy
  simp only [Subgroup.mem_comap, MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at h
  convert h using 1
  rw [← pinnedX_neg]
  group

theorem f4_simple_positive_root_complement
    (R : Type) [CommRing R] (i : Fin Tag.F4.rank) :
    rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1} ≤
        posUnipotent Tag.F4 R ∧
    ((rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1}).subgroupOf
      (posUnipotent Tag.F4 R)).Normal ∧
    (posUnipotent Tag.F4 R : Set (Module.End R (RootModule Tag.F4 R))ˣ) =
      (rootSubgroup Tag.F4 R (Pi.single i 1) : Set (Module.End R (RootModule Tag.F4 R))ˣ) *
        (rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1} :
          Set (Module.End R (RootModule Tag.F4 R))ˣ) ∧
    (posUnipotent Tag.F4 R : Set (Module.End R (RootModule Tag.F4 R))ˣ) =
      (rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1} :
          Set (Module.End R (RootModule Tag.F4 R))ˣ) *
        (rootSubgroup Tag.F4 R (Pi.single i 1) : Set (Module.End R (RootModule Tag.F4 R))ˣ) ∧
    rootSubgroup Tag.F4 R (Pi.single i 1) ⊓
        rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1} = ⊥ ∧
    (∀ a ∈ rootSubgroup Tag.F4 R (Pi.single i 1),
      ∀ a' ∈ rootSubgroup Tag.F4 R (Pi.single i 1),
      ∀ b ∈ rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1},
      ∀ b' ∈ rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1},
        a * b = a' * b' → a = a' ∧ b = b') ∧
    ∀ a ∈ rootSubgroup Tag.F4 R (Pi.single i 1),
      ∀ a' ∈ rootSubgroup Tag.F4 R (Pi.single i 1),
      ∀ b ∈ rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1},
      ∀ b' ∈ rootSpan Tag.F4 R {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1},
        b * a = b' * a' → a = a' ∧ b = b' := by
  set Si : Set (Fin Tag.F4.rank → ℤ) :=
    {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1} with hSi
  set U := rootSubgroup Tag.F4 R (Pi.single i 1)
  set N := rootSpan Tag.F4 R Si
  have hpos1 : 0 < height (Pi.single i 1 : Fin Tag.F4.rank → ℤ) := by
    rw [height_single]; exact one_pos
  obtain ⟨hle, hnorm⟩ := f4_positive_root_ideal_normality R (J := Si)
    (S := {γ | IsRoot Tag.F4 γ ∧ 0 < height γ}) (fun γ hγ => ⟨hγ.1, hγ.2.1⟩) (fun γ hγ => hγ)
    (fun α hα β hβ a b ha hb hr => nsmul_add_nsmul_mem_complement hα.2 hβ.2.1 ha hb hr)
  have hnormal :
      posUnipotent Tag.F4 R ≤ Subgroup.normalizer (N : Set (Module.End R (RootModule Tag.F4 R))ˣ) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hle).1 hnorm
  have hU : U ≤ posUnipotent Tag.F4 R :=
    le_iSup₂_of_le (Pi.single i 1) ⟨isRoot_single Tag.F4 i, hpos1⟩ le_rfl
  have hsup := rootSubgroup_single_sup_rootSpan_complement R i
  have hinf : U ⊓ N = ⊥ := by
    refine eq_bot_iff.2 fun x hx => ?_
    obtain ⟨hxU, hxN⟩ := Subgroup.mem_inf.1 hx
    obtain ⟨c, rfl⟩ := mem_rootSubgroup.1 hxU
    have hfin : Si.Finite := (finite_setOf_isRoot Tag.F4).subset fun γ hγ => hγ.1
    set s := hfin.toFinset
    let β : Fin s.card → Fin Tag.F4.rank → ℤ := fun k => (s.equivFin.symm k : Fin Tag.F4.rank → ℤ)
    have hβinj : Function.Injective β := fun k l h =>
      s.equivFin.symm.injective (Subtype.ext h)
    have hβS : ∀ k, β k ∈ Si := fun k => hfin.mem_toFinset.1 (s.equivFin.symm k).2
    have hβrange : Set.range β = Si := by
      ext γ
      refine ⟨fun ⟨k, hk⟩ => hk ▸ hβS k, fun hγ => ⟨s.equivFin ⟨γ, hfin.mem_toFinset.2 hγ⟩, ?_⟩⟩
      simp [β]
    obtain ⟨d, -, hd⟩ := (f4_bijOn_prod_pinnedX R (S := Si) (fun γ hγ => ⟨hγ.1, hγ.2.1⟩)
      (fun α hα β' hβ' a b ha hb hr => nsmul_add_nsmul_mem_complement hα.2.1 hβ'.2.1 ha hb hr)
      β hβinj hβrange).2.2 hxN
    let γ : Fin (s.card + 1) → Fin Tag.F4.rank → ℤ := Fin.cons (Pi.single i 1) β
    have hγinj : Function.Injective γ :=
      Fin.cons_injective_iff.2 ⟨fun ⟨k, hk⟩ => (hβS k).2.2 hk, hβinj⟩
    have hγpos : ∀ k, IsRoot Tag.F4 (γ k) ∧ 0 < height (γ k) := fun k => by
      refine Fin.cases ⟨isRoot_single Tag.F4 i, hpos1⟩ (fun k => ?_) k
      exact ⟨(hβS k).1, (hβS k).2.1⟩
    have hprod := (positive_root_product_injectivity_w R γ hγinj hγpos).2
      (a₁ := Fin.cons c 0) (a₂ := Fin.cons 0 d)
    have heq :
        (List.ofFn fun k => pinnedX Tag.F4 R (γ k) ((Fin.cons c 0 : Fin (s.card + 1) → R) k)).prod =
          (List.ofFn fun k =>
            pinnedX Tag.F4 R (γ k) ((Fin.cons 0 d : Fin (s.card + 1) → R) k)).prod := by
      simp only [List.ofFn_succ, Fin.cons_zero, Fin.cons_succ, List.prod_cons, γ, Pi.zero_apply,
        pinnedX_zero, List.ofFn_const, List.prod_replicate, one_pow, mul_one, one_mul]
      exact hd.symm
    have hc := congrFun (hprod heq) 0
    simp only [Fin.cons_zero] at hc
    rw [hc, pinnedX_zero]
    exact Subgroup.one_mem _
  have hprod1 : (posUnipotent Tag.F4 R : Set (Module.End R (RootModule Tag.F4 R))ˣ) =
      (U : Set (Module.End R (RootModule Tag.F4 R))ˣ) *
        (N : Set (Module.End R (RootModule Tag.F4 R))ˣ) := by
    rw [← hsup, Subgroup.coe_mul_of_left_le_normalizer_right U N (hU.trans hnormal)]
  have hprod2 : (posUnipotent Tag.F4 R : Set (Module.End R (RootModule Tag.F4 R))ˣ) =
      (N : Set (Module.End R (RootModule Tag.F4 R))ˣ) *
        (U : Set (Module.End R (RootModule Tag.F4 R))ˣ) := by
    rw [← hsup, sup_comm, Subgroup.coe_mul_of_right_le_normalizer_left N U (hU.trans hnormal)]
  refine ⟨hle, hnorm, hprod1, hprod2, hinf, fun a ha a' ha' b hb b' hb' h => ?_,
    fun a ha a' ha' b hb b' hb' h => ?_⟩
  · have hm : a'⁻¹ * a = b' * b⁻¹ := by
      rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← h, mul_inv_cancel_right]
    have h1 : a'⁻¹ * a ∈ U ⊓ N :=
      Subgroup.mem_inf.2 ⟨mul_mem (inv_mem ha') ha, hm ▸ mul_mem hb' (inv_mem hb)⟩
    rw [hinf, Subgroup.mem_bot, inv_mul_eq_one] at h1
    subst h1
    exact ⟨rfl, mul_left_cancel h⟩
  · have hm : a * a'⁻¹ = b⁻¹ * b' := by
      rw [mul_inv_eq_iff_eq_mul, mul_assoc, ← h, inv_mul_cancel_left]
    have h1 : a * a'⁻¹ ∈ U ⊓ N :=
      Subgroup.mem_inf.2 ⟨mul_mem ha (inv_mem ha'), hm ▸ mul_mem (inv_mem hb) hb'⟩
    rw [hinf, Subgroup.mem_bot, mul_inv_eq_one] at h1
    subst h1
    exact ⟨rfl, mul_right_cancel h⟩

theorem f4_simple_Weyl_positive_complement
    (R : Type) [CommRing R] (i : Fin Tag.F4.rank)
    (t : Rˣ) :
    (posComplement Tag.F4 R i).map (MulAut.conj (weylElt Tag.F4 R i t)).toMonoidHom =
        posComplement Tag.F4 R i ∧
    (rootSubgroup Tag.F4 R (Pi.single i 1)).map (MulAut.conj (weylElt Tag.F4 R i t)).toMonoidHom =
      rootSubgroup Tag.F4 R (-Pi.single i 1) ∧
    ((posUnipotent Tag.F4 R).map (MulAut.conj (weylElt Tag.F4 R i t)).toMonoidHom :
        Set (Module.End R (RootModule Tag.F4 R))ˣ) =
      SetLike.coe (rootSubgroup Tag.F4 R (-Pi.single i 1)) * SetLike.coe (posComplement Tag.F4 R i)
          ∧
    ((posUnipotent Tag.F4 R).map (MulAut.conj (weylElt Tag.F4 R i t)).toMonoidHom :
        Set (Module.End R (RootModule Tag.F4 R))ˣ) =
      SetLike.coe (posComplement Tag.F4 R i) * SetLike.coe (rootSubgroup Tag.F4 R (-Pi.single i 1))
          ∧
    ((posComplement Tag.F4 R i).subgroupOf
      ((posUnipotent Tag.F4 R).map (MulAut.conj (weylElt Tag.F4 R i t)).toMonoidHom)).Normal ∧
    rootSubgroup Tag.F4 R (-Pi.single i 1) ⊓ posComplement Tag.F4 R i = ⊥ ∧
    (∀ a ∈ rootSubgroup Tag.F4 R (-Pi.single i 1), ∀ a' ∈ rootSubgroup Tag.F4 R (-Pi.single i 1),
      ∀ b ∈ posComplement Tag.F4 R i, ∀ b' ∈ posComplement Tag.F4 R i,
        a * b = a' * b' → a = a' ∧ b = b') ∧
    ∀ a ∈ rootSubgroup Tag.F4 R (-Pi.single i 1), ∀ a' ∈ rootSubgroup Tag.F4 R (-Pi.single i 1),
      ∀ b ∈ posComplement Tag.F4 R i, ∀ b' ∈ posComplement Tag.F4 R i,
        b * a = b' * a' → a = a' ∧ b = b' := by
  obtain ⟨-, hnorm, -, -, -, -, -⟩ := f4_simple_positive_root_complement R i
  have hS : (posComplement Tag.F4 R i).map (MulAut.conj (weylElt Tag.F4 R i t)).toMonoidHom =
      posComplement Tag.F4 R i := by
    simp only [posComplement]
    rw [map_conj_weylElt_rootSpan R i t
      (S := {γ | IsRoot Tag.F4 γ ∧ 0 < height γ ∧ γ ≠ Pi.single i 1}) fun γ hγ => hγ.1]
    congr 1
    exact (bijOn_reflect i).image_eq
  set n := weylElt Tag.F4 R i t
  set Ustar := posComplement Tag.F4 R i
  set U := rootSubgroup Tag.F4 R (Pi.single i 1)
  set V := rootSubgroup Tag.F4 R (-Pi.single i 1)
  have hU : U.map (MulAut.conj n).toMonoidHom = V := by
    rw [map_conj_weylElt_rootSubgroup' R i t (isRoot_single Tag.F4 i), reflect_single_self]
  have hplus : (posUnipotent Tag.F4 R).map (MulAut.conj n).toMonoidHom = V ⊔ Ustar := by
    rw [← rootSubgroup_single_sup_rootSpan_complement R i, Subgroup.map_sup, hU]
    exact congrArg (V ⊔ ·) hS
  have hUplus : posUnipotent Tag.F4 R ≤ Subgroup.normalizer (Ustar : Set (Module.End R
      (RootModule Tag.F4 R))ˣ) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer (iSup₂_le fun γ hγ =>
      le_iSup₂_of_le γ ⟨hγ.1, hγ.2.1⟩ le_rfl)).1 hnorm
  have hn : n ∈ Subgroup.normalizer (Ustar : Set (Module.End R (RootModule Tag.F4 R))ˣ) := by
    rw [Subgroup.mem_normalizer_iff_conj_image_eq]
    have h := congrArg SetLike.coe hS
    rw [Subgroup.coe_map] at h
    exact h
  have hVN : V ≤ Subgroup.normalizer (Ustar : Set (Module.End R (RootModule Tag.F4 R))ˣ) := by
    rw [← hU]
    rintro _ ⟨x, hx, rfl⟩
    have hx' := hUplus ((le_iSup₂_of_le (Pi.single i 1)
      ⟨isRoot_single Tag.F4 i, by rw [height_single]; exact one_pos⟩ le_rfl :
        U ≤ posUnipotent Tag.F4 R) hx)
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    exact mul_mem (mul_mem hn hx') (inv_mem hn)
  have hsupN : V ⊔ Ustar ≤
      Subgroup.normalizer (Ustar : Set (Module.End R (RootModule Tag.F4 R))ˣ) :=
    sup_le hVN Subgroup.le_normalizer
  have hinf : V ⊓ Ustar = ⊥ := by
    refine eq_bot_iff.2 fun g hg => ?_
    obtain ⟨hgV, hgU⟩ := Subgroup.mem_inf.1 hg
    have h1 : g ∈ posUnipotent Tag.F4 R ⊓ negUnipotent Tag.F4 R := Subgroup.mem_inf.2
      ⟨(iSup₂_le fun γ hγ => le_iSup₂_of_le γ ⟨hγ.1, hγ.2.1⟩ le_rfl : Ustar ≤ _) hgU,
        (le_iSup₂_of_le (-Pi.single i 1)
          ⟨isRoot_neg_single Tag.F4 i, by rw [height_neg, height_single]; omega⟩ le_rfl :
            V ≤ negUnipotent Tag.F4 R) hgV⟩
    rwa [CFSG.Blueprint.Chevalley.posUnipotent_inf_negUnipotent Tag.F4 R] at h1
  refine ⟨hS, hU, ?_, ?_, ?_, hinf, fun a ha a' ha' b hb b' hb' h => ?_,
    fun a ha a' ha' b hb b' hb' h => ?_⟩
  · rw [hplus, Subgroup.coe_mul_of_left_le_normalizer_right V Ustar hVN]
  · rw [hplus, sup_comm, Subgroup.coe_mul_of_right_le_normalizer_left Ustar V hVN]
  · rw [hplus]
    exact (Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_right).2 hsupN
  · have hm : a'⁻¹ * a = b' * b⁻¹ := by
      rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, ← h, mul_inv_cancel_right]
    have h1 : a'⁻¹ * a ∈ V ⊓ Ustar :=
      Subgroup.mem_inf.2 ⟨mul_mem (inv_mem ha') ha, hm ▸ mul_mem hb' (inv_mem hb)⟩
    rw [hinf, Subgroup.mem_bot, inv_mul_eq_one] at h1
    subst h1
    exact ⟨rfl, mul_left_cancel h⟩
  · have hm : a * a'⁻¹ = b⁻¹ * b' := by
      rw [mul_inv_eq_iff_eq_mul, mul_assoc, ← h, inv_mul_cancel_left]
    have h1 : a * a'⁻¹ ∈ V ⊓ Ustar :=
      Subgroup.mem_inf.2 ⟨mul_mem ha (inv_mem ha'), hm ▸ mul_mem (inv_mem hb) hb'⟩
    rw [hinf, Subgroup.mem_bot, mul_inv_eq_one] at h1
    subst h1
    exact ⟨rfl, mul_right_cancel h⟩

theorem f4_weylElt_mul_eq_of_mem_borelGroup
    (i : Fin Tag.F4.rank) {b : ModGL Tag.F4 K}
    (hb : b ∈ borelGroup Tag.F4 K) :
    ∃ b' ∈ borelGroup Tag.F4 K, ∃ c : K,
      weylElt Tag.F4 K i 1 * b = b' * (weylElt Tag.F4 K i 1 * xUnit Tag.F4 K i c) := by
  obtain ⟨-, -, -, -, hHU, -⟩ := triangular_borel_structure.{0, 0} Tag.F4 K
  obtain ⟨hle, -, -, hUN, -⟩ := f4_simple_positive_root_complement K i
  have hb' : b ∈ (torusGroup Tag.F4 K : Set (ModGL Tag.F4 K)) *
      (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) := by
    rw [← hHU]
    exact hb
  obtain ⟨h, hh, v, hv, rfl⟩ := hb'
  rw [SetLike.mem_coe, ← SetLike.mem_coe, hUN] at hv
  obtain ⟨u, hu, x, hx, rfl⟩ := hv
  obtain ⟨c, rfl⟩ := mem_rootSubgroup.1 hx
  set n := weylElt Tag.F4 K i 1
  have hnh : n * h * n⁻¹ ∈ torusGroup Tag.F4 K :=
    (Subgroup.mem_normalizer_iff.1 (weylElt_mem_normalizer_torus Tag.F4 K i 1) h).1 hh
  have hnu : n * u * n⁻¹ ∈ posComplement Tag.F4 K i := by
    rw [← (f4_simple_Weyl_positive_complement K i 1).1]
    exact ⟨u, hu, rfl⟩
  refine ⟨n * h * n⁻¹ * (n * u * n⁻¹),
    mul_mem ((le_sup_left : torusGroup Tag.F4 K ≤ borelGroup Tag.F4 K) hnh)
      ((le_sup_right : posUnipotent Tag.F4 K ≤ borelGroup Tag.F4 K) (hle hnu)), c, ?_⟩
  rw [pinnedX_single]
  group

theorem f4_exists_of_mem_bruhatCell_simple_mul
    {i : Fin Tag.F4.rank} {w : WeylGroup Tag.F4}
    {x : ModGL Tag.F4 K}
    (hx : x ∈ bruhatCell Tag.F4 K (simple Tag.F4 i) * bruhatCell Tag.F4 K w) :
    ∃ b ∈ borelGroup Tag.F4 K, ∃ b' ∈ borelGroup Tag.F4 K, ∃ c : K,
      x = b * (weylElt Tag.F4 K i 1 * xUnit Tag.F4 K i c) *
        canonicalRep (coxeterSystem Tag.F4) K w * b' := by
  obtain ⟨y, hy, z, hz, rfl⟩ := Set.mem_mul.1 hx
  obtain ⟨b₁, hb₁, b₂, hb₂, rfl⟩ := mem_bruhatCell.1 hy
  obtain ⟨b₃, hb₃, b₄, hb₄, rfl⟩ := mem_bruhatCell.1 hz
  obtain ⟨b', hb', c, hc⟩ := f4_weylElt_mul_eq_of_mem_borelGroup i (mul_mem hb₂ hb₃)
  refine ⟨b₁ * b', mul_mem hb₁ hb', b₄, hb₄, c, ?_⟩
  rw [canonicalRep_simple]
  calc b₁ * weylElt Tag.F4 K i 1 * b₂ * (b₃ * canonicalRep (coxeterSystem Tag.F4) K w * b₄) =
        b₁ * (weylElt Tag.F4 K i 1 * (b₂ * b₃)) *
          canonicalRep (coxeterSystem Tag.F4) K w * b₄ := by
        group
    _ = _ := by rw [hc]; group

theorem f4_bruhatCell_simple_mul_of_length_eq_add_one
    {i : Fin Tag.F4.rank}
    {w : WeylGroup Tag.F4}
    (h : (coxeterSystem Tag.F4).length (simple Tag.F4 i * w) =
      (coxeterSystem Tag.F4).length w + 1) :
    bruhatCell Tag.F4 K (simple Tag.F4 i) * bruhatCell Tag.F4 K w =
      bruhatCell Tag.F4 K (simple Tag.F4 i * w) := by
  have hn : weylElt Tag.F4 K i 1 * canonicalRep (coxeterSystem Tag.F4) K w =
      canonicalRep (coxeterSystem Tag.F4) K (simple Tag.F4 i * w) :=
    weylElt_mul_canonicalRep_of_length_eq h
  refine Set.Subset.antisymm (fun x hx => ?_) (fun x hx => ?_)
  · obtain ⟨b, hb, b', hb', c, rfl⟩ := f4_exists_of_mem_bruhatCell_simple_mul hx
    obtain ⟨b'', hb'', hc⟩ := exists_mul_canonicalRep_eq (w := w) (isRoot_single Tag.F4 i)
      (height_inv_smul_single_pos h) (Subgroup.subset_closure ⟨c, pinnedX_single Tag.F4 K i c⟩)
    refine mem_bruhatCell.2 ⟨b, hb, b'' * b', mul_mem hb'' hb', ?_⟩
    calc b * canonicalRep (coxeterSystem Tag.F4) K (simple Tag.F4 i * w) * (b'' * b') =
          b * (weylElt Tag.F4 K i 1 * canonicalRep (coxeterSystem Tag.F4) K w) *
            (b'' * b') := by
          rw [hn]
      _ = b * weylElt Tag.F4 K i 1 * (canonicalRep (coxeterSystem Tag.F4) K w * b'') * b' := by
          group
      _ = b * weylElt Tag.F4 K i 1 *
            (xUnit Tag.F4 K i c * canonicalRep (coxeterSystem Tag.F4) K w) * b' := by
          rw [hc]
      _ = _ := by group
  · obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hx
    have e : b * weylElt Tag.F4 K i 1 * 1 * (1 * canonicalRep (coxeterSystem Tag.F4) K w * b') =
        b * canonicalRep (coxeterSystem Tag.F4) K (simple Tag.F4 i * w) * b' := by
      rw [← hn]
      group
    rw [← e]
    exact mem_bruhatCell_simple_mul hb (one_mem _) (one_mem _) hb'

end CFSG.StandardType.F4ExplicitPos.BruhatNo117
end

end
