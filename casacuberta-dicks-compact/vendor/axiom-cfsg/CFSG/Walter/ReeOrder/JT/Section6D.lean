/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section6D.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.Dihedral.BlueprintDefs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionProduct
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassSumFormula
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.DihedralStructure
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Hyp12OfHyp11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Lemma19
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.MainTheoremInfra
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremA
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremC
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.CyclicTwoCoreASevenNormalizerLayerEquality
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section3.FirstCaseDihedralThreeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphStarAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Suzuki.OddGraphStarClasses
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
public import CFSG.Walter.Cited.SuzukiHyp
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4G
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section4IE
public import CFSG.Walter.ReeOrder.JT.Section4IF
public import CFSG.Walter.ReeOrder.JT.Section6A
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section6C
public import CFSG.Walter.ReeOrder.JT.Section7B
public import CFSG.Walter.ReeOrder.JT.Section7G
public import CFSG.Walter.ReeOrder.JT.Section7ZA
public import CFSG.Walter.ReeOrder.Ward.Defs
public import Mathlib
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Abelian
public import Mathlib.Algebra.Category.ModuleCat.Algebra
public import Mathlib.Algebra.Category.ModuleCat.Colimits
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Commute.Basic
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.MinimalAxioms
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.PUnit
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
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
public import Mathlib.Algebra.Group.Submonoid.Units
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
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.GeomSum
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Int.Parity
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.Convex.StrictCombination
public import Mathlib.Analysis.InnerProductSpace.OfNorm
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Nontrivial.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects
public import Mathlib.CategoryTheory.Preadditive.Schur
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Combinatorics.SimpleGraph.LapMatrix
public import Mathlib.Combinatorics.SimpleGraph.Maps
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Combinatorics.SimpleGraph.Walk.Maps
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorial.DoubleFactorial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.GCD.Prime
public import Mathlib.Data.Nat.MaxPowDiv
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Factorial
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.PrimitiveElement
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.CardCommute
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.GroupAction.Transitive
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
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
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
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FDRep
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Finiteness.Prod
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.Maps
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Trace.Basic
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ComputeDegree
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Eqns
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Measurability.Init
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.Walter.JT

open scoped IsMulCommutative Pointwise MatrixGroups
open CFSG

variable {G : Type} [Group G] [Finite G]

section General

variable {X : Type*} [Group X] [Finite X]

