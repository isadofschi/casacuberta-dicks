/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Suzuki/OddGraphEdgeStar.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCountData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseDihedralThreeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphDistance
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphGlobal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphIntersection
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphSpectrum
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
public import Mathlib.Algebra.Polynomial.AlgebraMap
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
public import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Combinatorics.SimpleGraph.LapMatrix
public import Mathlib.Combinatorics.SimpleGraph.Maps
public import Mathlib.Combinatorics.SimpleGraph.Walk.Maps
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

/-!
# Intrinsic edge stars in the Suzuki commuting graph

Every edge determines a fifteen-vertex coclique: the three remaining
neighbours at each endpoint together with the nine vertices at distance three
from both endpoints.  The spectral equality case shows that this coclique is
the unique fifteen-point independent set avoiding both endpoints.
-/

namespace CFSG.GorensteinWalter

universe u

noncomputable section

@[expose] public def commutingGraphEdgeWing
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    Set (UConjugates c) :=
  {X | (commutingGraph c).Adj A X ∧ X ≠ B}

@[expose] public def commutingGraphEdgeCenter
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    Set (UConjugates c) :=
  {X | commutingGraphDistThree c A X ∧ commutingGraphDistThree c B X}

@[expose] public def commutingGraphEdgeStar
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    Set (UConjugates c) :=
  commutingGraphEdgeWing c A B ∪ commutingGraphEdgeWing c B A ∪ commutingGraphEdgeCenter c A B

private def edgeThreeTwoCell
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    Set (UConjugates c) :=
  {X | commutingGraphDistThree c A X ∧ commutingGraphDistTwo c B X}

private theorem commutingGraphEdgeWing_distTwo_other
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B X : UConjugates c}
    (hAB : (commutingGraph c).Adj A B)
    (hX : X ∈ commutingGraphEdgeWing c A B) :
    commutingGraphDistTwo c B X := by
  refine ⟨hX.2.symm, ?_, ?_⟩
  · exact firstCase_commutingGraph_triangle_free
      hmin c hfirst d hAB hX.1
  · exact ⟨A, hAB.symm, hX.1⟩

public theorem firstCase_no_distTwo_both_edge_endpoints
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B X : UConjugates c}
    (hAB : (commutingGraph c).Adj A B)
    (hAX : commutingGraphDistTwo c A X)
    (hBX : commutingGraphDistTwo c B X) : False := by
  obtain ⟨Q, hBQ, hQX⟩ := hBX.2.2
  have hQA : Q ≠ A := by
    intro hQA
    apply hAX.2.1
    simpa only [hQA] using hQX
  have hAQ : ¬ (commutingGraph c).Adj A Q :=
    firstCase_commutingGraph_triangle_free
      hmin c hfirst d hAB.symm hBQ
  have hQdist : commutingGraphDistTwo c A Q :=
    ⟨hQA.symm, hAQ, ⟨B, hAB, hBQ⟩⟩
  exact firstCase_distTwo_not_adjacent
    hmin c hfirst d hQdist hAX hQX

