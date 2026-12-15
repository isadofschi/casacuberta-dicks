/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section4/Prop43cA.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
public import CFSG.CharacterTheory.BlockSectionOrthogonality.GroupAlgebraSpectral
public import CFSG.CharacterTheory.BlockSectionOrthogonality.LocalCoefficients
public import CFSG.CharacterTheory.BlockSectionOrthogonality.PermutationTrace
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
public import CFSG.CharacterTheory.Semidihedral.MatrixTorus
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.OddFieldLift
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.CharacterTheory.Semidihedral.ProjectiveSL2Cover
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
public import CFSG.Dihedral.BlueprintDefs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeCompatibility
import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerSubgroups
public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.Group.Conjugacy
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionProduct
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassSumFormula
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.DihedralStructure
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Hyp12OfHyp11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Lemma19
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.MainTheoremInfra
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Coherence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma22
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma24
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25Core
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma33
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma34
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma36
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Remark31
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Theorem32
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumEvenParity
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumOddParity
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma41
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma42
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.NuHatOrbit
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Theorem43
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremA
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremC
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84Residual
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Gorenstein.Chapter8_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.CentralizerControl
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma7_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseDihedralThreeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphStarAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphStarClasses
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.SylowThreeCount
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.SylowThreeJoin
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.UConjugatesGraph
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Cited.HuppertAlperin
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.JRFacts
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section6E
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
import CFSG.Walter.W67.Lemma21
import CFSG.Walter.W67.PSL2Aux
import CFSG.Walter.W67.Section4.Basic
import CFSG.Walter.W67.Section4.Prop43ab
public import CFSG.Walter.W67.Statements
import CFSG.Walter.W67.W1Basic
import CFSG.Walter.W67.W2Basic
import CFSG.Walter.W67.W2Cor32A
import CFSG.Walter.W67.W2Lemma26A
import CFSG.Walter.W67.W2Local
public import Certificates.Data.ExceptionalF9
public import Certificates.Data.ExceptionalSL3
public import Mathlib
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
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
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Algebra
public import Mathlib.Algebra.Category.ModuleCat.Colimits
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.MinimalAxioms
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Commute.Basic
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.ForwardDiff
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Basic
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Funext
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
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
public import Mathlib.Algebra.Order.Ring.GeomSum
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Int.Parity
public import Mathlib.Algebra.Ring.IsFormallyReal
public import Mathlib.Algebra.Ring.MinimalAxioms
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Nontrivial.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects
public import Mathlib.CategoryTheory.Preadditive.Schur
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Combinatorics.SimpleGraph.LapMatrix
public import Mathlib.Combinatorics.SimpleGraph.Maps
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Combinatorics.SimpleGraph.Walk.Maps
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorial.DoubleFactorial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Factorization.PrimePow
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.GCD.Prime
public import Mathlib.Data.Nat.MaxPowDiv
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.AlgebraicClosure
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.Normal.Basic
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.PrimitiveElement
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Basic
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.CardCommute
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Jordan
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.GroupAction.Transitive
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Centralizer
public import Mathlib.GroupTheory.Perm.Cycle.Basic
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.Perm.Subgroup
public import Mathlib.GroupTheory.Perm.Support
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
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
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.PosDef
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Quotient.Card
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Fermat
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Equiv
public import Mathlib.RepresentationTheory.FDRep
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Artinian.Module
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Finiteness.Prod
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
public import Mathlib.RingTheory.TensorProduct.Maps
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Trace.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ComputeDegree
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
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Measurability.Init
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
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.FieldTheory.Finite.MinpolyOrbit
public import TauCeti.GroupTheory.DerivedCentralQuotient
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.OrderOfElement.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.Walter.W67

open scoped MatrixGroups Pointwise commutatorElement

variable {G : Type} [Group G] [Finite G]