theorem exists_odd_normal_of_kleinFour {N V : Subgroup X} (hV : IsKleinFour V) (hVN : V ≤ N)
    (h8 : ¬ 8 ∣ Nat.card N) {u w : X} (hu : u ∈ V) (hw : w ∈ V) (hu1 : u ≠ 1) (hw1 : w ≠ 1)
    (huw : ∀ g ∈ N, g * u * g⁻¹ ≠ w) :
    ∃ M : Subgroup X, M ≤ N ∧ Odd (Nat.card M) ∧
      (∀ g ∈ N, g ∈ Subgroup.normalizer (M : Set X)) ∧
      (∀ y ∈ N, Odd (orderOf y) → y ∈ M) ∧ Nat.card N = 4 * Nat.card M := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hVcard : Nat.card (V.subgroupOf N) = 4 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVN).toEquiv, hV.card_four]
  have hfacN : (Nat.card N).factorization 2 = 2 := by
    have h4 : 2 ^ 2 ∣ Nat.card N := by
      rw [show (2 : ℕ) ^ 2 = 4 by norm_num, ← hV.card_four]
      exact Subgroup.card_dvd_of_le hVN
    have h8' : ¬ 2 ^ 3 ∣ Nat.card N := by norm_num; exact h8
    rw [Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_two Nat.card_pos.ne'] at h4 h8'
    omega
  let VS : Sylow 2 N := Sylow.ofCard (V.subgroupOf N) (by rw [hVcard, hfacN]; norm_num)
  have hVS : IsKleinFour (VS : Subgroup N) := by
    have e : (V.subgroupOf N) ≃* V := Subgroup.subgroupOfEquivOfLe hVN
    exact ⟨hVcard, by
      change Monoid.exponent (V.subgroupOf N) = 2
      rw [Monoid.exponent_eq_of_mulEquiv e, hV.exponent_two]⟩
  have hnc : ∀ g : N, g * ⟨u, hVN hu⟩ * g⁻¹ ≠ ⟨w, hVN hw⟩ := fun g hg =>
    huw g g.2 (congrArg Subtype.val hg)
  obtain ⟨M, hMn, hModd, hMcard⟩ := exists_normal_odd_of_kleinFour_sylow VS hVS
    (u := ⟨u, hVN hu⟩) (w := ⟨w, hVN hw⟩)
    (by change (⟨u, hVN hu⟩ : N) ∈ V.subgroupOf N; rw [Subgroup.mem_subgroupOf]; exact hu)
    (by change (⟨w, hVN hw⟩ : N) ∈ V.subgroupOf N; rw [Subgroup.mem_subgroupOf]; exact hw)
    (fun h0 => hu1 (congrArg Subtype.val h0)) (fun h0 => hw1 (congrArg Subtype.val h0)) hnc
  set MG := M.map N.subtype with hMGdef
  have hMGcard : Nat.card MG = Nat.card M := Subgroup.card_map_of_injective N.subtype_injective
  have hMidx : M.index = 4 := by
    have h1 := M.card_mul_index
    rw [hMcard] at h1
    have : 0 < Nat.card M := Nat.card_pos
    nlinarith
  refine ⟨MG, Subgroup.map_subtype_le _, hMGcard ▸ hModd, fun n hn => ?_, fun y hyN hyodd => ?_,
    by rw [hMcard, hMGcard]⟩
  · have hmem' : (⟨n, hn⟩ : N) ∈ Subgroup.normalizer (M : Set N) := by
      have := hMn
      rw [Subgroup.normalizer_eq_top]
      exact Subgroup.mem_top _
    exact Subgroup.le_normalizer_map N.subtype ⟨⟨n, hn⟩, hmem', rfl⟩
  · have h4 : (⟨y, hyN⟩ : N) ^ 4 ∈ M := by
      have := Subgroup.pow_index_mem M (⟨y, hyN⟩ : N)
      rwa [hMidx] at this
    have h1 : (⟨y, hyN⟩ : N) ^ orderOf y ∈ M := by
      have : (⟨y, hyN⟩ : N) ^ orderOf y = 1 := Subtype.ext (by simp [pow_orderOf_eq_one])
      rw [this]
      exact M.one_mem
    have hcop : Nat.Coprime 4 (orderOf y) := by
      rw [show (4 : ℕ) = 2 ^ 2 by norm_num]
      exact Nat.Coprime.pow_left _ (Nat.coprime_two_left.mpr hyodd)
    exact ⟨⟨y, hyN⟩, mem_of_pow_mem_of_coprime h4 h1 hcop, rfl⟩

end General

namespace JTHyp

variable (h : JTHyp G) (hp : h.p ≠ 2)
include hp

theorem odd_card_of_isPGroup {X : Subgroup G} (hXp : IsPGroup h.p X) : Odd (Nat.card X) := by
  obtain ⟨n, hn⟩ := hXp.exists_card_eq
  rw [hn]
  exact ((Fact.out : h.p.Prime).odd_of_ne_two hp).pow

theorem not_eight_dvd
    {X : Subgroup G} (hXp : IsPGroup h.p X) (hX1 : X ≠ ⊥) :
    ¬ 8 ∣ Nat.card (Subgroup.normalizer (X : Set G)) := by
  intro h8
  obtain ⟨s⟩ := h.nonempty_setup hp
  obtain ⟨g, hg⟩ := s.exists_conj_le_Q_of_eight_dvd hp (h.odd_card_of_isPGroup hp hXp) h8
  have hdvd : Nat.card X ∣ Nat.card s.Q := by
    rw [← Subgroup.card_map_of_injective (f := (MulAut.conj g).toMonoidHom)
      (MulAut.conj g).injective]
    exact Subgroup.card_dvd_of_le hg
  obtain ⟨n, hn⟩ := hXp.exists_card_eq
  have hn0 : n ≠ 0 := by
    rintro rfl
    rw [pow_zero, Subgroup.card_eq_one] at hn
    exact hX1 hn
  rw [hn] at hdvd
  exact s.not_dvd_card_Q hp ((dvd_pow_self h.p hn0).trans hdvd)

end JTHyp

namespace BorelData

variable {h : JTHyp G} (b : BorelData h)

theorem T_le_normalizer {X : Subgroup G} (htX : h.t ∈ Subgroup.normalizer (X : Set G))
    (hτX : b.τ ∈ Subgroup.normalizer (X : Set G)) : b.T ≤ Subgroup.normalizer (X : Set G) := by
  intro x hx
  rcases b.mem_T_iff.mp hx with rfl | rfl | rfl | rfl
  · exact Subgroup.mul_mem _ htX hτX
  · exact htX
  · exact hτX
  · exact Subgroup.one_mem _

theorem card_inf_le_of_conj {X : Subgroup G} {g u w : G}
    (hg : g ∈ Subgroup.normalizer (X : Set G)) (hgu : g * u * g⁻¹ = w) :
    Nat.card (X ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) ≤
      Nat.card (X ⊓ Subgroup.centralizer ({w} : Set G) : Subgroup G) := by
  have hle : (X ⊓ Subgroup.centralizer ({u} : Set G)).map (MulAut.conj g).toMonoidHom ≤
      X ⊓ Subgroup.centralizer ({w} : Set G) := by
    rintro _ ⟨x, hx, rfl⟩
    refine Subgroup.mem_inf.mpr ⟨(Subgroup.mem_normalizer_iff.mp hg x).mp hx.1, ?_⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← hgu]
    have hxu := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.2
    change g * x * g⁻¹ * (g * u * g⁻¹) = g * u * g⁻¹ * (g * x * g⁻¹)
    calc g * x * g⁻¹ * (g * u * g⁻¹) = g * (x * u) * g⁻¹ := by group
      _ = g * (u * x) * g⁻¹ := by rw [hxu]
      _ = g * u * g⁻¹ * (g * x * g⁻¹) := by group
  have := Subgroup.card_le_of_le hle
  rwa [Subgroup.card_map_of_injective (MulAut.conj g).injective] at this

