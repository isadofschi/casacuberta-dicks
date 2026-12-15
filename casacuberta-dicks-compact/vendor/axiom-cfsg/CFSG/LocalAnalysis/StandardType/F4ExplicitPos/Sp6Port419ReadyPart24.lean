/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/F4ExplicitPos/Sp6Port419ReadyPart24.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: TauCeti `Coxeter.Geometric` split into `Geometric.{Basic,Integral,RankTwo,Sign,Transport}`.

public import CFSG.Assembly.Defs
public import CFSG.Assembly.GL83LieDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.CharacterTheory.Semidihedral.CentralHall
public import CFSG.CharacterTheory.Semidihedral.CentralQuotients
public import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.ClassicalGroups.Orthogonal.Basic
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalInvolution.Generic.Frame
public import CFSG.ClassicalInvolution.Generic.Induction
public import CFSG.ClassicalInvolution.Generic.QuadraticNorm
public import CFSG.ClassicalInvolution.Generic.Weyl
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
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.Chevalley.C2E6MinusSixDefs
public import CFSG.LieType.Chevalley.C2E6MinusSixPoints
public import CFSG.LieType.Chevalley.C2E6UnitaryFourCompound
public import CFSG.LieType.Chevalley.C2E6UnitaryFourDefs
public import CFSG.LieType.Chevalley.C2E6UnitaryFourImages
public import CFSG.LieType.Chevalley.C2E6UnitaryFourLines
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.EvenTrialityTorusCoordinates
public import CFSG.LieType.Chevalley.ExceptionalFieldFourCoverEdge
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.LangStronglyOrthogonalCommute
public import CFSG.LieType.Chevalley.LongestElement
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.NativeRoots
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.RootOps.Family
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootWeightFiltrationData
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.RootWeightStabilizersGrading
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SimplyLacedFieldTwoCoverDecomp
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
public import CFSG.LieType.Steinberg.Adjoint.Brackets
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
public import CFSG.LieType.Steinberg.Adjoint.Comm
public import CFSG.LieType.Steinberg.Adjoint.Exp
public import CFSG.LieType.Steinberg.Adjoint.Group
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.Pairs
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CentralExt.PerfectCover
public import CFSG.LieType.Steinberg.CentralExt.SUThree
public import CFSG.LieType.Steinberg.CentralExt.UnitaryThreeLift
public import CFSG.LieType.Steinberg.Classical.SpinFrame.Basic
public import CFSG.LieType.Steinberg.Classical.SpinOdd.Frame
public import CFSG.LieType.Steinberg.Classical.Symplectic.Basic
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.ValidInputs
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedD4.Defs
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.Catalog
public import CFSG.LieType.Universal.SpecialLinearExtras
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.SymplecticExtras.Commutator
public import CFSG.LieType.Universal.SymplecticExtras.Matrices
public import CFSG.LieType.Universal.Unitary.Extras.Basic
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
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenLongCentralizer
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentInitial.BinarySymplecticSixCoverCore
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LiftOddQuotient
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionAlternating
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionSymmetric
public import CFSG.LocalAnalysis.GLTheoremB.BlockDefs
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImageCompletion
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.Sp6Port419ReadyPart20
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.Sp6Port419ReadyPart22
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.Sp6Port419ReadyPart23
public import CFSG.Monster.B.Geometry.F4Weyl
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
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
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

namespace CFSG.LieType.Steinberg.Adjoint
open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley IsNilpotent
open scoped Nat
open scoped commutatorElement
variable {τ : Tag}

namespace RootOperatorFamily'
variable {D : AdjData τ}

