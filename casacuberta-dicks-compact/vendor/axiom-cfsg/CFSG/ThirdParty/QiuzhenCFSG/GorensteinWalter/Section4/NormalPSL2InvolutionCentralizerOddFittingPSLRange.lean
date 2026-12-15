/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/NormalPSL2InvolutionCentralizerOddFittingPSLRange.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `zpow_*` lemmas qualified with `_root_` (ambiguous with `Matrix.` under `open Matrix`).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.FiniteFieldPrimeOrderFixedSubfield
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.NormalPSL2ToPGammaL2Apply
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGL2DerivedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2NormalExtension
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2WeakFittingFieldProjection
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarCommute
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.PGammaL2InnerReflectedTorusPComplementFixed
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.PSL2ReflectedTorusCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseCentralizerSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentCentralSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseLinearFittingExtraction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCasePSL2FittingCentralizes
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCasePSL2QuotientTorusCard
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseReflectedTorusNormalizer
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
public import Mathlib.Algebra.Field.Defs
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
public import Mathlib.Algebra.Order.Ring.GeomSum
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
public import Mathlib.Data.Nat.MaxPowDiv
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
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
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
# Odd Fitting subgroups in involution centralizers of normal `PSL₂` extensions

This is the generic semilinear core of Bender's Fact 1.10(ii).  It is stated
for a self-centralizing normal `PSL₂` subgroup and is independent of the
particular Section 4 maximal subgroup or normalizer.
-/

noncomputable section

namespace CFSG.GorensteinWalter

open Matrix
open scoped MatrixGroups

universe u

