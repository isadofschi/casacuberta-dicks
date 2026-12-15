/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section5/P56AbQ0.lean`.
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
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.BaerTrick
public import CFSG.LocalAnalysis.RankThreeCoreUniqueness.PrimeComplementCore
public import CFSG.LocalAnalysis.RankTwoShapes.AlperinFusion
public import CFSG.LocalAnalysis.SectionRank.Ccomm.ElementaryAut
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma3_4
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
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
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6C
public import CFSG.Walter.ReeOrder.JT.Section6E
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.Section5.Lemma53
public import CFSG.Walter.W67.Section5.Lemma54
public import CFSG.Walter.W67.Section5.P56AbBar
public import CFSG.Walter.W67.Section5.P56AbBasic
public import CFSG.Walter.W67.Section5.P56AbCore
public import CFSG.Walter.W67.Section5.P56AbInterface
public import CFSG.Walter.W67.Section5.P56AbStab
public import CFSG.Walter.W67.Section5.P56AbZsig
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

open P56Ab

namespace P56AbData

variable {G : Type} [Group G] [Finite G] (d : P56AbData G)

theorem exists_zsigmondy : ∃ v : ℕ, v.Prime ∧ orderOf (3 : ZMod v) = d.n :=
  exists_orderOf_three_eq (by have := d.three_le_n; omega) d.odd_n

theorem B_comm {a b : G} (ha : a ∈ d.B) (hb : b ∈ d.B) : a * b = b * a := by
  have := d.B_cyclic
  let _ : CommGroup d.B := IsCyclic.commGroup
  exact congrArg Subtype.val (mul_comm (⟨a, ha⟩ : d.B) ⟨b, hb⟩)

section zsig

variable {v : ℕ}

theorem v_dvd_iff (hvn : orderOf (3 : ZMod v) = d.n) (k : ℕ) : v ∣ 3 ^ k - 1 ↔ d.n ∣ k :=
  dvd_three_pow_sub_one_iff_of_orderOf hvn k

theorem v_ne_two [hv : Fact v.Prime] (hvn : orderOf (3 : ZMod v) = d.n) : v ≠ 2 := by
  rintro rfl
  have h31 : (3 : ZMod 2) = 1 := rfl
  rw [h31, orderOf_one] at hvn
  have := d.three_le_n
  omega

theorem v_dvd_card_B [hv : Fact v.Prime] (hvn : orderOf (3 : ZMod v) = d.n) : v ∣ Nat.card d.B := by
  have h1 : v ∣ 3 ^ d.n - 1 := (d.v_dvd_iff hvn d.n).mpr dvd_rfl
  rw [← d.card_B] at h1
  rcases (Nat.Prime.dvd_mul hv.out).mp h1 with h | h
  · exact absurd ((Nat.prime_dvd_prime_iff_eq hv.out Nat.prime_two).mp h) (d.v_ne_two hvn)
  · exact h

@[expose] def U (v : ℕ) : Subgroup G where
  carrier := {b | b ∈ d.B ∧ b ^ (v ^ (Nat.card d.B).factorization v) = 1}
  one_mem' := ⟨d.B.one_mem, one_pow _⟩
  mul_mem' := by
    rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
    exact ⟨d.B.mul_mem ha hb, by rw [(Commute.mul_pow (d.B_comm ha hb) _), ha', hb', one_mul]⟩
  inv_mem' := by
    rintro a ⟨ha, ha'⟩
    exact ⟨d.B.inv_mem ha, by rw [inv_pow, ha', inv_one]⟩

theorem mem_U {b : G} :
    b ∈ d.U v ↔ b ∈ d.B ∧ b ^ (v ^ (Nat.card d.B).factorization v) = 1 := Iff.rfl

theorem U_le_B : d.U v ≤ d.B := fun _ hb => hb.1

theorem U_isPGroup : IsPGroup v (d.U v) :=
  fun x => ⟨_, Subtype.ext (by simpa using x.2.2)⟩

theorem exists_mem_U_orderOf [hv : Fact v.Prime] (hvn : orderOf (3 : ZMod v) = d.n) :
    ∃ u ∈ d.U v, orderOf u = v := by
  obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card' v (d.v_dvd_card_B hvn)
  refine ⟨u, ⟨u.2, ?_⟩, by rw [← Subgroup.orderOf_coe] at hu; exact hu⟩
  have h1 : (Nat.card d.B).factorization v ≠ 0 := by
    have := (Nat.Prime.dvd_iff_one_le_factorization hv.out Nat.card_pos.ne').mp
      (d.v_dvd_card_B hvn)
    omega
  obtain ⟨k, hk⟩ := Nat.exists_eq_succ_of_ne_zero h1
  rw [hk, pow_succ, pow_mul']
  have : (u : G) ^ v = 1 := by
    rw [← Subgroup.orderOf_coe] at hu
    rw [← hu, pow_orderOf_eq_one]
  rw [this, one_pow]

theorem U_ne_bot [hv : Fact v.Prime] (hvn : orderOf (3 : ZMod v) = d.n) : d.U v ≠ ⊥ := by
  obtain ⟨u, hu, hou⟩ := d.exists_mem_U_orderOf hvn
  intro h
  rw [h, Subgroup.mem_bot] at hu
  rw [hu, orderOf_one] at hou
  exact hv.out.one_lt.ne hou

theorem H_le_normalizer_U : d.H ≤ Subgroup.normalizer (d.U v : Set G) := by
  intro h hh
  apply Sec53.mem_normalizer_of_conj_le
  rintro b ⟨hb, hb'⟩
  refine ⟨(Subgroup.mem_normalizer_iff.mp (d.H_le_normalizer_B hh) b).mp hb, ?_⟩
  rw [conj_pow, hb', mul_one, mul_inv_cancel]

theorem U_le_centralizer_J : d.U v ≤ Subgroup.centralizer ({d.J} : Set G) :=
  d.U_le_B.trans d.B_le

theorem U_le_NV : d.U v ≤ d.NV := d.U_le_B.trans d.B_le_NV

theorem P₀_faithful_U [hv : Fact v.Prime] (hvn : orderOf (3 : ZMod v) = d.n) :
    ∀ y ∈ d.P₀, (∀ u ∈ d.U v, y * u = u * y) → y = 1 := by
  intro y hy hyU
  by_contra hy1
  apply d.U_ne_bot hvn
  rw [eq_bot_iff]
  intro u hu
  rw [Subgroup.mem_bot]
  have h1 : u ^ (3 ^ (d.n / 3) - 1) = 1 := d.centralizer_B y hy hy1 u (d.U_le_B hu) (hyU u hu)
  have h2 : u ^ (v ^ (Nat.card d.B).factorization v) = 1 := hu.2
  have hcop : Nat.Coprime (3 ^ (d.n / 3) - 1) (v ^ (Nat.card d.B).factorization v) := by
    apply Nat.Coprime.pow_right
    rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd hv.out, d.v_dvd_iff hvn]
    intro h
    have h3 := d.three_dvd_n
    have h9 := d.three_le_n
    have hpos : 0 < d.n / 3 := Nat.div_pos (by omega) (by norm_num)
    have := Nat.le_of_dvd hpos h
    omega
  have := Nat.Coprime.gcd_eq_one hcop
  have h3 : orderOf u ∣ Nat.gcd (3 ^ (d.n / 3) - 1) (v ^ (Nat.card d.B).factorization v) :=
    Nat.dvd_gcd (orderOf_dvd_of_pow_eq_one h1) (orderOf_dvd_of_pow_eq_one h2)
  rw [this] at h3
  exact orderOf_eq_one_iff.mp (Nat.dvd_one.mp h3)

theorem eq_bot_or_eq_of_U_le_normalizer [hv : Fact v.Prime] (hvn : orderOf (3 : ZMod v) = d.n)
    {P : Subgroup G} (hP : P = d.P₁ ∨ P = d.P₂) {R : Subgroup G} (hRP : R ≤ P)
    (hUR : d.U v ≤ Subgroup.normalizer (R : Set G)) : R = ⊥ ∨ R = P := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hPcard : Nat.card P = 3 ^ d.n := by rcases hP with rfl | rfl <;> simp [d.card_P₁, d.card_P₂]
  have hfpf : ∀ b ∈ d.B, b ≠ 1 → ∀ y ∈ P, b * y = y * b → y = 1 := by
    rcases hP with rfl | rfl
    · exact d.fixedPointFree₁
    · exact d.fixedPointFree₂
  obtain ⟨u, hu, hou⟩ := d.exists_mem_U_orderOf hvn
  have hu1 : u ≠ 1 := by
    intro h
    rw [h, orderOf_one] at hou
    exact hv.out.one_lt.ne hou
  set Z := Subgroup.zpowers u
  have hZR : Z ≤ Subgroup.normalizer (R : Set G) := Subgroup.zpowers_le.mpr (hUR hu)
  have hZp : IsPGroup v Z := by
    apply IsPGroup.of_card (n := 1)
    rw [Nat.card_zpowers, hou, pow_one]
  let _ : MulDistribMulAction Z R := Subgroup.conjMulDistribMulActionOfLeNormalizer Z R hZR
  have hmod := hZp.card_modEq_card_fixedPoints R
  have hfix : Nat.card (MulAction.fixedPoints Z R) = 1 := by
    rw [Nat.card_eq_one_iff_unique]
    refine ⟨⟨fun a b => ?_⟩, ⟨⟨1, fun z => smul_one z⟩⟩⟩
    have key : ∀ r : MulAction.fixedPoints Z R, r = ⟨1, fun z => smul_one z⟩ := by
      intro r
      apply Subtype.ext
      apply Subtype.ext
      have hr := r.2 ⟨u, Subgroup.mem_zpowers u⟩
      have hr' : u * ((r : R) : G) * u⁻¹ = (r : R) := congrArg Subtype.val hr
      have hcomm : u * ((r : R) : G) = ((r : R) : G) * u := by
        calc u * ((r : R) : G) = u * ((r : R) : G) * u⁻¹ * u := by group
          _ = ((r : R) : G) * u := by rw [hr']
      exact hfpf u (d.U_le_B hu) hu1 _ (hRP (r : R).2) hcomm
    rw [key a, key b]
  rw [hfix] at hmod
  have hRp : IsPGroup 3 R := by
    have hPp : IsPGroup 3 P := by
      rcases hP with rfl | rfl
      · exact fun x => ⟨1, Subtype.ext (by simpa using d.P₁_pow x.2)⟩
      · exact fun x => ⟨1, Subtype.ext (by simpa using d.P₂_pow x.2)⟩
    exact hPp.to_le hRP
  obtain ⟨m, hm⟩ := IsPGroup.iff_card.mp hRp
  have hmn : m ≤ d.n := by
    have := Subgroup.card_dvd_of_le hRP
    rw [hm, hPcard] at this
    exact (Nat.pow_dvd_pow_iff_le_right (by norm_num)).mp this
  have hdvd : v ∣ 3 ^ m - 1 := by
    rw [hm] at hmod
    exact (Nat.modEq_iff_dvd' (Nat.one_le_pow _ _ (by norm_num))).mp hmod.symm
  rw [d.v_dvd_iff hvn] at hdvd
  rcases Nat.eq_zero_or_pos m with h0 | h0
  · left
    rw [h0, pow_zero] at hm
    exact Subgroup.eq_bot_of_card_eq R hm
  · right
    have hmn' : m = d.n := le_antisymm hmn (Nat.le_of_dvd h0 hdvd)
    apply Subgroup.eq_of_le_of_card_ge hRP
    rw [hm, hPcard, hmn']

end zsig

omit [Finite G] in
theorem conj_eq_inv_of_fpf {A : Type*} [Group A] {X : Subgroup A} [Finite X] {ι : A}
    (hι : ι * ι = 1) (hιX : ι ∈ Subgroup.normalizer (X : Set A))
    (hC : ∀ x ∈ X, ι * x = x * ι → x = 1) : ∀ z ∈ X, ι * z * ι⁻¹ = z⁻¹ := by
  have hιinv : ι⁻¹ = ι := by rw [inv_eq_iff_mul_eq_one, hι]
  let f : X → X := fun x =>
    ⟨(x : A)⁻¹ * (ι * x * ι⁻¹), X.mul_mem (X.inv_mem x.2)
      ((Subgroup.mem_normalizer_iff.mp hιX x).mp x.2)⟩
  have hf : Function.Injective f := by
    intro x y hxy
    have h : (x : A)⁻¹ * (ι * x * ι⁻¹) = (y : A)⁻¹ * (ι * y * ι⁻¹) := congrArg Subtype.val hxy
    have hyx : (y : A) * (x : A)⁻¹ ∈ X := X.mul_mem y.2 (X.inv_mem x.2)
    have hcomm : ι * ((y : A) * (x : A)⁻¹) = ((y : A) * (x : A)⁻¹) * ι := by
      have h' : ι * (y : A) * ι⁻¹ * (ι * x * ι⁻¹)⁻¹ = (y : A) * (x : A)⁻¹ := by
        calc ι * (y : A) * ι⁻¹ * (ι * x * ι⁻¹)⁻¹
            = (y : A) * ((y : A)⁻¹ * (ι * y * ι⁻¹)) * ((x : A)⁻¹ * (ι * x * ι⁻¹))⁻¹ *
              (x : A)⁻¹ := by group
          _ = (y : A) * (x : A)⁻¹ := by rw [← h]; group
      calc ι * ((y : A) * (x : A)⁻¹) = (ι * (y : A) * ι⁻¹ * (ι * x * ι⁻¹)⁻¹) * ι := by group
        _ = ((y : A) * (x : A)⁻¹) * ι := by rw [h']
    have := hC _ hyx hcomm
    rw [mul_inv_eq_one] at this
    exact Subtype.ext this.symm
  intro z hz
  obtain ⟨x, hx⟩ := Finite.surjective_of_injective hf ⟨z, hz⟩
  have hz' : z = (x : A)⁻¹ * (ι * x * ι⁻¹) := (congrArg Subtype.val hx).symm
  rw [hz', hιinv]
  calc ι * ((x : A)⁻¹ * (ι * x * ι)) * ι = ι * (x : A)⁻¹ * ι * x * (ι * ι) := by group
    _ = ((x : A)⁻¹ * (ι * x * ι))⁻¹ := by
        rw [hι, mul_one]
        simp only [mul_inv_rev, inv_inv, hιinv]
        group

@[expose] def fixV (X : Subgroup (MulAut d.V)) : Subgroup G where
  carrier := {m | ∃ h : m ∈ d.V, ∀ α ∈ X, α ⟨m, h⟩ = ⟨m, h⟩}
  one_mem' := ⟨d.V.one_mem, fun α _ => map_one α⟩
  mul_mem' := by
    rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
    refine ⟨d.V.mul_mem ha hb, fun α hα => ?_⟩
    have := map_mul α ⟨a, ha⟩ ⟨b, hb⟩
    rw [ha' α hα, hb' α hα] at this
    exact this
  inv_mem' := by
    rintro a ⟨ha, ha'⟩
    refine ⟨d.V.inv_mem ha, fun α hα => ?_⟩
    have := map_inv α ⟨a, ha⟩
    rw [ha' α hα] at this
    exact this

theorem fixV_le_V (X : Subgroup (MulAut d.V)) : d.fixV X ≤ d.V := fun _ ⟨h, _⟩ => h

theorem mem_fixV {X : Subgroup (MulAut d.V)} {m : d.V} :
    (m : G) ∈ d.fixV X ↔ ∀ α ∈ X, α m = m := by
  constructor
  · rintro ⟨_, h⟩ α hα
    exact h α hα
  · intro h
    exact ⟨m.2, h⟩

theorem fixV_ne_bot {X : Subgroup (MulAut d.V)} (hX : IsPGroup 3 X) : d.fixV X ≠ ⊥ := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hmod := hX.card_modEq_card_fixedPoints d.V
  rw [d.card_V] at hmod
  have h3 : 3 ∣ Nat.card (MulAction.fixedPoints X d.V) := by
    have h0 : 3 ^ (2 * d.n) ≡ 0 [MOD 3] :=
      Nat.modEq_zero_iff_dvd.mpr (dvd_pow_self 3 (by have := d.three_le_n; omega))
    exact Nat.modEq_zero_iff_dvd.mp (hmod.symm.trans h0)
  intro hbot
  have hone : Nat.card (MulAction.fixedPoints X d.V) = 1 := by
    rw [Nat.card_eq_one_iff_unique]
    refine ⟨⟨fun a b => ?_⟩, ⟨⟨1, fun x => smul_one x⟩⟩⟩
    have key : ∀ r : MulAction.fixedPoints X d.V, r = ⟨1, fun x => smul_one x⟩ := by
      intro r
      apply Subtype.ext
      apply Subtype.ext
      have hr : ((r : d.V) : G) ∈ d.fixV X := d.mem_fixV.mpr fun α hα => r.2 ⟨α, hα⟩
      rw [hbot, Subgroup.mem_bot] at hr
      exact hr
    rw [key a, key b]
  rw [hone] at h3
  norm_num at h3

theorem mem_normalizer_fixV {X : Subgroup (MulAut d.V)} {g : G} (hg : g ∈ d.NV)
    (hgX : d.φ ⟨g, hg⟩ ∈ Subgroup.normalizer (X : Set (MulAut d.V))) :
    g ∈ Subgroup.normalizer (d.fixV X : Set G) := by
  apply Sec53.mem_normalizer_of_conj_le
  rintro m ⟨hm, hfix⟩
  have hgm : g * m * g⁻¹ ∈ d.V := (Subgroup.mem_normalizer_iff.mp hg m).mp hm
  refine ⟨hgm, fun α hα => ?_⟩
  have h1 : (d.φ ⟨g, hg⟩)⁻¹ * α * d.φ ⟨g, hg⟩ ∈ X := by
    have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hgX) α).mp hα
    simpa using this
  have h2 := hfix _ h1
  have hm' : (⟨g * m * g⁻¹, hgm⟩ : d.V) = d.φ ⟨g, hg⟩ ⟨m, hm⟩ := rfl
  rw [hm', ← MulAut.mul_apply]
  have : α * d.φ ⟨g, hg⟩ = d.φ ⟨g, hg⟩ * ((d.φ ⟨g, hg⟩)⁻¹ * α * d.φ ⟨g, hg⟩) := by group
  rw [this, MulAut.mul_apply, h2]

theorem exists_decomp {R : Subgroup G} (hRV : R ≤ d.V)
    (hJR : d.J ∈ Subgroup.normalizer (R : Set G)) {m : G} (hm : m ∈ R) :
    ∃ a ∈ R ⊓ d.P₁, ∃ b ∈ R ⊓ d.P₂, a * b = m := by
  obtain ⟨a, ha, b, hb, rfl⟩ := d.mem_V.mp (hRV hm)
  have hJm : d.J * (a * b) * d.J⁻¹ ∈ R := (Subgroup.mem_normalizer_iff.mp hJR _).mp hm
  rw [d.J_conj_V ha hb] at hJm
  have ha2 : a * b * (a * b⁻¹) = a ^ 2 := by
    calc a * b * (a * b⁻¹) = a * (b * a) * b⁻¹ := by group
      _ = a * (a * b) * b⁻¹ := by rw [← d.P₁_comm_P₂ a ha b hb]
      _ = a ^ 2 := by rw [sq]; group
  have haR : a ∈ R := by
    have h1 : a ^ 2 ∈ R := ha2 ▸ R.mul_mem hm hJm
    have : a = (a ^ 2) ^ 2 := by
      rw [← pow_mul]
      have h3 := d.P₁_pow ha
      calc a = a ^ 3 * a := by rw [h3, one_mul]
        _ = a ^ (2 * 2) := by rw [← pow_succ]
    rw [this]
    exact R.pow_mem h1 2
  have hbR : b ∈ R := by
    have : b = a⁻¹ * (a * b) := by group
    rw [this]
    exact R.mul_mem (R.inv_mem haR) hm
  exact ⟨a, Subgroup.mem_inf.mpr ⟨haR, ha⟩, b, Subgroup.mem_inf.mpr ⟨hbR, hb⟩, rfl⟩

theorem Jbar_apply_coe (m : d.V) : ((d.Jbar m : d.V) : G) = d.J * m * d.J⁻¹ := rfl

theorem mul_Jbar_mem_P₁ (m : d.V) : (m : G) * (d.Jbar m : G) ∈ d.P₁ := by
  obtain ⟨a, ha, b, hb, hab⟩ := d.mem_V.mp m.2
  rw [Jbar_apply_coe, ← hab, d.J_conj_V ha hb]
  have : a * b * (a * b⁻¹) = a * a := by
    calc a * b * (a * b⁻¹) = a * (b * a) * b⁻¹ := by group
      _ = a * (a * b) * b⁻¹ := by rw [← d.P₁_comm_P₂ a ha b hb]
      _ = a * a := by group
  rw [this]
  exact d.P₁.mul_mem ha ha

theorem inv_mul_Jbar_mem_P₂ (m : d.V) : (m : G)⁻¹ * (d.Jbar m : G) ∈ d.P₂ := by
  obtain ⟨a, ha, b, hb, hab⟩ := d.mem_V.mp m.2
  rw [Jbar_apply_coe, ← hab, d.J_conj_V ha hb]
  have : (a * b)⁻¹ * (a * b⁻¹) = b⁻¹ * b⁻¹ := by
    calc (a * b)⁻¹ * (a * b⁻¹) = b⁻¹ * (a⁻¹ * a) * b⁻¹ := by group
      _ = b⁻¹ * b⁻¹ := by group
  rw [this]
  exact d.P₂.mul_mem (d.P₂.inv_mem hb) (d.P₂.inv_mem hb)

theorem Jbar_apply_of_mem_P₁ {m : d.V} (hm : (m : G) ∈ d.P₁) : d.Jbar m = m := by
  apply Subtype.ext
  rw [Jbar_apply_coe, d.J_comm_P₁ hm, mul_inv_cancel_right]

theorem Jbar_apply_of_mem_P₂ {m : d.V} (hm : (m : G) ∈ d.P₂) : (d.Jbar m : G) = (m : G)⁻¹ := by
  rw [Jbar_apply_coe, d.J_inv m hm]

theorem inv_apply_mul_mem {P : Subgroup G} (hP : P = d.P₁ ∨ P = d.P₂) {α : MulAut d.V}
    (hαP : ∀ m : d.V, (m : G) ∈ P → α m = m) (hαJ : d.Jbar * α * d.Jbar⁻¹ = α⁻¹) (m : d.V) :
    ((α m : d.V) : G)⁻¹ * ((α⁻¹ m : d.V) : G) ∈ P := by
  have hinv : α⁻¹ m = d.Jbar (α (d.Jbar m)) := by
    rw [← hαJ, d.Jbar_inv]
    rfl
  rw [hinv]
  set y : d.V := α m with hy
  rcases hP with rfl | rfl
  ·
    set p : d.V := m * d.Jbar m with hp
    have hpP : (p : G) ∈ d.P₁ := d.mul_Jbar_mem_P₁ m
    have hJm : d.Jbar m = m⁻¹ * p := by rw [hp, inv_mul_cancel_left]
    set q : d.V := y * d.Jbar y with hq
    have hqP : (q : G) ∈ d.P₁ := d.mul_Jbar_mem_P₁ y
    have hJy : d.Jbar y = y⁻¹ * q := by rw [hq, inv_mul_cancel_left]
    have h1 : d.Jbar (α (d.Jbar m)) = q⁻¹ * y * p := by
      rw [hJm, map_mul, map_inv, hαP p hpP, map_mul, map_inv, ← hy, hJy,
        d.Jbar_apply_of_mem_P₁ hpP]
      group
    rw [h1]
    have hc : ((y : G))⁻¹ * ((q⁻¹ * y * p : d.V) : G) = (q : G)⁻¹ * p := by
      push_cast
      rw [d.V_comm (d.V.inv_mem q.2) y.2]
      group
    rw [hc]
    exact d.P₁.mul_mem (d.P₁.inv_mem hqP) hpP
  ·
    set p : d.V := m⁻¹ * d.Jbar m with hp
    have hpP : (p : G) ∈ d.P₂ := d.inv_mul_Jbar_mem_P₂ m
    have hJm : d.Jbar m = m * p := by rw [hp, mul_inv_cancel_left]
    set q : d.V := y⁻¹ * d.Jbar y with hq
    have hqP : (q : G) ∈ d.P₂ := d.inv_mul_Jbar_mem_P₂ y
    have hJy : d.Jbar y = y * q := by rw [hq, mul_inv_cancel_left]
    have hJp : d.Jbar p = p⁻¹ := Subtype.ext (by rw [d.Jbar_apply_of_mem_P₂ hpP]; rfl)
    have h1 : d.Jbar (α (d.Jbar m)) = y * q * p⁻¹ := by
      rw [hJm, map_mul, hαP p hpP, map_mul, ← hy, hJy, hJp]
    rw [h1]
    have hc : ((y : G))⁻¹ * ((y * q * p⁻¹ : d.V) : G) = (q : G) * (p : G)⁻¹ := by
      push_cast
      group
    rw [hc]
    exact d.P₂.mul_mem hqP (d.P₂.inv_mem hpP)

theorem inv_mul_apply_mem {P : Subgroup G} (hP : P = d.P₁ ∨ P = d.P₂) {α : MulAut d.V}
    (hαP : ∀ m : d.V, (m : G) ∈ P → α m = m) (hαJ : d.Jbar * α * d.Jbar⁻¹ = α⁻¹)
    (hodd : Odd (orderOf α)) (m : d.V) : (m : G)⁻¹ * ((α m : d.V) : G) ∈ P := by
  have h2 : ∀ m : d.V, (m : G)⁻¹ * (((α * α) m : d.V) : G) ∈ P := by
    intro m
    have := d.inv_apply_mul_mem hP hαP hαJ (α m)
    rw [show α⁻¹ (α m) = m from by rw [← MulAut.mul_apply, inv_mul_cancel, MulAut.one_apply]]
      at this
    have := P.inv_mem this
    rw [mul_inv_rev, inv_inv] at this
    exact this
  have hmul : ∀ β γ : MulAut d.V, (∀ m : d.V, (m : G)⁻¹ * ((β m : d.V) : G) ∈ P) →
      (∀ m : d.V, (m : G)⁻¹ * ((γ m : d.V) : G) ∈ P) →
      ∀ m : d.V, (m : G)⁻¹ * (((β * γ) m : d.V) : G) ∈ P := by
    intro β γ hβ hγ m
    rw [MulAut.mul_apply]
    have : (m : G)⁻¹ * ((β (γ m) : d.V) : G) =
        ((m : G)⁻¹ * ((γ m : d.V) : G)) * (((γ m : d.V) : G)⁻¹ * ((β (γ m) : d.V) : G)) := by
      group
    rw [this]
    exact P.mul_mem (hγ m) (hβ (γ m))
  have hpow : ∀ k : ℕ, ∀ m : d.V, (m : G)⁻¹ * ((((α * α) ^ k) m : d.V) : G) ∈ P := by
    intro k
    induction k with
    | zero => intro m; simp
    | succ k ih =>
      rw [pow_succ]
      exact hmul _ _ ih h2
  obtain ⟨t, ht⟩ := hodd
  have hα : α = (α * α) ^ (t + 1) := by
    rw [← sq, ← pow_mul]
    have : 2 * (t + 1) = orderOf α + 1 := by omega
    rw [this, pow_succ, pow_orderOf_eq_one, one_mul]
  rw [hα]
  exact hpow (t + 1) m

theorem mem_normalizer_inf_centralizer_Jbar {X : Subgroup (MulAut d.V)} {g : MulAut d.V}
    (hgX : g ∈ Subgroup.normalizer (X : Set (MulAut d.V))) (hgJ : g * d.Jbar = d.Jbar * g) :
    g ∈ Subgroup.normalizer
      ((X ⊓ Subgroup.centralizer ({d.Jbar} : Set (MulAut d.V)) : Subgroup _) : Set _) := by
  apply Sec53.mem_normalizer_of_conj_le
  intro y hy
  obtain ⟨hyX, hyC⟩ := Subgroup.mem_inf.mp hy
  refine Subgroup.mem_inf.mpr ⟨(Subgroup.mem_normalizer_iff.mp hgX y).mp hyX, ?_⟩
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hyC ⊢
  have hgJ' : g⁻¹ * d.Jbar = d.Jbar * g⁻¹ := by
    rw [inv_mul_eq_iff_eq_mul, ← mul_assoc, hgJ, mul_inv_cancel_right]
  calc g * y * g⁻¹ * d.Jbar = g * y * (g⁻¹ * d.Jbar) := by group
    _ = g * (y * d.Jbar) * g⁻¹ := by rw [hgJ']; group
    _ = g * (d.Jbar * y) * g⁻¹ := by rw [hyC]
    _ = (g * d.Jbar) * y * g⁻¹ := by group
    _ = d.Jbar * (g * y * g⁻¹) := by rw [hgJ]; group

theorem odd_orderOf_of_isPGroup {X : Subgroup (MulAut d.V)} (hX : IsPGroup 3 X) {α : MulAut d.V}
    (hα : α ∈ X) : Odd (orderOf α) := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨k, hk⟩ := hX ⟨α, hα⟩
  have h1 : α ^ (3 ^ k) = 1 := congrArg Subtype.val hk
  have h2 : orderOf α ∣ 3 ^ k := orderOf_dvd_of_pow_eq_one h1
  obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp h2
  rw [hj]
  exact Odd.pow (by decide)

theorem eq_bot_of_normalized
    {v : ℕ} [hv : Fact v.Prime] (hvn : orderOf (3 : ZMod v) = d.n)
    {X : Subgroup (MulAut d.V)} (hXN : X ≤ d.Nbar) (hX : IsPGroup 3 X)
    (hJX : d.Jbar ∈ Subgroup.normalizer (X : Set (MulAut d.V)))
    (hUX : d.bar (d.U v) ≤ Subgroup.normalizer (X : Set (MulAut d.V))) : X = ⊥ := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hY := d.eq_bot_of_comm_Jbar (D := d.U v) d.U_le_B d.H_le_normalizer_U
    (d.P₀_faithful_U hvn) (X := X ⊓ Subgroup.centralizer ({d.Jbar} : Set (MulAut d.V)))
    (inf_le_left.trans hXN)
    (fun x hx => CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp hx).2)
    (hX.to_le inf_le_left) (by
      rintro _ ⟨u, hu, rfl⟩
      exact d.mem_normalizer_inf_centralizer_Jbar (hUX (d.φ_mem_bar hu))
        (d.phi_comm_Jbar_of_comm u.2 (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp
          (d.U_le_centralizer_J hu))))
  have hCX : ∀ x ∈ X, d.Jbar * x = x * d.Jbar → x = 1 := by
    intro x hx hxJ
    have : x ∈ X ⊓ Subgroup.centralizer ({d.Jbar} : Set (MulAut d.V)) :=
      Subgroup.mem_inf.mpr ⟨hx, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hxJ.symm⟩
    rw [hY, Subgroup.mem_bot] at this
    exact this
  have hinv : ∀ z ∈ X, d.Jbar * z * d.Jbar⁻¹ = z⁻¹ :=
    conj_eq_inv_of_fpf d.Jbar_mul_Jbar hJX hCX
  set R := d.fixV X with hRdef
  have hRV := d.fixV_le_V X
  have hR1 := d.fixV_ne_bot hX
  have hJR : d.J ∈ Subgroup.normalizer (R : Set G) := d.mem_normalizer_fixV d.J_mem_NV hJX
  have hUR : d.U v ≤ Subgroup.normalizer (R : Set G) := fun u hu =>
    d.mem_normalizer_fixV (d.U_le_NV hu) (hUX (d.φ_mem_bar hu))
  have hR₁ := d.eq_bot_or_eq_of_U_le_normalizer hvn (Or.inl rfl) (inf_le_right : R ⊓ d.P₁ ≤ d.P₁)
    (fun u hu => Sec54.mem_normalizer_inf (hUR hu)
      (d.B_le_normalizer₁ (d.U_le_B hu)))
  have hR₂ := d.eq_bot_or_eq_of_U_le_normalizer hvn (Or.inr rfl) (inf_le_right : R ⊓ d.P₂ ≤ d.P₂)
    (fun u hu => Sec54.mem_normalizer_inf (hUR hu)
      (d.B_le_normalizer₂ (d.U_le_B hu)))
  have hdec := fun {r : G} (hr : r ∈ R) => d.exists_decomp hRV hJR hr
  have key : ∀ α ∈ X, ∀ m : d.V, (m : G)⁻¹ * ((α m : d.V) : G) ∈ R := by
    intro α hα m
    have hαJ : d.Jbar * α * d.Jbar⁻¹ = α⁻¹ := hinv α hα
    have hodd := d.odd_orderOf_of_isPGroup hX hα
    rcases hR₁ with h₁ | h₁ <;> rcases hR₂ with h₂ | h₂
    · exfalso
      apply hR1
      rw [eq_bot_iff]
      intro r hr
      obtain ⟨a, ha, b, hb, rfl⟩ := hdec hr
      rw [h₁, Subgroup.mem_bot] at ha
      rw [h₂, Subgroup.mem_bot] at hb
      rw [ha, hb, mul_one]
      exact Subgroup.one_mem _
    ·
      have hRP : R = d.P₂ := by
        apply le_antisymm
        · intro r hr
          obtain ⟨a, ha, b, hb, rfl⟩ := hdec hr
          rw [h₁, Subgroup.mem_bot] at ha
          rw [ha, one_mul]
          exact (Subgroup.mem_inf.mp hb).2
        · rw [← h₂]
          exact inf_le_left
      rw [hRP]
      refine d.inv_mul_apply_mem (Or.inr rfl) (fun z hz => ?_) hαJ hodd m
      have hzR : (z : G) ∈ R := hRP ▸ hz
      exact d.mem_fixV.mp hzR α hα
    ·
      have hRP : R = d.P₁ := by
        apply le_antisymm
        · intro r hr
          obtain ⟨a, ha, b, hb, rfl⟩ := hdec hr
          rw [h₂, Subgroup.mem_bot] at hb
          rw [hb, mul_one]
          exact (Subgroup.mem_inf.mp ha).2
        · rw [← h₁]
          exact inf_le_left
      rw [hRP]
      refine d.inv_mul_apply_mem (Or.inl rfl) (fun z hz => ?_) hαJ hodd m
      have hzR : (z : G) ∈ R := hRP ▸ hz
      exact d.mem_fixV.mp hzR α hα
    ·
      have hmR : (m : G) ∈ R := by
        obtain ⟨a, ha, b, hb, hab⟩ := d.mem_V.mp m.2
        rw [← hab]
        exact R.mul_mem (h₁ ▸ ha |> fun h => (Subgroup.mem_inf.mp
          (show a ∈ R ⊓ d.P₁ by rw [h₁]; exact ha)).1)
          ((Subgroup.mem_inf.mp (show b ∈ R ⊓ d.P₂ by rw [h₂]; exact hb)).1)
      rw [d.mem_fixV.mp hmR α hα, inv_mul_cancel]
      exact R.one_mem
  rw [eq_bot_iff]
  intro α hα
  rw [Subgroup.mem_bot]
  obtain ⟨x, rfl⟩ := hXN hα
  rw [d.φ_eq_one_iff]
  apply d.mem_CV_of_quadratic x.2
  intro m hm
  have hw := key _ hα ⟨m, hm⟩
  rw [d.φ_apply_coe] at hw
  have hwV : m⁻¹ * ((x : G) * m * (x : G)⁻¹) ∈ d.V := hRV hw
  have hw' : ((⟨_, hwV⟩ : d.V) : G) ∈ d.fixV X := hw
  have hfix := d.mem_fixV.mp hw' (d.φ x) hα
  exact congrArg Subtype.val hfix


end P56AbData

end CFSG.Walter.W67