theorem comm_rat_of_not_isRoot_two_add_without117
    (F : RootOperatorFamily τ) (hD : D.Valid)
    (hτ : NoG2 τ) {R : Type} [CommRing R] [Algebra ℚ R]
    {α β : Root τ} (hne : α.1 ≠ β.1) (hne' : α.1 ≠ -β.1) (h : IsRoot τ (α.1 + β.1))
    (h21 : ¬IsRoot τ (2 • α.1 + β.1)) (c d : R) :
    F.elt R α c * F.elt R β d * F.elt R α (-c) * F.elt R β (-d) =
      F.elt R ⟨_, h⟩ ((coeff11_without117 F hD α β : R) * c * d) *
        eltOr F R (α.1 + 2 • β.1) ((coeff12_without117 F hD α β : R) * c * d ^ 2) := by
  have hli := linIndepPair_of_ne α.2 β.2 hne hne'
  have hβα : β.1 ≠ -α.1 := fun h' => hne' (by rw [h', neg_neg])
  have hz' := bracket_smul_without117 F hD hβα h c d
  have hγα : α.1 + β.1 ≠ -α.1 := ne_neg_of_linIndep'_without117 hli (i := 1) (j := 1) (k :=
      1) (l := 0)
    (by omega) (by simp) (by simp)
  have hαγ : ¬IsRoot τ (α.1 + (α.1 + β.1)) := by
    rwa [show α.1 + (α.1 + β.1) = 2 • α.1 + β.1 by rw [two_nsmul]; abel]
  have haz := commute_smul_without117 F hD (β := α) (γ := ⟨_, h⟩) hγα hαγ c
    (c * d * bracketCoeff_without117 F hD α β)
  rw [elt_eq_exp_without117 F, elt_eq_exp_without117 F, elt_eq_exp_without117 F,
      elt_eq_exp_without117 F, neg_smul, neg_smul,
    elt_eq_exp_without117 F]
  have hγβ : α.1 + β.1 ≠ -β.1 := ne_neg_of_linIndep'_without117 hli (i := 1) (j := 1) (k :=
      0) (l := 1)
    (by omega) (by simp) (by simp)
  have hβγeq : β.1 + (α.1 + β.1) = α.1 + 2 • β.1 := by rw [two_nsmul]; abel
  by_cases h12 : IsRoot τ (α.1 + 2 • β.1)
  · have hβγ : IsRoot τ (β.1 + (α.1 + β.1)) := by rwa [hβγeq]
    have hw' := bracket_smul_without117 F hD (β := β) (γ := ⟨_, h⟩) hγβ hβγ d
      (c * d * bracketCoeff_without117 F hD α β)
    rw [D_congr_without117 F (show (⟨_, hβγ⟩ : Root τ).1 = (⟨_, h12⟩ : Root τ).1 from hβγeq)] at hw'
    have hγ'α : α.1 + 2 • β.1 ≠ -α.1 := ne_neg_of_linIndep'_without117 hli (i := 1) (j := 2) (k :=
        1)
      (l := 0) (by omega) (by simp) (by simp)
    have hαγ' : ¬IsRoot τ (α.1 + (α.1 + 2 • β.1)) := by
      have := not_isRoot_nsmul_add_nsmul hτ α.2 β.2 hne hne' (i := 2) (j := 2) (by omega)
        (by omega) (by omega)
      rwa [show 2 • α.1 + 2 • β.1 = α.1 + (α.1 + 2 • β.1) by rw [two_nsmul α.1]; abel] at this
    have hγ'γ : α.1 + 2 • β.1 ≠ -(α.1 + β.1) := ne_neg_of_linIndep'_without117 hli (i := 1) (j := 2)
      (k := 1) (l := 1) (by omega) (by simp) (by simp)
    have hγγ' : ¬IsRoot τ (α.1 + β.1 + (α.1 + 2 • β.1)) := by
      have := not_isRoot_nsmul_add_nsmul hτ α.2 β.2 hne hne' (i := 2) (j := 3) (by omega)
        (by omega) (by omega)
      rwa [show 2 • α.1 + 3 • β.1 = α.1 + β.1 + (α.1 + 2 • β.1) by
        rw [two_nsmul α.1, show (3 : ℕ) = 2 + 1 from rfl, add_nsmul, one_nsmul]; abel] at this
    have hγ'β : α.1 + 2 • β.1 ≠ -β.1 := ne_neg_of_linIndep'_without117 hli (i := 1) (j := 2) (k :=
        0)
      (l := 1) (by omega) (by simp) (by simp)
    have hβγ' : ¬IsRoot τ (β.1 + (α.1 + 2 • β.1)) := by
      have := not_isRoot_nsmul_add_nsmul hτ α.2 β.2 hne hne' (i := 1) (j := 3) (by omega)
        (by omega) (by omega)
      rwa [show 1 • α.1 + 3 • β.1 = β.1 + (α.1 + 2 • β.1) by
        rw [show (3 : ℕ) = 2 + 1 from rfl, add_nsmul, one_nsmul, one_nsmul]; abel] at this
    have hN' : bracketCoeff_without117 F hD β ⟨_, h⟩ = 2 ∨ bracketCoeff_without117 F hD β ⟨_,
        h⟩ = -2 := by
      have := bracketCoeff_natAbs_without117 F hD (β := β) (γ := ⟨_, h⟩) hγβ hβγ
      rw [stringNorm_of_isRoot_without117 (by simpa using α.2)] at this
      omega
    rw [commutator_exp (isNilpotent_smul_D_without117 F α c) (isNilpotent_smul_D_without117 F β d)
        (isNilpotent_smul_D_without117 F ⟨_, h⟩ _) (isNilpotent_smul_D_without117 F ⟨_,
            h12⟩ _) hz' hw' haz
        (commute_smul_without117 F hD (β := α) (γ := ⟨_, h12⟩) hγ'α hαγ' c _)
        (commute_smul_without117 F hD (β := ⟨_, h⟩) (γ := ⟨_, h12⟩) hγ'γ hγγ' _ _)
        (commute_smul_without117 F hD (β := β) (γ := ⟨_, h12⟩) hγ'β hβγ' d _),
      eltOr_of_isRoot_without117 F R h12, elt_eq_exp_without117 F, coeff12_without117,
          dite_eq_left h, coeff11_without117]
    congr 2
    · ring_nf
    · rcases hN' with hN' | hN' <;> rw [hN']
      · rw [show bracketCoeff_without117 F hD α β * 2 / 2 = bracketCoeff_without117 F hD α
          β by omega,
          show d * (c * d * (bracketCoeff_without117 F hD α β : R)) * ((2 : ℤ) : R) =
            2 * ((bracketCoeff_without117 F hD α β : R) * c * d ^ 2) by push_cast; ring_nf,
          two_inv_smul_two_mul_smul_without117]
      · rw [show bracketCoeff_without117 F hD α β * -2 / 2 = -bracketCoeff_without117 F hD α
          β by omega,
          show d * (c * d * (bracketCoeff_without117 F hD α β : R)) * ((-2 : ℤ) : R) =
            2 * (((-bracketCoeff_without117 F hD α β : ℤ) : R) * c * d ^ 2) by push_cast; ring_nf,
          two_inv_smul_two_mul_smul_without117]
  · have hβγ : ¬IsRoot τ (β.1 + (α.1 + β.1)) := by rwa [hβγeq]
    have hbz := commute_smul_without117 F hD (β := β) (γ := ⟨_, h⟩) hγβ hβγ d
      (c * d * bracketCoeff_without117 F hD α β)
    rw [commutator_exp (w := 0) (isNilpotent_smul_D_without117 F α c)
        (isNilpotent_smul_D_without117 F β d)
        (isNilpotent_smul_D_without117 F ⟨_, h⟩ _) IsNilpotent.zero hz'
            (by rw [hbz.eq, sub_self]) haz
        (Commute.zero_right _) (Commute.zero_right _) (Commute.zero_right _),
      eltOr_of_not_isRoot_without117 F R h12, smul_zero, exp_zero, mul_one, mul_one,
          coeff11_without117]
    congr 2
    ring

