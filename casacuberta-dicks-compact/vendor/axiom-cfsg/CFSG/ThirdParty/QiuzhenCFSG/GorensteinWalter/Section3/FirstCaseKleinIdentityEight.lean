/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section3/FirstCaseKleinIdentityEight.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.LinearAlgebra.BlockElementaryMap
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCosetFiberCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCountData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseDihedralThreeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseJNCoset
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinCommutingPairs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinCosetPairDistribution
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinCosetPairIncidence
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinHighFiber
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

open scoped Pointwise BigOperators

namespace CFSG.GorensteinWalter

universe u

/-!
# Identity (8): `3·b₄ + b₂ = 6·k²`

The aggregate commuting-pair count over the outside involutions of `Ĥ`
(`12·k²`) is partitioned over the non-base `Ĥ`-cosets.  By the local
distribution theorem each fibre contributes `2` ordered pairs when it has
two involutions and `6` when it has four, so the total is `2·b₂ + 6·b₄`;
dividing by two gives identity (8).
-/

/-- The outside involutions of `Ĥ`, with the coset projection used by the
aggregate commuting-pair incidence. -/
private abbrev InvOutType {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) : Type u :=
  {z : G // IsInvolution z ∧ z ∉ c.Hhat}

private abbrev fiberProj {G : Type u} [Group G] [Finite G] (c : CentralizerSetup G) :
    InvOutType c → G ⧸ c.Hhat :=
  fun z => cosetInvolution_proj c.Hhat (z : G)

/-- The non-base cosets of `Ĥ`. -/
private abbrev Nonbase {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) : Type u :=
  {ω : G ⧸ c.Hhat // ω ≠ cosetInvolution_base c.Hhat}

/-- The involutions of `Ĥ` lying in the non-base coset `ω`. -/
private abbrev Fiber {G : Type u} [Group G] [Finite G] (c : CentralizerSetup G)
    (ω : G ⧸ c.Hhat) : Type u :=
  {z : InvOutType c // fiberProj c z = ω}

/-- Ordered commuting pairs of distinct involutions in the coset `ω`. -/
private abbrev PairFiber {G : Type u} [Group G] [Finite G] (c : CentralizerSetup G)
    (ω : G ⧸ c.Hhat) : Type u :=
  {p : Fiber c ω × Fiber c ω // p.1 ≠ p.2 ∧ Commute (p.1.1 : G) (p.2.1 : G)}

/-- An element of a non-base fibre is outside `Ĥ`: membership in `Ĥ`
would force the coset to be the base coset. -/
private lemma fiber_mem_out {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G)
    {y : G} (_hy : IsInvolution y) (hyH : y ∉ c.Hhat)
    {z : G} (_hzI : IsInvolution z)
    (hzcos : cosetInvolution_proj c.Hhat z = cosetInvolution_proj c.Hhat y) :
    z ∉ c.Hhat := by
  intro hz
  apply hyH
  have hybase : cosetInvolution_proj c.Hhat y = cosetInvolution_base c.Hhat := by
    rw [← hzcos]
    change QuotientGroup.mk (z⁻¹) = QuotientGroup.mk ((1 : G)⁻¹)
    apply (QuotientGroup.eq (s := c.Hhat)).mpr
    simpa using hz
  change QuotientGroup.mk (y⁻¹) = QuotientGroup.mk ((1 : G)⁻¹) at hybase
  have hmem : (y⁻¹)⁻¹ * (1 : G)⁻¹ ∈ c.Hhat :=
    (QuotientGroup.eq (s := c.Hhat)).mp hybase
  simpa using hmem

/-- A non-base fibre with representative `y` is equivalent to the local
coset fibre used by the distribution theorems. -/
private def fiberEquiv {G : Type u} [Group G] [Finite G] (c : CentralizerSetup G)
    {y : G} (hy : IsInvolution y) (hyH : y ∉ c.Hhat)
    (ω : G ⧸ c.Hhat) (hω : cosetInvolution_proj c.Hhat y = ω) :
    Fiber c ω ≃ cosetFiber c y where
  toFun := fun z => ⟨(z.1 : G), z.1.2.1, by
    rw [hω]
    exact z.2⟩
  invFun := fun z => ⟨⟨(z : G), z.2.1, fiber_mem_out c hy hyH z.2.1 z.2.2⟩, by
    change cosetInvolution_proj c.Hhat (z : G) = ω
    rw [← hω]
    exact z.2.2⟩
  left_inv := by intro z; rfl
  right_inv := by intro z; rfl

/-- The generic coset fibre has the same cardinality as the source
coset-involution fibre over the projection of `y`. -/
private lemma cosetFiber_card_eq_cosetInvolution_fiber
    {G : Type u} [Group G] [Finite G] (c : CentralizerSetup G) {y : G} :
    Nat.card (cosetFiber c y) =
      Nat.card (cosetInvolution_fiber c.Hhat
        (cosetInvolution_proj c.Hhat y)) := by
  let f : cosetFiber c y →
      cosetInvolution_fiber c.Hhat (cosetInvolution_proj c.Hhat y) :=
    fun z => ⟨(z : G), z.2.1, z.2.2⟩
  let g : cosetInvolution_fiber c.Hhat (cosetInvolution_proj c.Hhat y) →
      cosetFiber c y :=
    fun z => ⟨(z.1 : G), z.2.1, z.2.2⟩
  have hfg : Function.LeftInverse f g := by
    intro z
    apply Subtype.ext
    rfl
  have hgf : Function.RightInverse f g := by
    intro z
    apply Subtype.ext
    rfl
  have hfinj : Function.Injective f := by
    intro a b h
    have h1 : g (f a) = g (f b) := congrArg g h
    simpa [hgf] using h1
  have hfsurj : Function.Surjective f := by
    intro b
    exact ⟨g b, hfg b⟩
  exact Nat.card_congr (Equiv.ofBijective f ⟨hfinj, hfsurj⟩)

/-- Once all fibres of size at least five vanish, every individual fibre
has size at most four. -/
private lemma involution_fiber_bound_of_vanishing
    {G : Type u} [Group G] [Finite G] (c : CentralizerSetup G)
    (hvan : ∀ n : ℕ, 5 ≤ n → cosetInvolution_b c.Hhat n = 0)
    {y : G} (hy : IsInvolution y) (hyH : y ∉ c.Hhat) :
    Nat.card {x : G // x ∈ invertedElements c.Hhat y} ≤ 4 := by
  classical
  by_contra hle
  let n : ℕ := Nat.card {x : G // x ∈ invertedElements c.Hhat y}
  have hge : 5 ≤ n := by omega
  have hb0 : cosetInvolution_b c.Hhat n = 0 := hvan n hge
  have hfib : Nat.card (cosetInvolution_fiber c.Hhat
      (cosetInvolution_proj c.Hhat y)) = n := by
    calc
      Nat.card (cosetInvolution_fiber c.Hhat
          (cosetInvolution_proj c.Hhat y)) =
          Nat.card (cosetFiber c y) :=
            (cosetFiber_card_eq_cosetInvolution_fiber c).symm
      _ = Nat.card {x : G // x ∈ invertedElements c.Hhat y} :=
            Nat.card_congr (cosetFiber_equiv_inverted c hy hyH)
      _ = n := by rfl
  have hyn : y ∈ firstCaseJ c n := by
    refine ⟨hy, hyH, ?_⟩
    rw [firstCase_coset_fiber_card_eq c hy]
    exact hfib
  have hnonempty : 0 < Nat.card {x : G // x ∈ firstCaseJ c n} :=
    Finite.card_pos_iff.mpr ⟨⟨y, hyn⟩⟩
  have hzero : Nat.card {x : G // x ∈ firstCaseJ c n} = 0 := by
    rw [firstCase_J_n_card c n, hb0]
    simp
  omega

/-- The local distribution over a non-base fibre, with the bound supplied
by the vanishing of the large fibres. -/
private theorem pairFiber_card_eq
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hklein : IsKleinFour (pCore 2 c.Hhat))
    (hvan : ∀ n : ℕ, 5 ≤ n → cosetInvolution_b c.Hhat n = 0)
    (ω : Nonbase c) :
    Nat.card (PairFiber c ω.1) =
      if Nat.card (Fiber c ω.1) = 2 then 2
      else if Nat.card (Fiber c ω.1) = 4 then 6 else 0 := by
  classical
  by_cases hc0 : Nat.card (Fiber c ω.1) = 0
  · let : Fintype (Fiber c ω.1) := Fintype.ofFinite _
    have : IsEmpty (Fiber c ω.1) :=
      Fintype.card_eq_zero_iff.mp (by simpa [Nat.card_eq_fintype_card] using hc0)
    have : IsEmpty (PairFiber c ω.1) := ⟨fun p => isEmptyElim p.1.1⟩
    rw [hc0]
    simp
  · have hne : Nonempty (Fiber c ω.1) :=
      Finite.card_pos_iff.mp (Nat.pos_of_ne_zero hc0)
    rcases hne with ⟨z⟩
    let y : G := (z.1 : G)
    have hy : IsInvolution y := z.1.2.1
    have hyH : y ∉ c.Hhat := z.1.2.2
    have hω : cosetInvolution_proj c.Hhat y = ω.1 := by
      simpa [y] using z.2
    let eF : Fiber c ω.1 ≃ cosetFiber c y := fiberEquiv c hy hyH ω.1 hω
    have hbound : Nat.card {x : G // x ∈ invertedElements c.Hhat y} ≤ 4 :=
      involution_fiber_bound_of_vanishing c hvan hy hyH
    have hlocal_y := firstCase_klein_coset_pair_card_eq
      hmin c hfirst hklein hy hyH hbound
    have hpair_card : Nat.card (PairFiber c ω.1) =
        Nat.card (cosetCommPair c y) := by
      let ePair : PairFiber c ω.1 ≃ cosetCommPair c y :=
        { toFun := fun p =>
            ⟨(eF p.1.1, eF p.1.2), ⟨by
              intro h
              apply p.2.1
              exact eF.injective h,
              by simpa [eF, fiberEquiv] using p.2.2⟩⟩
          invFun := fun p =>
            ⟨(eF.symm p.1.1, eF.symm p.1.2), ⟨by
              intro h
              apply p.2.1
              exact eF.symm.injective h,
              by simpa [eF, fiberEquiv] using p.2.2⟩⟩
          left_inv := by
            intro p
            apply Subtype.ext
            apply Prod.ext
            · apply Subtype.ext
              simp [eF, fiberEquiv]
            · apply Subtype.ext
              simp [eF, fiberEquiv]
          right_inv := by
            intro p
            apply Subtype.ext
            apply Prod.ext
            · apply Subtype.ext
              simp [eF, fiberEquiv]
            · apply Subtype.ext
              simp [eF, fiberEquiv] }
      exact Nat.card_congr ePair
    have hcard_eq : Nat.card (Fiber c ω.1) =
        Nat.card {x : G // x ∈ invertedElements c.Hhat y} := by
      calc
        Nat.card (Fiber c ω.1) = Nat.card (cosetFiber c y) := Nat.card_congr eF
        _ = Nat.card {x : G // x ∈ invertedElements c.Hhat y} :=
              Nat.card_congr (cosetFiber_equiv_inverted c hy hyH)
    calc
      Nat.card (PairFiber c ω.1) = Nat.card (cosetCommPair c y) := hpair_card
      _ = (if Nat.card {x : G // x ∈ invertedElements c.Hhat y} = 2 then 2
           else if Nat.card {x : G // x ∈ invertedElements c.Hhat y} = 4 then 6
           else 0) := hlocal_y
      _ = (if Nat.card (Fiber c ω.1) = 2 then 2
           else if Nat.card (Fiber c ω.1) = 4 then 6 else 0) := by
            rw [hcard_eq]

/-- The non-base fibre cardinals agree with the generic coset fibre
cardinals, hence the fibre-size subtype is exactly `bₙ`. -/
private lemma fiberCard_subtype_eq_coset_b
    {G : Type u} [Group G] [Finite G] (c : CentralizerSetup G) (n : ℕ) :
    Nat.card {ω : Nonbase c // Nat.card (Fiber c ω.1) = n} =
      cosetInvolution_b c.Hhat n := by
  classical
  let Ω : Type u := G ⧸ c.Hhat
  let π : G → Ω := cosetInvolution_proj c.Hhat
  let base : Ω := cosetInvolution_base c.Hhat
  have hcard (ω : Nonbase c) :
      Nat.card (Fiber c ω.1) = Nat.card (involutionFiber π ω.1) := by
    let f : Fiber c ω.1 → involutionFiber π ω.1 := fun z =>
      ⟨(z.1 : G), z.1.2.1, by
        exact z.2⟩
    let g : involutionFiber π ω.1 → Fiber c ω.1 := fun z =>
      ⟨⟨(z.1 : G), z.2.1, by
        intro hz
        apply ω.2
        have hbase : π (z.1 : G) = base := by
          change QuotientGroup.mk ((z.1 : G)⁻¹) = QuotientGroup.mk ((1 : G)⁻¹)
          apply (QuotientGroup.eq (s := c.Hhat)).mpr
          simpa using (c.Hhat.inv_mem hz)
        exact z.2.2.symm.trans hbase⟩, by
        change π (z.1 : G) = ω.1
        exact z.2.2⟩
    have hfg : Function.LeftInverse f g := by
      intro z
      apply Subtype.ext
      rfl
    have hgf : Function.RightInverse f g := by
      intro z
      apply Subtype.ext
      rfl
    have hfinj : Function.Injective f := by
      intro a b h
      have h1 : g (f a) = g (f b) := congrArg g h
      simpa [hgf] using h1
    have hfsurj : Function.Surjective f := by
      intro b
      exact ⟨g b, hfg b⟩
    exact Nat.card_congr (Equiv.ofBijective f ⟨hfinj, hfsurj⟩)
  let eSub : {ω : Nonbase c // Nat.card (Fiber c ω.1) = n} ≃
      {ω : Ω // ω ≠ base ∧ Nat.card (involutionFiber π ω) = n} :=
    { toFun := fun ω => ⟨ω.1.1, ω.1.2, by
        have hc := hcard ω.1
        rw [← hc]
        exact ω.2⟩
      invFun := fun ω => ⟨⟨ω.1, ω.2.1⟩, by
        have hc := hcard ⟨ω.1, ω.2.1⟩
        rw [hc]
        exact ω.2.2⟩
      left_inv := by intro ω; rfl
      right_inv := by intro ω; rfl }
  calc
    Nat.card {ω : Nonbase c // Nat.card (Fiber c ω.1) = n} =
        Nat.card {ω : Ω // ω ≠ base ∧ Nat.card (involutionFiber π ω) = n} :=
          Nat.card_congr eSub
    _ = cosetInvolution_b c.Hhat n := by
      rw [cosetInvolution_b_card]

/-- The sum of the local commuting-pair counts over the non-base cosets
is `2·b₂ + 6·b₄`. -/
private theorem sum_pairFiber_cards
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hklein : IsKleinFour (pCore 2 c.Hhat))
    (hvan : ∀ n : ℕ, 5 ≤ n → cosetInvolution_b c.Hhat n = 0) :
    Nat.card (Σ ω : Nonbase c, PairFiber c ω.1) =
      2 * cosetInvolution_b c.Hhat 2 + 6 * cosetInvolution_b c.Hhat 4 := by
  classical
  let : Fintype (Nonbase c) := Fintype.ofFinite _
  have hlocal : ∀ ω : Nonbase c, Nat.card (PairFiber c ω.1) =
      (if Nat.card (Fiber c ω.1) = 2 then 2 else 0) +
      (if Nat.card (Fiber c ω.1) = 4 then 6 else 0) := by
    intro ω
    have h := pairFiber_card_eq hmin c hfirst hklein hvan ω
    by_cases h2 : Nat.card (Fiber c ω.1) = 2 <;>
      by_cases h4 : Nat.card (Fiber c ω.1) = 4 <;> simp [h, h2, h4]
  calc
    Nat.card (Σ ω : Nonbase c, PairFiber c ω.1) =
        ∑ ω : Nonbase c, Nat.card (PairFiber c ω.1) := Nat.card_sigma
    _ = ∑ ω : Nonbase c,
          ((if Nat.card (Fiber c ω.1) = 2 then 2 else 0) +
           (if Nat.card (Fiber c ω.1) = 4 then 6 else 0)) := by
          apply Finset.sum_congr rfl
          intro ω _
          exact hlocal ω
    _ = (∑ ω : Nonbase c, if Nat.card (Fiber c ω.1) = 2 then 2 else 0) +
        (∑ ω : Nonbase c, if Nat.card (Fiber c ω.1) = 4 then 6 else 0) := by
          rw [Finset.sum_add_distrib]
    _ = 2 * Nat.card {ω : Nonbase c // Nat.card (Fiber c ω.1) = 2} +
        6 * Nat.card {ω : Nonbase c // Nat.card (Fiber c ω.1) = 4} := by
          have h2sum :
              (∑ ω : Nonbase c, if Nat.card (Fiber c ω.1) = 2 then 2 else 0) =
                2 * Nat.card {ω : Nonbase c // Nat.card (Fiber c ω.1) = 2} := by
            rw [Nat.card_eq_fintype_card]
            calc
              (∑ ω : Nonbase c, if Nat.card (Fiber c ω.1) = 2 then 2 else 0) =
                  2 * ∑ ω : Nonbase c,
                  if Nat.card (Fiber c ω.1) = 2 then 1 else 0 := by
                    rw [Finset.mul_sum]
                    apply Finset.sum_congr rfl
                    intro ω _
                    by_cases h : Nat.card (Fiber c ω.1) = 2 <;> simp [h]
              _ = 2 *
                  (Finset.univ.filter fun ω : Nonbase c =>
                    Nat.card (Fiber c ω.1) = 2).card := by
                    rw [Finset.sum_boole]
                    simp
              _ = 2 * Fintype.card {ω : Nonbase c //
                    Nat.card (Fiber c ω.1) = 2} := by
                    rw [Fintype.card_subtype]
          have h4sum :
              (∑ ω : Nonbase c, if Nat.card (Fiber c ω.1) = 4 then 6 else 0) =
                6 * Nat.card {ω : Nonbase c // Nat.card (Fiber c ω.1) = 4} := by
            rw [Nat.card_eq_fintype_card]
            calc
              (∑ ω : Nonbase c, if Nat.card (Fiber c ω.1) = 4 then 6 else 0) =
                  6 * ∑ ω : Nonbase c,
                  if Nat.card (Fiber c ω.1) = 4 then 1 else 0 := by
                    rw [Finset.mul_sum]
                    apply Finset.sum_congr rfl
                    intro ω _
                    by_cases h : Nat.card (Fiber c ω.1) = 4 <;> simp [h]
              _ = 6 *
                  (Finset.univ.filter fun ω : Nonbase c =>
                    Nat.card (Fiber c ω.1) = 4).card := by
                    rw [Finset.sum_boole]
                    simp
              _ = 6 * Fintype.card {ω : Nonbase c //
                    Nat.card (Fiber c ω.1) = 4} := by
                    rw [Fintype.card_subtype]
          rw [h2sum, h4sum]
    _ = 2 * cosetInvolution_b c.Hhat 2 + 6 * cosetInvolution_b c.Hhat 4 := by
          rw [fiberCard_subtype_eq_coset_b c 2, fiberCard_subtype_eq_coset_b c 4]

/-- Source identity (8): `3·b₄ + b₂ = 6·k²`, from the global commuting-pair
count `12·k²` and the local distribution `2·b₂ + 6·b₄`. -/
public theorem firstCase_klein_identity_eight
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hklein : IsKleinFour (pCore 2 c.Hhat))
    (K : Subgroup G) (b0 b1 b2 b3 b4 : ℕ)
    (hHcount : Nat.card {x : G // IsInvolution x ∧ x ∈ c.H} = 3 + 2 * Nat.card K)
    (hHhatcount : Nat.card {x : G // IsInvolution x ∧ x ∈ c.Hhat} = 3 + 6 * Nat.card K)
    (hJn : ∀ n : ℕ, n ≤ 4 →
      Nat.card {x : G // x ∈ firstCaseJ c n} =
        n * firstCaseBn b0 b1 b2 b3 b4 n)
    (h7 : ∀ (n : ℕ) (y : G) (X : Subgroup G),
      4 ≤ n → y ∈ firstCaseJ c n → X ≠ ⊥ → X ≤ c.Hhat →
      Nat.Coprime 2 (Nat.card X) →
      (∀ x : G, x ∈ X → x ∈ invertedElements c.Hhat y) →
      Even (Nat.card (Subgroup.centralizer (X : Set G))) →
      Even (Nat.card ((Subgroup.normalizer (X : Set G) ⊓ c.Hhat : Subgroup G))) →
      Nat.card c.U = Nat.card X ∧ Nat.card X = 3 ∧ n = 4 ∧
        (let D := c.Hhat ⊓ conjugateSubgroup c.Hhat y
         let N := D ⊓ (twoCoreOf c.Hhat ⊔ c.U)
         (N.subgroupOf D).index = 6)) :
    3 * b4 + b2 = 6 * (Nat.card K) ^ 2 := by
  classical
  have hvan : ∀ n : ℕ, 5 ≤ n → cosetInvolution_b c.Hhat n = 0 :=
    firstCase_klein_high_fiber_vanish_of_restrictionSeven hmin c hfirst hklein h7
  have hJ2card : Nat.card {x : G // x ∈ firstCaseJ c 2} =
      2 * cosetInvolution_b c.Hhat 2 := firstCase_J_n_card c 2
  have hJ2b : Nat.card {x : G // x ∈ firstCaseJ c 2} =
      2 * firstCaseBn b0 b1 b2 b3 b4 2 := by
    simpa using hJn 2 (by norm_num)
  have hb2' : 2 * cosetInvolution_b c.Hhat 2 = 2 * b2 := by
    rw [← hJ2card, hJ2b]
    rfl
  have hb2 : cosetInvolution_b c.Hhat 2 = b2 := by omega
  have hJ4card : Nat.card {x : G // x ∈ firstCaseJ c 4} =
      4 * cosetInvolution_b c.Hhat 4 := firstCase_J_n_card c 4
  have hJ4b : Nat.card {x : G // x ∈ firstCaseJ c 4} =
      4 * firstCaseBn b0 b1 b2 b3 b4 4 := by
    simpa using hJn 4 (by norm_num)
  have hb4' : 4 * cosetInvolution_b c.Hhat 4 = 4 * b4 := by
    rw [← hJ4card, hJ4b]
    rfl
  have hb4 : cosetInvolution_b c.Hhat 4 = b4 := by omega
  have htotal : Nat.card
      (Sigma fun s : {s : G // IsInvolution s ∧ s ∈ c.Hhat ∧
          s ∉ twoCoreOf c.Hhat} =>
        {z : G // IsInvolution z ∧ z ∉ c.Hhat ∧ Commute (s : G) z}) =
      12 * (Nat.card K) ^ 2 :=
    firstCase_klein_external_commuting_pair_card
      hmin c hfirst hklein hHcount hHhatcount
  have hsum : Nat.card (Σ ω : Nonbase c, PairFiber c ω.1) =
      2 * cosetInvolution_b c.Hhat 2 + 6 * cosetInvolution_b c.Hhat 4 :=
    sum_pairFiber_cards hmin c hfirst hklein hvan
  obtain ⟨eInc⟩ := firstCase_klein_commuting_pair_coset_incidence hmin c hklein
  have hEq : 12 * (Nat.card K) ^ 2 =
      2 * cosetInvolution_b c.Hhat 2 + 6 * cosetInvolution_b c.Hhat 4 := by
    calc
      12 * (Nat.card K) ^ 2 = Nat.card
          (Sigma fun s : {s : G // IsInvolution s ∧ s ∈ c.Hhat ∧
              s ∉ twoCoreOf c.Hhat} =>
            {z : G // IsInvolution z ∧ z ∉ c.Hhat ∧ Commute (s : G) z}) :=
            htotal.symm
      _ = Nat.card (Σ ω : Nonbase c, PairFiber c ω.1) := Nat.card_congr eInc
      _ = 2 * cosetInvolution_b c.Hhat 2 + 6 * cosetInvolution_b c.Hhat 4 := hsum
  have hEq' : 12 * (Nat.card K) ^ 2 = 2 * b2 + 6 * b4 := by
    rw [hb2, hb4] at hEq
    exact hEq
  omega

end CFSG.GorensteinWalter
