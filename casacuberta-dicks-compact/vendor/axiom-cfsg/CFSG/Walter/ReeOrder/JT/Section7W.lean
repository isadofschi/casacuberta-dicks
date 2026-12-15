/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section7W.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.Dihedral.BlueprintDefs
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.SolvableHallNodes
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma3_4
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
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
public import CFSG.Walter.Cited.Suzuki
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Cited
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4C
public import CFSG.Walter.ReeOrder.JT.Section4D
public import CFSG.Walter.ReeOrder.JT.Section4F
public import CFSG.Walter.ReeOrder.JT.Section4G
public import CFSG.Walter.ReeOrder.JT.Section4H
public import CFSG.Walter.ReeOrder.JT.Section7A
public import CFSG.Walter.ReeOrder.JT.Section7G
public import CFSG.Walter.ReeOrder.JT.Section7I
public import CFSG.Walter.ReeOrder.JT.Section7V
public import CFSG.Walter.ReeOrder.JT.Ward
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

theorem exists_normal_complement_of_le_centralizer {r : ℕ} [Fact r.Prime] (P : Sylow r X)
    (hP : Subgroup.normalizer ((P : Subgroup X) : Set X) ≤
      Subgroup.centralizer ((P : Subgroup X) : Set X)) :
    ∃ K : Subgroup X, K.Normal ∧ ¬ r ∣ Nat.card K ∧
      (∀ g : X, Nat.Coprime (orderOf g) r → g ∈ K) ∧
      Nat.card K * Nat.card (P : Subgroup X) = Nat.card X := by
  refine ⟨(MonoidHom.transferSylow P hP).ker, inferInstance,
    MonoidHom.not_dvd_card_ker_transferSylow P hP, ?_,
    (MonoidHom.ker_transferSylow_isComplement' P hP).card_mul_card⟩
  intro g hg
  rw [MonoidHom.mem_ker]
  obtain ⟨k, hk⟩ := P.isPGroup (MonoidHom.transferSylow P hP g)
  have h1 := orderOf_dvd_of_pow_eq_one hk
  have h2 := orderOf_map_dvd (MonoidHom.transferSylow P hP) g
  exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes (hg.pow_right k) h2 h1)

end General

namespace Setup

variable {h : JTHyp G} (s : Setup h) (hp3 : h.p = 3)
include hp3

theorem not_three_dvd_card_centralizer_T :
    ¬ 3 ∣ Nat.card (Subgroup.centralizer (s.T : Set G)) := by
  have hp := h.p_ne_two_of_eq_three hp3
  rw [s.card_centralizer_T hp]
  intro h3
  exact s.three_not_dvd_card_Q hp3
    (Nat.Coprime.dvd_of_dvd_mul_left (by norm_num : Nat.Coprime 3 8) h3)

theorem eq_one_of_mem_centralizer_T
    {H : Subgroup G} (hH : IsPGroup 3 H) {z : G} (hzH : z ∈ H)
    (hzT : z ∈ Subgroup.centralizer (s.T : Set G)) : z = 1 := by
  obtain ⟨k, hk⟩ := hH ⟨z, hzH⟩
  have h1 : orderOf z ∣ 3 ^ k := orderOf_dvd_of_pow_eq_one (by
    simpa using congrArg Subtype.val hk)
  have h2 := Subgroup.orderOf_dvd_natCard _ hzT
  have hcop : Nat.Coprime (3 ^ k) (Nat.card (Subgroup.centralizer (s.T : Set G))) :=
    Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr
      (s.not_three_dvd_card_centralizer_T hp3))
  exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes hcop h1 h2)

theorem not_mem_centralizer_T_of_orderOf
    {μ : G} (hμ3 : orderOf μ = 3) :
    μ ∉ Subgroup.centralizer (s.T : Set G) := fun hμ =>
  s.not_three_dvd_card_centralizer_T hp3 (hμ3 ▸ Subgroup.orderOf_dvd_natCard _ hμ)

