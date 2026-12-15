/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Suzuki/OddGraphDistance.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CosetInvolutionCount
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphFirstRow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphGlobal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphIntersection
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphIntersectionArray
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphLayers
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphNeighbors
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphRootBridge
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
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Combinatorics.SimpleGraph.Finite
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
# Intrinsic distance layers in the Suzuki commuting graph

The fibre-four and fibre-two layers are respectively the exact graph-distance
two and graph-distance three layers.  These intrinsic predicates are stable
under every graph automorphism and allow the rooted intersection array to be
transported to an arbitrary vertex.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- Two vertices have a common neighbour. -/
@[expose] public def commutingGraphHasCommonNeighbor
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) : Prop :=
  ∃ X : UConjugates c,
    (commutingGraph c).Adj A X ∧ (commutingGraph c).Adj X B

/-- Exact graph distance two. -/
@[expose] public def commutingGraphDistTwo
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) : Prop :=
  A ≠ B ∧ ¬ (commutingGraph c).Adj A B ∧
    commutingGraphHasCommonNeighbor c A B

/-- Exact graph distance three in this diameter-three graph. -/
@[expose] public def commutingGraphDistThree
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) : Prop :=
  A ≠ B ∧ ¬ (commutingGraph c).Adj A B ∧
    ¬ commutingGraphHasCommonNeighbor c A B

/-- Having a common neighbour is symmetric in the two endpoints. -/
public theorem commutingGraphHasCommonNeighbor_comm
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    commutingGraphHasCommonNeighbor c A B ↔
      commutingGraphHasCommonNeighbor c B A := by
  constructor
  · rintro ⟨X, hAX, hXB⟩
    exact ⟨X, hXB.symm, hAX.symm⟩
  · rintro ⟨X, hBX, hXA⟩
    exact ⟨X, hXA.symm, hBX.symm⟩

/-- Exact distance two is symmetric. -/
public theorem commutingGraphDistTwo_comm
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    commutingGraphDistTwo c A B ↔ commutingGraphDistTwo c B A := by
  constructor
  · rintro ⟨hne, hAdj, hcommon⟩
    exact ⟨hne.symm, fun h => hAdj h.symm,
      (commutingGraphHasCommonNeighbor_comm c A B).mp hcommon⟩
  · rintro ⟨hne, hAdj, hcommon⟩
    exact ⟨hne.symm, fun h => hAdj h.symm,
      (commutingGraphHasCommonNeighbor_comm c A B).mpr hcommon⟩

/-- Exact distance three is symmetric. -/
public theorem commutingGraphDistThree_comm
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (A B : UConjugates c) :
    commutingGraphDistThree c A B ↔ commutingGraphDistThree c B A := by
  constructor
  · rintro ⟨hne, hAdj, hcommon⟩
    exact ⟨hne.symm, fun h => hAdj h.symm,
      fun h => hcommon ((commutingGraphHasCommonNeighbor_comm c A B).mpr h)⟩
  · rintro ⟨hne, hAdj, hcommon⟩
    exact ⟨hne.symm, fun h => hAdj h.symm,
      fun h => hcommon ((commutingGraphHasCommonNeighbor_comm c A B).mp h)⟩

public theorem commutingGraphHasCommonNeighbor_smul_iff
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (g : G) (A B : UConjugates c) :
    commutingGraphHasCommonNeighbor c (g • A) (g • B) ↔
      commutingGraphHasCommonNeighbor c A B := by
  constructor
  · rintro ⟨X, hAX, hXB⟩
    refine ⟨g⁻¹ • X, ?_, ?_⟩
    · have h := (commutingGraph.adj_smul_iff c g⁻¹ (g • A) X).mpr hAX
      simpa only [← mul_smul, inv_mul_cancel, one_smul] using h
    · have h := (commutingGraph.adj_smul_iff c g⁻¹ X (g • B)).mpr hXB
      simpa only [← mul_smul, inv_mul_cancel, one_smul] using h
  · rintro ⟨X, hAX, hXB⟩
    exact ⟨g • X,
      (commutingGraph.adj_smul_iff c g A X).mpr hAX,
      (commutingGraph.adj_smul_iff c g X B).mpr hXB⟩

