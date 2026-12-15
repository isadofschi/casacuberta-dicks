/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section6/Lemma61.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.X.ConjugationFamily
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Gorenstein.Chapter8_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Cardinality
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
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section6C
public import CFSG.Walter.ReeOrder.JT.Section6D
public import CFSG.Walter.ReeOrder.JT.Section6E
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.WardLocal.Main
public import CFSG.Walter.ReeOrder.WardLocal.NP
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.JR.Ree
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.PSL2Aux
public import CFSG.Walter.W67.Section5.Lemma54
public import CFSG.Walter.W67.Section5.Prop52
public import CFSG.Walter.W67.Section6.Basic
public import CFSG.Walter.W67.Section6.Core61
public import CFSG.Walter.W67.Section6.JRSylow
public import CFSG.Walter.W67.Section6.R1512
public import CFSG.Walter.W67.Section6.Util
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

variable {G : Type} [Group G] [Finite G]

theorem gData_of_sylowData {L : Subgroup G} {hL : JRGroup L} {r : ℕ} [Fact r.Prime]
    {P C W : Subgroup L} (hD : SylowData hL r P C W)
    (hPc : Nat.card P = r ^ (Nat.card L).factorization r) (hP : P ≠ ⊥)
    {w : L} (hw : w ∈ W) {p : ℕ} (hp : hL.q = 5 → p = 5) :
    GData L (w : G) p r (P.map L.subtype) (C.map L.subtype) (W.map L.subtype) where
  C_le := Subgroup.map_subtype_le C
  W_le := Subgroup.map_subtype_le W
  P_le_C := Subgroup.map_mono hD.P_le_C
  P_card := by rw [Subgroup.card_map_of_injective L.subtype_injective]; exact hPc
  P_ne := fun h => hP ((Subgroup.map_eq_bot_iff_of_injective _ L.subtype_injective).mp h)
  C_comm := by
    rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
    exact congrArg Subtype.val (hD.C_comm a ha b hb)
  C_hall := by
    rw [show (C.map L.subtype).subgroupOf L = C from
      Subgroup.comap_map_eq_self_of_injective L.subtype_injective C,
      Subgroup.card_map_of_injective L.subtype_injective]
    exact hD.C_hall
  C_cent := by
    rintro _ ⟨c, hc, rfl⟩ hc1
    have hc1' : c ≠ 1 := fun h => hc1 (by simp [h])
    rw [← hD.C_cent c hc hc1', JT.map_centralizer_singleton_of_injective _ L.subtype_injective,
      Subgroup.range_subtype]
  CW_inf := by rw [← Subgroup.map_inf_eq _ _ _ L.subtype_injective, hD.CW_inf, Subgroup.map_bot]
  CW_sup := by
    rw [← Subgroup.map_sup, hD.CW_sup, JT.map_normalizer_of_injective _ L.subtype_injective,
      Subgroup.range_subtype]
  C_norm := by
    have h1 := JT.map_normalizer_of_injective L.subtype L.subtype_injective P
    have h2 := JT.map_normalizer_of_injective L.subtype L.subtype_injective C
    rw [Subgroup.range_subtype] at h1 h2
    rw [← h1]
    exact (Subgroup.map_mono hD.C_norm).trans (h2.le.trans inf_le_right)
  W_cyc := by
    have := hD.W_cyc
    exact isCyclic_of_surjective (L.subtype.subgroupMap W) (L.subtype.subgroupMap_surjective W)
  W_card := by
    rw [Subgroup.card_map_of_injective L.subtype_injective]
    rcases hD.W_card with h | ⟨h5, h11, h10⟩
    · exact Or.inl h
    · exact Or.inr ⟨hp h5, h11, h10⟩
  J_mem := ⟨w, hw, rfl⟩

theorem exists_sylowData
    {L : Type} [Group L] [Finite L] (hJ : JFacts) (hR : RFacts)
    (hL : JRGroup L) (hns : ¬ Group.IsSolvable L) {r : ℕ} [Fact r.Prime]
    (hr : ¬ r ∣ hL.q * (hL.q ^ 2 - 1)) {P : Subgroup L}
    (hPc : Nat.card P = r ^ (Nat.card L).factorization r) (hP : P ≠ ⊥) :
    ∃ C W : Subgroup L, SylowData hL r P C W := by
  have hq3 : 3 ≤ hL.q := by
    have hp := (Fact.out : hL.p.Prime).two_le
    have hp2 := hL.p_ne_two
    have : hL.p ≤ hL.q := Nat.le_self_pow hL.f_pos.ne' _
    omega
  by_cases h5 : hL.q = 5
  · rw [h5] at hr
    exact exists_sylowData_of_J hJ hL h5 (by norm_num at hr ⊢; exact hr) hPc hP
  · by_cases h3 : hL.q = 3
    · exact exists_sylowData_of_R3 hR hL h3 hns hr hPc hP
    · exact exists_sylowData_of_R hR hL h5 (by omega) hr hPc hP

