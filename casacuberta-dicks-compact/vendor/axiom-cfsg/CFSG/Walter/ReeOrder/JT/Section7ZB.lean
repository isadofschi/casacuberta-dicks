/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section7ZB.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.Dihedral.BlueprintDefs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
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
public import CFSG.Walter.Cited.Suzuki
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4G
public import CFSG.Walter.ReeOrder.JT.Section4H
public import CFSG.Walter.ReeOrder.JT.Section7B
public import CFSG.Walter.ReeOrder.JT.Section7C
public import CFSG.Walter.ReeOrder.JT.Section7E
public import CFSG.Walter.ReeOrder.JT.Section7G
public import CFSG.Walter.ReeOrder.JT.Section7H
public import CFSG.Walter.ReeOrder.JT.Section7I
public import CFSG.Walter.ReeOrder.JT.Section7J
public import CFSG.Walter.ReeOrder.JT.Section7N
public import CFSG.Walter.ReeOrder.JT.Section7Q
public import CFSG.Walter.ReeOrder.JT.Section7R
public import CFSG.Walter.ReeOrder.JT.Section7U
public import CFSG.Walter.ReeOrder.JT.Section7W
public import CFSG.Walter.ReeOrder.JT.Section7X
public import CFSG.Walter.ReeOrder.JT.Section7Y
public import CFSG.Walter.ReeOrder.JT.Section7Z
public import CFSG.Walter.ReeOrder.JT.Section7ZA
public import CFSG.Walter.ReeOrder.JT.Ward
public import CFSG.Walter.ReeOrder.Ward.Defs
import CFSG.Walter.Transitivity.OddCore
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

variable {X : Type*} [Group X] [Finite X]

theorem exists_card_eq_pow_mul_pow {r p : ℕ} (hr : r.Prime) {H : Subgroup X}
    (hH : ∀ d : ℕ, d.Prime → d ∣ Nat.card H → d = r ∨ d = p) :
    ∃ a b : ℕ, Nat.card H = r ^ a * p ^ b := by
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
  exact ⟨a, _, by rw [hcard, ← hmp]⟩

end General

namespace JTHyp

