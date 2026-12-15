/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section4/Lemma42D.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
import CFSG.Assembly.Subnormal
import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
import CFSG.CharacterTheory.BlockSectionOrthogonality.GroupAlgebraSpectral
import CFSG.CharacterTheory.BlockSectionOrthogonality.LocalCoefficients
import CFSG.CharacterTheory.BlockSectionOrthogonality.PermutationTrace
import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
import CFSG.CharacterTheory.Burnside.ScalarKernel
import CFSG.CharacterTheory.PSL2Table.Basic
import CFSG.CharacterTheory.PSL2Table.Complete
import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
import CFSG.CharacterTheory.Semidihedral.MatrixTorus
import CFSG.CharacterTheory.Semidihedral.NormalForm
import CFSG.CharacterTheory.Semidihedral.OddFieldLift
import CFSG.CharacterTheory.Semidihedral.Presentation
import CFSG.CharacterTheory.Semidihedral.ProjectiveSL2Cover
import CFSG.CharacterTheory.Semidihedral.Subgroups
import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
import CFSG.Dihedral.BlueprintDefs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
import CFSG.LocalAnalysis.RankThreeEvenClassification.HallFoundations
import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeCompatibility
import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.Open.MatrixModelCore
import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionProduct
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassSumFormula
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.DihedralStructure
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Hyp12OfHyp11
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Lemma19
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.MainTheoremInfra
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section1
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Coherence
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma22
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma24
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25Core
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma33
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma34
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma36
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Remark31
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Theorem32
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumEvenParity
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumOddParity
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma41
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma42
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.NuHatOrbit
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Theorem43
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremA
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremC
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.lemma_11_1_a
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseDihedralThreeCore
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphStarAction
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphStarClasses
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.SylowThreeCount
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.SylowThreeJoin
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.UConjugatesGraph
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
import CFSG.Walter.Cited.HuppertAlperin
public import CFSG.Walter.JRFacts
import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
import CFSG.Walter.ReeOrder.JT.Section4IA
import CFSG.Walter.ReeOrder.JT.Section6B
import CFSG.Walter.ReeOrder.JT.Section6E
import CFSG.Walter.ReeOrder.Ward.ArithEight
import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
import CFSG.Walter.ReeOrder.Ward.Formula
import CFSG.Walter.ReeOrder.Ward.Fusion
import CFSG.Walter.ReeOrder.Ward.PSLData
import CFSG.Walter.ReeOrder.Ward.Sections
import CFSG.Walter.ReeOrder.Ward.Setup
import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
import CFSG.Walter.W67.Lemma21
import CFSG.Walter.W67.Section4.Basic
import CFSG.Walter.W67.Section4.Lemma42B
import CFSG.Walter.W67.Section4.Lemma42C
import CFSG.Walter.W67.Section4.Prop43ab
import CFSG.Walter.W67.Section4.Prop43cA
import CFSG.Walter.W67.Statements
import CFSG.Walter.W67.W1Basic
import CFSG.Walter.W67.W2Cor32A
import CFSG.Walter.W67.W2Local
import Certificates.Data.ExceptionalF9
import Certificates.Data.ExceptionalSL3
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

namespace Std

variable (s : Std G) {T₂ : G}

