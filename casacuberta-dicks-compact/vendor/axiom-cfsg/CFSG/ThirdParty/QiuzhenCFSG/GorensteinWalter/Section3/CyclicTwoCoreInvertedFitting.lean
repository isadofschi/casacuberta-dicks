/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section3/CyclicTwoCoreInvertedFitting.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import Mathlib.Algebra.Group.Defs
public import Mathlib.Basic.Finite.Defs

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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.CentralizerControl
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Infra
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma28Helpers
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreFitting
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreKleinFour
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCorePrime
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreReflectionsInvert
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
import all CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.CentralizerControl
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# Cyclic first case: inversion corollaries on `F(U)`

From Step C and the nilpotent decomposition
`F(U) = O₃(U) × O₃′(F(U))`, this module derives the inversion identities
needed for the Theorem-C A₇-model inputs:

1. `I₂ = F(U)` (both `O₃(U)` and `O₃′(F(U))` are inverted by `t₂`);
2. `I₁ = O₃′(F(U))` (the part of `F(U)` inverted by `t₁`);
3. `C_{F(U)}(t₁) = O₃(U)`;
4. `B ∩ F(U) = ⊥`;
5. `F(U)` is abelian.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- The `p'`-part of `F(U)` lies in `X` provided every `q`-core of `U`
with `q ≠ p` lies in `X`. -/
private theorem pPrimeCore_map_le_of_qCore_le_ne
    {G : Type u} [Group G] [Finite G]
    (U : Subgroup G) (p : ℕ) [Fact p.Prime]
    (X : Subgroup G)
    (hqX : ∀ q : ℕ, q.Prime → q ≠ p → qCoreOf U q ≤ X) :
    ((pPrimeCore p (fittingSubgroup U)).map (fittingSubgroup U).subtype).map U.subtype ≤ X := by
  classical
  let : Fintype G := Fintype.ofFinite G
  let F0 : Subgroup U := fittingSubgroup U
  let Q : Subgroup G := ((pPrimeCore p F0).map F0.subtype).map U.subtype
  have hQleF : Q ≤ fittingSubgroupOf U := by
    intro x hx
    rcases (Subgroup.mem_map).1 hx with ⟨y, hy, rfl⟩
    rcases (Subgroup.mem_map).1 hy with ⟨z, hz, rfl⟩
    exact Subgroup.mem_map.mpr ⟨(F0.subtype z : U), z.2, rfl⟩
  have hFnil : Group.IsNilpotent (↥(fittingSubgroupOf U)) := fittingSubgroupOf_isNilpotent U
  have : Group.IsNilpotent (↥(fittingSubgroupOf U)) := hFnil
  have hQFnil : Group.IsNilpotent (↥(Q.subgroupOf (fittingSubgroupOf U))) := by infer_instance
  have : Group.IsNilpotent (↥(Q.subgroupOf (fittingSubgroupOf U))) := hQFnil
  have hQnil : Group.IsNilpotent (↥Q) :=
    Group.nilpotent_of_mulEquiv (G := ↥(Q.subgroupOf (fittingSubgroupOf U))) (G' := ↥Q)
      (Subgroup.subgroupOfEquivOfLe hQleF)
  have : Group.IsNilpotent (↥Q) := hQnil
  have hnilTopQ : Group.IsNilpotent (↥(⊤ : Subgroup Q)) :=
    Group.nilpotent_of_mulEquiv (G := Q) (G' := ↥(⊤ : Subgroup Q))
      (Subgroup.topEquiv.symm : Q ≃* ↥(⊤ : Subgroup Q))
  have htopQ : (⊤ : Subgroup Q) ≤
      ⨆ (q : (Nat.card Q).primeFactors.attach), pCore q.1 Q :=
    normal_nilpotent_le_sup_pCore (G := Q) (N := ⊤) inferInstance hnilTopQ
  have hmapQ : (⊤ : Subgroup Q).map Q.subtype ≤
      ⨆ (q : (Nat.card Q).primeFactors.attach), (pCore q.1 Q).map Q.subtype := by
    calc
      (⊤ : Subgroup Q).map Q.subtype ≤
          ((⨆ (q : (Nat.card Q).primeFactors.attach), pCore q.1 Q).map Q.subtype) :=
            Subgroup.map_mono htopQ
      _ = ⨆ (q : (Nat.card Q).primeFactors.attach), (pCore q.1 Q).map Q.subtype := by
        rw [Subgroup.map_iSup]
  have hqle (q : (Nat.card Q).primeFactors.attach) :
      (pCore q.1 Q).map Q.subtype ≤ qCoreOf U q.1 := by
    let A : Subgroup G := (pCore q.1 Q).map Q.subtype
    have hAp : IsPGroup q.1 A :=
      (pCore_isPGroup (G := Q) (p := q.1)).map Q.subtype
    have hAF : A ≤ fittingSubgroupOf U :=
      (Subgroup.map_subtype_le (H := Q) (pCore q.1 Q)).trans hQleF
    have hAq : A ≤ qCoreOf U q.1 := by
      simpa [A] using (pSubgroup_le_qCoreOf_of_le_fittingSubgroupOf U q.1 A hAp hAF)
    simpa [A] using hAq
  have hQeq : (⊤ : Subgroup Q).map Q.subtype = Q := by
    simpa [MonoidHom.range_eq_map] using (Subgroup.range_subtype (H := Q))
  have hQleX : Q ≤ X := by
    calc
      Q = (⊤ : Subgroup Q).map Q.subtype := hQeq.symm
      _ ≤ ⨆ (q : (Nat.card Q).primeFactors.attach), (pCore q.1 Q).map Q.subtype := hmapQ
      _ ≤ ⨆ (q : (Nat.card Q).primeFactors.attach), qCoreOf U q.1 := by
        exact iSup_mono (fun q => hqle q)
      _ ≤ X := by
        refine iSup_le (fun q => ?_)
        have hqcard : (q : ℕ) ∣ Nat.card (↥Q) := (Nat.mem_primeFactors.mp q.1.2).2.1
        have hcop : Nat.Coprime p (Nat.card (↥Q)) := pPrimeCore_map_card_coprime U p
        have hndvd : ¬ p ∣ Nat.card (↥Q) :=
          (Fact.out : Nat.Prime p).coprime_iff_not_dvd.mp hcop
        have hne : (q : ℕ) ≠ p := by
          intro hqp
          exact hndvd (by simpa [hqp] using hqcard)
        exact hqX q.1 (Nat.prime_of_mem_primeFactors q.1.2) hne
  simpa [Q] using hQleX

/-- The full `p'`-part of `F(U)` lies in `X` provided every `q`-core of
`U` lies in `X`, including `q = p`. -/
private theorem pPrimeCore_map_le_of_qCore_le
    {G : Type u} [Group G] [Finite G]
    (U : Subgroup G) (p : ℕ) [Fact p.Prime]
    (X : Subgroup G)
    (hpX : qCoreOf U p ≤ X)
    (hqX : ∀ q : ℕ, q.Prime → q ≠ p → qCoreOf U q ≤ X) :
    ((pPrimeCore p (fittingSubgroup U)).map (fittingSubgroup U).subtype).map U.subtype ≤ X := by
  classical
  let : Fintype G := Fintype.ofFinite G
  let F0 : Subgroup U := fittingSubgroup U
  let φ : F0 →* G := U.subtype.comp F0.subtype
  have hnil : Group.IsNilpotent (↥(pPrimeCore p F0)) := by infer_instance
  have hNle : pPrimeCore p F0 ≤
      ⨆ (q : (Nat.card F0).primeFactors.attach), pCore q.1 F0 :=
    normal_nilpotent_le_sup_pCore (G := F0) (N := pPrimeCore p F0) inferInstance hnil
  have hmap : ((pPrimeCore p F0).map φ) ≤
      ⨆ (q : (Nat.card F0).primeFactors.attach), (pCore q.1 F0).map φ := by
    calc
      (pPrimeCore p F0).map φ ≤
          ((⨆ (q : (Nat.card F0).primeFactors.attach), pCore q.1 F0).map φ) :=
            Subgroup.map_mono hNle
      _ = ⨆ (q : (Nat.card F0).primeFactors.attach), (pCore q.1 F0).map φ := by
        rw [Subgroup.map_iSup]
  have hcore (q : (Nat.card F0).primeFactors.attach) :
      (pCore q.1 F0).map φ = qCoreOf U q.1 := by
    dsimp [φ]
    rw [← Subgroup.map_map (K := pCore q.1 F0) U.subtype F0.subtype]
    rw [pCore_fittingSubgroup_map_eq_pCore U q.1]
    rfl
  have hle : (pPrimeCore p F0).map φ ≤ X := by
    calc
      (pPrimeCore p F0).map φ ≤
          ⨆ (q : (Nat.card F0).primeFactors.attach), (pCore q.1 F0).map φ := hmap
      _ ≤ ⨆ (q : (Nat.card F0).primeFactors.attach), qCoreOf U q.1 := by
        exact iSup_mono (fun q => by rw [hcore q])
      _ ≤ X := by
        refine iSup_le (fun q => ?_)
        by_cases hqp : q.1 = p
        · simpa [hqp] using hpX
        · exact hqX q.1 (Nat.prime_of_mem_primeFactors q.1.2) hqp
  simpa [φ, Subgroup.map_map] using hle

/-- The ambient `p'`-part of `F(U)` equals the image of the `p'`-core of
the ambient Fitting subgroup. -/
private theorem pPrimeCore_fittingSubgroupOf_map_eq
    {G : Type u} [Group G] [Finite G]
    (U : Subgroup G) (p : ℕ) [Fact p.Prime] :
    ((pPrimeCore p (fittingSubgroup U)).map (fittingSubgroup U).subtype).map U.subtype =
      (pPrimeCore p (↥(fittingSubgroupOf U))).map (fittingSubgroupOf U).subtype := by
  classical
  let F0 : Subgroup U := fittingSubgroup U
  let F : Subgroup G := fittingSubgroupOf U
  let e : F0 ≃* ↥F := F0.equivMapOfInjective U.subtype U.subtype_injective
  have hiso : (pPrimeCore p F0).map e.toMonoidHom = pPrimeCore p (↥F) :=
    pPrimeCore_map_iso (p := p) (G := F0) (G' := ↥F) (f := e)
  have hcomp : U.subtype.comp F0.subtype = F.subtype.comp e.toMonoidHom := by
    apply MonoidHom.ext
    intro x
    rfl
  calc
    ((pPrimeCore p F0).map F0.subtype).map U.subtype =
        (pPrimeCore p F0).map (U.subtype.comp F0.subtype) := by
          rw [Subgroup.map_map]
    _ = (pPrimeCore p F0).map (F.subtype.comp e.toMonoidHom) := by rw [hcomp]
    _ = ((pPrimeCore p F0).map e.toMonoidHom).map F.subtype := by
          rw [Subgroup.map_map]
    _ = (pPrimeCore p (↥F)).map F.subtype := by rw [hiso]

/-- An odd-order subgroup inverted by an involution meets its centralizer
trivially. -/
private theorem inverted_odd_subgroup_inf_centralizerIn_eq_bot
    {G : Type u} [Group G] [Finite G]
    (F X : Subgroup G) (t : G)
    (hodd : Nat.Coprime 2 (Nat.card X))
    (hinv : ∀ x : G, x ∈ X → t * x * t⁻¹ = x⁻¹) :
    X ⊓ centralizerIn F t = ⊥ := by
  apply le_bot_iff.mp
  intro x hx
  have hxX : x ∈ X := (Subgroup.mem_inf.mp hx).1
  have hxC : x ∈ centralizerIn F t := (Subgroup.mem_inf.mp hx).2
  have hxC' : x ∈ F ⊓ Subgroup.centralizer ({t} : Set G) := by
    simpa [centralizerIn] using hxC
  have hxfix : t * x * t⁻¹ = x := by
    have hcomm : x * t = t * x :=
      ((Subgroup.mem_centralizer_iff.mp hxC'.2) t (by simp)).symm
    calc
      t * x * t⁻¹ = (x * t) * t⁻¹ := by rw [hcomm]
      _ = x := by group
  have hxinv : t * x * t⁻¹ = x⁻¹ := hinv x hxX
  have hxinv_eq : x⁻¹ = x := hxinv.symm.trans hxfix
  have hx2 : x * x = 1 := by
    calc
      x * x = x⁻¹ * x := by rw [hxinv_eq]
      _ = 1 := by simp
  have hord2 : orderOf x ∣ 2 :=
    (orderOf_dvd_iff_pow_eq_one (x := x) (n := 2)).2 (by simpa [pow_two] using hx2)
  have hordX : orderOf x ∣ Nat.card X := Subgroup.orderOf_dvd_natCard X hxX
  exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes hodd hord2 hordX)

/-- `I₁` has order coprime to `3`: any 3-element of `I₁` would lie in
`O₃(U)`, be centralized and inverted by `t₁`, hence be trivial. -/
private theorem firstCase_cyclic_I1_card_coprime_three
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G)
    (od : FirstCaseOrientedPrimeData c)
    (hp3 : od.p = 3) :
    Nat.Coprime 3 (Nat.card (↥od.d.I1)) := by
  classical
  let : Fintype G := Fintype.ofFinite G
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hUeq : c.U = od.d.bg.U := firstCase_U_eq_bg_U c od.d
  have hFUeq : c.FU = fittingSubgroupOf od.d.bg.U := by
    change fittingSubgroupOf c.U = fittingSubgroupOf od.d.bg.U
    rw [hUeq]
  by_contra hnot
  have h3dvd : 3 ∣ Nat.card (↥od.d.I1) := by
    by_contra hndvd
    exact hnot ((Nat.prime_three.coprime_iff_not_dvd).2 hndvd)
  obtain ⟨x, hx3⟩ := exists_prime_orderOf_dvd_card' (G := ↥od.d.I1) 3 h3dvd
  let xG : G := x
  have hxI : xG ∈ od.d.I1 := x.2
  have hx3G : orderOf xG = 3 := by
    change orderOf (x : G) = 3
    simpa [Subgroup.orderOf_coe] using hx3
  have hxFU : xG ∈ c.FU := od.d.I1_hall.1 hxI
  have hxF : xG ∈ fittingSubgroupOf od.d.bg.U := by
    rwa [hFUeq] at hxFU
  have hXp : IsPGroup 3 (Subgroup.zpowers xG) :=
    IsPGroup.of_card (n := 1) (by
      rw [Nat.card_zpowers, hx3G]
      norm_num)
  have hXleF : Subgroup.zpowers xG ≤ fittingSubgroupOf od.d.bg.U :=
    Subgroup.zpowers_le.mpr hxF
  have hXleP : Subgroup.zpowers xG ≤ qCoreOf od.d.bg.U 3 :=
    pSubgroup_le_qCoreOf_of_le_fittingSubgroupOf od.d.bg.U 3
      (Subgroup.zpowers xG) hXp hXleF
  have hxP : xG ∈ qCoreOf od.d.bg.U 3 := hXleP (Subgroup.mem_zpowers xG)
  have ht1C : od.d.bg.t1 ∈ Subgroup.centralizer
      (qCoreOf od.d.bg.U 3 : Set G) := by
    simpa [hp3] using firstCase_t1_centralizes_primeCore c od
  have hcomm : xG * od.d.bg.t1 = od.d.bg.t1 * xG :=
    (Subgroup.mem_centralizer_iff.mp ht1C) xG hxP
  have hcent : od.d.bg.t1 * xG * od.d.bg.t1⁻¹ = xG := by
    calc
      od.d.bg.t1 * xG * od.d.bg.t1⁻¹ = (xG * od.d.bg.t1) * od.d.bg.t1⁻¹ := by rw [hcomm]
      _ = xG := by group
  have hxInvSet : xG ∈ invertedElements c.U od.d.bg.t1 := by
    rw [← od.d.I1_inverted]
    exact hxI
  have hinv : od.d.bg.t1 * xG * od.d.bg.t1⁻¹ = xG⁻¹ := by
    simpa [hUeq] using hxInvSet.2
  have hxinv_eq : xG⁻¹ = xG := hinv.symm.trans hcent
  have hx2 : xG * xG = 1 := by
    calc
      xG * xG = xG⁻¹ * xG := by rw [hxinv_eq]
      _ = 1 := by simp
  have hord2 : orderOf xG ∣ 2 :=
    (orderOf_dvd_iff_pow_eq_one (x := xG) (n := 2)).2 (by simpa [pow_two] using hx2)
  have h3dvd2 : (3 : ℕ) ∣ 2 := by simp [hx3G] at hord2
  norm_num at h3dvd2

/-- `I₂ = F(U)`: `t₂` inverts all of the Fitting subgroup. -/
public theorem firstCase_cyclic_I2_eq_FU_of_a7
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (od : FirstCaseOrientedPrimeData c)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0)
    (hU : od.d.bg.U = fittingSubgroupOf od.d.bg.U ⊔ od.d.bg.B)
    (Q : Sylow od.p ↥od.d.bg.B)
    (M : Subgroup G) (hMmax : IsCoatom M)
    (hMN : Subgroup.normalizer
      (sylowCarrier (firstCase_P2_sylow c od hU Q) : Set G) ≤ M)
    (hSM : (c.S : Subgroup G) ≤ M)
    (fd : FirstCaseFourData c od.d)
    (hV2 : fd.V2 ≤ componentLayerOf M)
    (hA7 : Nonempty ((componentLayerOf M) ⧸
      pPrimeCore 2 (componentLayerOf M) ≃* alternatingGroup (Fin 7)))
    (hp3 : od.p = 3) :
    od.d.I2 = c.FU := by
  classical
  let : Fintype G := Fintype.ofFinite G
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hUeq : c.U = od.d.bg.U := firstCase_U_eq_bg_U c od.d
  have hFUeq : c.FU = fittingSubgroupOf od.d.bg.U := by
    change fittingSubgroupOf c.U = fittingSubgroupOf od.d.bg.U
    rw [hUeq]
  have hPleI2 : qCoreOf od.d.bg.U 3 ≤ od.d.I2 := by
    have hq : qCoreOf c.U 3 = qCoreOf od.d.bg.U 3 := by rw [hUeq]
    simpa [hq, hp3] using od.primeCore_le_I2
  have hqle (q : ℕ) (hq : q.Prime) (hne : q ≠ 3) :
      qCoreOf od.d.bg.U q ≤ od.d.I2 := by
    by_cases hbot : qCoreOf od.d.bg.U q = ⊥
    · intro x hx
      have hx1 : x = 1 := Subgroup.mem_bot.mp (by simpa [hbot] using hx)
      subst x
      exact od.d.I2.one_mem
    · exact (firstCase_cyclic_reflections_invert_qCore_of_ne_three
        hmin c od hfirst hcyclic hU Q M hMmax hMN hSM fd hV2 hA7 hp3 hq hbot hne).2
  have hQleI2 : ((pPrimeCore 3 (fittingSubgroup od.d.bg.U)).map
      (fittingSubgroup od.d.bg.U).subtype).map od.d.bg.U.subtype ≤ od.d.I2 :=
    pPrimeCore_map_le_of_qCore_le od.d.bg.U 3 od.d.I2 hPleI2 hqle
  apply le_antisymm
  · exact od.d.I2_hall.1
  · rw [hFUeq, fittingSubgroupOf_eq_qCore_sup_pPrimeCore_map od.d.bg.U 3]
    exact sup_le hPleI2 hQleI2

/-- `I₁ = O₃′(F(U))`: the part of `F(U)` inverted by `t₁`. -/
public theorem firstCase_cyclic_I1_eq_pPrimeCore_fittingSubgroupOf_of_a7
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (od : FirstCaseOrientedPrimeData c)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0)
    (hU : od.d.bg.U = fittingSubgroupOf od.d.bg.U ⊔ od.d.bg.B)
    (Q : Sylow od.p ↥od.d.bg.B)
    (M : Subgroup G) (hMmax : IsCoatom M)
    (hMN : Subgroup.normalizer
      (sylowCarrier (firstCase_P2_sylow c od hU Q) : Set G) ≤ M)
    (hSM : (c.S : Subgroup G) ≤ M)
    (fd : FirstCaseFourData c od.d)
    (hV2 : fd.V2 ≤ componentLayerOf M)
    (hA7 : Nonempty ((componentLayerOf M) ⧸
      pPrimeCore 2 (componentLayerOf M) ≃* alternatingGroup (Fin 7)))
    (hp3 : od.p = 3) :
    od.d.I1 =
      ((pPrimeCore 3 (fittingSubgroup od.d.bg.U)).map
        (fittingSubgroup od.d.bg.U).subtype).map od.d.bg.U.subtype := by
  classical
  let : Fintype G := Fintype.ofFinite G
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  let U : Subgroup G := od.d.bg.U
  let F : Subgroup G := fittingSubgroupOf U
  let Q3 : Subgroup G :=
    ((pPrimeCore 3 (fittingSubgroup U)).map (fittingSubgroup U).subtype).map U.subtype
  have hUeq : c.U = od.d.bg.U := firstCase_U_eq_bg_U c od.d
  have hFUeq : c.FU = fittingSubgroupOf od.d.bg.U := by
    change fittingSubgroupOf c.U = fittingSubgroupOf od.d.bg.U
    rw [hUeq]
  have hr1 : c.IsReflection od.d.bg.t1 := by
    constructor
    · simpa [od.d.S_eq] using od.d.bg.t1_mem_S
    · simpa [od.d.S0_eq] using od.d.bg.t1_not_mem_S0
  have hI1data := centralizerSetup_reflection_invertedSubgroup_abelian_normal
    c hr1 od.d.I1_inverted
  have hI1leF : od.d.I1 ≤ F := by
    simpa [F, hFUeq] using hI1data.2.2
  have hI1cop3 := firstCase_cyclic_I1_card_coprime_three c od hp3
  have hI1normF : (od.d.I1.subgroupOf F).Normal := by
    rw [Subgroup.normal_subgroupOf_iff_le_normalizer hI1leF]
    intro x hx
    exact (le_normalizer_of_isNormalIn hI1data.2.1)
      (by simpa [hUeq] using (fittingSubgroupOf_le U hx))
  have : (od.d.I1.subgroupOf F).Normal := hI1normF
  have hI1leQ' : od.d.I1 ≤ (pPrimeCore 3 (↥F)).map F.subtype :=
    subgroupOf_le_pPrimeCore_map (H := F) (K := od.d.I1) hI1leF hI1cop3
  have hI1leQ : od.d.I1 ≤ Q3 := by
    have hQeq : ((pPrimeCore 3 (fittingSubgroup U)).map (fittingSubgroup U).subtype).map
        U.subtype = (pPrimeCore 3 (↥F)).map F.subtype :=
      pPrimeCore_fittingSubgroupOf_map_eq U 3
    simpa [Q3] using hQeq ▸ hI1leQ'
  have hqle (q : ℕ) (hq : q.Prime) (hne : q ≠ 3) :
      qCoreOf U q ≤ od.d.I1 := by
    by_cases hbot : qCoreOf U q = ⊥
    · intro x hx
      have hx1 : x = 1 := Subgroup.mem_bot.mp (by simpa [hbot] using hx)
      subst x
      exact od.d.I1.one_mem
    · exact (firstCase_cyclic_reflections_invert_qCore_of_ne_three
        hmin c od hfirst hcyclic hU Q M hMmax hMN hSM fd hV2 hA7 hp3 hq hbot hne).1
  have hQleI1 : Q3 ≤ od.d.I1 := by
    simpa [Q3] using (pPrimeCore_map_le_of_qCore_le_ne U 3 od.d.I1 hqle)
  exact le_antisymm hI1leQ hQleI1

/-- `C_{F(U)}(t₁) = O₃(U)`. -/
public theorem firstCase_cyclic_centralizer_FU_t1_eq_threeCore_of_a7
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (od : FirstCaseOrientedPrimeData c)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0)
    (hU : od.d.bg.U = fittingSubgroupOf od.d.bg.U ⊔ od.d.bg.B)
    (Q : Sylow od.p ↥od.d.bg.B)
    (M : Subgroup G) (hMmax : IsCoatom M)
    (hMN : Subgroup.normalizer
      (sylowCarrier (firstCase_P2_sylow c od hU Q) : Set G) ≤ M)
    (hSM : (c.S : Subgroup G) ≤ M)
    (fd : FirstCaseFourData c od.d)
    (hV2 : fd.V2 ≤ componentLayerOf M)
    (hA7 : Nonempty ((componentLayerOf M) ⧸
      pPrimeCore 2 (componentLayerOf M) ≃* alternatingGroup (Fin 7)))
    (hp3 : od.p = 3) :
    centralizerIn c.FU od.d.bg.t1 = qCoreOf od.d.bg.U 3 := by
  classical
  let : Fintype G := Fintype.ofFinite G
  let : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  let U : Subgroup G := od.d.bg.U
  let F : Subgroup G := fittingSubgroupOf U
  let P : Subgroup G := qCoreOf U 3
  let Q3 : Subgroup G :=
    ((pPrimeCore 3 (fittingSubgroup U)).map (fittingSubgroup U).subtype).map U.subtype
  let A : Subgroup G := centralizerIn F od.d.bg.t1
  have hUeq : c.U = od.d.bg.U := firstCase_U_eq_bg_U c od.d
  have hFUeq : c.FU = fittingSubgroupOf od.d.bg.U := by
    change fittingSubgroupOf c.U = fittingSubgroupOf od.d.bg.U
    rw [hUeq]
  have ht1C : od.d.bg.t1 ∈ Subgroup.centralizer (P : Set G) := by
    simpa [P, hp3] using firstCase_t1_centralizes_primeCore c od
  have hPleA : P ≤ A := by
    intro x hx
    refine ⟨fstar_qCoreOf_le_fittingSubgroupOf U 3
      (by simpa [hp3] using od.p_prime) hx, ?_⟩
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq).mpr
      ((Subgroup.mem_centralizer_iff.mp ht1C) x hx)
  have hAsplit : A = P ⊔ (A ⊓ Q3) := by
    simpa [A, P, Q3] using
      (centralizerIn_fittingSubgroupOf_eq_pCore_sup_inter_pPrimeCore
        U 3 od.d.bg.t1 hPleA)
  have hqle (q : ℕ) (hq : q.Prime) (hne : q ≠ 3) :
      qCoreOf U q ≤ od.d.I1 := by
    by_cases hbot : qCoreOf U q = ⊥
    · intro x hx
      have hx1 : x = 1 := Subgroup.mem_bot.mp (by simpa [hbot] using hx)
      subst x
      exact od.d.I1.one_mem
    · exact (firstCase_cyclic_reflections_invert_qCore_of_ne_three
        hmin c od hfirst hcyclic hU Q M hMmax hMN hSM fd hV2 hA7 hp3 hq hbot hne).1
  have hQleI1 : Q3 ≤ od.d.I1 := by
    simpa [Q3] using (pPrimeCore_map_le_of_qCore_le_ne U 3 od.d.I1 hqle)
  have hQinv : ∀ x : G, x ∈ Q3 → od.d.bg.t1 * x * od.d.bg.t1⁻¹ = x⁻¹ := by
    intro x hxQ
    have hxI : x ∈ od.d.I1 := hQleI1 hxQ
    have hxInvSet : x ∈ invertedElements c.U od.d.bg.t1 := by
      rw [← od.d.I1_inverted]
      exact hxI
    simpa [hUeq] using hxInvSet.2
  have hQleU : Q3 ≤ U := by
    intro x hx
    rcases (Subgroup.mem_map).1 hx with ⟨y, hy, rfl⟩
    exact y.2
  have hQodd : Nat.Coprime 2 (Nat.card Q3) := by
    have hUcop : Nat.Coprime 2 (Nat.card (↥U)) := BenderGlauberman.U_coprime_two od.d.bg
    exact hUcop.coprime_dvd_right (Subgroup.card_dvd_of_le hQleU)
  have hAQbot : A ⊓ Q3 = ⊥ := by
    simpa [A, inf_comm] using (inverted_odd_subgroup_inf_centralizerIn_eq_bot F Q3
      od.d.bg.t1 hQodd hQinv)
  have hAeq : A = P := by
    rw [hAsplit]
    simp [hAQbot]
  simpa [F, P, hFUeq] using hAeq