public theorem commutingGraphDistTwo_smul_iff
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (g : G) (A B : UConjugates c) :
    commutingGraphDistTwo c (g • A) (g • B) ↔
      commutingGraphDistTwo c A B := by
  constructor
  · rintro ⟨hne, hAdj, hcommon⟩
    exact ⟨fun h => hne (congrArg (fun X => g • X) h),
      fun h => hAdj ((commutingGraph.adj_smul_iff c g A B).mpr h),
      (commutingGraphHasCommonNeighbor_smul_iff c g A B).mp hcommon⟩
  · rintro ⟨hne, hAdj, hcommon⟩
    exact ⟨(MulAction.injective g).ne hne,
      fun h => hAdj ((commutingGraph.adj_smul_iff c g A B).mp h),
      (commutingGraphHasCommonNeighbor_smul_iff c g A B).mpr hcommon⟩

public theorem commutingGraphDistThree_smul_iff
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (g : G) (A B : UConjugates c) :
    commutingGraphDistThree c (g • A) (g • B) ↔
      commutingGraphDistThree c A B := by
  constructor
  · rintro ⟨hne, hAdj, hcommon⟩
    exact ⟨fun h => hne (congrArg (fun X => g • X) h),
      fun h => hAdj ((commutingGraph.adj_smul_iff c g A B).mpr h),
      fun h => hcommon ((commutingGraphHasCommonNeighbor_smul_iff c g A B).mpr h)⟩
  · rintro ⟨hne, hAdj, hcommon⟩
    exact ⟨(MulAction.injective g).ne hne,
      fun h => hAdj ((commutingGraph.adj_smul_iff c g A B).mp h),
      fun h => hcommon ((commutingGraphHasCommonNeighbor_smul_iff c g A B).mp h)⟩

private theorem rootLayer_ne_base
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    {V : UConjugates c} {n : ℕ}
    (hV : (cosetLineEquiv hmin c hfirst).symm V ≠
      cosetInvolution_base c.Hhat ∧
      Nat.card (cosetInvolution_fiber c.Hhat
        ((cosetLineEquiv hmin c hfirst).symm V)) = n) :
    V ≠ UConjugates.base c := by
  intro hbase
  apply hV.1
  rw [hbase]
  apply (cosetLineEquiv hmin c hfirst).injective
  rw [(cosetLineEquiv hmin c hfirst).apply_symm_apply,
    cosetLineEquiv_base hmin c hfirst]

/-- The 12-point fibre-four layer is exactly distance two from the root. -/
public theorem firstCase_mem_rootLayerFour_iff_distTwo
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c) (V : UConjugates c) :
    V ∈ firstCaseRootLayerFour hmin c hfirst ↔
      commutingGraphDistTwo c (UConjugates.base c) V := by
  constructor
  · intro hV
    refine ⟨(rootLayer_ne_base hmin c hfirst hV).symm, ?_, ?_⟩
    · intro hAdj
      have hAdj' := (commutingGraph_adj_iff c _ _).mp hAdj
      have hzero := (firstCase_mem_lineNeighbors_iff_cosetLayer_zero
        hmin c hfirst d V).mp ⟨hAdj'.1.symm, hAdj'.2⟩
      have hbad : (4 : ℕ) = 0 := hV.2.symm.trans hzero.2
      omega
    · have hcard := firstCase_rootLayerFour_rootNeighbor_card_one
        hmin c hfirst d V hV
      obtain ⟨X⟩ := (Nat.card_eq_one_iff_unique.mp hcard).2
      refine ⟨X.1.1, ?_, X.2⟩
      exact (commutingGraph_adj_iff c _ _).mpr
        ⟨X.1.2.1.symm, X.1.2.2⟩
  · rintro ⟨hVne, hnotAdj, X, hbaseX, hXV⟩
    have hX' := (commutingGraph_adj_iff c _ _).mp hbaseX
    let XN : lineNeighborSet c := ⟨X, ⟨hX'.1.symm, hX'.2⟩⟩
    rcases firstCase_root_partition hmin c hfirst d V with
      hbase | hN | hT | hF
    · exact False.elim (hVne hbase.symm)
    · exact False.elim (hnotAdj ((commutingGraph_adj_iff c _ _).mpr
        ⟨hN.1.symm, hN.2⟩))
    · exact False.elim (firstCase_rootNeighbor_not_adjacent_rootLayerTwo
        hmin c hfirst d XN V hT hXV)
    · exact hF