theorem SylowData.exists_involution {L : Type} [Group L] [Finite L] {hL : JRGroup L} {r : ℕ}
    {P C W : Subgroup L} (hD : SylowData hL r P C W) : ∃ w ∈ W, orderOf w = 2 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h2 : 2 ∣ Nat.card W := by rcases hD.W_card with h | ⟨-, -, h⟩ <;> rw [h] <;> norm_num
  obtain ⟨⟨w, hw⟩, hw2⟩ := exists_prime_orderOf_dvd_card' (G := W) 2 h2
  exact ⟨w, hw, by rwa [Subgroup.orderOf_mk] at hw2⟩

variable (s : Std G)

theorem card_K'_dvd
    {X : Subgroup G} (hXE : X ≤ s.fr.E) (hX : X ≠ ⊥) {K' : Subgroup G}
    (hK' : IsJRSubgroup (s.L X) s.J K' s.p (s.f / Nat.card X)) :
    Nat.card K' ∣ s.q * (s.q ^ 2 - 1) := by
  obtain ⟨eK'⟩ := hK'.iso
  have hpos := f_div_pos s hXE hX
  have hFcard : Nat.card (GaloisField s.p (s.f / Nat.card X)) = s.p ^ (s.f / Nat.card X) :=
    GaloisField.card _ _ hpos.ne'
  rw [Nat.card_congr eK'.toEquiv, CFSG.GorensteinWalter.psl2_card_formula _
    ⟨s.p, s.f / Nat.card X, Fact.out, s.odd_p, hpos, hFcard⟩, hFcard]
  refine (Nat.div_dvd_of_dvd ?_).trans (q_mul_dvd s hXE hX)
  have hq : Odd (s.p ^ (s.f / Nat.card X)) := (s.odd_p).pow
  have : Even ((s.p ^ (s.f / Nat.card X)) ^ 2 - 1) := Nat.Odd.sub_odd hq.pow odd_one
  exact (this.mul_left _).two_dvd

theorem E_le_normalizer_K'
    {X : Subgroup G} (hXE : X ≤ s.fr.E) (hX : X ≠ ⊥) {K' : Subgroup G}
    (hK' : IsJRSubgroup (s.L X) s.J K' s.p (s.f / Nat.card X))
    (hK'X : 3 < s.p ^ (s.f / Nat.card X) → K' = s.KX X) :
    s.fr.E ≤ Subgroup.normalizer (K' : Set G) := by
  by_cases h3 : 3 < s.p ^ (s.f / Nat.card X)
  · rw [hK'X h3]
    intro e he
    exact mem_normalizer_inf (s.fr.E_le_normalizer_K he)
      (Huppert.normalizer_le_normalizer_centralizer X (E_le_normalizer s hXE he))
  · have hp3 : 3 ≤ s.p := by
      have := (Fact.out : s.p.Prime).two_le
      have := s.p_ne_two
      omega
    have hpos := f_div_pos s hXE hX
    have h1 : s.f / Nat.card X = 1 := by
      by_contra h1
      have h2 : s.p ^ 2 ≤ s.p ^ (s.f / Nat.card X) := Nat.pow_le_pow_right (by omega) (by omega)
      nlinarith
    obtain ⟨c, hc⟩ := card_dvd_f s hXE hX
    have hcX : s.f = Nat.card X := by
      rw [hc, Nat.mul_div_cancel_left _ Nat.card_pos] at h1
      rw [hc, h1, mul_one]
    have hXeq : X = s.fr.E := by
      apply Subgroup.eq_of_le_of_card_ge hXE
      rw [← hcX]
      exact Nat.le_of_dvd s.f_pos (card_dvd_f s le_rfl s.E_ne_bot)
    have hK'L : K' ≤ s.L X := hK'.K_le.trans inf_le_left
    intro e he
    apply Subgroup.centralizer_le_normalizer
    rw [Subgroup.mem_centralizer_iff]
    intro k hk
    have heX : e ∈ X := by rw [hXeq]; exact he
    exact (Subgroup.mem_centralizer_iff.mp (L_le_centralizer s hXE hX (hK'L hk)) e heX).symm

theorem exists_data
    (h41 : S_prop_4_1) (h56 : S_prop_5_6) (hJ : JFacts) (hR : RFacts)
    {r : ℕ} [Fact r.Prime] (hrσ : r ∈ s.fr.σ) {X : Subgroup G} (hXE : X ≤ s.fr.E) (hX : X ≠ ⊥)
    (hns : ¬ Group.IsSolvable (Subgroup.normalizer (X : Set G)))
    (hrL : r ∣ Nat.card (s.L X)) :
    ∃ P C W : Subgroup G, GData (s.L X) s.J s.p r P C W ∧
      s.fr.E ≤ Subgroup.normalizer (P : Set G) ∧ s.fr.E ≤ Subgroup.centralizer (W : Set G) := by
  obtain ⟨K', hK', hK'X, hL, hLp, hLf, hLJ, -⟩ := exists_jrGroup s hXE hX
  have hq := jrGroup_q s hL hLp hLf
  have hnsL : ¬ Group.IsSolvable (s.L X) := by
    intro hsol
    apply hns
    rw [normalizer_eq s hXE hX]
    exact isSolvable_sup_of_comm (E_le_normalizer_L s hXE hX) (E_comm s) hsol
  have hrq : ¬ r ∣ hL.q * (hL.q ^ 2 - 1) := by
    rw [hq]
    exact fun h => not_dvd_q_mul s h41 h56 hJ hR hrσ (h.trans (q_mul_dvd s hXE hX))
  have hp5 : hL.q = 5 → s.p = 5 := by
    intro h5
    rw [hq] at h5
    have hdvd : s.p ∣ 5 := h5 ▸ dvd_pow_self s.p (f_div_pos s hXE hX).ne'
    exact (Nat.prime_dvd_prime_iff_eq Fact.out (by norm_num)).mp hdvd
  obtain ⟨Q⟩ := (inferInstance : Nonempty (Sylow r (s.L X)))
  have hQc : Nat.card (Q : Subgroup (s.L X)) = r ^ (Nat.card (s.L X)).factorization r :=
    Sylow.card_eq_multiplicity Q
  have hQ : (Q : Subgroup (s.L X)) ≠ ⊥ := by
    intro h
    have hk := (Fact.out : r.Prime).factorization_pos_of_dvd Nat.card_pos.ne' hrL
    rw [h, Subgroup.card_bot] at hQc
    have := Nat.one_lt_pow hk.ne' (Fact.out : r.Prime).one_lt
    omega
  obtain ⟨C₀, W₀, hD₀⟩ := exists_sylowData hJ hR hL hnsL hrq hQc hQ
  obtain ⟨w, hwW, hw2⟩ := hD₀.exists_involution
  obtain ⟨ℓ, hℓ⟩ : ∃ ℓ : s.L X, ℓ * w * ℓ⁻¹ = hL.J := by
    have hconj : IsConj w hL.J := by
      by_cases h5 : hL.q = 5
      · exact (hJ _ hL h5).1.2.2 w hL.J hw2 hL.orderOf_J
      · exact (hR _ hL h5).2.1.2 w hL.J hw2 hL.orderOf_J
    exact isConj_iff.mp hconj
  have hD₁ := (gData_of_sylowData hD₀ hQc hQ hwW hp5).cj ℓ.2
  have hJeq : (ℓ : G) * (w : G) * (ℓ : G)⁻¹ = s.J := by
    rw [← hLJ, ← hℓ]
    rfl
  rw [hJeq] at hD₁
  have hK'L : K' ≤ s.L X := hK'.K_le.trans inf_le_left
  have hK'J : K' ≤ Subgroup.centralizer ({s.J} : Set G) := hK'.K_le.trans inf_le_right
  have hcopK : Nat.Coprime (Nat.card K') (Nat.card s.fr.E) :=
    Nat.Coprime.coprime_dvd_left (card_K'_dvd s hXE hX hK') (coprime_q_mul_E s h41 h56 hJ hR)
  have hcopW : Nat.Coprime (Nat.card (Sec6.cj (ℓ : G) (W₀.map (s.L X).subtype)))
      (Nat.card s.fr.E) := by
    have hEodd : Odd (Nat.card s.fr.E) := s.fr.odd_card_E
    have h3 := not_three_dvd_card_E s h41 h56 hJ hR
    rcases hD₁.W_card with h | ⟨hp5', -, h⟩
    · rw [h, show (6 : ℕ) = 2 * 3 from rfl]
      exact Nat.coprime_mul_iff_left.mpr ⟨Nat.coprime_two_left.mpr hEodd,
        (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3⟩
    · rw [h, show (10 : ℕ) = 2 * 5 from rfl]
      exact Nat.coprime_mul_iff_left.mpr ⟨Nat.coprime_two_left.mpr hEodd,
        (Nat.Prime.coprime_iff_not_dvd (by norm_num)).mpr (prop_5_2' s hJ hR hp5')⟩
  obtain ⟨k, hkK, hEP, hEW⟩ := exists_adjust (E_le_normalizer_L s hXE hX)
    (L_inf_E s h41 h56 hJ hR hXE hX) s.orderOf_J s.fr.E_le_H hK'.centralizer_eq hK'J
    hK'.J_not_mem (E_le_normalizer_K' s hXE hX hK' hK'X) hcopK hcopW hD₁
  have hD₂ := hD₁.cj ((s.L X).inv_mem (hK'L hkK))
  have hJk : k⁻¹ * s.J * k⁻¹⁻¹ = s.J := by
    have hc := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hK'J hkK)
    rw [inv_inv]
    calc k⁻¹ * s.J * k = k⁻¹ * (k * s.J) := by rw [mul_assoc, hc]
      _ = s.J := by group
  rw [hJk] at hD₂
  refine ⟨_, _, _, hD₂, hEP, fun e he => ?_⟩
  exact mem_centralizer_of_odd_of_cyclic hD₂.W_cyc hD₂.totient_dvd (hEW he)
    (odd_orderOf_of_mem_oddPart he)

theorem conclusion_b {L E P₀ P₁ C W : Subgroup G} {J : G} {p r : ℕ}
    (hEL : E ≤ Subgroup.normalizer (L : Set G)) (hLE : L ⊓ E = ⊥)
    (hEc : ∀ a ∈ E, ∀ b ∈ E, a * b = b * a) (hJ : orderOf J = 2) (hEodd : Odd (Nat.card E))
    (hP₀E : P₀ ≤ E) (hEP₁ : E ≤ Subgroup.normalizer (P₁ : Set G)) (hPL : (P₀ ⊔ P₁) ⊓ L = P₁)
    (hD : GData L J p r P₁ C W) (hEW : E ≤ Subgroup.centralizer (W : Set G)) :
    (Nat.card ↥(Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) ⊓ (L ⊔ E))).factorization
        2 = 1 ∧
      ∃ C D : Subgroup G, C ≤ L ∧ IsMulCommutative C ∧
        Nat.Coprime (Nat.card C) (C.subgroupOf L).index ∧ (P₀ ⊔ P₁) ⊓ L ≤ C ∧
        D ≤ Subgroup.centralizer ((Subgroup.zpowers J ⊔ E : Subgroup G) : Set G) ∧
        (Nat.card D = 3 ∨ (p = 5 ∧ r = 11 ∧ Nat.card D = 5)) ∧
        Subgroup.normalizer (((P₀ ⊔ P₁) ⊓ L : Subgroup G) : Set G) ⊓ (L ⊔ E) =
          C ⊔ Subgroup.zpowers J ⊔ D ⊔ E ∧
        Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) ⊓ (L ⊔ E) =
          (C ⊓ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G)) ⊔ Subgroup.zpowers J ⊔ D ⊔
            E := by
  have hJW := hD.J_mem
  have hWcomm := comm_of_isCyclic hD.W_cyc
  obtain ⟨w, hw⟩ := (Subgroup.isCyclic_iff_exists_zpowers_eq_top W).mp hD.W_cyc
  have hoW : orderOf w = Nat.card W := by rw [← hw, Nat.card_zpowers]
  have h2W := hD.two_dvd_card_W
  have hDcard : Nat.card (Subgroup.zpowers (w ^ 2)) = Nat.card W / 2 := by
    rw [Nat.card_zpowers, orderOf_pow_of_dvd (by norm_num) (hoW ▸ h2W), hoW]
  have hDW : Subgroup.zpowers (w ^ 2) ≤ W := by
    rw [Subgroup.zpowers_le, ← hw]
    exact Subgroup.pow_mem _ (Subgroup.mem_zpowers w) 2
  have hJD : Subgroup.zpowers J ⊔ Subgroup.zpowers (w ^ 2) = W := by
    apply Subgroup.eq_of_le_of_card_ge (sup_le (Subgroup.zpowers_le.mpr hJW) hDW)
    have hDN : Subgroup.zpowers (w ^ 2) ≤
        Subgroup.normalizer ((Subgroup.zpowers J : Subgroup G) : Set G) := fun d hd =>
      Subgroup.centralizer_le_normalizer _ (Subgroup.mem_centralizer_iff.mpr fun y hy =>
        hWcomm y (Subgroup.zpowers_le.mpr hJW hy) d (hDW hd))
    have hcop : Nat.Coprime (Nat.card (Subgroup.zpowers J))
        (Nat.card (Subgroup.zpowers (w ^ 2))) := by
      rw [Nat.card_zpowers, hJ, hDcard]
      rcases hD.W_card with h | ⟨-, -, h⟩ <;> rw [h] <;> decide
    rw [card_sup_of_inf_eq_bot hDN (inf_eq_bot_of_coprime hcop), Nat.card_zpowers, hJ, hDcard]
    omega
  have hWP₀ : W ≤ Subgroup.normalizer (P₀ : Set G) := fun x hx =>
    Subgroup.centralizer_le_normalizer _ (Subgroup.mem_centralizer_iff.mpr fun a ha =>
      (Subgroup.mem_centralizer_iff.mp (hEW (hP₀E ha)) x hx).symm)
  have hEP₀ : E ≤ Subgroup.normalizer (P₀ : Set G) := fun e he =>
    Subgroup.centralizer_le_normalizer _ (Subgroup.mem_centralizer_iff.mpr fun a ha =>
      hEc a (hP₀E ha) e he)
  have hWNP : W ≤ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) := fun x hx =>
    mem_normalizer_sup (hWP₀ hx) (Subgroup.mem_inf.mp (hD.W_le_N hx)).2
  have hENP : E ≤ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) := fun e he =>
    mem_normalizer_sup (hEP₀ he) (hEP₁ he)
  have hNPL : Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) ⊓ L ≤
      Subgroup.normalizer (P₁ : Set G) := fun g hg => by
    have := mem_normalizer_inf (Subgroup.mem_inf.mp hg).1
      (Subgroup.le_normalizer (Subgroup.mem_inf.mp hg).2)
    rwa [hPL] at this
  have h2 : Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) ⊓ L =
      (C ⊓ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G)) ⊔ W := by
    have e : Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) ⊓ L =
        Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) ⊓ (C ⊔ W) := by
      apply le_antisymm
      · intro g hg
        refine Subgroup.mem_inf.mpr ⟨(Subgroup.mem_inf.mp hg).1, ?_⟩
        rw [hD.CW_sup]
        exact Subgroup.mem_inf.mpr ⟨(Subgroup.mem_inf.mp hg).2, hNPL hg⟩
      · exact inf_le_inf_left _ (hD.CW_sup ▸ inf_le_left)
    rw [e, inf_sup_of_le hWNP (hD.W_le_N.trans hD.C_norm), inf_comm]
  refine ⟨?_, C, Subgroup.zpowers (w ^ 2), hD.C_le, ⟨⟨fun a b => Subtype.ext
    (hD.C_comm a a.2 b b.2)⟩⟩, hD.C_hall, (le_of_eq hPL).trans hD.P_le_C, ?_, ?_, ?_, ?_⟩
  ·
    have hA1 : W ≤ Subgroup.normalizer
        ((C ⊓ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) : Subgroup G) : Set G) :=
      fun x hx => mem_normalizer_inf (hD.C_norm (hD.W_le_N hx))
        (Subgroup.le_normalizer (hWNP hx))
    have hA2 : C ⊓ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) ⊓ W = ⊥ :=
      eq_bot_iff.mpr ((inf_le_inf_right W inf_le_left).trans hD.CW_inf.le)
    have hB1 : E ≤ Subgroup.normalizer
        (((C ⊓ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G)) ⊔ W : Subgroup G) :
          Set G) := by
      rw [← h2]
      exact fun e he => mem_normalizer_inf (Subgroup.le_normalizer (hENP he)) (hEL he)
    have hB2 : ((C ⊓ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G)) ⊔ W) ⊓ E = ⊥ := by
      rw [← h2]
      exact eq_bot_iff.mpr ((inf_le_inf_right E inf_le_right).trans hLE.le)
    rw [inf_sup_of_le hENP hEL, h2, card_sup_of_inf_eq_bot hB1 hB2,
      card_sup_of_inf_eq_bot hA1 hA2]
    have ha : Odd (Nat.card ↥(C ⊓ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G))) :=
      hD.odd_card_C.of_dvd_nat (Subgroup.card_dvd_of_le inf_le_left)
    obtain ⟨m, hm, hWm⟩ : ∃ m, Odd m ∧ Nat.card W = 2 * m := by
      rcases hD.W_card with h | ⟨-, -, h⟩
      · exact ⟨3, by decide, h⟩
      · exact ⟨5, by decide, h⟩
    have hodd := (ha.mul hm).mul hEodd
    rw [hWm, show ∀ a b : ℕ, a * (2 * m) * b = 2 * (a * m * b) from fun a b => by ring,
      Nat.factorization_mul two_ne_zero hodd.pos.ne', Finsupp.add_apply,
      Nat.Prime.factorization_self Nat.prime_two,
      Nat.factorization_eq_zero_of_not_dvd hodd.not_two_dvd_nat]
  ·
    rw [Subgroup.le_centralizer_iff]
    apply sup_le
    · rw [Subgroup.zpowers_le]
      exact Subgroup.mem_centralizer_iff.mpr fun d hd => hWcomm d (hDW hd) J hJW
    · exact hEW.trans (Subgroup.centralizer_le (SetLike.coe_subset_coe.mpr hDW))
  · rw [hDcard]
    rcases hD.W_card with h | ⟨h5, h11, h⟩
    · exact Or.inl (by rw [h])
    · exact Or.inr ⟨h5, h11, by rw [h]⟩
  ·
    rw [hPL, inf_sup_of_le hEP₁ hEL, sup_assoc C, hJD, hD.CW_sup, inf_comm]
  ·
    rw [inf_sup_of_le hENP hEL, h2, sup_assoc (C ⊓ _) (Subgroup.zpowers J), hJD]