/-- `B ∩ F(U) = ⊥`. -/
public theorem firstCase_cyclic_B_inter_FU_eq_bot_of_a7
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (od : FirstCaseOrientedPrimeData c)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0)
    (hU : od.d.bg.U = fittingSubgroupOf od.d.bg.U ⊔ od.d.bg.B)
    (Q : Sylow od.p ↥od.d.bg.B)
    (M : Subgroup G) (hMmax : IsCoatom M)
    (hMN : Subgroup.normalizer
      (sylowCarrier (firstCase_P2_sylow c od hU Q) : Set G) ≤ M)
    (hSM : (c.S : Subgroup G) ≤ M)
    (fd : FirstCaseFourData c od.d)
    (hV2 : fd.V2 ≤ componentLayerOf M)
    (hA7 : Nonempty ((componentLayerOf M) ⧸
      pPrimeCore 2 (componentLayerOf M) ≃* alternatingGroup (Fin 7)))
    (hp3 : od.p = 3) :
    od.d.bg.B ⊓ c.FU = ⊥ := by
  classical
  let : Fintype G := Fintype.ofFinite G
  let : BenderGlauberman.Hyp11KData od.d.bg := firstCaseBGKData hmin c od.d
  have hI2FU : od.d.I2 = c.FU :=
    firstCase_cyclic_I2_eq_FU_of_a7 hmin c od hfirst hcyclic hU Q M hMmax hMN hSM
      fd hV2 hA7 hp3
  have hUeq : c.U = od.d.bg.U := firstCase_U_eq_bg_U c od.d
  have hUcop : Nat.Coprime 2 (Nat.card (↥od.d.bg.U)) := BenderGlauberman.U_coprime_two od.d.bg
  have hFUleU : c.FU ≤ od.d.bg.U := by
    intro x hx
    have hxU : x ∈ c.U := by
      have hxFU' : x ∈ (fittingSubgroup c.U).map c.U.subtype := by
        simpa [CentralizerSetup.FU, GorensteinWalter.fittingSubgroupOf] using hx
      rcases (Subgroup.mem_map).1 hxFU' with ⟨y, hy, rfl⟩
      exact y.2
    simpa [hUeq] using hxU
  have hFUodd : Nat.Coprime 2 (Nat.card (↥c.FU)) :=
    hUcop.coprime_dvd_right (Subgroup.card_dvd_of_le hFUleU)
  apply le_bot_iff.mp
  intro x hx
  have hxB : x ∈ od.d.bg.B := (Subgroup.mem_inf.mp hx).1
  have hxF : x ∈ c.FU := (Subgroup.mem_inf.mp hx).2
  have hxI2 : x ∈ od.d.I2 := by rwa [← hI2FU] at hxF
  have hxInvSet : x ∈ invertedElements c.U od.d.bg.t2 := by
    rw [← od.d.I2_inverted]
    exact hxI2
  have hxinv : od.d.bg.t2 * x * od.d.bg.t2⁻¹ = x⁻¹ := by
    simpa [hUeq] using hxInvSet.2
  have hxB2 : x ∈ od.d.bg.B2 :=
    BenderGlauberman.theoremC_mem_B2_of_mem_B od.d.bg hxB
  have hxfix : od.d.bg.t2 * x * od.d.bg.t2⁻¹ = x :=
    BenderGlauberman.theoremC_fixed_by_t2_of_mem_B2 od.d.bg hxB2
  have hxinv_eq : x⁻¹ = x := hxinv.symm.trans hxfix
  have hx2 : x * x = 1 := by
    calc
      x * x = x⁻¹ * x := by rw [hxinv_eq]
      _ = 1 := by simp
  have hord2 : orderOf x ∣ 2 :=
    (orderOf_dvd_iff_pow_eq_one (x := x) (n := 2)).2 (by simpa [pow_two] using hx2)
  have hordF : orderOf x ∣ Nat.card (↥c.FU) := Subgroup.orderOf_dvd_natCard c.FU hxF
  exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes hFUodd hord2 hordF)

