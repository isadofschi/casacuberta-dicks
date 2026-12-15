/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section7ZA.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.Burnside
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.Dihedral.BlueprintDefs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.CentralizerMap
public import CFSG.GroupTheory.SolvableHallNodes
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.Group.Conjugacy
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_2_a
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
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
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4D
public import CFSG.Walter.ReeOrder.JT.Section4H
public import CFSG.Walter.ReeOrder.JT.Section7A
public import CFSG.Walter.ReeOrder.JT.Section7G
public import CFSG.Walter.ReeOrder.JT.Section7I
public import CFSG.Walter.ReeOrder.JT.Section7J
public import CFSG.Walter.ReeOrder.JT.Section7M
public import CFSG.Walter.ReeOrder.JT.Section7N
public import CFSG.Walter.ReeOrder.JT.Section7P
public import CFSG.Walter.ReeOrder.JT.Section7Q
public import CFSG.Walter.ReeOrder.JT.Section7R
public import Mathlib
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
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
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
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
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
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
public import Mathlib.GroupTheory.Perm.Support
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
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
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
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
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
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
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.Walter.JT

open scoped IsMulCommutative Pointwise MatrixGroups
open CFSG CFSG.Walter.Transitivity

variable {G : Type} [Group G] [Finite G]

section General

variable {X : Type*} [Group X]

theorem mem_of_pow_mem_of_coprime {H : Subgroup X} {x : X} {m n : ℕ}
    (hm : x ^ m ∈ H) (hn : x ^ n ∈ H) (hmn : Nat.Coprime m n) : x ∈ H := by
  have h1 := Nat.gcd_eq_gcd_ab m n
  rw [Nat.Coprime.gcd_eq_one hmn, Nat.cast_one] at h1
  have : x = (x ^ m) ^ (Nat.gcdA m n) * (x ^ n) ^ (Nat.gcdB m n) := by
    rw [← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul, ← zpow_add, ← h1, zpow_one]
  rw [this]
  exact H.mul_mem (H.zpow_mem hm _) (H.zpow_mem hn _)

theorem conj_ne_of_pow_three {V : Subgroup X} (hV : IsKleinFour V) {s : X}
    (hsN : s ∈ Subgroup.normalizer (V : Set X)) (hs3 : s ^ 3 = 1)
    (hsC : s ∉ Subgroup.centralizer (V : Set X)) {v : X} (hv : v ∈ V) (hv1 : v ≠ 1) :
    s * v * s⁻¹ ≠ v ∧ s * (s * v * s⁻¹) * s⁻¹ ≠ v := by
  have hs3C : s ^ 3 ∈ Subgroup.centralizer (V : Set X) := by
    rw [hs3]
    exact Subgroup.one_mem _
  refine ⟨fun h0 => hv1 (eq_one_of_conj_eq_of_pow_three_mem hV hsN hs3C hsC hv h0), ?_⟩
  intro h0
  have hs2N : s ^ 2 ∈ Subgroup.normalizer (V : Set X) := Subgroup.pow_mem _ hsN 2
  have hs23 : (s ^ 2) ^ 3 ∈ Subgroup.centralizer (V : Set X) := by
    rw [← pow_mul, show 2 * 3 = 3 * 2 by rfl, pow_mul, hs3, one_pow]
    exact Subgroup.one_mem _
  have hs2C : s ^ 2 ∉ Subgroup.centralizer (V : Set X) := fun hC => hsC (by
    have : s = (s ^ 2) ^ 2 := by
      rw [← pow_mul, show 2 * 2 = 3 + 1 by rfl, pow_add, hs3, one_mul, pow_one]
    rw [this]
    exact Subgroup.pow_mem _ hC 2)
  have h1 : s ^ 2 * v * (s ^ 2)⁻¹ = v := by
    calc s ^ 2 * v * (s ^ 2)⁻¹ = s * (s * v * s⁻¹) * s⁻¹ := by rw [pow_two]; group
      _ = v := h0
  exact hv1 (eq_one_of_conj_eq_of_pow_three_mem hV hs2N hs23 hs2C hv h1)

variable [Finite X]

