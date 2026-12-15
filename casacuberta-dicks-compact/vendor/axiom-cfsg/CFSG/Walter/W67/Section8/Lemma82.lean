/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section8/Lemma82.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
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
public import CFSG.GroupTheory.CyclicSylowNormalOddComplement
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Maps
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Res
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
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
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4E
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section7N
public import CFSG.Walter.ReeOrder.JT.Section7R
public import CFSG.Walter.ReeOrder.JTMain
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.PBlock
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.PSLWard
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.Lemma26i
public import CFSG.Walter.W67.Section8.CentralLift
public import CFSG.Walter.W67.Section8.Lemma81
public import CFSG.Walter.W67.Statements
public import CFSG.Walter.W67.W1Basic
public import CFSG.Walter.W67.W2Basic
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
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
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

open scoped MatrixGroups

namespace Lemma82

variable {G : Type} [Group G] {L : Type} [Group L]

@[expose] noncomputable def proj (Z : Subgroup G) [Z.Normal] (e : (G ⧸ Z) ≃* L) : G →* L :=
  e.toMonoidHom.comp (QuotientGroup.mk' Z)

theorem proj_surjective (Z : Subgroup G) [Z.Normal] (e : (G ⧸ Z) ≃* L) :
    Function.Surjective (proj Z e) :=
  e.surjective.comp (QuotientGroup.mk'_surjective Z)

theorem ker_proj (Z : Subgroup G) [Z.Normal] (e : (G ⧸ Z) ≃* L) : (proj Z e).ker = Z := by
  ext x
  simp only [proj, MonoidHom.mem_ker, MonoidHom.comp_apply, MulEquiv.coe_toMonoidHom,
    QuotientGroup.mk'_apply]
  rw [map_eq_one_iff e e.injective, QuotientGroup.eq_one_iff]

theorem exists_eq_zpowers {X : Type*} [Group X] (H : Subgroup X) [IsCyclic H] :
    ∃ g : X, H = Subgroup.zpowers g := by
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := H)
  refine ⟨g, ?_⟩
  ext x
  constructor
  · intro hx
    obtain ⟨k, hk⟩ := hg ⟨x, hx⟩
    exact ⟨k, by simpa using congrArg Subtype.val hk⟩
  · rintro ⟨k, rfl⟩
    exact H.zpow_mem g.2 k

theorem map_conj_eq_of_mem_normalizer {X : Type*} [Group X] {H : Subgroup X} {g : X}
    (hg : g ∈ Subgroup.normalizer (H : Set X)) : H.map (MulAut.conj g).toMonoidHom = H := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp hg y).mp hy
  · intro hx
    refine ⟨g⁻¹ * x * g, ?_, by simp [MulAut.conj_apply, mul_assoc]⟩
    have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) x).mp hx
    simpa [mul_assoc] using this

theorem oddMultiplier_of_eq {p : ℕ} [Fact p.Prime] (hp : p = 3) {n : ℕ} (hn : Odd n)
    (h : S_psl2_three_oddMultiplier) : OddMultiplierTrivial (PSL(2, GaloisField p n)) := by
  subst hp
  exact h n hn

theorem p_eq_three_and_odd_f [Finite L] (hL : JRGroup L) (hR1 : hL.R1) :
    hL.p = 3 ∧ Odd hL.f := by
  obtain ⟨⟨n, hn, hqn⟩, -⟩ := hR1
  have hq : hL.p ^ hL.f = 3 ^ n := hqn
  have hn0 : n ≠ 0 := by rintro rfl; exact absurd hn (by decide)
  have h3 : 3 ∣ hL.p := by
    have : 3 ∣ hL.p ^ hL.f := by rw [hq]; exact dvd_pow_self 3 hn0
    exact Nat.Prime.dvd_of_dvd_pow Nat.prime_three this
  have hp : hL.p = 3 :=
    ((Nat.prime_dvd_prime_iff_eq Nat.prime_three (Fact.out : hL.p.Prime)).mp h3).symm
  refine ⟨hp, ?_⟩
  rw [hp] at hq
  have hfn : hL.f = n := Nat.pow_right_injective (by norm_num : 2 ≤ 3) hq
  rw [hfn]
  exact hn

section Construction

variable [Finite L] (hL : JRGroup L) (Z : Subgroup G) [Z.Normal] (e : (G ⧸ Z) ≃* L)

@[expose] noncomputable def Ktil : Subgroup G := hL.K.comap (proj Z e)

@[expose] noncomputable def K₀ : Subgroup G := ⁅Ktil hL Z e, Ktil hL Z e⁆

theorem map_Ktil : (Ktil hL Z e).map (proj Z e) = hL.K :=
  Subgroup.map_comap_eq_self_of_surjective (proj_surjective Z e) _

theorem map_K₀ (hq : 3 < hL.q) : (K₀ hL Z e).map (proj Z e) = hL.K := by
  rw [K₀, Subgroup.map_commutator, map_Ktil]
  exact PSL2Sub.commutator_eq hL.iso hL.f_pos hq

theorem K₀_le_Ktil : K₀ hL Z e ≤ Ktil hL Z e := Subgroup.commutator_le_self _

theorem Ktil_eq (hq : 3 < hL.q) : Ktil hL Z e = K₀ hL Z e ⊔ Z := by
  have h := Subgroup.comap_map_eq (proj Z e) (K₀ hL Z e)
  rw [map_K₀ hL Z e hq, ker_proj] at h
  exact h

theorem commutator_K₀ (hq : 3 < hL.q) (hZc : Z ≤ Subgroup.center G) :
    ⁅K₀ hL Z e, K₀ hL Z e⁆ = K₀ hL Z e := by
  rw [← CentralLift.commutator_sup_eq hZc, ← Ktil_eq hL Z e hq]
  rfl