public theorem firstCase_edgeWing_ncard_three
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B : UConjugates c}
    (hAB : (commutingGraph c).Adj A B) :
    (commutingGraphEdgeWing c A B).ncard = 3 := by
  let N : Set (UConjugates c) := {X | (commutingGraph c).Adj A X}
  have hN : N.ncard = 4 := by
    change Nat.card {X : UConjugates c // (commutingGraph c).Adj A X} = 4
    exact firstCase_commutingGraph_degree_four hmin c hfirst d A
  have hmem : B ∈ N := hAB
  have hEq : commutingGraphEdgeWing c A B = N \ {B} := by
    ext X
    simp only [commutingGraphEdgeWing, N, Set.mem_ofPred_eq, Set.mem_sdiff,
      Set.mem_singleton_iff]
  rw [hEq, Set.ncard_sdiff_singleton_of_mem hmem, hN]

private theorem edgeThreeTwoCell_ncard_nine
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B : UConjugates c}
    (hAB : (commutingGraph c).Adj A B) :
    (edgeThreeTwoCell c A B).ncard = 9 := by
  let L : Set (UConjugates c) :=
    {X | commutingGraphDistTwo c B X}
  have hpartition : L = commutingGraphEdgeWing c A B ∪ edgeThreeTwoCell c A B := by
    ext X
    constructor
    · intro hBX
      by_cases hAX : (commutingGraph c).Adj A X
      · exact Or.inl ⟨hAX, hBX.1.symm⟩
      · right
        refine ⟨⟨?_, hAX, ?_⟩, hBX⟩
        · intro hAXeq
          apply hBX.2.1
          simpa only [hAXeq] using hAB.symm
        · intro hcommon
          exact firstCase_no_distTwo_both_edge_endpoints hmin c hfirst d hAB
            ⟨by
              intro hAXeq
              apply hBX.2.1
              simpa only [hAXeq] using hAB.symm,
             hAX, hcommon⟩ hBX
    · rintro (hwing | hcell)
      · exact commutingGraphEdgeWing_distTwo_other hmin c hfirst d hAB hwing
      · exact hcell.2
  have hdisjoint : Disjoint (commutingGraphEdgeWing c A B) (edgeThreeTwoCell c A B) := by
    refine Set.disjoint_left.2 ?_
    intro X hwing hcell
    exact hcell.1.2.1 hwing.1
  have hL : L.ncard = 12 := by
    change Nat.card {X : UConjugates c // commutingGraphDistTwo c B X} = 12
    exact firstCase_distTwo_layer_card hmin c hfirst d B
  rw [hpartition, Set.ncard_union_eq hdisjoint,
    firstCase_edgeWing_ncard_three hmin c hfirst d hAB] at hL
  omega

public theorem firstCase_edgeCenter_ncard_nine
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B : UConjugates c}
    (hAB : (commutingGraph c).Adj A B) :
    (commutingGraphEdgeCenter c A B).ncard = 9 := by
  let T : Set (UConjugates c) :=
    {X | commutingGraphDistThree c A X}
  have hpartition :
      T = edgeThreeTwoCell c A B ∪ commutingGraphEdgeCenter c A B := by
    ext X
    constructor
    · intro hAX
      by_cases hcommon : commutingGraphHasCommonNeighbor c B X
      · left
        refine ⟨hAX, ?_⟩
        refine ⟨?_, ?_, hcommon⟩
        · intro hBXeq
          apply hAX.2.1
          simpa only [hBXeq] using hAB
        · intro hBX
          exact hAX.2.2 ⟨B, hAB, hBX⟩
      · right
        refine ⟨hAX, ?_⟩
        refine ⟨?_, ?_, hcommon⟩
        · intro hBXeq
          apply hAX.2.1
          simpa only [hBXeq] using hAB
        · intro hBX
          exact hAX.2.2 ⟨B, hAB, hBX⟩
    · rintro (hcell | hcenter)
      · exact hcell.1
      · exact hcenter.1
  have hdisjoint :
      Disjoint (edgeThreeTwoCell c A B) (commutingGraphEdgeCenter c A B) := by
    refine Set.disjoint_left.2 ?_
    intro X hcell hcenter
    exact hcenter.2.2.2 hcell.2.2.2
  have hT : T.ncard = 18 := by
    change Nat.card {X : UConjugates c // commutingGraphDistThree c A X} = 18
    exact firstCase_distThree_layer_card hmin c hfirst d A
  rw [hpartition, Set.ncard_union_eq hdisjoint,
    edgeThreeTwoCell_ncard_nine hmin c hfirst d hAB] at hT
  omega

public theorem firstCase_edgeStar_ncard_fifteen
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B : UConjugates c}
    (hAB : (commutingGraph c).Adj A B) :
    (commutingGraphEdgeStar c A B).ncard = 15 := by
  have hLR : Disjoint (commutingGraphEdgeWing c A B) (commutingGraphEdgeWing c B A) := by
    refine Set.disjoint_left.2 ?_
    intro X hL hR
    exact (firstCase_commutingGraph_triangle_free
      hmin c hfirst d hAB hL.1) hR.1
  have hLRC :
      Disjoint (commutingGraphEdgeWing c A B ∪ commutingGraphEdgeWing c B A) (commutingGraphEdgeCenter c A B) := by
    refine Set.disjoint_left.2 ?_
    intro X hW hC
    rcases hW with hL | hR
    · exact hC.1.2.1 hL.1
    · exact hC.2.2.1 hR.1
  rw [commutingGraphEdgeStar, Set.ncard_union_eq hLRC, Set.ncard_union_eq hLR,
    firstCase_edgeWing_ncard_three hmin c hfirst d hAB,
    firstCase_edgeWing_ncard_three hmin c hfirst d hAB.symm,
    firstCase_edgeCenter_ncard_nine hmin c hfirst d hAB]

private def distTwoNeighbors
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A X : UConjugates c) :
    Set (UConjugates c) :=
  {Y | commutingGraphDistTwo c A Y ∧ (commutingGraph c).Adj X Y}

