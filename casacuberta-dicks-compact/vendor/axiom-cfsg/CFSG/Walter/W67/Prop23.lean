/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Prop23.lean`.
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
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.Mathlib.GroupTheory.Basic
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourMapInjective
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
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.Cited.OddQuotient
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.JRFacts
public import CFSG.Walter.PSL2Facts.FieldAut
public import CFSG.Walter.PSL2Facts.Odd
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4E
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IE
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section7H
public import CFSG.Walter.ReeOrder.JT.Section7J
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.PSL2Aux
public import CFSG.Walter.W67.Statements
public import CFSG.Walter.W67.Transport
public import CFSG.Walter.W67.W1Basic
public import CFSG.Walter.W67.W1GW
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

theorem le_pPrimeCore_of_map_normal {W : Subgroup G} (hW : Odd (Nat.card W))
    (hn : (W.map (QuotientGroup.mk' (CFSG.pPrimeCore 2 G))).Normal) : W ≤ CFSG.pPrimeCore 2 G := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set O := CFSG.pPrimeCore 2 G
  set π := QuotientGroup.mk' O
  have hO : Odd (Nat.card O) := by
    have := CFSG.pPrimeCore_coprime_card (p := 2) (G := G)
    rwa [Nat.coprime_two_left] at this
  set V := (W.map π).comap π
  have hWV : W ≤ V := Subgroup.le_comap_map π W
  have hVn : V.Normal := hn.comap π
  have hVcard : Nat.card V = Nat.card (W.map π) * Nat.card O := by
    have h1 := card_eq_card_map_mul_card_inf_ker π V
    rw [Subgroup.map_comap_eq_self_of_surjective (QuotientGroup.mk'_surjective O),
      QuotientGroup.ker_mk', inf_eq_right.mpr] at h1
    · exact h1
    · intro x hx
      change π x ∈ W.map π
      have : π x = 1 := (QuotientGroup.eq_one_iff x).mpr hx
      rw [this]
      exact Subgroup.one_mem _
  have hVodd : Odd (Nat.card V) := by
    rw [hVcard]
    exact Odd.mul (Odd.of_dvd_nat hW (Subgroup.card_map_dvd W π)) hO
  have hVO : V ≤ O := le_sSup ⟨hVn, Nat.coprime_two_left.mpr hVodd⟩
  exact hWV.trans hVO

namespace Frame

variable {h : Hyp G} (fr : Frame h)

theorem conj_mem_KE
    {x y : G} (hx : x ∈ h.H) (hy : y ∈ h.K ⊔ fr.E) : x * y * x⁻¹ ∈ h.K ⊔ fr.E := by
  rw [← fr.isInternalDirectProduct_H.1] at hx
  have hKEN : h.K ⊔ fr.E ≤ Subgroup.normalizer
      ((Subgroup.zpowers h.J : Subgroup G) : Set G) := by
    intro z hz
    rw [JT.normalizer_zpowers_of_orderOf_eq_two h.orderOf_J]
    exact sup_le h.K_le_H fr.E_le_H hz
  obtain ⟨j, hj, z, hz, rfl⟩ := (mem_sup_iff_of_le_normalizer hKEN).mp hx
  have hjz : j * (z * y * z⁻¹) * j⁻¹ = z * y * z⁻¹ := by
    rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hj with rfl | rfl
    · group
    · have := h.commute_J (sup_le h.K_le_H fr.E_le_H
        ((h.K ⊔ fr.E).mul_mem ((h.K ⊔ fr.E).mul_mem hz hy) ((h.K ⊔ fr.E).inv_mem hz)))
      rw [← this, mul_inv_cancel_right]
  rw [show j * z * y * (j * z)⁻¹ = j * (z * y * z⁻¹) * j⁻¹ by group, hjz]
  exact (h.K ⊔ fr.E).mul_mem ((h.K ⊔ fr.E).mul_mem hz hy) ((h.K ⊔ fr.E).inv_mem hz)

end Frame

theorem case1_of_sup : ∀ (G : Type) [Group G] [Finite G] (h : Hyp G), h.H ⊔ CFSG.pPrimeCore 2 G = ⊤ → Case1 h := by
  intro G _ _ h hHO
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨fr⟩ := Frame.nonempty G h
  set O := CFSG.pPrimeCore 2 G
  set π := QuotientGroup.mk' O
  have hO : Odd (Nat.card O) := by
    have := CFSG.pPrimeCore_coprime_card (p := 2) (G := G)
    rwa [Nat.coprime_two_left] at this
  have hHtop : h.H.map π = ⊤ := by
    have := congrArg (Subgroup.map π) hHO
    rwa [Subgroup.map_sup, Subgroup.map_top_of_surjective π (QuotientGroup.mk'_surjective O),
      show O.map π = ⊥ by rw [Subgroup.map_eq_bot_iff, QuotientGroup.ker_mk'], sup_bot_eq]
      at this
  have hsurj : ∀ y : G ⧸ O, ∃ x ∈ h.H, π x = y := fun y => by
    have : y ∈ h.H.map π := hHtop ▸ Subgroup.mem_top y
    obtain ⟨x, hx, rfl⟩ := this
    exact ⟨x, hx, rfl⟩
  have hKO : h.K ⊓ O = ⊥ := h.K_inf_eq_bot_of_odd O hO
  have hHO_F : h.H ⊓ O ≤ h.F := by
    rintro x ⟨hxH, hxO⟩
    refine fr.mem_F_of_odd ⟨hxH, Subgroup.mem_centralizer_iff.mpr fun k hk => ?_⟩
      (Odd.of_dvd_nat hO (Subgroup.orderOf_dvd_natCard _ hxO))
    have h1 : k * x * k⁻¹ * x⁻¹ ∈ h.K ⊓ O := by
      refine ⟨?_, ?_⟩
      · have : k * x * k⁻¹ * x⁻¹ = k * (x * k⁻¹ * x⁻¹) := by group
        rw [this]
        exact h.K.mul_mem hk (h.conj_mem_K hxH (h.K.inv_mem hk))
      · exact O.mul_mem (CFSG.pPrimeCore_normal.conj_mem x hxO k) (O.inv_mem hxO)
    rw [hKO, Subgroup.mem_bot] at h1
    calc k * x = (k * x * k⁻¹ * x⁻¹) * x * k := by group
      _ = x * k := by rw [h1, one_mul]
  have hFO : h.F ≤ O := by
    refine le_pPrimeCore_of_map_normal h.odd_card_F ⟨fun y hy z => ?_⟩
    obtain ⟨x, hx, rfl⟩ := hsurj z
    obtain ⟨w, hw, rfl⟩ := hy
    exact ⟨x * w * x⁻¹, fr.conj_mem_F hx hw, by rw [map_mul, map_mul, map_inv]⟩
  set M := (h.K ⊔ fr.E).map π
  have hJKE : h.J ∉ h.K ⊔ fr.E := fun hJ =>
    h.J_ne_one (Subgroup.disjoint_def.mp fr.isInternalDirectProduct_H.2.1
      (Subgroup.mem_zpowers h.J) hJ)
  have hJM : (π h.J) ∉ M := by
    rintro ⟨y, hy, hyJ⟩
    have hyJ' : y⁻¹ * h.J ∈ O := by
      rw [← QuotientGroup.eq_one_iff, QuotientGroup.mk_mul, QuotientGroup.mk_inv]
      change (π y)⁻¹ * π h.J = 1
      rw [hyJ, inv_mul_cancel]
    have hyH : y ∈ h.H := sup_le h.K_le_H fr.E_le_H hy
    have hF : y⁻¹ * h.J ∈ h.F :=
      hHO_F ⟨h.H.mul_mem (h.H.inv_mem hyH) h.J_mem_H, hyJ'⟩
    apply hJKE
    have : h.J = y * (y⁻¹ * h.J) := by group
    rw [this]
    exact (h.K ⊔ fr.E).mul_mem hy (Subgroup.mem_sup_right (fr.F_le_E hF))
  have hMC : M ≤ Subgroup.centralizer ({π h.J} : Set (G ⧸ O)) := by
    rintro _ ⟨y, hy, rfl⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← map_mul, ← map_mul,
      h.commute_J (sup_le h.K_le_H fr.E_le_H hy)]
  have hsup : Subgroup.zpowers (π h.J) ⊔ M = ⊤ := by
    rw [← MonoidHom.map_zpowers, ← Subgroup.map_sup, fr.isInternalDirectProduct_H.1, hHtop]
  have hMn : M.Normal := by
    refine ⟨fun y hy z => ?_⟩
    obtain ⟨x, hx, rfl⟩ := hsurj z
    obtain ⟨w, hw, rfl⟩ := hy
    exact ⟨x * w * x⁻¹, fr.conj_mem_KE hx hw, by rw [map_mul, map_mul, map_inv]⟩
  refine ⟨hHO, ⟨M, hMn, hJM, hMC, hsup, ?_⟩, h.mod_eight⟩
  set K₀ := h.K.map π
  have hK₀M : K₀ ≤ M := Subgroup.map_mono le_sup_left
  refine ⟨K₀, hK₀M, ?_, ?_, ⟨(mapQuotientEquiv O hKO).symm.trans h.iso⟩⟩
  · rw [Subgroup.normal_subgroupOf_iff hK₀M]
    rintro _ _ ⟨k, hk, rfl⟩ ⟨y, hy, rfl⟩
    exact ⟨y * k * y⁻¹, h.conj_mem_K (sup_le h.K_le_H fr.E_le_H hy) hk,
      by rw [map_mul, map_mul, map_inv]⟩
  · rw [eq_bot_iff]
    rintro _ ⟨⟨y, hy, rfl⟩, hyC⟩
    have hyH : y ∈ h.H := sup_le h.K_le_H fr.E_le_H hy
    have hyCK : y ∈ h.CK := by
      refine ⟨hyH, Subgroup.mem_centralizer_iff.mpr fun k hk => ?_⟩
      have hc := Subgroup.mem_centralizer_iff.mp hyC (π k) ⟨k, hk, rfl⟩
      have h1 : k * y * k⁻¹ * y⁻¹ ∈ h.K ⊓ O := by
        refine ⟨?_, ?_⟩
        · have : k * y * k⁻¹ * y⁻¹ = k * (y * k⁻¹ * y⁻¹) := by group
          rw [this]
          exact h.K.mul_mem hk (h.conj_mem_K hyH (h.K.inv_mem hk))
        · show k * y * k⁻¹ * y⁻¹ ∈ O
          rw [← QuotientGroup.eq_one_iff]
          change π k * π y * (π k)⁻¹ * (π y)⁻¹ = 1
          rw [hc]
          group
      rw [hKO, Subgroup.mem_bot] at h1
      calc k * y = (k * y * k⁻¹ * y⁻¹) * y * k := by group
        _ = y * k := by rw [h1, one_mul]
    have hyF : y ∈ h.F := by
      rw [← fr.isInternalDirectProduct_CK.1.1] at hyCK
      have hFN : h.F ≤ Subgroup.normalizer ((Subgroup.zpowers h.J : Subgroup G) : Set G) := by
        intro z hz
        rw [JT.normalizer_zpowers_of_orderOf_eq_two h.orderOf_J]
        exact h.F_le_H hz
      obtain ⟨j, hj, f, hf, rfl⟩ := (mem_sup_iff_of_le_normalizer hFN).mp hyCK
      rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hj with rfl | rfl
      · rwa [one_mul]
      · exfalso
        apply hJKE
        have : h.J = (h.J * f) * f⁻¹ := by group
        rw [this]
        exact (h.K ⊔ fr.E).mul_mem hy (Subgroup.mem_sup_right (fr.F_le_E (h.F.inv_mem hf)))
    exact (QuotientGroup.eq_one_iff y).mpr (hFO hyF)

theorem mem_of_odd_index {Y : Type*} [Group Y] [Finite Y] {N : Subgroup Y} [N.Normal]
    (hN : Odd N.index) {y : Y} {k : ℕ} (hy : orderOf y = 2 ^ k) : y ∈ N := by
  have h1 : orderOf (QuotientGroup.mk y : Y ⧸ N) ∣ 2 ^ k :=
    hy ▸ orderOf_map_dvd (QuotientGroup.mk' N) y
  have h2 : orderOf (QuotientGroup.mk y : Y ⧸ N) ∣ N.index := orderOf_dvd_natCard _
  have hcop : Nat.Coprime (2 ^ k) N.index := Nat.Coprime.pow_left k (Nat.coprime_two_left.mpr hN)
  have := Nat.eq_one_of_dvd_coprimes hcop h1 h2
  rwa [orderOf_eq_one_iff, QuotientGroup.eq_one_iff] at this

theorem le_of_odd_index {Y : Type*} [Group Y] [Finite Y] {N : Subgroup Y} [N.Normal]
    (hN : Odd N.index) {W : Subgroup Y} (hW : IsPGroup 2 W) : W ≤ N := by
  intro y hy
  obtain ⟨k, hk⟩ := IsPGroup.iff_orderOf.mp hW ⟨y, hy⟩
  rw [Subgroup.orderOf_mk] at hk
  exact mem_of_odd_index hN hk

theorem Hyp.H_eq_top_of_index_two
    {X : Type} [Group X] [Finite X] (h : Hyp X)
    (hO : CFSG.pPrimeCore 2 X = ⊥) {X₀ : Subgroup X} [hX₀n : X₀.Normal] (hX₀ : X₀.index = 2) :
    h.H = ⊤ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨fr⟩ := Frame.nonempty X h
  have hKX₀ : h.K ≤ X₀ := PSL2Sub.le_of_normal_index_two h.iso h.odd_p h.f_pos h.mod_eight hX₀
  have hTX₀ : fr.T ≤ X₀ := fr.T_le_K.trans hKX₀
  have hJX₀ : h.J ∉ X₀ := by
    intro hJ
    have hSX₀ : (fr.S : Subgroup X) ≤ X₀ := by
      rw [← fr.zpowers_J_sup_T]
      exact sup_le ((Subgroup.zpowers_le).mpr hJ) hTX₀
    have := Subgroup.index_dvd_of_le hSX₀
    rw [hX₀] at this
    exact fr.S.not_dvd_index this
  have hcases : ∀ x : X, x ∈ X₀ ∨ x * h.J ∈ X₀ := by
    intro x
    by_cases hx : x ∈ X₀
    · exact Or.inl hx
    · right
      rw [Subgroup.mul_mem_iff_of_index_two hX₀]
      exact iff_of_false hx hJX₀
  have hcardX : Nat.card X = 2 * Nat.card X₀ := by
    have := X₀.card_mul_index
    rw [hX₀] at this
    rw [← this, mul_comm]
  have h2X₀ : ∀ W : Subgroup X, W ≤ X₀ → IsPGroup 2 W → Nat.card W ∣ 4 := by
    intro W hWX₀ hW
    obtain ⟨S', hS'⟩ := hW.exists_le_sylow
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hW
    have h8 : Nat.card (S' : Subgroup X) = 8 := h.card_sylow S'
    have hk3 : k ≤ 3 := by
      have := Subgroup.card_le_of_le hS'
      rw [hk, h8] at this
      by_contra hk3
      push Not at hk3
      have : 2 ^ 4 ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk3
      omega
    have hdvd : 2 ^ k ∣ Nat.card X₀ := by
      rw [← hk, ← Nat.card_congr (Subgroup.subgroupOfEquivOfLe hWX₀).toEquiv]
      exact Subgroup.card_subgroup_dvd_card _
    have hX₀2 : ¬ 8 ∣ Nat.card X₀ := by
      intro h8'
      have : 16 ∣ Nat.card X := by
        rw [hcardX]
        exact Nat.mul_dvd_mul_left 2 h8'
      obtain ⟨Q, hQ⟩ := Sylow.exists_subgroup_card_pow_prime (G := X) 2 (n := 4)
        (by norm_num; exact this)
      have := h.card_le_eight (IsPGroup.of_card hQ)
      rw [hQ] at this
      norm_num at this
    rw [hk]
    interval_cases k
    · norm_num
    · norm_num
    · norm_num
    · exact absurd hdvd hX₀2
  have hO₀ : CFSG.pPrimeCore 2 X₀ = ⊥ := by
    have hodd : Nat.Coprime 2 (Nat.card ((CFSG.pPrimeCore 2 X₀).map X₀.subtype)) := by
      rw [Subgroup.card_map_of_injective X₀.subtype_injective]
      exact CFSG.pPrimeCore_coprime_card
    have hle : (CFSG.pPrimeCore 2 X₀).map X₀.subtype ≤ CFSG.pPrimeCore 2 X :=
      le_sSup ⟨inferInstance, hodd⟩
    rw [hO, le_bot_iff, Subgroup.map_eq_bot_iff_of_injective _ X₀.subtype_injective] at hle
    exact hle
  set T₀ := fr.T.subgroupOf X₀ with hT₀def
  have eT₀ : T₀ ≃* fr.T := Subgroup.subgroupOfEquivOfLe hTX₀
  have hT₀2 : IsPGroup 2 T₀ := fr.isPGroup_T.of_equiv eT₀.symm
  have hT₀idx : ¬ 2 ∣ T₀.index := by
    rintro ⟨k, hk⟩
    have hc := T₀.card_mul_index
    rw [Nat.card_congr eT₀.toEquiv, fr.card_T, hk] at hc
    obtain ⟨Q, hQ⟩ := Sylow.exists_subgroup_card_pow_prime (G := X₀) 2 (n := 3)
      (by rw [← hc]; exact ⟨k, by ring⟩)
    have := h2X₀ (Q.map X₀.subtype) (Subgroup.map_subtype_le Q) ((IsPGroup.of_card hQ).map _)
    rw [Subgroup.card_map_of_injective X₀.subtype_injective, hQ] at this
    norm_num at this
  set PT : Sylow 2 X₀ := hT₀2.toSylow hT₀idx
  have hPT : (PT : Subgroup X₀) = T₀ := hT₀2.toSylow_coe hT₀idx
  have hT₀V : IsKleinFour T₀ :=
    ⟨by rw [Nat.card_congr eT₀.toEquiv, fr.card_T],
      by rw [Monoid.exponent_eq_of_mulEquiv eT₀, fr.isKleinFour_T.exponent_two]⟩
  have hKlein : ∀ P : Sylow 2 X₀, IsKleinFour (P : Subgroup X₀) := by
    intro P
    have eP := (Sylow.equiv P PT).trans (MulEquiv.subgroupCongr hPT)
    exact ⟨by rw [Nat.card_congr eP.toEquiv, hT₀V.card_four],
      by rw [Monoid.exponent_eq_of_mulEquiv eP, hT₀V.exponent_two]⟩
  have hKcard := PSL2Sub.card_eq h.iso h.odd_p h.f_pos
  have hq3 : 3 ≤ h.p ^ h.f := by
    have hp3 : 3 ≤ h.p := by
      have := (Fact.out : h.p.Prime).two_le
      rcases h.odd_p with ⟨k, hk⟩
      omega
    exact hp3.trans (Nat.le_self_pow h.f_pos.ne' h.p)
  have hK12 : 12 ≤ Nat.card h.K := by
    rw [hKcard]
    have : 3 * (3 ^ 2 - 1) ≤ h.p ^ h.f * ((h.p ^ h.f) ^ 2 - 1) :=
      Nat.mul_le_mul hq3 (Nat.sub_le_sub_right (Nat.pow_le_pow_left hq3 2) 1)
    omega
  by_cases hTn : T₀.Normal
  ·
    have hPTn : (PT : Subgroup X₀).Normal := hPT ▸ hTn
    have : (PT : Subgroup X₀).Characteristic := Sylow.characteristic_of_normal PT hPTn
    have hTnX : fr.T.Normal := by
      have hmap : (PT : Subgroup X₀).map X₀.subtype = fr.T := by
        rw [hPT, Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr hTX₀]
      rw [← hmap]
      infer_instance
    set Y := X₀ ⊓ Subgroup.centralizer (fr.T : Set X) with hYdef
    have hTY : fr.T ≤ Y := le_inf hTX₀ (fun t ht => Subgroup.mem_centralizer_iff.mpr fun s hs =>
      fr.comm_of_mem_S (fr.T_le_S hs) (fr.T_le_S ht))
    have hTYidx : ¬ 2 ∣ (fr.T.subgroupOf Y).index := by
      rintro ⟨k, hk⟩
      have hc := (fr.T.subgroupOf Y).card_mul_index
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hTY).toEquiv, fr.card_T, hk] at hc
      obtain ⟨Q, hQ⟩ := Sylow.exists_subgroup_card_pow_prime (G := Y) 2 (n := 3)
        (by rw [← hc]; exact ⟨k, by ring⟩)
      have := h2X₀ (Q.map Y.subtype) ((Subgroup.map_subtype_le Q).trans inf_le_left)
        ((IsPGroup.of_card hQ).map _)
      rw [Subgroup.card_map_of_injective Y.subtype_injective, hQ] at this
      norm_num at this
    have hTc : fr.T ≤ Subgroup.centralizer (Y : Set X) := fun t ht =>
      Subgroup.mem_centralizer_iff.mpr fun y hy =>
        (Subgroup.mem_centralizer_iff.mp hy.2 t ht).symm
    obtain ⟨⟨hsup, -, -⟩, hoddY⟩ := isInternalDirectProduct_oddPart hTY fr.isPGroup_T hTYidx hTc
    have hOY : oddPart Y = ⊥ := by
      have hn : (oddPart Y).Normal := by
        refine ⟨fun y hy g => hoddY _ ⟨hX₀n.conj_mem y (oddPart_le Y hy).1 g,
          Subgroup.mem_centralizer_iff.mpr fun t ht => ?_⟩ (by
            rw [orderOf_conj_mul]
            exact odd_orderOf_of_mem_oddPart hy)⟩
        have ht' : g⁻¹ * t * g⁻¹⁻¹ ∈ fr.T := hTnX.conj_mem t ht g⁻¹
        have hc := Subgroup.mem_centralizer_iff.mp (oddPart_le Y hy).2 _ ht'
        calc t * (g * y * g⁻¹) = g * ((g⁻¹ * t * g⁻¹⁻¹) * y) * g⁻¹ := by group
          _ = g * (y * (g⁻¹ * t * g⁻¹⁻¹)) * g⁻¹ := by rw [hc]
          _ = g * y * g⁻¹ * t := by group
      have : oddPart Y ≤ CFSG.pPrimeCore 2 X := le_sSup ⟨hn, coprime_card_oddPart Y⟩
      rw [hO] at this
      exact le_bot_iff.mp this
    have hYT : Y = fr.T := by rw [← hsup, hOY, sup_bot_eq]
    have hX₀N : X₀ ≤ Subgroup.normalizer (fr.T : Set X) := fun x _ =>
      JT.mem_normalizer_of_conj_mem fun t ht => hTnX.conj_mem t ht x
    let := JT.conjAct X₀ fr.T hX₀N
    let φ : X₀ →* MulAut fr.T := MulDistribMulAction.toMulAut X₀ fr.T
    have hker : φ.ker = fr.T.subgroupOf X₀ := by
      ext n
      rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf]
      have hmem : (n : X) ∈ fr.T ↔ (n : X) ∈ Y := by rw [hYT]
      rw [hmem]
      constructor
      · intro hn
        refine ⟨n.2, Subgroup.mem_centralizer_iff.mpr fun t ht => ?_⟩
        have := congrArg Subtype.val (DFunLike.congr_fun hn ⟨t, ht⟩)
        change (n : X) * t * (n : X)⁻¹ = t at this
        calc t * n = ((n : X) * t * (n : X)⁻¹) * n := by rw [this]
          _ = n * t := by group
      · rintro ⟨-, hnC⟩
        ext t
        change (n : X) * t * (n : X)⁻¹ = t
        rw [← Subgroup.mem_centralizer_iff.mp hnC t t.2, mul_inv_cancel_right]
    have hcard : Nat.card X₀ = 4 * Nat.card φ.range := by
      have h1 := φ.ker.card_mul_index
      rw [Subgroup.index_ker, hker, Nat.card_congr eT₀.toEquiv, fr.card_T] at h1
      exact h1.symm
    have hdvd6 : Nat.card φ.range ∣ 6 := by
      have := fr.isKleinFour_T
      rw [← JT.PSL2Facts.card_mulAut_of_isKleinFour fr.T]
      exact Subgroup.card_subgroup_dvd_card _
    have hodd : ¬ 2 ∣ Nat.card φ.range := by
      rintro ⟨k, hk⟩
      obtain ⟨Q, hQ⟩ := Sylow.exists_subgroup_card_pow_prime (G := X₀) 2 (n := 3)
        (by rw [hcard, hk]; exact ⟨k, by ring⟩)
      have := h2X₀ (Q.map X₀.subtype) (Subgroup.map_subtype_le Q) ((IsPGroup.of_card hQ).map _)
      rw [Subgroup.card_map_of_injective X₀.subtype_injective, hQ] at this
      norm_num at this
    have hKle : Nat.card h.K ≤ Nat.card X₀ := Subgroup.card_le_of_le hKX₀
    have h3 : Nat.card φ.range = 3 := by
      have hpos : 0 < Nat.card φ.range := Nat.card_pos
      have hle : Nat.card φ.range ≤ 6 := Nat.le_of_dvd (by norm_num) hdvd6
      interval_cases hc : Nat.card φ.range <;> omega
    have hKX₀eq : h.K = X₀ :=
      Subgroup.eq_of_le_of_card_ge hKX₀ (by rw [hcard, h3]; omega)
    rw [eq_top_iff]
    intro x _
    rcases hcases x with hx | hx
    · rw [← hKX₀eq] at hx
      exact h.K_le_H hx
    · rw [← hKX₀eq] at hx
      have : x = (x * h.J) * h.J⁻¹ := by group
      rw [this]
      exact h.H.mul_mem (h.K_le_H hx) (h.H.inv_mem h.J_mem_H)
  ·
    have hX₀not2 : ¬ IsPGroup 2 X₀ := by
      intro h2
      have h4 := h2X₀ X₀ le_rfl h2
      have hTX₀eq : fr.T = X₀ := Subgroup.eq_of_le_of_card_ge hTX₀ (by
        rw [fr.card_T]
        exact Nat.le_of_dvd (by norm_num) h4)
      apply hTn
      have : T₀ = ⊤ := by
        rw [hT₀def, hTX₀eq]
        exact Subgroup.subgroupOf_self X₀
      rw [this]
      exact Subgroup.normal_top
    obtain ⟨L, hLn, hLi, p', f', hfact, hp'odd, hf', ⟨eL⟩⟩ :=
      exists_psl2_of_kleinFour hO₀ hKlein hX₀not2
    set G₁ := L.map X₀.subtype with hG₁def
    let eG : G₁ ≃* PSL(2, GaloisField p' f') :=
      (L.equivMapOfInjective _ X₀.subtype_injective).symm.trans eL
    have hG₁X₀ : G₁ ≤ X₀ := Subgroup.map_subtype_le L
    have hG₁n : ∀ x ∈ X₀, ∀ y ∈ G₁, x * y * x⁻¹ ∈ G₁ := by
      rintro x hx _ ⟨y, hy, rfl⟩
      exact ⟨⟨x, hx⟩ * y * ⟨x, hx⟩⁻¹, hLn.conj_mem y hy _, rfl⟩
    have hTG₁ : fr.T ≤ G₁ := by
      intro t ht
      have : (⟨t, hTX₀ ht⟩ : X₀) ∈ L := le_of_odd_index hLi hT₀2 (by
        rw [hT₀def, Subgroup.mem_subgroupOf]
        exact ht)
      exact ⟨_, this, rfl⟩
    have h8' : p' ^ f' % 8 = 3 ∨ p' ^ f' % 8 = 5 :=
      PSL2Sub.mod_eight eG hp'odd hf' fun _ _ hP => h.isMulCommutative_of_isPGroup hP
    have hr3 : 3 < p' ^ f' := by
      by_contra hr3
      have hp'3 : 3 ≤ p' := by
        have := (Fact.out : p'.Prime).two_le
        rcases hp'odd with ⟨k, hk⟩
        omega
      have hr : p' ^ f' = 3 := by
        have : 3 ≤ p' ^ f' := hp'3.trans (Nat.le_self_pow hf'.ne' p')
        omega
      apply hTn
      have h12 : Nat.card G₁ = 12 := by
        rw [PSL2Sub.card_eq eG hp'odd hf', hr]
        norm_num
      have hN12 := PSL2Sub.card_inf_normalizer eG hp'odd hf' h8' hTG₁ fr.isKleinFour_T
      have hG₁N : G₁ ≤ Subgroup.normalizer (fr.T : Set X) := by
        have := Subgroup.eq_of_le_of_card_ge (inf_le_left : G₁ ⊓ Subgroup.normalizer
          (fr.T : Set X) ≤ G₁) (by rw [hN12, h12])
        rw [← this]
        exact inf_le_right
      refine ⟨fun t ht x => ?_⟩
      rw [hT₀def, Subgroup.mem_subgroupOf] at ht ⊢
      set T' := fr.T.map (MulAut.conj (x : X)).toMonoidHom
      have hT'G₁ : T' ≤ G₁ := by
        rintro _ ⟨s, hs, rfl⟩
        exact hG₁n x x.2 s (hTG₁ hs)
      have hT' : Nat.card T' = 4 := by
        rw [Subgroup.card_map_of_injective (MulAut.conj (x : X)).injective, fr.card_T]
      obtain ⟨g, hgG₁, hg⟩ := PSL2Sub.exists_conj_of_card_four eG hp'odd hf' h8' hTG₁ hT'G₁
        fr.card_T hT'
      have h1 := hg ((x : X) * t * (x : X)⁻¹) ⟨t, ht, rfl⟩
      have h2 := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ (hG₁N hgG₁)) _).mp h1
      simp only [Subgroup.coe_mul, Subgroup.coe_inv]
      rwa [show g⁻¹ * (g * ((x : X) * t * (x : X)⁻¹) * g⁻¹) * g⁻¹⁻¹ =
        (x : X) * t * (x : X)⁻¹ by group] at h2
    have hsimple : IsSimpleGroup G₁ := by
      have : IsSimpleGroup PSL(2, GaloisField p' f') :=
        Matrix.ProjectiveSpecialLinearGroup.rank_two_simple (by
          rw [GaloisField.card _ _ hf'.ne']
          omega)
      exact eG.isSimpleGroup
    have hJN : ∀ y ∈ G₁, h.J * y * h.J⁻¹ ∈ G₁ := by
      set G₁' := G₁.map (MulAut.conj h.J).toMonoidHom
      have hG₁'X₀ : G₁' ≤ X₀ := by
        rintro _ ⟨y, hy, rfl⟩
        exact hX₀n.conj_mem y (hG₁X₀ hy) h.J
      have hG₁'n : (G₁'.subgroupOf X₀).Normal := by
        rw [Subgroup.normal_subgroupOf_iff hG₁'X₀]
        rintro _ x ⟨y, hy, rfl⟩ hx
        have hx' : h.J⁻¹ * x * h.J⁻¹⁻¹ ∈ X₀ := hX₀n.conj_mem x hx h.J⁻¹
        refine ⟨(h.J⁻¹ * x * h.J⁻¹⁻¹) * y * (h.J⁻¹ * x * h.J⁻¹⁻¹)⁻¹, hG₁n _ hx' y hy, ?_⟩
        simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
        group
      have hcardG₁' : Nat.card G₁' = Nat.card G₁ :=
        Subgroup.card_map_of_injective (MulAut.conj h.J).injective
      have hG₁'i : Odd (G₁'.subgroupOf X₀).index := by
        have h1 := (G₁'.subgroupOf X₀).card_mul_index
        have h2 := L.card_mul_index
        rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hG₁'X₀).toEquiv, hcardG₁',
          hG₁def, Subgroup.card_map_of_injective X₀.subtype_injective] at h1
        rw [← h2] at h1
        rwa [Nat.eq_of_mul_eq_mul_left Nat.card_pos h1]
      have hTG₁' : fr.T ≤ G₁' := by
        intro t ht
        have : (⟨t, hTX₀ ht⟩ : X₀) ∈ G₁'.subgroupOf X₀ :=
          le_of_odd_index hG₁'i hT₀2 (by rw [hT₀def, Subgroup.mem_subgroupOf]; exact ht)
        exact this
      have hint : ((G₁ ⊓ G₁').subgroupOf G₁).Normal := by
        rw [Subgroup.normal_subgroupOf_iff inf_le_left]
        intro a b ha hb
        exact ⟨G₁.mul_mem (G₁.mul_mem hb ha.1) (G₁.inv_mem hb),
          hG₁'n.conj_mem ⟨a, hG₁'X₀ ha.2⟩ ha.2 ⟨b, hG₁X₀ hb⟩⟩
      rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal ((G₁ ⊓ G₁').subgroupOf G₁) with hb | ht
      · exfalso
        obtain ⟨t, htT, ht1⟩ : ∃ t ∈ fr.T, t ≠ 1 := by
          by_contra hcon
          push Not at hcon
          have : fr.T = ⊥ := eq_bot_iff.mpr fun x hx => hcon x hx
          have h4 : Nat.card fr.T = 4 := fr.card_T
          rw [this, Subgroup.card_bot] at h4
          omega
        have : (⟨t, hTG₁ htT⟩ : G₁) ∈ (G₁ ⊓ G₁').subgroupOf G₁ :=
          Subgroup.mem_subgroupOf.mpr ⟨hTG₁ htT, hTG₁' htT⟩
        rw [hb, Subgroup.mem_bot] at this
        exact ht1 (congrArg Subtype.val this)
      · have hle : G₁ ≤ G₁' := fun y hy => by
          have : (⟨y, hy⟩ : G₁) ∈ (G₁ ⊓ G₁').subgroupOf G₁ := ht ▸ Subgroup.mem_top _
          exact (Subgroup.mem_subgroupOf.mp this).2
        have heq : G₁ = G₁' := Subgroup.eq_of_le_of_card_ge hle hcardG₁'.le
        intro y hy
        rw [heq]
        exact ⟨y, hy, rfl⟩
    have hG₁nX : G₁.Normal := by
      refine ⟨fun y hy g => ?_⟩
      rcases hcases g with hg | hg
      · exact hG₁n g hg y hy
      · have h1 := hG₁n (g * h.J) hg (h.J⁻¹ * y * h.J⁻¹⁻¹) (by
          rw [h.J_inv]
          exact hJN y hy)
        rwa [show g * h.J * (h.J⁻¹ * y * h.J⁻¹⁻¹) * (g * h.J)⁻¹ = g * y * g⁻¹ by group] at h1
    set CG := Subgroup.centralizer (G₁ : Set X) with hCGdef
    have hCGn : CG.Normal := by
      refine ⟨fun c hc g => Subgroup.mem_centralizer_iff.mpr fun y hy => ?_⟩
      have hy' : g⁻¹ * y * g⁻¹⁻¹ ∈ G₁ := hG₁nX.conj_mem y hy g⁻¹
      have := Subgroup.mem_centralizer_iff.mp hc _ hy'
      calc y * (g * c * g⁻¹) = g * ((g⁻¹ * y * g⁻¹⁻¹) * c) * g⁻¹ := by group
        _ = g * (c * (g⁻¹ * y * g⁻¹⁻¹)) * g⁻¹ := by rw [this]
        _ = g * c * g⁻¹ * y := by group
    have hY₁ : X₀ ⊓ CG = ⊥ := by
      have hY₁n : (X₀ ⊓ CG).Normal := Subgroup.normal_inf_normal X₀ CG
      have hY₁G₁ : X₀ ⊓ CG ⊓ G₁ = ⊥ := by
        rw [eq_bot_iff]
        rintro x ⟨⟨-, hxC⟩, hxG⟩
        exact PSL2Sub.eq_one_of_commute eG hxG fun k hk =>
          (Subgroup.mem_centralizer_iff.mp hxC k hk).symm
      have hodd : Nat.Coprime 2 (Nat.card (X₀ ⊓ CG : Subgroup X)) := by
        rw [Nat.coprime_two_left, Nat.odd_iff]
        by_contra h2
        obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card' (G := (X₀ ⊓ CG : Subgroup X)) 2
          (Nat.dvd_of_mod_eq_zero (by omega))
        have hu2 : orderOf (u : X) = 2 := by rw [Subgroup.orderOf_coe, hu]
        set U := Subgroup.zpowers (u : X)
        have hU2 : IsPGroup 2 U := IsPGroup.of_card (n := 1) (by
          rw [Nat.card_zpowers, hu2, pow_one])
        have hc : ∀ x ∈ U, ∀ y ∈ fr.T, x * y = y * x := by
          intro x hx y hy
          obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
          have := (Subgroup.mem_centralizer_iff.mp u.2.2 y (hTG₁ hy)).symm
          exact (Commute.zpow_left this n).eq
        have hd : U ⊓ fr.T = ⊥ := by
          rw [eq_bot_iff]
          intro x hx
          obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx.1
          have hmem : (u : X) ^ n ∈ X₀ ⊓ CG ⊓ G₁ :=
            ⟨Subgroup.zpow_mem _ u.2 n, hTG₁ hx.2⟩
          rw [hY₁G₁] at hmem
          exact hmem
        have hUN : U ≤ Subgroup.normalizer (fr.T : Set X) := fun x hx =>
          JT.mem_normalizer_of_conj_mem fun t ht => by
            rw [hc x hx t ht, mul_inv_cancel_right]
            exact ht
        have h2' : IsPGroup 2 (fr.T ⊔ U : Subgroup X) :=
          IsPGroup.to_sup_of_normal_left' fr.isPGroup_T hU2 hUN
        obtain ⟨hcard, -⟩ := card_sup_mul_card_inf_of_commute U fr.T hc
        rw [hd, Subgroup.card_bot, mul_one, Nat.card_zpowers, hu2, fr.card_T] at hcard
        have hle : fr.T ⊔ U ≤ X₀ := sup_le hTX₀ ((Subgroup.zpowers_le).mpr u.2.1)
        have := h2X₀ _ hle h2'
        rw [sup_comm, hcard] at this
        norm_num at this
      have := le_sSup (s := {K : Subgroup X | K.Normal ∧ Nat.Coprime 2 (Nat.card K)})
        ⟨hY₁n, hodd⟩
      rw [← CFSG.pPrimeCore, hO] at this
      exact le_bot_iff.mp this
    have hCG2 : Nat.card CG ≤ 2 := by
      have h1 := card_eq_card_map_mul_card_inf_ker (QuotientGroup.mk' X₀) CG
      rw [QuotientGroup.ker_mk', inf_comm, hY₁, Subgroup.card_bot, mul_one] at h1
      rw [h1]
      calc Nat.card (CG.map (QuotientGroup.mk' X₀)) ≤ Nat.card (X ⧸ X₀) :=
            Subgroup.card_le_card_group _
        _ = 2 := hX₀
    by_cases hCGb : CG = ⊥
    ·
      exfalso
      have hJNG : h.J ∈ Subgroup.normalizer (G₁ : Set X) :=
        JT.mem_normalizer_of_conj_mem fun y hy => hJN y hy
      obtain ⟨e', P₀, hT'⟩ := PSL2Sub.exists_coords eG hp'odd hf' h8' hTG₁ fr.card_T
      set F := GaloisField p' f'
      set ι0 := psl2Map (algebraMap (ZMod p') F)
      set V₀ := (P₀ : Subgroup PSL(2, ZMod p')).map ι0
      have hp8 : p' ^ 1 % 8 = 3 ∨ p' ^ 1 % 8 = 5 := by
        rw [pow_one, ← pow_mod_eight_of_odd hp'odd (odd_of_pow_mod_eight hp'odd h8')]
        exact h8'
      have hZ : Nat.card (ZMod p') = p' ^ 1 := by rw [Nat.card_zmod, pow_one]
      have hV₀ : IsKleinFour V₀ := isKleinFour_map_of_injective _
        (psl2_sylow_two_isKleinFour (ZMod p') hZ hp'odd one_pos hp8 P₀) _ (psl2Map_injective _)
      have hV₀fix : ∀ τ : F ≃+* F, ∀ v ∈ V₀, psl2FieldAut _ τ v = v := by
        rintro τ _ ⟨x, -, rfl⟩
        exact psl2FieldAut_psl2Map_zmod τ x
      set α := PSL2Sub.conjHom e' ⟨h.J, hJNG⟩
      have hα2 : α ^ 2 = 1 := by
        rw [← map_pow]
        have : (⟨h.J, hJNG⟩ : Subgroup.normalizer (G₁ : Set X)) ^ 2 = 1 :=
          Subtype.ext (by rw [Subgroup.coe_pow, pow_two, h.J_mul_J]; rfl)
        rw [this, map_one]
      have hαV : ∀ v ∈ V₀, α v = v := by
        intro v hv
        apply PSL2Sub.emb_injective e'
        rw [PSL2Sub.emb_conjHom]
        have hvT : psl2Emb e' v ∈ fr.T := by
          rw [hT']
          exact ⟨v, hv, rfl⟩
        change h.J * psl2Emb e' v * h.J⁻¹ = psl2Emb e' v
        rw [fr.comm_of_mem_S fr.J_mem (fr.T_le_S hvT), mul_inv_cancel_right]
      obtain ⟨g0, hg0V, hg0⟩ := eq_conj_of_sq_eq_one hp'odd hf' h8' hr3 hV₀ hV₀fix α hα2 hαV
      set x₀ := psl2Emb e' g0
      have hx₀T : x₀ ∈ fr.T := by
        rw [hT']
        exact ⟨g0, hg0V, rfl⟩
      have hmem : x₀⁻¹ * h.J ∈ CG := by
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        obtain ⟨y', rfl⟩ := PSL2Sub.exists_emb_eq e' hy
        have h1 := (PSL2Sub.conjHom_eq_iff e' _ _).mp hg0 y'
        change h.J * psl2Emb e' y' * h.J⁻¹ = psl2Emb e' (MulAut.conj g0 y') at h1
        rw [MulAut.conj_apply, map_mul, map_mul, map_inv] at h1
        change h.J * psl2Emb e' y' * h.J⁻¹ = x₀ * psl2Emb e' y' * x₀⁻¹ at h1
        calc psl2Emb e' y' * (x₀⁻¹ * h.J) = x₀⁻¹ * (x₀ * psl2Emb e' y' * x₀⁻¹) * h.J := by group
          _ = x₀⁻¹ * (h.J * psl2Emb e' y' * h.J⁻¹) * h.J := by rw [h1]
          _ = x₀⁻¹ * h.J * psl2Emb e' y' := by group
      rw [hCGb, Subgroup.mem_bot] at hmem
      have hJx₀ : h.J = x₀ := by
        have := congrArg (x₀ * ·) hmem
        simpa using this
      exact h.J_not_mem_K (hJx₀ ▸ fr.T_le_K hx₀T)
    ·
      obtain ⟨⟨z, hzC⟩, hz1'⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hCGb
      have hz1 : z ≠ 1 := fun h1 => hz1' (Subtype.ext h1)
      have huniq : ∀ w ∈ CG, w ≠ 1 → w = z := by
        intro w hw hw1
        by_contra hwz
        have hsub : ({1, z, w} : Set X) ⊆ CG := by
          intro x hx
          rcases hx with rfl | rfl | rfl
          · exact CG.one_mem
          · exact hzC
          · exact hw
        have h3 := Set.ncard_le_ncard hsub (Set.toFinite _)
        rw [Set.ncard_insert_of_notMem (by
            simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or]
            exact ⟨fun h => hz1 h.symm, fun h => hw1 h.symm⟩),
          Set.ncard_pair (Ne.symm hwz)] at h3
        rw [← Nat.card_coe_set_eq, SetLike.coe_sort_coe] at h3
        omega
      have hzZ : ∀ g : X, g * z = z * g := by
        intro g
        have hgz : g * z * g⁻¹ ∈ CG := hCGn.conj_mem z hzC g
        have hgz1 : g * z * g⁻¹ ≠ 1 := by
          intro h1
          apply hz1
          have := congrArg (fun w => g⁻¹ * w * g) h1
          simpa [mul_assoc] using this
        have := huniq _ hgz hgz1
        calc g * z = (g * z * g⁻¹) * g := by group
          _ = z * g := by rw [this]
      have hzH : z ∈ h.H := h.mem_H_iff.mpr (hzZ h.J).symm
      have hzCK : z ∈ h.CK := ⟨hzH, Subgroup.mem_centralizer_iff.mpr fun k _ => hzZ k⟩
      have hz2 : z * z = 1 := by
        have hzz : z * z ∈ CG := CG.mul_mem hzC hzC
        by_contra hzz1
        have := huniq _ hzz hzz1
        have : z = 1 := by
          calc z = z * z * z⁻¹ := by group
            _ = z * z⁻¹ := by rw [this]
            _ = 1 := mul_inv_cancel z
        exact hz1 this
      have hzJ : z = h.J := by
        rw [← fr.isInternalDirectProduct_CK.1.1] at hzCK
        have hFN : h.F ≤ Subgroup.normalizer
            ((Subgroup.zpowers h.J : Subgroup X) : Set X) := by
          intro y hy
          rw [JT.normalizer_zpowers_of_orderOf_eq_two h.orderOf_J]
          exact h.F_le_H hy
        obtain ⟨j, hj, f₁, hf₁, hjf⟩ := (mem_sup_iff_of_le_normalizer hFN).mp hzCK
        have hf₁odd := odd_orderOf_of_mem_oddPart hf₁
        rcases eq_one_or_eq_of_mem_zpowers h.orderOf_J hj with rfl | rfl
        · exfalso
          rw [one_mul] at hjf
          rw [← hjf] at hz2
          have : orderOf f₁ ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact hz2)
          rcases (Nat.dvd_prime Nat.prime_two).mp this with h1 | h1
          · rw [orderOf_eq_one_iff] at h1
            exact hz1 (hjf.symm.trans h1)
          · rw [h1] at hf₁odd
            exact absurd hf₁odd (by decide)
        ·
          have hf₁ : f₁ = h.J⁻¹ * z := by rw [← hjf]; group
          have hJz : h.J⁻¹ * z = z * h.J⁻¹ := hzZ h.J⁻¹
          have h2 : f₁ * f₁ = 1 := by
            rw [hf₁]
            calc h.J⁻¹ * z * (h.J⁻¹ * z) = h.J⁻¹ * (z * h.J⁻¹) * z := by group
              _ = h.J⁻¹ * (h.J⁻¹ * z) * z := by rw [hJz]
              _ = (h.J⁻¹ * h.J⁻¹) * (z * z) := by group
              _ = 1 := by rw [hz2, h.J_inv, h.J_mul_J, one_mul]
          have : orderOf f₁ ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact h2)
          rcases (Nat.dvd_prime Nat.prime_two).mp this with h1 | h1
          · rw [orderOf_eq_one_iff] at h1
            rw [h1, mul_one] at hjf
            exact hjf.symm
          · rw [h1] at hf₁odd
            exact absurd hf₁odd (by decide)
      rw [eq_top_iff]
      intro g _
      rw [h.mem_H_iff, ← hzJ]
      exact hzZ g

theorem prop_2_3 :
    ∀ (G : Type) [Group G] [Finite G] (h : Hyp G), (∃ N : Subgroup G, N.Normal ∧ N.index = 2) →
      h.H ⊔ CFSG.pPrimeCore 2 G = ⊤ := by
  intro G _ _ h ⟨N, hNn, hN2⟩
  set O := CFSG.pPrimeCore 2 G
  set π := QuotientGroup.mk' O
  have hO : Odd (Nat.card O) := by
    have := CFSG.pPrimeCore_coprime_card (p := 2) (G := G)
    rwa [Nat.coprime_two_left] at this
  have hON : O ≤ N := fun x hx =>
    mem_of_index_two_of_odd hN2 (Odd.of_dvd_nat hO (Subgroup.orderOf_dvd_natCard _ hx))
  have hπ : Function.Surjective π := QuotientGroup.mk'_surjective O
  have : (N.map π).Normal := hNn.map π hπ
  have hN2' : (N.map π).index = 2 := by
    rw [Subgroup.index_map_eq _ hπ (by rw [QuotientGroup.ker_mk']; exact hON), hN2]
  have htop := (h.quotient O hO).H_eq_top_of_index_two pPrimeCore_quotient_eq_bot hN2'
  rw [eq_top_iff]
  intro g _
  have hg : π g ∈ (h.quotient O hO).H := htop ▸ Subgroup.mem_top _
  rw [Hyp.mem_H_iff, Hyp.quotient_J] at hg
  obtain ⟨c, hc, hcg⟩ := Suzuki.exists_commute_mk_eq O hO h.J_mul_J hg
  have hcO : c⁻¹ * g ∈ O := by
    rw [← QuotientGroup.eq_one_iff, QuotientGroup.mk_mul, QuotientGroup.mk_inv, hcg]
    exact inv_mul_cancel _
  have : g = c * (c⁻¹ * g) := by group
  rw [this]
  exact mul_mem (Subgroup.mem_sup_left (h.mem_H_iff.mpr hc)) (Subgroup.mem_sup_right hcO)

end CFSG.Walter.W67