theorem exists_sylow
    (h41 : S_prop_4_1) (h56 : S_prop_5_6) (hJ : JFacts) (hR : RFacts)
    {r : ℕ} [Fact r.Prime] (hrσ : r ∈ s.fr.σ) {X : Subgroup G} (hXE : X ≤ s.fr.E) (hX : X ≠ ⊥)
    (hns : ¬ Group.IsSolvable (Subgroup.normalizer (X : Set G))) :
    ∃ P₀ P₁ : Subgroup G, P₀ ≤ s.fr.E ∧ Nat.card P₀ = r ^ (Nat.card s.fr.E).factorization r ∧
      P₁ ≤ s.L X ∧ Nat.card P₁ = r ^ (Nat.card (s.L X)).factorization r ∧
      s.fr.E ≤ Subgroup.normalizer (P₁ : Set G) ∧
      (P₁ ≠ ⊥ → ∃ C W : Subgroup G, GData (s.L X) s.J s.p r P₁ C W ∧
        s.fr.E ≤ Subgroup.centralizer (W : Set G)) := by
  obtain ⟨P₁, hP₁L, hP₁c, hEP₁, hdata⟩ : ∃ P₁ : Subgroup G, P₁ ≤ s.L X ∧
      Nat.card P₁ = r ^ (Nat.card (s.L X)).factorization r ∧
      s.fr.E ≤ Subgroup.normalizer (P₁ : Set G) ∧
      (P₁ ≠ ⊥ → ∃ C W : Subgroup G, GData (s.L X) s.J s.p r P₁ C W ∧
        s.fr.E ≤ Subgroup.centralizer (W : Set G)) := by
    by_cases hrL : r ∣ Nat.card (s.L X)
    · obtain ⟨P₁, C, W, hD, hEP, hEW⟩ := exists_data s h41 h56 hJ hR hrσ hXE hX hns hrL
      exact ⟨P₁, hD.P_le, hD.P_card, hEP, fun _ => ⟨C, W, hD, hEW⟩⟩
    · refine ⟨⊥, bot_le, ?_, ?_, fun h => absurd rfl h⟩
      · rw [Subgroup.card_bot, Nat.factorization_eq_zero_of_not_dvd hrL, pow_zero]
      · rw [Subgroup.normalizer_eq_top]
        exact le_top
  obtain ⟨Q₀⟩ := (inferInstance : Nonempty (Sylow r s.fr.E))
  refine ⟨(Q₀ : Subgroup s.fr.E).map s.fr.E.subtype, P₁, Subgroup.map_subtype_le _, ?_, hP₁L,
    hP₁c, hEP₁, hdata⟩
  rw [Subgroup.card_map_of_injective s.fr.E.subtype_injective, Sylow.card_eq_multiplicity]

