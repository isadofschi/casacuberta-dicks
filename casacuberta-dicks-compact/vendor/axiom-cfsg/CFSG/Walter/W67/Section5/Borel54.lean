/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section5/Borel54.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Adapters.QiuzhenLegacy.GorensteinWalter.CatalogueSchreierLinearTwoNormalized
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
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.TwoResidual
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.XI.example_1_3
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonClassification
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonSplitTorusMatrices
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonUnipotent
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma3_4
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Cardinality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2RootSylow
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
public import CFSG.Walter.AStar.Basic
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4E
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.PSL2Aux
public import CFSG.Walter.W67.Section5.Frame5
public import CFSG.Walter.W67.Section5.Real3
public import CFSG.Walter.W67.Section5.Torus
public import CFSG.Walter.W67.Statements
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
open CFSG.GorensteinWalter CFSG.Glauberman.Dickson

namespace Borel5

section PSL2

variable {F : Type} [Field F]

@[expose] def unipParams (V : Subgroup PSL(2, F)) : AddSubgroup F where
  carrier := {x | psl2QuotientMap F (sl2UpperUnipotent x) ∈ V}
  add_mem' {a b} ha hb := by
    change psl2QuotientMap F (sl2UpperUnipotent (a + b)) ∈ V
    rw [← sl2UpperUnipotent_mul, map_mul]
    exact V.mul_mem ha hb
  zero_mem' := by
    change psl2QuotientMap F (sl2UpperUnipotent 0) ∈ V
    rw [sl2UpperUnipotent_zero, map_one]
    exact V.one_mem
  neg_mem' {a} ha := by
    change psl2QuotientMap F (sl2UpperUnipotent (-a)) ∈ V
    rw [← sl2UpperUnipotent_inv, map_inv]
    exact V.inv_mem ha