variable (hp : h.p ≠ 2) (hq5 : h.q % 8 = 5)
include hp hq5

theorem card_eq_prod
    {X : Subgroup G} (hXp : IsPGroup h.p X)
    (htX : h.t ∈ Subgroup.normalizer (X : Set G)) (hτX : b.τ ∈ Subgroup.normalizer (X : Set G)) :
    Nat.card X = Nat.card (X ⊓ Subgroup.centralizer ({h.t} : Set G) : Subgroup G) *
      Nat.card (X ⊓ Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) *
      Nat.card (X ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) : Subgroup G) := by
  have hBW := b.card_mul_sq X htX hτX (h.odd_card_of_isPGroup hp hXp)
  have hXT : X ⊓ Subgroup.centralizer ({h.t} : Set G) ⊓
      Subgroup.centralizer ({b.τ} : Set G) = ⊥ := by
    rw [eq_bot_iff]
    intro y hy
    obtain ⟨n, hn⟩ := hXp ⟨y, hy.1.1⟩
    have hyn : y ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
    have hyC : y ∈ b.C := b.mem_C_of_commute hp hq5
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.1.2)
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2)
      (Odd.of_dvd_nat ((Fact.out : h.p.Prime).odd_of_ne_two hp).pow
        (orderOf_dvd_of_pow_eq_one hyn))
    exact Subgroup.mem_bot.mpr (orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes
      (Nat.Coprime.pow_left n b.coprime_card_C.symm) (orderOf_dvd_of_pow_eq_one hyn)
      (Subgroup.orderOf_dvd_natCard _ hyC)))
  rw [hXT, Subgroup.card_bot, one_pow, mul_one] at hBW
  exact hBW

variable (hp3 : h.p ≠ 3)
include hp3

