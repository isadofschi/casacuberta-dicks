/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section5/P56K3c.lean`.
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
public import CFSG.CharacterTheory.Semidihedral.DihedralQuaternion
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
public import CFSG.LocalAnalysis.ComponentClassification.BadComponents
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.CommutingComponentFamily
public import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.LayerMultiplication
public import CFSG.LocalAnalysis.ComponentClassification.NormalizerJoinCommutator
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.LocalAnalysis.ComponentClassification.PerfectFiniteProduct
public import CFSG.LocalAnalysis.ComponentClassification.PrimeCore
public import CFSG.LocalAnalysis.ComponentClassification.SemisimpleComponentStructure
public import CFSG.LocalAnalysis.ComponentClassification.TwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.TwoRankTransport
public import CFSG.LocalAnalysis.ComponentClassification.UniversalOrbitBlock
public import CFSG.LocalAnalysis.LargeEvenClassification.BinaryResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourActionPredicates
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourActionWitnessesCore
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourCoverObstructions
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourNorm
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupCertificate
public import CFSG.LocalAnalysis.LargeEvenClassification.C8FourSubgroupChecks
public import CFSG.LocalAnalysis.LargeEvenClassification.CongruenceLeadingResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicFourAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicTwoAutomorphisms
public import CFSG.LocalAnalysis.LargeEvenClassification.CyclicTwoGeneratorStrata
public import CFSG.LocalAnalysis.LargeEvenClassification.EvenActionGeneratorBound
public import CFSG.LocalAnalysis.LargeEvenClassification.FrattiniKernel
public import CFSG.LocalAnalysis.LargeEvenClassification.FullActionGeneratorBound
public import CFSG.LocalAnalysis.LargeEvenClassification.ProperSections
public import CFSG.LocalAnalysis.LargeEvenClassification.RankTwoBinaryEndResidue
public import CFSG.LocalAnalysis.LargeEvenClassification.ResidualRing
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourAction
public import CFSG.LocalAnalysis.LargeEvenClassification.SmallCfourProperSubgroups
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
public import CFSG.Walter.Bender1970.S1.QdNotInvolved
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
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section6C
public import CFSG.Walter.ReeOrder.JT.Section6E
public import CFSG.Walter.ReeOrder.JT.Section7G
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Lemma21
public import CFSG.Walter.W67.Section5.Borel54
public import CFSG.Walter.W67.Section5.Lemma53
public import CFSG.Walter.W67.Section5.Lemma54
public import CFSG.Walter.W67.Section5.P56K3a
public import CFSG.Walter.W67.Section5.P56K3b
public import CFSG.Walter.W67.Section5.P56Quad
public import CFSG.Walter.W67.Section5.P56Series
public import CFSG.Walter.W67.Section5.Prop52
public import CFSG.Walter.W67.Section5.Prop56A1
public import CFSG.Walter.W67.Section5.Prop56A2a
public import CFSG.Walter.W67.Section5.Prop56GL
public import CFSG.Walter.W67.Section5.Prop56N
public import CFSG.Walter.W67.Section5.Prop56R
public import CFSG.Walter.W67.Section5.Real3
public import CFSG.Walter.W67.Section5.Sylow52
public import CFSG.Walter.W67.Section6.Basic
public import CFSG.Walter.W67.Statements
public import CFSG.Walter.W67.W1Basic
public import Certificates.Data.A5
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
public import Mathlib.GroupTheory.Perm.Sign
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

variable {G : Type} [Group G] [Finite G]

namespace Sec56

omit [Finite G] in
theorem map_hallPResidual_le {p : ℕ} {H K : Subgroup G} (hHK : H ≤ K) :
    (BenderSuzuki.External.hallPResidual p H).map H.subtype ≤
      (BenderSuzuki.External.hallPResidual p K).map K.subtype := by
  rw [BenderSuzuki.External.hallPResidual, MonoidHom.map_closure, Subgroup.closure_le]
  rintro _ ⟨h, hh, rfl⟩
  refine ⟨⟨h, hHK h.2⟩, Subgroup.subset_closure ?_, rfl⟩
  change Nat.Coprime p (orderOf (⟨h, hHK h.2⟩ : K))
  rw [Subgroup.orderOf_mk, Subgroup.orderOf_coe]
  exact hh

theorem exists_mem_normalizer_of_lt {p : ℕ} [Fact p.Prime] {V W : Subgroup G}
    (hW : IsPGroup p W) (hVW : V < W) :
    ∃ w ∈ W, w ∉ V ∧ w ∈ Subgroup.normalizer (V : Set G) := by
  have : Group.IsNilpotent W := hW.isNilpotent
  have hlt : V.subgroupOf W < ⊤ := by
    refine lt_of_le_of_ne le_top fun h => hVW.ne (le_antisymm hVW.le ?_)
    intro w hw
    have : (⟨w, hw⟩ : W) ∈ V.subgroupOf W := by rw [h]; exact Subgroup.mem_top _
    exact Subgroup.mem_subgroupOf.mp this
  obtain ⟨w, hwN, hwV⟩ :=
    IsConcreteLE.exists_of_lt (Group.normalizerCondition_of_isNilpotent _ hlt)
  refine ⟨w, w.2, fun h => hwV (Subgroup.mem_subgroupOf.mpr h), ?_⟩
  rw [Subgroup.mem_normalizer_iff]
  intro r
  constructor
  · intro hr
    have := (Subgroup.mem_normalizer_iff.mp hwN ⟨r, hVW.le hr⟩).mp
      (Subgroup.mem_subgroupOf.mpr hr)
    exact Subgroup.mem_subgroupOf.mp this
  · intro hr
    have hrW : r ∈ W := by
      have h1 : (w : G) * r * (w : G)⁻¹ ∈ W := hVW.le hr
      have : r = (w : G)⁻¹ * ((w : G) * r * (w : G)⁻¹) * w := by group
      rw [this]
      exact W.mul_mem (W.mul_mem (W.inv_mem w.2) h1) w.2
    have := (Subgroup.mem_normalizer_iff.mp hwN ⟨r, hrW⟩).mpr (Subgroup.mem_subgroupOf.mpr hr)
    exact Subgroup.mem_subgroupOf.mp this

end Sec56

namespace Frame5

variable {s : Std G} {f5 : Frame5 s}

theorem eq_one_of_mul_mem_centralizer (h26i : S_lemma_2_6_i) {P : Subgroup G} (hP1 : P ≠ ⊥)
    (hBP : f5.B ≤ Subgroup.normalizer (P : Set G))
    (hfpf : ∀ b ∈ f5.B, b ≠ 1 → ∀ y ∈ P, b * y = y * b → y = 1) {b e : G} (hb : b ∈ f5.B)
    (he : e ∈ s.fr.E) (hbeC : b * e ∈ Subgroup.centralizer (P : Set G)) : b = 1 ∧ e = 1 := by
  have hBC : f5.B ⊓ Subgroup.centralizer (P : Set G) = ⊥ := by
    rw [eq_bot_iff]
    intro c hc
    obtain ⟨hcB, hcC⟩ := Subgroup.mem_inf.mp hc
    rw [Subgroup.mem_bot]
    by_contra hc1
    obtain ⟨y, hy, hy1⟩ := (Subgroup.bot_or_exists_ne_one P).resolve_left hP1
    exact hy1 (hfpf c hcB hc1 y hy (Subgroup.mem_centralizer_iff.mp hcC y hy).symm)
  have hbeB : ∀ b' ∈ f5.B, b * e * b' = b' * (b * e) := by
    intro b' hb'
    have hbeN : b * e ∈ Subgroup.normalizer (f5.B : Set G) :=
      Subgroup.mul_mem _ (Subgroup.le_normalizer hb) (f5.E_le_normalizer_B he)
    have h1 : b * e * b' * (b * e)⁻¹ * b'⁻¹ ∈ f5.B :=
      f5.B.mul_mem ((Subgroup.mem_normalizer_iff.mp hbeN b').mp hb') (f5.B.inv_mem hb')
    have h2 : b * e * b' * (b * e)⁻¹ * b'⁻¹ ∈ Subgroup.centralizer (P : Set G) := by
      have h3 : b' * (b * e)⁻¹ * b'⁻¹ ∈ Subgroup.centralizer (P : Set G) :=
        (Subgroup.mem_normalizer_iff.mp (Sec54.mem_normalizer_centralizer (hBP hb'))
          (b * e)⁻¹).mp (Subgroup.inv_mem _ hbeC)
      rw [show b * e * b' * (b * e)⁻¹ * b'⁻¹ = (b * e) * (b' * (b * e)⁻¹ * b'⁻¹) by group]
      exact Subgroup.mul_mem _ hbeC h3
    have h4 : b * e * b' * (b * e)⁻¹ * b'⁻¹ ∈ f5.B ⊓ Subgroup.centralizer (P : Set G) :=
      Subgroup.mem_inf.mpr ⟨h1, h2⟩
    rw [hBC, Subgroup.mem_bot] at h4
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
  refine ⟨?_, rfl⟩
  rw [mul_one] at hbeC
  have : b ∈ f5.B ⊓ Subgroup.centralizer (P : Set G) := Subgroup.mem_inf.mpr ⟨hb, hbeC⟩
  rwa [hBC, Subgroup.mem_bot] at this

namespace K3Data

variable {R V : Subgroup G} (hK : f5.K3Data R V)
include hK

theorem center_elementary
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3) :
    IsElementaryAbelian 3 (V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) :=
  { toIsMulCommutative := ⟨⟨fun a b => Subtype.ext
      (hK.comm _ (hK.center_le a.2) _ (hK.center_le b.2))⟩⟩
    exponent_dvd_p := Monoid.exponent_dvd_of_forall_pow_eq_one fun a => Subtype.ext (by
      simpa using hK.pow_three h22 h26i hp (hK.center_le a.2)) }

theorem center_fpf
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3) :
    ∀ b ∈ f5.B, b ≠ 1 → ∀ y ∈ V ⊓ Subgroup.centralizer (V : Set G), b * y = y * b → y = 1 :=
  fun b hb hb1 y hy hby => hK.fpf h22 h26i hp b hb hb1 y (Subgroup.mem_inf.mp hy).1 hby

theorem center_irred
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3) :
    ∀ Q : Subgroup G, Q ≤ V ⊓ Subgroup.centralizer (V : Set G) →
      f5.JBE ≤ Subgroup.normalizer (Q : Set G) →
      Q = ⊥ ∨ Q = V ⊓ Subgroup.centralizer (V : Set G) := by
  intro Q hQ hQN
  obtain ⟨k, hk⟩ := f5.card_eq_q_pow hp (hK.isPGroup.to_le (hQ.trans inf_le_left))
    (fun b hb => hQN (Subgroup.mem_sup_left (Subgroup.mem_sup_right hb)))
    (fun b hb hb1 y hy => hK.center_fpf h22 h26i hp b hb hb1 y (hQ hy))
  have h1 := Subgroup.card_le_of_le hQ
  rw [hk, hK.card_center h22 h26i hp] at h1
  have hk1 : k ≤ 1 := (Nat.pow_le_pow_iff_right s.one_lt_q).mp (by rwa [pow_one])
  rcases (show k = 0 ∨ k = 1 by omega) with rfl | rfl
  · left
    exact Subgroup.eq_bot_of_card_eq _ (by rw [hk, pow_zero])
  · right
    exact Subgroup.eq_of_le_of_card_ge hQ (by rw [hk, hK.card_center h22 h26i hp, pow_one])

theorem J_inv_center
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3) {y : G}
    (hy : y ∈ V ⊓ Subgroup.centralizer (V : Set G)) : s.J * y * s.J⁻¹ = y⁻¹ := by
  rw [hK.center_eq h22 h26i hp] at hy
  exact hy.2

theorem odd_card_centralizer
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3) :
    ¬ 2 ∣ Nat.card (Subgroup.centralizer
      ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G)) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  intro h2
  obtain ⟨y, hy, hy1⟩ := (Subgroup.bot_or_exists_ne_one _).resolve_left hK.center_ne_bot
  have hyJ := hK.J_inv_center h22 h26i hp hy
  have hy3 : y ^ (3 ^ 1) = 1 := by rw [pow_one]; exact hK.pow_three h22 h26i hp (hK.center_le hy)
  set C := Subgroup.centralizer ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G)
    with hCdef
  have hJN : s.J ∈ Subgroup.normalizer (C : Set G) :=
    Sec54.mem_normalizer_centralizer (mem_normalizer_center hK.J_le)
  have hJC : s.J ∉ C := by
    intro hJ
    have h1 : s.J * y * s.J⁻¹ = y := by
      rw [← Subgroup.mem_centralizer_iff.mp hJ y hy, mul_inv_cancel_right]
    have hyy : y * y = 1 := by
      have h3 : y = y⁻¹ := h1.symm.trans hyJ
      calc y * y = y * y⁻¹ := by rw [← h3]
        _ = 1 := mul_inv_cancel y
    have hodd : Odd (orderOf y) := by
      obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hK.isPGroup
      exact Odd.of_dvd_nat (hk ▸ Odd.pow (by decide))
        (Subgroup.orderOf_dvd_natCard V (Subgroup.mem_inf.mp hy).1)
    have h4 : orderOf y ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hyy])
    rcases (Nat.dvd_prime Nat.prime_two).mp h4 with h | h
    · exact hy1 (orderOf_eq_one_iff.mp h)
    · rw [h] at hodd
      exact absurd hodd (by decide)
  set D := C ⊔ Subgroup.zpowers s.J with hDdef
  have hJD : Subgroup.zpowers s.J ≤ Subgroup.normalizer (C : Set G) := Subgroup.zpowers_le.mpr hJN
  have e1 := Sec52.card_sup_mul_card_inf hJD
  have hinf : C ⊓ Subgroup.zpowers s.J = ⊥ := by
    rw [eq_bot_iff]
    intro z hz
    obtain ⟨hzC, hzJ⟩ := Subgroup.mem_inf.mp hz
    rcases eq_one_or_eq_of_mem_zpowers s.orderOf_J hzJ with h | h
    · rw [h]; exact Subgroup.one_mem _
    · exact absurd (h ▸ hzC) hJC
  rw [hinf, Subgroup.card_bot, mul_one, Nat.card_zpowers, s.orderOf_J, sup_comm, ← hDdef] at e1
  have hJ2 : IsPGroup 2 ((Subgroup.zpowers s.J).subgroupOf D) := by
    apply IsPGroup.of_card (n := 1)
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe le_sup_right).toEquiv, Nat.card_zpowers,
      s.orderOf_J, pow_one]
  obtain ⟨S, hS⟩ := hJ2.exists_le_sylow
  set S' := (S : Subgroup D).map D.subtype with hS'def
  have hS'D : S' ≤ D := Subgroup.map_subtype_le _
  have hS'2 : IsPGroup 2 S' := S.isPGroup.map _
  have hJS' : s.J ∈ S' :=
    ⟨⟨s.J, Subgroup.mem_sup_right (Subgroup.mem_zpowers _)⟩,
      hS (Subgroup.mem_subgroupOf.mpr (Subgroup.mem_zpowers _)), rfl⟩
  have hS'card : Nat.card S' = 2 ^ (Nat.card D).factorization 2 := by
    rw [hS'def, Subgroup.card_map_of_injective D.subtype_injective, Sylow.card_eq_multiplicity]
  have hS'N : S' ≤ Subgroup.normalizer (C : Set G) :=
    hS'D.trans (sup_le Subgroup.le_normalizer hJD)
  have e2 := Sec52.card_sup_mul_card_inf hS'N
  have h3 : Nat.card (S' ⊔ C : Subgroup G) ≤ Nat.card D :=
    Subgroup.card_le_of_le (sup_le hS'D le_sup_left)
  have h4 : 4 ≤ Nat.card S' := by
    rw [hS'card, e1]
    have h5 : 2 ≤ (Nat.card C * 2).factorization 2 := by
      rw [Nat.factorization_mul Nat.card_pos.ne' (by norm_num), Finsupp.add_apply,
        Nat.Prime.factorization_self Nat.prime_two]
      have := (Nat.Prime.dvd_iff_one_le_factorization Nat.prime_two Nat.card_pos.ne').mp h2
      omega
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ (Nat.card C * 2).factorization 2 := Nat.pow_le_pow_right (by norm_num) h5
  have h5 : 2 ≤ Nat.card (C ⊓ S' : Subgroup G) := by
    have hC0 : 0 < Nat.card C := Nat.card_pos
    have h6 : Nat.card C * Nat.card S' ≤ Nat.card C * (2 * Nat.card (C ⊓ S' : Subgroup G)) := by
      rw [← e2]
      calc Nat.card (S' ⊔ C : Subgroup G) * Nat.card (C ⊓ S' : Subgroup G)
          ≤ Nat.card D * Nat.card (C ⊓ S' : Subgroup G) := Nat.mul_le_mul_right _ h3
        _ = Nat.card C * (2 * Nat.card (C ⊓ S' : Subgroup G)) := by rw [e1]; ring
    have h7 := Nat.le_of_mul_le_mul_left h6 hC0
    omega
  obtain ⟨t, ht, ht1⟩ := (Subgroup.bot_or_exists_ne_one (C ⊓ S')).resolve_left (fun h => by
    rw [h, Subgroup.card_bot] at h5
    omega)
  obtain ⟨htC, htS⟩ := Subgroup.mem_inf.mp ht
  have htt : t * t = 1 := s.fr.mul_self_of_isPGroup (hS'2.to_le (Subgroup.zpowers_le.mpr htS))
  have hot : orderOf t = 2 := orderOf_eq_prime (by rw [pow_two]; exact htt) ht1
  have hS'ab := s.toHyp.isMulCommutative_of_isPGroup hS'2
  have hJt : s.J * t = t * s.J :=
    congrArg Subtype.val (hS'ab.is_comm.comm ⟨s.J, hJS'⟩ ⟨t, htS⟩)
  exact s.no_real_three h22 hp hot
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (Subgroup.mem_centralizer_iff.mp htC y hy))
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hJt) hy1 hy3 s.J_mul_J hyJ

theorem mem_P₁
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3) {c : G}
    (hcH : c ∈ s.H) (hcN : c ∈ Subgroup.normalizer (V : Set G))
    (hcC : c ∈ Subgroup.centralizer
      ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G))
    (hodd : Odd (orderOf c)) : c ∈ f5.P₁ := by
  have hcKE := s.fr.mem_KE_of_odd hcH hodd
  have hcP : c ∈ Subgroup.normalizer (f5.P₁ : Set G) := by
    rw [← hK.inf_H h22 h26i hp]
    exact Sec54.mem_normalizer_inf hcN (Subgroup.le_normalizer hcH)
  have hk : c ∈ Subgroup.normalizer (f5.P₁ : Set G) ⊓ (s.K ⊔ s.fr.E) :=
    Subgroup.mem_inf.mpr ⟨hcP, hcKE⟩
  rw [f5.normalizer_eq] at hk
  have hBN := f5.B_le_normalizer_P₁
  have hEN : s.fr.E ≤ Subgroup.normalizer ((f5.P₁ ⊔ f5.B : Subgroup G) : Set G) :=
    fun e he => Sec52.mem_normalizer_sup (f5.E_le_normalizer_P₁ he) (f5.E_le_normalizer_B he)
  obtain ⟨y, hy, e, he, rfl⟩ := (mem_sup_iff_of_le_normalizer hEN).mp hk
  obtain ⟨u, hu, b, hb, rfl⟩ := (mem_sup_iff_of_le_normalizer hBN).mp hy
  have huC : u ∈ Subgroup.centralizer
      ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G) :=
    Subgroup.mem_centralizer_iff.mpr fun n hn =>
      (Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp hn).2 u (hK.P₁_le hu)).symm
  have hbeC : b * e ∈ Subgroup.centralizer
      ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G) := by
    have := Subgroup.mul_mem _ (Subgroup.inv_mem _ huC) hcC
    rwa [show u⁻¹ * (u * b * e) = b * e by group] at this
  obtain ⟨rfl, rfl⟩ := f5.eq_one_of_mul_mem_centralizer h26i hK.center_ne_bot
    (fun b hb => mem_normalizer_center (hK.B_le hb)) (hK.center_fpf h22 h26i hp) hb he hbeC
  rw [mul_one, mul_one]
  exact hu

theorem card_le_of_le_centralizer
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3)
    {Q : Subgroup G} (hQ : IsPGroup 3 Q)
    (hQC : Q ≤ Subgroup.centralizer
      ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G)) :
    Nat.card Q ≤ Nat.card V := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set C := Subgroup.centralizer ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G)
    with hCdef
  set M := C ⊓ Subgroup.normalizer (V : Set G) with hMdef
  have hVC : V ≤ C := fun v hv => Subgroup.mem_centralizer_iff.mpr fun n hn =>
    (Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp hn).2 v hv).symm
  have hVM : V ≤ M := le_inf hVC Subgroup.le_normalizer
  have hModd : ¬ 2 ∣ Nat.card M := fun h => hK.odd_card_centralizer h22 h26i hp
    (h.trans (Subgroup.card_dvd_of_le inf_le_left))
  have hNM : ∀ g ∈ Subgroup.normalizer (V : Set G), g ∈ Subgroup.normalizer (M : Set G) :=
    fun g hg => Sec54.mem_normalizer_inf
      (Sec54.mem_normalizer_centralizer (mem_normalizer_center hg)) (Subgroup.le_normalizer hg)
  set A := Subgroup.zpowers s.J with hAdef
  have hAM : A ≤ Subgroup.normalizer (M : Set G) := Subgroup.zpowers_le.mpr (hNM _ hK.J_le)
  have hA2 : IsPGroup 2 A :=
    IsPGroup.of_card (n := 1) (by rw [hAdef, Nat.card_zpowers, s.orderOf_J, pow_one])
  let := JT.conjAct A M hAM
  obtain ⟨T, hTinv⟩ := DisconnectedInvolutionGraph.Helpers.coprime_pgroup_exists_invariant_sylow
    (A := A) 2 3 hA2 hModd
  set S₂ := (T : Subgroup M).map M.subtype with hS₂def
  have hS₂M : S₂ ≤ M := Subgroup.map_subtype_le _
  have hS₂3 : IsPGroup 3 S₂ := T.isPGroup.map _
  have hS₂card : Nat.card S₂ = 3 ^ (Nat.card M).factorization 3 := by
    rw [hS₂def, Subgroup.card_map_of_injective M.subtype_injective, Sylow.card_eq_multiplicity]
  have hVS₂ : V ≤ S₂ := by
    have hn : (V.subgroupOf M).Normal :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer hVM).mpr inf_le_right
    have h3 : IsPGroup 3 (V.subgroupOf M) :=
      hK.isPGroup.comap_of_injective M.subtype M.subtype_injective
    have hle := h3.le_sylow_of_normal T
    intro v hv
    exact ⟨⟨v, hVM hv⟩, hle (Subgroup.mem_subgroupOf.mpr hv), rfl⟩
  have hJS₂ : s.J ∈ Subgroup.normalizer (S₂ : Set G) := by
    apply Sec53.mem_normalizer_of_conj_le
    rintro _ ⟨y, hy, rfl⟩
    exact ⟨_, hTinv ⟨s.J, Subgroup.mem_zpowers _⟩ y hy, rfl⟩
  have huniq : ∀ S' : Subgroup G, S' ≤ M → Nat.card S' = Nat.card S₂ →
      s.J ∈ Subgroup.normalizer (S' : Set G) → S' = S₂ := by
    intro S' hS'M hS'card hJS'
    have hcard' : Nat.card (S'.subgroupOf M) = 3 ^ (Nat.card M).factorization 3 := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hS'M).toEquiv, hS'card, hS₂card]
    let T' : Sylow 3 M := Sylow.ofCard (S'.subgroupOf M) hcard'
    have hT'inv : ∀ a : A, ∀ x ∈ (T' : Subgroup M), a • x ∈ (T' : Subgroup M) := by
      intro a x hx
      have haN : (a : G) ∈ Subgroup.normalizer (S' : Set G) := Subgroup.zpowers_le.mpr hJS' a.2
      exact (Subgroup.mem_normalizer_iff.mp haN x).mp hx
    obtain ⟨c, hcfix, hc⟩ :=
      SolvableHall.coprime_invariant_sylow_conjugacy hA2 hModd T T' hTinv hT'inv
    have hcH : (c : G) ∈ s.H := by
      have h1 := congrArg Subtype.val
        ((FixedPoints.mem_subgroup A M c).mp hcfix ⟨s.J, Subgroup.mem_zpowers _⟩)
      change s.J * (c : G) * s.J⁻¹ = c at h1
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      calc (c : G) * s.J = s.J * (c : G) * s.J⁻¹ * s.J := by rw [h1]
        _ = s.J * c := by group
    have hcodd : Odd (orderOf (c : G)) := by
      rw [Nat.odd_iff, ← Nat.two_dvd_ne_zero]
      exact fun h => hModd (h.trans (Subgroup.orderOf_dvd_natCard M c.2))
    have hcP := hK.mem_P₁ h22 h26i hp hcH (Subgroup.mem_inf.mp c.2).2
      (Subgroup.mem_inf.mp c.2).1 hcodd
    have hcT : c⁻¹ ∈ (T : Subgroup M) := by
      have : (c : G) ∈ S₂ := hVS₂ (hK.P₁_le hcP)
      obtain ⟨c', hc'T, hc'⟩ := this
      have : c' = c := Subtype.ext hc'
      rw [← this]
      exact Subgroup.inv_mem _ hc'T
    rw [Sec56.map_conj_eq (Subgroup.le_normalizer hcT)] at hc
    have h1 : S'.subgroupOf M = (T : Subgroup M) := by
      rw [hc]
      exact (Sylow.coe_ofCard _ hcard').symm
    calc S' = (S'.subgroupOf M).map M.subtype := by
          rw [Subgroup.subgroupOf_map_subtype, inf_of_le_left hS'M]
      _ = S₂ := by rw [h1]
  have hconjS₂ : ∀ g ∈ Subgroup.normalizer (V : Set G), g * s.J = s.J * g →
      g ∈ Subgroup.normalizer (S₂ : Set G) := by
    intro g hgV hgJ
    set S' := S₂.map (MulAut.conj g).toMonoidHom with hS'def
    have hS'M : S' ≤ M := by
      rintro _ ⟨r, hr, rfl⟩
      exact (Subgroup.mem_normalizer_iff.mp (hNM g hgV) r).mp (hS₂M hr)
    have hS'card : Nat.card S' = Nat.card S₂ :=
      Subgroup.card_map_of_injective (MulAut.conj g).injective
    have hJS' : s.J ∈ Subgroup.normalizer (S' : Set G) := by
      apply Sec53.mem_normalizer_of_conj_le
      rintro _ ⟨r, hr, rfl⟩
      refine ⟨s.J * r * s.J⁻¹, (Subgroup.mem_normalizer_iff.mp hJS₂ r).mp hr, ?_⟩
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
    have := huniq S' hS'M hS'card hJS'
    apply Sec56.mem_normalizer_of_map_conj_le
    rw [← hS'def, this]
  have hBS₂ : f5.B ≤ Subgroup.normalizer (S₂ : Set G) := fun b hb =>
    hconjS₂ b (hK.B_le hb) (s.commute_J (s.K_le_H (f5.B_le hb)))
  have hES₂ : s.fr.E ≤ Subgroup.normalizer (S₂ : Set G) := fun e he =>
    hconjS₂ e (hK.E_le he) (s.commute_J (s.fr.E_le_H he))
  have hS₂V : S₂ = V := hK.max S₂ hS₂3 hVS₂ hJS₂ hBS₂ hES₂
  have hMle : ∀ X : Subgroup G, IsPGroup 3 X → X ≤ M → Nat.card X ≤ Nat.card V := by
    intro X hX hXM
    have hX' : IsPGroup 3 (X.subgroupOf M) := hX.comap_of_injective M.subtype M.subtype_injective
    obtain ⟨T₃, hT₃⟩ := hX'.exists_le_sylow
    calc Nat.card X = Nat.card (X.subgroupOf M) :=
          (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hXM).toEquiv).symm
      _ ≤ Nat.card T₃ := Subgroup.card_le_of_le hT₃
      _ = Nat.card V := by rw [Sylow.card_eq_multiplicity, ← hS₂card, hS₂V]
  have hV' : IsPGroup 3 (V.subgroupOf C) :=
    hK.isPGroup.comap_of_injective C.subtype C.subtype_injective
  obtain ⟨S₁, hS₁⟩ := hV'.exists_le_sylow
  set S₁' := (S₁ : Subgroup C).map C.subtype with hS₁'def
  have hVS₁ : V ≤ S₁' := fun v hv => ⟨⟨v, hVC hv⟩, hS₁ (Subgroup.mem_subgroupOf.mpr hv), rfl⟩
  have hS₁'3 : IsPGroup 3 S₁' := S₁.isPGroup.map _
  have hS₁'C : S₁' ≤ C := Subgroup.map_subtype_le _
  have hQS : Nat.card Q ≤ Nat.card S₁' := by
    have hQ' : IsPGroup 3 (Q.subgroupOf C) := hQ.comap_of_injective C.subtype C.subtype_injective
    obtain ⟨S₃, hS₃⟩ := hQ'.exists_le_sylow
    calc Nat.card Q = Nat.card (Q.subgroupOf C) :=
          (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hQC).toEquiv).symm
      _ ≤ Nat.card S₃ := Subgroup.card_le_of_le hS₃
      _ = Nat.card S₁' := by
          rw [Sylow.card_eq_multiplicity, hS₁'def,
            Subgroup.card_map_of_injective C.subtype_injective, Sylow.card_eq_multiplicity]
  have hS₁V : S₁' = V := by
    by_contra hne
    obtain ⟨w, hwS, hwV, hwN⟩ :=
      Sec56.exists_mem_normalizer_of_lt hS₁'3 (lt_of_le_of_ne hVS₁ (Ne.symm hne))
    have hX : V ⊔ Subgroup.zpowers w ≤ M := sup_le hVM (Subgroup.zpowers_le.mpr
      (Subgroup.mem_inf.mpr ⟨hS₁'C hwS, hwN⟩))
    have hX3 : IsPGroup 3 (V ⊔ Subgroup.zpowers w : Subgroup G) :=
      hS₁'3.to_le (sup_le hVS₁ (Subgroup.zpowers_le.mpr hwS))
    have hlt : V < V ⊔ Subgroup.zpowers w := lt_of_le_of_ne le_sup_left fun h =>
      hwV (h ▸ Subgroup.mem_sup_right (Subgroup.mem_zpowers w))
    have h1 := Subgroup.card_lt_of_lt hlt
    have h2 := hMle _ hX3 hX
    omega
  rw [← hS₁V]
  exact hQS

theorem normalizer_le
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3) :
    Subgroup.normalizer (R : Set G) ≤
      Subgroup.normalizer ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G) := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hR1 : R ≠ ⊥ := fun h => f5.P₁_ne_bot (le_antisymm (h ▸ hK.rdata.P₁_le) bot_le)
  have hq : ∀ v ∈ V, ∀ m ∈ R, v * (m⁻¹ * (v * m * v⁻¹)) * v⁻¹ = m⁻¹ * (v * m * v⁻¹) := by
    intro v hv m hm
    have h1 := hK.commutator_mem h22 h26i hp (R.inv_mem hm) hv
    rw [inv_inv] at h1
    rw [show m⁻¹ * (v * m * v⁻¹) = m⁻¹ * v * m * v⁻¹ by group]
    rw [Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp h1).2 v hv, mul_inv_cancel_right]
  obtain ⟨M, hVM, -, hNM, hD⟩ := Sec56.exists_fixed_of_quadratic s.abelian_sylow
    hK.rdata.isPGroup hR1 hK.comm (hK.le_normalizer h22 h26i hp) hq
  set D := R ⊓ Subgroup.centralizer (M : Set G) with hDdef
  have hDN₁ : D ≤ V ⊓ Subgroup.centralizer (V : Set G) := fun d hd =>
    Subgroup.mem_inf.mpr ⟨hK.le (Subgroup.mem_inf.mp hd).1, Subgroup.mem_centralizer_iff.mpr
      fun v hv => Subgroup.mem_centralizer_iff.mp (Subgroup.mem_inf.mp hd).2 v (hVM hv)⟩
  have hDnorm : ∀ g ∈ Subgroup.normalizer (R : Set G), g ∈ Subgroup.normalizer (D : Set G) :=
    fun g hg => Sec54.mem_normalizer_inf hg (Sec54.mem_normalizer_centralizer (hNM g hg))
  obtain ⟨k, hk⟩ := f5.card_eq_q_pow hp (hK.rdata.isPGroup.to_le inf_le_left)
    (fun b hb => hDnorm b (hK.rdata.B_le hb))
    (fun b hb hb1 y hy => hK.fpf h22 h26i hp b hb hb1 y (hK.le (Subgroup.mem_inf.mp hy).1))
  have hk0 : k ≠ 0 := fun h => hD (Subgroup.eq_bot_of_card_eq _ (by rw [hk, h, pow_zero]))
  have hDeq : D = V ⊓ Subgroup.centralizer (V : Set G) :=
    Subgroup.eq_of_le_of_card_ge hDN₁ (by
      rw [hK.card_center h22 h26i hp, hk]
      exact Nat.le_self_pow hk0 _)
  intro g hg
  rw [← hDeq]
  exact hDnorm g hg

theorem false_of_exp
    (h22 : S_lemma_2_2) (h26i : S_lemma_2_6_i) (hp : s.p = 3)
    (h3 : 3 ∣ Nat.card s.fr.E) (hexp : ∃ y ∈ V, y ^ 3 ≠ 1) : False := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have h54 := lemma_5_4_of h22 h26i
  have hN₁el := hK.center_elementary h22 h26i hp
  have hJBE : f5.JBE ≤ Subgroup.normalizer
      ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G) :=
    fun g hg => mem_normalizer_center (hK.JBE_le hg)
  have hirr := hK.center_irred h22 h26i hp
  have hN := h54 G s hp f5 _ hN₁el hK.center_ne_bot hJBE hirr
  have hNR := hK.normalizer_le h22 h26i hp
  have hVR := hK.le_normalizer h22 h26i hp
  obtain ⟨S₀⟩ : Nonempty (Sylow 3 s.fr.E) := inferInstance
  set P₀ := (S₀ : Subgroup s.fr.E).map s.fr.E.subtype with hP₀def
  have hP₀E : P₀ ≤ s.fr.E := Subgroup.map_subtype_le _
  set a := (Nat.card s.fr.E).factorization 3 with ha
  have hP₀card : Nat.card P₀ = 3 ^ a := by
    rw [hP₀def, Subgroup.card_map_of_injective s.fr.E.subtype_injective,
      Sylow.card_eq_multiplicity]
  have hapos : 0 < a := Nat.Prime.factorization_pos_of_dvd Nat.prime_three Nat.card_pos.ne' h3
  have hP₀N : P₀ ≤ Subgroup.normalizer (V : Set G) := hP₀E.trans hK.E_le
  have hinf : V ⊓ P₀ = ⊥ := by
    have := f5.inf_E_eq_bot h26i hp hK.isPGroup hK.B_le
    rw [eq_bot_iff, ← this]
    exact inf_le_inf_left _ hP₀E
  set S := V ⊔ P₀ with hSdef
  have hScard : Nat.card S = Nat.card V * 3 ^ a := by
    rw [hSdef, Sec54.card_sup_eq_mul hP₀N hinf, hP₀card]
  have hS3 : IsPGroup 3 S := IsPGroup.of_card (n := 3 * s.f + a) (by
    rw [hScard, hK.card_V, Hyp.q, hp, ← pow_mul, ← pow_add, mul_comm s.f 3])
  have hSN : S ≤ Subgroup.normalizer (R : Set G) := sup_le hVR (hP₀E.trans hK.rdata.E_le)
  have hQmax : ∀ Q' : Subgroup G, IsPGroup 3 Q' → S ≤ Q' →
      Q' ≤ Subgroup.normalizer (R : Set G) → Q' ≤ S := by
    intro Q' hQ' hSQ' hQ'N
    have h1 := f5.card_le_of_le_normalizer hp hN hQ' (hQ'N.trans hNR)
    have h2 := hK.card_le_of_le_centralizer h22 h26i hp (hQ'.to_le inf_le_left) inf_le_right
    have hle : Nat.card Q' ≤ Nat.card S := by
      rw [hScard]
      calc Nat.card Q' ≤ 3 ^ (Nat.card s.fr.E).factorization 3 *
            Nat.card (Q' ⊓ Subgroup.centralizer
              ((V ⊓ Subgroup.centralizer (V : Set G) : Subgroup G) : Set G) : Subgroup G) := h1
        _ ≤ 3 ^ a * Nat.card V := Nat.mul_le_mul_left _ h2
        _ = Nat.card V * 3 ^ a := mul_comm _ _
    exact (Subgroup.eq_of_le_of_card_ge hSQ' hle).ge
  have hconj : ∀ g : G, R.map (MulAut.conj g).toMonoidHom ≤ S →
      R.map (MulAut.conj g).toMonoidHom = R := by
    intro g hg
    refine hK.eq_of_elementary h22 h26i hp hexp hP₀E hg ?_ ?_ ?_
    · rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      rw [show g * x * g⁻¹ * (g * y * g⁻¹) = g * (x * y) * g⁻¹ by group, hK.comm x hx y hy]
      group
    · rintro _ ⟨x, hx, rfl⟩
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      rw [conj_pow, hK.pow_three h22 h26i hp hx]
      group
    · rw [Subgroup.card_map_of_injective (MulAut.conj g).injective, hK.card_R]
  have hweak : ∀ g : G, (∀ w ∈ R, g * w * g⁻¹ ∈ S) → ∀ w ∈ R, g * w * g⁻¹ ∈ R := by
    intro g hg w hw
    have h1 := hconj g (by rintro _ ⟨v, hv, rfl⟩; exact hg v hv)
    have : g * w * g⁻¹ ∈ R.map (MulAut.conj g).toMonoidHom := ⟨w, hw, rfl⟩
    rwa [h1] at this
  let P : Sylow 3 G := ⟨S, hS3, fun {S'} hS' hle =>
    (Sec56.eq_of_le_of_weaklyClosed (hK.le.trans le_sup_left) hSN hQmax hweak hS' hle).le⟩
  have hWC : BenderSuzuki.External.WeaklyClosedIn (P : Subgroup G) R :=
    ⟨hK.le.trans le_sup_left, fun g hg => hconj g⁻¹ hg⟩
  have hres := Sec56.hallPResidual_normalizer_eq s.perfect P hWC hK.comm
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
  apply Frame5.not_mem_hallPResidual h54 hp f5 hN₁el hK.center_ne_bot hJBE hirr
    (hK.center_fpf h22 h26i hp) hxE hox (f5.exists_not_comm_B h26i hxE hx1)
  have hxR : x ∈ (BenderSuzuki.External.hallPResidual 3
      (Subgroup.normalizer (R : Set G))).map (Subgroup.normalizer (R : Set G)).subtype := by
    rw [hres]
    exact hK.rdata.E_le hxE
  exact Sec56.map_hallPResidual_le hNR hxR

end K3Data

end Frame5

end CFSG.Walter.W67
