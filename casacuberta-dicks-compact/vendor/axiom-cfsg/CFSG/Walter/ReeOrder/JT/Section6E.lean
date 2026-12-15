/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section6E.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.LowTwoRankDefs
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
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Res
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.Walter.ReeOrder.JT.PSL2Unipotent
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4F
public import CFSG.Walter.ReeOrder.JT.Section4G
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IE
public import CFSG.Walter.ReeOrder.JT.Section6A
public import CFSG.Walter.ReeOrder.JT.Section6B
public import CFSG.Walter.ReeOrder.JT.Section6C
public import CFSG.Walter.ReeOrder.JT.Section6D
public import CFSG.Walter.ReeOrder.JT.Section7L
public import CFSG.Walter.ReeOrder.JT.Section7T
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

theorem commutator_mem_of_fpf {P R : Subgroup X} (hRP : R ≤ P)
    (hRn : ∀ x ∈ P, x ∈ Subgroup.normalizer (R : Set X)) (hRodd : Odd (Nat.card R)) {u : X}
    (hu : u * u = 1) (huP : u ∈ Subgroup.normalizer (P : Set X))
    (huR : u ∈ Subgroup.normalizer (R : Set X)) (hfix : ∀ x ∈ P, x * u = u * x → x ∈ R) :
    ∀ x ∈ P, ∀ y ∈ P, x * y * x⁻¹ * y⁻¹ ∈ R := by
  classical
  set R' := R.subgroupOf P with hR'def
  have hR'n : R'.Normal := ⟨fun n hn g => by
    rw [hR'def, Subgroup.mem_subgroupOf] at hn ⊢
    have := (Subgroup.mem_normalizer_iff.mp (hRn g g.2) n).mp hn
    simpa using this⟩
  let φ : P →* P :=
    { toFun := fun x => ⟨u * x * u⁻¹, (Subgroup.mem_normalizer_iff.mp huP x).mp x.2⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun x y => Subtype.ext (by simp only [Subgroup.coe_mul]; group) }
  have hφR : R' ≤ R'.comap φ := by
    intro x hx
    rw [Subgroup.mem_comap]
    rw [hR'def, Subgroup.mem_subgroupOf] at hx ⊢
    exact (Subgroup.mem_normalizer_iff.mp huR x).mp hx
  set φ' := QuotientGroup.map R' R' φ hφR with hφ'def
  have huinv : u⁻¹ = u := inv_eq_of_mul_eq_one_right hu
  have hfpf : MonoidHom.FixedPointFree φ' := by
    intro a ha
    induction a using QuotientGroup.induction_on with
    | H x =>
    rw [hφ'def, QuotientGroup.map_mk] at ha
    have h1 : (φ x)⁻¹ * x ∈ R' := QuotientGroup.eq.mp ha
    rw [hR'def, Subgroup.mem_subgroupOf] at h1
    have h2 : (x : X)⁻¹ * u * x * u⁻¹ ∈ R := by
      have := R.inv_mem h1
      simp only [Subgroup.coe_mul, Subgroup.coe_inv, inv_inv, mul_inv_rev] at this
      have hφx : ((φ x : P) : X) = u * x * u⁻¹ := rfl
      rw [hφx] at this
      simpa [mul_assoc] using this
    obtain ⟨n, hnR, hn⟩ := exists_mem_centralizer_coset hRodd hu huR h2
    have hxn : (x : X) * n⁻¹ ∈ R := hfix _ (P.mul_mem x.2 (P.inv_mem (hRP hnR))) hn
    have hx : (x : X) ∈ R := by
      have := R.mul_mem hxn hnR
      simpa using this
    rw [QuotientGroup.eq_one_iff, hR'def, Subgroup.mem_subgroupOf]
    exact hx
  have hinvol : Function.Involutive φ' := by
    intro a
    induction a using QuotientGroup.induction_on with
    | H x =>
    rw [hφ'def, QuotientGroup.map_mk, QuotientGroup.map_mk]
    congr 1
    apply Subtype.ext
    change u * (u * (x : X) * u⁻¹) * u⁻¹ = x
    rw [huinv]
    calc u * (u * (x : X) * u) * u = (u * u) * x * (u * u) := by group
      _ = x := by rw [hu]; group
  have hcomm := MonoidHom.FixedPointFree.commute_all_of_involutive hfpf hinvol
  intro x hx y hy
  have h1 := (hcomm (QuotientGroup.mk ⟨y⁻¹, P.inv_mem hy⟩)
    (QuotientGroup.mk ⟨x⁻¹, P.inv_mem hx⟩)).eq
  rw [← QuotientGroup.mk_mul, ← QuotientGroup.mk_mul, QuotientGroup.eq, hR'def,
    Subgroup.mem_subgroupOf] at h1
  simpa [mul_assoc] using h1

omit [Finite X] in
theorem mem_normalizer_sup {A B : Subgroup X} {u : X}
    (hA : u ∈ Subgroup.normalizer (A : Set X)) (hB : u ∈ Subgroup.normalizer (B : Set X)) :
    u ∈ Subgroup.normalizer ((A ⊔ B : Subgroup X) : Set X) := by
  rw [Subgroup.mem_normalizer_iff_map_conj_eq] at hA hB ⊢
  rw [Subgroup.map_sup, hA, hB]

end General

namespace BorelData

variable {h : JTHyp G} (b : BorelData h)

theorem comm_of_mem {u v : G} (hu : u = h.t ∨ u = b.τ ∨ u = h.t * b.τ)
    (hv : v = h.t ∨ v = b.τ ∨ v = h.t * b.τ) : u * v = v * u := by
  have hc : Commute h.t b.τ := b.τ_comm_t.symm
  rcases hu with rfl | rfl | rfl <;> rcases hv with rfl | rfl | rfl
  · rfl
  · exact hc.eq
  · exact ((Commute.refl h.t).mul_right hc).eq
  · exact hc.symm.eq
  · rfl
  · exact (hc.symm.mul_right (Commute.refl b.τ)).eq
  · exact ((Commute.refl h.t).mul_left hc.symm).eq
  · exact (hc.mul_left (Commute.refl b.τ)).eq
  · rfl

structure M1Data where
  P : Subgroup G
  R_le : b.R ≤ P
  le_normalizer : P ≤ Subgroup.normalizer (b.R : Set G)
  isPGroup : IsPGroup h.p P
  normal : ∀ g ∈ Subgroup.normalizer (b.R : Set G), g ∈ Subgroup.normalizer (P : Set G)
  mem : ∀ y ∈ Subgroup.normalizer (b.R : Set G), ∀ n : ℕ, y ^ h.p ^ n = 1 → y ∈ P
  card : Nat.card P = h.q ^ 3

theorem t_mem_normalizer_R : h.t ∈ Subgroup.normalizer (b.R : Set G) :=
  Subgroup.centralizer_le_normalizer _
    (Subgroup.mem_centralizer_iff.mpr fun _ hx => (b.R_comm_t hx))

theorem τ_mem_normalizer_R : b.τ ∈ Subgroup.normalizer (b.R : Set G) :=
  mem_normalizer_of_conj_mem fun x hx => by rw [b.τ_inv x hx]; exact Subgroup.inv_mem _ hx

theorem isPGroup_R : IsPGroup h.p b.R := IsPGroup.of_card (by rw [b.card_R, JTHyp.q_eq])

theorem nonempty_m1Data
    (hp : h.p ≠ 2) (hq5 : h.q % 8 = 5) (hp3 : h.p ≠ 3)
    (h51 : h.q ^ 3 ∣ Nat.card G) : Nonempty b.M1Data := by
  obtain ⟨P, h1, h2, h3, h4, h5, h6⟩ := b.exists_M₁ hp hq5 hp3 h51
  exact ⟨⟨P, h1, h2, h3, h4, h5, h6⟩⟩

namespace M1Data

variable {b} (d : b.M1Data)

theorem t_mem : h.t ∈ Subgroup.normalizer (d.P : Set G) := d.normal _ b.t_mem_normalizer_R

theorem τ_mem : b.τ ∈ Subgroup.normalizer (d.P : Set G) := d.normal _ b.τ_mem_normalizer_R

theorem C_le : b.C ≤ Subgroup.normalizer (d.P : Set G) := fun _ hx =>
  d.normal _ (b.C_le_normalizer hx)

theorem mem_normalizer_inf {u v : G} (hu : u = h.t ∨ u = b.τ ∨ u = h.t * b.τ)
    (hv : v = h.t ∨ v = b.τ ∨ v = h.t * b.τ) :
    u ∈ Subgroup.normalizer ((d.P ⊓ Subgroup.centralizer ({v} : Set G) : Subgroup G) :
      Set G) := by
  have huP : u ∈ Subgroup.normalizer (d.P : Set G) := by
    rcases hu with rfl | rfl | rfl
    · exact d.t_mem
    · exact d.τ_mem
    · exact Subgroup.mul_mem _ d.t_mem d.τ_mem
  exact BorelData.mem_normalizer_inf huP (b.comm_of_mem hu hv)

variable (hp : h.p ≠ 2) (hq5 : h.q % 8 = 5) (hp3 : h.p ≠ 3)
include hp hq5 hp3

theorem card_inf
    {u : G} (hu : u = h.t ∨ u = b.τ ∨ u = h.t * b.τ) :
    Nat.card (d.P ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) = h.q := by
  have hprod := b.card_eq_prod hp hq5 d.isPGroup d.t_mem d.τ_mem
  rw [d.card] at hprod
  have hq2 : 2 ≤ h.q := by
    have h5 := h.five_lt
    rw [← JTHyp.q_eq] at h5
    omega
  have hle : ∀ {v : G}, (v = h.t ∨ v = b.τ ∨ v = h.t * b.τ) →
      Nat.card (d.P ⊓ Subgroup.centralizer ({v} : Set G) : Subgroup G) = 1 ∨
        Nat.card (d.P ⊓ Subgroup.centralizer ({v} : Set G) : Subgroup G) = h.q :=
    fun hv => b.card_inf_eq hp hq5 hp3 d.isPGroup d.C_le hv
  have hq3 : h.q ^ 3 = h.q * h.q * h.q := by ring
  rcases hle (Or.inl rfl) with h1 | h1 <;> rcases hle (Or.inr (Or.inl rfl)) with h2 | h2 <;>
    rcases hle (Or.inr (Or.inr rfl)) with h3 | h3 <;> rw [h1, h2, h3, hq3] at hprod <;>
    rcases hu with rfl | rfl | rfl <;> first | assumption | (exfalso; nlinarith)

theorem inf_t :
    d.P ⊓ Subgroup.centralizer ({h.t} : Set G) = b.R := by
  symm
  refine Subgroup.eq_of_le_of_card_ge (fun x hx => ⟨d.R_le hx,
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (b.R_comm_t hx)⟩) ?_
  rw [d.card_inf hp hq5 hp3 (Or.inl rfl), b.card_R]

omit hp3 in
theorem inf_T
    {x : G} (hx : x ∈ d.P) (h1 : x * h.t = h.t * x) (h2 : x * b.τ = b.τ * x) :
    x = 1 := by
  obtain ⟨n, hn⟩ := d.isPGroup ⟨x, hx⟩
  have hxn : x ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
  have hxC : x ∈ b.C := b.mem_C_of_commute hp hq5 h1 h2
    (Odd.of_dvd_nat ((Fact.out : h.p.Prime).odd_of_ne_two hp).pow (orderOf_dvd_of_pow_eq_one hxn))
  exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes
    (Nat.Coprime.pow_left n b.coprime_card_C.symm) (orderOf_dvd_of_pow_eq_one hxn)
    (Subgroup.orderOf_dvd_natCard _ hxC))

theorem commute_R
    {u : G} (hu : u = b.τ ∨ u = h.t * b.τ) :
    ∀ x ∈ b.R, ∀ y ∈ d.P ⊓ Subgroup.centralizer ({u} : Set G), x * y = y * x := by
  have hu' : u = h.t ∨ u = b.τ ∨ u = h.t * b.τ := Or.inr hu
  set Ru := d.P ⊓ Subgroup.centralizer ({u} : Set G) with hRudef
  have hRuR : Ru ≤ Subgroup.normalizer (b.R : Set G) := inf_le_left.trans d.le_normalizer
  have hRup : IsPGroup h.p Ru := d.isPGroup.to_le inf_le_left
  have hdisj : Disjoint Ru b.R := by
    rw [Subgroup.disjoint_def]
    intro x hxu hxR
    refine d.inf_T hp hq5 (d.R_le hxR) (b.R_comm_t hxR) ?_
    have hxu' := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxu.2
    rcases hu with rfl | rfl
    · exact hxu'
    · have hxt := b.R_comm_t hxR
      have e : b.τ = h.t⁻¹ * (h.t * b.τ) := by group
      rw [e]
      exact ((Commute.inv_right (hxt : Commute x h.t)).mul_right
        (hxu' : Commute x (h.t * b.τ))).eq
  set W := Ru ⊔ b.R with hWdef
  have hWcard : Nat.card W = h.q * h.q := by
    rw [hWdef, card_sup_eq_mul_of_disjoint hRuR hdisj, d.card_inf hp hq5 hp3 hu', b.card_R]
  have hWp : IsPGroup h.p W := hRup.to_sup_of_normal_right' b.isPGroup_R hRuR
  have hWP : W ≤ d.P := sup_le inf_le_left d.R_le
  have hTW : ∀ {v : G}, (v = h.t ∨ v = b.τ ∨ v = h.t * b.τ) →
      v ∈ Subgroup.normalizer (W : Set G) := by
    intro v hv
    have h1 : v ∈ Subgroup.normalizer (Ru : Set G) := d.mem_normalizer_inf hv hu'
    have h2 : v ∈ Subgroup.normalizer (b.R : Set G) := by
      rcases hv with rfl | rfl | rfl
      · exact b.t_mem_normalizer_R
      · exact b.τ_mem_normalizer_R
      · exact Subgroup.mul_mem _ b.t_mem_normalizer_R b.τ_mem_normalizer_R
    exact mem_normalizer_sup h1 h2
  have hWt : W ⊓ Subgroup.centralizer ({h.t} : Set G) = b.R := by
    refine le_antisymm (fun x hx => ?_) (fun x hx => ⟨Subgroup.mem_sup_right hx,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (b.R_comm_t hx)⟩)
    rw [← d.inf_t hp hq5 hp3]
    exact ⟨hWP hx.1, hx.2⟩
  have hWu : W ⊓ Subgroup.centralizer ({u} : Set G) = Ru :=
    le_antisymm (fun x hx => ⟨hWP hx.1, hx.2⟩) (fun x hx => ⟨Subgroup.mem_sup_left hx, hx.2⟩)
  have hprod := b.card_eq_prod hp hq5 hWp (hTW (Or.inl rfl)) (hTW (Or.inr (Or.inl rfl)))
  rw [hWcard, hWt, b.card_R] at hprod
  have hq0 : 0 < h.q := by rw [JTHyp.q_eq]; exact pow_pos (Fact.out : h.p.Prime).pos _
  obtain ⟨w, hw, hw1⟩ : ∃ w : G, (w = b.τ ∨ w = h.t * b.τ) ∧
      W ⊓ Subgroup.centralizer ({w} : Set G) = ⊥ := by
    rcases hu with rfl | rfl
    · rw [hWu, d.card_inf hp hq5 hp3 hu'] at hprod
      refine ⟨h.t * b.τ, Or.inr rfl, ?_⟩
      rw [← Subgroup.card_eq_one]
      have : h.q * h.q * 1 = h.q * h.q * Nat.card (W ⊓ Subgroup.centralizer
          ({h.t * b.τ} : Set G) : Subgroup G) := by rw [mul_one]; exact hprod
      exact (Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hq0 hq0) this).symm
    · rw [hWu, d.card_inf hp hq5 hp3 hu'] at hprod
      refine ⟨b.τ, Or.inl rfl, ?_⟩
      rw [← Subgroup.card_eq_one]
      have : h.q * h.q * 1 = h.q * h.q * Nat.card (W ⊓ Subgroup.centralizer
          ({b.τ} : Set G) : Subgroup G) := by
        calc h.q * h.q * 1 = h.q * h.q := mul_one _
          _ = h.q * Nat.card (W ⊓ Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) * h.q :=
            hprod
          _ = h.q * h.q * Nat.card (W ⊓ Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) := by
            ring
      exact (Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hq0 hq0) this).symm
  have hww : w * w = 1 := by
    have := b.orderOf_eq_two (Or.inr hw)
    rw [← pow_two, ← this, pow_orderOf_eq_one]
  have hfix : ∀ x ∈ W, w * x * w⁻¹ = x → x = 1 := by
    intro x hx hwx
    have hxw : x ∈ W ⊓ Subgroup.centralizer ({w} : Set G) := ⟨hx,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (by
        calc x * w = w * x * w⁻¹ * w := by rw [hwx]
          _ = w * x := by group)⟩
    rw [hw1] at hxw
    exact Subgroup.mem_bot.mp hxw
  have hWc := commute_of_fpf_involution hww (hTW (Or.inr hw)) hfix
  intro x hx y hy
  exact hWc x (Subgroup.mem_sup_right hx) y (Subgroup.mem_sup_left hy)

theorem eq_of_le
    {W : Subgroup G} (hWP : W ≤ d.P) (htW : h.t ∈ Subgroup.normalizer (W : Set G))
    (hτW : b.τ ∈ Subgroup.normalizer (W : Set G)) (hRW : b.R ≤ W)
    (h2 : d.P ⊓ Subgroup.centralizer ({b.τ} : Set G) ≤ W)
    (h3 : d.P ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) ≤ W) : W = d.P := by
  have hWp : IsPGroup h.p W := d.isPGroup.to_le hWP
  have hprod := b.card_eq_prod hp hq5 hWp htW hτW
  refine Subgroup.eq_of_le_of_card_ge hWP ?_
  have k1 : Nat.card b.R ≤ Nat.card (W ⊓ Subgroup.centralizer ({h.t} : Set G) : Subgroup G) :=
    Subgroup.card_le_of_le fun x hx => ⟨hRW hx,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (b.R_comm_t hx)⟩
  have k2 : Nat.card (d.P ⊓ Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) ≤
      Nat.card (W ⊓ Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) :=
    Subgroup.card_le_of_le fun x hx => ⟨h2 hx, hx.2⟩
  have k3 : Nat.card (d.P ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) : Subgroup G) ≤
      Nat.card (W ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) : Subgroup G) :=
    Subgroup.card_le_of_le fun x hx => ⟨h3 hx, hx.2⟩
  rw [b.card_R] at k1
  rw [d.card_inf hp hq5 hp3 (Or.inr (Or.inl rfl))] at k2
  rw [d.card_inf hp hq5 hp3 (Or.inr (Or.inr rfl))] at k3
  rw [hprod, d.card, pow_three, ← mul_assoc]
  exact Nat.mul_le_mul (Nat.mul_le_mul k1 k2) k3

theorem R_le_center
    {x : G} (hx : x ∈ b.R) {y : G} (hy : y ∈ d.P) :
    x * y = y * x := by
  have hRc : ∀ a ∈ b.R, ∀ c ∈ b.R, a * c = c * a := by
    have := (psl2UnipotentFacts h.F h.iso hp h.f_pos).abelian b.R b.R_le_F
      (by rw [b.card_R, JTHyp.q_eq])
    intro a ha c hc
    exact congrArg Subtype.val (this.is_comm.comm ⟨a, ha⟩ ⟨c, hc⟩)
  set W := Subgroup.centralizer ({x} : Set G) ⊓ d.P with hWdef
  have hRW : b.R ≤ W := fun z hz => ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    (hRc z hz x hx), d.R_le hz⟩
  have hW2 : d.P ⊓ Subgroup.centralizer ({b.τ} : Set G) ≤ W := fun z hz =>
    ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (d.commute_R hp hq5 hp3 (Or.inl rfl) x hx z
      hz).symm, hz.1⟩
  have hW3 : d.P ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) ≤ W := fun z hz =>
    ⟨CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (d.commute_R hp hq5 hp3 (Or.inr rfl) x hx z
      hz).symm, hz.1⟩
  have hxt := b.R_comm_t hx
  have hcN : ∀ {g : G}, g ∈ Subgroup.normalizer (d.P : Set G) → g * x = x * g ∨ g * x * g⁻¹ = x⁻¹ →
      g ∈ Subgroup.normalizer (W : Set G) := by
    intro g hgP hgx
    refine mem_normalizer_of_conj_mem fun z hz => Subgroup.mem_inf.mpr ⟨?_,
      (Subgroup.mem_normalizer_iff.mp hgP z).mp hz.2⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hzx := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hz.1
    rcases hgx with hgx | hgx
    · have h1 : Commute x g := hgx.symm
      have h2 : Commute x z := hzx.symm
      exact ((h1.mul_right h2).mul_right h1.inv_right).symm.eq
    ·
      have hinv : g * z * g⁻¹ * x⁻¹ = x⁻¹ * (g * z * g⁻¹) := by
        rw [← hgx]
        calc g * z * g⁻¹ * (g * x * g⁻¹) = g * (z * x) * g⁻¹ := by group
          _ = g * (x * z) * g⁻¹ := by rw [hzx]
          _ = g * x * g⁻¹ * (g * z * g⁻¹) := by group
      have := (Commute.inv_right (hinv : Commute (g * z * g⁻¹) x⁻¹)).eq
      rwa [inv_inv] at this
  have htW : h.t ∈ Subgroup.normalizer (W : Set G) := hcN d.t_mem (Or.inl hxt.symm)
  have hτW : b.τ ∈ Subgroup.normalizer (W : Set G) := hcN d.τ_mem (Or.inr (b.τ_inv x hx))
  have hWP := d.eq_of_le hp hq5 hp3 inf_le_right htW hτW hRW hW2 hW3
  have hyW : y ∈ W := by rw [hWdef, hWP]; exact hy
  exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyW.1).symm

theorem commutator_mem
    {x : G} (hx : x ∈ d.P) {y : G} (hy : y ∈ d.P) :
    x * y * x⁻¹ * y⁻¹ ∈ b.R := by
  refine commutator_mem_of_fpf d.R_le (fun z hz => d.le_normalizer hz) ?_ h.t_mul_t d.t_mem
    b.t_mem_normalizer_R (fun z hz hzt => ?_) x hx y hy
  · rw [b.card_R]
    exact h.odd_q hp
  · rw [← d.inf_t hp hq5 hp3]
    exact ⟨hz, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hzt⟩

theorem commute
    {x : G} (hx : x ∈ d.P) {y : G} (hy : y ∈ d.P) : x * y = y * x := by
  classical
  have hq1 : h.q ≠ 1 := by
    have h5 := h.five_lt
    rw [← JTHyp.q_eq] at h5
    omega
  have key : ∀ {u : G}, (u = b.τ ∨ u = h.t * b.τ) →
      ∀ z ∈ d.P ⊓ Subgroup.centralizer ({u} : Set G), ∀ w ∈ d.P, z * w = w * z := by
    intro u hu
    have hu' : u = h.t ∨ u = b.τ ∨ u = h.t * b.τ := Or.inr hu
    set Ru := d.P ⊓ Subgroup.centralizer ({u} : Set G) with hRudef
    have hRucard : Nat.card Ru = h.q := d.card_inf hp hq5 hp3 hu'
    obtain ⟨g, hg⟩ := h.exists_conj_of_card_eq hp b.R_le_F b.card_R (b.orderOf_eq_two hu')
      (inf_le_right : Ru ≤ _) hRucard
    have hgR : ∀ {a : G}, a ∈ Ru ↔ g * a * g⁻¹ ∈ b.R := by
      intro a
      constructor
      · intro ha
        rw [← hg]
        exact ⟨a, ha, rfl⟩
      · intro ha
        rw [← hg] at ha
        obtain ⟨a', ha', ha'e⟩ := ha
        simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at ha'e
        have : a' = a := by
          have := congrArg (fun z => g⁻¹ * z * g) ha'e
          simpa [mul_assoc] using this
        rw [← this]
        exact ha'
    set P' := d.P.map (MulAut.conj g⁻¹).toMonoidHom with hP'def
    have hP'mem : ∀ {a : G}, a ∈ P' ↔ g * a * g⁻¹ ∈ d.P := by
      intro a
      constructor
      · rintro ⟨a', ha', rfl⟩
        simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv]
        simpa [mul_assoc] using ha'
      · intro ha
        refine ⟨g * a * g⁻¹, ha, ?_⟩
        simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv]
        group
    have hP'card : Nat.card P' = h.q ^ 3 := by
      rw [hP'def, Subgroup.card_map_of_injective (MulAut.conj g⁻¹).injective, d.card]
    have hP'p : IsPGroup h.p P' := d.isPGroup.map _
    have hNRu : ∀ {a : G}, a ∈ Subgroup.normalizer (Ru : Set G) →
        g * a * g⁻¹ ∈ Subgroup.normalizer (b.R : Set G) := by
      intro a ha
      refine mem_normalizer_of_conj_mem fun z hz => ?_
      have hz' : g⁻¹ * z * g ∈ Ru := hgR.mpr (by simpa [mul_assoc] using hz)
      have h1 := (Subgroup.mem_normalizer_iff.mp ha _).mp hz'
      have h2 := hgR.mp h1
      have : g * (a * (g⁻¹ * z * g) * a⁻¹) * g⁻¹ = g * a * g⁻¹ * z * (g * a * g⁻¹)⁻¹ := by group
      rwa [this] at h2
    have hRP' : b.R ≤ P' := by
      intro z hz
      have hzN : z ∈ Subgroup.normalizer (Ru : Set G) := by
        refine mem_normalizer_of_conj_mem fun a ha => ?_
        rw [show z * a * z⁻¹ = a by
          rw [d.commute_R hp hq5 hp3 hu z hz a ha, mul_inv_cancel_right]]
        exact ha
      obtain ⟨n, hn⟩ := b.isPGroup_R ⟨z, hz⟩
      have hzn : z ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
      refine hP'mem.mpr (d.mem _ (hNRu hzN) n ?_)
      rw [conj_pow, hzn, mul_one, mul_inv_cancel]
    have hRuP' : Ru ≤ P' := fun z hz => hP'mem.mpr (d.R_le (hgR.mp hz))
    set X := b.R ⊔ Ru with hXdef
    have hRuR : Ru ≤ Subgroup.normalizer (b.R : Set G) := inf_le_left.trans d.le_normalizer
    have hXmem : ∀ {a : G}, a ∈ X ↔ ∃ r ∈ b.R, ∃ v ∈ Ru, r * v = a := by
      intro a
      have hle : b.R ≤ Subgroup.normalizer (Ru : Set G) := fun r hr =>
        mem_normalizer_of_conj_mem fun v hv => by
          rw [d.commute_R hp hq5 hp3 hu r hr v hv, mul_inv_cancel_right]
          exact hv
      rw [← SetLike.mem_coe, hXdef, Subgroup.coe_mul_of_left_le_normalizer_right _ _ hle]
      exact Iff.rfl
    have hXP : X ≤ d.P := sup_le d.R_le inf_le_left
    have hXP' : X ≤ P' := sup_le hRP' hRuP'
    have hPX : ∀ a ∈ d.P, a ∈ Subgroup.normalizer (X : Set G) := by
      intro a ha
      refine mem_normalizer_of_conj_mem fun z hz => ?_
      have hc := d.commutator_mem hp hq5 hp3 ha (hXP hz)
      have : a * z * a⁻¹ = (a * z * a⁻¹ * z⁻¹) * z := by group
      rw [this]
      exact X.mul_mem (Subgroup.mem_sup_left hc) hz
    have hP'X : ∀ a ∈ P', a ∈ Subgroup.normalizer (X : Set G) := by
      intro a ha
      refine mem_normalizer_of_conj_mem fun z hz => ?_
      have hc : a * z * a⁻¹ * z⁻¹ ∈ Ru := by
        refine hgR.mpr ?_
        have := d.commutator_mem hp hq5 hp3 (hP'mem.mp ha) (hP'mem.mp (hXP' hz))
        have e : g * a * g⁻¹ * (g * z * g⁻¹) * (g * a * g⁻¹)⁻¹ * (g * z * g⁻¹)⁻¹ =
            g * (a * z * a⁻¹ * z⁻¹) * g⁻¹ := by group
        rwa [e] at this
      have : a * z * a⁻¹ = (a * z * a⁻¹ * z⁻¹) * z := by group
      rw [this]
      exact X.mul_mem (Subgroup.mem_sup_right hc) hz
    have hXp : IsPGroup h.p X := hXP.trans le_rfl |> fun hle => d.isPGroup.to_le hle
    have hX1 : X ≠ ⊥ := fun h0 => by
      have := Subgroup.card_le_of_le (le_sup_left : b.R ≤ X)
      rw [hXdef] at h0
      rw [h0, Subgroup.card_bot, b.card_R] at this
      have h5 := h.five_lt
      rw [← JTHyp.q_eq] at h5
      omega
    have hTX : ∀ {v : G}, (v = h.t ∨ v = b.τ ∨ v = h.t * b.τ) →
        v ∈ Subgroup.normalizer (X : Set G) := by
      intro v hv
      have h2 : v ∈ Subgroup.normalizer (b.R : Set G) := by
        rcases hv with rfl | rfl | rfl
        · exact b.t_mem_normalizer_R
        · exact b.τ_mem_normalizer_R
        · exact Subgroup.mul_mem _ b.t_mem_normalizer_R b.τ_mem_normalizer_R
      exact mem_normalizer_sup h2 (d.mem_normalizer_inf hv hu')
    have hCX : b.C ≤ Subgroup.normalizer (X : Set G) := by
      intro c hc
      have hcR := b.C_le_normalizer hc
      have hcRu : c ∈ Subgroup.normalizer (Ru : Set G) :=
        BorelData.mem_normalizer_inf (d.C_le hc)
          (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (b.C_le_centralizer hu' hc))
      exact mem_normalizer_sup hcR hcRu
    have hXt : X ⊓ Subgroup.centralizer ({h.t} : Set G) = b.R := by
      refine le_antisymm (fun z hz => ?_) (fun z hz => ⟨Subgroup.mem_sup_left hz,
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (b.R_comm_t hz)⟩)
      rw [← d.inf_t hp hq5 hp3]
      exact ⟨hXP hz.1, hz.2⟩
    have hdisj : Disjoint Ru b.R := by
      rw [Subgroup.disjoint_def]
      intro z hzu hzR
      refine d.inf_T hp hq5 (d.R_le hzR) (b.R_comm_t hzR) ?_
      have hzu' := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hzu.2
      rcases hu with rfl | rfl
      · exact hzu'
      · have hzt := b.R_comm_t hzR
        have e : b.τ = h.t⁻¹ * (h.t * b.τ) := by group
        rw [e]
        exact ((Commute.inv_right (hzt : Commute z h.t)).mul_right
          (hzu' : Commute z (h.t * b.τ))).eq
    have hXcard : Nat.card X = h.q * h.q := by
      rw [hXdef, sup_comm, card_sup_eq_mul_of_disjoint hRuR hdisj, hRucard, b.card_R]
    have hXu : X ⊓ Subgroup.centralizer ({u} : Set G) = Ru :=
      le_antisymm (fun z hz => ⟨hXP hz.1, hz.2⟩) (fun z hz => ⟨Subgroup.mem_sup_right hz, hz.2⟩)
    have hprodX := b.card_eq_prod hp hq5 hXp (hTX (Or.inl rfl)) (hTX (Or.inr (Or.inl rfl)))
    rw [hXcard, hXt, b.card_R] at hprodX
    have hq0 : 0 < h.q := by rw [JTHyp.q_eq]; exact pow_pos (Fact.out : h.p.Prime).pos _
    obtain ⟨w, hwT, hw1, hXw⟩ : ∃ w : G, w ∈ b.T ∧ w ≠ 1 ∧
        Nat.card (X ⊓ Subgroup.centralizer ({w} : Set G) : Subgroup G) = 1 := by
      rcases hu with rfl | rfl
      · rw [hXu, hRucard] at hprodX
        refine ⟨h.t * b.τ, b.mem_T_iff.mpr (Or.inl rfl), ?_, ?_⟩
        · have := b.orderOf_eq_two (Or.inr (Or.inr rfl))
          intro h0
          rw [h0, orderOf_one] at this
          omega
        · have : h.q * h.q * 1 = h.q * h.q * Nat.card (X ⊓ Subgroup.centralizer
              ({h.t * b.τ} : Set G) : Subgroup G) := by rw [mul_one]; exact hprodX
          exact (Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hq0 hq0) this).symm
      · rw [hXu, hRucard] at hprodX
        refine ⟨b.τ, b.τ_mem_T, b.τ_ne_one, ?_⟩
        have : h.q * h.q * 1 = h.q * h.q * Nat.card (X ⊓ Subgroup.centralizer
            ({b.τ} : Set G) : Subgroup G) := by
          rw [mul_one]
          calc h.q * h.q = h.q * Nat.card (X ⊓ Subgroup.centralizer ({b.τ} : Set G) :
                Subgroup G) * h.q := hprodX
            _ = h.q * h.q * Nat.card (X ⊓ Subgroup.centralizer ({b.τ} : Set G) :
                Subgroup G) := by ring
        exact (Nat.eq_of_mul_eq_mul_left (Nat.mul_pos hq0 hq0) this).symm
    obtain ⟨P₂, -, -, hP₂p, -, hP₂mem, k, hk, hP₂card⟩ := b.exists_P hp hq5 hp3 hXp hX1
      (hTX (Or.inl rfl)) (hTX (Or.inr (Or.inl rfl))) hCX b.t_mem_T hwT h.t_ne_one hw1
      (by rw [hXt, hXw, b.card_R]; exact hq1)
    have hPP₂ : d.P ≤ P₂ := fun a ha => by
      obtain ⟨n, hn⟩ := d.isPGroup ⟨a, ha⟩
      exact hP₂mem a (hPX a ha) n (by simpa using congrArg Subtype.val hn)
    have hP'P₂ : P' ≤ P₂ := fun a ha => by
      obtain ⟨n, hn⟩ := hP'p ⟨a, ha⟩
      exact hP₂mem a (hP'X a ha) n (by simpa using congrArg Subtype.val hn)
    have hq2 : 2 ≤ h.q := by
      have h5 := h.five_lt
      rw [← JTHyp.q_eq] at h5
      omega
    have hk3 : k = 3 := by
      have := Subgroup.card_le_of_le hPP₂
      rw [d.card, hP₂card] at this
      have := (Nat.pow_le_pow_iff_right hq2).mp this
      omega
    have hPeq : d.P = P₂ := Subgroup.eq_of_le_of_card_ge hPP₂ (by rw [hP₂card, d.card, hk3])
    have hP'eq : P' = P₂ := Subgroup.eq_of_le_of_card_ge hP'P₂ (by rw [hP₂card, hP'card, hk3])
    intro z hz a ha
    have haP' : a ∈ P' := hP'eq ▸ hPeq ▸ ha
    have h1 := d.R_le_center hp hq5 hp3 (hgR.mp hz) (hP'mem.mp haP')
    have : g * (z * a) * g⁻¹ = g * (a * z) * g⁻¹ := by
      calc g * (z * a) * g⁻¹ = (g * z * g⁻¹) * (g * a * g⁻¹) := by group
        _ = (g * a * g⁻¹) * (g * z * g⁻¹) := h1
        _ = g * (a * z) * g⁻¹ := by group
    exact mul_left_cancel (mul_right_cancel this)
  set Z := d.P ⊓ Subgroup.centralizer (d.P : Set G) with hZdef
  have hZN : ∀ {g : G}, g ∈ Subgroup.normalizer (d.P : Set G) →
      g ∈ Subgroup.normalizer (Z : Set G) := by
    intro g hg
    refine mem_normalizer_of_conj_mem fun z hz => ⟨(Subgroup.mem_normalizer_iff.mp hg z).mp hz.1,
      Subgroup.mem_centralizer_iff.mpr fun w hw => ?_⟩
    have hw' : g⁻¹ * w * g ∈ d.P := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) w).mp hw
      simpa using this
    have hzw := (Subgroup.mem_centralizer_iff.mp hz.2) _ hw'
    calc w * (g * z * g⁻¹) = g * ((g⁻¹ * w * g) * z) * g⁻¹ := by group
      _ = g * (z * (g⁻¹ * w * g)) * g⁻¹ := by rw [hzw]
      _ = g * z * g⁻¹ * w := by group
  have hRZ : b.R ≤ Z := fun z hz => ⟨d.R_le hz, Subgroup.mem_centralizer_iff.mpr fun w hw =>
    (d.R_le_center hp hq5 hp3 hz hw).symm⟩
  have hZ2 : d.P ⊓ Subgroup.centralizer ({b.τ} : Set G) ≤ Z := fun z hz =>
    ⟨hz.1, Subgroup.mem_centralizer_iff.mpr fun w hw => (key (Or.inl rfl) z hz w hw).symm⟩
  have hZ3 : d.P ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) ≤ Z := fun z hz =>
    ⟨hz.1, Subgroup.mem_centralizer_iff.mpr fun w hw => (key (Or.inr rfl) z hz w hw).symm⟩
  have hZP := d.eq_of_le hp hq5 hp3 inf_le_left (hZN d.t_mem) (hZN d.τ_mem) hRZ hZ2 hZ3
  have hxZ : x ∈ Z := by rw [hZdef, hZP]; exact hx
  exact ((Subgroup.mem_centralizer_iff.mp hxZ.2) y hy).symm

end M1Data

end BorelData

end CFSG.Walter.JT