theorem card_inf_eq
    {X : Subgroup G} (hXp : IsPGroup h.p X)
    (hCX : b.C ≤ Subgroup.normalizer (X : Set G)) {u : G}
    (hu : u = h.t ∨ u = b.τ ∨ u = h.t * b.τ) :
    Nat.card (X ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) = 1 ∨
      Nat.card (X ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) = h.q := by
  set Xu := X ⊓ Subgroup.centralizer ({u} : Set G) with hXudef
  have hCu := b.C_le_centralizer hu
  have hCXu : b.C ≤ Subgroup.normalizer (Xu : Set G) := fun x hx =>
    mem_normalizer_inf (hCX hx) (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hCu hx))
  have hXup : IsPGroup h.p Xu := hXp.to_le inf_le_left
  have hdisj : Disjoint b.C Xu := by
    apply Subgroup.disjoint_of_coprime_natCard
    obtain ⟨n, hn⟩ := hXup.exists_card_eq
    rw [hn]
    exact Nat.Coprime.pow_right n b.coprime_card_C
  have hYcard := card_sup_eq_mul_of_disjoint hCXu hdisj
  have hYu : b.C ⊔ Xu ≤ Subgroup.centralizer ({u} : Set G) := sup_le hCu inf_le_right
  have hYodd : Odd (Nat.card (b.C ⊔ Xu : Subgroup G)) := by
    rw [hYcard]
    exact (b.odd_card_C hq5).mul (h.odd_card_of_isPGroup hp hXup)
  have hc0 : 0 < Nat.card b.C := Nat.card_pos
  rcases b.card_inf_centralizer hp hq5 hp3 (b.orderOf_eq_two hu) hYu hYodd le_sup_left with
    h1 | ⟨h1, -⟩
  · left
    rw [hYcard] at h1
    have : Nat.card b.C * Nat.card Xu = Nat.card b.C * 1 := by rw [h1, mul_one]
    exact Nat.eq_of_mul_eq_mul_left hc0 this
  · right
    rw [hYcard] at h1
    have : Nat.card b.C * Nat.card Xu = Nat.card b.C * h.q := by rw [h1, mul_comm]
    exact Nat.eq_of_mul_eq_mul_left hc0 this

theorem card_le_cube
    {X : Subgroup G} (hXp : IsPGroup h.p X)
    (htX : h.t ∈ Subgroup.normalizer (X : Set G)) (hτX : b.τ ∈ Subgroup.normalizer (X : Set G))
    (hCX : b.C ≤ Subgroup.normalizer (X : Set G)) : Nat.card X ≤ h.q ^ 3 := by
  rw [b.card_eq_prod hp hq5 hXp htX hτX, pow_three, ← mul_assoc]
  have hle : ∀ {u : G}, (u = h.t ∨ u = b.τ ∨ u = h.t * b.τ) →
      Nat.card (X ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) ≤ h.q := by
    intro u hu
    have hq1 : 1 ≤ h.q := by rw [JTHyp.q_eq]; exact Nat.one_le_pow _ _ (Fact.out : h.p.Prime).pos
    rcases b.card_inf_eq hp hq5 hp3 hXp hCX hu with h1 | h1 <;> omega
  exact Nat.mul_le_mul (Nat.mul_le_mul (hle (Or.inl rfl)) (hle (Or.inr (Or.inl rfl))))
    (hle (Or.inr (Or.inr rfl)))

theorem exists_P
    {X : Subgroup G} (hXp : IsPGroup h.p X) (hX1 : X ≠ ⊥)
    (htX : h.t ∈ Subgroup.normalizer (X : Set G)) (hτX : b.τ ∈ Subgroup.normalizer (X : Set G))
    (hCX : b.C ≤ Subgroup.normalizer (X : Set G)) {u w : G} (hu : u ∈ b.T) (hw : w ∈ b.T)
    (hu1 : u ≠ 1) (hw1 : w ≠ 1)
    (hcard : Nat.card (X ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) ≠
      Nat.card (X ⊓ Subgroup.centralizer ({w} : Set G) : Subgroup G)) :
    ∃ P : Subgroup G, X ≤ P ∧ P ≤ Subgroup.normalizer (X : Set G) ∧ IsPGroup h.p P ∧
      (∀ g ∈ Subgroup.normalizer (X : Set G), g ∈ Subgroup.normalizer (P : Set G)) ∧
      (∀ y ∈ Subgroup.normalizer (X : Set G), ∀ n : ℕ, y ^ h.p ^ n = 1 → y ∈ P) ∧
      ∃ k ≤ 3, Nat.card P = h.q ^ k := by
  have hTN := b.T_le_normalizer htX hτX
  have huw : ∀ g ∈ Subgroup.normalizer (X : Set G), g * u * g⁻¹ ≠ w := by
    intro g hg hgu
    apply hcard
    refine le_antisymm (card_inf_le_of_conj hg hgu) (card_inf_le_of_conj
      (Subgroup.inv_mem _ hg) ?_)
    rw [← hgu]
    group
  obtain ⟨M, hMN, hModd, hMn, hMmem, -⟩ := exists_odd_normal_of_kleinFour b.isKleinFour_T hTN
    (h.not_eight_dvd hp hXp hX1) hu hw hu1 hw1 huw
  have hCM : b.C ≤ M := fun x hx => hMmem x (hCX hx)
    (Odd.of_dvd_nat (b.odd_card_C hq5) (Subgroup.orderOf_dvd_natCard _ hx))
  obtain ⟨P, hPM, hPp, hPmem, -, k, hk, hPcard⟩ := b.exists_sylow_normal hp hq5 hp3 hModd
    (hMn _ htX) (hMn _ hτX) hCM
  have hpodd : ∀ {y : G} {n : ℕ}, y ^ h.p ^ n = 1 → Odd (orderOf y) := fun hy =>
    Odd.of_dvd_nat ((Fact.out : h.p.Prime).odd_of_ne_two hp).pow (orderOf_dvd_of_pow_eq_one hy)
  have hmem : ∀ y ∈ Subgroup.normalizer (X : Set G), ∀ n : ℕ, y ^ h.p ^ n = 1 → y ∈ P :=
    fun y hy n hyn => hPmem y (hMmem y hy (hpodd hyn)) n hyn
  refine ⟨P, fun x hx => ?_, hPM.trans hMN, hPp, fun g hg => ?_, hmem, k, hk, hPcard⟩
  · obtain ⟨n, hn⟩ := hXp ⟨x, hx⟩
    exact hmem x (Subgroup.le_normalizer hx) n (by simpa using congrArg Subtype.val hn)
  · refine mem_normalizer_of_conj_mem fun y hy => ?_
    obtain ⟨n, hn⟩ := hPp ⟨y, hy⟩
    have hyn : y ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
    refine hPmem _ ((Subgroup.mem_normalizer_iff.mp (hMn g hg) y).mp (hPM hy)) n ?_
    rw [conj_pow, hyn, mul_one, mul_inv_cancel]

