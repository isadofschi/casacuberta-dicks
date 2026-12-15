/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/RankThree/PartOne/KE/TwoA2Exchange.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Blueprint.Chevalley
public import CFSG.Blueprint.ChevalleyPinned
public import CFSG.Blueprint.ChevalleyRootGroupsTriangular
public import CFSG.Blueprint.ChevalleyRoots
public import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
public import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.CharacterTheory.Semidihedral.Subgroups
public import CFSG.ClassicalGroups.Unitary.Form
public import CFSG.ClassicalGroups.UnitaryFlag.GroupData
public import CFSG.Fischer.F4
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.LocalCores.Layer
public import CFSG.GroupTheory.LocalCores.Layer.CentralExtension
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
public import CFSG.LieType.Chevalley.BorelStructure
public import CFSG.LieType.Chevalley.ChevalleySplitBN
public import CFSG.LieType.Chevalley.ConnectedDiagram
public import CFSG.LieType.Chevalley.CoordinateFieldFixedSubgroup
public import CFSG.LieType.Chevalley.Covering
public import CFSG.LieType.Chevalley.GraphFixedD4Middle
public import CFSG.LieType.Chevalley.GraphFixedMonomialQuotient
public import CFSG.LieType.Chevalley.GraphFixedOrbitCollection
public import CFSG.LieType.Chevalley.GraphFixedOrbitParametrization
public import CFSG.LieType.Chevalley.GraphFixedRootMonomialQuotient
public import CFSG.LieType.Chevalley.NativeMonomial
public import CFSG.LieType.Chevalley.OddToralInvolutionComponents
public import CFSG.LieType.Chevalley.ParabolicRadicalLevi
public import CFSG.LieType.Chevalley.RootOps.Groups
public import CFSG.LieType.Chevalley.RootOps.RingComm
public import CFSG.LieType.Chevalley.SignKernelStabilizer
public import CFSG.LieType.Chevalley.ToralCentralizerQuotient
public import CFSG.LieType.Chevalley.WeylNormalizerQuotient
public import CFSG.LieType.Chevalley.WeylRoots
public import CFSG.LieType.Chevalley.WeylSpace
public import CFSG.LieType.CurtisTits.Recognition
public import CFSG.LieType.CurtisTits.Reduction
public import CFSG.LieType.Ree.Endo
public import CFSG.LieType.Ree.ReeTorus
public import CFSG.LieType.Ree.ShortModule
public import CFSG.LieType.Steinberg.Adjoint.BaseChange
public import CFSG.LieType.Steinberg.Adjoint.Ops
public import CFSG.LieType.Steinberg.Adjoint.RankOneString
public import CFSG.LieType.Steinberg.Basic
public import CFSG.LieType.Steinberg.Bruhat
public import CFSG.LieType.Steinberg.BruhatTwist
public import CFSG.LieType.Steinberg.BruhatWeyl
public import CFSG.LieType.Steinberg.CentralExt.PerfectCover
public import CFSG.LieType.Steinberg.CentralExt.SUThree
public import CFSG.LieType.Steinberg.CentralExt.UnitaryThreeLift
public import CFSG.LieType.Steinberg.CoreTorus
public import CFSG.LieType.Steinberg.Minuscule.Ops
public import CFSG.LieType.Steinberg.Minuscule.RootOps
public import CFSG.LieType.Steinberg.PartBHalfSpace
public import CFSG.LieType.Steinberg.PartBProof
public import CFSG.LieType.Steinberg.PartBRankOne
public import CFSG.LieType.TitsSimplicity.Core
public import CFSG.LieType.TitsSimplicity.Descent
public import CFSG.LieType.TitsSimplicity.Indecomposable
public import CFSG.LieType.TitsSimplicity.Simplicity
public import CFSG.LieType.TitsSimplicity.Unipotent
public import CFSG.LieType.Universal.Unitary.Extras.Torus
public import CFSG.LieType.Universal.Unitary.Roots.Levels
public import CFSG.LieType.Universal.Unitary.Roots.Monomial
public import CFSG.LinearAlgebra.LinearGroups.Elations
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueBGeneralLinearNative
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.Helpers
public import CFSG.LocalAnalysis.ComponentClassification.LBalancePrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenCalculus
public import CFSG.LocalAnalysis.ComponentClassification.UnbalancedCatalogG2EvenWeyl
public import CFSG.LocalAnalysis.ComponentClassification.UniversalOrbitBlock
public import CFSG.LocalAnalysis.ComponentInitial.DiagonalSemilinear
public import CFSG.LocalAnalysis.ComponentInitial.GroupCentralKernel
public import CFSG.LocalAnalysis.ComponentInitial.LinearFlagElation
public import CFSG.Open.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.RankThree.CentralLiftU.UnitaryThreeCoprime
public import CFSG.RankThree.CentralLiftU.UnitaryThreeHeisenberg
public import CFSG.RankThree.CentralLiftU.UnitaryThreeSplit
public import CFSG.RankThree.Lattice.SteinbergBIListMatrix
public import CFSG.RankThree.PartOne.KE.A1Main
public import CFSG.RankThree.PartOne.KE.A2Family
public import CFSG.RankThree.PartOne.KE.CTLang
public import CFSG.RankThree.PartOne.KE.SigmaCentralizer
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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