omit [Finite G] in
theorem mem_normalizer_of_le_cyclic [Finite G] {A B : Subgroup G} (hA : IsCyclic A) (hBA : B ≤ A)
    {y : G} (hy : y ∈ Subgroup.normalizer (A : Set G)) : y ∈ Subgroup.normalizer (B : Set G) := by
  set B' := B.map (MulAut.conj y).toMonoidHom
  have hB'A : B' ≤ A := by
    rintro _ ⟨b, hb, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp hy b).mp (hBA hb)
  have hcard : Nat.card (B.subgroupOf A) = Nat.card (B'.subgroupOf A) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hBA).toEquiv,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hB'A).toEquiv,
      Subgroup.card_map_of_injective (f := (MulAut.conj y).toMonoidHom) (MulAut.conj y).injective]
  have heq : B.subgroupOf A = B'.subgroupOf A := (IsCyclic.subgroup_eq_iff_card_eq).mpr hcard
  have hBB' : B = B' := by
    have h1 := congrArg (Subgroup.map A.subtype) heq
    rwa [Subgroup.subgroupOf_map_subtype, Subgroup.subgroupOf_map_subtype,
      inf_eq_left.mpr hBA, inf_eq_left.mpr hB'A] at h1
  refine JT.mem_normalizer_of_conj_mem fun x hx => ?_
  rw [hBB']
  exact ⟨x, hx, rfl⟩

omit [Finite G] in
theorem sup_aux {V T A E S C : Subgroup G} (h1 : V ⊔ (T ⊔ A ⊔ E) = C) (h2 : V ⊔ T = S) :
    C = A ⊔ (S ⊔ E) := by
  subst h1 h2
  apply le_antisymm
  · exact sup_le (le_sup_of_le_right (le_sup_of_le_left le_sup_left))
      (sup_le (sup_le (le_sup_of_le_right (le_sup_of_le_left le_sup_right)) le_sup_left)
        (le_sup_of_le_right le_sup_right))
  · exact sup_le (le_sup_of_le_right (le_sup_of_le_left le_sup_right))
      (sup_le (sup_le le_sup_left (le_sup_of_le_right (le_sup_of_le_left le_sup_left)))
        (le_sup_of_le_right le_sup_right))

omit [Finite G] in
theorem sup_aux2 {V T A E C : Subgroup G} (h1 : V ⊔ (T ⊔ A ⊔ E) = C) :
    T ≤ C ∧ A ⊔ E ≤ C := by
  subst h1
  exact ⟨le_sup_of_le_right (le_sup_of_le_left le_sup_left),
    sup_le (le_sup_of_le_right (le_sup_of_le_left le_sup_right)) (le_sup_of_le_right le_sup_right)⟩

omit [Finite G] in
theorem sup_aux3 {V T A E C : Subgroup G} (h1 : V ⊔ (T ⊔ A ⊔ E) = C) :
    C = V ⊔ A ⊔ E ⊔ T := by
  subst h1
  apply le_antisymm
  · exact sup_le (le_sup_of_le_left (le_sup_of_le_left le_sup_left))
      (sup_le (sup_le le_sup_right (le_sup_of_le_left (le_sup_of_le_left le_sup_right)))
        (le_sup_of_le_left le_sup_right))
  · exact sup_le (sup_le (sup_le le_sup_left
      (le_sup_of_le_right (le_sup_of_le_left le_sup_right))) (le_sup_of_le_right le_sup_right))
      (le_sup_of_le_right (le_sup_of_le_left le_sup_left))

theorem mem_normalizer_of_normal_sylow {p : ℕ} [Fact p.Prime] {C V : Subgroup G} (hVC : V ≤ C)
    (hV : (V.subgroupOf C).Normal) (hVp : IsPGroup p V)
    (hcard : Nat.card V = p ^ (Nat.card C).factorization p) {y : G}
    (hy : y ∈ Subgroup.normalizer (C : Set G)) : y ∈ Subgroup.normalizer (V : Set G) := by
  set W := V.map (MulAut.conj y).toMonoidHom
  have hWC : W ≤ C := by
    rintro _ ⟨v, hv, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp hy v).mp (hVC hv)
  have hWp : IsPGroup p (W.subgroupOf C) :=
    (hVp.map (MulAut.conj y).toMonoidHom).of_equiv (Subgroup.subgroupOfEquivOfLe hWC).symm
  have hVp' : IsPGroup p (V.subgroupOf C) :=
    hVp.of_equiv (Subgroup.subgroupOfEquivOfLe hVC).symm
  obtain ⟨Q, hQ⟩ := hWp.exists_le_sylow
  have hVQ : V.subgroupOf C ≤ Q := hVp'.le_sylow_of_normal Q
  have hVQ' : V.subgroupOf C = Q := by
    apply Subgroup.eq_of_le_of_card_ge hVQ
    rw [Sylow.card_eq_multiplicity, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVC).toEquiv,
      hcard]
  have hWV : W ≤ V := fun w hw => by
    have h1 : (⟨w, hWC hw⟩ : C) ∈ W.subgroupOf C := hw
    have h2 := hQ h1
    rw [← hVQ'] at h2
    exact h2
  exact JT.mem_normalizer_of_conj_mem fun x hx => hWV ⟨x, hx, rfl⟩

theorem prime_dvd_index_of_mem {C N : Subgroup G} (hCN : C ≤ N) {y : G} (hyN : y ∈ N)
    (hyC : y ∉ C) (hy : y ∈ Subgroup.normalizer (C : Set G)) {r : ℕ} (hr : r.Prime)
    (hyr : y ^ r = 1) : r ∣ (C.subgroupOf N).index := by
  have : Fact r.Prime := ⟨hr⟩
  have hy1 : y ≠ 1 := fun h1 => hyC (h1 ▸ C.one_mem)
  have hyo : orderOf y = r := orderOf_eq_prime hyr hy1
  have hZ : Nat.card (Subgroup.zpowers y) = r := by rw [Nat.card_zpowers, hyo]
  have hZN : Subgroup.zpowers y ≤ Subgroup.normalizer (C : Set G) := Subgroup.zpowers_le.mpr hy
  have hc := card_sup_mul_card_inf_of_le_normalizer hZN
  have hinf : Nat.card (C ⊓ Subgroup.zpowers y : Subgroup G) = 1 := by
    have hdvd : Nat.card (C ⊓ Subgroup.zpowers y : Subgroup G) ∣ r :=
      hZ ▸ Subgroup.card_dvd_of_le inf_le_right
    rcases (Nat.dvd_prime hr).mp hdvd with h | h
    · exact h
    · exfalso
      have heq : C ⊓ Subgroup.zpowers y = Subgroup.zpowers y :=
        Subgroup.eq_of_le_of_card_ge inf_le_right (by rw [h, hZ])
      have hy' : y ∈ C ⊓ Subgroup.zpowers y := by rw [heq]; exact Subgroup.mem_zpowers y
      exact hyC hy'.1
  rw [hinf, mul_one, hZ] at hc
  have hle : C ⊔ Subgroup.zpowers y ≤ N := sup_le hCN (Subgroup.zpowers_le.mpr hyN)
  have h1 := Subgroup.card_dvd_of_le hle
  have h2 := Subgroup.relIndex_mul_card (H := C) (K := N)
  rw [inf_eq_left.mpr hCN] at h2
  rw [hc, ← h2, mul_comm (Nat.card C)] at h1
  exact Nat.dvd_of_mul_dvd_mul_right Nat.card_pos h1

namespace Std

variable (s : Std G)

include s in
theorem hidx : ∀ N : Subgroup G, N.Normal → N.index ≠ 2 := index_ne_two_of_perfect s.perfect

theorem exists_E_eq_zpowers :
    ∃ g : G, s.fr.E = Subgroup.zpowers g := by
  obtain ⟨g, -, hg⟩ := s.fr.exists_generator_E
  rw [s.F_eq_bot, sup_bot_eq] at hg
  exact ⟨g, hg.symm⟩

theorem E_comm
    {x y : G} (hx : x ∈ s.fr.E) (hy : y ∈ s.fr.E) : x * y = y * x := by
  obtain ⟨g, hg⟩ := s.exists_E_eq_zpowers
  rw [hg] at hx hy
  obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
  obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
  exact (Commute.zpow_zpow_self g m k).eq

theorem five_lt_q (hp : s.p = 3) : 5 < s.q := by
  have h3 := s.three_lt_q
  have hq : s.q = 3 ^ s.f := by rw [Hyp.q, hp]
  rcases Nat.lt_or_ge s.f 2 with hf | hf
  · interval_cases hf' : s.f
    · exact absurd s.f_pos (by omega)
    · rw [hq, pow_one] at h3
      omega
  · rw [hq]
    calc 5 < 3 ^ 2 := by norm_num
      _ ≤ 3 ^ s.f := Nat.pow_le_pow_right (by norm_num) hf

variable {T₂ : G}

theorem A_le_torus
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2) :
    ∃ U₀ : Subgroup G, IsCyclic U₀ ∧ 2 * Nat.card U₀ = s.q + 1 ∧ s.fr.A T₂ ≤ U₀ := by
  have hF := JT.psl2Facts s.K s.iso s.p_ne_two (s.five_lt_q hp)
  obtain ⟨U₀, w, hU, hT₂U, hcard⟩ := hF.even_torus T₂ hT₂.2 h2
  have hC := hU.centralizer_eq hT₂U h2
  have hq4 : s.q % 4 = 3 := by
    have h8 := s.mod_eight
    rw [Hyp.q, hp] at h8 ⊢
    rcases h8 with h8 | h8
    · omega
    · exfalso
      have : (3 : ℕ) ^ s.f % 8 = 1 ∨ (3 : ℕ) ^ s.f % 8 = 3 := by
        rcases Nat.even_or_odd s.f with ⟨k, hk⟩ | ⟨k, hk⟩
        · left; rw [hk, ← two_mul, pow_mul, Nat.pow_mod]; norm_num
        · right; rw [hk, pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]; norm_num
      omega
  have hcard' : 2 * Nat.card U₀ = s.q + 1 := by
    rcases hcard with ⟨-, h⟩ | ⟨h4, -⟩
    · exact h
    · exfalso
      rw [Hyp.q] at hq4
      omega
  have hwN : Subgroup.zpowers w ≤ Subgroup.normalizer (U₀ : Set G) := by
    rw [Subgroup.zpowers_le]
    exact JT.mem_normalizer_of_conj_mem fun x hx => by rw [hU.inv x hx]; exact U₀.inv_mem hx
  refine ⟨U₀, hU.cyclic, hcard', fun x hx => ?_⟩
  have hxC : x ∈ U₀ ⊔ Subgroup.zpowers w := hC ▸ (oddPart_le _ hx)
  obtain ⟨u, hu, y, hy, rfl⟩ := (mem_sup_iff_of_le_normalizer hwN).mp hxC
  have hw2 : orderOf w = 2 := orderOf_eq_prime (by rw [pow_two]; exact hU.w_mul_self)
    (fun h1 => hU.w_not_mem (h1 ▸ U₀.one_mem))
  rcases eq_one_or_eq_of_mem_zpowers hw2 hy with hy1 | hy1
  · rwa [hy1, mul_one]
  · rw [hy1] at hx
    exfalso
    have hsq : (u * w) * (u * w) = 1 := by
      calc (u * w) * (u * w) = u * (w * u * w⁻¹) * (w * w) := by group
        _ = 1 := by rw [hU.inv u hu, hU.w_mul_self]; group
    have h1 : u * w = 1 := by
      have hodd := odd_orderOf_of_mem_oddPart hx
      have hdvd : orderOf (u * w) ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact hsq)
      have := Nat.eq_one_of_dvd_coprimes (Nat.coprime_two_right.mpr hodd) (dvd_refl _) hdvd
      exact orderOf_eq_one_iff.mp this
    apply hU.w_not_mem
    rw [eq_inv_of_mul_eq_one_right h1]
    exact U₀.inv_mem hu

