/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/WardLocal/Hall3.lean`.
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
public import CFSG.Assembly.Subnormal
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
public import CFSG.CharacterTheory.BlockSectionOrthogonality.Characters
public import CFSG.CharacterTheory.BlockSectionOrthogonality.GroupAlgebraSpectral
public import CFSG.CharacterTheory.BlockSectionOrthogonality.LocalCoefficients
public import CFSG.CharacterTheory.BlockSectionOrthogonality.PermutationTrace
public import CFSG.CharacterTheory.BrauerThirdMainTheorem.LocalCoefficientRing
public import CFSG.CharacterTheory.PSL2Table.Basic
public import CFSG.CharacterTheory.PSL2Table.Complete
public import CFSG.CharacterTheory.Semidihedral.MatrixCoverData
public import CFSG.CharacterTheory.Semidihedral.MatrixTorus
public import CFSG.CharacterTheory.Semidihedral.NormalForm
public import CFSG.CharacterTheory.Semidihedral.OddFieldLift
public import CFSG.CharacterTheory.Semidihedral.Presentation
public import CFSG.CharacterTheory.Semidihedral.ProjectiveSL2Cover
public import CFSG.CharacterTheory.Semidihedral.Subgroups
public import CFSG.CharacterTheory.SmallDefect.Basic
public import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterHom
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.CharacterTheory.TwoRankLowerBound.FixedPointComplementAction
public import CFSG.CharacterTheory.TwoRankLowerBound.LocalizedAlgebraicIntegers
public import CFSG.CharacterTheory.TwoRankLowerBound.NormalPQuotientNilpotent
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoCoordinateQuotients
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoProjective
public import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoSemilinear
public import CFSG.LocalAnalysis.ComponentClassification.CentralTwoKernelComponents
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelNormalizers
public import CFSG.LocalAnalysis.ComponentClassification.OddKernelTwoComponents
public import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.OrderForm
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.Ward.ArithEight
public import CFSG.Walter.ReeOrder.Ward.CharTools
public import CFSG.Walter.ReeOrder.Ward.Construct
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Eta
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.LTable
public import CFSG.Walter.ReeOrder.Ward.Mult
public import CFSG.Walter.ReeOrder.Ward.PSLData
public import CFSG.Walter.ReeOrder.Ward.PSLToWard
public import CFSG.Walter.ReeOrder.Ward.PSLWard
public import CFSG.Walter.ReeOrder.Ward.Parity
public import CFSG.Walter.ReeOrder.Ward.Sections
public import CFSG.Walter.ReeOrder.Ward.Setup
public import CFSG.Walter.ReeOrder.Ward.Seven
public import CFSG.Walter.ReeOrder.Ward.Special
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.ReeOrder.WardLocal.Block
public import CFSG.Walter.ReeOrder.WardLocal.Blocks2
public import CFSG.Walter.ReeOrder.WardLocal.CY
public import CFSG.Walter.ReeOrder.WardLocal.ClassMult
public import CFSG.Walter.ReeOrder.WardLocal.Five
public import CFSG.Walter.ReeOrder.WardLocal.Hall
public import CFSG.Walter.ReeOrder.WardLocal.Hall2
public import CFSG.Walter.ReeOrder.WardLocal.Main
public import CFSG.Walter.ReeOrder.WardLocal.N1
public import CFSG.Walter.ReeOrder.WardLocal.N1b
public import CFSG.Walter.ReeOrder.WardLocal.NP
public import CFSG.Walter.ReeOrder.WardLocal.P1
public import CFSG.Walter.ReeOrder.WardLocal.P1b
public import CFSG.Walter.ReeOrder.WardLocal.P1c
public import CFSG.Walter.ReeOrder.WardLocal.Three
public import CFSG.Walter.ReeOrder.WardLocal.Tools
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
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
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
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
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.IsFormallyReal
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
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finset.Sort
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
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorial.DoubleFactorial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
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
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dimension.Free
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
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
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
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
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
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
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
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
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
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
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
public import Mathlib.RingTheory.TotallySplit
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

open scoped BigOperators Classical MatrixGroups Pointwise

namespace CFSG.Walter.WardLocal

open CFSG CFSG.Walter.Ward CFSG.Walter.JT CFSG.SmallDefect CFSG.DirectProduct
open CFSG.BlockSectionOrthogonality.Helpers

section General

variable {G : Type} [Group G] [Fintype G]

theorem card_conj_image_mul_le (X : Subgroup G) :
    ((Finset.univ ×ˢ ((Finset.univ.filter (· ∈ X)).erase 1)).image
        (fun p : G × G => p.1 * p.2 * p.1⁻¹)).card *
      Nat.card (Subgroup.normalizer (X : Set G)) ≤ Nat.card G * (Nat.card X - 1) := by
  set s : Finset (G × G) := Finset.univ ×ˢ ((Finset.univ.filter (· ∈ X)).erase 1) with hs
  have hscard : s.card = Nat.card G * (Nat.card X - 1) := by
    rw [hs, Finset.card_product, Finset.card_univ (α := G), Finset.card_erase_of_mem (by simp),
      card_filter_eq, ← Nat.card_eq_fintype_card (α := G)]
  rw [← hscard, mul_comm]
  apply Finset.mul_card_image_le_card
  intro b hb
  obtain ⟨⟨g, x⟩, hgx, rfl⟩ := Finset.mem_image.mp hb
  simp only [hs, Finset.mem_product, Finset.mem_univ, true_and, Finset.mem_erase,
    Finset.mem_filter] at hgx
  obtain ⟨hx1, hxX⟩ := hgx
  rw [← card_filter_eq]
  refine Finset.card_le_card_of_injOn (fun n => (g * n, n⁻¹ * x * n)) ?_ ?_
  · intro n hn
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hn
    simp only [hs, Finset.coe_filter, Finset.mem_product, Finset.mem_univ, true_and,
      Finset.mem_erase, Finset.mem_filter, Set.mem_ofPred_eq]
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · intro h
      apply hx1
      have := congrArg (fun t => n * t * n⁻¹) h
      simpa [mul_assoc] using this
    · have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hn) x).mp hxX
      simpa using this
    · group
  · intro n _ n' _ h
    simp only [Prod.mk.injEq] at h
    exact mul_left_cancel h.1

theorem sum_normSq_eq (x : G) :
    ∑ χ ∈ (irreducibles_finite G).toFinset, Complex.normSq (χ x) =
      Nat.card (Subgroup.centralizer ({x} : Set G)) := by
  have h := sum_irr_mul_conj x x
  simp only [IsConj.refl, ↓reduceIte] at h
  have := congrArg Complex.re h
  simp only [Complex.re_sum, Complex.mul_conj, Complex.ofReal_re, Complex.natCast_re] at this
  exact this

omit [Fintype G] in
theorem card_mul_relIndex [Finite G] {H K : Subgroup G} (h : H ≤ K) :
    Nat.card H * H.relIndex K = Nat.card K := by
  rw [Subgroup.relIndex, ← (H.subgroupOf K).card_mul_index,
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe h).toEquiv]

end General

namespace WardL

variable {L : Type} [Group L] [Fintype L] {q : ℕ} (W : WardL L q (-1))

theorem pow_J'_mul {ρ : L} (hρ : ρ ∈ W.So) : (W.J' * ρ) ^ Nat.card W.So = W.J' := by
  have hc : Commute W.J' ρ := (W.So_comm ρ hρ).symm
  have hodd : Odd (Nat.card W.So) := by
    have h := W.So_card
    have hq := W.q_mod
    have : (Nat.card W.So : ℤ) % 2 = 1 := by omega
    exact Nat.odd_iff.mpr (by exact_mod_cast this)
  have h2 : W.J' ^ 2 = 1 := by rw [← W.orderOf_J', pow_orderOf_eq_one]
  obtain ⟨t, ht⟩ := hodd
  rw [hc.mul_pow, ht, pow_succ, pow_mul, h2, one_pow, one_mul,
    show ρ ^ (2 * t + 1) = ρ ^ Nat.card W.So by rw [ht]]
  have : ρ ^ Nat.card W.So = 1 := by
    have h' := congrArg Subtype.val (pow_card_eq_one' (G := W.So) (x := ⟨ρ, hρ⟩))
    rwa [Subgroup.coe_pow, Subgroup.coe_one] at h'
  rw [this, mul_one]

include W in
theorem four_mul_card_even :
    Nat.card L ≤ 4 * (Finset.univ.filter fun y : L => Even (orderOf y)).card := by
  set s := (Finset.univ : Finset L) ×ˢ (Finset.univ.filter (· ∈ W.So)) with hs
  set f : L × L → L := fun p => p.1 * (W.J' * p.2) * p.1⁻¹ with hf
  have hsub : s.image f ⊆ Finset.univ.filter fun y : L => Even (orderOf y) := by
    intro y hy
    obtain ⟨⟨g, ρ⟩, hgρ, rfl⟩ := Finset.mem_image.mp hy
    simp only [hs, Finset.mem_product, Finset.mem_univ, true_and, Finset.mem_filter] at hgρ
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, hf]
    rw [show g * (W.J' * ρ) * g⁻¹ = MulAut.conj g (W.J' * ρ) from rfl, MulEquiv.orderOf_eq]
    by_contra hodd
    rw [Nat.not_even_iff_odd] at hodd
    have hJ := pow_J'_mul W hgρ
    have hdvd : orderOf W.J' ∣ orderOf (W.J' * ρ) := by
      have := orderOf_pow_dvd (x := W.J' * ρ) (Nat.card W.So)
      rwa [hJ] at this
    rw [W.orderOf_J'] at hdvd
    exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr hdvd)
  have hfib : ∀ b ∈ s.image f, (s.filter fun p => f p = b).card ≤ q + 1 := by
    intro b hb
    obtain ⟨⟨g₀, ρ₀⟩, hgρ₀, rfl⟩ := Finset.mem_image.mp hb
    have hcJ : (Nat.card (Subgroup.centralizer ({W.J'} : Set L)) : ℤ) = q + 1 := by
      have := W.card_centralizer_J'; linarith
    have hcJ' : Nat.card (Subgroup.centralizer ({W.J'} : Set L)) = q + 1 := by
      exact_mod_cast hcJ
    rw [← hcJ', ← card_filter_eq]
    refine Finset.card_le_card_of_injOn (fun p => g₀⁻¹ * p.1) ?_ ?_
    · intro p hp
      simp only [Finset.coe_filter, hs, Finset.mem_product, Finset.mem_univ, true_and,
        Finset.mem_filter, Set.mem_ofPred_eq] at hp
      obtain ⟨hρ, hfp⟩ := hp
      simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq]
      simp only [hs, Finset.mem_product, Finset.mem_univ, true_and, Finset.mem_filter] at hgρ₀
      have h1 := congrArg (· ^ Nat.card W.So) hfp
      simp only [hf] at h1
      rw [show p.1 * (W.J' * p.2) * p.1⁻¹ = MulAut.conj p.1 (W.J' * p.2) from rfl,
        show g₀ * (W.J' * ρ₀) * g₀⁻¹ = MulAut.conj g₀ (W.J' * ρ₀) from rfl, ← map_pow,
        ← map_pow, pow_J'_mul W hρ, pow_J'_mul W hgρ₀, MulAut.conj_apply,
        MulAut.conj_apply] at h1
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      calc g₀⁻¹ * p.1 * W.J' = g₀⁻¹ * (p.1 * W.J' * p.1⁻¹) * p.1 := by group
        _ = g₀⁻¹ * (g₀ * W.J' * g₀⁻¹) * p.1 := by rw [h1]
        _ = W.J' * (g₀⁻¹ * p.1) := by group
    · intro p hp p' hp' h
      simp only [Finset.coe_filter, hs, Finset.mem_product, Finset.mem_univ, true_and,
        Finset.mem_filter, Set.mem_ofPred_eq] at hp hp'
      have h1 : p.1 = p'.1 := mul_left_cancel h
      have h2 : f p = f p' := hp.2.trans hp'.2.symm
      simp only [hf, h1] at h2
      have h3 : W.J' * p.2 = W.J' * p'.2 := by
        have := congrArg (fun t => p'.1⁻¹ * t * p'.1) h2
        simpa [mul_assoc] using this
      exact Prod.ext h1 (mul_left_cancel h3)
  have hle := Finset.card_le_mul_card_image s (q + 1) hfib
  have hscard : s.card = Nat.card L * Nat.card W.So := by
    rw [hs, Finset.card_product, Finset.card_univ (α := L), card_filter_eq,
      ← Nat.card_eq_fintype_card (α := L)]
  have hSo : 4 * Nat.card W.So = q + 1 := by have := W.So_card; omega
  have hcard := Finset.card_le_card hsub
  rw [hscard, ← hSo] at hle
  have hpos : 0 < Nat.card W.So := Nat.card_pos
  have : Nat.card L * Nat.card W.So ≤ (4 * (Finset.univ.filter fun y : L =>
      Even (orderOf y)).card) * Nat.card W.So := by
    calc Nat.card L * Nat.card W.So ≤ 4 * Nat.card W.So * (s.image f).card := hle
      _ ≤ 4 * Nat.card W.So * (Finset.univ.filter fun y : L => Even (orderOf y)).card :=
          Nat.mul_le_mul_left _ hcard
      _ = _ := by ring
  exact Nat.le_of_mul_le_mul_right this hpos

include W in
theorem four_mul_card_odd :
    4 * (Finset.univ.filter fun y : L => Odd (orderOf y)).card ≤ 3 * Nat.card L := by
  have h := four_mul_card_even W
  have hsplit := Finset.card_filter_add_card_filter_not (s := (Finset.univ : Finset L))
    (fun y : L => Even (orderOf y))
  have hodd : (Finset.univ.filter fun y : L => Odd (orderOf y)) =
      Finset.univ.filter fun y : L => ¬ Even (orderOf y) := by
    ext y; simp [Nat.not_even_iff_odd]
  rw [hodd]
  rw [Finset.card_univ, ← Nat.card_eq_fintype_card] at hsplit
  omega

omit [Fintype L] in
theorem comm_of_cyclic {H : Subgroup L} (hH : IsCyclic H) {a b : L} (ha : a ∈ H) (hb : b ∈ H) :
    a * b = b * a := by
  obtain ⟨g, hg⟩ := hH.exists_generator
  obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp (hg ⟨a, ha⟩)
  obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp (hg ⟨b, hb⟩)
  have h := congrArg Subtype.val ((Commute.zpow_zpow_self g i j).eq)
  simp only [Subgroup.coe_mul] at h
  rwa [hi, hj] at h

include W in
theorem isConj_inv_Ro {ρ : L} (hρ : ρ ∈ W.Ro) (hρ1 : ρ ≠ 1) : IsConj ρ ρ⁻¹ := by
  by_contra hnc
  have h := sum_irr_mul_conj ρ ρ⁻¹
  simp only [hnc, ite_false] at h
  have hreal : ∀ θ ∈ (irreducibles_finite L).toFinset, starRingEnd ℂ (θ ρ) = θ ρ := by
    intro θ hθ
    rw [Set.Finite.mem_toFinset] at hθ
    obtain ⟨h2, h3, h4, hS⟩ := W.val_Ro ρ hρ hρ1
    rcases (W.mem_irr_iff θ).mp hθ with rfl | rfl | rfl | rfl | hR | hS'
    · simp
    · rw [h2]; simp
    · rw [h3]; simp
    · rw [h4]; simp
    · have := congrFun (W.conj_R θ hR) ρ; simpa using this
    · rw [hS θ hS']; simp
  have h2 : ∀ θ ∈ (irreducibles_finite L).toFinset,
      θ ρ * starRingEnd ℂ (θ ρ⁻¹) = (Complex.normSq (θ ρ) : ℂ) := by
    intro θ hθ
    have hθ' := hθ
    rw [Set.Finite.mem_toFinset] at hθ'
    rw [inv_eq_conj hθ' ρ, RCLike.conj_conj, ← Complex.mul_conj, hreal θ hθ]
  rw [Finset.sum_congr rfl h2] at h
  have h' : ∑ θ ∈ (irreducibles_finite L).toFinset, Complex.normSq (θ ρ) = 0 := by
    exact_mod_cast h
  have h1 := (Finset.sum_eq_zero_iff_of_nonneg (fun θ _ => Complex.normSq_nonneg (θ ρ))).mp h' 1
    (by rw [Set.Finite.mem_toFinset]; exact W.one_mem)
  simp at h1

include W in
theorem centralizer_So_le {s : L} (hs : s ∈ W.So) (hs1 : s ≠ 1) :
    Subgroup.centralizer ({s} : Set L) ≤ Subgroup.centralizer ({W.J'} : Set L) := by
  have hterm : ∀ θ ∈ (irreducibles_finite L).toFinset,
      Complex.normSq (θ s) = Complex.normSq (θ (W.J' * s)) := by
    intro θ hθ
    rw [Set.Finite.mem_toFinset] at hθ
    obtain ⟨h2, h3, h4, hR⟩ := W.val_So s hs hs1
    obtain ⟨h2', h3', h4', hR'⟩ := W.val_J'So s hs
    rcases (W.mem_irr_iff θ).mp hθ with rfl | rfl | rfl | rfl | hθR | hθS
    · simp
    · rw [h2, h2']; simp
    · rw [h3, h3']; simp
    · rw [h4, h4']
    · rw [hR θ hθR, hR' θ hθR]
    · have hs1' : (⟨s, hs⟩ : W.So) ≠ 1 := fun h => hs1 (congrArg Subtype.val h)
      have e1 := W.valS_So θ hθS ⟨s, hs⟩ hs1'
      have e2 := W.valS_J'So θ hθS ⟨s, hs⟩
      simp only at e1 e2
      rw [e1, e2, Complex.normSq_mul, Complex.normSq_mul, Complex.normSq_mul]
      have : Complex.normSq ((W.eps θ : ℤ) : ℂ) = 1 := by
        rcases W.eps_eq θ hθS with he | he <;> rw [he] <;> simp
      rw [this, mul_one]
  have hcard : Nat.card (Subgroup.centralizer ({s} : Set L)) =
      Nat.card (Subgroup.centralizer ({W.J' * s} : Set L)) := by
    have h1 := sum_normSq_eq s
    have h2 := sum_normSq_eq (W.J' * s)
    rw [Finset.sum_congr rfl hterm, h2] at h1
    exact_mod_cast h1.symm
  have hpow : (W.J' * s) ^ (Nat.card W.So + 1) = s := by
    rw [pow_succ, pow_J'_mul W hs, ← mul_assoc, ← sq, ← W.orderOf_J', pow_orderOf_eq_one,
      one_mul]
  have hle : Subgroup.centralizer ({W.J' * s} : Set L) ≤ Subgroup.centralizer ({s} : Set L) := by
    intro y hy
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hy ⊢
    rw [← hpow]
    exact (Commute.pow_right hy _).eq
  have heq := Subgroup.eq_of_le_of_card_ge hle (le_of_eq hcard)
  intro y hy
  rw [← heq] at hy
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hy ⊢
  rw [← pow_J'_mul W hs]
  exact (Commute.pow_right hy _).eq

include W in
theorem conj_mem_So {y ρ : L} (hy : y * W.J' = W.J' * y) (hρ : ρ ∈ W.So) :
    y * ρ * y⁻¹ ∈ W.So := by
  apply W.centralizer_J'
  · have hρJ := W.So_comm ρ hρ
    have hy' : y⁻¹ * W.J' = W.J' * y⁻¹ := by
      calc y⁻¹ * W.J' = y⁻¹ * (W.J' * y) * y⁻¹ := by group
        _ = y⁻¹ * (y * W.J') * y⁻¹ := by rw [hy]
        _ = W.J' * y⁻¹ := by group
    calc y * ρ * y⁻¹ * W.J' = y * ρ * (W.J' * y⁻¹) := by rw [mul_assoc, hy']
      _ = y * (ρ * W.J') * y⁻¹ := by group
      _ = y * (W.J' * ρ) * y⁻¹ := by rw [hρJ]
      _ = (y * W.J') * ρ * y⁻¹ := by group
      _ = W.J' * (y * ρ * y⁻¹) := by rw [hy]; group
  · rw [show y * ρ * y⁻¹ = MulAut.conj y ρ from rfl, MulEquiv.orderOf_eq]
    have hodd : Odd (Nat.card W.So) := by
      have h := W.So_card
      have hq := W.q_mod
      have : (Nat.card W.So : ℤ) % 2 = 1 := by omega
      exact Nat.odd_iff.mpr (by exact_mod_cast this)
    exact Odd.of_dvd_nat hodd (Subgroup.orderOf_dvd_natCard _ hρ)

end WardL

theorem card_cls {G : Type} [Group G] [Fintype G] (x : G) :
    (cls x).card = Nat.card (ConjClasses.mk x).carrier := by
  have : (ConjClasses.mk x).carrier = ↑(cls x) := by
    ext g
    simp [cls, ConjClasses.mem_carrier_iff_mk_eq, ConjClasses.mk_eq_mk_iff_isConj]
  rw [this, Nat.card_coe_set_eq, Set.ncard_coe_finset]

variable {G : Type} [Group G] [Fintype G] {K : Type} [Field K] [Fintype K] [DecidableEq K]
  [CharP K 3] {q : ℕ} {S : WardSetup G PSL(2, K) q (-1)} {D : S.EtaData} {m : ℕ}
  (B : Block S D m) {k : ℕ} (hq : q = 3 ^ (2 * k + 1)) (hK : Fintype.card K = q)
  (hG : Nat.card G = q ^ 3 * (q ^ 3 + 1) * (q - 1))
  {P : Subgroup G} (hP1P : PP1 S ≤ P) (hPc : Nat.card P = q ^ 3)
  (hPn : ∀ n ∈ NN1 S, ∀ x ∈ P, n * x * n⁻¹ ∈ P) (hN1c : Nat.card (NN1 S) = q ^ 3 * (q - 1))

namespace Block

omit [CharP K 3] in
include S in
theorem not_four_dvd (x : G) : ¬ 4 ∣ orderOf x := by
  intro h4
  have hyo : orderOf (x ^ (orderOf x / 4)) = 4 := by
    rw [orderOf_pow_of_dvd (Nat.div_pos (Nat.le_of_dvd (orderOf_pos x) h4) (by norm_num)).ne'
      (Nat.div_dvd_of_dvd h4), Nat.div_div_self h4 (orderOf_pos x).ne']
  set y := x ^ (orderOf x / 4) with hy
  have hy2 : orderOf (y ^ 2) = 2 := by
    rw [orderOf_pow' y (by norm_num), hyo]; norm_num
  obtain ⟨c, hc⟩ := isConj_iff.mp (S.involution_conj _ hy2)
  have hz2 : c * y * c⁻¹ * (c * y * c⁻¹) = S.J := by rw [← hc, sq]; group
  have hzJ : c * y * c⁻¹ * S.J = S.J * (c * y * c⁻¹) := by rw [← hz2]; group
  obtain ⟨w, hw | hw⟩ := S.centralizer _ hzJ
  · exact S.J_not_mem (w * w) (by rw [map_mul, ← hw, hz2])
  · have : S.J * S.κ w * (S.J * S.κ w) = S.κ w * S.κ w := by
      calc S.J * S.κ w * (S.J * S.κ w) = S.J * (S.κ w * S.J) * S.κ w := by group
        _ = S.J * (S.J * S.κ w) * S.κ w := by rw [S.κ_comm w]
        _ = (S.J * S.J) * S.κ w * S.κ w := by group
        _ = S.κ w * S.κ w := by rw [S.J_mul, one_mul]
    exact S.J_not_mem (w * w) (by rw [map_mul, ← this, ← hw, hz2])

omit [CharP K 3] in
include S in
theorem even_decomp {x : G} (hx : Even (orderOf x)) :
    ∃ t u : G, t * u = x ∧ orderOf t = 2 ∧ u * t = t * u ∧ Odd (orderOf u) := by
  obtain ⟨o', ho'⟩ := hx
  have hodd : Odd o' := by
    by_contra h
    rw [Nat.not_odd_iff_even] at h
    obtain ⟨j, hj⟩ := h
    exact not_four_dvd (S := S) x ⟨j, by omega⟩
  have hpos : 0 < o' := by have := orderOf_pos x; omega
  refine ⟨x ^ o', x ^ (o' + 1), ?_, ?_, ?_, ?_⟩
  · rw [← pow_add, show o' + (o' + 1) = orderOf x + 1 by omega, pow_succ, pow_orderOf_eq_one,
      one_mul]
  · rw [orderOf_pow_of_dvd hpos.ne' ⟨2, by omega⟩, ho', ← two_mul, Nat.mul_div_cancel _ hpos]
  · exact (Commute.pow_pow_self x (o' + 1) o').eq
  · apply Odd.of_dvd_nat hodd
    apply orderOf_dvd_of_pow_eq_one
    obtain ⟨j, hj⟩ := hodd
    rw [← pow_mul, show (o' + 1) * o' = orderOf x * (j + 1) by rw [hj] at ho' ⊢; nlinarith,
      pow_mul, pow_orderOf_eq_one, one_pow]

omit [CharP K 3] in
theorem card_odd_centralizer_J :
    (Finset.univ.filter fun u : G => u * S.J = S.J * u ∧ Odd (orderOf u)).card =
      (Finset.univ.filter fun y : PSL(2, K) => Odd (orderOf y)).card := by
  rw [← Finset.card_image_of_injective _ S.κ_inj]
  congr 1
  ext u
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_image]
  constructor
  · rintro ⟨hu, hodd⟩
    obtain ⟨y, rfl⟩ := S.odd_mem_κ hu hodd
    exact ⟨y, by rwa [S.orderOf_κ] at hodd, rfl⟩
  · rintro ⟨y, hy, rfl⟩
    exact ⟨S.κ_comm y, by rwa [S.orderOf_κ]⟩

omit [CharP K 3] in
theorem card_odd_centralizer_conj {t c : G} (hc : c * t * c⁻¹ = S.J) :
    (Finset.univ.filter fun u : G => u * t = t * u ∧ Odd (orderOf u)).card =
      (Finset.univ.filter fun u : G => u * S.J = S.J * u ∧ Odd (orderOf u)).card := by
  refine Finset.card_nbij' (fun u => c * u * c⁻¹) (fun v => c⁻¹ * v * c) ?_ ?_ ?_ ?_
  · intro u hu
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hu ⊢
    constructor
    · rw [← hc]
      calc c * u * c⁻¹ * (c * t * c⁻¹) = c * (u * t) * c⁻¹ := by group
        _ = c * (t * u) * c⁻¹ := by rw [hu.1]
        _ = c * t * c⁻¹ * (c * u * c⁻¹) := by group
    · rw [show c * u * c⁻¹ = MulAut.conj c u from rfl, MulEquiv.orderOf_eq]
      exact hu.2
  · intro v hv
    simp only [Finset.coe_filter, Finset.mem_univ, true_and, Set.mem_ofPred_eq] at hv ⊢
    have ht : t = c⁻¹ * S.J * c := by rw [← hc]; group
    constructor
    · rw [ht]
      calc c⁻¹ * v * c * (c⁻¹ * S.J * c) = c⁻¹ * (v * S.J) * c := by group
        _ = c⁻¹ * (S.J * v) * c := by rw [hv.1]
        _ = c⁻¹ * S.J * c * (c⁻¹ * v * c) := by group
    · rw [show c⁻¹ * v * c = MulAut.conj c⁻¹ v by simp,
        MulEquiv.orderOf_eq]
      exact hv.2
  · intro u _; simp only; group
  · intro v _; simp only; group

omit [CharP K 3] in
include S hq in
theorem card_even_le :
    8 * (Finset.univ.filter fun x : G => Even (orderOf x)).card ≤ 3 * Nat.card G := by
  set F : G → Finset G := fun t =>
    (Finset.univ.filter fun u : G => u * t = t * u ∧ Odd (orderOf u)).image (t * ·) with hF
  have hsub : (Finset.univ.filter fun x : G => Even (orderOf x)) ⊆ (cls S.J).biUnion F := by
    intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    obtain ⟨t, u, rfl, ht, hut, hu⟩ := even_decomp (S := S) hx
    refine Finset.mem_biUnion.mpr ⟨t, mem_cls.mpr (S.involution_conj t ht), ?_⟩
    exact Finset.mem_image.mpr ⟨u, by simp [hut, hu], rfl⟩
  have hle := (Finset.card_le_card hsub).trans Finset.card_biUnion_le
  have hterm : ∀ t ∈ cls S.J, (F t).card ≤
      (Finset.univ.filter fun y : PSL(2, K) => Odd (orderOf y)).card := by
    intro t ht
    obtain ⟨c, hc⟩ := isConj_iff.mp (mem_cls.mp ht)
    refine Finset.card_image_le.trans (le_of_eq ?_)
    rw [card_odd_centralizer_conj hc, card_odd_centralizer_J]
  have hsum := Finset.sum_le_sum hterm
  rw [Finset.sum_const, smul_eq_mul] at hsum
  have hL := WardL.four_mul_card_odd S.W
  have hcls := card_conjClass_mul_card_centralizer S.J
  rw [← card_cls] at hcls
  have hCJ := S.card_C
  have hWc := S.W.card
  have hq1 : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
  have hCJ' : Nat.card (Subgroup.centralizer ({S.J} : Set G)) = 2 * Nat.card PSL(2, K) := by
    have h : ((Nat.card (Subgroup.centralizer ({S.J} : Set G)) : ℕ) : ℂ) =
        ((2 * Nat.card PSL(2, K) : ℕ) : ℂ) := by
      rw [hCJ, hWc]; push_cast [Nat.one_le_pow 2 q (by omega)]; ring
    exact_mod_cast h
  rw [hCJ'] at hcls
  calc 8 * (Finset.univ.filter fun x : G => Even (orderOf x)).card
      ≤ 8 * ((cls S.J).card * (Finset.univ.filter fun y : PSL(2, K) => Odd (orderOf y)).card) :=
        Nat.mul_le_mul_left _ (hle.trans hsum)
    _ = 2 * (cls S.J).card * (4 * (Finset.univ.filter fun y : PSL(2, K) =>
        Odd (orderOf y)).card) := by ring
    _ ≤ 2 * (cls S.J).card * (3 * Nat.card PSL(2, K)) := Nat.mul_le_mul_left _ hL
    _ = 3 * ((cls S.J).card * (2 * Nat.card PSL(2, K))) := by ring
    _ = 3 * Nat.card G := by rw [hcls]

include B hq hK hG hP1P hPc hPn hN1c in
theorem card_three_le :
    (Finset.univ.filter fun x : G => x ≠ 1 ∧ ∃ i : ℕ, orderOf x = 3 ^ i).card ≤
      (q ^ 3 + 1) * (q ^ 3 - 1) := by
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  let _ : Fintype (Sylow 3 G) := Fintype.ofFinite _
  have hsub : (Finset.univ.filter fun x : G => x ≠ 1 ∧ ∃ i : ℕ, orderOf x = 3 ^ i) ⊆
      (Finset.univ : Finset (Sylow 3 G)).biUnion
        (fun Q => (Finset.univ.filter (· ∈ (Q : Subgroup G))).erase 1) := by
    intro x hx
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hx
    obtain ⟨hx1, i, hi⟩ := hx
    have hp : IsPGroup 3 (Subgroup.zpowers x) := IsPGroup.of_card (n := i)
      (by rw [Nat.card_zpowers, hi])
    obtain ⟨Q, hQ⟩ := hp.exists_le_sylow
    exact Finset.mem_biUnion.mpr ⟨Q, Finset.mem_univ _,
      Finset.mem_erase.mpr ⟨hx1, by simp [hQ (Subgroup.mem_zpowers x)]⟩⟩
  refine (Finset.card_le_card hsub).trans (Finset.card_biUnion_le.trans ?_)
  have hterm : ∀ Q ∈ (Finset.univ : Finset (Sylow 3 G)),
      ((Finset.univ.filter (· ∈ (Q : Subgroup G))).erase 1).card = q ^ 3 - 1 := by
    intro Q _
    rw [Finset.card_erase_of_mem (by simp), card_filter_eq, card_sylow3 hq hG Q]
  rw [Finset.sum_congr rfl hterm, Finset.sum_const, Finset.card_univ, smul_eq_mul]
  have hN := card_normalizer hq hK (B.hcT hq hK hG) hG (B.card_AA hq hK hG)
    (fun _ hx h3 => B.card_centralizer_dvd hq hG hx h3) hP1P hPc hPn hN1c
  have hidx := (Subgroup.normalizer (P : Set G)).card_mul_index
  rw [hN, hG] at hidx
  have hq1 : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
  have hpos : 0 < q ^ 3 * (q - 1) := by
    have : 2 ≤ q := by rw [hq]; exact le_trans (by norm_num) (Nat.le_self_pow (by omega) 3)
    have : 0 < q - 1 := by omega
    positivity
  have hI : (Subgroup.normalizer (P : Set G)).index = q ^ 3 + 1 := by
    have : q ^ 3 * (q - 1) * (Subgroup.normalizer (P : Set G)).index =
        q ^ 3 * (q - 1) * (q ^ 3 + 1) := by rw [hidx]; ring
    exact Nat.eq_of_mul_eq_mul_left hpos this
  have hset : ((sylP hq hG hPc : Sylow 3 G) : Set G) = (P : Set G) :=
    congrArg (fun H : Subgroup G => (H : Set G)) (coe_sylP hq hG hPc)
  rw [← Nat.card_eq_fintype_card, Sylow.card_eq_index_normalizer (sylP hq hG hPc : Sylow 3 G),
    hset, hI]

omit [CharP K 3] in
theorem centralizer_Ro_eq {ρ : PSL(2, K)} (hρ : ρ ∈ S.W.Ro) (hρ1 : ρ ≠ 1) :
    Subgroup.centralizer ({ρ} : Set PSL(2, K)) = S.W.Ro := by
  have hle : S.W.Ro ≤ Subgroup.centralizer ({ρ} : Set PSL(2, K)) := fun r hr =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (WardL.comm_of_cyclic S.W.Ro_cyclic hr hρ)
  exact (Subgroup.eq_of_le_of_card_ge hle (by rw [S.W.Ro_centralizer ρ hρ hρ1])).symm

omit [CharP K 3] in
theorem odd_mem_κRo {ρ : PSL(2, K)} (hρ : ρ ∈ S.W.Ro) (hρ1 : ρ ≠ 1) {y : G}
    (hy : y * S.κ ρ = S.κ ρ * y) (hodd : Odd (orderOf y)) : y ∈ S.W.Ro.map S.κ := by
  have hJ : y * S.J = S.J * y := by
    apply S.normalizer rfl ρ hρ hρ1 y
    rw [show y⁻¹ * S.κ ρ * y = S.κ ρ by rw [mul_assoc, ← hy, ← mul_assoc, inv_mul_cancel,
      one_mul]]
    exact Subgroup.mem_zpowers _
  obtain ⟨w, rfl⟩ := S.odd_mem_κ hJ hodd
  refine Subgroup.mem_map.mpr ⟨w, ?_, rfl⟩
  rw [← centralizer_Ro_eq hρ hρ1, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  apply S.κ_inj
  rw [map_mul, map_mul]
  exact hy

omit [CharP K 3] in
include hq in
theorem two_mul_le_card_normalizer_Ro :
    2 * (q - 1) ≤ Nat.card (Subgroup.normalizer ((S.W.Ro.map S.κ : Subgroup G) : Set G)) := by
  obtain ⟨⟨ρ₀, hρ₀⟩, hgen⟩ := S.W.Ro_cyclic.exists_generator
  have hRo := S.W.Ro_card
  have hq27 := S.q_ge
  have hRo' : 2 * Nat.card S.W.Ro = q - 1 := by omega
  have hρ₀1 : ρ₀ ≠ 1 := by
    rintro rfl
    have : ∀ x : S.W.Ro, x = 1 := fun x => by
      obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp (hgen x)
      rw [← hi]; ext; simp
    have h1 : Nat.card S.W.Ro = 1 := by
      rw [Nat.card_eq_one_iff_unique]; exact ⟨⟨fun a b => (this a).trans (this b).symm⟩, ⟨1⟩⟩
    omega
  have hmem : ∀ ρ ∈ S.W.Ro, ∃ i : ℤ, ρ = ρ₀ ^ i := fun ρ hρ => by
    obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp (hgen ⟨ρ, hρ⟩)
    have h := congrArg Subtype.val hi
    rw [Subgroup.coe_zpow] at h
    exact ⟨i, h.symm⟩
  set N := Subgroup.normalizer ((S.W.Ro.map S.κ : Subgroup G) : Set G) with hN
  set C := Subgroup.centralizer ({S.κ ρ₀} : Set G) with hC
  have hCc : Nat.card C = q - 1 := by
    have h := S.card_centralizer_κR' hρ₀ hρ₀1
    have : ((Nat.card C : ℕ) : ℂ) = ((2 * Nat.card S.W.Ro : ℕ) : ℂ) := by rw [h]; push_cast; ring
    rw [← hRo']; exact_mod_cast this
  have hCN : C ≤ N := by
    intro c hc
    apply mem_normalizer_of_conj_mem
    intro x hx
    obtain ⟨ρ, hρ, rfl⟩ := Subgroup.mem_map.mp hx
    obtain ⟨i, rfl⟩ := hmem ρ hρ
    have hc' : c * S.κ ρ₀ = S.κ ρ₀ * c := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc
    rw [map_zpow, show c * S.κ ρ₀ ^ i * c⁻¹ = S.κ ρ₀ ^ i by
      rw [((Commute.zpow_right hc' i)).eq, mul_inv_cancel_right]]
    exact Subgroup.mem_map.mpr ⟨ρ₀ ^ i, Subgroup.zpow_mem _ hρ₀ i, by rw [map_zpow]⟩
  obtain ⟨g, hg⟩ := isConj_iff.mp (WardL.isConj_inv_Ro S.W hρ₀ hρ₀1)
  have hgN : S.κ g ∈ N := by
    apply mem_normalizer_of_conj_mem
    intro x hx
    obtain ⟨ρ, hρ, rfl⟩ := Subgroup.mem_map.mp hx
    obtain ⟨i, rfl⟩ := hmem ρ hρ
    refine Subgroup.mem_map.mpr ⟨g * ρ₀ ^ i * g⁻¹, ?_, by simp [map_mul, map_inv]⟩
    rw [show g * ρ₀ ^ i * g⁻¹ = (g * ρ₀ * g⁻¹) ^ i by
      rw [show g * ρ₀ * g⁻¹ = MulAut.conj g ρ₀ from rfl, ← map_zpow]; rfl, hg]
    exact Subgroup.zpow_mem _ (Subgroup.inv_mem _ hρ₀) i
  have hgC : S.κ g ∉ C := by
    intro h
    have h' := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp h
    have : ρ₀⁻¹ = ρ₀ := by
      rw [← hg]
      apply S.κ_inj
      rw [map_mul, map_mul, map_inv, h', mul_inv_cancel_right]
    have hsq : ρ₀ ^ 2 = 1 := by rw [sq]; nth_rewrite 1 [← this]; exact inv_mul_cancel ρ₀
    have hodd : Odd (orderOf ρ₀) := S.orderOf_Ro_odd hρ₀
    have h2 := orderOf_dvd_of_pow_eq_one hsq
    have h1 : orderOf ρ₀ = 1 := by
      rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h | h
      · exact h
      · rw [h] at hodd; exact absurd hodd (by decide)
    exact hρ₀1 (orderOf_eq_one_iff.mp h1)
  have hlt : C < N := lt_of_le_of_ne hCN (fun h => hgC (h ▸ hgN))
  have hdvd := Subgroup.card_dvd_of_le hCN
  have hlt' := Subgroup.card_lt_of_lt hlt
  obtain ⟨t, ht⟩ := hdvd
  have ht2 : 2 ≤ t := by
    rcases (show t = 0 ∨ t = 1 ∨ 2 ≤ t by omega) with h | h | h
    · rw [h, mul_zero] at ht; exact absurd ht Nat.card_pos.ne'
    · rw [h, mul_one] at ht; omega
    · exact h
  rw [ht, hCc]
  nlinarith

omit [CharP K 3] in
include hG in
theorem mem_image_Ro {x : G} (hodd : Odd (orderOf x)) {r : ℕ} (hr : r.Prime)
    (hrR : r ∣ Nat.card S.W.Ro) (hrx : r ∣ orderOf x) :
    x ∈ ((Finset.univ ×ˢ ((Finset.univ.filter (· ∈ S.W.Ro.map S.κ)).erase 1)).image
      (fun p : G × G => p.1 * p.2 * p.1⁻¹)) := by
  have : Fact r.Prime := ⟨hr⟩
  obtain ⟨y, hy⟩ : ∃ y, y = x ^ (orderOf x / r) := ⟨_, rfl⟩
  have hyo : orderOf y = r := by rw [hy]; exact exists_pow_orderOf_eq hr hrx
  obtain ⟨g, ρ, hρ, hρ1, hg⟩ := exists_conj_Ro hG hyo hrR
  have hxy : x * y = y * x := by rw [hy]; exact (Commute.self_pow x _).eq
  have hcomm : g⁻¹ * x * g * S.κ ρ = S.κ ρ * (g⁻¹ * x * g) := by
    rw [← hg]
    calc g⁻¹ * x * g * (g⁻¹ * y * g) = g⁻¹ * (x * y) * g := by group
      _ = g⁻¹ * (y * x) * g := by rw [hxy]
      _ = g⁻¹ * y * g * (g⁻¹ * x * g) := by group
  have hodd' : Odd (orderOf (g⁻¹ * x * g)) := by rw [orderOf_conj']; exact hodd
  have hmem := odd_mem_κRo hρ hρ1 hcomm hodd'
  have hx1 : g⁻¹ * x * g ≠ 1 := by
    intro h
    have : x = 1 := by
      have := congrArg (fun t => g * t * g⁻¹) h
      simpa [mul_assoc] using this
    rw [this, orderOf_one] at hrx
    exact hr.one_lt.ne' (Nat.dvd_one.mp hrx)
  refine Finset.mem_image.mpr ⟨(g, g⁻¹ * x * g), ?_, by
    show g * (g⁻¹ * x * g) * g⁻¹ = x; group⟩
  exact Finset.mem_product.mpr ⟨Finset.mem_univ _,
    Finset.mem_erase.mpr ⟨hx1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hmem⟩⟩⟩

omit [CharP K 3] in
include hq in
theorem So_arith :
    4 * Nat.card S.W.So = q + 1 ∧ Odd (Nat.card S.W.So) ∧ Nat.Coprime (Nat.card S.W.So) q ∧
      Nat.Coprime (Nat.card S.W.So) (q - 1) := by
  have h := S.W.So_card
  have hq8 := S.W.q_mod
  have h4 : 4 * Nat.card S.W.So = q + 1 := by omega
  have hodd : Odd (Nat.card S.W.So) := by
    have : (Nat.card S.W.So : ℤ) % 2 = 1 := by omega
    exact Nat.odd_iff.mpr (by exact_mod_cast this)
  have hq1 : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
  have hcq : Nat.Coprime (q + 1) q := Nat.isCoprime_iff_coprime.mp ⟨1, -1, by push_cast; ring⟩
  have hdvd : Nat.card S.W.So ∣ q + 1 := ⟨4, by omega⟩
  refine ⟨h4, hodd, Nat.Coprime.coprime_dvd_left hdvd hcq, ?_⟩
  apply Nat.coprime_of_dvd
  intro r hr hr1 hr2
  have hr3 : r ∣ (q + 1) - (q - 1) := Nat.dvd_sub (hr1.trans hdvd) hr2
  rw [show q + 1 - (q - 1) = 2 by omega] at hr3
  have : r = 2 := (Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp hr3
  subst this
  exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr hr1)

omit [CharP K 3] in
include hq hG in
theorem ppart_So (hm : q = 3 * m ^ 2) {r : ℕ} (hr : r.Prime) (hr2 : r ≠ 2)
    (hrS : r ∣ Nat.card S.W.So) : r ^ (Nat.card G).factorization r ∣ Nat.card S.W.So := by
  obtain ⟨h4, hodd, hcq, hcq1⟩ := So_arith hq (S := S)
  obtain ⟨-, -, c3, -, -, -⟩ := hall_coprime hm (m_odd hq hm)
  rw [mul_comm (q + 1 - 3 * m), ← hall_mul hm] at c3
  have hq1 : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
  have hq2 : q ≤ q ^ 2 := Nat.le_self_pow (by norm_num) q
  have hcard : Nat.card G = Nat.card S.W.So * (4 * q ^ 3 * (q - 1) * (q ^ 2 - q + 1)) := by
    rw [hG]
    have : (Nat.card S.W.So : ℤ) * 4 = q + 1 := by
      exact_mod_cast (by omega : Nat.card S.W.So * 4 = q + 1)
    zify [hq1, hq2]
    linear_combination (-((q : ℤ) ^ 3 * ((q : ℤ) - 1) * ((q : ℤ) ^ 2 - q + 1))) * this
  rw [hcard]
  have hq3 : 3 ≤ q := by rw [hq]; exact Nat.le_self_pow (by omega) 3
  refine ordProj_dvd_of_not_dvd Nat.card_pos ?_ ?_
  · have : 0 < q - 1 := by omega
    have : 0 < q ^ 2 - q + 1 := by omega
    positivity
  · intro h
    have hcop : ∀ n, Nat.Coprime (Nat.card S.W.So) n → ¬ r ∣ n := fun n hn hrn =>
      hr.one_lt.ne' (Nat.dvd_one.mp (by
        rw [← Nat.Coprime.gcd_eq_one hn]; exact Nat.dvd_gcd hrS hrn))
    have hdvd : Nat.card S.W.So ∣ q + 1 := ⟨4, by omega⟩
    rcases (Nat.Prime.dvd_mul hr).mp h with h | h
    · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
      · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
        · have h4' : r ∣ 2 ^ 2 := by norm_num; exact h
          exact hr2 ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp (hr.dvd_of_dvd_pow h4'))
        · exact hcop q hcq (hr.dvd_of_dvd_pow h)
      · exact hcop _ hcq1 h
    · exact hcop _ (Nat.Coprime.coprime_dvd_left hdvd c3.symm) h

include B hq hK hG hP1P hPc hPn hN1c in
theorem centralizer_κSo_le (hm : q = 3 * m ^ 2) {σ : PSL(2, K)} (hσ : σ ∈ S.W.So)
    (hσ1 : σ ≠ 1) :
    Subgroup.centralizer ({S.κ σ} : Set G) ≤ Subgroup.centralizer ({S.J} : Set G) := by
  set C := Subgroup.centralizer ({S.κ σ} : Set G) with hC
  set D := C ⊓ Subgroup.centralizer ({S.J} : Set G) with hD
  obtain ⟨hSo4, hSoodd, hSoq, hSoq1⟩ := So_arith hq (S := S)
  have hσo : orderOf σ ∣ Nat.card S.W.So := Subgroup.orderOf_dvd_natCard _ hσ
  have hσ_of : ∀ n : ℕ, Nat.Coprime (Nat.card S.W.So) n → orderOf σ ∣ n → False := by
    intro n hn hdvd
    have : orderOf σ = 1 := Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left hσo hn) hdvd
    exact hσ1 (orderOf_eq_one_iff.mp this)
  have hdvdq : Nat.card S.W.So ∣ q + 1 := ⟨4, by omega⟩
  obtain ⟨-, -, c3, -, -, -⟩ := hall_coprime hm (m_odd hq hm)
  have hcm : Nat.Coprime (Nat.card S.W.So) (q + 1 - 3 * m) :=
    Nat.Coprime.coprime_dvd_left hdvdq
      (Nat.Coprime.coprime_dvd_right (dvd_mul_right _ _) c3.symm)
  have hcp : Nat.Coprime (Nat.card S.W.So) (q + 1 + 3 * m) :=
    Nat.Coprime.coprime_dvd_left hdvdq
      (Nat.Coprime.coprime_dvd_right (dvd_mul_left _ _) c3.symm)
  have hq1 : 1 ≤ q := by rw [hq]; exact Nat.one_le_pow _ _ (by norm_num)
  have hprime : ∀ r : ℕ, r.Prime → r ∣ Nat.card C → r ≠ 2 → r ∣ Nat.card S.W.So := by
    intro r hr hrC hr2
    have : Fact r.Prime := ⟨hr⟩
    obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card' (G := C) r hrC
    have hz' : orderOf (z : G) = r := by rw [Subgroup.orderOf_coe]; exact hz
    have hzσ : (z : G) * S.κ σ = S.κ σ * z := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp z.2
    have hσz : S.κ σ ∈ Subgroup.centralizer ({(z : G)} : Set G) :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hzσ.symm
    have hσdvd : orderOf σ ∣ Nat.card (Subgroup.centralizer ({(z : G)} : Set G)) := by
      rw [← S.orderOf_κ]; exact Subgroup.orderOf_dvd_natCard _ hσz
    have hzodd : Odd (orderOf (z : G)) := by rw [hz']; exact hr.odd_of_ne_two hr2
    have hr3 : r ≠ 3 := by
      rintro rfl
      have hd := B.card_centralizer_dvd hq hG hzodd (by rw [hz'])
      exact hσ_of _ (Nat.Coprime.mul_right (Nat.coprime_two_right.mpr hSoodd)
        (Nat.Coprime.pow_right 3 hSoq)) (hσdvd.trans hd)
    have hra : ¬ r ∣ q + 1 - 3 * m := fun hra => by
      obtain ⟨hc, -⟩ := B.centralizer_minus hq hK hG hP1P hPc hPn hN1c hm hzodd hr hra
        (by rw [hz'])
      rw [hc] at hσdvd
      exact hσ_of _ hcm hσdvd
    have hrb : ¬ r ∣ q + 1 + 3 * m := fun hrb => by
      obtain ⟨hc, -⟩ := B.centralizer_plus hq hK hG hP1P hPc hPn hN1c hm hzodd hr hrb
        (by rw [hz'])
      rw [hc] at hσdvd
      exact hσ_of _ hcp hσdvd
    have hrq1 : ¬ r ∣ q - 1 := by
      intro hrq
      have hRo := S.W.Ro_card
      have hRo' : q - 1 = 2 * Nat.card S.W.Ro := by omega
      have hrR : r ∣ Nat.card S.W.Ro := by
        rw [hRo'] at hrq
        exact (Nat.Coprime.dvd_of_dvd_mul_left
          ((Nat.coprime_primes hr Nat.prime_two).mpr hr2) hrq)
      obtain ⟨g, ρ, hρ, hρ1, hg⟩ := exists_conj_Ro hG hz' hrR
      have hcR : Nat.card (Subgroup.centralizer ({S.κ ρ} : Set G)) = q - 1 := by
        have h := S.card_centralizer_κR' hρ hρ1
        have : ((Nat.card (Subgroup.centralizer ({S.κ ρ} : Set G)) : ℕ) : ℂ) =
            ((2 * Nat.card S.W.Ro : ℕ) : ℂ) := by rw [h]; push_cast; ring
        rw [hRo']; exact_mod_cast this
      have hmem : g⁻¹ * S.κ σ * g ∈ Subgroup.centralizer ({S.κ ρ} : Set G) := by
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← hg]
        calc g⁻¹ * S.κ σ * g * (g⁻¹ * z * g) = g⁻¹ * (S.κ σ * z) * g := by group
          _ = g⁻¹ * (z * S.κ σ) * g := by rw [hzσ]
          _ = g⁻¹ * z * g * (g⁻¹ * S.κ σ * g) := by group
      have h1 := Subgroup.orderOf_dvd_natCard _ hmem
      rw [orderOf_conj', S.orderOf_κ, hcR] at h1
      exact hσ_of _ hSoq1 h1
    have hrG : r ∣ Nat.card G := hrC.trans (Subgroup.card_subgroup_dvd_card C)
    rw [card_G_hall hq hG hm] at hrG
    have hrq : ¬ r ∣ q := fun h => hr3 ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_three).mp
      (hr.dvd_of_dvd_pow (hq ▸ h)))
    have hrq' : r ∣ q + 1 := by
      rcases (Nat.Prime.dvd_mul hr).mp hrG with h | h
      · exact absurd h hra
      · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
        · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
          · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
            · exact absurd (hr.dvd_of_dvd_pow h) hrq
            · exact absurd h hrq1
          · exact h
        · exact absurd h hrb
    rw [← hSo4] at hrq'
    exact (Nat.Coprime.dvd_of_dvd_mul_left
      (Nat.Coprime.pow_right 2 ((Nat.coprime_primes hr Nat.prime_two).mpr hr2))
      (by rw [show 4 = 2 ^ 2 by norm_num] at hrq'; exact hrq'))
  have hSoD : Nat.card S.W.So ∣ Nat.card D := by
    have hle : S.W.So.map S.κ ≤ D := by
      rintro _ ⟨ρ, hρ, rfl⟩
      refine ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_,
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (S.κ_comm ρ)⟩
      rw [← map_mul, ← map_mul, WardL.comm_of_cyclic S.W.So_cyclic hρ hσ]
    have := Subgroup.card_dvd_of_le hle
    rwa [Subgroup.card_map_of_injective S.κ_inj] at this
  have hJC : S.J ∈ C := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (S.κ_comm σ).symm
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hJp : IsPGroup 2 (Subgroup.zpowers (⟨S.J, hJC⟩ : C)) := IsPGroup.of_card (n := 1)
    (by rw [Nat.card_zpowers, Subgroup.orderOf_mk, S.orderOf_J, pow_one])
  obtain ⟨T, hT⟩ := hJp.exists_le_sylow
  have hsq : ∀ u ∈ (T : Subgroup C), (u : G) * u = 1 := by
    intro u hu
    obtain ⟨n, hn⟩ := (IsPGroup.iff_orderOf.mp T.isPGroup) ⟨u, hu⟩
    rw [Subgroup.orderOf_mk] at hn
    have hn' : orderOf (u : G) = 2 ^ n := by rw [Subgroup.orderOf_coe]; exact hn
    have hn1 : n ≤ 1 := by
      by_contra h
      have h4 : 4 ∣ 2 ^ n := by
        rw [show 4 = 2 ^ 2 by norm_num]; exact Nat.pow_dvd_pow 2 (by omega)
      exact not_four_dvd (S := S) (u : G) (hn' ▸ h4)
    have : orderOf (u : G) ∣ 2 := by
      rw [hn']; exact Nat.pow_dvd_pow 2 hn1 |>.trans (by norm_num)
    rw [← sq]; exact orderOf_dvd_iff_pow_eq_one.mp this
  have hJT : (⟨S.J, hJC⟩ : C) ∈ (T : Subgroup C) := hT (Subgroup.mem_zpowers _)
  have hTD : (T : Subgroup C) ≤ D.subgroupOf C := by
    intro t ht
    rw [Subgroup.mem_subgroupOf]
    refine ⟨t.2, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
    have e1 := hsq t ht
    have e2 : S.J * S.J = 1 := S.J_mul
    have e4 := hsq _ ((T : Subgroup C).mul_mem hJT ht)
    simp only [Subgroup.coe_mul] at e4
    calc (t : G) * S.J = t * S.J * ((S.J * t) * (S.J * t)) := by rw [e4, mul_one]
      _ = t * (S.J * S.J) * t * (S.J * t) := by group
      _ = t * t * (S.J * t) := by rw [e2]; group
      _ = S.J * t := by rw [e1]; group
  have h2part : 2 ^ (Nat.card C).factorization 2 ∣ Nat.card D := by
    rw [← T.card_eq_multiplicity, ← Nat.card_congr (Subgroup.subgroupOfEquivOfLe
      (inf_le_left : D ≤ C)).toEquiv]
    exact Subgroup.card_dvd_of_le hTD
  have hdvd : Nat.card C ∣ Nat.card D := by
    rw [← Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne', Finsupp.le_def]
    intro r
    by_cases hr : r.Prime
    · by_cases hr2 : r = 2
      · subst hr2
        exact (Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_two Nat.card_pos.ne').mp h2part
      · by_cases hrC : r ∣ Nat.card C
        · have hrSo := hprime r hr hrC hr2
          have h1 : (Nat.card C).factorization r ≤ (Nat.card G).factorization r :=
            (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').mpr
              (Subgroup.card_subgroup_dvd_card C) r
          have h2 : (Nat.card G).factorization r ≤ (Nat.card S.W.So).factorization r :=
            (Nat.Prime.pow_dvd_iff_le_factorization hr Nat.card_pos.ne').mp
              (ppart_So hq hG hm hr hr2 hrSo)
          have h3 : (Nat.card S.W.So).factorization r ≤ (Nat.card D).factorization r :=
            (Nat.factorization_le_iff_dvd Nat.card_pos.ne' Nat.card_pos.ne').mpr hSoD r
          omega
        · rw [Nat.factorization_eq_zero_of_not_dvd hrC]; exact Nat.zero_le _
    · rw [Nat.factorization_eq_zero_of_not_prime _ hr]; exact Nat.zero_le _
  have heq : D = C := Subgroup.eq_of_le_of_card_ge inf_le_left (Nat.le_of_dvd Nat.card_pos hdvd)
  intro x hx
  have hxD : x ∈ D := heq ▸ hx
  exact hxD.2

include B hq hK hG hP1P hPc hPn hN1c in
theorem odd_mem_κSo (hm : q = 3 * m ^ 2) {σ : PSL(2, K)} (hσ : σ ∈ S.W.So) (hσ1 : σ ≠ 1)
    {y : G} (hy : y * S.κ σ = S.κ σ * y) (hodd : Odd (orderOf y)) : y ∈ S.W.So.map S.κ := by
  have hyC : y ∈ Subgroup.centralizer ({S.κ σ} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hy
  have hJ := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp
    (B.centralizer_κSo_le hq hK hG hP1P hPc hPn hN1c hm hσ hσ1 hyC)
  obtain ⟨w, rfl⟩ := S.odd_mem_κ hJ hodd
  refine Subgroup.mem_map.mpr ⟨w, ?_, rfl⟩
  have hwσ : w ∈ Subgroup.centralizer ({σ} : Set PSL(2, K)) := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    apply S.κ_inj
    rw [map_mul, map_mul]; exact hy
  have hwJ := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (WardL.centralizer_So_le S.W hσ hσ1 hwσ)
  apply S.W.centralizer_J' w hwJ
  rwa [S.orderOf_κ] at hodd

omit [CharP K 3] in
include S in
theorem six_mul_le_card_normalizer_So :
    6 * (q + 1) ≤ Nat.card (Subgroup.normalizer ((S.W.So.map S.κ : Subgroup G) : Set G)) := by
  set N := Subgroup.normalizer ((S.W.So.map S.κ : Subgroup G) : Set G) with hN
  set H := N ⊓ Subgroup.centralizer ({S.J} : Set G) with hH
  have hJN : S.J ∈ N := by
    apply mem_normalizer_of_conj_mem
    intro x hx
    obtain ⟨ρ, hρ, rfl⟩ := Subgroup.mem_map.mp hx
    rw [← S.κ_comm ρ, mul_inv_cancel_right]
    exact Subgroup.mem_map_of_mem _ hρ
  have hκN : ∀ y, y * S.W.J' = S.W.J' * y → S.κ y ∈ N := by
    intro y hy
    apply mem_normalizer_of_conj_mem
    intro x hx
    obtain ⟨ρ, hρ, rfl⟩ := Subgroup.mem_map.mp hx
    rw [← map_inv, ← map_mul, ← map_mul]
    exact Subgroup.mem_map_of_mem _ (WardL.conj_mem_So S.W hy hρ)
  have hHc : 2 * (q + 1) ≤ Nat.card H := by
    have hCJ' : (Nat.card (Subgroup.centralizer ({S.W.J'} : Set PSL(2, K))) : ℤ) = q + 1 := by
      have := S.W.card_centralizer_J'; linarith
    have hCJ'' : Nat.card (Subgroup.centralizer ({S.W.J'} : Set PSL(2, K))) = q + 1 := by
      exact_mod_cast hCJ'
    have hb : Nat.card Bool = 2 := by rw [Nat.card_eq_fintype_card, Fintype.card_bool]
    have e : 2 * (q + 1) =
        Nat.card (Bool × Subgroup.centralizer ({S.W.J'} : Set PSL(2, K))) := by
      rw [Nat.card_prod, hb, hCJ'']
    rw [e]
    refine Nat.card_le_card_of_injective
      (fun p => ⟨(if p.1 then S.J else 1) * S.κ p.2, ?_⟩) ?_
    · have hy := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp p.2.2
      refine ⟨N.mul_mem ?_ (hκN _ hy), Subgroup.mul_mem _ ?_
        (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (S.κ_comm _))⟩
      · split_ifs
        · exact hJN
        · exact N.one_mem
      · split_ifs
        · exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
        · exact Subgroup.one_mem _
    · rintro ⟨b, y⟩ ⟨b', y'⟩ h
      have h' : (if b then S.J else 1) * S.κ y = (if b' then S.J else 1) * S.κ y' :=
        congrArg Subtype.val h
      cases b <;> cases b' <;> simp only [Bool.false_eq_true, ↓reduceIte, one_mul] at h'
      · exact Prod.ext rfl (Subtype.ext (S.κ_inj h'))
      · exact absurd h'.symm (S.J_mul_ne y' y)
      · exact absurd h' (S.J_mul_ne y y')
      · exact Prod.ext rfl (Subtype.ext (S.κ_inj (mul_left_cancel h')))
  have hAN : S.A ∈ N := by
    have hA' : S.A⁻¹ ∈ N := by
      apply mem_normalizer_of_conj_mem
      intro x hx
      obtain ⟨ρ, hρ, rfl⟩ := Subgroup.mem_map.mp hx
      obtain ⟨ρ', hρ', h'⟩ := S.A_So ρ hρ
      rw [inv_inv, h']
      exact Subgroup.mem_map_of_mem _ hρ'
    simpa using N.inv_mem hA'
  have hAJ : S.A * S.J ≠ S.J * S.A := by
    intro h
    apply S.J_not_mem S.W.J'
    rw [← S.A_J, mul_assoc, ← h, ← mul_assoc, inv_mul_cancel, one_mul]
  have hA3 : S.A ^ 3 = 1 := by rw [← S.orderOf_A, pow_orderOf_eq_one]
  have hidx : 3 ≤ H.relIndex N := by
    have hpos : 0 < H.relIndex N := by
      have := card_mul_relIndex (inf_le_left : H ≤ N)
      rcases Nat.eq_zero_or_pos (H.relIndex N) with h0 | h0
      · rw [h0, mul_zero] at this; exact absurd this.symm Nat.card_pos.ne'
      · exact h0
    have h1 : H.relIndex N ≠ 1 := by
      rw [Ne, Subgroup.relIndex_eq_one]
      intro hle
      exact hAJ (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hle hAN).2)
    have h2 : H.relIndex N ≠ 2 := by
      intro h2
      have hsq := Subgroup.mul_self_mem_of_index_two h2 ⟨S.A, hAN⟩
      rw [Subgroup.mem_subgroupOf] at hsq
      have hA2 : S.A * S.A ∈ Subgroup.centralizer ({S.J} : Set G) := hsq.2
      apply hAJ
      have : S.A = (S.A * S.A) * (S.A * S.A) := by
        calc S.A = S.A ^ 3 * S.A := by rw [hA3, one_mul]
          _ = (S.A * S.A) * (S.A * S.A) := by rw [pow_three]; group
      rw [this]
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (Subgroup.mul_mem _ hA2 hA2)
    omega
  have hcard := card_mul_relIndex (inf_le_left : H ≤ N)
  rw [← hcard]
  nlinarith

include B hq hK hG hP1P hPc hPn hN1c in
theorem mem_image_So (hm : q = 3 * m ^ 2) {x : G} (hodd : Odd (orderOf x)) {r : ℕ}
    (hr : r.Prime) (hrS : r ∣ Nat.card S.W.So) (hrx : r ∣ orderOf x) :
    x ∈ ((Finset.univ ×ˢ ((Finset.univ.filter (· ∈ S.W.So.map S.κ)).erase 1)).image
      (fun p : G × G => p.1 * p.2 * p.1⁻¹)) := by
  have : Fact r.Prime := ⟨hr⟩
  obtain ⟨-, hSoodd, -, -⟩ := So_arith hq (S := S)
  have hr2 : r ≠ 2 := by
    rintro rfl; exact (Nat.not_even_iff_odd.mpr hSoodd) (even_iff_two_dvd.mpr hrS)
  obtain ⟨y, hy⟩ : ∃ y, y = x ^ (orderOf x / r) := ⟨_, rfl⟩
  have hyo : orderOf y = r := by rw [hy]; exact exists_pow_orderOf_eq hr hrx
  have hH : r ^ (Nat.card G).factorization r ∣ Nat.card (S.W.So.map S.κ) := by
    rw [Subgroup.card_map_of_injective S.κ_inj]; exact ppart_So hq hG hm hr hr2 hrS
  have hyp : IsPGroup r (Subgroup.zpowers y) := by
    apply IsPGroup.of_card (n := 1)
    rw [Nat.card_zpowers, hyo, pow_one]
  obtain ⟨g, hg⟩ := exists_conj_mem_of_full _ hH hyp
  obtain ⟨σ, hσ, hσg⟩ := Subgroup.mem_map.mp hg
  have hσ1 : σ ≠ 1 := by
    rintro rfl
    rw [map_one] at hσg
    have : y = 1 := by
      have := congrArg (fun t => g * t * g⁻¹) hσg.symm
      simpa [mul_assoc] using this
    rw [this, orderOf_one] at hyo
    exact hr.one_lt.ne hyo
  have hxy : x * y = y * x := by rw [hy]; exact (Commute.self_pow x _).eq
  have hcomm : g⁻¹ * x * g * S.κ σ = S.κ σ * (g⁻¹ * x * g) := by
    rw [hσg]
    calc g⁻¹ * x * g * (g⁻¹ * y * g) = g⁻¹ * (x * y) * g := by group
      _ = g⁻¹ * (y * x) * g := by rw [hxy]
      _ = g⁻¹ * y * g * (g⁻¹ * x * g) := by group
  have hodd' : Odd (orderOf (g⁻¹ * x * g)) := by rw [orderOf_conj']; exact hodd
  have hmem := B.odd_mem_κSo hq hK hG hP1P hPc hPn hN1c hm hσ hσ1 hcomm hodd'
  have hx1 : g⁻¹ * x * g ≠ 1 := by
    intro h
    have : x = 1 := by
      have := congrArg (fun t => g * t * g⁻¹) h
      simpa [mul_assoc] using this
    rw [this, orderOf_one] at hrx
    exact hr.one_lt.ne' (Nat.dvd_one.mp hrx)
  refine Finset.mem_image.mpr ⟨(g, g⁻¹ * x * g), ?_, by
    show g * (g⁻¹ * x * g) * g⁻¹ = x; group⟩
  exact Finset.mem_product.mpr ⟨Finset.mem_univ _,
    Finset.mem_erase.mpr ⟨hx1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hmem⟩⟩⟩

omit [CharP K 3] in
include hq hG in
theorem mem_image_hall {M : Subgroup G} (hm : q = 3 * m ^ 2) {n : ℕ}
    (hn : n = q + 1 - 3 * m ∨ n = q + 1 + 3 * m) (hMc : Nat.card M = n)
    (hcen : ∀ x ∈ M, x ≠ 1 → Subgroup.centralizer ({x} : Set G) = M) {x : G} {p : ℕ}
    (hp : p.Prime) (hpn : p ∣ n) (hpx : p ∣ orderOf x) :
    x ∈ ((Finset.univ ×ˢ ((Finset.univ.filter (· ∈ M)).erase 1)).image
      (fun p : G × G => p.1 * p.2 * p.1⁻¹)) := by
  obtain ⟨g, hg⟩ := exists_conj_mem_of_hall hq hG hm hn hMc hcen hp hpn hpx
  have hx1 : g⁻¹ * x * g ≠ 1 := by
    intro h
    have : x = 1 := by
      have := congrArg (fun t => g * t * g⁻¹) h
      simpa [mul_assoc] using this
    rw [this, orderOf_one] at hpx
    exact hp.one_lt.ne' (Nat.dvd_one.mp hpx)
  refine Finset.mem_image.mpr ⟨(g, g⁻¹ * x * g), ?_, by
    show g * (g⁻¹ * x * g) * g⁻¹ = x; group⟩
  exact Finset.mem_product.mpr ⟨Finset.mem_univ _,
    Finset.mem_erase.mpr ⟨hx1, Finset.mem_filter.mpr ⟨Finset.mem_univ _, hg⟩⟩⟩

omit [CharP K 3] in
include B hq hG in
theorem three_elem_of_odd {x : G} (hodd : Odd (orderOf x)) (h3 : 3 ∣ orderOf x) :
    ∃ i : ℕ, orderOf x = 3 ^ i := by
  obtain ⟨e, b, hb3, hxb⟩ := Nat.exists_eq_pow_mul_and_not_dvd (orderOf_pos x).ne' 3 (by norm_num)
  have he : 1 ≤ e := by
    by_contra h
    have : e = 0 := by omega
    rw [this, pow_zero, one_mul] at hxb
    exact hb3 (hxb ▸ h3)
  have hb0 : b ≠ 0 := by
    rintro rfl; rw [mul_zero] at hxb; exact (orderOf_pos x).ne' hxb
  have hz : orderOf (x ^ b) = 3 ^ e := by
    rw [orderOf_pow_of_dvd hb0 ⟨3 ^ e, by rw [hxb]; ring⟩, hxb,
      Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hb0)]
  have hzodd : Odd (orderOf (x ^ b)) := by rw [hz]; exact Odd.pow (by decide)
  have hz3 : 3 ∣ orderOf (x ^ b) := by rw [hz]; exact dvd_pow_self 3 (by omega)
  have hd := B.card_centralizer_dvd hq hG hzodd hz3
  have hxz : x ∈ Subgroup.centralizer ({x ^ b} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (Commute.self_pow x b).eq
  have h1 := (Subgroup.orderOf_dvd_natCard _ hxz).trans hd
  have hbdvd : b ∣ 2 * q ^ 3 := (Dvd.intro_left _ hxb.symm).trans h1
  have hbodd : Odd b := Odd.of_dvd_nat hodd (Dvd.intro_left _ hxb.symm)
  have hb2 : Nat.Coprime b 2 := Nat.coprime_two_right.mpr hbodd
  have hb3' : Nat.Coprime b 3 :=
    ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hb3).symm
  have hbq : Nat.Coprime b (2 * q ^ 3) := by
    rw [hq, ← pow_mul]
    exact Nat.Coprime.mul_right hb2 (Nat.Coprime.pow_right _ hb3')
  have hb1 : b = 1 := Nat.Coprime.eq_one_of_dvd hbq hbdvd
  exact ⟨e, by rw [hxb, hb1, mul_one]⟩

end Block

end CFSG.Walter.WardLocal