omit hp hq5 hp3 in
theorem exists_pow_eq_one_not_mem {X : Subgroup G} (hXp : IsPGroup h.p X)
    (hlt : ∀ S : Sylow h.p G, Nat.card X < Nat.card S) :
    ∃ y ∈ Subgroup.normalizer (X : Set G), (∃ n : ℕ, y ^ h.p ^ n = 1) ∧ y ∉ X := by
  obtain ⟨S, hXS⟩ := hXp.exists_le_sylow
  have := (S.isPGroup).isNilpotent
  have hnc : NormalizerCondition S := Group.normalizerCondition_of_isNilpotent
  have hlt' : X.subgroupOf S < ⊤ := by
    refine lt_of_le_of_ne le_top fun h0 => ?_
    have : Nat.card (X.subgroupOf S) = Nat.card S := by rw [h0, Subgroup.card_top]
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hXS).toEquiv] at this
    exact (hlt S).ne this
  obtain ⟨y, hyN, hyX⟩ := IsConcreteLE.exists_of_lt (hnc _ hlt')
  refine ⟨y, mem_normalizer_of_conj_mem fun x hx => ?_, ?_, fun h0 => hyX ?_⟩
  · have h1 := (Subgroup.mem_normalizer_iff.mp hyN ⟨x, hXS hx⟩).mp (by exact hx)
    rw [Subgroup.mem_subgroupOf] at h1
    simpa using h1
  · obtain ⟨n, hn⟩ := S.isPGroup y
    exact ⟨n, by simpa using congrArg Subtype.val hn⟩
  · exact h0

omit hp hq5 hp3 in
theorem cube_le_card_sylow (h51 : h.q ^ 3 ∣ Nat.card G) (S : Sylow h.p G) :
    h.q ^ 3 ≤ Nat.card S := by
  rw [S.card_eq_multiplicity]
  have hdvd : h.p ^ (3 * h.f) ∣ Nat.card G := by rw [pow_mul', ← JTHyp.q_eq]; exact h51
  rw [(Fact.out : h.p.Prime).pow_dvd_iff_le_factorization Nat.card_pos.ne'] at hdvd
  rw [JTHyp.q_eq, ← pow_mul, mul_comm]
  exact Nat.pow_le_pow_right (Fact.out : h.p.Prime).pos hdvd

theorem exists_cube
    (h51 : h.q ^ 3 ∣ Nat.card G) :
    ∃ X : Subgroup G, IsPGroup h.p X ∧ b.R ≤ X ∧ h.t ∈ Subgroup.normalizer (X : Set G) ∧
      b.τ ∈ Subgroup.normalizer (X : Set G) ∧ b.C ≤ Subgroup.normalizer (X : Set G) ∧
      Nat.card X = h.q ^ 3 := by
  classical
  set Sx : Set (Subgroup G) := {X | IsPGroup h.p X ∧ b.R ≤ X ∧
    h.t ∈ Subgroup.normalizer (X : Set G) ∧ b.τ ∈ Subgroup.normalizer (X : Set G) ∧
    b.C ≤ Subgroup.normalizer (X : Set G)} with hSxdef
  have hRp : IsPGroup h.p b.R := IsPGroup.of_card (by rw [b.card_R, JTHyp.q_eq])
  have hRS : b.R ∈ Sx := ⟨hRp, le_rfl, Subgroup.centralizer_le_normalizer _
    (Subgroup.mem_centralizer_iff.mpr fun x hx => (b.R_comm_t hx)), mem_normalizer_of_conj_mem
    fun x hx => by rw [b.τ_inv x hx]; exact Subgroup.inv_mem _ hx, b.C_le_normalizer⟩
  obtain ⟨X, hXS, hXmax⟩ := Set.exists_max_image Sx (fun X => Nat.card X) (Set.toFinite Sx)
    ⟨b.R, hRS⟩
  obtain ⟨hXp, hRX, htX, hτX, hCX⟩ := hXS
  refine ⟨X, hXp, hRX, htX, hτX, hCX, ?_⟩
  refine le_antisymm (b.card_le_cube hp hq5 hp3 hXp htX hτX hCX) ?_
  by_contra hlt
  push Not at hlt
  have hX1 : X ≠ ⊥ := fun h0 => by
    have := Subgroup.card_le_of_le hRX
    rw [h0, Subgroup.card_bot, b.card_R] at this
    have h5 := h.five_lt
    rw [← JTHyp.q_eq] at h5
    omega
  have hXt : Nat.card (X ⊓ Subgroup.centralizer ({h.t} : Set G) : Subgroup G) = h.q := by
    rcases b.card_inf_eq hp hq5 hp3 hXp hCX (Or.inl rfl) with h1 | h1
    · exfalso
      have hle : b.R ≤ X ⊓ Subgroup.centralizer ({h.t} : Set G) := fun x hx =>
        ⟨hRX hx, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (b.R_comm_t hx)⟩
      have := Subgroup.card_le_of_le hle
      rw [h1, b.card_R] at this
      have h5 := h.five_lt
      rw [← JTHyp.q_eq] at h5
      omega
    · exact h1
  have hprod := b.card_eq_prod hp hq5 hXp htX hτX
  obtain ⟨u, hu, hu1⟩ : ∃ u : G, (u = b.τ ∨ u = h.t * b.τ) ∧
      Nat.card (X ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) = 1 := by
    rcases b.card_inf_eq hp hq5 hp3 hXp hCX (Or.inr (Or.inl rfl)) with h2 | h2
    · exact ⟨b.τ, Or.inl rfl, h2⟩
    rcases b.card_inf_eq hp hq5 hp3 hXp hCX (Or.inr (Or.inr rfl)) with h3 | h3
    · exact ⟨h.t * b.τ, Or.inr rfl, h3⟩
    exfalso
    rw [hXt, h2, h3, show h.q * h.q * h.q = h.q ^ 3 by ring] at hprod
    omega
  have huT : u ∈ b.T := by
    rcases hu with rfl | rfl
    · exact b.τ_mem_T
    · exact b.mem_T_iff.mpr (Or.inl rfl)
  have hune : u ≠ 1 := by
    have := b.orderOf_eq_two (Or.inr hu)
    intro h0
    rw [h0, orderOf_one] at this
    omega
  have hq1 : h.q ≠ 1 := by
    have h5 := h.five_lt
    rw [← JTHyp.q_eq] at h5
    omega
  obtain ⟨P, hXP, -, hPp, hPN, hPmem, -⟩ := b.exists_P hp hq5 hp3 hXp hX1 htX hτX hCX
    b.t_mem_T huT h.t_ne_one hune (by rw [hXt, hu1]; exact hq1)
  obtain ⟨y, hyN, ⟨n, hyn⟩, hyX⟩ := exists_pow_eq_one_not_mem hXp fun S =>
    lt_of_lt_of_le hlt (cube_le_card_sylow h51 S)
  have hPS : P ∈ Sx := ⟨hPp, hRX.trans hXP, hPN _ htX, hPN _ hτX, fun x hx => hPN _ (hCX hx)⟩
  have hlt' : Nat.card X < Nat.card P := by
    refine lt_of_le_of_ne (Subgroup.card_le_of_le hXP) fun h0 => hyX ?_
    have : X = P := Subgroup.eq_of_le_of_card_ge hXP h0.ge
    rw [this]
    exact hPmem y hyN n hyn
  exact absurd (hXmax P hPS) (not_le.mpr hlt')

theorem exists_M₁
    (h51 : h.q ^ 3 ∣ Nat.card G) :
    ∃ P : Subgroup G, b.R ≤ P ∧ P ≤ Subgroup.normalizer (b.R : Set G) ∧ IsPGroup h.p P ∧
      (∀ g ∈ Subgroup.normalizer (b.R : Set G), g ∈ Subgroup.normalizer (P : Set G)) ∧
      (∀ y ∈ Subgroup.normalizer (b.R : Set G), ∀ n : ℕ, y ^ h.p ^ n = 1 → y ∈ P) ∧
      Nat.card P = h.q ^ 3 := by
  classical
  have hRp : IsPGroup h.p b.R := IsPGroup.of_card (by rw [b.card_R, JTHyp.q_eq])
  have hq1 : h.q ≠ 1 := by
    have h5 := h.five_lt
    rw [← JTHyp.q_eq] at h5
    omega
  have hR1 : b.R ≠ ⊥ := fun h0 => by
    have := b.card_R
    rw [h0, Subgroup.card_bot] at this
    exact hq1 this.symm
  have htR : h.t ∈ Subgroup.normalizer (b.R : Set G) := Subgroup.centralizer_le_normalizer _
    (Subgroup.mem_centralizer_iff.mpr fun x hx => (b.R_comm_t hx))
  have hτR : b.τ ∈ Subgroup.normalizer (b.R : Set G) :=
    mem_normalizer_of_conj_mem fun x hx => by rw [b.τ_inv x hx]; exact Subgroup.inv_mem _ hx
  have hRt : Nat.card (b.R ⊓ Subgroup.centralizer ({h.t} : Set G) : Subgroup G) = h.q := by
    rw [inf_eq_left.mpr (fun x hx => CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
      (b.R_comm_t hx)), b.card_R]
  have hRτ : Nat.card (b.R ⊓ Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) = 1 := by
    rw [Subgroup.card_eq_one, eq_bot_iff]
    intro x hx
    have h1 := b.τ_inv x hx.1
    have h2 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.2
    rw [← h2, mul_inv_cancel_right] at h1
    have hxx : x * x = 1 := by
      calc x * x = x * x⁻¹ := by rw [← h1]
        _ = 1 := mul_inv_cancel x
    exact Subgroup.mem_bot.mpr (eq_one_of_mul_self_of_odd hxx (Odd.of_dvd_nat
      (h.odd_card_of_isPGroup hp hRp) (Subgroup.orderOf_dvd_natCard _ hx.1)))
  obtain ⟨P, hRP, hPN, hPp, hPn, hPmem, k, hk, hPcard⟩ := b.exists_P hp hq5 hp3 hRp hR1 htR hτR
    b.C_le_normalizer b.t_mem_T b.τ_mem_T h.t_ne_one b.τ_ne_one (by rw [hRt, hRτ]; exact hq1)
  refine ⟨P, hRP, hPN, hPp, hPn, hPmem, ?_⟩
  obtain ⟨X, hXp, -, htX, hτX, hCX, hXcard⟩ := b.exists_cube hp hq5 hp3 h51
  set Z := X ⊓ Subgroup.centralizer (X : Set G) with hZdef
  have hZp : IsPGroup h.p Z := hXp.to_le inf_le_left
  have hZN : ∀ {g : G}, g ∈ Subgroup.normalizer (X : Set G) →
      g ∈ Subgroup.normalizer (Z : Set G) := by
    intro g hg
    refine mem_normalizer_of_conj_mem fun z hz => ⟨(Subgroup.mem_normalizer_iff.mp hg z).mp hz.1,
      Subgroup.mem_centralizer_iff.mpr fun x hx => ?_⟩
    have hx' : g⁻¹ * x * g ∈ X := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) x).mp hx
      simpa using this
    have hzx := (Subgroup.mem_centralizer_iff.mp hz.2) _ hx'
    calc x * (g * z * g⁻¹) = g * ((g⁻¹ * x * g) * z) * g⁻¹ := by group
      _ = g * (z * (g⁻¹ * x * g)) * g⁻¹ := by rw [hzx]
      _ = g * z * g⁻¹ * x := by group
  have hZ1 : Nat.card Z ≠ 1 := by
    have : Nontrivial X := by
      rw [← Finite.one_lt_card_iff_nontrivial, hXcard]
      exact Nat.one_lt_pow (by norm_num) (by omega)
    have hcen := (hXp.center_nontrivial)
    have hZeq : Z = (Subgroup.center X).map X.subtype := by
      ext z
      constructor
      · intro hz
        refine ⟨⟨z, hz.1⟩, Subgroup.mem_center_iff.mpr fun x => Subtype.ext ?_, rfl⟩
        exact ((Subgroup.mem_centralizer_iff.mp hz.2) x x.2)
      · rintro ⟨z, hz, rfl⟩
        refine ⟨z.2, Subgroup.mem_centralizer_iff.mpr fun x hx => ?_⟩
        exact congrArg Subtype.val ((Subgroup.mem_center_iff.mp hz) ⟨x, hx⟩)
    rw [hZeq, Subgroup.card_map_of_injective X.subtype_injective]
    exact (Finite.one_lt_card_iff_nontrivial.mpr hcen).ne'
  have hZprod := b.card_eq_prod hp hq5 hZp (hZN htX) (hZN hτX)
  have hCZ : b.C ≤ Subgroup.normalizer (Z : Set G) := fun x hx => hZN (hCX hx)
  obtain ⟨u, hu, hZu⟩ : ∃ u : G, (u = h.t ∨ u = b.τ ∨ u = h.t * b.τ) ∧
      Nat.card (Z ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) = h.q := by
    rcases b.card_inf_eq hp hq5 hp3 hZp hCZ (Or.inl rfl) with h1 | h1
    · rcases b.card_inf_eq hp hq5 hp3 hZp hCZ (Or.inr (Or.inl rfl)) with h2 | h2
      · rcases b.card_inf_eq hp hq5 hp3 hZp hCZ (Or.inr (Or.inr rfl)) with h3 | h3
        · exfalso
          rw [h1, h2, h3] at hZprod
          exact hZ1 hZprod
        · exact ⟨_, Or.inr (Or.inr rfl), h3⟩
      · exact ⟨_, Or.inr (Or.inl rfl), h2⟩
    · exact ⟨_, Or.inl rfl, h1⟩
  obtain ⟨g, hg⟩ := h.exists_conj_of_card_eq hp b.R_le_F b.card_R (b.orderOf_eq_two hu)
    (inf_le_right : Z ⊓ Subgroup.centralizer ({u} : Set G) ≤ _) hZu
  set X' := X.map (MulAut.conj g).toMonoidHom with hX'def
  have hX'N : X' ≤ Subgroup.normalizer (b.R : Set G) := by
    rintro _ ⟨x, hx, rfl⟩
    rw [← hg]
    refine mem_normalizer_of_conj_mem fun y hy => ?_
    obtain ⟨z, hz, rfl⟩ := hy
    have hzx : z * x = x * z := ((Subgroup.mem_centralizer_iff.mp hz.1.2) x hx).symm
    refine ⟨z, hz, ?_⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    have hzx' : x * z * x⁻¹ = z := by rw [← hzx, mul_inv_cancel_right]
    calc g * z * g⁻¹ = g * (x * z * x⁻¹) * g⁻¹ := by rw [hzx']
      _ = g * x * g⁻¹ * (g * z * g⁻¹) * (g * x * g⁻¹)⁻¹ := by group
  have hX'P : X' ≤ P := by
    rintro _ ⟨x, hx, rfl⟩
    obtain ⟨n, hn⟩ := hXp ⟨x, hx⟩
    have hxn : x ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
    refine hPmem _ (hX'N ⟨x, hx, rfl⟩) n ?_
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    rw [conj_pow, hxn, mul_one, mul_inv_cancel]
  have hle := Subgroup.card_le_of_le hX'P
  rw [hX'def, Subgroup.card_map_of_injective (MulAut.conj g).injective, hXcard, hPcard] at hle
  have hq2 : 2 ≤ h.q := by
    have h5 := h.five_lt
    rw [← JTHyp.q_eq] at h5
    omega
  have hk3 : 3 ≤ k := (Nat.pow_le_pow_iff_right hq2).mp hle
  rw [hPcard, show k = 3 by omega]

end BorelData

end CFSG.Walter.JT
