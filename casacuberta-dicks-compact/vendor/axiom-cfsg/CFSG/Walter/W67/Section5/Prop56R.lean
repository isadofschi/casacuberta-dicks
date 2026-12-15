/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section5/Prop56R.lean`.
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
public import CFSG.Dihedral.DisconnectedInvolutionGraph.CoprimeSylow
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.GroupTheory.SolvableHallNodes
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.TwoRankTransport
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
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
public import CFSG.LocalAnalysis.ZStar.TransferReduction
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
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.JRFacts
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4D
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section4IE
public import CFSG.Walter.ReeOrder.JT.Section6E
public import CFSG.Walter.ReeOrder.JT.Section7T
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.Section5.Borel54
public import CFSG.Walter.W67.Section5.Lemma53
public import CFSG.Walter.W67.Section5.Lemma54
public import CFSG.Walter.W67.Section5.Prop52
public import CFSG.Walter.W67.Section5.Prop56GL
public import CFSG.Walter.W67.Section5.Real3
public import CFSG.Walter.W67.Section5.Sylow52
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

open scoped MatrixGroups Pointwise
open CFSG.GorensteinWalter

variable {G : Type} [Group G] [Finite G]

namespace Frame5

variable {s : Std G} (f5 : Frame5 s)

theorem P₁_ne_bot : f5.P₁ ≠ ⊥ := by
  intro h
  have := f5.card_P₁
  rw [h, Subgroup.card_bot] at this
  have := s.three_lt_q
  omega

theorem isPGroup_P₁ (hp : s.p = 3) : IsPGroup 3 f5.P₁ :=
  IsPGroup.of_card (n := s.f) (by rw [f5.card_P₁, Hyp.q, hp])

theorem isElementaryAbelian_P₁ (hp : s.p = 3) : IsElementaryAbelian 3 f5.P₁ :=
  { toIsMulCommutative := ⟨⟨fun x y => Subtype.ext (f5.P₁_comm x.1 x.2 y.1 y.2)⟩⟩
    exponent_dvd_p := Monoid.exponent_dvd_of_forall_pow_eq_one fun x =>
      Subtype.ext (by simpa [hp] using f5.P₁_pow x.1 x.2) }

theorem B_comm : ∀ a ∈ f5.B, ∀ b ∈ f5.B, a * b = b * a := by
  have := f5.B_cyclic
  intro a ha b hb
  exact congrArg Subtype.val ((IsCyclic.commGroup (α := f5.B)).mul_comm ⟨a, ha⟩ ⟨b, hb⟩)

theorem J_mem_centralizer_P₁ : s.J ∈ Subgroup.centralizer (f5.P₁ : Set G) := by
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  exact s.commute_J (s.K_le_H (f5.P₁_le hy))

theorem B_le_normalizer_P₁ : f5.B ≤ Subgroup.normalizer (f5.P₁ : Set G) :=
  fun _ hb => f5.B_le_normalizer (Subgroup.mem_sup_left hb)

theorem E_le_normalizer_P₁ : s.fr.E ≤ Subgroup.normalizer (f5.P₁ : Set G) :=
  fun _ he => f5.B_le_normalizer (Subgroup.mem_sup_right he)

theorem JBE_le_normalizer_P₁ : f5.JBE ≤ Subgroup.normalizer (f5.P₁ : Set G) :=
  sup_le (sup_le (Subgroup.zpowers_le.mpr
    (Subgroup.centralizer_le_normalizer _ f5.J_mem_centralizer_P₁))
    f5.B_le_normalizer_P₁) f5.E_le_normalizer_P₁

theorem JBE_le_H : f5.JBE ≤ s.H :=
  sup_le (sup_le (Subgroup.zpowers_le.mpr (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl))
    (f5.B_le.trans s.K_le_H)) s.fr.E_le_H

theorem irred_P₁ {V : Subgroup G} (hV : V ≤ f5.P₁)
    (hVB : ∀ b ∈ f5.B, ∀ v ∈ V, b * v * b⁻¹ ∈ V) : V = ⊥ ∨ V = f5.P₁ := by
  obtain ⟨g, hP₁g, hBg⟩ := f5.exists_std
  rcases f5.irred (h := g) hBg (V := V) (hV.trans hP₁g.le) hVB with h | h
  · exact Or.inl h
  · exact Or.inr (h.trans hP₁g.symm)

theorem irred_JBE : ∀ Q : Subgroup G, Q ≤ f5.P₁ →
    f5.JBE ≤ Subgroup.normalizer (Q : Set G) → Q = ⊥ ∨ Q = f5.P₁ := fun _ hQ hN =>
  f5.irred_P₁ hQ fun _ hb v hv => (Subgroup.mem_normalizer_iff.mp
    (hN (Subgroup.mem_sup_left (Subgroup.mem_sup_right hb))) v).mp hv

theorem fpf_P₁ : ∀ b ∈ f5.B, b ≠ 1 → ∀ y ∈ f5.P₁, b * y = y * b → y = 1 := by
  intro b hb hb1 y hy hby
  have : y ∈ f5.P₁ ⊓ Subgroup.centralizer ({b} : Set G) :=
    Subgroup.mem_inf.mpr ⟨hy, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hby.symm⟩
  rwa [f5.fixedPointFree b hb hb1, Subgroup.mem_bot] at this

theorem B_inf_centralizer_P₁ : f5.B ⊓ Subgroup.centralizer (f5.P₁ : Set G) = ⊥ := by
  rw [eq_bot_iff]
  intro b hb
  obtain ⟨hbB, hbC⟩ := Subgroup.mem_inf.mp hb
  rw [Subgroup.mem_bot]
  by_contra hb1
  obtain ⟨y, hy, hy1⟩ := (Subgroup.bot_or_exists_ne_one f5.P₁).resolve_left f5.P₁_ne_bot
  exact hy1 (f5.fpf_P₁ b hbB hb1 y hy (Subgroup.mem_centralizer_iff.mp hbC y hy).symm)

theorem mem_P₁_of_odd
    (h26i : S_lemma_2_6_i) {c : G} (hcH : c ∈ s.H)
    (hcC : c ∈ Subgroup.centralizer (f5.P₁ : Set G)) (hodd : Odd (orderOf c)) : c ∈ f5.P₁ := by
  have hcKE := s.fr.mem_KE_of_odd hcH hodd
  have hBN := f5.B_le_normalizer_P₁
  have hEN : s.fr.E ≤ Subgroup.normalizer ((f5.P₁ ⊔ f5.B : Subgroup G) : Set G) :=
    fun e he => Sec52.mem_normalizer_sup (f5.E_le_normalizer_P₁ he) (f5.E_le_normalizer_B he)
  have hk : c ∈ Subgroup.normalizer (f5.P₁ : Set G) ⊓ (s.K ⊔ s.fr.E) :=
    Subgroup.mem_inf.mpr ⟨Subgroup.centralizer_le_normalizer _ hcC, hcKE⟩
  rw [f5.normalizer_eq] at hk
  obtain ⟨y, hy, e, he, rfl⟩ := (mem_sup_iff_of_le_normalizer hEN).mp hk
  obtain ⟨u, hu, b, hb, rfl⟩ := (mem_sup_iff_of_le_normalizer hBN).mp hy
  have huC : u ∈ Subgroup.centralizer (f5.P₁ : Set G) :=
    Subgroup.mem_centralizer_iff.mpr fun z hz => f5.P₁_comm z hz _ hu
  have hbeC : b * e ∈ Subgroup.centralizer (f5.P₁ : Set G) := by
    have := Subgroup.mul_mem _ (Subgroup.inv_mem _ huC) hcC
    rwa [show u⁻¹ * (u * b * e) = b * e by group] at this
  have hbeB : ∀ b' ∈ f5.B, b * e * b' = b' * (b * e) := by
    intro b' hb'
    have hbeN : b * e ∈ Subgroup.normalizer (f5.B : Set G) :=
      Subgroup.mul_mem _ (Subgroup.le_normalizer hb) (f5.E_le_normalizer_B he)
    have h1 : b * e * b' * (b * e)⁻¹ * b'⁻¹ ∈ f5.B :=
      f5.B.mul_mem ((Subgroup.mem_normalizer_iff.mp hbeN b').mp hb') (f5.B.inv_mem hb')
    have h2 : b * e * b' * (b * e)⁻¹ * b'⁻¹ ∈ Subgroup.centralizer (f5.P₁ : Set G) := by
      have h3 : b' * (b * e)⁻¹ * b'⁻¹ ∈ Subgroup.centralizer (f5.P₁ : Set G) :=
        (Subgroup.mem_normalizer_iff.mp (Sec54.mem_normalizer_centralizer (hBN hb'))
          (b * e)⁻¹).mp (Subgroup.inv_mem _ hbeC)
      rw [show b * e * b' * (b * e)⁻¹ * b'⁻¹ = (b * e) * (b' * (b * e)⁻¹ * b'⁻¹) by group]
      exact Subgroup.mul_mem _ hbeC h3
    have h4 : b * e * b' * (b * e)⁻¹ * b'⁻¹ ∈ f5.B ⊓ Subgroup.centralizer (f5.P₁ : Set G) :=
      Subgroup.mem_inf.mpr ⟨h1, h2⟩
    rw [f5.B_inf_centralizer_P₁, Subgroup.mem_bot] at h4
    calc b * e * b' = (b * e * b' * (b * e)⁻¹ * b'⁻¹) * (b' * (b * e)) := by group
      _ = b' * (b * e) := by rw [h4, one_mul]
  have he1 : e = 1 := by
    by_contra he1
    obtain ⟨b', hb', hne⟩ := f5.exists_not_comm_B h26i he he1
    apply hne
    calc e * b' = b⁻¹ * (b * e * b') := by group
      _ = b⁻¹ * (b' * (b * e)) := by rw [hbeB b' hb']
      _ = (b⁻¹ * b') * b * e := by group
      _ = (b' * b⁻¹) * b * e := by rw [f5.B_comm _ (f5.B.inv_mem hb) _ hb']
      _ = b' * e := by group
  subst he1
  have hb1 : b = 1 := by
    rw [mul_one] at hbeC
    have : b ∈ f5.B ⊓ Subgroup.centralizer (f5.P₁ : Set G) := Subgroup.mem_inf.mpr ⟨hb, hbeC⟩
    rwa [f5.B_inf_centralizer_P₁, Subgroup.mem_bot] at this
  rw [hb1, mul_one, mul_one]
  exact hu

theorem card_two_le :
    ∀ W : Subgroup G, W ≤ Subgroup.centralizer (f5.P₁ : Set G) →
    IsPGroup 2 W → Nat.card W ≤ 2 := by
  have hJC := f5.J_mem_centralizer_P₁
  apply Sec54.card_le_two hJC s.orderOf_J
  intro W hWC hJW hW w hw
  have hWab := s.toHyp.isMulCommutative_of_isPGroup hW
  have hwJc : Commute s.J w :=
    congrArg Subtype.val (hWab.is_comm.comm ⟨s.J, hJW⟩ ⟨w, hw⟩)
  have hww : w * w = 1 := s.fr.mul_self_of_isPGroup (hW.to_le (Subgroup.zpowers_le.mpr hw))
  have hwC : w ∈ Subgroup.centralizer (f5.P₁ : Set G) := hWC hw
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
  have hmC : m ∈ Subgroup.centralizer (f5.P₁ : Set G) := by
    have h1 : m = j⁻¹ * (j * m) := by group
    rw [h1]
    exact mul_mem (inv_mem (Subgroup.zpowers_le.mpr hJC hj)) hwC
  have hmP := f5.K_inf_centralizer_le hmK hmC
  have hm1 : m = 1 := by
    have h2 : orderOf m ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hmm])
    have hq : Odd (Nat.card f5.P₁) := by
      rw [f5.card_P₁, Hyp.q]
      exact s.odd_p.pow
    have h3 : orderOf m ∣ Nat.card f5.P₁ := Subgroup.orderOf_dvd_natCard _ hmP
    have h4 : Odd (orderOf m) := Odd.of_dvd_nat hq h3
    rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h | h
    · exact orderOf_eq_one_iff.mp h
    · rw [h] at h4
      exact absurd h4 (by decide)
  rw [hm1, mul_one]
  exact hj

theorem exists_R
    (h26i : S_lemma_2_6_i) (hp : s.p = 3) :
    ∃ R : Subgroup G, IsPGroup 3 R ∧ R ≤ Subgroup.centralizer (f5.P₁ : Set G) ∧ f5.P₁ ≤ R ∧
      s.H ⊓ Subgroup.normalizer (f5.P₁ : Set G) ≤ Subgroup.normalizer (R : Set G) ∧
      ∀ Q : Subgroup G, IsPGroup 3 Q → Q ≤ Subgroup.centralizer (f5.P₁ : Set G) →
        Nat.card Q ≤ Nat.card R := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set C := Subgroup.centralizer (f5.P₁ : Set G) with hCdef
  have hJC := f5.J_mem_centralizer_P₁
  obtain ⟨D, hDC, hDodd, -, hDodd'⟩ := Sec53.exists_index_two hJC s.orderOf_J f5.card_two_le
  have hDN : ∀ g ∈ Subgroup.normalizer (C : Set G), g ∈ Subgroup.normalizer (D : Set G) := by
    intro g hg
    apply Sec53.mem_normalizer_of_conj_le
    intro d hd
    apply hDodd' _ ((Subgroup.mem_normalizer_iff.mp hg d).mp (hDC hd))
    rw [orderOf_conj_mul]
    exact Odd.of_dvd_nat hDodd (Subgroup.orderOf_dvd_natCard D hd)
  have hodd3 : ∀ Q₀ : Subgroup G, IsPGroup 3 Q₀ → ∀ y ∈ Q₀, Odd (orderOf y) := by
    intro Q₀ hQ₀ y hy
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hQ₀
    have h1 : orderOf y ∣ 3 ^ k := hk ▸ Subgroup.orderOf_dvd_natCard Q₀ hy
    exact Odd.of_dvd_nat (Odd.pow (by decide)) h1
  set V := Subgroup.zpowers s.J with hVdef
  have hVD : V ≤ Subgroup.normalizer (D : Set G) :=
    Subgroup.zpowers_le.mpr (hDN _ (Subgroup.le_normalizer hJC))
  have hV2 : IsPGroup 2 V :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, s.orderOf_J, pow_one])
  have hD2 : ¬ 2 ∣ Nat.card D := fun h2 => (Nat.not_even_iff_odd.mpr hDodd)
    (even_iff_two_dvd.mpr h2)
  let := JT.conjAct V D hVD
  obtain ⟨Q, hQinv⟩ := DisconnectedInvolutionGraph.Helpers.coprime_pgroup_exists_invariant_sylow
    (A := V) 2 3 hV2 hD2
  set R := (Q : Subgroup D).map D.subtype with hRdef
  have hRD : R ≤ D := Subgroup.map_subtype_le _
  have hR3 : IsPGroup 3 R := Q.isPGroup.map _
  have hRcard : Nat.card R = 3 ^ (Nat.card D).factorization 3 := by
    rw [hRdef, Subgroup.card_map_of_injective D.subtype_injective, Sylow.card_eq_multiplicity]
  have hJR : s.J ∈ Subgroup.normalizer (R : Set G) := by
    apply Sec53.mem_normalizer_of_conj_le
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨_, hQinv ⟨s.J, Subgroup.mem_zpowers _⟩ y hy, rfl⟩
  have huniq : ∀ R' : Subgroup G, R' ≤ D → Nat.card R' = Nat.card R →
      s.J ∈ Subgroup.normalizer (R' : Set G) → R' = R := by
    intro R' hR'D hR'card hJR'
    have hcard' : Nat.card (R'.subgroupOf D) = 3 ^ (Nat.card D).factorization 3 := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hR'D).toEquiv, hR'card, hRcard]
    let Q' : Sylow 3 D := Sylow.ofCard (R'.subgroupOf D) hcard'
    have hQ'inv : ∀ v : V, ∀ x ∈ (Q' : Subgroup D), v • x ∈ (Q' : Subgroup D) := by
      intro v x hx
      have hvN : (v : G) ∈ Subgroup.normalizer (R' : Set G) := Subgroup.zpowers_le.mpr hJR' v.2
      exact (Subgroup.mem_normalizer_iff.mp hvN x).mp hx
    obtain ⟨c, hcfix, hc⟩ :=
      SolvableHall.coprime_invariant_sylow_conjugacy hV2 hD2 Q Q' hQinv hQ'inv
    have hcJ : (c : G) ∈ s.H := by
      have h1 := congrArg Subtype.val
        ((FixedPoints.mem_subgroup V D c).mp hcfix ⟨s.J, Subgroup.mem_zpowers _⟩)
      change s.J * (c : G) * s.J⁻¹ = c at h1
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      calc (c : G) * s.J = s.J * (c : G) * s.J⁻¹ * s.J := by rw [h1]
        _ = s.J * c := by group
    have hcP : (c : G) ∈ f5.P₁ := f5.mem_P₁_of_odd h26i hcJ (hDC c.2)
      (Odd.of_dvd_nat hDodd (Subgroup.orderOf_dvd_natCard D c.2))
    have hid : (MulAut.conj c⁻¹).toMonoidHom = MonoidHom.id D := by
      refine MonoidHom.ext fun z => Subtype.ext ?_
      have hcz : (c : G) * z = z * c := Subgroup.mem_centralizer_iff.mp (hDC z.2) c hcP
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, MonoidHom.id_apply,
        Subgroup.coe_mul, Subgroup.coe_inv, inv_inv]
      rw [mul_assoc, ← hcz, inv_mul_cancel_left]
    rw [hid, Subgroup.map_id] at hc
    have h1 : R'.subgroupOf D = (Q : Subgroup D) := by
      rw [hc]
      exact (Sylow.coe_ofCard _ hcard').symm
    calc R' = (R'.subgroupOf D).map D.subtype := by
          rw [Subgroup.subgroupOf_map_subtype, inf_of_le_left hR'D]
      _ = R := by rw [h1]
  refine ⟨R, hR3, hRD.trans hDC, ?_, ?_, ?_⟩
  ·
    have hP₁D : f5.P₁ ≤ D := fun u hu => hDodd' u
      (Subgroup.mem_centralizer_iff.mpr fun z hz => f5.P₁_comm z hz u hu)
      (hodd3 _ (f5.isPGroup_P₁ hp) u hu)
    have hn : (f5.P₁.subgroupOf D).Normal := ⟨fun n hn g => by
      rw [Subgroup.mem_subgroupOf] at hn ⊢
      have hgn : (g : G) * n = n * g :=
        (Subgroup.mem_centralizer_iff.mp (hDC g.2) n hn).symm
      simp only [Subgroup.coe_mul, Subgroup.coe_inv]
      rw [hgn, mul_inv_cancel_right]
      exact hn⟩
    have h3 : IsPGroup 3 (f5.P₁.subgroupOf D) :=
      (f5.isPGroup_P₁ hp).comap_of_injective D.subtype D.subtype_injective
    have hle := h3.le_sylow_of_normal Q
    intro u hu
    exact ⟨⟨u, hP₁D hu⟩, hle (Subgroup.mem_subgroupOf.mpr hu), rfl⟩
  ·
    intro g hg
    obtain ⟨hgH, hgN⟩ := Subgroup.mem_inf.mp hg
    have hgD := hDN g (Sec54.mem_normalizer_centralizer hgN)
    set R' := R.map (MulAut.conj g).toMonoidHom with hR'def
    have hR'D : R' ≤ D := by
      rintro _ ⟨r, hr, rfl⟩
      exact (Subgroup.mem_normalizer_iff.mp hgD r).mp (hRD hr)
    have hR'card : Nat.card R' = Nat.card R :=
      Subgroup.card_map_of_injective (MulAut.conj g).injective
    have hgJ : g * s.J = s.J * g := s.commute_J hgH
    have hJR' : s.J ∈ Subgroup.normalizer (R' : Set G) := by
      apply Sec53.mem_normalizer_of_conj_le
      rintro _ ⟨r, hr, rfl⟩
      refine ⟨s.J * r * s.J⁻¹, (Subgroup.mem_normalizer_iff.mp hJR r).mp hr, ?_⟩
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      have hJg : s.J * g⁻¹ = g⁻¹ * s.J := by
        calc s.J * g⁻¹ = g⁻¹ * (g * s.J) * g⁻¹ := by group
          _ = g⁻¹ * (s.J * g) * g⁻¹ := by rw [hgJ]
          _ = g⁻¹ * s.J := by group
      calc g * (s.J * r * s.J⁻¹) * g⁻¹ = (g * s.J) * r * (s.J⁻¹ * g⁻¹) := by group
        _ = (s.J * g) * r * (g⁻¹ * s.J⁻¹) := by
          rw [hgJ, show s.J⁻¹ * g⁻¹ = (g * s.J)⁻¹ by group, hgJ,
            show (s.J * g)⁻¹ = g⁻¹ * s.J⁻¹ by group]
        _ = s.J * (g * r * g⁻¹) * s.J⁻¹ := by group
    have hR'R := huniq R' hR'D hR'card hJR'
    apply Sec53.mem_normalizer_of_conj_le
    intro r hr
    have : g * r * g⁻¹ ∈ R' := ⟨r, hr, rfl⟩
    rwa [hR'R] at this
  ·
    intro Q₀ hQ₀ hQ₀C
    have hQ₀D : Q₀ ≤ D := fun y hy => hDodd' y (hQ₀C hy) (hodd3 Q₀ hQ₀ y hy)
    have hQ₀' : IsPGroup 3 (Q₀.subgroupOf D) :=
      hQ₀.comap_of_injective D.subtype D.subtype_injective
    obtain ⟨S, hS⟩ := hQ₀'.exists_le_sylow
    calc Nat.card Q₀ = Nat.card (Q₀.subgroupOf D) :=
          (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hQ₀D).toEquiv).symm
      _ ≤ Nat.card S := Subgroup.card_le_of_le hS
      _ = Nat.card R := by rw [Sylow.card_eq_multiplicity, hRcard]

theorem three_mul_le_three_pow : ∀ a : ℕ, 3 * a ≤ 3 ^ a
  | 0 => by norm_num
  | a + 1 => by
    have h := three_mul_le_three_pow a
    have h1 : 1 ≤ 3 ^ a := Nat.one_le_pow _ _ (by norm_num)
    rw [pow_succ]
    omega

theorem card_P₁_inf_centralizer_le (h26i : S_lemma_2_6_i) (hp : s.p = 3) {Y : Subgroup G}
    (hYE : Y ≤ s.fr.E) (hY : Y ≠ ⊥) :
    Nat.card (f5.P₁ ⊓ Subgroup.centralizer (Y : Set G) : Subgroup G) ≤
      3 ^ (s.f / Nat.card Y) := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have heX : s.eX Y = Nat.card Y := by
    rw [Hyp.eX, s.F_eq_bot, sup_bot_eq, Subgroup.card_bot, Nat.div_one]
  obtain ⟨hediv, ⟨eKY⟩, -⟩ := h26i G s.toHyp s.fr hYE hY
  rw [heX] at hediv
  have hmpos : 0 < s.f / s.eX Y := by
    rw [heX]
    exact Nat.div_pos (Nat.le_of_dvd s.f_pos hediv) Nat.card_pos
  have hle : f5.P₁ ⊓ Subgroup.centralizer (Y : Set G) ≤ s.KX Y := fun y hy =>
    Subgroup.mem_inf.mpr ⟨f5.P₁_le (Subgroup.mem_inf.mp hy).1, (Subgroup.mem_inf.mp hy).2⟩
  have hdvd := Subgroup.card_dvd_of_le hle
  have hFcard : Nat.card (GaloisField s.p (s.f / s.eX Y)) = s.p ^ (s.f / s.eX Y) :=
    GaloisField.card _ _ hmpos.ne'
  rw [Nat.card_congr eKY.toEquiv, psl2_card_formula _ ⟨s.p, s.f / s.eX Y, Fact.out, s.odd_p,
    hmpos, hFcard⟩, hFcard] at hdvd
  rw [heX] at hdvd hmpos
  rw [hp] at hdvd
  set m := s.f / Nat.card Y
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp ((f5.isPGroup_P₁ hp).to_le
    (inf_le_left : f5.P₁ ⊓ Subgroup.centralizer (Y : Set G) ≤ f5.P₁))
  rw [hk] at hdvd ⊢
  have hev := Borel5.even_mul_sq_sub_one (Odd.pow (by decide : Odd 3) : Odd (3 ^ m))
  have h1 : 3 ^ k ∣ 3 ^ m * ((3 ^ m) ^ 2 - 1) :=
    hdvd.trans (Nat.div_dvd_of_dvd (even_iff_two_dvd.mp hev))
  have hcop : Nat.Coprime (3 ^ k) ((3 ^ m) ^ 2 - 1) := by
    apply Nat.Coprime.pow_left
    rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
    intro h
    have h3 : 3 ∣ (3 ^ m) ^ 2 := dvd_pow (dvd_pow_self 3 hmpos.ne') two_ne_zero
    have := Nat.dvd_sub h3 h
    rw [Nat.sub_sub_self (Nat.one_le_pow _ _ (by positivity))] at this
    norm_num at this
  exact Nat.le_of_dvd (by positivity) (hcop.dvd_of_dvd_mul_right h1)

theorem three_mul_le_f (h26i : S_lemma_2_6_i) {P₀ : Subgroup G} (hP₀E : P₀ ≤ s.fr.E)
    {k : ℕ} (hk : Nat.card P₀ = 3 ^ k) : 3 * k ≤ s.f := by
  have heX : s.eX s.fr.E = Nat.card s.fr.E := by
    rw [Hyp.eX, s.F_eq_bot, sup_bot_eq, Subgroup.card_bot, Nat.div_one]
  obtain ⟨hediv, -, -⟩ := h26i G s.toHyp s.fr le_rfl s.E_ne_bot
  rw [heX] at hediv
  have h1 : 3 ^ k ∣ s.f := hk ▸ (Subgroup.card_dvd_of_le hP₀E).trans hediv
  exact (three_mul_le_three_pow k).trans (Nat.le_of_dvd s.f_pos h1)

theorem le_P₁_of_comm (h26i : S_lemma_2_6_i) (hp : s.p = 3) {P₀ : Subgroup G}
    (hP₀E : P₀ ≤ s.fr.E) (hP₀ : IsPGroup 3 P₀) {A : Subgroup G}
    (hA : A ≤ f5.P₁ ⊔ P₀) (hAc : ∀ a ∈ A, ∀ b ∈ A, a * b = b * a)
    (hAcard : Nat.card f5.P₁ ≤ Nat.card A) : A ≤ f5.P₁ := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  by_contra hnot
  obtain ⟨a₀, ha₀A, ha₀P⟩ := Set.not_subset.mp hnot
  have hP₀N : P₀ ≤ Subgroup.normalizer (f5.P₁ : Set G) := hP₀E.trans f5.E_le_normalizer_P₁
  obtain ⟨u, hu, y, hy, rfl⟩ := (mem_sup_iff_of_le_normalizer hP₀N).mp (hA ha₀A)
  have hy1 : y ≠ 1 := by
    rintro rfl
    exact ha₀P (by rw [mul_one]; exact hu)
  set Y := Subgroup.zpowers y with hYdef
  have hYE : Y ≤ s.fr.E := Subgroup.zpowers_le.mpr (hP₀E hy)
  have hY1 : Y ≠ ⊥ := by
    intro h
    apply hy1
    have : y ∈ Y := Subgroup.mem_zpowers y
    rwa [h, Subgroup.mem_bot] at this
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP₀
  have hY3 : 3 ≤ Nat.card Y := by
    rw [Nat.card_zpowers]
    have hdvd : orderOf y ∣ 3 ^ k := hk ▸ Subgroup.orderOf_dvd_natCard P₀ hy
    obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow Nat.prime_three).mp hdvd
    rw [hj]
    rcases j with _ | j
    · exact absurd (orderOf_eq_one_iff.mp (by rw [hj, pow_zero])) hy1
    · exact le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) (Nat.succ_le_succ
        (Nat.zero_le j)))
  have hle : A ⊓ f5.P₁ ≤ f5.P₁ ⊓ Subgroup.centralizer (Y : Set G) := by
    intro w hw
    obtain ⟨hwA, hwP⟩ := Subgroup.mem_inf.mp hw
    refine Subgroup.mem_inf.mpr ⟨hwP, ?_⟩
    rw [hYdef, Sec52.centralizer_zpowers_eq, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have h1 : (u * y) * w = w * (u * y) := hAc _ ha₀A w hwA
    have h2 : u * w = w * u := f5.P₁_comm u hu w hwP
    calc w * y = u⁻¹ * (u * w) * y := by group
      _ = u⁻¹ * (w * u) * y := by rw [h2]
      _ = u⁻¹ * (w * (u * y)) := by group
      _ = u⁻¹ * (u * y * w) := by rw [← h1]
      _ = y * w := by group
  have h1 := Subgroup.card_le_of_le hle
  have h2 := f5.card_P₁_inf_centralizer_le h26i hp hYE hY1
  have hAN : A ≤ Subgroup.normalizer (f5.P₁ : Set G) :=
    hA.trans (sup_le Subgroup.le_normalizer hP₀N)
  have h3 := Sec52.card_sup_mul_card_inf hAN
  have h4 := Sec52.card_sup_mul_card_inf hP₀N
  have h5 : Nat.card (A ⊔ f5.P₁ : Subgroup G) ≤ Nat.card (P₀ ⊔ f5.P₁ : Subgroup G) :=
    Subgroup.card_le_of_le (sup_le (hA.trans (le_of_eq (sup_comm _ _))) le_sup_right)
  have h6 : 0 < Nat.card (f5.P₁ ⊓ P₀ : Subgroup G) := Nat.card_pos
  have h7 : 0 < Nat.card f5.P₁ := Nat.card_pos
  have hcomm : f5.P₁ ⊓ A = A ⊓ f5.P₁ := inf_comm _ _
  rw [hcomm] at h3
  have h8 : Nat.card A ≤ Nat.card P₀ * Nat.card (A ⊓ f5.P₁ : Subgroup G) := by
    have h9 : Nat.card f5.P₁ * Nat.card A ≤
        Nat.card f5.P₁ * (Nat.card P₀ * Nat.card (A ⊓ f5.P₁ : Subgroup G)) := by
      rw [← h3]
      calc Nat.card (A ⊔ f5.P₁ : Subgroup G) * Nat.card (A ⊓ f5.P₁ : Subgroup G)
          ≤ Nat.card (P₀ ⊔ f5.P₁ : Subgroup G) * Nat.card (A ⊓ f5.P₁ : Subgroup G) :=
            Nat.mul_le_mul_right _ h5
        _ ≤ Nat.card (P₀ ⊔ f5.P₁ : Subgroup G) * Nat.card (f5.P₁ ⊓ P₀ : Subgroup G) *
            Nat.card (A ⊓ f5.P₁ : Subgroup G) :=
            Nat.mul_le_mul_right _ (Nat.le_mul_of_pos_right _ h6)
        _ = Nat.card f5.P₁ * (Nat.card P₀ * Nat.card (A ⊓ f5.P₁ : Subgroup G)) := by
            rw [h4, mul_assoc]
    exact Nat.le_of_mul_le_mul_left h9 h7
  rw [hk] at h8
  have hq : Nat.card f5.P₁ = 3 ^ s.f := by rw [f5.card_P₁, Hyp.q, hp]
  have h10 : 3 ^ s.f ≤ 3 ^ (k + s.f / Nat.card Y) := by
    rw [pow_add]
    calc 3 ^ s.f = Nat.card f5.P₁ := hq.symm
      _ ≤ Nat.card A := hAcard
      _ ≤ 3 ^ k * Nat.card (A ⊓ f5.P₁ : Subgroup G) := h8
      _ ≤ 3 ^ k * 3 ^ (s.f / Nat.card Y) := Nat.mul_le_mul_left _ (h1.trans h2)
  have h11 := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 3)).mp h10
  have h12 : s.f / Nat.card Y ≤ s.f / 3 := Nat.div_le_div_left hY3 (by norm_num)
  have h13 := three_mul_le_f h26i hP₀E hk
  have h14 := s.f_pos
  omega

theorem three_not_dvd_JB (hp : s.p = 3) :
    ¬ 3 ∣ Nat.card (Subgroup.zpowers s.J ⊔ f5.B : Subgroup G) := by
  have hB3 : ¬ 3 ∣ Nat.card f5.B := by
    intro h3
    have := f5.card_B
    rw [Hyp.q, hp] at this
    have h3' : 3 ∣ 3 ^ s.f := dvd_pow_self 3 s.f_pos.ne'
    have h3'' : 3 ∣ 3 ^ s.f - 1 := this ▸ (Dvd.dvd.mul_left h3 2)
    have := Nat.dvd_sub h3' h3''
    rw [Nat.sub_sub_self (Nat.one_le_pow _ _ (by norm_num))] at this
    norm_num at this
  have hzJ : f5.B ≤ Subgroup.normalizer ((Subgroup.zpowers s.J : Subgroup G) : Set G) := by
    intro b hb
    apply Sec53.mem_normalizer_of_conj_le
    intro z hz
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
    have hbJ : Commute b s.J := s.commute_J (s.K_le_H (f5.B_le hb))
    rw [show b * s.J ^ k * b⁻¹ = s.J ^ k by
      rw [(Commute.zpow_right hbJ k).eq, mul_inv_cancel_right]]
    exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) _
  have h1 := Sec52.card_sup_mul_card_inf hzJ
  rw [Nat.card_zpowers, s.orderOf_J, sup_comm] at h1
  intro h3
  have : 3 ∣ 2 * Nat.card f5.B := h3.trans (Dvd.intro _ h1)
  rcases (Nat.Prime.dvd_mul Nat.prime_three).mp this with h | h
  · norm_num at h
  · exact hB3 h

theorem card_JBE_dvd :
    Nat.card f5.JBE ∣ Nat.card (Subgroup.zpowers s.J ⊔ f5.B : Subgroup G) * Nat.card s.fr.E := by
  have hEN : s.fr.E ≤ Subgroup.normalizer
      ((Subgroup.zpowers s.J ⊔ f5.B : Subgroup G) : Set G) := by
    intro e he
    have hzJ : e ∈ Subgroup.normalizer ((Subgroup.zpowers s.J : Subgroup G) : Set G) := by
      apply Sec53.mem_normalizer_of_conj_le
      intro z hz
      obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
      have heJ : Commute e s.J := s.commute_J (s.fr.E_le_H he)
      rw [show e * s.J ^ k * e⁻¹ = s.J ^ k by
        rw [(Commute.zpow_right heJ k).eq, mul_inv_cancel_right]]
      exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) _
    exact Sec52.mem_normalizer_sup hzJ (f5.E_le_normalizer_B he)
  have h1 := Sec52.card_sup_mul_card_inf hEN
  rw [sup_comm] at h1
  exact Dvd.intro _ h1

theorem card_le_of_le_normalizer (hp : s.p = 3) {P : Subgroup G}
    (hN : Subgroup.normalizer (P : Set G) = f5.JBE ⊔ Subgroup.centralizer (P : Set G))
    {Q : Subgroup G} (hQ : IsPGroup 3 Q) (hQN : Q ≤ Subgroup.normalizer (P : Set G)) :
    Nat.card Q ≤ 3 ^ (Nat.card s.fr.E).factorization 3 *
      Nat.card (Q ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) := by
  set C := Subgroup.centralizer (P : Set G) with hCdef
  have hCN' : ∀ g ∈ Subgroup.normalizer (P : Set G), g ∈ Subgroup.normalizer (C : Set G) :=
    fun g hg => Sec54.mem_normalizer_centralizer hg
  have h1 := Sec52.card_sup_mul_card_inf (A := C) (C := Q) (fun g hg => hCN' g (hQN hg))
  have hJBEN : f5.JBE ≤ Subgroup.normalizer (P : Set G) := by rw [hN]; exact le_sup_left
  have h2 := Sec52.card_sup_mul_card_inf (A := C) (C := f5.JBE)
    (fun g hg => hCN' g (hJBEN hg))
  have h3 : Q ⊔ C ≤ f5.JBE ⊔ C := by
    rw [← hN]
    exact sup_le hQN (Subgroup.centralizer_le_normalizer _)
  have h4 := Subgroup.card_dvd_of_le h3
  have hx : Nat.card (C ⊓ Q : Subgroup G) = Nat.card (Q ⊓ C : Subgroup G) := by rw [inf_comm]
  have hdiv : Nat.card Q ∣ Nat.card f5.JBE * Nat.card (Q ⊓ C : Subgroup G) := by
    obtain ⟨t, ht⟩ := h4
    have hc : 0 < Nat.card C := Nat.card_pos
    refine ⟨t * Nat.card (C ⊓ f5.JBE : Subgroup G), ?_⟩
    have : Nat.card C * (Nat.card f5.JBE * Nat.card (Q ⊓ C : Subgroup G)) =
        Nat.card C * (Nat.card Q * (t * Nat.card (C ⊓ f5.JBE : Subgroup G))) := by
      calc Nat.card C * (Nat.card f5.JBE * Nat.card (Q ⊓ C : Subgroup G))
          = (Nat.card C * Nat.card f5.JBE) * Nat.card (Q ⊓ C : Subgroup G) := by ring
        _ = (Nat.card (f5.JBE ⊔ C : Subgroup G) * Nat.card (C ⊓ f5.JBE : Subgroup G)) *
            Nat.card (Q ⊓ C : Subgroup G) := by rw [h2]
        _ = (Nat.card (Q ⊔ C : Subgroup G) * t * Nat.card (C ⊓ f5.JBE : Subgroup G)) *
            Nat.card (Q ⊓ C : Subgroup G) := by rw [ht]
        _ = (Nat.card (Q ⊔ C : Subgroup G) * Nat.card (C ⊓ Q : Subgroup G)) * t *
            Nat.card (C ⊓ f5.JBE : Subgroup G) := by rw [hx]; ring
        _ = (Nat.card C * Nat.card Q) * t * Nat.card (C ⊓ f5.JBE : Subgroup G) := by rw [h1]
        _ = Nat.card C * (Nat.card Q * (t * Nat.card (C ⊓ f5.JBE : Subgroup G))) := by ring
    exact Nat.eq_of_mul_eq_mul_left hc this
  obtain ⟨m, hm⟩ := IsPGroup.iff_card.mp hQ
  obtain ⟨i, hi⟩ := IsPGroup.iff_card.mp (hQ.to_le (inf_le_left : Q ⊓ C ≤ Q))
  have hle : i ≤ m := by
    have := Subgroup.card_le_of_le (inf_le_left : Q ⊓ C ≤ Q)
    rw [hm, hi] at this
    exact (Nat.pow_le_pow_iff_right (by norm_num)).mp this
  rw [hm, hi] at hdiv ⊢
  have h5 : 3 ^ (m - i) ∣ Nat.card f5.JBE := by
    rw [← Nat.sub_add_cancel hle, pow_add] at hdiv
    exact Nat.dvd_of_mul_dvd_mul_right (pow_pos (by norm_num) i) hdiv
  have h6 : 3 ^ (m - i) ∣ Nat.card s.fr.E := by
    have h7 := h5.trans f5.card_JBE_dvd
    have hcop : Nat.Coprime (3 ^ (m - i))
        (Nat.card (Subgroup.zpowers s.J ⊔ f5.B : Subgroup G)) :=
      Nat.Coprime.pow_left _
        ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr (f5.three_not_dvd_JB hp))
    exact hcop.dvd_of_dvd_mul_left h7
  have h8 : m - i ≤ (Nat.card s.fr.E).factorization 3 :=
    (Nat.prime_three.pow_dvd_iff_le_factorization Nat.card_pos.ne').mp h6
  calc 3 ^ m = 3 ^ (m - i) * 3 ^ i := by rw [← pow_add, Nat.sub_add_cancel hle]
    _ ≤ 3 ^ (Nat.card s.fr.E).factorization 3 * 3 ^ i :=
      Nat.mul_le_mul_right _ (Nat.pow_le_pow_right (by norm_num) h8)

open Sec52 in
theorem false_of_card_centralizer
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3)
    (h3 : 3 ∣ Nat.card s.fr.E)
    (hC : ∀ Q : Subgroup G, IsPGroup 3 Q → Q ≤ Subgroup.centralizer (f5.P₁ : Set G) →
      Nat.card Q ≤ Nat.card f5.P₁) : False := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have h54 := lemma_5_4_of h22 h26i
  have hN := h54 G s hp f5 f5.P₁ (f5.isElementaryAbelian_P₁ hp) f5.P₁_ne_bot
    f5.JBE_le_normalizer_P₁ f5.irred_JBE
  obtain ⟨S₀⟩ : Nonempty (Sylow 3 s.fr.E) := inferInstance
  set P₀ := (S₀ : Subgroup s.fr.E).map s.fr.E.subtype with hP₀def
  have hP₀E : P₀ ≤ s.fr.E := Subgroup.map_subtype_le _
  have hP₀3 : IsPGroup 3 P₀ := S₀.isPGroup.map _
  set a := (Nat.card s.fr.E).factorization 3 with ha
  have hP₀card : Nat.card P₀ = 3 ^ a := by
    rw [hP₀def, Subgroup.card_map_of_injective s.fr.E.subtype_injective,
      Sylow.card_eq_multiplicity]
  have hapos : 0 < a := Nat.Prime.factorization_pos_of_dvd Nat.prime_three Nat.card_pos.ne' h3
  set Q := f5.P₁ ⊔ P₀ with hQdef
  have hP₀N : P₀ ≤ Subgroup.normalizer (f5.P₁ : Set G) := hP₀E.trans f5.E_le_normalizer_P₁
  have hinf : f5.P₁ ⊓ P₀ = ⊥ := by
    rw [eq_bot_iff]
    intro y hy
    have : y ∈ s.K ⊓ s.fr.E := Subgroup.mem_inf.mpr
      ⟨f5.P₁_le (Subgroup.mem_inf.mp hy).1, hP₀E (Subgroup.mem_inf.mp hy).2⟩
    rwa [s.fr.K_inf_E] at this
  have hQcard : Nat.card Q = Nat.card f5.P₁ * 3 ^ a := by
    rw [hQdef, Sec54.card_sup_eq_mul hP₀N hinf, hP₀card]
  have hQ3 : IsPGroup 3 Q := IsPGroup.of_card (n := s.f + a)
    (by rw [hQcard, f5.card_P₁, Hyp.q, hp, pow_add])
  have hQN : Q ≤ Subgroup.normalizer (f5.P₁ : Set G) := sup_le Subgroup.le_normalizer hP₀N
  have hQmax : ∀ Q' : Subgroup G, IsPGroup 3 Q' → Q ≤ Q' →
      Q' ≤ Subgroup.normalizer (f5.P₁ : Set G) → Q' ≤ Q := by
    intro Q' hQ' hQQ' hQ'N
    have h1 := f5.card_le_of_le_normalizer hp hN hQ' hQ'N
    have h2 := hC _ (hQ'.to_le inf_le_left) inf_le_right
    have hle : Nat.card Q' ≤ Nat.card Q := by
      rw [hQcard]
      calc Nat.card Q' ≤ 3 ^ a * Nat.card (Q' ⊓ Subgroup.centralizer (f5.P₁ : Set G) :
            Subgroup G) := h1
        _ ≤ 3 ^ a * Nat.card f5.P₁ := Nat.mul_le_mul_left _ h2
        _ = Nat.card f5.P₁ * 3 ^ a := mul_comm _ _
    exact (Subgroup.eq_of_le_of_card_ge hQQ' hle).ge
  have hconj : ∀ g : G, f5.P₁.map (MulAut.conj g).toMonoidHom ≤ Q →
      f5.P₁.map (MulAut.conj g).toMonoidHom = f5.P₁ := by
    intro g hg
    have hAc : ∀ a ∈ f5.P₁.map (MulAut.conj g).toMonoidHom,
        ∀ b ∈ f5.P₁.map (MulAut.conj g).toMonoidHom, a * b = b * a := by
      rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      rw [show g * a * g⁻¹ * (g * b * g⁻¹) = g * (a * b) * g⁻¹ by group, f5.P₁_comm a ha b hb]
      group
    have hcard : Nat.card f5.P₁ ≤ Nat.card (f5.P₁.map (MulAut.conj g).toMonoidHom) :=
      (Subgroup.card_map_of_injective (MulAut.conj g).injective).ge
    have hle := f5.le_P₁_of_comm h26i hp hP₀E hP₀3 hg hAc hcard
    exact Subgroup.eq_of_le_of_card_ge hle hcard
  have hweak : ∀ g : G, (∀ w ∈ f5.P₁, g * w * g⁻¹ ∈ Q) → ∀ w ∈ f5.P₁, g * w * g⁻¹ ∈ f5.P₁ := by
    intro g hg w hw
    have h1 := hconj g (by rintro _ ⟨v, hv, rfl⟩; exact hg v hv)
    have : g * w * g⁻¹ ∈ f5.P₁.map (MulAut.conj g).toMonoidHom := ⟨w, hw, rfl⟩
    rwa [h1] at this
  let P : Sylow 3 G :=
    { toSubgroup := Q
      maximal_isPGroup := ⟨hQ3, fun {S} hS hQS =>
        (Sec56.eq_of_le_of_weaklyClosed le_sup_left hQN hQmax hweak hS hQS).le⟩ }
  have hWC : BenderSuzuki.External.WeaklyClosedIn (P : Subgroup G) f5.P₁ :=
    ⟨le_sup_left, fun g hg => hconj g⁻¹ hg⟩
  have hres := Sec56.hallPResidual_normalizer_eq s.perfect P hWC f5.P₁_comm
  have h3P₀ : 3 ∣ Nat.card P₀ := by
    rw [hP₀card]
    exact dvd_pow_self 3 hapos.ne'
  obtain ⟨⟨x, hxP₀⟩, hox⟩ := exists_prime_orderOf_dvd_card' (G := P₀) 3 h3P₀
  rw [Subgroup.orderOf_mk] at hox
  have hxE : x ∈ s.fr.E := hP₀E hxP₀
  have hx1 : x ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at hox
    norm_num at hox
  have hxB := f5.exists_not_comm_B h26i hxE hx1
  apply Frame5.not_mem_hallPResidual h54 hp f5 (f5.isElementaryAbelian_P₁ hp) f5.P₁_ne_bot
    f5.JBE_le_normalizer_P₁ f5.irred_JBE f5.fpf_P₁ hxE hox hxB
  rw [hres]
  exact f5.E_le_normalizer_P₁ hxE

end Frame5

end CFSG.Walter.W67