@[expose] noncomputable def psi : K₀ hL Z e →* hL.K :=
  ((proj Z e).comp (K₀ hL Z e).subtype).codRestrict hL.K
    (fun x => K₀_le_Ktil hL Z e x.2)

theorem psi_apply (x : K₀ hL Z e) : (psi hL Z e x : L) = proj Z e x := rfl

theorem psi_surjective (hq : 3 < hL.q) : Function.Surjective (psi hL Z e) := by
  intro y
  have hy : (y : L) ∈ (K₀ hL Z e).map (proj Z e) := by rw [map_K₀ hL Z e hq]; exact y.2
  obtain ⟨x, hx, hxy⟩ := hy
  exact ⟨⟨x, hx⟩, Subtype.ext hxy⟩

theorem ker_psi : (psi hL Z e).ker = Z.subgroupOf (K₀ hL Z e) := by
  ext x
  have hk : proj Z e x = 1 ↔ (x : G) ∈ Z := by rw [← MonoidHom.mem_ker, ker_proj]
  rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf, ← hk]
  constructor
  · intro h
    have := congrArg Subtype.val h
    rwa [psi_apply] at this
  · intro h
    exact Subtype.ext (by rw [psi_apply]; exact h)

theorem K₀_inf_eq_bot [Finite G] (hq : 3 < hL.q) (hR1 : hL.R1)
    (hZc : Z ≤ Subgroup.center G) (hZo : Odd (Nat.card Z)) (hM : S_psl2_three_oddMultiplier) :
    K₀ hL Z e ⊓ Z = ⊥ := by
  obtain ⟨hp3, hfodd⟩ := p_eq_three_and_odd_f hL hR1
  have hmult := oddMultiplier_of_eq hp3 hfodd hM
  set Z' : Subgroup (K₀ hL Z e) := Z.subgroupOf (K₀ hL Z e) with hZ'
  have : Z'.Normal := Subgroup.Normal.subgroupOf ‹_› _
  have hZ'c : Z' ≤ Subgroup.center (K₀ hL Z e) := by
    intro z hz
    rw [Subgroup.mem_center_iff]
    intro k
    exact Subtype.ext ((Subgroup.mem_center_iff.mp (hZc (Subgroup.mem_subgroupOf.mp hz))) k)
  have hZ'o : Odd (Nat.card Z') := by
    have h1 : Nat.card Z' = Nat.card (Z'.map (K₀ hL Z e).subtype) :=
      (Subgroup.card_map_of_injective (K₀ hL Z e).subtype_injective).symm
    have h2 : Z'.map (K₀ hL Z e).subtype ≤ Z := by
      rintro _ ⟨x, hx, rfl⟩
      exact Subgroup.mem_subgroupOf.mp hx
    rw [h1]
    exact Odd.of_dvd_nat hZo (Subgroup.card_dvd_of_le h2)
  have hperf : commutator (K₀ hL Z e) = ⊤ := by
    apply Subgroup.map_injective (K₀ hL Z e).subtype_injective
    rw [Subgroup.map_subtype_commutator, commutator_K₀ hL Z e hq hZc, ← MonoidHom.range_eq_map,
      Subgroup.range_subtype]
  have hiso : Nonempty ((K₀ hL Z e ⧸ Z') ≃* PSL(2, GaloisField hL.p hL.f)) :=
    ⟨(QuotientGroup.quotientMulEquivOfEq (ker_psi hL Z e).symm).trans
      ((QuotientGroup.quotientKerEquivOfSurjective _ (psi_surjective hL Z e hq)).trans hL.iso)⟩
  have hbot := hmult (K₀ hL Z e) Z' hZ'c hZ'o hperf hiso
  rw [eq_bot_iff]
  intro x hx
  have : (⟨x, hx.1⟩ : K₀ hL Z e) ∈ Z' := Subgroup.mem_subgroupOf.mpr hx.2
  rw [hbot, Subgroup.mem_bot] at this
  exact (Subgroup.mem_bot).mpr (congrArg Subtype.val this)

@[expose] noncomputable def isoK₀ [Finite G] (hq : 3 < hL.q) (hR1 : hL.R1)
    (hZc : Z ≤ Subgroup.center G) (hZo : Odd (Nat.card Z)) (hM : S_psl2_three_oddMultiplier) :
    K₀ hL Z e ≃* hL.K :=
  MulEquiv.ofBijective (psi hL Z e) ⟨by
    rw [← MonoidHom.ker_eq_bot_iff, ker_psi, eq_bot_iff]
    intro x hx
    have hx' : (x : G) ∈ K₀ hL Z e ⊓ Z := ⟨x.2, Subgroup.mem_subgroupOf.mp hx⟩
    rw [K₀_inf_eq_bot hL Z e hq hR1 hZc hZo hM, Subgroup.mem_bot] at hx'
    exact (Subgroup.mem_bot).mpr (Subtype.ext hx'), psi_surjective hL Z e hq⟩

theorem isoK₀_apply [Finite G] (hq : 3 < hL.q) (hR1 : hL.R1) (hZc : Z ≤ Subgroup.center G)
    (hZo : Odd (Nat.card Z)) (hM : S_psl2_three_oddMultiplier) (x : K₀ hL Z e) :
    (isoK₀ hL Z e hq hR1 hZc hZo hM x : L) = proj Z e x := rfl

theorem mem_normalizer_K₀ {g : G} (hg : proj Z e g ∈ Subgroup.normalizer (hL.K : Set L)) :
    g ∈ Subgroup.normalizer (K₀ hL Z e : Set G) := by
  have hgK : g ∈ Subgroup.normalizer (Ktil hL Z e : Set G) :=
    Subgroup.le_normalizer_comap (proj Z e) hg
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · exact fun hx => conj_mem_commutator_of_mem_normalizer hgK hx
  · intro hx
    have h := conj_mem_commutator_of_mem_normalizer (Subgroup.inv_mem _ hgK) hx
    have h2 : g⁻¹ * (g * x * g⁻¹) * g⁻¹⁻¹ = x := by group
    rw [h2] at h
    exact h

theorem centralizer_le_normalizer_K :
    Subgroup.centralizer ({hL.J} : Set L) ≤ Subgroup.normalizer (hL.K : Set L) := by
  rw [hL.centralizer_eq]
  refine sup_le ?_ (Subgroup.le_normalizer)
  rw [Subgroup.zpowers_le, Subgroup.mem_normalizer_iff]
  intro y
  have hc : ∀ k ∈ hL.K, hL.J * k * hL.J⁻¹ = k := by
    intro k hk
    have := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hL.le_centralizer hk)
    rw [← this]
    group
  have hc' : ∀ k ∈ hL.K, hL.J⁻¹ * k * hL.J = k := by
    intro k hk
    calc hL.J⁻¹ * k * hL.J = hL.J⁻¹ * (hL.J * k * hL.J⁻¹) * hL.J := by rw [hc k hk]
      _ = k := by group
  constructor
  · intro hy
    rw [hc y hy]
    exact hy
  · intro hy
    have h2 : y = hL.J⁻¹ * (hL.J * y * hL.J⁻¹) * hL.J := by group
    rw [h2, hc' _ hy]
    exact hy

theorem K₀_le_centralizer [Finite G] (hq : 3 < hL.q) (hR1 : hL.R1)
    (hZc : Z ≤ Subgroup.center G) (hZo : Odd (Nat.card Z)) (hM : S_psl2_three_oddMultiplier)
    {J : G} (hJ : proj Z e J = hL.J) : K₀ hL Z e ≤ Subgroup.centralizer ({J} : Set G) := by
  intro k hk
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  have hJN : J ∈ Subgroup.normalizer (K₀ hL Z e : Set G) := by
    apply mem_normalizer_K₀
    rw [hJ]
    exact centralizer_le_normalizer_K hL (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl)
  have h1 : J * k * J⁻¹ * k⁻¹ ∈ K₀ hL Z e :=
    Subgroup.mul_mem _ ((Subgroup.mem_normalizer_iff.mp hJN k).mp hk) (Subgroup.inv_mem _ hk)
  have h2 : J * k * J⁻¹ * k⁻¹ ∈ Z := by
    rw [← ker_proj Z e, MonoidHom.mem_ker]
    have hkL : proj Z e k ∈ hL.K := K₀_le_Ktil hL Z e hk
    have := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hL.le_centralizer hkL)
    simp only [map_mul, map_inv, hJ]
    rw [← this]
    group
  have h3 : J * k * J⁻¹ * k⁻¹ ∈ K₀ hL Z e ⊓ Z := ⟨h1, h2⟩
  rw [K₀_inf_eq_bot hL Z e hq hR1 hZc hZo hM, Subgroup.mem_bot] at h3
  calc k * J = (J * k * J⁻¹ * k⁻¹)⁻¹ * (J * k) := by group
    _ = J * k := by rw [h3, inv_one, one_mul]

theorem K₀_normal [Finite G] (hZc : Z ≤ Subgroup.center G) (hZo : Odd (Nat.card Z)) {J : G}
    (hJ : proj Z e J = hL.J) (hJ2 : orderOf J = 2) :
    ((K₀ hL Z e).subgroupOf (Subgroup.centralizer ({J} : Set G))).Normal := by
  constructor
  intro n hn c
  rw [Subgroup.mem_subgroupOf] at hn ⊢
  have hc : proj Z e c ∈ Subgroup.centralizer ({hL.J} : Set L) := by
    have := (CentralLift.centralizer_eq_comap (proj Z e) (ker_proj Z e) hZc hZo hJ2).le c.2
    rwa [Subgroup.mem_comap, hJ] at this
  have hcN := mem_normalizer_K₀ hL Z e (centralizer_le_normalizer_K hL hc)
  exact (Subgroup.mem_normalizer_iff.mp hcN n).mp hn

include hL e in
theorem sylow_facts [Finite G] (hZo : Odd (Nat.card Z)) (P : Sylow 2 G) :
    IsMulCommutative (P : Subgroup G) ∧ Nat.card (P : Subgroup G) = 8 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨h1, h2⟩ :=
    CentralLift.card_map_sylow (proj Z e) (proj_surjective Z e) (ker_proj Z e) hZo P
  let Q : Sylow 2 L := Sylow.ofCard _ h2
  have hQ : (Q : Subgroup L) = (P : Subgroup G).map (proj Z e) := Sylow.coe_ofCard _ _
  have hab : IsMulCommutative (Q : Subgroup L) := (hL.elementary_sylow Q).toIsMulCommutative
  have h8 : Nat.card (Q : Subgroup L) = 8 := hL.card_sylow Q
  have hPZ := CentralLift.inf_eq_bot_of_isPGroup hZo P.isPGroup
  refine ⟨⟨⟨fun a b => ?_⟩⟩, ?_⟩
  · apply Subtype.ext
    apply CentralLift.eq_of_inf_eq_bot (proj Z e) (ker_proj Z e) hPZ
      ((P : Subgroup G).mul_mem a.2 b.2) ((P : Subgroup G).mul_mem b.2 a.2)
    have ha : proj Z e a ∈ (Q : Subgroup L) := by rw [hQ]; exact ⟨a, a.2, rfl⟩
    have hb : proj Z e b ∈ (Q : Subgroup L) := by rw [hQ]; exact ⟨b, b.2, rfl⟩
    have := hab.is_comm.comm ⟨_, ha⟩ ⟨_, hb⟩
    simpa [map_mul] using congrArg Subtype.val this
  · rw [← h1, ← hQ, h8]

@[expose] noncomputable def hyp [Finite G] (hq : 3 < hL.q) (hR1 : hL.R1)
    (hZc : Z ≤ Subgroup.center G) (hZo : Odd (Nat.card Z)) (hM : S_psl2_three_oddMultiplier)
    (J : G) (hJ : proj Z e J = hL.J) (hJ2 : orderOf J = 2) : Hyp G where
  p := hL.p
  f := hL.f
  p_ne_two := hL.p_ne_two
  f_pos := hL.f_pos
  abelian_sylow P := (sylow_facts hL Z e hZo P).1
  card_sylow P := (sylow_facts hL Z e hZo P).2
  J := J
  orderOf_J := hJ2
  K := K₀ hL Z e
  le_centralizer := K₀_le_centralizer hL Z e hq hR1 hZc hZo hM hJ
  normal := K₀_normal hL Z e hZc hZo hJ hJ2
  iso := (isoK₀ hL Z e hq hR1 hZc hZo hM).trans hL.iso

omit [Finite L] in
theorem mem_normalizer_of_map [Finite G] (hZc : Z ≤ Subgroup.center G) (hZo : Odd (Nat.card Z))
    {W : Subgroup G} (hW : IsPGroup 2 W) {g : G}
    (hg : proj Z e g ∈ Subgroup.normalizer ((W.map (proj Z e) : Subgroup L) : Set L)) :
    g ∈ Subgroup.normalizer (W : Set G) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set W' := W.map (MulAut.conj g).toMonoidHom with hW'
  have hW'2 : IsPGroup 2 W' := hW.map _
  have hle : W' ≤ (W.map (proj Z e)).comap (proj Z e) := by
    rintro _ ⟨w, hw, rfl⟩
    rw [Subgroup.mem_comap]
    have : proj Z e (MulAut.conj g w) = proj Z e g * proj Z e w * (proj Z e g)⁻¹ := by
      simp [MulAut.conj_apply]
    rw [MulEquiv.coe_toMonoidHom, this]
    exact (Subgroup.mem_normalizer_iff.mp hg _).mp ⟨w, hw, rfl⟩
  have hcard : Nat.card W' = Nat.card W :=
    Subgroup.card_map_of_injective (MulAut.conj g).injective
  have heq := CentralLift.eq_of_isPGroup_le_comap (proj Z e) (ker_proj Z e) hZc hZo hW hW'2 hle
    hcard
  refine JT.mem_normalizer_of_conj_mem fun x hx => ?_
  have : g * x * g⁻¹ ∈ W' := ⟨x, hx, by simp [MulAut.conj_apply]⟩
  rwa [heq] at this

section Frame

variable [Finite G] (hq : 3 < hL.q) (hR1 : hL.R1) (hZc : Z ≤ Subgroup.center G)
  (hZo : Odd (Nat.card Z)) (hM : S_psl2_three_oddMultiplier) {J : G}
  (hJ : proj Z e J = hL.J) (hJ2 : orderOf J = 2)

theorem E_eq (hR2 : hL.R2) (fr : Frame (hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2)) :
    fr.E = Z := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set S : Subgroup G := (fr.S : Subgroup G) with hSdef
  obtain ⟨h1, h2⟩ :=
    CentralLift.card_map_sylow (proj Z e) (proj_surjective Z e) (ker_proj Z e) hZo fr.S
  let Q : Sylow 2 L := Sylow.ofCard _ h2
  have hQ : (Q : Subgroup L) = S.map (proj Z e) := Sylow.coe_ofCard _ _
  have hCQ := (hR2.1 Q).1
  have hZn : Z.Normal := ‹_›
  have hCS : fr.CS = S ⊔ Z := by
    apply le_antisymm
    · intro x hx
      have hxQ : proj Z e x ∈ Subgroup.centralizer ((Q : Subgroup L) : Set L) := by
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        rw [hQ] at hy
        obtain ⟨s, hs, rfl⟩ := hy
        rw [← map_mul, ← map_mul, (Subgroup.mem_centralizer_iff.mp hx) s hs]
      rw [hCQ, hQ] at hxQ
      have := Subgroup.mem_comap.mpr hxQ
      rwa [Subgroup.comap_map_eq, ker_proj] at this
    · refine sup_le ?_ ?_
      · intro x hx
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        have hab := (sylow_facts hL Z e hZo fr.S).1
        exact congrArg Subtype.val (hab.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
      · intro z hz
        rw [Subgroup.mem_centralizer_iff]
        intro y _
        exact Subgroup.mem_center_iff.mp (hZc hz) y
  change oddPart fr.CS = Z
  rw [hCS]
  apply le_antisymm
  · rintro x hx
    have hxo := odd_orderOf_of_mem_oddPart hx
    have hxY := oddPart_le _ hx
    obtain ⟨s, hs, z, hz, rfl⟩ := Subgroup.mem_sup_of_normal_right.mp hxY
    have hcomm : Commute s z := Subgroup.mem_center_iff.mp (hZc hz) s
    have hzo : Odd (orderOf z) := by
      have hd : orderOf z ∣ Nat.card Z := by
        rw [← Subgroup.orderOf_mk z hz]
        exact orderOf_dvd_natCard _
      exact Odd.of_dvd_nat hZo hd
    have hso : Odd (orderOf s) := by
      have hcomm' : Commute (s * z) z⁻¹ := ((hcomm.mul_left (Commute.refl z))).inv_right
      have hdvd : orderOf ((s * z) * z⁻¹) ∣ orderOf (s * z) * orderOf z⁻¹ :=
        hcomm'.orderOf_mul_dvd_mul_orderOf
      rw [mul_inv_cancel_right, orderOf_inv] at hdvd
      exact Odd.of_dvd_nat (hxo.mul hzo) hdvd
    have hs1 : s = 1 := eq_one_of_odd_of_isPGroup fr.S.isPGroup hs hso
    rw [hs1, one_mul]
    exact hz
  · intro z hz
    have hN : (Z.subgroupOf (S ⊔ Z)).Normal := hZn.subgroupOf _
    have hcop : Nat.Coprime 2 (Nat.card (Z.subgroupOf (S ⊔ Z))) := by
      have : Nat.card (Z.subgroupOf (S ⊔ Z)) = Nat.card Z :=
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe le_sup_right).toEquiv
      rw [this]
      exact Nat.coprime_two_left.mpr hZo
    have hle := CFSG.le_pPrimeCore_of_normal_coprime hN hcop
    exact ⟨⟨z, (le_sup_right : Z ≤ S ⊔ Z) hz⟩, hle (Subgroup.mem_subgroupOf.mpr hz), rfl⟩

include hR1 in
theorem q_mod_eight_of_R1 : hL.p ^ hL.f % 8 = 3 := by
  obtain ⟨hp3, hfodd⟩ := p_eq_three_and_odd_f hL hR1
  rw [hp3]
  exact Lemma81.three_pow_mod_eight_of_odd hfodd

section A

variable (fr : Frame (hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2)) {T₂ : G} (hT : T₂ ∈ fr.T)
  (hT2 : orderOf T₂ = 2)

include hT in
theorem T₂_mem_K₀ : T₂ ∈ K₀ hL Z e := fr.T_le_K hT

include hT in
theorem t_mem_K : proj Z e T₂ ∈ hL.K := K₀_le_Ktil hL Z e (T₂_mem_K₀ hL Z e hq hR1 hZc hZo hM hJ
  hJ2 fr hT)

include hT hT2 in
theorem orderOf_t : orderOf (proj Z e T₂) = 2 := by
  rw [CentralLift.orderOf_map_of_inf_eq_bot (proj Z e) (ker_proj Z e)
    (K₀_inf_eq_bot hL Z e hq hR1 hZc hZo hM) (T₂_mem_K₀ hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT),
    hT2]

include hT hT2 in
theorem mem_A_iff {y : G} :
    y ∈ fr.A T₂ ↔ y ∈ K₀ hL Z e ⊓ Subgroup.centralizer ({T₂} : Set G) ∧ Odd (orderOf y) := by
  constructor
  · intro hy
    exact ⟨oddPart_le _ hy, odd_orderOf_of_mem_oddPart hy⟩
  · rintro ⟨hy, hodd⟩
    exact Lemma81.mem_oddPart_inf_centralizer (hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2).iso
      (hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2).odd_p (hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2).f_pos
      (q_mod_eight_of_R1 hL hR1) (T₂_mem_K₀ hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT) hT2 hy hodd

include hT hT2 in
theorem mem_AL_iff {a : L} :
    a ∈ oddPart (hL.K ⊓ Subgroup.centralizer ({proj Z e T₂} : Set L)) ↔
      a ∈ hL.K ⊓ Subgroup.centralizer ({proj Z e T₂} : Set L) ∧ Odd (orderOf a) := by
  constructor
  · intro ha
    exact ⟨oddPart_le _ ha, odd_orderOf_of_mem_oddPart ha⟩
  · rintro ⟨ha, hodd⟩
    exact Lemma81.mem_oddPart_inf_centralizer hL.iso
      ((Fact.out : hL.p.Prime).odd_of_ne_two hL.p_ne_two) hL.f_pos (q_mod_eight_of_R1 hL hR1)
      (t_mem_K hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT)
      (orderOf_t hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT hT2) ha hodd

theorem A_le_K₀ : fr.A T₂ ≤ K₀ hL Z e := fun _ hy => (oddPart_le _ hy).1

include hT hT2 in
theorem map_A :
    (fr.A T₂).map (proj Z e) = oddPart (hL.K ⊓ Subgroup.centralizer ({proj Z e T₂} : Set L)) := by
  have hKZ := K₀_inf_eq_bot hL Z e hq hR1 hZc hZo hM
  have hT₂K := T₂_mem_K₀ hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT
  ext a
  rw [mem_AL_iff hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT hT2]
  constructor
  · rintro ⟨y, hy, rfl⟩
    obtain ⟨hyKC, hodd⟩ := (mem_A_iff hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT hT2).mp hy
    have hyK := (Subgroup.mem_inf.mp hyKC).1
    have hyT := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp hyKC).2
    refine ⟨Subgroup.mem_inf.mpr ⟨K₀_le_Ktil hL Z e hyK, ?_⟩, ?_⟩
    · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← map_mul, ← map_mul, hyT]
    · rwa [CentralLift.orderOf_map_of_inf_eq_bot (proj Z e) (ker_proj Z e) hKZ hyK]
  · rintro ⟨haKC, hodd⟩
    have haK := (Subgroup.mem_inf.mp haKC).1
    have haT := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp haKC).2
    have ha : a ∈ (K₀ hL Z e).map (proj Z e) := by rw [map_K₀ hL Z e hq]; exact haK
    obtain ⟨y, hyK, rfl⟩ := ha
    refine ⟨y, (mem_A_iff hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT hT2).mpr
      ⟨Subgroup.mem_inf.mpr ⟨hyK, ?_⟩, ?_⟩, rfl⟩
    · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      apply CentralLift.eq_of_inf_eq_bot (proj Z e) (ker_proj Z e) hKZ
        ((K₀ hL Z e).mul_mem hyK hT₂K) ((K₀ hL Z e).mul_mem hT₂K hyK)
      rw [map_mul, map_mul]
      exact haT
    · rwa [CentralLift.orderOf_map_of_inf_eq_bot (proj Z e) (ker_proj Z e) hKZ hyK] at hodd