/-- The 18-point fibre-two layer is exactly distance three from the root. -/
public theorem firstCase_mem_rootLayerTwo_iff_distThree
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c) (V : UConjugates c) :
    V ∈ firstCaseRootLayerTwo hmin c hfirst ↔
      commutingGraphDistThree c (UConjugates.base c) V := by
  constructor
  · intro hV
    refine ⟨(rootLayer_ne_base hmin c hfirst hV).symm, ?_, ?_⟩
    · intro hAdj
      have hAdj' := (commutingGraph_adj_iff c _ _).mp hAdj
      have hzero := (firstCase_mem_lineNeighbors_iff_cosetLayer_zero
        hmin c hfirst d V).mp ⟨hAdj'.1.symm, hAdj'.2⟩
      have hbad : (2 : ℕ) = 0 := hV.2.symm.trans hzero.2
      omega
    · rintro ⟨X, hbaseX, hXV⟩
      have hX' := (commutingGraph_adj_iff c _ _).mp hbaseX
      let XN : lineNeighborSet c := ⟨X, ⟨hX'.1.symm, hX'.2⟩⟩
      exact firstCase_rootNeighbor_not_adjacent_rootLayerTwo
        hmin c hfirst d XN V hV hXV
  · rintro ⟨hVne, hnotAdj, hnoCommon⟩
    rcases firstCase_root_partition hmin c hfirst d V with
      hbase | hN | hT | hF
    · exact False.elim (hVne hbase.symm)
    · exact False.elim (hnotAdj ((commutingGraph_adj_iff c _ _).mpr
        ⟨hN.1.symm, hN.2⟩))
    · exact hT
    · exfalso
      apply hnoCommon
      have hcard := firstCase_rootLayerFour_rootNeighbor_card_one
        hmin c hfirst d V hF
      obtain ⟨X⟩ := (Nat.card_eq_one_iff_unique.mp hcard).2
      exact ⟨X.1.1,
        (commutingGraph_adj_iff c _ _).mpr ⟨X.1.2.1.symm, X.1.2.2⟩,
        X.2⟩