namespace CFSG.RankThree.PartOne.KE

open Matrix CFSG.Blueprint CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley
open CFSG.RankThree.Chevalley
open scoped Pointwise commutatorElement

section Exchange

variable {τ : Tag} {L : Type} [Field L]

theorem rootSpan_union_eq (S₁ S₂ : Set (Fin τ.rank → ℤ)) :
    rootSpan τ L (S₁ ∪ S₂) = rootSpan τ L S₁ ⊔ rootSpan τ L S₂ := by
  unfold rootSpan
  exact iSup_union

theorem perfect_le_of_commutator_mem_aux {G : Type*} [Group G] {S : Subgroup G}
    (hS : Group.IsPerfect S) {K : Subgroup G} (h : ∀ a ∈ S, ∀ b ∈ S, ⁅a, b⁆ ∈ K) : S ≤ K := by
  have h1 : commutator S ≤ K.comap S.subtype := by
    rw [commutator_def]
    refine Subgroup.commutator_le.2 fun a _ b _ => ?_
    exact h a a.2 b b.2
  rw [hS.commutator_eq_top] at h1
  intro x hx
  exact h1 (Subgroup.mem_top (⟨x, hx⟩ : S))

theorem centralizes_of_discrepancy_central {G : Type*} [Group G] {Q P₁ : Subgroup G}
    (hP : P₁ ≤ Q) (hperf : Group.IsPerfect P₁) (a : G)
    (hQ : ∀ g ∈ P₁, a * g * a⁻¹ ∈ Q)
    (hz : ∀ g ∈ P₁, ∀ x ∈ Q, (a * g * a⁻¹ * g⁻¹) * x = x * (a * g * a⁻¹ * g⁻¹)) :
    ∀ g ∈ P₁, a * g = g * a := by
  have hmul : ∀ g ∈ P₁, ∀ h ∈ P₁, a * (g * h) * a⁻¹ * (g * h)⁻¹ =
      (a * g * a⁻¹ * g⁻¹) * (a * h * a⁻¹ * h⁻¹) := by
    intro g hg h hh
    have hc := hz h hh g (hP hg)
    calc a * (g * h) * a⁻¹ * (g * h)⁻¹
        = (a * g * a⁻¹ * g⁻¹) * (g * (a * h * a⁻¹ * h⁻¹) * g⁻¹) := by group
      _ = _ := by
        have e : g * (a * h * a⁻¹ * h⁻¹) * g⁻¹ = a * h * a⁻¹ * h⁻¹ := by
          rw [mul_inv_eq_iff_eq_mul]
          exact hc.symm
        rw [e]
  have hcomm : ∀ g ∈ P₁, ∀ h ∈ P₁, ⁅g, h⁆ ∈ Subgroup.centralizer ({a} : Set G) := by
    intro g hg h hh
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    set ζ : G → G := fun x => a * x * a⁻¹ * x⁻¹ with hζ
    have hζQ : ∀ x ∈ P₁, ζ x ∈ Q := fun x hx =>
      mul_mem (hQ x hx) (inv_mem (hP hx))
    have hζ1 : ζ 1 = 1 := by simp [hζ]
    have hζinv : ∀ x ∈ P₁, ζ x⁻¹ = (ζ x)⁻¹ := by
      intro x hx
      have h1 := hmul x hx x⁻¹ (inv_mem hx)
      rw [mul_inv_cancel] at h1
      have h2 : ζ 1 = ζ x * ζ x⁻¹ := h1
      rw [hζ1] at h2
      exact (inv_eq_of_mul_eq_one_right h2.symm).symm
    have hζmul : ∀ x ∈ P₁, ∀ y ∈ P₁, ζ (x * y) = ζ x * ζ y := fun x hx y hy => hmul x hx y hy
    have hcc : ζ ⁅g, h⁆ = 1 := by
      have e : ⁅g, h⁆ = g * h * g⁻¹ * h⁻¹ := rfl
      have hgh : g * h ∈ P₁ := mul_mem hg hh
      have hgi := inv_mem hg
      have hhi := inv_mem hh
      rw [e, hζmul _ (mul_mem (mul_mem hg hh) hgi) _ hhi, hζmul _ (mul_mem hg hh) _ hgi,
        hζmul _ hg _ hh, hζinv g hg, hζinv h hh]
      have hc1 := hz g hg (ζ h) (hζQ h hh)
      calc ζ g * ζ h * (ζ g)⁻¹ * (ζ h)⁻¹ = (ζ h * ζ g) * (ζ g)⁻¹ * (ζ h)⁻¹ := by rw [hc1]
        _ = 1 := by group
    have h4 : a * ⁅g, h⁆ * a⁻¹ * ⁅g, h⁆⁻¹ = 1 := hcc
    have h5 : a * ⁅g, h⁆ * a⁻¹ = ⁅g, h⁆ := (mul_inv_eq_one.1 h4)
    exact (mul_inv_eq_iff_eq_mul.1 h5).symm
  have hle := perfect_le_of_commutator_mem_aux hperf hcomm
  intro g hg
  exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (hle hg)).symm