theorem isCyclic_A
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2) :
    IsCyclic (s.fr.A T₂) := by
  obtain ⟨U₀, hU₀, -, hAU⟩ := s.A_le_torus hp hT₂ h2
  exact Subgroup.isCyclic_of_le hAU

theorem A_inf_E
    (T₂ : G) : s.fr.A T₂ ⊓ s.fr.E = ⊥ := by
  rw [eq_bot_iff]
  rintro x ⟨hxA, hxE⟩
  have : x ∈ s.K ⊓ s.fr.E := ⟨(s.fr.A_le T₂ hxA).1, hxE⟩
  rwa [s.fr.K_inf_E] at this

theorem centralizer_V_eq
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2) :
    Subgroup.centralizer (s.fr.V T₂ : Set G) = s.fr.A T₂ ⊔ ((s.fr.S : Subgroup G) ⊔ s.fr.E) := by
  obtain ⟨U, -, -, -, -, -, hC, -, hS⟩ := prop_4_3_ab G s.toHyp s.fr hp s.hidx hT₂ h2
  exact sup_aux hC.1 hS.1

theorem comm_of_mem_SE
    {x y : G} (hx : x ∈ (s.fr.S : Subgroup G) ⊔ s.fr.E)
    (hy : y ∈ (s.fr.S : Subgroup G) ⊔ s.fr.E) : x * y = y * x := by
  have hEN : s.fr.E ≤ Subgroup.normalizer ((s.fr.S : Subgroup G) : Set G) :=
    s.fr.E_le_CS.trans (Subgroup.centralizer_le_normalizer _)
  obtain ⟨a, ha, b, hb, rfl⟩ := (mem_sup_iff_of_le_normalizer hEN).mp hx
  obtain ⟨c, hc, d, hd, rfl⟩ := (mem_sup_iff_of_le_normalizer hEN).mp hy
  have hac := s.fr.comm_of_mem_S ha hc
  have hbd := s.E_comm hb hd
  have hbc : b * c = c * b := (Subgroup.mem_centralizer_iff.mp (s.fr.E_le_CS hb) c hc).symm
  have had : a * d = d * a := Subgroup.mem_centralizer_iff.mp (s.fr.E_le_CS hd) a ha
  calc a * b * (c * d) = a * (b * c) * d := by group
    _ = a * (c * b) * d := by rw [hbc]
    _ = (a * c) * (b * d) := by group
    _ = (c * a) * (d * b) := by rw [hac, hbd]
    _ = c * (a * d) * b := by group
    _ = c * (d * a) * b := by rw [had]
    _ = c * d * (a * b) := by group

