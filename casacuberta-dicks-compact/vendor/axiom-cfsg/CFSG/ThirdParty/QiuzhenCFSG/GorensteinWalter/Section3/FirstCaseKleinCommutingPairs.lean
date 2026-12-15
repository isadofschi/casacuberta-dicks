/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section3/FirstCaseKleinCommutingPairs.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseBaseInvolutionCount
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseGlobalCommutingInvolutionCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseHhatInvolutionCount
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseKleinVUInvolution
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

private theorem dihedralThree_commuting_involutions_eq
    {a b : DihedralGroup 3}
    (ha : IsInvolution a) (hb : IsInvolution b)
    (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : Commute a b) :
    a = b := by
  rcases dihedralGroup_cases a with ⟨i, rfl⟩ | ⟨i, rfl⟩
  · have hi1 : (DihedralGroup.r i : DihedralGroup 3) ≠ 1 := by
      simpa using ha1
    have hpow : (DihedralGroup.r i : DihedralGroup 3) ^ 3 = 1 := by
      rw [pow_succ, pow_two, DihedralGroup.r_mul_r, DihedralGroup.r_mul_r]
      congr 1
      calc
        i + i + i = (3 : ZMod 3) * i := by ring
        _ = 0 := by rw [show (3 : ZMod 3) = 0 by decide, zero_mul]
    have hord : orderOf (DihedralGroup.r i : DihedralGroup 3) ∣ 3 :=
      orderOf_dvd_of_pow_eq_one hpow
    have hord2 : orderOf (DihedralGroup.r i : DihedralGroup 3) ∣ 2 :=
      orderOf_dvd_of_pow_eq_one (by simpa [pow_two] using ha.2)
    have hord1 : orderOf (DihedralGroup.r i : DihedralGroup 3) = 1 := by
      have hd : orderOf (DihedralGroup.r i : DihedralGroup 3) ∣ Nat.gcd 2 3 :=
        Nat.dvd_gcd hord2 hord
      simpa using hd
    exact False.elim (hi1 (orderOf_eq_one_iff.mp hord1))
  · rcases dihedralGroup_cases b with ⟨j, rfl⟩ | ⟨j, rfl⟩
    · exfalso
      have hpow : (DihedralGroup.r j : DihedralGroup 3) ^ 3 = 1 := by
        rw [pow_succ, pow_two, DihedralGroup.r_mul_r, DihedralGroup.r_mul_r]
        congr 1
        calc
          j + j + j = (3 : ZMod 3) * j := by ring
          _ = 0 := by rw [show (3 : ZMod 3) = 0 by decide, zero_mul]
      have hord : orderOf (DihedralGroup.r j : DihedralGroup 3) ∣ 3 :=
        orderOf_dvd_of_pow_eq_one hpow
      have hord2 : orderOf (DihedralGroup.r j : DihedralGroup 3) ∣ 2 :=
        orderOf_dvd_of_pow_eq_one (by simpa [pow_two] using hb.2)
      have hord1 : orderOf (DihedralGroup.r j : DihedralGroup 3) = 1 := by
        have hd : orderOf (DihedralGroup.r j : DihedralGroup 3) ∣ Nat.gcd 2 3 :=
          Nat.dvd_gcd hord2 hord
        simpa using hd
      exact hb1 (orderOf_eq_one_iff.mp hord1)
    · have hcomm : DihedralGroup.sr i * DihedralGroup.sr j =
          DihedralGroup.sr j * DihedralGroup.sr i := hab.eq
      have hij : i - j = j - i := by
        exact DihedralGroup.r.inj (by simpa using hcomm.symm)
      have h2 : (2 : ZMod 3) * (i - j) = 0 := by
        calc
          (2 : ZMod 3) * (i - j) = (i - j) + (i - j) := by ring
          _ = (i - j) + (j - i) := by rw [hij]
          _ = 0 := by abel
      have h2ne : (2 : ZMod 3) ≠ 0 := by decide
      have hzero : i - j = 0 := (mul_eq_zero.mp h2).resolve_left h2ne
      exact congrArg DihedralGroup.sr (sub_eq_zero.mp hzero)