/-- `F(U)` is abelian. -/
public theorem firstCase_cyclic_FU_abelian_of_a7
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (od : FirstCaseOrientedPrimeData c)
    (hfirst : FirstCase c)
    (hcyclic : twoCoreOf c.Hhat ≤ c.S0)
    (hU : od.d.bg.U = fittingSubgroupOf od.d.bg.U ⊔ od.d.bg.B)
    (Q : Sylow od.p ↥od.d.bg.B)
    (M : Subgroup G) (hMmax : IsCoatom M)
    (hMN : Subgroup.normalizer
      (sylowCarrier (firstCase_P2_sylow c od hU Q) : Set G) ≤ M)
    (hSM : (c.S : Subgroup G) ≤ M)
    (fd : FirstCaseFourData c od.d)
    (hV2 : fd.V2 ≤ componentLayerOf M)
    (hA7 : Nonempty ((componentLayerOf M) ⧸
      pPrimeCore 2 (componentLayerOf M) ≃* alternatingGroup (Fin 7)))
    (hp3 : od.p = 3) :
    IsMulCommutative (↥c.FU) := by
  classical
  let : Fintype G := Fintype.ofFinite G
  have hI2FU : od.d.I2 = c.FU :=
    firstCase_cyclic_I2_eq_FU_of_a7 hmin c od hfirst hcyclic hU Q M hMmax hMN hSM
      fd hV2 hA7 hp3
  have hK2abel : IsMulCommutative (↥((firstCaseBGKData hmin c od.d).K2)) :=
    (firstCase_cyclic_K2_abelian_normal hmin c od.d).1
  change IsMulCommutative (↥od.d.I2) at hK2abel
  rw [← hI2FU]
  exact hK2abel

end CFSG.GorensteinWalter
