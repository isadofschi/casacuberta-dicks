/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section7P.lean`.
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
public import CFSG.Open.LocalVocabulary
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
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
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.AuxHH
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4G
public import CFSG.Walter.ReeOrder.JT.Section4H
public import CFSG.Walter.ReeOrder.JT.Section7C
public import CFSG.Walter.ReeOrder.JT.Section7G
public import CFSG.Walter.ReeOrder.JT.Section7H
public import CFSG.Walter.ReeOrder.JT.Section7I
public import CFSG.Walter.ReeOrder.JT.Section7J
public import CFSG.Walter.ReeOrder.JT.Section7K
public import CFSG.Walter.ReeOrder.JT.Section7L
public import CFSG.Walter.ReeOrder.JT.Section7M
public import CFSG.Walter.ReeOrder.JT.Section7O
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

theorem mul_comm_of_not_eight_dvd {R : Type*} [Group R] [Finite R] (hR : IsPGroup 2 R)
    (h8 : ¬ 8 ∣ Nat.card R) (a b : R) : a * b = b * a := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨k, hk⟩ := hR.exists_card_eq
  have hk2 : k ≤ 2 := by
    by_contra hk2
    exact h8 (hk ▸ (pow_dvd_pow 2 (by omega : 3 ≤ k)))
  interval_cases k
  · rw [pow_zero] at hk
    have : Subsingleton R := (Nat.card_eq_one_iff_unique.mp hk).1
    exact Subsingleton.elim _ _
  · rw [pow_one] at hk
    have := isCyclic_of_prime_card hk
    exact (IsCyclic.commGroup.mul_comm a b)
  · have := IsPGroup.isMulCommutative_of_card_eq_prime_sq hk
    exact this.is_comm.comm a b

theorem le_pCore_of_isPGroup {X : Type*} [Group X] [Finite X] {p : ℕ} [Fact p.Prime]
    (hX : ∀ S : Sylow p X, (S : Subgroup X) ≤ pCore p X) {Y : Subgroup X} (hY : IsPGroup p Y) :
    Y ≤ pCore p X := by
  obtain ⟨S, hS⟩ := hY.exists_le_sylow
  exact hS.trans (hX S)

namespace JTHyp

variable (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem false_of_isCyclic_omegaZ
    (c : TorusConf h) {p : ℕ} [hp : Fact p.Prime]
    (hpq : p ∣ (h.q - 1) / 2) (P : Sylow p G)
    (hT₀P : c.T₀ ≤ Subgroup.normalizer ((P : Subgroup G) : Set G))
    (hPc : ¬ IsCyclic (P : Subgroup G)) (hW : IsCyclic (omegaZ (P : Subgroup G) p)) : False := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hp7 := h.seven_le_of_pi hp3 hpq
  have hp2 : p ≠ 2 := by omega
  obtain ⟨e₀, he₀P, he₀o, he₀c, he₀W, hTe₀, u, huT, hu1, he₀u⟩ :=
    h.exists_E₀ hp3 c hpq P hT₀P hPc hW
  set W := omegaZ (P : Subgroup G) p with hWdef
  have hWc : ∀ w ∈ W, ∀ y ∈ (P : Subgroup G), w * y = y * w := fun w hw y hy => hw.2.1 y hy
  have hWP : W ≤ P := omegaZ_le
  have hP1 : (P : Subgroup G) ≠ ⊥ := fun h0 => hPc (by rw [h0]; infer_instance)
  have hW1 : W ≠ ⊥ := omegaZ_ne_bot P.isPGroup hP1
  have hWcard : Nat.card W = p :=
    card_eq_of_isCyclic_of_pow_eq_one hW hW1 fun w hw => pow_eq_one_of_mem_omegaZ hw
  have he₀1 : e₀ ≠ 1 := fun h0 => he₀W (h0 ▸ W.one_mem)
  have hdisj : ∀ a ∈ Subgroup.zpowers e₀, a ∈ W → a = 1 := by
    intro a ha haW
    by_contra ha1
    have hza : Subgroup.zpowers a = Subgroup.zpowers e₀ := by
      refine Subgroup.eq_of_le_of_card_ge ((Subgroup.zpowers_le).mpr ha) ?_
      rw [Nat.card_zpowers, Nat.card_zpowers, he₀o]
      have hao : orderOf a ∣ p := (orderOf_dvd_of_mem_zpowers ha).trans (dvd_of_eq he₀o)
      rcases (Nat.dvd_prime hp.out).mp hao with h1 | h1
      · exact absurd (orderOf_eq_one_iff.mp h1) ha1
      · exact h1.ge
    apply he₀W
    have : e₀ ∈ Subgroup.zpowers a := hza ▸ Subgroup.mem_zpowers e₀
    exact (Subgroup.zpowers_le.mpr haW) this
  have hconj : ∀ x ∈ (P : Subgroup G), ∃ w ∈ W, x⁻¹ * e₀ * x = w * e₀ := by
    intro x hx
    have h1 := he₀c x⁻¹ (P.inv_mem hx)
    refine ⟨(e₀ * x⁻¹ * e₀⁻¹ * x⁻¹⁻¹)⁻¹, W.inv_mem h1, ?_⟩
    group
  set P₀ := (P : Subgroup G) ⊓ Subgroup.centralizer ({e₀} : Set G) with hP₀def
  have hP₀P : P₀ ≤ P := inf_le_left
  have hP₀p : IsPGroup p P₀ := P.isPGroup.to_le hP₀P
  have hPN₀ : (P : Subgroup G) ≤ Subgroup.normalizer (P₀ : Set G) := by
    intro x hx
    refine mem_normalizer_of_conj_mem fun z hz => ⟨P.mul_mem (P.mul_mem hx hz.1) (P.inv_mem hx), ?_⟩
    obtain ⟨w, hw, hwx⟩ := hconj x hx
    have hz' : z * e₀ = e₀ * z := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hz.2
    have hzw : w * z = z * w := hWc w hw z hz.1
    show x * z * x⁻¹ ∈ Subgroup.centralizer ({e₀} : Set G)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have key : z * (x⁻¹ * e₀ * x) = (x⁻¹ * e₀ * x) * z := by
      rw [hwx, ← mul_assoc, ← hzw, mul_assoc, hz', ← mul_assoc]
    calc x * z * x⁻¹ * e₀ = x * (z * (x⁻¹ * e₀ * x)) * x⁻¹ := by group
      _ = x * ((x⁻¹ * e₀ * x) * z) * x⁻¹ := by rw [key]
      _ = e₀ * (x * z * x⁻¹) := by group
  have hTN₀ : c.T₀ ≤ Subgroup.normalizer (P₀ : Set G) := by
    intro τ hτ
    refine mem_normalizer_of_conj_mem fun z hz =>
      ⟨(Subgroup.mem_normalizer_iff.mp (hT₀P hτ) z).mp hz.1, ?_⟩
    have hz' : z * e₀ = e₀ * z := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hz.2
    have hτe : τ⁻¹ * e₀ * τ ∈ Subgroup.zpowers e₀ := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ (hTe₀ hτ)) e₀).mp
        (Subgroup.mem_zpowers e₀)
      simpa using this
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hτe
    have hzk : z * e₀ ^ k = e₀ ^ k * z := ((Commute.zpow_right (hz' : Commute z e₀) k)).eq
    rw [hk] at hzk
    show τ * z * τ⁻¹ ∈ Subgroup.centralizer ({e₀} : Set G)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    calc τ * z * τ⁻¹ * e₀ = τ * (z * (τ⁻¹ * e₀ * τ)) * τ⁻¹ := by group
      _ = τ * ((τ⁻¹ * e₀ * τ) * z) * τ⁻¹ := by rw [hzk]
      _ = e₀ * (τ * z * τ⁻¹) := by group
  have hWcomm : ∀ a ∈ W, ∀ b ∈ W, a * b = b * a := fun a ha b hb => hWc a ha b (hWP hb)
  have hmemW : ∀ x ∈ (P : Subgroup G), x * e₀ * x⁻¹ * e₀⁻¹ ∈ W := by
    intro x hx
    have := W.inv_mem (he₀c x hx)
    convert this using 1
    group
  let φ : (P : Subgroup G) →* W :=
    { toFun := fun x => ⟨x * e₀ * x⁻¹ * e₀⁻¹, hmemW x x.2⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun x y => Subtype.ext (by
        have ha := hmemW y y.2
        set a := (y : G) * e₀ * (y : G)⁻¹ * e₀⁻¹ with hadef
        have hya : (y : G) * e₀ * (y : G)⁻¹ = a * e₀ := by rw [hadef]; group
        have hxa : (x : G) * a = a * x := (hWc a ha x x.2).symm
        simp only [Subgroup.coe_mul, Subgroup.coe_inv, MulMemClass.mk_mul_mk]
        rw [hWcomm _ (hmemW x x.2) _ ha]
        calc (x : G) * y * e₀ * ((x : G) * y)⁻¹ * e₀⁻¹
            = (x : G) * ((y : G) * e₀ * (y : G)⁻¹) * (x : G)⁻¹ * e₀⁻¹ := by group
          _ = (x : G) * (a * e₀) * (x : G)⁻¹ * e₀⁻¹ := by rw [hya]
          _ = ((x : G) * a) * e₀ * (x : G)⁻¹ * e₀⁻¹ := by group
          _ = (a * x) * e₀ * (x : G)⁻¹ * e₀⁻¹ := by rw [hxa]
          _ = a * ((x : G) * e₀ * (x : G)⁻¹ * e₀⁻¹) := by group) }
  have hker : φ.ker = P₀.subgroupOf P := by
    ext x
    rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf]
    constructor
    · intro hx
      have h1 : (x : G) * e₀ * (x : G)⁻¹ * e₀⁻¹ = 1 := congrArg Subtype.val hx
      refine ⟨x.2, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
      have : (x : G) * e₀ = e₀ * x := by
        rw [mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at h1
        exact h1
      exact this
    · intro hx
      apply Subtype.ext
      have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.2
      change (x : G) * e₀ * (x : G)⁻¹ * e₀⁻¹ = 1
      rw [h1]
      group
  have hrange : Nat.card φ.range = p := by
    have hdvd : Nat.card φ.range ∣ p :=
      (Subgroup.card_subgroup_dvd_card _).trans (dvd_of_eq hWcard)
    rcases (Nat.dvd_prime hp.out).mp hdvd with h1 | h1
    · exfalso
      have htop : φ.ker = ⊤ := by
        rw [← Subgroup.index_eq_one, Subgroup.index_ker, h1]
      apply he₀W
      refine ⟨he₀P, fun y hy => ?_, by rw [← he₀o, pow_orderOf_eq_one]⟩
      have : (⟨y, hy⟩ : (P : Subgroup G)) ∈ φ.ker := htop ▸ Subgroup.mem_top _
      rw [hker, Subgroup.mem_subgroupOf] at this
      exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp this.2).symm
    · exact h1
  have hcardP₀ : Nat.card (P : Subgroup G) = p * Nat.card P₀ := by
    have h1 := φ.ker.card_mul_index
    rw [Subgroup.index_ker, hrange, hker,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hP₀P).toEquiv] at h1
    rw [← h1, mul_comm]
  set Es := omegaZ P₀ p with hEsdef
  have hEsP₀ : Es ≤ P₀ := omegaZ_le
  have hEsp : IsPGroup p Es := hP₀p.to_le hEsP₀
  have hEsexp : ∀ x ∈ Es, x ^ p = 1 := fun x hx => pow_eq_one_of_mem_omegaZ hx
  have he₀p : e₀ ^ p = 1 := by rw [← he₀o, pow_orderOf_eq_one]
  have he₀P₀ : e₀ ∈ P₀ := ⟨he₀P, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl⟩
  have he₀Es : e₀ ∈ Es :=
    ⟨he₀P₀, fun y hy => (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2).symm, he₀p⟩
  have hWEs : W ≤ Es := fun w hw =>
    ⟨⟨hWP hw, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (hWc w hw e₀ he₀P)⟩,
      fun y hy => hWc w hw y hy.1, pow_eq_one_of_mem_omegaZ hw⟩
  have hTEs : c.T₀ ≤ Subgroup.normalizer (Es : Set G) :=
    hTN₀.trans normalizer_le_normalizer_omegaZ
  have hPEs : (P : Subgroup G) ≤ Subgroup.normalizer (Es : Set G) :=
    hPN₀.trans normalizer_le_normalizer_omegaZ
  have hEscard : Nat.card Es ≤ p ^ 3 :=
    h.card_le_cube hp3 hpq hEsp hEsexp c.isKleinFour_T₀ hTEs
  have hEs1 : Es ≠ ⊥ := fun h0 => he₀1 (by
    have : e₀ ∈ (⊥ : Subgroup G) := h0 ▸ he₀Es
    exact Subgroup.mem_bot.mp this)
  have hEsnc : ¬ IsCyclic Es := by
    intro hc
    apply he₀W
    have : Subgroup.zpowers e₀ = W := eq_of_le_of_isCyclic hc ((Subgroup.zpowers_le).mpr he₀Es)
      hWEs (by rw [Nat.card_zpowers, he₀o, hWcard])
    exact this ▸ Subgroup.mem_zpowers e₀
  obtain ⟨u', hu'T, hu'1, hWu'⟩ : ∃ u' ∈ c.T₀, u' ≠ 1 ∧
      W ≤ Subgroup.centralizer ({u'} : Set G) := by
    have hBW := h.card_eq_mul_of_le_normalizer hp3 c hpq (P.isPGroup.to_le hWP)
      (hT₀P.trans normalizer_le_normalizer_omegaZ)
    rw [hWcard] at hBW
    have hfull : ∀ v : G, Nat.card (W ⊓ Subgroup.centralizer ({v} : Set G) : Subgroup G) = p →
        W ≤ Subgroup.centralizer ({v} : Set G) := fun v hv =>
      fun w hw => (Subgroup.eq_of_le_of_card_ge (inf_le_left :
        W ⊓ Subgroup.centralizer ({v} : Set G) ≤ W) (by rw [hv, hWcard])).symm ▸ hw |>.2
    have hp' := hp.out
    set A := Nat.card (W ⊓ Subgroup.centralizer ({h.t} : Set G) : Subgroup G)
    set B := Nat.card (W ⊓ Subgroup.centralizer ({c.w} : Set G) : Subgroup G)
    set D := Nat.card (W ⊓ Subgroup.centralizer ({h.t * c.w} : Set G) : Subgroup G)
    have hA : A ∣ p := ⟨B * D, by rw [hBW]; ring⟩
    have hB : B ∣ p := ⟨A * D, by rw [hBW]; ring⟩
    rcases (Nat.dvd_prime hp').mp hA with h1 | h1
    · rcases (Nat.dvd_prime hp').mp hB with h2 | h2
      · rw [h1, h2, one_mul, one_mul] at hBW
        exact ⟨_, c.tw_mem_T₀, c.tw_ne_one, hfull _ hBW.symm⟩
      · exact ⟨_, c.w_mem_T₀, c.w_ne_one, hfull _ h2⟩
    · exact ⟨_, c.t_mem_T₀, h.t_ne_one, hfull _ h1⟩
  obtain ⟨⟨w₀, hw₀W⟩, hw₀1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hW1
  have hw₀1' : w₀ ≠ 1 := fun h0 => hw₀1 (Subtype.ext h0)
  have hw₀o : orderOf w₀ = p := orderOf_eq_prime (pow_eq_one_of_mem_omegaZ hw₀W) hw₀1'
  obtain ⟨g, k, hgk⟩ := h.exists_conj_zpow_eq hp3 c hpq hw₀o he₀o (c.orderOf_of_mem hu'T hu'1)
    (c.orderOf_of_mem huT hu1)
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hWu' hw₀W)) he₀u
  have hw₀k : w₀ ^ k ∈ W := Subgroup.zpow_mem _ hw₀W k
  set C₀ := Subgroup.centralizer ({e₀} : Set G) with hC₀def
  have hPg : (P : Subgroup G).map (MulAut.conj g).toMonoidHom ≤ C₀ := by
    rintro _ ⟨x, hx, rfl⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← hgk]
    have hc : x * w₀ ^ k = w₀ ^ k * x := (hWc _ hw₀k x hx).symm
    change g * x * g⁻¹ * (g * w₀ ^ k * g⁻¹) = g * w₀ ^ k * g⁻¹ * (g * x * g⁻¹)
    calc g * x * g⁻¹ * (g * w₀ ^ k * g⁻¹) = g * (x * w₀ ^ k) * g⁻¹ := by group
      _ = g * (w₀ ^ k * x) * g⁻¹ := by rw [hc]
      _ = g * w₀ ^ k * g⁻¹ * (g * x * g⁻¹) := by group
  have hP₀C₀ : P₀ ≤ C₀ := inf_le_right
  obtain ⟨S, hS⟩ := (hP₀p.comap_subtype (K := C₀)).exists_le_sylow
  set Ps : Subgroup G := (S : Subgroup C₀).map C₀.subtype with hPsdef
  have hPsC₀ : Ps ≤ C₀ := Subgroup.map_subtype_le _
  have hP₀Ps : P₀ ≤ Ps := fun x hx =>
    ⟨⟨x, hP₀C₀ hx⟩, hS (by rw [Subgroup.mem_comap]; exact hx), rfl⟩
  have hPsp : IsPGroup p Ps := S.isPGroup.map _
  have hPscard : Nat.card Ps = Nat.card (P : Subgroup G) := by
    apply le_antisymm
    · obtain ⟨Q, hQ⟩ := hPsp.exists_le_sylow
      calc Nat.card Ps ≤ Nat.card (Q : Subgroup G) := Subgroup.card_le_of_le hQ
        _ = Nat.card (P : Subgroup G) := by
          rw [Sylow.card_eq_multiplicity, Sylow.card_eq_multiplicity]
    · have hPgp : IsPGroup p ((P : Subgroup G).map (MulAut.conj g).toMonoidHom) :=
        P.isPGroup.map _
      obtain ⟨S', hS'⟩ := (hPgp.comap_subtype (K := C₀)).exists_le_sylow
      have h1 : Nat.card (((P : Subgroup G).map (MulAut.conj g).toMonoidHom).comap
          C₀.subtype) = Nat.card (P : Subgroup G) := by
        rw [← Subgroup.card_map_of_injective C₀.subtype_injective,
          Subgroup.map_comap_eq_self (by rw [Subgroup.range_subtype]; exact hPg),
          Subgroup.card_map_of_injective (MulAut.conj g).injective]
      calc Nat.card (P : Subgroup G) = _ := h1.symm
        _ ≤ Nat.card (S' : Subgroup C₀) := Subgroup.card_le_of_le hS'
        _ = Nat.card (S : Subgroup C₀) := by
          rw [Sylow.card_eq_multiplicity, Sylow.card_eq_multiplicity]
        _ = Nat.card Ps := (Subgroup.card_map_of_injective C₀.subtype_injective).symm
  let Ps' : Sylow p G := Sylow.ofCard Ps (by rw [hPscard, Sylow.card_eq_multiplicity])
  have hPs'coe : (Ps' : Subgroup G) = Ps := rfl
  obtain ⟨g', hg'⟩ := MulAction.exists_smul_eq G P Ps'
  have hPsmap : Ps = (P : Subgroup G).map (MulAut.conj g').toMonoidHom := by
    rw [← hPs'coe, ← hg', Sylow.coe_subgroup_smul, Subgroup.pointwise_smul_def]
    rfl
  have hWscard : Nat.card (omegaZ Ps p) = p := by
    rw [hPsmap, ← map_omegaZ (MulAut.conj g') (P : Subgroup G) p,
      Subgroup.card_map_of_injective (MulAut.conj g').injective, hWcard]
  have he₀Ws : e₀ ∈ omegaZ Ps p :=
    ⟨hP₀Ps he₀P₀, fun y hy => (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hPsC₀ hy)).symm, he₀p⟩
  have hWse₀ : omegaZ Ps p = Subgroup.zpowers e₀ :=
    (Subgroup.eq_of_le_of_card_ge ((Subgroup.zpowers_le).mpr he₀Ws)
      (by rw [hWscard, Nat.card_zpowers, he₀o])).symm
  have hPsN₀ : Ps ≤ Subgroup.normalizer (P₀ : Set G) :=
    le_normalizer_of_card_eq_mul hP₀Ps hPsp (by rw [hPscard, hcardP₀])
  have hPsEs : Ps ≤ Subgroup.normalizer (Es : Set G) :=
    hPsN₀.trans normalizer_le_normalizer_omegaZ
  have : IsElementaryAbelian p Es := isElementaryAbelian_omegaZ
  set NE := Subgroup.normalizer (Es : Set G) with hNEdef
  set X := (conjHom Es).range with hXdef
  set ψ : NE →* X := (conjHom Es).rangeRestrict
  have hψ : Function.Surjective ψ := (conjHom Es).rangeRestrict_surjective
  have hNEs : Group.IsSolvable NE := h.isSolvable_normalizer_of_isPGroup_pi hp3 hpq hEsp hEs1
  have hXs : Group.IsSolvable X := Group.isSolvable_of_surjective hψ
  have h8 : ¬ 8 ∣ Nat.card NE := h.not_eight_dvd_card_normalizer_of_pi hp3 hpq hEsp hEs1
  have hXdvd : Nat.card X ∣ Nat.card NE := by
    have := ψ.ker.card_mul_index
    rw [Subgroup.index_ker, MonoidHom.range_eq_top.mpr hψ, Subgroup.card_top] at this
    exact ⟨_, by rw [← this, mul_comm]⟩
  have hkerodd : ¬ 2 ∣ Nat.card ψ.ker := by
    intro h2
    obtain ⟨n, hn⟩ := exists_prime_orderOf_dvd_card' (G := ψ.ker) 2 h2
    have hn' : ((n : NE) : G) ∈ Subgroup.centralizer (Es : Set G) := by
      have : conjHom Es (n : NE) = 1 := by
        have := n.2
        rw [MonoidHom.mem_ker] at this
        exact congrArg Subtype.val this
      exact (conjHom_eq_one_iff Es n).mp this
    have hno : orderOf ((n : NE) : G) = 2 := by
      rw [Subgroup.orderOf_coe, Subgroup.orderOf_coe, hn]
    apply hEsnc
    refine h.isCyclic_of_le_centralizer_pi hp3 hpq hEsp hno fun x hx => ?_
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (Subgroup.mem_centralizer_iff.mp hn' x hx)
  have hXp : ∀ S : Sylow p X, (S : Subgroup X) ≤ pCore p X := by
    refine sylow_le_pCore_of_le_mulAut' (A := Es) hEscard (by omega) hXs ?_
    rintro R (hR2 | hR3) hRn
    ·
      have hR8 : ¬ 8 ∣ Nat.card R := fun h8' =>
        h8 ((h8'.trans (Subgroup.card_subgroup_dvd_card R)).trans hXdvd)
      intro a ha b hb
      have := mul_comm_of_not_eight_dvd hR2 hR8 ⟨a, ha⟩ ⟨b, hb⟩
      exact congrArg Subtype.val this
    ·
      have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
      set M := R ⊔ pCore p X
      set M₁ := M.comap ψ
      have hM₁n : M₁.Normal := hRn.comap ψ
      set MG : Subgroup G := M₁.map NE.subtype
      have hTMG : c.T₀ ≤ Subgroup.normalizer (MG : Set G) := by
        intro τ hτ
        refine map_normalizer_le M₁ ⟨⟨τ, hTEs hτ⟩, ?_, rfl⟩
        have := hM₁n
        rw [Subgroup.normalizer_eq_top]
        exact Subgroup.mem_top _
      have hMcard : Nat.card M = Nat.card R * Nat.card (pCore p X) := by
        refine card_sup_eq_mul_of_disjoint (fun r _ => Subgroup.le_normalizer_of_normal
          (Subgroup.mem_top r)) ?_
        apply Subgroup.disjoint_of_coprime_natCard
        obtain ⟨a, ha⟩ := hR3.exists_card_eq
        obtain ⟨b, hb⟩ := (pCore_isPGroup (p := p) (G := X)).exists_card_eq
        rw [ha, hb]
        exact Nat.Coprime.pow _ _ ((Nat.coprime_primes Nat.prime_three hp.out).mpr (by omega))
      have hMGcard : Nat.card MG = Nat.card R * Nat.card (pCore p X) * Nat.card ψ.ker := by
        rw [Subgroup.card_map_of_injective NE.subtype_injective, card_comap_of_surjective hψ,
          hMcard]
      have hMG2 : ¬ 2 ∣ Nat.card MG := by
        rw [hMGcard]
        intro h2
        rcases (Nat.Prime.dvd_mul Nat.prime_two).mp h2 with h2 | h2
        · rcases (Nat.Prime.dvd_mul Nat.prime_two).mp h2 with h2 | h2
          · obtain ⟨a, ha⟩ := hR3.exists_card_eq
            rw [ha] at h2
            have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two Nat.prime_three).mp
              (Nat.prime_two.dvd_of_dvd_pow h2)
            omega
          · obtain ⟨b, hb⟩ := (pCore_isPGroup (p := p) (G := X)).exists_card_eq
            rw [hb] at h2
            have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hp.out).mp
              (Nat.prime_two.dvd_of_dvd_pow h2)
            omega
        · exact hkerodd h2
      obtain ⟨S₃, hS₃⟩ := exists_sylow_normalized_of_coprime c.isPGroup_T₀ hTMG hMG2 3
      have hS₃bot := h.eq_bot_of_isPGroup_three_of_le_normalizer hp3 (S₃.isPGroup.map _)
        c.isPGroup_T₀ (by rw [c.isKleinFour_T₀.card_four]) hS₃
      have hS₃1 : Nat.card (S₃ : Subgroup MG) = 1 := by
        rw [← Subgroup.card_map_of_injective MG.subtype_injective, hS₃bot, Subgroup.card_bot]
      rw [Sylow.card_eq_multiplicity] at hS₃1
      have h3MG : ¬ 3 ∣ Nat.card MG := by
        intro h3
        have := (Nat.Prime.factorization_pos_of_dvd Nat.prime_three Nat.card_pos.ne' h3)
        have : 3 ^ (Nat.card MG).factorization 3 ≠ 1 := (Nat.one_lt_pow this.ne' (by norm_num)).ne'
        exact this hS₃1
      have hR1 : Nat.card R = 1 := by
        obtain ⟨a, ha⟩ := hR3.exists_card_eq
        rcases a with _ | a
        · rw [ha, pow_zero]
        · exfalso
          apply h3MG
          rw [hMGcard, ha]
          exact Dvd.dvd.mul_right (Dvd.dvd.mul_right (dvd_pow_self 3 (by omega)) _) _
      intro a ha b hb
      have hRb : R = ⊥ := Subgroup.card_eq_one.mp hR1
      rw [hRb, Subgroup.mem_bot] at ha hb
      rw [ha, hb]
  have himage : ∀ {H : Subgroup G}, IsPGroup p H → (hHN : H ≤ NE) →
      ∀ x (hx : x ∈ H), ψ ⟨x, hHN hx⟩ ∈ pCore p X := by
    intro H hH hHN x hx
    have hHp : IsPGroup p ((H.subgroupOf NE).map ψ) :=
      (hH.comap_subtype (K := NE)).map ψ
    exact le_pCore_of_isPGroup hXp hHp ⟨⟨x, hHN hx⟩, hx, rfl⟩
  have hYp : IsPGroup p ((pCore p X).map X.subtype) := pCore_isPGroup.map _
  have hEs1' : 1 < Nat.card Es := by
    rw [Finite.one_lt_card_iff_nontrivial]
    exact ⟨⟨⟨e₀, he₀Es⟩, 1, fun h0 => he₀1 (congrArg Subtype.val h0)⟩⟩
  obtain ⟨a, ha1, hafix⟩ := exists_ne_one_fixed hEsp hEs1' hYp
  have hfixG : ∀ {H : Subgroup G}, IsPGroup p H → (hHN : H ≤ NE) → ∀ x ∈ H,
      x * (a : G) = (a : G) * x := by
    intro H hH hHN x hx
    have hmem : (ψ ⟨x, hHN hx⟩ : MulAut Es) ∈ (pCore p X).map X.subtype :=
      ⟨_, himage hH hHN x hx, rfl⟩
    have := congrArg Subtype.val (hafix _ hmem)
    change ((conjHom Es ⟨x, hHN hx⟩ a : Es) : G) = a at this
    rw [conjHom_apply_coe] at this
    calc x * (a : G) = (x * a * x⁻¹) * x := by group
      _ = (a : G) * x := by rw [this]
  have haP : (a : G) ∈ (P : Subgroup G) := hP₀P (hEsP₀ a.2)
  have haW : (a : G) ∈ W := ⟨haP, fun y hy => (hfixG P.isPGroup hPEs y hy).symm,
    hEsexp _ a.2⟩
  have haWs : (a : G) ∈ omegaZ Ps p := ⟨hP₀Ps (hEsP₀ a.2),
    fun y hy => (hfixG hPsp hPsEs y hy).symm, hEsexp _ a.2⟩
  rw [hWse₀] at haWs
  exact ha1 (Subtype.ext (hdisj _ haWs haW))

end JTHyp

end CFSG.Walter.JT
