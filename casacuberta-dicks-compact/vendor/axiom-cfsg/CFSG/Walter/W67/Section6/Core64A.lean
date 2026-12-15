/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section6/Core64A.lean`.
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
public import CFSG.LocalAnalysis.ComponentClassification.FixedCommutingProduct
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorAction
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorNontrivial
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.lemma_14_4_5
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonUnipotent
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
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
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section6C
public import CFSG.Walter.ReeOrder.JT.Section6E
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.PSL2Aux
public import CFSG.Walter.W67.Section4.Prop41A
public import CFSG.Walter.W67.Section5.Lemma53
public import CFSG.Walter.W67.Section5.Lemma54
public import CFSG.Walter.W67.Section5.Sylow52
public import CFSG.Walter.W67.Section6.Core61
public import CFSG.Walter.W67.Section6.Core62A
public import CFSG.Walter.W67.Section6.Core62C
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

namespace CFSG.Walter.W67.Sec64

open Sec6

variable {G : Type} [Group G] [Finite G]

theorem card_modEq_card_inf_centralizer {ℓ : ℕ} [Fact ℓ.Prime] {S : Subgroup G} {g : G}
    (hg : g ∈ Subgroup.normalizer (S : Set G)) {k : ℕ} (hgk : g ^ ℓ ^ k = 1) :
    Nat.card S ≡ Nat.card ↥(S ⊓ Subgroup.centralizer ({g} : Set G)) [MOD ℓ] := by
  have hσ : conjAut hg ^ ℓ ^ k = 1 := by
    refine MulEquiv.ext fun s => Subtype.ext ?_
    rw [conjAut_pow_apply, hgk, one_mul, inv_one, mul_one]
    rfl
  have h := Huppert.card_fixedSubgroup_modEq hσ
  have heq : Nat.card (Huppert.fixedSubgroup (conjAut hg)) =
      Nat.card ↥(S ⊓ Subgroup.centralizer ({g} : Set G)) := by
    refine Nat.card_congr
      { toFun := fun v => ⟨v.1.1, Subgroup.mem_inf.mpr ⟨v.1.2, ?_⟩⟩
        invFun := fun v => ⟨⟨v.1, (Subgroup.mem_inf.mp v.2).1⟩, ?_⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
    · have h1 : g * (v.1 : G) * g⁻¹ = v.1 := congrArg Subtype.val v.2
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      calc (v.1 : G) * g = g * v.1 * g⁻¹ * g := by rw [h1]
        _ = g * v.1 := by group
    · apply Subtype.ext
      change g * (v : G) * g⁻¹ = v
      have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp v.2).2
      rw [← h1]
      group
  rwa [heq] at h

omit [Finite G] in
theorem conj_pow_of_inv {x y : G} (h : y * x * y⁻¹ = x⁻¹) (n : ℕ) :
    y ^ n * x * (y ^ n)⁻¹ = x ^ ((-1 : ℤ) ^ n) := by
  induction n with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', mul_inv_rev, show y * y ^ n * x * ((y ^ n)⁻¹ * y⁻¹) =
      y * (y ^ n * x * (y ^ n)⁻¹) * y⁻¹ by group, ih, ← conj_zpow, h, inv_zpow', pow_succ]
    congr 1
    ring

theorem exists_two_pow_inv {x y : G} (h : y * x * y⁻¹ = x⁻¹) :
    ∃ t : G, (∃ k : ℕ, t ^ 2 ^ k = 1) ∧ t ∈ Subgroup.zpowers y ∧ t * x * t⁻¹ = x⁻¹ := by
  obtain ⟨k, m, hm, hn⟩ := Nat.exists_eq_two_pow_mul_odd (orderOf_pos y).ne'
  refine ⟨y ^ m, ⟨k, ?_⟩, Subgroup.pow_mem _ (Subgroup.mem_zpowers y) m, ?_⟩
  · rw [← pow_mul, mul_comm, ← hn, pow_orderOf_eq_one]
  · rw [conj_pow_of_inv h m, hm.neg_one_pow, zpow_neg_one]

omit [Finite G] in
theorem inv_of_not_comm {Q : Subgroup G} {t x : G} (ht : t * t = 1)
    (htQ : t ∈ Subgroup.normalizer (Q : Set G)) (hx : x ∈ Q) (htx : t * x * t⁻¹ ≠ x) :
    (t * x * t⁻¹)⁻¹ * x ∈ Q ∧ (t * x * t⁻¹)⁻¹ * x ≠ 1 ∧
      t * ((t * x * t⁻¹)⁻¹ * x) * t⁻¹ = ((t * x * t⁻¹)⁻¹ * x)⁻¹ := by
  have htinv : t⁻¹ = t := inv_eq_of_mul_eq_one_right ht
  refine ⟨Q.mul_mem (Q.inv_mem ((Subgroup.mem_normalizer_iff.mp htQ x).mp hx)) hx, ?_, ?_⟩
  · intro h1
    rw [inv_mul_eq_one] at h1
    exact htx h1
  · calc t * ((t * x * t⁻¹)⁻¹ * x) * t⁻¹ = (t * t) * x⁻¹ * t⁻¹ * x * t⁻¹ := by group
      _ = x⁻¹ * t⁻¹ * x * t⁻¹ := by rw [ht, one_mul]
      _ = x⁻¹ * t * x * t⁻¹ := by rw [htinv]
      _ = ((t * x * t⁻¹)⁻¹ * x)⁻¹ := by group

structure InvFacts (G : Type) [Group G] (r : ℕ) : Prop where
  two_comm : ∀ T : Subgroup G, IsPGroup 2 T → ∀ a ∈ T, ∀ b ∈ T, a * b = b * a
  two_sq : ∀ T : Subgroup G, IsPGroup 2 T → ∀ a ∈ T, a * a = 1
  no_real : ∀ u x t : G, orderOf u = 2 → x ∈ Subgroup.centralizer ({u} : Set G) →
    t ∈ Subgroup.centralizer ({u} : Set G) → t * t = 1 → t * x * t⁻¹ = x⁻¹ →
    IsPGroup r (Subgroup.zpowers x) → x = 1

namespace InvFacts

variable {r : ℕ} (h : InvFacts G r)
include h

omit [Finite G] in
theorem comm_of_mem_centralizer {Q : Subgroup G} (hQ : IsPGroup r Q) {u v : G}
    (hu : u * u = 1) (hv : orderOf v = 2) (huv : u * v = v * u)
    (huQ : u ∈ Subgroup.normalizer (Q : Set G)) {x : G} (hx : x ∈ Q)
    (hxv : x ∈ Subgroup.centralizer ({v} : Set G)) : u * x = x * u := by
  have huinv : u⁻¹ = u := inv_eq_of_mul_eq_one_right hu
  set y := (u * x * u⁻¹)⁻¹ * x with hy
  have hyQ : y ∈ Q := Q.mul_mem (Q.inv_mem ((Subgroup.mem_normalizer_iff.mp huQ x).mp hx)) hx
  have huC : u ∈ Subgroup.centralizer ({v} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr huv
  have hyC : y ∈ Subgroup.centralizer ({v} : Set G) :=
    Subgroup.mul_mem _ (Subgroup.inv_mem _ (Subgroup.mul_mem _ (Subgroup.mul_mem _ huC hxv)
      (Subgroup.inv_mem _ huC))) hxv
  have hyinv : u * y * u⁻¹ = y⁻¹ := by
    rw [hy]
    calc u * ((u * x * u⁻¹)⁻¹ * x) * u⁻¹ = (u * u) * x⁻¹ * u⁻¹ * x * u⁻¹ := by group
      _ = x⁻¹ * u⁻¹ * x * u⁻¹ := by rw [hu, one_mul]
      _ = x⁻¹ * u * x * u⁻¹ := by rw [huinv]
      _ = ((u * x * u⁻¹)⁻¹ * x)⁻¹ := by group
  have hyr : IsPGroup r (Subgroup.zpowers y) := hQ.to_le (Subgroup.zpowers_le.mpr hyQ)
  have hy1 := h.no_real v y u hv hyC huC hu hyinv hyr
  rw [hy, inv_mul_eq_one] at hy1
  have : u * x * u⁻¹ = x := hy1
  calc u * x = u * x * u⁻¹ * u := by group
    _ = x * u := by rw [this]

theorem le_centralizer_of_four [Fact r.Prime] (hr2 : r ≠ 2) {Q : Subgroup G}
    (hQ : IsPGroup r Q) {u v : G} (hu : orderOf u = 2) (hv : orderOf v = 2)
    (huv : u * v = v * u) (hne : u ≠ v) (huQ : u ∈ Subgroup.normalizer (Q : Set G))
    (hvQ : v ∈ Subgroup.normalizer (Q : Set G)) : u ∈ Subgroup.centralizer (Q : Set G) := by
  have huu : u * u = 1 := by rw [← pow_two, ← hu, pow_orderOf_eq_one]
  have hvv : v * v = 1 := by rw [← pow_two, ← hv, pow_orderOf_eq_one]
  have hodd : Odd (Nat.card Q) := by
    obtain ⟨k, hk⟩ := hQ.exists_card_eq
    rw [hk]
    exact ((Fact.out : r.Prime).odd_of_ne_two hr2).pow
  have hN : ProperTwoGeneratedCore.LocalCriterionDenominator.denominatorFourGroup u v ≤
      Subgroup.normalizer (Q : Set G) := by
    rw [ProperTwoGeneratedCore.LocalCriterionDenominator.denominatorFourGroup,
      Subgroup.closure_le]
    intro w hw
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hw
    rcases hw with rfl | rfl
    · exact huQ
    · exact hvQ
  have hgen :=
    ProperTwoGeneratedCore.LocalCriterionDenominator.four_group_odd_centralizer_generation Q u v
      hu hv huv hne hodd hN
  have huv2 : orderOf (u * v) = 2 := by
    apply orderOf_eq_prime
    · calc (u * v) ^ 2 = (u * v) * (u * v) := pow_two _
        _ = (u * u) * (v * v) := by
          calc (u * v) * (u * v) = u * (v * u) * v := by group
            _ = u * (u * v) * v := by rw [huv]
            _ = (u * u) * (v * v) := by group
        _ = 1 := by rw [huu, hvv, one_mul]
    · intro h1
      apply hne
      calc u = u * (v * v) := by rw [hvv, mul_one]
        _ = (u * v) * v := by group
        _ = v := by rw [h1, one_mul]
  have hle : Q ≤ Subgroup.centralizer ({u} : Set G) := by
    rw [hgen]
    refine sup_le (sup_le inf_le_right ?_) ?_
    · intro x hx
      obtain ⟨hxQ, hxv⟩ := Subgroup.mem_inf.mp hx
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact (h.comm_of_mem_centralizer hQ huu hv huv huQ hxQ hxv).symm
    · intro x hx
      obtain ⟨hxQ, hxuv⟩ := Subgroup.mem_inf.mp hx
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have huuv : u * (u * v) = (u * v) * u := by
        calc u * (u * v) = u * (v * u) := by rw [huv]
          _ = (u * v) * u := by group
      exact (h.comm_of_mem_centralizer hQ huu huv2 huuv huQ hxQ hxuv).symm
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hle hx)

theorem factorization_two_le [Fact r.Prime] (hr2 : r ≠ 2) {Q : Subgroup G}
    (hQ : IsPGroup r Q) (hnc : ∀ t ∈ Subgroup.centralizer (Q : Set G), t * t = 1 → t = 1)
    {N : Subgroup G} (hN : N ≤ Subgroup.normalizer (Q : Set G)) :
    (Nat.card N).factorization 2 ≤ 1 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  by_contra hlt
  push Not at hlt
  obtain ⟨T⟩ := (inferInstance : Nonempty (Sylow 2 N))
  have hT4 : 4 ∣ Nat.card (T : Subgroup N) := by
    rw [Sylow.card_eq_multiplicity]
    have h2le : 2 ≤ (Nat.card N).factorization 2 := hlt
    exact (show 4 ∣ 2 ^ 2 by norm_num).trans (pow_dvd_pow 2 h2le)
  set T' := (T : Subgroup N).map N.subtype with hT'
  have hT'2 : IsPGroup 2 T' := T.isPGroup.map _
  have hT'card : 4 ∣ Nat.card T' := by
    rw [hT', Subgroup.card_map_of_injective N.subtype_injective]
    exact hT4
  have hinv : ∀ a ∈ T', a ≠ 1 → orderOf a = 2 := fun a ha ha1 =>
    orderOf_eq_prime (by rw [pow_two]; exact h.two_sq T' hT'2 a ha) ha1
  obtain ⟨a, ha, ha1⟩ : ∃ a ∈ T', a ≠ 1 := by
    by_contra h1
    push Not at h1
    have : T' = ⊥ := eq_bot_iff.mpr fun x hx => (Subgroup.mem_bot).mpr (h1 x hx)
    rw [this, Subgroup.card_bot] at hT'card
    norm_num at hT'card
  obtain ⟨b, hb, hb1, hba⟩ : ∃ b ∈ T', b ≠ 1 ∧ b ≠ a := by
    by_contra h1
    push Not at h1
    have hsub : (T' : Set G) ⊆ {1, a} := fun x hx => by
      by_cases hx1 : x = 1
      · exact Or.inl hx1
      · exact Or.inr (h1 x hx hx1)
    have hle : Nat.card T' ≤ 2 := by
      have := Set.ncard_le_ncard hsub (Set.toFinite _)
      rw [Set.ncard_pair ha1.symm] at this
      rw [← SetLike.coe_sort_coe, Nat.card_coe_set_eq]
      exact this
    have := Nat.le_of_dvd Nat.card_pos hT'card
    omega
  have hTN : T' ≤ N := Subgroup.map_subtype_le _
  have haC := h.le_centralizer_of_four hr2 hQ (hinv a ha ha1) (hinv b hb hb1)
    (h.two_comm T' hT'2 a ha b hb) hba.symm (hN (hTN ha)) (hN (hTN hb))
  exact ha1 (hnc a haC (h.two_sq T' hT'2 a ha))

theorem exists_sylow [Fact r.Prime] (hr2 : r ≠ 2) {J : G} (hJ : orderOf J = 2)
    {Q₀ : Subgroup G} (hQ₀ : IsPGroup r Q₀) (hJQ₀ : J ∈ Subgroup.normalizer (Q₀ : Set G))
    (hnc : ∀ t ∈ Subgroup.centralizer (Q₀ : Set G), t * t = 1 → t = 1) :
    ∃ S : Subgroup G, Q₀ ≤ S ∧ IsPGroup r S ∧
      Nat.card S = r ^ (Nat.card G).factorization r ∧ J ∈ Subgroup.normalizer (S : Set G) := by
  classical
  have hJJ : J * J = 1 := by rw [← pow_two, ← hJ, pow_orderOf_eq_one]
  obtain ⟨S, ⟨hQS, hSr, hJS⟩, hmax⟩ := Set.Finite.exists_maximalFor (fun S : Subgroup G =>
      Nat.card S) {S : Subgroup G | Q₀ ≤ S ∧ IsPGroup r S ∧
        J ∈ Subgroup.normalizer (S : Set G)} (Set.toFinite _) ⟨Q₀, le_rfl, hQ₀, hJQ₀⟩
  refine ⟨S, hQS, hSr, ?_, hJS⟩
  refine card_eq_of_normalizer hSr fun Q hQ hSQ hQN => ?_
  set N := Subgroup.normalizer (S : Set G) with hNdef
  have hN2 : (Nat.card N).factorization 2 = 1 := by
    have hle := h.factorization_two_le hr2 hSr (fun t ht ht2 =>
      hnc t (Subgroup.centralizer_le (SetLike.coe_subset_coe.mpr hQS) ht) ht2) (le_refl N)
    have hge : 1 ≤ (Nat.card N).factorization 2 := by
      have hJ2 : 2 ∣ Nat.card N := by
        have := Subgroup.orderOf_dvd_natCard N hJS
        rwa [hJ] at this
      exact (Nat.Prime.dvd_iff_one_le_factorization Nat.prime_two Nat.card_pos.ne').mp hJ2
    omega
  obtain ⟨R, hR⟩ := exists_sylow_mem_normalizer_of_two (X := N) (ℓ := r) hr2 hN2
    (j := ⟨J, hJS⟩) (fun h1 => by
      have h2 : J = 1 := congrArg Subtype.val h1
      have h3 := hJ
      rw [h2, orderOf_one] at h3
      exact absurd h3 (by norm_num))
    (Subtype.ext hJJ)
  set R' := (R : Subgroup N).map N.subtype with hR'
  have hSn : (S.subgroupOf N).Normal := Subgroup.normal_in_normalizer
  have : (S.comap N.subtype).Normal := hSn
  have hSR : S ≤ R' := by
    intro x hx
    have := (hSr.comap_subtype (K := N)).le_sylow_of_normal R
    exact ⟨⟨x, Subgroup.le_normalizer hx⟩, this hx, rfl⟩
  have hR'r : IsPGroup r R' := R.isPGroup.map _
  have hJR' : J ∈ Subgroup.normalizer (R' : Set G) := by
    apply JT.mem_normalizer_of_conj_mem
    rintro _ ⟨y, hy, rfl⟩
    have := (Subgroup.mem_normalizer_iff.mp hR y).mp hy
    exact ⟨_, this, rfl⟩
  have hmax' := hmax ⟨hQS.trans hSR, hR'r, hJR'⟩
  have hQR : Nat.card Q ≤ Nat.card R' := by
    rw [hR', Subgroup.card_map_of_injective N.subtype_injective, Sylow.card_eq_multiplicity]
    obtain ⟨k, hk⟩ := hQ.exists_card_eq
    have h1 : r ^ k ∣ Nat.card N := by
      have := Subgroup.card_dvd_of_le hQN
      rwa [hk] at this
    have h2 := (Nat.Prime.pow_dvd_iff_le_factorization Fact.out Nat.card_pos.ne').mp h1
    rw [hk]
    exact Nat.pow_le_pow_right (Fact.out : r.Prime).pos h2
  have hcard := hmax' (Subgroup.card_le_of_le hSR)
  exact (Subgroup.eq_of_le_of_card_ge hSQ (hQR.trans hcard)).symm.le

end InvFacts

structure L168 (L S : Subgroup G) : Prop where
  S_le : S ≤ L
  card_S : Nat.card S = 8
  card_L : Nat.card L = 168
  L_le_N : L ≤ Subgroup.normalizer (S : Set G)
  C_le : L ⊓ Subgroup.centralizer (S : Set G) ≤ S

namespace L168

variable {L S : Subgroup G} (hL : L168 L S)
include hL

theorem mem_S_of_pow {w : G} (hw : w ∈ L) {k : ℕ} (hwk : w ^ 2 ^ k = 1) : w ∈ S := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set W := Subgroup.zpowers w with hWdef
  have hWN : W ≤ Subgroup.normalizer (S : Set G) := Subgroup.zpowers_le.mpr (hL.L_le_N hw)
  have h1 := Sec52.card_sup_mul_card_inf hWN
  have hW2 : IsPGroup 2 W := Huppert.isPGroup_zpowers hwk
  obtain ⟨a, ha⟩ := hW2.exists_card_eq
  rw [hL.card_S, ha] at h1
  have hdvd : Nat.card (W ⊔ S : Subgroup G) ∣ 2 ^ (3 + a) := by
    rw [pow_add, show (2 : ℕ) ^ 3 = 8 by norm_num, ← h1]
    exact Dvd.intro _ rfl
  obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hdvd
  have hle : W ⊔ S ≤ L := sup_le (Subgroup.zpowers_le.mpr hw) hL.S_le
  have hdvd' : Nat.card (W ⊔ S : Subgroup G) ∣ 168 := hL.card_L ▸ Subgroup.card_dvd_of_le hle
  rw [hj] at hdvd'
  have hj3 : j ≤ 3 := by
    by_contra hj3
    have h16 : 2 ^ 4 ∣ 2 ^ j := pow_dvd_pow 2 (by omega)
    have := h16.trans hdvd'
    norm_num at this
  have hcard : Nat.card (W ⊔ S : Subgroup G) ≤ Nat.card S := by
    rw [hj, hL.card_S]
    calc 2 ^ j ≤ 2 ^ 3 := Nat.pow_le_pow_right (by norm_num) hj3
      _ = 8 := by norm_num
  have heq : S = W ⊔ S := Subgroup.eq_of_le_of_card_ge le_sup_right hcard
  rw [heq]
  exact Subgroup.mem_sup_left (Subgroup.mem_zpowers w)

theorem inf_centralizer_seven {u : G} (hu : u ∈ L) (hu7 : orderOf u = 7) :
    S ⊓ Subgroup.centralizer ({u} : Set G) = ⊥ := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have hmod := card_modEq_card_inf_centralizer (ℓ := 7) (hL.L_le_N hu) (k := 1)
    (by rw [pow_one, ← hu7, pow_orderOf_eq_one])
  rw [hL.card_S] at hmod
  have hdvd : Nat.card ↥(S ⊓ Subgroup.centralizer ({u} : Set G)) ∣ 8 :=
    hL.card_S ▸ Subgroup.card_dvd_of_le inf_le_left
  have hne8 : Nat.card ↥(S ⊓ Subgroup.centralizer ({u} : Set G)) ≠ 8 := by
    intro h8
    have heq : S ⊓ Subgroup.centralizer ({u} : Set G) = S :=
      Subgroup.eq_of_le_of_card_ge inf_le_left (by rw [h8, hL.card_S])
    have huC : u ∈ Subgroup.centralizer (S : Set G) := by
      rw [Subgroup.mem_centralizer_iff]
      intro s hs
      have hs' : s ∈ S ⊓ Subgroup.centralizer ({u} : Set G) := by rw [heq]; exact hs
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp hs').2
    have huS := hL.C_le (Subgroup.mem_inf.mpr ⟨hu, huC⟩)
    have := Subgroup.orderOf_dvd_natCard S huS
    rw [hu7, hL.card_S] at this
    norm_num at this
  apply Subgroup.eq_bot_of_card_eq
  have hle : Nat.card ↥(S ⊓ Subgroup.centralizer ({u} : Set G)) ≤ 8 := Nat.le_of_dvd (by norm_num)
    hdvd
  unfold Nat.ModEq at hmod
  interval_cases h : Nat.card ↥(S ⊓ Subgroup.centralizer ({u} : Set G)) <;> simp_all

theorem not_comm {u x : G} (hu : u ∈ L) (hu7 : orderOf u = 7) (hx : x ∈ L)
    (hx3 : orderOf x = 3) : u * x ≠ x * u := by
  intro hux
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  set C := S ⊓ Subgroup.centralizer ({x} : Set G) with hCdef
  have huxC : u ∈ Subgroup.centralizer ({x} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hux
  have huN : u ∈ Subgroup.normalizer (C : Set G) :=
    Sec54.mem_normalizer_inf (hL.L_le_N hu) (Subgroup.le_normalizer huxC)
  have hmod7 := card_modEq_card_inf_centralizer (ℓ := 7) huN (k := 1)
    (by rw [pow_one, ← hu7, pow_orderOf_eq_one])
  have hbot : C ⊓ Subgroup.centralizer ({u} : Set G) = ⊥ := by
    rw [eq_bot_iff, ← hL.inf_centralizer_seven hu hu7]
    exact inf_le_inf_right _ inf_le_left
  rw [hbot, Subgroup.card_bot] at hmod7
  have hdvd : Nat.card C ∣ 8 := hL.card_S ▸ Subgroup.card_dvd_of_le inf_le_left
  have hne8 : Nat.card C ≠ 8 := by
    intro h8
    have heq : C = S := Subgroup.eq_of_le_of_card_ge inf_le_left (by rw [h8, hL.card_S])
    have hxC : x ∈ Subgroup.centralizer (S : Set G) := by
      rw [Subgroup.mem_centralizer_iff]
      intro s hs
      have hs' : s ∈ C := by rw [heq]; exact hs
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp hs').2
    have hxS := hL.C_le (Subgroup.mem_inf.mpr ⟨hx, hxC⟩)
    have := Subgroup.orderOf_dvd_natCard S hxS
    rw [hx3, hL.card_S] at this
    norm_num at this
  have hmod3 := card_modEq_card_inf_centralizer (ℓ := 3) (hL.L_le_N hx) (k := 1)
    (by rw [pow_one, ← hx3, pow_orderOf_eq_one])
  rw [hL.card_S] at hmod3
  have hle : Nat.card C ≤ 8 := Nat.le_of_dvd (by norm_num) hdvd
  unfold Nat.ModEq at hmod7 hmod3
  rw [← hCdef] at hmod3
  interval_cases h : Nat.card C <;> simp_all

theorem not_inv {l t : G} (hl : l ∈ L) (hl1 : l ≠ 1) (hl7 : l ^ 7 = 1) (ht : t ∈ L)
    (htl : t * l * t⁻¹ = l⁻¹) : False := by
  obtain ⟨w, ⟨k, hwk⟩, hwt, hwl⟩ := exists_two_pow_inv htl
  have hwL : w ∈ L := (Subgroup.zpowers_le.mpr ht) hwt
  have hwS := hL.mem_S_of_pow hwL hwk
  have h1 : w * l * w⁻¹ * l⁻¹ ∈ S := by
    rw [show w * l * w⁻¹ * l⁻¹ = w * (l * w⁻¹ * l⁻¹) by group]
    exact S.mul_mem hwS ((Subgroup.mem_normalizer_iff.mp (hL.L_le_N hl) _).mp (S.inv_mem hwS))
  rw [hwl] at h1
  have h8 : (l⁻¹ * l⁻¹) ^ 8 = 1 := by
    have := Subgroup.orderOf_dvd_natCard S h1
    rw [hL.card_S] at this
    exact orderOf_dvd_iff_pow_eq_one.mp this
  have h7 : (l⁻¹ * l⁻¹) ^ 7 = 1 := by
    rw [← pow_two, ← pow_mul, mul_comm, pow_mul, inv_pow, hl7, inv_one, one_pow]
  have h1' : l⁻¹ * l⁻¹ = 1 := by
    have := pow_gcd_eq_one.mpr ⟨h8, h7⟩
    norm_num at this
    exact this
  apply hl1
  calc l = l ^ 7 * (l⁻¹ * l⁻¹) ^ 3 := by group
    _ = 1 := by rw [hl7, h1', one_pow, one_mul]

omit [Finite G] in
theorem factorization_seven : (Nat.card L).factorization 7 = 1 := by
  rw [hL.card_L, show (168 : ℕ) = 7 * 24 by norm_num,
    Nat.factorization_mul (by norm_num) (by norm_num), Finsupp.add_apply,
    Nat.Prime.factorization_self (by norm_num),
    Nat.factorization_eq_zero_of_not_dvd (by norm_num : ¬ 7 ∣ 24)]

theorem exists_three {u : G} (hu : u ∈ L) (hu7 : orderOf u = 7) :
    ∃ ρ ∈ L, orderOf ρ = 3 ∧
      ρ ∈ Subgroup.normalizer ((Subgroup.zpowers u : Subgroup G) : Set G) ∧ ρ * u ≠ u * ρ := by
  classical
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have huL : Subgroup.zpowers u ≤ L := Subgroup.zpowers_le.mpr hu
  set Q := (Subgroup.zpowers u).subgroupOf L with hQdef
  have hQc : Nat.card Q = 7 ^ (Nat.card L).factorization 7 := by
    rw [hL.factorization_seven, pow_one, hQdef,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe huL).toEquiv, Nat.card_zpowers, hu7]
  set P : Sylow 7 L := Sylow.ofCard Q hQc with hPdef
  have hPQ : (P : Subgroup L) = Q := Sylow.coe_ofCard _ _
  have hidx : (P : Subgroup L).index = 24 := by
    have h := (P : Subgroup L).card_mul_index
    rw [Sylow.card_eq_multiplicity, hL.factorization_seven, pow_one, hL.card_L] at h
    omega
  have hn1 := card_sylow_modEq_one 7 L
  have hn2 := Sylow.card_eq_index_normalizer P
  have hn3 : Nat.card (Sylow 7 L) ∣ 24 := hidx ▸ Sylow.card_dvd_index P
  have hn8 : Nat.card (Sylow 7 L) = 8 := by
    have hle : Nat.card (Sylow 7 L) ≤ 24 := Nat.le_of_dvd (by norm_num) hn3
    have hne1 : Nat.card (Sylow 7 L) ≠ 1 := by
      intro h1
      rw [h1] at hn2
      have hNtop : Subgroup.normalizer ((P : Subgroup L) : Set L) = ⊤ :=
        Subgroup.index_eq_one.mp hn2.symm
      have huC : u ∈ Subgroup.centralizer (S : Set G) := by
        rw [Subgroup.mem_centralizer_iff]
        intro s hs
        have hsL : s ∈ L := hL.S_le hs
        have hsN : (⟨s, hsL⟩ : L) ∈ Subgroup.normalizer ((P : Subgroup L) : Set L) := by
          rw [hNtop]; exact Subgroup.mem_top _
        have hc1 : s * u * s⁻¹ * u⁻¹ ∈ Subgroup.zpowers u := by
          have h2 : (⟨s, hsL⟩ : L) * ⟨u, hu⟩ * (⟨s, hsL⟩ : L)⁻¹ ∈ (P : Subgroup L) :=
            (Subgroup.mem_normalizer_iff.mp hsN _).mp (by
              rw [hPQ]; exact Subgroup.mem_subgroupOf.mpr (Subgroup.mem_zpowers u))
          rw [hPQ, Subgroup.mem_subgroupOf] at h2
          exact Subgroup.mul_mem _ h2 (Subgroup.inv_mem _ (Subgroup.mem_zpowers u))
        have hc2 : s * u * s⁻¹ * u⁻¹ ∈ S := by
          rw [show s * u * s⁻¹ * u⁻¹ = s * (u * s⁻¹ * u⁻¹) by group]
          exact S.mul_mem hs ((Subgroup.mem_normalizer_iff.mp (hL.L_le_N hu) _).mp
            (S.inv_mem hs))
        have hbot : Subgroup.zpowers u ⊓ S = ⊥ := by
          apply inf_eq_bot_of_coprime
          rw [Nat.card_zpowers, hu7, hL.card_S]
          norm_num
        have hc3 : s * u * s⁻¹ * u⁻¹ ∈ Subgroup.zpowers u ⊓ S := Subgroup.mem_inf.mpr ⟨hc1, hc2⟩
        rw [hbot, Subgroup.mem_bot] at hc3
        calc s * u = s * u * s⁻¹ * u⁻¹ * (u * s) := by group
          _ = u * s := by rw [hc3, one_mul]
      have huS := hL.C_le (Subgroup.mem_inf.mpr ⟨hu, huC⟩)
      have := Subgroup.orderOf_dvd_natCard S huS
      rw [hu7, hL.card_S] at this
      norm_num at this
    have key : ∀ n : ℕ, n ≤ 24 → n ∣ 24 → n % 7 = 1 → n ≠ 1 → n = 8 := by decide
    exact key _ hle hn3 hn1 hne1
  set N := Subgroup.normalizer ((P : Subgroup L) : Set L) with hNdef
  have hNcard : Nat.card N = 21 := by
    have h := N.card_mul_index
    have hNidx : N.index = 8 := by
      rw [hn8] at hn2
      exact hn2.symm
    rw [hNidx, hL.card_L] at h
    omega
  obtain ⟨⟨⟨ρ, hρL⟩, hρN⟩, hρo⟩ :=
    exists_prime_orderOf_dvd_card' (G := N) 3 (by rw [hNcard]; norm_num)
  rw [Subgroup.orderOf_mk, Subgroup.orderOf_mk] at hρo
  refine ⟨ρ, hρL, hρo, ?_, fun h => hL.not_comm hu hu7 hρL hρo h.symm⟩
  apply Sec53.mem_normalizer_of_conj_le
  intro x hx
  have hxL : x ∈ L := huL hx
  have h2 : (⟨ρ, hρL⟩ : L) * ⟨x, hxL⟩ * (⟨ρ, hρL⟩ : L)⁻¹ ∈ (P : Subgroup L) :=
    (Subgroup.mem_normalizer_iff.mp hρN _).mp (by
      rw [hPQ]; exact Subgroup.mem_subgroupOf.mpr hx)
  rw [hPQ, Subgroup.mem_subgroupOf] at h2
  exact h2

theorem inf_centralizer_eq {u : G} (hu : u ∈ L) (hu7 : orderOf u = 7) :
    L ⊓ Subgroup.centralizer ({u} : Set G) = Subgroup.zpowers u := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  set C := L ⊓ Subgroup.centralizer ({u} : Set G) with hCdef
  have hle : Subgroup.zpowers u ≤ C := Subgroup.zpowers_le.mpr
    (Subgroup.mem_inf.mpr ⟨hu, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl⟩)
  have h2 : ¬ 2 ∣ Nat.card C := by
    intro h2
    obtain ⟨⟨w, hw⟩, hwo⟩ := exists_prime_orderOf_dvd_card' (G := C) 2 h2
    rw [Subgroup.orderOf_mk] at hwo
    obtain ⟨hwL, hwu⟩ := Subgroup.mem_inf.mp hw
    have hwS := hL.mem_S_of_pow hwL (k := 1) (by rw [pow_one, ← hwo, pow_orderOf_eq_one])
    have hwuC : w ∈ S ⊓ Subgroup.centralizer ({u} : Set G) := by
      refine Subgroup.mem_inf.mpr ⟨hwS, ?_⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hwu ⊢
      exact hwu
    rw [hL.inf_centralizer_seven hu hu7, Subgroup.mem_bot] at hwuC
    rw [hwuC, orderOf_one] at hwo
    norm_num at hwo
  have h3 : ¬ 3 ∣ Nat.card C := by
    intro h3
    obtain ⟨⟨x, hx⟩, hxo⟩ := exists_prime_orderOf_dvd_card' (G := C) 3 h3
    rw [Subgroup.orderOf_mk] at hxo
    obtain ⟨hxL, hxu⟩ := Subgroup.mem_inf.mp hx
    exact hL.not_comm hu hu7 hxL hxo (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxu).symm
  have hdvd : Nat.card C ∣ 168 := hL.card_L ▸ Subgroup.card_dvd_of_le inf_le_left
  have h7 : Nat.card C ∣ 7 := by
    have hc : Nat.Coprime (Nat.card C) 24 := by
      rw [show (24 : ℕ) = 2 ^ 3 * 3 by norm_num]
      exact Nat.Coprime.mul_right
        (Nat.Coprime.pow_right 3 ((Nat.coprime_comm.mp
          ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr h2))))
        (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3))
    exact hc.dvd_of_dvd_mul_left (by rw [show (24 : ℕ) * 7 = 168 by norm_num]; exact hdvd)
  have hcard : Nat.card C ≤ Nat.card (Subgroup.zpowers u) := by
    rw [Nat.card_zpowers, hu7]
    exact Nat.le_of_dvd (by norm_num) h7
  exact (Subgroup.eq_of_le_of_card_ge hle hcard).symm

end L168

end CFSG.Walter.W67.Sec64
