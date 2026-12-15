/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section4/Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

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
public import CFSG.CharacterTheory.Semidihedral.Subgroups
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
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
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
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.JRFacts
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.Lemma22
public import CFSG.Walter.W67.PSL2Aux
public import CFSG.Walter.W67.Statements
public import CFSG.Walter.W67.W1Basic
public import CFSG.Walter.W67.W2Lemma26A
public import CFSG.Walter.W67.W2Lemma26B
public import CFSG.Walter.W67.W2Local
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
theorem ne_one_of_orderOf_eq_two {x : G} (h2 : orderOf x = 2) : x ≠ 1 := fun h1 => by
  rw [h1, orderOf_one] at h2
  omega

theorem conj_mem_oddPart_of_mem_normalizer {Y : Subgroup G} {y x : G}
    (hy : y ∈ Subgroup.normalizer (Y : Set G)) (hx : x ∈ oddPart Y) :
    y * x * y⁻¹ ∈ oddPart Y := by
  set W := (oddPart Y).map (MulAut.conj y).toMonoidHom
  have hWY : W ≤ Y := by
    rintro _ ⟨w, hw, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp hy w).mp (oddPart_le Y hw)
  have hWn : (W.subgroupOf Y).Normal := by
    refine ⟨fun w hw z => ?_⟩
    rw [Subgroup.mem_subgroupOf] at hw ⊢
    obtain ⟨o, ho, ho'⟩ := hw
    have hzY : y⁻¹ * (z : G) * y ∈ Y := by
      have := (Subgroup.mem_normalizer_iff.mp hy (y⁻¹ * (z : G) * y)).mpr
      apply this
      simp [mul_assoc]
    have h1 := conj_mem_oddPart hzY ho
    refine ⟨_, h1, ?_⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at ho' ⊢
    rw [Subgroup.coe_mul, Subgroup.coe_mul, Subgroup.coe_inv, ← ho']
    group
  have hWodd : Nat.Coprime 2 (Nat.card (W.subgroupOf Y)) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hWY).toEquiv,
      Subgroup.card_map_of_injective (MulAut.conj y).injective]
    exact coprime_card_oddPart Y
  have hle : W.subgroupOf Y ≤ CFSG.pPrimeCore 2 Y := le_sSup ⟨hWn, hWodd⟩
  have hxW : y * x * y⁻¹ ∈ W := ⟨x, hx, rfl⟩
  exact ⟨⟨_, hWY hxW⟩, hle hxW, rfl⟩