theorem exists_zpow_mul_eq
    {μ : G} (hμT : μ ∈ Subgroup.normalizer (s.T : Set G))
    (hμ3 : orderOf μ = 3) {g : G} (hg : g ∈ Subgroup.normalizer (s.T : Set G)) :
    ∃ k : ℤ, ∃ y ∈ Subgroup.centralizer (s.T : Set G), g = μ ^ k * y := by
  have hp := h.p_ne_two_of_eq_three hp3
  have hle : Subgroup.zpowers μ ≤
      Subgroup.normalizer ((Subgroup.centralizer (s.T : Set G) : Subgroup G) : Set G) := by
    rw [Subgroup.zpowers_le]
    exact mem_normalizer_of_conj_mem fun y hy => s.conj_mem_centralizer_T hμT hy
  rw [s.normalizer_T_eq_sup hp hμT (s.not_mem_centralizer_T_of_orderOf hp3 hμ3),
    ← SetLike.mem_coe, Subgroup.coe_mul_of_left_le_normalizer_right _ _ hle] at hg
  obtain ⟨a, ha, y, hy, hgay⟩ := hg
  simp only at hgay
  obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha
  exact ⟨k, y, hy, hgay.symm⟩

theorem commute_of_mem_normalizer
    {μ : G} (hμT : μ ∈ Subgroup.normalizer (s.T : Set G))
    (hμ3 : orderOf μ = 3) {H : Subgroup G} (hH : IsPGroup 3 H) (hμH : μ ∈ H) {g : G}
    (hgT : g ∈ Subgroup.normalizer (s.T : Set G)) (hgH : g ∈ Subgroup.normalizer (H : Set G)) :
    g * μ = μ * g := by
  obtain ⟨k, y, hy, rfl⟩ := s.exists_zpow_mul_eq hp3 hμT hμ3 hgT
  have hyH : y ∈ Subgroup.normalizer (H : Set G) := by
    have : y = μ ^ (-k) * (μ ^ k * y) := by group
    rw [this]
    exact Subgroup.mul_mem _ (Subgroup.le_normalizer (H.zpow_mem hμH _)) hgH
  have hc : y * μ * y⁻¹ * μ⁻¹ = 1 := by
    refine s.eq_one_of_mem_centralizer_T hp3 hH ?_ ?_
    · exact H.mul_mem ((Subgroup.mem_normalizer_iff.mp hyH μ).mp hμH) (H.inv_mem hμH)
    · have : y * μ * y⁻¹ * μ⁻¹ = y * (μ * y⁻¹ * μ⁻¹) := by group
      rw [this]
      exact Subgroup.mul_mem _ hy (s.conj_mem_centralizer_T hμT (Subgroup.inv_mem _ hy))
  have hyμ : y * μ = μ * y := by
    calc y * μ = (y * μ * y⁻¹ * μ⁻¹) * μ * y := by group
      _ = μ * y := by rw [hc, one_mul]
  calc μ ^ k * y * μ = μ ^ k * (y * μ) := by group
    _ = μ ^ k * (μ * y) := by rw [hyμ]
    _ = μ * (μ ^ k * y) := by group

theorem exists_zpow_mul_mem_Q
    {μ : G} (hμT : μ ∈ Subgroup.normalizer (s.T : Set G))
    (hμ3 : orderOf μ = 3) {g : G} (hgT : g ∈ Subgroup.normalizer (s.T : Set G))
    (hgμ : g * μ = μ * g) (hg : Odd (orderOf g)) : ∃ k : ℤ, μ ^ k * g ∈ s.Q := by
  have hp := h.p_ne_two_of_eq_three hp3
  obtain ⟨k, y, hy, rfl⟩ := s.exists_zpow_mul_eq hp3 hμT hμ3 hgT
  refine ⟨-k, ?_⟩
  have hc : Commute (μ ^ (-k)) (μ ^ k * y) := Commute.zpow_left (hgμ.symm : Commute μ _) (-k)
  have h1 := hc.orderOf_mul_dvd_lcm
  have hy' : μ ^ (-k) * (μ ^ k * y) = y := by group
  rw [hy'] at h1 ⊢
  rw [s.mem_Q_iff hp]
  refine ⟨hy, ?_⟩
  have h3 : orderOf (μ ^ (-k)) ∣ 3 := by
    rw [← hμ3]
    exact orderOf_dvd_of_pow_eq_one (by
      rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, pow_orderOf_eq_one,
        one_zpow])
  have h4 : (orderOf (μ ^ (-k))).lcm (orderOf (μ ^ k * y)) ∣ 3 * orderOf (μ ^ k * y) :=
    (Nat.lcm_dvd_mul _ _).trans (Nat.mul_dvd_mul_right h3 _)
  exact Odd.of_dvd_nat (Odd.mul (by decide) hg) (h1.trans h4)