theorem isSolvable_of_prime_dvd {r p : ℕ} (hr : r.Prime) (hp : p.Prime) (hrp : r ≠ p)
    {H : Subgroup X} (hH : ∀ d : ℕ, d.Prime → d ∣ Nat.card H → d = r ∨ d = p) :
    Group.IsSolvable H := by
  classical
  obtain ⟨a, m, hm, hcard⟩ := Nat.exists_eq_pow_mul_and_not_dvd (Nat.card_pos (α := H)).ne' r
    hr.ne_one
  have hm0 : m ≠ 0 := by
    rintro rfl
    rw [mul_zero] at hcard
    exact Nat.card_pos.ne' hcard
  have hmp : m = p ^ m.primeFactorsList.length :=
    Nat.eq_prime_pow_of_unique_prime_dvd hm0 (fun {d} hd hdm => by
      rcases hH d hd (hcard ▸ Dvd.dvd.mul_left hdm _) with h1 | h1
      · exact absurd (h1 ▸ hdm) hm
      · exact h1)
  have : Fintype H := Fintype.ofFinite H
  exact Burnside.finite_group_isSolvable_of_card_eq_prime_pow_mul_prime_pow hr hp hrp
    (by rw [← Nat.card_eq_fintype_card, hcard, hmp])

theorem card_eq_of_isPiSubgroup_maximal {π : Set Nat.Primes} {Z : Subgroup X}
    (hmax : ∀ Z' : Subgroup X, IsPiSubgroup π Z' → Z ≤ Z' → Z' ≤ Z) (hZ : IsPiSubgroup π Z)
    {r : ℕ} [hr : Fact r.Prime] (hrπ : (⟨r, hr.out⟩ : Nat.Primes) ∈ π) {D : Subgroup X}
    (hZD : Z ≤ Subgroup.normalizer (D : Set X))
    (hDcard : Nat.card D = r ^ (Nat.card Z).factorization r)
    (hsolv : Group.IsSolvable (Subgroup.normalizer (D : Set X))) :
    Nat.card D = r ^ (Nat.card X).factorization r := by
  set N := Subgroup.normalizer (D : Set X) with hNdef
  have hZπ : IsPiSubgroup π (Z.subgroupOf N) := by
    intro q hq
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hZD).toEquiv] at hq
    exact hZ q hq
  obtain ⟨M', hM', hZM'⟩ := SolvableHall.solvable_hall_containment hsolv π _ hZπ
  set M := M'.map N.subtype with hMdef
  have hMcard : Nat.card M = Nat.card M' := Subgroup.card_map_of_injective N.subtype_injective
  have hMπ : IsPiSubgroup π M := fun q hq => hM'.p_in_pi_of_p_dvd_card q (hMcard ▸ hq)
  have hZM : Z ≤ M := fun z hz =>
    ⟨⟨z, hZD hz⟩, hZM' (by rw [Subgroup.mem_subgroupOf]; exact hz), rfl⟩
  have hMZ : M = Z := le_antisymm (hmax M hMπ hZM) hZM
  have hNr : (Nat.card N).factorization r = (Nat.card Z).factorization r := by
    have hidx : ¬ r ∣ M'.index := fun hd => hM'.p_in_pi_of_p_dvd_index ⟨r, hr.out⟩ hd hrπ
    rw [← M'.card_mul_index, Nat.factorization_mul Nat.card_pos.ne'
      Subgroup.index_ne_zero_of_finite, Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd hidx, add_zero, ← hMcard, hMZ]
  set n := (Nat.card Z).factorization r with hndef
  by_contra hne
  have hdvd : r ^ n ∣ Nat.card X := hDcard ▸ Subgroup.card_subgroup_dvd_card D
  have hle : n ≤ (Nat.card X).factorization r :=
    (Nat.Prime.pow_dvd_iff_le_factorization hr.out Nat.card_pos.ne').mp hdvd
  have hlt : n < (Nat.card X).factorization r := by
    rcases hle.lt_or_eq with h1 | h1
    · exact h1
    · exact absurd (by rw [hDcard, h1]) hne
  have h2 : r ^ (n + 1) ∣ Nat.card X :=
    (Nat.Prime.pow_dvd_iff_le_factorization hr.out Nat.card_pos.ne').mpr hlt
  have h3 := Sylow.prime_pow_dvd_card_normalizer h2 hDcard
  have h4 := (Nat.Prime.pow_dvd_iff_le_factorization hr.out Nat.card_pos.ne').mp h3
  rw [hNr] at h4
  omega

end General

namespace JTHyp

variable (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem nine_dvd_card_centralizer_of_commute
    {s u : G} (hs3 : orderOf s = 3)
    (hu : orderOf u = 2) (hsu : s * u = u * s) :
    9 ∣ Nat.card (Subgroup.centralizer ({s} : Set G)) := by
  have hp := h.p_ne_two_of_eq_three hp3
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨a, ha⟩ := h.exists_conj_eq_t hp hu
  have hs't : a * s * a⁻¹ ∈ Subgroup.centralizer ({h.t} : Set G) := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← ha]
    calc a * s * a⁻¹ * (a * u * a⁻¹) = a * (s * u) * a⁻¹ := by group
      _ = a * (u * s) * a⁻¹ := by rw [hsu]
      _ = a * u * a⁻¹ * (a * s * a⁻¹) := by group
  have hs'3 : orderOf (a * s * a⁻¹) = 3 := by
    rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hs3]
  have hs'F : a * s * a⁻¹ ∈ h.F := h.mem_F_of_odd hs't (by rw [hs'3]; decide)
  have hu' := h.unipotentFacts hp3
  have hz3 : IsPGroup h.p (Subgroup.zpowers (a * s * a⁻¹)) := by
    rw [hp3]
    exact IsPGroup.of_card (by rw [Nat.card_zpowers, hs'3, pow_one] :
      Nat.card (Subgroup.zpowers (a * s * a⁻¹)) = 3 ^ 1)
  obtain ⟨R, hsR, hRF, hRcard⟩ :=
    hu'.exists_le (Subgroup.zpowers (a * s * a⁻¹)) ((Subgroup.zpowers_le).mpr hs'F) hz3
  have hRab := hu'.abelian R hRF hRcard
  have hRC : R ≤ Subgroup.centralizer ({a * s * a⁻¹} : Set G) := fun x hx =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (congrArg Subtype.val
      (hRab.is_comm.comm ⟨x, hx⟩ ⟨_, hsR (Subgroup.mem_zpowers _)⟩))
  have hcard : Nat.card (Subgroup.centralizer ({a * s * a⁻¹} : Set G)) =
      Nat.card (Subgroup.centralizer ({s} : Set G)) := by
    rw [← MulAut.conj_apply, ← centralizer_singleton_map,
      Subgroup.card_map_of_injective (MulAut.conj a).injective]
  have hf2 : 2 ≤ h.f := by
    have := h.five_lt
    rw [hp3] at this
    by_contra hf
    interval_cases hf' : h.f <;> norm_num at this
  have h9 : 9 ∣ Nat.card R := by
    rw [hRcard, hp3, show (9 : ℕ) = 3 ^ 2 by norm_num]
    exact pow_dvd_pow 3 hf2
  rw [← hcard]
  exact h9.trans (Subgroup.card_dvd_of_le hRC)

theorem eq_one_of_commute_t_w
    (c : TorusConf h) {p : ℕ} [hp : Fact p.Prime]
    (hpq : p ∣ (h.q - 1) / 2) {P₀ : Subgroup G} (hP₀ : IsPGroup p P₀) (hCpP₀ : c.Cp p ≤ P₀)
    {z : G} (hzP : z ∈ P₀) (hzt : z * h.t = h.t * z) (hzw : z * c.w = c.w * z) : z = 1 := by
  have hzCp : z ∈ c.Cp p := by
    rw [← h.inf_centralizer_t_eq hp3 c hpq hP₀ hCpP₀]
    exact ⟨hzP, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hzt⟩
  have hzC : z ∈ c.C := c.Cp_le_C p hzCp
  have hinv := c.torus.inv z hzC
  rw [← hzw, mul_inv_cancel_right] at hinv
  have hCodd : Odd (Nat.card c.C) := by
    have := c.card_C
    have hq8 := h.q_mod_eight_of_eq_three hp3
    exact Nat.odd_iff.mpr (by omega)
  have hzodd : Odd (orderOf z) := Odd.of_dvd_nat hCodd (Subgroup.orderOf_dvd_natCard c.C hzC)
  have h2 : orderOf z ∣ 2 := orderOf_dvd_of_pow_eq_one (by
    rw [pow_two]
    nth_rewrite 2 [hinv]
    exact mul_inv_cancel z)
  rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h1 | h1
  · exact orderOf_eq_one_iff.mp h1
  · rw [h1] at hzodd
    exact absurd hzodd (by decide)

theorem exists_fixed_omegaZ
    (c : TorusConf h) {p : ℕ} [hp : Fact p.Prime]
    (hpq : p ∣ (h.q - 1) / 2) (P₀ : Sylow p G) (hCpP₀ : c.Cp p ≤ P₀)
    (hT₀P₀ : c.T₀ ≤ Subgroup.normalizer ((P₀ : Subgroup G) : Set G))
    (hnc₀ : ¬ IsCyclic (P₀ : Subgroup G)) :
    ∃ s : G, s ∈ Subgroup.normalizer ((P₀ : Subgroup G) : Set G) ∧
      s ∈ Subgroup.normalizer (c.T₀ : Set G) ∧ orderOf s = 3 ∧
      ∃ w₀ ∈ omegaZ (P₀ : Subgroup G) p, w₀ ≠ 1 ∧ w₀ * s = s * w₀ := by
  classical
  have hp7 := h.seven_le_of_pi hp3 hpq
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hW₀ : ¬ IsCyclic (omegaZ (P₀ : Subgroup G) p) := fun hc =>
    h.false_of_isCyclic_omegaZ hp3 c hpq P₀ hT₀P₀ hnc₀ hc
  obtain ⟨s, hsP, hsT, hs3⟩ := h.exists_orderOf_three hp3 c hpq P₀ hT₀P₀ hW₀
  obtain ⟨-, hΩ⟩ := h.omegaOne_eq_omegaZ hp3 c hpq P₀ hT₀P₀ hsP hsT hs3
  refine ⟨s, hsP, hsT, hs3, ?_⟩
  set W := omegaZ (P₀ : Subgroup G) p with hWdef
  have hWc : ∀ a ∈ W, ∀ b ∈ W, a * b = b * a := fun a ha b hb => mul_comm_of_mem_omegaZ ha hb
  have hNW : ∀ n ∈ Subgroup.normalizer ((P₀ : Subgroup G) : Set G), ∀ x ∈ W,
      n * x * n⁻¹ ∈ W := fun n hn x hx =>
    (Subgroup.mem_normalizer_iff.mp (normalizer_le_normalizer_omegaZ hn) x).mp hx
  have hs3' : s ^ 3 = 1 := by rw [← hs3, pow_orderOf_eq_one]
  have hsC : s ∉ Subgroup.centralizer (c.T₀ : Set G) := fun hC =>
    h.three_not_dvd_card_centralizer hp3 c.isKleinFour_T₀
      (hs3 ▸ Subgroup.orderOf_dvd_natCard _ hC)
  have hconj : ∀ x ∈ c.T₀, s * x * s⁻¹ ∈ c.T₀ := fun x hx =>
    (Subgroup.mem_normalizer_iff.mp hsT x).mp hx
  have hpC : p ∣ Nat.card c.C := by
    have := c.card_C
    have hq : (h.q - 1) / 2 = Nat.card c.C := by omega
    rwa [hq] at hpq
  have hCpp : IsPGroup p (c.Cp p) := c.isPGroup_Cp p
  obtain ⟨n, hn⟩ := hCpp.exists_card_eq
  have hn0 : n ≠ 0 := by
    rintro rfl
    rw [pow_zero] at hn
    exact c.Cp_ne_bot p hpC (Subgroup.card_eq_one.mp hn)
  obtain ⟨⟨w₁, hw₁Cp⟩, hw₁⟩ := exists_prime_orderOf_dvd_card' (G := c.Cp p) p
    (hn ▸ dvd_pow_self p hn0)
  have hw₁o : orderOf w₁ = p := by rw [← hw₁, Subgroup.orderOf_mk]
  have hw₁1 : w₁ ≠ 1 := by
    intro h0
    rw [h0, orderOf_one] at hw₁o
    exact hp.out.one_lt.ne hw₁o
  have hw₁P : w₁ ∈ (P₀ : Subgroup G) := hCpP₀ hw₁Cp
  have hw₁W : w₁ ∈ W := hΩ ▸ mem_omegaOne hw₁P (by rw [← hw₁o, pow_orderOf_eq_one])
  have hw₁t : w₁ * h.t = h.t * w₁ :=
    h.commute_of_mem_F (c.torus.le (c.Cp_le_C p hw₁Cp))
  obtain ⟨ht'ne, ht''ne⟩ := conj_ne_of_pow_three c.isKleinFour_T₀ hsT hs3' hsC c.t_mem_T₀
    h.t_ne_one
  have hne1 : ∀ u : G, u ≠ 1 → s * u * s⁻¹ ≠ 1 := fun u hu h0 => hu (by
    calc u = s⁻¹ * (s * u * s⁻¹) * s := by group
      _ = 1 := by rw [h0]; group)
  have htT : h.t ∈ Subgroup.normalizer ((P₀ : Subgroup G) : Set G) := hT₀P₀ c.t_mem_T₀
  have htt : h.t * h.t = 1 := h.t_mul_t
  have htinv : h.t⁻¹ = h.t := inv_eq_of_mul_eq_one_right htt
  have hinv : ∀ v ∈ c.T₀, v ≠ 1 → v ≠ h.t → ∀ z ∈ W, z * v = v * z →
      h.t * z * h.t⁻¹ = z⁻¹ := by
    intro v hvT hv1 hvt z hzW hzv
    have hvt' : v * h.t = h.t * v := by
      have hc := (c.isKleinFour_T₀.isMulCommutative).is_comm.comm ⟨v, hvT⟩ ⟨h.t, c.t_mem_T₀⟩
      exact congrArg Subtype.val hc
    have htzW := hNW _ htT z hzW
    set y := z * (h.t * z * h.t⁻¹) with hydef
    have hyP : y ∈ (P₀ : Subgroup G) := omegaZ_le (W.mul_mem hzW htzW)
    have hyt : y * h.t = h.t * y := by
      have h1 : h.t * y * h.t⁻¹ = y := by
        calc h.t * y * h.t⁻¹ = (h.t * z * h.t⁻¹) * ((h.t * h.t) * z * (h.t⁻¹ * h.t⁻¹)) := by
              rw [hydef]; group
          _ = (h.t * z * h.t⁻¹) * z := by rw [htt, htinv, htt]; group
          _ = y := by rw [hydef]; exact hWc _ htzW _ hzW
      calc y * h.t = h.t * y * h.t⁻¹ * h.t := by rw [h1]
        _ = h.t * y := by group
    have hyv : y * v = v * y := by
      have h1 : v * (h.t * z * h.t⁻¹) = (h.t * z * h.t⁻¹) * v := by
        calc v * (h.t * z * h.t⁻¹) = h.t * (v * z) * h.t⁻¹ := by
              rw [show v * (h.t * z * h.t⁻¹) = (v * h.t) * z * h.t⁻¹ by group, hvt']; group
          _ = h.t * (z * v) * h.t⁻¹ := by rw [hzv]
          _ = (h.t * z * h.t⁻¹) * v := by
              rw [show h.t * (z * v) * h.t⁻¹ = h.t * z * (v * h.t⁻¹) by group,
                show v * h.t⁻¹ = h.t⁻¹ * v by
                  rw [htinv]; exact hvt']
              group
      calc y * v = z * ((h.t * z * h.t⁻¹) * v) := by rw [hydef]; group
        _ = z * (v * (h.t * z * h.t⁻¹)) := by rw [h1]
        _ = (z * v) * (h.t * z * h.t⁻¹) := by group
        _ = (v * z) * (h.t * z * h.t⁻¹) := by rw [hzv]
        _ = v * y := by rw [hydef]; group
    have hyw : y * c.w = c.w * y := by
      rcases c.mem_T₀.mp hvT with hv | hv | hv | hv
      ·
        have hw : c.w = h.t⁻¹ * v := by rw [hv]; group
        rw [hw]
        calc y * (h.t⁻¹ * v) = (y * h.t⁻¹) * v := by group
          _ = (h.t⁻¹ * y) * v := by
              rw [show y * h.t⁻¹ = h.t⁻¹ * y by
                rw [htinv]; exact hyt]
          _ = h.t⁻¹ * (y * v) := by group
          _ = h.t⁻¹ * (v * y) := by rw [hyv]
          _ = h.t⁻¹ * v * y := by group
      · exact absurd hv hvt
      · rw [← hv]; exact hyv
      · exact absurd hv hv1
    have hy1 := h.eq_one_of_commute_t_w hp3 c hpq P₀.isPGroup hCpP₀ hyP hyt hyw
    rw [hydef] at hy1
    calc h.t * z * h.t⁻¹ = z⁻¹ * (z * (h.t * z * h.t⁻¹)) := by group
      _ = z⁻¹ := by rw [hy1, mul_one]
  set a := s * w₁ * s⁻¹ with hadef
  set b := s * a * s⁻¹ with hbdef
  have haW : a ∈ W := hNW s hsP w₁ hw₁W
  have hbW : b ∈ W := hNW s hsP a haW
  have hcomm_conj : ∀ x y : G, x * y = y * x →
      (s * x * s⁻¹) * (s * y * s⁻¹) = (s * y * s⁻¹) * (s * x * s⁻¹) := by
    intro x y hxy
    calc (s * x * s⁻¹) * (s * y * s⁻¹) = s * (x * y) * s⁻¹ := by group
      _ = s * (y * x) * s⁻¹ := by rw [hxy]
      _ = (s * y * s⁻¹) * (s * x * s⁻¹) := by group
  have hat : a * (s * h.t * s⁻¹) = (s * h.t * s⁻¹) * a := hcomm_conj _ _ hw₁t
  have hbt : b * (s * (s * h.t * s⁻¹) * s⁻¹) = (s * (s * h.t * s⁻¹) * s⁻¹) * b :=
    hcomm_conj _ _ hat
  have hta : h.t * a * h.t⁻¹ = a⁻¹ :=
    hinv _ (hconj _ c.t_mem_T₀) (hne1 _ h.t_ne_one) ht'ne _ haW hat
  have htb : h.t * b * h.t⁻¹ = b⁻¹ :=
    hinv _ (hconj _ (hconj _ c.t_mem_T₀)) (hne1 _ (hne1 _ h.t_ne_one)) ht''ne _ hbW hbt
  refine ⟨w₁ * a * b, W.mul_mem (W.mul_mem hw₁W haW) hbW, ?_, ?_⟩
  · intro h0
    have h1 : h.t * (w₁ * a * b) * h.t⁻¹ = w₁ * a⁻¹ * b⁻¹ := by
      calc h.t * (w₁ * a * b) * h.t⁻¹ =
          (h.t * w₁ * h.t⁻¹) * (h.t * a * h.t⁻¹) * (h.t * b * h.t⁻¹) := by group
        _ = w₁ * a⁻¹ * b⁻¹ := by
            rw [hta, htb, show h.t * w₁ * h.t⁻¹ = w₁ by rw [← hw₁t]; group]
    rw [h0, show h.t * 1 * h.t⁻¹ = (1 : G) by group] at h1
    have h2 : w₁ * w₁ = 1 := by
      have hab : (w₁ * a * b) * (w₁ * a⁻¹ * b⁻¹) = w₁ * w₁ := by
        have e1 : a * b = b * a := hWc _ haW _ hbW
        have e2 : b * w₁ = w₁ * b := hWc _ hbW _ hw₁W
        have e3 : a * w₁ = w₁ * a := hWc _ haW _ hw₁W
        have e4 : b * a⁻¹ = a⁻¹ * b := hWc _ hbW _ (W.inv_mem haW)
        calc (w₁ * a * b) * (w₁ * a⁻¹ * b⁻¹) = w₁ * a * (b * w₁) * a⁻¹ * b⁻¹ := by group
          _ = w₁ * a * (w₁ * b) * a⁻¹ * b⁻¹ := by rw [e2]
          _ = w₁ * (a * w₁) * (b * a⁻¹) * b⁻¹ := by group
          _ = w₁ * (w₁ * a) * (a⁻¹ * b) * b⁻¹ := by rw [e3, e4]
          _ = w₁ * w₁ := by group
      rw [← hab, h0, ← h1, one_mul]
    have h3 : orderOf w₁ ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact h2)
    rw [hw₁o] at h3
    have := Nat.le_of_dvd (by norm_num) h3
    omega
  ·
    have hsb : s * b * s⁻¹ = w₁ := by
      calc s * b * s⁻¹ = s ^ 3 * w₁ * (s ^ 3)⁻¹ := by rw [hbdef, hadef, pow_three]; group
        _ = w₁ := by rw [hs3']; group
    have h1 : s * (w₁ * a * b) * s⁻¹ = w₁ * a * b := by
      calc s * (w₁ * a * b) * s⁻¹ = (s * w₁ * s⁻¹) * (s * a * s⁻¹) * (s * b * s⁻¹) := by group
        _ = a * b * w₁ := by rw [hsb]
        _ = w₁ * a * b := by
            rw [hWc _ (W.mul_mem haW hbW) _ hw₁W, ← mul_assoc]
    calc w₁ * a * b * s = s * (w₁ * a * b) * s⁻¹ * s := by rw [h1]
      _ = s * (w₁ * a * b) := by group

theorem commute_of_mem_normalizer_zpowers
    (c : TorusConf h) {p : ℕ} [hp : Fact p.Prime]
    (hpq : p ∣ (h.q - 1) / 2) (P₀ : Sylow p G) {s : G}
    (hsP : s ∈ Subgroup.normalizer ((P₀ : Subgroup G) : Set G)) (hs3 : orderOf s = 3)
    {w₀ : G} (hw₀ : w₀ ∈ omegaZ (P₀ : Subgroup G) p) (hw₀s : w₀ * s = s * w₀) {y : G}
    (hy3 : IsPGroup 3 (Subgroup.zpowers y))
    (hyN : y ∈ Subgroup.normalizer (Subgroup.zpowers w₀ : Set G)) : y * w₀ = w₀ * y := by
  classical
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨-, -, h9, -, -⟩ := h.sylow_facts hp3 c hpq P₀
  set Cw := Subgroup.centralizer ({w₀} : Set G) with hCwdef
  set Nw := Subgroup.normalizer (Subgroup.zpowers w₀ : Set G) with hNwdef
  have hNC : ∀ m ∈ Nw, m ∈ Subgroup.normalizer (Cw : Set G) := by
    intro m hm
    refine mem_normalizer_of_conj_mem fun z hz => ?_
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hz ⊢
    have hm' : m⁻¹ * w₀ * m ∈ Subgroup.zpowers w₀ := by
      have := (Subgroup.mem_normalizer_iff.mp (Nw.inv_mem hm) w₀).mp (Subgroup.mem_zpowers w₀)
      simpa using this
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hm'
    have hzk : z * (m⁻¹ * w₀ * m) = (m⁻¹ * w₀ * m) * z := by
      rw [← hk]
      exact ((Commute.zpow_right (hz : Commute z w₀) k)).eq
    calc m * z * m⁻¹ * w₀ = m * (z * (m⁻¹ * w₀ * m)) * m⁻¹ := by group
      _ = m * ((m⁻¹ * w₀ * m) * z) * m⁻¹ := by rw [hzk]
      _ = w₀ * (m * z * m⁻¹) := by group
  have hCN : Cw ≤ Nw := fun z hz =>
    mem_normalizer_zpowers_of_commute (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hz)
  have hP₀C : (P₀ : Subgroup G) ≤ Cw := fun z hz =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (hw₀.2.1 z hz).symm
  obtain ⟨c₀, hc₀C, hc₀y⟩ := exists_mul_mem_normalizer_of_sylow (P₀.subtype hP₀C) (hNC y hyN)
  rw [Sylow.coe_subtype, Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr hP₀C] at hc₀y
  set n := c₀ * y with hndef
  have hact : ∀ x ∈ Subgroup.zpowers w₀, n * x * n⁻¹ = y * x * y⁻¹ := by
    intro x hx
    have hyx : y * x * y⁻¹ ∈ Subgroup.zpowers w₀ := (Subgroup.mem_normalizer_iff.mp hyN x).mp hx
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hyx
    have hc₀k : c₀ * (y * x * y⁻¹) = (y * x * y⁻¹) * c₀ := by
      rw [← hk]
      exact ((Commute.zpow_right
        (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc₀C : Commute c₀ w₀) k)).eq
    calc n * x * n⁻¹ = c₀ * (y * x * y⁻¹) * c₀⁻¹ := by rw [hndef]; group
      _ = y * x * y⁻¹ := by rw [hc₀k, mul_inv_cancel_right]
  have hnN : n ∈ Nw := Nw.mul_mem (hCN hc₀C) hyN
  have hpow : ∀ i : ℕ, n ^ i * w₀ * (n ^ i)⁻¹ = y ^ i * w₀ * (y ^ i)⁻¹ := by
    intro i
    induction i with
    | zero => simp
    | succ i ih =>
      have hmem : y ^ i * w₀ * (y ^ i)⁻¹ ∈ Subgroup.zpowers w₀ :=
        (Subgroup.mem_normalizer_iff.mp (Nw.pow_mem hyN i) w₀).mp (Subgroup.mem_zpowers w₀)
      calc n ^ (i + 1) * w₀ * (n ^ (i + 1))⁻¹ = n * (n ^ i * w₀ * (n ^ i)⁻¹) * n⁻¹ := by
            rw [pow_succ']; group
        _ = n * (y ^ i * w₀ * (y ^ i)⁻¹) * n⁻¹ := by rw [ih]
        _ = y * (y ^ i * w₀ * (y ^ i)⁻¹) * y⁻¹ := hact _ hmem
        _ = y ^ (i + 1) * w₀ * (y ^ (i + 1))⁻¹ := by rw [pow_succ']; group
  obtain ⟨j, hj⟩ := hy3 ⟨y, Subgroup.mem_zpowers y⟩
  have hyj : y ^ 3 ^ j = 1 := by simpa using congrArg Subtype.val hj
  have hn3 : n ^ 3 ^ j ∈ Cw := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have := hpow (3 ^ j)
    rw [hyj, one_mul, inv_one, mul_one] at this
    calc n ^ 3 ^ j * w₀ = n ^ 3 ^ j * w₀ * (n ^ 3 ^ j)⁻¹ * n ^ 3 ^ j := by group
      _ = w₀ * n ^ 3 ^ j := by rw [this]
  set N₁ := Subgroup.normalizer ((P₀ : Subgroup G) : Set G) ⊓ Nw with hN₁def
  set C₁ := Cw ⊓ N₁ with hC₁def
  have hC₁N₁ : C₁ ≤ N₁ := inf_le_right
  have hC₁n : (C₁.subgroupOf N₁).Normal := by
    refine ⟨fun x hx g => ?_⟩
    rw [Subgroup.mem_subgroupOf] at hx ⊢
    refine ⟨?_, N₁.mul_mem (N₁.mul_mem g.2 x.2) (N₁.inv_mem g.2)⟩
    have := (Subgroup.mem_normalizer_iff.mp (hNC _ g.2.2) x).mp hx.1
    simpa using this
  have hsC₁ : s ∈ C₁ := ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hw₀s.symm, hsP,
    mem_normalizer_zpowers_of_commute hw₀s.symm⟩
  have hnN₁ : n ∈ N₁ := ⟨hc₀y, hnN⟩
  set m := (C₁.subgroupOf N₁).index with hmdef
  have hm3 : ¬ 3 ∣ m := by
    intro h3
    have h1 := (C₁.subgroupOf N₁).card_mul_index
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hC₁N₁).toEquiv] at h1
    have h2 : 3 ∣ Nat.card C₁ := hs3 ▸ Subgroup.orderOf_dvd_natCard C₁ hsC₁
    have h3' : 9 ∣ Nat.card N₁ := by
      rw [← h1, show (9 : ℕ) = 3 * 3 by norm_num]
      exact Nat.mul_dvd_mul h2 h3
    exact h9 (h3'.trans (Subgroup.card_dvd_of_le inf_le_left))
  have hnm : n ^ m ∈ Cw := by
    have := Subgroup.pow_index_mem (C₁.subgroupOf N₁) (⟨n, hnN₁⟩ : N₁)
    rw [Subgroup.mem_subgroupOf] at this
    exact (by simpa using this : n ^ m ∈ C₁).1
  have hnC : n ∈ Cw := mem_of_pow_mem_of_coprime hn3 hnm
    (Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hm3))
  have h1 := hact w₀ (Subgroup.mem_zpowers w₀)
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hnC, mul_inv_cancel_right] at h1
  calc y * w₀ = y * w₀ * y⁻¹ * y := by group
    _ = w₀ * y := by rw [← h1]

end JTHyp

end CFSG.Walter.JT
