/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section3/CyclicTwoCoreLayerASeven.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourCentralizerTransport
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourExceptionTransport
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourQuotientOddKernel
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2KleinFourCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2KleinFourSelfCentralizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreKleinFour
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCorePrime
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreSetup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseCyclicTwoCoreInfra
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
# Forcing the cyclic first-case layer quotient to be A₇

Enlarge the component layer `E(M)` by the centralizing Klein four `V₁` and
apply the D-group classification to `R = E(M) V₁`.  The odd cyclic subgroup
survives modulo `O(R)`, while the Klein four survives because the kernel is
odd.  Thus the linear alternatives contradict the `PSL₂/PGL₂` Klein-four
centralizer endpoint.  In the surviving A₇ branch the perfect normal image
of `E(M)` is all of A₇, and the restricted kernel is exactly `O(E(M))`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

private theorem componentLayerOf_isPerfect_for_layerASeven
    {G : Type u} [Group G] [Finite G] (M : Subgroup G) :
    Group.IsPerfect (↥(componentLayerOf M)) := by
  apply Subgroup.isPerfect_iff.mpr
  apply le_antisymm
  · exact (Subgroup.commutator_le_sup _ _).trans (sup_idem _).le
  · rw [componentLayerOf]
    apply sSup_le
    intro K hK
    have hKE : K ≤ componentLayerOf M := le_sSup hK
    have hKK : ⁅K, K⁆ = K :=
      Subgroup.isPerfect_iff.mp ((Group.isPerfect_def).2 hK.2.2.2.1)
    rw [← hKK]
    exact Subgroup.commutator_mono hKE hKE

private theorem no_kleinFour_cyclic_in_linear_model
    {H : Type u} [Group H] [Finite H]
    (A V : Subgroup H)
    (hAcyc : IsCyclic A) (hAne : A ≠ ⊥) (hAodd : Odd (Nat.card A))
    (hVK : IsKleinFour V)
    (hVcent : V ≤ Subgroup.centralizer (A : Set H))
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K))
    (hmodel : Nonempty (H ≃* PSL2 K) ∨ Nonempty (H ≃* PGL2 K)) :
    False := by
  rcases hmodel with hPSL | hPGL
  · rcases hPSL with ⟨e⟩
    let A0 : Subgroup (PSL2 K) := A.map e.toMonoidHom
    let V0 : Subgroup (PSL2 K) := V.map e.toMonoidHom
    let eA : A ≃* A0 := Subgroup.equivMapOfInjective A e.toMonoidHom e.injective
    have hA0cyc : IsCyclic A0 := eA.isCyclic.mp hAcyc
    have hA0ne : A0 ≠ ⊥ := by
      intro hbot
      exact hAne ((Subgroup.map_eq_bot_iff_of_injective
        (H := A) (f := e.toMonoidHom) e.injective).mp hbot)
    have hA0odd : Odd (Nat.card A0) := by
      rw [Subgroup.card_map_of_injective e.injective]
      exact hAodd
    have hV0K : IsKleinFour V0 :=
      isKleinFour_map_mulEquiv_cross V hVK e
    have hV0cent : V0 ≤ Subgroup.centralizer (A0 : Set (PSL2 K)) :=
      centralizer_map_le_of_mulEquiv e A V hVcent
    exact psl2_no_kleinFour_centralizes_odd_cyclic
      K hK A0 V0 hA0cyc hA0ne hA0odd hV0K hV0cent
  · rcases hPGL with ⟨e⟩
    let A0 : Subgroup (PGL2 K) := A.map e.toMonoidHom
    let V0 : Subgroup (PGL2 K) := V.map e.toMonoidHom
    let eA : A ≃* A0 := Subgroup.equivMapOfInjective A e.toMonoidHom e.injective
    have hA0cyc : IsCyclic A0 := eA.isCyclic.mp hAcyc
    have hA0ne : A0 ≠ ⊥ := by
      intro hbot
      exact hAne ((Subgroup.map_eq_bot_iff_of_injective
        (H := A) (f := e.toMonoidHom) e.injective).mp hbot)
    have hA0odd : Odd (Nat.card A0) := by
      rw [Subgroup.card_map_of_injective e.injective]
      exact hAodd
    have hV0K : IsKleinFour V0 :=
      isKleinFour_map_mulEquiv_cross V hVK e
    have hV0cent : V0 ≤ Subgroup.centralizer (A0 : Set (PGL2 K)) :=
      centralizer_map_le_of_mulEquiv e A V hVcent
    exact pgl2_no_kleinFour_centralizes_odd_cyclic
      K hK A0 V0 hA0cyc hA0ne hA0odd hV0K hV0cent