theorem SE_le_normalizer_A (hT₂ : T₂ ∈ s.fr.T) :
    (s.fr.S : Subgroup G) ⊔ s.fr.E ≤ Subgroup.normalizer (s.fr.A T₂ : Set G) :=
  sup_le (fun _ hy => JT.mem_normalizer_of_conj_mem fun _ hx => s.fr.S_conj_mem_A hy hx hT₂)
    (fun _ hy => JT.mem_normalizer_of_conj_mem fun _ hx => s.fr.E_conj_mem_A hy hx hT₂)

theorem commutator_centralizer_V
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2) :
    ⁅Subgroup.centralizer (s.fr.V T₂ : Set G), Subgroup.centralizer (s.fr.V T₂ : Set G)⁆ =
      s.fr.A T₂ := by
  obtain ⟨U, -, -, -, -, -, hC, hcomm, hS⟩ := prop_4_3_ab G s.toHyp s.fr hp s.hidx hT₂ h2
  have hdec := s.centralizer_V_eq hp hT₂ h2
  apply le_antisymm
  · rw [hdec, Subgroup.commutator_le]
    intro x hx y hy
    have hN := s.SE_le_normalizer_A hT₂
    obtain ⟨a₁, ha₁, b₁, hb₁, rfl⟩ := (mem_sup_iff_of_le_normalizer hN).mp hx
    obtain ⟨a₂, ha₂, b₂, hb₂, rfl⟩ := (mem_sup_iff_of_le_normalizer hN).mp hy
    have hb : b₁ * b₂ * b₁⁻¹ * b₂⁻¹ = 1 := by
      rw [s.comm_of_mem_SE hb₁ hb₂]; group
    have e : ⁅a₁ * b₁, a₂ * b₂⁆ = a₁ * (b₁ * a₂ * b₁⁻¹) * (b₁ * b₂ * b₁⁻¹ * b₂⁻¹) *
        (b₂ * a₁⁻¹ * b₂⁻¹) * a₂⁻¹ := by
      rw [commutatorElement_def]; group
    rw [e, hb, mul_one]
    have h1 := (Subgroup.mem_normalizer_iff.mp (hN hb₁) a₂).mp ha₂
    have h2' := (Subgroup.mem_normalizer_iff.mp (hN hb₂) a₁⁻¹).mp (Subgroup.inv_mem _ ha₁)
    exact Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.mul_mem _ ha₁ h1) h2')
      (Subgroup.inv_mem _ ha₂)
  · rw [← hcomm]
    obtain ⟨h1, h2⟩ := sup_aux2 hC.1
    exact Subgroup.commutator_mono h1 h2