theorem unip_eq_bot_or_eq_top [Finite F] {V : Subgroup PSL(2, F)}
    (hVU : V ≤ unip F) (hV : ∀ a : Fˣ, ∀ v ∈ V, torusHom F a * v * (torusHom F a)⁻¹ ∈ V) :
    V = ⊥ ∨ V = unip F := by
  classical
  set W := unipParams V
  let S : AddSubgroup F :=
    { carrier := {c | ∀ x ∈ W, c * x ∈ W}
      add_mem' := fun {a b} ha hb x hx => by rw [add_mul]; exact W.add_mem (ha x hx) (hb x hx)
      zero_mem' := fun x _ => by rw [zero_mul]; exact W.zero_mem
      neg_mem' := fun {a} ha x hx => by rw [neg_mul]; exact W.neg_mem (ha x hx) }
  have hsq : ∀ a : Fˣ, (a : F) ^ 2 ∈ S := by
    intro a x hx
    have := hV a _ hx
    rw [torusHom_conj] at this
    exact this
  let : Fintype F := Fintype.ofFinite F
  obtain ⟨p, -, n, hp, hcard⟩ := FiniteField.card' F
  have : Fact p.Prime := ⟨hp⟩
  have hFcard : Nat.card F = p ^ (n : ℕ) := by rw [Nat.card_eq_fintype_card, hcard]
  let sqHom : Fˣ →* Fˣ := powMonoidHom 2
  have hker : Nat.card sqHom.ker ≤ 2 := by
    have hset : (sqHom.ker : Set Fˣ) ⊆ {1, -1} := by
      intro a ha
      have ha' : a ^ 2 = 1 := ha
      have : (a : F) * a = 1 := by
        have := congrArg Units.val ha'
        simpa [pow_two] using this
      rcases mul_self_eq_one_iff.mp this with h | h
      · exact Or.inl (Units.ext h)
      · exact Or.inr (Units.ext h)
    calc Nat.card sqHom.ker = (sqHom.ker : Set Fˣ).ncard := Nat.card_coe_set_eq _
      _ ≤ ({1, -1} : Set Fˣ).ncard := Set.ncard_le_ncard hset (Set.toFinite _)
      _ ≤ ({-1} : Set Fˣ).ncard + 1 := Set.ncard_insert_le 1 {-1}
      _ = 2 := by rw [Set.ncard_singleton]
  have hrange : Nat.card F - 1 ≤ 2 * Nat.card sqHom.range := by
    have h1 := Subgroup.card_ker_mul_card_range sqHom
    rw [Nat.card_units] at h1
    calc Nat.card F - 1 = Nat.card sqHom.ker * Nat.card sqHom.range := h1.symm
      _ ≤ 2 * Nat.card sqHom.range := Nat.mul_le_mul_right _ hker
  have hSge : Nat.card F < 2 * Nat.card S := by
    let ι : Option sqHom.range → S := fun o => match o with
      | none => ⟨0, S.zero_mem⟩
      | some y => ⟨((y : Fˣ) : F), by
          obtain ⟨a, ha⟩ := y.2
          rw [← ha]
          exact hsq a⟩
    have hι : Function.Injective ι := by
      intro o₁ o₂ h
      cases o₁ with
      | none =>
        cases o₂ with
        | none => rfl
        | some y =>
          exfalso
          have := congrArg Subtype.val h
          exact (Units.ne_zero (y : Fˣ)) this.symm
      | some y₁ =>
        cases o₂ with
        | none =>
          exfalso
          have := congrArg Subtype.val h
          exact (Units.ne_zero (y₁ : Fˣ)) this
        | some y₂ =>
          have := congrArg Subtype.val h
          simp only [ι] at this
          rw [Subtype.ext (Units.ext this)]
    have hle := Nat.card_le_card_of_injective ι hι
    rw [Finite.card_option] at hle
    have hpos : 1 ≤ Nat.card F := Nat.card_pos
    omega
  have hStop : S = ⊤ := by
    have hdvd : Nat.card S ∣ p ^ (n : ℕ) := by
      rw [← hFcard]
      exact AddSubgroup.card_addSubgroup_dvd_card S
    obtain ⟨d, hd, hSd⟩ := (Nat.dvd_prime_pow hp).mp hdvd
    have hdn : d = n := by
      by_contra hne
      have hlt : d + 1 ≤ n := by omega
      have h1 : p ^ (d + 1) ≤ p ^ (n : ℕ) := Nat.pow_le_pow_right hp.pos hlt
      rw [hFcard, hSd] at hSge
      have h2 : 2 * p ^ d ≤ p ^ (d + 1) := by
        rw [pow_succ, mul_comm]
        exact Nat.mul_le_mul_left _ hp.two_le
      omega
    apply AddSubgroup.eq_top_of_card_eq
    rw [hSd, hdn, ← hFcard]
  rcases AddSubgroup.bot_or_exists_ne_zero W with hW | ⟨w, hw, hw0⟩
  · left
    rw [eq_bot_iff]
    intro v hv
    obtain ⟨x, rfl⟩ := (mem_psl2UpperUnipotentSubgroup_iff v).mp (hVU hv)
    have hx : x ∈ W := hv
    rw [hW, AddSubgroup.mem_bot] at hx
    rw [hx, sl2UpperUnipotent_zero, map_one]
    exact Subgroup.one_mem _
  · right
    apply le_antisymm hVU
    intro u hu
    obtain ⟨y, rfl⟩ := (mem_psl2UpperUnipotentSubgroup_iff u).mp hu
    have hyS : y * (w : F)⁻¹ ∈ S := by rw [hStop]; exact AddSubgroup.mem_top _
    have := hyS w hw
    rw [inv_mul_cancel_right₀ hw0] at this
    exact this

theorem conj_unip_fixed_iff {g : PSL(2, F)} {y : F} (hy : y ≠ 0) (pt : PSL2ProjectiveLine F) :
    (g * psl2QuotientMap F (sl2UpperUnipotent y) * g⁻¹) • pt = pt ↔
      pt = g • psl2ProjectiveInfinity F := by
  rw [mul_smul, mul_smul]
  constructor
  · intro h
    have h1 : psl2QuotientMap F (sl2UpperUnipotent y) • (g⁻¹ • pt) = g⁻¹ • pt := by
      have := congrArg (fun z => g⁻¹ • z) h
      simpa [smul_smul] using this
    rw [unip_fixed_iff hy] at h1
    rw [← h1, smul_inv_smul]
  · rintro rfl
    rw [inv_smul_smul, (unip_fixed_iff hy _).mpr rfl]

theorem exists_fixed_of_isPGroup {p f : ℕ} [Fact p.Prime] [Finite F]
    (hFcard : Nat.card F = p ^ f) {N : Subgroup PSL(2, F)} (hN : IsPGroup p N) (hN1 : N ≠ ⊥) :
    ∃ x : PSL2ProjectiveLine F, ∀ h ∈ Subgroup.normalizer (N : Set PSL(2, F)), h • x = x := by
  obtain ⟨Q, hQ⟩ := psl2UpperUnipotent_isSylow F hFcard
  obtain ⟨P, hP⟩ := hN.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq PSL(2, F) Q P
  have hNg : ∀ n ∈ N, ∃ y : F, n = g * psl2QuotientMap F (sl2UpperUnipotent y) * g⁻¹ := by
    intro n hn
    have hnP : n ∈ (P : Subgroup PSL(2, F)) := hP hn
    rw [← hg, Sylow.coe_subgroup_smul, hQ] at hnP
    obtain ⟨u, hu, rfl⟩ := hnP
    obtain ⟨y, rfl⟩ := (mem_psl2UpperUnipotentSubgroup_iff u).mp hu
    exact ⟨y, rfl⟩
  obtain ⟨n₀, hn₀, hn₀1⟩ := (Subgroup.bot_or_exists_ne_one N).resolve_left hN1
  obtain ⟨y₀, hy₀⟩ := hNg n₀ hn₀
  have hy₀0 : y₀ ≠ 0 := by
    rintro rfl
    apply hn₀1
    rw [hy₀, sl2UpperUnipotent_zero, map_one, mul_one, mul_inv_cancel]
  refine ⟨g • psl2ProjectiveInfinity F, fun h hh => ?_⟩
  have hc : h⁻¹ * n₀ * h⁻¹⁻¹ ∈ N :=
    (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hh) n₀).mp hn₀
  obtain ⟨y₁, hy₁⟩ := hNg _ hc
  have hfix1 : (h⁻¹ * n₀ * h⁻¹⁻¹) • (g • psl2ProjectiveInfinity F) =
      g • psl2ProjectiveInfinity F := by
    rw [hy₁]
    by_cases hy₁0 : y₁ = 0
    · rw [hy₁0, sl2UpperUnipotent_zero, map_one, mul_one, mul_inv_cancel, one_smul]
    · exact (conj_unip_fixed_iff hy₁0 _).mpr rfl
  have hfix2 : n₀ • (h • g • psl2ProjectiveInfinity F) = h • g • psl2ProjectiveInfinity F := by
    calc n₀ • (h • g • psl2ProjectiveInfinity F)
        = (h * (h⁻¹ * n₀ * h⁻¹⁻¹)) • (g • psl2ProjectiveInfinity F) := by
          rw [smul_smul]; congr 1; group
      _ = h • ((h⁻¹ * n₀ * h⁻¹⁻¹) • (g • psl2ProjectiveInfinity F)) := by rw [mul_smul]
      _ = h • g • psl2ProjectiveInfinity F := by rw [hfix1]
  rw [hy₀, conj_unip_fixed_iff hy₀0] at hfix2
  exact hfix2

