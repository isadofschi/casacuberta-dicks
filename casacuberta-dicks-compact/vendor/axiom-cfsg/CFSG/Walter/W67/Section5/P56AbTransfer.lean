/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section5/P56AbTransfer.lean`.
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
public import CFSG.GroupTheory.BurnsideNormalComplement
public import CFSG.GroupTheory.CyclicSylowNormalOddComplement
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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
public import CFSG.Walter.JRFacts
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Section5.Lemma53
public import CFSG.Walter.W67.Section5.P56AbAut
public import CFSG.Walter.W67.Section5.P56AbBar
public import CFSG.Walter.W67.Section5.P56AbBasic
public import CFSG.Walter.W67.Section5.P56AbCore
public import CFSG.Walter.W67.Section5.P56AbHall
public import CFSG.Walter.W67.Section5.P56AbInterface
public import CFSG.Walter.W67.Section5.P56AbQ0
public import CFSG.Walter.W67.Section5.Sylow52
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

open P56Ab

namespace P56AbData

variable {G : Type} [Group G] [Finite G] (d : P56AbData G)

theorem mem_of_isPGroup_of_le_normalizer {A : Type} [Group A] [Finite A] {p : ℕ} [Fact p.Prime]
    {N Q : Subgroup A} (hQN : Q ≤ N) (hQp : IsPGroup p Q)
    (hQcard : (Nat.card Q).factorization p = (Nat.card N).factorization p) {g : A} (hgN : g ∈ N)
    (hgQ : g ∈ Subgroup.normalizer (Q : Set A)) (hg : ∃ k : ℕ, g ^ (p ^ k) = 1) : g ∈ Q := by
  have hZ : IsPGroup p (Subgroup.zpowers g) := by
    obtain ⟨k, hk⟩ := hg
    exact IsPGroup.of_card_dvd_pow (n := k) (by
      rw [Nat.card_zpowers]
      exact orderOf_dvd_of_pow_eq_one hk)
  have hQZ : IsPGroup p (Q ⊔ Subgroup.zpowers g : Subgroup A) :=
    hQp.to_sup_of_normal_left' hZ (Subgroup.zpowers_le.mpr hgQ)
  have hle : Q ⊔ Subgroup.zpowers g ≤ N := sup_le hQN (Subgroup.zpowers_le.mpr hgN)
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hQZ
  have hdvd : Nat.card (Q ⊔ Subgroup.zpowers g : Subgroup A) ∣ Nat.card N :=
    Subgroup.card_dvd_of_le hle
  rw [hk] at hdvd
  have hk' := (Nat.Prime.pow_dvd_iff_le_factorization Fact.out Nat.card_pos.ne').mp hdvd
  obtain ⟨j, hj⟩ := IsPGroup.iff_card.mp hQp
  have hQeq : Q = Q ⊔ Subgroup.zpowers g := by
    apply Subgroup.eq_of_le_of_card_ge le_sup_left
    rw [hk, hj]
    rw [hj, Nat.Prime.factorization_pow Fact.out, Finsupp.single_eq_same] at hQcard
    exact Nat.pow_le_pow_right (Fact.out : p.Prime).pos (by omega)
  rw [hQeq]
  exact Subgroup.mem_sup_right (Subgroup.mem_zpowers g)

section complement

variable {Q : Subgroup (MulAut d.V)} (hQK : Q ≤ d.Kbar) (hQp : IsPGroup 3 Q)
  (hQcard : (Nat.card Q).factorization 3 = (Nat.card d.Nbar).factorization 3)
  (hQcomm : ∀ a ∈ Q, ∀ b ∈ Q, a * b = b * a)
  (hQsmall : ∀ E : Subgroup (MulAut d.V), E ≤ Q → (∀ x ∈ E, x ^ 3 = 1) → Nat.card E ≤ 3 ^ 2)
include hQK hQp hQcard hQcomm hQsmall

theorem comm_of_mem_normalizer {g : MulAut d.V} (hgK : g ∈ d.Kbar)
    (hgQ : g ∈ Subgroup.normalizer (Q : Set (MulAut d.V))) : ∀ q ∈ Q, g * q = q * g := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hgodd : Odd (orderOf g) := by
    have h1 : orderOf g ∣ Nat.card d.Kbar := by
      rw [← Subgroup.orderOf_mk g hgK]
      exact orderOf_dvd_natCard _
    exact Odd.of_dvd_nat d.odd_card_Kbar h1
  obtain ⟨k, m', hm', hm⟩ := Nat.exists_eq_pow_mul_and_not_dvd (orderOf_pos g).ne' 3 (by norm_num)
  set C := Subgroup.centralizer (Q : Set (MulAut d.V)) with hC
  have h3 : g ^ m' ∈ C := by
    have hmem : g ^ m' ∈ Q := mem_of_isPGroup_of_le_normalizer (hQK.trans d.Kbar_le_Nbar) hQp
      hQcard (d.Kbar_le_Nbar (d.Kbar.pow_mem hgK m')) (Subgroup.pow_mem _ hgQ m')
      ⟨k, by rw [← pow_mul, mul_comm, ← hm, pow_orderOf_eq_one]⟩
    rw [Subgroup.mem_centralizer_iff]
    intro q hq
    exact hQcomm q hq _ hmem
  have h3' : g ^ (3 ^ k) ∈ C := by
    set g' := g ^ (3 ^ k) with hg'
    have hg'Q : g' ∈ Subgroup.normalizer (Q : Set (MulAut d.V)) := Subgroup.pow_mem _ hgQ _
    have hog' : orderOf g' ∣ m' := by
      apply orderOf_dvd_of_pow_eq_one
      rw [hg', ← pow_mul, ← hm, pow_orderOf_eq_one]
    have hcop6 : Nat.Coprime (orderOf g') 6 := by
      have hm'odd : Odd m' := Odd.of_dvd_nat hgodd (Dvd.intro_left _ hm.symm)
      have h2 : Nat.Coprime m' 2 := (Nat.coprime_two_right).mpr hm'odd
      have h3 : Nat.Coprime m' 3 := (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hm' |>.symm
      exact Nat.Coprime.coprime_dvd_left hog' (Nat.Coprime.mul_right h2 h3)
    let W : Subgroup (MulAut d.V) :=
      { carrier := {w | w ∈ Q ∧ w ^ 3 = 1}
        one_mem' := ⟨Q.one_mem, one_pow _⟩
        mul_mem' := by
          rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
          exact ⟨Q.mul_mem ha hb, by
            rw [(Commute.mul_pow (hQcomm a ha b hb) 3), ha', hb', one_mul]⟩
        inv_mem' := by
          rintro a ⟨ha, ha'⟩
          exact ⟨Q.inv_mem ha, by rw [inv_pow, ha', inv_one]⟩ }
    have hWQ : W ≤ Q := fun _ hw => hw.1
    have hg'W : g' ∈ Subgroup.normalizer (W : Set (MulAut d.V)) := by
      apply Sec53.mem_normalizer_of_conj_le
      rintro w ⟨hw, hw'⟩
      exact ⟨(Subgroup.mem_normalizer_iff.mp hg'Q w).mp hw, by
        rw [conj_pow, hw', mul_one, mul_inv_cancel]⟩
    have hordconj : ∀ {Y : Subgroup (MulAut d.V)} (hY : g' ∈ Subgroup.normalizer (Y : Set _)),
        orderOf (conjOf hY) ∣ orderOf g' := by
      intro Y hY
      have := orderOf_map_dvd (conjAut (Subgroup.zpowers g') Y (Subgroup.zpowers_le.mpr hY))
        ⟨g', Subgroup.mem_zpowers _⟩
      rwa [Subgroup.orderOf_mk] at this
    have hβ : conjOf hg'W = 1 := eq_one_of_coprime_six
      (fun a b => Subtype.ext (hQcomm a (hWQ a.2) b (hWQ b.2)))
      (fun w => Subtype.ext (by simpa using w.2.2))
      (hQsmall W hWQ (fun x hx => hx.2)) _
      (Nat.Coprime.coprime_dvd_left (hordconj hg'W) hcop6)
    have hα : conjOf hg'Q = 1 := by
      apply eq_one_of_forall_pow_eq_one (p := 3) hQp
        (fun a b => Subtype.ext (hQcomm a a.2 b b.2))
      · exact Nat.Coprime.coprime_dvd_left (hordconj hg'Q)
          (Nat.Coprime.coprime_dvd_right (by norm_num : 3 ∣ 6) hcop6)
      · intro x hx
        have hxW : (x : MulAut d.V) ∈ W := ⟨x.2, by simpa using congrArg Subtype.val hx⟩
        have := congrArg (fun β : MulAut W => ((β ⟨_, hxW⟩ : W) : MulAut d.V)) hβ
        exact Subtype.ext this
    rw [Subgroup.mem_centralizer_iff]
    intro q hq
    have h1 := congrArg (fun β : MulAut Q => ((β ⟨q, hq⟩ : Q) : MulAut d.V)) hα
    have h2 : g' * q * g'⁻¹ = q := h1
    calc q * g' = g' * q * g'⁻¹ * g' := by rw [h2]
      _ = g' * q := by group
  have hcop : Nat.Coprime m' (3 ^ k) :=
    Nat.Coprime.pow_right k ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hm').symm
  have hgC : g ∈ C := by
    have hgcd := Nat.gcd_eq_gcd_ab m' (3 ^ k)
    rw [hcop] at hgcd
    have : g = (g ^ m') ^ (Nat.gcdA m' (3 ^ k)) * (g ^ (3 ^ k)) ^ (Nat.gcdB m' (3 ^ k)) := by
      rw [← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul, ← zpow_add, ← hgcd]
      simp
    rw [this]
    exact C.mul_mem (C.zpow_mem h3 _) (C.zpow_mem h3' _)
  intro q hq
  exact (Subgroup.mem_centralizer_iff.mp hgC q hq).symm

theorem exists_complement :
    ∃ R : Subgroup (MulAut d.V), R ≤ d.Kbar ∧
      (∀ x ∈ d.Kbar, Nat.Coprime 3 (orderOf x) → x ∈ R) ∧
      (∀ k ∈ d.Kbar, ∃ r ∈ R, ∃ q ∈ Q, r * q = k) ∧ R ⊓ Q = ⊥ ∧
      d.Jbar ∈ Subgroup.normalizer (R : Set (MulAut d.V)) ∧
      d.Kbar ≤ Subgroup.normalizer (R : Set (MulAut d.V)) := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨j, hj⟩ := IsPGroup.iff_card.mp hQp
  have hcardS : Nat.card (Q.subgroupOf d.Kbar) = 3 ^ (Nat.card d.Kbar).factorization 3 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hQK).toEquiv, d.factorization_three_Kbar,
      ← hQcard]
    rw [hj, Nat.Prime.factorization_pow Nat.prime_three, Finsupp.single_eq_same]
  set S : Sylow 3 d.Kbar := Sylow.ofCard _ hcardS with hSdef
  have hP : Subgroup.normalizer ((S : Subgroup d.Kbar) : Set d.Kbar) ≤
      Subgroup.centralizer ((S : Subgroup d.Kbar) : Set d.Kbar) := by
    intro g hg
    have hgQ : (g : MulAut d.V) ∈ Subgroup.normalizer (Q : Set (MulAut d.V)) := by
      apply Sec53.mem_normalizer_of_conj_le
      intro x hx
      have hxS : (⟨x, hQK hx⟩ : d.Kbar) ∈ (S : Subgroup d.Kbar) := hx
      have := (Subgroup.mem_normalizer_iff.mp hg _).mp hxS
      exact this
    have hcomm := d.comm_of_mem_normalizer hQK hQp hQcard hQcomm hQsmall g.2 hgQ
    rw [Subgroup.mem_centralizer_iff]
    intro h hh
    exact Subtype.ext (hcomm _ hh).symm
  obtain ⟨K₀, hK₀n, hK₀3, hK₀idx, -, hK₀char, hcomp, hsup, hinf, -, -⟩ :=
    GroupTheory.burnside_normal_complement S hP
  refine ⟨K₀.map d.Kbar.subtype, Subgroup.map_subtype_le _, ?_, ?_, ?_, ?_, ?_⟩
  ·
    intro x hx hcop
    have hq : ((⟨x, hx⟩ : d.Kbar) : d.Kbar ⧸ K₀) = 1 := by
      have h1 : orderOf ((⟨x, hx⟩ : d.Kbar) : d.Kbar ⧸ K₀) ∣ orderOf x := by
        rw [← Subgroup.orderOf_mk x hx]
        exact orderOf_map_dvd (QuotientGroup.mk' K₀) _
      have h2 : orderOf ((⟨x, hx⟩ : d.Kbar) : d.Kbar ⧸ K₀) ∣ Nat.card (d.Kbar ⧸ K₀) :=
        orderOf_dvd_natCard _
      rw [← Subgroup.index, hK₀idx, Sylow.card_eq_multiplicity] at h2
      have h3 : Nat.Coprime (3 ^ (Nat.card d.Kbar).factorization 3) (orderOf x) :=
        Nat.Coprime.pow_left _ hcop
      exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes h3 h2 h1)
    rw [QuotientGroup.eq_one_iff] at hq
    exact ⟨_, hq, rfl⟩
  ·
    intro k hk
    have hkt : (⟨k, hk⟩ : d.Kbar) ∈ K₀ ⊔ (S : Subgroup d.Kbar) := by rw [hsup]; trivial
    obtain ⟨r, hr, q, hq, hrq⟩ :=
      (Subgroup.mem_sup_of_normal_left (s := K₀) (t := (S : Subgroup d.Kbar))).mp hkt
    exact ⟨r, ⟨r, hr, rfl⟩, q, hq, congrArg Subtype.val hrq⟩
  ·
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨⟨r, hr, rfl⟩, hxQ⟩ := Subgroup.mem_inf.mp hx
    have : r ∈ K₀ ⊓ (S : Subgroup d.Kbar) := Subgroup.mem_inf.mpr ⟨hr, hxQ⟩
    rw [hinf, Subgroup.mem_bot] at this
    rw [this]
    exact Subgroup.one_mem _
  · exact mem_normalizer_map_of_characteristic hK₀char
      (d.Nbar_le_normalizer_Kbar d.Jbar_mem_Nbar)
  · exact le_normalizer_map_of_normal hK₀n

end complement

theorem eq_of_ne_one_of_card_le_two {A : Type*} [Group A] [Finite A] (hA : Nat.card A ≤ 2)
    {a b : A} (ha : a ≠ 1) (hb : b ≠ 1) : a = b := by
  by_contra hab
  classical
  have : Fintype A := Fintype.ofFinite A
  have h3 : ({1, a, b} : Finset A).card = 3 := by
    rw [Finset.card_insert_of_notMem (by simp [Ne.symm ha, Ne.symm hb]),
      Finset.card_pair hab]
  have := Finset.card_le_univ ({1, a, b} : Finset A)
  rw [h3, ← Nat.card_eq_fintype_card] at this
  omega

theorem mem_Kbar_or_mul_Jbar_mem {h : MulAut d.V} (hh : h ∈ d.Nbar) :
    h ∈ d.Kbar ∨ h * d.Jbar ∈ d.Kbar := by
  obtain ⟨S, hS, hS2⟩ := d.exists_sylow_two_Nbar
  have hcs := cyclic_sylow_normal_odd_complement S hS
  set K := pPrimeCore 2 d.Nbar
  have hKn : K.Normal := hcs.2.2.2.1.1
  have hidx : K.index = Nat.card S := hcs.2.2.2.1.2.2.1
  have hcard : Nat.card (d.Nbar ⧸ K) ≤ 2 := by rw [← Subgroup.index, hidx]; exact hS2
  by_cases h1 : h ∈ d.Kbar
  · exact Or.inl h1
  · right
    have hJ : ((⟨d.Jbar, d.Jbar_mem_Nbar⟩ : d.Nbar) : d.Nbar ⧸ K)⁻¹ ≠ 1 := by
      rw [inv_ne_one, Ne, QuotientGroup.eq_one_iff]
      intro hJK
      exact d.Jbar_not_mem_Kbar ⟨_, hJK, rfl⟩
    have hh' : ((⟨h, hh⟩ : d.Nbar) : d.Nbar ⧸ K) ≠ 1 := by
      rw [Ne, QuotientGroup.eq_one_iff]
      intro hK
      exact h1 ⟨_, hK, rfl⟩
    have heq := eq_of_ne_one_of_card_le_two hcard hh' hJ
    have : ((⟨h, hh⟩ * ⟨d.Jbar, d.Jbar_mem_Nbar⟩ : d.Nbar) : d.Nbar ⧸ K) = 1 := by
      rw [QuotientGroup.mk_mul, heq, inv_mul_cancel]
    rw [QuotientGroup.eq_one_iff] at this
    exact ⟨_, this, rfl⟩

theorem exists_conj_Jbar {g : MulAut d.V} (hg : g ∈ d.Nbar) (hog : orderOf g = 2) :
    ∃ h ∈ d.Nbar, h * d.Jbar * h⁻¹ = g := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set J₁ : d.Nbar := ⟨d.Jbar, d.Jbar_mem_Nbar⟩
  set J₂ : d.Nbar := ⟨g, hg⟩
  have hoJ₁ : orderOf J₁ = 2 := by rw [Subgroup.orderOf_mk, d.orderOf_Jbar]
  have hoJ₂ : orderOf J₂ = 2 := by rw [Subgroup.orderOf_mk, hog]
  have hS : ∀ y : d.Nbar, orderOf y = 2 →
      ∃ S : Sylow 2 d.Nbar, (S : Subgroup d.Nbar) = Subgroup.zpowers y := by
    intro y hy
    have hp : IsPGroup 2 (Subgroup.zpowers y) := by
      apply IsPGroup.of_card (n := 1)
      rw [Nat.card_zpowers, hy, pow_one]
    obtain ⟨S, hSle⟩ := hp.exists_le_sylow
    refine ⟨S, ?_⟩
    symm
    apply Subgroup.eq_of_le_of_card_ge hSle
    rw [Nat.card_zpowers, hy]
    have := d.card_le_two_of_le_Nbar (Subgroup.map_subtype_le (S : Subgroup d.Nbar))
      (S.isPGroup.map _)
    rwa [Subgroup.card_map_of_injective d.Nbar.subtype_injective] at this
  obtain ⟨S₁, hS₁⟩ := hS J₁ hoJ₁
  obtain ⟨S₂, hS₂⟩ := hS J₂ hoJ₂
  obtain ⟨x, hx⟩ := MulAction.exists_smul_eq d.Nbar S₁ S₂
  have hmem : x * J₁ * x⁻¹ ∈ Subgroup.zpowers J₂ := by
    rw [← hS₂, ← hx, Sylow.coe_subgroup_smul, hS₁]
    exact ⟨J₁, Subgroup.mem_zpowers J₁, rfl⟩
  rcases eq_one_or_eq_of_mem_zpowers hoJ₂ hmem with h1 | h1
  · exfalso
    have : J₁ = 1 := by
      have := congrArg (fun z => x⁻¹ * z * x) h1
      simpa [mul_assoc] using this
    rw [this, orderOf_one] at hoJ₁
    exact absurd hoJ₁ (by norm_num)
  · exact ⟨x, x.2, by simpa using congrArg Subtype.val h1⟩

@[expose] def Dbar (Q : Subgroup (MulAut d.V)) (hQcomm : ∀ a ∈ Q, ∀ b ∈ Q, a * b = b * a) :
    Subgroup (MulAut d.V) where
  carrier := {q | q ∈ Q ∧ d.Jbar * q * d.Jbar⁻¹ = q⁻¹}
  one_mem' := ⟨Q.one_mem, by group⟩
  mul_mem' := by
    rintro a b ⟨ha, ha'⟩ ⟨hb, hb'⟩
    refine ⟨Q.mul_mem ha hb, ?_⟩
    calc d.Jbar * (a * b) * d.Jbar⁻¹ = (d.Jbar * a * d.Jbar⁻¹) * (d.Jbar * b * d.Jbar⁻¹) := by
          group
      _ = a⁻¹ * b⁻¹ := by rw [ha', hb']
      _ = (a * b)⁻¹ := by rw [mul_inv_rev, hQcomm _ (Q.inv_mem hb) _ (Q.inv_mem ha)]
  inv_mem' := by
    rintro a ⟨ha, ha'⟩
    refine ⟨Q.inv_mem ha, ?_⟩
    calc d.Jbar * a⁻¹ * d.Jbar⁻¹ = (d.Jbar * a * d.Jbar⁻¹)⁻¹ := by group
      _ = a⁻¹⁻¹ := by rw [ha']

section X

variable {Q R : Subgroup (MulAut d.V)} (hQK : Q ≤ d.Kbar) (hQp : IsPGroup 3 Q)
  (hJQ : Subgroup.zpowers d.Jbar ≤ Subgroup.normalizer (Q : Set (MulAut d.V)))
  (hQcomm : ∀ a ∈ Q, ∀ b ∈ Q, a * b = b * a)
  (hRK : R ≤ d.Kbar) (hR3 : ∀ x ∈ d.Kbar, Nat.Coprime 3 (orderOf x) → x ∈ R)
  (hKRQ : ∀ k ∈ d.Kbar, ∃ r ∈ R, ∃ q ∈ Q, r * q = k) (hRQ : R ⊓ Q = ⊥)
  (hJR : d.Jbar ∈ Subgroup.normalizer (R : Set (MulAut d.V)))
  (hKR : d.Kbar ≤ Subgroup.normalizer (R : Set (MulAut d.V)))

noncomputable abbrev Xbar (Q R : Subgroup (MulAut d.V))
    (hQcomm : ∀ a ∈ Q, ∀ b ∈ Q, a * b = b * a) : Subgroup (MulAut d.V) :=
  (R ⊔ d.Dbar Q hQcomm) ⊔ Subgroup.zpowers d.Jbar

include hJQ hKRQ in
theorem mem_X_of_orderOf_two {g : MulAut d.V} (hg : g ∈ d.Nbar) (hog : orderOf g = 2) :
    g ∈ d.Xbar Q R hQcomm := by
  obtain ⟨h, hh, rfl⟩ := d.exists_conj_Jbar hg hog
  obtain ⟨k, hk, hkeq⟩ : ∃ k ∈ d.Kbar, k * d.Jbar * k⁻¹ = h * d.Jbar * h⁻¹ := by
    rcases d.mem_Kbar_or_mul_Jbar_mem hh with h1 | h1
    · exact ⟨h, h1, rfl⟩
    · refine ⟨h * d.Jbar, h1, ?_⟩
      have := d.Jbar_mul_Jbar
      calc h * d.Jbar * d.Jbar * (h * d.Jbar)⁻¹ = h * (d.Jbar * d.Jbar) * d.Jbar⁻¹ * h⁻¹ := by
            group
        _ = h * d.Jbar * h⁻¹ := by rw [this, mul_one, d.Jbar_inv]
  rw [← hkeq]
  obtain ⟨r, hr, q, hq, rfl⟩ := hKRQ k hk
  have hJq : d.Jbar * q⁻¹ * d.Jbar⁻¹ ∈ Q :=
    (Subgroup.mem_normalizer_iff.mp (hJQ (Subgroup.mem_zpowers _)) _).mp (Q.inv_mem hq)
  have hδ : q * (d.Jbar * q⁻¹ * d.Jbar⁻¹) ∈ d.Dbar Q hQcomm := by
    refine ⟨Q.mul_mem hq hJq, ?_⟩
    have hJJ : d.Jbar⁻¹ * d.Jbar⁻¹ = 1 := by rw [d.Jbar_inv, d.Jbar_mul_Jbar]
    calc d.Jbar * (q * (d.Jbar * q⁻¹ * d.Jbar⁻¹)) * d.Jbar⁻¹ =
          (d.Jbar * q * d.Jbar⁻¹) * (d.Jbar * d.Jbar) * q⁻¹ * (d.Jbar⁻¹ * d.Jbar⁻¹) := by group
      _ = (d.Jbar * q * d.Jbar⁻¹) * q⁻¹ := by rw [d.Jbar_mul_Jbar, hJJ]; group
      _ = (q * (d.Jbar * q⁻¹ * d.Jbar⁻¹))⁻¹ := by group
  have : r * q * d.Jbar * (r * q)⁻¹ =
      r * (q * (d.Jbar * q⁻¹ * d.Jbar⁻¹)) * d.Jbar * r⁻¹ := by group
  rw [this]
  have hrX : r ∈ d.Xbar Q R hQcomm := Subgroup.mem_sup_left (Subgroup.mem_sup_left hr)
  exact (d.Xbar Q R hQcomm).mul_mem ((d.Xbar Q R hQcomm).mul_mem
    ((d.Xbar Q R hQcomm).mul_mem hrX (Subgroup.mem_sup_left (Subgroup.mem_sup_right hδ)))
    (Subgroup.mem_sup_right (Subgroup.mem_zpowers _))) ((d.Xbar Q R hQcomm).inv_mem hrX)

include hJQ hKRQ hR3 in
theorem mem_X_of_coprime {g : MulAut d.V} (hg : g ∈ d.Nbar) (hcop : Nat.Coprime 3 (orderOf g)) :
    g ∈ d.Xbar Q R hQcomm := by
  rcases Nat.even_or_odd (orderOf g) with heven | hodd
  ·
    have hdvd : orderOf g ∣ Nat.card d.Nbar := by
      rw [← Subgroup.orderOf_mk g hg]
      exact orderOf_dvd_natCard _
    obtain ⟨m', hm'⟩ := heven
    have hm'odd : Odd m' := by
      by_contra hev
      rw [Nat.not_odd_iff_even] at hev
      obtain ⟨t, ht⟩ := hev
      have h4 : 2 ^ 2 ∣ Nat.card d.Nbar := by
        refine Dvd.dvd.trans ⟨t, ?_⟩ hdvd
        rw [hm', ht]
        ring
      have := (Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_two Nat.card_pos.ne').mp h4
      have := d.factorization_two_Nbar
      omega
    have hm : orderOf g = 2 * m' := by rw [hm']; ring
    have hg2 : orderOf (g ^ m') = 2 := by
      rw [orderOf_pow' g hm'odd.pos.ne', hm, Nat.gcd_mul_left_left]
      have hpos : 0 < m' := hm'odd.pos
      rw [Nat.mul_div_cancel _ hpos]
    have hX1 := d.mem_X_of_orderOf_two (hJQ := hJQ) (hKRQ := hKRQ) (hQcomm := hQcomm)
      (d.Nbar.pow_mem hg m') hg2
    have hgsq : g ^ 2 ∈ R := by
      have hosq : orderOf (g ^ 2) ∣ m' := by
        apply orderOf_dvd_of_pow_eq_one
        rw [← pow_mul, ← hm, pow_orderOf_eq_one]
      apply hR3 _ (d.mem_Kbar_of_odd (d.Nbar.pow_mem hg 2) (Odd.of_dvd_nat hm'odd hosq))
      exact Nat.Coprime.coprime_dvd_right (hosq.trans (Dvd.intro_left 2 hm.symm)) hcop
    obtain ⟨t, ht⟩ := hm'odd
    have : g = g ^ m' * (g ^ 2) ^ (-(t : ℤ)) := by
      rw [← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_add, ht]
      push_cast
      ring_nf
      rw [zpow_one]
    rw [this]
    exact (d.Xbar Q R hQcomm).mul_mem hX1
      ((d.Xbar Q R hQcomm).zpow_mem (Subgroup.mem_sup_left (Subgroup.mem_sup_left hgsq)) _)
  · exact Subgroup.mem_sup_left (Subgroup.mem_sup_left (hR3 g (d.mem_Kbar_of_odd hg hodd) hcop))

include hQK hQp hJQ hRK hRQ hJR hKR in
theorem eq_one_of_mem_X {y : MulAut d.V} (hyX : y ∈ d.Xbar Q R hQcomm) (hyQ : y ∈ Q)
    (hyJ : y * d.Jbar = d.Jbar * y) : y = 1 := by
  have hJQ' := hJQ (Subgroup.mem_zpowers d.Jbar)
  have hDR : d.Dbar Q hQcomm ≤ Subgroup.normalizer (R : Set (MulAut d.V)) :=
    fun x hx => hKR (hQK hx.1)
  have hJD : d.Jbar ∈ Subgroup.normalizer (d.Dbar Q hQcomm : Set (MulAut d.V)) := by
    apply Sec53.mem_normalizer_of_conj_le
    rintro x ⟨hx, hx'⟩
    refine ⟨(Subgroup.mem_normalizer_iff.mp hJQ' x).mp hx, ?_⟩
    rw [hx', show d.Jbar * x⁻¹ * d.Jbar⁻¹ = (d.Jbar * x * d.Jbar⁻¹)⁻¹ by group, hx']
  have hJRD : Subgroup.zpowers d.Jbar ≤
      Subgroup.normalizer ((R ⊔ d.Dbar Q hQcomm : Subgroup _) : Set (MulAut d.V)) :=
    Subgroup.zpowers_le.mpr (mem_normalizer_sup' hJR hJD)
  obtain ⟨rd, hrd, e, he, rfl⟩ := (mem_sup_iff_of_le_normalizer hJRD).mp hyX
  obtain ⟨r, hr, δ, hδ, rfl⟩ := (mem_sup_iff_of_le_normalizer hDR).mp hrd
  rcases eq_one_or_eq_of_mem_zpowers d.orderOf_Jbar he with rfl | rfl
  · rw [mul_one] at hyQ hyJ ⊢
    have hrQ : r ∈ Q := by
      have := Q.mul_mem hyQ (Q.inv_mem hδ.1)
      rwa [mul_inv_cancel_right] at this
    have hr1 : r = 1 := by
      have := Subgroup.mem_inf.mpr ⟨hr, hrQ⟩
      rwa [hRQ, Subgroup.mem_bot] at this
    rw [hr1, one_mul] at hyJ hyQ ⊢
    have h1 := hδ.2
    have h2 : d.Jbar * δ * d.Jbar⁻¹ = δ := by rw [← hyJ, mul_inv_cancel_right]
    rw [h2] at h1
    have hδ2 : δ ^ 2 = 1 := by
      rw [sq]
      nth_rw 2 [h1]
      exact mul_inv_cancel δ
    obtain ⟨k, hk⟩ := hQp ⟨δ, hyQ⟩
    have h3 : δ ^ (3 ^ k) = 1 := congrArg Subtype.val hk
    exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes
      (Nat.Coprime.pow_right k (by norm_num : Nat.Coprime 2 3))
      (orderOf_dvd_of_pow_eq_one hδ2) (orderOf_dvd_of_pow_eq_one h3))
  · exfalso
    apply d.Jbar_not_mem_Kbar
    have : d.Jbar = (r * δ)⁻¹ * (r * δ * d.Jbar) := by group
    rw [this]
    exact d.Kbar.mul_mem (d.Kbar.inv_mem (d.Kbar.mul_mem (hRK hr) (hQK hδ.1))) (hQK hyQ)

end X

theorem false_of_hallPResidual_eq_top
    (hres : BenderSuzuki.External.hallPResidual 3 d.NV = ⊤) : False := by
  obtain ⟨v, hvp, hvn⟩ := d.exists_zsigmondy
  have : Fact v.Prime := ⟨hvp⟩
  obtain ⟨Q, hQK, hQp, hQcard, hJQ, hPQ, hQcomm, hQsmall⟩ := d.exists_Qbar hvn
  obtain ⟨R, hRK, hR3, hKRQ, hRQ, hJR, hKR⟩ :=
    d.exists_complement hQK hQp hQcard hQcomm hQsmall
  have himg : (BenderSuzuki.External.hallPResidual 3 d.NV).map d.φ ≤ d.Xbar Q R hQcomm := by
    rw [Subgroup.map_le_iff_le_comap, BenderSuzuki.External.hallPResidual, Subgroup.closure_le]
    intro g hg
    have hcop : Nat.Coprime 3 (orderOf (d.φ g)) :=
      Nat.Coprime.coprime_dvd_right (orderOf_map_dvd d.φ g) hg
    exact d.mem_X_of_coprime (hJQ := hJQ) (hKRQ := hKRQ) (hR3 := hR3) (hQcomm := hQcomm)
      ⟨g, rfl⟩ hcop
  obtain ⟨y, hyP, hy1⟩ : ∃ y ∈ d.P₀, y ≠ 1 := by
    by_contra h
    push Not at h
    apply d.P₀_ne_bot
    rw [eq_bot_iff]
    intro y hy
    exact Subgroup.mem_bot.mpr (h y hy)
  have hyN := d.P₀_le_NV hyP
  have hyX : d.φ ⟨y, hyN⟩ ∈ d.Xbar Q R hQcomm :=
    himg ⟨⟨y, hyN⟩, by rw [hres]; trivial, rfl⟩
  have hyQ : d.φ ⟨y, hyN⟩ ∈ Q := hPQ (d.φ_mem_bar hyP)
  have hyJ : d.φ ⟨y, hyN⟩ * d.Jbar = d.Jbar * d.φ ⟨y, hyN⟩ :=
    d.phi_comm_Jbar_of_comm hyN (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (d.E_le (d.P₀_le hyP)))
  have h1 := d.eq_one_of_mem_X (hQK := hQK) (hQp := hQp) (hJQ := hJQ) (hRK := hRK) (hRQ := hRQ)
    (hJR := hJR) (hKR := hKR) (hQcomm := hQcomm) hyX hyQ hyJ
  rw [d.φ_eq_one_iff] at h1
  exact hy1 (d.eq_one_of_mem_P₀_of_mem_CV hyP h1)


end P56AbData

end CFSG.Walter.W67