theorem normalizer_V_le
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2)
    {Aα : Subgroup G} (hAα : Aα ≤ s.fr.A T₂) :
    Subgroup.normalizer (s.fr.V T₂ : Set G) ≤ Subgroup.normalizer (Aα : Set G) := by
  intro y hy
  have hyC := normalizer_le_normalizer_centralizer _ hy
  have hyA : y ∈ Subgroup.normalizer (s.fr.A T₂ : Set G) := by
    rw [← s.commutator_centralizer_V hp hT₂ h2]
    exact JT.mem_normalizer_of_conj_mem fun x hx => conj_mem_commutator_of_mem_normalizer hyC hx
  exact mem_normalizer_of_le_cyclic (s.isCyclic_A hp hT₂ h2) hAα hyA

theorem not_le_centralizer
    (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2) {Aα : Subgroup G}
    (hAα : Aα ≤ s.fr.A T₂) (hne : Aα ≠ ⊥) {τ : G} (hτS : τ ∈ (s.fr.S : Subgroup G))
    (hτV : τ ∉ s.fr.V T₂) : τ ∉ Subgroup.centralizer (Aα : Set G) := by
  intro hτ
  obtain ⟨⟨a, ha⟩, ha1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp hne
  have ha1' : a ≠ 1 := fun h => ha1 (Subtype.ext h)
  have h1 := s.fr.S_inv_A hT₂ h2 hτS hτV (hAα ha)
  have h3 : τ * a * τ⁻¹ = a := by
    rw [(Subgroup.mem_centralizer_iff.mp hτ a ha).symm, mul_inv_cancel_right]
  rw [h3] at h1
  have hodd := odd_orderOf_of_mem_oddPart (hAα ha)
  have : a * a = 1 := by
    calc a * a = a⁻¹⁻¹ * a := by rw [inv_inv]
      _ = 1 := by rw [← h1, inv_mul_cancel]
  have hdvd : orderOf a ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact this)
  exact ha1' (orderOf_eq_one_iff.mp
    (Nat.eq_one_of_dvd_coprimes (Nat.coprime_two_right.mpr hodd) (dvd_refl _) hdvd))

theorem A_le_centralizer_V (T₂ : G) : s.fr.A T₂ ≤ Subgroup.centralizer (s.fr.V T₂ : Set G) :=
  fun x hx => by
    rw [s.fr.centralizer_V]
    exact ⟨s.K_le_H (s.fr.A_le T₂ hx).1, (s.fr.A_le T₂ hx).2⟩

