/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/StandardType/F4ExplicitPos/BruhatNo117Part2.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: TauCeti `Coxeter.Geometric` split into `Geometric.{Basic,Integral,RankTwo,Sign,Transport}`.

public import CFSG.Adapters.TauCetiExceptional.MinusculeMatch
public import CFSG.Assembly.Defs
public import CFSG.Assembly.GL83LieDefs
public import CFSG.Assembly.LowTwoRankDefs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyPinnedLemmas
public import CFSG.Blueprint.ChevalleyRootGroupsTorus
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.Blueprint.ChevalleyRootsInputs
public import CFSG.Blueprint.ChevalleyWeyl
public import CFSG.CharacterTheory.Semidihedral.CentralHall
public import CFSG.CharacterTheory.Semidihedral.CentralQuotients
public import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
public import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.ClassicalGroups.Orthogonal.Basic
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalInvolution.Generic.Frame
public import CFSG.ClassicalInvolution.Generic.Induction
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
public import CFSG.HardMathSupport.Timmesfeld.LangTorus.InnerSmallF4Const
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
public import CFSG.LieType.Chevalley.BorelWeylGeneration
public import CFSG.LieType.Chevalley.Braid
public import CFSG.LieType.Chevalley.BruhatCellFactorization
public import CFSG.LieType.Chevalley.BruhatDecomposition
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
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.EvenTrialityTorusCoordinates
public import CFSG.LieType.Chevalley.ExceptionalFieldFourCoverEdge
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.KernelComponentLength
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OrthogonalFoldedWeyl
public import CFSG.LieType.Chevalley.RankOneBruhat
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.Poly
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootWeightFiltrationData
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.SimpleBruhatMultiplication
public import CFSG.LieType.Chevalley.SimplyLacedFieldTwoCoverDecomp
public import CFSG.LieType.Chevalley.ToralCentralizerBruhat
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.TrialityAllCharTorusCoordinates
public import CFSG.LieType.Chevalley.WeylExchange
public import CFSG.LieType.Chevalley.WeylInversion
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
public import CFSG.LieType.Steinberg.Adjoint.Unipotent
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
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedE6.Generation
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
public import CFSG.LieType.Universal.SymplecticRoots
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
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagData
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherBruhat
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionAlternating
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionSymmetric
public import CFSG.LocalAnalysis.ComponentInitial.OrthogonalSplitRootData
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.LocalAnalysis.ComponentInitial.SymplecticFlagData
public import CFSG.LocalAnalysis.GLTheoremB.BlockDefs
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImageCompletion
public import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerImages
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.BruhatNo117Part1
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.PositiveNo117
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.Sp6Port419ReadyPart26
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

namespace CFSG.StandardType.F4ExplicitPos.BruhatNo117
open CFSG CFSG.Blueprint.Chevalley CFSG.LieType CFSG.LieType.Chevalley
  CFSG.LieType.Chevalley.RootOps CFSG.LieType.Steinberg
open CFSG.LocalAnalysis.ComponentInitial CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
open CFSG.StandardType.F4ExplicitPos.PositiveNo117 CFSG.StandardType.F4ExplicitPos.UnipotentNo117
open scoped Pointwise
variable {K : Type} [Field K]

