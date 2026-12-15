/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Suzuki/SylowThreeIncidence.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma22
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCountData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseTwoCoreKleinFour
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

/-!
# Sylow-3 incidence through `U`

The normalizer `Ĥ = N_G(U)` acts on the Sylow 3-subgroups of `G`.  This
module exposes the small incidence interface used by the odd-graph
reconstruction: the four Sylow 3-subgroups containing `U` form one
`Ĥ`-orbit, and the Sylow 3-subgroups lying inside `Ĥ` are exactly those
containing `U`.

The proofs are orbit--stabilizer calculations built on the count/fibre
modules; they deliberately do not import the Sylow-join recognition core.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- The orbit of a Sylow 3-subgroup `P` under the conjugation action of a
subgroup `K` has size `[K : K ∩ N_G(P)]`. -/
public theorem sylow3_orbit_card
    {G : Type u} [Group G] [Finite G]
    (K : Subgroup G) (P : Sylow 3 G) :
    Nat.card (MulAction.orbit (↥K) P) =
      ((K ⊓ Subgroup.normalizer (P : Set G) : Subgroup G).subgroupOf K).index := by
  classical
  have hcardOrbit : Nat.card (MulAction.orbit (↥K) P) =
      (MulAction.stabilizer (↥K) P).index := by
    calc
      Nat.card (MulAction.orbit (↥K) P) =
          Nat.card (↥K ⧸ MulAction.stabilizer (↥K) P) :=
            Nat.card_congr (MulAction.orbitEquivQuotientStabilizer (↥K) P)
      _ = (MulAction.stabilizer (↥K) P).index :=
            (MulAction.stabilizer (↥K) P).index_eq_card.symm
  rw [hcardOrbit]
  congr 1
  ext x
  rw [MulAction.mem_stabilizer_iff]
  rw [Subgroup.mem_subgroupOf]
  constructor
  · intro hx
    exact ⟨x.2, Sylow.smul_eq_iff_mem_normalizer.mp hx⟩
  · intro hx
    exact Sylow.smul_eq_iff_mem_normalizer.mpr hx.2