/-- In the cyclic two-core subcase, the quotient of the selected component
layer by its odd core is `A₇`; the full inverted odd and Klein-four package
is retained for the subsequent A₇ calculations. -/
public theorem firstCase_cyclic_layer_quotient_isASeven_of_od
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0)
    (od : FirstCaseOrientedPrimeData c) :
    ∃ hU : od.d.bg.U = fittingSubgroupOf od.d.bg.U ⊔ od.d.bg.B,
        ∃ fd : FirstCaseFourData c od.d,
          ∃ Q : Sylow od.p ↥od.d.bg.B,
            ∃ M : Subgroup G, ∃ X : Subgroup G,
              IsCoatom M ∧
                Subgroup.normalizer
                  (sylowCarrier (firstCase_P2_sylow c od hU Q) : Set G) ≤ M ∧
                  (c.S : Subgroup G) ≤ M ∧
                    fd.V2 ≤ componentLayerOf M ∧
                      X ≤ componentLayerOf M ∧ X ≠ ⊥ ∧ IsCyclic X ∧
                        IsPGroup od.p X ∧
                        X ≤ qCoreOf od.d.bg.U od.p ∧
                        BenderGlauberman.IsInvertedBy od.d.bg.t2 X ∧
                          X ≤ Subgroup.centralizer (fd.V1 : Set G) ∧
                            IsDGroup (↥(componentLayerOf M)) ∧
                              Nonempty ((componentLayerOf M) ⧸
                                pPrimeCore 2 (componentLayerOf M) ≃*
                                  alternatingGroup (Fin 7)) := by
  classical
  obtain ⟨hU, fd, Q, M, X, hMmax, hMN, hSM, hV2, hXleE, hXne,
    hXcyc, hXp, hXleP, hXinv, hXcent, hDE⟩ :=
    firstCase_cyclic_layer_inverted_and_DGroup_of_od hmin c hfirst hcyclic od
  let : Fact od.p.Prime := ⟨od.p_prime⟩
  let E : Subgroup G := componentLayerOf M
  let R : Subgroup G := E ⊔ fd.V1
  have hEleM : E ≤ M := (componentLayerOf_isNormalIn M).1
  have hV1leM : fd.V1 ≤ M := fd.V1_le_S.trans hSM
  have hRleM : R ≤ M := sup_le hEleM hV1leM
  have hRproper : R ≠ ⊤ := by
    intro htop
    have hMtop : M = ⊤ := le_antisymm le_top (by
      intro x hx
      exact hRleM (by simp [htop]))
    exact hMmax.1 hMtop
  have hDR : IsDGroup (↥R) := properSubgroups_areDGroups hmin R hRproper
  have hEleR : E ≤ R := le_sup_left
  have hV1leR : fd.V1 ≤ R := le_sup_right
  have hXleR : X ≤ R := hXleE.trans hEleR
  let O : Subgroup R := pPrimeCore 2 R
  let : O.Normal := by dsimp [O]; infer_instance
  let q : R →* R ⧸ O := QuotientGroup.mk' O
  let ER : Subgroup R := E.subgroupOf R
  let XR : Subgroup R := X.subgroupOf R
  let VR : Subgroup R := fd.V1.subgroupOf R
  let Ebar : Subgroup (R ⧸ O) := ER.map q
  let Xbar : Subgroup (R ⧸ O) := XR.map q
  let Vbar : Subgroup (R ⧸ O) := VR.map q
  have hOodd : Odd (Nat.card O) :=
    Nat.coprime_two_left.mp (pPrimeCore_coprime_card (p := 2) (G := ↥R))
  have hVRK : IsKleinFour VR := isKleinFour_subgroupOf hV1leR fd.V1_klein
  have hVbarK : IsKleinFour Vbar := by
    simpa [Vbar] using isKleinFour_map_quotient_of_odd_kernel O VR hOodd hVRK
  have hVbar2 : IsPGroup 2 Vbar := by
    apply IsPGroup.of_card (n := 2)
    rw [hVbarK.card_four]
    norm_num
  have hXRcyc : IsCyclic XR := isCyclic_subgroupOf hXleR hXcyc
  have hXbarcyc : IsCyclic Xbar := by
    let fX : XR →* Xbar :=
      (q.comp XR.subtype).codRestrict Xbar (fun x =>
        Subgroup.mem_map.mpr ⟨x, x.2, rfl⟩)
    have hfX : Function.Surjective fX := by
      intro y
      rcases Subgroup.mem_map.mp y.2 with ⟨x, hx, hxy⟩
      refine ⟨⟨x, hx⟩, ?_⟩
      exact Subtype.ext hxy
    let : IsCyclic XR := hXRcyc
    exact isCyclic_of_surjective fX hfX
  have hXRp : IsPGroup od.p XR :=
    hXp.of_equiv (Subgroup.subgroupOfEquivOfLe hXleR).symm
  have hXbarp : IsPGroup od.p Xbar := IsPGroup.map hXRp q
  have hpodd : Odd od.p :=
    od.p_prime.odd_of_ne_two (firstCase_oriented_p_odd c od)
  have hXbarodd : Odd (Nat.card Xbar) := by
    rcases hXbarp.exists_card_eq with ⟨n, hn⟩
    rw [hn]
    exact hpodd.pow
  have hVbarcent : Vbar ≤ Subgroup.centralizer (Xbar : Set (R ⧸ O)) := by
    intro v hv
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    rcases Subgroup.mem_map.mp hv with ⟨vR, hvR, rfl⟩
    rcases Subgroup.mem_map.mp hx with ⟨xR, hxR, rfl⟩
    have hvG : (vR : G) ∈ fd.V1 := Subgroup.mem_subgroupOf.mp hvR
    have hxG : (xR : G) ∈ X := Subgroup.mem_subgroupOf.mp hxR
    have hcomm : (xR : G) * (vR : G) = (vR : G) * (xR : G) :=
      ((Subgroup.mem_centralizer_iff.mp (hXcent hxG)) (vR : G) hvG).symm
    have hcommR : xR * vR = vR * xR := Subtype.ext hcomm
    simpa using congrArg q hcommR
  have hEnormR : IsNormalIn E R := by
    refine ⟨hEleR, ?_⟩
    intro r hr e he
    exact (componentLayerOf_isNormalIn M).2 r (hRleM hr) e he
  have hERnormal : ER.Normal :=
    (Subgroup.normal_subgroupOf_iff hEleR).2
      (fun h k hh hk => hEnormR.2 k hk h hh)
  have hEne : E ≠ ⊥ := by
    intro hbot
    have hVbot : fd.V2 = ⊥ := le_bot_iff.mp (by simpa [E, hbot] using hV2)
    have hcard : Nat.card fd.V2 = 4 := fd.V2_klein.card_four
    rw [hVbot] at hcard
    norm_num at hcard
  have hERne : ER ≠ ⊥ := subgroupOf_ne_bot hEleR hEne
  have hEperf : Group.IsPerfect E := componentLayerOf_isPerfect_for_layerASeven M
  let eER : ER ≃* E := Subgroup.subgroupOfEquivOfLe hEleR
  have hERperf : Group.IsPerfect ER := by
    let : Group.IsPerfect E := hEperf
    exact Group.IsPerfect.ofSurjective
      (f := eER.symm.toMonoidHom) eER.symm.surjective
  have hOsolv : Group.IsSolvable O := odd_order_theorem O hOodd
  have hEbarData : Ebar ≠ ⊥ ∧ Group.IsPerfect Ebar ∧
      Ebar.IsSubnormal := by
    have h := perfect_subnormal_image_le_normal_odd_index
      ER hERperf hERne hERnormal.isSubnormal O hOsolv
      (⊤ : Subgroup (R ⧸ O)) (by infer_instance) (by simp)
    simpa [Ebar] using ⟨h.1, h.2.1, h.2.2.1⟩
  have hXbarleEbar : Xbar ≤ Ebar := by
    exact Subgroup.map_mono (fun x hx => hXleE (Subgroup.mem_subgroupOf.mp hx))
  have hOmap_norm : ∀ e : G, e ∈ E →
      ∀ x : G, x ∈ O.map R.subtype → e * x * e⁻¹ ∈ O.map R.subtype := by
    intro e he x hx
    rcases Subgroup.mem_map.mp hx with ⟨o, ho, rfl⟩
    have heR : e ∈ R := hEleR he
    have hc := (inferInstance : O.Normal).conj_mem o ho (⟨e, heR⟩ : R)
    exact Subgroup.mem_map.mpr
      ⟨(⟨e, heR⟩ : R) * o * (⟨e, heR⟩ : R)⁻¹, hc, rfl⟩
  have hOcapE : O.map R.subtype ⊓ E ≤
      (pPrimeCore 2 (↥E)).map E.subtype :=
    firstCase_cyclic_componentLayer_ker_le_oddCore R E hEleR hOmap_norm
  have hXcapOE : X ⊓ (pPrimeCore 2 (↥E)).map E.subtype = ⊥ :=
    firstCase_cyclic_layer_inverted_inf_oddCore_eq_bot
      od fd hMmax hV2 hXleE hXne hXp hXinv
  have hXbarne : Xbar ≠ ⊥ := by
    intro hbot
    have hXRleO : XR ≤ O := by
      have hle : XR ≤ q.ker := (Subgroup.map_eq_bot_iff XR).mp hbot
      simpa [q, QuotientGroup.ker_mk'] using hle
    have hXleOE : X ≤ (pPrimeCore 2 (↥E)).map E.subtype := by
      intro x hx
      have hxR : x ∈ R := hXleR hx
      have hxXR : (⟨x, hxR⟩ : R) ∈ XR := Subgroup.mem_subgroupOf.mpr hx
      have hxO : (⟨x, hxR⟩ : R) ∈ O := hXRleO hxXR
      have hxOmap : x ∈ O.map R.subtype :=
        Subgroup.mem_map.mpr ⟨⟨x, hxR⟩, hxO, rfl⟩
      exact hOcapE ⟨hxOmap, hXleE hx⟩
    have hXbot : X = ⊥ := by
      apply le_bot_iff.mp
      intro x hx
      have hxinf : x ∈ X ⊓ (pPrimeCore 2 (↥E)).map E.subtype :=
        ⟨hx, hXleOE hx⟩
      rw [hXcapOE] at hxinf
      exact Subgroup.mem_bot.mp hxinf
    exact hXne hXbot
  have hA7Q : Nonempty ((R ⧸ O) ≃* alternatingGroup (Fin 7)) := by
    rcases hDR with ⟨_hSylow, htwo⟩ | ⟨_hSylow, hA7⟩ |
      ⟨_hSylow, K, hK, L, hLnormal, hLindex, hLmodel⟩
    · have hXbar2 : IsPGroup 2 Xbar := htwo.to_subgroup Xbar
      have hpne2 : od.p ≠ 2 := firstCase_oriented_p_odd c od
      have hcop : Nat.Coprime (Nat.card Xbar) (Nat.card Xbar) :=
        IsPGroup.coprime_card_of_ne od.p 2 hpne2
          Xbar Xbar hXbarp hXbar2
      have hcard1 : Nat.card Xbar = 1 :=
        hcop.eq_one_of_dvd (dvd_refl (Nat.card Xbar))
      have hcardpos : 1 < Nat.card Xbar :=
        (Subgroup.one_lt_card_iff_ne_bot Xbar).2 hXbarne
      omega
    · exact hA7
    · have hVbarleL : Vbar ≤ L :=
        subgroup_le_of_isPGroup_coindex_odd L hLnormal hLindex Vbar hVbar2
      have hEbarleL : Ebar ≤ L := by
        have h := perfect_subnormal_image_le_normal_odd_index
          ER hERperf hERne hERnormal.isSubnormal O hOsolv
          L hLnormal hLindex
        simpa [Ebar, O] using h.2.2.2
      have hXbarleL : Xbar ≤ L := hXbarleEbar.trans hEbarleL
      let XL : Subgroup L := Xbar.subgroupOf L
      let VL : Subgroup L := Vbar.subgroupOf L
      have hXLcyc : IsCyclic XL := isCyclic_subgroupOf hXbarleL hXbarcyc
      have hXLne : XL ≠ ⊥ := subgroupOf_ne_bot hXbarleL hXbarne
      have hXLodd : Odd (Nat.card XL) := subgroupOf_odd_card hXbarleL hXbarodd
      have hVLK : IsKleinFour VL := isKleinFour_subgroupOf hVbarleL hVbarK
      have hVLcent : VL ≤ Subgroup.centralizer (XL : Set L) :=
        centralizer_subgroupOf_le hXbarleL hVbarleL hVbarcent
      exact False.elim (no_kleinFour_cyclic_in_linear_model
        XL VL hXLcyc hXLne hXLodd hVLK hVLcent K hK hLmodel)
  obtain ⟨eQ⟩ := hA7Q
  have hEbarNormal : Ebar.Normal := by
    simpa [Ebar] using hERnormal.map q (QuotientGroup.mk'_surjective O)
  let E7 : Subgroup (alternatingGroup (Fin 7)) := Ebar.map eQ.toMonoidHom
  have hE7normal : E7.Normal := hEbarNormal.map eQ.toMonoidHom eQ.surjective
  have hE7ne : E7 ≠ ⊥ := by
    intro hbot
    apply hEbarData.1
    exact (Subgroup.map_eq_bot_iff_of_injective
      (H := Ebar) (f := eQ.toMonoidHom) eQ.injective).mp hbot
  let : IsSimpleGroup (alternatingGroup (Fin 7)) :=
    alternatingGroup.isSimpleGroup (by norm_num : 5 ≤ Nat.card (Fin 7))
  have hE7top : E7 = ⊤ :=
    (@IsSimpleGroup.eq_bot_or_eq_top_of_normal _ _ _ E7 hE7normal).resolve_left hE7ne
  have hEbarTop : Ebar = ⊤ := by
    apply (Subgroup.map_injective (f := eQ.toMonoidHom) eQ.injective)
    simpa [E7] using hE7top
  let fE : E →* R ⧸ O := q.comp (Subgroup.inclusion hEleR)
  have hfErange : fE.range = Ebar := by
    change (q.comp (Subgroup.inclusion hEleR)).range = Ebar
    rw [MonoidHom.range_comp, Subgroup.inclusion_range]
  have hfEsurj : Function.Surjective fE := by
    rw [← MonoidHom.range_eq_top, hfErange, hEbarTop]
  let OE : Subgroup E := pPrimeCore 2 E
  have hker_le : fE.ker ≤ OE := by
    intro e he
    have hq1 : q (Subgroup.inclusion hEleR e) = 1 :=
      MonoidHom.mem_ker.mp he
    have heO : Subgroup.inclusion hEleR e ∈ O :=
      (QuotientGroup.eq_one_iff (N := O) (Subgroup.inclusion hEleR e)).mp hq1
    have heOmap : (e : G) ∈ O.map R.subtype :=
      Subgroup.mem_map.mpr
        ⟨Subgroup.inclusion hEleR e, heO, Subgroup.coe_inclusion hEleR e⟩
    have heOEMap : (e : G) ∈ (pPrimeCore 2 (↥E)).map E.subtype :=
      hOcapE ⟨heOmap, e.2⟩
    rcases Subgroup.mem_map.mp heOEMap with ⟨y, hy, hye⟩
    have hyeq : y = e := Subtype.ext hye
    simpa [OE, hyeq] using hy
  let OEbar : Subgroup (R ⧸ O) := OE.map fE
  have hOEbarNormal : OEbar.Normal :=
    (inferInstance : OE.Normal).map fE hfEsurj
  have hOEbarOdd : Odd (Nat.card OEbar) :=
    Odd.of_dvd_nat
      (Nat.coprime_two_left.mp (pPrimeCore_coprime_card (p := 2) (G := ↥E)))
      (Subgroup.card_map_dvd OE fE)
  have hOEbarBot : OEbar = ⊥ := by
    let : IsSimpleGroup (R ⧸ O) := eQ.isSimpleGroup
    rcases @IsSimpleGroup.eq_bot_or_eq_top_of_normal _ _ _ OEbar hOEbarNormal with hbot | htop
    · exact hbot
    · exfalso
      have hQodd : Odd (Nat.card (R ⧸ O)) := by simpa [htop] using hOEbarOdd
      have hQcard : Nat.card (R ⧸ O) = 2520 := by
        rw [Nat.card_congr eQ.toEquiv, nat_card_alternatingGroup]
        norm_num
      rw [hQcard] at hQodd
      norm_num at hQodd
  have hOE_le_ker : OE ≤ fE.ker :=
    (Subgroup.map_eq_bot_iff OE).mp (by simpa [OEbar] using hOEbarBot)
  have hker : fE.ker = OE := le_antisymm hker_le hOE_le_ker
  let eKer : E ⧸ OE ≃* E ⧸ fE.ker :=
    QuotientGroup.quotientMulEquivOfEq hker.symm
  let eSurj : E ⧸ fE.ker ≃* R ⧸ O :=
    QuotientGroup.quotientKerEquivOfSurjective fE hfEsurj
  have hA7E : Nonempty (E ⧸ pPrimeCore 2 E ≃* alternatingGroup (Fin 7)) :=
    ⟨(eKer.trans eSurj).trans eQ⟩
  exact ⟨hU, fd, Q, M, X, hMmax, hMN, hSM, hV2, hXleE, hXne,
    hXcyc, hXp, hXleP, hXinv, hXcent, hDE, hA7E⟩

/-- In the cyclic two-core subcase, the quotient of the selected component
layer by its odd core is `A₇`; the full inverted odd and Klein-four package
is retained for the subsequent A₇ calculations. -/
public theorem firstCase_cyclic_layer_quotient_isASeven
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0) :
    ∃ od : FirstCaseOrientedPrimeData c,
      ∃ hU : od.d.bg.U = fittingSubgroupOf od.d.bg.U ⊔ od.d.bg.B,
        ∃ fd : FirstCaseFourData c od.d,
          ∃ Q : Sylow od.p ↥od.d.bg.B,
            ∃ M : Subgroup G, ∃ X : Subgroup G,
              IsCoatom M ∧
                Subgroup.normalizer
                  (sylowCarrier (firstCase_P2_sylow c od hU Q) : Set G) ≤ M ∧
                  (c.S : Subgroup G) ≤ M ∧
                    fd.V2 ≤ componentLayerOf M ∧
                      X ≤ componentLayerOf M ∧ X ≠ ⊥ ∧ IsCyclic X ∧
                        IsPGroup od.p X ∧
                        X ≤ qCoreOf od.d.bg.U od.p ∧
                        BenderGlauberman.IsInvertedBy od.d.bg.t2 X ∧
                          X ≤ Subgroup.centralizer (fd.V1 : Set G) ∧
                            IsDGroup (↥(componentLayerOf M)) ∧
                              Nonempty ((componentLayerOf M) ⧸
                                pPrimeCore 2 (componentLayerOf M) ≃*
                                  alternatingGroup (Fin 7)) := by
  classical
  have hHhat : c.Hhat = c.H := cyclicCore_hhat_eq hmin c hcyclic
  obtain ⟨od⟩ := exists_firstCaseOrientedPrimeData hmin c hfirst hHhat
  obtain ⟨hU, fd, Q, M, X, hMmax, hMN, hSM, hV2, hXleE, hXne,
    hXcyc, hXp, hXleP, hXinv, hXcent, hDE, hA7E⟩ :=
    firstCase_cyclic_layer_quotient_isASeven_of_od hmin c hfirst hcyclic od
  exact ⟨od, hU, fd, Q, M, X, hMmax, hMN, hSM, hV2, hXleE, hXne,
    hXcyc, hXp, hXleP, hXinv, hXcent, hDE, hA7E⟩

/-- In the cyclic two-core subcase the oriented prime of the given
oriented prime data is forced to be `3`. -/
public theorem firstCase_cyclic_oriented_prime_eq_three
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0)
    (od : FirstCaseOrientedPrimeData c) :
    od.p = 3 := by
  obtain ⟨_hU, fd, _Q, M, X, hMmax, _hMN, _hSM, hV2,
    hXleE, hXne, _hXcyc, hXp, _hXleP, hXinv, hXcent, _hDE, hA7⟩ :=
    firstCase_cyclic_layer_quotient_isASeven_of_od hmin c hfirst hcyclic od
  exact firstCase_cyclic_oriented_prime_eq_three_of_aSeven_layer
    hmin c hfirst hcyclic od fd M X hMmax hV2 hXleE hXne hXp hXinv hXcent hA7

/-- In the cyclic two-core subcase the forced A₇ layer quotient implies
that the oriented prime is `3`. -/
public theorem firstCase_cyclic_layer_p_eq_three
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0) :
    ∃ od : FirstCaseOrientedPrimeData c, od.p = 3 := by
  obtain ⟨od⟩ :=
    firstCase_cyclic_layer_quotient_isASeven hmin c hfirst hcyclic
  exact ⟨od, firstCase_cyclic_oriented_prime_eq_three
    hmin c hfirst hcyclic od⟩

end CFSG.GorensteinWalter