theorem eq_of_torus_fixed {a : Fˣ} (ha : (a : F) ^ 2 ≠ 1) {x : PSL2ProjectiveLine F}
    (hx : torusHom F a • x = x) :
    x = psl2ProjectiveInfinity F ∨ x = psl2ProjectiveZero F := by
  induction x using Projectivization.ind with
  | h v hv =>
    change psl2QuotientMap F (splitTorusSLHom F a) • Projectivization.mk F v hv = _ at hx
    rw [psl2QuotientMap_smul, Projectivization.smul_mk, Projectivization.mk_eq_mk_iff] at hx
    obtain ⟨c, hc⟩ := hx
    have hTv : splitTorusSLHom F a • v = ![(a : F) * v 0, (a : F)⁻¹ * v 1] := by
      change Matrix.mulVec (splitTorusSLHom F a).val v = _
      ext i
      fin_cases i <;> simp [Matrix.mulVec, Matrix.vecHead, Matrix.vecTail]
    rw [hTv] at hc
    have h0 : (c : F) * v 0 = (a : F) * v 0 := by simpa [Units.smul_def] using congrFun hc 0
    have h1 : (c : F) * v 1 = (a : F)⁻¹ * v 1 := by simpa [Units.smul_def] using congrFun hc 1
    by_cases hv1 : v 1 = 0
    · left
      rw [psl2ProjectiveInfinity, Projectivization.mk_eq_mk_iff']
      refine ⟨v 0, ?_⟩
      ext i
      fin_cases i <;> simp [hv1]
    · by_cases hv0 : v 0 = 0
      · right
        rw [psl2ProjectiveZero, Projectivization.mk_eq_mk_iff']
        refine ⟨v 1, ?_⟩
        ext i
        fin_cases i <;> simp [hv0]
      · exfalso
        have hca : (c : F) = a := mul_right_cancel₀ hv0 h0
        have hca' : (c : F) = (a : F)⁻¹ := mul_right_cancel₀ hv1 h1
        apply ha
        rw [pow_two]
        calc (a : F) * a = (a : F) * c := by rw [hca]
          _ = (a : F) * (a : F)⁻¹ := by rw [hca']
          _ = 1 := mul_inv_cancel₀ (Units.ne_zero a)

theorem weyl_smul_infinity : weyl F • psl2ProjectiveInfinity F = psl2ProjectiveZero F := by
  change psl2QuotientMap F (standardSplitWeylSL F) • _ = _
  rw [psl2QuotientMap_smul, psl2ProjectiveInfinity, Projectivization.smul_mk, psl2ProjectiveZero,
    Projectivization.mk_eq_mk_iff]
  refine ⟨1, ?_⟩
  change _ = Matrix.mulVec (standardSplitWeylSL F).val ![1, 0]
  ext i
  fin_cases i <;> simp [Matrix.mulVec, Matrix.vecHead, Matrix.vecTail]

@[expose] noncomputable def unipOpp (F : Type) [Field F] : Subgroup PSL(2, F) :=
  (unip F).map (MulAut.conj (weyl F)).toMonoidHom

theorem torus_conj_weyl : (torus F).map (MulAut.conj (weyl F)).toMonoidHom = torus F := by
  ext d
  constructor
  · rintro ⟨d', hd', rfl⟩
    change weyl F * d' * (weyl F)⁻¹ ∈ torus F
    rw [weyl_conj_torus hd']
    exact (torus F).inv_mem hd'
  · intro hd
    refine ⟨d⁻¹, (torus F).inv_mem hd, ?_⟩
    change weyl F * d⁻¹ * (weyl F)⁻¹ = d
    rw [weyl_conj_torus ((torus F).inv_mem hd), inv_inv]

theorem stab_infinity : MulAction.stabilizer PSL(2, F) (psl2ProjectiveInfinity F) =
    unip F ⊔ torus F := by
  rw [← normalizer_unip, psl2UpperUnipotent_normalizer_eq_borel]
  rfl

theorem stab_zero : MulAction.stabilizer PSL(2, F) (psl2ProjectiveZero F) =
    unipOpp F ⊔ torus F := by
  rw [← weyl_smul_infinity, MulAction.stabilizer_smul_eq_stabilizer_map_conj, stab_infinity,
    Subgroup.map_sup]
  change (unipOpp F) ⊔ (torus F).map (MulAut.conj (weyl F)).toMonoidHom = _
  rw [torus_conj_weyl]

theorem even_mul_sq_sub_one {q : ℕ} (hq : Odd q) : Even (q * (q ^ 2 - 1)) := by
  obtain ⟨k, rfl⟩ := hq
  apply Nat.even_mul.mpr
  right
  have : (2 * k + 1) ^ 2 - 1 = 2 * (2 * k * (k + 1)) := by
    rw [show (2 * k + 1) ^ 2 = 4 * k * k + 4 * k + 1 by ring]
    rw [Nat.add_sub_cancel]
    ring
  rw [this]
  exact even_two_mul _

theorem even_mul_sq_sub_one_div_two {q : ℕ} (hq : Odd q) : Even (q * (q ^ 2 - 1) / 2) := by
  obtain ⟨k, rfl⟩ := hq
  have h1 : (2 * k + 1) ^ 2 - 1 = 4 * (k * (k + 1)) := by
    rw [show (2 * k + 1) ^ 2 = 4 * k * k + 4 * k + 1 by ring]
    rw [Nat.add_sub_cancel]
    ring
  obtain ⟨j, hj⟩ := Nat.even_mul_succ_self k
  rw [h1, hj, show (2 * k + 1) * (4 * (j + j)) = 2 * ((2 * k + 1) * (2 * (j + j))) by ring,
    Nat.mul_div_cancel_left _ (by norm_num)]
  exact Nat.even_mul.mpr (Or.inr (even_two_mul _))

theorem le_borel_of_odd
    {p f : ℕ} [hpp : Fact p.Prime] [Finite F] (hFcard : Nat.card F = p ^ f)
    (hp : Odd p) (hF5 : 5 ≤ Nat.card F) {M : Subgroup PSL(2, F)} (hTM : torus F ≤ M)
    (hodd : Odd (Nat.card M)) : M ≤ unip F ⊔ torus F ∨ M ≤ unipOpp F ⊔ torus F := by
  classical
  have hF2 : ringChar F ≠ 2 := by
    have : CharP F p := by
      let : Fintype F := Fintype.ofFinite F
      exact charP_of_card_eq_prime_pow (by rw [← Nat.card_eq_fintype_card, hFcard])
    rw [ringChar.eq F p]
    rintro rfl
    exact absurd hp (by decide)
  have hT := card_torus hF2 (F := F)
  have hTcard2 : 2 ≤ Nat.card (torus F) := by omega
  obtain ⟨t, ht, ht1⟩ := (Subgroup.bot_or_exists_ne_one (torus F)).resolve_left (by
    intro h
    rw [h, Subgroup.card_bot] at hTcard2
    omega)
  obtain ⟨a, rfl⟩ := ht
  have ha : (a : F) ^ 2 ≠ 1 := fun h => ht1 ((torusHom_eq_one_iff a).mpr h)
  have hfix : ∀ x : PSL2ProjectiveLine F, (∀ h ∈ M, h • x = x) →
      M ≤ unip F ⊔ torus F ∨ M ≤ unipOpp F ⊔ torus F := by
    intro x hx
    rcases eq_of_torus_fixed ha (hx _ (hTM ⟨a, rfl⟩)) with rfl | rfl
    · left
      rw [← stab_infinity]
      exact fun h hh => hx h hh
    · right
      rw [← stab_zero]
      exact fun h hh => hx h hh
  have hMT : Nat.card (torus F) ∣ Nat.card M := Subgroup.card_dvd_of_le hTM
  have hcopT : Nat.Coprime p (Nat.card (torus F)) := by
    have hc := coprime_card_unip_torus hF2 (F := F)
    rw [psl2UpperUnipotentSubgroup_card, hFcard] at hc
    exact Nat.Coprime.coprime_dvd_left (dvd_pow_self p (by
      rintro rfl
      rw [pow_zero] at hFcard
      omega)) hc
  have hgcd : Nat.gcd (p ^ f - 1) 2 = 2 := by
    apply Nat.gcd_eq_right
    have : Odd (p ^ f) := hp.pow
    obtain ⟨k, hk⟩ := this
    exact ⟨k, by omega⟩
  have heq_T : Nat.card M ≤ Nat.card (torus F) → M ≤ unip F ⊔ torus F := by
    intro hle
    have : torus F = M := Subgroup.eq_of_le_of_card_ge hTM hle
    rw [← this]
    exact le_sup_right
  have hoddcard : ∀ (X : Type) [Group X] [Finite X], Nonempty (M ≃* X) → ¬ Even (Nat.card X) := by
    rintro X _ _ ⟨e⟩ hX
    rw [← Nat.card_congr e.toEquiv] at hX
    exact (Nat.not_even_iff_odd.mpr hodd) hX
  rcases huppert_II_8_27_dickson_psl2_subgroup_classification hFcard M with
    hEl | ⟨z, hz, hzc, -⟩ | ⟨z, -, hzc, -⟩ | ⟨-, hA4⟩ | ⟨-, hS4⟩ | ⟨-, hA5⟩ |
      ⟨m, t, -, ht, N, C, hNn, -, hNc, -, hCc, -, hNC⟩ | ⟨m, hm, -, hPSL⟩ | ⟨m, hm, -, hPGL⟩
  ·
    exfalso
    have hpg : IsPGroup p M := IsElementaryAbelian.isPGroup p M
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hpg
    rw [hk] at hMT
    obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow hpp.out).mp hMT
    rw [hj] at hcopT
    have : j = 0 := by
      by_contra hj0
      exact hpp.out.one_lt.ne' (Nat.Coprime.eq_one_of_dvd hcopT (dvd_pow_self p hj0))
    rw [hj, this, pow_zero] at hTcard2
    omega
  ·
    have hTeq : Nat.card (torus F) = (p ^ f - 1) / 2 := by rw [← hFcard]; omega
    rw [hFcard, hgcd] at hz
    rcases hz with hz | hz
    · left
      apply heq_T
      rw [hzc]
      exact Nat.le_of_dvd (by omega) (by rw [hTeq]; exact hz)
    · exfalso
      have h1 : Nat.card (torus F) ∣ (p ^ f + 1) / 2 := by
        rw [← hzc] at hz
        exact hMT.trans hz
      have h2 : (p ^ f + 1) / 2 = Nat.card (torus F) + 1 := by
        rw [hTeq]
        have : Odd (p ^ f) := hp.pow
        obtain ⟨k, hk⟩ := this
        rw [hk]
        omega
      rw [h2] at h1
      have h3 := (Nat.dvd_add_right (dvd_refl _)).mp h1
      have := Nat.le_of_dvd one_pos h3
      omega
  · exact absurd (hzc ▸ even_two_mul z) (Nat.not_even_iff_odd.mpr hodd)
  · exfalso
    apply hoddcard _ hA4
    rw [Nat.card_eq_fintype_card, card_alternatingGroup]
    decide
  · exfalso
    apply hoddcard _ hS4
    rw [Nat.card_eq_fintype_card, Fintype.card_perm]
    decide
  · exfalso
    apply hoddcard _ hA5
    rw [Nat.card_eq_fintype_card, card_alternatingGroup]
    decide
  ·
    by_cases hN : N = ⊥
    · left
      apply heq_T
      have hCtop : C = ⊤ := by rw [← hNC, hN, bot_sup_eq]
      have hMC : Nat.card M = t := by
        rw [← hCc, hCtop, Subgroup.card_top]
      rw [hMC]
      rw [hgcd] at ht
      have hTeq : Nat.card (torus F) = (p ^ f - 1) / 2 := by rw [← hFcard]; omega
      exact Nat.le_of_dvd (by omega) (by rw [hTeq]; exact ht)
    · obtain ⟨x, hx⟩ := exists_fixed_of_isPGroup hFcard (N := N.map M.subtype)
        ((IsPGroup.of_card hNc).map _)
        (by
          intro h
          apply hN
          rw [← Subgroup.map_eq_bot_iff_of_injective N M.subtype_injective]
          exact h)
      apply hfix x
      intro h hh
      apply hx
      rw [Subgroup.mem_normalizer_iff_map_conj_eq]
      apply Subgroup.eq_of_le_of_card_ge
      · rintro _ ⟨_, ⟨y', hy', rfl⟩, rfl⟩
        exact ⟨⟨h, hh⟩ * y' * ⟨h, hh⟩⁻¹, hNn.conj_mem y' hy' ⟨h, hh⟩, rfl⟩
      · exact (Subgroup.card_map_of_injective (MulAut.conj h).injective).ge
  · exfalso
    apply hoddcard _ hPSL
    have hm' : 0 < m := Nat.pos_of_ne_zero hm
    have hcardm : Nat.card (GaloisField p m) = p ^ m := GaloisField.card p m hm
    rw [psl2_card_formula _ ⟨p, m, hpp.out, hp, hm', hcardm⟩, hcardm]
    exact even_mul_sq_sub_one_div_two hp.pow
  · exfalso
    have : Finite (Matrix.ProjGenLinGroup (Fin 2) (GaloisField p m)) :=
      Finite.of_surjective _ Matrix.ProjGenLinGroup.mk_surjective
    apply hoddcard _ hPGL
    have hcardm : Nat.card (GaloisField p m) = p ^ m := GaloisField.card p m hm
    rw [BenderSuzuki.External.huppertXI13_card_pgl2, hcardm]
    exact even_mul_sq_sub_one hp.pow

theorem le_unip_of_isPGroup {p f : ℕ} [Fact p.Prime] [Finite F] (hFcard : Nat.card F = p ^ f)
    (hF2 : ringChar F ≠ 2) {X : Subgroup PSL(2, F)} (hX : IsPGroup p X)
    (hXB : X ≤ unip F ⊔ torus F) : X ≤ unip F := by
  intro x hx
  rw [← stab_infinity] at hXB
  set Bo := psl2Borel F
  set U := (unip F).subgroupOf Bo
  have hUn : U.Normal := psl2UpperUnipotent_normal_in_borel (K := F)
  have hU : Nat.card U = Nat.card (unip F) :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe psl2UpperUnipotent_le_borel).toEquiv
  have hQ : Nat.card (Bo ⧸ U) = Nat.card (torus F) := by
    have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup U
    rw [hU] at h1
    have h2 := card_borel hF2 (F := F)
    have hpos : 0 < Nat.card (unip F) := Nat.card_pos
    apply Nat.eq_of_mul_eq_mul_right hpos
    rw [← h1]
    exact h2.trans (mul_comm _ _)
  set xb : Bo := ⟨x, hXB hx⟩
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp hX) ⟨x, hx⟩
  rw [Subgroup.orderOf_mk] at hk
  have h1 : (xb : Bo ⧸ U) ^ (p ^ k) = 1 := by
    rw [← QuotientGroup.mk_pow]
    have : xb ^ (p ^ k) = 1 := Subtype.ext (by
      change x ^ (p ^ k) = 1
      rw [← hk]
      exact pow_orderOf_eq_one x)
    rw [this, QuotientGroup.mk_one]
  have h2 : (xb : Bo ⧸ U) ^ Nat.card (torus F) = 1 := by
    rw [← hQ]
    exact pow_card_eq_one'
  have hcop : Nat.Coprime (p ^ k) (Nat.card (torus F)) := by
    have hc := coprime_card_unip_torus hF2 (F := F)
    rw [psl2UpperUnipotentSubgroup_card, hFcard] at hc
    rcases Nat.eq_zero_or_pos f with hf | hf
    · subst hf
      rw [pow_zero] at hFcard
      exfalso
      have : (1 : ℕ) < Nat.card F := Finite.one_lt_card
      omega
    · exact Nat.Coprime.pow_left k (Nat.Coprime.coprime_dvd_left (dvd_pow_self p hf.ne') hc)
  have h3 := pow_gcd_eq_one.mpr ⟨h1, h2⟩
  rw [hcop, pow_one] at h3
  have h4 : xb ∈ U := (QuotientGroup.eq_one_iff (N := U) xb).mp h3
  exact h4

theorem odd_card_borel [Finite F] (hF2 : ringChar F ≠ 2) (hF4 : Nat.card F % 4 = 3) :
    Odd (Nat.card (unip F ⊔ torus F : Subgroup PSL(2, F))) := by
  rw [← stab_infinity]
  change Odd (Nat.card (psl2Borel F))
  rw [card_borel hF2, psl2UpperUnipotentSubgroup_card]
  have h2 := card_torus hF2 (F := F)
  apply Nat.odd_mul.mpr
  constructor
  · rw [Nat.odd_iff]; omega
  · rw [Nat.odd_iff]; omega

end PSL2

theorem exists_fixed_ne_one {G : Type*} [Group G] [Finite G] {p : ℕ} [Fact p.Prime]
    {R P : Subgroup G} (hR : IsPGroup p R) (hP : IsPGroup p P) (hP1 : P ≠ ⊥)
    (hRP : R ≤ Subgroup.normalizer (P : Set G)) :
    ∃ y ∈ P, y ≠ 1 ∧ ∀ r ∈ R, r * y * r⁻¹ = y := by
  let := JT.conjAct R P hRP
  have hmod := hR.card_modEq_card_fixedPoints P
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP
  have hk0 : k ≠ 0 := by
    rintro rfl
    apply hP1
    rw [pow_zero] at hk
    exact Subgroup.eq_bot_of_card_eq P hk
  rw [hk] at hmod
  have hdvd : p ∣ Nat.card (MulAction.fixedPoints R P) := by
    have := (Nat.modEq_zero_iff_dvd.mp (hmod.symm.trans (Nat.modEq_zero_iff_dvd.mpr
      (dvd_pow_self p hk0))))
    exact this
  have hone : (1 : P) ∈ MulAction.fixedPoints R P := fun r => smul_one r
  have : Nonempty (MulAction.fixedPoints R P) := ⟨⟨1, hone⟩⟩
  have h2 : 1 < Nat.card (MulAction.fixedPoints R P) :=
    lt_of_lt_of_le (Fact.out : p.Prime).one_lt (Nat.le_of_dvd Nat.card_pos hdvd)
  have : Nontrivial (MulAction.fixedPoints R P) := Finite.one_lt_card_iff_nontrivial.mp h2
  obtain ⟨⟨y, hy⟩, hy1⟩ := exists_ne (⟨1, hone⟩ : MulAction.fixedPoints R P)
  refine ⟨y, y.2, fun h => hy1 (Subtype.ext (Subtype.ext h)), fun r hr => ?_⟩
  have hy' : ∀ r : R, r • y = y := hy
  have := hy' ⟨r, hr⟩
  exact congrArg Subtype.val this

end Borel5

variable {G : Type} [Group G] [Finite G]

namespace Frame5

variable {s : Std G} (f5 : Frame5 s)

open Borel5

@[expose] noncomputable def img (s : Std G) (h : PSL(2, GaloisField s.p s.f))
    (H : Subgroup PSL(2, GaloisField s.p s.f)) : Subgroup G :=
  (H.map (MulAut.conj h).toMonoidHom).map (psl2Emb s.iso)

theorem mem_img {h : PSL(2, GaloisField s.p s.f)} {H : Subgroup PSL(2, GaloisField s.p s.f)}
    {x : G} : x ∈ img s h H ↔ ∃ y ∈ H, x = psl2Emb s.iso (h * y * h⁻¹) := by
  constructor
  · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    exact ⟨y, hy, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨_, ⟨y, hy, rfl⟩, rfl⟩

theorem img_le_K (h : PSL(2, GaloisField s.p s.f)) (H : Subgroup PSL(2, GaloisField s.p s.f)) :
    img s h H ≤ s.K :=
  PSL2Sub.map_le s.iso _

theorem img_sup (h : PSL(2, GaloisField s.p s.f)) (H H' : Subgroup PSL(2, GaloisField s.p s.f)) :
    img s h (H ⊔ H') = img s h H ⊔ img s h H' := by
  rw [img, img, img, Subgroup.map_sup, Subgroup.map_sup]

theorem card_img (h : PSL(2, GaloisField s.p s.f)) (H : Subgroup PSL(2, GaloisField s.p s.f)) :
    Nat.card (img s h H) = Nat.card H := by
  rw [img, Subgroup.card_map_of_injective (PSL2Sub.emb_injective s.iso),
    Subgroup.card_map_of_injective (MulAut.conj h).injective]

@[expose] noncomputable def pull (s : Std G) (h : PSL(2, GaloisField s.p s.f)) (V : Subgroup G) :
    Subgroup PSL(2, GaloisField s.p s.f) :=
  (V.comap (psl2Emb s.iso)).map (MulAut.conj h⁻¹).toMonoidHom

theorem img_pull (h : PSL(2, GaloisField s.p s.f)) {V : Subgroup G} (hV : V ≤ s.K) :
    img s h (pull s h V) = V := by
  have hid : ((V.comap (psl2Emb s.iso)).map (MulAut.conj h⁻¹).toMonoidHom).map
      (MulAut.conj h).toMonoidHom = V.comap (psl2Emb s.iso) := by
    rw [Subgroup.map_map]
    have : (MulAut.conj h).toMonoidHom.comp (MulAut.conj h⁻¹).toMonoidHom = MonoidHom.id _ := by
      ext y
      simp
    rw [this, Subgroup.map_id]
  rw [img, pull, hid]
  exact PSL2Sub.map_comap_emb s.iso hV

theorem pull_le_iff (h : PSL(2, GaloisField s.p s.f)) {V : Subgroup G} (hV : V ≤ s.K)
    (H : Subgroup PSL(2, GaloisField s.p s.f)) : pull s h V ≤ H ↔ V ≤ img s h H := by
  constructor
  · intro hle
    rw [← img_pull h hV]
    exact Subgroup.map_mono (Subgroup.map_mono hle)
  · intro hle y hy
    obtain ⟨z, hz, rfl⟩ := hy
    have hzV : psl2Emb s.iso z ∈ V := hz
    obtain ⟨w, hw, hwz⟩ := mem_img.mp (hle hzV)
    have := PSL2Sub.emb_injective s.iso hwz
    rw [this]
    simpa [MulAut.conj_apply, mul_assoc] using hw

theorem irred {h : PSL(2, GaloisField s.p s.f)} (hB : f5.B = img s h (torus _))
    {V : Subgroup G} (hV : V ≤ img s h (unip _))
    (hVB : ∀ b ∈ f5.B, ∀ v ∈ V, b * v * b⁻¹ ∈ V) : V = ⊥ ∨ V = img s h (unip _) := by
  have hVK : V ≤ s.K := hV.trans (img_le_K h _)
  have hle : pull s h V ≤ unip _ := (pull_le_iff h hVK _).mpr hV
  have hinv : ∀ a : (GaloisField s.p s.f)ˣ, ∀ v ∈ pull s h V,
      torusHom _ a * v * (torusHom _ a)⁻¹ ∈ pull s h V := by
    intro a v hv
    obtain ⟨y, hy, rfl⟩ := hv
    have hyV : psl2Emb s.iso y ∈ V := hy
    set b := psl2Emb s.iso (h * torusHom _ a * h⁻¹)
    have hbB : b ∈ f5.B := by rw [hB]; exact mem_img.mpr ⟨_, ⟨a, rfl⟩, rfl⟩
    have h1 := hVB b hbB _ hyV
    refine ⟨(h * torusHom _ a * h⁻¹) * y * (h * torusHom _ a * h⁻¹)⁻¹, ?_, ?_⟩
    · change psl2Emb s.iso _ ∈ V
      rw [map_mul, map_mul, map_inv]
      exact h1
    · simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      group
  rcases unip_eq_bot_or_eq_top hle hinv with h0 | h0
  · left
    rw [← img_pull h hVK, h0, img, Subgroup.map_bot, Subgroup.map_bot]
  · right
    rw [← img_pull h hVK, h0]

theorem le_pull_iff (h : PSL(2, GaloisField s.p s.f)) {V : Subgroup G} (hV : V ≤ s.K)
    (H : Subgroup PSL(2, GaloisField s.p s.f)) : H ≤ pull s h V ↔ img s h H ≤ V := by
  constructor
  · intro hle
    rw [← img_pull h hV (V := V)]
    exact Subgroup.map_mono (Subgroup.map_mono hle)
  · intro hle y hy
    have : psl2Emb s.iso (h * y * h⁻¹) ∈ V := hle (mem_img.mpr ⟨y, hy, rfl⟩)
    exact ⟨h * y * h⁻¹, this, by simp [mul_assoc]⟩

theorem card_pull (h : PSL(2, GaloisField s.p s.f)) {V : Subgroup G} (hV : V ≤ s.K) :
    Nat.card (pull s h V) = Nat.card V := by
  rw [pull, Subgroup.card_map_of_injective (MulAut.conj h⁻¹).injective,
    PSL2Sub.card_comap_emb s.iso hV]

theorem img_map_conj (h k : PSL(2, GaloisField s.p s.f))
    (H : Subgroup PSL(2, GaloisField s.p s.f)) :
    img s h (H.map (MulAut.conj k).toMonoidHom) = img s (h * k) H := by
  ext x
  rw [mem_img, mem_img]
  constructor
  · rintro ⟨_, ⟨z, hz, rfl⟩, rfl⟩
    exact ⟨z, hz, by simp [mul_assoc]⟩
  · rintro ⟨z, hz, rfl⟩
    exact ⟨k * z * k⁻¹, ⟨z, hz, rfl⟩, by simp [mul_assoc]⟩

theorem img_unipOpp (g : PSL(2, GaloisField s.p s.f)) :
    img s g (unipOpp _) = img s (g * weyl _) (unip _) := img_map_conj g _ _

theorem img_torus_weyl (g : PSL(2, GaloisField s.p s.f)) :
    img s (g * weyl _) (torus _) = img s g (torus _) := by
  rw [← img_map_conj, torus_conj_weyl]

theorem mem_normalizer_pull (h : PSL(2, GaloisField s.p s.f)) {V : Subgroup G} (hV : V ≤ s.K)
    {y : PSL(2, GaloisField s.p s.f)}
    (hy : psl2Emb s.iso y ∈ Subgroup.normalizer (V : Set G)) :
    h⁻¹ * y * h ∈ Subgroup.normalizer (pull s h V : Set PSL(2, GaloisField s.p s.f)) := by
  have hι := PSL2Sub.emb_injective s.iso
  have h1 : y ∈ Subgroup.normalizer ((V.comap (psl2Emb s.iso)) : Set PSL(2, _)) := by
    have hN : psl2Emb s.iso y ∈ (psl2Emb s.iso).range ⊓
        Subgroup.normalizer (((V.comap (psl2Emb s.iso)).map (psl2Emb s.iso) : Subgroup G) :
          Set G) := by
      rw [PSL2Sub.map_comap_emb s.iso hV]
      exact ⟨⟨y, rfl⟩, hy⟩
    rw [← JT.map_normalizer_of_injective _ hι] at hN
    exact (Subgroup.mem_map_iff_mem hι).mp hN
  have h2 := Subgroup.mem_map_of_mem (MulAut.conj h⁻¹).toMonoidHom h1
  rw [Subgroup.map_equiv_normalizer_eq] at h2
  have e : (MulAut.conj h⁻¹).toMonoidHom y = h⁻¹ * y * h := by simp
  rw [e] at h2
  exact h2

theorem le_of_odd (hp : s.p = 3) {g : PSL(2, GaloisField s.p s.f)}
    (hB : f5.B = img s g (torus _)) {M : Subgroup G} (hMK : M ≤ s.K) (hBM : f5.B ≤ M)
    (hodd : Odd (Nat.card M)) :
    M ≤ img s g (unip _ ⊔ torus _) ∨ M ≤ img s (g * weyl _) (unip _ ⊔ torus _) := by
  have hFcard : Nat.card (GaloisField s.p s.f) = s.p ^ s.f := GaloisField.card s.p s.f s.f_pos.ne'
  have h5 : 5 ≤ Nat.card (GaloisField s.p s.f) := by
    rw [hFcard]
    have := s.three_lt_q
    rw [Hyp.q] at this
    have h4 := s.q_mod_four hp
    rw [Hyp.q] at h4
    omega
  have hT : torus _ ≤ pull s g M := (le_pull_iff g hMK _).mpr (hB ▸ hBM)
  have hodd' : Odd (Nat.card (pull s g M)) := by rw [card_pull g hMK]; exact hodd
  rcases le_borel_of_odd hFcard s.odd_p h5 hT hodd' with h1 | h1
  · left
    exact (pull_le_iff g hMK _).mp h1
  · right
    rw [← img_map_conj, Subgroup.map_sup, torus_conj_weyl]
    exact (pull_le_iff g hMK _).mp h1

theorem normalizer_le (hp : s.p = 3) {g : PSL(2, GaloisField s.p s.f)}
    (hB : f5.B = img s g (torus _)) {P : Subgroup G} (hPK : P ≤ s.K)
    (hP3 : IsPGroup 3 P) (hP1 : P ≠ ⊥) (hBP : f5.B ≤ Subgroup.normalizer (P : Set G)) :
    Subgroup.normalizer (P : Set G) ⊓ s.K ≤ img s g (unip _ ⊔ torus _) ∨
      Subgroup.normalizer (P : Set G) ⊓ s.K ≤ img s (g * weyl _) (unip _ ⊔ torus _) := by
  have : Fact s.p.Prime := inferInstance
  have hFcard : Nat.card (GaloisField s.p s.f) = s.p ^ s.f := GaloisField.card s.p s.f s.f_pos.ne'
  set P' := pull s g P
  have hP'3 : IsPGroup s.p P' := by
    obtain ⟨n, hn⟩ := IsPGroup.iff_card.mp hP3
    apply IsPGroup.of_card (n := n)
    rw [card_pull g hPK, hn, hp]
  have hP'1 : P' ≠ ⊥ := by
    intro h0
    apply hP1
    have := card_pull g hPK (V := P)
    change Nat.card P' = _ at this
    rw [h0, Subgroup.card_bot] at this
    exact Subgroup.eq_bot_of_card_eq P this.symm
  have hTN : ∀ a : (GaloisField s.p s.f)ˣ,
      torusHom _ a ∈ Subgroup.normalizer (P' : Set PSL(2, GaloisField s.p s.f)) := by
    intro a
    have hb : psl2Emb s.iso (g * torusHom _ a * g⁻¹) ∈ f5.B := by
      rw [hB]
      exact mem_img.mpr ⟨_, ⟨a, rfl⟩, rfl⟩
    have := mem_normalizer_pull g hPK (hBP hb)
    simpa [mul_assoc] using this
  obtain ⟨x, hx⟩ := exists_fixed_of_isPGroup hFcard hP'3 hP'1
  have hF2 : ringChar (GaloisField s.p s.f) ≠ 2 := by
    rw [ringChar.eq (GaloisField s.p s.f) s.p]
    exact s.p_ne_two
  have hTc := card_torus hF2 (F := GaloisField s.p s.f)
  have hq := s.three_lt_q
  rw [Hyp.q] at hq
  have h4 := s.q_mod_four hp
  rw [Hyp.q] at h4
  obtain ⟨t, ht, ht1⟩ := (Subgroup.bot_or_exists_ne_one (torus (GaloisField s.p s.f))).resolve_left
    (by
      intro h0
      rw [h0, Subgroup.card_bot, hFcard] at hTc
      omega)
  obtain ⟨a, rfl⟩ := ht
  have ha : ((a : GaloisField s.p s.f)) ^ 2 ≠ 1 := fun h => ht1 ((torusHom_eq_one_iff a).mpr h)
  have hmem : ∀ z ∈ Subgroup.normalizer (P : Set G) ⊓ s.K,
      ∃ y, z = psl2Emb s.iso (g * y * g⁻¹) ∧
        y ∈ Subgroup.normalizer (P' : Set PSL(2, GaloisField s.p s.f)) := by
    intro z hz
    obtain ⟨hzN, hzK⟩ := Subgroup.mem_inf.mp hz
    obtain ⟨y, rfl⟩ := PSL2Sub.exists_emb_eq s.iso hzK
    refine ⟨g⁻¹ * y * g, by simp [mul_assoc], mem_normalizer_pull g hPK hzN⟩
  rcases eq_of_torus_fixed ha (hx _ (hTN a)) with rfl | rfl
  · left
    intro z hz
    obtain ⟨y, rfl, hy⟩ := hmem z hz
    refine mem_img.mpr ⟨y, ?_, rfl⟩
    rw [← stab_infinity]
    exact hx y hy
  · right
    rw [← img_map_conj, Subgroup.map_sup, torus_conj_weyl]
    intro z hz
    obtain ⟨y, rfl, hy⟩ := hmem z hz
    refine mem_img.mpr ⟨y, ?_, rfl⟩
    change y ∈ unipOpp _ ⊔ torus _
    rw [← stab_zero]
    exact hx y hy

theorem odd_card_img_borel (hp : s.p = 3) (h : PSL(2, GaloisField s.p s.f)) :
    Odd (Nat.card (img s h (unip _ ⊔ torus _))) := by
  rw [card_img]
  have hF2 : ringChar (GaloisField s.p s.f) ≠ 2 := by
    rw [ringChar.eq (GaloisField s.p s.f) s.p]
    exact s.p_ne_two
  apply odd_card_borel hF2
  rw [GaloisField.card s.p s.f s.f_pos.ne']
  exact s.q_mod_four hp

theorem le_img_unip_of_isPGroup (hp : s.p = 3) (h : PSL(2, GaloisField s.p s.f))
    {X : Subgroup G} (hX : IsPGroup 3 X) (hXB : X ≤ img s h (unip _ ⊔ torus _)) :
    X ≤ img s h (unip _) := by
  have hXK : X ≤ s.K := hXB.trans (img_le_K h _)
  have hF2 : ringChar (GaloisField s.p s.f) ≠ 2 := by
    rw [ringChar.eq (GaloisField s.p s.f) s.p]
    exact s.p_ne_two
  have : Fact s.p.Prime := inferInstance
  have hX' : IsPGroup s.p (pull s h X) := by
    obtain ⟨n, hn⟩ := IsPGroup.iff_card.mp hX
    apply IsPGroup.of_card (n := n)
    rw [card_pull h hXK, hn, hp]
  have h1 := le_unip_of_isPGroup (GaloisField.card s.p s.f s.f_pos.ne') hF2 hX'
    ((pull_le_iff h hXK _).mpr hXB)
  exact (pull_le_iff h hXK _).mp h1

end Frame5

end CFSG.Walter.W67
