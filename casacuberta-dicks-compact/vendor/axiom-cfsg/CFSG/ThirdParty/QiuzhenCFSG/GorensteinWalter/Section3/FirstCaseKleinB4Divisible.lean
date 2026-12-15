/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section3/FirstCaseKleinB4Divisible.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionProduct
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassSumFormula
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.DihedralStructure
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Hyp12OfHyp11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Lemma19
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremC
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CosetInvolutionCount
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.FreeActionCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FittingOddCoreEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCosetFiberCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCountData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseDihedralThreeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseJNCoset
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinCountDerived
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinRestrictionSevenExact
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinRestrictionSevenWitness
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinUCardThree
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
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Parity
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Nontrivial.Defs
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.PrimitiveElement
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.CardCommute
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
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
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.QuotientGroup.Basic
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.Maps
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Trace.Basic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

/-!
# `12 ∣ b₄`: the `VU`-action on the `b₄`-cosets is free

For a coset contributing to `b₄`, restriction (7) gives the trivial
intersection `D ∩ VU = 1` (`D = Ĥ ∩ Ĥ^y`).  Conjugation by `b ∈ VU` maps
the coset to another coset with the same involution count, so `V × U` acts
on the `b₄`-cosets.  The stabilizer of a coset is `(VU) ∩ D = 1`, hence
`|VU| = 12` divides `b₄`.
-/

public theorem conj_involution
    {G : Type u} [Group G] {b x : G} (hx : IsInvolution x) :
    IsInvolution (b * x * b⁻¹) := by
  refine ⟨?_, ?_⟩
  · intro h
    apply hx.1
    calc
      x = b⁻¹ * (b * x * b⁻¹) * b := by group
      _ = 1 := by simp [h]
  · calc
      (b * x * b⁻¹) ^ 2 = (b * x * b⁻¹) * (b * x * b⁻¹) := by rw [pow_two]
      _ = b * (x * x) * b⁻¹ := by group
      _ = b * 1 * b⁻¹ := by
        rw [show x * x = 1 from (by simpa [pow_two] using hx.2)]
      _ = 1 := by group