theorem comm_rat_of_isRoot_two_add_without117
    (F : RootOperatorFamily τ) (hD : D.Valid)
    (hτ : NoG2 τ) {R : Type} [CommRing R] [Algebra ℚ R]
    {α β : Root τ} (hne : α.1 ≠ β.1) (hne' : α.1 ≠ -β.1) (h : IsRoot τ (α.1 + β.1))
    (h21 : IsRoot τ (2 • α.1 + β.1)) (c d : R) :
    F.elt R α c * F.elt R β d * F.elt R α (-c) * F.elt R β (-d) =
      F.elt R ⟨_, h⟩ ((coeff11_without117 F hD α β : R) * c * d) *
        F.elt R ⟨_, h21⟩ ((coeff21_without117 F hD α β : R) * c ^ 2 * d) := by
  have hli := linIndepPair_of_ne α.2 β.2 hne hne'
  have h12 : ¬IsRoot τ (α.1 + 2 • β.1) := fun h12 =>
    not_isRoot_add_two_and_two_add hτ α.2 β.2 hne hne' ⟨h12, h21⟩
  have hβα : β.1 ≠ -α.1 := fun h' => hne' (by rw [h', neg_neg])
  have hz' := bracket_smul_without117 F hD hβα h c d
  have hγα : α.1 + β.1 ≠ -α.1 := ne_neg_of_linIndep'_without117 hli (i := 1) (j := 1) (k :=
      1) (l := 0)
    (by omega) (by simp) (by simp)
  have hαγeq : α.1 + (α.1 + β.1) = 2 • α.1 + β.1 := by rw [two_nsmul]; abel
  have hαγ : IsRoot τ (α.1 + (α.1 + β.1)) := by rwa [hαγeq]
  have hu' := bracket_smul_without117 F hD (β := α) (γ := ⟨_, h⟩) hγα hαγ c
    (c * d * bracketCoeff_without117 F hD α β)
  rw [D_congr_without117 F (show (⟨_, hαγ⟩ : Root τ).1 = (⟨_, h21⟩ : Root τ).1 from hαγeq)] at hu'
  have hγβ : α.1 + β.1 ≠ -β.1 := ne_neg_of_linIndep'_without117 hli (i := 1) (j := 1) (k :=
      0) (l := 1)
    (by omega) (by simp) (by simp)
  have hβγ : ¬IsRoot τ (β.1 + (α.1 + β.1)) := by
    rwa [show β.1 + (α.1 + β.1) = α.1 + 2 • β.1 by rw [two_nsmul]; abel]
  have hγ''β : 2 • α.1 + β.1 ≠ -β.1 := ne_neg_of_linIndep'_without117 hli (i := 2) (j := 1) (k := 0)
    (l := 1) (by omega) (by simp) (by simp)
  have hβγ'' : ¬IsRoot τ (β.1 + (2 • α.1 + β.1)) := by
    have := not_isRoot_nsmul_add_nsmul hτ α.2 β.2 hne hne' (i := 2) (j := 2) (by omega)
      (by omega) (by omega)
    rwa [show 2 • α.1 + 2 • β.1 = β.1 + (2 • α.1 + β.1) by rw [two_nsmul β.1]; abel] at this
  have hγ''γ : 2 • α.1 + β.1 ≠ -(α.1 + β.1) := ne_neg_of_linIndep'_without117 hli (i := 2) (j := 1)
    (k := 1) (l := 1) (by omega) (by simp) (by simp)
  have hγγ'' : ¬IsRoot τ (α.1 + β.1 + (2 • α.1 + β.1)) := by
    have := not_isRoot_nsmul_add_nsmul hτ α.2 β.2 hne hne' (i := 3) (j := 2) (by omega)
      (by omega) (by omega)
    rwa [show 3 • α.1 + 2 • β.1 = α.1 + β.1 + (2 • α.1 + β.1) by
      rw [two_nsmul β.1, show (3 : ℕ) = 2 + 1 from rfl, add_nsmul, one_nsmul]; abel] at this
  have hγ''α : 2 • α.1 + β.1 ≠ -α.1 := ne_neg_of_linIndep'_without117 hli (i := 2) (j := 1) (k := 1)
    (l := 0) (by omega) (by simp) (by simp)
  have hαγ'' : ¬IsRoot τ (α.1 + (2 • α.1 + β.1)) := by
    have := not_isRoot_nsmul_add_nsmul hτ α.2 β.2 hne hne' (i := 3) (j := 1) (by omega)
      (by omega) (by omega)
    rwa [show 3 • α.1 + 1 • β.1 = α.1 + (2 • α.1 + β.1) by
      rw [show (3 : ℕ) = 2 + 1 from rfl, add_nsmul, one_nsmul, one_nsmul]; abel] at this
  have hN'' : bracketCoeff_without117 F hD α ⟨_, h⟩ = 2 ∨ bracketCoeff_without117 F hD α ⟨_,
      h⟩ = -2 := by
    have := bracketCoeff_natAbs_without117 F hD (β := α) (γ := ⟨_, h⟩) hγα hαγ
    rw [stringNorm_of_isRoot_without117 (by simpa using β.2)] at this
    omega
  rw [elt_eq_exp_without117 F, elt_eq_exp_without117 F, elt_eq_exp_without117 F,
      elt_eq_exp_without117 F, neg_smul, neg_smul,
    commutator_exp' (isNilpotent_smul_D_without117 F α c) (isNilpotent_smul_D_without117 F β d)
      (isNilpotent_smul_D_without117 F ⟨_, h⟩ _) (isNilpotent_smul_D_without117 F ⟨_,
          h21⟩ _) hz' hu'
      (commute_smul_without117 F hD (β := β) (γ := ⟨_, h⟩) hγβ hβγ d _)
      (commute_smul_without117 F hD (β := β) (γ := ⟨_, h21⟩) hγ''β hβγ'' d _)
      (commute_smul_without117 F hD (β := ⟨_, h⟩) (γ := ⟨_, h21⟩) hγ''γ hγγ'' _ _)
      (commute_smul_without117 F hD (β := α) (γ := ⟨_, h21⟩) hγ''α hαγ'' c _),
    elt_eq_exp_without117 F, elt_eq_exp_without117 F, coeff21_without117, dite_eq_left h,
        coeff11_without117]
  congr 2
  · ring_nf
  · rcases hN'' with hN'' | hN'' <;> rw [hN'']
    · rw [show bracketCoeff_without117 F hD α β * 2 / 2 = bracketCoeff_without117 F hD α β by omega,
        show c * (c * d * (bracketCoeff_without117 F hD α β : R)) * ((2 : ℤ) : R) =
          2 * ((bracketCoeff_without117 F hD α β : R) * c ^ 2 * d) by push_cast; ring_nf,
        two_inv_smul_two_mul_smul_without117]
    · rw [show bracketCoeff_without117 F hD α β * -2 / 2 = -bracketCoeff_without117 F hD α
        β by omega,
        show c * (c * d * (bracketCoeff_without117 F hD α β : R)) * ((-2 : ℤ) : R) =
          2 * (((-bracketCoeff_without117 F hD α β : ℤ) : R) * c ^ 2 * d) by push_cast; ring_nf,
        two_inv_smul_two_mul_smul_without117]

theorem comm_rat_without117
    (F : RootOperatorFamily τ) (hD : D.Valid)
    (hτ : NoG2 τ) {R : Type} [CommRing R] [Algebra ℚ R] {α β : Root τ}
    (hne : α.1 ≠ β.1) (hne' : α.1 ≠ -β.1) (c d : R) :
    F.elt R α c * F.elt R β d * F.elt R α (-c) * F.elt R β (-d) =
      eltOr F R (α.1 + β.1) ((coeff11_without117 F hD α β : R) * c * d) *
        eltOr F R (α.1 + 2 • β.1) ((coeff12_without117 F hD α β : R) * c * d ^ 2) *
          eltOr F R (2 • α.1 + β.1) ((coeff21_without117 F hD α β : R) * c ^ 2 * d) := by
  by_cases h : IsRoot τ (α.1 + β.1)
  · by_cases h21 : IsRoot τ (2 • α.1 + β.1)
    · have h12 : ¬IsRoot τ (α.1 + 2 • β.1) := fun h12 =>
        not_isRoot_add_two_and_two_add hτ α.2 β.2 hne hne' ⟨h12, h21⟩
      rw [comm_rat_of_isRoot_two_add_without117 F hD hτ hne hne' h h21,
          eltOr_of_isRoot_without117 F R h,
        eltOr_of_not_isRoot_without117 F R h12, eltOr_of_isRoot_without117 F R h21, mul_one]
    · rw [comm_rat_of_not_isRoot_two_add_without117 F hD hτ hne hne' h h21,
        eltOr_of_isRoot_without117 F R h,
        eltOr_of_not_isRoot_without117 F R h21, mul_one]
  · have h12 : ¬IsRoot τ (α.1 + 2 • β.1) := fun h12 =>
      h (isRoot_add_of_isRoot_add_two_smul β.2 α.2 hne hne' h12)
    have h21 : ¬IsRoot τ (2 • α.1 + β.1) := fun h21 => h (by
      rw [add_comm]
      exact isRoot_add_of_isRoot_add_two_smul α.2 β.2 (Ne.symm hne)
        (fun h' => hne' (by rw [h', neg_neg])) (by rwa [add_comm]))
    rw [comm_rat_of_not_isRoot_add_without117 F hD hne' h, eltOr_of_not_isRoot_without117 F R h,
      eltOr_of_not_isRoot_without117 F R h12, eltOr_of_not_isRoot_without117 F R h21, mul_one,
          mul_one]

theorem baseChange_eltOr_without117
    (F : RootOperatorFamily τ) {R S : Type} [CommRing R] [CommRing S] (f : R →+* S)
    (γ : Fin τ.rank → ℤ) (x : R) : BaseChange f (eltOr F R γ x) (eltOr F S γ (f x)) := by
  by_cases h : IsRoot τ γ
  · rw [eltOr_of_isRoot_without117 F R h, eltOr_of_isRoot_without117 F S h]
    exact BaseChange.elt_without117 F _ x
  · rw [eltOr_of_not_isRoot_without117 F R h, eltOr_of_not_isRoot_without117 F S h]
    exact BaseChange.one_without117

theorem baseChange_comm_lhs_without117
    (F : RootOperatorFamily τ) {R S : Type} [CommRing R] [CommRing S] (f : R →+* S)
    (α β : Root τ) (c d : R) :
    BaseChange f (F.elt R α c * F.elt R β d * F.elt R α (-c) * F.elt R β (-d))
      (F.elt S α (f c) * F.elt S β (f d) * F.elt S α (-f c) * F.elt S β (-f d)) := by
  have h3 := BaseChange.elt_without117 F (f := f) α (-c)
  have h4 := BaseChange.elt_without117 F (f := f) β (-d)
  rw [map_neg] at h3 h4
  exact BaseChange.mul_without117 (BaseChange.mul_without117
    (BaseChange.mul_without117 (BaseChange.elt_without117 F α c) (BaseChange.elt_without117 F β d))
        h3) h4

theorem baseChange_comm_rhs_without117
    (F : RootOperatorFamily τ) (hD : D.Valid) {R S : Type} [CommRing R] [CommRing S] (f : R →+* S)
    (α β : Root τ) (c d : R) :
    BaseChange f (eltOr F R (α.1 + β.1) ((coeff11_without117 F hD α β : R) * c * d) *
        eltOr F R (α.1 + 2 • β.1) ((coeff12_without117 F hD α β : R) * c * d ^ 2) *
          eltOr F R (2 • α.1 + β.1) ((coeff21_without117 F hD α β : R) * c ^ 2 * d))
      (eltOr F S (α.1 + β.1) ((coeff11_without117 F hD α β : S) * f c * f d) *
        eltOr F S (α.1 + 2 • β.1) ((coeff12_without117 F hD α β : S) * f c * f d ^ 2) *
          eltOr F S (2 • α.1 + β.1) ((coeff21_without117 F hD α β : S) * f c ^ 2 * f d)) := by
  have h1 := baseChange_eltOr_without117 F f (α.1 + β.1) ((coeff11_without117 F hD α β : R) * c * d)
  have h2 := baseChange_eltOr_without117 F f (α.1 + 2 • β.1) ((coeff12_without117 F hD α β : R) * c
      * d ^ 2)
  have h3 := baseChange_eltOr_without117 F f (2 • α.1 + β.1) ((coeff21_without117 F hD α β : R) * c
      ^ 2 * d)
  simp only [map_mul, map_pow, map_intCast] at h1 h2 h3
  exact BaseChange.mul_without117 (BaseChange.mul_without117 h1 h2) h3

open MvPolynomial in
theorem comm_formula_without117
    (F : RootOperatorFamily τ) (hD : D.Valid)
    (hτ : NoG2 τ) {S : Type} [CommRing S] {α β : Root τ} (hne : α.1 ≠ β.1)
    (hne' : α.1 ≠ -β.1) (c d : S) :
    F.elt S α c * F.elt S β d * F.elt S α (-c) * F.elt S β (-d) =
      eltOr F S (α.1 + β.1) ((coeff11_without117 F hD α β : S) * c * d) *
        eltOr F S (α.1 + 2 • β.1) ((coeff12_without117 F hD α β : S) * c * d ^ 2) *
          eltOr F S (2 • α.1 + β.1) ((coeff21_without117 F hD α β : S) * c ^ 2 * d) := by
  set f₀ : MvPolynomial (Fin 2) ℤ →+* MvPolynomial (Fin 2) ℚ := map (Int.castRingHom ℚ)
  have hf₀ : Function.Injective f₀ := map_injective _ Int.cast_injective
  have hX : ∀ i, f₀ (X i) = X i := fun i => map_X _ i
  have hl₀ := baseChange_comm_lhs_without117 F f₀ α β (X 0) (X 1)
  have hr₀ := baseChange_comm_rhs_without117 F hD f₀ α β (X 0) (X 1)
  rw [hX, hX] at hl₀ hr₀
  rw [← comm_rat_without117 (R := MvPolynomial (Fin 2) ℚ) F hD hτ hne hne'] at hr₀
  have huniv := BaseChange.eq_of_injective_without117 hf₀ hl₀ hr₀
  set g : MvPolynomial (Fin 2) ℤ →+* S := eval₂Hom (Int.castRingHom S) ![c, d]
  have hg0 : g (X 0) = c := eval₂Hom_X' _ _ _
  have hg1 : g (X 1) = d := eval₂Hom_X' _ _ _
  have hl := baseChange_comm_lhs_without117 F g α β (X 0) (X 1)
  have hr := baseChange_comm_rhs_without117 F hD g α β (X 0) (X 1)
  rw [hg0, hg1] at hl hr
  rw [huniv] at hl
  exact BaseChange.unique_without117 hl hr

end RootOperatorFamily'

theorem natAbs_div_two_of_natAbs_eq_two_without117 {m : ℤ} (h : m.natAbs = 2) :
    (m / 2).natAbs = 1 := by
  rcases Int.natAbs_eq_iff.1 h with rfl | rfl <;> decide

theorem not_isRoot_sub_of_iform_without117
    (hτ : NoG2 τ) {α β : Fin τ.rank → ℤ}
    (h : iform α α + iform β β = 6) (hαβ : iform α β = -2) : ¬IsRoot τ (β - α) := fun hr => by
  have h2 := iform_self_cases hτ hr
  simp only [iform_sub_left, iform_sub_right] at h2
  rw [iform_comm β α] at h2
  omega

namespace RootOperatorFamily'

variable {D : AdjData τ}

theorem natAbs_coeff12_without117
    (F : RootOperatorFamily τ) (hD : D.Valid) (hτ : NoG2 τ) {α β : Root τ} (hne : α.1 ≠ β.1)
    (hne' : α.1 ≠ -β.1) (h : IsRoot τ (α.1 + 2 • β.1)) :
    (coeff12_without117 F hD α β).natAbs = 1 := by
  have h1 : IsRoot τ (α.1 + β.1) := isRoot_add_of_isRoot_add_two_smul β.2 α.2 hne hne' h
  have h' : IsRoot τ (1 • α.1 + 2 • β.1) := by rwa [one_smul]
  obtain ⟨hαα, hββ, hαβ⟩ : iform α.1 α.1 = 4 ∧ iform β.1 β.1 = 2 ∧ iform α.1 β.1 = -2 := by
    rcases exponent_pair_cases hτ α.2 β.2 hne hne' le_rfl (by norm_num) h' with h | h | h
    · omega
    · exact h.2.2
    · omega
  have hn : ¬IsRoot τ (β.1 - α.1) := not_isRoot_sub_of_iform_without117 hτ (by omega) hαβ
  have hN1 : (bracketCoeff_without117 F hD α β).natAbs = 1 := by
    rw [bracketCoeff_natAbs_without117 F hD (fun h' => hne' (by rw [h', neg_neg])) h1,
      stringNorm_of_not_isRoot_without117 hn]
  have hsum : β.1 + (α.1 + β.1) = α.1 + 2 • β.1 := by rw [two_nsmul]; abel
  have hN2 : (bracketCoeff_without117 F hD β ⟨α.1 + β.1, h1⟩).natAbs = 2 := by
    rw [bracketCoeff_natAbs_without117 F hD (γ := ⟨α.1 + β.1, h1⟩)
        (fun h' => h.ne_zero (by rw [← hsum, show α.1 + β.1 = -β.1 from h', add_neg_cancel]))
        (by rw [hsum]; exact h),
      stringNorm_of_isRoot_without117 (by rw [add_sub_cancel_right]; exact α.2)]
  rw [coeff12_without117, dite_eq_left h1]
  exact natAbs_div_two_of_natAbs_eq_two_without117 (by rw [Int.natAbs_mul, hN1, hN2])

theorem natAbs_coeff21_without117
    (F : RootOperatorFamily τ) (hD : D.Valid) (hτ : NoG2 τ) {α β : Root τ} (hne : α.1 ≠ β.1)
    (hne' : α.1 ≠ -β.1) (h : IsRoot τ (2 • α.1 + β.1)) :
    (coeff21_without117 F hD α β).natAbs = 1 := by
  have hβα : β.1 ≠ -α.1 := fun h' => hne' (by rw [h', neg_neg])
  have h1 : IsRoot τ (α.1 + β.1) := by
    rw [add_comm]
    exact isRoot_add_of_isRoot_add_two_smul α.2 β.2 (Ne.symm hne) hβα (by rwa [add_comm])
  have h' : IsRoot τ (2 • α.1 + 1 • β.1) := by rwa [one_smul]
  obtain ⟨hαα, hββ, hαβ⟩ : iform α.1 α.1 = 2 ∧ iform β.1 β.1 = 4 ∧ iform α.1 β.1 = -2 := by
    rcases exponent_pair_cases hτ α.2 β.2 hne hne' (by norm_num) le_rfl h' with h | h | h
    · omega
    · omega
    · exact h.2.2
  have hn : ¬IsRoot τ (β.1 - α.1) := not_isRoot_sub_of_iform_without117 hτ (by omega) hαβ
  have hN1 : (bracketCoeff_without117 F hD α β).natAbs = 1 := by
    rw [bracketCoeff_natAbs_without117 F hD hβα h1, stringNorm_of_not_isRoot_without117 hn]
  have hsum : α.1 + (α.1 + β.1) = 2 • α.1 + β.1 := by rw [two_nsmul]; abel
  have hN2 : (bracketCoeff_without117 F hD α ⟨α.1 + β.1, h1⟩).natAbs = 2 := by
    rw [bracketCoeff_natAbs_without117 F hD (γ := ⟨α.1 + β.1, h1⟩)
        (fun h' => h.ne_zero (by rw [← hsum, show α.1 + β.1 = -α.1 from h', add_neg_cancel]))
        (by rw [hsum]; exact h),
      stringNorm_of_isRoot_without117 (by rw [add_sub_cancel_left]; exact β.2)]
  rw [coeff21_without117, dite_eq_left h1]
  exact natAbs_div_two_of_natAbs_eq_two_without117 (by rw [Int.natAbs_mul, hN1, hN2])

end RootOperatorFamily'

section GroupLayer

variable {K : Type} [Field K]

theorem xPar_of_isRoot_without117
    (F : RootOperatorFamily τ) {γ : Fin τ.rank → ℤ} (h : IsRoot τ γ) (c : K) :
    xPar F γ c = F.eltElement ⟨γ, h⟩ c := by
  classical
  exact dite_eq_left h

theorem xPar_of_not_isRoot_without117
    (F : RootOperatorFamily τ) {γ : Fin τ.rank → ℤ} (h : ¬IsRoot τ γ) (c : K) :
    xPar F γ c = 1 := by
  classical
  exact dite_eq_right h

theorem xPar_add_without117
    (F : RootOperatorFamily τ) (γ : Fin τ.rank → ℤ) (c d : K) :
    xPar F γ (c + d) = xPar F γ c * xPar F γ d := by
  by_cases h : IsRoot τ γ
  · rw [xPar_of_isRoot_without117 F h, xPar_of_isRoot_without117 F h,
      xPar_of_isRoot_without117 F h, F.eltElement_add]
  · rw [xPar_of_not_isRoot_without117 F h, xPar_of_not_isRoot_without117 F h,
      xPar_of_not_isRoot_without117 F h, mul_one]

theorem xPar_zero_without117
    (F : RootOperatorFamily τ) (γ : Fin τ.rank → ℤ) : xPar F γ (0 : K) = 1 := by
  by_cases h : IsRoot τ γ
  · rw [xPar_of_isRoot_without117 F h, F.eltElement_zero]
  · rw [xPar_of_not_isRoot_without117 F h]

theorem xPar_neg_without117
    (F : RootOperatorFamily τ) (γ : Fin τ.rank → ℤ) (c : K) : (xPar F γ c)⁻¹ = xPar F γ (-c) := by
  rw [eq_comm, eq_inv_iff_mul_eq_one, ← xPar_add_without117 F, neg_add_cancel,
    xPar_zero_without117 F]

theorem endHom_xPar_without117
    (F : RootOperatorFamily τ) (γ : Fin τ.rank → ℤ) (c : K) :
    endHom K (xPar F γ c) = RootOperatorFamily'.eltOr F K γ c := by
  by_cases h : IsRoot τ γ
  · rw [xPar_of_isRoot_without117 F h, RootOperatorFamily'.eltOr_of_isRoot_without117 F K h]
    rfl
  · rw [xPar_of_not_isRoot_without117 F h, RootOperatorFamily'.eltOr_of_not_isRoot_without117 F K h,
      map_one]

variable {D : AdjData τ}

end GroupLayer
end CFSG.LieType.Steinberg.Adjoint
end

end
