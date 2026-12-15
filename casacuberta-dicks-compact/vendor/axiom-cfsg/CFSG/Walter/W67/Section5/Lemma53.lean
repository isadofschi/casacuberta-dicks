/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section5/Lemma53.lean`.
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
public import CFSG.Dihedral.DisconnectedInvolutionGraph.CoprimeSylow
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.TwoRankTransport
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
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
public import CFSG.Mathlib.GroupTheory.Basic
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
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.JRFacts
public import CFSG.Walter.PSL2Facts.Odd
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4D
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.PSL2Aux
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

namespace Sec53

theorem exists_index_two {X : Subgroup G} {t : G} (htX : t ∈ X) (ht : orderOf t = 2)
    (hX : ∀ W : Subgroup G, W ≤ X → IsPGroup 2 W → Nat.card W ≤ 2) :
    ∃ O : Subgroup G, O ≤ X ∧ Odd (Nat.card O) ∧ Nat.card X = 2 * Nat.card O ∧
      (∀ x ∈ X, Odd (orderOf x) → x ∈ O) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨P⟩ : Nonempty (Sylow 2 X) := inferInstance
  have h2X : 2 ∣ Nat.card X := by
    have h1 := Subgroup.card_dvd_of_le (Subgroup.zpowers_le.mpr htX)
    rwa [Nat.card_zpowers, ht] at h1
  have hP2 : Nat.card P = 2 := by
    apply le_antisymm
    · have hle := hX ((P : Subgroup X).map X.subtype) (Subgroup.map_subtype_le _)
        (P.isPGroup.map _)
      rwa [Subgroup.card_map_of_injective X.subtype_injective] at hle
    · exact Nat.le_of_dvd Nat.card_pos (P.dvd_card_of_dvd_card h2X)
  have hP : Subgroup.normalizer (P : Set X) ≤ Subgroup.centralizer (P : Set X) := by
    intro n hn
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    have hyn : n * y * n⁻¹ ∈ (P : Subgroup X) := (Subgroup.mem_normalizer_iff.mp hn y).mp hy
    by_cases hy1 : y = 1
    · rw [hy1, mul_one, one_mul]
    · have hoy : orderOf y = 2 := by
        have hdvd : orderOf y ∣ 2 := by
          rw [← hP2]
          exact Subgroup.orderOf_dvd_natCard _ hy
        rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h | h
        · exact absurd (orderOf_eq_one_iff.mp h) hy1
        · exact h
      have hzp : Subgroup.zpowers y = (P : Subgroup X) := by
        apply Subgroup.eq_of_le_of_card_ge (Subgroup.zpowers_le.mpr hy)
        rw [hP2, Nat.card_zpowers, hoy]
      have hyn' : n * y * n⁻¹ ∈ Subgroup.zpowers y := by rw [hzp]; exact hyn
      rcases eq_one_or_eq_of_mem_zpowers hoy hyn' with h | h
      · exfalso
        apply hy1
        have := congrArg (fun w => n⁻¹ * w * n) h
        simpa [mul_assoc] using this
      · calc y * n = n * y * n⁻¹ * n := by rw [h]
          _ = n * y := by group
  set O' := (MonoidHom.transferSylow P hP).ker
  have hcomp := MonoidHom.ker_transferSylow_isComplement' P hP
  have hO'odd : ¬ 2 ∣ Nat.card O' := MonoidHom.not_dvd_card_ker_transferSylow P hP
  have hcard : Nat.card O' * 2 = Nat.card X := by
    rw [← hP2]
    exact hcomp.card_mul_card
  refine ⟨O'.map X.subtype, Subgroup.map_subtype_le _, ?_, ?_, ?_⟩
  · rw [Subgroup.card_map_of_injective X.subtype_injective]
    exact Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp hO'odd)
  · rw [Subgroup.card_map_of_injective X.subtype_injective, ← hcard, mul_comm]
  · intro x hx hodd
    refine ⟨⟨x, hx⟩, ?_, rfl⟩
    have hQ : Nat.card (X ⧸ O') = 2 := by
      have := Subgroup.card_eq_card_quotient_mul_card_subgroup O'
      have hpos : 0 < Nat.card O' := Nat.card_pos
      rw [← hcard] at this
      exact (Nat.eq_of_mul_eq_mul_right hpos (by rw [← this]; ring))
    set z : X ⧸ O' := ((⟨x, hx⟩ : X) : X ⧸ O')
    have hz2 : z ^ 2 = 1 := by
      have := pow_card_eq_one' (x := z)
      rwa [hQ] at this
    obtain ⟨k, hk⟩ := hodd
    have hzo : z ^ (2 * k + 1) = 1 := by
      rw [← hk, ← QuotientGroup.mk_pow]
      have : (⟨x, hx⟩ : X) ^ orderOf x = 1 := Subtype.ext (by simp [pow_orderOf_eq_one])
      rw [this, QuotientGroup.mk_one]
    rw [pow_succ, pow_mul, hz2, one_pow, one_mul] at hzo
    exact (QuotientGroup.eq_one_iff _).mp hzo

theorem commutator_mem_of_index_two {C O N : Subgroup G} (hOC : O ≤ C) (hCN : C ≤ N)
    (hidx : Nat.card C = 2 * Nat.card O)
    (hNC : ∀ n ∈ N, ∀ c ∈ C, n * c * n⁻¹ ∈ C) (hNO : ∀ n ∈ N, ∀ o ∈ O, n * o * n⁻¹ ∈ O)
    (hcomm : ∀ n ∈ N, ∀ m ∈ N, n * m * n⁻¹ * m⁻¹ ∈ C)
    {n x : G} (hn : n ∈ N) (hx : x ∈ N) (hodd : Odd (orderOf x)) :
    n * x * n⁻¹ * x⁻¹ ∈ O := by
  set O' := O.subgroupOf C
  have hO'n : O'.Normal := by
    constructor
    intro a ha c
    rw [Subgroup.mem_subgroupOf] at ha ⊢
    exact hNO c (hCN c.2) a ha
  have hO'card : Nat.card O' = Nat.card O :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hOC).toEquiv
  have hQ : Nat.card (C ⧸ O') = 2 := by
    have := Subgroup.card_eq_card_quotient_mul_card_subgroup O'
    rw [hO'card, hidx] at this
    have hpos : 0 < Nat.card O := Nat.card_pos
    exact (Nat.eq_of_mul_eq_mul_right hpos this.symm)
  let χ : C → C ⧸ O' := fun c => (c : C ⧸ O')
  have hχ1 : ∀ c : C, χ c = 1 ↔ (c : G) ∈ O := fun c => by
    simp only [χ, QuotientGroup.eq_one_iff]
    exact Subgroup.mem_subgroupOf
  have hsq : ∀ q : C ⧸ O', q * q = 1 := fun q => by
    have := pow_card_eq_one' (x := q)
    rwa [hQ, pow_two] at this
  have htwo : ∀ a b : C ⧸ O', a ≠ 1 → b ≠ 1 → a = b := by
    intro a b ha hb
    by_contra hab
    have h3 : Nat.card ({1, a, b} : Set (C ⧸ O')) = 3 := by
      rw [Nat.card_coe_set_eq, Set.ncard_insert_of_notMem, Set.ncard_pair hab]
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or]
      exact ⟨fun h => ha h.symm, fun h => hb h.symm⟩
    have hle := Nat.card_mono (Set.toFinite (Set.univ : Set (C ⧸ O')))
      (Set.subset_univ ({1, a, b} : Set (C ⧸ O')))
    rw [h3, Nat.card_univ, hQ] at hle
    omega
  have hconj : ∀ y (hy : y ∈ N) (c : C), χ ⟨y * c * y⁻¹, hNC y hy c c.2⟩ = χ c := by
    intro y hy c
    by_cases hc : (c : G) ∈ O
    · rw [(hχ1 c).mpr hc, hχ1]
      exact hNO y hy c hc
    · have h1 : χ c ≠ 1 := fun h => hc ((hχ1 c).mp h)
      have h2 : χ ⟨y * c * y⁻¹, hNC y hy c c.2⟩ ≠ 1 := by
        intro h
        apply hc
        have := hNO y⁻¹ (N.inv_mem hy) _ ((hχ1 _).mp h)
        simpa [mul_assoc] using this
      exact htwo _ _ h2 h1
  set c := n * x * n⁻¹ * x⁻¹
  have hcC : c ∈ C := hcomm n hn x hx
  have key : ∀ k : ℕ, ∃ p : C, (c * x) ^ k = (p : G) * x ^ k ∧ χ p = χ ⟨c, hcC⟩ ^ k := by
    intro k
    induction k with
    | zero => exact ⟨1, by simp, by simp [χ]⟩
    | succ k ih =>
      obtain ⟨p, hp, hχp⟩ := ih
      have hxk : x ^ k ∈ N := N.pow_mem hx k
      refine ⟨p * ⟨x ^ k * c * (x ^ k)⁻¹, hNC _ hxk c hcC⟩, ?_, ?_⟩
      · rw [pow_succ, hp]
        simp only [Subgroup.coe_mul]
        group
      · have := hconj (x ^ k) hxk ⟨c, hcC⟩
        simp only [χ, QuotientGroup.mk_mul] at this ⊢
        rw [this, pow_succ, ← hχp]
  obtain ⟨p, hp, hχp⟩ := key (orderOf x)
  have hcx : c * x = n * x * n⁻¹ := by simp [c]
  have hp1 : (p : G) = 1 := by
    rw [pow_orderOf_eq_one, mul_one, hcx, conj_pow, pow_orderOf_eq_one] at hp
    simpa using hp.symm
  have hχp1 : χ p = 1 := (hχ1 p).mpr (by rw [hp1]; exact one_mem _)
  obtain ⟨k, hk⟩ := hodd
  rw [hχp1, hk, pow_succ, pow_mul, pow_two, hsq, one_pow, one_mul] at hχp
  exact (hχ1 _).mp hχp.symm

theorem mem_normalizer_of_conj_le {H : Subgroup G} {g : G}
    (h : ∀ x ∈ H, g * x * g⁻¹ ∈ H) : g ∈ Subgroup.normalizer (H : Set G) := by
  rw [Subgroup.mem_normalizer_iff_map_conj_eq]
  apply Subgroup.eq_of_le_of_card_ge
  · rintro _ ⟨x, hx, rfl⟩
    exact h x hx
  · rw [Subgroup.card_map_of_injective (MulAut.conj g).injective]

omit [Finite G] in
theorem exists_zpow_of_mem_normalizer {b n : G}
    (hn : n ∈ Subgroup.normalizer (Subgroup.zpowers b : Set G)) :
    ∃ k : ℤ, ∀ y ∈ Subgroup.zpowers b, n * y * n⁻¹ = y ^ k := by
  have hb : n * b * n⁻¹ ∈ Subgroup.zpowers b :=
    (Subgroup.mem_normalizer_iff.mp hn b).mp (Subgroup.mem_zpowers b)
  obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hb
  refine ⟨k, fun y hy => ?_⟩
  obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
  rw [← conj_zpow, ← hk, ← zpow_mul, ← zpow_mul, mul_comm]

omit [Finite G] in
theorem commutator_mem_centralizer {b n m : G}
    (hn : n ∈ Subgroup.normalizer (Subgroup.zpowers b : Set G))
    (hm : m ∈ Subgroup.normalizer (Subgroup.zpowers b : Set G)) :
    n * m * n⁻¹ * m⁻¹ ∈ Subgroup.centralizer ({b} : Set G) := by
  obtain ⟨k₁, hk₁⟩ := exists_zpow_of_mem_normalizer (Subgroup.inv_mem _ hn)
  obtain ⟨k₂, hk₂⟩ := exists_zpow_of_mem_normalizer (Subgroup.inv_mem _ hm)
  have hb : ∀ i : ℤ, b ^ i ∈ Subgroup.zpowers b := fun i => Subgroup.zpow_mem _
    (Subgroup.mem_zpowers b) i
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  have e1 : (m⁻¹ * n⁻¹) * b * (m⁻¹ * n⁻¹)⁻¹ = (b ^ k₁) ^ k₂ := by
    rw [show (m⁻¹ * n⁻¹) * b * (m⁻¹ * n⁻¹)⁻¹ = m⁻¹ * (n⁻¹ * b * n⁻¹⁻¹) * m⁻¹⁻¹ by group,
      hk₁ b (Subgroup.mem_zpowers b), hk₂ _ (hb k₁)]
  have e2 : (n⁻¹ * m⁻¹) * b * (n⁻¹ * m⁻¹)⁻¹ = (b ^ k₂) ^ k₁ := by
    rw [show (n⁻¹ * m⁻¹) * b * (n⁻¹ * m⁻¹)⁻¹ = n⁻¹ * (m⁻¹ * b * m⁻¹⁻¹) * n⁻¹⁻¹ by group,
      hk₂ b (Subgroup.mem_zpowers b), hk₁ _ (hb k₂)]
  have e3 : (m⁻¹ * n⁻¹) * b * (m⁻¹ * n⁻¹)⁻¹ = (n⁻¹ * m⁻¹) * b * (n⁻¹ * m⁻¹)⁻¹ := by
    rw [e1, e2, ← zpow_mul, ← zpow_mul, mul_comm]
  calc n * m * n⁻¹ * m⁻¹ * b
      = (m⁻¹ * n⁻¹)⁻¹ * ((n⁻¹ * m⁻¹) * b * (n⁻¹ * m⁻¹)⁻¹) * (n⁻¹ * m⁻¹) := by group
    _ = (m⁻¹ * n⁻¹)⁻¹ * ((m⁻¹ * n⁻¹) * b * (m⁻¹ * n⁻¹)⁻¹) * (n⁻¹ * m⁻¹) := by rw [← e3]
    _ = b * (n * m * n⁻¹ * m⁻¹) := by group

end Sec53

namespace Frame

variable {h : Hyp G} (fr : Frame h)

include fr in
theorem mul_self_of_isPGroup {x : G} (hx : IsPGroup 2 (Subgroup.zpowers x)) : x * x = 1 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨S', hS'⟩ := hx.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G fr.S S'
  have hxS : x ∈ (S' : Subgroup G) := hS' (Subgroup.mem_zpowers x)
  rw [← hg, Sylow.coe_subgroup_smul] at hxS
  obtain ⟨y, hy, rfl⟩ := hxS
  have h1 := fr.mul_self_of_mem_S hy
  change g * y * g⁻¹ * (g * y * g⁻¹) = 1
  rw [show g * y * g⁻¹ * (g * y * g⁻¹) = g * (y * y) * g⁻¹ by group, h1]
  group

end Frame

namespace Std

variable (s : Std G)

theorem card_K_inf_centralizer (h4 : s.q % 4 = 3) {t : G} (ht : t ∈ s.K) (h2 : orderOf t = 2) :
    Nat.card (s.K ⊓ Subgroup.centralizer ({t} : Set G) : Subgroup G) = s.q + 1 := by
  set F := GaloisField s.p s.f
  set ι := psl2Emb s.iso
  have hι : Function.Injective ι := PSL2Sub.emb_injective s.iso
  obtain ⟨t', rfl⟩ := PSL2Sub.exists_emb_eq s.iso ht
  have ht' : orderOf t' = 2 := by
    rw [← orderOf_injective ι hι t']
    exact h2
  have hset : s.K ⊓ Subgroup.centralizer ({ι t'} : Set G) =
      (Subgroup.centralizer ({t'} : Set PSL(2, F))).map ι := by
    ext x
    constructor
    · intro hx
      obtain ⟨hxK, hxc⟩ := Subgroup.mem_inf.mp hx
      obtain ⟨y, rfl⟩ := PSL2Sub.exists_emb_eq s.iso hxK
      refine Subgroup.mem_map.mpr ⟨y, ?_, rfl⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hxc ⊢
      apply hι
      rw [map_mul, map_mul]
      exact hxc
    · intro hx
      obtain ⟨y, hy, rfl⟩ := Subgroup.mem_map.mp hx
      refine Subgroup.mem_inf.mpr ⟨PSL2Sub.emb_mem s.iso y, ?_⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hy ⊢
      rw [← map_mul, ← map_mul, hy]
  have hF : Nat.card F = s.p ^ s.f := GaloisField.card s.p s.f s.f_pos.ne'
  rw [hset, Subgroup.card_map_of_injective hι]
  exact ((psl2_centralizer_involution F hF s.odd_p s.f_pos ht').2 h4).1

end Std

open CFSG.ProperTwoGeneratedCore CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator in
theorem lemma_5_3_of
    (h22 : S_lemma_2_2) :
    ∀ (G : Type) [Group G] [Finite G] (s : Std G), s.p = 3 → ∀ (f5 : Frame5 s) {b : G}, b ∈ f5.B →
      b ≠ 1 →
      (Nat.card (Subgroup.normalizer (Subgroup.zpowers b : Set G))).factorization 3 ≤
        (Nat.card s.fr.E).factorization 3 := by
  intro G _ _ s hp f5 b hb hb1
  have h4 := s.q_mod_four hp
  set N := Subgroup.normalizer (Subgroup.zpowers b : Set G) with hNdef
  set Cb := Subgroup.centralizer ({b} : Set G) with hCbdef
  have hbK : b ∈ s.K := f5.B_le hb
  have hob : orderOf b ∣ Nat.card f5.B := Subgroup.orderOf_dvd_natCard _ hb
  have hBodd : Odd (Nat.card f5.B) := by
    have h := f5.card_B
    rw [Nat.odd_iff]
    omega
  have hnoinv : ∀ m ∈ s.K, m * m = 1 → m * b = b * m → m = 1 := by
    intro m hmK hmm hmb
    by_contra hm1
    have hom : orderOf m = 2 := by
      have hdvd : orderOf m ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hmm])
      rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h | h
      · exact absurd (orderOf_eq_one_iff.mp h) hm1
      · exact h
    have hcard := s.card_K_inf_centralizer h4 hmK hom
    have hbC : b ∈ s.K ⊓ Subgroup.centralizer ({m} : Set G) :=
      ⟨hbK, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hmb.symm⟩
    have hob2 : orderOf b ∣ s.q + 1 := by
      rw [← hcard]
      exact Subgroup.orderOf_dvd_natCard _ hbC
    have hdvd2 : orderOf b ∣ Nat.card f5.B := hob
    have hB := f5.card_B
    have h1 : orderOf b ∣ 2 := by
      have hq1 : orderOf b ∣ s.q - 1 := by
        rw [← hB]
        exact Dvd.dvd.mul_left hdvd2 2
      have := Nat.dvd_sub hob2 hq1
      rwa [show s.q + 1 - (s.q - 1) = 2 by omega] at this
    have hodd : Odd (orderOf b) := Odd.of_dvd_nat hBodd hdvd2
    have : orderOf b = 1 := by
      rcases (Nat.dvd_prime Nat.prime_two).mp h1 with h | h
      · exact h
      · rw [h] at hodd
        exact absurd hodd (by decide)
    exact hb1 (orderOf_eq_one_iff.mp this)
  have hJ2 : ∀ w ∈ Cb, w ∈ s.H → w * w = 1 → w ∈ Subgroup.zpowers s.J := by
    intro w hwC hwH hww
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
    have hmb : m * b = b * m := by
      have hwb : j * m * b = b * (j * m) := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hwC
      have hjb : j * b = b * j := hjc b (Subgroup.mem_sup_left hbK)
      calc m * b = j⁻¹ * (j * m * b) := by group
        _ = j⁻¹ * (b * (j * m)) := by rw [hwb]
        _ = j⁻¹ * ((b * j) * m) := by group
        _ = j⁻¹ * ((j * b) * m) := by rw [hjb]
        _ = b * m := by group
    rw [hnoinv m hmK hmm hmb, mul_one]
    exact hj
  have hJCb : s.J ∈ Cb :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (s.commute_J (s.K_le_H hbK)).symm
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hsub2 : ∀ W : Subgroup G, W ≤ Cb → s.J ∈ W → IsPGroup 2 W →
      W ≤ Subgroup.zpowers s.J := by
    intro W hWC hJW hW w hw
    have hWab := s.toHyp.isMulCommutative_of_isPGroup hW
    have hwH : w ∈ s.H := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have := congrArg Subtype.val (hWab.is_comm.comm ⟨w, hw⟩ ⟨s.J, hJW⟩)
      exact this
    have hww : w * w = 1 := s.fr.mul_self_of_isPGroup
      (hW.to_le (Subgroup.zpowers_le.mpr hw))
    exact hJ2 w (hWC hw) hwH hww
  have h2sub : ∀ W : Subgroup G, W ≤ Cb → IsPGroup 2 W → Nat.card W ≤ 2 := by
    intro W hWC hW
    set J' : Cb := ⟨s.J, hJCb⟩
    have hJ'p : IsPGroup 2 (Subgroup.zpowers J') := by
      apply IsPGroup.of_card (n := 1)
      rw [Nat.card_zpowers, Subgroup.orderOf_mk, s.orderOf_J, pow_one]
    obtain ⟨S₂, hS₂⟩ := hJ'p.exists_le_sylow
    have hS₂card : Nat.card S₂ ≤ 2 := by
      have hle := hsub2 ((S₂ : Subgroup Cb).map Cb.subtype) (Subgroup.map_subtype_le _)
        ⟨J', hS₂ (Subgroup.mem_zpowers J'), rfl⟩ (S₂.isPGroup.map _)
      have := Subgroup.card_le_of_le hle
      rwa [Subgroup.card_map_of_injective Cb.subtype_injective, Nat.card_zpowers,
        s.orderOf_J] at this
    have hW' : IsPGroup 2 (W.subgroupOf Cb) :=
      hW.comap_of_injective Cb.subtype Cb.subtype_injective
    obtain ⟨S₁, hS₁⟩ := hW'.exists_le_sylow
    have h1 : Nat.card S₁ = Nat.card S₂ := by
      rw [Sylow.card_eq_multiplicity, Sylow.card_eq_multiplicity]
    calc Nat.card W = Nat.card (W.subgroupOf Cb) :=
          (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hWC).toEquiv).symm
      _ ≤ Nat.card S₁ := Subgroup.card_le_of_le hS₁
      _ = Nat.card S₂ := h1
      _ ≤ 2 := hS₂card
  obtain ⟨O, hOC, hOodd, hOidx, hOmem⟩ := Sec53.exists_index_two hJCb s.orderOf_J h2sub
  have hCbN : Cb ≤ N := by
    intro c hc
    apply Sec53.mem_normalizer_of_conj_le
    intro y hy
    obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    rw [← conj_zpow, show c * b * c⁻¹ = b by
      rw [(CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc), mul_inv_cancel_right]]
    exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers b) i
  have hNCb : ∀ n ∈ N, ∀ c ∈ Cb, n * c * n⁻¹ ∈ Cb := by
    intro n hn c hc
    obtain ⟨k, hk⟩ := Sec53.exists_zpow_of_mem_normalizer (Subgroup.inv_mem _ hn)
    have hbk := hk b (Subgroup.mem_zpowers b)
    rw [inv_inv] at hbk
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hcb : c * b ^ k = b ^ k * c :=
      (Commute.zpow_right (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc) k).eq
    calc n * c * n⁻¹ * b = n * c * (n⁻¹ * b * n) * n⁻¹ := by group
      _ = n * (c * b ^ k) * n⁻¹ := by rw [hbk]; group
      _ = n * (b ^ k * c) * n⁻¹ := by rw [hcb]
      _ = (n * b ^ k * n⁻¹) * (n * c * n⁻¹) := by group
      _ = b * (n * c * n⁻¹) := by rw [← hbk]; group
  have hNO : ∀ n ∈ N, ∀ o ∈ O, n * o * n⁻¹ ∈ O := by
    intro n hn o ho
    refine hOmem _ (hNCb n hn o (hOC ho)) ?_
    rw [orderOf_conj_mul]
    exact Odd.of_dvd_nat hOodd (Subgroup.orderOf_dvd_natCard O ho)
  have hcommO : ∀ n ∈ N, ∀ x ∈ N, Odd (orderOf x) → n * x * n⁻¹ * x⁻¹ ∈ O :=
    fun n hn x hx hodd => Sec53.commutator_mem_of_index_two hOC hCbN hOidx hNCb hNO
      (fun n hn m hm => Sec53.commutator_mem_centralizer hn hm) hn hx hodd
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨P⟩ : Nonempty (Sylow 3 N) := inferInstance
  set PG := (P : Subgroup N).map N.subtype with hPGdef
  have hPGN : PG ≤ N := Subgroup.map_subtype_le _
  have hPG3 : IsPGroup 3 PG := P.isPGroup.map _
  have hPGcard : Nat.card PG = 3 ^ (Nat.card N).factorization 3 := by
    rw [Subgroup.card_map_of_injective N.subtype_injective, Sylow.card_eq_multiplicity]
  set M := O ⊔ PG with hMdef
  have hPGnO : PG ≤ Subgroup.normalizer (O : Set G) := fun x hx =>
    Sec53.mem_normalizer_of_conj_le fun o ho => hNO x (hPGN hx) o ho
  have hMN : ∀ n ∈ N, n ∈ Subgroup.normalizer (M : Set G) := by
    intro n hn
    apply Sec53.mem_normalizer_of_conj_le
    intro y hy
    obtain ⟨o, ho, p, hp, rfl⟩ := (mem_sup_iff_of_le_normalizer hPGnO).mp hy
    have hpodd : Odd (orderOf p) := by
      obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp hPG3) ⟨p, hp⟩
      rw [Subgroup.orderOf_mk] at hk
      rw [hk]
      exact Odd.pow (by decide)
    have h1 := hcommO n hn p (hPGN hp) hpodd
    have e : n * (o * p) * n⁻¹ = (n * o * n⁻¹) * (n * p * n⁻¹ * p⁻¹) * p := by group
    rw [e]
    exact M.mul_mem (M.mul_mem (Subgroup.mem_sup_left (hNO n hn o ho))
      (Subgroup.mem_sup_left h1)) (Subgroup.mem_sup_right hp)
  have hMle : M ≤ N := sup_le (hOC.trans hCbN) hPGN
  have hModd : ¬ 2 ∣ Nat.card M := by
    have hON : (O.subgroupOf M).Normal := by
      constructor
      intro a ha m
      rw [Subgroup.mem_subgroupOf] at ha ⊢
      exact hNO m (hMle m.2) a ha
    let π : PG.subgroupOf M →* M ⧸ O.subgroupOf M :=
      (QuotientGroup.mk' (O.subgroupOf M)).comp (PG.subgroupOf M).subtype
    have hπ : Function.Surjective π := by
      intro q
      obtain ⟨⟨y, hy⟩, rfl⟩ := QuotientGroup.mk_surjective q
      obtain ⟨o, ho, p, hp, rfl⟩ := (mem_sup_iff_of_le_normalizer hPGnO).mp hy
      refine ⟨⟨⟨p, Subgroup.mem_sup_right hp⟩, hp⟩, ?_⟩
      change ((⟨p, _⟩ : M) : M ⧸ O.subgroupOf M) = ((⟨o * p, hy⟩ : M) : M ⧸ O.subgroupOf M)
      rw [QuotientGroup.eq]
      change (p⁻¹ * (o * p)) ∈ O
      rw [show p⁻¹ * (o * p) = p⁻¹ * o * p⁻¹⁻¹ by group]
      exact hNO p⁻¹ (N.inv_mem (hPGN hp)) o ho
    have hdvd1 : Nat.card (M ⧸ O.subgroupOf M) ∣ Nat.card PG := by
      have := Subgroup.card_dvd_of_surjective hπ
      rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe le_sup_right).toEquiv] at this
    have hOM : Nat.card (O.subgroupOf M) = Nat.card O :=
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe le_sup_left).toEquiv
    have hL := Subgroup.card_eq_card_quotient_mul_card_subgroup (O.subgroupOf M)
    rw [hOM] at hL
    rw [hL]
    intro h2
    rcases (Nat.Prime.dvd_mul Nat.prime_two).mp h2 with h | h
    · rw [hPGcard] at hdvd1
      exact absurd (Nat.Prime.dvd_of_dvd_pow Nat.prime_two (h.trans hdvd1)) (by decide)
    · exact (Nat.not_even_iff_odd.mpr hOodd) (even_iff_two_dvd.mpr h)
  obtain ⟨T₁, hT₁K, hT₁T₁, hT₁1, hT₁inv⟩ := f5.exists_inverting_involution
  have hoT₁ : orderOf T₁ = 2 := by
    have hdvd : orderOf T₁ ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hT₁T₁])
    rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h | h
    · exact absurd (orderOf_eq_one_iff.mp h) hT₁1
    · exact h
  have hT₁N : T₁ ∈ N := by
    apply Sec53.mem_normalizer_of_conj_le
    intro y hy
    obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    rw [← conj_zpow, hT₁inv b hb, inv_zpow']
    exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers b) _
  have hJN : s.J ∈ N := hCbN hJCb
  have hJT : Commute s.J T₁ := (s.commute_J (s.K_le_H hT₁K)).symm
  have hJneT : T₁ ≠ s.J := fun h => s.J_not_mem_K (h ▸ hT₁K)
  obtain ⟨-, hVcard, -⟩ := commuting_distinct_involutions_four_group s.orderOf_J hoT₁ hJT hJneT
  set V := Subgroup.zpowers s.J ⊔ Subgroup.zpowers T₁ with hVdef
  have hVN : V ≤ N := sup_le (Subgroup.zpowers_le.mpr hJN) (Subgroup.zpowers_le.mpr hT₁N)
  have hVM : V ≤ Subgroup.normalizer (M : Set G) := fun v hv => hMN v (hVN hv)
  have hV2 : IsPGroup 2 V := IsPGroup.of_card (n := 2) (by rw [hVcard]; norm_num)
  let := JT.conjAct V M hVM
  obtain ⟨Q, hQinv⟩ := DisconnectedInvolutionGraph.Helpers.coprime_pgroup_exists_invariant_sylow
    (A := V) 2 3 hV2 hModd
  set QG := (Q : Subgroup M).map M.subtype with hQGdef
  have hQGcard : Nat.card QG = 3 ^ (Nat.card M).factorization 3 := by
    rw [Subgroup.card_map_of_injective M.subtype_injective, Sylow.card_eq_multiplicity]
  have hQGodd : Odd (Nat.card QG) := by
    rw [hQGcard]
    exact Odd.pow (by decide)
  have hQG3 : ∀ y ∈ QG, y ^ (3 ^ (Nat.card M).factorization 3) = 1 := by
    intro y hy
    rw [← hQGcard]
    have := pow_card_eq_one' (x := (⟨y, hy⟩ : QG))
    exact congrArg Subtype.val this
  have hQGN : ∀ v ∈ V, v ∈ Subgroup.normalizer (QG : Set G) := by
    intro v hv
    apply Sec53.mem_normalizer_of_conj_le
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨_, hQinv ⟨v, hv⟩ y hy, rfl⟩
  have hcent : ∀ u t : G, orderOf u = 2 → t ∈ Subgroup.centralizer ({u} : Set G) →
      t * t = 1 → t ∈ Subgroup.normalizer (QG : Set G) →
      ∀ y ∈ QG ⊓ Subgroup.centralizer ({u} : Set G), y * t = t * y := by
    intro u t hu htu htt htN y hy
    obtain ⟨hyQ, hyu⟩ := Subgroup.mem_inf.mp hy
    by_contra hyt
    set z := y⁻¹ * (t * y * t⁻¹)
    have htinv : t⁻¹ = t := inv_eq_of_mul_eq_one_right htt
    have hzQ : z ∈ QG := QG.mul_mem (QG.inv_mem hyQ)
      ((Subgroup.mem_normalizer_iff.mp htN y).mp hyQ)
    have hzu : z ∈ Subgroup.centralizer ({u} : Set G) :=
      Subgroup.mul_mem _ (Subgroup.inv_mem _ hyu)
        (Subgroup.mul_mem _ (Subgroup.mul_mem _ htu hyu) (Subgroup.inv_mem _ htu))
    have hz1 : z ≠ 1 := by
      intro h
      apply hyt
      have : t * y * t⁻¹ = y := by
        have := congrArg (fun w => y * w) h
        simpa [z] using this
      calc y * t = t * y * t⁻¹ * t := by rw [this]
        _ = t * y := by group
    have hzinv : t * z * t⁻¹ = z⁻¹ := by
      simp only [z]
      rw [htinv]
      calc t * (y⁻¹ * (t * y * t)) * t = t * y⁻¹ * t * y * (t * t) := by group
        _ = t * y⁻¹ * t * y := by rw [htt, mul_one]
        _ = (y⁻¹ * (t * y * t))⁻¹ := by simp only [mul_inv_rev, inv_inv, htinv]; group
    exact s.no_real_three h22 hp hu hzu htu hz1 (hQG3 z hzQ) htt hzinv
  have hJT1 : (s.J * T₁) * (s.J * T₁) = 1 := by
    calc s.J * T₁ * (s.J * T₁) = (s.J * s.J) * (T₁ * T₁) := by
          rw [show s.J * T₁ * (s.J * T₁) = s.J * (T₁ * s.J) * T₁ by group, ← hJT.eq]; group
      _ = 1 := by rw [s.J_mul_J, hT₁T₁, one_mul]
  have hoJT : orderOf (s.J * T₁) = 2 := by
    have hdvd : orderOf (s.J * T₁) ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hJT1])
    rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h | h
    · exfalso
      have h1 := orderOf_eq_one_iff.mp h
      apply hJneT
      calc T₁ = s.J⁻¹ * (s.J * T₁) := by group
        _ = s.J := by rw [h1, mul_one, s.J_inv]
    · exact h
  have hJV : s.J ∈ V := Subgroup.mem_sup_left (Subgroup.mem_zpowers _)
  have hT₁V : T₁ ∈ V := Subgroup.mem_sup_right (Subgroup.mem_zpowers _)
  have hJcJT : s.J ∈ Subgroup.centralizer ({s.J * T₁} : Set G) := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    rw [show s.J * T₁ * s.J = s.J * (T₁ * s.J) by group, ← hJT.eq]
  have hT₁cJ : T₁ ∈ Subgroup.centralizer ({s.J} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hJT.eq.symm
  have hJcT₁ : s.J ∈ Subgroup.centralizer ({T₁} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hJT.eq
  have hQGcen : QG ≤ Subgroup.centralizer ({s.J} : Set G) ⊓
      Subgroup.centralizer ({T₁} : Set G) := by
    have hgen := four_group_odd_centralizer_generation QG s.J T₁ s.orderOf_J hoT₁ hJT
      hJneT.symm hQGodd (by
        rw [denominatorFourGroup_eq]
        exact fun v hv => hQGN v hv)
    rw [hgen]
    refine sup_le (sup_le ?_ ?_) ?_
    · intro y hy
      refine Subgroup.mem_inf.mpr ⟨(Subgroup.mem_inf.mp hy).2, ?_⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact hcent s.J T₁ s.orderOf_J hT₁cJ hT₁T₁ (hQGN T₁ hT₁V) y hy
    · intro y hy
      refine Subgroup.mem_inf.mpr ⟨?_, (Subgroup.mem_inf.mp hy).2⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact hcent T₁ s.J hoT₁ hJcT₁ s.J_mul_J (hQGN s.J hJV) y hy
    · intro y hy
      have hyJ := hcent (s.J * T₁) s.J hoJT hJcJT s.J_mul_J (hQGN s.J hJV) y hy
      have hyJT := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp hy).2
      refine Subgroup.mem_inf.mpr ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hyJ,
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
      calc y * T₁ = s.J⁻¹ * ((s.J * y) * T₁) := by group
        _ = s.J⁻¹ * ((y * s.J) * T₁) := by rw [hyJ]
        _ = s.J⁻¹ * (y * (s.J * T₁)) := by group
        _ = s.J⁻¹ * ((s.J * T₁) * y) := by rw [hyJT]
        _ = T₁ * y := by group
  have hQGKE : QG ≤ s.K ⊔ s.fr.E := by
    intro y hy
    refine s.fr.mem_KE_of_odd ((hQGcen hy).1) ?_
    exact Odd.of_dvd_nat hQGodd (Subgroup.orderOf_dvd_natCard QG hy)
  have hQGK : QG ⊓ s.K = ⊥ := by
    have hle : QG ⊓ s.K ≤ s.K ⊓ Subgroup.centralizer ({T₁} : Set G) :=
      fun y hy => Subgroup.mem_inf.mpr ⟨(Subgroup.mem_inf.mp hy).2,
        (hQGcen (Subgroup.mem_inf.mp hy).1).2⟩
    have hcard := s.card_K_inf_centralizer h4 hT₁K hoT₁
    have hdvd1 : Nat.card (QG ⊓ s.K : Subgroup G) ∣ s.q + 1 := by
      rw [← hcard]
      exact Subgroup.card_dvd_of_le hle
    have hdvd2 : Nat.card (QG ⊓ s.K : Subgroup G) ∣ 3 ^ (Nat.card M).factorization 3 := by
      rw [← hQGcard]
      exact Subgroup.card_dvd_of_le inf_le_left
    have hq : s.q = 3 ^ s.f := by rw [Hyp.q, hp]
    have hcop : Nat.Coprime (3 ^ (Nat.card M).factorization 3) (s.q + 1) := by
      apply Nat.Coprime.pow_left
      rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_three, hq]
      intro h3
      have h3f : 3 ∣ 3 ^ s.f := dvd_pow_self 3 s.f_pos.ne'
      have := (Nat.dvd_add_right h3f).mp h3
      norm_num at this
    have h1 : Nat.card (QG ⊓ s.K : Subgroup G) = 1 :=
      Nat.eq_one_of_dvd_coprimes hcop hdvd2 hdvd1
    exact Subgroup.eq_bot_of_card_eq _ h1
  have hQGE : Nat.card QG ∣ Nat.card s.fr.E := by
    set KE := s.K ⊔ s.fr.E
    have hKn : (s.K.subgroupOf KE).Normal := by
      rw [Subgroup.normal_subgroupOf_iff_le_normalizer le_sup_left]
      exact sup_le (Subgroup.le_normalizer) s.fr.E_le_normalizer_K
    let π : KE →* KE ⧸ s.K.subgroupOf KE := QuotientGroup.mk' _
    have hEbij : Function.Bijective (π.comp (Subgroup.inclusion (le_sup_right :
        s.fr.E ≤ KE))) := by
      constructor
      · rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
        intro e he
        rw [MonoidHom.mem_ker, MonoidHom.comp_apply] at he
        have hk : ((Subgroup.inclusion (le_sup_right : s.fr.E ≤ KE) e : KE) : G) ∈ s.K :=
          (QuotientGroup.eq_one_iff (N := s.K.subgroupOf KE) _).mp he
        have : (e : G) ∈ s.K ⊓ s.fr.E := Subgroup.mem_inf.mpr ⟨hk, e.2⟩
        rw [s.fr.K_inf_E, Subgroup.mem_bot] at this
        rw [Subgroup.mem_bot]
        exact Subtype.ext this
      · intro q
        obtain ⟨⟨y, hy⟩, rfl⟩ := QuotientGroup.mk_surjective q
        obtain ⟨k, hk, e, he, rfl⟩ :=
          (mem_sup_iff_of_le_normalizer s.fr.E_le_normalizer_K).mp hy
        refine ⟨⟨e, he⟩, ?_⟩
        change ((⟨e, _⟩ : KE) : KE ⧸ s.K.subgroupOf KE) = ((⟨k * e, hy⟩ : KE) : KE ⧸ _)
        rw [QuotientGroup.eq]
        change e⁻¹ * (k * e) ∈ s.K
        exact (Subgroup.mem_normalizer_iff.mp (s.fr.E_le_normalizer_K (s.fr.E.inv_mem he)) k).mp
          hk |> fun h => by simpa [mul_assoc] using h
    have hQinj : Function.Injective (π.comp (Subgroup.inclusion hQGKE)) := by
      rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
      intro y hy
      rw [MonoidHom.mem_ker, MonoidHom.comp_apply] at hy
      have hk : ((Subgroup.inclusion hQGKE y : KE) : G) ∈ s.K :=
        (QuotientGroup.eq_one_iff (N := s.K.subgroupOf KE) _).mp hy
      have : (y : G) ∈ QG ⊓ s.K := Subgroup.mem_inf.mpr ⟨y.2, hk⟩
      rw [hQGK, Subgroup.mem_bot] at this
      rw [Subgroup.mem_bot]
      exact Subtype.ext this
    have h1 := Subgroup.card_dvd_of_injective _ hQinj
    rwa [← Nat.card_eq_of_bijective _ hEbij] at h1
  have hNpos : Nat.card N ≠ 0 := Nat.card_pos.ne'
  have hMpos : Nat.card M ≠ 0 := Nat.card_pos.ne'
  have hEpos : Nat.card s.fr.E ≠ 0 := Nat.card_pos.ne'
  calc (Nat.card N).factorization 3 ≤ (Nat.card M).factorization 3 := by
        rw [← Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_three hMpos, ← hPGcard]
        exact Subgroup.card_dvd_of_le le_sup_right
    _ ≤ (Nat.card s.fr.E).factorization 3 := by
        rw [← Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_three hEpos, ← hQGcard]
        exact hQGE

end CFSG.Walter.W67