/-- A Sylow 3-subgroup containing `U` centralizes `U` (groups of order
`p²` are commutative). -/
private lemma sylow3_le_centralizer_U
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (d : FirstCaseCountData c)
    (P : Sylow 3 G) (hPU : c.U ≤ (P : Subgroup G)) :
    (P : Subgroup G) ≤ Subgroup.centralizer (c.U : Set G) := by
  intro p hp
  rw [Subgroup.mem_centralizer_iff]
  intro u hu
  have hP9' : Nat.card P = 3 ^ 2 := by
    simpa using firstCase_sylow3_card_nine c d P
  have : IsMulCommutative P :=
    IsPGroup.isMulCommutative_of_card_eq_prime_sq (p := 3) hP9'
  exact (congrArg Subtype.val
    (((IsPGroup.isMulCommutative_of_card_eq_prime_sq (p := 3) hP9').is_comm).comm
      ⟨p, hp⟩ ⟨u, hPU hu⟩)).symm

/-- A Sylow 3-subgroup containing `U` lies in `Ĥ = N_G(U)`. -/
private lemma sylow3_le_hhat
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c) (d : FirstCaseCountData c)
    (P : Sylow 3 G) (hPU : c.U ≤ (P : Subgroup G)) :
    (P : Subgroup G) ≤ c.Hhat := by
  have hPleC := sylow3_le_centralizer_U c d P hPU
  have hCleN : Subgroup.centralizer (c.U : Set G) ≤ Subgroup.normalizer (c.U : Set G) := by
    intro x hx
    rw [Subgroup.mem_normalizer_iff]
    intro u
    rw [Subgroup.mem_centralizer_iff] at hx
    constructor
    · intro hu
      have hxu : x * u * x⁻¹ = u := by
        have hc := hx u hu
        calc
          x * u * x⁻¹ = u * x * x⁻¹ := by rw [hc]
          _ = u := by group
      simpa [hxu] using hu
    · intro hu
      have hxuv : x * (x * u * x⁻¹) = (x * u * x⁻¹) * x := (hx (x * u * x⁻¹) hu).symm
      have hxv' : (x * u * x⁻¹) * x⁻¹ = x⁻¹ * (x * u * x⁻¹) := by
        calc
          (x * u * x⁻¹) * x⁻¹ = x⁻¹ * (x * (x * u * x⁻¹)) * x⁻¹ := by group
          _ = x⁻¹ * ((x * u * x⁻¹) * x) * x⁻¹ := by rw [hxuv]
          _ = x⁻¹ * (x * u * x⁻¹) := by group
      have hxv : x⁻¹ * (x * u * x⁻¹) = (x * u * x⁻¹) * x⁻¹ := hxv'.symm
      have h_eq : u = x * u * x⁻¹ := by
        calc
          u = x⁻¹ * (x * u * x⁻¹) * x := by group
          _ = (x * u * x⁻¹) * x⁻¹ * x := by rw [hxv]
          _ = x * u * x⁻¹ := by group
      rw [h_eq]
      exact hu
  have hklein : IsKleinFour (pCore 2 c.Hhat) := firstCase_twoCore_isKleinFour hmin c hfirst
  have hVK : IsKleinFour (twoCoreOf c.Hhat) := firstCase_klein_V_klein c hklein
  have hO2 : twoCoreOf c.Hhat ≠ ⊥ := by
    intro hbot
    have hcard : Nat.card (twoCoreOf c.Hhat) = 1 := by rw [hbot]; simp
    have hfour : Nat.card (twoCoreOf c.Hhat) = 4 := hVK.card_four
    omega
  have hUne : c.U ≠ ⊥ := (lemma_2_2 hmin c).2
  have hNorm : Subgroup.normalizer (c.U : Set G) = c.Hhat :=
    theorem26_normalizer_U_eq_Hhat hmin c hO2 hUne
  exact hPleC.trans (hCleN.trans (le_of_eq hNorm))

/-- `|Ĥ| = 72` from `[G : Ĥ] = 35` and `|G| = 2520`. -/
private lemma hhat_card
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (d : FirstCaseCountData c) :
    Nat.card (↥c.Hhat) = 72 := by
  rcases firstCase_index_card_of_countData c d with ⟨hHidx, hGcard⟩
  have hm := c.Hhat.index_mul_card
  rw [hHidx, hGcard] at hm
  have hm' : 35 * Nat.card (↥c.Hhat) = 35 * 72 := by
    rw [hm]
    norm_num
  exact Nat.eq_of_mul_eq_mul_left (by norm_num : 0 < 35) (by
    exact hm')

/-- If a subgroup `H` contains a Sylow 3-subgroup `P`, then the number of
Sylow 3-subgroups of `H` is the relative index `[N_G(P) : N_G(P) ∩ H]`. -/
private lemma sylow3_count_eq_relIndex
    {G : Type u} [Group G] [Finite G]
    (H : Subgroup G)
    (P : Sylow 3 G) (hPleH : (P : Subgroup G) ≤ H) :
    Nat.card (Sylow 3 (↥H)) =
      (Subgroup.normalizer (((P : Subgroup G) : Set G))).relIndex H := by
  classical
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  let Q : Sylow 3 (↥H) := P.subtype hPleH
  have hQ : (Q : Subgroup (↥H)) = (P : Subgroup G).subgroupOf H := by
    exact Sylow.coe_subtype P hPleH
  have hQset : (Q : Set (↥H)) = (((P : Subgroup G).subgroupOf H) : Set (↥H)) := by
    exact congrArg (fun S : Subgroup (↥H) => (S : Set (↥H))) hQ
  have hnorm : Subgroup.normalizer (Q : Set (↥H)) =
      (Subgroup.normalizer (((P : Subgroup G) : Set G))).subgroupOf H := by
    ext x
    rw [Subgroup.mem_subgroupOf]
    rw [hQset]
    rw [Subgroup.mem_normalizer_iff]
    have hmemP : (x : G) ∈ Subgroup.normalizer (((P : Subgroup G) : Set G)) ↔
        ∀ g : G, g ∈ (P : Subgroup G) ↔ (x : G) * g * (x : G)⁻¹ ∈ (P : Subgroup G) :=
      Subgroup.mem_normalizer_iff
    rw [hmemP]
    constructor
    · intro hx g
      constructor
      · intro hgP
        have hx' := hx (⟨g, hPleH hgP⟩ : ↥H)
        have hleft : (⟨g, hPleH hgP⟩ : ↥H) ∈ (P : Subgroup G).subgroupOf H := by
          rw [Subgroup.mem_subgroupOf]
          exact hgP
        have hz : x * (⟨g, hPleH hgP⟩ : ↥H) * x⁻¹ ∈ (P : Subgroup G).subgroupOf H :=
          hx'.mp hleft
        rw [Subgroup.mem_subgroupOf] at hz
        change (x : G) * g * (x : G)⁻¹ ∈ P
        exact hz
      · intro hg'
        have hgH : g ∈ H := by
          have hxmem : (x : G) ∈ H := x.2
          have hxg : (x : G) * g * (x : G)⁻¹ ∈ H := hPleH hg'
          have hg_eq : g = (x : G)⁻¹ * ((x : G) * g * (x : G)⁻¹) * (x : G) := by
            group
          rw [hg_eq]
          exact H.mul_mem (H.mul_mem (H.inv_mem hxmem) hxg) x.2
        have hx' := hx (⟨g, hgH⟩ : ↥H)
        have hright : x * (⟨g, hgH⟩ : ↥H) * x⁻¹ ∈ (P : Subgroup G).subgroupOf H := by
          rw [Subgroup.mem_subgroupOf]
          change (x : G) * g * (x : G)⁻¹ ∈ P
          exact hg'
        have hz : (⟨g, hgH⟩ : ↥H) ∈ (P : Subgroup G).subgroupOf H := hx'.mpr hright
        rw [Subgroup.mem_subgroupOf] at hz
        exact hz
    · intro hxR h
      constructor
      · intro hh
        rw [Subgroup.mem_subgroupOf] at hh ⊢
        simpa using ((hxR (h : G)).mp hh)
      · intro hh
        rw [Subgroup.mem_subgroupOf] at hh ⊢
        simpa using ((hxR (h : G)).mpr hh)
  have hcard := Q.card_eq_index_normalizer
  rw [hnorm] at hcard
  change Nat.card (Sylow 3 (↥H)) =
    (Subgroup.normalizer (((P : Subgroup G) : Set G))).relIndex H
  exact hcard

/-- For a Sylow 3-subgroup `P` containing `U`, the intersection
`N_G(P) ∩ Ĥ` has order 18: `n₃(Ĥ) = [Ĥ : N_G(P) ∩ Ĥ] = 4`, because `Ĥ`
contains exactly the four Sylow 3-subgroups of `G` that contain `U`. -/
public theorem firstCase_normalizer_sylow3_inter_hhat_card
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c) (d : FirstCaseCountData c)
    (P : Sylow 3 G) (hPU : c.U ≤ (P : Subgroup G)) :
    Nat.card ↥((Subgroup.normalizer (P : Set G)) ⊓ c.Hhat) = 18 := by
  classical
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  let N : Subgroup G := Subgroup.normalizer (P : Set G)
  have hPleH : (P : Subgroup G) ≤ c.Hhat := sylow3_le_hhat hmin c hfirst d P hPU
  have hn3 := sylow3_count_eq_relIndex c.Hhat P hPleH
  have hPrel : (P : Subgroup G).relIndex c.Hhat = 8 := by
    have hsub : ((P : Subgroup G).subgroupOf c.Hhat).index = 8 := by
      have hcardPsub : Nat.card ↥((P : Subgroup G).subgroupOf c.Hhat) = 9 := by
        exact (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPleH).toEquiv).trans
          (firstCase_sylow3_card_nine c d P)
      have hm := ((P : Subgroup G).subgroupOf c.Hhat).index_mul_card
      rw [hcardPsub, hhat_card c d] at hm
      exact Nat.eq_of_mul_eq_mul_left (by norm_num : 0 < 9) (by
        rw [mul_comm 9 ((P : Subgroup G).subgroupOf c.Hhat).index]
        rw [hm])
    change (P : Subgroup G).relIndex c.Hhat = 8
    exact hsub
  have hrelDvd : N.relIndex c.Hhat ∣ 8 := by
    have hdvd := Subgroup.relIndex_dvd_of_le_left (H := (P : Subgroup G)) (K := N) (L := c.Hhat)
      ((P : Subgroup G).le_normalizer)
    rwa [hPrel] at hdvd
  have hn3ge4 : 4 ≤ Nat.card (Sylow 3 (↥c.Hhat)) := by
    let f : {Q : Sylow 3 G // c.U ≤ (Q : Subgroup G)} → Sylow 3 (↥c.Hhat) := fun Q =>
      Q.1.subtype (sylow3_le_hhat hmin c hfirst d Q.1 Q.2)
    have hf_inj : Function.Injective f := by
      intro Q R h
      apply Subtype.ext
      have hsub : (f Q : Subgroup (↥c.Hhat)) = (f R : Subgroup (↥c.Hhat)) :=
        congrArg (fun S : Sylow 3 (↥c.Hhat) => (S : Subgroup (↥c.Hhat))) h
      exact Sylow.subtype_injective (P := Q.1) (Q := R.1) (N := c.Hhat)
        (Sylow.ext hsub)
    have hle := Nat.card_le_card_of_injective f hf_inj
    have hfiber : Nat.card {Q : Sylow 3 G // c.U ≤ (Q : Subgroup G)} = 4 := by
      have hconj : conjugateSubgroup c.U (1 : G) = c.U := by
        rw [conjugateSubgroup]
        have h1 : (MulAut.conj (1 : G)).toMonoidHom = MonoidHom.id G := by
          ext x
          simp
        rw [h1]
        exact Subgroup.map_id c.U
      simpa [hconj] using (firstCase_UConjugates_fiber_card hmin c hfirst d (1 : G))
    omega
  have hn3mod : Nat.card (Sylow 3 (↥c.Hhat)) % 3 = 1 := by
    have hm := (card_sylow_modEq_one 3 (↥c.Hhat) : Nat.card (Sylow 3 (↥c.Hhat)) ≡ 1 [MOD 3])
    change Nat.card (Sylow 3 (↥c.Hhat)) % 3 = 1 % 3 at hm
    norm_num at hm
    exact hm
  have hn3val : Nat.card (Sylow 3 (↥c.Hhat)) = 4 := by
    have hn3dvd : Nat.card (Sylow 3 (↥c.Hhat)) ∣ 8 := by
      rw [hn3]
      simpa [N] using hrelDvd
    rcases hn3dvd with ⟨m, hm⟩
    have hmle : m ≤ 8 := by
      rw [mul_comm] at hm
      exact Nat.le_of_dvd (by norm_num : 0 < 8) ⟨Nat.card (Sylow 3 (↥c.Hhat)), hm⟩
    interval_cases m <;> try omega
  have hrel4 : N.relIndex c.Hhat = 4 := by
    exact hn3.symm.trans hn3val
  let Nsub : Subgroup (↥c.Hhat) := N.subgroupOf c.Hhat
  have hNsubcard : Nat.card ↥Nsub = Nat.card ↥(N ⊓ c.Hhat) := by
    apply Nat.card_congr
    exact {
      toFun := fun x => ⟨(x.1 : G), ⟨x.2, x.1.2⟩⟩
      invFun := fun y => ⟨⟨(y : G), y.2.2⟩, y.2.1⟩
      left_inv := by
        intro x
        apply Subtype.ext
        rfl
      right_inv := by
        intro y
        apply Subtype.ext
        rfl }
  have hm := Nsub.index_mul_card
  change N.relIndex c.Hhat * Nat.card ↥Nsub = Nat.card (↥c.Hhat) at hm
  rw [hrel4, hNsubcard, hhat_card c d] at hm
  norm_num at hm
  have hm' : 4 * Nat.card {x : G // x ∈ N ∧ x ∈ c.Hhat} = 4 * 18 := by
    rw [hm]
  exact Nat.eq_of_mul_eq_mul_left (by norm_num : 0 < 4) (by
    exact hm')

/-- `Ĥ` acts transitively on the four Sylow 3-subgroups containing `U`. -/
public theorem firstCase_hhat_sylow3_orbit_card
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c) (d : FirstCaseCountData c)
    (P : Sylow 3 G) (hPU : c.U ≤ (P : Subgroup G)) :
    Nat.card (MulAction.orbit (↥c.Hhat) P) = 4 := by
  classical
  let NP : Subgroup G := Subgroup.normalizer (P : Set G)
  let D : Subgroup G := c.Hhat ⊓ NP
  have hOrbit : Nat.card (MulAction.orbit (↥c.Hhat) P) =
      (D.subgroupOf c.Hhat).index := by
    simpa [D, NP] using sylow3_orbit_card c.Hhat P
  have hDcard : Nat.card ↥D = 18 := by
    simpa [D, NP, inf_comm] using firstCase_normalizer_sylow3_inter_hhat_card
      hmin c hfirst d P hPU
  have hDsubcard : Nat.card ↥(D.subgroupOf c.Hhat) = 18 := by
    exact (Nat.card_congr
      (Subgroup.subgroupOfEquivOfLe (inf_le_left : D ≤ c.Hhat)).toEquiv).trans hDcard
  have hHhatcard : Nat.card ↥c.Hhat = 72 := hhat_card c d
  have hmul := (D.subgroupOf c.Hhat).index_mul_card
  change (D.subgroupOf c.Hhat).index *
      Nat.card ↥(D.subgroupOf c.Hhat) = Nat.card ↥c.Hhat at hmul
  rw [hDsubcard, hHhatcard] at hmul
  rw [hOrbit]
  omega

/-- A Sylow 3-subgroup lies in the `Ĥ`-orbit of `P` exactly when it
contains `U`. -/
public theorem firstCase_hhat_sylow3_orbit_eq_containing
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c) (d : FirstCaseCountData c)
    (P : Sylow 3 G) (hPU : c.U ≤ (P : Subgroup G)) :
    ∀ Q : Sylow 3 G,
      Q ∈ MulAction.orbit (↥c.Hhat) P ↔ c.U ≤ (Q : Subgroup G) := by
  classical
  let NP : Subgroup G := Subgroup.normalizer (P : Set G)
  have hPH : (P : Subgroup G) ≤ c.Hhat := sylow3_le_hhat hmin c hfirst d P hPU
  have hNormU : Subgroup.normalizer (c.U : Set G) = c.Hhat := by
    have hklein : IsKleinFour (pCore 2 c.Hhat) :=
      firstCase_twoCore_isKleinFour hmin c hfirst
    have hO2 : twoCoreOf c.Hhat ≠ ⊥ := by
      intro hbot
      have hcard : Nat.card (twoCoreOf c.Hhat) = 1 := by rw [hbot]; simp
      have hfour : Nat.card (twoCoreOf c.Hhat) = 4 :=
        (firstCase_klein_V_klein c hklein).card_four
      omega
    exact theorem26_normalizer_U_eq_Hhat hmin c hO2 (lemma_2_2 hmin c).2
  intro Q
  constructor
  · intro hQ
    rcases hQ with ⟨h, rfl⟩
    change c.U ≤ (h • P : Sylow 3 G)
    intro u hu
    have hh : (h : G) ∈ c.Hhat := h.2
    have hhn : (h : G) ∈ Subgroup.normalizer (c.U : Set G) := by
      rw [hNormU]
      exact hh
    change u ∈ conjugateSubgroup (P : Subgroup G) (h : G)
    refine Subgroup.mem_map.mpr ⟨(h : G)⁻¹ * u * (h : G), ?_, ?_⟩
    · have hni : (h : G)⁻¹ ∈ Subgroup.normalizer (c.U : Set G) :=
        (Subgroup.normalizer (c.U : Set G)).inv_mem hhn
      have hu' := (Subgroup.mem_normalizer_iff.mp hni u).1 hu
      simpa using (hPU hu')
    · simp [MulAut.conj_apply]
      group
  · intro hQ
    have hQH : (Q : Subgroup G) ≤ c.Hhat := sylow3_le_hhat hmin c hfirst d Q hQ
    let P' : Sylow 3 (↥c.Hhat) := P.subtype hPH
    let Q' : Sylow 3 (↥c.Hhat) := Q.subtype hQH
    obtain ⟨h, hh⟩ := MulAction.exists_smul_eq (↥c.Hhat) P' Q'
    refine ⟨h, ?_⟩
    have hh' := congrArg (fun R : Sylow 3 (↥c.Hhat) =>
      (R : Subgroup (↥c.Hhat))) hh
    rw [Sylow.smul_subtype hPH h] at hh'
    rw [Sylow.coe_subtype] at hh'
    have hle : (((h : G) • P : Sylow 3 G) : Subgroup G) ≤ c.Hhat := by
      intro x hx
      rcases Subgroup.mem_map.mp hx with ⟨p, hp, rfl⟩
      exact c.Hhat.mul_mem (c.Hhat.mul_mem h.2 (hPH hp)) (c.Hhat.inv_mem h.2)
    have hinf : (((h : G) • P : Sylow 3 G) : Subgroup G) ⊓ c.Hhat =
        (Q : Subgroup G) ⊓ c.Hhat := by
      exact Subgroup.subgroupOf_inj.mp hh'
    apply Sylow.ext
    apply le_antisymm
    · intro x hx
      have hx' : x ∈ (((h : G) • P : Sylow 3 G) : Subgroup G) ⊓ c.Hhat :=
        ⟨hx, hle hx⟩
      rw [hinf] at hx'
      exact hx'.1
    · intro x hx
      have hx' : x ∈ (Q : Subgroup G) ⊓ c.Hhat := ⟨hx, hQH hx⟩
      rw [← hinf] at hx'
      exact hx'.1

/-- There are exactly four Sylow 3-subgroups containing `U`. -/
public theorem firstCase_sylow3_containing_U_card
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c) (d : FirstCaseCountData c)
    (P : Sylow 3 G) (hPU : c.U ≤ (P : Subgroup G)) :
    Nat.card {Q : Sylow 3 G // c.U ≤ (Q : Subgroup G)} = 4 := by
  classical
  let Ω := {Q : Sylow 3 G // c.U ≤ (Q : Subgroup G)}
  let O := MulAction.orbit (↥c.Hhat) P
  let e : Ω ≃ O :=
    { toFun := fun Q => ⟨Q.1, by
        rw [firstCase_hhat_sylow3_orbit_eq_containing hmin c hfirst d P hPU]
        exact Q.2⟩
      invFun := fun Q => ⟨Q.1, by
        exact (firstCase_hhat_sylow3_orbit_eq_containing hmin c hfirst d P hPU Q.1).mp Q.2⟩
      left_inv := by intro Q; rfl
      right_inv := by intro Q; rfl }
  calc
    Nat.card Ω = Nat.card O := Nat.card_congr e
    _ = 4 := firstCase_hhat_sylow3_orbit_card hmin c hfirst d P hPU

/-- A Sylow 3-subgroup of `Ĥ` is exactly one of the four subgroups through
`U`. -/
public theorem firstCase_sylow3_le_hhat_iff_contains_U
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c) (d : FirstCaseCountData c)
    (P : Sylow 3 G) (hPU : c.U ≤ (P : Subgroup G))
    (Q : Sylow 3 G) :
    (Q : Subgroup G) ≤ c.Hhat ↔ c.U ≤ (Q : Subgroup G) := by
  constructor
  · intro hQH
    have hPH : (P : Subgroup G) ≤ c.Hhat :=
      sylow3_le_hhat hmin c hfirst d P hPU
    let P' : Sylow 3 (↥c.Hhat) := P.subtype hPH
    let Q' : Sylow 3 (↥c.Hhat) := Q.subtype hQH
    obtain ⟨h, hh⟩ := MulAction.exists_smul_eq (↥c.Hhat) P' Q'
    have hh' := congrArg (fun R : Sylow 3 (↥c.Hhat) =>
      (R : Subgroup (↥c.Hhat))) hh
    rw [Sylow.smul_subtype hPH h] at hh'
    rw [Sylow.coe_subtype] at hh'
    have hle : (((h : G) • P : Sylow 3 G) : Subgroup G) ≤ c.Hhat := by
      intro x hx
      rcases Subgroup.mem_map.mp hx with ⟨p, hp, rfl⟩
      exact c.Hhat.mul_mem (c.Hhat.mul_mem h.2 (hPH hp)) (c.Hhat.inv_mem h.2)
    have hinf : (((h : G) • P : Sylow 3 G) : Subgroup G) ⊓ c.Hhat =
        (Q : Subgroup G) ⊓ c.Hhat := by
      exact Subgroup.subgroupOf_inj.mp hh'
    have hPQ : (h : G) • P = Q := by
      apply Sylow.ext
      apply le_antisymm
      · intro x hx
        have hx' : x ∈ (((h : G) • P : Sylow 3 G) : Subgroup G) ⊓ c.Hhat :=
          ⟨hx, hle hx⟩
        rw [hinf] at hx'
        exact hx'.1
      · intro x hx
        have hx' : x ∈ (Q : Subgroup G) ⊓ c.Hhat := ⟨hx, hQH hx⟩
        rw [← hinf] at hx'
        exact hx'.1
    exact (firstCase_hhat_sylow3_orbit_eq_containing hmin c hfirst d P hPU Q).mp
      ⟨h, hPQ⟩
  · exact sylow3_le_hhat hmin c hfirst d Q

end CFSG.GorensteinWalter
