/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section6/R1512.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.Assembly.OrderReductions.InvolutionGraph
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
public import CFSG.LocalAnalysis.ComponentClassification.FixedCommutingProduct
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.CoprimeAxB
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.BrauerBlockLift
public import CFSG.LocalAnalysis.ZStar.BrauerCoefficientFormula
public import CFSG.LocalAnalysis.ZStar.BrauerPrincipal
public import CFSG.LocalAnalysis.ZStar.BrauerProjection
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.ClassProductValue
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.ComponentFourierSpectral
public import CFSG.LocalAnalysis.ZStar.ComponentIntegralLattice
public import CFSG.LocalAnalysis.ZStar.ComponentResidueFourier
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.ModularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.OddNormalBlock
public import CFSG.LocalAnalysis.ZStar.OddRootResidue
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockFourierStability
public import CFSG.LocalAnalysis.ZStar.PrincipalRegularPower
public import CFSG.LocalAnalysis.ZStar.RegularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.RegularIdempotent
public import CFSG.LocalAnalysis.ZStar.TwoAdicStepVII
public import CFSG.LocalAnalysis.ZStar.WedderburnCharacters
public import CFSG.Open.FusionDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.lemma_14_4_5
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84Residual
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Gorenstein.Chapter8_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonUnipotent
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma7_2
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
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4E
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.JR.Ree
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.Section5.Frame5
public import CFSG.Walter.W67.Section5.Prop52
public import CFSG.Walter.W67.Section5.Sylow52
public import CFSG.Walter.W67.Section6.JRSylow
public import CFSG.Walter.W67.Section6.Util
public import CFSG.Walter.W67.Statements
public import CFSG.Walter.W67.W1Basic
public import CFSG.Walter.W67.W1Prop24A
public import CFSG.Walter.W67.W1Prop24C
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
public import Mathlib.LinearAlgebra.TensorProduct.Tower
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
public import Mathlib.RingTheory.TensorProduct.Finite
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

namespace Sec6

open scoped MatrixGroups

variable {L : Type} [Group L] [Finite L]

