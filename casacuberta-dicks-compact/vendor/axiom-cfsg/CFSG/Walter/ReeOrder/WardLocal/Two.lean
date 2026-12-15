/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/WardLocal/Two.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Adapters.QiuzhenLegacy.Theory.Character.Divisibility
public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BimoduleTrace
public import CFSG.CharacterTheory.BlockSectionOrthogonality.BlockOrthogonality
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Frattini.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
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
public import CFSG.Walter.ReeOrder.Ward.Construct
public import CFSG.Walter.ReeOrder.Ward.DefectTwo
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Formula
public import CFSG.Walter.ReeOrder.Ward.Fusion
public import CFSG.Walter.ReeOrder.Ward.Order
public import CFSG.Walter.ReeOrder.Ward.Values
public import CFSG.Walter.ReeOrder.WardLocal.Block
public import CFSG.Walter.ReeOrder.WardLocal.CentP
public import CFSG.Walter.ReeOrder.WardLocal.CentT
public import CFSG.Walter.ReeOrder.WardLocal.Class3
public import CFSG.Walter.ReeOrder.WardLocal.Five
public import CFSG.Walter.ReeOrder.WardLocal.Main
public import CFSG.Walter.ReeOrder.WardLocal.N1
public import CFSG.Walter.ReeOrder.WardLocal.NP
public import CFSG.Walter.ReeOrder.WardLocal.Outer
public import CFSG.Walter.ReeOrder.WardLocal.P1
public import CFSG.Walter.ReeOrder.WardLocal.P1b
public import CFSG.Walter.ReeOrder.WardLocal.P1c
public import CFSG.Walter.ReeOrder.WardLocal.P1d
public import CFSG.Walter.ReeOrder.WardLocal.Statements
public import CFSG.Walter.ReeOrder.WardLocal.Sylow1
public import CFSG.Walter.ReeOrder.WardLocal.Three
public import CFSG.Walter.ReeOrder.WardLocal.Trans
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

open scoped BigOperators Classical MatrixGroups Pointwise commutatorElement

namespace CFSG.Walter.WardLocal

open CFSG CFSG.Walter.Ward CFSG.Walter.JT CFSG.SmallDefect

section General

variable {G : Type} [Group G]

theorem map_commutator_subtype (H : Subgroup G) : (commutator H).map H.subtype = ⁅H, H⁆ := by
  rw [commutator_def, Subgroup.map_commutator, ← MonoidHom.range_eq_map, Subgroup.range_subtype]

theorem conj_smul_commutator (g : G) (A B : Subgroup G) :
    MulAut.conj g • ⁅A, B⁆ = ⁅MulAut.conj g • A, MulAut.conj g • B⁆ := by
  simp only [Subgroup.pointwise_smul_def]
  exact Subgroup.map_commutator A B _

theorem conj_smul_zpowers (g x : G) :
    MulAut.conj g • Subgroup.zpowers x = Subgroup.zpowers (g * x * g⁻¹) := by
  rw [Subgroup.pointwise_smul_def]
  exact MonoidHom.map_zpowers _ x

theorem mem_upperCentralSeries_two {H : Subgroup G} {x : G} :
    x ∈ (Subgroup.upperCentralSeries H 2).map H.subtype ↔
      x ∈ H ∧ ∀ y ∈ H, x * y * x⁻¹ * y⁻¹ ∈ (Subgroup.center H).map H.subtype := by
  constructor
  · intro hx
    obtain ⟨u, hu, rfl⟩ := Subgroup.mem_map.mp hx
    refine ⟨u.2, fun y hy => ?_⟩
    rw [show (2 : ℕ) = 1 + 1 from rfl, Subgroup.mem_upperCentralSeries_succ_iff] at hu
    have := hu ⟨y, hy⟩
    rw [Subgroup.upperCentralSeries_one] at this
    exact Subgroup.mem_map.mpr ⟨_, this, rfl⟩
  · rintro ⟨hx, h⟩
    refine Subgroup.mem_map.mpr ⟨⟨x, hx⟩, ?_, rfl⟩
    rw [show (2 : ℕ) = 1 + 1 from rfl, Subgroup.mem_upperCentralSeries_succ_iff]
    intro y
    rw [Subgroup.upperCentralSeries_one]
    obtain ⟨c, hc, hce⟩ := h y y.2
    have : ⁅(⟨x, hx⟩ : H), y⁆ = c := Subtype.ext hce.symm
    rw [this]; exact hc

