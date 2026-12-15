/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section7U.lean`.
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
public import CFSG.GroupTheory.SolvableHallNodes
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Maps
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.Group.Conjugacy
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
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.AuxPClosed
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4E
public import CFSG.Walter.ReeOrder.JT.Section4G
public import CFSG.Walter.ReeOrder.JT.Section7A
public import CFSG.Walter.ReeOrder.JT.Section7E
public import CFSG.Walter.ReeOrder.JT.Section7G
public import CFSG.Walter.ReeOrder.JT.Section7I
public import CFSG.Walter.ReeOrder.JT.Section7J
public import CFSG.Walter.ReeOrder.JT.Section7M
public import CFSG.Walter.ReeOrder.JT.Section7Q
public import CFSG.Walter.ReeOrder.JT.Section7S
public import CFSG.Walter.ReeOrder.JT.Section7T
public import CFSG.Walter.Transitivity.Family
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

theorem commute_of_card_le_two {R : Subgroup X} (hR : Nat.card R ≤ 2) {x : X}
    (hxR : x ∈ Subgroup.normalizer (R : Set X)) : ∀ y ∈ R, x * y = y * x := by
  classical
  intro y hy
  by_cases hy1 : y = 1
  · rw [hy1, mul_one, one_mul]
  have hxy : x * y * x⁻¹ ∈ R := (Subgroup.mem_normalizer_iff.mp hxR y).mp hy
  have hxy1 : x * y * x⁻¹ ≠ 1 := fun h0 => hy1 (by
    have := congrArg (fun z => x⁻¹ * z * x) h0
    simpa [mul_assoc] using this)
  have hyo : orderOf y = 2 := by
    have hd : orderOf y ∣ Nat.card R := Subgroup.orderOf_dvd_natCard R hy
    have hle := Nat.le_of_dvd Nat.card_pos hd
    have h1 : orderOf y ≠ 1 := fun h1 => hy1 (orderOf_eq_one_iff.mp h1)
    have h0 : 0 < orderOf y := orderOf_pos y
    omega
  have hRz : R = Subgroup.zpowers y :=
    (Subgroup.eq_of_le_of_card_ge ((Subgroup.zpowers_le).mpr hy)
      (by rw [Nat.card_zpowers, hyo]; exact hR)).symm
  rw [hRz] at hxy
  rcases (mem_zpowers_of_orderOf_eq_two hyo).mp hxy with h1 | h1
  · exact absurd h1 hxy1
  · calc x * y = (x * y * x⁻¹) * x := by group
      _ = y * x := by rw [h1]

end General

namespace JTHyp

variable (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem commute_of_isPGroup_pi
    (c : TorusConf h) {R : Subgroup G} (hRF : R ≤ h.F)
    (hRq : Nat.card R = h.q) {H : Subgroup G} (hH : IsPGroup 3 H) (hRH : R ≤ H)
    {M : Subgroup G} (hMs : Group.IsSolvable M) (hHM : H ≤ M)
    (hMH : M ≤ Subgroup.normalizer (H : Set G)) (htM : h.t ∈ M) (hM4 : ¬ 4 ∣ Nat.card M)
    {r : ℕ} [hr : Fact r.Prime] (hrq : r ∣ (h.q - 1) / 2) {K : Subgroup G} (hK : IsPGroup r K)
    (hKM : K ≤ M) (hMKH : M ≤ Subgroup.normalizer ((K ⊔ H : Subgroup G) : Set G)) {x : G}
    (hxM : x ∈ M) (hx : IsPGroup 3 (Subgroup.zpowers x))
    (hxK : x ∈ Subgroup.normalizer (K : Set G)) :
    ∀ y ∈ K, x * y = y * x := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hr7 := h.seven_le_of_pi hp3 hrq
  have hcop3 : ∀ {A B : Subgroup G}, IsPGroup r A → IsPGroup 3 B → Disjoint A B := by
    intro A B hA hB
    apply Subgroup.disjoint_of_coprime_natCard
    obtain ⟨a, ha⟩ := hA.exists_card_eq
    obtain ⟨b, hb⟩ := hB.exists_card_eq
    rw [ha, hb]
    exact Nat.Coprime.pow _ _ ((Nat.coprime_primes hr.out Nat.prime_three).mpr (by omega))
  have hcentH : ∀ {u : G}, u ∈ M → orderOf u = 2 → ∀ {S : Subgroup G}, IsPGroup 3 S → S ≤ M →
      S ≤ Subgroup.centralizer ({u} : Set G) → S ≤ H := by
    intro u huM hu S hS hSM hSu
    obtain ⟨m, hm⟩ := exists_conj_of_not_four_dvd hM4 (a := ⟨h.t, htM⟩) (b := ⟨u, huM⟩)
      (by rw [Subgroup.orderOf_mk]; exact h.orderOf_t) (by rw [Subgroup.orderOf_mk]; exact hu)
    have hm' : (m : G) * h.t * (m : G)⁻¹ = u := by simpa using congrArg Subtype.val hm
    have hS' : S.map (MulAut.conj (m : G)⁻¹).toMonoidHom ≤ R := by
      refine h.le_of_le_centralizer_t hp3 hRF hRq hH hRH (hS.map _) ?_ ?_
      · rintro _ ⟨s, hs, rfl⟩
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        have hsu := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hSu hs)
        rw [← hm'] at hsu
        change (m : G)⁻¹ * s * (m : G)⁻¹⁻¹ * h.t = h.t * ((m : G)⁻¹ * s * (m : G)⁻¹⁻¹)
        calc (m : G)⁻¹ * s * (m : G)⁻¹⁻¹ * h.t
            = (m : G)⁻¹ * (s * ((m : G) * h.t * (m : G)⁻¹)) * m := by group
          _ = (m : G)⁻¹ * (((m : G) * h.t * (m : G)⁻¹) * s) * m := by rw [hsu]
          _ = h.t * ((m : G)⁻¹ * s * (m : G)⁻¹⁻¹) := by group
      · rintro _ ⟨s, hs, rfl⟩
        change (m : G)⁻¹ * s * (m : G)⁻¹⁻¹ ∈ Subgroup.normalizer (H : Set G)
        exact Subgroup.mul_mem _ (Subgroup.mul_mem _ (Subgroup.inv_mem _ (hMH m.2))
          (hMH (hSM hs))) (Subgroup.inv_mem _ (Subgroup.inv_mem _ (hMH m.2)))
    intro s hs
    have h1 : (m : G)⁻¹ * s * (m : G)⁻¹⁻¹ ∈ H := hRH (hS' ⟨s, hs, rfl⟩)
    have h2 := (Subgroup.mem_normalizer_iff.mp (hMH m.2) _).mp h1
    have : (m : G) * ((m : G)⁻¹ * s * (m : G)⁻¹⁻¹) * (m : G)⁻¹ = s := by group
    rwa [this] at h2
  set L := K ⊔ H with hLdef
  have hKH : K ≤ Subgroup.normalizer (H : Set G) := hKM.trans hMH
  have hLcard : Nat.card L = Nat.card K * Nat.card H :=
    card_sup_eq_mul_of_disjoint hKH (hcop3 hK hH)
  obtain ⟨a, ha⟩ := hK.exists_card_eq
  obtain ⟨b, hb⟩ := hH.exists_card_eq
  have hLodd : ¬ 2 ∣ Nat.card L := by
    rw [hLcard, ha, hb]
    intro h2
    rcases (Nat.Prime.dvd_mul Nat.prime_two).mp h2 with h2 | h2
    · have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two hr.out).mp
        (Nat.prime_two.dvd_of_dvd_pow h2)
      omega
    · have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two Nat.prime_three).mp
        (Nat.prime_two.dvd_of_dvd_pow h2)
      omega
  have htL : Subgroup.zpowers h.t ≤ Subgroup.normalizer (L : Set G) :=
    (Subgroup.zpowers_le).mpr (hMKH htM)
  have ht2 : IsPGroup 2 (Subgroup.zpowers h.t) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, h.orderOf_t, pow_one])
  obtain ⟨R₁, hR₁⟩ := exists_sylow_normalized_of_coprime ht2 htL hLodd r
  have hKL : K ≤ L := le_sup_left
  have hKcard : Nat.card (K.subgroupOf L) = r ^ (Nat.card L).factorization r := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hKL).toEquiv, hLcard, ha, hb,
      Nat.factorization_mul (by positivity) (by positivity), Finsupp.add_apply,
      Nat.Prime.factorization_pow hr.out, Finsupp.single_eq_same,
      Nat.factorization_eq_zero_of_not_dvd (fun hd => by
        have := (Nat.prime_dvd_prime_iff_eq hr.out Nat.prime_three).mp (hr.out.dvd_of_dvd_pow hd)
        omega), add_zero]
  let KS : Sylow r L := Sylow.ofCard _ hKcard
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq L KS R₁
  have hR₁map : (R₁ : Subgroup L).map L.subtype = K.map (MulAut.conj (g : G)).toMonoidHom := by
    rw [← hg, Sylow.coe_subgroup_smul, Subgroup.pointwise_smul_def]
    ext z
    simp only [Subgroup.mem_map, MulDistribMulAction.toMonoidEnd_apply,
      MulDistribMulAction.toMonoidHom_apply, MulAut.smul_def, MulAut.conj_apply,
      Subgroup.coe_subtype, MulEquiv.coe_toMonoidHom]
    constructor
    · rintro ⟨_, ⟨k, hk, rfl⟩, rfl⟩
      exact ⟨k, hk, by simp⟩
    · rintro ⟨k, hk, rfl⟩
      exact ⟨g * ⟨k, hKL hk⟩ * g⁻¹, ⟨⟨k, hKL hk⟩, hk, rfl⟩, by simp⟩
  set u := (g : G)⁻¹ * h.t * (g : G) with hudef
  have huK : u ∈ Subgroup.normalizer (K : Set G) := by
    have h1 : h.t ∈ Subgroup.normalizer
        ((K.map (MulAut.conj (g : G)).toMonoidHom : Subgroup G) : Set G) :=
      hR₁map ▸ hR₁ (Subgroup.mem_zpowers h.t)
    have h2 := conj_mem_normalizer_map h1 ((g : G)⁻¹)
    rw [Subgroup.map_map] at h2
    have h3 : (MulAut.conj (g : G)⁻¹).toMonoidHom.comp (MulAut.conj (g : G)).toMonoidHom =
        MonoidHom.id G := by
      ext z
      simp only [MonoidHom.coe_comp, MulEquiv.coe_toMonoidHom, Function.comp_apply,
        MulAut.conj_apply, MonoidHom.id_apply]
      group
    rw [h3, Subgroup.map_id, inv_inv] at h2
    exact h2
  have hgM : (g : G) ∈ M := sup_le hKM hHM g.2
  have huM : u ∈ M := M.mul_mem (M.mul_mem (M.inv_mem hgM) htM) hgM
  have huo : orderOf u = 2 := by
    rw [hudef, show (g : G)⁻¹ * h.t * (g : G) = MulAut.conj (g : G)⁻¹ h.t by simp,
      MulEquiv.orderOf_eq, h.orderOf_t]
  have huu : u * u = 1 := by rw [← pow_two, ← huo, pow_orderOf_eq_one]
  set Y := Subgroup.normalizer (K : Set G) ⊓ M with hYdef
  have hYs : Group.IsSolvable Y := isSolvable_of_le inf_le_right hMs
  have huY : u ∈ Y := ⟨huK, huM⟩
  set π : Set Nat.Primes := {⟨2, Nat.prime_two⟩, ⟨3, Nat.prime_three⟩}
  have huπ : IsPiSubgroup π ((Subgroup.zpowers u).subgroupOf Y) := by
    intro q hq
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe ((Subgroup.zpowers_le).mpr huY)).toEquiv,
      Nat.card_zpowers, huo] at hq
    left
    exact Subtype.ext ((Nat.prime_dvd_prime_iff_eq q.2 Nat.prime_two).mp hq)
  obtain ⟨Z, hZ, huZ⟩ := SolvableHall.solvable_hall_containment hYs π _ huπ
  set ZG := Z.map Y.subtype with hZGdef
  have hZGY : ZG ≤ Y := Subgroup.map_subtype_le Z
  have hZGcard : Nat.card ZG = Nat.card Z := Subgroup.card_map_of_injective Y.subtype_injective
  have huZG : u ∈ ZG := ⟨⟨u, huY⟩, huZ (by
    rw [Subgroup.mem_subgroupOf]; exact Subgroup.mem_zpowers u), rfl⟩
  have hZG4 : ¬ 4 ∣ Nat.card ZG := fun h4 =>
    hM4 (h4.trans (Subgroup.card_dvd_of_le (hZGY.trans inf_le_right)))
  have hZGπ : ∀ q : ℕ, q.Prime → q ∣ Nat.card ZG → q = 2 ∨ q = 3 := by
    intro q hq hqd
    rw [hZGcard] at hqd
    rcases hZ.p_in_pi_of_p_dvd_card ⟨q, hq⟩ hqd with h1 | h1
    · left; exact congrArg Subtype.val h1
    · right; exact congrArg Subtype.val h1
  let S₃ : Sylow 3 ZG := default
  have hS₃idx : (S₃ : Subgroup ZG).index = 2 := by
    have hcm := (S₃ : Subgroup ZG).card_mul_index
    have hidx2 : ∀ q : ℕ, q.Prime → q ∣ (S₃ : Subgroup ZG).index → q = 2 := by
      intro q hq hqd
      rcases hZGπ q hq (hqd.trans (Subgroup.index_dvd_card _)) with h1 | h1
      · exact h1
      · exact absurd (h1 ▸ hqd) S₃.not_dvd_index
    have hidx0 : (S₃ : Subgroup ZG).index ≠ 0 := Subgroup.index_ne_zero_of_finite
    have hpow := Nat.eq_prime_pow_of_unique_prime_dvd hidx0 (fun {d} hd hdd => hidx2 d hd hdd)
    set k := (S₃ : Subgroup ZG).index.primeFactorsList.length
    have hk1 : k ≤ 1 := by
      by_contra hk
      apply hZG4
      rw [← hcm]
      exact Dvd.dvd.mul_left (hpow ▸ (pow_dvd_pow 2 (by omega : 2 ≤ k))) _
    have hk0 : k ≠ 0 := by
      intro hk
      rw [hk, pow_zero] at hpow
      have h2 : 2 ∣ Nat.card ZG := by
        have := Subgroup.orderOf_dvd_natCard ZG huZG
        rwa [huo] at this
      rw [← hcm, hpow, mul_one, S₃.card_eq_multiplicity] at h2
      exact absurd ((Nat.prime_dvd_prime_iff_eq Nat.prime_two Nat.prime_three).mp
        (Nat.prime_two.dvd_of_dvd_pow h2)) (by norm_num)
    have : k = 1 := by omega
    rw [hpow, this, pow_one]
  have hS₃n : (S₃ : Subgroup ZG).Normal := Subgroup.normal_of_index_eq_two hS₃idx
  set P := (S₃ : Subgroup ZG).map ZG.subtype with hPdef
  have hP3 : IsPGroup 3 P := S₃.isPGroup.map _
  have hPY : P ≤ Y := (Subgroup.map_subtype_le _).trans hZGY
  have hPM : P ≤ M := hPY.trans inf_le_right
  have hPK : P ≤ Subgroup.normalizer (K : Set G) := hPY.trans inf_le_left
  have huP : u ∈ Subgroup.normalizer (P : Set G) := by
    refine mem_normalizer_of_conj_mem fun z hz => ?_
    obtain ⟨z', hz', rfl⟩ := hz
    exact ⟨⟨u, huZG⟩ * z' * ⟨u, huZG⟩⁻¹, hS₃n.conj_mem z' hz' _, rfl⟩
  have hPcard : Nat.card P = 3 ^ (Nat.card Y).factorization 3 := by
    rw [hPdef, Subgroup.card_map_of_injective ZG.subtype_injective, S₃.card_eq_multiplicity,
      hZGcard]
    congr 1
    have hc := Z.card_mul_index
    rw [← hc, Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite,
      Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd (fun hd =>
        hZ.p_in_pi_of_p_dvd_index ⟨3, Nat.prime_three⟩ hd (Or.inr rfl)), add_zero]
  have h710 := h.lemma_7_10 hp3 c hrq hK hP3 hPK huo huK huP
  have hdecomp : ∀ y ∈ P, ∃ a ∈ H, ∃ n ∈ Subgroup.centralizer (K : Set G), y = a * n := by
    intro y hy
    set P₂ := P ⊓ Subgroup.centralizer (K : Set G)
    have hP₂odd : Odd (Nat.card P₂) := by
      obtain ⟨n, hn⟩ := (hP3.to_le (inf_le_left : P₂ ≤ P)).exists_card_eq
      rw [hn]
      exact Nat.odd_iff.mpr (by rw [Nat.pow_mod]; norm_num)
    have huP₂ : u ∈ Subgroup.normalizer (P₂ : Set G) :=
      Walter.Transitivity.le_normalizer_inf (A := Subgroup.zpowers u)
        ((Subgroup.zpowers_le).mpr huP)
        ((Subgroup.zpowers_le).mpr (mem_normalizer_of_conj_mem fun z hz => by
          rw [Subgroup.mem_centralizer_iff] at hz ⊢
          intro k hk
          have hk' : u⁻¹ * k * u ∈ K := by
            have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ huK) k).mp hk
            simpa using this
          have := hz _ hk'
          calc k * (u * z * u⁻¹) = u * ((u⁻¹ * k * u) * z) * u⁻¹ := by group
            _ = u * (z * (u⁻¹ * k * u)) * u⁻¹ := by rw [this]
            _ = u * z * u⁻¹ * k := by group))
        (Subgroup.mem_zpowers u)
    have hyc : y⁻¹ * u * y * u⁻¹ ∈ P₂ := by
      refine ⟨?_, ?_⟩
      · have := (Subgroup.mem_normalizer_iff.mp huP y).mp hy
        have h2 := P.mul_mem (P.inv_mem hy) this
        have e : y⁻¹ * u * y * u⁻¹ = y⁻¹ * (u * y * u⁻¹) := by group
        show y⁻¹ * u * y * u⁻¹ ∈ P
        rw [e]
        exact h2
      · have := h710 y⁻¹ (P.inv_mem hy)
        rwa [inv_inv] at this
    obtain ⟨n, hnP₂, hn⟩ := exists_mem_centralizer_coset hP₂odd huu huP₂ hyc
    have hcP : y * n⁻¹ ∈ P := P.mul_mem hy (P.inv_mem hnP₂.1)
    have hcH : y * n⁻¹ ∈ H := by
      have hz : Subgroup.zpowers (y * n⁻¹) ≤ H := hcentH huM huo
        (hP3.to_le ((Subgroup.zpowers_le).mpr hcP)) ((Subgroup.zpowers_le).mpr (hPM hcP))
        ((Subgroup.zpowers_le).mpr (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hn))
      exact hz (Subgroup.mem_zpowers _)
    exact ⟨y * n⁻¹, hcH, n, hnP₂.2, by group⟩
  have hxY : x ∈ Y := ⟨hxK, hxM⟩
  have hPYle : P.subgroupOf Y ≤ ⊤ := le_top
  let PS : Sylow 3 Y := Sylow.ofCard (P.subgroupOf Y) (by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPY).toEquiv, hPcard])
  obtain ⟨S', hS'⟩ := (hx.comap_subtype (K := Y)).exists_le_sylow
  obtain ⟨w, hw⟩ := MulAction.exists_smul_eq Y S' PS
  have hwx : (w : G) * x * (w : G)⁻¹ ∈ P := by
    have hmem : w * ⟨x, hxY⟩ * w⁻¹ ∈ ((w • S' : Sylow 3 Y) : Subgroup Y) := by
      rw [Sylow.coe_subgroup_smul]
      exact ⟨⟨x, hxY⟩, hS' (by rw [Subgroup.mem_comap]; exact Subgroup.mem_zpowers x), rfl⟩
    rw [hw] at hmem
    exact hmem
  obtain ⟨a₀, ha₀H, n₀, hn₀K, hxeq⟩ := hdecomp _ hwx
  have hwM : (w : G) ∈ M := (w : Y).2.2 |> fun h' => h'
  have hwK : (w : G) ∈ Subgroup.normalizer (K : Set G) := w.2.1
  set a₁ := (w : G)⁻¹ * a₀ * (w : G) with ha₁def
  set n₁ := (w : G)⁻¹ * n₀ * (w : G) with hn₁def
  have hxan : x = a₁ * n₁ := by
    have : x = (w : G)⁻¹ * ((w : G) * x * (w : G)⁻¹) * (w : G) := by group
    rw [this, hxeq, ha₁def, hn₁def]
    group
  have ha₁H : a₁ ∈ H := by
    have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ (hMH hwM)) a₀).mp ha₀H
    simpa [ha₁def] using this
  have hn₁K : n₁ ∈ Subgroup.centralizer (K : Set G) := by
    rw [Subgroup.mem_centralizer_iff] at hn₀K ⊢
    intro k hk
    have hk' : (w : G) * k * (w : G)⁻¹ ∈ K := (Subgroup.mem_normalizer_iff.mp hwK k).mp hk
    have := hn₀K _ hk'
    calc k * n₁ = (w : G)⁻¹ * (((w : G) * k * (w : G)⁻¹) * n₀) * w := by rw [hn₁def]; group
      _ = (w : G)⁻¹ * (n₀ * ((w : G) * k * (w : G)⁻¹)) * w := by rw [this]
      _ = n₁ * k := by rw [hn₁def]; group
  intro y hy
  have hny : n₁ * y = y * n₁ := (Subgroup.mem_centralizer_iff.mp hn₁K y hy).symm
  have hcomm : x * y * x⁻¹ * y⁻¹ ∈ K := by
    have := (Subgroup.mem_normalizer_iff.mp hxK y).mp hy
    exact K.mul_mem this (K.inv_mem hy)
  have hcommH : x * y * x⁻¹ * y⁻¹ ∈ H := by
    have e : x * y * x⁻¹ * y⁻¹ = a₁ * (y * a₁⁻¹ * y⁻¹) := by
      rw [hxan]
      calc a₁ * n₁ * y * (a₁ * n₁)⁻¹ * y⁻¹ = a₁ * (n₁ * y) * n₁⁻¹ * a₁⁻¹ * y⁻¹ := by group
        _ = a₁ * (y * n₁) * n₁⁻¹ * a₁⁻¹ * y⁻¹ := by rw [hny]
        _ = a₁ * (y * a₁⁻¹ * y⁻¹) := by group
    rw [e]
    exact H.mul_mem ha₁H ((Subgroup.mem_normalizer_iff.mp (hMH (hKM hy)) _).mp (H.inv_mem ha₁H))
  have h1 : x * y * x⁻¹ * y⁻¹ = 1 :=
    Subgroup.disjoint_def.mp (hcop3 hK hH) hcomm hcommH
  calc x * y = (x * y * x⁻¹ * y⁻¹) * y * x := by group
    _ = y * x := by rw [h1, one_mul]


theorem lemma_7_11_a
    (c : TorusConf h) :
    ∃ P : Sylow 3 G, c.C ≤ Subgroup.normalizer ((P : Subgroup G) : Set G) ∧
      h.t ∈ Subgroup.normalizer ((P : Subgroup G) : Set G) ∧
      ∃ R : Subgroup G, R ≤ P ∧ R ≤ h.F ∧ Nat.card R = h.q := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨R, hRF, hRq, hCR⟩ := h.exists_R hp3 c
  have hqpow : h.q = 3 ^ h.f := by rw [JTHyp.q_eq, hp3]
  have hR3 : IsPGroup 3 R := IsPGroup.of_card (n := h.f) (by rw [hRq, hqpow])
  have hf2 : 2 ≤ h.f := by
    have := h.five_lt
    rw [hp3] at this
    by_contra hf
    interval_cases hf' : h.f <;> norm_num at this
  have htN : h.t ∈ Subgroup.normalizer (R : Set G) :=
    mem_normalizer_of_conj_mem fun x hx => by
      rw [← h.commute_of_mem_F (hRF hx), mul_inv_cancel_right]
      exact hx
  set T := c.C ⊔ Subgroup.zpowers h.t with hTdef
  have hTR : T ≤ Subgroup.normalizer (R : Set G) := sup_le hCR ((Subgroup.zpowers_le).mpr htN)
  set 𝒮 : Set (Subgroup G) :=
    {H | IsPGroup 3 H ∧ R ≤ H ∧ T ≤ Subgroup.normalizer (H : Set G)} with h𝒮
  obtain ⟨H, ⟨hH3, hRH, hTH⟩, hHmax⟩ := (Set.toFinite 𝒮).exists_maximal ⟨R, hR3, le_rfl, hTR⟩
  have hR1 : R ≠ ⊥ := by
    intro h0
    rw [h0, Subgroup.card_bot] at hRq
    have := h.five_lt
    rw [← JTHyp.q_eq] at this
    omega
  have hH1 : H ≠ ⊥ := fun h0 => hR1 (le_bot_iff.mp (h0 ▸ hRH))
  set N := Subgroup.normalizer (H : Set G) with hNdef
  have hNs : Group.IsSolvable N := h.isSolvable_normalizer_of_isPGroup_three hp3 hH3 hH1
  set σ₀ : Set Nat.Primes := {r | r.val = 2 ∨ r.val = 3 ∨ r.val ∣ (h.q - 1) / 2} with hσ₀
  have hTσ : IsPiSubgroup σ₀ (T.subgroupOf N) := by
    intro r hr
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hTH).toEquiv] at hr
    have hTcard : Nat.card T = Nat.card c.C * 2 := by
      have hN : Subgroup.zpowers h.t ≤ Subgroup.normalizer (c.C : Set G) :=
        (Subgroup.zpowers_le).mpr (c.T₀_le_normalizer_C c.t_mem_T₀)
      have hdisj : Disjoint (Subgroup.zpowers h.t) c.C := by
        apply Subgroup.disjoint_of_coprime_natCard
        rw [Nat.card_zpowers, h.orderOf_t]
        have := c.card_C
        have hq8 := h.q_mod_eight_of_eq_three hp3
        exact Nat.Coprime.symm (Nat.odd_iff.mpr (by omega) |>.coprime_two_right)
      rw [hTdef, sup_comm, card_sup_eq_mul_of_disjoint hN hdisj, Nat.card_zpowers, h.orderOf_t,
        mul_comm]
    rw [hTcard] at hr
    rcases (Nat.Prime.dvd_mul r.2).mp hr with h1 | h1
    · right; right
      have := c.card_C
      have hq : (h.q - 1) / 2 = Nat.card c.C := by omega
      rw [hq]
      exact h1
    · left
      exact (Nat.prime_dvd_prime_iff_eq r.2 Nat.prime_two).mp h1
  obtain ⟨M', hM', hTM'⟩ := SolvableHall.solvable_hall_containment hNs σ₀ _ hTσ
  set M := M'.map N.subtype with hMdef
  have hMN : M ≤ N := Subgroup.map_subtype_le M'
  have hMs : Group.IsSolvable M := isSolvable_of_le hMN hNs
  have hMcard : Nat.card M = Nat.card M' := Subgroup.card_map_of_injective N.subtype_injective
  have hTM : T ≤ M := fun x hx => ⟨⟨x, hTH hx⟩, hTM' (by rw [Subgroup.mem_subgroupOf]; exact hx),
    rfl⟩
  have htM : h.t ∈ M := hTM (Subgroup.mem_sup_right (Subgroup.mem_zpowers h.t))
  have hfac3 : (Nat.card M').factorization 3 = (Nat.card N).factorization 3 := by
    have hidx : ¬ 3 ∣ M'.index := fun hd =>
      hM'.p_in_pi_of_p_dvd_index ⟨3, Nat.prime_three⟩ hd (Or.inr (Or.inl rfl))
    rw [← M'.card_mul_index, Nat.factorization_mul Nat.card_pos.ne'
      Subgroup.index_ne_zero_of_finite, Finsupp.add_apply,
      Nat.factorization_eq_zero_of_not_dvd hidx, add_zero]
  have hHM : H ≤ M := by
    obtain ⟨SM⟩ : Nonempty (Sylow 3 M') := inferInstance
    let SN : Sylow 3 N := Sylow.ofCard ((SM : Subgroup M').map M'.subtype) (by
      rw [Subgroup.card_map_of_injective M'.subtype_injective, SM.card_eq_multiplicity, hfac3])
    have hHN : (H.subgroupOf N).Normal := Subgroup.normal_in_normalizer
    have hHS : H.subgroupOf N ≤ SN :=
      IsPGroup.le_sylow_of_normal (N := H.subgroupOf N) (hH3.comap_subtype (K := N)) SN
    intro x hx
    have hxN : x ∈ N := Subgroup.le_normalizer hx
    obtain ⟨y, -, hy⟩ := hHS (show (⟨x, hxN⟩ : N) ∈ H.subgroupOf N from hx)
    exact ⟨⟨x, hxN⟩, hy ▸ y.2, rfl⟩
  have hMH : M ≤ Subgroup.normalizer (H : Set G) := hMN
  have hM9 : 9 ∣ Nat.card M := by
    have := Subgroup.card_dvd_of_le (hRH.trans hHM)
    rw [hRq, hqpow] at this
    exact (pow_dvd_pow 3 hf2).trans this
  have hM4 : ¬ 4 ∣ Nat.card M := fun h4 => h.not_nine_dvd_card hp3 hMs h4 hM9
  set O := (pCore 3 M).map M.subtype with hOdef
  have hOp : IsPGroup 3 O := pCore_isPGroup.map _
  have hHO : H ≤ O := by
    have hHn : (H.subgroupOf M).Normal := by
      refine ⟨fun x hx g => ?_⟩
      rw [Subgroup.mem_subgroupOf] at hx ⊢
      exact (Subgroup.mem_normalizer_iff.mp (hMH g.2) x).mp hx
    have hle : H.subgroupOf M ≤ pCore 3 M :=
      le_sSup ⟨hHn, hH3.comap_subtype (K := M)⟩
    intro x hx
    exact ⟨⟨x, hHM hx⟩, hle hx, rfl⟩
  have hMO : M ≤ Subgroup.normalizer (O : Set G) := by
    intro x hx
    have hmem : (⟨x, hx⟩ : M) ∈ Subgroup.normalizer (pCore 3 M : Set M) := by
      have := pCore_normal (p := 3) (G := M)
      rw [Subgroup.normalizer_eq_top]
      exact Subgroup.mem_top _
    exact Subgroup.le_normalizer_map M.subtype ⟨_, hmem, rfl⟩
  have hOH : O = H := le_antisymm (hHmax ⟨hOp, hRH.trans hHO, hTM.trans hMO⟩ hHO) hHO
  have hcomm : ∀ x : M, IsPGroup 3 (Subgroup.zpowers x) → ∀ q : ℕ, q.Prime → q ≠ 3 →
      ∀ R' : Subgroup M, IsPGroup q R' → (R' ⊔ pCore 3 M).Normal →
        x ∈ Subgroup.normalizer (R' : Set M) → ∀ y ∈ R', x * y = y * x := by
    intro x hx q hq hq3 R' hR' hR'n hxR'
    have : Fact q.Prime := ⟨hq⟩
    by_cases hq2 : q = 2
    · subst hq2
      refine commute_of_card_le_two ?_ hxR'
      obtain ⟨k, hk⟩ := hR'.exists_card_eq
      have hk1 : k ≤ 1 := by
        by_contra hk1
        apply hM4
        have := Subgroup.card_dvd_of_le (le_top : R' ≤ ⊤)
        rw [Subgroup.card_top, hk] at this
        exact (pow_dvd_pow 2 (by omega : 2 ≤ k)).trans this
      rw [hk]
      calc 2 ^ k ≤ 2 ^ 1 := Nat.pow_le_pow_right (by norm_num) hk1
        _ = 2 := by norm_num
    by_cases hqπ : q ∣ (h.q - 1) / 2
    ·
      set K := R'.map M.subtype with hKdef
      have hKM : K ≤ M := Subgroup.map_subtype_le R'
      have hKH : (R' ⊔ pCore 3 M).map M.subtype = K ⊔ H := by
        rw [Subgroup.map_sup, ← hOdef, hOH]
      have hMKH : M ≤ Subgroup.normalizer ((K ⊔ H : Subgroup G) : Set G) := by
        intro g hg
        have hmem : (⟨g, hg⟩ : M) ∈ Subgroup.normalizer ((R' ⊔ pCore 3 M : Subgroup M) : Set M) := by
          rw [Subgroup.normalizer_eq_top]
          exact Subgroup.mem_top _
        rw [← hKH]
        exact Subgroup.le_normalizer_map M.subtype ⟨_, hmem, rfl⟩
      have hxK : (x : G) ∈ Subgroup.normalizer (K : Set G) :=
        Subgroup.le_normalizer_map M.subtype ⟨x, hxR', rfl⟩
      have hxG : IsPGroup 3 (Subgroup.zpowers (x : G)) := by
        have := hx.map M.subtype
        rwa [MonoidHom.map_zpowers] at this
      have key := h.commute_of_isPGroup_pi hp3 c hRF hRq hH3 hRH hMs hHM hMH htM hM4 hqπ
        (hR'.map M.subtype) hKM hMKH x.2 hxG hxK
      intro y hy
      exact Subtype.ext (key y ⟨y, hy, rfl⟩)
    ·
      have hR'1 : R' = ⊥ := by
        obtain ⟨k, hk⟩ := hR'.exists_card_eq
        rcases k with _ | k
        · rw [pow_zero] at hk
          exact Subgroup.card_eq_one.mp hk
        · exfalso
          have hqM : q ∣ Nat.card M' := by
            rw [← hMcard]
            have := Subgroup.card_dvd_of_le (le_top : R' ≤ ⊤)
            rw [Subgroup.card_top, hk] at this
            exact (dvd_pow_self q (by omega)).trans this
          rcases hM'.p_in_pi_of_p_dvd_card ⟨q, hq⟩ hqM with h1 | h1 | h1
          · exact hq2 h1
          · exact hq3 h1
          · exact hqπ h1
      intro y hy
      rw [hR'1, Subgroup.mem_bot] at hy
      rw [hy, mul_one, one_mul]
  obtain ⟨SM⟩ : Nonempty (Sylow 3 M) := inferInstance
  have hSM := sylow_le_pCore_of_centralize_normal hMs hcomm SM
  have hHcard : Nat.card H = 3 ^ (Nat.card N).factorization 3 := by
    apply le_antisymm
    · obtain ⟨SN, hSN⟩ := (hH3.comap_subtype (K := N)).exists_le_sylow
      have := Subgroup.card_le_of_le hSN
      rwa [SN.card_eq_multiplicity, ← Subgroup.card_map_of_injective N.subtype_injective,
        Subgroup.map_comap_eq_self (by rw [Subgroup.range_subtype]; exact Subgroup.le_normalizer)]
        at this
    · have h1 := Subgroup.card_le_of_le hSM
      rw [SM.card_eq_multiplicity, hMcard, hfac3, ← Subgroup.card_map_of_injective M.subtype_injective,
        ← hOdef, hOH] at h1
      exact h1
  obtain ⟨P, hP⟩ := exists_sylow_eq_of_maximal hH3 fun Q hQ3 hHQ hQN => by
    refine (Subgroup.eq_of_le_of_card_ge hHQ ?_).symm
    rw [hHcard]
    obtain ⟨SN, hSN⟩ := (hQ3.comap_subtype (K := N)).exists_le_sylow
    have := Subgroup.card_le_of_le hSN
    rwa [SN.card_eq_multiplicity, ← Subgroup.card_map_of_injective N.subtype_injective,
      Subgroup.map_comap_eq_self (by rw [Subgroup.range_subtype]; exact hQN)] at this
  refine ⟨P, ?_, ?_, R, ?_, hRF, hRq⟩
  · rw [hP]
    exact le_sup_left.trans hTH
  · rw [hP]
    exact hTH (Subgroup.mem_sup_right (Subgroup.mem_zpowers h.t))
  · rw [hP]
    exact hRH

end JTHyp

end CFSG.Walter.JT