theorem f4_bruhatCell_simple_mul_of_length_eq_sub_one
    {i : Fin Tag.F4.rank}
    {w : WeylGroup Tag.F4}
    (h : (coxeterSystem Tag.F4).length (simple Tag.F4 i * w) =
      (coxeterSystem Tag.F4).length w - 1) :
    bruhatCell Tag.F4 K (simple Tag.F4 i) * bruhatCell Tag.F4 K w =
      bruhatCell Tag.F4 K (simple Tag.F4 i * w) ∪ bruhatCell Tag.F4 K w := by
  have hlen : (coxeterSystem Tag.F4).length (simple Tag.F4 i * w) + 1 =
      (coxeterSystem Tag.F4).length w := by
    rcases length_simple_mul_cases w i with h' | h'
    · omega
    · exact h'
  have hn : weylElt Tag.F4 K i 1 * canonicalRep (coxeterSystem Tag.F4) K w =
      torusElt Tag.F4 K i (-1) * canonicalRep (coxeterSystem Tag.F4) K (simple Tag.F4 i * w) :=
    weylElt_mul_canonicalRep_of_length_add_one_eq hlen
  have hd : torusElt Tag.F4 K i (-1) ∈ borelGroup Tag.F4 K :=
    (le_sup_left : torusGroup Tag.F4 K ≤ borelGroup Tag.F4 K)
      (torusElt_mem_torusGroup i (-1))
  have hy : ∀ d : K, ∃ b'' ∈ borelGroup Tag.F4 K,
      yUnit Tag.F4 K i d * canonicalRep (coxeterSystem Tag.F4) K w =
        canonicalRep (coxeterSystem Tag.F4) K w * b'' := fun d =>
    exists_mul_canonicalRep_eq (isRoot_neg_single Tag.F4 i) (height_inv_smul_neg_single_pos h)
      (Subgroup.subset_closure ⟨d, pinnedX_neg_single Tag.F4 K i d⟩)
  have hrank := (simple_rank_one_bruhat_identity Tag.F4 K).2 K i
  refine Set.Subset.antisymm (fun x hx => ?_)
    (Set.union_subset (fun x hx => ?_) fun x hx => ?_)
  · obtain ⟨b, hb, b', hb', c, rfl⟩ := f4_exists_of_mem_bruhatCell_simple_mul hx
    by_cases hc : c = 0
    · left
      refine mem_bruhatCell.2 ⟨b * torusElt Tag.F4 K i (-1), mul_mem hb hd, b', hb', ?_⟩
      calc b * torusElt Tag.F4 K i (-1) *
            canonicalRep (coxeterSystem Tag.F4) K (simple Tag.F4 i * w) * b' =
            b * (torusElt Tag.F4 K i (-1) *
              canonicalRep (coxeterSystem Tag.F4) K (simple Tag.F4 i * w)) * b' := by
            group
        _ = b * (weylElt Tag.F4 K i 1 * canonicalRep (coxeterSystem Tag.F4) K w) * b' := by
            rw [hn]
        _ = _ := by rw [hc, xUnit_zero, mul_one]; group
    · right
      obtain ⟨b₀, hb₀, h₀⟩ := hrank c hc
      obtain ⟨b'', hb'', h''⟩ := hy c⁻¹
      refine mem_bruhatCell.2 ⟨b * b₀, mul_mem hb hb₀, b'' * b', mul_mem hb'' hb', ?_⟩
      calc b * b₀ * canonicalRep (coxeterSystem Tag.F4) K w * (b'' * b') =
            b * b₀ * (canonicalRep (coxeterSystem Tag.F4) K w * b'') * b' := by group
        _ = b * b₀ * (yUnit Tag.F4 K i c⁻¹ * canonicalRep (coxeterSystem Tag.F4) K w) * b' := by
            rw [h'']
        _ = b * (b₀ * yUnit Tag.F4 K i c⁻¹) * canonicalRep (coxeterSystem Tag.F4) K w * b' := by
            group
        _ = _ := by rw [h₀]
  · obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hx
    have e : b * (torusElt Tag.F4 K i (-1))⁻¹ * weylElt Tag.F4 K i 1 * 1 *
        (1 * canonicalRep (coxeterSystem Tag.F4) K w * b') =
          b * canonicalRep (coxeterSystem Tag.F4) K (simple Tag.F4 i * w) * b' := by
      calc _ = b * (torusElt Tag.F4 K i (-1))⁻¹ *
            (weylElt Tag.F4 K i 1 * canonicalRep (coxeterSystem Tag.F4) K w) * b' := by group
        _ = _ := by rw [hn]; group
    rw [← e]
    exact mem_bruhatCell_simple_mul (mul_mem hb (inv_mem hd)) (one_mem _) (one_mem _) hb'
  · obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hx
    obtain ⟨b₀, hb₀, h₀⟩ := hrank 1 one_ne_zero
    obtain ⟨b'', hb'', h''⟩ := hy 1⁻¹
    have key : weylElt Tag.F4 K i 1 * xUnit Tag.F4 K i 1 *
        canonicalRep (coxeterSystem Tag.F4) K w =
        b₀ * (canonicalRep (coxeterSystem Tag.F4) K w * b'') := by
      rw [h₀, mul_assoc, h'']
    have e : b * b₀⁻¹ * weylElt Tag.F4 K i 1 * xUnit Tag.F4 K i 1 *
        (1 * canonicalRep (coxeterSystem Tag.F4) K w * (b''⁻¹ * b')) =
          b * canonicalRep (coxeterSystem Tag.F4) K w * b' := by
      calc _ = b * b₀⁻¹ * (weylElt Tag.F4 K i 1 * xUnit Tag.F4 K i 1 *
            canonicalRep (coxeterSystem Tag.F4) K w) * b''⁻¹ * b' := by group
        _ = _ := by rw [key]; group
    rw [← e]
    exact mem_bruhatCell_simple_mul (mul_mem hb (inv_mem hb₀)) (xUnit_mem_borelGroup i 1)
      (one_mem _) (mul_mem (inv_mem hb'') hb')

theorem f4_bruhatCell_simple_mul_subset
    (i : Fin Tag.F4.rank) (w : WeylGroup Tag.F4) :
    bruhatCell Tag.F4 K (simple Tag.F4 i) * bruhatCell Tag.F4 K w ⊆
      bruhatCell Tag.F4 K (simple Tag.F4 i * w) ∪ bruhatCell Tag.F4 K w := by
  rcases length_simple_mul_cases w i with h | h
  · rw [f4_bruhatCell_simple_mul_of_length_eq_add_one h]
    exact Set.subset_union_left
  · rw [f4_bruhatCell_simple_mul_of_length_eq_sub_one (by omega)]

theorem f4_adjointGroup_eq_iUnion_bruhatCell :
    (adjointGroup Tag.F4 K : Set (ModGL Tag.F4 K)) = ⋃ w, bruhatCell Tag.F4 K w := by
  refine Set.Subset.antisymm (fun g hg => ?_)
    (Set.iUnion_subset fun w => bruhatCell_subset_adjointGroup w)
  set X := ⋃ w, bruhatCell Tag.F4 K w
  have hB : ∀ b ∈ borelGroup Tag.F4 K, ∀ x ∈ X, b * x ∈ X := fun b hb x hx => by
    obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hx
    obtain ⟨b₁, hb₁, b₂, hb₂, rfl⟩ := mem_bruhatCell.1 hw
    exact Set.mem_iUnion.2 ⟨w, mem_bruhatCell.2 ⟨b * b₁, mul_mem hb hb₁, b₂, hb₂, by group⟩⟩
  have hn : ∀ i, ∀ x ∈ X, weylElt Tag.F4 K i 1 * x ∈ X := fun i x hx => by
    obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hx
    have hmem : weylElt Tag.F4 K i 1 * x ∈
        bruhatCell Tag.F4 K (simple Tag.F4 i) * bruhatCell Tag.F4 K w := by
      refine Set.mem_mul.2 ⟨_, ?_, x, hw, rfl⟩
      rw [← canonicalRep_simple (coxeterSystem Tag.F4) K i]
      exact canonicalRep_mem_bruhatCell _
    rcases f4_bruhatCell_simple_mul_subset i w hmem with h | h
    exacts [Set.mem_iUnion.2 ⟨_, h⟩, Set.mem_iUnion.2 ⟨_, h⟩]
  have hS : adjointGroup Tag.F4 K ≤ MulAction.stabilizer (ModGL Tag.F4 K) X := by
    rw [(borel_weyl_generation Tag.F4 K).1]
    refine sup_le (fun b hb => ?_) ((Subgroup.closure_le _).2 ?_)
    · exact smul_set_eq_of_forall (hB b hb) (hB b⁻¹ (inv_mem hb))
    · rintro _ ⟨i, rfl⟩
      refine smul_set_eq_of_forall (hn i) fun x hx => ?_
      have e : (weylElt Tag.F4 K i 1)⁻¹ =
          (torusElt Tag.F4 K i (-1))⁻¹ * weylElt Tag.F4 K i 1 := by
        rw [← weylElt_one_mul_self, mul_inv_rev, inv_mul_cancel_right]
      rw [e, mul_assoc]
      exact hB _ (inv_mem ((le_sup_left : torusGroup Tag.F4 K ≤ borelGroup Tag.F4 K)
        (torusElt_mem_torusGroup i (-1)))) _ (hn i x hx)
  have hg' : g • X = X := hS hg
  rw [← hg']
  exact ⟨1, Set.mem_iUnion.2 ⟨1, one_mem_bruhatCell_one⟩, mul_one g⟩

theorem f4_posUnipotent_eq_mul_rootSpan
    (w : WeylGroup Tag.F4) :
    (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) =
      (rootSpan Tag.F4 K (nonInversionSet w) : Set (ModGL Tag.F4 K)) *
        (rootSpan Tag.F4 K (inversionSet w) : Set (ModGL Tag.F4 K)) := by
  refine Set.Subset.antisymm (fun u hu => ?_) ?_
  · obtain ⟨αJ, hJinj, hJrange⟩ := exists_rootEnum (finite_of_forall_isRoot_pos
      fun α h => nonInversionSet_pos (w := w) h)
    obtain ⟨αI, hIinj, hIrange⟩ := exists_rootEnum (finite_of_forall_isRoot_pos
      fun α h => inversionSet_pos (w := w) h)
    have hJ : ∀ k, αJ k ∈ nonInversionSet w := fun k => hJrange ▸ Set.mem_range_self k
    have hI : ∀ k, αI k ∈ inversionSet w := fun k => hIrange ▸ Set.mem_range_self k
    set α := Fin.append αJ αI
    have hdisj : ∀ k l, αJ k ≠ αI l := fun k l h => by
      have h1 := (hJ k).2.2
      have h2 := (hI l).2.2.2
      rw [h] at h1
      omega
    have hinj : Function.Injective α := by
      intro k l h
      induction k using Fin.addCases with
      | left k =>
        induction l using Fin.addCases with
        | left l => simp only [α, Fin.append_left] at h; rw [hJinj h]
        | right l =>
          simp only [α, Fin.append_left, Fin.append_right] at h
          exact absurd h (hdisj k l)
      | right k =>
        induction l using Fin.addCases with
        | left l =>
          simp only [α, Fin.append_left, Fin.append_right] at h
          exact absurd h.symm (hdisj l k)
        | right l => simp only [α, Fin.append_right] at h; rw [hIinj h]
    have hrange : Set.range α = {β | IsRoot Tag.F4 β ∧ 0 < height β} := by
      ext β
      constructor
      · rintro ⟨k, rfl⟩
        induction k using Fin.addCases with
        | left k => simpa [α] using nonInversionSet_pos (hJ k)
        | right k => simpa [α] using inversionSet_pos (hI k)
      · rintro ⟨hβ, hβp⟩
        rcases IsRoot.height_pos_or_neg (IsRoot.smul hβ w) with hp | hn
        · obtain ⟨k, hk⟩ : β ∈ Set.range αJ := by
            rw [hJrange]
            exact ⟨hβ, hβp, hp⟩
          exact ⟨Fin.castAdd _ k, by simp [α, hk]⟩
        · obtain ⟨k, hk⟩ : β ∈ Set.range αI := by
            rw [hIrange]
            exact ⟨hβ, hβp, IsRoot.smul hβ w, hn⟩
          exact ⟨Fin.natAdd _ k, by simp [α, hk]⟩
    obtain ⟨c, -, rfl⟩ := ((f4_positive_root_collection K).2 α hinj hrange).2.2 hu
    refine ⟨_, list_prod_pinnedX_mem_rootSpan αJ hJ (fun k => c (Fin.castAdd _ k)), _,
      list_prod_pinnedX_mem_rootSpan αI hI (fun k => c (Fin.natAdd _ k)), ?_⟩
    simp only
    rw [← List.prod_append, ← List.ofFn_fin_append]
    congr 1
    refine List.ofFn_inj.2 (funext fun k => ?_)
    induction k using Fin.addCases with
    | left k => simp [α]
    | right k => simp [α]
  · rintro _ ⟨u, hu, v, hv, rfl⟩
    exact mul_mem (rootSpan_le_posUnipotent (fun α h => nonInversionSet_pos (w := w) h) hu)
      (rootSpan_le_posUnipotent (fun α h => inversionSet_pos (w := w) h) hv)

theorem f4_hfactor :
    ∀ g ∈ adjointGroup Tag.F4 K, ∃ w : WeylGroup Tag.F4,
    ∃ h ∈ torusGroup Tag.F4 K, ∃ u ∈ posUnipotent Tag.F4 K,
    ∃ v ∈ rootSpan Tag.F4 K (inversionSet w),
      g = h * u * canonicalRep (coxeterSystem Tag.F4) K w * v := by
  intro g hg
  have hTB := triangular_borel_structure.{0, 0} Tag.F4 K
  have hg' : g ∈ (adjointGroup Tag.F4 K : Set (ModGL Tag.F4 K)) := hg
  rw [f4_adjointGroup_eq_iUnion_bruhatCell, Set.mem_iUnion] at hg'
  obtain ⟨w, hw⟩ := hg'
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hw
  set n := canonicalRep (coxeterSystem Tag.F4) K w with hn
  obtain ⟨h, hh, u, hu, rfl⟩ := (by
    have : b ∈ (torusGroup Tag.F4 K : Set (ModGL Tag.F4 K)) *
        (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) := by
      rw [← hTB.2.2.2.2.1]
      exact hb
    exact this)
  obtain ⟨h', hh', u', hu', rfl⟩ := (by
    have : b' ∈ (torusGroup Tag.F4 K : Set (ModGL Tag.F4 K)) *
        (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) := by
      rw [← hTB.2.2.2.2.1]
      exact hb'
    exact this)
  obtain ⟨uJ, huJ, uw, huw, rfl⟩ := (by
    have : u' ∈ (rootSpan Tag.F4 K (nonInversionSet w) : Set (ModGL Tag.F4 K)) *
        (rootSpan Tag.F4 K (inversionSet w) : Set (ModGL Tag.F4 K)) := by
      rw [← f4_posUnipotent_eq_mul_rootSpan w]
      exact hu'
    exact this)
  have hnh' : n * h' * n⁻¹ ∈ torusGroup Tag.F4 K :=
    (Subgroup.mem_normalizer_iff.1 (canonicalRep_mem_normalizer (R := K) w) h').1 hh'
  have hnuJ : n * uJ * n⁻¹ ∈ posUnipotent Tag.F4 K := canonicalRep_conj_mem_posUnipotent huJ
  obtain ⟨h'', hh'', u'', hu'', hbu⟩ := (by
    have : (h * u) * (n * h' * n⁻¹) * (n * uJ * n⁻¹) ∈
        (torusGroup Tag.F4 K : Set (ModGL Tag.F4 K)) *
        (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) := by
      rw [← hTB.2.2.2.2.1]
      exact mul_mem (mul_mem (mul_mem
        ((le_sup_left : torusGroup Tag.F4 K ≤ borelGroup Tag.F4 K) hh)
        ((le_sup_right : posUnipotent Tag.F4 K ≤ borelGroup Tag.F4 K) hu))
        ((le_sup_left : torusGroup Tag.F4 K ≤ borelGroup Tag.F4 K) hnh'))
        ((le_sup_right : posUnipotent Tag.F4 K ≤ borelGroup Tag.F4 K) hnuJ)
    exact this)
  refine ⟨w, h'', hh'', u'', hu'', uw, huw, ?_⟩
  calc (h * u) * n * (h' * (uJ * uw))
      = (h * u) * (n * h' * n⁻¹) * (n * uJ * n⁻¹) * n * uw := by group
    _ = h'' * u'' * n * uw := by rw [← hbu]

theorem f4_sameW_bruhat_unique
    {w : WeylGroup Tag.F4} {h h' u u' v v' : ModGL Tag.F4 K}
    (hh : h ∈ torusGroup Tag.F4 K) (hh' : h' ∈ torusGroup Tag.F4 K)
    (hu : u ∈ posUnipotent Tag.F4 K) (hu' : u' ∈ posUnipotent Tag.F4 K)
    (hv : v ∈ rootSpan Tag.F4 K (inversionSet w))
    (hv' : v' ∈ rootSpan Tag.F4 K (inversionSet w))
    (heq : h * u * canonicalRep (coxeterSystem Tag.F4) K w * v =
           h' * u' * canonicalRep (coxeterSystem Tag.F4) K w * v') :
    h = h' ∧ u = u' ∧ v = v' := by
  have hTB := triangular_borel_structure.{0, 0} Tag.F4 K
  set n := canonicalRep (coxeterSystem Tag.F4) K w
  have hb : h * u ∈ borelGroup Tag.F4 K :=
    mul_mem (Subgroup.mem_sup_left hh) (Subgroup.mem_sup_right hu)
  have hb' : h' * u' ∈ borelGroup Tag.F4 K :=
    mul_mem (Subgroup.mem_sup_left hh') (Subgroup.mem_sup_right hu')
  have hconj : (h' * u')⁻¹ * (h * u) = n * (v' * v⁻¹) * n⁻¹ := by
    have h1 : (h' * u')⁻¹ * (h * u) * n = n * (v' * v⁻¹) := by
      calc (h' * u')⁻¹ * (h * u) * n
          = (h' * u')⁻¹ * (h * u * n * v) * v⁻¹ := by group
        _ = (h' * u')⁻¹ * (h' * u' * n * v') * v⁻¹ := by rw [heq]
        _ = n * (v' * v⁻¹) := by group
    calc (h' * u')⁻¹ * (h * u) = (h' * u')⁻¹ * (h * u) * n * n⁻¹ := by group
      _ = n * (v' * v⁻¹) * n⁻¹ := by rw [h1]
  have hmem : (h' * u')⁻¹ * (h * u) ∈ borelGroup Tag.F4 K ⊓ negUnipotent Tag.F4 K := by
    refine Subgroup.mem_inf.2 ⟨mul_mem (inv_mem hb') hb, ?_⟩
    rw [hconj]
    exact canonicalRep_conj_mem_negUnipotent (mul_mem hv' (inv_mem hv))
  rw [borelGroup_inf_negUnipotent, Subgroup.mem_bot] at hmem
  have hbu : h * u = h' * u' := by
    have := congrArg (fun x => h' * u' * x) hmem
    simpa [mul_assoc] using this
  have hvv : v = v' := by
    have heq' : h' * u' * n * v = h' * u' * n * v' := by
      have h := heq
      rw [hbu] at h
      exact h
    exact mul_left_cancel (mul_left_cancel (mul_left_cancel heq'))
  obtain ⟨h1, h2⟩ := hTB.2.2.2.2.2.2.1 h hh h' hh' u hu u' hu' hbu
  exact ⟨h1, h2, hvv⟩

theorem f4_hX
    (a : Fin Tag.F4.rank → Kˣ) :
    ∀ g ∈ toralCentralizer Tag.F4 K a, ∃ w ∈ rootCharStabilizer a,
      ∃ h ∈ torusGroup Tag.F4 K,
      ∃ u ∈ rootSpan Tag.F4 K (rootCharKernel a ∩ {α | IsRoot Tag.F4 α ∧ 0 < height α}),
      ∃ v ∈ rootSpan Tag.F4 K (rootCharKernel a ∩ inversionSet w),
        g = h * u * canonicalRep (coxeterSystem Tag.F4) K w * v := by
  intro g hg
  have hTB := triangular_borel_structure.{0, 0} Tag.F4 K
  obtain ⟨hgC, hgfix⟩ := mem_toralCentralizer.1 hg
  obtain ⟨w, h, hh, u, hu, v, hv, rfl⟩ := f4_hfactor g hgC
  set d := rootDiagUnit Tag.F4 a with hd
  obtain ⟨t, ht, hnt⟩ := exists_conj_canonicalRep a w
  have hdu : d * u * d⁻¹ ∈ posUnipotent Tag.F4 K := by
    have hmap : (posUnipotent Tag.F4 K).map (MulAut.conj d).toMonoidHom =
        posUnipotent Tag.F4 K :=
      map_rootSpan_of_forall fun α hα => map_conj_rootDiagUnit_rootSubgroup a hα.1
    rw [← hmap]
    exact ⟨u, hu, rfl⟩
  have hdv : d * v * d⁻¹ ∈ rootSpan Tag.F4 K (inversionSet w) := by
    have : (rootSpan Tag.F4 K (inversionSet w)).map (MulAut.conj d).toMonoidHom =
        rootSpan Tag.F4 K (inversionSet w) :=
      map_rootSpan_of_forall fun α hα => map_conj_rootDiagUnit_rootSubgroup a hα.1
    rw [← this]
    exact ⟨v, hv, rfl⟩
  have hu' : t⁻¹ * (d * u * d⁻¹) * t ∈ posUnipotent Tag.F4 K := by
    have hN := hTB.2.2.1 (inv_mem ht)
    have := (Subgroup.mem_normalizer_iff.1 hN (d * u * d⁻¹)).1 hdu
    simpa using this
  have heq : h * t * (t⁻¹ * (d * u * d⁻¹) * t) * canonicalRep (coxeterSystem Tag.F4) K w *
      (d * v * d⁻¹) = h * u * canonicalRep (coxeterSystem Tag.F4) K w * v := by
    calc h * t * (t⁻¹ * (d * u * d⁻¹) * t) * canonicalRep (coxeterSystem Tag.F4) K w *
          (d * v * d⁻¹) =
        (d * h * d⁻¹) * (d * u * d⁻¹) * (t * canonicalRep (coxeterSystem Tag.F4) K w) *
          (d * v * d⁻¹) := by
          rw [conj_rootDiagUnit_of_mem_torusGroup a hh]
          group
      _ = (d * h * d⁻¹) * (d * u * d⁻¹) *
          (d * canonicalRep (coxeterSystem Tag.F4) K w * d⁻¹) * (d * v * d⁻¹) := by rw [hnt]
      _ = d * (h * u * canonicalRep (coxeterSystem Tag.F4) K w * v) * d⁻¹ := by group
      _ = h * u * canonicalRep (coxeterSystem Tag.F4) K w * v := hgfix
  obtain ⟨h1, h2, h3⟩ := f4_sameW_bruhat_unique (w := w)
    (h := h * t) (h' := h) (u := t⁻¹ * (d * u * d⁻¹) * t) (u' := u)
    (v := d * v * d⁻¹) (v' := v)
    (mul_mem hh ht) hh hu' hu hdv hv heq
  have ht1 : t = 1 := by
    have := h1
    rwa [mul_eq_left] at this
  subst ht1
  have hufix : d * u * d⁻¹ = u := by simpa using h2
  have hw : w ∈ rootCharStabilizer a := by
    rw [← conj_canonicalRep_eq_iff, ← hd, hnt, one_mul]
  refine ⟨w, hw, h, hh, u, ?_, v, ?_, rfl⟩
  · have hposfin : {β : Fin Tag.F4.rank → ℤ | IsRoot Tag.F4 β ∧ 0 < height β}.Finite :=
      (finite_setOf_isRoot Tag.F4).subset fun β hβ => hβ.1
    exact mem_rootSpan_inter_of_conj_eq a hposfin (fun β hβ => hβ.1)
      (fun α hα hr => (f4_positive_root_collection K).2 α hα hr) hu hufix
  · exact mem_rootSpan_inter_of_conj_eq a (inversionSet_finite w) (fun β hβ => hβ.1)
      (fun α hα hr => (f4_positive_root_collection K).1 (inversionSet w)
        (fun β hβ => inversionSet_pos hβ)
        (fun α hα β hβ a b ha hb hr => inversionSet_closed w α hα β hβ a b ha hb hr)
        α hα hr) hv h3

end CFSG.StandardType.F4ExplicitPos.BruhatNo117

end

end