theorem card_modEq_card_inf_centralizer {ℓ : ℕ} [Fact ℓ.Prime] {S : Subgroup L} {g : L}
    (hg : g ∈ Subgroup.normalizer (S : Set L)) {k : ℕ} (hgk : g ^ ℓ ^ k = 1) :
    Nat.card S ≡ Nat.card ↥(S ⊓ Subgroup.centralizer ({g} : Set L)) [MOD ℓ] := by
  have hmem : ∀ s ∈ S, g * s * g⁻¹ ∈ S := fun s hs => (Subgroup.mem_normalizer_iff.mp hg s).mp hs
  have hmem' : ∀ s ∈ S, g⁻¹ * s * g ∈ S := fun s hs => by
    have := (Subgroup.mem_normalizer_iff.mp hg (g⁻¹ * s * g)).mpr (by simpa [mul_assoc] using hs)
    exact this
  let σ : MulAut S :=
    { toFun := fun s => ⟨g * s * g⁻¹, hmem s s.2⟩
      invFun := fun s => ⟨g⁻¹ * s * g, hmem' s s.2⟩
      left_inv := fun s => Subtype.ext (by simp [mul_assoc])
      right_inv := fun s => Subtype.ext (by simp [mul_assoc])
      map_mul' := fun s t => Subtype.ext (by simp [mul_assoc]) }
  have hσn : ∀ (n : ℕ) (s : S), ((σ ^ n) s : L) = g ^ n * s * (g ^ n)⁻¹ := by
    intro n
    induction n with
    | zero => intro s; simp
    | succ n ih =>
      intro s
      rw [pow_succ', MulAut.mul_apply]
      change g * ((σ ^ n) s : L) * g⁻¹ = _
      rw [ih, pow_succ']
      group
  have hσk : σ ^ ℓ ^ k = 1 := by
    refine MulEquiv.ext fun s => Subtype.ext ?_
    rw [hσn, hgk, one_mul, inv_one, mul_one]
    rfl
  have h := Huppert.card_fixedSubgroup_modEq (p := ℓ) hσk
  have hcard : Nat.card (Huppert.fixedSubgroup σ) =
      Nat.card ↥(S ⊓ Subgroup.centralizer ({g} : Set L)) := by
    have heq : (Huppert.fixedSubgroup σ).map S.subtype =
        S ⊓ Subgroup.centralizer ({g} : Set L) := by
      ext x
      simp only [Subgroup.mem_map, Huppert.mem_fixedSubgroup, Subgroup.coe_subtype,
        Subgroup.mem_inf, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      constructor
      · rintro ⟨s, hs, rfl⟩
        refine ⟨s.2, ?_⟩
        have h1 := congrArg Subtype.val hs
        change g * (s : L) * g⁻¹ = s at h1
        calc (s : L) * g = (g * s * g⁻¹) * g := by rw [h1]
          _ = g * s := by group
      · rintro ⟨hxS, hx⟩
        refine ⟨⟨x, hxS⟩, Subtype.ext ?_, rfl⟩
        change g * x * g⁻¹ = x
        rw [← hx]
        group
    rw [← heq, Subgroup.card_map_of_injective S.subtype_injective]
  rwa [hcard] at h

theorem card_eq_1512 (hR : RFacts) (hL : JRGroup L) (hq : hL.q = 3)
    (hns : ¬ Group.IsSolvable L) : Nat.card L = 1512 := by
  have h := (hR L hL (by rw [hq]; norm_num)).1.2.1 hns
  rw [h, hq]
  norm_num

theorem pPrimeCore_eq_bot_of_R3
    (hR : RFacts) (hL : JRGroup L) (hq : hL.q = 3) :
    CFSG.pPrimeCore 2 L = ⊥ := by
  obtain ⟨-, ⟨hR2a, -⟩, -⟩ := hR L hL (by rw [hq]; norm_num)
  obtain ⟨fr⟩ := Frame.nonempty L hL.toHyp
  have hle := fr.pPrimeCore_le_E_of_three hq (fun N hN => hL.index_ne_two N hN)
  have hCS : fr.CS = fr.S := (hR2a fr.S).1
  have hE : fr.E = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    have hxS : x ∈ (fr.S : Subgroup L) := hCS ▸ fr.E_le_CS hx
    exact eq_one_of_odd_of_isPGroup fr.S.isPGroup hxS (odd_orderOf_of_mem_oddPart hx)
  rw [eq_bot_iff, ← hE]
  exact hle

theorem eq_bot_of_normal_odd
    (hR : RFacts) (hL : JRGroup L) (hq : hL.q = 3) (N : Subgroup L)
    (hN : N.Normal) (hodd : Odd (Nat.card N)) : N = ⊥ := by
  rw [eq_bot_iff, ← pPrimeCore_eq_bot_of_R3 hR hL hq]
  exact le_sSup ⟨hN, Nat.coprime_two_left.mpr hodd⟩

theorem card_centralizer_of_orderOf_two (hR : RFacts) (hL : JRGroup L) (hq : hL.q = 3) {t : L}
    (ht : orderOf t = 2) : Nat.card (Subgroup.centralizer ({t} : Set L)) = 24 := by
  obtain ⟨-, ⟨-, hR2b⟩, -⟩ := hR L hL (by rw [hq]; norm_num)
  obtain ⟨c, hc⟩ := isConj_iff.mp (hR2b hL.J t hL.orderOf_J ht)
  rw [← hc, ← cj_centralizer_singleton, card_cj, hL.centralizer_eq]
  have hK : Nat.card hL.K = 12 := by
    have := hL.toHyp.card_K_of_three hq
    exact this
  have hJN : Subgroup.zpowers hL.J ≤ Subgroup.normalizer (hL.K : Set L) := by
    rw [Subgroup.zpowers_le]
    exact Subgroup.centralizer_le_normalizer _ (by
      rw [Subgroup.mem_centralizer_iff]
      intro k hk
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hL.le_centralizer hk))
  have h := Sec52.card_sup_mul_card_inf hJN
  have hinf : hL.K ⊓ Subgroup.zpowers hL.J = ⊥ := by
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨hxK, hxJ⟩ := Subgroup.mem_inf.mp hx
    rcases eq_one_or_eq_of_mem_zpowers hL.orderOf_J hxJ with h1 | h1
    · exact h1
    · exact absurd (h1 ▸ hxK) hL.J_not_mem
  rw [hinf, Subgroup.card_bot, mul_one, hK, Nat.card_zpowers, hL.orderOf_J] at h
  rw [h]

theorem not_mem_centralizer_of_seven (hR : RFacts) (hL : JRGroup L) (hq : hL.q = 3) {x t : L}
    (hx : orderOf x = 7) (ht : orderOf t = 2) : x ∉ Subgroup.centralizer ({t} : Set L) := by
  intro hxt
  have h1 := Subgroup.orderOf_dvd_natCard _ hxt
  rw [card_centralizer_of_orderOf_two hR hL hq ht, hx] at h1
  norm_num at h1

theorem card_normalizer_seven
    (hR : RFacts) (hL : JRGroup L) (hq : hL.q = 3)
    (hns : ¬ Group.IsSolvable L) {P : Subgroup L} (hPc : Nat.card P = 7) :
    Nat.card (Subgroup.normalizer (P : Set L)) = 42 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have hL1512 := card_eq_1512 hR hL hq hns
  have hfac : (Nat.card L).factorization 7 = 1 := by
    rw [hL1512, show (1512 : ℕ) = 7 ^ 1 * 216 by norm_num,
      Nat.factorization_mul (by norm_num) (by norm_num), Finsupp.add_apply,
      Nat.Prime.factorization_pow (by norm_num : Nat.Prime 7)]
    simp only [Finsupp.single_eq_same]
    rw [Nat.factorization_eq_zero_of_not_dvd (by norm_num)]
  set S : Sylow 7 L := Sylow.ofCard P (by rw [hPc, hfac, pow_one]) with hSdef
  have hSP : (S : Subgroup L) = P := rfl
  have hn := Sylow.card_eq_index_normalizer S
  have hmod := card_sylow_modEq_one 7 L
  have hidx : (Subgroup.normalizer (P : Set L)).index = Nat.card (Sylow 7 L) := by
    rw [hn, ← hSP]
    rfl
  have hmul := Subgroup.card_mul_index (Subgroup.normalizer (P : Set L))
  rw [hidx, hL1512] at hmul
  have h7 : 7 ∣ Nat.card (Subgroup.normalizer (P : Set L)) :=
    hPc ▸ Subgroup.card_dvd_of_le Subgroup.le_normalizer
  obtain ⟨m, hm⟩ := h7
  set n := Nat.card (Sylow 7 L) with hndef
  have hn216 : n ∣ 216 := by
    refine ⟨m, ?_⟩
    rw [hm] at hmul
    have h7 : 7 * (n * m) = 7 * 216 := by linarith [hmul]
    exact (Nat.eq_of_mul_eq_mul_left (by norm_num) h7).symm
  have hn7 : n % 7 = 1 := hmod
  have hn3 : n = 1 ∨ n = 8 ∨ n = 36 := by
    have hmem : n ∈ (Nat.divisors 216).filter (fun k => k % 7 = 1) :=
      Finset.mem_filter.mpr ⟨Nat.mem_divisors.mpr ⟨hn216, by norm_num⟩, hn7⟩
    have heq : (Nat.divisors 216).filter (fun k => k % 7 = 1) = {1, 8, 36} := by decide
    rw [heq] at hmem
    simpa using hmem
  rcases hn3 with h1 | h8 | h36
  ·
    exfalso
    have htop : Subgroup.normalizer (P : Set L) = ⊤ := by
      apply Subgroup.eq_top_of_card_eq
      rw [hL1512]
      rw [h1] at hmul
      omega
    have hnorm : P.Normal := Subgroup.normalizer_eq_top_iff.mp htop
    have hbot := eq_bot_of_normal_odd hR hL hq P hnorm (by rw [hPc]; decide)
    rw [hbot, Subgroup.card_bot] at hPc
    exact absurd hPc (by norm_num)
  ·
    exfalso
    set φ := MulAction.toPermHom L (Sylow 7 L)
    have hker : φ.ker ≤ Subgroup.normalizer (P : Set L) := by
      intro g hg
      have : g • S = S := by
        have := congrArg (fun σ : Equiv.Perm (Sylow 7 L) => σ S) (MonoidHom.mem_ker.mp hg)
        exact this
      rw [← hSP]
      exact Sylow.smul_eq_iff_mem_normalizer.mp this
    have hNodd : Odd (Nat.card (Subgroup.normalizer (P : Set L))) := by
      have : Nat.card (Subgroup.normalizer (P : Set L)) = 189 := by
        rw [h8] at hmul; omega
      rw [this]; decide
    have hkodd : Odd (Nat.card φ.ker) :=
      Odd.of_dvd_nat hNodd (Subgroup.card_dvd_of_le hker)
    have hkbot := eq_bot_of_normal_odd hR hL hq φ.ker inferInstance hkodd
    have hinj : Function.Injective φ := (MonoidHom.ker_eq_bot_iff φ).mp hkbot
    have hdvd : Nat.card L ∣ Nat.card (Equiv.Perm (Sylow 7 L)) := by
      have h1 := Subgroup.card_subgroup_dvd_card φ.range
      rwa [← Nat.card_congr (MonoidHom.ofInjective hinj).toEquiv] at h1
    rw [Nat.card_perm, ← hndef, h8, hL1512] at hdvd
    exact absurd hdvd (by decide)
  · rw [h36] at hmul
    omega

theorem exists_three_seven (hR : RFacts) (hL : JRGroup L) (hq : hL.q = 3) :
    ∃ x d : L, orderOf x = 7 ∧ orderOf d = 3 ∧
      d ∈ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup L) : Set L) ∧ d * x ≠ x * d := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  obtain ⟨-, ⟨hR2a, -⟩, -⟩ := hR L hL (by rw [hq]; norm_num)
  obtain ⟨S₂⟩ := (inferInstance : Nonempty (Sylow 2 L))
  obtain ⟨hCS, hNS⟩ := hR2a S₂
  have hS8 : Nat.card (S₂ : Subgroup L) = 8 := hL.card_sylow S₂
  set N := Subgroup.normalizer ((S₂ : Subgroup L) : Set L) with hNdef
  have hSN : (S₂ : Subgroup L) ≤ N := Subgroup.le_normalizer
  have hrel : (S₂ : Subgroup L).relIndex N = 21 := by
    have h := Subgroup.relIndex_mul_card (H := (S₂ : Subgroup L)) (K := N)
    rw [inf_eq_left.mpr hSN, hS8, hNS] at h
    omega
  obtain ⟨F, hFN, -, -, hcard⟩ := exists_complement_in hSN le_rfl (by rw [hrel, hS8]; decide)
  have hF21 : Nat.card F = 21 := by rw [hS8, hNS] at hcard; omega
  obtain ⟨P₇, hP₇n, hP₇c⟩ := exists_normal_card_seven hF21
  have hP₇cyc : IsCyclic P₇ := isCyclic_of_prime_card hP₇c
  obtain ⟨x₀, hgen⟩ := hP₇cyc.exists_generator
  have hox₀ : orderOf x₀ = 7 := by
    rw [orderOf_eq_card_of_forall_mem_zpowers hgen, hP₇c]
  obtain ⟨d', hod'⟩ := exists_prime_orderOf_dvd_card' (G := F) 3 (by rw [hF21]; norm_num)
  set x : L := ((x₀ : F) : L) with hxdef
  set d : L := (d' : L) with hddef
  have hox : orderOf x = 7 := by rw [hxdef, Subgroup.orderOf_coe, Subgroup.orderOf_coe, hox₀]
  have hod : orderOf d = 3 := by rw [hddef, Subgroup.orderOf_coe, hod']
  have hzx : Subgroup.zpowers x = P₇.map F.subtype := by
    apply le_antisymm
    · rw [Subgroup.zpowers_le]
      exact ⟨(x₀ : F), x₀.2, rfl⟩
    · rintro _ ⟨w, hw, rfl⟩
      obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hgen ⟨w, hw⟩)
      refine Subgroup.mem_zpowers_iff.mpr ⟨k, ?_⟩
      have h1 := congrArg (fun z : P₇ => ((z : F) : L)) hk
      simpa [hxdef] using h1
  have hdN : d ∈ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup L) : Set L) := by
    rw [hzx, Subgroup.mem_normalizer_iff]
    intro z
    constructor
    · rintro ⟨w, hw, rfl⟩
      exact ⟨d' * w * d'⁻¹, hP₇n.conj_mem w hw d', by simp [hddef]⟩
    · rintro ⟨w, hw, hwz⟩
      refine ⟨d'⁻¹ * w * d', ?_, ?_⟩
      · have := hP₇n.conj_mem w hw d'⁻¹
        simpa using this
      · have h1 : d * z * d⁻¹ = (w : L) := hwz.symm
        simp only [Subgroup.coe_subtype, Subgroup.coe_mul, Subgroup.coe_inv]
        rw [← hddef, ← h1]
        group
  refine ⟨x, d, hox, hod, hdN, fun hdx => ?_⟩
  have hxN : x ∈ N := hFN (x₀ : F).2
  have hdN' : d ∈ N := hFN d'.2
  have hmodd := card_modEq_card_inf_centralizer (ℓ := 3) (k := 1) hdN'
    (by rw [pow_one, ← hod, pow_orderOf_eq_one])
  have hmodx := card_modEq_card_inf_centralizer (ℓ := 7) (k := 1) hxN
    (by rw [pow_one, ← hox, pow_orderOf_eq_one])
  rw [hS8] at hmodd hmodx
  have hnot : ∀ g : L, Odd (orderOf g) → orderOf g ≠ 1 →
      ¬ (S₂ : Subgroup L) ≤ Subgroup.centralizer ({g} : Set L) := by
    intro g hgodd hg1 hle
    have hgC : g ∈ Subgroup.centralizer ((S₂ : Subgroup L) : Set L) := by
      rw [Subgroup.mem_centralizer_iff]
      intro s hs
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hle hs)
    rw [hCS] at hgC
    have := eq_one_of_odd_of_isPGroup S₂.isPGroup hgC hgodd
    rw [this, orderOf_one] at hg1
    exact hg1 rfl
  have hcard8 : ∀ g : L, Odd (orderOf g) → orderOf g ≠ 1 →
      Nat.card ↥((S₂ : Subgroup L) ⊓ Subgroup.centralizer ({g} : Set L)) ∈
        ({1, 2, 4} : Finset ℕ) := by
    intro g hgodd hg1
    have hdvd : Nat.card ↥((S₂ : Subgroup L) ⊓ Subgroup.centralizer ({g} : Set L)) ∣ 8 :=
      hS8 ▸ Subgroup.card_dvd_of_le inf_le_left
    have hne8 : Nat.card ↥((S₂ : Subgroup L) ⊓ Subgroup.centralizer ({g} : Set L)) ≠ 8 := by
      intro h8
      apply hnot g hgodd hg1
      have : (S₂ : Subgroup L) ⊓ Subgroup.centralizer ({g} : Set L) = (S₂ : Subgroup L) :=
        Subgroup.eq_of_le_of_card_ge inf_le_left (by rw [h8, hS8])
      rw [← this]
      exact inf_le_right
    have hmem : Nat.card ↥((S₂ : Subgroup L) ⊓ Subgroup.centralizer ({g} : Set L)) ∈
        Nat.divisors 8 := Nat.mem_divisors.mpr ⟨hdvd, by norm_num⟩
    have hdiv : Nat.divisors 8 = {1, 2, 4, 8} := by decide
    rw [hdiv] at hmem
    simp only [Finset.mem_insert, Finset.mem_singleton] at hmem ⊢
    omega
  have hCd2 : Nat.card ↥((S₂ : Subgroup L) ⊓ Subgroup.centralizer ({d} : Set L)) = 2 := by
    have h1 := hcard8 d (by rw [hod]; decide) (by rw [hod]; norm_num)
    unfold Nat.ModEq at hmodd
    simp only [Finset.mem_insert, Finset.mem_singleton] at h1
    omega
  have hCx1 : Nat.card ↥((S₂ : Subgroup L) ⊓ Subgroup.centralizer ({x} : Set L)) = 1 := by
    have h1 := hcard8 x (by rw [hox]; decide) (by rw [hox]; norm_num)
    unfold Nat.ModEq at hmodx
    simp only [Finset.mem_insert, Finset.mem_singleton] at h1
    omega
  set Cd := (S₂ : Subgroup L) ⊓ Subgroup.centralizer ({d} : Set L) with hCddef
  set Cx := (S₂ : Subgroup L) ⊓ Subgroup.centralizer ({x} : Set L) with hCxdef
  obtain ⟨y, hyCd, hy1⟩ := (Subgroup.bot_or_exists_ne_one Cd).resolve_left (by
    intro h
    rw [h, Subgroup.card_bot] at hCd2
    exact absurd hCd2 (by norm_num))
  have hdx' : x⁻¹ * d = d * x⁻¹ := by
    calc x⁻¹ * d = x⁻¹ * (d * x) * x⁻¹ := by group
      _ = x⁻¹ * (x * d) * x⁻¹ := by rw [hdx]
      _ = d * x⁻¹ := by group
  have hxy : x * y * x⁻¹ ∈ Cd := by
    obtain ⟨hyS, hyd⟩ := Subgroup.mem_inf.mp hyCd
    refine Subgroup.mem_inf.mpr ⟨(Subgroup.mem_normalizer_iff.mp hxN y).mp hyS, ?_⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hyd ⊢
    calc x * y * x⁻¹ * d = x * y * (x⁻¹ * d) := by group
      _ = x * y * (d * x⁻¹) := by rw [hdx']
      _ = x * (y * d) * x⁻¹ := by group
      _ = x * (d * y) * x⁻¹ := by rw [hyd]
      _ = (x * d) * y * x⁻¹ := by group
      _ = (d * x) * y * x⁻¹ := by rw [hdx]
      _ = d * (x * y * x⁻¹) := by group
  have hxy' : x * y * x⁻¹ = y := by
    have hCdy : Cd = Subgroup.zpowers y := by
      have hoy : orderOf y = 2 := by
        have h1 : orderOf y ∣ 2 := hCd2 ▸ Subgroup.orderOf_dvd_natCard Cd hyCd
        rcases (Nat.dvd_prime Nat.prime_two).mp h1 with h | h
        · exact absurd (orderOf_eq_one_iff.mp h) hy1
        · exact h
      symm
      apply Subgroup.eq_of_le_of_card_ge (Subgroup.zpowers_le.mpr hyCd)
      rw [hCd2, Nat.card_zpowers, hoy]
    rw [hCdy] at hxy
    have hoy2 : y * y = 1 := by
      have h1 : orderOf y ∣ 2 := hCd2 ▸ Subgroup.orderOf_dvd_natCard Cd hyCd
      rw [← pow_two]
      exact orderOf_dvd_iff_pow_eq_one.mp h1
    rcases eq_one_or_eq_of_mem_zpowers (by
      have h1 : orderOf y ∣ 2 := hCd2 ▸ Subgroup.orderOf_dvd_natCard Cd hyCd
      rcases (Nat.dvd_prime Nat.prime_two).mp h1 with h | h
      · exact absurd (orderOf_eq_one_iff.mp h) hy1
      · exact h) hxy with h | h
    · exfalso
      apply hy1
      have : y = x⁻¹ * (x * y * x⁻¹) * x := by group
      rw [this, h]
      group
    · exact h
  have hyCx : y ∈ Cx := by
    refine Subgroup.mem_inf.mpr ⟨(Subgroup.mem_inf.mp hyCd).1, ?_⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    calc y * x = x * y * x⁻¹ * x := by rw [hxy']
      _ = x * y := by group
  rw [Subgroup.card_eq_one] at hCx1
  rw [hCx1, Subgroup.mem_bot] at hyCx
  exact hy1 hyCx

omit [Finite L] in
theorem commutator_mem_centralizer_of_normalizer_zpowers {y w₁ w₂ : L}
    (h₁ : w₁ ∈ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup L) : Set L))
    (h₂ : w₂ ∈ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup L) : Set L)) :
    w₁ * w₂ * w₁⁻¹ * w₂⁻¹ ∈ Subgroup.centralizer ({y} : Set L) := by
  have key : ∀ u v : L, u ∈ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup L) : Set L) →
      v ∈ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup L) : Set L) →
      u * v * y * (u * v)⁻¹ = v * u * y * (v * u)⁻¹ := by
    intro u v hu hv
    obtain ⟨ku, hku⟩ := Subgroup.mem_zpowers_iff.mp
      ((Subgroup.mem_normalizer_iff.mp hu y).mp (Subgroup.mem_zpowers y))
    obtain ⟨kv, hkv⟩ := Subgroup.mem_zpowers_iff.mp
      ((Subgroup.mem_normalizer_iff.mp hv y).mp (Subgroup.mem_zpowers y))
    have hcu : ∀ k : ℤ, u * y ^ k * u⁻¹ = y ^ (ku * k) := by
      intro k
      rw [← MulAut.conj_apply, map_zpow, MulAut.conj_apply, ← hku, ← zpow_mul]
    have hcv : ∀ k : ℤ, v * y ^ k * v⁻¹ = y ^ (kv * k) := by
      intro k
      rw [← MulAut.conj_apply, map_zpow, MulAut.conj_apply, ← hkv, ← zpow_mul]
    have e1 : u * v * y * (u * v)⁻¹ = u * (v * y ^ (1 : ℤ) * v⁻¹) * u⁻¹ := by
      rw [zpow_one]; group
    have e2 : v * u * y * (v * u)⁻¹ = v * (u * y ^ (1 : ℤ) * u⁻¹) * v⁻¹ := by
      rw [zpow_one]; group
    rw [e1, e2, hcv, hcu, hcu, hcv]
    congr 1
    ring
  have h := key w₁⁻¹ w₂⁻¹ (Subgroup.inv_mem _ h₁) (Subgroup.inv_mem _ h₂)
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  calc w₁ * w₂ * w₁⁻¹ * w₂⁻¹ * y
      = w₁ * w₂ * (w₁⁻¹ * w₂⁻¹ * y * (w₁⁻¹ * w₂⁻¹)⁻¹) * w₁⁻¹ * w₂⁻¹ := by group
    _ = w₁ * w₂ * (w₂⁻¹ * w₁⁻¹ * y * (w₂⁻¹ * w₁⁻¹)⁻¹) * w₁⁻¹ * w₂⁻¹ := by rw [h]
    _ = y * (w₁ * w₂ * w₁⁻¹ * w₂⁻¹) := by group