variable (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem false_of_not_isCyclic_sylow
    (c : TorusConf h) {p : ℕ} [hp : Fact p.Prime]
    (hpq : p ∣ (h.q - 1) / 2) (P₀ : Sylow p G) (hCpP₀ : c.Cp p ≤ P₀)
    (hT₀P₀ : c.T₀ ≤ Subgroup.normalizer ((P₀ : Subgroup G) : Set G))
    (hnc₀ : ¬ IsCyclic (P₀ : Subgroup G)) : False := by
  classical
  have hS := CFSG.Walter.suzukiFourGroupTheorem
  have hp7 := h.seven_le_of_pi hp3 hpq
  have hp2 : p ≠ 2 := by omega
  have hp3' : p ≠ 3 := by omega
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hcop3p : Nat.Coprime 3 p := (Nat.coprime_primes Nat.prime_three hp.out).mpr (Ne.symm hp3')
  obtain ⟨s, hsP, hsT, hs3, w₀, hw₀W, hw₀1, hw₀s⟩ :=
    h.exists_fixed_omegaZ hp3 c hpq P₀ hCpP₀ hT₀P₀ hnc₀
  have hw₀o : orderOf w₀ = p := orderOf_eq_prime (pow_eq_one_of_mem_omegaZ hw₀W) hw₀1
  set W₀ := Subgroup.zpowers w₀ with hW₀def
  have hW₀card : Nat.card W₀ = p := by rw [Nat.card_zpowers, hw₀o]
  have hW₀p : IsPGroup p W₀ := IsPGroup.of_card (by rw [hW₀card, pow_one] : Nat.card W₀ = p ^ 1)
  have hnotC : ∀ g : G, g * w₀ * g⁻¹ ∉ c.C := by
    intro g hg
    have hx1 : g * w₀ * g⁻¹ ≠ 1 := fun h0 => hw₀1 (by
      calc w₀ = g⁻¹ * (g * w₀ * g⁻¹) * g := by group
        _ = 1 := by rw [h0]; group)
    apply h.lemma_7_4 hp3 c.torus.le c.torus.cyclic c.card_C hg hx1
    have hmem : g * s * g⁻¹ ∈ Subgroup.centralizer ({g * w₀ * g⁻¹} : Set G) := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      calc g * s * g⁻¹ * (g * w₀ * g⁻¹) = g * (s * w₀) * g⁻¹ := by group
        _ = g * (w₀ * s) * g⁻¹ := by rw [hw₀s]
        _ = g * w₀ * g⁻¹ * (g * s * g⁻¹) := by group
    have ho : orderOf (g * s * g⁻¹) = 3 := by
      rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hs3]
    exact ho ▸ Subgroup.orderOf_dvd_natCard _ hmem
  obtain ⟨u, hu2, hsu⟩ := h.exists_commute_of_mem_normalizer_kleinFour hp3 c.isKleinFour_T₀ hsT hs3
  have h9s := h.nine_dvd_card_centralizer_of_commute hp3 hs3 hu2 hsu
  set X := Subgroup.centralizer ({s} : Set G) with hXdef
  have hs2 : s ^ 2 ≠ 1 := by
    intro h2
    have := orderOf_dvd_of_pow_eq_one h2
    rw [hs3] at this
    norm_num at this
  have hXs : Group.IsSolvable X := h.lemma_7_7_a hp3 hS hs2
  set π : Set Nat.Primes := {⟨3, Nat.prime_three⟩, ⟨p, hp.out⟩} with hπdef
  have hπ3 : (⟨3, Nat.prime_three⟩ : Nat.Primes) ∈ π := Or.inl rfl
  have hπp : (⟨p, hp.out⟩ : Nat.Primes) ∈ π := Or.inr rfl
  have hπprimes : ∀ {Z : Subgroup G}, IsPiSubgroup π Z →
      ∀ r : ℕ, r.Prime → r ∣ Nat.card Z → r = 3 ∨ r = p := by
    intro Z hZ r hr hrd
    rcases hZ ⟨r, hr⟩ hrd with h1 | h1
    · left; exact congrArg Subtype.val h1
    · right; exact congrArg Subtype.val h1
  set SW := Subgroup.zpowers s ⊔ W₀ with hSWdef
  have hsX : s ∈ X := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
  have hw₀X : w₀ ∈ X := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hw₀s
  have hSWX : SW ≤ X := sup_le ((Subgroup.zpowers_le).mpr hsX) ((Subgroup.zpowers_le).mpr hw₀X)
  have hSWcard : Nat.card SW = 3 * p := by
    have hN : Subgroup.zpowers s ≤ Subgroup.normalizer (W₀ : Set G) :=
      (Subgroup.zpowers_le).mpr (mem_normalizer_zpowers_of_commute hw₀s.symm)
    have hdisj : Disjoint (Subgroup.zpowers s) W₀ := by
      apply Subgroup.disjoint_of_coprime_natCard
      rw [Nat.card_zpowers, hs3, hW₀card]
      exact hcop3p
    rw [hSWdef, card_sup_eq_mul_of_disjoint hN hdisj, Nat.card_zpowers, hs3, hW₀card]
  have hSWπ : IsPiSubgroup π (SW.subgroupOf X) := by
    intro r hr
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hSWX).toEquiv, hSWcard] at hr
    rcases (Nat.Prime.dvd_mul r.2).mp hr with h1 | h1
    · left
      exact Subtype.ext ((Nat.prime_dvd_prime_iff_eq r.2 Nat.prime_three).mp h1)
    · right
      exact Subtype.ext ((Nat.prime_dvd_prime_iff_eq r.2 hp.out).mp h1)
  obtain ⟨Y', hY', hSWY'⟩ := SolvableHall.solvable_hall_containment hXs π _ hSWπ
  set Y := Y'.map X.subtype with hYdef
  have hYcard : Nat.card Y = Nat.card Y' := Subgroup.card_map_of_injective X.subtype_injective
  have hYπ : IsPiSubgroup π Y := fun q hq => hY'.p_in_pi_of_p_dvd_card q (hYcard ▸ hq)
  have hSWY : SW ≤ Y := fun y hy =>
    ⟨⟨y, hSWX hy⟩, hSWY' (by rw [Subgroup.mem_subgroupOf]; exact hy), rfl⟩
  have hY9 : 9 ∣ Nat.card Y := by
    have hidx : ¬ 3 ∣ Y'.index := fun hd => hY'.p_in_pi_of_p_dvd_index _ hd hπ3
    have h1 := Y'.card_mul_index
    have hcop : Nat.Coprime 9 Y'.index := by
      rw [show (9 : ℕ) = 3 ^ 2 by norm_num]
      exact Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hidx)
    rw [hYcard]
    exact hcop.dvd_of_dvd_mul_right (h1 ▸ h9s)
  have hW₀Y : W₀ ≤ Y := le_sup_right.trans hSWY
  set Fam : Set (Subgroup G) := {Z | IsPiSubgroup π Z ∧ Y ≤ Z} with hFamdef
  obtain ⟨Ys, ⟨hYsπ, hYYs⟩, hYsmax⟩ := (Set.toFinite Fam).exists_maximal ⟨Y, hYπ, le_rfl⟩
  have hmax : ∀ Z' : Subgroup G, IsPiSubgroup π Z' → Ys ≤ Z' → Z' ≤ Ys :=
    fun Z' hZ' hle => hYsmax ⟨hZ', hYYs.trans hle⟩ hle
  have hYs9 : 9 ∣ Nat.card Ys := hY9.trans (Subgroup.card_dvd_of_le hYYs)
  have hYsprimes := hπprimes hYsπ
  have hYss : Group.IsSolvable Ys :=
    isSolvable_of_prime_dvd Nat.prime_three hp.out (Ne.symm hp3') hYsprimes
  have hW₀Ys : W₀ ≤ Ys := hW₀Y.trans hYYs
  obtain ⟨a3, ap, hYscard⟩ := exists_card_eq_pow_mul_pow Nat.prime_three hYsprimes
  obtain ⟨Sg, hW₀Sg⟩ := (hW₀p.comap_subtype (K := Ys)).exists_le_sylow
  set SgG := (Sg : Subgroup Ys).map Ys.subtype with hSgGdef
  have hSgGcard : Nat.card SgG = p ^ (Nat.card Ys).factorization p := by
    rw [Subgroup.card_map_of_injective Ys.subtype_injective, Sg.card_eq_multiplicity]
  have hSgGp : IsPGroup p SgG := Sg.isPGroup.map _
  have hSgGYs : SgG ≤ Ys := Subgroup.map_subtype_le _
  have hw₀Sg : w₀ ∈ SgG :=
    ⟨⟨w₀, hW₀Ys (Subgroup.mem_zpowers w₀)⟩, hW₀Sg (by
      rw [Subgroup.mem_comap]; exact Subgroup.mem_zpowers w₀), rfl⟩
  have hSgG1 : SgG ≠ ⊥ := fun h0 => hw₀1 (by rw [h0] at hw₀Sg; exact Subgroup.mem_bot.mp hw₀Sg)
  by_cases hSgc : IsCyclic SgG
  swap
  ·
    have hcore : pPrimeCore p Ys = ⊥ := by
      set K₀ := (pPrimeCore p Ys).map Ys.subtype with hK₀def
      have hK₀3 : IsPGroup 3 K₀ := by
        refine IsPGroup.of_card (n := (Nat.card K₀).primeFactorsList.length)
          (Nat.eq_prime_pow_of_unique_prime_dvd Nat.card_pos.ne' fun {d} hd hdK => ?_)
        have hdYs : d ∣ Nat.card Ys :=
          hdK.trans (Subgroup.card_dvd_of_le (Subgroup.map_subtype_le _))
        rcases hYsprimes d hd hdYs with h1 | h1
        · exact h1
        · exfalso
          have := coprime_card_map_pPrimeCore (p := p) Ys
          rw [h1] at hdK
          exact (Nat.Prime.coprime_iff_not_dvd hp.out).mp this hdK
      have hSgK₀ : SgG ≤ Subgroup.normalizer (K₀ : Set G) :=
        hSgGYs.trans (le_normalizer_map_pPrimeCore Ys)
      have := h.eq_bot_of_le_normalizer_of_not_isCyclic hp3 c hpq hSgGp hSgc hK₀3 hSgK₀
      exact (Subgroup.map_eq_bot_iff_of_injective _ Ys.subtype_injective).mp this
    obtain ⟨P', hSgP'⟩ := hSgGp.exists_le_sylow
    have hP'nc : ¬ IsCyclic (P' : Subgroup G) := fun hc => hSgc (Subgroup.isCyclic_of_le hSgP')
    obtain ⟨-, -, hΩP'⟩ := h.lemma_7_8 hp3 c hpq P' hP'nc
    have hSgn := normal_sylow_of_pPrimeCore_eq_bot hp2 hYss hcore Sg (fun x hx hxp y hy => by
      have hx' : (x : G) ∈ omegaZ (P' : Subgroup G) p := hΩP' ▸ mem_omegaOne
        (hSgP' ⟨x, hx, rfl⟩) (by simpa using congrArg Subtype.val hxp)
      exact Subtype.ext (hx'.2.1 _ (hSgP' ⟨y, hy, rfl⟩)))
    have hYsN : Ys ≤ Subgroup.normalizer (SgG : Set G) := by
      intro g hg
      have hmem : (⟨g, hg⟩ : Ys) ∈ Subgroup.normalizer ((Sg : Subgroup Ys) : Set Ys) := by
        have := hSgn
        rw [Subgroup.normalizer_eq_top]
        exact Subgroup.mem_top _
      exact Subgroup.le_normalizer_map Ys.subtype ⟨⟨g, hg⟩, hmem, rfl⟩
    have hSgsyl : Nat.card SgG = p ^ (Nat.card G).factorization p :=
      card_eq_of_isPiSubgroup_maximal hmax hYsπ hπp hYsN hSgGcard
        (h.isSolvable_normalizer_of_isPGroup_pi hp3 hpq hSgGp hSgG1)
    let SgS : Sylow p G := Sylow.ofCard SgG hSgsyl
    have hSgS : (SgS : Subgroup G) = SgG := Sylow.coe_ofCard _ _
    obtain ⟨-, -, h9N, -, -⟩ := h.sylow_facts hp3 c hpq SgS
    rw [hSgS] at h9N
    exact h9N (hYs9.trans (Subgroup.card_dvd_of_le hYsN))
  have hSgcomm : ∀ x ∈ SgG, ∀ y ∈ SgG, x * y = y * x := by
    intro x hx y hy
    have := hSgc
    exact congrArg Subtype.val ((IsCyclic.commGroup (α := SgG)).mul_comm ⟨x, hx⟩ ⟨y, hy⟩)
  have hSgW₀ : ∀ x ∈ SgG, x ^ p = 1 → x ∈ W₀ := by
    intro x hx hxp
    by_cases hx1 : x = 1
    · rw [hx1]; exact W₀.one_mem
    have hxo : orderOf x = p := orderOf_eq_prime hxp hx1
    have heq := eq_of_le_of_isCyclic hSgc ((Subgroup.zpowers_le).mpr hx)
      ((Subgroup.zpowers_le).mpr hw₀Sg) (by rw [Nat.card_zpowers, Nat.card_zpowers, hxo, hw₀o])
    rw [hW₀def, ← heq]
    exact Subgroup.mem_zpowers x
  have hp'SgG : ∀ {Z : Subgroup G}, IsPGroup p Z → Z ≤ Ys → Nat.card Z ≤ Nat.card SgG := by
    intro Z hZ hZYs
    obtain ⟨m, hm⟩ := hZ.exists_card_eq
    rw [hm, hSgGcard]
    have h1 : p ^ m ∣ Nat.card Ys := hm ▸ Subgroup.card_dvd_of_le hZYs
    exact Nat.pow_le_pow_right hp.out.pos
      ((Nat.Prime.pow_dvd_iff_le_factorization hp.out Nat.card_pos.ne').mp h1)
  have hcen : ∀ n ∈ Ys, n ∈ Subgroup.normalizer (SgG : Set G) →
      n ∈ Subgroup.centralizer (SgG : Set G) := by
    intro n hnY hnN
    have hnord : n ^ (3 ^ a3 * p ^ ap) = 1 := by
      have := pow_card_eq_one' (G := Ys) (x := ⟨n, hnY⟩)
      rw [hYscard] at this
      simpa using congrArg Subtype.val this
    have hnp : n ^ 3 ^ a3 ∈ Subgroup.centralizer (SgG : Set G) := by
      set np := n ^ 3 ^ a3 with hnpdef
      have hnpp : IsPGroup p (Subgroup.zpowers np) := by
        refine IsPGroup.of_card (n := (orderOf np).primeFactorsList.length) ?_
        rw [Nat.card_zpowers]
        refine Nat.eq_prime_pow_of_unique_prime_dvd (orderOf_pos np).ne' fun {d} hd hdo => ?_
        have h1 : orderOf np ∣ p ^ ap := orderOf_dvd_of_pow_eq_one (by
          rw [hnpdef, ← pow_mul, hnord])
        exact (Nat.prime_dvd_prime_iff_eq hd hp.out).mp (hd.dvd_of_dvd_pow (hdo.trans h1))
      have hnpN : Subgroup.zpowers np ≤ Subgroup.normalizer (SgG : Set G) :=
        (Subgroup.zpowers_le).mpr (Subgroup.pow_mem _ hnN _)
      have hsup := hnpp.to_sup_of_normal_right' hSgGp hnpN
      have hsupYs : Subgroup.zpowers np ⊔ SgG ≤ Ys :=
        sup_le ((Subgroup.zpowers_le).mpr (Ys.pow_mem hnY _)) hSgGYs
      have heq : Subgroup.zpowers np ⊔ SgG = SgG :=
        (Subgroup.eq_of_le_of_card_ge le_sup_right (hp'SgG hsup hsupYs)).symm
      have hnpS : np ∈ SgG := heq ▸ Subgroup.mem_sup_left (Subgroup.mem_zpowers np)
      rw [Subgroup.mem_centralizer_iff]
      intro x hx
      exact hSgcomm x hx np hnpS
    have hn3 : n ^ p ^ ap ∈ Subgroup.centralizer (SgG : Set G) := by
      set n3 := n ^ p ^ ap with hn3def
      have hn33 : IsPGroup 3 (Subgroup.zpowers n3) := by
        refine IsPGroup.of_card (n := (orderOf n3).primeFactorsList.length) ?_
        rw [Nat.card_zpowers]
        refine Nat.eq_prime_pow_of_unique_prime_dvd (orderOf_pos n3).ne' fun {d} hd hdo => ?_
        have h1 : orderOf n3 ∣ 3 ^ a3 := orderOf_dvd_of_pow_eq_one (by
          rw [hn3def, ← pow_mul, mul_comm, hnord])
        exact (Nat.prime_dvd_prime_iff_eq hd Nat.prime_three).mp (hd.dvd_of_dvd_pow (hdo.trans h1))
      have hn3N : n3 ∈ Subgroup.normalizer (SgG : Set G) := Subgroup.pow_mem _ hnN _
      have hn3W₀ : n3 ∈ Subgroup.normalizer (W₀ : Set G) := by
        have hconj : n3 * w₀ * n3⁻¹ ∈ SgG := (Subgroup.mem_normalizer_iff.mp hn3N w₀).mp hw₀Sg
        have hconjo : orderOf (n3 * w₀ * n3⁻¹) = p := by
          rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hw₀o]
        have heq := eq_of_le_of_isCyclic hSgc ((Subgroup.zpowers_le).mpr hconj)
          ((Subgroup.zpowers_le).mpr hw₀Sg)
          (by rw [Nat.card_zpowers, Nat.card_zpowers, hconjo, hw₀o])
        refine mem_normalizer_of_conj_mem fun x hx => ?_
        obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
        rw [← conj_zpow, hW₀def, ← heq]
        exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) j
      have hcomm := h.commute_of_mem_normalizer_zpowers hp3 c hpq P₀ hsP hs3 hw₀W hw₀s hn33 hn3W₀
      have hcopn : Nat.Coprime (Nat.card (Subgroup.zpowers n3)) (Nat.card SgG) := by
        obtain ⟨a, ha⟩ := hn33.exists_card_eq
        obtain ⟨b, hb⟩ := hSgGp.exists_card_eq
        rw [ha, hb]
        exact Nat.Coprime.pow _ _ hcop3p
      have hfix : ∀ y ∈ Subgroup.zpowers n3, ∀ x ∈ SgG, x ^ p = 1 → y * x = x * y := by
        intro y hy x hx hxp
        obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
        obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hSgW₀ x hx hxp)
        exact ((Commute.zpow_zpow (hcomm : Commute n3 w₀) k j)).eq
      exact le_centralizer_of_forall_pow_eq_one hp2 hSgGp hcopn
        ((Subgroup.zpowers_le).mpr hn3N) hfix (Subgroup.mem_zpowers n3)
    exact mem_of_pow_mem_of_coprime hnp hn3 (Nat.Coprime.pow _ _ hcop3p)
  have hSgc' : Subgroup.normalizer ((Sg : Subgroup Ys) : Set Ys) ≤
      Subgroup.centralizer ((Sg : Subgroup Ys) : Set Ys) := by
    intro m hm
    have hmG : (m : G) ∈ Subgroup.normalizer (SgG : Set G) :=
      Subgroup.le_normalizer_map Ys.subtype ⟨m, hm, rfl⟩
    have hmC := hcen m m.2 hmG
    rw [Subgroup.mem_centralizer_iff] at hmC ⊢
    intro x hx
    exact Subtype.ext (hmC x ⟨x, hx, rfl⟩)
  obtain ⟨K, hKn, hKp, -, hKcard⟩ := exists_normal_complement_of_le_centralizer Sg hSgc'
  set KG := K.map Ys.subtype with hKGdef
  have hKGcard' : Nat.card KG = Nat.card K := Subgroup.card_map_of_injective Ys.subtype_injective
  have hK3 : ∃ c3 : ℕ, Nat.card K = 3 ^ c3 := by
    refine ⟨(Nat.card K).primeFactorsList.length,
      Nat.eq_prime_pow_of_unique_prime_dvd Nat.card_pos.ne' fun {d} hd hdK => ?_⟩
    have hdYs : d ∣ Nat.card Ys := hdK.trans (Dvd.intro _ hKcard)
    rcases hYsprimes d hd hdYs with h1 | h1
    · exact h1
    · exact absurd (h1 ▸ hdK) hKp
  obtain ⟨c3, hc3⟩ := hK3
  have hKG3 : IsPGroup 3 KG := IsPGroup.of_card (by rw [hKGcard', hc3])
  have hKGcard : Nat.card KG = 3 ^ (Nat.card Ys).factorization 3 := by
    rw [hKGcard', hc3]
    congr 1
    rw [← hKcard, Sg.card_eq_multiplicity, hc3, Nat.factorization_mul (by positivity)
      (by positivity), Finsupp.add_apply, Nat.Prime.factorization_pow Nat.prime_three,
      Nat.Prime.factorization_pow hp.out, Finsupp.single_eq_same,
      Finsupp.single_eq_of_ne (Ne.symm hp3'), add_zero]
  have hYsKG : Ys ≤ Subgroup.normalizer (KG : Set G) := by
    intro g hg
    have hmem : (⟨g, hg⟩ : Ys) ∈ Subgroup.normalizer (K : Set Ys) := by
      have := hKn
      rw [Subgroup.normalizer_eq_top]
      exact Subgroup.mem_top _
    exact Subgroup.le_normalizer_map Ys.subtype ⟨⟨g, hg⟩, hmem, rfl⟩
  have hKG1 : KG ≠ ⊥ := by
    intro h0
    have h1 : Nat.card KG = 1 := by rw [h0, Subgroup.card_bot]
    rw [hKGcard] at h1
    have h2 : 2 ≤ (Nat.card Ys).factorization 3 :=
      (Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_three Nat.card_pos.ne').mp
        (by simpa using hYs9)
    have : 3 ^ 2 ≤ 3 ^ (Nat.card Ys).factorization 3 := Nat.pow_le_pow_right (by norm_num) h2
    omega
  have hKGsyl : Nat.card KG = 3 ^ (Nat.card G).factorization 3 :=
    card_eq_of_isPiSubgroup_maximal hmax hYsπ hπ3 hYsKG hKGcard
      (h.isSolvable_normalizer_of_isPGroup_three hp3 hKG3 hKG1)
  let Ps : Sylow 3 G := Sylow.ofCard KG hKGsyl
  have hPs : (Ps : Subgroup G) = KG := Sylow.coe_ofCard _ _
  have hW₀N : W₀ ≤ Subgroup.normalizer ((Ps : Subgroup G) : Set G) := by
    rw [hPs]
    exact hW₀Ys.trans hYsKG
  obtain ⟨P₃, hCP₃, -, -⟩ := h.lemma_7_11_a hp3 c
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G P₃ Ps
  have hPsmap : (Ps : Subgroup G) = (P₃ : Subgroup G).map (MulAut.conj g).toMonoidHom := by
    rw [← hg, Sylow.coe_subgroup_smul, Subgroup.pointwise_smul_def]
    rfl
  have hpC : p ∣ Nat.card c.C := by
    have := c.card_C
    have hq : (h.q - 1) / 2 = Nat.card c.C := by omega
    rwa [hq] at hpq
  obtain ⟨n₀, hn₀⟩ := (c.isPGroup_Cp p).exists_card_eq
  have hn₀0 : n₀ ≠ 0 := by
    rintro rfl
    rw [pow_zero] at hn₀
    exact c.Cp_ne_bot p hpC (Subgroup.card_eq_one.mp hn₀)
  obtain ⟨⟨c₁, hc₁Cp⟩, hc₁⟩ := exists_prime_orderOf_dvd_card' (G := c.Cp p) p
    (hn₀ ▸ dvd_pow_self p hn₀0)
  have hc₁o : orderOf c₁ = p := by rw [← hc₁, Subgroup.orderOf_mk]
  have hc₁C : c₁ ∈ c.C := c.Cp_le_C p hc₁Cp
  have hgc₁N : g * c₁ * g⁻¹ ∈ Subgroup.normalizer ((Ps : Subgroup G) : Set G) := by
    rw [hPsmap]
    exact conj_mem_normalizer_map (hCP₃ hc₁C) g
  set NPs := Subgroup.normalizer ((Ps : Subgroup G) : Set G) with hNPsdef
  have hgc₁p : IsPGroup p (Subgroup.zpowers (⟨g * c₁ * g⁻¹, hgc₁N⟩ : NPs)) := by
    refine IsPGroup.of_card (n := 1) ?_
    rw [Nat.card_zpowers, Subgroup.orderOf_mk, ← MulAut.conj_apply, MulEquiv.orderOf_eq, hc₁o,
      pow_one]
  obtain ⟨Sg1, hSg1⟩ := hgc₁p.exists_le_sylow
  obtain ⟨Sg2, hSg2⟩ := (hW₀p.comap_subtype (K := NPs)).exists_le_sylow
  obtain ⟨k, hk⟩ := MulAction.exists_smul_eq NPs Sg1 Sg2
  set Sg2G := (Sg2 : Subgroup NPs).map NPs.subtype with hSg2Gdef
  have hSg2Gp : IsPGroup p Sg2G := Sg2.isPGroup.map _
  have hSg2N : Sg2G ≤ NPs := Subgroup.map_subtype_le _
  by_cases hSg2c : IsCyclic Sg2G
  swap
  · have := h.eq_bot_of_le_normalizer_of_not_isCyclic hp3 c hpq hSg2Gp hSg2c Ps.isPGroup hSg2N
    exact hKG1 (hPs ▸ this)
  have hw₀Sg2 : w₀ ∈ Sg2G :=
    ⟨⟨w₀, hW₀N (Subgroup.mem_zpowers w₀)⟩, hSg2 (by
      rw [Subgroup.mem_comap]; exact Subgroup.mem_zpowers w₀), rfl⟩
  have hc₁Sg2 : (k : G) * (g * c₁ * g⁻¹) * (k : G)⁻¹ ∈ Sg2G := by
    have hx : (⟨g * c₁ * g⁻¹, hgc₁N⟩ : NPs) ∈ (Sg1 : Subgroup NPs) :=
      hSg1 (Subgroup.mem_zpowers _)
    have hmem : k * ⟨g * c₁ * g⁻¹, hgc₁N⟩ * k⁻¹ ∈ (Sg2 : Subgroup NPs) := by
      rw [← hk, Sylow.coe_subgroup_smul, Subgroup.pointwise_smul_def]
      exact ⟨_, hx, rfl⟩
    exact ⟨_, hmem, rfl⟩
  have hko : orderOf ((k : G) * (g * c₁ * g⁻¹) * (k : G)⁻¹) = p := by
    rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, ← MulAut.conj_apply, MulEquiv.orderOf_eq,
      hc₁o]
  have heq := eq_of_le_of_isCyclic hSg2c ((Subgroup.zpowers_le).mpr hw₀Sg2)
    ((Subgroup.zpowers_le).mpr hc₁Sg2) (by rw [Nat.card_zpowers, Nat.card_zpowers, hw₀o, hko])
  have hw₀mem : w₀ ∈ Subgroup.zpowers ((k : G) * (g * c₁ * g⁻¹) * (k : G)⁻¹) :=
    heq ▸ Subgroup.mem_zpowers w₀
  obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp hw₀mem
  apply hnotC ((k : G) * g)⁻¹
  rw [inv_inv, ← hj, show (k : G) * (g * c₁ * g⁻¹) * (k : G)⁻¹ =
    ((k : G) * g) * c₁ * ((k : G) * g)⁻¹ by group, conj_zpow]
  have : ((k : G) * g)⁻¹ * (((k : G) * g) * c₁ ^ j * ((k : G) * g)⁻¹) * ((k : G) * g) =
      c₁ ^ j := by group
  rw [this]
  exact c.C.zpow_mem hc₁C j

theorem lemma_7_15 :
    PiCyclic h := by
  classical
  intro p hp hpq P hP
  have : Fact p.Prime := ⟨hp⟩
  by_contra hPnc
  obtain ⟨c⟩ := h.nonempty_torusConf hp3
  obtain ⟨P₀, hCpP₀, hT₀P₀⟩ := h.exists_sylow_invariant hp3 c hpq
  have hnc₀ : ¬ IsCyclic (P₀ : Subgroup G) := by
    intro hc
    obtain ⟨P', hPP'⟩ := hP.exists_le_sylow
    obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G P₀ P'
    have hP'map : (P' : Subgroup G) = (P₀ : Subgroup G).map (MulAut.conj g).toMonoidHom := by
      rw [← hg, Sylow.coe_subgroup_smul, Subgroup.pointwise_smul_def]
      rfl
    have hc' : IsCyclic (P' : Subgroup G) := by
      rw [hP'map]
      exact isCyclic_of_surjective ((P₀ : Subgroup G).equivMapOfInjective _
        (MulAut.conj g).injective).toMonoidHom (MulEquiv.surjective _)
    exact hPnc (Subgroup.isCyclic_of_le hPP')
  exact h.false_of_not_isCyclic_sylow hp3 c hpq P₀ hCpP₀ hT₀P₀ hnc₀

theorem lemma_7_16 :
    Lemma716 h := h.lemma_7_16_of_piCyclic hp3 (h.lemma_7_15 hp3)

end JTHyp

end CFSG.Walter.JT
