/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section4/Prop41D.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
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
public import CFSG.GroupTheory.CentralizerMap
import CFSG.GroupTheory.PCore.Defs
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
import CFSG.LocalAnalysis.ComponentClassification.Helpers
import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
import CFSG.LocalAnalysis.ComponentClassification.Layer
import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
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
import CFSG.ThirdParty.BrauerInduction.Background.Group.Conjugacy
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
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
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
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
import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.PSL2Facts.Odd
import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section2
import CFSG.Walter.ReeOrder.JT.Section4A
import CFSG.Walter.ReeOrder.JT.Section4I
import CFSG.Walter.ReeOrder.JT.Section4IA
import CFSG.Walter.ReeOrder.Ward.ArithEight
import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
import CFSG.Walter.ReeOrder.Ward.Formula
import CFSG.Walter.ReeOrder.Ward.Fusion
import CFSG.Walter.ReeOrder.Ward.Mult
import CFSG.Walter.ReeOrder.Ward.PSLData
import CFSG.Walter.ReeOrder.Ward.Parity
import CFSG.Walter.ReeOrder.Ward.Sections
import CFSG.Walter.ReeOrder.Ward.Setup
import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
import CFSG.Walter.W67.Lemma21
import CFSG.Walter.W67.Section4.Cor44
import CFSG.Walter.W67.Section4.Prop41A
import CFSG.Walter.W67.Section4.Prop41B
import CFSG.Walter.W67.Section4.Prop41C
import CFSG.Walter.W67.Section4.Prop43ab
import CFSG.Walter.W67.Statements
import CFSG.Walter.W67.W1Basic
import CFSG.Walter.W67.W2Cor32A
import CFSG.Walter.W67.W2Lemma26A
import CFSG.Walter.W67.W2Lemma26B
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

open scoped MatrixGroups Pointwise

variable {G : Type} [Group G] [Finite G]

