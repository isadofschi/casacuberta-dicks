/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section3/FirstCaseKleinJ3NormalizerEven.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.NormalTwoSubgroupSymmetricFour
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCountData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseDihedralThreeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinCardThreeCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinCountDerived
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinReflectionExists
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinS4Normalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinUCardThreePreB3
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinUniformInvolution
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.HhatQuotientS4
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.SylowThreeCount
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

private theorem even_card_of_mem_involution_j3
    {G : Type u} [Group G] [Finite G]
    (M : Subgroup G) {s : G} (hsM : s ∈ M) (hs : IsInvolution s) :
    Even (Nat.card M) := by
  have hdiv : orderOf s ∣ Nat.card M := Subgroup.orderOf_dvd_natCard M hsM
  have horder : orderOf s = 2 := orderOf_eq_prime hs.2 hs.1
  rw [horder] at hdiv
  exact even_iff_two_dvd.mpr hdiv

private theorem eq_of_mem_card_two_j3
    {H : Type u} [Group H] [Finite H]
    (A : Subgroup H) (hA : Nat.card A = 2) {a b : H}
    (ha : a ∈ A) (hb : b ∈ A) (hane : a ≠ 1) (hbne : b ≠ 1) : a = b := by
  rcases (Nat.card_eq_two_iff' (1 : A)).mp hA with ⟨z, hzne, hzuniq⟩
  have ha' : (⟨a, ha⟩ : A) ≠ 1 := by
    intro h
    exact hane (congrArg Subtype.val h)
  have hb' : (⟨b, hb⟩ : A) ≠ 1 := by
    intro h
    exact hbne (congrArg Subtype.val h)
  exact congrArg Subtype.val ((hzuniq ⟨a, ha⟩ ha').trans
    (hzuniq ⟨b, hb⟩ hb').symm)

public theorem firstCase_klein_J3_normalizer_even
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hklein : IsKleinFour (pCore 2 c.Hhat))
    {y : G} (_hyJ : y ∈ firstCaseJ c 3)
    {X : Subgroup G} (hXne : X ≠ ⊥) (hXle : X ≤ c.Hhat)
    (hXcard : Nat.card X = 3)
    (_hXinv : ∀ x : G, x ∈ X → x ∈ invertedElements c.Hhat y)
    (hXinf : X ⊓ (twoCoreOf c.Hhat ⊔ c.U) = ⊥) :
    Even (Nat.card (Subgroup.normalizer (X : Set G) ⊓ c.Hhat : Subgroup G)) := by
  classical
  have hU3 : Nat.card c.U = 3 :=
    firstCase_klein_U_card_three_pre_b3 hmin c hfirst hklein
  have hXcentU : X ≤ Subgroup.centralizer (c.U : Set G) :=
    firstCase_klein_card_three_subgroup_centralizes_U hmin c hXcard hXle hU3
  let H : Subgroup G := c.Hhat
  let O : Subgroup H := pPrimeCore 2 H
  let q : H →* (H ⧸ O) := QuotientGroup.mk' O
  have hOnormal : O.Normal := by
    dsimp [O, H]
    infer_instance
  obtain ⟨t0, ht0ne0⟩ := (Subgroup.ne_bot_iff_exists_ne_one.mp hXne)
  have ht0ne : (t0 : G) ≠ 1 := by
    intro ht
    apply ht0ne0
    exact Subtype.ext ht
  let t : G := t0
  have htord : orderOf t = 3 := by
    have hd : orderOf (t0 : G) ∣ Nat.card X :=
      Subgroup.orderOf_dvd_natCard X t0.2
    rw [hXcard] at hd
    rcases (Nat.dvd_prime Nat.prime_three).mp hd with h1 | h3
    · exact False.elim (ht0ne (orderOf_eq_one_iff.mp h1))
    · exact h3
  have hXeq : X = Subgroup.zpowers t := by
    have heq := Subgroup.eq_of_le_of_card_ge (Subgroup.zpowers_le.mpr t0.2) (by
      rw [Nat.card_zpowers, htord, hXcard])
    exact heq.symm
  have hOmap : O.map H.subtype = c.U := by
    dsimp [O, H]
    rw [show c.U = oddCoreOf c.Hhat by exact (theorem_2_6 hmin c).1]
    rfl
  let tH : H := ⟨t, hXle t0.2⟩
  have hqtne : q tH ≠ 1 := by
    intro hq1
    have htO : tH ∈ O := (QuotientGroup.eq_one_iff (N := O) tH).mp hq1
    have htU : t ∈ c.U := by
      have : t ∈ O.map H.subtype := Subgroup.mem_map.mpr ⟨tH, htO, rfl⟩
      simpa [hOmap] using this
    have htVU : t ∈ twoCoreOf c.Hhat ⊔ c.U :=
      (le_sup_right : c.U ≤ twoCoreOf c.Hhat ⊔ c.U) htU
    have htbot : t ∈ X ⊓ (twoCoreOf c.Hhat ⊔ c.U) := ⟨t0.2, htVU⟩
    rw [hXinf] at htbot
    exact ht0ne (Subgroup.mem_bot.mp htbot)
  have hqt3 : (q tH) ^ 3 = 1 := by
    rw [← map_pow]
    have ht3 : t ^ 3 = 1 := by
      rw [← htord]
      exact pow_orderOf_eq_one t
    exact congrArg q (Subtype.ext ht3)
  have hqtord : orderOf (q tH) = 3 := by
    have hd := orderOf_dvd_of_pow_eq_one hqt3
    rcases (Nat.dvd_prime Nat.prime_three).mp hd with h1 | h3
    · exact False.elim (hqtne (orderOf_eq_one_iff.mp h1))
    · exact h3
  let e : (H ⧸ O) ≃* Equiv.Perm (Fin 4) :=
    (firstCase_hhat_quotient_U_s4_of_U_card_three hmin c hfirst hklein hU3).some
  let T4 : Subgroup (Equiv.Perm (Fin 4)) :=
    Subgroup.zpowers (e (q tH))
  have hT4card : Nat.card T4 = 3 := by
    rw [Nat.card_zpowers]
    have heorder : orderOf (e (q tH)) = 3 := by
      exact (MulEquiv.orderOf_eq e (q tH)).trans hqtord
    exact heorder
  obtain ⟨s4, hs4I, hs4N, hs4sign, hs4x⟩ :=
    firstCase_s4_generator_normalizer_odd_involution (e (q tH))
      ((MulEquiv.orderOf_eq e (q tH)).trans hqtord)
  let sQ : H ⧸ O := e.symm s4
  have hsQI : IsInvolution sQ := by
    refine ⟨?_, ?_⟩
    · intro hs1
      apply hs4I.1
      simpa [sQ] using congrArg e hs1
    · apply e.injective
      rw [map_pow, map_one]
      simpa [sQ] using hs4I.2
  have hsQx : sQ * q tH * sQ⁻¹ = (q tH)⁻¹ := by
    apply e.injective
    rw [map_mul, map_mul, map_inv, map_inv]
    simpa [sQ] using hs4x
  have hsQT : sQ ∈ Subgroup.normalizer
      (Subgroup.zpowers (q tH) : Set (H ⧸ O)) := by
    rw [Subgroup.mem_normalizer_iff]
    intro z
    constructor
    · intro hz
      rcases Subgroup.mem_zpowers_iff.mp hz with ⟨n, hn⟩
      rw [← hn, ← conj_zpow, hsQx]
      exact Subgroup.mem_zpowers_iff.mpr ⟨-n, by simp⟩
    · intro hz
      rcases Subgroup.mem_zpowers_iff.mp hz with ⟨n, hn⟩
      have hback : sQ * (sQ * z * sQ⁻¹) * sQ⁻¹ ∈
          Subgroup.zpowers (q tH) := by
        rw [← hn, ← conj_zpow, hsQx]
        exact Subgroup.mem_zpowers_iff.mpr ⟨-n, by simp⟩
      have hss : sQ * sQ = 1 := by simpa [pow_two] using hsQI.2
      have hsinv : sQ⁻¹ = sQ := inv_eq_of_mul_eq_one_right hss
      have hEq : sQ * (sQ * z * sQ⁻¹) * sQ⁻¹ = z := by
        rw [hsinv]
        calc
          sQ * (sQ * z * sQ) * sQ = (sQ * sQ) * z * (sQ * sQ) := by group
          _ = z := by rw [hss]; simp
      rw [hEq] at hback
      exact hback
  have hsQne : sQ ≠ 1 := by
    intro hs1
    apply hs4I.1
    simpa [sQ] using hs1
  have hsQord : orderOf sQ = 2 := orderOf_eq_prime hsQI.2 hsQne
  obtain ⟨a, ha⟩ := QuotientGroup.mk'_surjective O sQ
  have haQ : q a = sQ := by simpa [q] using ha
  have h2ordera : 2 ∣ orderOf a := by
    rw [← hsQord, ← haQ]
    exact orderOf_map_dvd q a
  let A : Subgroup H := Subgroup.zpowers a
  have h2A : 2 ∣ Nat.card A := by
    simpa [A, Nat.card_zpowers] using h2ordera
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨a2, ha2ord⟩ := exists_prime_orderOf_dvd_card' (G := A) 2 h2A
  let hH : H := a2
  have hhord : orderOf hH = 2 := by
    simpa [hH] using (Subgroup.orderOf_coe a2).trans ha2ord
  let hG : G := hH
  have hhordG : orderOf hG = 2 := by
    simpa [hG] using (Subgroup.orderOf_coe hH).trans hhord
  have hhI : IsInvolution hG := by
    refine ⟨?_, ?_⟩
    · intro hh1
      have : orderOf hG = 1 := by simp [hh1]
      omega
    · rw [← hhordG]
      exact pow_orderOf_eq_one hG
  have hqhmem : q hH ∈ Subgroup.zpowers sQ := by
    rcases Subgroup.mem_zpowers_iff.mp a2.2 with ⟨n, hn⟩
    change q (a2 : H) ∈ Subgroup.zpowers sQ
    rw [← hn, map_zpow, haQ]
    exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers sQ) n
  have hqhne : q hH ≠ 1 := by
    intro hq1
    have hhO : hH ∈ O := (QuotientGroup.eq_one_iff (N := O) hH).mp hq1
    have hdO : orderOf hH ∣ Nat.card O := Subgroup.orderOf_dvd_natCard O hhO
    have hOcop : Nat.Coprime 2 (Nat.card O) :=
      pPrimeCore_coprime_card (p := 2) (G := H)
    have hone : 2 = 1 := Nat.eq_one_of_dvd_coprimes hOcop (dvd_refl 2) (by
      rw [hhord] at hdO
      exact hdO)
    norm_num at hone
  have hqheq : q hH = sQ := by
    apply eq_of_mem_card_two_j3 (Subgroup.zpowers sQ)
      (by rw [Nat.card_zpowers, hsQord]) hqhmem
      (Subgroup.mem_zpowers sQ) hqhne hsQne
  have hVnot : hG ∉ twoCoreOf c.Hhat := by
    intro hhV
    let Vh : Subgroup H := pCore 2 H
    have hVmap : Vh.map H.subtype = twoCoreOf c.Hhat := by
      rfl
    have hhV' : hG ∈ Vh.map H.subtype := by simpa [hVmap] using hhV
    rcases Subgroup.mem_map.mp hhV' with ⟨v, hv, hv_eq⟩
    have hvh : v = hH := by
      apply Subtype.ext
      exact hv_eq
    have hqhV : q hH ∈ (Vh.map q) := by
      rw [← hvh]
      exact Subgroup.mem_map.mpr ⟨v, hv, rfl⟩
    have hVhnormal : Vh.Normal := by
      dsimp [Vh]
      infer_instance
    have hVbarNormal : (Vh.map q).Normal :=
      Subgroup.Normal.map hVhnormal q (QuotientGroup.mk'_surjective O)
    have hVhp : IsPGroup 2 Vh := by
      dsimp [Vh]
      exact pCore_isPGroup (G := H) (p := 2)
    have hVbarp : IsPGroup 2 (Vh.map q) := IsPGroup.map hVhp q
    let V4 : Subgroup (Equiv.Perm (Fin 4)) := (Vh.map q).map e.toMonoidHom
    have hV4normal : V4.Normal :=
      Subgroup.Normal.map hVbarNormal e.toMonoidHom e.surjective
    have hV4p : IsPGroup 2 V4 := IsPGroup.map hVbarp e.toMonoidHom
    have hV4A : V4 ≤ alternatingGroup (Fin 4) :=
      normal_two_subgroup_le_alternating_of_perm_four V4 hV4normal hV4p
    have hs4A : s4 ∈ alternatingGroup (Fin 4) := by
      have hs4mem : e (q hH) ∈ V4 :=
        Subgroup.mem_map.mpr ⟨q hH, hqhV, rfl⟩
      have hs4eq : s4 = e (q hH) := by
        calc
          s4 = e sQ := by simp [sQ]
          _ = e (q hH) := by rw [hqheq]
      rw [hs4eq]
      exact hV4A hs4mem
    exact hs4sign (Equiv.Perm.mem_alternatingGroup.mp hs4A)
  obtain ⟨r, hr, hrV⟩ :=
    firstCase_klein_exists_reflection_not_mem_twoCore hmin c hfirst hklein
  obtain ⟨K, _hKr, hKHall, hKne, hKall⟩ :=
    firstCase_klein_uniform_involution_inverted hmin c hfirst hklein r hr hrV
  have hKcard : Nat.card K = 3 :=
    firstCase_klein_K_card_eq_three_of_U_card_three c hKHall hKne hU3
  have hKeq : K = c.U := by
    have hKleU : K ≤ c.U := hKHall.1.trans (fittingSubgroupOf_le c.U)
    have heq := Subgroup.eq_of_le_of_card_ge hKleU (by rw [hKcard, hU3])
    exact heq
  have hhInvU : ∀ u : G, u ∈ c.U → hG * u * hG⁻¹ = u⁻¹ := by
    intro u hu
    have huK : u ∈ K := by rw [hKeq]; exact hu
    have hInvSet := hKall hG hH.2 hhI hVnot
    have huInv : u ∈ invertedElements c.U hG := by
      rw [← hInvSet]
      exact huK
    exact huInv.2
  have hqconj : q (hH * tH * hH⁻¹) = (q tH)⁻¹ := by
    calc
      q (hH * tH * hH⁻¹) = q hH * q tH * (q hH)⁻¹ := by
        simp [map_mul, map_inv]
      _ = sQ * q tH * sQ⁻¹ := by rw [hqheq]
      _ = (q tH)⁻¹ := hsQx
  let uH : H := hH * tH * hH⁻¹ * tH
  have huHO : uH ∈ O := by
    apply (QuotientGroup.eq_one_iff (N := O) uH).mp
    change q (hH * tH * hH⁻¹ * tH) = 1
    rw [map_mul, hqconj]
    simp
  let uG : G := uH
  have huU : uG ∈ c.U := by
    have huMap : uG ∈ O.map H.subtype :=
      Subgroup.mem_map.mpr ⟨uH, huHO, rfl⟩
    simpa [hOmap, uG] using huMap
  have hth : hG * t * hG⁻¹ = uG * t⁻¹ := by
    change (hH : G) * (tH : G) * (hH : G)⁻¹ =
      (uH : G) * (tH : G)⁻¹
    dsimp [uH, uG, tH, t]
    group
  have hconjU : hG * uG * hG = uG⁻¹ := by
    calc
      hG * uG * hG = hG * uG * hG⁻¹ := by rw [show hG⁻¹ = hG by
        exact inv_eq_of_mul_eq_one_right (by simpa [pow_two] using hhI.2)]
      _ = uG⁻¹ := hhInvU uG huU
  have hTU : t * uG = uG * t := by
    simpa [t] using (Subgroup.mem_centralizer_iff.mp (hXcentU t0.2)) uG huU |>.symm
  have hginv : hG⁻¹ = hG :=
    inv_eq_of_mul_eq_one_right (by simpa [pow_two] using hhI.2)
  have hconj_tinv : hG * t⁻¹ * hG = (uG * t⁻¹)⁻¹ := by
    calc
      hG * t⁻¹ * hG = hG * t⁻¹ * hG⁻¹ := by rw [hginv]
      _ = (hG * t * hG⁻¹)⁻¹ := by group
      _ = (uG * t⁻¹)⁻¹ := by rw [hth]
  have hcalc : t = uG⁻¹ * (t * uG⁻¹) := by
    calc
      t = (hG * hG) * t * (hG * hG) := by
        have hss : hG * hG = 1 := by simpa [pow_two] using hhI.2
        simp [hss]
      _ = hG * (hG * t * hG⁻¹) * hG⁻¹ := by rw [hginv]; group
      _ = hG * (uG * t⁻¹) * hG⁻¹ := by rw [hth]
      _ = hG * (uG * t⁻¹) * hG := by rw [hginv]
      _ = (hG * uG * hG) * (hG * t⁻¹ * hG) := by
        have hss : hG * hG = 1 := by simpa [pow_two] using hhI.2
        have hmid : hG * (uG * t⁻¹) * hG =
            hG * uG * (hG * hG) * t⁻¹ * hG := by
          rw [hss]
          group
        calc
          hG * (uG * t⁻¹) * hG =
              hG * uG * (hG * hG) * t⁻¹ * hG := hmid
          _ = (hG * uG * hG) * (hG * t⁻¹ * hG) := by group
      _ = uG⁻¹ * (t * uG⁻¹) := by
        rw [hconjU, hconj_tinv]
        simp [mul_inv_rev]
  have htuinv : t * uG⁻¹ = uG⁻¹ * t := by
    exact (Commute.eq ((commute_iff_eq _ _).2 hTU).inv_right)
  have hEq : t = t * (uG⁻¹ * uG⁻¹) := by
    calc
      t = uG⁻¹ * (t * uG⁻¹) := hcalc
      _ = (uG⁻¹ * uG⁻¹) * t := by rw [htuinv]; group
      _ = t * (uG⁻¹ * uG⁻¹) := by
        have hc := ((commute_iff_eq _ _).2 hTU).inv_right.pow_right 2
        simpa only [pow_two] using hc.eq.symm
  have huinv2 : uG⁻¹ * uG⁻¹ = 1 := by
    have hh := congrArg (fun z : G => t⁻¹ * z) hEq
    have hh' : 1 = uG⁻¹ * uG⁻¹ := by simpa [mul_assoc] using hh
    exact hh'.symm
  have hu2 : uG ^ 2 = 1 := by
    calc
      uG ^ 2 = (uG⁻¹ * uG⁻¹)⁻¹ := by group
      _ = 1 := by rw [huinv2]; simp
  have huord2 : orderOf uG ∣ 2 := orderOf_dvd_of_pow_eq_one hu2
  have huordU : orderOf uG ∣ Nat.card c.U :=
    Subgroup.orderOf_dvd_natCard c.U huU
  have huord1 : orderOf uG = 1 := by
    apply Nat.dvd_one.mp
    have hd := Nat.dvd_gcd huord2 huordU
    rw [hU3] at hd
    simpa using hd
  have huone : uG = 1 := orderOf_eq_one_iff.mp huord1
  have hconj_t : hG * t * hG⁻¹ = t⁻¹ := by
    rw [hth, huone]
    simp
  have hhNormX : hG ∈ Subgroup.normalizer (X : Set G) := by
    rw [hXeq, Subgroup.mem_normalizer_iff]
    intro z
    constructor
    · intro hz
      rcases Subgroup.mem_zpowers_iff.mp hz with ⟨n, hn⟩
      rw [← hn, ← conj_zpow, hconj_t]
      exact Subgroup.mem_zpowers_iff.mpr ⟨-n, by simp⟩
    · intro hz
      rcases Subgroup.mem_zpowers_iff.mp hz with ⟨n, hn⟩
      have hback : hG * (hG * z * hG⁻¹) * hG⁻¹ ∈
          Subgroup.zpowers t := by
        rw [← hn, ← conj_zpow, hconj_t]
        exact Subgroup.mem_zpowers_iff.mpr ⟨-n, by simp⟩
      have hEq' : hG * (hG * z * hG⁻¹) * hG⁻¹ = z := by
        rw [hginv]
        calc
          hG * (hG * z * hG) * hG = (hG * hG) * z * (hG * hG) := by group
          _ = z := by
            have hss : hG * hG = 1 := by simpa [pow_two] using hhI.2
            rw [hss]
            simp
      rw [hEq'] at hback
      exact hback
  let N : Subgroup G := Subgroup.normalizer (X : Set G) ⊓ c.Hhat
  have hNmem : hG ∈ N := ⟨hhNormX, hH.2⟩
  exact even_card_of_mem_involution_j3 N hNmem hhI

end CFSG.GorensteinWalter
