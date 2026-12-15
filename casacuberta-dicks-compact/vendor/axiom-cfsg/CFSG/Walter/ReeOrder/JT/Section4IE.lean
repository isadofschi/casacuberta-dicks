/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section4IE.lean`.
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
public import CFSG.FeitThompson.OddOrderTheorem
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.SolvableHallNodes
public import CFSG.LocalAnalysis.SignalizerFunctor.HallExistence
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_2_a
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Conjugacy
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourOfCommutingInvolutions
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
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
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Cited
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4D
public import CFSG.Walter.ReeOrder.JT.Section4F
public import CFSG.Walter.ReeOrder.JT.Section4H
public import CFSG.Walter.ReeOrder.JT.Section4I
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section4IB
public import CFSG.Walter.ReeOrder.JT.Section4IC
public import CFSG.Walter.ReeOrder.JT.Section4ID
public import CFSG.Walter.ReeOrder.JT.Section7T
public import CFSG.Walter.ReeOrder.JT.Section7Z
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

omit [Finite X] in
theorem eq_one_of_mul_self_of_odd {y : X} (hy : y * y = 1) (hodd : Odd (orderOf y)) : y = 1 := by
  have h2 : orderOf y ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact hy)
  rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h | h
  · exact orderOf_eq_one_iff.mp h
  · rw [h] at hodd
    exact absurd hodd (by decide)

omit [Finite X] in
theorem conj_commute {x a μ : X} (hxμ : x * μ = μ * x) (haμ : a * μ = μ * a) :
    x⁻¹ * a * x * μ = μ * (x⁻¹ * a * x) :=
  (((Commute.inv_left (hxμ : Commute x μ)).mul_left (haμ : Commute a μ)).mul_left hxμ).eq

theorem exists_conj_le_of_isPiSubgroup {M R U : Subgroup X} (hsolv : Group.IsSolvable M)
    {π : Set Nat.Primes} (hR : IsHallSubgroup π (R.subgroupOf M)) (hUM : U ≤ M)
    (hU : IsPiSubgroup π U) : ∃ g ∈ M, ∀ u ∈ U, g⁻¹ * u * g ∈ R := by
  have hU' : IsPiSubgroup π (U.subgroupOf M) := fun r hr =>
    hU r (by rwa [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hUM).toEquiv] at hr)
  obtain ⟨H, hH, hUH⟩ := SolvableHall.solvable_hall_containment hsolv π _ hU'
  obtain ⟨g, hg⟩ := exists_conj_eq_of_isHallSubgroup_of_solvable hsolv hR hH
  refine ⟨g, g.2, fun u hu => ?_⟩
  have hmem : (⟨u, hUM hu⟩ : M) ∈ H := hUH (by rw [Subgroup.mem_subgroupOf]; exact hu)
  rw [hg] at hmem
  obtain ⟨r, hr, hru⟩ := hmem
  have hr' : (r : X) ∈ R := hr
  have hru' : (g : X) * r * (g : X)⁻¹ = u := by
    have := congrArg Subtype.val hru
    simpa [MulAut.conj_apply] using this
  rw [← hru']
  simpa [mul_assoc] using hr'

end General

namespace Setup

variable {h : JTHyp G} (s : Setup h) (hp : h.p ≠ 2) (hS : SuzukiFourGroupTheorem)
include hp hS

theorem conj_mem_normalizer_Q
    {K : Subgroup G} {x : G} (hKQ : ∀ k ∈ K, x⁻¹ * k * x ∈ s.Q)
    (hK1 : K ≠ ⊥) {y : G} (hy : y ∈ Subgroup.normalizer (K : Set G)) :
    x⁻¹ * y * x ∈ Subgroup.normalizer (s.Q : Set G) := by
  set K' := K.map (MulAut.conj x⁻¹).toMonoidHom with hK'def
  have hK'Q : K' ≤ s.Q := by
    rintro _ ⟨k, hk, rfl⟩
    have := hKQ k hk
    simpa [MulAut.conj_apply] using this
  have hK'1 : K' ≠ ⊥ := by
    rw [Ne, hK'def, Subgroup.map_eq_bot_iff_of_injective _ (MulAut.conj x⁻¹).injective]
    exact hK1
  rw [← s.lemma_4_3 hp hS hK'Q hK'1]
  refine mem_normalizer_of_conj_mem fun z hz => ?_
  obtain ⟨k, hk, rfl⟩ := hz
  have hyk : y * k * y⁻¹ ∈ K := (Subgroup.mem_normalizer_iff.mp hy k).mp hk
  refine ⟨y * k * y⁻¹, hyk, ?_⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv]
  group

variable (h3Q : ¬ 3 ∣ Nat.card s.Q)
include h3Q

theorem mem_zpowers_of_commute
    {μ : G} (hμ : μ ∈ Subgroup.normalizer (s.Q : Set G))
    (hμ3 : orderOf μ = 3) {y : G} (hyN : y ∈ Subgroup.normalizer (s.Q : Set G))
    (hyμ : y * μ = μ * y) (hyodd : Odd (orderOf y))
    (hyQ : Nat.Coprime (orderOf y) (Nat.card s.Q)) : y ∈ Subgroup.zpowers μ := by
  classical
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hn0 : orderOf y ≠ 0 := (orderOf_pos y).ne'
  obtain ⟨a, b, hb, hab⟩ := Nat.exists_eq_pow_mul_and_not_dvd hn0 3 (by norm_num)
  have hb1 : b = 1 := by
    have hyo : orderOf (y ^ 3 ^ a) = b := by
      rw [orderOf_pow_of_dvd (pow_ne_zero _ (by norm_num)) ⟨b, hab⟩, hab]
      exact Nat.mul_div_cancel_left _ (pow_pos (by norm_num) a)
    have hodd : Odd b := Odd.of_dvd_nat hyodd ⟨3 ^ a, by rw [hab, mul_comm]⟩
    have h6 : Nat.Coprime b 6 := by
      rw [show (6 : ℕ) = 2 * 3 by norm_num]
      exact Nat.Coprime.mul_right (Nat.Coprime.symm (Nat.coprime_two_left.mpr hodd))
        (Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hb))
    have hmem := s.mem_Q_of_commute hp hS h3Q hμ hμ3 (Subgroup.pow_mem _ hyN _)
      (((Commute.pow_left (hyμ : Commute y μ) _)).eq) (hyo ▸ h6)
    have h1 : b ∣ Nat.card s.Q := hyo ▸ Subgroup.orderOf_dvd_natCard _ hmem
    have h2 : b ∣ orderOf y := ⟨3 ^ a, by rw [hab, mul_comm]⟩
    exact Nat.eq_one_of_dvd_coprimes hyQ h2 h1
  rw [hb1, mul_one] at hab
  have hN : Subgroup.zpowers y ≤ Subgroup.normalizer (Subgroup.zpowers μ : Set G) :=
    (Subgroup.zpowers_le).mpr (mem_normalizer_zpowers_of_commute hyμ)
  have hP : IsPGroup 3 (Subgroup.zpowers y ⊔ Subgroup.zpowers μ : Subgroup G) := by
    have h3a : IsPGroup 3 (Subgroup.zpowers y) :=
      IsPGroup.of_card (by rw [Nat.card_zpowers, hab])
    have h3μ : IsPGroup 3 (Subgroup.zpowers μ) :=
      IsPGroup.of_card (by rw [Nat.card_zpowers, hμ3, pow_one] :
        Nat.card (Subgroup.zpowers μ) = 3 ^ 1)
    exact h3a.to_sup_of_normal_right' h3μ hN
  have hPN : Subgroup.zpowers y ⊔ Subgroup.zpowers μ ≤ Subgroup.normalizer (s.Q : Set G) :=
    sup_le ((Subgroup.zpowers_le).mpr hyN) ((Subgroup.zpowers_le).mpr hμ)
  have hle : Nat.card (Subgroup.zpowers y ⊔ Subgroup.zpowers μ : Subgroup G) ≤ 3 := by
    obtain ⟨k, hk⟩ := hP.exists_card_eq
    have hdvd := Subgroup.card_dvd_of_le hPN
    rw [hk] at hdvd ⊢
    have hk1 : k ≤ 1 := by
      by_contra hk1
      exact s.not_nine_dvd_card_normalizer_Q hp hS h3Q
        ((show (9 : ℕ) = 3 ^ 2 by norm_num) ▸ (pow_dvd_pow 3 (by omega : 2 ≤ k)).trans hdvd)
    interval_cases k <;> norm_num
  have heq : Subgroup.zpowers y ⊔ Subgroup.zpowers μ = Subgroup.zpowers μ :=
    (Subgroup.eq_of_le_of_card_ge le_sup_right (by
      rw [Nat.card_zpowers, hμ3]; exact hle)).symm
  exact heq ▸ Subgroup.mem_sup_left (Subgroup.mem_zpowers _)

theorem mem_zpowers_of_conj
    {μ : G} (hμ : μ ∈ Subgroup.normalizer (s.Q : Set G))
    (hμ3 : orderOf μ = 3) {K : Subgroup G} {x : G} (hKQ : ∀ k ∈ K, x⁻¹ * k * x ∈ s.Q)
    (hK1 : K ≠ ⊥) (hxμ : x * μ = μ * x) {y : G} (hy : y ∈ Subgroup.normalizer (K : Set G))
    (hyμ : y * μ = μ * y) (hyodd : Odd (orderOf y))
    (hyQ : Nat.Coprime (orderOf y) (Nat.card s.Q)) : y ∈ Subgroup.zpowers μ := by
  have ho : orderOf (x⁻¹ * y * x) = orderOf y := by
    rw [show x⁻¹ * y * x = x⁻¹ * y * x⁻¹⁻¹ by rw [inv_inv], ← MulAut.conj_apply,
      MulEquiv.orderOf_eq]
  have hmem := s.mem_zpowers_of_commute hp hS h3Q hμ hμ3
    (s.conj_mem_normalizer_Q hp hS hKQ hK1 hy) (conj_commute hxμ hyμ) (ho ▸ hyodd) (ho ▸ hyQ)
  obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp hmem
  have hxj : x * μ ^ j * x⁻¹ = μ ^ j := by
    rw [((Commute.zpow_right (hxμ : Commute x μ) j)).eq, mul_inv_cancel_right]
  refine Subgroup.mem_zpowers_iff.mpr ⟨j, ?_⟩
  rw [← hxj, hj]
  group

theorem commute_of_conj
    {μ : G} (hμ : μ ∈ Subgroup.normalizer (s.Q : Set G))
    (hμ3 : orderOf μ = 3) {K : Subgroup G} {x : G} (hKQ : ∀ k ∈ K, x⁻¹ * k * x ∈ s.Q)
    (hK1 : K ≠ ⊥) (hxμ : x * μ = μ * x) {y : G} (hy : y ∈ Subgroup.normalizer (K : Set G))
    (hyμ : y * μ = μ * y) (hyodd : Odd (orderOf y)) :
    ∀ z ∈ K, z * μ = μ * z → y * z = z * y := by
  intro z hz hzμ
  have ho : orderOf (x⁻¹ * y * x) = orderOf y := by
    rw [show x⁻¹ * y * x = x⁻¹ * y * x⁻¹⁻¹ by rw [inv_inv], ← MulAut.conj_apply,
      MulEquiv.orderOf_eq]
  have h := s.commute_of_mem_normalizer_Q hp hS h3Q hμ hμ3
    (s.conj_mem_normalizer_Q hp hS hKQ hK1 hy) (conj_commute hxμ hyμ) (ho ▸ hyodd)
    (x⁻¹ * z * x) (hKQ z hz) (conj_commute hxμ hzμ)
  calc y * z = x * ((x⁻¹ * y * x) * (x⁻¹ * z * x)) * x⁻¹ := by group
    _ = x * ((x⁻¹ * z * x) * (x⁻¹ * y * x)) * x⁻¹ := by rw [h]
    _ = z * y := by group

end Setup

namespace L46Data

variable {h : JTHyp G} {c : Config h} (D : L46Data c)

theorem commute_μ {y : G} (hy : y ∈ D.M) : y * c.μ = c.μ * y := by
  classical
  have hyodd : Odd (orderOf y) := Odd.of_dvd_nat D.odd (Subgroup.orderOf_dvd_natCard _ hy)
  exact commute_of_orderOf_three_of_odd c.orderOf_μ hyodd
    ((Subgroup.mem_normalizer_iff.mp (D.M_le hy) c.μ).mp (Subgroup.mem_zpowers _))

theorem t₁_mem_normalizer : c.t₁ ∈ Subgroup.normalizer (D.M : Set G) :=
  D.normal _ (mem_normalizer_zpowers_of_commute c.comm.symm)

theorem t₂_mem_normalizer_zpowers :
    D.t₂ ∈ Subgroup.normalizer (Subgroup.zpowers c.μ : Set G) := by
  have ht₂μ : D.t₂ * c.μ * D.t₂⁻¹ = c.μ⁻¹ := D.inv_L c.μ D.μ_mem_L
  refine mem_normalizer_of_conj_mem fun z hz => ?_
  obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
  rw [← conj_zpow, ht₂μ, inv_zpow']
  exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) _

theorem t₂_mem_normalizer : D.t₂ ∈ Subgroup.normalizer (D.M : Set G) :=
  D.normal _ D.t₂_mem_normalizer_zpowers

theorem orderOf_dvd_m {y : G} (hy : y ∈ D.L) : orderOf y ∣ c.toSetup.m := by
  rw [← D.card_L]
  exact Subgroup.orderOf_dvd_natCard _ hy

theorem inv_props {σ : G} (hσ : σ = D.t₂ ∨ σ = c.t₁ * D.t₂) :
    σ * σ = 1 ∧ σ * c.t₁ = c.t₁ * σ ∧ σ ≠ 1 ∧ σ ≠ c.t₁ ∧
      (∀ y ∈ D.L, σ * y * σ⁻¹ = y⁻¹) ∧ σ ∈ Subgroup.normalizer (D.M : Set G) := by
  have ht₁t₁ : c.t₁ * c.t₁ = 1 := by rw [← pow_two, ← c.orderOf_t₁, pow_orderOf_eq_one]
  have ht₂t₂ : D.t₂ * D.t₂ = 1 := by rw [← pow_two, ← D.orderOf_t₂, pow_orderOf_eq_one]
  have ht₂1 : D.t₂ ≠ 1 := by
    intro h0
    have := D.orderOf_t₂
    rw [h0, orderOf_one] at this
    omega
  rcases hσ with rfl | rfl
  · exact ⟨ht₂t₂, D.comm, ht₂1, D.ne, D.inv_L, D.t₂_mem_normalizer⟩
  · refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · calc c.t₁ * D.t₂ * (c.t₁ * D.t₂) = c.t₁ * (D.t₂ * c.t₁) * D.t₂ := by group
        _ = c.t₁ * (c.t₁ * D.t₂) * D.t₂ := by rw [D.comm]
        _ = (c.t₁ * c.t₁) * (D.t₂ * D.t₂) := by group
        _ = 1 := by rw [ht₁t₁, ht₂t₂, one_mul]
    · calc c.t₁ * D.t₂ * c.t₁ = c.t₁ * (D.t₂ * c.t₁) := by group
        _ = c.t₁ * (c.t₁ * D.t₂) := by rw [D.comm]
    · intro h0
      apply D.ne
      calc D.t₂ = c.t₁⁻¹ * (c.t₁ * D.t₂) := by group
        _ = c.t₁ := by rw [h0, mul_one, inv_eq_of_mul_eq_one_right ht₁t₁]
    · intro h0
      apply ht₂1
      calc D.t₂ = c.t₁⁻¹ * (c.t₁ * D.t₂) := by group
        _ = 1 := by rw [h0, inv_mul_cancel]
    · intro y hy
      have hyt : y * c.t₁ = c.t₁ * y := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (D.L_le hy)
      calc c.t₁ * D.t₂ * y * (c.t₁ * D.t₂)⁻¹ = c.t₁ * (D.t₂ * y * D.t₂⁻¹) * c.t₁⁻¹ := by group
        _ = c.t₁ * y⁻¹ * c.t₁⁻¹ := by rw [D.inv_L y hy]
        _ = y⁻¹ := by
          rw [← (Commute.inv_left (hyt : Commute y c.t₁)).eq, mul_inv_cancel_right]
    · exact Subgroup.mul_mem _ D.t₁_mem_normalizer D.t₂_mem_normalizer

theorem eq_one_of_commute {σ : G} (hσ : σ = D.t₂ ∨ σ = c.t₁ * D.t₂) {y : G} (hy : y ∈ D.M)
    (h1 : y * c.t₁ = c.t₁ * y) (h2 : y * σ = σ * y) : y = 1 := by
  have hyL := D.inf_t₁ y hy h1
  have h2' : y * D.t₂ = D.t₂ * y := by
    rcases hσ with rfl | rfl
    · exact h2
    · have : D.t₂ = c.t₁⁻¹ * (c.t₁ * D.t₂) := by group
      rw [this]
      exact ((Commute.inv_right (h1 : Commute y c.t₁)).mul_right (h2 : Commute y _)).eq
  have hinv := D.inv_L y hyL
  rw [← h2', mul_inv_cancel_right] at hinv
  have hyy : y * y = 1 := by
    calc y * y = y * y⁻¹ := by rw [← hinv]
      _ = 1 := mul_inv_cancel y
  exact eq_one_of_mul_self_of_odd hyy
    (Odd.of_dvd_nat D.odd (Subgroup.orderOf_dvd_natCard _ hy))

variable (hp : h.p ≠ 2)
include hp

theorem L_le_M : D.L ≤ D.M := by
  have := D.L_cyclic
  intro y hy
  have hyμ : y * c.μ = c.μ * y :=
    congrArg Subtype.val ((IsCyclic.commGroup (α := D.L)).mul_comm ⟨y, hy⟩ ⟨c.μ, D.μ_mem_L⟩)
  have hyodd : Odd (orderOf y) := Odd.of_dvd_nat (by rw [D.card_L]; exact c.toSetup.odd_m hp)
    (Subgroup.orderOf_dvd_natCard _ hy)
  exact D.mem y (mem_normalizer_zpowers_of_commute hyμ) hyodd

variable (hS : SuzukiFourGroupTheorem) (h3Q : ¬ 3 ∣ Nat.card c.Q)
include hS h3Q

theorem exists_R
    {x₀ : G} (hx₀Q : x₀ ∈ c.Q) (hx₀μ : c.μ * x₀ = x₀ * c.μ) (hx₀1 : x₀ ≠ 1) :
    ∃ R : Subgroup G, R ≤ D.M ∧ c.t₁ ∈ Subgroup.normalizer (R : Set G) ∧
      D.t₂ ∈ Subgroup.normalizer (R : Set G) ∧ R ≠ ⊥ ∧
      (∀ r : ℕ, r.Prime → r ∣ Nat.card R → r ∣ Nat.card c.Q) ∧
      ∀ U : Subgroup G, U ≤ D.M → (∀ r : ℕ, r.Prime → r ∣ Nat.card U → r ∣ Nat.card c.Q) →
        ∃ y ∈ D.M, ∀ u ∈ U, y⁻¹ * u * y ∈ c.Q := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hsolv : Group.IsSolvable D.M := CFSG.FeitThompson.isSolvable_of_odd_natCard _ D.odd
  have ht₁t₁ : c.t₁ * c.t₁ = 1 := by rw [← pow_two, ← c.orderOf_t₁, pow_orderOf_eq_one]
  have ht₂t₂ : D.t₂ * D.t₂ = 1 := by rw [← pow_two, ← D.orderOf_t₂, pow_orderOf_eq_one]
  have ht₁1 : c.t₁ ≠ 1 := by
    intro h0
    have := c.orderOf_t₁
    rw [h0, orderOf_one] at this
    omega
  have ht₂1 : D.t₂ ≠ 1 := by
    intro h0
    have := D.orderOf_t₂
    rw [h0, orderOf_one] at this
    omega
  have hct : Commute c.t₁ D.t₂ := D.comm.symm
  set V := GorensteinWalter.kleinFourOfCommutingInvolutions c.t₁ D.t₂ ht₁t₁ ht₂t₂ hct with hVdef
  have hV : IsKleinFour V := GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions
    _ _ _ _ ht₁1 ht₂1 (Ne.symm D.ne) hct
  have hmemV : ∀ y, y ∈ V ↔ y = c.t₁ * D.t₂ ∨ y = c.t₁ ∨ y = D.t₂ ∨ y = 1 := fun y => Iff.rfl
  have ht₁V : c.t₁ ∈ V := (hmemV _).mpr (Or.inr (Or.inl rfl))
  have ht₂V : D.t₂ ∈ V := (hmemV _).mpr (Or.inr (Or.inr (Or.inl rfl)))
  have hVM : V ≤ Subgroup.normalizer (D.M : Set G) := fun y hy => by
    rcases (hmemV y).mp hy with rfl | rfl | rfl | rfl
    · exact Subgroup.mul_mem _ D.t₁_mem_normalizer D.t₂_mem_normalizer
    · exact D.t₁_mem_normalizer
    · exact D.t₂_mem_normalizer
    · exact Subgroup.one_mem _
  have hV2 : IsPGroup 2 V := IsPGroup.of_card (n := 2) (hV.card_four.trans (by norm_num))
  have h2M : ¬ 2 ∣ Nat.card D.M := fun h2 =>
    (Nat.not_even_iff_odd.mpr D.odd) (even_iff_two_dvd.mpr h2)
  set π : Set Nat.Primes := {r | (r : ℕ) ∣ Nat.card c.Q} with hπdef
  let := conjAct V D.M hVM
  obtain ⟨P, hPhall, hPinv, -⟩ := SolvableHall.coprime_invariant_hall_containment hV2 h2M hsolv
    π ⊥ (fun r hr => by
      rw [Subgroup.card_bot] at hr
      exact absurd (Nat.le_of_dvd one_pos hr) (not_le.mpr r.2.one_lt))
    (fun _ _ hx => by rw [Subgroup.mem_bot] at hx ⊢; rw [hx, smul_one])
  set R := P.map D.M.subtype with hRdef
  have hRM : R ≤ D.M := Subgroup.map_subtype_le _
  have hRcard : Nat.card R = Nat.card P := Subgroup.card_map_of_injective D.M.subtype_injective
  have hRsub : R.subgroupOf D.M = P :=
    Subgroup.comap_map_eq_self_of_injective D.M.subtype_injective P
  have hRhall : IsHallSubgroup π (R.subgroupOf D.M) := hRsub ▸ hPhall
  have hRπ : ∀ r : ℕ, r.Prime → r ∣ Nat.card R → r ∣ Nat.card c.Q := fun r hr hrR =>
    hPhall.p_in_pi_of_p_dvd_card ⟨r, hr⟩ (by rwa [hRcard] at hrR)
  have hinvR : ∀ v ∈ V, v ∈ Subgroup.normalizer (R : Set G) := by
    intro v hv
    refine mem_normalizer_of_conj_mem fun y hy => ?_
    obtain ⟨z, hz, rfl⟩ := hy
    exact ⟨(⟨v, hv⟩ : V) • z, hPinv ⟨v, hv⟩ z hz, rfl⟩
  have ht₁R := hinvR _ ht₁V
  have ht₂R := hinvR _ ht₂V
  set Qt := c.Q ⊓ Subgroup.centralizer ({c.μ} : Set G) with hQtdef
  have hQtM : Qt ≤ D.M := by
    intro y hy
    have hyμ : y * c.μ = c.μ * y := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2
    have hyodd : Odd (orderOf y) := Odd.of_dvd_nat (c.toSetup.odd_card_Q hp)
      (Subgroup.orderOf_dvd_natCard _ hy.1)
    exact D.mem y (mem_normalizer_zpowers_of_commute hyμ) hyodd
  have hQtπ : IsPiSubgroup π Qt := fun r hr => hr.trans (Subgroup.card_dvd_of_le inf_le_left)
  have hx₀Qt : x₀ ∈ Qt := ⟨hx₀Q, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hx₀μ.symm⟩
  have hQt1 : Qt ≠ ⊥ := fun h0 => hx₀1 (by rw [h0] at hx₀Qt; exact Subgroup.mem_bot.mp hx₀Qt)
  have hRfix : ∀ y ∈ R, c.t₁ * y * c.t₁⁻¹ = y → y = 1 := by
    intro y hy hyt
    have hyt' : y * c.t₁ = c.t₁ * y := by
      calc y * c.t₁ = c.t₁ * y * c.t₁⁻¹ * c.t₁ := by rw [hyt]
        _ = c.t₁ * y := by group
    have h1 : orderOf y ∣ c.toSetup.m := D.orderOf_dvd_m (D.inf_t₁ y (hRM hy) hyt')
    have h2 : Nat.Coprime (orderOf y) c.toSetup.m := by
      refine Nat.coprime_of_dvd fun r hr hry hrm => ?_
      have hrQ := hRπ r hr (hry.trans (Subgroup.orderOf_dvd_natCard _ hy))
      exact hr.one_lt.ne' (Nat.eq_one_of_dvd_coprimes (c.toSetup.coprime_m_card_Q hp) hrm hrQ)
    exact orderOf_eq_one_iff.mp (Nat.Coprime.eq_one_of_dvd h2 h1)
  have hRc := commute_of_fpf_involution ht₁t₁ ht₁R hRfix
  obtain ⟨g, hgM, hg⟩ := exists_conj_le_of_isPiSubgroup hsolv hRhall hQtM hQtπ
  have hμN : c.μ ∈ Subgroup.normalizer (c.Q : Set G) :=
    c.toSetup.normalizer_T_le_normalizer_Q hp c.μ_mem_NT
  have hcop6 : Nat.Coprime (Nat.card c.Q) 6 := by
    rw [show (6 : ℕ) = 2 * 3 by norm_num]
    exact Nat.Coprime.mul_right (Nat.Coprime.symm (Nat.coprime_two_left.mpr
      (c.toSetup.odd_card_Q hp)))
      (Nat.Coprime.symm ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr h3Q))
  have hRQ : ∀ y ∈ R, g * y * g⁻¹ ∈ c.Q := by
    intro y hy
    have hyM : g * y * g⁻¹ ∈ D.M := D.M.mul_mem (D.M.mul_mem hgM (hRM hy)) (D.M.inv_mem hgM)
    have hyN : g * y * g⁻¹ ∈ Subgroup.normalizer (Qt : Set G) := by
      refine mem_normalizer_of_conj_mem fun u hu => ?_
      have hcomm : y * (g⁻¹ * u * g) = (g⁻¹ * u * g) * y := hRc y hy _ (hg u hu)
      have : g * y * g⁻¹ * u * (g * y * g⁻¹)⁻¹ = u := by
        calc g * y * g⁻¹ * u * (g * y * g⁻¹)⁻¹ = g * (y * (g⁻¹ * u * g)) * y⁻¹ * g⁻¹ := by
              group
          _ = g * ((g⁻¹ * u * g) * y) * y⁻¹ * g⁻¹ := by rw [hcomm]
          _ = u := by group
      rw [this]
      exact hu
    rw [c.toSetup.lemma_4_3 hp hS inf_le_left hQt1] at hyN
    have ho : orderOf (g * y * g⁻¹) = orderOf y := by
      rw [← MulAut.conj_apply, MulEquiv.orderOf_eq]
    have h6 : Nat.Coprime (orderOf (g * y * g⁻¹)) 6 := by
      rw [ho]
      refine Nat.coprime_of_dvd fun r hr hry hr6 => ?_
      have hrQ := hRπ r hr (hry.trans (Subgroup.orderOf_dvd_natCard _ hy))
      exact hr.one_lt.ne' (Nat.eq_one_of_dvd_coprimes hcop6 hrQ hr6)
    exact c.toSetup.mem_Q_of_commute hp hS h3Q hμN c.orderOf_μ hyN (D.commute_μ hyM) h6
  refine ⟨R, hRM, ht₁R, ht₂R, ?_, hRπ, ?_⟩
  · intro h0
    apply hx₀1
    have := hg x₀ hx₀Qt
    rw [h0, Subgroup.mem_bot] at this
    calc x₀ = g * (g⁻¹ * x₀ * g) * g⁻¹ := by group
      _ = 1 := by rw [this]; group
  · intro U hUM hUπ
    obtain ⟨g', hg'M, hg'⟩ :=
      exists_conj_le_of_isPiSubgroup hsolv hRhall hUM (fun r hr => hUπ r r.2 hr)
    refine ⟨g' * g⁻¹, D.M.mul_mem hg'M (D.M.inv_mem hgM), fun u hu => ?_⟩
    rw [show (g' * g⁻¹)⁻¹ * u * (g' * g⁻¹) = g * (g'⁻¹ * u * g') * g⁻¹ by group]
    exact hRQ _ (hg' u hu)

theorem exists_M₁
    (hconj : ∀ U : Subgroup G, U ≤ D.M →
      (∀ r : ℕ, r.Prime → r ∣ Nat.card U → r ∣ Nat.card c.Q) →
      ∃ y ∈ D.M, ∀ u ∈ U, y⁻¹ * u * y ∈ c.Q) :
    ∃ M₁ : Subgroup G, M₁ ≤ D.M ∧ (∀ x ∈ M₁, Nat.Coprime (orderOf x) (Nat.card c.Q)) ∧
      (∀ x ∈ D.M, Nat.Coprime (orderOf x) (Nat.card c.Q) → x ∈ M₁) ∧
      ∀ g ∈ Subgroup.normalizer (D.M : Set G), g ∈ Subgroup.normalizer (M₁ : Set G) := by
  classical
  have hμN : c.μ ∈ Subgroup.normalizer (c.Q : Set G) :=
    c.toSetup.normalizer_T_le_normalizer_Q hp c.μ_mem_NT
  refine exists_hall_complement fun r hr hrQ => ?_
  have hr' : Fact r.Prime := ⟨hr⟩
  obtain ⟨S⟩ : Nonempty (Sylow r D.M) := inferInstance
  refine ⟨hr', S, fun z hz => ?_⟩
  set SG := (S : Subgroup D.M).map D.M.subtype with hSGdef
  have hSGM : SG ≤ D.M := Subgroup.map_subtype_le _
  have hSGπ : ∀ r' : ℕ, r'.Prime → r' ∣ Nat.card SG → r' ∣ Nat.card c.Q := by
    intro r' hr'' hr'S
    have hSp : IsPGroup r SG := S.isPGroup.map _
    obtain ⟨k, hk⟩ := hSp.exists_card_eq
    rw [hk] at hr'S
    have := (Nat.prime_dvd_prime_iff_eq hr'' hr).mp (hr''.dvd_of_dvd_pow hr'S)
    rw [this]
    exact hrQ
  obtain ⟨y, hyM, hy⟩ := hconj SG hSGM hSGπ
  rw [Subgroup.mem_centralizer_iff]
  intro w hw
  by_cases hS1 : SG = ⊥
  · have : (w : G) ∈ SG := ⟨w, hw, rfl⟩
    rw [hS1, Subgroup.mem_bot] at this
    have hw1 : w = 1 := Subtype.ext this
    rw [hw1, one_mul, mul_one]
  · have hzN : (z : G) ∈ Subgroup.normalizer (SG : Set G) :=
      Subgroup.le_normalizer_map _ ⟨z, hz, rfl⟩
    have hzodd : Odd (orderOf (z : G)) :=
      Odd.of_dvd_nat D.odd (Subgroup.orderOf_dvd_natCard _ z.2)
    have h := c.toSetup.commute_of_conj hp hS h3Q hμN c.orderOf_μ hy hS1 (D.commute_μ hyM)
      hzN (D.commute_μ z.2) hzodd (w : G) ⟨w, hw, rfl⟩ (D.commute_μ w.2)
    exact Subtype.ext h.symm

end L46Data

end CFSG.Walter.JT