theorem nilpotencyClass_eq_three {H : Type*} [Group H] [Group.IsNilpotent H]
    (h3 : Subgroup.upperCentralSeries H 3 = ⊤) (h2 : Subgroup.upperCentralSeries H 2 ≠ ⊤) :
    Group.nilpotencyClass H = 3 := by
  have hle := Subgroup.upperCentralSeries_eq_top_iff_nilpotencyClass_le.mp h3
  have hnot : ¬ Group.nilpotencyClass H ≤ 2 := fun h =>
    h2 (Subgroup.upperCentralSeries_eq_top_iff_nilpotencyClass_le.mpr h)
  omega

end General

variable {G : Type} [Group G] [Finite G]

theorem ward_two
    (h : ReeTypeHyp G) (P : Sylow 3 G) :
    let Pg : Subgroup G := P
    let Z : Subgroup G := (Subgroup.center Pg).map Pg.subtype
    let P₁ : Subgroup G := (commutator Pg).map Pg.subtype
    Nat.card Pg = h.q ^ 3 ∧
    (∀ g : G, Pg ⊓ (MulAut.conj g • Pg) = ⊥ ∨ Pg ⊓ (MulAut.conj g • Pg) = Pg) ∧
    IsElementaryAbelian 3 Z ∧ Nat.card Z = h.q ∧
    Group.nilpotencyClass Pg = 3 ∧
    P₁ = ⁅Pg, Pg⁆ ∧ P₁ = (frattini Pg).map Pg.subtype ∧
    P₁ = (Subgroup.upperCentralSeries Pg 2).map Pg.subtype ∧
    P₁ = Subgroup.closure {x : G | x ∈ Pg ∧ x ^ 3 = 1} ∧
    ⁅P₁, Pg⁆ = Z ∧
    Pg ≤ Subgroup.normalizer (P₁ : Set G) ∧ IsElementaryAbelian 3 P₁ ∧
    Nat.card P₁ = h.q ^ 2 ∧ Z ≤ P₁ ∧
    (∀ x ∈ P₁, x ∉ Z → Pg ⊓ Subgroup.centralizer ({x} : Set G) = P₁) ∧
    (∀ x ∈ Pg, x ∉ P₁ → orderOf x = 9 ∧
      Subgroup.centralizer ({x} : Set G) = Subgroup.zpowers x ⊔ Z ∧
      Pg ⊓ Subgroup.centralizer ({x} : Set G) = Subgroup.zpowers x ⊔ Z) ∧
    (fun x : G => x ^ 3) '' {x : G | x ∈ Pg ∧ x ∉ P₁} = {z : G | z ∈ Z ∧ z ≠ 1} ∧
    ∃ W : Subgroup G, IsCyclic W ∧ Nat.card W = h.q - 1 ∧ Pg ⊓ W = ⊥ ∧
      Subgroup.normalizer (Pg : Set G) = Pg ⊔ W ∧
      (∀ t ∈ W, orderOf t = 2 →
        Pg ⊓ Subgroup.centralizer ({t} : Set G) = P₁ ⊓ Subgroup.centralizer ({t} : Set G) ∧
        IsElementaryAbelian 3 (Pg ⊓ Subgroup.centralizer ({t} : Set G) : Subgroup G) ∧
        Nat.card (Pg ⊓ Subgroup.centralizer ({t} : Set G) : Subgroup G) = h.q ∧
        Z ⊓ Subgroup.centralizer ({t} : Set G) = ⊥ ∧
        P₁ = Z ⊔ (Pg ⊓ Subgroup.centralizer ({t} : Set G))) ∧
      ∀ R ∈ W, orderOf R = (h.q - 1) / 2 → ∀ R'' ∈ Subgroup.zpowers R, R'' ≠ 1 →
        Pg ⊓ Subgroup.centralizer ({R''} : Set G) = ⊥ := by
  intro Pg Z P₁
  let _ : Fintype G := Fintype.ofFinite G
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨⟨k, hk, hq⟩, hG⟩ := ward_order h
  have : CharP h.F 3 := ree_charP_three h hq
  obtain ⟨S, D, B, P₀, hP1P, hPc, hPn, hN1c⟩ := exists_data h hq hG
  obtain ⟨g, hQ⟩ := exists_conj_of_sylow hq hG hPc P
  have hK := h.card_F
  have hcT := B.hcT hq hK hG
  have hA := B.card_AA hq hK hG
  have hC1 : ∀ x : G, Odd (orderOf x) → 3 ∣ orderOf x →
      Nat.card (Subgroup.centralizer ({x} : Set G)) ∣ 2 * h.q ^ 3 :=
    fun _ hx h3 => B.card_centralizer_dvd hq hG hx h3
  have hm : h.q = 3 * (3 ^ k) ^ 2 := by rw [hq, ← pow_mul, ← pow_succ']; ring_nf
  have hZ0 := zcen_eq_CC hq hK hcT hG hA hP1P hPc hPn
  have hq27 : 27 ≤ h.q := S.q_ge
  have hconj_mul : ∀ x y : G, g⁻¹ * (x * y) * g = (g⁻¹ * x * g) * (g⁻¹ * y * g) := fun x y => by
    group
  have hconj_inj : ∀ x y : G, g⁻¹ * x * g = g⁻¹ * y * g → x = y := fun x y hxy => by
    have := congrArg (fun t => g * t * g⁻¹) hxy
    simpa [mul_assoc] using this
  have hconj_one : ∀ x : G, g⁻¹ * x * g = 1 ↔ x = 1 := fun x =>
    ⟨fun h1 => hconj_inj x 1 (by rw [h1]; group), fun h1 => by rw [h1]; group⟩
  have hconj_pow : ∀ x : G, ∀ n : ℕ, g⁻¹ * x ^ n * g = (g⁻¹ * x * g) ^ n := fun x n => by
    rw [show g⁻¹ * x * g = MulAut.conj g⁻¹ x by simp, ← map_pow]
    simp
  have hconj_comm : ∀ x y : G, g⁻¹ * (x * y * x⁻¹ * y⁻¹) * g =
      (g⁻¹ * x * g) * (g⁻¹ * y * g) * (g⁻¹ * x * g)⁻¹ * (g⁻¹ * y * g)⁻¹ := fun x y => by group
  have hback : ∀ x : G, g⁻¹ * (g * x * g⁻¹) * g = x := fun x => by group
  have hZmem : ∀ z, z ∈ Z ↔ g⁻¹ * z * g ∈ zcen P₀ := fun z => mem_zcen_conj hQ
  have hPg : Pg = MulAut.conj g • P₀ := conj_eq_smul hQ
  have hZsmul : Z = MulAut.conj g • zcen P₀ := conj_eq_smul hZmem
  have hP₁ : P₁ = MulAut.conj g • PP1 S := by
    show (commutator Pg).map Pg.subtype = _
    rw [map_commutator_subtype, hPg, ← conj_smul_commutator,
      B.commutator_eq_PP1 hq hK hG hP1P hPc hPn hN1c hm]
  have hP₁mem : ∀ x, x ∈ P₁ ↔ g⁻¹ * x * g ∈ PP1 S := fun x => by
    rw [hP₁]; exact mem_conj_smul_iff
  have hP₁le : P₁ ≤ Pg := fun x hx => (hQ x).mpr (hP1P ((hP₁mem x).mp hx))
  have hZle : Z ≤ Pg := fun z hz => (hQ z).mpr (mem_zcen.mp ((hZmem z).mp hz)).1
  have h6 : P₁ = ⁅Pg, Pg⁆ := map_commutator_subtype Pg
  have h10 : ⁅P₁, Pg⁆ = Z := by
    rw [hZsmul, hP₁, hPg, ← conj_smul_commutator,
      B.commutator_PP1_eq_zcen hq hK hG hP1P hPc hPn]
  have hout : ∀ x ∈ Pg, x ∉ P₁ → g⁻¹ * x * g ∈ P₀ ∧ g⁻¹ * x * g ∉ PP1 S := fun x hx hxP1 =>
    ⟨(hQ x).mp hx, fun h' => hxP1 ((hP₁mem x).mpr h')⟩
  have hcube_ne : ∀ x ∈ Pg, x ∉ P₁ → x ^ 3 ≠ 1 := fun x hx hxP1 h3 => by
    obtain ⟨hx0, hx0P1⟩ := hout x hx hxP1
    apply B.cube_ne_one_outer hq hK hG hP1P hPc hPn hN1c hm hx0 hx0P1
    rw [← hconj_pow, h3]; group
  have h8 : P₁ = (Subgroup.upperCentralSeries Pg 2).map Pg.subtype := by
    ext x
    rw [mem_upperCentralSeries_two]
    constructor
    · intro hx
      refine ⟨hP₁le hx, fun y hy => ?_⟩
      have := Subgroup.commutator_mem_commutator hx hy
      rw [h10] at this
      exact this
    · rintro ⟨hx, hxc⟩
      by_contra hxP1
      obtain ⟨hx0, hx0P1⟩ := hout x hx hxP1
      obtain ⟨g₀, hg₀, hg₀x⟩ :=
        B.exists_comm_not_mem_zcen hq hK hG hP1P hPc hPn hN1c hm hx0 hx0P1
      have hy : g * g₀ * g⁻¹ ∈ Pg := (hQ _).mpr (by rw [hback]; exact hg₀)
      have h1 := (hZmem _).mp (hxc _ hy)
      rw [hconj_comm, hback] at h1
      apply hg₀x
      have := (zcen P₀).inv_mem h1
      rwa [show ((g⁻¹ * x * g) * g₀ * (g⁻¹ * x * g)⁻¹ * g₀⁻¹)⁻¹ =
        g₀ * (g⁻¹ * x * g) * g₀⁻¹ * (g⁻¹ * x * g)⁻¹ by group] at this
  have hPp : IsPGroup 3 Pg := IsPGroup.of_card (n := 3 * (2 * k + 1))
    (by rw [card_sylow3 hq hG P, hq, ← pow_mul, mul_comm])
  have hP₁ne : P₁ ≠ Pg := by
    intro heq
    have h1 : Nat.card P₁ = h.q ^ 2 := by rw [hP₁, card_conj_smul, card_PP1 hq hK hcT hG]
    rw [heq, card_sylow3 hq hG P] at h1
    have : h.q ^ 2 < h.q ^ 3 := Nat.pow_lt_pow_right (by omega) (by norm_num)
    omega
  refine ⟨card_sylow3 hq hG P, B.inf_conj hq hK hG hP1P hPc hPn hN1c hQ, ?_, ?_, ?_, h6, ?_, h8,
    ?_, h10, ?_, ?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  ·
    refine isElementaryAbelian_three (fun x hx y hy => (mem_zcen.mp hx).2 y (hZle hy))
      (fun x hx => ?_)
    rw [← hconj_one, hconj_pow]
    exact PP1_pow_three hq hK hcT hG (B.zcen_le_PP1 hq hK hG hP1P hPc hPn ((hZmem x).mp hx))
  ·
    rw [hZsmul, card_conj_smul, B.card_zcen hq hK hG hP1P hPc hPn]
  ·
    have : Group.IsNilpotent Pg := hPp.isNilpotent
    apply nilpotencyClass_eq_three
    · rw [eq_top_iff]
      intro u _
      rw [Subgroup.mem_upperCentralSeries_succ_iff]
      intro v
      rw [← Subgroup.mem_map_iff_mem Pg.subtype_injective, ← h8, h6]
      exact Subgroup.commutator_mem_commutator u.2 v.2
    · intro htop
      apply hP₁ne
      rw [h8, htop, ← MonoidHom.range_eq_map, Subgroup.range_subtype]
  ·
    have : Fact (IsPGroup 3 Pg) := ⟨hPp⟩
    rw [frattini_eq_closure_commutator_union_powers (p := 3), MonoidHom.map_closure,
      Set.image_union]
    apply le_antisymm
    · intro x hx
      exact Subgroup.subset_closure (Or.inl hx)
    · rw [Subgroup.closure_le]
      rintro _ (⟨c, hc, rfl⟩ | ⟨y, ⟨u, rfl⟩, rfl⟩)
      · exact ⟨c, hc, rfl⟩
      · show Pg.subtype (u ^ 3) ∈ (P₁ : Set G)
        refine (hP₁mem _).mpr ?_
        show g⁻¹ * (u : G) ^ 3 * g ∈ PP1 S
        rw [hconj_pow]
        exact B.cube_mem_PP1 hq hK hG hP1P hPc hPn hN1c ((hQ u).mp u.2)
  ·
    apply le_antisymm
    · intro x hx
      refine Subgroup.subset_closure ⟨hP₁le hx, ?_⟩
      rw [← hconj_one, hconj_pow]
      exact PP1_pow_three hq hK hcT hG ((hP₁mem x).mp hx)
    · rw [Subgroup.closure_le]
      rintro x ⟨hx, hx3⟩
      by_contra hxP1
      exact hcube_ne x hx hxP1 hx3
  ·
    intro p hp
    rw [Subgroup.mem_normalizer_iff]
    intro y
    have hcm : ∀ a ∈ Pg, ∀ b ∈ Pg, a * b * a⁻¹ * b⁻¹ ∈ P₁ := fun a ha b hb => by
      rw [h6]; exact Subgroup.commutator_mem_commutator ha hb
    constructor
    · intro hy
      have e : p * y * p⁻¹ = (p * y * p⁻¹ * y⁻¹) * y := by group
      rw [e]
      exact P₁.mul_mem (hcm p hp y (hP₁le hy)) hy
    · intro hy
      have hyP : y ∈ Pg := by
        have e : y = p⁻¹ * (p * y * p⁻¹) * p := by group
        rw [e]
        exact Pg.mul_mem (Pg.mul_mem (Pg.inv_mem hp) (hP₁le hy)) hp
      have e : y = (y * p * y⁻¹ * p⁻¹) * (p * y * p⁻¹) := by group
      rw [e]
      exact P₁.mul_mem (hcm y hyP p hp) hy
  ·
    refine isElementaryAbelian_three (fun x hx y hy => ?_) (fun x hx => ?_)
    · apply hconj_inj
      rw [hconj_mul, hconj_mul]
      exact PP1_comm hq hK hcT hG ((hP₁mem x).mp hx) ((hP₁mem y).mp hy)
    · rw [← hconj_one, hconj_pow]
      exact PP1_pow_three hq hK hcT hG ((hP₁mem x).mp hx)
  ·
    rw [hP₁, card_conj_smul, card_PP1 hq hK hcT hG]
  ·
    intro z hz
    rw [hP₁mem]
    exact B.zcen_le_PP1 hq hK hG hP1P hPc hPn ((hZmem z).mp hz)
  ·
    intro x hx hxZ
    have hx0 := (hP₁mem x).mp hx
    have hxZ0 : g⁻¹ * x * g ∉ zcen P₀ := fun h' => hxZ ((hZmem x).mpr h')
    have heq := B.inf_centralizer_PP1 hq hK hG hP1P hPc hPn hx0 hxZ0
    ext y
    rw [hP₁mem, ← heq, Subgroup.mem_inf, Subgroup.mem_inf, hQ, mem_centralizer_conj (g := g)]
  ·
    intro x hx hxP1
    obtain ⟨hx0, hx0P1⟩ := hout x hx hxP1
    have hC : Subgroup.centralizer ({x} : Set G) = Subgroup.zpowers x ⊔ Z := by
      have hc0 := B.centralizer_outer hq hK hG hP1P hPc hPn hN1c hm hx0 hx0P1
      have hCx : Subgroup.centralizer ({x} : Set G) =
          MulAut.conj g • Subgroup.centralizer ({g⁻¹ * x * g} : Set G) :=
        conj_eq_smul fun y => mem_centralizer_conj
      rw [hCx, hc0, Subgroup.smul_sup, conj_smul_zpowers, ← hZsmul]
      congr 2
      group
    refine ⟨?_, hC, ?_⟩
    · rw [← orderOf_conj' g x]
      exact B.orderOf_outer hq hK hG hP1P hPc hPn hN1c hm hx0 hx0P1
    · rw [hC]
      exact inf_eq_right.mpr (sup_le (Subgroup.zpowers_le.mpr hx) hZle)
  ·
    ext z
    constructor
    · rintro ⟨x, ⟨hx, hxP1⟩, rfl⟩
      obtain ⟨hx0, hx0P1⟩ := hout x hx hxP1
      refine ⟨(hZmem _).mpr ?_, hcube_ne x hx hxP1⟩
      rw [hconj_pow]
      exact B.cube_mem_zcen hq hK hG hP1P hPc hPn hN1c hx0 hx0P1
    · rintro ⟨hz, hz1⟩
      obtain ⟨x₀, hx₀, hx₀P1, hx₀z⟩ := B.exists_cube_eq hq hK hG hP1P hPc hPn hN1c hm
        ((hZmem z).mp hz) (fun h1 => hz1 ((hconj_one z).mp h1))
      refine ⟨g * x₀ * g⁻¹, ⟨(hQ _).mpr (by rw [hback]; exact hx₀),
        fun h' => hx₀P1 (by have := (hP₁mem _).mp h'; rwa [hback] at this)⟩, ?_⟩
      apply hconj_inj
      simp only
      rw [hconj_pow, hback, hx₀z]
  ·
    set W : Subgroup G := MulAut.conj g • WW S with hW
    have hWmem : ∀ x, x ∈ W ↔ g⁻¹ * x * g ∈ WW S := fun x => mem_conj_smul_iff
    refine ⟨W, ?_, ?_, ?_, ?_, ?_, ?_⟩
    ·
      have : IsCyclic (WW S) := by rw [WW]; infer_instance
      exact isCyclic_of_surjective (Subgroup.equivSMul (MulAut.conj g) (WW S)).toMonoidHom
        (MulEquiv.surjective _)
    ·
      rw [card_conj_smul, card_WW hq hK]
    ·
      exact disjoint_iff.mp (Subgroup.disjoint_of_coprime_natCard (by
        rw [card_sylow3 hq hG P, card_conj_smul, card_WW hq hK]; exact coprime_q3 hq))
    ·
      symm
      refine sup_eq_normalizer ?_ ?_ ?_
      · intro w hw
        rw [Block.mem_normalizer_Q hQ]
        exact WW_le_normalizer hq hK hcT hG hA hC1 hP1P hPc hPn hN1c ((hWmem w).mp hw)
      · rw [card_sylow3 hq hG P, card_conj_smul, card_WW hq hK]; exact coprime_q3 hq
      · rw [B.card_normalizer_Q_eq hq hK hG hP1P hPc hPn hN1c hQ, card_sylow3 hq hG P,
          card_conj_smul, card_WW hq hK]
    ·
      intro t ht ht2
      have ht0 := (hWmem t).mp ht
      have htJ : g⁻¹ * t * g = S.J := by
        have h2 : (g⁻¹ * t * g) ^ 2 = 1 := by
          rw [← hconj_pow, ← ht2, pow_orderOf_eq_one]; group
        rcases WW_sq_eq_one hq hK ht0 h2 with h1 | h1
        · exfalso
          rw [hconj_one] at h1
          rw [h1, orderOf_one] at ht2
          omega
        · exact h1
      have hF0 : P₀ ⊓ Subgroup.centralizer ({S.J} : Set G) = FF S :=
        inf_centralizer_J hq hK hcT hP1P hPc
      have hF1 : PP1 S ⊓ Subgroup.centralizer ({S.J} : Set G) = FF S := by
        apply le_antisymm
        · intro x hx
          exact mem_FF_of_PP1_comm_J hq hK hx.1 (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.2)
        · intro x hx
          exact ⟨FF_le_PP1 hq hcT hx, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (FF_comm_J hx)⟩
      have hmemP : ∀ y, y ∈ Pg ⊓ Subgroup.centralizer ({t} : Set G) ↔ g⁻¹ * y * g ∈ FF S := by
        intro y
        rw [← hF0, Subgroup.mem_inf, Subgroup.mem_inf, hQ, mem_centralizer_conj (g := g), htJ]
      have hmemP₁ : ∀ y, y ∈ P₁ ⊓ Subgroup.centralizer ({t} : Set G) ↔
          g⁻¹ * y * g ∈ FF S := by
        intro y
        rw [← hF1, Subgroup.mem_inf, Subgroup.mem_inf, hP₁mem, mem_centralizer_conj (g := g), htJ]
      refine ⟨?_, ?_, ?_, ?_, ?_⟩
      · ext y; rw [hmemP, hmemP₁]
      · exact isElementaryAbelian_three (fun x hx y hy => hconj_inj _ _ (by
          rw [hconj_mul, hconj_mul]; exact FF_comm ((hmemP x).mp hx) ((hmemP y).mp hy)))
          (fun x hx => by
            rw [← hconj_one, hconj_pow]; exact FF_pow_three ((hmemP x).mp hx))
      · rw [conj_eq_smul hmemP, card_conj_smul, card_FF, hK]
      · rw [eq_bot_iff]
        intro y hy
        obtain ⟨hy1, hy2⟩ := Subgroup.mem_inf.mp hy
        rw [Subgroup.mem_bot, ← hconj_one]
        have hyF : g⁻¹ * y * g ∈ FF S := (hmemP y).mp ⟨hZle hy1, hy2⟩
        have hyC : g⁻¹ * y * g ∈ CC S hq hK hcT hG := by rw [← hZ0]; exact (hZmem y).mp hy1
        exact CC_inf_FF hq hK hcT hG hyC hyF
      · rw [hP₁, B.PP1_eq_sup hq hK hG hP1P hPc hPn, Subgroup.smul_sup, ← hZsmul,
          ← conj_eq_smul hmemP]
    ·
      intro R hR hRo R'' hR'' hR''1
      have hR0 := (hWmem R).mp hR
      obtain ⟨k', hk', hodd⟩ := Block.q_half hq
      have hRodd : Odd (orderOf (g⁻¹ * R * g)) := by
        rw [orderOf_conj', hRo, show (h.q - 1) / 2 = k' by omega]; exact hodd
      have hRR : g⁻¹ * R * g ∈ RR S := mem_RR_of_mem_WW hR0 hRodd
      have hR''0 : g⁻¹ * R'' * g ∈ RR S :=
        (Subgroup.zpowers_le.mpr hRR) (conj_mem_zpowers hR'')
      have hbot := inf_centralizer_RR hq hK hPc hR''0 (fun h1 => hR''1 ((hconj_one R'').mp h1))
      rw [eq_bot_iff]
      intro y hy
      obtain ⟨hy1, hy2⟩ := Subgroup.mem_inf.mp hy
      have : g⁻¹ * y * g ∈ P₀ ⊓ Subgroup.centralizer ({g⁻¹ * R'' * g} : Set G) :=
        ⟨(hQ y).mp hy1, (mem_centralizer_conj (g := g)).mp hy2⟩
      rw [hbot, Subgroup.mem_bot, hconj_one] at this
      rw [Subgroup.mem_bot]; exact this

end CFSG.Walter.WardLocal