theorem A_inf_eq_bot : fr.A T₂ ⊓ Z = ⊥ :=
  le_bot_iff.mp ((inf_le_inf_right Z (A_le_K₀ hL Z e hq hR1 hZc hZo hM hJ hJ2 fr)).trans
    (K₀_inf_eq_bot hL Z e hq hR1 hZc hZo hM).le)

theorem card_map_A : Nat.card ((fr.A T₂).map (proj Z e)) = Nat.card (fr.A T₂) := by
  have hinj := CentralLift.injective_restrict (proj Z e) (ker_proj Z e)
    (A_inf_eq_bot hL Z e hq hR1 hZc hZo hM hJ hJ2 fr (T₂ := T₂))
  have := Subgroup.card_map_of_injective (K := ⊤) hinj
  rw [Subgroup.card_top] at this
  rw [← this, ← MonoidHom.range_eq_map, MonoidHom.range_comp, Subgroup.range_subtype]

theorem isCyclic_A (hc : IsCyclic ((fr.A T₂).map (proj Z e))) : IsCyclic (fr.A T₂) := by
  have hinj := CentralLift.injective_restrict (proj Z e) (ker_proj Z e)
    (A_inf_eq_bot hL Z e hq hR1 hZc hZo hM hJ hJ2 fr (T₂ := T₂))
  have hr : ((proj Z e).comp (fr.A T₂).subtype).range = (fr.A T₂).map (proj Z e) := by
    rw [MonoidHom.range_comp, Subgroup.range_subtype]
  let e1 : fr.A T₂ ≃* ((proj Z e).comp (fr.A T₂).subtype).range := MonoidHom.ofInjective hinj
  have : IsCyclic ((proj Z e).comp (fr.A T₂).subtype).range := by
    rw [hr]; exact hc
  exact isCyclic_of_surjective _ e1.symm.surjective

