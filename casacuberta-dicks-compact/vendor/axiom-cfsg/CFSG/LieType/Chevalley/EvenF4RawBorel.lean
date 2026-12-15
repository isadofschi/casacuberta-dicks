/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LieType/Chevalley/EvenF4RawBorel.lean`.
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
public import CFSG.Blueprint.ChevalleySimpleRootOperators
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
public import CFSG.ClassicalGroups.Unitary.Elements
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.ClassicalInvolution.Generic.Frame
public import CFSG.ClassicalInvolution.Generic.Induction
public import CFSG.ClassicalInvolution.Generic.QuadraticNorm
public import CFSG.ClassicalInvolution.Generic.SL2Involution
public import CFSG.ClassicalInvolution.Generic.Weyl
public import CFSG.ClassicalInvolution.Models.LinearPairs.RootSL2
public import CFSG.ClassicalInvolution.Q3.Basic
public import CFSG.ClassicalInvolution.Q3.LieSystem
public import CFSG.ClassicalInvolution.SL2Facts
public import CFSG.Fischer.F4
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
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
public import CFSG.LieType.BorelTits.FormFlag
public import CFSG.LieType.BorelTits.Kempf
public import CFSG.LieType.BorelTits.WeightedMatrix
public import CFSG.LieType.Chevalley.BorelCoreCenter
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.BruhatCellFactorization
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
public import CFSG.LieType.Chevalley.D4TripleA2Lemmas
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayer
public import CFSG.LieType.Chevalley.EvenOddCentralizerRadicalLayerAction
public import CFSG.LieType.Chevalley.EvenTrialityTorusCoordinates
public import CFSG.LieType.Chevalley.ExceptionalFieldFourCoverEdge
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedD4TorusWords
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.Monomial
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.OrthogonalUnionBruhat
public import CFSG.LieType.Chevalley.RootCharacterConjugation
public import CFSG.LieType.Chevalley.RootCommutatorFamily
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.RootPairCommonField
public import CFSG.LieType.Chevalley.RootWeightFiltrationData
public import CFSG.LieType.Chevalley.RootWeightFiltrationSpace
public import CFSG.LieType.Chevalley.RootWeightStabilizersGrading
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
public import CFSG.LieType.Ree.FaithfulTriangular
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.CertInputs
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
public import CFSG.LieType.Steinberg.Classical.SpinFrame.Basic
public import CFSG.LieType.Steinberg.Classical.Symplectic.Basic
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.BruhatExtras
public import CFSG.LieType.Steinberg.Minuscule.CertInputs
public import CFSG.LieType.Steinberg.Minuscule.Group
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.Minuscule.Unipotent
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.Steinberg.TwistedE6.Defs
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.Catalog
public import CFSG.LieType.Universal.SpecialLinear
public import CFSG.LieType.Universal.SpecialLinearExtras
public import CFSG.LieType.Universal.Spin.Action
public import CFSG.LieType.Universal.SymplecticExtras.Commutator
public import CFSG.LieType.Universal.SymplecticExtras.Matrices
public import CFSG.LieType.Universal.Unitary.Extras.Basic
public import CFSG.LieType.Universal.Unitary.Extras.RankOne
public import CFSG.LieType.Universal.Unitary.Extras.Torus
public import CFSG.LieType.Universal.Unitary.Extras.Unipotent
public import CFSG.LieType.Universal.Unitary.Roots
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
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherBruhat
public import CFSG.LocalAnalysis.ComponentInitial.LinearHigherReducedWord
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionAlternating
public import CFSG.LocalAnalysis.ComponentInitial.MatrixExtensionSymmetric
public import CFSG.LocalAnalysis.ComponentInitial.OrthogonalSplitRootData
public import CFSG.LocalAnalysis.ComponentInitial.RootDiagonalConjugation
public import CFSG.LocalAnalysis.ComponentInitial.SymplecticFlagData
public import CFSG.LocalAnalysis.ComponentInitial.SymplecticFlagExtension
public import CFSG.LocalAnalysis.ComponentInitial.SymplecticTorusWeylMatrices
public import CFSG.LocalAnalysis.GLTheoremB.BlockDefs
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.BruhatNo117Part1
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.BruhatNo117Part2
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.BruhatUnique
public import CFSG.LocalAnalysis.StandardType.F4ExplicitPos.Sp6Port419ReadyPart26
public import CFSG.Monster.B.Geometry.ReducedWords
public import CFSG.Open.ClassicalInvolutionTheoremMilestoneDefs
public import CFSG.Open.GLADefs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.Quasithin.Background.SmithCurtisChevAmb
public import CFSG.RankThree.CentralLiftU.UnitaryThreeCoprime
public import CFSG.RankThree.CentralLiftU.UnitaryThreeHeisenberg
public import CFSG.RankThree.CentralLiftU.UnitaryThreeSplit
public import CFSG.RankThree.Chevalley.SteinbergBID4Triality
public import CFSG.RankThree.E6.CoxeterSquareEisensteinLines
public import CFSG.RankThree.E6.NativeTwoA2
public import CFSG.RankThree.Lattice.SteinbergBIE6OrderThree
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
public import CFSG.RankThree.PartOne.KE.CTStatement
public import CFSG.RankThree.PartOne.KE6.Phi3Kernel
public import CFSG.RankThree.PartOne.KF4.MinNative
public import CFSG.RankThree.PartOne.KF4.StrNative
public import CFSG.SignalizerFunctorTheorem.NonLocalExc.LemmaR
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

public noncomputable section

namespace CFSG.LieType.Chevalley

open CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
open CFSG.LocalAnalysis.ComponentInitial.FourGroupChevalley
open RootWeightSpace RootSpace
open scoped RealInnerProductSpace Pointwise

variable {K : Type} [Field K]



open CFSG.Blueprint.Chevalley

theorem f4_raw_field_pow_eq_one
    (alpha : MulAut (adjointGroup Tag.F4 K))
    (sigma : K ≃+* K)
    (n : ℕ)
    (hact : ∀ (i : Fin Tag.F4.rank) (c : K), alpha (adjX Tag.F4 K i c) = adjX Tag.F4 K i (sigma c))
    (halpha : alpha ^ n = 1) :
    sigma ^ n = 1 := by
  have key : ∀ m : ℕ, ∀ (i : Fin Tag.F4.rank) (c : K),
      (alpha ^ m) (adjX Tag.F4 K i c) = adjX Tag.F4 K i ((sigma ^ m) c) := by
    intro m
    induction m with
    | zero =>
      intro i c
      simp
    | succ m ih =>
      intro i c
      rw [pow_succ', MulAut.mul_apply, ih, hact i ((sigma ^ m) c)]
      rw [pow_succ']
      rfl
  ext c
  have h1 := key n ⟨0, by decide⟩ c
  rw [halpha, MulAut.one_apply] at h1
  have h2 := adjX_injective ⟨0, by decide⟩ h1
  exact h2.symm


private theorem f4_exists_neighbor_cartan_natAbs (i : Fin Tag.F4.rank) :
    ∃ j : Fin Tag.F4.rank, (Tag.F4.cartan j i).natAbs = 1 := by
  fin_cases i
  · exact ⟨⟨1, by decide⟩, by decide⟩
  · exact ⟨⟨0, by decide⟩, by decide⟩
  · exact ⟨⟨1, by decide⟩, by decide⟩
  · exact ⟨⟨2, by decide⟩, by decide⟩

private theorem f4_xOp_hVec_coeff (i j : Fin Tag.F4.rank) (c d : K) :
    ((xOp Tag.F4 K i d - xOp Tag.F4 K i c) (hVec Tag.F4 K j))
        (Sum.inr ⟨Pi.single i 1, isRoot_single Tag.F4 i⟩) =
      (((Tag.F4.cartan j i).natAbs : K) * (d - c)) := by
  rw [LinearMap.sub_apply, xOp_apply_hVec, xOp_apply_hVec]
  simp [hVec, rootVec_eq_single_of_isRoot (isRoot_single Tag.F4 i),
    sub_eq_add_neg]
  try ring_nf


theorem f4_raw_inner_borel_local
    {g : adjointGroup Tag.F4 K}
    (hgB : (g : ModGL Tag.F4 K) ∈ borelGroup Tag.F4 K)
    (σ : K ≃+* K)
    (hσ : ∀ (i : Fin Tag.F4.rank) (c : K),
      MulAut.conj g (adjX Tag.F4 K i c) = adjX Tag.F4 K i (σ c)) :
    σ = 1 ∧ (g : ModGL Tag.F4 K) ∈ posUnipotent Tag.F4 K := by
  classical
  let gv : ModGL Tag.F4 K := (g : ModGL Tag.F4 K)
  have hTU : gv ∈ (torusGroup Tag.F4 K : Set (ModGL Tag.F4 K)) *
      (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) := by
    rw [← Subgroup.coe_mul_of_left_le_normalizer_right
      (H := torusGroup Tag.F4 K) (N := posUnipotent Tag.F4 K)
      (torusGroup_le_normalizer_posUnipotent (τ := Tag.F4) (R := K))]
    exact hgB
  obtain ⟨t, ht, u, hu, hg_eq⟩ := hTU
  have hg_eq' : gv = t * u := hg_eq.symm
  obtain ⟨a, ha⟩ := exists_rootDiagUnit_eq_of_mem_torusGroup (τ := Tag.F4) (K := K) ht
  obtain ⟨κ, hκ, hinner⟩ := RootWeightSpace.exists_inner_toRootSpace Tag.F4
  let w : ℝ := κ⁻¹
  have hwpos : 0 < w := inv_pos.mpr hκ
  have hε : (0 : ℝ) ≤ w := hwpos.le
  let m : RootWeightSpace Tag.F4 := (RootWeightSpace.toRootSpace Tag.F4).symm (heightVector Tag.F4)
  have hm_toRootSpace : RootWeightSpace.toRootSpace Tag.F4 m = heightVector Tag.F4 := by
    dsimp [m]
    exact (RootWeightSpace.toRootSpace Tag.F4).apply_symm_apply _
  let wt : Label Tag.F4 → ℝ := latticeGrade m
  have hinner_lattice : ∀ α : Fin Tag.F4.rank → ℤ,
      ⟪RootWeightSpace.ofLattice α, m⟫ = w * (height α : ℝ) := by
    intro α
    have h := hinner (RootWeightSpace.ofLattice α) m
    rw [RootWeightSpace.toRootSpace_ofLattice, hm_toRootSpace,
      inner_ofLattice_heightVector] at h
    calc
      ⟪RootWeightSpace.ofLattice α, m⟫ = w * (κ * ⟪RootWeightSpace.ofLattice α, m⟫) := by
        rw [show w = κ⁻¹ from rfl, ← mul_assoc, inv_mul_cancel₀ hκ.ne', one_mul]
      _ = w * (height α : ℝ) := by rw [← h]
  have hm : ∀ α : Fin Tag.F4.rank → ℤ, IsRoot Tag.F4 α → 0 < height α →
      w ≤ ⟪RootWeightSpace.ofLattice α, m⟫ := by
    intro α _ hα
    rw [hinner_lattice]
    have h1 : (1 : ℝ) ≤ (height α : ℝ) := by exact_mod_cast hα
    nlinarith
  have hUraise : LabelRaises wt w ((u : Module.End K (RootModule Tag.F4 K)) - 1) :=
    ((mem_labelRaisingSubgroup (wt := wt) (ε := w) (hε := hε)).1
      ((posUnipotent_le_labelRaisingSubgroup (m := m) (ε := w) hε hm) hu)).1
  have hUinvraise : LabelRaises wt w
      (((u⁻¹ : ModGL Tag.F4 K) : Module.End K (RootModule Tag.F4 K)) - 1) :=
    ((mem_labelRaisingSubgroup (wt := wt) (ε := w) (hε := hε)).1
      ((posUnipotent_le_labelRaisingSubgroup (m := m) (ε := w) hε hm) hu)).2
  have hkey : ∀ (i : Fin Tag.F4.rank) (c : K),
      σ c = ((rootChar a (Pi.single i 1) : Kˣ) : K) * c := by
    intro i c
    obtain ⟨j, hj⟩ := f4_exists_neighbor_cartan_natAbs i
    let A : K := ((Tag.F4.cartan j i).natAbs : K)
    let ai : K := ((rootChar a (Pi.single i 1) : Kˣ) : K)
    let d : K := ai⁻¹ * σ c
    let xc : Module.End K (RootModule Tag.F4 K) := xOp Tag.F4 K i c
    have hxU : xUnit Tag.F4 K i c ∈ posUnipotent Tag.F4 K :=
      xUnit_mem_posUnipotent (τ := Tag.F4) (K := K) i c
    have hXraise : LabelRaises wt w (xc - 1) := by
      simpa [xc, coe_xUnit] using
        (((mem_labelRaisingSubgroup (wt := wt) (ε := w) (hε := hε)).1
          ((posUnipotent_le_labelRaisingSubgroup (m := m) (ε := w) hε hm) hxU)).1)
    have hraw : gv * xUnit Tag.F4 K i c * gv⁻¹ = xUnit Tag.F4 K i (σ c) := by
      simpa [gv, adjX, MulAut.conj_apply] using
        congrArg (fun x : adjointGroup Tag.F4 K => (x : ModGL Tag.F4 K)) (hσ i c)
    have hraw_tu : t * u * xUnit Tag.F4 K i c * u⁻¹ * t⁻¹ =
        xUnit Tag.F4 K i (σ c) := by
      have h := hraw
      rw [hg_eq', mul_inv_rev] at h
      simpa [mul_assoc] using h
    have hstep : u * xUnit Tag.F4 K i c * u⁻¹ =
        t⁻¹ * xUnit Tag.F4 K i (σ c) * t := by
      calc
        u * xUnit Tag.F4 K i c * u⁻¹ =
            t⁻¹ * (t * u * xUnit Tag.F4 K i c * u⁻¹ * t⁻¹) * t := by group
        _ = t⁻¹ * xUnit Tag.F4 K i (σ c) * t := by rw [hraw_tu]
    have hforward : rootDiagUnit Tag.F4 a * xUnit Tag.F4 K i (σ c) *
        (rootDiagUnit Tag.F4 a)⁻¹ = xUnit Tag.F4 K i (ai * σ c) := by
      simpa [ai, pinnedX_single] using
        rootDiagUnit_conj_pinnedX (a := a) (α := Pi.single i 1)
          (isRoot_single Tag.F4 i) (σ c)
    have hback : rootDiagUnit Tag.F4 a⁻¹ * xUnit Tag.F4 K i (σ c) *
        (rootDiagUnit Tag.F4 a⁻¹)⁻¹ = xUnit Tag.F4 K i (ai⁻¹ * σ c) := by
      have := rootDiagUnit_conj_pinnedX (a := a⁻¹) (α := Pi.single i 1)
        (isRoot_single Tag.F4 i) (σ c)
      simpa [ai, pinnedX_single, rootChar_inv_apply] using this
    have htconj : t⁻¹ * xUnit Tag.F4 K i (σ c) * t = xUnit Tag.F4 K i d := by
      rw [ha, rootDiagUnit_inv]
      have hright : rootDiagUnit Tag.F4 a = (rootDiagUnit Tag.F4 a⁻¹)⁻¹ := by
        rw [rootDiagUnit_inv]
        simp
      rw [hright]
      simpa [d] using hback
    have hUconj : (u : Module.End K (RootModule Tag.F4 K)) * xc *
        ((u⁻¹ : ModGL Tag.F4 K) : Module.End K (RootModule Tag.F4 K)) =
        xOp Tag.F4 K i d := by
      have h := congrArg (fun z : ModGL Tag.F4 K =>
        (z : Module.End K (RootModule Tag.F4 K))) (hstep.trans htconj)
      simpa [xc, Units.val_mul, coe_xUnit] using h
    let U : Module.End K (RootModule Tag.F4 K) :=
      (u : Module.End K (RootModule Tag.F4 K))
    let Uinv : Module.End K (RootModule Tag.F4 K) :=
      ((u⁻¹ : ModGL Tag.F4 K) : Module.End K (RootModule Tag.F4 K))
    let X : Module.End K (RootModule Tag.F4 K) := xc
    let T : Module.End K (RootModule Tag.F4 K) :=
      (U - 1) * (X - 1) - (X - 1) * (U - 1)
    let D : Module.End K (RootModule Tag.F4 K) := T * Uinv
    have hT : LabelRaises wt (w + w) T := by
      have h1 : LabelRaises wt (w + w) ((U - 1) * (X - 1)) := by
        simpa [U, X, xc] using hUraise.mul hXraise
      have h2 : LabelRaises wt (w + w) ((X - 1) * (U - 1)) := by
        simpa [U, X, xc] using hXraise.mul hUraise
      simpa [T] using h1.sub h2
    have hUinv0 : LabelRaises wt 0 Uinv := by
      exact LabelRaises.of_sub_one
        (hUinvraise.mono hε)
    have hD : LabelRaises wt (w + w) D := by
      have := hT.mul hUinv0
      simpa [D] using this
    have hUUinv : U * Uinv = 1 := by
      dsimp [U, Uinv]
      rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
    have hD_unit : D = U * X * Uinv - X := by
      dsimp [D, T]
      calc
        ((U - 1) * (X - 1) - (X - 1) * (U - 1)) * Uinv =
            (U * X - X * U) * Uinv := by noncomm_ring
        _ = U * X * Uinv - X * (U * Uinv) := by noncomm_ring
        _ = U * X * Uinv - X := by rw [hUUinv, mul_one]
    have hD_eq : D = xOp Tag.F4 K i d - xc := by
      rw [hD_unit, hUconj]
    have hzero : D (hVec Tag.F4 K j)
        (Sum.inr ⟨Pi.single i 1, isRoot_single Tag.F4 i⟩) = 0 := by
      by_contra hne
      have hle := hD (Sum.inr ⟨Pi.single i 1, isRoot_single Tag.F4 i⟩)
        (Sum.inl j) (by
          simpa [hVec, rootVec_eq_single_of_isRoot (isRoot_single Tag.F4 i)] using hne)
      have hwh : wt (Sum.inl j) = 0 := by
        simp [wt, latticeGrade, Label.latticeWeight]
      have hwv : wt (Sum.inr ⟨Pi.single i 1, isRoot_single Tag.F4 i⟩) = w := by
        dsimp only [wt, latticeGrade, Label.latticeWeight]
        simp [hinner_lattice, height_single]
      have : (0 : ℝ) + (w + w) ≤ w := by simpa [hwh, hwv] using hle
      nlinarith
    have hcoeff : (xOp Tag.F4 K i d - xc) (hVec Tag.F4 K j)
        (Sum.inr ⟨Pi.single i 1, isRoot_single Tag.F4 i⟩) = A * (d - c) := by
      change ((xOp Tag.F4 K i d - xOp Tag.F4 K i c) (hVec Tag.F4 K j))
        (Sum.inr ⟨Pi.single i 1, isRoot_single Tag.F4 i⟩) = A * (d - c)
      rw [f4_xOp_hVec_coeff]
    have hA : A = 1 := by
      dsimp [A]
      rw [hj]
      norm_num
    have hdc : d = c := by
      have hzero' : (xOp Tag.F4 K i d - xc) (hVec Tag.F4 K j)
          (Sum.inr ⟨Pi.single i 1, isRoot_single Tag.F4 i⟩) = 0 := by
        simpa [hD_eq] using hzero
      have hzero2 : A * (d - c) = 0 := by
        rw [← hcoeff]
        exact hzero'
      rw [hA, one_mul] at hzero2
      exact sub_eq_zero.mp hzero2
    have hai_ne : ai ≠ 0 := by
      dsimp [ai]
      exact Units.ne_zero _
    have h := congrArg (fun x : K => ai * x) hdc
    dsimp [d] at h
    rw [← mul_assoc, mul_inv_cancel₀ hai_ne, one_mul] at h
    exact h
  have hai_one : ∀ i : Fin Tag.F4.rank,
      ((rootChar a (Pi.single i 1) : Kˣ) : K) = 1 := by
    intro i
    have := hkey i 1
    simpa using this.symm
  have ha_one : a = 1 := by
    funext i
    apply Units.ext
    have h := hai_one i
    have hsingle : ((rootChar a (Pi.single i 1) : Kˣ) : K) = ((a i : Kˣ) : K) := by
      simpa using congrArg (fun u : Kˣ => (u : K)) (rootChar_nsmul_single a i 1)
    rw [hsingle] at h
    simpa using h
  have ht_one : t = 1 := by
    rw [ha, ha_one, rootDiagUnit_one]
  have hsigma : σ = 1 := by
    ext c
    have := hkey ⟨0, by decide⟩ c
    rw [hai_one, one_mul] at this
    exact this
  refine ⟨hsigma, ?_⟩
  rw [show (g : ModGL Tag.F4 K) = gv from rfl, hg_eq', ht_one, one_mul]
  exact hu

section NativeCoordinates

open CFSG.SignalizerFunctorTheorem.NonLocalExc
open CFSG.StandardType.F4ExplicitPos.BruhatNo117
open CFSG.StandardType.F4ExplicitPos.BruhatUnique

theorem f4_exists_coord (i : Fin Tag.F4.rank) {y : ModGL Tag.F4 K}
    (hy : y ∈ posUnipotent Tag.F4 K) :
    ∃ c : K, HasCoord i y c := by
  obtain ⟨-, -, hUX, -, -, -, -⟩ := f4_simple_positive_root_complement (R := K) i
  have hy' : y ∈ (rootSubgroup Tag.F4 K (Pi.single i 1) : Set (ModGL Tag.F4 K)) *
      (rootSpan Tag.F4 K (simpleComplement Tag.F4 i) : Set (ModGL Tag.F4 K)) := by
    have hy1 : y ∈ (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) := hy
    rw [hUX] at hy1
    exact hy1
  obtain ⟨a, ha, b, hb, rfl⟩ := hy'
  obtain ⟨c, rfl⟩ := mem_rootSubgroup.1 ha
  exact ⟨c, b, hb, by rw [pinnedX_single]⟩

theorem f4_unipComplement_conj_mem (i : Fin Tag.F4.rank) {u : ModGL Tag.F4 K}
    (hu : u ∈ posUnipotent Tag.F4 K) {b : ModGL Tag.F4 K}
    (hb : b ∈ unipComplement Tag.F4 K i) :
    u * b * u⁻¹ ∈ unipComplement Tag.F4 K i := by
  obtain ⟨hNle, hNnormal, -, -, -, -, -⟩ := f4_simple_positive_root_complement (R := K) i
  have hbN : b ∈ rootSpan Tag.F4 K (simpleComplement Tag.F4 i) := by
    simpa [unipComplement] using hb
  have := hNnormal.conj_mem ⟨b, hNle hbN⟩ (Subgroup.mem_subgroupOf.2 hbN) ⟨u, hu⟩
  simpa [unipComplement, simpleComplement] using (Subgroup.mem_subgroupOf.1 this)

theorem f4_unipComplement_conj_mem' (i : Fin Tag.F4.rank) {u : ModGL Tag.F4 K}
    (hu : u ∈ posUnipotent Tag.F4 K) {b : ModGL Tag.F4 K}
    (hb : b ∈ unipComplement Tag.F4 K i) :
    u⁻¹ * b * u ∈ unipComplement Tag.F4 K i := by
  simpa using f4_unipComplement_conj_mem (K := K) i (inv_mem hu) hb

theorem f4_HasCoord_mul {i : Fin Tag.F4.rank} {y y' : ModGL Tag.F4 K} {c c' : K}
    (h : HasCoord i y c) (h' : HasCoord i y' c') :
    HasCoord i (y * y') (c + c') := by
  obtain ⟨b, hb, rfl⟩ := h
  obtain ⟨b', hb', rfl⟩ := h'
  refine ⟨(xUnit Tag.F4 K i c')⁻¹ * b * xUnit Tag.F4 K i c' * b', ?_, ?_⟩
  · exact mul_mem (f4_unipComplement_conj_mem' (K := K) i
      (CFSG.SignalizerFunctorTheorem.NonLocalExc.xUnit_mem_posUnipotent i c') hb) hb'
  · rw [xUnit_add]
    group

theorem f4_HasCoord_inv {i : Fin Tag.F4.rank} {y : ModGL Tag.F4 K} {c : K}
    (h : HasCoord i y c) : HasCoord i y⁻¹ (-c) := by
  obtain ⟨b, hb, rfl⟩ := h
  refine ⟨xUnit Tag.F4 K i c * b⁻¹ * (xUnit Tag.F4 K i c)⁻¹, ?_, ?_⟩
  · exact f4_unipComplement_conj_mem (K := K) i (CFSG.SignalizerFunctorTheorem.NonLocalExc.xUnit_mem_posUnipotent i c) (inv_mem hb)
  · have h1 : xUnit Tag.F4 K i (-c) = (xUnit Tag.F4 K i c)⁻¹ := by
      rw [eq_inv_iff_mul_eq_one, ← xUnit_add, neg_add_cancel, xUnit_zero]
    rw [h1]
    group

theorem f4_HasCoord_conj_posUnipotent {i : Fin Tag.F4.rank} {y : ModGL Tag.F4 K} {c : K}
    (h : HasCoord i y c) {u : ModGL Tag.F4 K} (hu : u ∈ posUnipotent Tag.F4 K) :
    HasCoord i (u⁻¹ * y * u) c := by
  obtain ⟨d, hd⟩ := f4_exists_coord (K := K) i hu
  have h1 : HasCoord i (u⁻¹ * y) (-d + c) :=
    f4_HasCoord_mul (K := K) (f4_HasCoord_inv (K := K) hd) h
  have h2 : HasCoord i ((u⁻¹ * y) * u) ((-d + c) + d) :=
    f4_HasCoord_mul (K := K) h1 hd
  have h3 : (-d + c) + d = c := by ring
  simpa [h3] using h2

theorem f4_pos_of_coord_of_conj_mem {i : Fin Tag.F4.rank} {w : WeylGroup Tag.F4}
    {y : ModGL Tag.F4 K} {c : K} (hc : c ≠ 0) (hy : HasCoord i y c)
    (hyU : y ∈ posUnipotent Tag.F4 K)
    (hconj : (canonicalRep (coxeterSystem Tag.F4) K w)⁻¹ * y *
      canonicalRep (coxeterSystem Tag.F4) K w ∈ posUnipotent Tag.F4 K) :
    0 < height (w⁻¹ • (Pi.single i 1 : Fin Tag.F4.rank → ℤ)) := by
  by_contra hneg
  set n := canonicalRep (coxeterSystem Tag.F4) K w with hn
  have hu : n⁻¹ * y * n ∈ (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) := hconj
  rw [f4_posUnipotent_eq_mul_rootSpan w] at hu
  obtain ⟨uJ, huJ, uI, huI, huu⟩ := hu
  have hUB : posUnipotent Tag.F4 K ≤ borelGroup Tag.F4 K := le_sup_right
  have hbij := f4_bijOn_bruhatCell (K := K) w
  have hmem1 : (y, (1 : ModGL Tag.F4 K)) ∈
      (borelGroup Tag.F4 K : Set (ModGL Tag.F4 K)) ×ˢ
        (rootSpan Tag.F4 K (inversionSet w) : Set (ModGL Tag.F4 K)) :=
    ⟨hUB hyU, one_mem _⟩
  have hmem2 : (n * uJ * n⁻¹, uI) ∈
      (borelGroup Tag.F4 K : Set (ModGL Tag.F4 K)) ×ˢ
        (rootSpan Tag.F4 K (inversionSet w) : Set (ModGL Tag.F4 K)) :=
    ⟨hUB (canonicalRep_conj_mem_posUnipotent huJ), huI⟩
  have heq : y * n * 1 = (n * uJ * n⁻¹) * n * uI := by
    have h1 : y * n = n * (n⁻¹ * y * n) := by group
    rw [mul_one, h1, ← huu]
    group
  have hpair := hbij.injOn hmem1 hmem2 heq
  have hyeq : y = n * uJ * n⁻¹ := congrArg Prod.fst hpair
  have hyspan : y ∈ rootSpan Tag.F4 K ((fun α => w • α) '' nonInversionSet w) := by
    rw [hyeq]
    exact canonicalRep_conj_mem_rootSpan
      (fun α (h : α ∈ nonInversionSet w) => h.1) huJ
  have hsub : (fun α => w • α) '' nonInversionSet w ⊆ simpleComplement Tag.F4 i := by
    rintro _ ⟨α, ⟨hα, hαpos, hwα⟩, rfl⟩
    refine ⟨IsRoot.smul hα w, hwα, fun h => hneg ?_⟩
    have : α = w⁻¹ • (Pi.single i 1 : Fin Tag.F4.rank → ℤ) := by
      rw [← h, inv_smul_smul]
    rw [← this]
    exact hαpos
  have hle : rootSpan Tag.F4 K ((fun α => w • α) '' nonInversionSet w) ≤
      unipComplement Tag.F4 K i := biSup_mono hsub
  have hyU' : y ∈ unipComplement Tag.F4 K i := hle hyspan
  obtain ⟨b, hb, hyb⟩ := hy
  have hxb : xUnit Tag.F4 K i c ∈ unipComplement Tag.F4 K i := by
    have : xUnit Tag.F4 K i c = y * b⁻¹ := by rw [hyb]; group
    rw [this]
    exact mul_mem hyU' (inv_mem hb)
  have hinf : rootSubgroup Tag.F4 K (Pi.single i 1) ⊓ unipComplement Tag.F4 K i = ⊥ := by
    obtain ⟨-, -, -, -, hinf, -, -⟩ := f4_simple_positive_root_complement (R := K) i
    simpa [unipComplement, simpleComplement] using hinf
  have hx1 : xUnit Tag.F4 K i c ∈
      rootSubgroup Tag.F4 K (Pi.single i 1) ⊓ unipComplement Tag.F4 K i :=
    Subgroup.mem_inf.2 ⟨CFSG.SignalizerFunctorTheorem.NonLocalExc.xUnit_mem_rootSubgroup i c, hxb⟩
  rw [hinf, Subgroup.mem_bot, ← xUnit_zero i] at hx1
  exact hc (xUnit_injective i hx1)

theorem f4_mem_borelGroup_of_fixed_simple {g : ModGL Tag.F4 K}
    (hg : g ∈ adjointGroup Tag.F4 K)
    (hfix : ∀ i : Fin Tag.F4.rank,
      MulAut.conj g (adjX Tag.F4 K i 1) = adjX Tag.F4 K i 1) :
    g ∈ borelGroup Tag.F4 K := by
  have h : ∀ i : Fin Tag.F4.rank,
      g⁻¹ * xUnit Tag.F4 K i 1 * g ∈ posUnipotent Tag.F4 K := by
    intro i
    have h2' : g * xUnit Tag.F4 K i 1 * g⁻¹ = xUnit Tag.F4 K i 1 := by
      simpa [MulAut.conj_apply, adjX] using hfix i
    have h4 : g⁻¹ * (g * xUnit Tag.F4 K i 1 * g⁻¹) * g =
        g⁻¹ * xUnit Tag.F4 K i 1 * g := by rw [h2']
    have h5 : g⁻¹ * (g * xUnit Tag.F4 K i 1 * g⁻¹) * g =
        xUnit Tag.F4 K i 1 := by group
    have hxeq : xUnit Tag.F4 K i 1 = g⁻¹ * xUnit Tag.F4 K i 1 * g :=
      h5.symm.trans h4
    rw [hxeq.symm]
    exact CFSG.SignalizerFunctorTheorem.NonLocalExc.xUnit_mem_posUnipotent i 1
  have hg' : g ∈ ⋃ w, bruhatCell Tag.F4 K w := by
    rw [← f4_adjointGroup_eq_iUnion_bruhatCell]
    exact hg
  obtain ⟨w, hw⟩ := Set.mem_iUnion.1 hg'
  obtain ⟨b, hb, b', hb', rfl⟩ := mem_bruhatCell.1 hw
  by_cases hw1 : w = 1
  · subst hw1
    rw [canonicalRep_one, mul_one]
    exact mul_mem hb hb'
  · exfalso
    obtain ⟨i, hroot, hneg⟩ :=
      (weyl_exchange_condition Tag.F4).2.2.2 w⁻¹ (inv_ne_one.2 hw1)
    set n := canonicalRep (coxeterSystem Tag.F4) K w with hn
    have hx : xUnit Tag.F4 K i 1 ∈ posUnipotent Tag.F4 K := CFSG.SignalizerFunctorTheorem.NonLocalExc.xUnit_mem_posUnipotent i 1
    have hyU : b⁻¹ * xUnit Tag.F4 K i 1 * b ∈ posUnipotent Tag.F4 K := by
      simpa using conj_mem_posUnipotent_of_mem_borel (inv_mem hb) hx
    have hb2 : b ∈ (posUnipotent Tag.F4 K : Set (ModGL Tag.F4 K)) *
        (torusGroup Tag.F4 K : Set (ModGL Tag.F4 K)) := by
      rw [← (triangular_borel_structure.{0, 0} Tag.F4 K).2.2.2.2.2.1]
      exact hb
    obtain ⟨u, hu, t, ht, rfl⟩ := hb2
    have hcoord1 : HasCoord i (u⁻¹ * xUnit Tag.F4 K i 1 * u) 1 :=
      f4_HasCoord_conj_posUnipotent (K := K) (hasCoord_xUnit i 1) hu
    obtain ⟨s, hs, hcoord2⟩ := hcoord1.conj_torus (inv_mem ht)
    have hy : (u * t)⁻¹ * xUnit Tag.F4 K i 1 * (u * t) =
        t⁻¹ * (u⁻¹ * xUnit Tag.F4 K i 1 * u) * t⁻¹⁻¹ := by group
    have hconj : n⁻¹ * ((u * t)⁻¹ * xUnit Tag.F4 K i 1 * (u * t)) * n ∈
        posUnipotent Tag.F4 K := by
      have h1 := conj_mem_posUnipotent_of_mem_borel hb' (h i)
      have h2 : b' * ((u * t * n * b')⁻¹ * xUnit Tag.F4 K i 1 * (u * t * n * b')) *
          b'⁻¹ = n⁻¹ * ((u * t)⁻¹ * xUnit Tag.F4 K i 1 * (u * t)) * n := by group
      rwa [h2] at h1
    have hyU' : t⁻¹ * (u⁻¹ * xUnit Tag.F4 K i 1 * u) * t⁻¹⁻¹ ∈ posUnipotent Tag.F4 K := by
      rw [← hy]
      exact hyU
    rw [hy] at hconj
    rw [mul_one] at hcoord2
    have hpos := f4_pos_of_coord_of_conj_mem (K := K) hs hcoord2 hyU' hconj
    omega

theorem f4_mem_borelGroup_of_fixed_simple_adjoint
    {g : adjointGroup Tag.F4 K}
    (hfix : ∀ i : Fin Tag.F4.rank,
      MulAut.conj g (adjX Tag.F4 K i 1) = adjX Tag.F4 K i 1) :
    (g : ModGL Tag.F4 K) ∈ borelGroup Tag.F4 K := by
  have hfixM : ∀ i : Fin Tag.F4.rank,
      MulAut.conj (g : ModGL Tag.F4 K) (adjX Tag.F4 K i 1) = adjX Tag.F4 K i 1 := by
    intro i
    have h := congrArg (fun z : adjointGroup Tag.F4 K => (z : ModGL Tag.F4 K)) (hfix i)
    simpa [MulAut.conj_apply, adjX] using h
  exact f4_mem_borelGroup_of_fixed_simple (K := K) g.2 hfixM

theorem f4_mem_borelGroup_of_raw
    {g : adjointGroup Tag.F4 K} (σ : K ≃+* K)
    (hσ : ∀ (i : Fin Tag.F4.rank) (c : K),
      MulAut.conj g (adjX Tag.F4 K i c) = adjX Tag.F4 K i (σ c)) :
    σ = 1 ∧ (g : ModGL Tag.F4 K) ∈ posUnipotent Tag.F4 K := by
  have hfix : ∀ i : Fin Tag.F4.rank,
      MulAut.conj (g : ModGL Tag.F4 K) (adjX Tag.F4 K i 1) = adjX Tag.F4 K i 1 := by
    intro i
    exact congrArg (fun z : adjointGroup Tag.F4 K => (z : ModGL Tag.F4 K)) (by
      simpa using hσ i 1)
  have hgB : (g : ModGL Tag.F4 K) ∈ borelGroup Tag.F4 K :=
    f4_mem_borelGroup_of_fixed_simple (K := K) g.2 hfix
  exact f4_raw_inner_borel_local (K := K) hgB σ hσ


end NativeCoordinates

end CFSG.LieType.Chevalley
