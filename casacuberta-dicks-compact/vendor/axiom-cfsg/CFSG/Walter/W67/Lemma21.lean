/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Lemma21.lean`.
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
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ProjectiveSemilinear
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma21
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
public import CFSG.Walter.PSL2Facts.FieldAut
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section4IE
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section7H
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.PSL2Aux
public import CFSG.Walter.W67.Statements
public import CFSG.Walter.W67.W1Basic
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
open CFSG.GorensteinWalter

variable {G : Type} [Group G] [Finite G]

namespace Hyp

variable (h : Hyp G)

theorem odd_p : Odd h.p := (Fact.out : h.p.Prime).odd_of_ne_two h.p_ne_two

theorem J_mul_J : h.J * h.J = 1 := by
  rw [← pow_two, ← h.orderOf_J, pow_orderOf_eq_one]

theorem J_ne_one : h.J ≠ 1 := fun h1 => by
  have := h.orderOf_J
  rw [h1, orderOf_one] at this
  omega

theorem J_inv : h.J⁻¹ = h.J := inv_eq_of_mul_eq_one_right h.J_mul_J

theorem J_mem_H : h.J ∈ h.H := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl

theorem K_le_H : h.K ≤ h.H := h.le_centralizer

theorem mem_H_iff {x : G} : x ∈ h.H ↔ x * h.J = h.J * x :=
  CFSG.VendorCompat.mem_centralizer_singleton_iff_eq

theorem commute_J {x : G} (hx : x ∈ h.H) : x * h.J = h.J * x := h.mem_H_iff.mp hx

theorem conj_mem_K {x : G} (hx : x ∈ h.H) {k : G} (hk : k ∈ h.K) : x * k * x⁻¹ ∈ h.K :=
  (Subgroup.normal_subgroupOf_iff h.K_le_H).mp h.normal k x hk hx

theorem H_le_normalizer : h.H ≤ Subgroup.normalizer (h.K : Set G) := fun _ hx =>
  JT.mem_normalizer_of_conj_mem fun _ hk => h.conj_mem_K hx hk

theorem eq_one_of_mem_K {x : G} (hx : x ∈ h.K) (hc : ∀ k ∈ h.K, x * k = k * x) : x = 1 :=
  PSL2Sub.eq_one_of_commute h.iso hx hc

theorem J_not_mem_K : h.J ∉ h.K := fun hJ =>
  h.J_ne_one (h.eq_one_of_mem_K hJ fun _ hk => (h.commute_J (h.K_le_H hk)).symm)

theorem J_mem_CK : h.J ∈ h.CK :=
  ⟨h.J_mem_H, Subgroup.mem_centralizer_iff.mpr fun _ hk => h.commute_J (h.K_le_H hk)⟩

theorem CK_le_H : h.CK ≤ h.H := inf_le_left

theorem CK_le_centralizer : h.CK ≤ Subgroup.centralizer (h.K : Set G) := inf_le_right

theorem K_inf_CK : h.K ⊓ h.CK = ⊥ := by
  rw [eq_bot_iff]
  intro x hx
  refine h.eq_one_of_mem_K hx.1 fun k hk => ?_
  exact (Subgroup.mem_centralizer_iff.mp hx.2.2 k hk).symm

theorem isPGroup_zpowers_J : IsPGroup 2 (Subgroup.zpowers h.J) :=
  IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, h.orderOf_J, pow_one])

theorem card_zpowers_J : Nat.card (Subgroup.zpowers h.J) = 2 := by
  rw [Nat.card_zpowers, h.orderOf_J]

include h in
theorem card_le_eight {W : Subgroup G} (hW : IsPGroup 2 W) : Nat.card W ≤ 8 := by
  obtain ⟨S, hS⟩ := hW.exists_le_sylow
  rw [← h.card_sylow S]
  exact Subgroup.card_le_of_le hS

include h in
theorem isMulCommutative_of_isPGroup {W : Subgroup G} (hW : IsPGroup 2 W) :
    IsMulCommutative W := by
  obtain ⟨S, hS⟩ := hW.exists_le_sylow
  have := h.abelian_sylow S
  exact ⟨⟨fun a b => Subtype.ext (by
    have hab := congrArg Subtype.val (this.is_comm.comm ⟨a, hS a.2⟩ ⟨b, hS b.2⟩)
    exact hab)⟩⟩

theorem card_zpowers_J_sup {W : Subgroup G} (hWK : W ≤ h.K) :
    Nat.card (Subgroup.zpowers h.J ⊔ W : Subgroup G) = 2 * Nat.card W := by
  have hc : ∀ x ∈ Subgroup.zpowers h.J, ∀ y ∈ W, x * y = y * x := by
    intro x hx y hy
    have hyH : y ∈ h.H := h.K_le_H (hWK hy)
    obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    exact ((Commute.zpow_left (h.commute_J hyH).symm n)).eq
  have hd : Subgroup.zpowers h.J ⊓ W = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hx.1 with h1 | h1
    · exact h1
    · exact absurd (hWK (h1 ▸ hx.2)) h.J_not_mem_K
  obtain ⟨hcard, -⟩ := card_sup_mul_card_inf_of_commute _ _ hc
  rw [hd, Subgroup.card_bot, mul_one, h.card_zpowers_J] at hcard
  exact hcard

theorem mod_eight : h.q % 8 = 3 ∨ h.q % 8 = 5 :=
  PSL2Sub.mod_eight h.iso h.odd_p h.f_pos fun _ _ hP => h.isMulCommutative_of_isPGroup hP

theorem odd_card_F : Odd (Nat.card h.F) := odd_card_oddPart _

theorem F_le_CK : h.F ≤ h.CK := oddPart_le _

theorem F_le_H : h.F ≤ h.H := h.F_le_CK.trans h.CK_le_H

end Hyp

theorem Frame.nonempty : S_Frame_nonempty := by
  intro G _ _ h
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨P, hPK, hP2, hP4, hPmax⟩ := PSL2Sub.exists_sylow h.iso h.odd_p h.f_pos
  have hPN : (Subgroup.zpowers h.J) ≤ Subgroup.normalizer (P : Set G) := by
    rw [Subgroup.zpowers_le]
    exact JT.mem_normalizer_of_conj_mem fun x hx => by
      rw [← h.commute_J (h.K_le_H (hPK hx)), mul_inv_cancel_right]
      exact hx
  have hJP2 : IsPGroup 2 (Subgroup.zpowers h.J ⊔ P : Subgroup G) :=
    IsPGroup.to_sup_of_normal_right' h.isPGroup_zpowers_J hP2 hPN
  obtain ⟨S, hS⟩ := hJP2.exists_le_sylow
  have hcardJP := h.card_zpowers_J_sup hPK
  have hP4' : Nat.card P = 4 := by
    have := h.card_le_eight hJP2
    omega
  refine ⟨⟨S, hS (Subgroup.mem_sup_left (Subgroup.mem_zpowers _)), ?_⟩⟩
  have hPle : P ≤ (S : Subgroup G) ⊓ h.K := le_inf (le_sup_right.trans hS) hPK
  have hSK2 : IsPGroup 2 ((S : Subgroup G) ⊓ h.K : Subgroup G) := S.isPGroup.to_le inf_le_left
  have hdvd := hPmax _ inf_le_right hSK2
  have hle := Subgroup.card_le_of_le hPle
  have hpos : 0 < Nat.card ((S : Subgroup G) ⊓ h.K : Subgroup G) := Nat.card_pos
  rw [hP4'] at hdvd hle
  have := Nat.le_of_dvd (by norm_num) hdvd
  omega

namespace Frame

variable {h : Hyp G} (fr : Frame h)

theorem T_le_K : fr.T ≤ h.K := inf_le_right

theorem T_le_S : fr.T ≤ (fr.S : Subgroup G) := inf_le_left

theorem isPGroup_T : IsPGroup 2 fr.T := fr.S.isPGroup.to_le inf_le_left

theorem comm_of_mem_S {x y : G} (hx : x ∈ (fr.S : Subgroup G)) (hy : y ∈ (fr.S : Subgroup G)) :
    x * y = y * x :=
  congrArg Subtype.val ((h.abelian_sylow fr.S).is_comm.comm ⟨x, hx⟩ ⟨y, hy⟩)

theorem S_le_H : (fr.S : Subgroup G) ≤ h.H := fun _ hx =>
  h.mem_H_iff.mpr (fr.comm_of_mem_S hx fr.J_mem)

theorem S_le_CS : (fr.S : Subgroup G) ≤ fr.CS := fun _ hx =>
  Subgroup.mem_centralizer_iff.mpr fun _ hy => fr.comm_of_mem_S hy hx

theorem CS_le_H : fr.CS ≤ h.H := fun _ hx =>
  h.mem_H_iff.mpr ((Subgroup.mem_centralizer_iff.mp hx _ fr.J_mem).symm)

theorem CS_le_centralizer_T : fr.CS ≤ Subgroup.centralizer (fr.T : Set G) :=
  Subgroup.centralizer_le fr.T_le_S

theorem isKleinFour_T : IsKleinFour fr.T :=
  PSL2Sub.isKleinFour_of_card h.iso h.odd_p h.f_pos h.mod_eight fr.T_le_K fr.card_T

theorem J_not_mem_T : h.J ∉ fr.T := fun hJ => h.J_not_mem_K hJ.2

theorem card_S : Nat.card (fr.S : Subgroup G) = 8 := h.card_sylow fr.S

theorem zpowers_J_sup_T : Subgroup.zpowers h.J ⊔ fr.T = fr.S := by
  have hle : Subgroup.zpowers h.J ⊔ fr.T ≤ fr.S :=
    sup_le ((Subgroup.zpowers_le).mpr fr.J_mem) fr.T_le_S
  refine Subgroup.eq_of_le_of_card_ge hle ?_
  rw [fr.card_S, h.card_zpowers_J_sup fr.T_le_K, fr.card_T]

theorem isInternalDirectProduct_S :
    JT.IsInternalDirectProduct (Subgroup.zpowers h.J) fr.T fr.S := by
  refine ⟨fr.zpowers_J_sup_T, ?_, ?_⟩
  · rw [Subgroup.disjoint_def]
    intro x hx hxT
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hx with h1 | h1
    · exact h1
    · exact absurd (h1 ▸ hxT) fr.J_not_mem_T
  · rw [Subgroup.zpowers_le]
    exact Subgroup.mem_centralizer_iff.mpr fun y hy => h.commute_J (h.K_le_H hy.2)

theorem mul_self_of_mem_S {x : G} (hx : x ∈ (fr.S : Subgroup G)) : x * x = 1 := by
  rw [← fr.zpowers_J_sup_T] at hx
  have hTN : Subgroup.zpowers h.J ≤ Subgroup.normalizer (fr.T : Set G) := by
    rw [Subgroup.zpowers_le]
    exact JT.mem_normalizer_of_conj_mem fun y hy => by
      rw [← h.commute_J (h.K_le_H hy.2), mul_inv_cancel_right]
      exact hy
  rw [sup_comm] at hx
  obtain ⟨t, ht, j, hj, rfl⟩ := (mem_sup_iff_of_le_normalizer hTN).mp hx
  have htt : t * t = 1 := JT.mul_self_of_isKleinFour fr.isKleinFour_T ht
  have hjj : j * j = 1 := by
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hj with rfl | rfl
    · exact mul_one 1
    · exact h.J_mul_J
  have hc : j * t = t * j := by
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hj with rfl | rfl
    · rw [one_mul, mul_one]
    · exact (h.commute_J (h.K_le_H ht.2)).symm
  calc t * j * (t * j) = t * (j * t) * j := by group
    _ = t * (t * j) * j := by rw [hc]
    _ = (t * t) * (j * j) := by group
    _ = 1 := by rw [htt, hjj, one_mul]

theorem isElementaryAbelian_S : IsElementaryAbelian 2 (fr.S : Subgroup G) := by
  have := h.abelian_sylow fr.S
  refine ⟨Monoid.exponent_dvd_of_forall_pow_eq_one fun x => Subtype.ext ?_⟩
  rw [Subgroup.coe_pow, pow_two]
  exact fr.mul_self_of_mem_S x.2

theorem H_inf_centralizer_T : h.H ⊓ Subgroup.centralizer (fr.T : Set G) = fr.CS := by
  apply le_antisymm
  · rintro x ⟨hxH, hxT⟩
    have hle : Subgroup.zpowers h.J ⊔ fr.T ≤ Subgroup.centralizer ({x} : Set G) := by
      refine sup_le ((Subgroup.zpowers_le).mpr ?_) fun t ht => ?_
      · exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (h.commute_J hxH).symm
      · exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
          (Subgroup.mem_centralizer_iff.mp hxT t ht)
    rw [fr.zpowers_J_sup_T] at hle
    rw [Subgroup.mem_centralizer_iff]
    intro s hs
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hle hs)
  · exact le_inf fr.CS_le_H fr.CS_le_centralizer_T

theorem isInternalDirectProduct_CS :
    JT.IsInternalDirectProduct (fr.S : Subgroup G) fr.E fr.CS ∧
      ∀ y ∈ fr.CS, Odd (orderOf y) → y ∈ fr.E := by
  refine isInternalDirectProduct_oddPart fr.S_le_CS fr.S.isPGroup ?_ ?_
  · intro h2
    exact fr.S.not_dvd_index (h2.trans (Subgroup.relIndex_dvd_index_of_le fr.S_le_CS))
  · intro s hs
    rw [Subgroup.mem_centralizer_iff]
    intro c hc
    exact (Subgroup.mem_centralizer_iff.mp hc s hs).symm

theorem E_le_CS : fr.E ≤ fr.CS := oddPart_le _

theorem odd_card_E : Odd (Nat.card fr.E) := odd_card_oddPart _

theorem E_le_H : fr.E ≤ h.H := fr.E_le_CS.trans fr.CS_le_H

theorem mem_E_of_odd {y : G} (hy : y ∈ fr.CS) (hodd : Odd (orderOf y)) : y ∈ fr.E :=
  fr.isInternalDirectProduct_CS.2 y hy hodd

include fr in
theorem card_le_two_of_le_CK {W : Subgroup G} (hW : W ≤ h.CK) (hW2 : IsPGroup 2 W) :
    Nat.card W ≤ 2 := by
  have hc : ∀ x ∈ fr.T, ∀ y ∈ W, x * y = y * x := fun x hx y hy =>
    Subgroup.mem_centralizer_iff.mp (hW hy).2 x hx.2
  have hd : fr.T ⊓ W = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    have : x ∈ h.K ⊓ h.CK := ⟨hx.1.2, hW hx.2⟩
    rw [h.K_inf_CK] at this
    exact this
  have hWN : W ≤ Subgroup.normalizer (fr.T : Set G) := fun y hy =>
    JT.mem_normalizer_of_conj_mem fun x hx => by
      rw [← hc x hx y hy, mul_inv_cancel_right]
      exact hx
  have h2 : IsPGroup 2 (fr.T ⊔ W : Subgroup G) :=
    IsPGroup.to_sup_of_normal_left' fr.isPGroup_T hW2 hWN
  obtain ⟨hcard, -⟩ := card_sup_mul_card_inf_of_commute _ _ hc
  rw [hd, Subgroup.card_bot, mul_one, fr.card_T] at hcard
  have := h.card_le_eight h2
  omega

include fr in
theorem isInternalDirectProduct_CK :
    JT.IsInternalDirectProduct (Subgroup.zpowers h.J) h.F h.CK ∧
      ∀ y ∈ h.CK, Odd (orderOf y) → y ∈ h.F := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hJCK : Subgroup.zpowers h.J ≤ h.CK := (Subgroup.zpowers_le).mpr h.J_mem_CK
  refine isInternalDirectProduct_oddPart hJCK h.isPGroup_zpowers_J ?_ ?_
  · rintro ⟨k, hk⟩
    have hcard : Nat.card h.CK = 2 * (Subgroup.zpowers h.J).relIndex h.CK := by
      have := ((Subgroup.zpowers h.J).subgroupOf h.CK).card_mul_index
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hJCK).toEquiv, h.card_zpowers_J] at this
      exact this.symm
    have h4 : 2 ^ 2 ∣ Nat.card h.CK := by
      rw [hcard]
      change 2 ^ 2 ∣ 2 * ((Subgroup.zpowers h.J).subgroupOf h.CK).index
      rw [hk]
      exact ⟨k, by ring⟩
    obtain ⟨W, hW⟩ := Sylow.exists_subgroup_card_pow_prime (G := h.CK) 2 h4
    have hW2 : IsPGroup 2 (W.map h.CK.subtype) := (IsPGroup.of_card hW).map _
    have := fr.card_le_two_of_le_CK (Subgroup.map_subtype_le W) hW2
    rw [Subgroup.card_map_of_injective h.CK.subtype_injective, hW] at this
    omega
  · rw [Subgroup.zpowers_le]
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact (h.commute_J (h.CK_le_H hy))

include fr in
theorem mem_F_of_odd {y : G} (hy : y ∈ h.CK) (hodd : Odd (orderOf y)) : y ∈ h.F :=
  fr.isInternalDirectProduct_CK.2 y hy hodd

include fr in
theorem conj_mem_F {y x : G} (hy : y ∈ h.H) (hx : x ∈ h.F) : y * x * y⁻¹ ∈ h.F := by
  have hxCK := h.F_le_CK hx
  refine fr.mem_F_of_odd ⟨h.H.mul_mem (h.H.mul_mem hy hxCK.1) (h.H.inv_mem hy),
    Subgroup.mem_centralizer_iff.mpr fun k hk => ?_⟩ ?_
  · have hk' : y⁻¹ * k * y⁻¹⁻¹ ∈ h.K := h.conj_mem_K (h.H.inv_mem hy) hk
    have hc := Subgroup.mem_centralizer_iff.mp hxCK.2 _ hk'
    calc k * (y * x * y⁻¹) = y * ((y⁻¹ * k * y⁻¹⁻¹) * x) * y⁻¹ := by group
      _ = y * (x * (y⁻¹ * k * y⁻¹⁻¹)) * y⁻¹ := by rw [hc]
      _ = y * x * y⁻¹ * k := by group
  · rw [orderOf_conj_mul]
    exact odd_orderOf_of_mem_oddPart hx

theorem F_le_E : h.F ≤ fr.E := by
  intro x hx
  have hxCK := h.F_le_CK hx
  refine fr.mem_E_of_odd ?_ (odd_orderOf_of_mem_oddPart hx)
  rw [← fr.H_inf_centralizer_T]
  exact ⟨hxCK.1, Subgroup.centralizer_le fr.T_le_K hxCK.2⟩

theorem F_normal_E : (h.F.subgroupOf fr.E).Normal :=
  (Subgroup.normal_subgroupOf_iff fr.F_le_E).mpr fun _ _ hx hy => fr.conj_mem_F (fr.E_le_H hy) hx

theorem E_inf_centralizer_K : fr.E ⊓ Subgroup.centralizer (h.K : Set G) = h.F := by
  apply le_antisymm
  · rintro x ⟨hxE, hxK⟩
    exact fr.mem_F_of_odd ⟨fr.E_le_H hxE, hxK⟩ (odd_orderOf_of_mem_oddPart hxE)
  · exact le_inf fr.F_le_E (h.F_le_CK.trans h.CK_le_centralizer)

theorem K_inf_E : h.K ⊓ fr.E = ⊥ := by
  rw [eq_bot_iff]
  rintro x ⟨hxK, hxE⟩
  have hxT : x ∈ h.K ⊓ Subgroup.centralizer (fr.T : Set G) :=
    ⟨hxK, fr.CS_le_centralizer_T (fr.E_le_CS hxE)⟩
  rw [PSL2Sub.inf_centralizer_eq h.iso h.odd_p h.f_pos fr.T_le_K fr.isKleinFour_T] at hxT
  exact eq_one_of_odd_of_isPGroup fr.isPGroup_T hxT (odd_orderOf_of_mem_oddPart hxE)

theorem CS_le_normalizer_T : fr.CS ≤ h.H ⊓ Subgroup.normalizer (fr.T : Set G) :=
  le_inf fr.CS_le_H (fr.CS_le_centralizer_T.trans (Subgroup.centralizer_le_normalizer _))

theorem le_centralizer_T_of_isPGroup {P : Subgroup G}
    (hPN : P ≤ Subgroup.normalizer (fr.T : Set G)) (hP : IsPGroup 2 P) :
    P ≤ Subgroup.centralizer (fr.T : Set G) := by
  have h2 : IsPGroup 2 (fr.T ⊔ P : Subgroup G) :=
    IsPGroup.to_sup_of_normal_left' fr.isPGroup_T hP hPN
  have hab := h.isMulCommutative_of_isPGroup h2
  intro x hx
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  exact congrArg Subtype.val (hab.is_comm.comm ⟨y, Subgroup.mem_sup_left hy⟩
    ⟨x, Subgroup.mem_sup_right hx⟩)

theorem index_CS_and_normalizer_T :
    (fr.CS.subgroupOf (h.H ⊓ Subgroup.normalizer (fr.T : Set G))).index = 3 ∧
      h.H ⊓ Subgroup.normalizer (fr.T : Set G) =
        (h.K ⊓ Subgroup.normalizer (fr.T : Set G)) ⊔ fr.CS := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set N := h.H ⊓ Subgroup.normalizer (fr.T : Set G) with hNdef
  set T := fr.T
  have hT := fr.isKleinFour_T
  let := JT.conjAct N T inf_le_right
  let φ : N →* MulAut T := MulDistribMulAction.toMulAut N T
  have hφ : ∀ (n : N) (t : T), ((φ n t : T) : G) = n * t * (n : G)⁻¹ := fun _ _ => rfl
  have hker : φ.ker = fr.CS.subgroupOf N := by
    ext n
    rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf, ← fr.H_inf_centralizer_T]
    constructor
    · intro hn
      refine ⟨n.2.1, Subgroup.mem_centralizer_iff.mpr fun t ht => ?_⟩
      have := congrArg Subtype.val (DFunLike.congr_fun hn ⟨t, ht⟩)
      rw [hφ] at this
      change (n : G) * t * (n : G)⁻¹ = t at this
      calc t * n = ((n : G) * t * (n : G)⁻¹) * n := by rw [this]
        _ = n * t := by group
    · rintro ⟨-, hnC⟩
      ext t
      rw [hφ]
      change (n : G) * t * (n : G)⁻¹ = t
      rw [← Subgroup.mem_centralizer_iff.mp hnC t t.2, mul_inv_cancel_right]
  have hidx : (fr.CS.subgroupOf N).index = Nat.card φ.range := by
    rw [← hker, Subgroup.index_ker]
  have hdvd6 : Nat.card φ.range ∣ 6 := by
    rw [← JT.PSL2Facts.card_mulAut_of_isKleinFour T]
    exact Subgroup.card_subgroup_dvd_card _
  have hodd : ¬ 2 ∣ Nat.card φ.range := by
    rw [← hidx]
    intro h2
    obtain ⟨P⟩ : Nonempty (Sylow 2 N) := inferInstance
    have hPC : (P : Subgroup N) ≤ fr.CS.subgroupOf N := by
      intro x hx
      rw [Subgroup.mem_subgroupOf, ← fr.H_inf_centralizer_T]
      refine ⟨x.2.1, ?_⟩
      have hle := fr.le_centralizer_T_of_isPGroup (P := (P : Subgroup N).map N.subtype)
        ((Subgroup.map_subtype_le _).trans inf_le_right) (P.isPGroup.map _)
      exact hle ⟨x, hx, rfl⟩
    exact P.not_dvd_index (h2.trans (Subgroup.index_dvd_of_le hPC))
  have h12 := PSL2Sub.card_inf_normalizer h.iso h.odd_p h.f_pos h.mod_eight fr.T_le_K hT
  obtain ⟨a, haKN, haC⟩ : ∃ a ∈ h.K ⊓ Subgroup.normalizer (T : Set G),
      a ∉ Subgroup.centralizer (T : Set G) := by
    by_contra hcon
    push Not at hcon
    have hle : h.K ⊓ Subgroup.normalizer (T : Set G) ≤ h.K ⊓ Subgroup.centralizer (T : Set G) :=
      fun x hx => ⟨hx.1, hcon x hx⟩
    rw [PSL2Sub.inf_centralizer_eq h.iso h.odd_p h.f_pos fr.T_le_K hT] at hle
    have := Subgroup.card_le_of_le hle
    rw [h12, fr.card_T] at this
    omega
  have haN : a ∈ N := ⟨h.K_le_H haKN.1, haKN.2⟩
  have hφa : φ ⟨a, haN⟩ ≠ 1 := by
    intro h1
    have : (⟨a, haN⟩ : N) ∈ φ.ker := h1
    rw [hker, Subgroup.mem_subgroupOf] at this
    exact haC (fr.CS_le_centralizer_T this)
  have hne1 : Nat.card φ.range ≠ 1 := by
    intro h1
    have := Subgroup.card_eq_one.mp h1
    have hmem : φ ⟨a, haN⟩ ∈ φ.range := ⟨_, rfl⟩
    rw [this] at hmem
    exact hφa hmem
  have h3 : Nat.card φ.range = 3 := by
    have hpos : 0 < Nat.card φ.range := Nat.card_pos
    have hle : Nat.card φ.range ≤ 6 := Nat.le_of_dvd (by norm_num) hdvd6
    interval_cases hc : Nat.card φ.range <;> simp_all
  refine ⟨hidx.trans h3, ?_⟩
  apply le_antisymm
  · intro n hn
    have : Fact (Nat.Prime (Nat.card φ.range)) := ⟨by rw [h3]; exact Nat.prime_three⟩
    set A : Subgroup φ.range := Subgroup.zpowers ⟨φ ⟨a, haN⟩, ⟨_, rfl⟩⟩
    have hA : A = ⊤ := by
      rcases Subgroup.eq_bot_or_eq_top_of_prime_card A with hb | ht
      · exfalso
        have hmem : (⟨φ ⟨a, haN⟩, ⟨_, rfl⟩⟩ : φ.range) ∈ A := Subgroup.mem_zpowers _
        rw [hb, Subgroup.mem_bot] at hmem
        exact hφa (congrArg Subtype.val hmem)
      · exact ht
    have hmem : (⟨φ ⟨n, hn⟩, ⟨_, rfl⟩⟩ : φ.range) ∈ A := by rw [hA]; exact Subgroup.mem_top _
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hmem
    have hk' : φ (⟨a, haN⟩ ^ k) = φ ⟨n, hn⟩ := by
      have := congrArg Subtype.val hk
      simpa [map_zpow] using this
    have hker' : (⟨a, haN⟩ ^ k)⁻¹ * ⟨n, hn⟩ ∈ φ.ker := by
      rw [MonoidHom.mem_ker, map_mul, map_inv, hk', inv_mul_cancel]
    rw [hker, Subgroup.mem_subgroupOf] at hker'
    have hn' : n = (a ^ k) * ((a ^ k)⁻¹ * n) := by group
    rw [hn']
    refine mul_mem (Subgroup.mem_sup_left (Subgroup.zpow_mem _ haKN k)) (Subgroup.mem_sup_right ?_)
    simpa using hker'
  · exact sup_le (le_inf_iff.mpr ⟨inf_le_left.trans h.K_le_H, inf_le_right⟩) fr.CS_le_normalizer_T

theorem H_eq_K_sup_normalizer : h.H = h.K ⊔ (h.H ⊓ Subgroup.normalizer (fr.T : Set G)) := by
  apply le_antisymm
  · intro x hx
    set T' := fr.T.map (MulAut.conj x).toMonoidHom
    have hT'K : T' ≤ h.K := by
      rintro _ ⟨t, ht, rfl⟩
      exact h.conj_mem_K hx ht.2
    have hT' : Nat.card T' = 4 := by
      rw [Subgroup.card_map_of_injective (MulAut.conj x).injective, fr.card_T]
    obtain ⟨k, hkK, hk⟩ := PSL2Sub.exists_conj_of_card_four h.iso h.odd_p h.f_pos h.mod_eight
      fr.T_le_K hT'K fr.card_T hT'
    have hkx : k * x ∈ h.H ⊓ Subgroup.normalizer (fr.T : Set G) := by
      refine ⟨h.H.mul_mem (h.K_le_H hkK) hx, JT.mem_normalizer_of_conj_mem fun t ht => ?_⟩
      have := hk (x * t * x⁻¹) ⟨t, ht, rfl⟩
      have heq : k * x * t * (k * x)⁻¹ = k * (x * t * x⁻¹) * k⁻¹ := by group
      rw [heq]
      exact this
    have : x = k⁻¹ * (k * x) := by group
    rw [this]
    exact mul_mem (Subgroup.mem_sup_left (h.K.inv_mem hkK)) (Subgroup.mem_sup_right hkx)
  · exact sup_le h.K_le_H inf_le_left

theorem isInternalDirectProduct_H :
    JT.IsInternalDirectProduct (Subgroup.zpowers h.J) (h.K ⊔ fr.E) h.H := by
  have hEN : fr.E ≤ Subgroup.normalizer (h.K : Set G) := fr.E_le_H.trans h.H_le_normalizer
  refine ⟨?_, ?_, ?_⟩
  · apply le_antisymm
    · exact sup_le ((Subgroup.zpowers_le).mpr h.J_mem_H) (sup_le h.K_le_H fr.E_le_H)
    · rw [fr.H_eq_K_sup_normalizer, fr.index_CS_and_normalizer_T.2,
        fr.isInternalDirectProduct_CS.1.1.symm, ← fr.zpowers_J_sup_T]
      refine sup_le (le_sup_of_le_right le_sup_left) (sup_le ?_ ?_)
      · exact le_sup_of_le_right (inf_le_left.trans le_sup_left)
      · refine sup_le (sup_le le_sup_left (le_sup_of_le_right (fr.T_le_K.trans le_sup_left)))
          (le_sup_of_le_right le_sup_right)
  · rw [Subgroup.disjoint_def]
    intro x hxJ hxKE
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hxJ with h1 | rfl
    · exact h1
    exfalso
    obtain ⟨k, hk, e, he, hke⟩ := (mem_sup_iff_of_le_normalizer hEN).mp hxKE
    have he' : e = k⁻¹ * h.J := by rw [← hke]; group
    have hc : k⁻¹ * h.J = h.J * k⁻¹ := h.commute_J (h.K_le_H (h.K.inv_mem hk))
    obtain ⟨m, hm⟩ := odd_orderOf_of_mem_oddPart he
    have hcomm : Commute k⁻¹ h.J := hc
    have hem : (k⁻¹ * h.J) ^ orderOf e = 1 := by rw [← he']; exact pow_orderOf_eq_one e
    have hJpow : h.J ^ (2 * m + 1) = h.J := by
      rw [pow_succ, pow_mul, sq, h.J_mul_J, one_pow, one_mul]
    rw [hcomm.mul_pow, hm, hJpow] at hem
    have hJ : h.J = ((k⁻¹) ^ (2 * m + 1))⁻¹ := eq_inv_of_mul_eq_one_right hem
    exact h.J_not_mem_K (hJ ▸ h.K.inv_mem (h.K.pow_mem (h.K.inv_mem hk) _))
  · rw [Subgroup.zpowers_le, Subgroup.mem_centralizer_iff]
    intro y hy
    exact h.commute_J (sup_le h.K_le_H fr.E_le_H hy)

theorem exists_coords :
    ∃ (e' : h.K ≃* PSL(2, GaloisField h.p h.f)) (P₀ : Sylow 2 PSL(2, ZMod h.p)),
      fr.T = ((P₀ : Subgroup PSL(2, ZMod h.p)).map
        (psl2Map (algebraMap (ZMod h.p) (GaloisField h.p h.f)))).map (psl2Emb e') :=
  PSL2Sub.exists_coords h.iso h.odd_p h.f_pos h.mod_eight fr.T_le_K fr.card_T

theorem E_le_normalizer_K : fr.E ≤ Subgroup.normalizer (h.K : Set G) :=
  fr.E_le_H.trans h.H_le_normalizer

theorem conj_eq_fieldAut
    {e' : h.K ≃* PSL(2, GaloisField h.p h.f)} {P₀ : Sylow 2 PSL(2, ZMod h.p)}
    (hT : fr.T = ((P₀ : Subgroup PSL(2, ZMod h.p)).map
      (psl2Map (algebraMap (ZMod h.p) (GaloisField h.p h.f)))).map (psl2Emb e'))
    {x : G} (hx : x ∈ fr.E) :
    ∃ σ : GaloisField h.p h.f ≃+* GaloisField h.p h.f,
      ∀ y, x * psl2Emb e' y * x⁻¹ = psl2Emb e' (psl2FieldAut _ σ y) :=
  PSL2Sub.conj_eq_fieldAut e' h.odd_p h.f_pos hT h.mod_eight (fr.E_le_normalizer_K hx)
    (fr.CS_le_centralizer_T (fr.E_le_CS hx)) (odd_orderOf_of_mem_oddPart hx)

theorem exists_generator_E :
    ∃ g ∈ fr.E, Subgroup.zpowers g ⊔ h.F = fr.E := by
  obtain ⟨e', P₀, hT⟩ := fr.exists_coords
  set F := GaloisField h.p h.f
  let ψ : fr.E →* MulAut PSL(2, F) :=
    (PSL2Sub.conjHom e').comp (Subgroup.inclusion fr.E_le_normalizer_K)
  have hψ : ∀ x : fr.E, ψ x ∈ (psl2FieldAut F).range := by
    intro x
    obtain ⟨σ, hσ⟩ := fr.conj_eq_fieldAut hT x.2
    exact ⟨σ, ((PSL2Sub.conjHom_eq_iff e' _ _).mpr hσ).symm⟩
  have hcyc : IsCyclic (psl2FieldAut F).range := by
    have := isCyclic_ringEquiv_galoisField (p := h.p) (f := h.f)
    exact isCyclic_of_surjective (psl2FieldAut F).rangeRestrict
      (psl2FieldAut F).rangeRestrict_surjective
  have hle : ψ.range ≤ (psl2FieldAut F).range := by
    rintro _ ⟨x, rfl⟩
    exact hψ x
  have : IsCyclic ψ.range := Subgroup.isCyclic_of_le hle
  obtain ⟨⟨_, ⟨x₀, rfl⟩⟩, hg⟩ := IsCyclic.exists_generator (α := ψ.range)
  refine ⟨x₀, x₀.2, le_antisymm (sup_le ((Subgroup.zpowers_le).mpr x₀.2) fr.F_le_E) ?_⟩
  intro x hx
  obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hg ⟨ψ ⟨x, hx⟩, ⟨_, rfl⟩⟩)
  have hk' : ψ (x₀ ^ k) = ψ ⟨x, hx⟩ := by
    have := congrArg Subtype.val hk
    simpa [map_zpow] using this
  have hker : ψ ((x₀ ^ k)⁻¹ * ⟨x, hx⟩) = 1 := by
    rw [map_mul, map_inv, hk', inv_mul_cancel]
  set z : fr.E := (x₀ ^ k)⁻¹ * ⟨x, hx⟩
  have hzF : (z : G) ∈ h.F := by
    rw [← fr.E_inf_centralizer_K]
    refine ⟨z.2, Subgroup.mem_centralizer_iff.mpr fun y hy => ?_⟩
    obtain ⟨y', rfl⟩ := PSL2Sub.exists_emb_eq e' hy
    have h1 := (PSL2Sub.conjHom_eq_iff e' (Subgroup.inclusion fr.E_le_normalizer_K z) 1).mp hker y'
    change (z : G) * psl2Emb e' y' * (z : G)⁻¹ = psl2Emb e' y' at h1
    calc psl2Emb e' y' * z = ((z : G) * psl2Emb e' y' * (z : G)⁻¹) * z := by rw [h1]
      _ = z * psl2Emb e' y' := by group
  have hx' : x = ((x₀ : G) ^ k) * z := by
    simp only [z, Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_zpow]
    group
  rw [hx']
  exact mul_mem (Subgroup.mem_sup_left (Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) k))
    (Subgroup.mem_sup_right hzF)

end Frame

theorem lemma_2_1 :
    S_lemma_2_1 := by
  intro G _ _ h fr
  exact ⟨h.mod_eight, fr.isInternalDirectProduct_CK.1, h.odd_card_F, h.K_inf_CK,
    fr.isElementaryAbelian_S, fr.card_S, fr.isInternalDirectProduct_S, fr.H_inf_centralizer_T,
    fr.isInternalDirectProduct_CS.1, fr.F_le_E, fr.F_normal_E, fr.exists_generator_E,
    fr.E_inf_centralizer_K, fr.K_inf_E, fr.isInternalDirectProduct_H⟩

theorem case2_of_E_eq_bot :
    ∀ (G : Type) [Group G] [Finite G] (h : Hyp G) (fr : Frame h), commutator G = ⊤ → fr.E = ⊥ →
      Case2 h := by
  intro G _ _ h fr _ hE
  have hH := fr.isInternalDirectProduct_H.1
  rw [hE, sup_bot_eq] at hH
  refine ⟨⊤, Subgroup.normal_top, by rw [Subgroup.index_top]; exact odd_one, ⟨1, ?_⟩,
    ⟨h.K, le_inf le_top h.K_le_H, h.J_not_mem_K, ?_, ⟨h.iso⟩⟩, h.mod_eight⟩
  · exact eq_top_iff.mpr (le_sup_of_le_right le_sup_left)
  · rw [top_inf_eq]
    exact hH.symm

end CFSG.Walter.W67