/-- A normal odd nilpotent subgroup of an involution centralizer in a
self-centralizing normal `PSL₂(K)` extension has image in the canonical PSL
range of the normal-extension embedding. -/
public theorem normalPSL2_involutionCentralizer_oddFitting_image_le_pslRange
    {R : Type u} [Group R] [Finite R]
    (L : Subgroup R) [L.Normal]
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K)) (hcard : 3 < Nat.card K)
    (e : L ≃* PSL2 K)
    (hLcent : Subgroup.centralizer (L : Set R) = ⊥)
    (hsurj : Function.Surjective (pGammaL2ToMulAutPSL2 K hK hcard))
    {t : R} (htL : t ∈ L) (ht : IsInvolution t)
    (P : Subgroup R)
    (hPleC : P ≤ Subgroup.centralizer ({t} : Set R))
    (hPnormal : IsNormalIn P (Subgroup.centralizer ({t} : Set R)))
    (hPodd : Odd (Nat.card P)) (hPnil : Group.IsNilpotent P) :
    P.map (normalPSL2ToPGammaL2 L K hK hcard e hsurj) ≤
      pGammaL2PSLRange K := by
  classical
  let : Finite (PGL2 K) :=
    Finite.of_surjective Matrix.ProjGenLinGroup.mk
      Matrix.ProjGenLinGroup.mk_surjective
  let : Fintype K := Fintype.ofFinite K
  let : Finite (K ≃+* K) :=
    Finite.of_injective (fun a : K ≃+* K => (a : K → K)) (by
      intro a b hab
      ext x
      exact congrFun hab x)
  let : Finite (PGammaL2 K) :=
    Finite.of_injective (fun x : PGammaL2 K => (x.left, x.right)) (by
      intro x y hxy
      exact SemidirectProduct.ext
        (congrArg Prod.fst hxy) (congrArg Prod.snd hxy))
  let f : R →* PGammaL2 K := normalPSL2ToPGammaL2 L K hK hcard e hsurj
  have hfinj : Function.Injective f :=
    normalPSL2ToPGammaL2_injective L K hK hcard e hLcent hsurj
  let toPGL : PSL2 K →* PGL2 K :=
    Matrix.ProjectiveSpecialLinearGroup.toPGL (n := Fin 2) (R := K)
  let i : PGL2 K →* PGammaL2 K := SemidirectProduct.inl
  let j : PSL2 K →* PGammaL2 K := i.comp toPGL
  have htoPGLinj : Function.Injective toPGL :=
    Matrix.ProjectiveSpecialLinearGroup.toPGL_injective
  have hiinj : Function.Injective i := SemidirectProduct.inl_injective
  have hjinj : Function.Injective j := hiinj.comp htoPGLinj
  let C : Subgroup R := Subgroup.centralizer ({t} : Set R)
  let A : Subgroup (PGammaL2 K) := C.map f
  let P0 : Subgroup (PGammaL2 K) := P.map f
  have hP0leA : P0 ≤ A := Subgroup.map_mono hPleC
  let N : Subgroup A := P0.subgroupOf A
  have hNnormal : N.Normal := by
    refine ⟨?_⟩
    intro n hn a
    have hn0 : (n : PGammaL2 K) ∈ P0 := Subgroup.mem_subgroupOf.mp hn
    rcases Subgroup.mem_map.mp hn0 with ⟨p0, hp0, hp0eq⟩
    rcases Subgroup.mem_map.mp a.2 with ⟨c0, hc0, hc0eq⟩
    apply Subgroup.mem_subgroupOf.mpr
    apply Subgroup.mem_map.mpr
    refine ⟨c0 * p0 * c0⁻¹, hPnormal.2 c0 hc0 p0 hp0, ?_⟩
    rw [map_mul, map_mul, map_inv, hc0eq, hp0eq]
    rfl
  let : N.Normal := hNnormal
  have hNcard : Nat.card N = Nat.card P0 :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hP0leA).toEquiv
  have hP0card : Nat.card P0 = Nat.card P :=
    Subgroup.card_map_of_injective hfinj
  have hNodd : Odd (Nat.card N) := by rw [hNcard, hP0card]; exact hPodd
  have hNnil : Group.IsNilpotent N := by
    let eP : P ≃* P0 := Subgroup.equivMapOfInjective P f hfinj
    have hP0nil : Group.IsNilpotent P0 := by
      have : Group.IsNilpotent P := hPnil
      exact Group.nilpotent_of_mulEquiv (G := P) (G' := P0) eP
    have : Group.IsNilpotent P0 := hP0nil
    exact Group.nilpotent_of_mulEquiv (G := P0) (G' := N)
      (Subgroup.subgroupOfEquivOfLe hP0leA).symm
  let tL : L := ⟨t, htL⟩
  let tauP : PSL2 K := e tL
  let tauPGL : PGL2 K := toPGL tauP
  let tau : PGammaL2 K := f t
  have htLinv : IsInvolution tL := by
    constructor
    · intro h1
      exact ht.1 (congrArg Subtype.val h1)
    · apply Subtype.ext
      simpa using ht.2
  have htauPinv : IsInvolution tauP := by
    constructor
    · intro h1
      exact htLinv.1 (e.injective (by simpa [tauP] using h1))
    · simpa [tauP] using congrArg e htLinv.2
  have htauPGLinv : IsInvolution tauPGL := by
    constructor
    · intro h1
      exact htauPinv.1 (htoPGLinj (by simpa [tauPGL] using h1))
    · simpa [tauPGL, map_pow] using congrArg toPGL htauPinv.2
  have htauEq : tau = j tauP := by
    simpa [tau, tauP, tauPGL, j, i, toPGL, f, tL] using
      normalPSL2ToPGammaL2_apply_subtype L K hK hcard e hsurj tL
  have htauL : tau ∈ pGammaL2PSLRange K := by
    rw [htauEq]
    exact (mem_pGammaL2PSLRange_iff K (j tauP)).mpr ⟨tauP, rfl⟩
  have htauInv : IsInvolution tau := by
    constructor
    · intro h1
      exact ht.1 (hfinj (by simpa [tau] using h1))
    · simpa [tau, map_pow] using congrArg f ht.2
  have hAcent : A ≤ Subgroup.centralizer ({tau} : Set (PGammaL2 K)) := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨c0, hc0, rfl⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    change f c0 * f t = f t * f c0
    rw [← map_mul, ← map_mul]
    exact congrArg f (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc0)
  have hAcont : (Subgroup.centralizer ({tau} : Set (PGammaL2 K)) ⊓
      pGammaL2PSLRange K) ≤ A := by
    intro x hx
    rcases (mem_pGammaL2PSLRange_iff K x).mp hx.2 with ⟨y, hy⟩
    let l : L := e.symm y
    have hfl : f (l : R) = x := by
      calc
        f (l : R) = j (e l) := by
          simpa [f, j, i, toPGL] using
            normalPSL2ToPGammaL2_apply_subtype L K hK hcard e hsurj l
        _ = j y := by simp [l]
        _ = x := hy
    have hlC : (l : R) ∈ C := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      apply hfinj
      rw [map_mul, map_mul, hfl]
      have hxcomm := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.1
      simpa [tau] using hxcomm
    exact Subgroup.mem_map.mpr ⟨(l : R), hlC, hfl⟩
  obtain ⟨T, s, hTcyc, htT, hsI, hsT, hsInv, hCT, hTeven, hTcard⟩ :=
    psl2_reflected_torus_card hK htauPinv
  let UPGL : Subgroup (PGL2 K) := T.map toPGL
  let U : Subgroup (PGammaL2 K) := UPGL.map i
  have hUPGLcyc : IsCyclic UPGL := by
    let eT : T ≃* UPGL := Subgroup.equivMapOfInjective T toPGL htoPGLinj
    exact (MulEquiv.isCyclic eT).mp hTcyc
  have hUcyc : IsCyclic U := by
    let eU : UPGL ≃* U := Subgroup.equivMapOfInjective UPGL i hiinj
    exact (MulEquiv.isCyclic eU).mp hUPGLcyc
  have hUPGLcard : Nat.card UPGL = Nat.card T :=
    Subgroup.card_map_of_injective htoPGLinj
  have hUcard : Nat.card U = Nat.card T := by
    rw [← hUPGLcard]
    exact Subgroup.card_map_of_injective hiinj
  have htauUPGL : tauPGL ∈ UPGL :=
    Subgroup.mem_map.mpr ⟨tauP, htT, rfl⟩
  have htauU : tau ∈ U := by
    rw [htauEq]
    exact Subgroup.mem_map.mpr ⟨tauPGL, htauUPGL, rfl⟩
  have hUlePSL : U ≤ pGammaL2PSLRange K := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨z, hz, rfl⟩
    rcases Subgroup.mem_map.mp hz with ⟨y, hy, rfl⟩
    exact (mem_pGammaL2PSLRange_iff K (j y)).mpr ⟨y, rfl⟩
  have hUleCent : U ≤ Subgroup.centralizer ({tau} : Set (PGammaL2 K)) := by
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    rcases hUcyc with ⟨a, ha⟩
    rcases ha ⟨x, hx⟩ with ⟨m, hm⟩
    rcases ha ⟨tau, htauU⟩ with ⟨n, hn⟩
    have hc : (⟨x, hx⟩ : U) * (⟨tau, htauU⟩ : U) =
        (⟨tau, htauU⟩ : U) * (⟨x, hx⟩ : U) := by
      calc
        (⟨x, hx⟩ : U) * (⟨tau, htauU⟩ : U) = a ^ m * a ^ n := by
          simp [hm, hn]
        _ = a ^ (m + n) := by rw [_root_.zpow_add]
        _ = a ^ (n + m) := by rw [add_comm]
        _ = a ^ n * a ^ m := by rw [_root_.zpow_add]
        _ = (⟨tau, htauU⟩ : U) * (⟨x, hx⟩ : U) := by
          simp [← hn, ← hm]
    exact congrArg Subtype.val hc
  have hUleC : U ≤ Subgroup.centralizer ({tau} : Set (PGammaL2 K)) ⊓
      pGammaL2PSLRange K := fun _ hx => ⟨hUleCent hx, hUlePSL hx⟩
  have hUnormA : IsNormalIn U A := by
    refine ⟨hUleC.trans hAcont, ?_⟩
    intro a ha x hx
    rcases Subgroup.mem_map.mp ha with ⟨c0, hc0, rfl⟩
    rcases Subgroup.mem_map.mp hx with ⟨z, hzUPGL, hzx⟩
    rcases Subgroup.mem_map.mp hzUPGL with ⟨u, huT, hzu⟩
    let alphaL : L ≃* L := MulAut.conjNormal c0
    let alphaP : PSL2 K ≃* PSL2 K := MulAut.congr e alphaL
    have halpha_t : alphaP tauP = tauP := by
      dsimp [alphaP, tauP]
      rw [MulAut.congr_apply]
      simp only [MulEquiv.trans_apply, MulEquiv.symm_apply_apply]
      change e (alphaL tL) = e tL
      apply congrArg e
      apply Subtype.ext
      change c0 * t * c0⁻¹ = t
      have hccomm := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc0
      calc
        c0 * t * c0⁻¹ = (t * c0) * c0⁻¹ := by rw [hccomm]
        _ = t := by group
    let X : Subgroup (PSL2 K) := T.map alphaP.toMonoidHom
    have hXcyc : IsCyclic X := by
      let eX : T ≃* X := Subgroup.equivMapOfInjective T
        alphaP.toMonoidHom alphaP.injective
      exact (MulEquiv.isCyclic eX).mp hTcyc
    have htX : tauP ∈ X :=
      Subgroup.mem_map.mpr ⟨tauP, htT, by simp [halpha_t]⟩
    have hXcent : X ≤ Subgroup.centralizer ({tauP} : Set (PSL2 K)) := by
      intro y hy
      rcases Subgroup.mem_map.mp hy with ⟨v, hv, rfl⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have hvcomm : v * tauP = tauP * v := by
        rw [← CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        rw [hCT]
        exact (show T ≤ T ⊔ Subgroup.zpowers s from le_sup_left) hv
      have h := congrArg alphaP hvcomm
      simpa [map_mul, halpha_t] using h
    have hXleT : X ≤ T :=
      cyclic_subgroup_containing_involution_le_reflected_torus
        htauPinv T s hTcyc htT hsI hsT hsInv hCT hXcyc hXcent htX
    have halphau : alphaP u ∈ T :=
      hXleT (Subgroup.mem_map.mpr ⟨u, huT, rfl⟩)
    apply Subgroup.mem_map.mpr
    refine ⟨toPGL (alphaP u),
      Subgroup.mem_map.mpr ⟨alphaP u, halphau, rfl⟩, ?_⟩
    subst hzx
    subst hzu
    let l : L := e.symm u
    let al : L := alphaL l
    have hfl : f (l : R) = i (toPGL u) := by
      calc
        f (l : R) = i (toPGL (e l)) := by
          simpa [f, i, toPGL] using
            normalPSL2ToPGammaL2_apply_subtype L K hK hcard e hsurj l
        _ = i (toPGL u) := by simp [l]
    have hfal : f (al : R) = i (toPGL (alphaP u)) := by
      calc
        f (al : R) = i (toPGL (e al)) := by
          simpa [f, i, toPGL] using
            normalPSL2ToPGammaL2_apply_subtype L K hK hcard e hsurj al
        _ = i (toPGL (alphaP u)) := by rfl
    symm
    calc
      f c0 * i (toPGL u) * (f c0)⁻¹ =
          f c0 * f (l : R) * (f c0)⁻¹ := by rw [hfl]
      _ = f (c0 * (l : R) * c0⁻¹) := by rw [map_mul, map_mul, map_inv]
      _ = f (al : R) := by rfl
      _ = i (toPGL (alphaP u)) := hfal
  have hUnilp : Group.IsNilpotent U := by
    let : IsCyclic U := hUcyc
    let : CommGroup U := IsCyclic.commGroup
    infer_instance
  have hNker : N ≤ pGammaL2LinearKernel K A := by
    by_contra hnle
    have hproj : ∃ n : N, SemidirectProduct.rightHom (n : PGammaL2 K) ≠ 1 := by
      rcases IsConcreteLE.not_le_iff_exists.mp hnle with ⟨n, hnN, hnker⟩
      refine ⟨⟨n, hnN⟩, ?_⟩
      intro hright
      apply hnker
      rw [mem_pGammaL2LinearKernel_iff]
      simpa [pGammaL2FieldProjection] using hright
    obtain ⟨p, hp, hpodd, sigma, hsigord, Qp, hQpleF, hQpnormF, hQpp,
      a0, ha0Qp, ha0sigma, _ha0pow⟩ :=
      secondCase_fitting_fieldProjection_pElement A N hNodd hNnil hproj
    let : Fact p.Prime := ⟨hp⟩
    let U0U : Subgroup U := pPrimeCore p U
    let U0 : Subgroup (PGammaL2 K) := U0U.map U.subtype
    have hU0leU : U0 ≤ U := Subgroup.map_subtype_le U0U
    have hU0normU : IsNormalIn U0 U :=
      fstar_characteristic_subgroupOf_map_normal_in
        (pPrimeCore_characteristic (p := p) (G := U)) ⟨le_rfl, by
          intro a ha x hx
          exact U.mul_mem (U.mul_mem ha hx) (U.inv_mem ha)⟩
    have hU0normA : IsNormalIn U0 A :=
      fstar_characteristic_subgroupOf_map_normal_in
        (pPrimeCore_characteristic (p := p) (G := U)) hUnormA
    have hU0card : Nat.card U0 = Nat.card U0U :=
      Subgroup.card_map_of_injective U.subtype_injective
    have hU0cop : Nat.Coprime p (Nat.card U0) := by
      rw [hU0card]
      exact pPrimeCore_coprime_card (p := p) (G := U)
    have hU0sub : U0.subgroupOf U = U0U := by
      ext x
      constructor
      · intro hx
        rcases Subgroup.mem_map.mp (Subgroup.mem_subgroupOf.mp hx) with
          ⟨y, hy, hxy⟩
        have : y = x := by
          apply U.subtype_injective
          exact hxy
        simpa [this] using hy
      · intro hx
        apply Subgroup.mem_subgroupOf.mpr
        exact Subgroup.mem_map.mpr ⟨x, hx, rfl⟩
    have hU0quot : IsPGroup p (↥U ⧸ U0.subgroupOf U) := by
      rw [hU0sub]
      have : Group.IsNilpotent U := hUnilp
      have hQnil : Group.IsNilpotent (U ⧸ pPrimeCore p U) :=
        Group.nilpotent_of_surjective (QuotientGroup.mk' (pPrimeCore p U))
          (QuotientGroup.mk'_surjective (pPrimeCore p U))
      have htopnil : Group.IsNilpotent
          (⊤ : Subgroup (U ⧸ pPrimeCore p U)) := by
        let : Group.IsNilpotent (U ⧸ pPrimeCore p U) := hQnil
        infer_instance
      have htopP : IsPGroup p (⊤ : Subgroup (U ⧸ pPrimeCore p U)) :=
        isPGroup_of_nilpotent_normal (⊤ : Subgroup (U ⧸ pPrimeCore p U))
          inferInstance htopnil (pPrimeCore_quotient_pPrimeCore_eq_bot p)
      exact htopP.of_equiv Subgroup.topEquiv
    let Fld := FixedPoints.subfield (Subgroup.zpowers sigma) K
    obtain ⟨hr, _hp3, hq⟩ := finiteField_primeOrder_fixedSubfield_data
      K hK sigma p hp hpodd hsigord
    have hKodd : Odd (Nat.card K) := by
      rcases hK with ⟨ell, n, hell, hellodd, hn, hKcard⟩
      rw [hKcard]
      exact hellodd.pow
    have hrOdd : Odd (Nat.card Fld) := by
      rcases Nat.even_or_odd (Nat.card Fld) with hrEven | hrOdd
      · exfalso
        have h2r : 2 ∣ Nat.card Fld := even_iff_two_dvd.mp hrEven
        have h2pow : 2 ∣ Nat.card Fld ^ p := dvd_pow h2r hp.ne_zero
        rw [← hq] at h2pow
        exact hKodd.not_two_dvd_nat h2pow
      · exact hrOdd
    have hUPGLeven : Even (Nat.card UPGL) := by rw [hUPGLcard]; exact hTeven
    have hUPGLhalf : Nat.card UPGL = (Nat.card K - 1) / 2 ∨
        Nat.card UPGL = (Nat.card K + 1) / 2 := by
      rcases hTcard with hminus | hplus
      · exact Or.inl (hUPGLcard.trans hminus)
      · exact Or.inr (hUPGLcard.trans hplus)
    have hUPGLinner : UPGL ≤ commutator (PGL2 K) := by
      intro x hx
      rcases Subgroup.mem_map.mp hx with ⟨y, hy, rfl⟩
      rw [pgl2_commutator_eq_psl2_range_of_card_gt_three K hK hcard]
      exact ⟨y, rfl⟩
    have hU0fixed : ∀ b0 : PGammaL2 K, b0 ∈ Qp →
        SemidirectProduct.rightHom b0 = sigma →
        (∃ k : ℕ, b0 ^ p ^ k = 1) →
        (∀ u : PGammaL2 K, u ∈ U0 → b0 * u * b0⁻¹ = u) →
        (Nat.card U = (Nat.card K - 1) / 2 ∧
            Nat.card U0 ∣ (Nat.card Fld - 1) / 2) ∨
          (Nat.card U = (Nat.card K + 1) / 2 ∧
            Nat.card U0 ∣ (Nat.card Fld + 1) / 2) := by
      intro b0 _hb0Qp hb0sigma _hb0pow hb0fix
      simpa [U, Fld] using
        pGammaL2_inner_reflected_torus_pComplement_fixed
          K hK hcard p hpodd sigma hsigord UPGL hUPGLcyc hUPGLinner
          hUPGLeven hUPGLhalf tauPGL htauUPGL htauPGLinv U0
          (by simpa [U, i] using hU0leU) b0 hb0sigma hb0fix
    apply hnle
    exact pGammaL2_weak_normal_nilpotent_odd_fieldProjection_trivial
      K hK hcard A tau htauL htauInv hAcent hAcont N hNodd hNnil
      p hpodd sigma hsigord Qp hQpleF hQpnormF hQpp
      ⟨a0, ha0Qp, ha0sigma⟩ U hUleC hUnormA hUcyc hUnilp U0
      hU0leU hU0normU hU0normA hU0cop hU0quot
      (Nat.card Fld) hr hrOdd hq hU0fixed
  intro x hx
  have hxA : x ∈ A := hP0leA hx
  have hxker : (⟨x, hxA⟩ : A) ∈ pGammaL2LinearKernel K A :=
    hNker (Subgroup.mem_subgroupOf.mpr hx)
  have hxodd : Odd (orderOf x) :=
    Odd.of_dvd_nat (by rw [hP0card]; exact hPodd)
      (Subgroup.orderOf_dvd_natCard P0 hx)
  exact pGammaL2_linearKernel_odd_order_mem_pslRange
    K hK A hxA hxker hxodd

end CFSG.GorensteinWalter