end A

end Frame

end Construction

end Lemma82


open Lemma82 in
theorem lemma_8_2_of
    (hM : S_psl2_three_oddMultiplier) (h43ab : S_prop_4_3_ab) :
    S_lemma_8_2 := by
  intro G _ _ L _ _ hL hq ⟨hR1, hR2, hR4⟩ Z _ hZc hZo _ hperf e
  obtain ⟨J, hJ, hJ2⟩ := CentralLift.exists_involution (proj Z e) (proj_surjective Z e)
    (ker_proj Z e) hZo hL.orderOf_J
  obtain ⟨fr⟩ := Frame.nonempty G (hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2)
  have hE : fr.E = Z := E_eq hL Z e hq hR1 hZc hZo hM hJ hJ2 hR2 fr
  have hidx := Lemma81.index_ne_two_of_perfect hperf
  obtain ⟨hp3, hfodd⟩ := p_eq_three_and_odd_f hL hR1
  have hf1 : 1 < hL.f := by
    have : 3 < 3 ^ hL.f := by
      have h3 : hL.q = 3 ^ hL.f := by
        change hL.p ^ hL.f = 3 ^ hL.f
        rw [hp3]
      rw [← h3]; exact hq
    by_contra h1
    interval_cases h : hL.f
    · norm_num at this
    · norm_num at this
  obtain ⟨T₂, hT, hT2⟩ := Lemma81.exists_involution_T fr
  obtain ⟨U, hU3, hNV, hUE, hUV, -, hCV, hT1A, -⟩ :=
    h43ab G (hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2) fr hp3 hidx hT hT2
  have htK := t_mem_K hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT
  have ht2 := orderOf_t hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT hT2
  obtain ⟨hcyc, hcardA, -, SL, UL, -, -, -, hNVA, -, -, -, -, -, hCa⟩ :=
    hR4 hq (proj Z e T₂) htK ht2
  set AL := oddPart (hL.K ⊓ Subgroup.centralizer ({proj Z e T₂} : Set L)) with hAL
  set VL := Subgroup.closure ({hL.J, proj Z e T₂} : Set L) with hVL
  have hmapA := map_A hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT hT2
  have hmapV : (fr.V T₂).map (proj Z e) = VL := by
    change (Subgroup.closure {J, T₂}).map (proj Z e) = _
    rw [MonoidHom.map_closure, Set.image_pair, hJ]
  have hAcyc : IsCyclic (fr.A T₂) :=
    isCyclic_A hL Z e hq hR1 hZc hZo hM hJ hJ2 fr (by rw [hmapA]; exact hcyc)
  have hAinf := A_inf_eq_bot hL Z e hq hR1 hZc hZo hM hJ hJ2 fr (T₂ := T₂)
  have hVS : fr.V T₂ ≤ (fr.S : Subgroup G) := by
    change Subgroup.closure {J, T₂} ≤ _
    rw [Subgroup.closure_le]
    rintro x (rfl | rfl)
    · exact fr.J_mem
    · exact fr.T_le_S hT
  have hV2 : IsPGroup 2 (fr.V T₂) := fr.S.isPGroup.to_le hVS
  have hgen : ∀ Aα : Subgroup G, Aα ≤ fr.A T₂ → Aα ≠ ⊥ → ∃ a ∈ AL, a ≠ 1 ∧
      Aα.map (proj Z e) = Subgroup.zpowers a := by
    intro Aα hle hne
    have hle' : Aα.map (proj Z e) ≤ AL := by
      rw [hAL, ← hmapA]
      exact Subgroup.map_mono hle
    have : IsCyclic (Aα.map (proj Z e)) :=
      isCyclic_of_surjective _ (Subgroup.subgroupOfEquivOfLe hle').surjective
    obtain ⟨a, ha⟩ := exists_eq_zpowers (Aα.map (proj Z e))
    refine ⟨a, hle' (ha ▸ Subgroup.mem_zpowers a), ?_, ha⟩
    rintro rfl
    apply hne
    rw [Subgroup.zpowers_one_eq_bot] at ha
    have hAαZ : Aα ⊓ Z = ⊥ := le_bot_iff.mp ((inf_le_inf_right Z hle).trans hAinf.le)
    rw [eq_bot_iff]
    intro x hx
    have : proj Z e x = 1 := by
      have : proj Z e x ∈ Aα.map (proj Z e) := ⟨x, hx, rfl⟩
      rwa [ha, Subgroup.mem_bot] at this
    have hxZ : x ∈ Aα ⊓ Z := ⟨hx, by rw [← ker_proj Z e]; exact this⟩
    rwa [hAαZ] at hxZ
  have hCVA : Subgroup.centralizer (fr.V T₂ : Set G) ≤ Subgroup.normalizer (fr.A T₂ : Set G) := by
    intro c hc
    have hJV : J ∈ fr.V T₂ := Subgroup.subset_closure (Set.mem_insert _ _)
    have hTV : T₂ ∈ fr.V T₂ := Subgroup.subset_closure (Set.mem_insert_of_mem _ rfl)
    have hcJ : c ∈ Subgroup.centralizer ({J} : Set G) :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (Subgroup.mem_centralizer_iff.mp hc J hJV).symm
    have hcT : T₂ * c = c * T₂ := Subgroup.mem_centralizer_iff.mp hc T₂ hTV
    have hnorm := K₀_normal hL Z e hZc hZo hJ hJ2
    refine JT.mem_normalizer_of_conj_mem fun y hy => ?_
    rw [mem_A_iff hL Z e hq hR1 hZc hZo hM hJ hJ2 fr hT hT2] at hy ⊢
    obtain ⟨hyKC, hodd⟩ := hy
    have hyK := (Subgroup.mem_inf.mp hyKC).1
    have hyT := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp hyKC).2
    refine ⟨Subgroup.mem_inf.mpr ⟨?_, ?_⟩, ?_⟩
    · have := hnorm.conj_mem ⟨y, (hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2).le_centralizer hyK⟩
        (Subgroup.mem_subgroupOf.mpr hyK) ⟨c, hcJ⟩
      exact Subgroup.mem_subgroupOf.mp this
    · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have hcT' : c⁻¹ * T₂ = T₂ * c⁻¹ := by
        calc c⁻¹ * T₂ = c⁻¹ * (T₂ * c) * c⁻¹ := by group
          _ = c⁻¹ * (c * T₂) * c⁻¹ := by rw [hcT]
          _ = T₂ * c⁻¹ := by group
      calc c * y * c⁻¹ * T₂ = c * y * (c⁻¹ * T₂) := by group
        _ = c * y * (T₂ * c⁻¹) := by rw [hcT']
        _ = c * (y * T₂) * c⁻¹ := by group
        _ = c * (T₂ * y) * c⁻¹ := by rw [hyT]
        _ = (c * T₂) * y * c⁻¹ := by group
        _ = (T₂ * c) * y * c⁻¹ := by rw [← hcT]
        _ = T₂ * (c * y * c⁻¹) := by group
    · rwa [orderOf_conj_mul]
  have hUA : U ≤ Subgroup.normalizer (fr.A T₂ : Set G) := by
    intro u hu
    have huV : u ∈ Subgroup.normalizer (fr.V T₂ : Set G) := by
      rw [hNV]; exact Subgroup.mem_sup_left hu
    have huL : proj Z e u ∈ Subgroup.normalizer (AL : Set L) := by
      have := Subgroup.le_normalizer_map (proj Z e) ⟨u, huV, rfl⟩
      rwa [hmapV, hNVA] at this
    have hAE : fr.A T₂ ⊔ fr.E = AL.comap (proj Z e) := by
      rw [hE, hAL, ← hmapA, Subgroup.comap_map_eq, ker_proj]
    have huAE : u ∈ Subgroup.normalizer ((fr.A T₂ ⊔ fr.E : Subgroup G) : Set G) := by
      rw [hAE]; exact Subgroup.le_normalizer_comap (proj Z e) huL
    have hmapT₁ : ((fr.S : Subgroup G) ⊓ Subgroup.centralizer (U : Set G)).map
        (MulAut.conj u).toMonoidHom = (fr.S : Subgroup G) ⊓ Subgroup.centralizer (U : Set G) := by
      ext x
      constructor
      · rintro ⟨y, hy, rfl⟩
        have : u * y * u⁻¹ = y := by
          rw [Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp hy).2 u hu]; group
        show u * y * u⁻¹ ∈ _
        rw [this]
        exact hy
      · intro hx
        refine ⟨x, hx, ?_⟩
        have : u * x * u⁻¹ = x := by
          rw [Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp hx).2 u hu]; group
        exact this
    have hmapA' : (fr.A T₂).map (MulAut.conj u).toMonoidHom = fr.A T₂ := by
      conv_lhs => rw [← hT1A]
      rw [Subgroup.map_commutator, hmapT₁, map_conj_eq_of_mem_normalizer huAE, hT1A]
    refine JT.mem_normalizer_of_conj_mem fun y hy => ?_
    have : u * y * u⁻¹ ∈ (fr.A T₂).map (MulAut.conj u).toMonoidHom :=
      ⟨y, hy, by simp [MulAut.conj_apply]⟩
    rwa [hmapA'] at this
  have hNVA' : Subgroup.normalizer (fr.V T₂ : Set G) ≤ Subgroup.normalizer (fr.A T₂ : Set G) := by
    rw [hNV]; exact sup_le hUA hCVA
  have hNAα : ∀ Aα : Subgroup G, Aα ≤ fr.A T₂ →
      Subgroup.normalizer (fr.A T₂ : Set G) ≤ Subgroup.normalizer (Aα : Set G) := by
    intro Aα hle g hg
    refine JT.mem_normalizer_of_conj_mem fun y hy => ?_
    set B := Aα.map (MulAut.conj g).toMonoidHom with hB
    have hBA : B ≤ fr.A T₂ := by
      rintro _ ⟨x, hx, rfl⟩
      exact (Subgroup.mem_normalizer_iff.mp hg x).mp (hle hx)
    have hcard : Nat.card B = Nat.card Aα :=
      Subgroup.card_map_of_injective (MulAut.conj g).injective
    have heq : B.subgroupOf (fr.A T₂) = Aα.subgroupOf (fr.A T₂) := by
      rw [IsCyclic.subgroup_eq_iff_card_eq,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hBA).toEquiv,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv, hcard]
    have hyB : g * y * g⁻¹ ∈ B := ⟨y, hy, by simp [MulAut.conj_apply]⟩
    have : (⟨g * y * g⁻¹, hBA hyB⟩ : fr.A T₂) ∈ B.subgroupOf (fr.A T₂) := hyB
    rw [heq] at this
    exact this
  have hG3c : ∀ Aα : Subgroup G, Aα ≤ fr.A T₂ → Aα ≠ ⊥ →
      Subgroup.normalizer (Aα : Set G) = Subgroup.normalizer (fr.V T₂ : Set G) := by
    intro Aα hle hne
    obtain ⟨a, haA, ha1, hmap⟩ := hgen Aα hle hne
    apply le_antisymm
    · intro g hg
      have h1 : proj Z e g ∈ Subgroup.normalizer ((Aα.map (proj Z e) : Subgroup L) : Set L) :=
        Subgroup.le_normalizer_map (proj Z e) ⟨g, hg, rfl⟩
      rw [hmap, (hCa a haA ha1).2, ← hNVA, ← hmapV] at h1
      exact mem_normalizer_of_map Z e hZc hZo hV2 h1
    · exact hNVA'.trans (hNAα Aα hle)
  obtain ⟨gA, hgA⟩ := exists_eq_zpowers (fr.A T₂)
  have hAcomm : ∀ x ∈ fr.A T₂, ∀ y ∈ fr.A T₂, x * y = y * x := by
    intro x hx y hy
    rw [hgA] at hx hy
    obtain ⟨m, rfl⟩ := hx
    obtain ⟨n, rfl⟩ := hy
    exact (Commute.zpow_zpow_self gA m n).eq
  have hG3c' : ∀ Aα : Subgroup G, Aα ≤ fr.A₀ T₂ → Aα ≠ ⊥ →
      Subgroup.centralizer (Aα : Set G) = fr.V T₂ ⊔ fr.A T₂ ⊔ fr.E := by
    intro Aα hle hne
    have hleA : Aα ≤ fr.A T₂ := hle.trans inf_le_left
    obtain ⟨a, haA, ha1, hmap⟩ := hgen Aα hleA hne
    apply le_antisymm
    · intro g hg
      have h1 : proj Z e g ∈ Subgroup.centralizer ((Aα.map (proj Z e) : Subgroup L) : Set L) := by
        have := Subgroup.map_centralizer_le_centralizer_image (Aα : Set G) (proj Z e)
          ⟨g, hg, rfl⟩
        rwa [← Subgroup.coe_map] at this
      rw [hmap, Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure, (hCa a haA ha1).1,
        ← hmapV, hAL, ← hmapA, ← Subgroup.map_sup] at h1
      have := Subgroup.mem_comap.mpr h1
      rw [hE]
      rwa [Subgroup.comap_map_eq, ker_proj] at this
    · refine sup_le (sup_le ?_ ?_) ?_
      · change Subgroup.closure {J, T₂} ≤ _
        rw [Subgroup.closure_le]
        rintro x (rfl | rfl) <;> rw [SetLike.mem_coe, Subgroup.mem_centralizer_iff] <;>
          intro y hy
        · have hyK := A_le_K₀ hL Z e hq hR1 hZc hZo hM hJ hJ2 fr (hleA hy)
          exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp
            (K₀_le_centralizer hL Z e hq hR1 hZc hZo hM hJ hyK)
        · have hyT := (Subgroup.mem_inf.mp (oddPart_le _ (hleA hy))).2
          exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyT
      · intro x hx
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        exact hAcomm y (hleA hy) x hx
      · intro z hz
        rw [Subgroup.mem_centralizer_iff]
        intro y _
        rw [hE] at hz
        exact Subgroup.mem_center_iff.mp (hZc hz) y
  have hG4 : fr.A₀ T₂ ≠ ⊥ := by
    intro hbot
    have hA : fr.A T₂ = ⊥ := by
      rw [eq_bot_iff]
      intro x hx
      have : x ∈ fr.A₀ T₂ := by
        refine ⟨hx, Subgroup.mem_centralizer_iff.mpr fun z hz => ?_⟩
        rw [hE] at hz
        exact (Subgroup.mem_center_iff.mp (hZc hz) x).symm
      rwa [hbot] at this
    have h1 := card_map_A hL Z e hq hR1 hZc hZo hM hJ hJ2 fr (T₂ := T₂)
    rw [hmapA, hA, Subgroup.card_bot] at h1
    rw [h1] at hcardA
    change 4 * 1 = hL.p ^ hL.f + 1 at hcardA
    have : hL.q = 3 := by change hL.p ^ hL.f = 3; omega
    omega
  let hI : HypI G :=
    { toHyp := hyp hL Z e hq hR1 hZc hZo hM J hJ hJ2
      fr := fr
      p_eq_three := hp3
      odd_f := hfodd
      one_lt_f := hf1
      perfect := hperf
      cover := lemma_2_6_cover G _ fr hidx }
  exact ⟨{ toHypI := hI
           T₂ := T₂
           T₂_mem := hT
           T₂_order := hT2
           U := U
           card_U := hU3
           G3a := hNV
           G3a' := ⟨hUE, hUV⟩
           G3b := hCV
           G3c := hG3c
           G3c' := hG3c'
           G4 := hG4 }, hE⟩

end CFSG.Walter.W67