private theorem distTwoNeighbors_ncard_two
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A X : UConjugates c}
    (hX : commutingGraphDistThree c A X) :
    (distTwoNeighbors c A X).ncard = 2 := by
  let e :
      {Y : {Y : UConjugates c // commutingGraphDistTwo c A Y} //
        (commutingGraph c).Adj X Y.1} ≃
      {Y : UConjugates c //
        commutingGraphDistTwo c A Y ∧ (commutingGraph c).Adj X Y} :=
    { toFun := fun Y => ⟨Y.1.1, ⟨Y.1.2, Y.2⟩⟩
      invFun := fun Y => ⟨⟨Y.1, Y.2.1⟩, Y.2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  calc
    (distTwoNeighbors c A X).ncard =
        Nat.card {Y : {Y : UConjugates c // commutingGraphDistTwo c A Y} //
          (commutingGraph c).Adj X Y.1} := by
      change Nat.card {Y : UConjugates c //
        commutingGraphDistTwo c A Y ∧ (commutingGraph c).Adj X Y} = _
      exact (Nat.card_congr e).symm
    _ = 2 := firstCase_distThree_distTwo_neighbors_card_two
      hmin c hfirst d A X hX

private theorem commutingGraphEdgeCenter_not_adjacent
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B X Y : UConjugates c}
    (hAB : (commutingGraph c).Adj A B)
    (hX : X ∈ commutingGraphEdgeCenter c A B)
    (hY : Y ∈ commutingGraphEdgeCenter c A B) :
    ¬ (commutingGraph c).Adj X Y := by
  intro hXY
  let DA := distTwoNeighbors c A X
  let DB := distTwoNeighbors c B X
  have hDADisjDB : Disjoint DA DB := by
    refine Set.disjoint_left.2 ?_
    intro Z hZA hZB
    exact firstCase_no_distTwo_both_edge_endpoints
      hmin c hfirst d hAB hZA.1 hZB.1
  have hYnotDA : Y ∉ DA := by
    intro hYA
    exact hY.1.2.2 hYA.1.2.2
  have hYnotDB : Y ∉ DB := by
    intro hYB
    exact hY.2.2.2 hYB.1.2.2
  have hUnionDisjY : Disjoint (DA ∪ DB) ({Y} : Set (UConjugates c)) := by
    refine Set.disjoint_left.2 ?_
    intro Z hZ hZY
    have hZYeq : Z = Y := by simpa only [Set.mem_singleton_iff] using hZY
    subst Z
    rcases hZ with hYA | hYB
    · exact hYnotDA hYA
    · exact hYnotDB hYB
  have hDA : DA.ncard = 2 :=
    distTwoNeighbors_ncard_two hmin c hfirst d hX.1
  have hDB : DB.ncard = 2 :=
    distTwoNeighbors_ncard_two hmin c hfirst d hX.2
  have hlarge : ((DA ∪ DB) ∪ ({Y} : Set (UConjugates c))).ncard = 5 := by
    rw [Set.ncard_union_eq hUnionDisjY, Set.ncard_union_eq hDADisjDB,
      hDA, hDB, Set.ncard_singleton]
  let N : Set (UConjugates c) := {Z | (commutingGraph c).Adj X Z}
  have hsubset : (DA ∪ DB) ∪ ({Y} : Set (UConjugates c)) ⊆ N := by
    intro Z hZ
    rcases hZ with (hZA | hZB) | hZY
    · exact hZA.2
    · exact hZB.2
    · have hZYeq : Z = Y := by
        simpa only [Set.mem_singleton_iff] using hZY
      subst Z
      exact hXY
  have hN : N.ncard = 4 := by
    change Nat.card {Z : UConjugates c // (commutingGraph c).Adj X Z} = 4
    exact firstCase_commutingGraph_degree_four hmin c hfirst d X
  have hle := Set.ncard_le_ncard hsubset
  rw [hlarge, hN] at hle
  omega

private theorem commutingGraphEdgeWings_not_adjacent
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B X Y : UConjugates c}
    (hAB : (commutingGraph c).Adj A B)
    (hX : X ∈ commutingGraphEdgeWing c A B)
    (hY : Y ∈ commutingGraphEdgeWing c B A) :
    ¬ (commutingGraph c).Adj X Y := by
  intro hXY
  have hEq : A = Y :=
    firstCase_commutingGraph_commonNeighbor_unique
      hmin c hfirst d hX.2.symm hAB.symm hX.1 hY.1 hXY.symm
  exact hY.2 hEq.symm

private theorem commutingGraphEdgeWing_center_not_adjacent
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G)
    {A B X Y : UConjugates c}
    (hX : X ∈ commutingGraphEdgeWing c A B)
    (hY : Y ∈ commutingGraphEdgeCenter c A B) :
    ¬ (commutingGraph c).Adj X Y := by
  intro hXY
  exact hY.1.2.2 ⟨X, hX.1, hXY⟩

public theorem firstCase_edgeStar_isIndepSet
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B : UConjugates c}
    (hAB : (commutingGraph c).Adj A B) :
    (commutingGraph c).IsIndepSet (commutingGraphEdgeStar c A B) := by
  intro X hXS Y hYS _
  change X ∈ commutingGraphEdgeWing c A B ∪ commutingGraphEdgeWing c B A ∪ commutingGraphEdgeCenter c A B at hXS
  change Y ∈ commutingGraphEdgeWing c A B ∪ commutingGraphEdgeWing c B A ∪ commutingGraphEdgeCenter c A B at hYS
  rcases hXS with (hXL | hXR) | hXC
  · rcases hYS with (hYL | hYR) | hYC
    · exact firstCase_commutingGraph_triangle_free
        hmin c hfirst d hXL.1 hYL.1
    · exact commutingGraphEdgeWings_not_adjacent hmin c hfirst d hAB hXL hYR
    · exact commutingGraphEdgeWing_center_not_adjacent c hXL hYC
  · rcases hYS with (hYL | hYR) | hYC
    · intro hXY
      exact commutingGraphEdgeWings_not_adjacent hmin c hfirst d hAB hYL hXR hXY.symm
    · exact firstCase_commutingGraph_triangle_free
        hmin c hfirst d hXR.1 hYR.1
    · exact commutingGraphEdgeWing_center_not_adjacent c hXR ⟨hYC.2, hYC.1⟩
  · rcases hYS with (hYL | hYR) | hYC
    · intro hXY
      exact commutingGraphEdgeWing_center_not_adjacent c hYL hXC hXY.symm
    · intro hXY
      exact commutingGraphEdgeWing_center_not_adjacent c hYR ⟨hXC.2, hXC.1⟩ hXY.symm
    · exact commutingGraphEdgeCenter_not_adjacent hmin c hfirst d hAB hXC hYC

