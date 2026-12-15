/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section4/Prop41C.lean`.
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
import CFSG.GroupTheory.PCore.Defs
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
import CFSG.LocalAnalysis.ComponentClassification.Helpers
import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
import CFSG.LocalAnalysis.RankThreeEvenClassification.SignalizerPrimeCompatibility
import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.Open.MatrixModelCore
import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Maps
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GeneratorRank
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
import CFSG.Walter.JRFacts
import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Cited
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section2
import CFSG.Walter.ReeOrder.JT.Section4E
import CFSG.Walter.ReeOrder.JT.Section4I
import CFSG.Walter.ReeOrder.JT.Section4IA
import CFSG.Walter.ReeOrder.Ward.ArithEight
import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
import CFSG.Walter.ReeOrder.Ward.Endgame
import CFSG.Walter.ReeOrder.Ward.Formula
import CFSG.Walter.ReeOrder.Ward.Fusion
import CFSG.Walter.ReeOrder.Ward.PSLData
import CFSG.Walter.ReeOrder.Ward.Parity
import CFSG.Walter.ReeOrder.Ward.Setup
import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
import CFSG.Walter.W67.Lemma21
import CFSG.Walter.W67.Lemma26i
import CFSG.Walter.W67.PSL2Aux
import CFSG.Walter.W67.Section4.Prop41A
import CFSG.Walter.W67.Section4.Prop41B
import CFSG.Walter.W67.Section4.Prop43cA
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

theorem eq_of_le_of_inf_normalizer_le {ℓ : ℕ} [Fact ℓ.Prime] {P R : Subgroup G}
    (hR : IsPGroup ℓ R) (hPR : P ≤ R) (h : R ⊓ Subgroup.normalizer (P : Set G) ≤ P) : P = R := by
  by_contra hne
  have hlt : P.subgroupOf R < ⊤ := by
    refine lt_of_le_of_ne le_top fun htop => hne (le_antisymm hPR fun x hx => ?_)
    have : (⟨x, hx⟩ : R) ∈ P.subgroupOf R := htop ▸ Subgroup.mem_top _
    exact this
  have hnil : Group.IsNilpotent R := hR.isNilpotent
  obtain ⟨y, hyN, hyP⟩ := IsConcreteLE.exists_of_lt
    (Group.normalizerCondition_of_isNilpotent (P.subgroupOf R) hlt)
  have hyNP : (y : G) ∈ Subgroup.normalizer (P : Set G) := by
    refine JT.mem_normalizer_of_conj_mem fun x hx => ?_
    exact (Subgroup.mem_normalizer_iff.mp hyN ⟨x, hPR hx⟩).mp hx
  exact hyP (h ⟨y.2, hyNP⟩)

omit [Finite G] in
theorem mem_centralizer_of_inv {P : Subgroup G} {J z : G} (hJP : P ≤ Subgroup.centralizer {J})
    (hJ2 : J * J = 1) (hz : J * z * J⁻¹ = z⁻¹) (hzN : z ∈ Subgroup.normalizer (P : Set G))
    (hodd : Odd (orderOf z)) : z ∈ Subgroup.centralizer (P : Set G) := by
  have hJinv : J⁻¹ = J := inv_eq_of_mul_eq_one_right hJ2
  rw [Subgroup.mem_centralizer_iff]
  intro a ha
  have hw : z * a * z⁻¹ * a⁻¹ ∈ P :=
    P.mul_mem ((Subgroup.mem_normalizer_iff.mp hzN a).mp ha) (P.inv_mem ha)
  have hJa : J * a = a * J := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hJP ha)).symm
  have hJw : J * (z * a * z⁻¹ * a⁻¹) = (z * a * z⁻¹ * a⁻¹) * J :=
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hJP hw)).symm
  have hzinv : J * z⁻¹ * J⁻¹ = z := by
    rw [show J * z⁻¹ * J⁻¹ = (J * z * J⁻¹)⁻¹ by group, hz, inv_inv]
  have h1 : J * (z * a * z⁻¹ * a⁻¹) * J⁻¹ = z⁻¹ * a * z * a⁻¹ := by
    have e : J * (z * a * z⁻¹ * a⁻¹) * J⁻¹ =
        (J * z * J⁻¹) * (J * a * J⁻¹) * (J * z⁻¹ * J⁻¹) * (J * a * J⁻¹)⁻¹ := by group
    rw [e, hz, hzinv, show J * a * J⁻¹ = a by rw [hJa, mul_inv_cancel_right]]
  have h2 : J * (z * a * z⁻¹ * a⁻¹) * J⁻¹ = z * a * z⁻¹ * a⁻¹ := by
    rw [hJw, mul_inv_cancel_right]
  have h3 : z⁻¹ * a * z = z * a * z⁻¹ := by
    have := h1.symm.trans h2
    have := congrArg (· * a) this
    simpa using this
  have h4 : (z * z) * a = a * (z * z) := by
    calc (z * z) * a = z * (z * a * z⁻¹) * z := by group
      _ = z * (z⁻¹ * a * z) * z := by rw [h3]
      _ = a * (z * z) := by group
  obtain ⟨k, hk⟩ := hodd
  have hzz : z = (z * z) ^ (k + 1) := by
    rw [← pow_two, ← pow_mul, show 2 * (k + 1) = 2 * k + 1 + 1 by ring, pow_succ, ← hk,
      pow_orderOf_eq_one, one_mul]
  rw [hzz]
  exact ((Commute.pow_left h4 (k + 1))).eq.symm

namespace Std

variable (s : Std G)

theorem card_H :
    Nat.card s.H = 2 * (Nat.card s.K * Nat.card s.fr.E) := by
  have hIDP := s.fr.isInternalDirectProduct_H
  have hc : ∀ x ∈ Subgroup.zpowers s.J, ∀ y ∈ s.K ⊔ s.fr.E, x * y = y * x := by
    intro x hx y hy
    have hyH : y ∈ s.H := (sup_le s.K_le_H s.fr.E_le_H) hy
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    exact ((Commute.zpow_left (s.commute_J hyH).symm n)).eq
  obtain ⟨h1, -⟩ := card_sup_mul_card_inf_of_commute _ _ hc
  rw [hIDP.1, disjoint_iff.mp hIDP.2.1, Subgroup.card_bot, mul_one, s.card_zpowers_J] at h1
  have hEN : s.fr.E ≤ Subgroup.normalizer (s.K : Set G) := s.fr.E_le_H.trans s.H_le_normalizer
  have h2 := card_sup_mul_card_inf_of_le_normalizer hEN
  rw [s.fr.K_inf_E, Subgroup.card_bot, mul_one] at h2
  rw [h1, h2]

theorem factorization_card_H
    {ℓ : ℕ} (hℓ : ℓ.Prime) (hℓ2 : ℓ ≠ 2) :
    (Nat.card s.H).factorization ℓ =
      (Nat.card s.K).factorization ℓ + (Nat.card s.fr.E).factorization ℓ := by
  rw [s.card_H, Nat.factorization_mul (by norm_num) (Nat.mul_ne_zero Nat.card_pos.ne'
    Nat.card_pos.ne'), Finsupp.add_apply, Nat.factorization_mul Nat.card_pos.ne'
    Nat.card_pos.ne', Finsupp.add_apply,
    Nat.factorization_eq_zero_of_not_dvd (fun h => hℓ2 ((Nat.prime_dvd_prime_iff_eq hℓ
      Nat.prime_two).mp h)), zero_add]

theorem card_inf_K
    {ℓ : ℕ} [Fact ℓ.Prime] (hℓ2 : ℓ ≠ 2) {P : Subgroup G} (hPH : P ≤ s.H)
    (hPℓ : IsPGroup ℓ P) (hPcard : Nat.card P = ℓ ^ (Nat.card s.H).factorization ℓ) :
    Nat.card (P ⊓ s.K : Subgroup G) = ℓ ^ (Nat.card s.K).factorization ℓ := by
  have hℓ : ℓ.Prime := Fact.out
  have hPN : P ≤ Subgroup.normalizer (s.K : Set G) := hPH.trans s.H_le_normalizer
  have hc := card_sup_mul_card_inf_of_le_normalizer hPN
  have hdvd : Nat.card (s.K ⊔ P : Subgroup G) ∣ Nat.card s.H :=
    Subgroup.card_dvd_of_le (sup_le s.K_le_H hPH)
  obtain ⟨m, hm⟩ := (hPℓ.to_le (inf_le_left : P ⊓ s.K ≤ P)).exists_card_eq
  have hm' : Nat.card (s.K ⊓ P : Subgroup G) = ℓ ^ m := by rw [inf_comm]; exact hm
  rw [hm'] at hc
  have hKne := (Nat.card_pos (α := s.K)).ne'
  have hle1 : m ≤ (Nat.card s.K).factorization ℓ :=
    (hℓ.pow_dvd_iff_le_factorization hKne).mp (hm ▸ Subgroup.card_dvd_of_le inf_le_right)
  have hle2 : (Nat.card s.K).factorization ℓ ≤ m := by
    have h1 : Nat.card (s.K ⊔ P : Subgroup G) * ℓ ^ m = Nat.card s.K * ℓ ^
        (Nat.card s.H).factorization ℓ := by rw [hc, hPcard]
    have h2 := (Nat.factorization_le_iff_dvd (Nat.card_pos (α := (s.K ⊔ P : Subgroup G))).ne'
      (Nat.card_pos (α := s.H)).ne').mpr hdvd ℓ
    have h3 := congrArg (fun n => n.factorization ℓ) h1
    rw [Nat.factorization_mul (Nat.card_pos (α := (s.K ⊔ P : Subgroup G))).ne'
      (pow_ne_zero _ hℓ.ne_zero), Nat.factorization_mul hKne (pow_ne_zero _ hℓ.ne_zero),
      Finsupp.add_apply, Finsupp.add_apply, Nat.factorization_pow_self hℓ,
      Nat.factorization_pow_self hℓ] at h3
    rw [s.factorization_card_H hℓ hℓ2] at h2 h3
    omega
  rw [hm, le_antisymm hle1 hle2]

theorem five_lt_q' : 5 < s.q := by
  have h3 := s.three_lt_q
  have h8 := s.mod_eight
  by_contra h
  have hq5 : s.q = 5 := by omega
  have hpf : s.p ^ s.f = 5 := hq5
  obtain ⟨hp5, hf1⟩ := (Nat.prime_five.pow_eq_iff).mp hpf
  obtain ⟨hdvd, -, -⟩ := lemma_2_6_i G s.toHyp s.fr le_rfl s.E_ne_bot
  rw [s.eX_eq, hf1] at hdvd
  apply s.E_ne_bot
  exact Subgroup.card_eq_one.mp (Nat.dvd_one.mp hdvd)

theorem psl2Facts_K :
    JT.PSL2Facts s.K s.p s.f :=
  JT.psl2Facts s.K s.iso s.p_ne_two s.five_lt_q'

theorem card_K : Nat.card s.K = s.q * (s.q ^ 2 - 1) / 2 :=
  PSL2Sub.card_eq s.iso s.odd_p s.f_pos

theorem sup_eq
    {ℓ : ℕ} [Fact ℓ.Prime] (hℓ2 : ℓ ≠ 2) {P₀ P : Subgroup G} (hP₀E : P₀ ≤ s.fr.E)
    (hP₀card : Nat.card P₀ = ℓ ^ (Nat.card s.fr.E).factorization ℓ) (hPH : P ≤ s.H)
    (hPℓ : IsPGroup ℓ P) (hPcard : Nat.card P = ℓ ^ (Nat.card s.H).factorization ℓ)
    (hP₀P : P₀ ≤ P) : (P ⊓ s.K) ⊔ P₀ = P := by
  have hℓ : ℓ.Prime := Fact.out
  have hP₀N : P₀ ≤ Subgroup.normalizer ((P ⊓ s.K : Subgroup G) : Set G) := fun x hx =>
    normalizer_inf_normalizer_le P s.K ⟨Subgroup.le_normalizer (hP₀P hx),
      s.H_le_normalizer (hPH (hP₀P hx))⟩
  have hc := card_sup_mul_card_inf_of_le_normalizer hP₀N
  have hinf : (P ⊓ s.K) ⊓ P₀ = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    have : x ∈ s.K ⊓ s.fr.E := ⟨hx.1.2, hP₀E hx.2⟩
    rwa [s.fr.K_inf_E] at this
  rw [hinf, Subgroup.card_bot, mul_one, s.card_inf_K hℓ2 hPH hPℓ hPcard, hP₀card] at hc
  refine Subgroup.eq_of_le_of_card_ge (sup_le inf_le_left hP₀P) ?_
  rw [hc, hPcard, s.factorization_card_H hℓ hℓ2, pow_add]

theorem isMetacyclic
    {ℓ : ℕ} [Fact ℓ.Prime] (hℓ2 : ℓ ≠ 2) (hℓp : ℓ ≠ s.p) {P₀ P : Subgroup G}
    (hP₀E : P₀ ≤ s.fr.E) (hP₀card : Nat.card P₀ = ℓ ^ (Nat.card s.fr.E).factorization ℓ)
    (hPH : P ≤ s.H) (hPℓ : IsPGroup ℓ P)
    (hPcard : Nat.card P = ℓ ^ (Nat.card s.H).factorization ℓ) (hP₀P : P₀ ≤ P) :
    JT.IsMetacyclic P := by
  have hℓ : ℓ.Prime := Fact.out
  have hsup := s.sup_eq hℓ2 hP₀E hP₀card hPH hPℓ hPcard hP₀P
  have hP₁P : P ⊓ s.K ≤ P := inf_le_left
  set C : Subgroup P := (P ⊓ s.K).subgroupOf P with hC
  have hCn : C.Normal := by
    refine normal_subgroupOf_of_le_normalizer fun x hx => ?_
    exact normalizer_inf_normalizer_le P s.K ⟨Subgroup.le_normalizer hx,
      s.H_le_normalizer (hPH hx)⟩
  have hcycK : IsCyclic (P ⊓ s.K : Subgroup G) :=
    s.psl2Facts_K.cyclic ℓ hℓ hℓ2 hℓp _ inf_le_right (hPℓ.to_le inf_le_left)
  have hcycC : IsCyclic C :=
    isCyclic_of_surjective (Subgroup.subgroupOfEquivOfLe hP₁P).symm.toMonoidHom
      (Subgroup.subgroupOfEquivOfLe hP₁P).symm.surjective
  have hcycE : IsCyclic s.fr.E := by
    obtain ⟨g, hg⟩ := s.exists_E_eq_zpowers
    rw [hg]
    infer_instance
  have hcyc0 : IsCyclic P₀ := Subgroup.isCyclic_of_le hP₀E
  set f : P₀ →* P ⧸ C := (QuotientGroup.mk' C).comp (Subgroup.inclusion hP₀P)
  have hf : Function.Surjective f := by
    intro y
    obtain ⟨x, rfl⟩ := QuotientGroup.mk'_surjective C y
    have hxP : (x : G) ∈ (P ⊓ s.K) ⊔ P₀ := by rw [hsup]; exact x.2
    have hN : P₀ ≤ Subgroup.normalizer ((P ⊓ s.K : Subgroup G) : Set G) := fun z hz =>
      normalizer_inf_normalizer_le P s.K ⟨Subgroup.le_normalizer (hP₀P hz),
        s.H_le_normalizer (hPH (hP₀P hz))⟩
    obtain ⟨a, ha, b, hb, hab⟩ := (mem_sup_iff_of_le_normalizer hN).mp hxP
    refine ⟨⟨b, hb⟩, ?_⟩
    change (QuotientGroup.mk' C) (Subgroup.inclusion hP₀P ⟨b, hb⟩) = QuotientGroup.mk' C x
    rw [QuotientGroup.mk'_apply, QuotientGroup.mk'_apply, QuotientGroup.eq]
    change (⟨b, hP₀P hb⟩ : P)⁻¹ * x ∈ C
    rw [hC, Subgroup.mem_subgroupOf]
    have : ((⟨b, hP₀P hb⟩ : P)⁻¹ * x : P) = b⁻¹ * a * b := by
      simp only [Subgroup.coe_mul, Subgroup.coe_inv]
      rw [← hab]
      group
    rw [this]
    exact (Subgroup.mem_normalizer_iff.mp (hN (P₀.inv_mem hb)) a).mp ha |> fun h => by
      simpa [mul_assoc] using h
  exact ⟨C, hCn, hcycC, isCyclic_of_surjective f hf⟩

theorem not_pow_dvd_card_KX
    {ℓ : ℕ} [Fact ℓ.Prime] (hℓ2 : ℓ ≠ 2) (hℓp : ℓ ≠ s.p)
    (hℓK : ℓ ∣ Nat.card s.K) {Ω : Subgroup G} (hΩE : Ω ≤ s.fr.E) (hΩcard : Nat.card Ω = ℓ) :
    ¬ ℓ ^ (Nat.card s.K).factorization ℓ ∣ Nat.card (s.KX Ω) := by
  intro h1
  have hℓ : ℓ.Prime := Fact.out
  have hΩne : Ω ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hΩcard
    exact hℓ.one_lt.ne hΩcard
  obtain ⟨hdvd, ⟨eK⟩, -⟩ := lemma_2_6_i G s.toHyp s.fr hΩE hΩne
  have heΩ : s.eX Ω = ℓ := by rw [s.eX_eq, hΩcard]
  have hfe : 0 < s.f / s.eX Ω := by
    rw [heΩ]
    exact Nat.div_pos (Nat.le_of_dvd s.f_pos (heΩ ▸ hdvd)) hℓ.pos
  have hKΩ' := PSL2Sub.card_eq eK s.odd_p hfe
  rw [heΩ] at hKΩ' hdvd
  set r := s.p ^ (s.f / ℓ) with hr
  have hKΩ : Nat.card (s.KX Ω) = r * (r ^ 2 - 1) / 2 := hKΩ'
  set v := (Nat.card s.K).factorization ℓ with hv
  have hv1 : 1 ≤ v := (hℓ.dvd_iff_one_le_factorization Nat.card_pos.ne').mp hℓK
  rw [hKΩ] at h1
  have hcopr : Nat.Coprime (ℓ ^ v) r := by
    apply Nat.Coprime.pow_left
    rw [hr]
    apply Nat.Coprime.pow_right
    exact (Nat.coprime_primes hℓ Fact.out).mpr hℓp
  have h2 : ℓ ^ v ∣ r ^ 2 - 1 :=
    hcopr.dvd_of_dvd_mul_left (h1.trans (Nat.div_dvd_of_dvd ((by
      have hodd : Odd r := s.odd_p.pow
      have : Even (r ^ 2 - 1) := by
        rw [Nat.even_sub (Nat.one_le_pow _ _ hodd.pos)]
        simp [Nat.even_pow, Nat.not_even_iff_odd.mpr hodd]
      exact (even_iff_two_dvd.mp this).mul_left _ : 2 ∣ r * (r ^ 2 - 1)))))
  have h3 := pow_succ_dvd_pow_sub_one hℓ (Nat.one_le_pow _ _ (Nat.one_le_pow _ _
    (Nat.Prime.pos Fact.out))) hv1 h2
  have hq : (r ^ 2) ^ ℓ = s.q ^ 2 := by
    have h1 : r ^ ℓ = s.q := by
      rw [hr, ← pow_mul, Nat.div_mul_cancel hdvd]
      rfl
    rw [← pow_mul, mul_comm, pow_mul, h1]
  rw [hq] at h3
  have h4 : ℓ ^ (v + 1) ∣ Nat.card s.K := by
    rw [s.card_K]
    have h2' : 2 ∣ s.q * (s.q ^ 2 - 1) := by
      have hodd : Odd s.q := s.odd_p.pow
      have : Even (s.q ^ 2 - 1) := by
        rw [Nat.even_sub (Nat.one_le_pow _ _ hodd.pos)]
        simp [Nat.even_pow, Nat.not_even_iff_odd.mpr hodd]
      exact (even_iff_two_dvd.mp this).mul_left _
    obtain ⟨c, hc⟩ := h2'
    rw [hc, Nat.mul_div_cancel_left _ (by norm_num)]
    have h5 : ℓ ^ (v + 1) ∣ 2 * c := hc ▸ h3.mul_left s.q
    exact (Nat.Coprime.pow_left (v + 1) ((Nat.coprime_primes hℓ Nat.prime_two).mpr
      hℓ2)).dvd_of_dvd_mul_left h5
  have := (hℓ.pow_dvd_iff_le_factorization Nat.card_pos.ne').mp h4
  omega

theorem not_isMulCommutative
    {ℓ : ℕ} [Fact ℓ.Prime] (hℓ2 : ℓ ≠ 2) (hℓp : ℓ ≠ s.p)
    (hℓK : ℓ ∣ Nat.card s.K) {P₀ P : Subgroup G} (hP₀E : P₀ ≤ s.fr.E)
    (hP₀ℓ : IsPGroup ℓ P₀) (hP₀ne : P₀ ≠ ⊥) (hPH : P ≤ s.H) (hPℓ : IsPGroup ℓ P)
    (hPcard : Nat.card P = ℓ ^ (Nat.card s.H).factorization ℓ) (hP₀P : P₀ ≤ P) :
    ¬ IsMulCommutative P := by
  intro hab
  have hℓ : ℓ.Prime := Fact.out
  have hℓP₀ : ℓ ∣ Nat.card P₀ := by
    obtain ⟨k, hk⟩ := hP₀ℓ.exists_card_eq
    have hk0 : k ≠ 0 := by
      intro h0
      rw [h0, pow_zero] at hk
      exact hP₀ne (Subgroup.card_eq_one.mp hk)
    rw [hk]
    exact dvd_pow_self ℓ hk0
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := P₀) ℓ hℓP₀
  set Ω := Subgroup.zpowers (x : G) with hΩ
  have hΩE : Ω ≤ s.fr.E := Subgroup.zpowers_le.mpr (hP₀E x.2)
  have hΩcard : Nat.card Ω = ℓ := by rw [Nat.card_zpowers, Subgroup.orderOf_coe, hx]
  have hP₁ : P ⊓ s.K ≤ s.KX Ω := by
    intro y hy
    refine ⟨hy.2, Subgroup.mem_centralizer_iff.mpr fun w hw => ?_⟩
    have hwP : w ∈ P := hP₀P ((Subgroup.zpowers_le.mpr x.2) hw)
    exact congrArg Subtype.val (hab.is_comm.comm ⟨w, hwP⟩ ⟨y, hy.1⟩)
  refine s.not_pow_dvd_card_KX hℓ2 hℓp hℓK hΩE hΩcard ?_
  rw [← s.card_inf_K hℓ2 hPH hPℓ hPcard]
  exact Subgroup.card_dvd_of_le hP₁

theorem eq_of_mem_normalizer_J {ℓ : ℕ} [Fact ℓ.Prime] (hℓ2 : ℓ ≠ 2) {P₀ P R : Subgroup G}
    (hPH : P ≤ s.H) (hPcard : Nat.card P = ℓ ^ (Nat.card s.H).factorization ℓ)
    (hP₀P : P₀ ≤ P)
    (hsyl : (Nat.card (Subgroup.normalizer (P₀ : Set G))).factorization ℓ ≤
      (Nat.card (P ⊓ Subgroup.centralizer (P₀ : Set G) : Subgroup G)).factorization ℓ)
    (hR : IsPGroup ℓ R) (hPR : P ≤ R) (hJR : s.J ∈ Subgroup.normalizer (R : Set G)) :
    P = R := by
  have hℓ : ℓ.Prime := Fact.out
  have hJ2 : s.J * s.J = 1 := s.J_mul_J
  have hJinv : s.J⁻¹ = s.J := s.J_inv
  have hPC : P ≤ Subgroup.centralizer ({s.J} : Set G) := hPH
  have hJP : s.J ∈ Subgroup.normalizer (P : Set G) := by
    refine JT.mem_normalizer_of_conj_mem fun a ha => ?_
    have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPC ha)
    rw [show s.J * a * s.J⁻¹ = a by rw [← h1, mul_inv_cancel_right]]
    exact ha
  have hRH : R ⊓ s.H = P := by
    refine (Subgroup.eq_of_le_of_card_ge (le_inf hPR hPH) ?_).symm
    obtain ⟨k, hk⟩ := (hR.to_le (inf_le_left : R ⊓ s.H ≤ R)).exists_card_eq
    have h1 : ℓ ^ k ∣ Nat.card s.H := hk ▸ Subgroup.card_dvd_of_le inf_le_right
    have h2 := (hℓ.pow_dvd_iff_le_factorization Nat.card_pos.ne').mp h1
    rw [hk, hPcard]
    exact Nat.pow_le_pow_right hℓ.pos h2
  have hRC : R ⊓ Subgroup.centralizer (P₀ : Set G) ≤ P := by
    have hle : P ⊓ Subgroup.centralizer (P₀ : Set G) ≤ R ⊓ Subgroup.centralizer (P₀ : Set G) :=
      inf_le_inf_right _ hPR
    have heq : P ⊓ Subgroup.centralizer (P₀ : Set G) =
        R ⊓ Subgroup.centralizer (P₀ : Set G) := by
      refine Subgroup.eq_of_le_of_card_ge hle ?_
      obtain ⟨k, hk⟩ := (hR.to_le (inf_le_left : R ⊓ Subgroup.centralizer (P₀ : Set G) ≤ R)
        ).exists_card_eq
      obtain ⟨m, hm⟩ := ((hR.to_le hPR).to_le
        (inf_le_left : P ⊓ Subgroup.centralizer (P₀ : Set G) ≤ P)).exists_card_eq
      have h1 : ℓ ^ k ∣ Nat.card (Subgroup.normalizer (P₀ : Set G)) :=
        hk ▸ Subgroup.card_dvd_of_le (inf_le_right.trans (Subgroup.centralizer_le_normalizer _))
      have h2 := (hℓ.pow_dvd_iff_le_factorization Nat.card_pos.ne').mp h1
      rw [hm, Nat.factorization_pow_self hℓ] at hsyl
      rw [hk, hm]
      exact Nat.pow_le_pow_right hℓ.pos (h2.trans hsyl)
    rw [← heq]
    exact inf_le_left
  apply eq_of_le_of_inf_normalizer_le hR hPR
  rintro x ⟨hxR, hxN⟩
  have hJxR : s.J * x * s.J⁻¹ ∈ R := (Subgroup.mem_normalizer_iff.mp hJR x).mp hxR
  have hJxN : s.J * x * s.J⁻¹ ∈ Subgroup.normalizer (P : Set G) :=
    Subgroup.mul_mem _ (Subgroup.mul_mem _ hJP hxN) (Subgroup.inv_mem _ hJP)
  set y := (s.J * x * s.J⁻¹)⁻¹ * x with hy
  have hyR : y ∈ R := R.mul_mem (R.inv_mem hJxR) hxR
  have hyN : y ∈ Subgroup.normalizer (P : Set G) :=
    Subgroup.mul_mem _ (Subgroup.inv_mem _ hJxN) hxN
  have hJy : s.J * y * s.J⁻¹ = y⁻¹ := by
    rw [hy]
    have e1 : s.J * ((s.J * x * s.J⁻¹)⁻¹ * x) * s.J⁻¹ =
        (s.J * s.J) * x⁻¹ * s.J⁻¹ * x * s.J⁻¹ := by group
    have e2 : ((s.J * x * s.J⁻¹)⁻¹ * x)⁻¹ = x⁻¹ * s.J * x * s.J⁻¹ := by group
    rw [e1, e2, hJ2, one_mul, hJinv]
  have hyodd : Odd (orderOf y) := by
    obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp hR) ⟨y, hyR⟩
    rw [Subgroup.orderOf_mk] at hk
    rw [hk]
    exact (hℓ.odd_of_ne_two hℓ2).pow
  obtain ⟨k, hk⟩ := hyodd
  set z := y ^ (k + 1) with hz
  have hzz : z * z = y := by
    rw [hz, ← pow_two, ← pow_mul, show (k + 1) * 2 = 2 * k + 1 + 1 by ring, pow_succ, ← hk,
      pow_orderOf_eq_one, one_mul]
  have hzR : z ∈ R := R.pow_mem hyR _
  have hzN : z ∈ Subgroup.normalizer (P : Set G) := Subgroup.pow_mem _ hyN _
  have hJz : s.J * z * s.J⁻¹ = z⁻¹ := by rw [hz, ← conj_pow, hJy, inv_pow]
  have hzodd : Odd (orderOf z) := by
    obtain ⟨m, hm⟩ := (IsPGroup.iff_orderOf.mp hR) ⟨z, hzR⟩
    rw [Subgroup.orderOf_mk] at hm
    rw [hm]
    exact (hℓ.odd_of_ne_two hℓ2).pow
  have hc : s.J * (x * z⁻¹) * s.J⁻¹ = x * z⁻¹ := by
    have e1 : s.J * (x * z⁻¹) * s.J⁻¹ = (s.J * x * s.J⁻¹) * (s.J * z⁻¹ * s.J⁻¹) := by group
    have e2 : s.J * z⁻¹ * s.J⁻¹ = z := by
      rw [show s.J * z⁻¹ * s.J⁻¹ = (s.J * z * s.J⁻¹)⁻¹ by group, hJz, inv_inv]
    rw [e1, e2]
    have : x * z⁻¹ = (s.J * x * s.J⁻¹) * (z * z) * z⁻¹ := by
      rw [hzz, hy]; group
    rw [this]
    group
  have hcP : x * z⁻¹ ∈ P := by
    rw [← hRH]
    refine ⟨R.mul_mem hxR (R.inv_mem hzR), CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
    calc x * z⁻¹ * s.J = (s.J * (x * z⁻¹) * s.J⁻¹) * s.J := by rw [hc]
      _ = s.J * (x * z⁻¹) := by group
  have hzC := mem_centralizer_of_inv hPC hJ2 hJz hzN hzodd
  have hzP : z ∈ P := hRC ⟨hzR, Subgroup.centralizer_le hP₀P hzC⟩
  have : x = (x * z⁻¹) * z := by group
  rw [this]
  exact P.mul_mem hcP hzP

end Std

end CFSG.Walter.W67