theorem exists_P
    (h41 : S_prop_4_1) (h56 : S_prop_5_6) (hJ : JFacts) (hR : RFacts)
    {r : ℕ} [Fact r.Prime] (hrσ : r ∈ s.fr.σ) {X : Subgroup G} (hXE : X ≤ s.fr.E) (hX : X ≠ ⊥)
    (hns : ¬ Group.IsSolvable (Subgroup.normalizer (X : Set G))) :
    ∃ P₀ P₁ : Subgroup G, P₀ ≤ s.fr.E ∧ Nat.card P₀ = r ^ (Nat.card s.fr.E).factorization r ∧
      P₁ ≤ s.L X ∧ Nat.card P₁ = r ^ (Nat.card (s.L X)).factorization r ∧
      s.fr.E ≤ Subgroup.normalizer (P₁ : Set G) ∧
      (P₁ ≠ ⊥ → ∃ C W : Subgroup G, GData (s.L X) s.J s.p r P₁ C W ∧
        s.fr.E ≤ Subgroup.centralizer (W : Set G)) ∧
      (P₀ ⊔ P₁) ⊓ s.fr.E = P₀ ∧ (P₀ ⊔ P₁) ⊓ s.L X = P₁ ∧
      (P₀ ⊔ P₁) ⊓ Subgroup.centralizer ({s.J} : Set G) = P₀ ∧
      Nat.card ↥(P₀ ⊔ P₁) = r ^ (Nat.card (Subgroup.normalizer (X : Set G))).factorization r := by
  obtain ⟨P₀, P₁, hP₀E, hP₀c, hP₁L, hP₁c, hEP₁, hdata⟩ :=
    exists_sylow s h41 h56 hJ hR hrσ hXE hX hns
  have hrp : r.Prime := Fact.out
  have hLE := L_inf_E s h41 h56 hJ hR hXE hX
  have hEJ : s.fr.E ≤ Subgroup.centralizer ({s.J} : Set G) := s.fr.E_le_H
  have hrodd : Odd r := s.fr.odd_card_E.of_dvd_nat ((mem_sigma_iff s).mp hrσ).2
  obtain ⟨K', hK', -, -⟩ := exists_jrGroup s hXE hX
  have hrK' : ¬ r ∣ Nat.card K' := fun h =>
    not_dvd_q_mul s h41 h56 hJ hR hrσ (h.trans (card_K'_dvd s hXE hX hK'))
  have hP₀N : P₀ ≤ Subgroup.normalizer (P₁ : Set G) := hP₀E.trans hEP₁
  have hmem : ∀ x ∈ P₀ ⊔ P₁, ∃ b ∈ P₁, ∃ a ∈ P₀, b * a = x := fun x hx =>
    (mem_sup_iff_of_le_normalizer hP₀N).mp (by rwa [sup_comm] at hx)
  have hPE : (P₀ ⊔ P₁) ⊓ s.fr.E = P₀ := by
    apply le_antisymm _ (le_inf le_sup_left hP₀E)
    intro x hx
    obtain ⟨hxP, hxE⟩ := Subgroup.mem_inf.mp hx
    obtain ⟨b, hb, a, ha, rfl⟩ := hmem x hxP
    have hbE : b ∈ s.fr.E := by
      have e : b = b * a * a⁻¹ := by group
      rw [e]
      exact s.fr.E.mul_mem hxE (s.fr.E.inv_mem (hP₀E ha))
    have hb1 : b = 1 := by
      have := Subgroup.mem_inf.mpr ⟨hP₁L hb, hbE⟩
      rwa [hLE, Subgroup.mem_bot] at this
    rw [hb1, one_mul]
    exact ha
  have hPL : (P₀ ⊔ P₁) ⊓ s.L X = P₁ := by
    apply le_antisymm _ (le_inf le_sup_right hP₁L)
    intro x hx
    obtain ⟨hxP, hxL⟩ := Subgroup.mem_inf.mp hx
    obtain ⟨b, hb, a, ha, rfl⟩ := hmem x hxP
    have haL : a ∈ s.L X := by
      have e : a = b⁻¹ * (b * a) := by group
      rw [e]
      exact (s.L X).mul_mem ((s.L X).inv_mem (hP₁L hb)) hxL
    have ha1 : a = 1 := by
      have := Subgroup.mem_inf.mpr ⟨haL, hP₀E ha⟩
      rwa [hLE, Subgroup.mem_bot] at this
    rw [ha1, mul_one]
    exact hb
  have hPJ : (P₀ ⊔ P₁) ⊓ Subgroup.centralizer ({s.J} : Set G) = P₀ := by
    apply le_antisymm _ (le_inf le_sup_left (hP₀E.trans hEJ))
    intro x hx
    obtain ⟨hxP, hxJ⟩ := Subgroup.mem_inf.mp hx
    obtain ⟨b, hb, a, ha, rfl⟩ := hmem x hxP
    have hbJ : b ∈ Subgroup.centralizer ({s.J} : Set G) := by
      have e : b = b * a * a⁻¹ := by group
      rw [e]
      exact Subgroup.mul_mem _ hxJ (Subgroup.inv_mem _ (hEJ (hP₀E ha)))
    have hbo : orderOf b ∣ r ^ (Nat.card (s.L X)).factorization r :=
      hP₁c ▸ Subgroup.orderOf_dvd_natCard P₁ hb
    have hbK : b ∈ K' := mem_of_odd_of_mem_zpowers_sup' s.orderOf_J
      (hK'.K_le.trans inf_le_right) hK'.J_not_mem
      (hK'.centralizer_eq ▸ Subgroup.mem_inf.mpr ⟨hP₁L hb, hbJ⟩)
      ((hrodd.pow).of_dvd_nat hbo)
    have hb1 : b = 1 := by
      have hcop : Nat.Coprime (r ^ (Nat.card (s.L X)).factorization r) (Nat.card K') :=
        Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hrp).mpr hrK')
      exact orderOf_eq_one_iff.mp (Nat.Coprime.eq_one_of_dvd
        (Nat.Coprime.coprime_dvd_left hbo hcop) (Subgroup.orderOf_dvd_natCard K' hbK))
    rw [hb1, one_mul]
    exact ha
  have hPcard : Nat.card ↥(P₀ ⊔ P₁) =
      r ^ (Nat.card (Subgroup.normalizer (X : Set G))).factorization r := by
    have hP₁P₀ : P₁ ⊓ P₀ = ⊥ := eq_bot_iff.mpr ((inf_le_inf hP₁L hP₀E).trans hLE.le)
    rw [sup_comm, card_sup_of_inf_eq_bot hP₀N hP₁P₀, hP₀c, hP₁c, ← pow_add,
      card_normalizer s h41 h56 hJ hR hXE hX,
      Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne', Finsupp.add_apply, add_comm]
  exact ⟨P₀, P₁, hP₀E, hP₀c, hP₁L, hP₁c, hEP₁, hdata, hPE, hPL, hPJ, hPcard⟩

end Sec6

open Sec6

theorem lemma_6_1_of
    (h41 : S_prop_4_1) (h56 : S_prop_5_6) :
    ∀ (G : Type) [Group G] [Finite G] (s : Std G), JFacts → RFacts → ∀ {r : ℕ} [Fact r.Prime],
      r ∈ s.fr.σ → ∀ {X : Subgroup G}, X ≤ s.fr.E → X ≠ ⊥ →
      ¬ Group.IsSolvable (Subgroup.normalizer (X : Set G)) →
      ∃ P : Subgroup G, P ≤ Subgroup.normalizer (X : Set G) ∧ IsPGroup r P ∧
        (Nat.card P).factorization r =
          (Nat.card (Subgroup.normalizer (X : Set G))).factorization r ∧
        P ⊓ Subgroup.centralizer ({s.J} : Set G) = P ⊓ s.fr.E ∧
        P ⊓ Subgroup.centralizer ((s.fr.S : Subgroup G) : Set G) = P ⊓ s.fr.E ∧
        P = (P ⊓ s.fr.E) ⊔ (P ⊓ s.L X) ∧
        (P ⊓ s.L X ≠ ⊥ →
          (Nat.card ↥(Subgroup.normalizer (P : Set G) ⊓
            Subgroup.normalizer (X : Set G))).factorization 2 = 1 ∧
          ∃ C D : Subgroup G, C ≤ s.L X ∧ IsMulCommutative C ∧
          Nat.Coprime (Nat.card C) (C.subgroupOf (s.L X)).index ∧ P ⊓ s.L X ≤ C ∧
          D ≤ Subgroup.centralizer ((Subgroup.zpowers s.J ⊔ s.fr.E : Subgroup G) : Set G) ∧
          (Nat.card D = 3 ∨ (s.p = 5 ∧ r = 11 ∧ Nat.card D = 5)) ∧
          Subgroup.normalizer ((P ⊓ s.L X : Subgroup G) : Set G) ⊓ Subgroup.normalizer (X : Set G) =
            C ⊔ Subgroup.zpowers s.J ⊔ D ⊔ s.fr.E ∧
          Subgroup.normalizer (P : Set G) ⊓ Subgroup.normalizer (X : Set G) =
            (C ⊓ Subgroup.normalizer (P : Set G)) ⊔ Subgroup.zpowers s.J ⊔ D ⊔ s.fr.E) := by
  intro G _ _ s hJ hR r _ hrσ X hXE hX hns
  obtain ⟨P₀, P₁, hP₀E, -, hP₁L, -, hEP₁, hdata, hPE, hPL, hPJ, hPcard⟩ :=
    exists_P s h41 h56 hJ hR hrσ hXE hX hns
  have hrp : r.Prime := Fact.out
  have hM := normalizer_eq s hXE hX
  have hLE := L_inf_E s h41 h56 hJ hR hXE hX
  have hEL := E_le_normalizer_L s hXE hX
  refine ⟨P₀ ⊔ P₁, ?_, IsPGroup.of_card hPcard, ?_, by rw [hPJ, hPE], ?_, ?_, fun hne => ?_⟩
  · rw [hM]
    exact sup_le (hP₀E.trans le_sup_right) (hP₁L.trans le_sup_left)
  · rw [hPcard, Nat.Prime.factorization_pow hrp, Finsupp.single_eq_same]
  · apply le_antisymm
    · calc (P₀ ⊔ P₁) ⊓ Subgroup.centralizer ((s.fr.S : Subgroup G) : Set G)
          ≤ (P₀ ⊔ P₁) ⊓ Subgroup.centralizer ({s.J} : Set G) := inf_le_inf_left _
            (Subgroup.centralizer_le (Set.singleton_subset_iff.mpr s.fr.J_mem))
        _ = (P₀ ⊔ P₁) ⊓ s.fr.E := hPJ.trans hPE.symm
    · exact inf_le_inf_left _ s.fr.E_le_CS
  · rw [hPE, hPL]
  · rw [hPL] at hne
    obtain ⟨C, W, hD, hEW⟩ := hdata hne
    rw [hM]
    exact conclusion_b hEL hLE (E_comm s) s.orderOf_J s.fr.odd_card_E hP₀E hEP₁ hPL hD hEW

end CFSG.Walter.W67