theorem mem_Q_of_coprime
    {z : G} (hz : z ∈ Subgroup.normalizer (s.T : Set G))
    (hz6 : Nat.Coprime (orderOf z) 6) : z ∈ s.Q := by
  have hp := h.p_ne_two_of_eq_three hp3
  have := centralizer_subgroupOf_normalizer_normal s.T
  have h3 := Subgroup.pow_index_mem
    ((Subgroup.centralizer (s.T : Set G)).subgroupOf (Subgroup.normalizer (s.T : Set G)))
    (⟨z, hz⟩ : Subgroup.normalizer (s.T : Set G))
  rw [show ((Subgroup.centralizer (s.T : Set G)).subgroupOf
      (Subgroup.normalizer (s.T : Set G))).index = 3 from
    s.relIndex_centralizer_T_normalizer_T hp, Subgroup.mem_subgroupOf] at h3
  have hzC : z ∈ Subgroup.centralizer (s.T : Set G) := by
    obtain ⟨m, hm⟩ := exists_pow_eq_self_of_coprime (n := 3) (x := z)
      (Nat.Coprime.symm (Nat.Coprime.coprime_dvd_right (by norm_num : 3 ∣ 6) hz6))
    rw [← hm]
    exact Subgroup.pow_mem _ (by simpa using h3) m
  rw [s.mem_Q_iff hp]
  exact ⟨hzC, Nat.Coprime.odd_of_right (Nat.Coprime.coprime_dvd_right (by norm_num) hz6)⟩

theorem le_Q_of_isPGroup
    (hS : SuzukiFourGroupTheorem) {ℓ : ℕ} [Fact ℓ.Prime]
    (hℓ : Nat.Coprime ℓ 6) {L : Subgroup G} (hL : IsPGroup ℓ L) {x : G} (hxQ : x ∈ s.Q)
    (hx1 : x ≠ 1) (hxL : x ∈ L) : L ≤ s.Q := by
  have hp := h.p_ne_two_of_eq_three hp3
  have hNQ := s.lemma_7_1_b hp3 hS
  have hL6 : ∀ w ∈ L, Nat.Coprime (orderOf w) 6 := by
    intro w hw
    obtain ⟨k, hk⟩ := hL ⟨w, hw⟩
    have h1 : orderOf w ∣ ℓ ^ k := orderOf_dvd_of_pow_eq_one (by
      simpa using congrArg Subtype.val hk)
    exact Nat.Coprime.coprime_dvd_left h1 (Nat.Coprime.pow_left _ hℓ)
  have hN : ∀ y ∈ s.Q, y ≠ 1 → Subgroup.normalizer (Subgroup.zpowers y : Set G) =
      Subgroup.normalizer (s.T : Set G) := by
    intro y hyQ hy1
    rw [s.lemma_4_3 hp hS ((Subgroup.zpowers_le).mpr hyQ)
      (by rw [Ne, Subgroup.zpowers_eq_bot]; exact hy1), hNQ]
  have : Nontrivial L := ⟨⟨⟨x, hxL⟩, 1, fun h0 => hx1 (congrArg Subtype.val h0)⟩⟩
  have := hL.center_nontrivial
  obtain ⟨z, hz1⟩ := exists_ne (1 : Subgroup.center L)
  have hzx : ((z : L) : G) * x = x * ((z : L) : G) :=
    (congrArg Subtype.val (Subgroup.mem_center_iff.mp z.2 ⟨x, hxL⟩)).symm
  have hz'1 : ((z : L) : G) ≠ 1 := fun h0 => hz1 (Subtype.ext (Subtype.ext h0))
  have hz'T : ((z : L) : G) ∈ Subgroup.normalizer (s.T : Set G) := by
    rw [← hN x hxQ hx1]
    exact mem_normalizer_zpowers_of_commute hzx
  have hz'Q : ((z : L) : G) ∈ s.Q := s.mem_Q_of_coprime hp3 hz'T (hL6 _ (z : L).2)
  intro w hw
  have hwz : w * ((z : L) : G) = ((z : L) : G) * w :=
    congrArg Subtype.val (Subgroup.mem_center_iff.mp z.2 ⟨w, hw⟩)
  have hwT : w ∈ Subgroup.normalizer (s.T : Set G) := by
    rw [← hN _ hz'Q hz'1]
    exact mem_normalizer_zpowers_of_commute hwz
  exact s.mem_Q_of_coprime hp3 hwT (hL6 w hw)