@[expose] public def conjFiberEquiv
    {G : Type u} [Group G] (H : Subgroup G) {b : G} (hb : b ∈ H)
    (ω : G ⧸ H) :
    cosetInvolution_fiber H (QuotientGroup.mk (b * ω.out)) ≃
      cosetInvolution_fiber H ω :=
  { toFun := fun x => ⟨b⁻¹ * x.1 * b, by
      refine ⟨?_, ?_⟩
      · have hxI := conj_involution (b := b⁻¹) x.2.1
        simpa [inv_inv] using hxI
      · unfold cosetInvolution_proj
        have hgoal : QuotientGroup.mk (s := H) ((b⁻¹ * x.1 * b)⁻¹) =
            QuotientGroup.mk (s := H) (ω.out) := by
          apply (QuotientGroup.eq (s := H)).mpr
          have hxmem : x.1 * b * ω.out ∈ H := by
            have hq := (QuotientGroup.eq (s := H)).mp x.2.2
            simpa [mul_assoc] using hq
          have hmain : (b⁻¹ * x.1 * b) * ω.out = b⁻¹ * (x.1 * b * ω.out) := by
            group
          have hmem : (b⁻¹ * x.1 * b) * ω.out ∈ H := by
            rw [hmain]
            exact H.mul_mem (H.inv_mem hb) hxmem
          simpa using hmem
        exact hgoal.trans (QuotientGroup.out_eq' (s := H) (a := ω))
⟩
    invFun := fun x => ⟨b * x.1 * b⁻¹, by
      refine ⟨?_, ?_⟩
      · exact conj_involution x.2.1
      · unfold cosetInvolution_proj
        apply (QuotientGroup.eq (s := H)).mpr
        have hxmem : x.1 * ω.out ∈ H := by
          have hq := (QuotientGroup.eq (s := H)).mp
            (x.2.2.trans (QuotientGroup.out_eq' (s := H) (a := ω)).symm)
          simpa using hq
        have hmain : (b * x.1 * b⁻¹) * (b * ω.out) = b * x.1 * ω.out := by
          group
        have hmem : (b * x.1 * b⁻¹) * (b * ω.out) ∈ H := by
          rw [hmain]
          rw [mul_assoc]
          exact H.mul_mem hb hxmem
        simpa using hmem⟩
    left_inv := by
      intro x
      apply Subtype.ext
      group
    right_inv := by
      intro x
      apply Subtype.ext
      group }

public theorem fiber_card_conj
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) {b : G} (hb : b ∈ H) (ω : G ⧸ H) :
    Nat.card (cosetInvolution_fiber H (QuotientGroup.mk (b * ω.out))) =
      Nat.card (cosetInvolution_fiber H ω) :=
  Nat.card_congr (conjFiberEquiv H hb ω)

public theorem fiber_card_smul
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) {b : G} (hb : b ∈ H) (q : G ⧸ H) :
    Nat.card (cosetInvolution_fiber H (b • q)) =
      Nat.card (cosetInvolution_fiber H q) := by
  have hq : QuotientGroup.mk (b * q.out) = b • q := by
    simpa using (MulAction.Quotient.mk_smul_out (b := b) (q := q))
  rw [← hq]
  exact fiber_card_conj H hb q

public theorem smul_base_iff
    {G : Type u} [Group G] (H : Subgroup G) {b : G} (hb : b ∈ H)
    (q : G ⧸ H) :
    b • q = cosetInvolution_base H ↔ q = cosetInvolution_base H := by
  constructor
  · intro h
    have hbq : QuotientGroup.mk (b * q.out) = b • q := by
      simpa using (MulAction.Quotient.mk_smul_out (b := b) (q := q))
    have hq' : QuotientGroup.mk (b * q.out) = cosetInvolution_base H := hbq.trans h
    unfold cosetInvolution_base at hq'
    have hq := (QuotientGroup.eq (s := H)).mp hq'
    have hq'' : (b * q.out)⁻¹ ∈ H := by simpa using hq
    have hmem' : q.out⁻¹ ∈ H := by
      rw [show q.out⁻¹ = (b * q.out)⁻¹ * b from (by group)]
      exact H.mul_mem hq'' hb
    have hmk : QuotientGroup.mk (q.out) = cosetInvolution_base H := by
      unfold cosetInvolution_base
      apply (QuotientGroup.eq (s := H)).mpr
      simpa using hmem'
    rw [← QuotientGroup.out_eq' (s := H) (a := q)]
    exact hmk
  · intro h
    rw [h]
    unfold cosetInvolution_base
    rw [MulAction.Quotient.smul_mk]
    apply (QuotientGroup.eq (s := H)).mpr
    have hm : (b * (1 : G)⁻¹)⁻¹ * (1 : G)⁻¹ ∈ H := by
      rw [show (b * (1 : G)⁻¹)⁻¹ * (1 : G)⁻¹ = b⁻¹ from (by group)]
      exact H.inv_mem hb
    simpa using hm

public theorem smul_base_ne
    {G : Type u} [Group G] (H : Subgroup G) {b : G} (hb : b ∈ H)
    {q : G ⧸ H} (hne : q ≠ cosetInvolution_base H) :
    b • q ≠ cosetInvolution_base H := by
  intro h
  exact hne ((smul_base_iff H hb q).mp h)

public theorem firstCase_klein_twelve_dvd_b4
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hklein : IsKleinFour (pCore 2 c.Hhat))
    (K : Subgroup G) (b0 b1 b2 b3 b4 : ℕ)
    (hKHall : IsHallIn K c.FU) (hKne : K ≠ ⊥)
    (hJn : ∀ n : ℕ, n ≤ 4 →
      Nat.card {x : G // x ∈ firstCaseJ c n} =
        n * firstCaseBn b0 b1 b2 b3 b4 n)
    (h8 : 3 * b4 + b2 = 6 * (Nat.card K) ^ 2)
    (h9 : 6 * Nat.card K + b4 = 3 * b0 + 2 * b1 + b2) :
    12 ∣ b4 := by
  classical
  have hUcard : Nat.card c.U = 3 :=
    firstCase_klein_U_card_three_of_count hmin c hfirst hklein K b0 b1 b2 b3 b4
      hKHall hKne hJn h8 h9
  have hKcard : Nat.card K = 3 :=
    firstCase_klein_K_card_eq_three_of_U_card_three c hKHall hKne hUcard
  have hKge2 : 2 ≤ Nat.card K := by
    have hpos : 0 < Nat.card K := Nat.card_pos
    have hne1 : Nat.card K ≠ 1 := by
      intro hc
      apply hKne
      exact Subgroup.eq_bot_of_card_eq K hc
    omega
  have h4ne : b4 ≠ 0 :=
    firstCase_klein_b4_ne_zero_of_equations (Nat.card K) b0 b1 b2 b4 h8 h9 hKge2
  let V : Subgroup G := twoCoreOf c.Hhat
  let U : Subgroup G := c.U
  let Ω : Type u := {ω : G ⧸ c.Hhat // ω ≠ cosetInvolution_base c.Hhat ∧
    Nat.card (cosetInvolution_fiber c.Hhat ω) = 4}
  have hVleH : V ≤ c.Hhat := by
    dsimp [V]
    exact Subgroup.map_subtype_le (pCore 2 c.Hhat)
  have hUleH : U ≤ c.Hhat := by
    dsimp [U]
    rw [(theorem_2_6 hmin c).1]
    exact Subgroup.map_subtype_le (pPrimeCore 2 c.Hhat)
  have hVUleHhat : ∀ v : V, ∀ u : U, (v : G) * (u : G) ∈ c.Hhat := by
    intro v u
    exact c.Hhat.mul_mem (hVleH v.2) (hUleH u.2)
  have hVU_comm : ∀ v : V, ∀ u : U,
      (v : G) * (u : G) = (u : G) * (v : G) := by
    intro v u
    have hVcent : V ≤ Subgroup.centralizer (c.U : Set G) := by
      have h26 := theorem_2_6 hmin c
      simpa [V, h26.1] using twoCoreOf_centralizes_oddCoreOf c.Hhat
    exact (Subgroup.mem_centralizer_iff.mp (hVcent v.2) (u : G) u.2).symm
  let φ : V × U →* G :=
    { toFun := fun vu => (vu.1 : G) * (vu.2 : G)
      map_one' := by simp
      map_mul' := by
        intro vu1 vu2
        change (vu1.1 : G) * (vu2.1 : G) * ((vu1.2 : G) * (vu2.2 : G)) =
          (vu1.1 : G) * (vu1.2 : G) * ((vu2.1 : G) * (vu2.2 : G))
        have hswap : (vu2.1 : G) * (vu1.2 : G) = (vu1.2 : G) * (vu2.1 : G) :=
          hVU_comm vu2.1 vu1.2
        calc
          (vu1.1 : G) * (vu2.1 : G) * ((vu1.2 : G) * (vu2.2 : G)) =
              (vu1.1 : G) * ((vu2.1 : G) * (vu1.2 : G)) * (vu2.2 : G) := by
                group
          _ = (vu1.1 : G) * ((vu1.2 : G) * (vu2.1 : G)) * (vu2.2 : G) := by
                rw [hswap]
          _ = (vu1.1 : G) * (vu1.2 : G) * ((vu2.1 : G) * (vu2.2 : G)) := by
                group }
  let : MulAction (V × U) (G ⧸ c.Hhat) := MulAction.compHom (G ⧸ c.Hhat) φ
  let : MulAction (V × U) Ω :=
    { smul := fun vu ω => ⟨vu • ω.1, by
        have hb : (φ vu : G) ∈ c.Hhat := by
          change (vu.1 : G) * (vu.2 : G) ∈ c.Hhat
          exact hVUleHhat vu.1 vu.2
        refine ⟨?_, ?_⟩
        · exact smul_base_ne c.Hhat hb ω.2.1
        · have hcard := fiber_card_smul c.Hhat hb ω.1
          change Nat.card (cosetInvolution_fiber c.Hhat ((φ vu : G) • ω.1)) = 4
          rw [hcard]
          exact ω.2.2⟩
      one_smul := by
        intro ω
        apply Subtype.ext
        change (1 : V × U) • ω.1 = ω.1
        simp
      mul_smul := by
        intro vu1 vu2 ω
        apply Subtype.ext
        change (vu1 * vu2) • ω.1 = vu1 • (vu2 • ω.1)
        rw [mul_smul] }
  have hfree : ∀ ω : Ω, ∀ vu : V × U, vu • ω = ω → vu = 1 := by
    intro ω vu hfix
    let b : G := (vu.1 : G) * (vu.2 : G)
    have hfix' : QuotientGroup.mk (b * ω.1.out) = ω.1 := by
      have hbq : QuotientGroup.mk (b * ω.1.out) = vu • ω.1 := by
        change QuotientGroup.mk ((φ vu : G) * ω.1.out) = (φ vu : G) • ω.1
        exact (MulAction.Quotient.mk_smul_out (b := (φ vu : G)) (q := ω.1))
      exact hbq.trans (congrArg Subtype.val hfix)
    have hfib4 : Nat.card (cosetInvolution_fiber c.Hhat ω.1) = 4 := ω.2.2
    have hpos : 0 < Nat.card (cosetInvolution_fiber c.Hhat ω.1) := by
      rw [hfib4]
      norm_num
    obtain ⟨z, hz⟩ := (Nat.card_pos_iff.mp hpos).1
    have hzI : IsInvolution (z : G) := hz.1
    have hzproj : cosetInvolution_proj c.Hhat (z : G) = ω.1 := hz.2
    have hzH : (z : G) ∉ c.Hhat := by
      intro hzh
      have hbase : cosetInvolution_proj c.Hhat (z : G) =
          cosetInvolution_base c.Hhat := by
        unfold cosetInvolution_proj cosetInvolution_base
        apply (QuotientGroup.eq (s := c.Hhat)).mpr
        simpa using hzh
      have hωbase : ω.1 = cosetInvolution_base c.Hhat := by
        rw [← hzproj]
        exact hbase
      exact ω.2.1 hωbase
    have hzcard : firstCaseCosetInvolutions c (z : G) = 4 := by
      rw [firstCase_coset_fiber_card_eq c hzI, hzproj, hfib4]
    have hzJ : (z : G) ∈ firstCaseJ c 4 := by
      change IsInvolution (z : G) ∧ (z : G) ∉ c.Hhat ∧
        firstCaseCosetInvolutions c (z : G) = 4
      exact ⟨hzI, hzH, hzcard⟩
    obtain ⟨w, hwJ, hproj, X, hXne, hXle, hXodd, hXinv, hC, hN⟩ :=
      firstCase_klein_restrictionSeven_witness_of_mem_J_four
        hmin c hfirst hklein hzJ
    have hprojω : cosetInvolution_proj c.Hhat w = ω.1 := hproj.trans hzproj
    have hprojω' : QuotientGroup.mk (s := c.Hhat) (w⁻¹) = ω.1 := by
      change cosetInvolution_proj c.Hhat w = ω.1
      exact hprojω
    have hmkout : QuotientGroup.mk (s := c.Hhat) (ω.1.out) =
        QuotientGroup.mk (s := c.Hhat) (w⁻¹) := by
      exact (QuotientGroup.out_eq' (s := c.Hhat) (a := ω.1)).trans hprojω'.symm
    have hb_left : QuotientGroup.mk (s := c.Hhat) (b * ω.1.out) =
        QuotientGroup.mk (s := c.Hhat) (b * w⁻¹) := by
      apply (QuotientGroup.eq (s := c.Hhat)).mpr
      have hmem := (QuotientGroup.eq (s := c.Hhat)).mp hmkout
      have hgoal : (b * ω.1.out)⁻¹ * (b * w⁻¹) ∈ c.Hhat := by
        rw [show (b * ω.1.out)⁻¹ * (b * w⁻¹) = ω.1.out⁻¹ * w⁻¹ from (by group)]
        exact hmem
      simpa using hgoal
    have hfix'' : QuotientGroup.mk (s := c.Hhat) (b * w⁻¹) =
        QuotientGroup.mk (s := c.Hhat) (w⁻¹) := by
      calc
        QuotientGroup.mk (s := c.Hhat) (b * w⁻¹) =
            QuotientGroup.mk (s := c.Hhat) (b * ω.1.out) := hb_left.symm
        _ = ω.1 := hfix'
        _ = QuotientGroup.mk (s := c.Hhat) (w⁻¹) := hprojω'.symm
    have hstab : w * b⁻¹ * w⁻¹ ∈ c.Hhat := by
      have hq := (QuotientGroup.eq (s := c.Hhat)).mp hfix''
      have hgoal : w * b⁻¹ * w⁻¹ ∈ c.Hhat := by
        rw [show w * b⁻¹ * w⁻¹ = (b * w⁻¹)⁻¹ * w⁻¹ from (by group)]
        exact hq
      simpa using hgoal
    have hbD : b ∈ c.Hhat ⊓ conjugateSubgroup c.Hhat w := by
      refine ⟨?_, ?_⟩
      · change (vu.1 : G) * (vu.2 : G) ∈ c.Hhat
        exact hVUleHhat vu.1 vu.2
      · change b ∈ conjugateSubgroup c.Hhat w
        have hbInvConj : b⁻¹ ∈ conjugateSubgroup c.Hhat w := by
          apply Subgroup.mem_map.mpr
          refine ⟨w * b⁻¹ * w⁻¹, hstab, ?_⟩
          have hwJ' : IsInvolution w := by
            simpa [firstCaseJ] using hwJ |>.1
          have hw2 : w * w = 1 := by simpa [pow_two] using hwJ'.2
          have hwinv : w⁻¹ = w := inv_eq_of_mul_eq_one_right hw2
          calc
            w * (w * b⁻¹ * w⁻¹) * w⁻¹ = (w * w) * b⁻¹ * (w⁻¹ * w⁻¹) := by group
            _ = 1 * b⁻¹ * 1 := by rw [hw2, hwinv, hw2]
            _ = b⁻¹ := by simp
        simpa using (conjugateSubgroup c.Hhat w).inv_mem hbInvConj
    have hbB : b ∈ twoCoreOf c.Hhat ⊔ c.U := by
      change (vu.1 : G) * (vu.2 : G) ∈ twoCoreOf c.Hhat ⊔ c.U
      exact Subgroup.mul_mem_sup vu.1.2 vu.2.2
    have hbN : b ∈ (c.Hhat ⊓ conjugateSubgroup c.Hhat w) ⊓
        (twoCoreOf c.Hhat ⊔ c.U) := ⟨hbD, hbB⟩
    have hNbot := firstCase_klein_restrictionSeven_N_eq_bot
      hmin c hfirst hklein hwJ (by norm_num : 4 ≤ 4)
      hXne hXle hXodd hXinv hC hN
    have hb1 : b = 1 := by
      change (c.Hhat ⊓ conjugateSubgroup c.Hhat w) ⊓
          (twoCoreOf c.Hhat ⊔ c.U) = ⊥ at hNbot
      rw [hNbot] at hbN
      exact Subgroup.mem_bot.mp hbN
    have hVUinf : V ⊓ U = ⊥ := by
      have hV4 : Nat.card V = 4 := (firstCase_klein_V_klein c hklein).card_four
      have hVUcop : Nat.Coprime (Nat.card V) (Nat.card U) := by
        rw [hV4, hUcard]
        norm_num
      have hdisj : Disjoint V U := Subgroup.disjoint_of_coprime_natCard hVUcop
      exact le_antisymm (disjoint_iff_inf_le.mp hdisj) bot_le
    have hv1 : (vu.1 : G) = 1 := by
      have hvu1U : (vu.1 : G) ∈ U := by
        have hvueq : (vu.1 : G) = ((vu.2 : G)⁻¹) := by
          calc
            (vu.1 : G) = (vu.1 : G) * (vu.2 : G) * (vu.2 : G)⁻¹ := by group
            _ = 1 * (vu.2 : G)⁻¹ := by
              rw [show (vu.1 : G) * (vu.2 : G) = 1 from hb1]
            _ = (vu.2 : G)⁻¹ := by simp
        rw [hvueq]
        exact U.inv_mem vu.2.2
      have hvinf : (vu.1 : G) ∈ V ⊓ U := ⟨vu.1.2, hvu1U⟩
      rw [hVUinf] at hvinf
      exact Subgroup.mem_bot.mp hvinf
    have hv2 : (vu.2 : G) = 1 := by
      have hvu2V : (vu.2 : G) ∈ V := by
        have hvueq : (vu.2 : G) = ((vu.1 : G)⁻¹) := by
          calc
            (vu.2 : G) = (vu.1 : G)⁻¹ * (vu.1 : G) * (vu.2 : G) := by group
            _ = (vu.1 : G)⁻¹ * 1 := by
              rw [mul_assoc, show (vu.1 : G) * (vu.2 : G) = 1 from hb1]
            _ = (vu.1 : G)⁻¹ := by simp
        rw [hvueq]
        exact V.inv_mem vu.1.2
      have hvinf : (vu.2 : G) ∈ V ⊓ U := ⟨hvu2V, vu.2.2⟩
      rw [hVUinf] at hvinf
      exact Subgroup.mem_bot.mp hvinf
    apply Prod.ext
    · apply Subtype.ext
      exact hv1
    · apply Subtype.ext
      exact hv2
  let : Fintype (V × U) := Fintype.ofFinite _
  let : Fintype Ω := Fintype.ofFinite _
  have hdvd : Nat.card (V × U) ∣ Nat.card Ω :=
    natCard_dvd_of_free_action (G := V × U) (X := Ω) hfree
  have hVUcard : Nat.card (V × U) = 12 := by
    rw [Nat.card_prod]
    have hV4 : Nat.card V = 4 := (firstCase_klein_V_klein c hklein).card_four
    rw [hV4, hUcard]
  have hΩ : Nat.card Ω = b4 := by
    have hb' : cosetInvolution_b c.Hhat 4 = b4 := by
      have hJ4card : Nat.card {x : G // x ∈ firstCaseJ c 4} =
          4 * cosetInvolution_b c.Hhat 4 := firstCase_J_n_card c 4
      have hJ4b : Nat.card {x : G // x ∈ firstCaseJ c 4} =
          4 * firstCaseBn b0 b1 b2 b3 b4 4 := by
        simpa using hJn 4 (by norm_num)
      have hmul : 4 * cosetInvolution_b c.Hhat 4 = 4 * b4 := by
        rw [← hJ4card, hJ4b]
        rfl
      omega
    rw [cosetInvolution_b_card] at hb'
    simpa [Ω, cosetInvolution_fiber] using hb'
  rw [hVUcard, hΩ] at hdvd
  simpa using hdvd

end CFSG.GorensteinWalter
