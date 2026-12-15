/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section5/Prop56N.lean`.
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
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4E
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6C
public import CFSG.Walter.ReeOrder.JT.Section6E
public import CFSG.Walter.ReeOrder.JT.Section7V
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.Section5.Lemma53
public import CFSG.Walter.W67.Section5.Lemma54
public import CFSG.Walter.W67.Section5.P56Free
public import CFSG.Walter.W67.Section5.P56Series
public import CFSG.Walter.W67.Section5.Prop52
public import CFSG.Walter.W67.Section5.Prop56GL
public import CFSG.Walter.W67.Section5.Prop56R
public import CFSG.Walter.W67.Section5.Sylow52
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

open scoped MatrixGroups Pointwise

variable {G : Type} [Group G] [Finite G]

namespace Sec56

theorem card_dvd_card_sub_one_of_fpf {B M : Type*} [Group B] [Finite B] [MulAction B M]
    [Finite M] (m₀ : M) (hm₀ : ∀ b : B, b • m₀ = m₀)
    (hfix : ∀ b : B, b ≠ 1 → ∀ y : M, b • y = y → y = m₀) : Nat.card B ∣ Nat.card M - 1 := by
  classical
  let := Fintype.ofFinite B
  let := Fintype.ofFinite M
  have hB := MulAction.sum_card_fixedBy_eq_card_orbits_mul_card_group B M
  have h1 : Fintype.card (MulAction.fixedBy M (1 : B)) = Fintype.card M :=
    Fintype.card_congr (Equiv.subtypeUnivEquiv fun y => one_smul B y)
  have h2 : ∀ b ∈ Finset.univ.erase (1 : B), Fintype.card (MulAction.fixedBy M b) = 1 := by
    intro b hb
    have hb1 : b ≠ 1 := Finset.ne_of_mem_erase hb
    rw [Fintype.card_eq_one_iff]
    exact ⟨⟨m₀, hm₀ b⟩, fun ⟨y, hy⟩ => Subtype.ext (hfix b hb1 y hy)⟩
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ 1), h1, Finset.sum_congr rfl h2,
    Finset.sum_const, Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ,
    smul_eq_mul, mul_one] at hB
  have hM : 0 < Fintype.card M := Fintype.card_pos_iff.mpr ⟨m₀⟩
  have hBpos : 0 < Fintype.card B := Fintype.card_pos
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card]
  have h3 : Fintype.card B ∣ (Fintype.card M - 1) + Fintype.card B := by
    rw [show Fintype.card M - 1 + Fintype.card B = Fintype.card M + (Fintype.card B - 1) by
      omega, hB]
    exact Dvd.intro_left _ rfl
  exact (Nat.dvd_add_left (dvd_refl _)).mp h3

theorem dvd_of_dvd_three_pow_sub_one {n m d : ℕ} (hn : 0 < n) (hd : 2 * d = 3 ^ n - 1)
    (hdvd : d ∣ 3 ^ m - 1) : n ∣ m := by
  have h1n : 1 ≤ 3 ^ n := Nat.one_le_pow _ _ (by norm_num)
  have hmod : 3 ^ n ≡ 1 [MOD d] :=
    ((Nat.modEq_iff_dvd' h1n).mpr ⟨2, by omega⟩).symm
  have hmodm : 3 ^ m ≡ 1 [MOD d] :=
    ((Nat.modEq_iff_dvd' (Nat.one_le_pow _ _ (by norm_num))).mpr hdvd).symm
  set r := m % n with hr
  have hm : m = n * (m / n) + r := (Nat.div_add_mod m n).symm
  have hmodr : 3 ^ r ≡ 1 [MOD d] := by
    have h2 : 3 ^ m ≡ 3 ^ r [MOD d] := by
      rw [hm, pow_add, pow_mul]
      have := (hmod.pow (m / n)).mul_right (3 ^ r)
      rwa [one_pow, one_mul] at this
    exact h2.symm.trans hmodm
  have hrdvd : d ∣ 3 ^ r - 1 :=
    (Nat.modEq_iff_dvd' (Nat.one_le_pow _ _ (by norm_num))).mp hmodr.symm
  by_contra hnm
  have hr0 : r ≠ 0 := fun h => hnm (Nat.dvd_of_mod_eq_zero h)
  have hrn : r < n := Nat.mod_lt m hn
  have hpos : 0 < 3 ^ r - 1 := by
    have : 3 ≤ 3 ^ r := le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num)
      (Nat.one_le_iff_ne_zero.mpr hr0))
    omega
  have hle := Nat.le_of_dvd hpos hrdvd
  have h4 : 3 ^ r ≤ 3 ^ (n - 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have h5 : 3 ^ n = 3 ^ (n - 1) * 3 := by rw [← pow_succ, Nat.sub_add_cancel hn]
  have h6 : 1 ≤ 3 ^ (n - 1) := Nat.one_le_pow _ _ (by norm_num)
  omega

theorem le_of_pow_dvd {t e u w : ℕ} (hu : ¬ 3 ∣ u) (hw : w ≠ 0) (h : 3 ^ t ∣ 3 ^ e * u * w) :
    t ≤ e + w.factorization 3 := by
  have hu0 : u ≠ 0 := fun h0 => hu (h0 ▸ dvd_zero 3)
  have hne : 3 ^ e * u * w ≠ 0 := by positivity
  have h1 := (Nat.prime_three.pow_dvd_iff_le_factorization hne).mp h
  rw [Nat.factorization_mul (by positivity) hw, Nat.factorization_mul (by positivity) hu0,
    Nat.Prime.factorization_pow Nat.prime_three] at h1
  simp only [Finsupp.add_apply, Finsupp.single_eq_same] at h1
  rw [Nat.factorization_eq_zero_of_not_dvd hu] at h1
  omega

end Sec56

namespace Std

theorem E_comm_all
    (s : Std G) : ∀ a ∈ s.fr.E, ∀ b ∈ s.fr.E, a * b = b * a := by
  obtain ⟨g, -, hgen⟩ := s.fr.exists_generator_E
  rw [s.F_eq_bot, sup_bot_eq] at hgen
  intro a ha b hb
  rw [← hgen] at ha hb
  obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha
  obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hb
  rw [← zpow_add, ← zpow_add, add_comm]

end Std

namespace Frame5

variable {s : Std G} (f5 : Frame5 s)

theorem E_le_normalizer_zpowers {b₀ : G} (hb₀ : b₀ ∈ f5.B) :
    s.fr.E ≤ Subgroup.normalizer (Subgroup.zpowers b₀ : Set G) := by
  have := f5.B_cyclic
  obtain ⟨β, hβ⟩ := IsCyclic.exists_generator (α := f5.B)
  intro e he
  have hpow : ∃ k : ℤ, e * b₀ * e⁻¹ = b₀ ^ k := by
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
  obtain ⟨k, hk⟩ := hpow
  rw [← conj_zpow, hk, ← zpow_mul]
  exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) _

theorem three_not_dvd_B (hp : s.p = 3) : ¬ 3 ∣ Nat.card f5.B := by
  intro h3
  have := f5.card_B
  rw [Hyp.q, hp] at this
  have h3' : 3 ∣ 3 ^ s.f := dvd_pow_self 3 s.f_pos.ne'
  have h3'' : 3 ∣ 3 ^ s.f - 1 := this ▸ (Dvd.dvd.mul_left h3 2)
  have := Nat.dvd_sub h3' h3''
  rw [Nat.sub_sub_self (Nat.one_le_pow _ _ (by norm_num))] at this
  norm_num at this

theorem inf_B_eq_bot (hp : s.p = 3) {Q : Subgroup G} (hQ : IsPGroup 3 Q) : Q ⊓ f5.B = ⊥ := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  rw [eq_bot_iff]
  intro y hy
  rw [Subgroup.mem_bot]
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp (hQ.to_le (inf_le_left : Q ⊓ f5.B ≤ Q))
  have h1 : Nat.card (Q ⊓ f5.B : Subgroup G) ∣ Nat.card f5.B :=
    Subgroup.card_dvd_of_le inf_le_right
  have hk0 : k = 0 := by
    by_contra hk0
    exact f5.three_not_dvd_B hp ((dvd_pow_self 3 hk0).trans (hk ▸ h1))
  rw [hk0, pow_zero] at hk
  have := Subgroup.eq_bot_of_card_eq _ hk
  rw [this] at hy
  exact (Subgroup.mem_bot.mp hy)

theorem inf_E_eq_bot (h26i : S_lemma_2_6_i) (hp : s.p = 3) {Q : Subgroup G}
    (hQ : IsPGroup 3 Q) (hBQ : f5.B ≤ Subgroup.normalizer (Q : Set G)) : Q ⊓ s.fr.E = ⊥ := by
  rw [eq_bot_iff]
  intro y hy
  obtain ⟨hyQ, hyE⟩ := Subgroup.mem_inf.mp hy
  rw [Subgroup.mem_bot]
  by_contra hy1
  obtain ⟨b, hb, hne⟩ := f5.exists_not_comm_B h26i hyE hy1
  apply hne
  have h1 : y * b * y⁻¹ * b⁻¹ ∈ f5.B := f5.B.mul_mem
    ((Subgroup.mem_normalizer_iff.mp (f5.E_le_normalizer_B hyE) b).mp hb) (f5.B.inv_mem hb)
  have h2 : y * b * y⁻¹ * b⁻¹ ∈ Q := by
    rw [show y * b * y⁻¹ * b⁻¹ = y * (b * y⁻¹ * b⁻¹) by group]
    exact Q.mul_mem hyQ ((Subgroup.mem_normalizer_iff.mp (hBQ hb) y⁻¹).mp (Q.inv_mem hyQ))
  have h3 : y * b * y⁻¹ * b⁻¹ ∈ Q ⊓ f5.B := Subgroup.mem_inf.mpr ⟨h2, h1⟩
  rw [f5.inf_B_eq_bot hp hQ, Subgroup.mem_bot] at h3
  calc y * b = (y * b * y⁻¹ * b⁻¹) * (b * y) := by group
    _ = b * y := by rw [h3, one_mul]

theorem fpf_of_isPGroup
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3)
    {Q : Subgroup G} (hQ : IsPGroup 3 Q) (hBQ : f5.B ≤ Subgroup.normalizer (Q : Set G))
    (hEQ : s.fr.E ≤ Subgroup.normalizer (Q : Set G)) :
    ∀ b ∈ f5.B, b ≠ 1 → ∀ y ∈ Q, b * y = y * b → y = 1 := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  intro b hb hb1 y hyQ hby
  obtain ⟨S₀⟩ : Nonempty (Sylow 3 s.fr.E) := inferInstance
  set P₀ := (S₀ : Subgroup s.fr.E).map s.fr.E.subtype with hP₀def
  have hP₀E : P₀ ≤ s.fr.E := Subgroup.map_subtype_le _
  have hP₀3 : IsPGroup 3 P₀ := S₀.isPGroup.map _
  have hP₀card : Nat.card P₀ = 3 ^ (Nat.card s.fr.E).factorization 3 := by
    rw [hP₀def, Subgroup.card_map_of_injective s.fr.E.subtype_injective,
      Sylow.card_eq_multiplicity]
  set C := Q ⊓ Subgroup.centralizer ((Subgroup.zpowers b : Subgroup G) : Set G) with hCdef
  have hEb := f5.E_le_normalizer_zpowers hb
  have hP₀C : P₀ ≤ Subgroup.normalizer (C : Set G) := fun e he =>
    Sec54.mem_normalizer_inf (hEQ (hP₀E he))
      (Sec54.mem_normalizer_centralizer (hEb (hP₀E he)))
  have hC3 : IsPGroup 3 C := hQ.to_le inf_le_left
  have hinf : C ⊓ P₀ = ⊥ := by
    have := f5.inf_E_eq_bot h26i hp hQ hBQ
    rw [eq_bot_iff, ← this]
    exact inf_le_inf inf_le_left hP₀E
  have hcard := Sec54.card_sup_eq_mul hP₀C hinf
  have hle : C ⊔ P₀ ≤ Subgroup.normalizer (Subgroup.zpowers b : Set G) :=
    sup_le (inf_le_right.trans (Subgroup.centralizer_le_normalizer _)) (hP₀E.trans hEb)
  have hdvd := Subgroup.card_dvd_of_le hle
  rw [hcard, hP₀card] at hdvd
  have h53 := lemma_5_3_of h22 G s hp f5 hb hb1
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hC3
  rw [hk, ← pow_add] at hdvd
  have hfac := (Nat.prime_three.pow_dvd_iff_le_factorization Nat.card_pos.ne').mp hdvd
  have hk0 : k = 0 := by omega
  rw [hk0, pow_zero] at hk
  have hC1 := Subgroup.eq_bot_of_card_eq C hk
  have hyC : y ∈ C := by
    refine Subgroup.mem_inf.mpr ⟨hyQ, ?_⟩
    rw [Sec52.centralizer_zpowers_eq, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact hby.symm
  rw [hC1, Subgroup.mem_bot] at hyC
  exact hyC

theorem card_eq_q_pow (hp : s.p = 3) {Q : Subgroup G} (hQ : IsPGroup 3 Q)
    (hBQ : f5.B ≤ Subgroup.normalizer (Q : Set G))
    (hfpf : ∀ b ∈ f5.B, b ≠ 1 → ∀ y ∈ Q, b * y = y * b → y = 1) :
    ∃ k, Nat.card Q = s.q ^ k := by
  obtain ⟨m, hm⟩ := IsPGroup.iff_card.mp hQ
  let := JT.conjAct f5.B Q hBQ
  have hdvd := Sec56.card_dvd_card_sub_one_of_fpf (B := f5.B) (M := Q) 1 (fun b => smul_one b)
    (fun b hb1 y hy => by
      have h1 : (b : G) * y * (b : G)⁻¹ = y := congrArg Subtype.val hy
      apply Subtype.ext
      apply hfpf b b.2 (fun h => hb1 (Subtype.ext h)) y y.2
      calc (b : G) * y = (b : G) * y * (b : G)⁻¹ * b := by group
        _ = y * b := by rw [h1])
  rw [hm] at hdvd
  have hn := Sec56.dvd_of_dvd_three_pow_sub_one s.f_pos (by rw [f5.card_B, Hyp.q, hp]) hdvd
  obtain ⟨k, rfl⟩ := hn
  exact ⟨k, by rw [hm, Hyp.q, hp, pow_mul]⟩

open Sec52 in
theorem card_inf_centralizer_le
    (h26i : S_lemma_2_6_i) (hJR : S_IsJRSubgroup_nonempty_jrGroup)
    (hR : RFacts) (hp : s.p = 3) {Q : Subgroup G} (hQ : IsPGroup 3 Q)
    (hBQ : f5.B ≤ Subgroup.normalizer (Q : Set G))
    (hEQ : s.fr.E ≤ Subgroup.normalizer (Q : Set G)) {x : G} (hxE : x ∈ s.fr.E)
    (hox : orderOf x = 3) :
    Nat.card (Q ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) ≤ s.q := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  set X := Subgroup.zpowers x with hXdef
  have hXE : X ≤ s.fr.E := Subgroup.zpowers_le.mpr hxE
  have hXcard : Nat.card X = 3 := by rw [Nat.card_zpowers, hox]
  have hX1 : X ≠ ⊥ := fun h => by
    rw [h, Subgroup.card_bot] at hXcard
    norm_num at hXcard
  have heX : s.eX X = 3 := by
    rw [Hyp.eX, s.F_eq_bot, sup_bot_eq, Subgroup.card_bot, Nat.div_one, hXcard]
  obtain ⟨hediv, -, -⟩ := h26i G s.toHyp s.fr hXE hX1
  rw [heX] at hediv
  set m := s.f / 3 with hm
  have hmpos : 0 < m := Nat.div_pos (Nat.le_of_dvd s.f_pos hediv) (by norm_num)
  have hf : s.f = 3 * m := (Nat.mul_div_cancel' hediv).symm
  have hLS := s.L_spec X hXE hX1
  obtain ⟨K', hK'jr, -⟩ := hLS.jr
  have hfpos : 0 < s.f / s.eX X := by rw [heX]; exact hmpos
  obtain ⟨hL', hL'p, hL'f, -, -⟩ := hJR G s.p_ne_two hfpos hK'jr
  have hq' : hL'.q = 3 ^ m := by rw [JRGroup.q, hL'p, hL'f, heX, hp]
  have hq'5 : hL'.q ≠ 5 := by
    rw [hq']
    intro h
    have : (3 : ℕ) ∣ 5 := h ▸ dvd_pow_self 3 hmpos.ne'
    norm_num at this
  obtain ⟨⟨-, hns, -, hsolv⟩, -⟩ := hR _ hL' hq'5
  have hLcard : ∃ e u, Nat.card (s.L X) = 3 ^ e * u ∧ ¬ 3 ∣ u ∧ e ≤ 3 * m := by
    by_cases hsol : Group.IsSolvable (s.L X)
    · obtain ⟨-, h168, -⟩ := hsolv hsol
      exact ⟨1, 56, by rw [h168]; norm_num, by norm_num, by omega⟩
    · have h := hns hsol
      rw [hq'] at h
      refine ⟨3 * m, ((3 ^ m) ^ 3 + 1) * (3 ^ m - 1), ?_, ?_, le_rfl⟩
      · rw [h, pow_mul']
        ring
      · intro h3
        rcases (Nat.Prime.dvd_mul Nat.prime_three).mp h3 with h | h
        · have h3m : 3 ∣ (3 ^ m) ^ 3 := dvd_pow (dvd_pow_self 3 hmpos.ne') (by norm_num)
          have := (Nat.dvd_add_right h3m).mp h
          norm_num at this
        · have h3m : 3 ∣ 3 ^ m := dvd_pow_self 3 hmpos.ne'
          have := Nat.dvd_sub h3m h
          rw [Nat.sub_sub_self (Nat.one_le_pow _ _ (by norm_num))] at this
          norm_num at this
  have hCXeq := hLS.centralizer_eq (by rw [s.F_eq_bot]; exact bot_le)
  have hDN : Subgroup.centralizer (X : Set G) ⊓ s.fr.E ≤
      Subgroup.normalizer ((s.L X : Subgroup G) : Set G) := by
    intro d hd
    apply Sec53.mem_normalizer_of_conj_le
    intro y hy
    have hdN : d ∈ Subgroup.normalizer (X : Set G) :=
      Subgroup.centralizer_le_normalizer _ (Subgroup.mem_inf.mp hd).1
    exact Subgroup.mem_subgroupOf.mp (hLS.normal.2.conj_mem ⟨y, hLS.normal.1 hy⟩
      (Subgroup.mem_subgroupOf.mpr hy) ⟨d, hdN⟩)
  have h1 := card_sup_mul_card_inf hDN
  rw [sup_comm, ← hCXeq] at h1
  have hdvdC : Nat.card (Subgroup.centralizer (X : Set G)) ∣
      Nat.card (s.L X) * Nat.card s.fr.E :=
    (Dvd.intro _ h1).trans (Nat.mul_dvd_mul_left _ (Subgroup.card_dvd_of_le inf_le_right))
  obtain ⟨S₀⟩ : Nonempty (Sylow 3 s.fr.E) := inferInstance
  set P₀ := (S₀ : Subgroup s.fr.E).map s.fr.E.subtype with hP₀def
  have hP₀E : P₀ ≤ s.fr.E := Subgroup.map_subtype_le _
  have hP₀card : Nat.card P₀ = 3 ^ (Nat.card s.fr.E).factorization 3 := by
    rw [hP₀def, Subgroup.card_map_of_injective s.fr.E.subtype_injective,
      Sylow.card_eq_multiplicity]
  have hP₀CX : P₀ ≤ Subgroup.centralizer (X : Set G) := fun e he =>
    Subgroup.mem_centralizer_iff.mpr fun y hy => s.E_comm_all y (hXE hy) e (hP₀E he)
  set C := Q ⊓ Subgroup.centralizer (X : Set G) with hCdef
  have hP₀C : P₀ ≤ Subgroup.normalizer (C : Set G) := fun e he =>
    Sec54.mem_normalizer_inf (hEQ (hP₀E he)) (Subgroup.le_normalizer (hP₀CX he))
  have hinf : C ⊓ P₀ = ⊥ := by
    have := f5.inf_E_eq_bot h26i hp hQ hBQ
    rw [eq_bot_iff, ← this]
    exact inf_le_inf inf_le_left hP₀E
  have hcard := Sec54.card_sup_eq_mul hP₀C hinf
  have hle : C ⊔ P₀ ≤ Subgroup.centralizer (X : Set G) := sup_le inf_le_right hP₀CX
  have hdvd := (Subgroup.card_dvd_of_le hle).trans hdvdC
  rw [hcard, hP₀card] at hdvd
  obtain ⟨j, hj⟩ := IsPGroup.iff_card.mp (hQ.to_le (inf_le_left : C ≤ Q))
  obtain ⟨e, u, hLe, hu, he⟩ := hLcard
  rw [hj, ← pow_add, hLe] at hdvd
  have h2 := Sec56.le_of_pow_dvd hu Nat.card_pos.ne' hdvd
  have hCC : Q ⊓ Subgroup.centralizer ({x} : Set G) = C := by
    rw [hCdef, hXdef, centralizer_zpowers_eq]
  rw [hCC, hj, Hyp.q, hp, hf]
  exact Nat.pow_le_pow_right (by norm_num) (by omega)

open Sec52 in
theorem card_inf_centralizer_pow_three_and_lift
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i)
    (hp : s.p = 3) {Q : Subgroup G} (hQ : IsPGroup 3 Q)
    (hBQ : f5.B ≤ Subgroup.normalizer (Q : Set G))
    (hEQ : s.fr.E ≤ Subgroup.normalizer (Q : Set G)) {x : G} (hxE : x ∈ s.fr.E)
    (hox : orderOf x = 3) :
    Nat.card (Q ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) ^ 3 = Nat.card Q ∧
      ∀ i, ∀ c ∈ (Sec56.lpc 3 Q i).map Q.subtype,
        c⁻¹ * (x * c * x⁻¹) ∈ (Sec56.lpc 3 Q (i + 1)).map Q.subtype →
        ∃ a ∈ (Sec56.lpc 3 Q i).map Q.subtype, x * a = a * x ∧
          ∃ b ∈ (Sec56.lpc 3 Q (i + 1)).map Q.subtype, c = a * b := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hfpf := f5.fpf_of_isPGroup h22 h26i hp hQ hBQ hEQ
  set Γ := Subgroup.normalizer (Q : Set G) with hΓdef
  let := JT.conjAct Γ Q le_rfl
  have hxΓ : x ∈ Γ := hEQ hxE
  set x' : Γ := ⟨x, hxΓ⟩ with hx'def
  have hox' : orderOf x' = 3 := by rw [hx'def, Subgroup.orderOf_mk, hox]
  have hxB : x ∈ Subgroup.normalizer (f5.B : Set G) := f5.E_le_normalizer_B hxE
  have hφmem : ∀ b ∈ f5.B, x * b * x⁻¹ * b⁻¹ ∈ f5.B := fun b hb =>
    f5.B.mul_mem ((Subgroup.mem_normalizer_iff.mp hxB b).mp hb) (f5.B.inv_mem hb)
  let φ : f5.B →* f5.B :=
    { toFun := fun b => ⟨x * b * x⁻¹ * b⁻¹, hφmem b b.2⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun b c => Subtype.ext (by
        have hxc : x * (c : G) * x⁻¹ ∈ f5.B := (Subgroup.mem_normalizer_iff.mp hxB c).mp c.2
        have h1 := f5.B_comm _ (f5.B.inv_mem b.2) _ (f5.B.mul_mem hxc (f5.B.inv_mem c.2))
        simp only [Subgroup.coe_mul]
        calc x * ((b : G) * c) * x⁻¹ * ((b : G) * c)⁻¹
            = (x * b * x⁻¹) * ((x * c * x⁻¹ * (c : G)⁻¹) * (b : G)⁻¹) := by group
          _ = (x * b * x⁻¹) * ((b : G)⁻¹ * (x * c * x⁻¹ * (c : G)⁻¹)) := by rw [← h1]
          _ = x * b * x⁻¹ * (b : G)⁻¹ * (x * c * x⁻¹ * (c : G)⁻¹) := by group) }
  set N₀G := (φ.range).map f5.B.subtype with hN₀Gdef
  have hN₀GB : N₀G ≤ f5.B := Subgroup.map_subtype_le _
  have hN₀GΓ : N₀G ≤ Γ := hN₀GB.trans hBQ
  set N₀ := N₀G.subgroupOf Γ with hN₀def
  have hmemN₀ : ∀ n : Γ, n ∈ N₀ ↔ (n : G) ∈ N₀G := fun n => Subgroup.mem_subgroupOf
  have hN₀ab : IsMulCommutative N₀ := ⟨⟨fun a b => Subtype.ext (Subtype.ext
    (f5.B_comm _ (hN₀GB ((hmemN₀ a).mp a.2)) _ (hN₀GB ((hmemN₀ b).mp b.2))))⟩⟩
  have hN₀3 : ¬ 3 ∣ Nat.card N₀ := by
    intro h3
    have h1 : Nat.card N₀ = Nat.card N₀G :=
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hN₀GΓ).toEquiv
    exact f5.three_not_dvd_B hp ((h1 ▸ h3).trans (Subgroup.card_dvd_of_le hN₀GB))
  have hxN₀ : x' ∈ Subgroup.normalizer (N₀ : Set Γ) := by
    apply Sec53.mem_normalizer_of_conj_le
    intro n hn
    rw [hmemN₀] at hn ⊢
    obtain ⟨_, ⟨b, rfl⟩, hnb⟩ := hn
    have hxb : x * (b : G) * x⁻¹ ∈ f5.B := (Subgroup.mem_normalizer_iff.mp hxB b).mp b.2
    refine ⟨φ ⟨_, hxb⟩, ⟨⟨_, hxb⟩, rfl⟩, ?_⟩
    change x * (x * b * x⁻¹) * x⁻¹ * (x * b * x⁻¹)⁻¹ = x * (n : G) * x⁻¹
    rw [← hnb]
    change _ = x * (x * b * x⁻¹ * (b : G)⁻¹) * x⁻¹
    group
  have hxfpf : ∀ n ∈ N₀, x' * n * x'⁻¹ = n → n = 1 := by
    intro n hn hxn
    rw [hmemN₀] at hn
    obtain ⟨_, ⟨b, rfl⟩, hnb⟩ := hn
    have hxn' : x * (n : G) * x⁻¹ = n := congrArg Subtype.val hxn
    have hnb' : (n : G) = x * b * x⁻¹ * (b : G)⁻¹ := hnb.symm
    have hcb : x * (b : G) * x⁻¹ = (n : G) * b := by
      rw [hnb']
      group
    have hx3 : x * x * x = 1 := (pow_three' x).symm.trans (hox ▸ pow_orderOf_eq_one x)
    have h2 : (x * x) * (b : G) * (x * x)⁻¹ = (n : G) * n * b := by
      calc (x * x) * (b : G) * (x * x)⁻¹ = x * (x * b * x⁻¹) * x⁻¹ := by group
        _ = x * ((n : G) * b) * x⁻¹ := by rw [hcb]
        _ = (x * (n : G) * x⁻¹) * (x * b * x⁻¹) := by group
        _ = (n : G) * ((n : G) * b) := by rw [hxn', hcb]
        _ = (n : G) * n * b := by group
    have h3 : (x * x * x) * (b : G) * (x * x * x)⁻¹ = (n : G) * n * n * b := by
      calc (x * x * x) * (b : G) * (x * x * x)⁻¹ = x * ((x * x) * b * (x * x)⁻¹) * x⁻¹ := by
            group
        _ = x * ((n : G) * n * b) * x⁻¹ := by rw [h2]
        _ = (x * (n : G) * x⁻¹) * (x * (n : G) * x⁻¹) * (x * b * x⁻¹) := by group
        _ = (n : G) * n * ((n : G) * b) := by rw [hxn', hcb]
        _ = (n : G) * n * n * b := by group
    rw [hx3, one_mul, inv_one, mul_one] at h3
    have hc3 : (n : G) ^ 3 = 1 := by
      rw [pow_three']
      have := congrArg (· * (b : G)⁻¹) h3
      simpa using this.symm
    have hcB : (n : G) ∈ f5.B := by
      rw [← hnb]
      exact (φ b).2
    have hoc : orderOf (n : G) ∣ 3 := orderOf_dvd_of_pow_eq_one hc3
    have hc1 : (n : G) = 1 := by
      rcases (Nat.dvd_prime Nat.prime_three).mp hoc with h | h
      · exact orderOf_eq_one_iff.mp h
      · exfalso
        apply f5.three_not_dvd_B hp
        rw [← h]
        exact Subgroup.orderOf_dvd_natCard _ hcB
    exact Subtype.ext hc1
  have hx1 : x ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at hox
    norm_num at hox
  obtain ⟨b₀, hb₀, hb₀x⟩ := f5.exists_not_comm_B h26i hxE hx1
  have hfix : ∀ a : Q, (∀ r ∈ N₀, r • a = a) → a = 1 := by
    intro a ha
    set n₀ : G := x * b₀ * x⁻¹ * b₀⁻¹ with hn₀
    have hn₀N : n₀ ∈ N₀G := ⟨φ ⟨b₀, hb₀⟩, ⟨⟨b₀, hb₀⟩, rfl⟩, rfl⟩
    have hn₀1 : n₀ ≠ 1 := by
      intro h
      apply hb₀x
      calc x * b₀ = n₀ * (b₀ * x) := by rw [hn₀]; group
        _ = b₀ * x := by rw [h, one_mul]
    have h1 := ha ⟨n₀, hN₀GΓ hn₀N⟩ ((hmemN₀ _).mpr hn₀N)
    have h2 : n₀ * (a : G) * n₀⁻¹ = a := congrArg Subtype.val h1
    apply Subtype.ext
    apply hfpf n₀ (hN₀GB hn₀N) hn₀1 a a.2
    calc n₀ * (a : G) = n₀ * (a : G) * n₀⁻¹ * n₀ := by group
      _ = a * n₀ := by rw [h2]
  have hQ3 : IsPGroup 3 Q := hQ
  obtain ⟨key, hlift⟩ := Sec56.card_fix_pow_three_and_lift hQ3 hox' N₀ hN₀ab hN₀3 hxN₀ hxfpf
    hfix
  refine ⟨?_, ?_⟩
  · rw [← key]
    congr 1
    rw [← Nat.card_coe_set_eq]
    refine Nat.card_congr
      { toFun := fun y => ⟨⟨y.1, (Subgroup.mem_inf.mp y.2).1⟩, Subtype.ext (by
          have := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mem_inf.mp y.2).2
          change x * (y : G) * x⁻¹ = y
          rw [← this, mul_inv_cancel_right])⟩
        invFun := fun y => ⟨y.1, Subgroup.mem_inf.mpr ⟨y.1.2, by
          have h1 : x * (y.1 : G) * x⁻¹ = y.1 := congrArg Subtype.val y.2
          rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
          calc (y.1 : G) * x = x * (y.1 : G) * x⁻¹ * x := by rw [h1]
            _ = x * y.1 := by group⟩⟩
        left_inv := fun _ => rfl
        right_inv := fun _ => rfl }
  · intro i c hc hcx
    obtain ⟨n, hn, rfl⟩ := hc
    obtain ⟨m, hm, hmeq⟩ := hcx
    have hn' : n⁻¹ * (x' • n) ∈ Sec56.lpc 3 Q (i + 1) := by
      have : m = n⁻¹ * (x' • n) := Subtype.ext hmeq
      rw [← this]
      exact hm
    obtain ⟨a, ha, hax, b, hb, rfl⟩ := hlift i n hn hn'
    refine ⟨a, ⟨a, ha, rfl⟩, ?_, b, ⟨b, hb, rfl⟩, rfl⟩
    have h1 : x * (a : G) * x⁻¹ = a := congrArg Subtype.val hax
    calc x * (a : G) = x * (a : G) * x⁻¹ * x := by group
      _ = a * x := by rw [h1]

theorem card_inf_centralizer_pow_three
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i)
    (hp : s.p = 3) {Q : Subgroup G} (hQ : IsPGroup 3 Q)
    (hBQ : f5.B ≤ Subgroup.normalizer (Q : Set G))
    (hEQ : s.fr.E ≤ Subgroup.normalizer (Q : Set G)) {x : G} (hxE : x ∈ s.fr.E)
    (hox : orderOf x = 3) :
    Nat.card (Q ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) ^ 3 = Nat.card Q :=
  (f5.card_inf_centralizer_pow_three_and_lift h22 h26i hp hQ hBQ hEQ hxE hox).1

end Frame5

end CFSG.Walter.W67