theorem mem_normalizer_of_forall_commute {G : Type*} [Group G] {Q : Subgroup G} {x : G}
    (h : ∀ k ∈ Q, x * k = k * x) : x ∈ Subgroup.normalizer (Q : Set G) := by
  rw [Subgroup.mem_normalizer_iff]
  intro h'
  constructor
  · intro hh
    have e : x * h' * x⁻¹ = h' := by
      rw [mul_inv_eq_iff_eq_mul]
      exact h h' hh
    rw [e]
    exact hh
  · intro hk
    have E : x * (x * h' * x⁻¹) * x⁻¹ = x * h' * x⁻¹ := by
      rw [mul_inv_eq_iff_eq_mul]
      exact h _ hk
    have e : x * h' * x⁻¹ = h' := by
      have := congrArg (fun z => x⁻¹ * z * x) E
      simpa [mul_assoc] using this
    rw [← e]
    exact hk

theorem two_family_exchange
    (Fr : L →+* L) (n : ModGL τ L)
    {S₁ S₂ : Set (Fin τ.rank → ℤ)} (hS₁ : ∀ r ∈ S₁, IsRoot τ r) (hS₂ : ∀ r ∈ S₂, IsRoot τ r)
    (hT₁₂ : ∀ x ∈ rootSpan τ L S₁,
      n * Units.map (entrywiseHom Fr) x * n⁻¹ ∈ rootSpan τ L S₂)
    (hT₂₁ : ∀ x ∈ rootSpan τ L S₂,
      n * Units.map (entrywiseHom Fr) x * n⁻¹ ∈ rootSpan τ L S₁)
    (hcomm : ∀ x ∈ rootSpan τ L S₁, ∀ y ∈ rootSpan τ L S₂, x * y = y * x)
    (n₂ : ModGL τ L) (Φ₂ : ModGL τ L →* ModGL τ L)
    (hT2 : ∀ x, n₂ * Φ₂ x * n₂⁻¹ = n * Units.map (entrywiseHom Fr)
      (n * Units.map (entrywiseHom Fr) x * n⁻¹) * n⁻¹)
    (hfin : Finite ↥(rootSpan τ L S₁ ⊓ twistedFixedPoints n₂ Φ₂))
    (hq : CFSG.IsQuasisimple ↥(rootSpan τ L S₁ ⊓ twistedFixedPoints n₂ Φ₂))
    (hc₁ : ∀ y ∈ torusGroup τ L ⊔ rootSpan τ L S₁,
      (∀ u ∈ rootSpan τ L S₁ ⊓ twistedFixedPoints n₂ Φ₂, y * u = u * y) →
        y ∈ torusGroup τ L ∧ y ∈ Subgroup.centralizer (rootSpan τ L S₁ : Set (ModGL τ L)))
    (hc₂ : ∀ y ∈ torusGroup τ L ⊔ rootSpan τ L S₂,
      (∀ u ∈ rootSpan τ L S₂ ⊓ twistedFixedPoints n₂ Φ₂, y * u = u * y) →
        y ∈ torusGroup τ L ∧ y ∈ Subgroup.centralizer (rootSpan τ L S₂ : Set (ModGL τ L))) :
    ∃ P : Unit → Subgroup (ModGL τ L), IsSigmaFamily n Fr (S₁ ∪ S₂) P := by
  classical
  set Φ : ModGL τ L →* ModGL τ L := Units.map (entrywiseHom Fr) with hΦ
  set Tf : ModGL τ L → ModGL τ L := fun x => n * Φ x * n⁻¹ with hTf
  have hTmul : ∀ x y, Tf (x * y) = Tf x * Tf y := fun x y => by
    simp only [hTf, map_mul]
    group
  have hTinv : ∀ x, Tf x⁻¹ = (Tf x)⁻¹ := fun x => by
    simp only [hTf, map_inv]
    group
  have hT1 : Tf 1 = 1 := by simp [hTf]
  set Q₁ := rootSpan τ L S₁ with hQ₁
  set Q₂ := rootSpan τ L S₂ with hQ₂
  set H := torusGroup τ L with hH
  set P₁ : Subgroup (ModGL τ L) := Q₁ ⊓ twistedFixedPoints n₂ Φ₂ with hP₁def
  have hS₁₂ : ∀ r ∈ S₁ ∪ S₂, IsRoot τ r := fun r hr => by
    rcases hr with hr | hr
    · exact hS₁ r hr
    · exact hS₂ r hr
  have hP₁Q : ∀ g ∈ P₁, g ∈ Q₁ := fun g hg => hg.1
  have hP₁T : ∀ g ∈ P₁, Tf (Tf g) = g := fun g hg => by
    have h := mem_twistedFixedPoints.1 hg.2
    rw [hT2 g] at h
    exact h
  have hP₁of : ∀ g ∈ Q₁, Tf (Tf g) = g → g ∈ P₁ := fun g hg h =>
    Subgroup.mem_inf.2 ⟨hg, mem_twistedFixedPoints.2 (by rw [hT2 g]; exact h)⟩
  have hcom21 : ∀ x ∈ Q₂, ∀ y ∈ Q₁, x * y = y * x := fun x hx y hy => (hcomm y hy x hx).symm
  have hN₁H : H ≤ Subgroup.normalizer (Q₁ : Set (ModGL τ L)) :=
    torusGroup_le_normalizer_rootSpan hS₁
  have hN₂H : H ≤ Subgroup.normalizer (Q₂ : Set (ModGL τ L)) :=
    torusGroup_le_normalizer_rootSpan hS₂
  have hQ₂N₁ : Q₂ ≤ Subgroup.normalizer (Q₁ : Set (ModGL τ L)) := fun x hx =>
    mem_normalizer_of_forall_commute fun k hk => hcom21 x hx k hk
  have hQ₁N₂ : Q₁ ≤ Subgroup.normalizer (Q₂ : Set (ModGL τ L)) := fun x hx =>
    mem_normalizer_of_forall_commute fun k hk => hcomm x hx k hk
  have hN₁ : H ⊔ rootSpan τ L (S₁ ∪ S₂) ≤ Subgroup.normalizer (Q₁ : Set (ModGL τ L)) := by
    rw [rootSpan_union_eq]
    exact sup_le hN₁H (sup_le Subgroup.le_normalizer hQ₂N₁)
  have hN₂ : H ⊔ rootSpan τ L (S₁ ∪ S₂) ≤ Subgroup.normalizer (Q₂ : Set (ModGL τ L)) := by
    rw [rootSpan_union_eq]
    exact sup_le hN₂H (sup_le hQ₁N₂ Subgroup.le_normalizer)
  have hprod : ∀ g ∈ P₁, ∀ h ∈ P₁, (g * h) * Tf (g * h) = (g * Tf g) * (h * Tf h) := by
    intro g hg h hh
    have hc := hcomm h (hP₁Q h hh) (Tf g) (hT₁₂ g (hP₁Q g hg))
    rw [hTmul]
    calc g * h * (Tf g * Tf h) = g * (h * Tf g) * Tf h := by group
      _ = g * (Tf g * h) * Tf h := by rw [hc]
      _ = g * Tf g * (h * Tf h) := by group
  have hcomgT : ∀ g ∈ P₁, g * Tf g = Tf g * g := fun g hg =>
    hcomm g (hP₁Q g hg) (Tf g) (hT₁₂ g (hP₁Q g hg))
  let P : Subgroup (ModGL τ L) :=
    { carrier := {x | ∃ g ∈ P₁, x = g * Tf g}
      mul_mem' := by
        rintro _ _ ⟨g, hg, rfl⟩ ⟨h, hh, rfl⟩
        exact ⟨g * h, mul_mem hg hh, (hprod g hg h hh).symm⟩
      one_mem' := ⟨1, one_mem _, by simp [hT1]⟩
      inv_mem' := by
        rintro _ ⟨g, hg, rfl⟩
        refine ⟨g⁻¹, inv_mem hg, ?_⟩
        rw [hTinv, hcomgT g hg, _root_.mul_inv_rev] }
  have hPmem : ∀ x, x ∈ P ↔ ∃ g ∈ P₁, x = g * Tf g := fun x => Iff.rfl
  have hPT : ∀ g ∈ P₁, Tf (g * Tf g) = g * Tf g := fun g hg => by
    rw [hTmul, hP₁T g hg, ← hcomgT g hg]
  let φ : P₁ →* P :=
    { toFun := fun g => ⟨(g : ModGL τ L) * Tf g, g, g.2, rfl⟩
      map_one' := Subtype.ext (by simp [hT1])
      map_mul' := fun g h => Subtype.ext (hprod g g.2 h h.2) }
  have hφs : Function.Surjective φ := by
    rintro ⟨x, g, hg, rfl⟩
    exact ⟨⟨g, hg⟩, rfl⟩
  have hPfin : Finite P := Finite.of_surjective φ hφs
  have hφ1 : ∃ k, φ k ≠ 1 := by
    by_contra hcon
    push Not at hcon
    have hab : ∀ a b : P₁, a * b = b * a := by
      intro a b
      have h1 : (a : ModGL τ L) * Tf a = 1 := congrArg Subtype.val (hcon a)
      have hmemQ₂ : (a : ModGL τ L) ∈ Q₂ := by
        have : (a : ModGL τ L) = (Tf a)⁻¹ := eq_inv_of_mul_eq_one_left h1
        rw [this]
        exact inv_mem (hT₁₂ a (hP₁Q a a.2))
      apply Subtype.ext
      exact (hcomm b (hP₁Q b b.2) a hmemQ₂).symm
    obtain ⟨-, -, a, b, hab'⟩ := hq
    obtain ⟨a', rfl⟩ := QuotientGroup.mk_surjective a
    obtain ⟨b', rfl⟩ := QuotientGroup.mk_surjective b
    apply hab'
    rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, hab a' b']
  have hPq : CFSG.IsQuasisimple P :=
    CFSG.LieType.CurtisTits.isQuasisimple_of_surjective hq hφs hφ1
  refine ⟨fun _ => P, ?_⟩
  unfold IsSigmaFamily
  refine ⟨fun _ => hPfin, fun _ => hPq, fun _ => ?_, fun _ => ?_, fun _ => ?_,
    fun _ y hy hyR u hu => ?_, fun y hy hyR hcomm' => ?_⟩
  ·
    rintro _ ⟨g, hg, rfl⟩
    have h1 : g ∈ rootSpan τ L (S₁ ∪ S₂) :=
      rootSpan_mono Set.subset_union_left (hP₁Q g hg)
    have h2 : Tf g ∈ rootSpan τ L (S₁ ∪ S₂) :=
      rootSpan_mono Set.subset_union_right (hT₁₂ g (hP₁Q g hg))
    exact mul_mem h1 h2
  ·
    rintro _ ⟨g, hg, rfl⟩
    exact mem_twistedFixedPoints.2 (hPT g hg)
  ·
    rintro _ ⟨g, hg, rfl⟩
    exact mul_mem (rootSpan_le_adjointGroup L S₁ (hP₁Q g hg))
      (rootSpan_le_adjointGroup L S₂ (hT₁₂ g (hP₁Q g hg)))
  ·
    obtain ⟨g, hg, rfl⟩ := hu
    have hTy : Tf y = y := mem_twistedFixedPoints.1 hyR
    have hg' : y * g * y⁻¹ ∈ P₁ := by
      have hQ : y * g * y⁻¹ ∈ Q₁ := (Subgroup.mem_normalizer_iff.1 (hN₁ hy) g).1 (hP₁Q g hg)
      refine hP₁of _ hQ ?_
      have e1 : Tf (y * g * y⁻¹) = y * Tf g * y⁻¹ := by
        rw [hTmul, hTmul, hTinv, hTy]
      rw [e1, hTmul, hTmul, hTinv, hTy, hP₁T g hg]
    refine ⟨y * g * y⁻¹, hg', ?_⟩
    have e1 : Tf (y * g * y⁻¹) = y * Tf g * y⁻¹ := by
      rw [hTmul, hTmul, hTinv, hTy]
    rw [e1]
    group
  ·
    have hTy : Tf y = y := mem_twistedFixedPoints.1 hyR
    have hcP : ∀ g ∈ P₁, y * (g * Tf g) = (g * Tf g) * y := fun g hg =>
      hcomm' () _ ⟨g, hg, rfl⟩
    have hSS : H ≤ Subgroup.normalizer (rootSpan τ L (S₁ ∪ S₂) : Set (ModGL τ L)) :=
      torusGroup_le_normalizer_rootSpan hS₁₂
    have e := Subgroup.coe_mul_of_left_le_normalizer_right H (rootSpan τ L (S₁ ∪ S₂)) hSS
    have hy' : y ∈ ((H ⊔ rootSpan τ L (S₁ ∪ S₂) : Subgroup (ModGL τ L)) : Set (ModGL τ L)) := hy
    rw [e] at hy'
    obtain ⟨t, ht, q, hq', hyeq⟩ := hy'
    have hq'' : q ∈ ((Q₁ ⊔ Q₂ : Subgroup (ModGL τ L)) : Set (ModGL τ L)) := by
      rw [← rootSpan_union_eq]
      exact hq'
    rw [Subgroup.coe_mul_of_left_le_normalizer_right Q₁ Q₂ hQ₁N₂] at hq''
    obtain ⟨q₁, hq₁, q₂, hq₂, hqeq⟩ := hq''
    set a : ModGL τ L := t * q₁ with ha
    have hyeq' : y = a * q₂ := by
      rw [← hyeq, ← hqeq, ha]
      group
    have haN₁ : a ∈ Subgroup.normalizer (Q₁ : Set (ModGL τ L)) :=
      mul_mem (hN₁H ht) (Subgroup.le_normalizer hq₁)
    have hya : ∀ g ∈ Q₁, y * g * y⁻¹ = a * g * a⁻¹ := by
      intro g hg
      rw [hyeq']
      have e1 : q₂ * g = g * q₂ := hcom21 q₂ hq₂ g hg
      calc a * q₂ * g * (a * q₂)⁻¹ = a * (q₂ * g) * q₂⁻¹ * a⁻¹ := by group
        _ = a * (g * q₂) * q₂⁻¹ * a⁻¹ := by rw [e1]
        _ = a * g * a⁻¹ := by group
    have hζ2 : ∀ g ∈ P₁, a * g * a⁻¹ * g⁻¹ ∈ Q₂ := by
      intro g hg
      have hgQ := hP₁Q g hg
      have hb : y * Tf g * y⁻¹ ∈ Q₂ :=
        (Subgroup.mem_normalizer_iff.1 (hN₂ hy) (Tf g)).1 (hT₁₂ g hgQ)
      have hmain : (a * g * a⁻¹) * (y * Tf g * y⁻¹) = g * Tf g := by
        have h1 := hcP g hg
        calc (a * g * a⁻¹) * (y * Tf g * y⁻¹)
            = (y * g * y⁻¹) * (y * Tf g * y⁻¹) := by rw [hya g hgQ]
          _ = y * (g * Tf g) * y⁻¹ := by group
          _ = g * Tf g := by rw [h1]; group
      have hX : a * g * a⁻¹ = g * Tf g * (y * Tf g * y⁻¹)⁻¹ := eq_mul_inv_of_mul_eq hmain
      have hw : Tf g * (y * Tf g * y⁻¹)⁻¹ ∈ Q₂ := mul_mem (hT₁₂ g hgQ) (inv_mem hb)
      have hgw : g * (Tf g * (y * Tf g * y⁻¹)⁻¹) * g⁻¹ = Tf g * (y * Tf g * y⁻¹)⁻¹ := by
        rw [mul_inv_eq_iff_eq_mul]
        exact hcomm g hgQ _ hw
      rw [hX]
      have e2 : g * Tf g * (y * Tf g * y⁻¹)⁻¹ * g⁻¹ =
          g * (Tf g * (y * Tf g * y⁻¹)⁻¹) * g⁻¹ := by group
      rw [e2, hgw]
      exact hw
    have hacomm : ∀ g ∈ P₁, a * g = g * a := by
      refine centralizes_of_discrepancy_central (Q := Q₁) (P₁ := P₁)
        (fun g hg => hP₁Q g hg) hq.1 a
        (fun g hg => (Subgroup.mem_normalizer_iff.1 haN₁ g).1 (hP₁Q g hg)) ?_
      intro g hg x hx
      exact (hcomm x hx _ (hζ2 g hg)).symm
    have haHQ : a ∈ H ⊔ Q₁ :=
      mul_mem (Subgroup.mem_sup_left ht) (Subgroup.mem_sup_right hq₁)
    obtain ⟨haH, haC⟩ := hc₁ a haHQ (fun u hu => hacomm u hu)
    have hyQ₂ : y ∈ H ∧ y ∈ Subgroup.centralizer (Q₂ : Set (ModGL τ L)) := by
      refine hc₂ y ?_ ?_
      · rw [hyeq']
        exact mul_mem (Subgroup.mem_sup_left haH) (Subgroup.mem_sup_right hq₂)
      · intro u hu
        have hu2Q : u ∈ Q₂ := hu.1
        have hu2T : Tf (Tf u) = u := by
          have h := mem_twistedFixedPoints.1 hu.2
          rw [hT2 u] at h
          exact h
        have hgQ : Tf u ∈ Q₁ := hT₂₁ u hu2Q
        have hgP : Tf u ∈ P₁ := hP₁of (Tf u) hgQ (by rw [hu2T])
        have h1 := hcP (Tf u) hgP
        rw [hu2T] at h1
        have h2 : y * Tf u * y⁻¹ = Tf u := by
          rw [hya (Tf u) hgQ, mul_inv_eq_iff_eq_mul]
          exact (Subgroup.mem_centralizer_iff.1 haC (Tf u) hgQ).symm
        have h3 : Tf u * (y * u * y⁻¹) = Tf u * u := by
          calc Tf u * (y * u * y⁻¹) = (y * Tf u * y⁻¹) * (y * u * y⁻¹) := by rw [h2]
            _ = y * (Tf u * u) * y⁻¹ := by group
            _ = Tf u * u := by rw [h1]; group
        have h4 : y * u * y⁻¹ = u := mul_left_cancel h3
        exact mul_inv_eq_iff_eq_mul.1 h4
    have hycent : y ∈ Subgroup.centralizer (rootSpan τ L (S₁ ∪ S₂) : Set (ModGL τ L)) := by
      have hle : rootSpan τ L (S₁ ∪ S₂) ≤ Subgroup.centralizer ({y} : Set (ModGL τ L)) := by
        rw [rootSpan_union_eq]
        refine sup_le (fun x hx => ?_) (fun x hx => ?_)
        · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, hyeq']
          have hax : x * a = a * x := Subgroup.mem_centralizer_iff.1 haC x hx
          have hqx : q₂ * x = x * q₂ := hcom21 q₂ hq₂ x hx
          symm
          calc a * q₂ * x = a * (q₂ * x) := by group
            _ = a * (x * q₂) := by rw [hqx]
            _ = (a * x) * q₂ := by group
            _ = (x * a) * q₂ := by rw [hax]
            _ = x * (a * q₂) := by group
        · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
          exact Subgroup.mem_centralizer_iff.1 hyQ₂.2 x hx
      exact Subgroup.mem_centralizer_iff.2 fun h hh =>
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 (hle hh)
    exact Subgroup.mem_inf.2 ⟨mem_twistedTorusOf.2 ⟨hyQ₂.1, hTy⟩, hycent⟩


end Exchange

end CFSG.RankThree.PartOne.KE