theorem factorization_centralizer
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2)
    {Aα : Subgroup G} (hAα : Aα ≤ s.fr.A T₂) (hne : Aα ≠ ⊥) :
    (Nat.card (Subgroup.centralizer (Aα : Set G))).factorization 2 = 2 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set C := Subgroup.centralizer (Aα : Set G)
  have hVC : s.fr.V T₂ ≤ C :=
    Subgroup.le_centralizer_iff.mpr (hAα.trans (s.A_le_centralizer_V T₂))
  have hVS := s.fr.V_le_S hT₂
  have hV2 : IsPGroup 2 ((s.fr.V T₂).subgroupOf C) :=
    (s.fr.S.isPGroup.to_le hVS).of_equiv (Subgroup.subgroupOfEquivOfLe hVC).symm
  obtain ⟨P, hP⟩ := hV2.exists_le_sylow
  set P' := (P : Subgroup C).map C.subtype
  have hP'C : P' ≤ C := Subgroup.map_subtype_le _
  have hP'2 : IsPGroup 2 P' := P.isPGroup.map _
  have hVP' : s.fr.V T₂ ≤ P' := fun v hv => ⟨⟨v, hVC hv⟩, hP hv, rfl⟩
  have hP'card : Nat.card P' = 4 := by
    apply le_antisymm
    · by_contra hgt
      push Not at hgt
      have h8 := s.card_le_eight hP'2
      obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP'2
      have hk3 : k = 3 := by
        have h1 : 4 < 2 ^ k := hk ▸ hgt
        have h2' : 2 ^ k ≤ 8 := hk ▸ h8
        have hk' : k ≤ 3 := by
          by_contra h
          push Not at h
          have := Nat.pow_le_pow_right (by norm_num : 1 ≤ 2) h
          omega
        interval_cases k <;> omega
      subst hk3
      have hP'syl : Nat.card P' = 2 ^ (Nat.card G).factorization 2 := by
        rw [hk, ← Sylow.card_eq_multiplicity s.fr.S, s.fr.card_S]
        norm_num
      have hab := s.isMulCommutative_of_isPGroup hP'2
      have hP'CV : P' ≤ Subgroup.centralizer (s.fr.V T₂ : Set G) := fun y hy =>
        Subgroup.mem_centralizer_iff.mpr fun v hv =>
          congrArg Subtype.val (hab.is_comm.comm ⟨v, hVP' hv⟩ ⟨y, hy⟩)
      have hSCV : (s.fr.S : Subgroup G) ≤ Subgroup.centralizer (s.fr.V T₂ : Set G) := fun y hy =>
        Subgroup.mem_centralizer_iff.mpr fun v hv => s.fr.comm_of_mem_S (hVS hv) hy
      obtain ⟨l, hl, hlP⟩ := exists_conj_le_of_sylow s.fr.S (Sylow.ofCard P' hP'syl) hSCV
        (by rw [Sylow.coe_ofCard]; exact hP'CV)
      rw [Sylow.coe_ofCard] at hlP
      have hlN := s.normalizer_V_le hp hT₂ h2 hAα (Subgroup.centralizer_le_normalizer _ hl)
      have hmap : P'.map (MulAut.conj l).toMonoidHom = (s.fr.S : Subgroup G) := by
        refine Subgroup.eq_of_le_of_card_ge (fun x hx => ?_) ?_
        · obtain ⟨y, hy, rfl⟩ := hx
          exact hlP y hy
        · rw [Subgroup.card_map_of_injective (f := (MulAut.conj l).toMonoidHom)
            (MulAut.conj l).injective, hk, s.fr.card_S]
          norm_num
      obtain ⟨τ, hτS, hτV⟩ : ∃ τ ∈ (s.fr.S : Subgroup G), τ ∉ s.fr.V T₂ := by
        by_contra hcon
        push Not at hcon
        have := Subgroup.card_le_of_le (fun x hx => hcon x hx : (s.fr.S : Subgroup G) ≤ s.fr.V T₂)
        rw [s.fr.card_S, s.fr.card_V hT₂ h2] at this
        omega
      apply s.not_le_centralizer hT₂ h2 hAα hne hτS hτV
      rw [← hmap] at hτS
      obtain ⟨y, hy, rfl⟩ := hτS
      rw [Subgroup.mem_centralizer_iff]
      intro a ha
      have ha' : l⁻¹ * a * l⁻¹⁻¹ ∈ Aα :=
        (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hlN) a).mp ha
      have hya := Subgroup.mem_centralizer_iff.mp (hP'C hy) _ ha'
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      calc a * (l * y * l⁻¹) = l * ((l⁻¹ * a * l⁻¹⁻¹) * y) * l⁻¹ := by group
        _ = l * (y * (l⁻¹ * a * l⁻¹⁻¹)) * l⁻¹ := by rw [hya]
        _ = l * y * l⁻¹ * a := by group
    · rw [← s.fr.card_V hT₂ h2]
      exact Subgroup.card_le_of_le hVP'
  have hPcard : Nat.card (P : Subgroup C) = 4 := by
    rw [← hP'card, Subgroup.card_map_of_injective C.subtype_injective]
  have := Sylow.card_eq_multiplicity P
  rw [hPcard, show (4 : ℕ) = 2 ^ 2 by norm_num] at this
  exact (Nat.pow_right_injective (le_refl 2) this).symm

theorem A_le_centralizer_of_le
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2)
    {Aα : Subgroup G} (hAα : Aα ≤ s.fr.A T₂) :
    s.fr.A T₂ ≤ Subgroup.centralizer (Aα : Set G) := by
  have hcyc := s.isCyclic_A hp hT₂ h2
  intro x hx
  rw [Subgroup.mem_centralizer_iff]
  intro a ha
  exact congrArg Subtype.val
    ((IsCyclic.isMulCommutative (α := s.fr.A T₂)).is_comm.comm ⟨a, hAα ha⟩ ⟨x, hx⟩)

theorem normalizer_eq_of
    (h42 : S_lemma_4_2) (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T)
    (h2 : orderOf T₂ = 2) {Aα : Subgroup G} (hAα : Aα ≤ s.fr.A T₂) (hne : Aα ≠ ⊥) :
    Subgroup.normalizer (Aα : Set G) = Subgroup.normalizer (s.fr.V T₂ : Set G) := by
  refine le_antisymm (fun y hy => ?_) (s.normalizer_V_le hp hT₂ h2 hAα)
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hAC := s.A_le_centralizer_of_le hp hT₂ h2 hAα
  have hVC : s.fr.V T₂ ≤ Subgroup.centralizer (Aα : Set G) :=
    Subgroup.le_centralizer_iff.mpr (hAα.trans (s.A_le_centralizer_V T₂))
  have hfac := s.factorization_centralizer hp hT₂ h2 hAα hne
  have hn := h42 G s hp hT₂ h2 _ (sup_le hAC hVC) hfac
  refine mem_normalizer_of_normal_sylow hVC hn (s.fr.S.isPGroup.to_le (s.fr.V_le_S hT₂)) ?_
    (normalizer_le_normalizer_centralizer _ hy)
  rw [hfac, s.fr.card_V hT₂ h2]
  norm_num

theorem V_A_E_le_centralizer
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2)
    {Aα : Subgroup G} (hAα : Aα ≤ s.fr.A₀ T₂) :
    s.fr.V T₂ ⊔ s.fr.A T₂ ⊔ s.fr.E ≤ Subgroup.centralizer (Aα : Set G) := by
  have hAα' : Aα ≤ s.fr.A T₂ := hAα.trans inf_le_left
  refine sup_le (sup_le ?_ (s.A_le_centralizer_of_le hp hT₂ h2 hAα')) ?_
  · exact Subgroup.le_centralizer_iff.mpr (hAα'.trans (s.A_le_centralizer_V T₂))
  · exact Subgroup.le_centralizer_iff.mpr (hAα.trans inf_le_right)

theorem exists_mem_S_not_mem_V (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2) :
    ∃ τ ∈ (s.fr.S : Subgroup G), τ ∉ s.fr.V T₂ := by
  by_contra hcon
  push Not at hcon
  have := Subgroup.card_le_of_le (fun x hx => hcon x hx : (s.fr.S : Subgroup G) ≤ s.fr.V T₂)
  rw [s.fr.card_S, s.fr.card_V hT₂ h2] at this
  omega

theorem card_normalizer_V
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2)
    {Aα : Subgroup G} (hAα : Aα ≤ s.fr.A₀ T₂) (hne : Aα ≠ ⊥) :
    Nat.card (Subgroup.normalizer (s.fr.V T₂ : Set G)) =
      6 * Nat.card (s.fr.V T₂ ⊔ s.fr.A T₂ ⊔ s.fr.E : Subgroup G) := by
  have hAα' : Aα ≤ s.fr.A T₂ := hAα.trans inf_le_left
  obtain ⟨U, hU3, hNV, -, hUV, hT₁2, hC, -, hS⟩ := prop_4_3_ab G s.toHyp s.fr hp s.hidx hT₂ h2
  generalize hT₁ : (s.fr.S : Subgroup G) ⊓ Subgroup.centralizer (U : Set G) = T₁ at hT₁2 hC hS
  have hT₁S : T₁ ≤ (s.fr.S : Subgroup G) := hT₁ ▸ inf_le_left
  have hXC := s.V_A_E_le_centralizer hp hT₂ h2 hAα
  generalize hX : s.fr.V T₂ ⊔ s.fr.A T₂ ⊔ s.fr.E = X at hXC ⊢
  have hCV : Subgroup.centralizer (s.fr.V T₂ : Set G) = X ⊔ T₁ := hX ▸ sup_aux3 hC.1
  have hSN : (s.fr.S : Subgroup G) ≤ Subgroup.normalizer (X : Set G) := fun y hy => by
    rw [← hX]
    refine mem_normalizer_sup (mem_normalizer_sup ?_ ?_) ?_
    · refine JT.mem_normalizer_of_conj_mem fun v hv => ?_
      rw [s.fr.comm_of_mem_S hy (s.fr.V_le_S hT₂ hv), mul_inv_cancel_right]
      exact hv
    · exact JT.mem_normalizer_of_conj_mem fun x hx => s.fr.S_conj_mem_A hy hx hT₂
    · refine JT.mem_normalizer_of_conj_mem fun e he => ?_
      rw [Subgroup.mem_centralizer_iff.mp (s.fr.E_le_CS he) y hy, mul_inv_cancel_right]
      exact he
  have hXT : X ⊓ T₁ = ⊥ := by
    rw [eq_bot_iff]
    rintro x ⟨hxX, hxT⟩
    by_contra hx1
    have hxV : x ∈ s.fr.V T₂ := by
      by_contra hxV
      exact s.not_le_centralizer hT₂ h2 hAα' hne (hT₁S hxT) hxV (hXC hxX)
    have : x ∈ s.fr.V T₂ ⊓ T₁ := ⟨hxV, hxT⟩
    rw [disjoint_iff.mp hS.2.1] at this
    exact hx1 this
  have hc1 := card_sup_mul_card_inf_of_le_normalizer (hT₁S.trans hSN)
  rw [hXT, Subgroup.card_bot, mul_one, hT₁2, ← hCV] at hc1
  have hUNV : U ≤ Subgroup.normalizer (s.fr.V T₂ : Set G) := by rw [hNV]; exact le_sup_left
  have hUN := hUNV.trans (normalizer_le_normalizer_centralizer _)
  have hc2 := card_sup_mul_card_inf_of_le_normalizer hUN
  have hinf : Nat.card (Subgroup.centralizer (s.fr.V T₂ : Set G) ⊓ U : Subgroup G) = 1 := by
    have hdvd : Nat.card (Subgroup.centralizer (s.fr.V T₂ : Set G) ⊓ U : Subgroup G) ∣ 3 :=
      hU3 ▸ Subgroup.card_dvd_of_le inf_le_right
    rcases (Nat.dvd_prime Nat.prime_three).mp hdvd with h | h
    · exact h
    · exfalso
      have heq : Subgroup.centralizer (s.fr.V T₂ : Set G) ⊓ U = U :=
        Subgroup.eq_of_le_of_card_ge inf_le_right (by rw [h, hU3])
      have hUC : U ≤ Subgroup.centralizer (s.fr.V T₂ : Set G) := by
        rw [← heq]
        exact inf_le_left
      have hbot : ⁅U, s.fr.V T₂⁆ = ⊥ := Subgroup.commutator_eq_bot_iff_le_centralizer.mpr hUC
      rw [hUV] at hbot
      have hc := s.fr.card_V hT₂ h2
      rw [hbot, Subgroup.card_bot] at hc
      omega
  rw [hinf, mul_one, hU3, sup_comm, ← hNV, hc1] at hc2
  rw [hc2]
  ring

theorem centralizer_eq_and_index
    (h42 : S_lemma_4_2) (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T)
    (h2 : orderOf T₂ = 2) {Aα : Subgroup G} (hAα : Aα ≤ s.fr.A₀ T₂) (hne : Aα ≠ ⊥)
    (h3 : ∃ y ∈ Subgroup.normalizer (Aα : Set G), y ∉ Subgroup.centralizer (Aα : Set G) ∧
      y ^ 3 = 1) :
    Subgroup.centralizer (Aα : Set G) = s.fr.V T₂ ⊔ s.fr.A T₂ ⊔ s.fr.E ∧
      ((Subgroup.centralizer (Aα : Set G)).subgroupOf
        (Subgroup.normalizer (Aα : Set G))).index = 6 := by
  have hAα' : Aα ≤ s.fr.A T₂ := hAα.trans inf_le_left
  have hN := s.normalizer_eq_of h42 hp hT₂ h2 hAα' hne
  have hcard := s.card_normalizer_V hp hT₂ h2 hAα hne
  have hXC := s.V_A_E_le_centralizer hp hT₂ h2 hAα
  have hCN : Subgroup.centralizer (Aα : Set G) ≤ Subgroup.normalizer (Aα : Set G) :=
    Subgroup.centralizer_le_normalizer _
  have hCnorm : Subgroup.normalizer (Aα : Set G) ≤
      Subgroup.normalizer (Subgroup.centralizer (Aα : Set G) : Set G) :=
    normalizer_le_normalizer_centralizer _
  obtain ⟨τ, hτS, hτV⟩ := s.exists_mem_S_not_mem_V hT₂ h2
  have hτN : τ ∈ Subgroup.normalizer (Aα : Set G) := by
    rw [hN]
    exact Subgroup.centralizer_le_normalizer _ (Subgroup.mem_centralizer_iff.mpr fun v hv =>
      s.fr.comm_of_mem_S (s.fr.V_le_S hT₂ hv) hτS)
  have h2i := prime_dvd_index_of_mem hCN hτN (s.not_le_centralizer hT₂ h2 hAα' hne hτS hτV)
    (hCnorm hτN) Nat.prime_two (by rw [pow_two]; exact s.fr.mul_self_of_mem_S hτS)
  obtain ⟨y, hyN, hyC, hy3⟩ := h3
  have h3i := prime_dvd_index_of_mem hCN hyN hyC (hCnorm hyN) Nat.prime_three hy3
  have h6 : 6 ∣ ((Subgroup.centralizer (Aα : Set G)).subgroupOf
      (Subgroup.normalizer (Aα : Set G))).index :=
    Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num) h2i h3i
  have hi := Subgroup.relIndex_mul_card (H := Subgroup.centralizer (Aα : Set G))
    (K := Subgroup.normalizer (Aα : Set G))
  rw [inf_eq_left.mpr hCN] at hi
  have hNcard : Nat.card (Subgroup.normalizer (Aα : Set G)) =
      6 * Nat.card (s.fr.V T₂ ⊔ s.fr.A T₂ ⊔ s.fr.E : Subgroup G) := by rw [hN]; exact hcard
  obtain ⟨k, hk⟩ := Subgroup.card_dvd_of_le hXC
  obtain ⟨j, hj⟩ := h6
  change ((Subgroup.centralizer (Aα : Set G)).subgroupOf _).index * _ = _ at hi
  rw [hNcard, hk, hj] at hi
  have hXpos : 0 < Nat.card (s.fr.V T₂ ⊔ s.fr.A T₂ ⊔ s.fr.E : Subgroup G) := Nat.card_pos
  have hjk : j * k = 1 := by
    have : 6 * (j * k) * Nat.card (s.fr.V T₂ ⊔ s.fr.A T₂ ⊔ s.fr.E : Subgroup G) =
        6 * 1 * Nat.card (s.fr.V T₂ ⊔ s.fr.A T₂ ⊔ s.fr.E : Subgroup G) := by
      rw [← hi]; ring
    have := Nat.eq_of_mul_eq_mul_right hXpos this
    omega
  have hk1 : k = 1 := Nat.dvd_one.mp (Dvd.intro_left j hjk)
  have hj1 : j = 1 := Nat.dvd_one.mp (Dvd.intro k hjk)
  refine ⟨(Subgroup.eq_of_le_of_card_ge hXC (by rw [hk, hk1, mul_one])).symm, ?_⟩
  rw [hj, hj1]

end Std

end CFSG.Walter.W67