omit [Finite G] in
theorem commute_of_prime_order [Finite G] {ℓ : ℕ} (hℓ : ℓ.Prime) {z y : G} (hz : orderOf z = ℓ)
    (hyz : y * z * y⁻¹ ∈ Subgroup.zpowers z) {k : ℕ} (hy : orderOf y = ℓ ^ k) :
    y * z * y⁻¹ = z := by
  have : y * z * y⁻¹ ∈ (Submonoid.powers z : Set G) := by rw [powers_eq_zpowers]; exact hyz
  obtain ⟨m, hm⟩ := (Submonoid.mem_powers_iff _ _).mp this
  have hiter : ∀ j : ℕ, y ^ j * z * (y ^ j)⁻¹ = z ^ (m ^ j) := by
    intro j
    induction j with
    | zero => simp
    | succ j ih =>
      calc y ^ (j + 1) * z * (y ^ (j + 1))⁻¹ = y * (y ^ j * z * (y ^ j)⁻¹) * y⁻¹ := by
            rw [pow_succ']; group
        _ = y * z ^ (m ^ j) * y⁻¹ := by rw [ih]
        _ = (y * z * y⁻¹) ^ (m ^ j) := by rw [conj_pow]
        _ = z ^ (m ^ (j + 1)) := by rw [← hm, ← pow_mul, pow_succ']
  have h1 := hiter (ℓ ^ k)
  have hyk : y ^ ℓ ^ k = 1 := hy ▸ pow_orderOf_eq_one y
  rw [hyk, one_mul, inv_one, mul_one] at h1
  have h2 : 1 ≡ m ^ ℓ ^ k [MOD orderOf z] :=
    pow_eq_pow_iff_modEq.mp (by rw [pow_one]; exact h1)
  rw [hz] at h2
  have h3 : m % ℓ = 1 % ℓ := by
    rw [← pow_prime_pow_mod hℓ m k]
    exact h2.symm
  rw [← hm]
  have h4 : z ^ m = z ^ 1 := (pow_eq_pow_iff_modEq.mpr (by rw [hz]; exact h3))
  rw [h4, pow_one]

namespace Std

variable (s : Std G)

theorem odd_card_centralizer_K {ℓ : ℕ} [Fact ℓ.Prime]
    (h4 : (s.q % 4 = 3 → ¬ ℓ ∣ s.q + 1) ∧ (s.q % 4 = 1 → ¬ ℓ ∣ s.q - 1)) {z : G}
    (hzK : z ∈ s.K) (hz : orderOf z = ℓ) :
    Odd (Nat.card (s.K ⊓ Subgroup.centralizer ({z} : Set G) : Subgroup G)) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  by_contra hev
  rw [Nat.not_odd_iff_even] at hev
  obtain ⟨t, ht⟩ := exists_prime_orderOf_dvd_card'
    (G := (s.K ⊓ Subgroup.centralizer ({z} : Set G) : Subgroup G)) 2 hev.two_dvd
  have htK : (t : G) ∈ s.K := t.2.1
  have htz : (t : G) * z = z * t :=
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp t.2.2)
  set t' : s.K := ⟨t, htK⟩
  set z' : s.K := ⟨z, hzK⟩
  have ht'2 : orderOf t' = 2 := by rw [Subgroup.orderOf_mk, Subgroup.orderOf_coe, ht]
  have hzC : z' ∈ Subgroup.centralizer ({t'} : Set s.K) := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact Subtype.ext htz.symm
  have hdvd : ℓ ∣ Nat.card (Subgroup.centralizer ({t'} : Set s.K)) := by
    rw [← hz, ← Subgroup.orderOf_mk z hzK]
    exact Subgroup.orderOf_dvd_natCard _ hzC
  have hKcard : Nat.card (GaloisField s.p s.f) = s.p ^ s.f :=
    GaloisField.card _ _ s.f_pos.ne'
  obtain ⟨h1, h3⟩ := psl2_centralizer_involution (GaloisField s.p s.f) hKcard s.odd_p s.f_pos
    (t := s.iso t') (by rw [MulEquiv.orderOf_eq, ht'2])
  have hmap := CFSG.centralizer_singleton_map s.iso t'
  have hcard : Nat.card (Subgroup.centralizer ({t'} : Set s.K)) =
      Nat.card (Subgroup.centralizer ({s.iso t'} : Set PSL(2, GaloisField s.p s.f))) := by
    rw [← hmap, Subgroup.card_map_of_injective s.iso.injective]
  have hq := Nat.odd_iff.mp (s.odd_p.pow (n := s.f))
  have hq4 : s.q % 4 = 1 ∨ s.q % 4 = 3 := by
    change s.p ^ s.f % 4 = 1 ∨ s.p ^ s.f % 4 = 3
    omega
  rcases hq4 with hq4 | hq4
  · obtain ⟨hc, -⟩ := h1 hq4
    rw [hcard, hc] at hdvd
    exact h4.2 hq4 hdvd
  · obtain ⟨hc, -⟩ := h3 hq4
    rw [hcard, hc] at hdvd
    exact h4.1 hq4 hdvd

theorem factorization_two_centralizer
    {ℓ : ℕ} [Fact ℓ.Prime]
    (h4 : (s.q % 4 = 3 → ¬ ℓ ∣ s.q + 1) ∧ (s.q % 4 = 1 → ¬ ℓ ∣ s.q - 1)) {z : G}
    (hzK : z ∈ s.K) (hz : orderOf z = ℓ) :
    (Nat.card (Subgroup.centralizer ({z} : Set G))).factorization 2 ≤ 1 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set C := Subgroup.centralizer ({z} : Set G) with hC
  have hJC : s.J ∈ C := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    (s.commute_J (s.K_le_H hzK)).symm
  set Y := (s.K ⊔ s.fr.E) ⊓ C with hY
  have hEN : s.fr.E ≤ Subgroup.normalizer (s.K : Set G) := s.fr.E_le_H.trans s.H_le_normalizer
  have hKEH : s.K ⊔ s.fr.E ≤ s.H := sup_le s.K_le_H s.fr.E_le_H
  have hYodd : Odd (Nat.card Y) := by
    have hYN : Y ≤ Subgroup.normalizer (s.K : Set G) :=
      (inf_le_left.trans hKEH).trans s.H_le_normalizer
    have hc := card_sup_mul_card_inf_of_le_normalizer hYN
    have hc2 := card_sup_mul_card_inf_of_le_normalizer hEN
    rw [s.fr.K_inf_E, Subgroup.card_bot, mul_one] at hc2
    have hdvd : Nat.card (s.K ⊔ Y : Subgroup G) ∣ Nat.card (s.K ⊔ s.fr.E : Subgroup G) :=
      Subgroup.card_dvd_of_le (sup_le le_sup_left inf_le_left)
    have hKY : s.K ⊓ Y = s.K ⊓ C := by
      rw [hY, ← inf_assoc, inf_eq_left.mpr (le_sup_left : s.K ≤ s.K ⊔ s.fr.E)]
    have hKYodd : Odd (Nat.card (s.K ⊓ Y : Subgroup G)) := by
      rw [hKY]
      exact s.odd_card_centralizer_K h4 hzK hz
    have h1 : Nat.card s.K * Nat.card Y ∣
        Nat.card s.K * (Nat.card s.fr.E * Nat.card (s.K ⊓ Y : Subgroup G)) := by
      rw [← hc, ← mul_assoc, ← hc2]
      exact Nat.mul_dvd_mul_right hdvd _
    have h2 := Nat.dvd_of_mul_dvd_mul_left Nat.card_pos h1
    exact Odd.of_dvd_nat (s.fr.odd_card_E.mul hKYodd) h2
  have hCH : C ⊓ s.H ≤ Subgroup.zpowers s.J ⊔ Y := by
    rintro h ⟨hhC, hhH⟩
    obtain ⟨j, hj, k, hk, e, he, rfl⟩ := s.fr.exists_decomp_H hhH
    have hjC : j ∈ C := (Subgroup.zpowers_le.mpr hJC) hj
    have hke : k * e ∈ Y := by
      refine ⟨Subgroup.mul_mem _ (Subgroup.mem_sup_left hk) (Subgroup.mem_sup_right he), ?_⟩
      have := C.mul_mem (C.inv_mem hjC) hhC
      rwa [show j⁻¹ * (j * k * e) = k * e by group] at this
    rw [mul_assoc]
    exact Subgroup.mul_mem _ (Subgroup.mem_sup_left hj) (Subgroup.mem_sup_right hke)
  have hc : ∀ x ∈ Subgroup.zpowers s.J, ∀ y ∈ Y, x * y = y * x := by
    intro x hx y hy
    have hyH : y ∈ s.H := hKEH hy.1
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    exact ((Commute.zpow_left (s.commute_J hyH).symm n)).eq
  obtain ⟨hc1, -⟩ := card_sup_mul_card_inf_of_commute _ _ hc
  rw [s.card_zpowers_J] at hc1
  have hJ2 : IsPGroup 2 (Subgroup.zpowers (⟨s.J, hJC⟩ : C)) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, Subgroup.orderOf_mk, s.orderOf_J,
      pow_one])
  obtain ⟨Q, hQ⟩ := hJ2.exists_le_sylow
  set Q' := (Q : Subgroup C).map C.subtype with hQ'
  have hQ'2 : IsPGroup 2 Q' := Q.isPGroup.map _
  have hJQ' : s.J ∈ Q' := ⟨⟨s.J, hJC⟩, hQ (Subgroup.mem_zpowers _), rfl⟩
  have hab := s.isMulCommutative_of_isPGroup hQ'2
  have hQ'H : Q' ≤ C ⊓ s.H := fun x hx =>
    ⟨Subgroup.map_subtype_le _ hx, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
      (congrArg Subtype.val (hab.is_comm.comm ⟨x, hx⟩ ⟨s.J, hJQ'⟩))⟩
  have hQcard : Nat.card Q' ∣ 2 * Nat.card Y := by
    have h1 := Subgroup.card_dvd_of_le (hQ'H.trans hCH)
    exact h1.trans (Dvd.intro _ hc1)
  obtain ⟨k, hk⟩ := hQ'2.exists_card_eq
  have hQc : Nat.card (Q : Subgroup C) = Nat.card Q' := by
    rw [hQ', Subgroup.card_map_of_injective C.subtype_injective]
  have hk1 : k ≤ 1 := by
    rw [hk] at hQcard
    by_contra hk2
    push Not at hk2
    have h4' : 2 ^ 2 ∣ 2 * Nat.card Y := (pow_dvd_pow 2 hk2).trans hQcard
    obtain ⟨c, hc'⟩ := h4'
    have : Even (Nat.card Y) := ⟨c, by omega⟩
    exact (Nat.not_even_iff_odd.mpr hYodd) this
  have := Q.card_eq_multiplicity
  rw [hQc, hk] at this
  have := Nat.pow_right_injective (le_refl 2) this
  omega

end Std

theorem exists_sylow_le_of_le {ℓ : ℕ} [Fact ℓ.Prime] {Q Y : Subgroup G} (hQY : Q ≤ Y)
    (hQ : IsPGroup ℓ Q) :
    ∃ P : Subgroup G, Q ≤ P ∧ P ≤ Y ∧ IsPGroup ℓ P ∧
      Nat.card P = ℓ ^ (Nat.card Y).factorization ℓ := by
  have hQ' : IsPGroup ℓ (Q.subgroupOf Y) := hQ.comap_subtype
  obtain ⟨S, hS⟩ := hQ'.exists_le_sylow
  refine ⟨(S : Subgroup Y).map Y.subtype, fun x hx => ⟨⟨x, hQY hx⟩,
    hS (Subgroup.mem_subgroupOf.mpr hx), rfl⟩, Subgroup.map_subtype_le _, S.isPGroup.map _, ?_⟩
  rw [Subgroup.card_map_of_injective Y.subtype_injective, S.card_eq_multiplicity]

theorem exists_mem_center_orderOf {ℓ : ℕ} [Fact ℓ.Prime] {P : Subgroup G} (hP : IsPGroup ℓ P)
    (hne : P ≠ ⊥) : ∃ z ∈ P ⊓ Subgroup.centralizer (P : Set G), orderOf z = ℓ := by
  have : Nontrivial P := (Subgroup.nontrivial_iff_ne_bot P).mpr hne
  have := hP.center_nontrivial
  obtain ⟨c, hc⟩ := exists_ne (1 : Subgroup.center P)
  have hcZ : ((c : P) : G) ∈ P ⊓ Subgroup.centralizer (P : Set G) := by
    refine ⟨(c : P).2, Subgroup.mem_centralizer_iff.mpr fun y hy => ?_⟩
    exact congrArg Subtype.val (Subgroup.mem_center_iff.mp c.2 ⟨y, hy⟩)
  have hZℓ : IsPGroup ℓ (P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) :=
    hP.to_le inf_le_left
  have hZne : (P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) ≠ ⊥ := by
    intro h
    rw [h] at hcZ
    exact hc (Subtype.ext (Subtype.ext (Subgroup.mem_bot.mp hcZ)))
  obtain ⟨k, hk⟩ := hZℓ.exists_card_eq
  have hk0 : k ≠ 0 := by
    intro h0
    rw [h0, pow_zero] at hk
    exact hZne (Subgroup.card_eq_one.mp hk)
  obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card'
    (G := (P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G)) ℓ (hk ▸ dvd_pow_self ℓ hk0)
  exact ⟨z, z.2, by rw [Subgroup.orderOf_coe, hz]⟩

namespace Std

variable (s : Std G)

theorem center_le_K
    {ℓ : ℕ} [Fact ℓ.Prime] (hℓ2 : ℓ ≠ 2) (hℓp : ℓ ≠ s.p)
    (hℓK : ℓ ∣ Nat.card s.K) {P₀ P : Subgroup G} (hP₀E : P₀ ≤ s.fr.E)
    (hP₀card : Nat.card P₀ = ℓ ^ (Nat.card s.fr.E).factorization ℓ) (hPH : P ≤ s.H)
    (hPℓ : IsPGroup ℓ P) (hPcard : Nat.card P = ℓ ^ (Nat.card s.H).factorization ℓ)
    (hP₀P : P₀ ≤ P) : P ⊓ Subgroup.centralizer (P : Set G) ≤ s.K := by
  have hℓ : ℓ.Prime := Fact.out
  rintro x ⟨hxP, hxC⟩
  have hsup := s.sup_eq hℓ2 hP₀E hP₀card hPH hPℓ hPcard hP₀P
  have hN : P₀ ≤ Subgroup.normalizer ((P ⊓ s.K : Subgroup G) : Set G) := fun z hz =>
    normalizer_inf_normalizer_le P s.K ⟨Subgroup.le_normalizer (hP₀P hz),
      s.H_le_normalizer (hPH (hP₀P hz))⟩
  have hx' : x ∈ (P ⊓ s.K) ⊔ P₀ := by rw [hsup]; exact hxP
  obtain ⟨a, ha, b, hb, rfl⟩ := (mem_sup_iff_of_le_normalizer hN).mp hx'
  have hcyc : IsCyclic (P ⊓ s.K : Subgroup G) :=
    s.psl2Facts_K.cyclic ℓ hℓ hℓ2 hℓp _ inf_le_right (hPℓ.to_le inf_le_left)
  have hbC : ∀ y ∈ P ⊓ s.K, y * b = b * y := by
    intro y hy
    have hay : a * y = y * a := congrArg Subtype.val
      ((IsCyclic.isMulCommutative (α := (P ⊓ s.K : Subgroup G))).is_comm.comm ⟨a, ha⟩ ⟨y, hy⟩)
    have hxy : y * (a * b) = (a * b) * y := Subgroup.mem_centralizer_iff.mp hxC y hy.1
    calc y * b = a⁻¹ * (a * y) * b := by group
      _ = a⁻¹ * (y * a) * b := by rw [hay]
      _ = a⁻¹ * (y * (a * b)) := by group
      _ = a⁻¹ * ((a * b) * y) := by rw [hxy]
      _ = b * y := by group
  by_contra hab
  have hb1 : b ≠ 1 := by
    intro h
    apply hab
    rw [h, mul_one]
    exact ha.2
  have hbℓ : IsPGroup ℓ (Subgroup.zpowers b) := hPℓ.to_le (Subgroup.zpowers_le.mpr (hP₀P hb))
  obtain ⟨k, hk⟩ := hbℓ.exists_card_eq
  have hk0 : k ≠ 0 := by
    intro h0
    rw [h0, pow_zero, Nat.card_zpowers] at hk
    exact hb1 (orderOf_eq_one_iff.mp hk)
  obtain ⟨b', hb'⟩ := exists_prime_orderOf_dvd_card' (G := Subgroup.zpowers b) ℓ
    (hk ▸ dvd_pow_self ℓ hk0)
  have hΩb : Subgroup.zpowers (b' : G) ≤ Subgroup.zpowers b := Subgroup.zpowers_le.mpr b'.2
  have hΩE : Subgroup.zpowers (b' : G) ≤ s.fr.E := hΩb.trans (Subgroup.zpowers_le.mpr (hP₀E hb))
  have hΩcard : Nat.card (Subgroup.zpowers (b' : G)) = ℓ := by
    rw [Nat.card_zpowers, Subgroup.orderOf_coe, hb']
  have hle : P ⊓ s.K ≤ s.KX (Subgroup.zpowers (b' : G)) := by
    intro y hy
    refine ⟨hy.2, Subgroup.mem_centralizer_iff.mpr fun w hw => ?_⟩
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hΩb hw)
    exact (Commute.zpow_left (hbC y hy).symm n).eq
  refine s.not_pow_dvd_card_KX hℓ2 hℓp hℓK hΩE hΩcard ?_
  rw [← s.card_inf_K hℓ2 hPH hPℓ hPcard]
  exact Subgroup.card_dvd_of_le hle

theorem false_of_odd_torus
    (hJ : s.p ≠ 3 → JFacts) (hR : RFacts) {ℓ : ℕ} [Fact ℓ.Prime]
    (hℓσ : ℓ ∈ s.fr.σ) (hℓp : ℓ ≠ s.p)
    (h3 : s.p = 3 → ℓ ≠ 3 ∧ ¬ ℓ ∣ s.q ^ 2 - s.q + 1)
    (h5 : s.p = 5 → ℓ ≠ 7 ∧ ℓ ≠ 11 ∧ ℓ ≠ 19)
    (h4 : (s.q % 4 = 3 → ¬ ℓ ∣ s.q + 1) ∧ (s.q % 4 = 1 → ¬ ℓ ∣ s.q - 1)) : False := by
  have hℓ : ℓ.Prime := Fact.out
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hℓE : ℓ ∣ Nat.card s.fr.E := (Nat.mem_primeFactors.mp hℓσ).2.1
  have hℓ2 : ℓ ≠ 2 := fun h => by
    subst h
    exact (Nat.not_even_iff_odd.mpr s.fr.odd_card_E) (even_iff_two_dvd.mpr hℓE)
  have hℓK := s.dvd_card_K hJ hR hℓσ h3 h5
  obtain ⟨P₀, hP₀E, hP₀ℓ, hP₀ne, hP₀card⟩ := s.exists_sylow_E hℓE
  obtain ⟨Q₀, -, hQ₀K, hQ₀ℓ, hQ₀card⟩ :=
    exists_sylow_le_of_le (bot_le : ⊥ ≤ s.KX P₀) (IsPGroup.of_bot (p := ℓ))
  have hP₀C : P₀ ≤ Subgroup.centralizer (P₀ : Set G) := fun x hx =>
    s.E_le_centralizer hP₀E (hP₀E hx)
  have hQ₀C : Q₀ ≤ Subgroup.centralizer (P₀ : Set G) := hQ₀K.trans inf_le_right
  have hP₀N : P₀ ≤ Subgroup.normalizer (Q₀ : Set G) := fun x hx =>
    Subgroup.centralizer_le_normalizer _ (Subgroup.mem_centralizer_iff.mpr fun y hy =>
      (Subgroup.mem_centralizer_iff.mp (hQ₀C hy) x hx).symm)
  have hc := card_sup_mul_card_inf_of_le_normalizer hP₀N
  have hinf : Q₀ ⊓ P₀ = ⊥ := by
    rw [eq_bot_iff]
    rintro x ⟨hx1, hx2⟩
    have : x ∈ s.K ⊓ s.fr.E := ⟨(hQ₀K hx1).1, hP₀E hx2⟩
    rwa [s.fr.K_inf_E] at this
  rw [hinf, Subgroup.card_bot, mul_one, hQ₀card, hP₀card, ← pow_add] at hc
  have hQP : IsPGroup ℓ (Q₀ ⊔ P₀ : Subgroup G) := IsPGroup.of_card hc
  have hQPH : Q₀ ⊔ P₀ ≤ s.H :=
    sup_le ((hQ₀K.trans inf_le_left).trans s.K_le_H) (hP₀E.trans s.fr.E_le_H)
  obtain ⟨P, hQPP, hPH, hPℓ, hPcard⟩ := exists_sylow_le_of_le hQPH hQP
  have hP₀P : P₀ ≤ P := le_sup_right.trans hQPP
  have hsyl : (Nat.card (Subgroup.normalizer (P₀ : Set G))).factorization ℓ ≤
      (Nat.card (P ⊓ Subgroup.centralizer (P₀ : Set G) : Subgroup G)).factorization ℓ := by
    have h1 := s.factorization_card_normalizer_le hJ hR hℓ2 h3 h5 hP₀E hP₀ne hP₀ℓ
    have h2 : Nat.card (Q₀ ⊔ P₀ : Subgroup G) ∣
        Nat.card (P ⊓ Subgroup.centralizer (P₀ : Set G) : Subgroup G) :=
      Subgroup.card_dvd_of_le (le_inf hQPP (sup_le hQ₀C hP₀C))
    rw [hc] at h2
    have h2' := (hℓ.pow_dvd_iff_le_factorization Nat.card_pos.ne').mp h2
    omega
  have hPne : P ≠ ⊥ := fun h => hP₀ne (le_bot_iff.mp (h ▸ hP₀P))
  obtain ⟨z, hzZ, hz⟩ := exists_mem_center_orderOf hPℓ hPne
  have hZK := s.center_le_K hℓ2 hℓp hℓK hP₀E hP₀card hPH hPℓ hPcard hP₀P
  have hzK : z ∈ s.K := hZK hzZ
  have hcycZ : IsCyclic (P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) := by
    have hcyc : IsCyclic (P ⊓ s.K : Subgroup G) :=
      s.psl2Facts_K.cyclic ℓ hℓ hℓ2 hℓp _ inf_le_right (hPℓ.to_le inf_le_left)
    exact Subgroup.isCyclic_of_le (le_inf inf_le_left hZK)
  set M := Subgroup.centralizer ({z} : Set G) ⊓ Subgroup.normalizer (P : Set G) with hM
  have hPC : P ≤ Subgroup.centralizer ({s.J} : Set G) := hPH
  have hJP : s.J ∈ Subgroup.normalizer (P : Set G) := by
    refine JT.mem_normalizer_of_conj_mem fun a ha => ?_
    have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPC ha)
    rw [show s.J * a * s.J⁻¹ = a by rw [← h1, mul_inv_cancel_right]]
    exact ha
  have hJz : s.J ∈ Subgroup.centralizer ({z} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (s.commute_J (s.K_le_H hzK)).symm
  have hJM : s.J ∈ M := ⟨hJz, hJP⟩
  have hPM : P ≤ M := fun x hx => ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    (Subgroup.mem_centralizer_iff.mp hzZ.2 x hx), Subgroup.le_normalizer hx⟩
  have hM2 : (Nat.card M).factorization 2 = 1 := by
    have h1 := s.factorization_two_centralizer h4 hzK hz
    have h2 : (Nat.card M).factorization 2 ≤
        (Nat.card (Subgroup.centralizer ({z} : Set G))).factorization 2 :=
      (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').mpr
        (Subgroup.card_dvd_of_le inf_le_left) 2
    have h3' : 1 ≤ (Nat.card M).factorization 2 := by
      have h4' := Subgroup.orderOf_dvd_natCard M hJM
      rw [s.orderOf_J] at h4'
      exact (Nat.prime_two.dvd_iff_one_le_factorization Nat.card_pos.ne').mp h4'
    omega
  have hJ1 : (⟨s.J, hJM⟩ : M) ≠ 1 := fun h => s.J_ne_one (congrArg Subtype.val h)
  have hJ2 : (⟨s.J, hJM⟩ : M) * ⟨s.J, hJM⟩ = 1 := Subtype.ext s.J_mul_J
  obtain ⟨R, hJR⟩ := exists_sylow_mem_normalizer_of_two hℓ2 hM2 hJ1 hJ2
  have hPn : (P.subgroupOf M).Normal := normal_subgroupOf_of_le_normalizer inf_le_right
  have hPMℓ : IsPGroup ℓ (P.subgroupOf M) := hPℓ.comap_subtype
  have hPR : P.subgroupOf M ≤ R := hPMℓ.le_sylow_of_normal R
  have hPR' : P ≤ (R : Subgroup M).map M.subtype := fun x hx =>
    ⟨⟨x, hPM hx⟩, hPR (Subgroup.mem_subgroupOf.mpr hx), rfl⟩
  have hJR' :
      s.J ∈ Subgroup.normalizer (((R : Subgroup M).map M.subtype : Subgroup G) : Set G) := by
    refine JT.mem_normalizer_of_conj_mem fun x hx => ?_
    obtain ⟨y, hy, rfl⟩ := hx
    exact ⟨⟨s.J, hJM⟩ * y * (⟨s.J, hJM⟩ : M)⁻¹, (Subgroup.mem_normalizer_iff.mp hJR y).mp hy, rfl⟩
  have hPeq := s.eq_of_mem_normalizer_J hℓ2 hPH hPcard hP₀P hsyl (R.isPGroup.map _) hPR' hJR'
  obtain ⟨RG, hPRG⟩ := hPℓ.exists_le_sylow
  have hXM : (RG : Subgroup G) ⊓ Subgroup.normalizer (P : Set G) ≤ M := by
    rintro x ⟨hxR, hxN⟩
    refine ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_, hxN⟩
    have hxz : x * z * x⁻¹ ∈ P ⊓ Subgroup.centralizer (P : Set G) := by
      refine ⟨(Subgroup.mem_normalizer_iff.mp hxN z).mp hzZ.1,
        Subgroup.mem_centralizer_iff.mpr fun y hy => ?_⟩
      have hy' : x⁻¹ * y * x ∈ P := by
        have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hxN) y).mp hy
        simpa using this
      have h1 := Subgroup.mem_centralizer_iff.mp hzZ.2 _ hy'
      calc y * (x * z * x⁻¹) = x * ((x⁻¹ * y * x) * z) * x⁻¹ := by group
        _ = x * (z * (x⁻¹ * y * x)) * x⁻¹ := by rw [h1]
        _ = x * z * x⁻¹ * y := by group
    have hxzo : orderOf (x * z * x⁻¹) = ℓ := by
      rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hz]
    have hzpow : Subgroup.zpowers (x * z * x⁻¹) = Subgroup.zpowers z :=
      eq_of_card_eq_of_le_cyclic hcycZ (Subgroup.zpowers_le.mpr hxz)
        (Subgroup.zpowers_le.mpr hzZ) (by rw [Nat.card_zpowers, Nat.card_zpowers, hxzo, hz])
    have hmem : x * z * x⁻¹ ∈ Subgroup.zpowers z := hzpow ▸ Subgroup.mem_zpowers _
    obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp RG.isPGroup) ⟨x, hxR⟩
    rw [Subgroup.orderOf_mk] at hk
    have hxz' := commute_of_prime_order hℓ hz hmem hk
    calc x * z = (x * z * x⁻¹) * x := by group
      _ = z * x := by rw [hxz']
  have hX : (RG : Subgroup G) ⊓ Subgroup.normalizer (P : Set G) ≤ P := by
    intro x hx
    have hXℓ : IsPGroup ℓ
        (((RG : Subgroup G) ⊓ Subgroup.normalizer (P : Set G)).subgroupOf M) :=
      (RG.isPGroup.to_le inf_le_left).comap_subtype
    have hRX : (R : Subgroup M) ≤
        ((RG : Subgroup G) ⊓ Subgroup.normalizer (P : Set G)).subgroupOf M := by
      intro y hy
      have hyP : (y : G) ∈ (R : Subgroup M).map M.subtype := ⟨y, hy, rfl⟩
      rw [← hPeq] at hyP
      exact Subgroup.mem_subgroupOf.mpr ⟨hPRG hyP, Subgroup.le_normalizer hyP⟩
    have heq : (((RG : Subgroup G) ⊓ Subgroup.normalizer (P : Set G)).subgroupOf M) = R :=
      le_antisymm (R.maximal_isPGroup.2 hXℓ hRX) hRX
    have hxR : (⟨x, hXM hx⟩ : M) ∈ (R : Subgroup M) := by
      rw [← heq]
      exact Subgroup.mem_subgroupOf.mpr hx
    rw [hPeq]
    exact ⟨_, hxR, rfl⟩
  have hPRG' := eq_of_le_of_inf_normalizer_le RG.isPGroup hPRG hX
  refine false_of_perfect_of_metacyclic s.perfect hℓ2 RG ?_ ?_
  · rw [← hPRG']
    exact s.not_isMulCommutative hℓ2 hℓp hℓK hP₀E hP₀ℓ hP₀ne hPH hPℓ hPcard hP₀P
  · rw [← hPRG']
    exact s.isMetacyclic hℓ2 hℓp hP₀E hP₀card hPH hPℓ hPcard hP₀P

end Std

end CFSG.Walter.W67