omit [Finite G] in
theorem exists_zpow_conj_eq_of_three {V : Subgroup G} (hV : IsKleinFour V) {z : G}
    (hz3 : orderOf z = 3) (hzN : z ∈ Subgroup.normalizer (V : Set G))
    (hzC : z ∉ Subgroup.centralizer (V : Set G)) {s t : G} (hs : s ∈ V) (hs1 : s ≠ 1)
    (ht : t ∈ V) (ht1 : t ≠ 1) : ∃ i : ℕ, z ^ i * t * (z ^ i)⁻¹ = s := by
  have hfix : ∀ v ∈ V, z * v * z⁻¹ = v → v = 1 := fun v hv =>
    JT.eq_one_of_conj_eq_of_orderOf_eq_three hV hz3 hzN hzC hv
  have hconj : ∀ v ∈ V, z * v * z⁻¹ ∈ V := fun v hv =>
    (Subgroup.mem_normalizer_iff.mp hzN v).mp hv
  have hz3' : z ^ 3 = 1 := by rw [← hz3, pow_orderOf_eq_one]
  set t' := z * t * z⁻¹
  set t'' := z ^ 2 * t * (z ^ 2)⁻¹
  have ht'V : t' ∈ V := hconj t ht
  have ht''V : t'' ∈ V := by
    have : t'' = z * t' * z⁻¹ := by simp only [t'', t', pow_two]; group
    rw [this]
    exact hconj _ ht'V
  have ht'1 : t' ≠ 1 := fun h1 => ht1 (by
    have := congrArg (fun x => z⁻¹ * x * z) h1
    simpa [t', mul_assoc] using this)
  have ht't : t' ≠ t := fun h1 => ht1 (hfix t ht h1)
  have ht''1 : t'' ≠ 1 := fun h1 => ht1 (by
    have := congrArg (fun x => (z ^ 2)⁻¹ * x * z ^ 2) h1
    simpa [t'', mul_assoc] using this)
  have ht''t : t'' ≠ t := by
    intro h1
    apply ht't
    have h2 : z ^ 4 * t * (z ^ 4)⁻¹ = t := by
      calc z ^ 4 * t * (z ^ 4)⁻¹ = z ^ 2 * t'' * (z ^ 2)⁻¹ := by simp only [t'']; group
        _ = t := by rw [h1]; exact h1
    have hz4 : z ^ 4 = z := by
      rw [show 4 = 3 + 1 by norm_num, pow_succ, hz3', one_mul]
    rw [hz4] at h2
    exact h2
  have ht''t' : t'' ≠ t' := by
    intro h1
    apply ht't
    have := congrArg (fun x => z⁻¹ * x * z) h1
    simp only [t'', t'] at this
    calc z * t * z⁻¹ = z⁻¹ * (z ^ 2 * t * (z ^ 2)⁻¹) * z := by group
      _ = z⁻¹ * (z * t * z⁻¹) * z := this
      _ = t := by group
  by_cases hst : s = t
  · exact ⟨0, by rw [hst]; group⟩
  by_cases hst' : s = t'
  · exact ⟨1, by rw [hst', pow_one]⟩
  refine ⟨2, ?_⟩
  have : IsKleinFour V := hV
  have e1 := IsKleinFour.eq_mul_of_ne_all (G := V) (x := ⟨t, ht⟩) (y := ⟨t', ht'V⟩)
    (z := ⟨s, hs⟩) (fun h => ht1 (congrArg Subtype.val h)) (fun h => ht'1 (congrArg Subtype.val h))
    (fun h => ht't (congrArg Subtype.val h).symm) (fun h => hs1 (congrArg Subtype.val h))
    (fun h => hst (congrArg Subtype.val h)) (fun h => hst' (congrArg Subtype.val h))
  have e2 := IsKleinFour.eq_mul_of_ne_all (G := V) (x := ⟨t, ht⟩) (y := ⟨t', ht'V⟩)
    (z := ⟨t'', ht''V⟩) (fun h => ht1 (congrArg Subtype.val h))
    (fun h => ht'1 (congrArg Subtype.val h)) (fun h => ht't (congrArg Subtype.val h).symm)
    (fun h => ht''1 (congrArg Subtype.val h)) (fun h => ht''t (congrArg Subtype.val h))
    (fun h => ht''t' (congrArg Subtype.val h))
  have := congrArg Subtype.val (e2.trans e1.symm)
  exact this

omit [Finite G] in
theorem le_commutator_of_orderOf_three' {V W₁ W₂ : Subgroup G} (hV : IsKleinFour V)
    (hVW : V ≤ W₂) {z : G} (hzW : z ∈ W₁) (hz3 : orderOf z = 3)
    (hzN : z ∈ Subgroup.normalizer (V : Set G)) (hzC : z ∉ Subgroup.centralizer (V : Set G)) :
    V ≤ ⁅W₁, W₂⁆ := by
  have : Finite V := by
    have := hV.card_four
    exact Nat.finite_of_card_ne_zero (by omega)
  set c : V → V := fun t => ⟨z * t * z⁻¹ * (t : G)⁻¹, V.mul_mem
    ((Subgroup.mem_normalizer_iff.mp hzN t).mp t.2) (V.inv_mem t.2)⟩ with hc
  have hcinj : Function.Injective c := by
    intro s t hst
    have h1 : z * s * z⁻¹ * (s : G)⁻¹ = z * t * z⁻¹ * (t : G)⁻¹ := congrArg Subtype.val hst
    have hfix : z * ((t : G)⁻¹ * s) * z⁻¹ = (t : G)⁻¹ * s := by
      have hab := hV.isMulCommutative
      have hts : (s : G)⁻¹ * (t : G) = (t : G) * (s : G)⁻¹ :=
        congrArg Subtype.val (hab.is_comm.comm (s⁻¹) t)
      calc z * ((t : G)⁻¹ * s) * z⁻¹ = (z * t * z⁻¹)⁻¹ * (z * s * z⁻¹) := by group
        _ = (z * t * z⁻¹ * (t : G)⁻¹ * t)⁻¹ * (z * s * z⁻¹ * (s : G)⁻¹ * s) := by group
        _ = (z * s * z⁻¹ * (s : G)⁻¹ * t)⁻¹ * (z * s * z⁻¹ * (s : G)⁻¹ * s) := by rw [h1]
        _ = (t : G)⁻¹ * s := by group
    have := JT.eq_one_of_conj_eq_of_orderOf_eq_three hV hz3 hzN hzC
      (V.mul_mem (V.inv_mem t.2) s.2) hfix
    exact Subtype.ext (inv_mul_eq_one.mp this).symm
  have hcsurj := Finite.injective_iff_surjective.mp hcinj
  intro t ht
  obtain ⟨s, hs⟩ := hcsurj ⟨t, ht⟩
  have := congrArg Subtype.val hs
  change z * s * z⁻¹ * (s : G)⁻¹ = t at this
  rw [← this]
  exact Subgroup.commutator_mem_commutator hzW (hVW s.2)

namespace Frame

variable {h : Hyp G} (fr : Frame h)

theorem exists_three_E :
    ∃ u ∈ h.K, orderOf u = 3 ∧ u ∈ Subgroup.normalizer (fr.T : Set G) ∧
    u ∈ Subgroup.centralizer (fr.E : Set G) ∧ u ∉ Subgroup.centralizer (fr.T : Set G) := by
  obtain ⟨e', P₀, hT⟩ := fr.exists_coords
  obtain ⟨y, hy3, hyN, hyfix⟩ :=
    PSL2Sub.exists_fixed_three e' h.odd_p hT h.mod_eight
  set u := psl2Emb e' y with hu
  have huK : u ∈ h.K := PSL2Sub.emb_mem e' y
  have hu3 : orderOf u = 3 := by
    rw [hu, orderOf_injective _ (PSL2Sub.emb_injective e'), hy3]
  refine ⟨u, huK, hu3, hyN, ?_, fun huC => ?_⟩
  · rw [Subgroup.mem_centralizer_iff]
    intro x hx
    obtain ⟨σ, hσ⟩ := fr.conj_eq_fieldAut hT hx
    have := hσ y
    rw [hyfix σ] at this
    calc x * u = (x * u * x⁻¹) * x := by group
      _ = u * x := by rw [show x * u * x⁻¹ = u from this]
  · have : u ∈ h.K ⊓ Subgroup.centralizer (fr.T : Set G) := ⟨huK, huC⟩
    rw [PSL2Sub.inf_centralizer_eq h.iso h.odd_p h.f_pos fr.T_le_K fr.isKleinFour_T] at this
    have h4 : orderOf u ∣ 4 := fr.card_T ▸ Subgroup.orderOf_dvd_natCard _ this
    rw [hu3] at h4
    omega

theorem mem_normalizer_S_of_K {u : G} (huK : u ∈ h.K)
    (huN : u ∈ Subgroup.normalizer (fr.T : Set G)) :
    u ∈ Subgroup.normalizer ((fr.S : Subgroup G) : Set G) := by
  have : u ∈ h.H ⊓ Subgroup.normalizer (fr.T : Set G) := ⟨h.K_le_H huK, huN⟩
  rw [← fr.normalizer_S_inf_H] at this
  exact this.1

variable {T₂ : G}

theorem T₂_mem_S (hT₂ : T₂ ∈ fr.T) : T₂ ∈ (fr.S : Subgroup G) := fr.T_le_S hT₂

theorem V_eq : fr.V T₂ = Subgroup.zpowers h.J ⊔ Subgroup.zpowers T₂ := by
  rw [Frame.V, Subgroup.zpowers_eq_closure, Subgroup.zpowers_eq_closure, ← Subgroup.closure_union,
    Set.singleton_union]

theorem J_mem_V : h.J ∈ fr.V T₂ := Subgroup.subset_closure (Set.mem_insert _ _)

theorem T₂_mem_V : T₂ ∈ fr.V T₂ := Subgroup.subset_closure (Set.mem_insert_of_mem _ rfl)

theorem V_le_S (hT₂ : T₂ ∈ fr.T) : fr.V T₂ ≤ (fr.S : Subgroup G) := by
  rw [Frame.V, Subgroup.closure_le]
  rintro x (rfl | rfl)
  · exact fr.J_mem
  · exact fr.T₂_mem_S hT₂

theorem centralizer_V : Subgroup.centralizer (fr.V T₂ : Set G) =
    h.H ⊓ Subgroup.centralizer ({T₂} : Set G) := by
  ext x
  rw [Frame.V, Subgroup.centralizer_closure, Subgroup.mem_inf, Subgroup.mem_centralizer_iff,
    Subgroup.mem_centralizer_iff, Subgroup.mem_centralizer_iff]
  constructor
  · intro hx
    refine ⟨fun g hg => hx g ?_, fun g hg => hx g ?_⟩
    · rw [Set.mem_singleton_iff] at hg
      rw [hg]
      exact Set.mem_insert _ _
    · rw [Set.mem_singleton_iff] at hg
      rw [hg]
      exact Set.mem_insert_of_mem _ rfl
  · rintro ⟨h1, h2⟩ g hg
    rcases hg with rfl | hg
    · exact h1 _ rfl
    · exact h2 g hg

theorem mem_V_iff {v : G} (hT₂ : T₂ ∈ fr.T) :
    v ∈ fr.V T₂ ↔ ∃ a ∈ Subgroup.zpowers h.J, ∃ b ∈ Subgroup.zpowers T₂, a * b = v := by
  have hN : Subgroup.zpowers T₂ ≤ Subgroup.normalizer (Subgroup.zpowers h.J : Set G) := by
    refine le_trans ?_ (Subgroup.centralizer_le_normalizer _)
    rw [Subgroup.zpowers_le, Subgroup.mem_centralizer_iff]
    intro j hj
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hj
    exact (Commute.zpow_left (fr.comm_of_mem_S fr.J_mem (fr.T₂_mem_S hT₂)) n).eq
  rw [fr.V_eq]
  exact mem_sup_iff_of_le_normalizer hN

theorem V_inf_K (hT₂ : T₂ ∈ fr.T) {v : G} (hv : v ∈ fr.V T₂) (hvK : v ∈ h.K) :
    v ∈ Subgroup.zpowers T₂ := by
  obtain ⟨a, ha, b, hb, rfl⟩ := (fr.mem_V_iff hT₂).mp hv
  rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J ha with rfl | rfl
  · rwa [one_mul]
  · exfalso
    apply h.J_not_mem_K
    have hbK : b ∈ h.K := (Subgroup.zpowers_le.mpr hT₂.2) hb
    have : h.J = h.J * b * b⁻¹ := by group
    rw [this]
    exact h.K.mul_mem hvK (h.K.inv_mem hbK)

theorem card_V (hT₂ : T₂ ∈ fr.T) (h2 : orderOf T₂ = 2) : Nat.card (fr.V T₂) = 4 := by
  have hc : ∀ x ∈ Subgroup.zpowers h.J, ∀ y ∈ Subgroup.zpowers T₂, x * y = y * x := by
    intro x hx y hy
    exact fr.comm_of_mem_S ((Subgroup.zpowers_le.mpr fr.J_mem) hx)
      ((Subgroup.zpowers_le.mpr (fr.T₂_mem_S hT₂)) hy)
  have hd : Subgroup.zpowers h.J ⊓ Subgroup.zpowers T₂ = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hx.1 with h1 | h1
    · exact h1
    · exact absurd ((Subgroup.zpowers_le.mpr hT₂.2) (h1 ▸ hx.2)) h.J_not_mem_K
  obtain ⟨hcard, -⟩ := card_sup_mul_card_inf_of_commute _ _ hc
  rw [hd, Subgroup.card_bot, mul_one, h.card_zpowers_J, Nat.card_zpowers, h2] at hcard
  rw [fr.V_eq]
  exact hcard

theorem isKleinFour_V (hT₂ : T₂ ∈ fr.T) (h2 : orderOf T₂ = 2) : IsKleinFour (fr.V T₂) := by
  have hsq : ∀ v : fr.V T₂, v ^ 2 = 1 := fun v => by
    apply Subtype.ext
    rw [Subgroup.coe_pow, pow_two, Subgroup.coe_one]
    exact fr.mul_self_of_mem_S (fr.V_le_S hT₂ v.2)
  have hdvd : Monoid.exponent (fr.V T₂) ∣ 2 := Monoid.exponent_dvd_of_forall_pow_eq_one hsq
  have hne : Monoid.exponent (fr.V T₂) ≠ 1 := by
    intro h1
    have := Monoid.pow_exponent_eq_one (⟨h.J, fr.J_mem_V⟩ : fr.V T₂)
    rw [h1, pow_one] at this
    exact h.J_ne_one (congrArg Subtype.val this)
  refine ⟨fr.card_V hT₂ h2, ?_⟩
  rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h1 | h1
  · exact absurd h1 hne
  · exact h1

theorem A_le (T₂ : G) : fr.A T₂ ≤ h.K ⊓ Subgroup.centralizer ({T₂} : Set G) := oddPart_le _

theorem odd_card_A (T₂ : G) : Odd (Nat.card (fr.A T₂)) := odd_card_oddPart _

theorem A_inf_T (T₂ : G) : fr.A T₂ ⊓ fr.T = ⊥ := by
  rw [eq_bot_iff]
  intro x hx
  exact eq_one_of_odd_of_isPGroup fr.isPGroup_T hx.2 (odd_orderOf_of_mem_oddPart hx.1)

theorem T_le_centralizer_T₂ (hT₂ : T₂ ∈ fr.T) :
    fr.T ≤ h.K ⊓ Subgroup.centralizer ({T₂} : Set G) := fun _ ht =>
  ⟨ht.2, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (fr.comm_of_mem_S (fr.T_le_S ht)
    (fr.T₂_mem_S hT₂))⟩

theorem mem_T_of_normalizer_T
    (hT₂ : T₂ ∈ fr.T) (h2 : orderOf T₂ = 2) {n : G}
    (hnK : n ∈ h.K) (hnT₂ : n * T₂ = T₂ * n)
    (hnN : n ∈ Subgroup.normalizer (fr.T : Set G)) : n ∈ fr.T := by
  have : IsKleinFour fr.T := fr.isKleinFour_T
  have hT₂1 := ne_one_of_orderOf_eq_two h2
  have hnT : ∀ t ∈ fr.T, n * t * n⁻¹ ∈ fr.T := fun t ht =>
    (Subgroup.mem_normalizer_iff.mp hnN t).mp ht
  have hn2 : n ^ 2 ∈ fr.T := by
    have hC : n ^ 2 ∈ h.K ⊓ Subgroup.centralizer (fr.T : Set G) := by
      refine ⟨h.K.pow_mem hnK 2, Subgroup.mem_centralizer_iff.mpr fun t ht => ?_⟩
      have hfix : n * T₂ * n⁻¹ = T₂ := by rw [hnT₂, mul_inv_cancel_right]
      have key : n ^ 2 * t * (n ^ 2)⁻¹ = t := by
        by_cases ht1 : t = 1
        · rw [ht1]; group
        by_cases htT₂ : t = T₂
        · rw [htT₂, pow_two]
          calc n * n * T₂ * (n * n)⁻¹ = n * (n * T₂ * n⁻¹) * n⁻¹ := by group
            _ = T₂ := by rw [hfix, hfix]
        have hnt := hnT t ht
        have hnt1 : n * t * n⁻¹ ≠ 1 := fun h1 => ht1 (by
          have := congrArg (fun x => n⁻¹ * x * n) h1
          simpa [mul_assoc] using this)
        have hntT₂ : n * t * n⁻¹ ≠ T₂ := fun h1 => htT₂ (by
          rw [← hfix] at h1
          have := congrArg (fun x => n⁻¹ * x * n) h1
          simpa [mul_assoc] using this)
        by_cases hntt : n * t * n⁻¹ = t
        · rw [pow_two]
          calc n * n * t * (n * n)⁻¹ = n * (n * t * n⁻¹) * n⁻¹ := by group
            _ = t := by rw [hntt, hntt]
        · have e1 := IsKleinFour.eq_mul_of_ne_all (G := fr.T) (x := ⟨t, ht⟩) (y := ⟨T₂, hT₂⟩)
            (z := ⟨_, hnt⟩) (fun h => ht1 (congrArg Subtype.val h))
            (fun h => hT₂1 (congrArg Subtype.val h)) (fun h => htT₂ (congrArg Subtype.val h))
            (fun h => hnt1 (congrArg Subtype.val h)) (fun h => hntt (congrArg Subtype.val h))
            (fun h => hntT₂ (congrArg Subtype.val h))
          have e1' : n * t * n⁻¹ = t * T₂ := congrArg Subtype.val e1
          have hTT : T₂ * T₂ = 1 := fr.mul_self_of_mem_S (fr.T₂_mem_S hT₂)
          rw [pow_two]
          calc n * n * t * (n * n)⁻¹ = n * (n * t * n⁻¹) * n⁻¹ := by group
            _ = n * (t * T₂) * n⁻¹ := by rw [e1']
            _ = (n * t * n⁻¹) * (n * T₂ * n⁻¹) := by group
            _ = t * T₂ * T₂ := by rw [e1', hfix]
            _ = t := by rw [mul_assoc, hTT, mul_one]
      calc t * n ^ 2 = (n ^ 2 * t * (n ^ 2)⁻¹) * n ^ 2 := by rw [key]
        _ = n ^ 2 * t := by group
    rwa [PSL2Sub.inf_centralizer_eq h.iso h.odd_p h.f_pos fr.T_le_K fr.isKleinFour_T] at hC
  have hn3 : n ^ 3 ∈ fr.T := by
    set Nk := h.K ⊓ Subgroup.normalizer (fr.T : Set G)
    have hTNk : fr.T ≤ Nk := le_inf fr.T_le_K Subgroup.le_normalizer
    have hn : (fr.T.subgroupOf Nk).Normal :=
      normal_subgroupOf_of_le_normalizer (fun x hx => hx.2)
    have hidx : (fr.T.subgroupOf Nk).index = 3 := by
      have h12 := PSL2Sub.card_inf_normalizer h.iso h.odd_p h.f_pos h.mod_eight fr.T_le_K
        fr.isKleinFour_T
      have h1 := Subgroup.relIndex_mul_card (H := fr.T) (K := Nk)
      rw [inf_eq_left.mpr hTNk, h12, fr.card_T] at h1
      change (fr.T.subgroupOf Nk).index * 4 = 12 at h1
      omega
    have := Subgroup.pow_index_mem (fr.T.subgroupOf Nk) (⟨n, hnK, hnN⟩ : Nk)
    rw [hidx] at this
    exact this
  have : n = n ^ 3 * (n ^ 2)⁻¹ := by group
  rw [this]
  exact fr.T.mul_mem hn3 (fr.T.inv_mem hn2)

theorem K_inf_centralizer_eq
    (hT₂ : T₂ ∈ fr.T) (h2 : orderOf T₂ = 2) :
    h.K ⊓ Subgroup.centralizer ({T₂} : Set G) = fr.T ⊔ fr.A T₂ := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set C₀ := h.K ⊓ Subgroup.centralizer ({T₂} : Set G)
  have hTC := fr.T_le_centralizer_T₂ hT₂
  refine le_antisymm ?_ (sup_le hTC (fr.A_le T₂))
  have hT2 : IsPGroup 2 (fr.T.subgroupOf C₀) :=
    fr.isPGroup_T.of_equiv (Subgroup.subgroupOfEquivOfLe hTC).symm
  obtain ⟨P, hP⟩ := hT2.exists_le_sylow
  have hPT : (P : Subgroup C₀) = fr.T.subgroupOf C₀ := by
    refine (Subgroup.eq_of_le_of_card_ge hP ?_).symm
    have hcT : Nat.card (fr.T.subgroupOf C₀) = 4 := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hTC).toEquiv, fr.card_T]
    rw [hcT]
    have h4 := PSL2Sub.card_dvd_four h.iso h.odd_p h.f_pos h.mod_eight
      ((Subgroup.map_subtype_le (P : Subgroup C₀)).trans inf_le_left) (P.isPGroup.map _)
    rw [Subgroup.card_map_of_injective C₀.subtype_injective] at h4
    exact Nat.le_of_dvd (by norm_num) h4
  have hN : Subgroup.normalizer ((P : Subgroup C₀) : Set C₀) ≤
      Subgroup.centralizer ((P : Subgroup C₀) : Set C₀) := by
    intro n hn
    have hnN : (n : G) ∈ Subgroup.normalizer (fr.T : Set G) :=
      JT.mem_normalizer_of_conj_mem fun t ht => by
        have := (Subgroup.mem_normalizer_iff.mp hn ⟨t, hTC ht⟩).mp (hPT ▸ ht)
        rw [hPT] at this
        exact this
    have hnT := fr.mem_T_of_normalizer_T hT₂ h2 n.2.1
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp n.2.2) hnN
    rw [Subgroup.mem_centralizer_iff]
    intro p hp
    rw [hPT] at hp
    exact Subtype.ext (fr.comm_of_mem_S (fr.T_le_S hp) (fr.T_le_S hnT))
  have hcomp := MonoidHom.ker_transferSylow_isComplement' P hN
  set N := (MonoidHom.transferSylow P hN).ker
  have hNodd : Nat.Coprime 2 (Nat.card N) :=
    (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr
      (MonoidHom.not_dvd_card_ker_transferSylow P hN)
  have hNn : N.Normal := MonoidHom.normal_ker _
  have hNO : N ≤ CFSG.pPrimeCore 2 C₀ := le_sSup ⟨hNn, hNodd⟩
  intro x hx
  have hxN : (⟨x, hx⟩ : C₀) ∈ N ⊔ (P : Subgroup C₀) := hcomp.sup_eq_top ▸ Subgroup.mem_top _
  obtain ⟨a, ha, b, hb, hab⟩ := (mem_sup_iff_of_le_normalizer
    (Subgroup.le_normalizer_of_normal (H := N))).mp hxN
  have hx' : x = (a : G) * (b : G) := by
    rw [← Subgroup.coe_mul, hab]
  rw [hx', sup_comm]
  refine Subgroup.mul_mem _ (Subgroup.mem_sup_left ⟨a, hNO ha, rfl⟩)
    (Subgroup.mem_sup_right ?_)
  rw [hPT] at hb
  exact hb

theorem conj_mem_A {y : G} (hyK : y ∈ Subgroup.normalizer (h.K : Set G))
    (hyT₂ : y * T₂ = T₂ * y) {x : G} (hx : x ∈ fr.A T₂) : y * x * y⁻¹ ∈ fr.A T₂ := by
  have hyC : y ∈ Subgroup.normalizer (Subgroup.centralizer ({T₂} : Set G) : Set G) :=
    Subgroup.le_normalizer (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hyT₂)
  exact conj_mem_oddPart_of_mem_normalizer
    (normalizer_inf_normalizer_le h.K _ ⟨hyK, hyC⟩) hx

omit [Finite G] in
theorem _root_.CFSG.Walter.W67.mem_kleinFour_cases {V : Subgroup G} (hV : IsKleinFour V)
    {a b : G} (ha : a ∈ V) (hb : b ∈ V) (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : a ≠ b) {x : G}
    (hx : x ∈ V) :
    x = 1 ∨ x = a ∨ x = b ∨ x = a * b := by
  have : IsKleinFour V := hV
  by_cases h1 : x = 1
  · exact Or.inl h1
  by_cases h2 : x = a
  · exact Or.inr (Or.inl h2)
  by_cases h3 : x = b
  · exact Or.inr (Or.inr (Or.inl h3))
  right; right; right
  have := IsKleinFour.eq_mul_of_ne_all (G := V) (x := ⟨a, ha⟩) (y := ⟨b, hb⟩) (z := ⟨x, hx⟩)
    (fun h => ha1 (congrArg Subtype.val h)) (fun h => hb1 (congrArg Subtype.val h))
    (fun h => hab (congrArg Subtype.val h)) (fun h => h1 (congrArg Subtype.val h))
    (fun h => h2 (congrArg Subtype.val h)) (fun h => h3 (congrArg Subtype.val h))
  exact congrArg Subtype.val this

theorem E_conj_mem_A {e : G} (he : e ∈ fr.E) {x : G} (hx : x ∈ fr.A T₂) (hT₂ : T₂ ∈ fr.T) :
    e * x * e⁻¹ ∈ fr.A T₂ :=
  fr.conj_mem_A (h.H_le_normalizer (fr.E_le_H he))
    (Subgroup.mem_centralizer_iff.mp (fr.E_le_CS he) T₂ (fr.T₂_mem_S hT₂)).symm hx

theorem S_conj_mem_A {s : G} (hs : s ∈ (fr.S : Subgroup G)) {x : G} (hx : x ∈ fr.A T₂)
    (hT₂ : T₂ ∈ fr.T) : s * x * s⁻¹ ∈ fr.A T₂ :=
  fr.conj_mem_A (h.H_le_normalizer (fr.S_le_H hs)) (fr.comm_of_mem_S hs (fr.T₂_mem_S hT₂)) hx

theorem T_inv_A
    (hT₂ : T₂ ∈ fr.T) (h2 : orderOf T₂ = 2) {t : G} (ht : t ∈ fr.T)
    (htT₂ : t ∉ Subgroup.zpowers T₂) {x : G} (hx : x ∈ fr.A T₂) : t * x * t⁻¹ = x⁻¹ := by
  have ht1 : t ≠ 1 := fun h1 => htT₂ (h1 ▸ Subgroup.one_mem _)
  have htT₂' : t ≠ T₂ := fun h1 => htT₂ (h1 ▸ Subgroup.mem_zpowers _)
  have hfix : fr.A T₂ ⊓ Subgroup.centralizer ({t} : Set G) = ⊥ := by
    rw [eq_bot_iff]
    rintro y ⟨hyA, hyt⟩
    have hyKT₂ := fr.A_le T₂ hyA
    have hyT : y ∈ h.K ⊓ Subgroup.centralizer (fr.T : Set G) := by
      refine ⟨hyKT₂.1, Subgroup.mem_centralizer_iff.mpr fun s hs => ?_⟩
      have hyT₂c : T₂ * y = y * T₂ := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyKT₂.2).symm
      have hytc : t * y = y * t := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyt).symm
      rcases mem_kleinFour_cases fr.isKleinFour_T hT₂ ht (ne_one_of_orderOf_eq_two h2) ht1
        htT₂'.symm hs with rfl | rfl | rfl | rfl
      · group
      · exact hyT₂c
      · exact hytc
      · rw [mul_assoc, hytc, ← mul_assoc, hyT₂c, mul_assoc]
    rw [PSL2Sub.inf_centralizer_eq h.iso h.odd_p h.f_pos fr.T_le_K fr.isKleinFour_T] at hyT
    have : y ∈ fr.A T₂ ⊓ fr.T := ⟨hyA, hyT⟩
    rwa [fr.A_inf_T] at this
  have htN : t ∈ Subgroup.normalizer (fr.A T₂ : Set G) :=
    JT.mem_normalizer_of_conj_mem fun y hy => fr.S_conj_mem_A (fr.T_le_S ht) hy hT₂
  exact JT.inv_of_inf_centralizer_eq_bot (fr.mul_self_of_mem_S (fr.T_le_S ht)) htN hfix x hx

theorem S_inv_A
    (hT₂ : T₂ ∈ fr.T) (h2 : orderOf T₂ = 2) {s : G}
    (hs : s ∈ (fr.S : Subgroup G)) (hsV : s ∉ fr.V T₂) {x : G} (hx : x ∈ fr.A T₂) :
    s * x * s⁻¹ = x⁻¹ := by
  have hTN : Subgroup.zpowers h.J ≤ Subgroup.normalizer (fr.T : Set G) := by
    refine le_trans ?_ (Subgroup.centralizer_le_normalizer _)
    rw [Subgroup.zpowers_le, Subgroup.mem_centralizer_iff]
    intro y hy
    exact h.commute_J (h.K_le_H hy.2)
  rw [← fr.zpowers_J_sup_T, sup_comm] at hs
  obtain ⟨t, ht, j, hj, rfl⟩ := (mem_sup_iff_of_le_normalizer hTN).mp hs
  have htT₂ : t ∉ Subgroup.zpowers T₂ := fun htT₂ => hsV (by
    rw [fr.V_eq]
    exact Subgroup.mul_mem _ (Subgroup.mem_sup_right htT₂) (Subgroup.mem_sup_left hj))
  have hjx : j * x * j⁻¹ = x := by
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hj with rfl | rfl
    · group
    · rw [← h.commute_J (h.K_le_H (fr.A_le T₂ hx).1), mul_inv_cancel_right]
  calc t * j * x * (t * j)⁻¹ = t * (j * x * j⁻¹) * t⁻¹ := by group
    _ = x⁻¹ := by rw [hjx, fr.T_inv_A hT₂ h2 ht htT₂ hx]

theorem exists_conj_T_V
    (hidx : ∀ N : Subgroup G, N.Normal → N.index ≠ 2) (hT₂ : T₂ ∈ fr.T)
    (h2 : orderOf T₂ = 2) :
    ∃ n ∈ Subgroup.normalizer ((fr.S : Subgroup G) : Set G) ⊓
      Subgroup.centralizer (fr.E : Set G), ∀ t ∈ fr.T, n * t * n⁻¹ ∈ fr.V T₂ := by
  obtain ⟨z, hzK, hz3, hzN, hzE, hzC⟩ := fr.exists_three_E
  have hzS := fr.mem_normalizer_S_of_K hzK hzN
  have hT₂1 := ne_one_of_orderOf_eq_two h2
  obtain ⟨t₁, ht₁, ht₁T₂⟩ : ∃ t₁ ∈ fr.T, t₁ ∉ Subgroup.zpowers T₂ := by
    by_contra hcon
    push Not at hcon
    have hle : fr.T ≤ Subgroup.zpowers T₂ := fun t ht => hcon t ht
    have := Subgroup.card_le_of_le hle
    rw [fr.card_T, Nat.card_zpowers, h2] at this
    omega
  have ht₁1 : t₁ ≠ 1 := fun h1 => ht₁T₂ (h1 ▸ Subgroup.one_mem _)
  have ht₁T₂' : t₁ ≠ T₂ := fun h1 => ht₁T₂ (h1 ▸ Subgroup.mem_zpowers _)
  obtain ⟨c, hc, hct⟩ := fr.exists_conj_of_cover hidx (fr.T_le_S ht₁) ht₁1
  have hsS : c * T₂ * c⁻¹ ∈ (fr.S : Subgroup G) :=
    (Subgroup.mem_normalizer_iff.mp hc.1 T₂).mp (fr.T₂_mem_S hT₂)
  have hTN : Subgroup.zpowers h.J ≤ Subgroup.normalizer (fr.T : Set G) := by
    refine le_trans ?_ (Subgroup.centralizer_le_normalizer _)
    rw [Subgroup.zpowers_le, Subgroup.mem_centralizer_iff]
    intro y hy
    exact h.commute_J (h.K_le_H hy.2)
  have hsS' := hsS
  rw [← fr.zpowers_J_sup_T, sup_comm] at hsS'
  obtain ⟨t, ht, j, hj, htj⟩ := (mem_sup_iff_of_le_normalizer hTN).mp hsS'
  have ht1 : t ≠ 1 := by
    rintro rfl
    rw [one_mul] at htj
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hj with h1 | h1
    · apply hT₂1
      have := congrArg (fun x => c⁻¹ * x * c) (htj.symm.trans h1)
      simpa [mul_assoc] using this
    · apply ht₁T₂'
      have e1 : c * t₁ * c⁻¹ = c * T₂ * c⁻¹ := by rw [hct, ← htj, h1]
      have := congrArg (fun x => c⁻¹ * x * c) e1
      simpa [mul_assoc] using this
  obtain ⟨i, hi⟩ := exists_zpow_conj_eq_of_three fr.isKleinFour_T hz3 hzN hzC hT₂ hT₂1 ht ht1
  refine ⟨z ^ i * c, ⟨Subgroup.mul_mem _ (Subgroup.pow_mem _ hzS i) hc.1,
    Subgroup.mul_mem _ (Subgroup.pow_mem _ hzE i) hc.2⟩, fun t' ht' => ?_⟩
  have hzJ : z ^ i * h.J * (z ^ i)⁻¹ = h.J := by
    rw [(Commute.pow_left (h.commute_J (h.K_le_H hzK)) i).eq, mul_inv_cancel_right]
  have hzj : z ^ i * j * (z ^ i)⁻¹ = j := by
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hj with rfl | rfl
    · group
    · exact hzJ
  have h1 : z ^ i * c * t₁ * (z ^ i * c)⁻¹ = h.J := by
    calc z ^ i * c * t₁ * (z ^ i * c)⁻¹ = z ^ i * (c * t₁ * c⁻¹) * (z ^ i)⁻¹ := by group
      _ = h.J := by rw [hct, hzJ]
  have h2' : z ^ i * c * T₂ * (z ^ i * c)⁻¹ = T₂ * j := by
    calc z ^ i * c * T₂ * (z ^ i * c)⁻¹ = z ^ i * (c * T₂ * c⁻¹) * (z ^ i)⁻¹ := by group
      _ = (z ^ i * t * (z ^ i)⁻¹) * (z ^ i * j * (z ^ i)⁻¹) := by rw [← htj]; group
      _ = T₂ * j := by rw [hi, hzj]
  have hjV : j ∈ fr.V T₂ := (Subgroup.zpowers_le.mpr fr.J_mem_V) hj
  rcases mem_kleinFour_cases fr.isKleinFour_T hT₂ ht₁ hT₂1 ht₁1 ht₁T₂'.symm ht' with
    rfl | rfl | rfl | rfl
  · rw [mul_one, mul_inv_cancel]
    exact Subgroup.one_mem _
  · rw [h2']
    exact Subgroup.mul_mem _ fr.T₂_mem_V hjV
  · rw [h1]
    exact fr.J_mem_V
  · have : z ^ i * c * (T₂ * t₁) * (z ^ i * c)⁻¹ =
        (z ^ i * c * T₂ * (z ^ i * c)⁻¹) * (z ^ i * c * t₁ * (z ^ i * c)⁻¹) := by group
    rw [this, h1, h2']
    exact Subgroup.mul_mem _ (Subgroup.mul_mem _ fr.T₂_mem_V hjV) fr.J_mem_V

end Frame

end CFSG.Walter.W67
