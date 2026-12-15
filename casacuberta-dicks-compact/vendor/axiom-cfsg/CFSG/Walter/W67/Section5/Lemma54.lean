/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section5/Lemma54.lean`.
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
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorAction
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionDenominatorNontrivial
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionOddCoreCover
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
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCandidate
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonUnipotent
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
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
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.JRFacts
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6C
public import CFSG.Walter.ReeOrder.JT.Section6E
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.PSLToWard
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.Section5.Borel54
public import CFSG.Walter.W67.Section5.Frame5
public import CFSG.Walter.W67.Section5.Lemma53
public import CFSG.Walter.W67.Section5.Real3
public import CFSG.Walter.W67.Section5.Torus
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

open scoped MatrixGroups
open CFSG.GorensteinWalter

variable {G : Type} [Group G] [Finite G]

namespace Sec54

theorem card_le_two {X : Subgroup G} {J : G} (hJX : J ∈ X) (hoJ : orderOf J = 2)
    (h : ∀ W : Subgroup G, W ≤ X → J ∈ W → IsPGroup 2 W → W ≤ Subgroup.zpowers J) :
    ∀ W : Subgroup G, W ≤ X → IsPGroup 2 W → Nat.card W ≤ 2 := by
  intro W hWX hW
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set J' : X := ⟨J, hJX⟩
  have hJ'p : IsPGroup 2 (Subgroup.zpowers J') := by
    apply IsPGroup.of_card (n := 1)
    rw [Nat.card_zpowers, Subgroup.orderOf_mk, hoJ, pow_one]
  obtain ⟨S₂, hS₂⟩ := hJ'p.exists_le_sylow
  have hS₂card : Nat.card S₂ ≤ 2 := by
    have hle := h ((S₂ : Subgroup X).map X.subtype) (Subgroup.map_subtype_le _)
      ⟨J', hS₂ (Subgroup.mem_zpowers J'), rfl⟩ (S₂.isPGroup.map _)
    have := Subgroup.card_le_of_le hle
    rwa [Subgroup.card_map_of_injective X.subtype_injective, Nat.card_zpowers, hoJ] at this
  have hW' : IsPGroup 2 (W.subgroupOf X) :=
    hW.comap_of_injective X.subtype X.subtype_injective
  obtain ⟨S₁, hS₁⟩ := hW'.exists_le_sylow
  have h1 : Nat.card S₁ = Nat.card S₂ := by
    rw [Sylow.card_eq_multiplicity, Sylow.card_eq_multiplicity]
  calc Nat.card W = Nat.card (W.subgroupOf X) :=
        (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hWX).toEquiv).symm
    _ ≤ Nat.card S₁ := Subgroup.card_le_of_le hS₁
    _ = Nat.card S₂ := h1
    _ ≤ 2 := hS₂card

theorem exists_conj {D : Subgroup G} {J x : G} (hJD : J ∈ D) (hoJ : orderOf J = 2)
    (hD : ∀ W : Subgroup G, W ≤ D → IsPGroup 2 W → Nat.card W ≤ 2)
    (hx : x * J * x⁻¹ ∈ D) : ∃ d ∈ D, d * J * d⁻¹ = x * J * x⁻¹ := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set J₁ : D := ⟨J, hJD⟩
  set J₂ : D := ⟨x * J * x⁻¹, hx⟩
  have hoJ₁ : orderOf J₁ = 2 := by rw [Subgroup.orderOf_mk, hoJ]
  have hoJ₂ : orderOf J₂ = 2 := by rw [Subgroup.orderOf_mk, orderOf_conj_mul, hoJ]
  have hS : ∀ y : D, orderOf y = 2 → ∃ S : Sylow 2 D, (S : Subgroup D) = Subgroup.zpowers y := by
    intro y hy
    have hp : IsPGroup 2 (Subgroup.zpowers y) := by
      apply IsPGroup.of_card (n := 1)
      rw [Nat.card_zpowers, hy, pow_one]
    obtain ⟨S, hSle⟩ := hp.exists_le_sylow
    refine ⟨S, ?_⟩
    symm
    apply Subgroup.eq_of_le_of_card_ge hSle
    rw [Nat.card_zpowers, hy]
    have := hD ((S : Subgroup D).map D.subtype) (Subgroup.map_subtype_le _) (S.isPGroup.map _)
    rwa [Subgroup.card_map_of_injective D.subtype_injective] at this
  obtain ⟨S₁, hS₁⟩ := hS J₁ hoJ₁
  obtain ⟨S₂, hS₂⟩ := hS J₂ hoJ₂
  obtain ⟨d, hd⟩ := MulAction.exists_smul_eq D S₁ S₂
  have hmem : d * J₁ * d⁻¹ ∈ Subgroup.zpowers J₂ := by
    rw [← hS₂, ← hd, Sylow.coe_subgroup_smul, hS₁]
    exact ⟨J₁, Subgroup.mem_zpowers J₁, rfl⟩
  rcases eq_one_or_eq_of_mem_zpowers hoJ₂ hmem with h1 | h1
  · exfalso
    have : J₁ = 1 := by
      have := congrArg (fun z => d⁻¹ * z * d) h1
      simpa [mul_assoc] using this
    rw [this, orderOf_one] at hoJ₁
    exact absurd hoJ₁ (by norm_num)
  · refine ⟨d, d.2, ?_⟩
    have := congrArg Subtype.val h1
    simpa using this

omit [Finite G] in
theorem card_sup_eq_mul {A C : Subgroup G} (hC : C ≤ Subgroup.normalizer (A : Set G))
    (h : A ⊓ C = ⊥) : Nat.card (A ⊔ C : Subgroup G) = Nat.card A * Nat.card C := by
  set AC := A ⊔ C
  have hAn : (A.subgroupOf AC).Normal := by
    rw [Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left]
    exact sup_le Subgroup.le_normalizer hC
  let π : AC →* AC ⧸ A.subgroupOf AC := QuotientGroup.mk' _
  have hbij : Function.Bijective (π.comp (Subgroup.inclusion (le_sup_right : C ≤ AC))) := by
    constructor
    · rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
      intro c hc
      rw [MonoidHom.mem_ker, MonoidHom.comp_apply] at hc
      have hk : ((Subgroup.inclusion (le_sup_right : C ≤ AC) c : AC) : G) ∈ A :=
        (QuotientGroup.eq_one_iff (N := A.subgroupOf AC) _).mp hc
      have : (c : G) ∈ A ⊓ C := Subgroup.mem_inf.mpr ⟨hk, c.2⟩
      rw [h, Subgroup.mem_bot] at this
      rw [Subgroup.mem_bot]
      exact Subtype.ext this
    · intro q
      obtain ⟨⟨y, hy⟩, rfl⟩ := QuotientGroup.mk_surjective q
      obtain ⟨a, ha, c, hc, rfl⟩ := (mem_sup_iff_of_le_normalizer hC).mp hy
      refine ⟨⟨c, hc⟩, ?_⟩
      change ((⟨c, _⟩ : AC) : AC ⧸ A.subgroupOf AC) = ((⟨a * c, hy⟩ : AC) : AC ⧸ _)
      rw [QuotientGroup.eq]
      change c⁻¹ * (a * c) ∈ A
      have := (Subgroup.mem_normalizer_iff.mp (hC (C.inv_mem hc)) a).mp ha
      simpa [mul_assoc] using this
  have h1 := Nat.card_eq_of_bijective _ hbij
  have h2 := Subgroup.card_eq_card_quotient_mul_card_subgroup (A.subgroupOf AC)
  rw [← h1, Nat.card_congr (Subgroup.subgroupOfEquivOfLe le_sup_left).toEquiv] at h2
  rw [h2, mul_comm]

theorem mem_normalizer_inf {A C : Subgroup G} {x : G} (hA : x ∈ Subgroup.normalizer (A : Set G))
    (hC : x ∈ Subgroup.normalizer (C : Set G)) :
    x ∈ Subgroup.normalizer ((A ⊓ C : Subgroup G) : Set G) := by
  apply Sec53.mem_normalizer_of_conj_le
  intro y hy
  obtain ⟨hyA, hyC⟩ := Subgroup.mem_inf.mp hy
  exact Subgroup.mem_inf.mpr ⟨(Subgroup.mem_normalizer_iff.mp hA y).mp hyA,
    (Subgroup.mem_normalizer_iff.mp hC y).mp hyC⟩

theorem mem_normalizer_centralizer {R : Subgroup G} {x : G}
    (hx : x ∈ Subgroup.normalizer (R : Set G)) :
    x ∈ Subgroup.normalizer (Subgroup.centralizer (R : Set G) : Set G) := by
  apply Sec53.mem_normalizer_of_conj_le
  intro y hy
  rw [Subgroup.mem_centralizer_iff] at hy ⊢
  intro r hr
  have hr' : x⁻¹ * r * x⁻¹⁻¹ ∈ R := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hx) r).mp hr
  have := hy _ hr'
  calc r * (x * y * x⁻¹) = x * ((x⁻¹ * r * x⁻¹⁻¹) * y) * x⁻¹ := by group
    _ = x * (y * (x⁻¹ * r * x⁻¹⁻¹)) * x⁻¹ := by rw [this]
    _ = x * y * x⁻¹ * r := by group

theorem mem_normalizer_centralizer_singleton {u x : G}
    (hx : x ∈ Subgroup.centralizer ({u} : Set G)) :
    x ∈ Subgroup.normalizer (Subgroup.centralizer ({u} : Set G) : Set G) :=
  Subgroup.centralizer_le_normalizer _ hx |> fun h => by
    apply Sec53.mem_normalizer_of_conj_le
    intro y hy
    exact Subgroup.mul_mem _ (Subgroup.mul_mem _ hx hy) (Subgroup.inv_mem _ hx)

end Sec54

open Frame5 Borel5 CFSG.ProperTwoGeneratedCore
  CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator in
theorem lemma_5_4_of
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) : S_lemma_5_4 := by
  intro G _ _ s hp f5 P hPel hP1 hJBE hirr
  set JBE := Subgroup.zpowers s.J ⊔ f5.B ⊔ s.fr.E with hJBEdef
  set NP := Subgroup.normalizer (P : Set G) with hNPdef
  have hJN : s.J ∈ NP := hJBE (Subgroup.mem_sup_left (Subgroup.mem_sup_left
    (Subgroup.mem_zpowers _)))
  have hBN : f5.B ≤ NP := fun b hb => hJBE (Subgroup.mem_sup_left (Subgroup.mem_sup_right hb))
  have hEN : s.fr.E ≤ NP := fun e he => hJBE (Subgroup.mem_sup_right he)
  have hirr' : ∀ Q : Subgroup G, Q ≤ P → s.J ∈ Subgroup.normalizer (Q : Set G) →
      f5.B ≤ Subgroup.normalizer (Q : Set G) → s.fr.E ≤ Subgroup.normalizer (Q : Set G) →
      Q = ⊥ ∨ Q = P := by
    intro Q hQP hJ hB hE
    exact hirr Q hQP (sup_le (sup_le (Subgroup.zpowers_le.mpr hJ) hB) hE)
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hP3 : IsPGroup 3 P := IsElementaryAbelian.isPGroup 3 P
  have hPab : ∀ x ∈ P, ∀ y ∈ P, x * y = y * x := fun x hx y hy =>
    congrArg Subtype.val (mul_comm' (⟨x, hx⟩ : P) ⟨y, hy⟩)
  have hPodd : Odd (Nat.card P) := by
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP3
    rw [hk]
    exact Odd.pow (by decide)
  have hP3el : ∀ y ∈ P, y ^ (3 ^ (Nat.card P).factorization 3) = 1 := by
    intro y hy
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP3
    have := pow_card_eq_one' (x := (⟨y, hy⟩ : P))
    rw [hk] at this
    rw [hk, Nat.Prime.factorization_pow Nat.prime_three, Finsupp.single_eq_same]
    exact congrArg Subtype.val this
  obtain ⟨g, hP₁g, hBg⟩ := f5.exists_std
  have hB₁ : f5.B = img s g (torus _) := hBg
  have hB₂ : f5.B = img s (g * weyl _) (torus _) := by rw [img_torus_weyl]; exact hB₁
  have hBK : f5.B ≤ s.K := f5.B_le
  have hCPN : Subgroup.centralizer (P : Set G) ≤ NP := Subgroup.centralizer_le_normalizer _
  set D := Subgroup.centralizer (P : Set G) ⊔ Subgroup.zpowers s.J with hDdef
  have hJD : s.J ∈ D := Subgroup.mem_sup_right (Subgroup.mem_zpowers _)
  have hJnC : Subgroup.zpowers s.J ≤ Subgroup.normalizer
      (Subgroup.centralizer (P : Set G) : Set G) :=
    Subgroup.zpowers_le.mpr (Sec54.mem_normalizer_centralizer hJN)
  have key : (∀ W : Subgroup G, W ≤ D → IsPGroup 2 W → Nat.card W ≤ 2) →
      (∀ x ∈ NP, x * s.J * x⁻¹ ∈ D) →
      (NP ⊓ s.K ≤ img s g (unip _ ⊔ torus _) ∨
        NP ⊓ s.K ≤ img s (g * weyl _) (unip _ ⊔ torus _)) →
      NP ≤ JBE ⊔ Subgroup.centralizer (P : Set G) := by
    intro hD hxD hNK
    have hRC : ∀ h : PSL(2, GaloisField s.p s.f), f5.B = img s h (torus _) →
        NP ⊓ s.K ≤ img s h (unip _ ⊔ torus _) →
        NP ⊓ img s h (unip _) ≤ Subgroup.centralizer (P : Set G) := by
      intro h hBh hNKh
      set R := img s h (unip _) with hRdef
      have hRK : R ≤ s.K := img_le_K h _
      have hBR : f5.B ≤ Subgroup.normalizer (R : Set G) := by
        intro b hb
        rw [hBh] at hb
        obtain ⟨t, ht, rfl⟩ := mem_img.mp hb
        apply Sec53.mem_normalizer_of_conj_le
        intro y hy
        obtain ⟨u, hu, rfl⟩ := mem_img.mp hy
        refine mem_img.mpr ⟨t * u * t⁻¹, ?_, ?_⟩
        · exact (Subgroup.mem_normalizer_iff.mp (torus_le_normalizer_unip ht) u).mp hu
        · rw [← map_inv, ← map_mul, ← map_mul]
          congr 1
          group
      set R₀ := NP ⊓ R
      have hR₀B : ∀ b ∈ f5.B, ∀ v ∈ R₀, b * v * b⁻¹ ∈ R₀ := by
        intro b hb v hv
        exact (Subgroup.mem_normalizer_iff.mp (Sec54.mem_normalizer_inf
          (Subgroup.le_normalizer (hBN hb)) (hBR hb)) v).mp hv
      rcases f5.irred hBh (V := R₀) inf_le_right hR₀B with h0 | h0
      · rw [h0]
        exact bot_le
      ·
        have hRN : R ≤ NP := fun r hr => by
          have : r ∈ R₀ := by rw [h0]; exact hr
          exact (Subgroup.mem_inf.mp this).1
        have hR3 : IsPGroup 3 R := by
          apply IsPGroup.of_card (n := s.f)
          rw [card_img, psl2UpperUnipotentSubgroup_card, GaloisField.card s.p s.f s.f_pos.ne', hp]
        obtain ⟨y, hyP, hy1, hyR⟩ := exists_fixed_ne_one hR3 hP3 hP1 hRN
        have hER : s.fr.E ≤ Subgroup.normalizer (R : Set G) := by
          intro e he
          apply Sec53.mem_normalizer_of_conj_le
          intro r hr
          have h1 : e * r * e⁻¹ ∈ NP ⊓ s.K := Subgroup.mem_inf.mpr
            ⟨(Subgroup.mem_normalizer_iff.mp (Subgroup.le_normalizer (hEN he)) r).mp (hRN hr),
              (Subgroup.mem_normalizer_iff.mp (s.fr.E_le_normalizer_K he) r).mp (hRK hr)⟩
          have hconj : (R.map (MulAut.conj e).toMonoidHom) ≤ R :=
            le_img_unip_of_isPGroup hp h (hR3.map _) (by
              rintro _ ⟨r', hr', rfl⟩
              exact hNKh (Subgroup.mem_inf.mpr
                ⟨(Subgroup.mem_normalizer_iff.mp (Subgroup.le_normalizer (hEN he)) r').mp
                  (hRN hr'),
                  (Subgroup.mem_normalizer_iff.mp (s.fr.E_le_normalizer_K he) r').mp (hRK hr')⟩))
          exact hconj ⟨r, hr, rfl⟩
        set CPR := P ⊓ Subgroup.centralizer (R : Set G)
        have hJR : s.J ∈ Subgroup.centralizer (R : Set G) := by
          rw [Subgroup.mem_centralizer_iff]
          intro r hr
          exact s.commute_J (s.K_le_H (hRK hr))
        rcases hirr' CPR inf_le_left
          (Sec54.mem_normalizer_inf hJN (Sec54.mem_normalizer_centralizer
            (Subgroup.centralizer_le_normalizer _ hJR)))
          (fun b hb => Sec54.mem_normalizer_inf (hBN hb)
            (Sec54.mem_normalizer_centralizer (hBR hb)))
          (fun e he => Sec54.mem_normalizer_inf (hEN he)
            (Sec54.mem_normalizer_centralizer (hER he))) with h1 | h1
        · exfalso
          have : y ∈ CPR := Subgroup.mem_inf.mpr ⟨hyP, by
            rw [Subgroup.mem_centralizer_iff]
            intro r hr
            have := hyR r hr
            calc r * y = r * y * r⁻¹ * r := by group
              _ = y * r := by rw [this]⟩
          rw [h1, Subgroup.mem_bot] at this
          exact hy1 this
        · intro r hr
          rw [Subgroup.mem_centralizer_iff]
          intro z hz
          have hzC : z ∈ CPR := by rw [h1]; exact hz
          exact (Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp hzC).2 r
            (Subgroup.mem_inf.mp hr).2).symm
    have hRC' : ∀ k ∈ NP ⊓ s.K, k ∈ JBE ⊔ Subgroup.centralizer (P : Set G) := by
      intro k hk
      have hcase : ∀ h : PSL(2, GaloisField s.p s.f), f5.B = img s h (torus _) →
          NP ⊓ s.K ≤ img s h (unip _ ⊔ torus _) → k ∈ JBE ⊔ Subgroup.centralizer (P : Set G) := by
        intro h hBh hNKh
        have hk' := hNKh hk
        rw [img_sup, ← hBh] at hk'
        have hBR : f5.B ≤ Subgroup.normalizer ((img s h (unip _)) : Set G) := by
          intro b hb
          rw [hBh] at hb
          obtain ⟨t, ht, rfl⟩ := mem_img.mp hb
          apply Sec53.mem_normalizer_of_conj_le
          intro y hy
          obtain ⟨u, hu, rfl⟩ := mem_img.mp hy
          refine mem_img.mpr ⟨t * u * t⁻¹, ?_, ?_⟩
          · exact (Subgroup.mem_normalizer_iff.mp (torus_le_normalizer_unip ht) u).mp hu
          · rw [← map_inv, ← map_mul, ← map_mul]
            congr 1
            group
        obtain ⟨r, hr, b, hb, rfl⟩ := (mem_sup_iff_of_le_normalizer hBR).mp hk'
        have hrN : r ∈ NP := by
          have := NP.mul_mem (Subgroup.mem_inf.mp hk).1 (NP.inv_mem (hBN hb))
          rwa [mul_inv_cancel_right] at this
        have hrC := hRC h hBh hNKh (Subgroup.mem_inf.mpr ⟨hrN, hr⟩)
        exact mul_mem (Subgroup.mem_sup_right hrC)
          (Subgroup.mem_sup_left (Subgroup.mem_sup_left (Subgroup.mem_sup_right hb)))
      rcases hNK with h1 | h1
      · exact hcase g hB₁ h1
      · exact hcase _ hB₂ h1
    intro x hx
    obtain ⟨d, hdD, hd⟩ := Sec54.exists_conj hJD s.orderOf_J hD (hxD x hx)
    obtain ⟨c, hc, j, hj, rfl⟩ := (mem_sup_iff_of_le_normalizer hJnC).mp hdD
    have hjJ : j * s.J = s.J * j := by
      obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hj
      exact (Commute.zpow_self s.J i).eq
    have hcJ : c * s.J * c⁻¹ = x * s.J * x⁻¹ := by
      rw [← hd]
      calc c * s.J * c⁻¹ = c * (j * s.J * j⁻¹) * c⁻¹ := by rw [hjJ, mul_inv_cancel_right]
        _ = c * j * s.J * (c * j)⁻¹ := by group
    set n := c⁻¹ * x
    have hnH : n ∈ s.H := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have : n * s.J * n⁻¹ = s.J := by
        simp only [n]
        calc c⁻¹ * x * s.J * (c⁻¹ * x)⁻¹ = c⁻¹ * (x * s.J * x⁻¹) * c := by group
          _ = c⁻¹ * (c * s.J * c⁻¹) * c := by rw [hcJ]
          _ = s.J := by group
      calc n * s.J = n * s.J * n⁻¹ * n := by group
        _ = s.J * n := by rw [this]
    have hnN : n ∈ NP := NP.mul_mem (NP.inv_mem (hCPN hc)) hx
    obtain ⟨j', hj', m, hm, hnjm⟩ := s.fr.exists_decomp_H_JM hnH
    have hmN : m ∈ NP := by
      have h1 : m = j'⁻¹ * n := by rw [hnjm]; group
      rw [h1]
      exact NP.mul_mem (NP.inv_mem (Subgroup.zpowers_le.mpr hJN hj')) hnN
    obtain ⟨k, hkK, e, he, rfl⟩ := (mem_sup_iff_of_le_normalizer s.fr.E_le_normalizer_K).mp hm
    have hkN : k ∈ NP := by
      have := NP.mul_mem hmN (NP.inv_mem (hEN he))
      rwa [mul_inv_cancel_right] at this
    have hk := hRC' k (Subgroup.mem_inf.mpr ⟨hkN, hkK⟩)
    have hx' : x = c * j' * k * e := by
      have : x = c * n := by simp [n]
      rw [this, hnjm]
      group
    rw [hx']
    refine mul_mem (mul_mem (mul_mem (Subgroup.mem_sup_right hc) ?_) hk) ?_
    · exact Subgroup.mem_sup_left (Subgroup.mem_sup_left (Subgroup.mem_sup_left hj'))
    · exact Subgroup.mem_sup_left (Subgroup.mem_sup_right he)
  apply le_antisymm ?_ (sup_le hJBE hCPN)
  have hBH : f5.B ≤ s.H := hBK.trans s.K_le_H
  have hEH : s.fr.E ≤ s.H := s.fr.E_le_H
  have hJH : s.J ∈ s.H := s.J_mem_H
  have hQ₀ := hirr' (P ⊓ s.H) inf_le_left
    (Sec54.mem_normalizer_inf hJN (Sec54.mem_normalizer_centralizer_singleton hJH))
    (fun b hb => Sec54.mem_normalizer_inf (hBN hb)
      (Sec54.mem_normalizer_centralizer_singleton (hBH hb)))
    (fun e he => Sec54.mem_normalizer_inf (hEN he)
      (Sec54.mem_normalizer_centralizer_singleton (hEH he)))
  rcases hQ₀ with hQ₀ | hQ₀
  ·
    have hinv : ∀ y ∈ P, s.J * y * s.J⁻¹ = y⁻¹ := by
      intro y hy
      have hyJ : s.J * y * s.J⁻¹ ∈ P := (Subgroup.mem_normalizer_iff.mp hJN y).mp hy
      set z := y * (s.J * y * s.J⁻¹)
      have hz : z ∈ P ⊓ s.H := by
        refine Subgroup.mem_inf.mpr ⟨P.mul_mem hy hyJ, ?_⟩
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        have hJinv : s.J⁻¹ = s.J := s.J_inv
        have hc := hPab y hy _ hyJ
        calc z * s.J = ((s.J * y * s.J⁻¹) * y) * s.J := by
              simp only [z]
              rw [hc]
          _ = s.J * y * s.J⁻¹ * y * s.J := by group
          _ = s.J * y * s.J * y * s.J⁻¹ := by rw [hJinv]
          _ = s.J * z := by simp only [z]; group
      rw [hQ₀, Subgroup.mem_bot] at hz
      calc s.J * y * s.J⁻¹ = y⁻¹ * z := by simp only [z]; group
        _ = y⁻¹ := by rw [hz, mul_one]
    have hB1 : ∀ W : Subgroup G, W ≤ NP → s.J ∈ W → IsPGroup 2 W →
        W ≤ Subgroup.zpowers s.J := by
      intro W hWN hJW hW w hw
      by_contra hwJ
      have hWab := s.toHyp.isMulCommutative_of_isPGroup hW
      have hwJc : Commute s.J w :=
        congrArg Subtype.val (hWab.is_comm.comm ⟨s.J, hJW⟩ ⟨w, hw⟩)
      have hww : w * w = 1 := s.fr.mul_self_of_isPGroup (hW.to_le (Subgroup.zpowers_le.mpr hw))
      have hw1 : w ≠ 1 := fun h => hwJ (h ▸ Subgroup.one_mem _)
      have how : orderOf w = 2 := by
        have hdvd : orderOf w ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hww])
        rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h | h
        · exact absurd (orderOf_eq_one_iff.mp h) hw1
        · exact h
      have hwneJ : w ≠ s.J := fun h => hwJ (h ▸ Subgroup.mem_zpowers _)
      have hVN : denominatorFourGroup s.J w ≤ Subgroup.normalizer (P : Set G) := by
        rw [denominatorFourGroup_eq]
        exact sup_le (Subgroup.zpowers_le.mpr hJN) (Subgroup.zpowers_le.mpr (hWN hw))
      have hgen := four_group_odd_centralizer_generation P s.J w s.orderOf_J how hwJc hwneJ.symm
        hPodd hVN
      apply hP1
      rw [hgen]
      have hJJ : s.J * s.J = 1 := s.J_mul_J
      have hreal : ∀ u : G, orderOf u = 2 → s.J ∈ Subgroup.centralizer ({u} : Set G) →
          P ⊓ Subgroup.centralizer ({u} : Set G) = ⊥ := by
        intro u hu hJu
        rw [eq_bot_iff]
        intro y hy
        obtain ⟨hyP, hyu⟩ := Subgroup.mem_inf.mp hy
        by_contra hy1
        exact s.no_real_three h22 hp hu hyu hJu hy1 (hP3el y hyP) hJJ (hinv y hyP)
      have hJw : (s.J * w) * (s.J * w) = 1 := by
        calc s.J * w * (s.J * w) = s.J * (w * s.J) * w := by group
          _ = s.J * (s.J * w) * w := by rw [hwJc.eq]
          _ = (s.J * s.J) * (w * w) := by group
          _ = 1 := by rw [hJJ, hww, one_mul]
      have hoJw : orderOf (s.J * w) = 2 := by
        have hdvd : orderOf (s.J * w) ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hJw])
        rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h | h
        · exfalso
          apply hwneJ
          have h1 := orderOf_eq_one_iff.mp h
          calc w = s.J⁻¹ * (s.J * w) := by group
            _ = s.J := by rw [h1, mul_one, s.J_inv]
        · exact h
      have h1 := hreal w how (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hwJc.eq)
      have h2 := hreal (s.J * w) hoJw (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (by
        calc s.J * (s.J * w) = s.J * (w * s.J) := by rw [hwJc.eq]
          _ = s.J * w * s.J := by group))
      have h0 : P ⊓ Subgroup.centralizer ({s.J} : Set G) = ⊥ := hQ₀
      rw [h0, h1, h2, sup_bot_eq, sup_bot_eq]
    have hD : ∀ W : Subgroup G, W ≤ D → IsPGroup 2 W → Nat.card W ≤ 2 := by
      intro W hWD hW
      exact Sec54.card_le_two hJN s.orderOf_J hB1 W (hWD.trans (sup_le hCPN
        (Subgroup.zpowers_le.mpr hJN))) hW
    have hxD : ∀ x ∈ NP, x * s.J * x⁻¹ ∈ D := by
      intro x hx
      have hc : x * s.J * x⁻¹ * s.J⁻¹ ∈ Subgroup.centralizer (P : Set G) := by
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        have hy' : x⁻¹ * y * x ∈ P := by
          have := (Subgroup.mem_normalizer_iff.mp (NP.inv_mem hx) y).mp hy
          simpa using this
        have h1 := hinv _ hy
        have h2 := hinv _ hy'
        have hJ' : s.J⁻¹ * y * s.J = y⁻¹ := by
          have := h1
          rw [s.J_inv] at this ⊢
          exact this
        have e1 : (x * s.J * x⁻¹ * s.J⁻¹) * y * (x * s.J * x⁻¹ * s.J⁻¹)⁻¹ = y := by
          calc (x * s.J * x⁻¹ * s.J⁻¹) * y * (x * s.J * x⁻¹ * s.J⁻¹)⁻¹
              = x * s.J * (x⁻¹ * (s.J⁻¹ * y * s.J) * x) * s.J⁻¹ * x⁻¹ := by group
            _ = x * s.J * (x⁻¹ * y * x)⁻¹ * s.J⁻¹ * x⁻¹ := by rw [hJ']; group
            _ = x * (s.J * (x⁻¹ * y * x) * s.J⁻¹)⁻¹ * x⁻¹ := by group
            _ = y := by rw [h2]; group
        calc y * (x * s.J * x⁻¹ * s.J⁻¹) = ((x * s.J * x⁻¹ * s.J⁻¹) * y *
              (x * s.J * x⁻¹ * s.J⁻¹)⁻¹) * (x * s.J * x⁻¹ * s.J⁻¹) := by rw [e1]
          _ = (x * s.J * x⁻¹ * s.J⁻¹) * y := by group
      have : x * s.J * x⁻¹ = (x * s.J * x⁻¹ * s.J⁻¹) * s.J := by group
      rw [this]
      exact mul_mem (Subgroup.mem_sup_left hc) hJD
    have hNKodd : Odd (Nat.card (NP ⊓ s.K : Subgroup G)) := by
      rw [Nat.odd_iff, ← Nat.two_dvd_ne_zero]
      intro h2
      obtain ⟨⟨m, hm⟩, hom⟩ := exists_prime_orderOf_dvd_card' (G := (NP ⊓ s.K : Subgroup G)) 2 h2
      rw [Subgroup.orderOf_mk] at hom
      obtain ⟨hmN, hmK⟩ := Subgroup.mem_inf.mp hm
      have hmJ : Commute s.J m := (s.commute_J (s.K_le_H hmK)).symm
      have hmneJ : m ≠ s.J := fun h => s.J_not_mem_K (h ▸ hmK)
      obtain ⟨-, hVcard, -⟩ := commuting_distinct_involutions_four_group s.orderOf_J hom hmJ hmneJ
      have hle := hB1 (Subgroup.zpowers s.J ⊔ Subgroup.zpowers m)
        (sup_le (Subgroup.zpowers_le.mpr hJN) (Subgroup.zpowers_le.mpr hmN))
        (Subgroup.mem_sup_left (Subgroup.mem_zpowers _))
        (IsPGroup.of_card (n := 2) (by rw [hVcard]; norm_num))
      have := Subgroup.card_le_of_le hle
      rw [hVcard, Nat.card_zpowers, s.orderOf_J] at this
      omega
    exact key hD hxD (f5.le_of_odd hp hB₁ inf_le_right
      (le_inf hBN hBK) hNKodd)
  ·
    have hPH : P ≤ s.H := fun y hy => by
      have : y ∈ P ⊓ s.H := by rw [hQ₀]; exact hy
      exact (Subgroup.mem_inf.mp this).2
    have hJC : s.J ∈ Subgroup.centralizer (P : Set G) := by
      rw [Subgroup.mem_centralizer_iff]
      intro y hy
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPH hy)
    have hPKE : P ≤ s.K ⊔ s.fr.E := fun y hy =>
      s.fr.mem_KE_of_odd (hPH hy) (Odd.of_dvd_nat hPodd (Subgroup.orderOf_dvd_natCard P hy))
    have hKN : ∀ x ∈ s.K ⊔ s.fr.E, x ∈ Subgroup.normalizer (s.K : Set G) :=
      fun x hx => sup_le Subgroup.le_normalizer s.fr.E_le_normalizer_K hx
    have hQ₁ := hirr' (P ⊓ s.K) inf_le_left
      (Sec54.mem_normalizer_inf hJN (s.H_le_normalizer hJH))
      (fun b hb => Sec54.mem_normalizer_inf (hBN hb) (Subgroup.le_normalizer (hBK hb)))
      (fun e he => Sec54.mem_normalizer_inf (hEN he) (s.fr.E_le_normalizer_K he))
    rcases hQ₁ with hQ₁ | hQ₁
    ·
      exfalso
      have hBC : ∀ b ∈ f5.B, ∀ y ∈ P, b * y = y * b := by
        intro b hb y hy
        have h1 : b * y * b⁻¹ * y⁻¹ ∈ P ⊓ s.K := by
          refine Subgroup.mem_inf.mpr ⟨P.mul_mem ((Subgroup.mem_normalizer_iff.mp (hBN hb) y).mp
            hy) (P.inv_mem hy), ?_⟩
          have : y * b⁻¹ * y⁻¹ ∈ s.K :=
            (Subgroup.mem_normalizer_iff.mp (hKN y (hPKE hy)) b⁻¹).mp (s.K.inv_mem (hBK hb))
          rw [show b * y * b⁻¹ * y⁻¹ = b * (y * b⁻¹ * y⁻¹) by group]
          exact s.K.mul_mem (hBK hb) this
        rw [hQ₁, Subgroup.mem_bot] at h1
        calc b * y = (b * y * b⁻¹ * y⁻¹) * (y * b) := by group
          _ = y * b := by rw [h1, one_mul]
      by_cases hPE : P ⊓ s.fr.E = ⊥
      ·
        have hBc := f5.card_B
        have hq := s.three_lt_q
        obtain ⟨b₀, hb₀, hb₀1⟩ := (Subgroup.bot_or_exists_ne_one f5.B).resolve_left (by
          intro h
          rw [h, Subgroup.card_bot] at hBc
          have h4 := s.q_mod_four hp
          omega)
        have := f5.B_cyclic
        obtain ⟨β, hβ⟩ := IsCyclic.exists_generator (α := f5.B)
        have hEb : s.fr.E ≤ Subgroup.normalizer (Subgroup.zpowers b₀ : Set G) := by
          intro e he
          have hpow : ∀ e ∈ s.fr.E, ∃ k : ℤ, e * b₀ * e⁻¹ = b₀ ^ k := by
            intro e he
            have heβ : e * (β : G) * e⁻¹ ∈ f5.B :=
              (Subgroup.mem_normalizer_iff.mp (f5.E_le_normalizer_B he) β).mp β.2
            obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp (hβ ⟨_, heβ⟩)
            obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp (hβ ⟨b₀, hb₀⟩)
            refine ⟨k, ?_⟩
            have hk' : (β : G) ^ k = e * (β : G) * e⁻¹ := by
              have := congrArg Subtype.val hk
              simpa using this
            have hi' : (β : G) ^ i = b₀ := by
              have := congrArg Subtype.val hi
              simpa using this
            rw [← hi', ← conj_zpow, ← hk', ← zpow_mul, ← zpow_mul, mul_comm]
          apply Sec53.mem_normalizer_of_conj_le
          intro y hy
          obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
          obtain ⟨k, hk⟩ := hpow e he
          rw [← conj_zpow, hk, ← zpow_mul]
          exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) _
        have hPb : P ≤ Subgroup.normalizer (Subgroup.zpowers b₀ : Set G) := by
          intro y hy
          apply Sec53.mem_normalizer_of_conj_le
          intro z hz
          obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
          rw [← conj_zpow, show y * b₀ * y⁻¹ = b₀ by
            rw [← hBC b₀ hb₀ y hy, mul_inv_cancel_right]]
          exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) _
        have h53 := lemma_5_3_of h22 G s hp f5 hb₀ hb₀1
        have hcard := Sec54.card_sup_eq_mul hEN hPE
        have hdvd : Nat.card (P ⊔ s.fr.E : Subgroup G) ∣
            Nat.card (Subgroup.normalizer (Subgroup.zpowers b₀ : Set G)) :=
          Subgroup.card_dvd_of_le (sup_le hPb hEb)
        rw [hcard] at hdvd
        have hNpos : Nat.card (Subgroup.normalizer (Subgroup.zpowers b₀ : Set G)) ≠ 0 :=
          Nat.card_pos.ne'
        have hfac := (Nat.factorization_le_iff_dvd (Nat.mul_ne_zero Nat.card_pos.ne'
          Nat.card_pos.ne') hNpos).mpr hdvd 3
        rw [Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne'] at hfac
        simp only [Finsupp.add_apply] at hfac
        obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP3
        have hk0 : k ≠ 0 := by
          rintro rfl
          rw [pow_zero] at hk
          exact hP1 (Subgroup.eq_bot_of_card_eq P hk)
        rw [hk, Nat.Prime.factorization_pow Nat.prime_three, Finsupp.single_eq_same] at hfac
        omega
      ·
        have hQ₂ := hirr' (P ⊓ s.fr.E) inf_le_left
          (Sec54.mem_normalizer_inf hJN (Sec53.mem_normalizer_of_conj_le fun e he => by
            rw [show s.J * e * s.J⁻¹ = e by
              rw [← CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hEH he), mul_inv_cancel_right]]
            exact he))
          (fun b hb => Sec53.mem_normalizer_of_conj_le fun y hy => by
            obtain ⟨hyP, -⟩ := Subgroup.mem_inf.mp hy
            rw [show b * y * b⁻¹ = y by rw [hBC b hb y hyP, mul_inv_cancel_right]]
            exact hy)
          (fun e he => Sec54.mem_normalizer_inf (hEN he) (Subgroup.le_normalizer he))
        have hPE' : P ≤ s.fr.E := by
          rcases hQ₂ with h | h
          · exact absurd h hPE
          · rw [← h]; exact inf_le_right
        have hP₁ : f5.P₁ = img s g (unip _) := hP₁g
        have hP₁N : P ≤ Subgroup.normalizer (f5.P₁ : Set G) :=
          hPE'.trans (fun e he => f5.B_le_normalizer (Subgroup.mem_sup_right he))
        have hP₁3 : IsPGroup 3 f5.P₁ := by
          apply IsPGroup.of_card (n := s.f)
          rw [f5.card_P₁, Hyp.q, hp]
        have hP₁1 : f5.P₁ ≠ ⊥ := by
          intro h
          have := f5.card_P₁
          rw [h, Subgroup.card_bot] at this
          have := s.three_lt_q
          omega
        obtain ⟨y, hyP₁, hy1, hyP⟩ := exists_fixed_ne_one hP3 hP₁3 hP₁1 hP₁N
        have hirr₁ := f5.irred hB₁ (V := f5.P₁ ⊓ Subgroup.centralizer (P : Set G))
          (by rw [← hP₁]; exact inf_le_left)
          (fun b hb v hv => (Subgroup.mem_normalizer_iff.mp (Sec54.mem_normalizer_inf
            (f5.B_le_normalizer (Subgroup.mem_sup_left hb))
            (Sec54.mem_normalizer_centralizer (hBN hb))) v).mp hv)
        have hP₁C : f5.P₁ ≤ Subgroup.centralizer (P : Set G) := by
          rcases hirr₁ with h | h
          · exfalso
            have : y ∈ f5.P₁ ⊓ Subgroup.centralizer (P : Set G) := Subgroup.mem_inf.mpr
              ⟨hyP₁, Subgroup.mem_centralizer_iff.mpr fun e he => by
                have := hyP e he
                calc e * y = e * y * e⁻¹ * e := by group
                  _ = y * e := by rw [this]⟩
            rw [h, Subgroup.mem_bot] at this
            exact hy1 this
          · intro z hz
            have : z ∈ f5.P₁ ⊓ Subgroup.centralizer (P : Set G) := by
              rw [h, ← hP₁]; exact hz
            exact (Subgroup.mem_inf.mp this).2
        obtain ⟨hediv, ⟨eKX⟩, -⟩ := h26i G s.toHyp s.fr hPE' hP1
        have heX : s.eX P = Nat.card P := by
          rw [Hyp.eX, s.F_eq_bot, sup_bot_eq, Subgroup.card_bot, Nat.div_one]
        rw [heX] at hediv
        set f'' := s.f / s.eX P with hf''
        have hf''eq : f'' = s.f / Nat.card P := by rw [hf'', heX]
        have hP₁KX : f5.P₁ ≤ s.KX P := le_inf f5.P₁_le hP₁C
        have hdvd : s.q ∣ Nat.card (s.KX P) := by
          rw [← f5.card_P₁]
          exact Subgroup.card_dvd_of_le hP₁KX
        have hcardP : 2 ≤ Nat.card P := by
          obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP3
          rcases k with _ | k
          · rw [pow_zero] at hk
            exact absurd (Subgroup.eq_bot_of_card_eq P hk) hP1
          · rw [hk]
            calc 2 ≤ 3 := by norm_num
              _ ≤ 3 ^ (k + 1) := Nat.le_self_pow (by omega) 3
        have hf'pos : 0 < f'' := by
          rw [hf''eq]
          exact Nat.div_pos (Nat.le_of_dvd s.f_pos hediv) (by omega)
        have hf'lt : f'' < s.f := by
          rw [hf''eq]
          exact Nat.div_lt_self s.f_pos (by omega)
        have hcardF : Nat.card (GaloisField s.p f'') = s.p ^ f'' :=
          GaloisField.card s.p f'' hf'pos.ne'
        rw [Nat.card_congr eKX.toEquiv, psl2_card_formula _ ⟨s.p, f'', Fact.out, s.odd_p,
          hf'pos, hcardF⟩, hcardF] at hdvd
        set f' := f''
        rw [Hyp.q, hp] at hdvd
        have h2 : 2 ∣ (3 ^ f') ^ 2 - 1 := by
          have : Odd ((3 ^ f') ^ 2) := Odd.pow (Odd.pow (by decide))
          obtain ⟨k, hk⟩ := this
          exact ⟨k, by omega⟩
        rw [Nat.mul_div_assoc _ h2] at hdvd
        have hcop : Nat.Coprime (3 ^ s.f) (((3 ^ f') ^ 2 - 1) / 2) := by
          apply Nat.Coprime.pow_left
          rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
          intro h3
          have h3' : 3 ∣ (3 ^ f') ^ 2 - 1 := h3.trans (Nat.div_dvd_of_dvd h2)
          have h3'' : 3 ∣ (3 ^ f') ^ 2 := by
            rw [← pow_mul]
            exact dvd_pow_self 3 (by omega)
          have hpos : 1 ≤ (3 ^ f') ^ 2 := Nat.one_le_pow _ _ (by positivity)
          have := (Nat.dvd_sub h3'' h3')
          rw [Nat.sub_sub_self hpos] at this
          norm_num at this
        have := Nat.le_of_dvd (by positivity) (hcop.dvd_of_dvd_mul_right hdvd)
        have := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 3)).mp this
        omega
    ·
      have hPK : P ≤ s.K := fun y hy => by
        have : y ∈ P ⊓ s.K := by rw [hQ₁]; exact hy
        exact (Subgroup.mem_inf.mp this).2
      have hNK := f5.normalizer_le hp hB₁ hPK hP3 hP1 hBN
      have hNK1 : ∀ m ∈ NP ⊓ s.K, m * m = 1 → m = 1 := by
        intro m hm hmm
        have hodd : ∀ h : PSL(2, GaloisField s.p s.f),
            NP ⊓ s.K ≤ img s h (unip _ ⊔ torus _) → m = 1 := by
          intro h hh
          have hmem := hh hm
          have h1 : orderOf (⟨m, hmem⟩ : img s h (unip _ ⊔ torus _)) ∣
              Nat.card (img s h (unip _ ⊔ torus _)) := orderOf_dvd_natCard _
          rw [Subgroup.orderOf_mk] at h1
          have h2 : orderOf m ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hmm])
          rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h3 | h3
          · exact orderOf_eq_one_iff.mp h3
          · rw [h3] at h1
            exact absurd (Odd.of_dvd_nat (odd_card_img_borel hp h) h1) (by decide)
        rcases hNK with h | h
        · exact hodd g h
        · exact hodd _ h
      have hDC : D = Subgroup.centralizer (P : Set G) :=
        sup_eq_left.mpr (Subgroup.zpowers_le.mpr hJC)
      have hB1 : ∀ W : Subgroup G, W ≤ D → s.J ∈ W → IsPGroup 2 W →
          W ≤ Subgroup.zpowers s.J := by
        intro W hWD hJW hW w hw
        have hWab := s.toHyp.isMulCommutative_of_isPGroup hW
        have hwJc : Commute s.J w :=
          congrArg Subtype.val (hWab.is_comm.comm ⟨s.J, hJW⟩ ⟨w, hw⟩)
        have hww : w * w = 1 := s.fr.mul_self_of_isPGroup (hW.to_le (Subgroup.zpowers_le.mpr hw))
        have hwC : w ∈ Subgroup.centralizer (P : Set G) := by rw [← hDC]; exact hWD hw
        have hwH : w ∈ s.H := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hwJc.eq.symm
        obtain ⟨j, hj, m, hm, rfl⟩ := s.fr.exists_decomp_H_JM hwH
        have hjc : ∀ y ∈ s.K ⊔ s.fr.E, j * y = y * j := fun y hy => s.fr.commute_of_mem_KE hj hy
        have hjj : j * j = 1 := by
          rcases eq_one_or_eq_of_mem_zpowers s.orderOf_J hj with rfl | rfl
          · exact mul_one 1
          · exact s.J_mul_J
        have hmm : m * m = 1 := by
          calc m * m = (j * j)⁻¹ * (j * (j * m) * m) := by group
            _ = (j * j)⁻¹ * (j * (m * j) * m) := by rw [hjc m hm]
            _ = (j * j)⁻¹ * ((j * m) * (j * m)) := by group
            _ = 1 := by rw [hww, hjj]; group
        have hmK := s.fr.mem_K_of_mem_KE_of_mul_self hm hmm
        have hmC : m ∈ Subgroup.centralizer (P : Set G) := by
          have h1 : m = j⁻¹ * (j * m) := by group
          rw [h1]
          exact mul_mem (inv_mem (Subgroup.zpowers_le.mpr hJC hj)) hwC
        rw [hNK1 m (Subgroup.mem_inf.mpr ⟨hCPN hmC, hmK⟩) hmm, mul_one]
        exact hj
      have hD : ∀ W : Subgroup G, W ≤ D → IsPGroup 2 W → Nat.card W ≤ 2 :=
        Sec54.card_le_two hJD s.orderOf_J hB1
      have hxD : ∀ x ∈ NP, x * s.J * x⁻¹ ∈ D := fun x hx => Subgroup.mem_sup_left
        ((Subgroup.mem_normalizer_iff.mp (Sec54.mem_normalizer_centralizer hx) s.J).mp hJC)
      exact key hD hxD hNK

end CFSG.Walter.W67