public theorem firstCase_klein_Hhat_outside_commuting_fiber_card_two
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hklein : IsKleinFour (pCore 2 c.Hhat))
    {s : G} (hsH : s ∈ c.Hhat) (hsI : IsInvolution s)
    (hsV : s ∉ twoCoreOf c.Hhat) :
    Nat.card {x : G // IsInvolution x ∧ x ∈ c.Hhat ∧
      x ∉ twoCoreOf c.Hhat ∧ Commute s x} = 2 := by
  classical
  let V : Subgroup G := twoCoreOf c.Hhat
  let H : Subgroup G := c.Hhat
  let N : Subgroup H := pCore 2 H ⊔ pPrimeCore 2 H
  let q : H →* (H ⧸ N) := QuotientGroup.mk' N
  obtain ⟨e⟩ := firstCase_klein_quotient_d6 hmin c hfirst hklein
  have hUeq : c.U = oddCoreOf c.Hhat := (theorem_2_6 hmin c).1
  have hmapN : N.map H.subtype = V ⊔ c.U := by
    dsimp [N, H, V]
    rw [Subgroup.map_sup]
    simp [twoCoreOf, oddCoreOf, hUeq]
  have hprod_mem_V {a b : G}
      (haH : a ∈ c.Hhat) (hbH : b ∈ c.Hhat)
      (haI : IsInvolution a) (hbI : IsInvolution b)
      (hab : Commute a b) (haV : a ∉ V) (hbV : b ∉ V) :
      a * b ∈ V := by
    let aH : H := ⟨a, haH⟩
    let bH : H := ⟨b, hbH⟩
    have haN : q aH ≠ 1 := by
      intro hqa
      have haN' : aH ∈ N := (QuotientGroup.eq_one_iff aH).mp hqa
      have haMap : a ∈ N.map H.subtype := Subgroup.mem_map.mpr ⟨aH, haN', rfl⟩
      have haVU : a ∈ V ⊔ c.U := hmapN ▸ haMap
      exact haV (firstCase_klein_involution_mem_twoCore_of_mem_VU
        hmin c hklein haVU haI)
    have hbN : q bH ≠ 1 := by
      intro hqb
      have hbN' : bH ∈ N := (QuotientGroup.eq_one_iff bH).mp hqb
      have hbMap : b ∈ N.map H.subtype := Subgroup.mem_map.mpr ⟨bH, hbN', rfl⟩
      have hbVU : b ∈ V ⊔ c.U := hmapN ▸ hbMap
      exact hbV (firstCase_klein_involution_mem_twoCore_of_mem_VU
        hmin c hklein hbVU hbI)
    have haqI : IsInvolution (q aH) := by
      refine ⟨haN, ?_⟩
      have hsq : aH * aH = (1 : H) := by
        apply Subtype.ext
        simpa [aH, pow_two] using haI.2
      simpa [pow_two] using congrArg q hsq
    have hbqI : IsInvolution (q bH) := by
      refine ⟨hbN, ?_⟩
      have hsq : bH * bH = (1 : H) := by
        apply Subtype.ext
        simpa [bH, pow_two] using hbI.2
      simpa [pow_two] using congrArg q hsq
    have habq : Commute (q aH) (q bH) := by
      have habH : Commute aH bH := by
        show aH * bH = bH * aH
        exact Subtype.ext hab.eq
      exact habH.map q
    have habq' : Commute (e (q aH)) (e (q bH)) := habq.map e
    have haqIe : IsInvolution (e (q aH)) := by
      refine ⟨?_, ?_⟩
      · intro h
        apply haqI.1
        apply e.injective
        simpa using h
      · simpa [pow_two] using congrArg e haqI.2
    have hbqIe : IsInvolution (e (q bH)) := by
      refine ⟨?_, ?_⟩
      · intro h
        apply hbqI.1
        apply e.injective
        simpa using h
      · simpa [pow_two] using congrArg e hbqI.2
    have haqIe1 : e (q aH) ≠ 1 := by
      intro h
      exact haqI.1 (by
        apply e.injective
        simpa using h)
    have hbqIe1 : e (q bH) ≠ 1 := by
      intro h
      exact hbqI.1 (by
        apply e.injective
        simpa using h)
    have heq : e (q aH) = e (q bH) :=
      dihedralThree_commuting_involutions_eq
        haqIe hbqIe haqIe1 hbqIe1 habq'
    have hqeq : q aH = q bH := e.injective heq
    have hqprod : q (aH * bH) = 1 := by
      rw [map_mul, hqeq]
      simpa [pow_two] using hbqI.2
    have hmemN : aH * bH ∈ N := (QuotientGroup.eq_one_iff _).mp hqprod
    have hmemMap : a * b ∈ N.map H.subtype :=
      Subgroup.mem_map.mpr ⟨aH * bH, hmemN, rfl⟩
    have hmemVU : a * b ∈ V ⊔ c.U := hmapN ▸ hmemMap
    by_cases hp : a * b = 1
    · rw [hp]
      exact V.one_mem
    · apply firstCase_klein_involution_mem_twoCore_of_mem_VU hmin c hklein hmemVU
      refine ⟨hp, ?_⟩
      rw [pow_two]
      calc
        (a * b) * (a * b) = a * (b * a) * b := by group
        _ = a * (a * b) * b := by rw [hab.eq]
        _ = (a * a) * (b * b) := by group
        _ = 1 := by rw [← pow_two, haI.2, ← pow_two, hbI.2]; simp
  let P : Type u := {x : G // IsInvolution x ∧ x ∈ c.Hhat ∧
    x ∉ V ∧ Commute s x}
  let C : Type u := {v : G // v ∈ V ∧ Commute s v}
  let f : P → C := fun x => ⟨s * (x : G), by
    refine ⟨hprod_mem_V hsH x.2.2.1 hsI x.2.1 x.2.2.2.2 hsV x.2.2.2.1, ?_⟩
    exact (Commute.refl s).mul_right x.2.2.2.2⟩
  let fInv : C → P := fun v => ⟨s * (v : G), by
    have hv2 : (v : G) * (v : G) = 1 := by
      simpa [pow_two] using congrArg Subtype.val
        ((firstCase_klein_V_klein c hklein).mul_self ⟨v, v.2.1⟩)
    refine ⟨?_, ?_⟩
    · refine ⟨?_, ?_⟩
      · intro h
        apply hsV
        have hsEq : s = (s * (v : G)) * (v : G)⁻¹ := by group
        rw [hsEq]
        exact V.mul_mem (by simp [h]) (V.inv_mem v.2.1)
      · rw [pow_two]
        calc
          (s * (v : G)) * (s * (v : G)) = s * ((v : G) * s) * (v : G) := by group
          _ = s * (s * (v : G)) * (v : G) := by rw [v.2.2.eq]
          _ = (s * s) * ((v : G) * (v : G)) := by group
          _ = 1 := by rw [← pow_two, hsI.2, hv2]; simp
    · refine ⟨c.Hhat.mul_mem hsH (show (v : G) ∈ c.Hhat from
        (show V ≤ c.Hhat from by
          dsimp [V, twoCoreOf]
          exact Subgroup.map_subtype_le (pCore 2 c.Hhat)) v.2.1),
        ?_, ?_⟩
      · intro h
        apply hsV
        have hvH : (v : G) ∈ c.Hhat := by
          exact (show V ≤ c.Hhat from by
            dsimp [V, twoCoreOf]
            exact Subgroup.map_subtype_le (pCore 2 c.Hhat)) v.2.1
        have hv2' : (v : G)⁻¹ = (v : G) := inv_eq_of_mul_eq_one_right hv2
        have hsEq : s = (s * (v : G)) * (v : G)⁻¹ := by group
        rw [hsEq]
        exact V.mul_mem h (V.inv_mem v.2.1)
      · exact (Commute.refl s).mul_right v.2.2⟩
  have hfInv : Function.LeftInverse fInv f := by
    intro x
    have hss : s * s = 1 := by simpa [pow_two] using hsI.2
    apply Subtype.ext
    dsimp [fInv, f]
    calc
      s * (s * (x : G)) = (s * s) * (x : G) := by group
      _ = (x : G) := by rw [hss]; simp
  have hfInv' : Function.RightInverse fInv f := by
    intro v
    have hss : s * s = 1 := by simpa [pow_two] using hsI.2
    apply Subtype.ext
    dsimp [fInv, f]
    calc
      s * (s * (v : G)) = (s * s) * (v : G) := by group
      _ = (v : G) := by rw [hss]; simp
  have hPC : Nat.card P = Nat.card C := Nat.card_congr (Equiv.ofBijective f ⟨
    (fun a b h => hfInv.injective h), (fun b => ⟨fInv b, hfInv' b⟩)⟩)
  let T : Type u := {v : G // IsInvolution v ∧ v ∈ V ∧ Commute v s}
  have hTC : Nat.card T = 1 := by
    simpa [T, V] using firstCase_klein_fixed_V_involution_card_one
      hmin c hfirst hklein hsH hsI hsV
  have hCcard : Nat.card C = 2 := by
    let oneC : C := ⟨1, V.one_mem, by simp⟩
    obtain ⟨t0, ht0⟩ := (Nat.card_eq_one_iff_exists.mp (by simpa [T, V] using hTC))
    let tC : C := ⟨(t0 : G), t0.2.2.1, t0.2.2.2.symm⟩
    apply (Nat.card_eq_two_iff' oneC).2
    refine ⟨tC, ?_, ?_⟩
    · intro h
      have hval : (t0 : G) = 1 := congrArg Subtype.val h
      exact t0.2.1.1 hval
    · intro y hy
      by_cases hy1 : (y : G) = 1
      · exfalso
        apply hy
        apply Subtype.ext
        simpa [oneC] using hy1
      have hyI : IsInvolution (y : G) := by
        refine ⟨hy1, ?_⟩
        simpa [pow_two] using congrArg Subtype.val
          ((firstCase_klein_V_klein c hklein).mul_self ⟨y.1, y.2.1⟩)
      have yt : (⟨(y : G), hyI, y.2.1, y.2.2.symm⟩ : T) = t0 := ht0 _
      apply Subtype.ext
      simpa [tC] using congrArg Subtype.val yt
  change Nat.card P = 2
  rw [hPC, hCcard]

public theorem firstCase_klein_outside_commuting_involution_card_two_mul
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hklein : IsKleinFour (pCore 2 c.Hhat))
    {k : ℕ}
    (hHcount : Nat.card {x : G // IsInvolution x ∧ x ∈ c.H} = 3 + 2 * k)
    {s : G} (hsH : s ∈ c.Hhat) (hsI : IsInvolution s)
    (hsV : s ∉ twoCoreOf c.Hhat) :
    Nat.card {x : G // IsInvolution x ∧ x ∉ c.Hhat ∧ Commute s x} = 2 * k := by
  classical
  let V : Subgroup G := twoCoreOf c.Hhat
  let J : Type u := {x : G // IsInvolution x ∧ x ∈ c.Hhat ∧ Commute s x}
  let A : Type u := {x : J // (x : G) ∈ V}
  let B : Type u := {x : J // (x : G) ∉ V}
  let All : Type u := {x : G // IsInvolution x ∧ Commute s x}
  let Out : Type u := {x : All // (x : G) ∉ c.Hhat}
  have hA : Nat.card A = 1 := by
    let T : Type u := {v : G // IsInvolution v ∧ v ∈ V ∧ Commute v s}
    have hT : Nat.card T = 1 := by
      simpa [T, V] using firstCase_klein_fixed_V_involution_card_one
        hmin c hfirst hklein hsH hsI hsV
    let e : A ≃ T :=
      { toFun := fun x => ⟨(x.1 : G), ⟨x.1.2.1, x.2, x.1.2.2.2.symm⟩⟩
        invFun := fun x => ⟨⟨(x : G), ⟨x.2.1,
          (show V ≤ c.Hhat from by
            dsimp [V, twoCoreOf]
            exact Subgroup.map_subtype_le (pCore 2 c.Hhat)) x.2.2.1,
          x.2.2.2.symm⟩⟩, x.2.2.1⟩
        left_inv := by intro x; rfl
        right_inv := by intro x; rfl }
    calc
      Nat.card A = Nat.card T := Nat.card_congr e
      _ = 1 := hT
  have hB : Nat.card B = 2 := by
    let e : B ≃ {x : G // IsInvolution x ∧ x ∈ c.Hhat ∧
        x ∉ V ∧ Commute s x} :=
      { toFun := fun x => ⟨x.1, x.1.2.1, x.1.2.2.1, x.2, x.1.2.2.2⟩
        invFun := fun x => ⟨⟨(x : G), ⟨x.2.1, x.2.2.1, x.2.2.2.2⟩⟩, x.2.2.2.1⟩
        left_inv := by intro x; rfl
        right_inv := by intro x; rfl }
    calc
      Nat.card B = Nat.card {x : G // IsInvolution x ∧ x ∈ c.Hhat ∧
          x ∉ V ∧ Commute s x} := Nat.card_congr e
      _ = 2 := firstCase_klein_Hhat_outside_commuting_fiber_card_two
        hmin c hfirst hklein hsH hsI hsV
  have hJsplit : Nat.card J = Nat.card A + Nat.card B := by
    let : Fintype J := Fintype.ofFinite J
    let : Fintype A := Fintype.ofFinite A
    let : Fintype B := Fintype.ofFinite B
    have h := Fintype.card_subtype_compl (α := J) (p := fun x : J => (x : G) ∈ V)
    have h' : Nat.card B = Nat.card J - Nat.card A := by
      simpa only [Nat.card_eq_fintype_card] using h
    omega
  have hJcard : Nat.card J = 3 := by rw [hJsplit, hA, hB]
  have hAllJ : Nat.card All = Nat.card J + Nat.card Out := by
    let : Fintype All := Fintype.ofFinite All
    let : Fintype J := Fintype.ofFinite J
    let : Fintype Out := Fintype.ofFinite Out
    let eJ : J ≃ {x : All // (x : G) ∈ c.Hhat} :=
      { toFun := fun x =>
          let y : J := x
          ⟨⟨(y : G), ⟨y.2.1, y.2.2.2⟩⟩, y.2.2.1⟩
        invFun := fun x =>
          let y : All := x.1
          ⟨(y : G), ⟨y.2.1, x.2, y.2.2⟩⟩
        left_inv := by intro x; rfl
        right_inv := by intro x; rfl }
    let eOut : Out ≃ {x : G // IsInvolution x ∧ x ∉ c.Hhat ∧ Commute s x} :=
      { toFun := fun x => ⟨x.1, x.1.2.1, x.2, x.1.2.2⟩
        invFun := fun x => ⟨⟨(x : G), ⟨x.2.1, x.2.2.2⟩⟩, x.2.2.1⟩
        left_inv := by intro x; rfl
        right_inv := by intro x; rfl }
    have hcomp := Fintype.card_subtype_compl (α := All)
      (p := fun x : All => (x : G) ∈ c.Hhat)
    have hcompNat : Nat.card Out = Nat.card All -
        Nat.card {x : All // (x : G) ∈ c.Hhat} := by
      simpa only [Nat.card_eq_fintype_card] using hcomp
    have hJsub : Nat.card {x : All // (x : G) ∈ c.Hhat} = Nat.card J :=
      (Nat.card_congr eJ).symm
    have hle : Nat.card {x : All // (x : G) ∈ c.Hhat} ≤ Nat.card All := by
      exact Nat.card_le_card_of_injective (fun x => (x.1 : All)) (by
        intro a b h
        exact Subtype.ext h)
    rw [hJsub] at hcompNat
    omega
  have hAllcard : Nat.card All = 3 + 2 * k := by
    exact (firstCase_global_commuting_involution_card hmin c hsI).trans hHcount
  have hOutcard : Nat.card Out = 2 * k := by
    have hcomp := hAllJ
    rw [hJcard] at hcomp
    omega
  let eOut : Out ≃ {x : G // IsInvolution x ∧ x ∉ c.Hhat ∧ Commute s x} :=
    { toFun := fun x => ⟨(x.1 : G), x.1.2.1, x.2, x.1.2.2⟩
      invFun := fun x => ⟨⟨(x : G), ⟨x.2.1, x.2.2.2⟩⟩, x.2.2.1⟩
      left_inv := by intro x; rfl
      right_inv := by intro x; rfl }
  exact (Nat.card_congr eOut).symm.trans hOutcard

public theorem firstCase_klein_external_commuting_pair_card
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hklein : IsKleinFour (pCore 2 c.Hhat))
    {k : ℕ}
    (hHcount : Nat.card {x : G // IsInvolution x ∧ x ∈ c.H} = 3 + 2 * k)
    (hHhatcount : Nat.card {x : G // IsInvolution x ∧ x ∈ c.Hhat} = 3 + 6 * k) :
    Nat.card (Sigma fun s : {s : G // IsInvolution s ∧ s ∈ c.Hhat ∧
        s ∉ twoCoreOf c.Hhat} =>
      {z : G // IsInvolution z ∧ z ∉ c.Hhat ∧ Commute (s : G) z}) =
      12 * k ^ 2 := by
  classical
  let V : Subgroup G := twoCoreOf c.Hhat
  let S : Type u := {s : G // IsInvolution s ∧ s ∈ c.Hhat ∧ s ∉ V}
  let Q : S → Type u := fun s =>
    {z : G // IsInvolution z ∧ z ∉ c.Hhat ∧ Commute (s : G) z}
  let T : Type u := {x : G // IsInvolution x ∧ x ∈ c.Hhat}
  let W : Type u := {x : G // IsInvolution x ∧ x ∈ V}
  have hW : Nat.card W = 3 := by
    simpa [W, V] using firstCase_klein_V_involution_count c hklein
  have hT : Nat.card T = 3 + 6 * k := by simpa [T] using hHhatcount
  have hS : Nat.card S = 6 * k := by
    have hsub : Nat.card {x : T // (x : G) ∈ V} = Nat.card W := by
      let e : {x : T // (x : G) ∈ V} ≃ W :=
        { toFun := fun x => ⟨(x.1 : G), ⟨x.1.2.1, x.2⟩⟩
          invFun := fun x => ⟨⟨(x : G), ⟨x.2.1,
            (show V ≤ c.Hhat from by
              dsimp [V, twoCoreOf]
              exact Subgroup.map_subtype_le (pCore 2 c.Hhat)) x.2.2⟩⟩, x.2.2⟩
          left_inv := by intro x; rfl
          right_inv := by intro x; rfl }
      exact Nat.card_congr e
    let : Fintype T := Fintype.ofFinite T
    let : Fintype S := Fintype.ofFinite S
    let : Fintype {x : T // (x : G) ∈ V} := Fintype.ofFinite _
    let : Fintype {x : T // (x : G) ∉ V} := Fintype.ofFinite _
    have hcomp := Fintype.card_subtype_compl (α := T)
      (p := fun x : T => (x : G) ∈ V)
    have hcompNat : Nat.card {x : T // (x : G) ∉ V} =
        Nat.card T - Nat.card {x : T // (x : G) ∈ V} := by
      simpa only [Nat.card_eq_fintype_card] using hcomp
    have hSsub : Nat.card {x : T // (x : G) ∉ V} = Nat.card S := by
      let e : {x : T // (x : G) ∉ V} ≃ S :=
        { toFun := fun x => ⟨(x.1 : G), ⟨x.1.2.1, x.1.2.2, x.2⟩⟩
          invFun := fun x => ⟨⟨(x : G), ⟨x.2.1, x.2.2.1⟩⟩, x.2.2.2⟩
          left_inv := by intro x; rfl
          right_inv := by intro x; rfl }
      exact Nat.card_congr e
    calc
      Nat.card S = Nat.card {x : T // (x : G) ∉ V} := hSsub.symm
      _ = Nat.card T - Nat.card {x : T // (x : G) ∈ V} := hcompNat
      _ = Nat.card T - Nat.card W := by rw [hsub]
      _ = 6 * k := by rw [hW, hT]; omega
  have hQ : ∀ s : S, Nat.card (Q s) = 2 * k := by
    intro s
    simpa [Q, S, V] using firstCase_klein_outside_commuting_involution_card_two_mul
      hmin c hfirst hklein hHcount s.2.2.1 s.2.1 s.2.2.2
  let : Fintype S := Fintype.ofFinite S
  calc
    Nat.card (Sigma Q) = ∑ s : S, Nat.card (Q s) := Nat.card_sigma
    _ = ∑ _s : S, 2 * k := by
      apply Finset.sum_congr rfl
      intro s _hs
      exact hQ s
    _ = Nat.card S * (2 * k) := by simp [Nat.card_eq_fintype_card]
    _ = 12 * k ^ 2 := by rw [hS]; ring

public theorem firstCase_klein_h8_of_coset_pair_distribution
    (k b2 b4 : ℕ)
    (hpair : 2 * (3 * b4 + b2) = 12 * k ^ 2) :
    3 * b4 + b2 = 6 * k ^ 2 := by omega

end CFSG.GorensteinWalter