public theorem commutingGraphEdgeStar_endpoints_not_mem
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    A ∉ commutingGraphEdgeStar c A B ∧ B ∉ commutingGraphEdgeStar c A B := by
  constructor
  · rintro ((hAA | hBA) | hCA)
    · exact (commutingGraph c).irrefl hAA.1
    · exact hBA.2 rfl
    · exact hCA.1.1 rfl
  · rintro ((hAB | hBB) | hCB)
    · exact hAB.2 rfl
    · exact (commutingGraph c).irrefl hBB.1
    · exact hCB.2.1 rfl

public theorem commutingGraphEdgeStar_comm
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    commutingGraphEdgeStar c A B = commutingGraphEdgeStar c B A := by
  ext X
  simp only [commutingGraphEdgeStar, commutingGraphEdgeWing, commutingGraphEdgeCenter, Set.mem_union,
    Set.mem_ofPred_eq]
  aesop

public theorem commutingGraphEdgeStar_smul_iff
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (g : G) (A B X : UConjugates c) :
    g • X ∈ commutingGraphEdgeStar c (g • A) (g • B) ↔ X ∈ commutingGraphEdgeStar c A B := by
  simp only [commutingGraphEdgeStar, commutingGraphEdgeWing, commutingGraphEdgeCenter, Set.mem_union,
    Set.mem_ofPred_eq, commutingGraph.adj_smul_iff,
    commutingGraphDistThree_smul_iff, ne_eq]
  constructor
  · rintro ((hAX | hBX) | hCX)
    · exact Or.inl (Or.inl ⟨hAX.1, fun h => hAX.2 (congrArg (fun Y => g • Y) h)⟩)
    · exact Or.inl (Or.inr ⟨hBX.1, fun h => hBX.2 (congrArg (fun Y => g • Y) h)⟩)
    · exact Or.inr hCX
  · rintro ((hAX | hBX) | hCX)
    · exact Or.inl (Or.inl ⟨hAX.1, (MulAction.injective g).ne hAX.2⟩)
    · exact Or.inl (Or.inr ⟨hBX.1, (MulAction.injective g).ne hBX.2⟩)
    · exact Or.inr hCX