end Setup

namespace JTHyp

variable (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem lemma_7_12_a :
    Lemma712a h := by
  classical
  intro s μ hμQ hμ3 x₀ hx₀Q hx₀μ
  by_contra hx₀1
  have hp := h.p_ne_two_of_eq_three hp3
  have hS := CFSG.Walter.suzukiFourGroupTheorem
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hNQ := s.lemma_7_1_b hp3 hS
  have hμT : μ ∈ Subgroup.normalizer (s.T : Set G) := hNQ ▸ hμQ
  have hQT : s.Q ≤ Subgroup.normalizer (s.T : Set G) :=
    s.Q_le_centralizer_T.trans s.centralizer_T_le_normalizer_T
  have hQc : ∀ y ∈ s.Q, ∀ z ∈ s.Q, y * z = z * y := by
    have := s.isCyclic_Q hp
    intro y hy z hz
    exact congrArg Subtype.val ((IsCyclic.commGroup (α := s.Q)).mul_comm ⟨y, hy⟩ ⟨z, hz⟩)
  have hμ1 : μ ≠ 1 := by
    intro h0
    rw [h0, orderOf_one] at hμ3
    norm_num at hμ3
  have hx₀o1 : orderOf x₀ ≠ 1 := fun h0 => hx₀1 (orderOf_eq_one_iff.mp h0)
  obtain ⟨ℓ, hℓp, hℓdvd⟩ : ∃ ℓ, ℓ.Prime ∧ ℓ ∣ orderOf x₀ :=
    ⟨_, Nat.minFac_prime hx₀o1, Nat.minFac_dvd _⟩
  have : Fact ℓ.Prime := ⟨hℓp⟩
  obtain ⟨x, hxQ, hxμ, hxo⟩ : ∃ x ∈ s.Q, x * μ = μ * x ∧ orderOf x = ℓ :=
    ⟨x₀ ^ (orderOf x₀ / ℓ), s.Q.pow_mem hx₀Q _,
      (Commute.pow_left (hx₀μ.symm : Commute x₀ μ) _).eq,
      orderOf_pow_orderOf_div (orderOf_pos x₀).ne' hℓdvd⟩
  have hx1 : x ≠ 1 := by
    intro h0
    rw [h0, orderOf_one] at hxo
    exact hℓp.one_lt.ne hxo
  have hℓQ : ℓ ∣ Nat.card s.Q := hxo ▸ Subgroup.orderOf_dvd_natCard _ hxQ
  have hℓ2 : ℓ ≠ 2 := by
    intro h2
    rw [h2] at hℓQ
    exact (Nat.not_even_iff_odd.mpr (s.odd_card_Q hp)) (even_iff_two_dvd.mpr hℓQ)
  have hℓ3 : ℓ ≠ 3 := fun h3 => s.three_not_dvd_card_Q hp3 (h3 ▸ hℓQ)
  have hℓ6 : Nat.Coprime ℓ 6 := by
    rw [show (6 : ℕ) = 2 * 3 by norm_num]
    exact Nat.Coprime.mul_right ((Nat.coprime_primes hℓp Nat.prime_two).mpr hℓ2)
      ((Nat.coprime_primes hℓp Nat.prime_three).mpr hℓ3)
  have hℓ3' : Nat.Coprime 3 ℓ := (Nat.coprime_primes Nat.prime_three hℓp).mpr (Ne.symm hℓ3)
  have hxN : Subgroup.normalizer (Subgroup.zpowers x : Set G) =
      Subgroup.normalizer (s.T : Set G) := by
    rw [s.lemma_4_3 hp hS ((Subgroup.zpowers_le).mpr hxQ)
      (by rw [Ne, Subgroup.zpowers_eq_bot]; exact hx1), hNQ]
  set Fam : Set (Subgroup G) :=
    {H | IsPGroup 3 H ∧ μ ∈ H ∧ x ∈ Subgroup.normalizer (H : Set G)} with hFam
  have hFne : Fam.Nonempty := by
    refine ⟨Subgroup.zpowers μ, ?_, Subgroup.mem_zpowers μ,
      mem_normalizer_zpowers_of_commute hxμ⟩
    exact IsPGroup.of_card (by rw [Nat.card_zpowers, hμ3, pow_one] :
      Nat.card (Subgroup.zpowers μ) = 3 ^ 1)
  obtain ⟨P, ⟨hP3, hμP, hxP⟩, hPmax⟩ :=
    Set.exists_max_image Fam (fun H => Nat.card H) (Set.toFinite _) hFne
  have hP1 : P ≠ ⊥ := fun h0 => hμ1 (by rw [h0] at hμP; exact Subgroup.mem_bot.mp hμP)
  set N := Subgroup.normalizer (P : Set G) with hNdef
  have hPN : P ≤ N := Subgroup.le_normalizer
  have hcommP : ∀ g ∈ Subgroup.normalizer (s.T : Set G), g ∈ N → g * μ = μ * g :=
    fun g hgT hgN => s.commute_of_mem_normalizer hp3 hμT hμ3 hP3 hμP hgT hgN
  obtain ⟨n, hn⟩ := hP3.exists_card_eq
  have hsyl : ¬ 3 ^ (n + 1) ∣ Nat.card G := by
    intro hdvd
    have hNdvd : 3 ^ (n + 1) ∣ Nat.card N := Sylow.prime_pow_dvd_card_normalizer hdvd hn
    have hNs : Group.IsSolvable N := h.isSolvable_normalizer_of_isPGroup_three hp3 hP3 hP1
    set π : Set Nat.Primes := {⟨3, Nat.prime_three⟩, ⟨ℓ, hℓp⟩} with hπ
    set XP := Subgroup.zpowers x ⊔ P with hXPdef
    have hXPN : XP ≤ N := sup_le ((Subgroup.zpowers_le).mpr hxP) hPN
    have hXPcard : Nat.card XP = ℓ * 3 ^ n := by
      have hdisj : Disjoint (Subgroup.zpowers x) P := by
        apply Subgroup.disjoint_of_coprime_natCard
        rw [Nat.card_zpowers, hxo, hn]
        exact Nat.Coprime.pow_right _ ((Nat.coprime_primes hℓp Nat.prime_three).mpr hℓ3)
      rw [hXPdef, card_sup_eq_mul_of_disjoint ((Subgroup.zpowers_le).mpr hxP) hdisj,
        Nat.card_zpowers, hxo, hn]
    have hXPπ : IsPiSubgroup π (XP.subgroupOf N) := by
      intro r hr
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hXPN).toEquiv, hXPcard] at hr
      rcases (Nat.Prime.dvd_mul r.2).mp hr with h1 | h1
      · right
        exact Subtype.ext ((Nat.prime_dvd_prime_iff_eq r.2 hℓp).mp h1)
      · left
        exact Subtype.ext ((Nat.prime_dvd_prime_iff_eq r.2 Nat.prime_three).mp
          (r.2.dvd_of_dvd_pow h1))
    obtain ⟨M', hM', hXPM'⟩ := SolvableHall.solvable_hall_containment hNs π _ hXPπ
    set M := M'.map N.subtype with hMdef
    have hMN : M ≤ N := Subgroup.map_subtype_le M'
    have hMcard : Nat.card M = Nat.card M' := Subgroup.card_map_of_injective N.subtype_injective
    have hXPM : XP ≤ M := fun y hy =>
      ⟨⟨y, hXPN hy⟩, hXPM' (by rw [Subgroup.mem_subgroupOf]; exact hy), rfl⟩
    have hxM : x ∈ M := hXPM (Subgroup.mem_sup_left (Subgroup.mem_zpowers x))
    have hPM : P ≤ M := le_sup_right.trans hXPM
    have hMπ : ∀ r : ℕ, r.Prime → r ∣ Nat.card M → r = 3 ∨ r = ℓ := by
      intro r hr hrd
      rw [hMcard] at hrd
      rcases hM'.p_in_pi_of_p_dvd_card ⟨r, hr⟩ hrd with h1 | h1
      · left; exact congrArg Subtype.val h1
      · right; exact congrArg Subtype.val h1
    have hModd : Odd (Nat.card M) := by
      rw [← Nat.not_even_iff_odd, even_iff_two_dvd]
      intro h2
      rcases hMπ 2 Nat.prime_two h2 with h1 | h1
      · omega
      · exact hℓ2 h1.symm
    have hMdvd : 3 ^ (n + 1) ∣ Nat.card M := by
      have hidx : ¬ 3 ∣ M'.index := fun hd =>
        hM'.p_in_pi_of_p_dvd_index ⟨3, Nat.prime_three⟩ hd (Or.inl rfl)
      have h1 : 3 ^ (n + 1) ∣ Nat.card M' * M'.index := by
        rw [M'.card_mul_index]
        exact hNdvd
      rw [hMcard]
      exact Nat.Coprime.dvd_of_dvd_mul_right
        (Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hidx)) h1
    set xM : M := ⟨x, hxM⟩ with hxMdef
    obtain ⟨Λ, hΛx⟩ : ∃ Λ : Sylow ℓ M, Subgroup.zpowers xM ≤ Λ :=
      IsPGroup.exists_le_sylow (IsPGroup.of_card (by
        rw [Nat.card_zpowers, hxMdef, Subgroup.orderOf_mk, hxo, pow_one] :
          Nat.card (Subgroup.zpowers xM) = ℓ ^ 1))
    set Λ' := (Λ : Subgroup M).map M.subtype with hΛ'def
    have hxΛ' : x ∈ Λ' := ⟨xM, hΛx (Subgroup.mem_zpowers xM), rfl⟩
    have hΛ'Q : Λ' ≤ s.Q :=
      s.le_Q_of_isPGroup hp3 hS hℓ6 (Λ.isPGroup.map M.subtype) hxQ hx1 hxΛ'
    have hΛ'1 : Λ' ≠ ⊥ := fun h0 => hx1 (by rw [h0] at hxΛ'; exact Subgroup.mem_bot.mp hxΛ')
    have hNΛ' : Subgroup.normalizer (Λ' : Set G) = Subgroup.normalizer (s.T : Set G) := by
      rw [s.lemma_4_3 hp hS hΛ'Q hΛ'1, hNQ]
    have hΛc : Subgroup.normalizer ((Λ : Subgroup M) : Set M) ≤
        Subgroup.centralizer ((Λ : Subgroup M) : Set M) := by
      intro m hm
      have hmT : (m : G) ∈ Subgroup.normalizer (s.T : Set G) := by
        rw [← hNΛ']
        exact Subgroup.le_normalizer_map M.subtype ⟨m, hm, rfl⟩
      have hmμ := hcommP _ hmT (hMN m.2)
      have hmodd : Odd (orderOf (m : G)) := by
        rw [Subgroup.orderOf_coe]
        exact Odd.of_dvd_nat hModd (orderOf_dvd_natCard m)
      obtain ⟨k, hk⟩ := s.exists_zpow_mul_mem_Q hp3 hμT hμ3 hmT hmμ hmodd
      rw [Subgroup.mem_centralizer_iff]
      intro l hl
      have hlQ : (l : G) ∈ s.Q := hΛ'Q ⟨l, hl, rfl⟩
      have hlμ : (l : G) * μ = μ * l := hcommP _ (hQT hlQ) (hMN l.2)
      have hlμk : (l : G) * μ ^ (-k) = μ ^ (-k) * l :=
        (Commute.zpow_right (hlμ : Commute (l : G) μ) (-k)).eq
      apply Subtype.ext
      show (l : G) * m = m * l
      set z := μ ^ k * (m : G) with hzdef
      have hm' : (m : G) = μ ^ (-k) * z := by rw [hzdef]; group
      rw [hm']
      calc (l : G) * (μ ^ (-k) * z) = ((l : G) * μ ^ (-k)) * z := by group
        _ = μ ^ (-k) * ((l : G) * z) := by rw [hlμk]; group
        _ = μ ^ (-k) * (z * l) := by rw [hQc _ hlQ _ hk]
        _ = μ ^ (-k) * z * l := by group
    obtain ⟨K, hKn, hKℓ, hKmem, hKcard⟩ := exists_normal_complement_of_le_centralizer Λ hΛc
    set KG := K.map M.subtype with hKGdef
    have hKGcard : Nat.card KG = Nat.card K := Subgroup.card_map_of_injective M.subtype_injective
    have hK3 : IsPGroup 3 KG := by
      refine IsPGroup.of_card (n := (Nat.card K).primeFactorsList.length) ?_
      rw [hKGcard]
      refine Nat.eq_prime_pow_of_unique_prime_dvd Nat.card_pos.ne' (fun {d} hd hdK => ?_)
      have hdM : d ∣ Nat.card M := hdK.trans (Dvd.intro _ hKcard)
      rcases hMπ d hd hdM with h1 | h1
      · exact h1
      · exact absurd (h1 ▸ hdK) hKℓ
    have hμK : μ ∈ KG := by
      refine ⟨⟨μ, hPM hμP⟩, hKmem _ ?_, rfl⟩
      rw [Subgroup.orderOf_mk, hμ3]
      exact hℓ3'
    have hxK : x ∈ Subgroup.normalizer (KG : Set G) :=
      Subgroup.le_normalizer_map M.subtype ⟨xM, by
        have := hKn
        rw [Subgroup.normalizer_eq_top]
        exact Subgroup.mem_top _, rfl⟩
    have hKdvd : 3 ^ (n + 1) ∣ Nat.card KG := by
      rw [hKGcard]
      have hΛcop : Nat.Coprime (3 ^ (n + 1)) (Nat.card (Λ : Subgroup M)) := by
        obtain ⟨b, hb⟩ := Λ.isPGroup.exists_card_eq
        rw [hb]
        exact Nat.Coprime.pow _ _ hℓ3'
      refine hΛcop.dvd_of_dvd_mul_right ?_
      rw [hKcard]
      exact hMdvd
    have hle : Nat.card KG ≤ Nat.card P := hPmax KG ⟨hK3, hμK, hxK⟩
    rw [hn] at hle
    have h1 := Nat.le_of_dvd Nat.card_pos hKdvd
    have h2 : 3 ^ n < 3 ^ (n + 1) := Nat.pow_lt_pow_right (by norm_num) (by omega)
    omega
  obtain ⟨Pst, hPPst⟩ := hP3.exists_le_sylow
  have hPeq : P = Pst := by
    refine Subgroup.eq_of_le_of_card_ge hPPst ?_
    obtain ⟨v, hv⟩ := Pst.isPGroup.exists_card_eq
    rw [hv, hn]
    have hnv : 3 ^ n ∣ 3 ^ v := by
      have := Subgroup.card_dvd_of_le hPPst
      rwa [hn, hv] at this
    have hnv' : n ≤ v := (Nat.pow_dvd_pow_iff_le_right (by norm_num)).mp hnv
    by_contra hlt
    have hvn : n + 1 ≤ v := by
      have : n ≠ v := fun h0 => hlt (by rw [h0])
      omega
    have := Subgroup.card_subgroup_dvd_card (Pst : Subgroup G)
    rw [hv] at this
    exact hsyl ((pow_dvd_pow 3 hvn).trans this)
  have hfixP : ∀ y ∈ P, x * y = y * x → y ∈ Subgroup.zpowers μ := by
    intro y hyP hyx
    have hyT : y ∈ Subgroup.normalizer (s.T : Set G) := by
      rw [← hxN]
      exact mem_normalizer_zpowers_of_commute hyx.symm
    have hyμ := hcommP y hyT (hPN hyP)
    have hyodd : Odd (orderOf y) := by
      obtain ⟨k, hk⟩ := hP3 ⟨y, hyP⟩
      have : orderOf y ∣ 3 ^ k := orderOf_dvd_of_pow_eq_one (by
        simpa using congrArg Subtype.val hk)
      exact Odd.of_dvd_nat (Odd.pow (by decide)) this
    obtain ⟨k, hk⟩ := s.exists_zpow_mul_mem_Q hp3 hμT hμ3 hyT hyμ hyodd
    have h1 : μ ^ k * y = 1 := s.eq_one_of_mem_centralizer_T hp3 hP3
      (P.mul_mem (P.zpow_mem hμP k) hyP) (s.Q_le_centralizer_T hk)
    have : y = μ ^ (-k) := by
      calc y = μ ^ (-k) * (μ ^ k * y) := by group
        _ = μ ^ (-k) := by rw [h1, mul_one]
    rw [this]
    exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers μ) _
  have hxPn : Subgroup.zpowers x ≤ Subgroup.normalizer (P : Set G) :=
    (Subgroup.zpowers_le).mpr hxP
  let := conjAct (Subgroup.zpowers x) P hxPn
  have hXℓ : IsPGroup ℓ (Subgroup.zpowers x) := IsPGroup.of_card
    (by rw [Nat.card_zpowers, hxo, pow_one] : Nat.card (Subgroup.zpowers x) = ℓ ^ 1)
  have hmod := hXℓ.card_modEq_card_fixedPoints P
  have hfix_iff : ∀ y : P, y ∈ MulAction.fixedPoints (Subgroup.zpowers x) P ↔
      (y : G) ∈ Subgroup.zpowers μ := by
    intro y
    rw [MulAction.mem_fixedPoints]
    constructor
    · intro hy
      have h1 : x * (y : G) * x⁻¹ = y := congrArg Subtype.val (hy ⟨x, Subgroup.mem_zpowers x⟩)
      refine hfixP y y.2 ?_
      calc x * (y : G) = x * y * x⁻¹ * x := by group
        _ = y * x := by rw [h1]
    · intro hy g
      apply Subtype.ext
      obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp g.2
      obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp hy
      change (g : G) * y * (g : G)⁻¹ = y
      rw [← hi, ← hj]
      have hc : Commute (x ^ i) (μ ^ j) :=
        (Commute.zpow_left (hxμ : Commute x μ) i).zpow_right j
      rw [hc.eq, mul_inv_cancel_right]
  have hfixcard : Nat.card (MulAction.fixedPoints (Subgroup.zpowers x) P) = 3 := by
    have hμPle : Subgroup.zpowers μ ≤ P := (Subgroup.zpowers_le).mpr hμP
    rw [← hμ3, ← Nat.card_zpowers]
    exact Nat.card_congr
      { toFun := fun y => ⟨((y.1 : P) : G), (hfix_iff y.1).mp y.2⟩
        invFun := fun z => ⟨⟨(z : G), hμPle z.2⟩, (hfix_iff _).mpr z.2⟩
        left_inv := fun y => rfl
        right_inv := fun z => rfl }
  obtain ⟨c⟩ := h.nonempty_torusConf hp3
  obtain ⟨m, -, hm⟩ := h.lemma_7_11_b hp3 c Pst
  rw [← hPeq] at hm
  rw [hfixcard, hm] at hmod
  have hq1 : ℓ ∣ h.q + 1 := by
    have h4 := s.four_mul_card_Q hp
    rw [h.eps_eq_one_of_eq_three hp3] at h4
    have : 4 * Nat.card s.Q = h.q + 1 := by exact_mod_cast h4
    rw [← this]
    exact Dvd.dvd.mul_left hℓQ 4
  have hd1 : (ℓ : ℤ) ∣ 3 - (h.q : ℤ) ^ m := by
    have := Nat.modEq_iff_dvd.mp hmod
    push_cast at this
    exact this
  have hd2 : (ℓ : ℤ) ∣ (h.q : ℤ) ^ m - (-1) ^ m := by
    have h1 : (ℓ : ℤ) ∣ (h.q : ℤ) - (-1) := by
      rw [sub_neg_eq_add]
      exact_mod_cast Int.natCast_dvd_natCast.mpr hq1
    exact h1.trans (sub_dvd_pow_sub_pow _ _ m)
  have hd3 : (ℓ : ℤ) ∣ 3 - (-1) ^ m := by
    have := dvd_add hd1 hd2
    rwa [sub_add_sub_cancel] at this
  rcases Nat.even_or_odd m with he | ho
  · rw [he.neg_one_pow] at hd3
    have h2 : (ℓ : ℤ) ∣ 2 := by simpa using hd3
    have h2' : ℓ ∣ 2 := by exact_mod_cast h2
    exact hℓ2 ((Nat.prime_dvd_prime_iff_eq hℓp Nat.prime_two).mp h2')
  · rw [ho.neg_one_pow] at hd3
    have h4 : (ℓ : ℤ) ∣ 4 := by simpa using hd3
    have h4' : ℓ ∣ 2 ^ 2 := by exact_mod_cast h4
    exact hℓ2 ((Nat.prime_dvd_prime_iff_eq hℓp Nat.prime_two).mp (hℓp.dvd_of_dvd_pow h4'))

end JTHyp

end CFSG.Walter.JT