theorem mem_A_sup_E_of_odd
    {t : G} (ht : t ∈ s.fr.T) (ht2 : orderOf t = 2) {b : G}
    (hbH : b ∈ s.H) (hbt : b ∈ Subgroup.centralizer ({t} : Set G)) (hodd : Odd (orderOf b)) :
    b ∈ s.fr.A t ⊔ s.fr.E := by
  have hJKE : Subgroup.zpowers s.J ⊓ (s.K ⊔ s.fr.E) = ⊥ :=
    disjoint_iff.mp s.fr.isInternalDirectProduct_H.2.1
  obtain ⟨j, hj, k, hk, e, he, rfl⟩ := s.fr.exists_decomp_H hbH
  have hkeH : k * e ∈ s.H := Subgroup.mul_mem _ (s.K_le_H hk) (s.fr.E_le_H he)
  have hkeKE : k * e ∈ s.K ⊔ s.fr.E :=
    Subgroup.mul_mem _ (Subgroup.mem_sup_left hk) (Subgroup.mem_sup_right he)
  have hjc : Commute j (k * e) := by
    obtain ⟨m, rfl⟩ := Subgroup.mem_zpowers_iff.mp hj
    exact Commute.zpow_left (Commute.symm (Commute.symm (s.commute_J hkeH).symm)) m
  have hj1 : j = 1 := by
    have hm := pow_orderOf_eq_one (j * k * e)
    generalize orderOf (j * k * e) = m at hm hodd
    rw [mul_assoc, hjc.mul_pow] at hm
    have hjm : j ^ m ∈ Subgroup.zpowers s.J ⊓ (s.K ⊔ s.fr.E) := by
      refine ⟨Subgroup.pow_mem _ hj _, ?_⟩
      rw [eq_inv_of_mul_eq_one_left hm]
      exact Subgroup.inv_mem _ (Subgroup.pow_mem _ hkeKE _)
    rw [hJKE, Subgroup.mem_bot] at hjm
    rcases eq_one_or_eq_of_mem_zpowers s.orderOf_J hj with h | h
    · exact h
    · exfalso
      rw [h] at hjm
      have h2m := orderOf_dvd_of_pow_eq_one hjm
      rw [s.orderOf_J] at h2m
      exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr h2m)
  rw [hj1, one_mul] at hbt ⊢
  have het : e * t = t * e :=
    (Subgroup.mem_centralizer_iff.mp (s.fr.E_le_CS he) t (s.fr.T_le_S ht)).symm
  have hkt : k ∈ s.K ⊓ Subgroup.centralizer ({t} : Set G) := by
    refine ⟨hk, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
    have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hbt
    calc k * t = (k * e) * t * e⁻¹ := by rw [mul_assoc k e t, het]; group
      _ = t * (k * e) * e⁻¹ := by rw [h1]
      _ = t * k := by group
  rw [s.fr.K_inf_centralizer_eq ht ht2] at hkt
  have hEA : s.fr.E ≤ Subgroup.normalizer (s.fr.A t : Set G) := fun e he =>
    JT.mem_normalizer_of_conj_mem fun x hx => s.fr.E_conj_mem_A he hx ht
  have hAEodd : Odd (Nat.card (s.fr.A t ⊔ s.fr.E : Subgroup G)) := by
    have hc' := card_sup_mul_card_inf_of_le_normalizer hEA
    exact Odd.of_dvd_nat ((s.fr.odd_card_A t).mul s.fr.odd_card_E) (Dvd.intro _ hc')
  have hTN : s.fr.T ≤ Subgroup.normalizer ((s.fr.A t ⊔ s.fr.E : Subgroup G) : Set G) := by
    intro t' ht'
    refine mem_normalizer_sup (JT.mem_normalizer_of_conj_mem fun x hx =>
      s.fr.S_conj_mem_A (s.fr.T_le_S ht') hx ht) (JT.mem_normalizer_of_conj_mem fun e he => ?_)
    rw [Subgroup.mem_centralizer_iff.mp (s.fr.E_le_CS he) t' (s.fr.T_le_S ht'),
      mul_inv_cancel_right]
    exact he
  have hmem : k * e ∈ (s.fr.A t ⊔ s.fr.E) ⊔ s.fr.T := by
    have hk' : k ∈ (s.fr.A t ⊔ s.fr.E) ⊔ s.fr.T :=
      (sup_le le_sup_right (le_sup_left.trans le_sup_left) :
        s.fr.T ⊔ s.fr.A t ≤ (s.fr.A t ⊔ s.fr.E) ⊔ s.fr.T) hkt
    exact Subgroup.mul_mem _ hk' (Subgroup.mem_sup_left (Subgroup.mem_sup_right he))
  rw [hj1, one_mul] at hodd
  exact mem_of_odd_of_mem_sup s.fr.isPGroup_T hAEodd hTN hmem hodd

theorem commutator_mem_A {t τ : G} (ht : t ∈ s.fr.T) (hτ : τ ∈ (s.fr.S : Subgroup G)) {x : G}
    (hx : x ∈ s.fr.A t ⊔ s.fr.E) : τ * x * τ⁻¹ * x⁻¹ ∈ s.fr.A t := by
  have hEA : s.fr.E ≤ Subgroup.normalizer (s.fr.A t : Set G) := fun e he =>
    JT.mem_normalizer_of_conj_mem fun x hx => s.fr.E_conj_mem_A he hx ht
  obtain ⟨a, ha, e, he, rfl⟩ := (mem_sup_iff_of_le_normalizer hEA).mp hx
  have hτe : τ * e = e * τ := Subgroup.mem_centralizer_iff.mp (s.fr.E_le_CS he) τ hτ
  have heτ : e * τ⁻¹ = τ⁻¹ * e := by
    calc e * τ⁻¹ = τ⁻¹ * (τ * e) * τ⁻¹ := by group
      _ = τ⁻¹ * (e * τ) * τ⁻¹ := by rw [hτe]
      _ = τ⁻¹ * e := by group
  have h1 : τ * (a * e) * τ⁻¹ * (a * e)⁻¹ = (τ * a * τ⁻¹) * a⁻¹ := by
    calc τ * (a * e) * τ⁻¹ * (a * e)⁻¹ = τ * a * (e * τ⁻¹) * e⁻¹ * a⁻¹ := by group
      _ = τ * a * (τ⁻¹ * e) * e⁻¹ * a⁻¹ := by rw [heτ]
      _ = (τ * a * τ⁻¹) * a⁻¹ := by group
  rw [h1]
  exact Subgroup.mul_mem _ (s.fr.S_conj_mem_A hτ ha ht) (Subgroup.inv_mem _ ha)

theorem centralizer_inf_le
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2)
    {X : Subgroup G} (hAX : s.fr.A T₂ ≤ X) (hVX : s.fr.V T₂ ≤ X)
    (hX2 : (Nat.card X).factorization 2 = 2) {v₀ : G} (hv₀ : v₀ ∈ s.fr.V T₂) (hv₀1 : v₀ ≠ 1) :
    Subgroup.centralizer ({v₀} : Set G) ⊓ X ≤ Subgroup.centralizer (s.fr.V T₂ : Set G) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hVS := s.fr.V_le_S hT₂
  obtain ⟨c, hc, hcv⟩ := s.fr.exists_conj_of_cover s.hidx (hVS hv₀) hv₀1
  have hcS : c ∈ Subgroup.normalizer ((s.fr.S : Subgroup G) : Set G) := hc.1
  set φ := (MulAut.conj c).toMonoidHom with hφ
  have hφapp : ∀ x, φ x = c * x * c⁻¹ := fun x => rfl
  have hφinj : Function.Injective φ := (MulAut.conj c).injective
  set Y := (Subgroup.centralizer ({v₀} : Set G) ⊓ X).map φ with hY
  set V' := (s.fr.V T₂).map φ with hV'
  set B := (s.fr.A T₂).map φ with hB
  have hV'card : Nat.card V' = 4 := by
    rw [Subgroup.card_map_of_injective hφinj, s.fr.card_V hT₂ h2]
  have hVA := s.A_le_centralizer_V T₂
  have hVC : s.fr.V T₂ ≤ Subgroup.centralizer ({v₀} : Set G) := fun v hv =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (s.fr.comm_of_mem_S (hVS hv) (hVS hv₀))
  have hAC : s.fr.A T₂ ≤ Subgroup.centralizer ({v₀} : Set G) := fun a ha =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
      (Subgroup.mem_centralizer_iff.mp (hVA ha) v₀ hv₀).symm
  have hYH : Y ≤ s.H := by
    rintro _ ⟨x, hx, rfl⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, hφapp, ← hcv]
    have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.1
    calc c * x * c⁻¹ * (c * v₀ * c⁻¹) = c * (x * v₀) * c⁻¹ := by group
      _ = c * (v₀ * x) * c⁻¹ := by rw [h1]
      _ = c * v₀ * c⁻¹ * (c * x * c⁻¹) := by group
  have hV'S : V' ≤ (s.fr.S : Subgroup G) := by
    rintro _ ⟨v, hv, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp hcS v).mp (hVS hv)
  have hJV' : s.J ∈ V' := ⟨v₀, hv₀, hcv⟩
  have hV'Y : V' ≤ Y := Subgroup.map_mono (le_inf hVC hVX)
  have hBY : B ≤ Y := Subgroup.map_mono (le_inf hAC hAX)
  have hBne : B ≠ ⊥ := by
    rw [hB, Ne, Subgroup.map_eq_bot_iff_of_injective _ hφinj]
    exact s.A_ne_bot hp hT₂ h2
  obtain ⟨t', ht'V, ht'T, ht'1⟩ : ∃ t' ∈ V', t' ∈ s.fr.T ∧ t' ≠ 1 := by
    obtain ⟨hc', -⟩ := card_sup_mul_card_inf_of_commute V' s.fr.T
      (fun x hx y hy => s.fr.comm_of_mem_S (hV'S hx) (s.fr.T_le_S hy))
    have hle : Nat.card (V' ⊔ s.fr.T : Subgroup G) ≤ 8 := by
      rw [← s.fr.card_S]
      exact Subgroup.card_le_of_le (sup_le hV'S s.fr.T_le_S)
    rw [hV'card, s.fr.card_T] at hc'
    have h1 : 1 < Nat.card (V' ⊓ s.fr.T : Subgroup G) := by
      by_contra hle1
      push Not at hle1
      have : Nat.card (V' ⊔ s.fr.T : Subgroup G) * Nat.card (V' ⊓ s.fr.T : Subgroup G) ≤ 8 :=
        calc _ ≤ 8 * 1 := Nat.mul_le_mul hle hle1
          _ = 8 := by norm_num
      omega
    have : Nontrivial (V' ⊓ s.fr.T : Subgroup G) := Finite.one_lt_card_iff_nontrivial.mp h1
    obtain ⟨⟨t', ht'⟩, ht'1⟩ := exists_ne (1 : (V' ⊓ s.fr.T : Subgroup G))
    exact ⟨t', ht'.1, ht'.2, fun h => ht'1 (Subtype.ext h)⟩
  have ht'2 : orderOf t' = 2 := orderOf_eq_prime
    (by rw [pow_two]; exact s.fr.mul_self_of_mem_S (s.fr.T_le_S ht'T)) ht'1
  have hVt' : s.fr.V t' = V' := by
    apply Subgroup.eq_of_le_of_card_ge
    · rw [Frame.V, Subgroup.closure_le]
      intro x hx
      rcases hx with rfl | rfl
      · exact hJV'
      · exact ht'V
    · rw [hV'card, s.fr.card_V ht'T ht'2]
  obtain ⟨v₁, hv₁, hv₁t⟩ := ht'V
  have hBprop : ∀ b ∈ B, b ∈ s.H ∧ b ∈ Subgroup.centralizer ({t'} : Set G) ∧
      Odd (orderOf b) := by
    rintro _ ⟨a, ha, rfl⟩
    refine ⟨hYH (hBY ⟨a, ha, rfl⟩), ?_, ?_⟩
    · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← hv₁t, hφapp, hφapp]
      have h1 := Subgroup.mem_centralizer_iff.mp (hVA ha) v₁ hv₁
      calc c * a * c⁻¹ * (c * v₁ * c⁻¹) = c * (a * v₁) * c⁻¹ := by group
        _ = c * (v₁ * a) * c⁻¹ := by rw [h1]
        _ = c * v₁ * c⁻¹ * (c * a * c⁻¹) := by group
    · rw [hφapp, orderOf_conj_mul]
      exact odd_orderOf_of_mem_oddPart ha
  have hBA' : B ≤ s.fr.A t' := by
    obtain ⟨τ, hτS, hτV⟩ := s.exists_mem_S_not_mem_V hT₂ h2
    set τ' := c * τ * c⁻¹ with hτ'
    have hτ'S : τ' ∈ (s.fr.S : Subgroup G) := (Subgroup.mem_normalizer_iff.mp hcS τ).mp hτS
    have hτ'inv : ∀ b ∈ B, τ' * b * τ'⁻¹ = b⁻¹ := by
      rintro _ ⟨a, ha, rfl⟩
      have h1 := s.fr.S_inv_A hT₂ h2 hτS hτV ha
      rw [hφapp, hτ']
      calc c * τ * c⁻¹ * (c * a * c⁻¹) * (c * τ * c⁻¹)⁻¹ = c * (τ * a * τ⁻¹) * c⁻¹ := by group
        _ = c * a⁻¹ * c⁻¹ := by rw [h1]
        _ = (c * a * c⁻¹)⁻¹ := by group
    intro b hb
    obtain ⟨hbH, -, hbodd⟩ := hBprop b hb
    obtain ⟨m, hm⟩ := hbodd
    set b₁ := b ^ (m + 1) with hb₁
    have hb₁B : b₁ ∈ B := Subgroup.pow_mem _ hb _
    have hb₁b : b₁ * b₁ = b := by
      rw [hb₁, ← pow_two, ← pow_mul, show (m + 1) * 2 = 2 * m + 1 + 1 by ring, pow_succ, ← hm,
        pow_orderOf_eq_one, one_mul]
    have hc1 : τ' * b₁⁻¹ * τ'⁻¹ * b₁⁻¹⁻¹ = b := by
      have : τ' * b₁⁻¹ * τ'⁻¹ = b₁ := by
        rw [show τ' * b₁⁻¹ * τ'⁻¹ = (τ' * b₁ * τ'⁻¹)⁻¹ by group, hτ'inv b₁ hb₁B, inv_inv]
      rw [this, inv_inv, hb₁b]
    obtain ⟨hH1, hC1, hO1⟩ := hBprop b₁⁻¹ (Subgroup.inv_mem _ hb₁B)
    rw [← hc1]
    exact s.commutator_mem_A ht'T hτ'S (s.mem_A_sup_E_of_odd ht'T ht'2 hH1 hC1 hO1)
  have hY2 : (Nat.card Y).factorization 2 = 2 := by
    rw [Subgroup.card_map_of_injective hφinj]
    exact factorization_two_of_le (le_inf hVC hVX) inf_le_right (s.fr.card_V hT₂ h2) hX2
  have hYC := s.le_centralizer_of_le_H hp ht'T ht'2 hYH (hV'Y hJV')
    (hV'Y ⟨v₁, hv₁, hv₁t⟩) hY2 hBY hBA' hBne
  intro x hx
  rw [Subgroup.mem_centralizer_iff]
  intro v hv
  have hφx : φ x ∈ Y := ⟨x, hx, rfl⟩
  have hφv : φ v ∈ V' := ⟨v, hv, rfl⟩
  have hY' : φ x ∈ Subgroup.centralizer (s.fr.V t' : Set G) := by
    rw [s.fr.centralizer_V]
    exact ⟨hYH hφx, hYC hφx⟩
  rw [hVt'] at hY'
  have h1 := Subgroup.mem_centralizer_iff.mp hY' (φ v) hφv
  rw [hφapp, hφapp] at h1
  have h2' := congrArg (fun z => c⁻¹ * z * c) h1
  simp only [mul_assoc, inv_mul_cancel_left] at h2'
  simpa [mul_assoc] using h2'

theorem oddPart_le_centralizer
    (hp : s.p = 3) (hT₂ : T₂ ∈ s.fr.T) (h2 : orderOf T₂ = 2)
    {X : Subgroup G} (hAX : s.fr.A T₂ ≤ X) (hVX : s.fr.V T₂ ≤ X)
    (hX2 : (Nat.card X).factorization 2 = 2) :
    ∀ o ∈ CFSG.pPrimeCore 2 X, (o : G) ∈ Subgroup.centralizer (s.fr.V T₂ : Set G) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set Vx := (s.fr.V T₂).subgroupOf X with hVx
  have eV : Vx ≃* s.fr.V T₂ := Subgroup.subgroupOfEquivOfLe hVX
  have hVK := s.fr.isKleinFour_V hT₂ h2
  have hVxK : IsKleinFour Vx :=
    ⟨by rw [Nat.card_congr eV.toEquiv, hVK.card_four],
      (Monoid.exponent_eq_of_mulEquiv eV).trans hVK.exponent_two⟩
  have hO : Odd (Nat.card (CFSG.pPrimeCore 2 X)) :=
    Nat.coprime_two_left.mp (CFSG.pPrimeCore_coprime_card (p := 2) (G := X))
  have hON : (CFSG.pPrimeCore 2 X).Normal := CFSG.pPrimeCore_normal (p := 2) (G := X)
  have hC : ∀ a ∈ Vx, a ≠ 1 → Subgroup.centralizer ({a} : Set X) ≤
      Subgroup.centralizer (Vx : Set X) := by
    intro a ha ha1 y hy
    have ha1' : (a : G) ≠ 1 := fun h => ha1 (Subtype.ext h)
    have hyG : (y : G) ∈ Subgroup.centralizer ({(a : G)} : Set G) ⊓ X :=
      ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
        (congrArg Subtype.val (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy)), y.2⟩
    have h1 := s.centralizer_inf_le hp hT₂ h2 hAX hVX hX2 ha ha1' hyG
    rw [Subgroup.mem_centralizer_iff]
    intro v hv
    exact Subtype.ext (Subgroup.mem_centralizer_iff.mp h1 v hv)
  have hle := le_centralizer_of_isKleinFour' hVxK hO hC
  intro o ho
  rw [Subgroup.mem_centralizer_iff]
  intro v hv
  have h1 := Subgroup.mem_centralizer_iff.mp (hle (show (⟨v, hVX hv⟩ : X) ∈ Vx from hv)) o ho
  exact (congrArg Subtype.val h1).symm

end Std

end CFSG.Walter.W67