public theorem firstCase_edgeStar_unique
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A B : UConjugates c}
    (hAB : (commutingGraph c).Adj A B)
    (S : Set (UConjugates c))
    (hS : (commutingGraph c).IsIndepSet S)
    (hcard : S.ncard = 15)
    (hA : A ∉ S) (hB : B ∉ S) :
    S = commutingGraphEdgeStar c A B := by
  classical
  let := Fintype.ofFinite (UConjugates c)
  let SA : Set (UConjugates c) :=
    {X | X ∈ S ∧ (commutingGraph c).Adj A X}
  let SB : Set (UConjugates c) :=
    {X | X ∈ S ∧ (commutingGraph c).Adj B X}
  have hSAcard : SA.ncard = 3 := by
    change Nat.card {X : UConjugates c //
      X ∈ S ∧ (commutingGraph c).Adj A X} = 3
    exact firstCase_indepSet_card_fifteen_outside_neighbors
      hmin c hfirst d S hS hcard A hA
  have hSBcard : SB.ncard = 3 := by
    change Nat.card {X : UConjugates c //
      X ∈ S ∧ (commutingGraph c).Adj B X} = 3
    exact firstCase_indepSet_card_fifteen_outside_neighbors
      hmin c hfirst d S hS hcard B hB
  have hSAsub : SA ⊆ commutingGraphEdgeWing c A B := by
    intro X hX
    refine ⟨hX.2, ?_⟩
    intro hXB
    apply hB
    simpa only [hXB] using hX.1
  have hSBsub : SB ⊆ commutingGraphEdgeWing c B A := by
    intro X hX
    refine ⟨hX.2, ?_⟩
    intro hXA
    apply hA
    simpa only [hXA] using hX.1
  have hSAeq : SA = commutingGraphEdgeWing c A B := by
    apply Set.eq_of_subset_of_ncard_le hSAsub
    rw [hSAcard, firstCase_edgeWing_ncard_three hmin c hfirst d hAB]
  have hSBeq : SB = commutingGraphEdgeWing c B A := by
    apply Set.eq_of_subset_of_ncard_le hSBsub
    rw [hSBcard, firstCase_edgeWing_ncard_three hmin c hfirst d hAB.symm]
  have hWingA_sub : commutingGraphEdgeWing c A B ⊆ S := by
    intro X hX
    have hX' : X ∈ SA := hSAeq.symm ▸ hX
    exact hX'.1
  have hWingB_sub : commutingGraphEdgeWing c B A ⊆ S := by
    intro X hX
    have hX' : X ∈ SB := hSBeq.symm ▸ hX
    exact hX'.1
  have hsubset : S ⊆ commutingGraphEdgeStar c A B := by
    intro X hXS
    by_cases hXL : X ∈ commutingGraphEdgeWing c A B
    · exact Or.inl (Or.inl hXL)
    by_cases hXR : X ∈ commutingGraphEdgeWing c B A
    · exact Or.inl (Or.inr hXR)
    right
    have hXA : X ≠ A := by
      intro hXA
      apply hA
      simpa only [hXA] using hXS
    have hXB : X ≠ B := by
      intro hXB
      apply hB
      simpa only [hXB] using hXS
    constructor
    · refine ⟨hXA.symm, ?_, ?_⟩
      · intro hAX
        exact hXL ⟨hAX, hXB⟩
      · rintro ⟨Q, hAQ, hQX⟩
        by_cases hQB : Q = B
        · subst Q
          exact hXR ⟨hQX, hXA⟩
        · have hQWing : Q ∈ commutingGraphEdgeWing c A B := ⟨hAQ, hQB⟩
          have hQS : Q ∈ S := hWingA_sub hQWing
          exact (hS hQS hXS hQX.ne) hQX
    · refine ⟨hXB.symm, ?_, ?_⟩
      · intro hBX
        exact hXR ⟨hBX, hXA⟩
      · rintro ⟨Q, hBQ, hQX⟩
        by_cases hQA : Q = A
        · subst Q
          exact hXL ⟨hQX, hXB⟩
        · have hQWing : Q ∈ commutingGraphEdgeWing c B A := ⟨hBQ, hQA⟩
          have hQS : Q ∈ S := hWingB_sub hQWing
          exact (hS hQS hXS hQX.ne) hQX
  apply Set.eq_of_subset_of_ncard_le hsubset
  rw [hcard, firstCase_edgeStar_ncard_fifteen hmin c hfirst d hAB]

end

end CFSG.GorensteinWalter