theorem exists_sylowData_of_R3
    (hR : RFacts) (hL : JRGroup L) (hq : hL.q = 3)
    (hns : ¬ Group.IsSolvable L) {r : ℕ} [Fact r.Prime] (hr : ¬ r ∣ hL.q * (hL.q ^ 2 - 1))
    {P : Subgroup L} (hPc : Nat.card P = r ^ (Nat.card L).factorization r) (hP : P ≠ ⊥) :
    ∃ C W : Subgroup L, SylowData hL r P C W := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  have hL1512 := card_eq_1512 hR hL hq hns
  have hrp : r.Prime := Fact.out
  have hrL := dvd_card_of_ne_bot hPc hP
  rw [hq] at hr
  have hr7 : r = 7 := by
    rw [hL1512, show (1512 : ℕ) = 3 * (3 ^ 2 - 1) * 7 * 9 by norm_num] at hrL
    rcases (hrp.dvd_mul).mp hrL with h | h
    · rcases (hrp.dvd_mul).mp h with h | h
      · exact absurd h hr
      · exact (Nat.prime_dvd_prime_iff_eq hrp (by norm_num)).mp h
    · have h3 : r ∣ 3 := hrp.dvd_of_dvd_pow (show r ∣ 3 ^ 2 by norm_num at h ⊢; exact h)
      exact absurd (h3.mul_right _) hr
  subst hr7
  have hfac : (Nat.card L).factorization 7 = 1 := by
    rw [hL1512, show (1512 : ℕ) = 7 ^ 1 * 216 by norm_num,
      Nat.factorization_mul (by norm_num) (by norm_num), Finsupp.add_apply,
      Nat.Prime.factorization_pow (by norm_num : Nat.Prime 7)]
    simp only [Finsupp.single_eq_same]
    rw [Nat.factorization_eq_zero_of_not_dvd (by norm_num)]
  have hP7 : Nat.card P = 7 := by rw [hPc, hfac, pow_one]
  have hN42 := card_normalizer_seven hR hL hq hns hP7
  obtain ⟨x, d, hox, hod, hdN, hdx⟩ := exists_three_seven hR hL hq
  have hx7 : Nat.card (Subgroup.zpowers x) = 7 := by rw [Nat.card_zpowers, hox]
  obtain ⟨g, -, hgP⟩ := exists_conj_of_sylowIn (G := L) (L := ⊤) (P := Subgroup.zpowers x)
    (Q := P) le_top le_top (by rw [Subgroup.card_top, hx7, hfac, pow_one])
    (by rw [Subgroup.card_top, hP7, hfac, pow_one])
  set d' := g * d * g⁻¹ with hd'def
  have hPy : P = Subgroup.zpowers (g * x * g⁻¹) := by rw [hgP, cj_zpowers]
  have hd'N : d' ∈ Subgroup.normalizer (P : Set L) := by
    rw [hgP, ← cj_normalizer]
    exact conj_mem_cj hdN
  have hod' : orderOf d' = 3 := by rw [hd'def, orderOf_conj_mul, hod]
  have hd'C : d' ∉ Subgroup.centralizer (P : Set L) := by
    intro hC
    apply hdx
    have h1 := Subgroup.mem_centralizer_iff.mp hC (g * x * g⁻¹) (by
      rw [hPy]; exact Subgroup.mem_zpowers _)
    have h2 : g * (x * d) * g⁻¹ = g * (d * x) * g⁻¹ := by
      calc g * (x * d) * g⁻¹ = g * x * g⁻¹ * d' := by rw [hd'def]; group
        _ = d' * (g * x * g⁻¹) := h1
        _ = g * (d * x) * g⁻¹ := by rw [hd'def]; group
    have := mul_left_cancel (mul_right_cancel h2)
    exact this.symm
  have hPcyc : IsCyclic P := isCyclic_of_prime_card hP7
  have hPcomm : ∀ a ∈ P, ∀ b ∈ P, a * b = b * a := by
    intro a ha b hb
    let _ : CommGroup P := IsCyclic.commGroup
    exact congrArg Subtype.val (mul_comm (⟨a, ha⟩ : P) ⟨b, hb⟩)
  have hPC : P ≤ Subgroup.centralizer (P : Set L) := fun a ha =>
    Subgroup.mem_centralizer_iff.mpr fun b hb => hPcomm b hb a ha
  have hCN : Subgroup.centralizer (P : Set L) ≤ Subgroup.normalizer (P : Set L) :=
    Subgroup.centralizer_le_normalizer _
  have hCP : Subgroup.centralizer (P : Set L) = P := by
    have hdvd : Nat.card (Subgroup.centralizer (P : Set L)) ∣ 42 :=
      hN42 ▸ Subgroup.card_dvd_of_le hCN
    have h7 : 7 ∣ Nat.card (Subgroup.centralizer (P : Set L)) :=
      hP7 ▸ Subgroup.card_dvd_of_le hPC
    have h2 : ¬ 2 ∣ Nat.card (Subgroup.centralizer (P : Set L)) := by
      intro h2
      have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
      obtain ⟨⟨t, ht⟩, hot⟩ := exists_prime_orderOf_dvd_card' (G := Subgroup.centralizer
        (P : Set L)) 2 h2
      rw [Subgroup.orderOf_mk] at hot
      apply not_mem_centralizer_of_seven hR hL hq (x := g * x * g⁻¹)
        (by rw [orderOf_conj_mul, hox]) hot
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact (Subgroup.mem_centralizer_iff.mp ht _ (by rw [hPy]; exact Subgroup.mem_zpowers _))
    have h3 : ¬ 3 ∣ Nat.card (Subgroup.centralizer (P : Set L)) := by
      intro h3
      have hC21 : Nat.card (Subgroup.centralizer (P : Set L)) = 21 := by
        obtain ⟨a, ha⟩ := hdvd
        have h21 : 21 ∣ Nat.card (Subgroup.centralizer (P : Set L)) :=
          Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num) h3 h7
        obtain ⟨b, hb⟩ := h21
        rw [hb] at ha h2 ⊢
        have hba : b * a = 2 := by rw [mul_assoc] at ha; omega
        have hb2 : b ≤ 2 := Nat.le_of_dvd (by norm_num) ⟨a, hba.symm⟩
        interval_cases b
        · omega
        · rfl
        · exact absurd (dvd_mul_left 2 21) h2
      have hd'NC : Subgroup.zpowers d' ≤ Subgroup.normalizer
          ((Subgroup.centralizer (P : Set L) : Subgroup L) : Set L) :=
        Subgroup.zpowers_le.mpr (Huppert.normalizer_le_normalizer_centralizer P hd'N)
      have hcard := Sec52.card_sup_mul_card_inf hd'NC
      have hinf : Subgroup.centralizer (P : Set L) ⊓ Subgroup.zpowers d' = ⊥ := by
        rw [eq_bot_iff]
        intro z hz
        obtain ⟨hzC, hzd⟩ := Subgroup.mem_inf.mp hz
        by_contra hz1
        have hzz : Subgroup.zpowers z = Subgroup.zpowers d' := by
          apply Subgroup.eq_of_le_of_card_ge (Subgroup.zpowers_le.mpr hzd)
          rw [Nat.card_zpowers, Nat.card_zpowers, hod']
          have hdv : orderOf z ∣ 3 := hod' ▸ orderOf_dvd_of_mem_zpowers hzd
          rcases (Nat.dvd_prime Nat.prime_three).mp hdv with h | h
          · exact absurd (orderOf_eq_one_iff.mp h) hz1
          · exact h.ge
        apply hd'C
        have : d' ∈ Subgroup.zpowers z := hzz ▸ Subgroup.mem_zpowers d'
        exact Subgroup.zpowers_le.mpr hzC this
      rw [hinf, Subgroup.card_bot, mul_one, hC21, Nat.card_zpowers, hod'] at hcard
      have hle : Subgroup.zpowers d' ⊔ Subgroup.centralizer (P : Set L) ≤
          Subgroup.normalizer (P : Set L) := sup_le (Subgroup.zpowers_le.mpr hd'N) hCN
      have := Subgroup.card_le_of_le hle
      rw [hcard, hN42] at this
      omega
    have hC7 : Nat.card (Subgroup.centralizer (P : Set L)) = 7 := by
      obtain ⟨a, ha⟩ := hdvd
      obtain ⟨b, hb⟩ := h7
      rw [hb] at ha h2 h3 ⊢
      have hba : b * a = 6 := by rw [mul_assoc] at ha; omega
      have hb6 : b ≤ 6 := Nat.le_of_dvd (by norm_num) ⟨a, hba.symm⟩
      interval_cases b
      · omega
      · rfl
      · exact absurd (dvd_mul_left 2 7) h2
      · exact absurd (dvd_mul_left 3 7) h3
      · exact absurd (Dvd.dvd.mul_left (by norm_num : 2 ∣ 4) 7) h2
      · omega
      · exact absurd (Dvd.dvd.mul_left (by norm_num : 2 ∣ 6) 7) h2
    exact (Subgroup.eq_of_le_of_card_ge hPC (by rw [hC7, hP7])).symm
  have hrel : P.relIndex (Subgroup.normalizer (P : Set L)) = 6 := by
    have h := Subgroup.relIndex_mul_card (H := P) (K := Subgroup.normalizer (P : Set L))
    rw [inf_eq_left.mpr Subgroup.le_normalizer, hP7, hN42] at h
    omega
  obtain ⟨W, hWN, hi, hs, hWcard⟩ := exists_complement_in (C := P)
    (N := Subgroup.normalizer (P : Set L)) Subgroup.le_normalizer le_rfl
    (by rw [hrel, hP7]; decide)
  have hW6 : Nat.card W = 6 := by rw [hP7, hN42] at hWcard; omega
  have hWcomm : ∀ a ∈ W, ∀ b ∈ W, a * b = b * a := by
    intro a ha b hb
    have hy : P = Subgroup.zpowers (g * x * g⁻¹) := hPy
    have hc := commutator_mem_centralizer_of_normalizer_zpowers (y := g * x * g⁻¹)
      (hy ▸ hWN ha) (hy ▸ hWN hb)
    have hc' : a * b * a⁻¹ * b⁻¹ ∈ P := by
      rw [← hCP, hy, Sec52.centralizer_zpowers_eq]
      exact hc
    have hcW : a * b * a⁻¹ * b⁻¹ ∈ W :=
      W.mul_mem (W.mul_mem (W.mul_mem ha hb) (W.inv_mem ha)) (W.inv_mem hb)
    have h1 : a * b * a⁻¹ * b⁻¹ = 1 := by
      have := Subgroup.mem_inf.mpr ⟨hc', hcW⟩
      rwa [hi, Subgroup.mem_bot] at this
    calc a * b = a * b * a⁻¹ * b⁻¹ * (b * a) := by group
      _ = b * a := by rw [h1, one_mul]
  have hWcyc : IsCyclic W := by
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    obtain ⟨u, hou⟩ := exists_prime_orderOf_dvd_card' (G := W) 2 (by rw [hW6]; norm_num)
    obtain ⟨v, hov⟩ := exists_prime_orderOf_dvd_card' (G := W) 3 (by rw [hW6]; norm_num)
    have hcomm : Commute u v := Subtype.ext (hWcomm _ u.2 _ v.2)
    have huv : orderOf (u * v) = 6 := by
      rw [hcomm.orderOf_mul_eq_mul_orderOf_of_coprime (by rw [hou, hov]; norm_num), hou, hov]
    exact isCyclic_of_orderOf_eq_card (u * v) (by rw [huv, hW6])
  have hPcent : ∀ c ∈ P, c ≠ 1 → Subgroup.centralizer ({c} : Set L) = P := by
    intro c hc hc1
    have hz : Subgroup.zpowers c = P := by
      refine Subgroup.eq_of_le_of_card_ge (Subgroup.zpowers_le.mpr hc) ?_
      rw [hP7, Nat.card_zpowers]
      have hdvd : orderOf c ∣ 7 := hP7 ▸ Subgroup.orderOf_dvd_natCard P hc
      rcases (Nat.dvd_prime (by norm_num)).mp hdvd with h | h
      · exact absurd (orderOf_eq_one_iff.mp h) hc1
      · exact h.ge
    rw [← Sec52.centralizer_zpowers_eq, hz, hCP]
  have hPhall : Nat.Coprime (Nat.card P) P.index := by
    have h1 := Subgroup.card_mul_index P
    rw [hP7, hL1512] at h1
    have : P.index = 216 := by omega
    rw [hP7, this]
    decide
  exact ⟨P, W, ⟨le_rfl, hPcomm, hPhall, hPcent, hi, hs, le_rfl, hWcyc, Or.inl hW6⟩⟩

end Sec6

end CFSG.Walter.W67