private def smulPredicateEquiv
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (g : G)
    (P Q : UConjugates c → Prop)
    (hPQ : ∀ Y : UConjugates c, P Y ↔ Q (g • Y)) :
    {Y : UConjugates c // P Y} ≃ {Y : UConjugates c // Q Y} where
  toFun Y := ⟨g • Y.1, (hPQ Y.1).mp Y.2⟩
  invFun Y := ⟨g⁻¹ • Y.1, by
    apply (hPQ (g⁻¹ • Y.1)).mpr
    simpa only [← mul_smul, mul_inv_cancel, one_smul] using Y.2⟩
  left_inv Y := by
    apply Subtype.ext
    change g⁻¹ • (g • Y.1) = Y.1
    rw [← mul_smul]
    simp
  right_inv Y := by
    apply Subtype.ext
    change g • (g⁻¹ • Y.1) = Y.1
    rw [← mul_smul]
    simp

private def smulIncidenceEquiv
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (g : G)
    (X X' : UConjugates c) (hX : g • X = X')
    (P Q : UConjugates c → Prop)
    (hPQ : ∀ Y : UConjugates c, P Y ↔ Q (g • Y)) :
    {Y : {Y : UConjugates c // P Y} // (commutingGraph c).Adj X Y.1} ≃
      {Y : {Y : UConjugates c // Q Y} // (commutingGraph c).Adj X' Y.1} where
  toFun Y := ⟨smulPredicateEquiv c g P Q hPQ Y.1, by
    have h := (commutingGraph.adj_smul_iff c g X Y.1.1).mpr Y.2
    change (commutingGraph c).Adj X' (g • Y.1.1)
    simpa only [hX] using h⟩
  invFun Y := ⟨(smulPredicateEquiv c g P Q hPQ).symm Y.1, by
    have h := (commutingGraph.adj_smul_iff c g⁻¹ X' Y.1.1).mpr Y.2
    have hXinv : g⁻¹ • X' = X := by
      calc
        g⁻¹ • X' = g⁻¹ • (g • X) := by rw [hX]
        _ = X := by rw [← mul_smul]; simp
    change (commutingGraph c).Adj X (g⁻¹ • Y.1.1)
    simpa only [hXinv] using h⟩
  left_inv Y := by
    apply Subtype.ext
    exact (smulPredicateEquiv c g P Q hPQ).left_inv Y.1
  right_inv Y := by
    apply Subtype.ext
    exact (smulPredicateEquiv c g P Q hPQ).right_inv Y.1

private def adjacencySymmEquiv
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (X : UConjugates c)
    (P : UConjugates c → Prop) :
    {Y : {Y : UConjugates c // P Y} // (commutingGraph c).Adj X Y.1} ≃
      {Y : {Y : UConjugates c // P Y} // (commutingGraph c).Adj Y.1 X} where
  toFun Y := ⟨Y.1, Y.2.symm⟩
  invFun Y := ⟨Y.1, Y.2.symm⟩
  left_inv _ := rfl
  right_inv _ := rfl

/-- Every distance-two vertex has three neighbours at distance three from the
chosen root. -/
public theorem firstCase_distTwo_distThree_neighbors_card_three
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    (A X : UConjugates c) (hX : commutingGraphDistTwo c A X) :
    Nat.card {Y : {Y : UConjugates c // commutingGraphDistThree c A Y} //
      (commutingGraph c).Adj X Y.1} = 3 := by
  obtain ⟨g, hgA⟩ := UConjugates.exists_smul_base c A
  let X0 : UConjugates c := g⁻¹ • X
  have hA0 : g⁻¹ • A = UConjugates.base c := by
    calc
      g⁻¹ • A = g⁻¹ • (g • UConjugates.base c) := by rw [hgA]
      _ = UConjugates.base c := by rw [← mul_smul]; simp
  have hX0dist : commutingGraphDistTwo c (UConjugates.base c) X0 := by
    have h := (commutingGraphDistTwo_smul_iff c g⁻¹ A X).mpr hX
    simpa only [X0, hA0] using h
  have hX0F := (firstCase_mem_rootLayerFour_iff_distTwo
    hmin c hfirst d X0).mpr hX0dist
  have hXmap : g • X0 = X := by
    dsimp [X0]
    rw [← mul_smul]
    simp
  have hPred : ∀ Y : UConjugates c,
      Y ∈ firstCaseRootLayerTwo hmin c hfirst ↔
        commutingGraphDistThree c A (g • Y) := by
    intro Y
    rw [firstCase_mem_rootLayerTwo_iff_distThree hmin c hfirst d]
    have h := commutingGraphDistThree_smul_iff c g (UConjugates.base c) Y
    simpa only [hgA] using h.symm
  let e := smulIncidenceEquiv c g X0 X hXmap
    (fun Y => Y ∈ firstCaseRootLayerTwo hmin c hfirst)
    (fun Y => commutingGraphDistThree c A Y) hPred
  calc
    Nat.card {Y : {Y : UConjugates c // commutingGraphDistThree c A Y} //
        (commutingGraph c).Adj X Y.1} =
        Nat.card {Y : {Y : UConjugates c //
          Y ∈ firstCaseRootLayerTwo hmin c hfirst} //
            (commutingGraph c).Adj X0 Y.1} := (Nat.card_congr e).symm
    _ = 3 := (firstCase_rootLayerFour_two_incidence hmin c hfirst d).1 X0 hX0F

/-- A distance-two layer is a coclique. -/
public theorem firstCase_distTwo_internal_neighbors_card_zero
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    (A X : UConjugates c) (hX : commutingGraphDistTwo c A X) :
    Nat.card {Y : {Y : UConjugates c // commutingGraphDistTwo c A Y} //
      (commutingGraph c).Adj X Y.1} = 0 := by
  obtain ⟨g, hgA⟩ := UConjugates.exists_smul_base c A
  let X0 : UConjugates c := g⁻¹ • X
  have hA0 : g⁻¹ • A = UConjugates.base c := by
    calc
      g⁻¹ • A = g⁻¹ • (g • UConjugates.base c) := by rw [hgA]
      _ = UConjugates.base c := by rw [← mul_smul]; simp
  have hX0dist : commutingGraphDistTwo c (UConjugates.base c) X0 := by
    have h := (commutingGraphDistTwo_smul_iff c g⁻¹ A X).mpr hX
    simpa only [X0, hA0] using h
  have hX0F := (firstCase_mem_rootLayerFour_iff_distTwo
    hmin c hfirst d X0).mpr hX0dist
  have hXmap : g • X0 = X := by
    dsimp [X0]
    rw [← mul_smul]
    simp
  have hPred : ∀ Y : UConjugates c,
      Y ∈ firstCaseRootLayerFour hmin c hfirst ↔
        commutingGraphDistTwo c A (g • Y) := by
    intro Y
    rw [firstCase_mem_rootLayerFour_iff_distTwo hmin c hfirst d]
    have h := commutingGraphDistTwo_smul_iff c g (UConjugates.base c) Y
    simpa only [hgA] using h.symm
  let e := smulIncidenceEquiv c g X0 X hXmap
    (fun Y => Y ∈ firstCaseRootLayerFour hmin c hfirst)
    (fun Y => commutingGraphDistTwo c A Y) hPred
  calc
    Nat.card {Y : {Y : UConjugates c // commutingGraphDistTwo c A Y} //
        (commutingGraph c).Adj X Y.1} =
        Nat.card {Y : {Y : UConjugates c //
          Y ∈ firstCaseRootLayerFour hmin c hfirst} //
            (commutingGraph c).Adj X0 Y.1} := (Nat.card_congr e).symm
    _ = 0 := firstCase_rootLayerFour_internal_neighbors_card_zero
      hmin c hfirst d X0 hX0F

/-- Two vertices in the same distance-two layer are never adjacent. -/
public theorem firstCase_distTwo_not_adjacent
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    {A X Y : UConjugates c}
    (hX : commutingGraphDistTwo c A X)
    (hY : commutingGraphDistTwo c A Y) :
    ¬ (commutingGraph c).Adj X Y := by
  intro hXY
  let z : {Y : {Y : UConjugates c // commutingGraphDistTwo c A Y} //
      (commutingGraph c).Adj X Y.1} := ⟨⟨Y, hY⟩, hXY⟩
  have hcard := firstCase_distTwo_internal_neighbors_card_zero
    hmin c hfirst d A X hX
  let := Fintype.ofFinite
    {Y : {Y : UConjugates c // commutingGraphDistTwo c A Y} //
      (commutingGraph c).Adj X Y.1}
  rw [Nat.card_eq_fintype_card, Fintype.card_eq_zero_iff] at hcard
  exact hcard.false z

/-- Every distance-three vertex has two neighbours at distance two from the
chosen root. -/
public theorem firstCase_distThree_distTwo_neighbors_card_two
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    (A X : UConjugates c) (hX : commutingGraphDistThree c A X) :
    Nat.card {Y : {Y : UConjugates c // commutingGraphDistTwo c A Y} //
      (commutingGraph c).Adj X Y.1} = 2 := by
  obtain ⟨g, hgA⟩ := UConjugates.exists_smul_base c A
  let X0 : UConjugates c := g⁻¹ • X
  have hA0 : g⁻¹ • A = UConjugates.base c := by
    calc
      g⁻¹ • A = g⁻¹ • (g • UConjugates.base c) := by rw [hgA]
      _ = UConjugates.base c := by rw [← mul_smul]; simp
  have hX0dist : commutingGraphDistThree c (UConjugates.base c) X0 := by
    have h := (commutingGraphDistThree_smul_iff c g⁻¹ A X).mpr hX
    simpa only [X0, hA0] using h
  have hX0T := (firstCase_mem_rootLayerTwo_iff_distThree
    hmin c hfirst d X0).mpr hX0dist
  have hXmap : g • X0 = X := by
    dsimp [X0]
    rw [← mul_smul]
    simp
  have hPred : ∀ Y : UConjugates c,
      Y ∈ firstCaseRootLayerFour hmin c hfirst ↔
        commutingGraphDistTwo c A (g • Y) := by
    intro Y
    rw [firstCase_mem_rootLayerFour_iff_distTwo hmin c hfirst d]
    have h := commutingGraphDistTwo_smul_iff c g (UConjugates.base c) Y
    simpa only [hgA] using h.symm
  let e := smulIncidenceEquiv c g X0 X hXmap
    (fun Y => Y ∈ firstCaseRootLayerFour hmin c hfirst)
    (fun Y => commutingGraphDistTwo c A Y) hPred
  have hroot : Nat.card {Y : {Y : UConjugates c //
      Y ∈ firstCaseRootLayerFour hmin c hfirst} //
        (commutingGraph c).Adj X0 Y.1} = 2 := by
    rw [Nat.card_congr (adjacencySymmEquiv c X0
      (fun Y => Y ∈ firstCaseRootLayerFour hmin c hfirst))]
    exact (firstCase_rootLayerFour_two_incidence hmin c hfirst d).2 X0 hX0T
  calc
    Nat.card {Y : {Y : UConjugates c // commutingGraphDistTwo c A Y} //
        (commutingGraph c).Adj X Y.1} =
        Nat.card {Y : {Y : UConjugates c //
          Y ∈ firstCaseRootLayerFour hmin c hfirst} //
            (commutingGraph c).Adj X0 Y.1} := (Nat.card_congr e).symm
    _ = 2 := hroot

/-- Every distance-three vertex has two neighbours in the distance-three
layer. -/
public theorem firstCase_distThree_internal_neighbors_card_two
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c)
    (A X : UConjugates c) (hX : commutingGraphDistThree c A X) :
    Nat.card {Y : {Y : UConjugates c // commutingGraphDistThree c A Y} //
      (commutingGraph c).Adj X Y.1} = 2 := by
  obtain ⟨g, hgA⟩ := UConjugates.exists_smul_base c A
  let X0 : UConjugates c := g⁻¹ • X
  have hA0 : g⁻¹ • A = UConjugates.base c := by
    calc
      g⁻¹ • A = g⁻¹ • (g • UConjugates.base c) := by rw [hgA]
      _ = UConjugates.base c := by rw [← mul_smul]; simp
  have hX0dist : commutingGraphDistThree c (UConjugates.base c) X0 := by
    have h := (commutingGraphDistThree_smul_iff c g⁻¹ A X).mpr hX
    simpa only [X0, hA0] using h
  have hX0T := (firstCase_mem_rootLayerTwo_iff_distThree
    hmin c hfirst d X0).mpr hX0dist
  have hXmap : g • X0 = X := by
    dsimp [X0]
    rw [← mul_smul]
    simp
  have hPred : ∀ Y : UConjugates c,
      Y ∈ firstCaseRootLayerTwo hmin c hfirst ↔
        commutingGraphDistThree c A (g • Y) := by
    intro Y
    rw [firstCase_mem_rootLayerTwo_iff_distThree hmin c hfirst d]
    have h := commutingGraphDistThree_smul_iff c g (UConjugates.base c) Y
    simpa only [hgA] using h.symm
  let e := smulIncidenceEquiv c g X0 X hXmap
    (fun Y => Y ∈ firstCaseRootLayerTwo hmin c hfirst)
    (fun Y => commutingGraphDistThree c A Y) hPred
  calc
    Nat.card {Y : {Y : UConjugates c // commutingGraphDistThree c A Y} //
        (commutingGraph c).Adj X Y.1} =
        Nat.card {Y : {Y : UConjugates c //
          Y ∈ firstCaseRootLayerTwo hmin c hfirst} //
            (commutingGraph c).Adj X0 Y.1} := (Nat.card_congr e).symm
    _ = 2 := firstCase_rootLayerTwo_internal_neighbors_card_two
      hmin c hfirst d X0 hX0T

/-- Every vertex has twelve vertices at distance two. -/
public theorem firstCase_distTwo_layer_card
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c) (A : UConjugates c) :
    Nat.card {Y : UConjugates c // commutingGraphDistTwo c A Y} = 12 := by
  obtain ⟨g, hgA⟩ := UConjugates.exists_smul_base c A
  have hPred : ∀ Y : UConjugates c,
      Y ∈ firstCaseRootLayerFour hmin c hfirst ↔
        commutingGraphDistTwo c A (g • Y) := by
    intro Y
    rw [firstCase_mem_rootLayerFour_iff_distTwo hmin c hfirst d]
    have h := commutingGraphDistTwo_smul_iff c g (UConjugates.base c) Y
    simpa only [hgA] using h.symm
  let e := smulPredicateEquiv c g
    (fun Y => Y ∈ firstCaseRootLayerFour hmin c hfirst)
    (fun Y => commutingGraphDistTwo c A Y) hPred
  calc
    Nat.card {Y : UConjugates c // commutingGraphDistTwo c A Y} =
        Nat.card {Y : UConjugates c //
          Y ∈ firstCaseRootLayerFour hmin c hfirst} := (Nat.card_congr e).symm
    _ = 12 := firstCaseRootLayerFour_card hmin c hfirst d

/-- Every vertex has eighteen vertices at distance three. -/
public theorem firstCase_distThree_layer_card
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (hfirst : FirstCase c)
    (d : FirstCaseCountData c) (A : UConjugates c) :
    Nat.card {Y : UConjugates c // commutingGraphDistThree c A Y} = 18 := by
  obtain ⟨g, hgA⟩ := UConjugates.exists_smul_base c A
  have hPred : ∀ Y : UConjugates c,
      Y ∈ firstCaseRootLayerTwo hmin c hfirst ↔
        commutingGraphDistThree c A (g • Y) := by
    intro Y
    rw [firstCase_mem_rootLayerTwo_iff_distThree hmin c hfirst d]
    have h := commutingGraphDistThree_smul_iff c g (UConjugates.base c) Y
    simpa only [hgA] using h.symm
  let e := smulPredicateEquiv c g
    (fun Y => Y ∈ firstCaseRootLayerTwo hmin c hfirst)
    (fun Y => commutingGraphDistThree c A Y) hPred
  calc
    Nat.card {Y : UConjugates c // commutingGraphDistThree c A Y} =
        Nat.card {Y : UConjugates c //
          Y ∈ firstCaseRootLayerTwo hmin c hfirst} := (Nat.card_congr e).symm
    _ = 18 := firstCaseRootLayerTwo_card hmin c hfirst d

end CFSG.GorensteinWalter
