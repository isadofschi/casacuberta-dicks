/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/ForbiddenConfigurationReflectionInvertedEqU.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionHelpers
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunctionProduct
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassSumFormula
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Congruence
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.DihedralStructure
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Hyp12OfHyp11
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Lemma19
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section1
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Coherence
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma22
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma24
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section2.Lemma25Core
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma33
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma34
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Lemma36
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Remark31
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section3.Theorem32
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumEvenParity
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.ClassSumOddParity
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma41
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Lemma42
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.NuHatOrbit
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Section4.Theorem43
import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.TheoremC
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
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
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection11.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection12.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_14
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_16
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_18
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_19
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_Common
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_14
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_16
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Field
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Quotient
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_SourceData
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_CalT
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Correction
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Delta
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_Conclusion
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_c
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_a
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.MinimalCounterexample
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Infra
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.PreambleHSU
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.PreambleInvolutions
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Reflection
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
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.Module.Defs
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
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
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
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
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
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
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
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.TypeStar
import all CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs


namespace CFSG
end CFSG
open CFSG

open scoped Pointwise

namespace CFSG.GorensteinWalter

noncomputable section

universe u

private lemma eq_sup_zpowers_of_index_two_probe
    {G : Type u} [Group G] [Finite G]
    {H K : Subgroup G} (hK : K ≤ H) {x : G}
    (hxH : x ∈ H) (hxK : x ∉ K) (hindex : (K.subgroupOf H).index = 2) :
    H = K ⊔ Subgroup.zpowers x := by
  classical
  let Q := ↥H ⧸ (K.subgroupOf H)
  have hQcard : Nat.card Q = 2 := hindex
  let q1 : Q := QuotientGroup.mk (s := K.subgroupOf H) (1 : ↥H)
  let q2 : Q := QuotientGroup.mk (s := K.subgroupOf H) (⟨x, hxH⟩ : ↥H)
  have hq1q2 : q1 ≠ q2 := by
    intro h
    exact hxK (by
      simpa [Subgroup.mem_subgroupOf, Subgroup.coe_mul, Subgroup.coe_inv]
        using (QuotientGroup.eq.mp h))
  have hall : ∀ z : Q, z = q1 ∨ z = q2 := by
    intro z
    by_cases hz : z = q1
    · exact Or.inl hz
    · rcases (Nat.card_eq_two_iff' q1).mp hQcard with ⟨y0, _hy0ne, hy0uniq⟩
      exact Or.inr ((hy0uniq z hz).trans (hy0uniq q2 (Ne.symm hq1q2)).symm)
  refine le_antisymm ?_ ?_
  · intro y hy
    by_cases hyq : QuotientGroup.mk (s := K.subgroupOf H) (⟨y, hy⟩ : ↥H) = q1
    · exact _root_.IsConcreteLE.le_iff.mp le_sup_left (by
        simpa [inv_inv] using (K.inv_mem (by
          simpa [Subgroup.mem_subgroupOf, Subgroup.coe_mul, Subgroup.coe_inv]
            using (QuotientGroup.eq.mp hyq))))
    · have hyq2 : QuotientGroup.mk (s := K.subgroupOf H) (⟨y, hy⟩ : ↥H) = q2 :=
        (hall (QuotientGroup.mk (s := K.subgroupOf H) (⟨y, hy⟩ : ↥H))).resolve_left hyq
      have hmem : y⁻¹ * x ∈ K := by
        simpa [Subgroup.mem_subgroupOf, Subgroup.coe_mul, Subgroup.coe_inv]
          using (QuotientGroup.eq.mp hyq2)
      have hxEq : x * (y⁻¹ * x)⁻¹ = y := by group
      rw [← hxEq]
      exact (K ⊔ Subgroup.zpowers x).mul_mem
        (_root_.IsConcreteLE.le_iff.mp le_sup_right (Subgroup.mem_zpowers x))
        (_root_.IsConcreteLE.le_iff.mp le_sup_left (K.inv_mem hmem))
  · exact sup_le hK (by
      intro z hz
      rcases (Subgroup.mem_zpowers_iff.mp hz) with ⟨k, hk⟩
      rw [← hk]
      exact H.zpow_mem hxH k)

private lemma invertedSubgroup_normal_in_H_probe
    {G : Type u} [Group G] [Finite G]
    (c : BenderGlauberman.Hyp11 G)
    {I : Subgroup G}
    (hS0cent : c.S0 ≤ Subgroup.centralizer (I : Set G))
    (hIinv : BenderGlauberman.IsInvertedBy c.t1 I)
    (hInorm : IsNormalIn I c.U)
    (_hIleU : I ≤ c.U) :
    c.H ≤ Subgroup.normalizer (I : Set G) := by
  have hUle : c.U ≤ Subgroup.normalizer (I : Set G) := by
    intro u hu
    rw [Subgroup.mem_normalizer_iff]
    intro x
    constructor
    · exact hInorm.2 u hu x
    · intro hx
      have hx' := hInorm.2 u⁻¹ (c.U.inv_mem hu) (u * x * u⁻¹) hx
      have hEq : u⁻¹ * (u * x * u⁻¹) * u = x := by group
      simpa [hEq, inv_inv] using hx'
  have hS0le : c.S0 ≤ Subgroup.normalizer (I : Set G) :=
    hS0cent.trans (Subgroup.centralizer_le_normalizer (I : Set G))
  have ht1norm : c.t1 ∈ Subgroup.normalizer (I : Set G) := by
    rw [Subgroup.mem_normalizer_iff]
    intro x
    constructor
    · intro hx
      simpa [hIinv x hx] using I.inv_mem hx
    · intro hx
      have hEq : c.t1 * (c.t1 * x * c.t1⁻¹) * c.t1⁻¹ = x := by
        have ht1sq : c.t1 * c.t1 = 1 := by
          simpa [pow_two] using c.t1_involution.2
        have ht1inv : c.t1⁻¹ = c.t1 := inv_eq_of_mul_eq_one_right ht1sq
        rw [ht1inv]
        calc
          c.t1 * (c.t1 * x * c.t1) * c.t1 =
              (c.t1 * c.t1) * x * (c.t1 * c.t1) := by group
          _ = x := by rw [ht1sq]; simp
      rw [← hEq]
      simpa [hIinv (c.t1 * x * c.t1⁻¹) hx] using I.inv_mem hx
  have hSle : (c.S : Subgroup G) ≤ Subgroup.normalizer (I : Set G) := by
    rw [eq_sup_zpowers_of_index_two_probe c.S0_le_S c.t1_mem_S
      c.t1_not_mem_S0 (BenderGlauberman.S0_index c)]
    exact sup_le hS0le (Subgroup.zpowers_le.mpr ht1norm)
  rw [← c.H_eq_US]
  exact sup_le hUle hSle

private lemma exists_conj_mem_S_of_involution_H_probe
    {G : Type u} [Group G] [Finite G]
    (c : BenderGlauberman.Hyp11 G) {y : G}
    (hyH : y ∈ c.H) (hyInv : IsInvolution y) :
    ∃ h : c.H, (h : G) * y * (h : G)⁻¹ ∈ (c.S : Subgroup G) := by
  classical
  let Y : Subgroup G := Subgroup.zpowers y
  have hYH : Y ≤ c.H := Subgroup.zpowers_le.mpr hyH
  let YH : Subgroup c.H := Y.subgroupOf c.H
  have hyord : orderOf y = 2 := orderOf_eq_prime hyInv.2 hyInv.1
  have hYp : IsPGroup 2 Y :=
    IsPGroup.of_card (n := 1) (by simp [Y, Nat.card_zpowers, hyord])
  have hYHp : IsPGroup 2 YH :=
    hYp.of_equiv (Subgroup.subgroupOfEquivOfLe hYH).symm
  obtain ⟨Q, hYHQ⟩ := IsPGroup.exists_le_sylow (G := c.H) hYHp
  let P : Sylow 2 c.H := c.S.subtype (BenderGlauberman.S_le_H c)
  obtain ⟨h, hh⟩ :=
    @MulAction.IsPretransitive.exists_smul_eq
      c.H (Sylow 2 c.H) inferInstance inferInstance Q P
  refine ⟨h, ?_⟩
  have hyYH : (⟨y, hyH⟩ : c.H) ∈ YH := Subgroup.mem_zpowers y
  have hyQ : (⟨y, hyH⟩ : c.H) ∈ Q := hYHQ hyYH
  have hyMap : (MulAut.conj h) (⟨y, hyH⟩ : c.H) ∈
      (Q : Subgroup c.H).map (MulAut.conj h).toMonoidHom :=
    Subgroup.mem_map_of_mem (MulAut.conj h).toMonoidHom hyQ
  have hh' := congrArg (fun R : Sylow 2 c.H ↦ (R : Subgroup c.H)) hh
  change (Q : Subgroup c.H).map (MulAut.conj h).toMonoidHom =
      (P : Subgroup c.H) at hh'
  rw [hh'] at hyMap
  exact hyMap

private lemma involution_centralizing_nontrivial_invertedSubgroup_eq_t_probe
    {G : Type u} [Group G] [Finite G]
    (c : BenderGlauberman.Hyp11 G)
    {I X : Subgroup G}
    (hS0cent : c.S0 ≤ Subgroup.centralizer (I : Set G))
    (hIinv : BenderGlauberman.IsInvertedBy c.t1 I)
    (hInormH : c.H ≤ Subgroup.normalizer (I : Set G))
    (hIodd : Nat.Coprime 2 (Nat.card I))
    (_hIleU : I ≤ c.U)
    (hXne : X ≠ ⊥) (hXI : X ≤ I)
    {y : G} (hyH : y ∈ c.H) (hyInv : IsInvolution y)
    (hycent : y ∈ Subgroup.centralizer (X : Set G)) :
    y = c.t := by
  classical
  obtain ⟨h, hyS⟩ := exists_conj_mem_S_of_involution_H_probe c hyH hyInv
  let y' : G := (h : G) * y * (h : G)⁻¹
  have hy'S : y' ∈ (c.S : Subgroup G) := hyS
  have hy'Inv : IsInvolution y' := by
    constructor
    · intro hy'1
      apply hyInv.1
      have : y = (h : G)⁻¹ * y' * (h : G) := by simp [y']; group
      rw [this, hy'1]
      group
    · calc
        y' ^ 2 = (h : G) * (y ^ 2) * (h : G)⁻¹ := by simp [y', pow_two]
        _ = 1 := by rw [hyInv.2]; group
  have hhcent : (h : G) ∈ Subgroup.centralizer ({c.t} : Set G) := by
    rw [← c.H_eq_centralizer]
    exact h.2
  have hcomm : c.t * (h : G) = (h : G) * c.t :=
    (Subgroup.mem_centralizer_iff.mp hhcent) c.t (by simp)
  have hconjt : (h : G) * c.t * (h : G)⁻¹ = c.t := by
    calc
      (h : G) * c.t * (h : G)⁻¹ = (c.t * (h : G)) * (h : G)⁻¹ := by rw [hcomm]
      _ = c.t := by group
  by_cases hy'S0 : y' ∈ c.S0
  · have hy'2 : (⟨y', hy'S0⟩ : c.S0) ^ 2 = 1 := by
      apply Subtype.ext
      exact hy'Inv.2
    rcases (BenderGlauberman.S0_sq_eq_one_iff c).mp hy'2 with hy'1 | hy't
    · exact False.elim (hy'Inv.1 (congrArg Subtype.val hy'1))
    · have hy't' : y' = c.t := congrArg Subtype.val hy't
      have hyback : y = (h : G)⁻¹ * y' * (h : G) := by simp [y']; group
      calc
        y = (h : G)⁻¹ * y' * (h : G) := hyback
        _ = (h : G)⁻¹ * c.t * (h : G) := by rw [hy't']
        _ = c.t := by
          calc
            (h : G)⁻¹ * c.t * (h : G) = (h : G)⁻¹ * (c.t * (h : G)) := by group
            _ = (h : G)⁻¹ * ((h : G) * c.t) := by rw [hcomm]
            _ = c.t := by group
  · let yS : c.S := ⟨y', hy'S⟩
    let t1S : c.S := ⟨c.t1, c.t1_mem_S⟩
    have hyS0' : yS ∉ c.S0.subgroupOf (c.S : Subgroup G) := by
      exact fun hy ↦ hy'S0 (Subgroup.mem_subgroupOf.mp hy)
    have ht1S0 : t1S ∉ c.S0.subgroupOf (c.S : Subgroup G) := by
      exact fun ht ↦ c.t1_not_mem_S0 (Subgroup.mem_subgroupOf.mp ht)
    have hyrS0sub : yS * t1S ∈ c.S0.subgroupOf (c.S : Subgroup G) :=
      (Subgroup.mul_mem_iff_of_index_two (BenderGlauberman.S0_index c)).2
        (by simp [hyS0', ht1S0])
    have hyrS0 : y' * c.t1 ∈ c.S0 := by
      exact Subgroup.mem_subgroupOf.mp hyrS0sub
    obtain ⟨x, hxne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hXne
    let x' : G := (h : G) * (x : G) * (h : G)⁻¹
    have hxI : (x : G) ∈ I := hXI x.2
    have hx'I : x' ∈ I := by
      exact (Subgroup.mem_normalizer_iff.mp (hInormH h.2) (x : G)).mp hxI
    have hx'ne : x' ≠ 1 := by
      intro hx'1
      apply hxne
      apply Subtype.ext
      have hxback : (x : G) = (h : G)⁻¹ * x' * (h : G) := by simp [x']; group
      rw [hxback, hx'1]
      simp
    have hy'fix : y' * x' * y'⁻¹ = x' := by
      have hycomm : (x : G) * y = y * (x : G) :=
        (Subgroup.mem_centralizer_iff.mp hycent) (x : G) x.2
      calc
        y' * x' * y'⁻¹ =
            (h : G) * (y * (x : G) * y⁻¹) * (h : G)⁻¹ := by
              simp [y', x']; group
        _ = (h : G) * (x : G) * (h : G)⁻¹ := by
          have : y * (x : G) * y⁻¹ = (x : G) := by
            rw [← hycomm]
            group
          rw [this]
        _ = x' := rfl
    have hrcent : (y' * c.t1) * x' * (y' * c.t1)⁻¹ = x' := by
      have hrmem := hS0cent hyrS0
      have hcomm : x' * (y' * c.t1) = (y' * c.t1) * x' :=
        (Subgroup.mem_centralizer_iff.mp hrmem) x' hx'I
      rw [← hcomm]
      group
    have hy'comm : y' * x' = x' * y' := by
      exact mul_inv_eq_iff_eq_mul.mp (by simpa [mul_assoc] using hy'fix)
    have hrcomm : (y' * c.t1) * x' = x' * (y' * c.t1) := by
      exact mul_inv_eq_iff_eq_mul.mp (by simpa [mul_assoc] using hrcent)
    have ht1comm : c.t1 * x' = x' * c.t1 := by
      apply mul_left_cancel (a := y')
      calc
        y' * (c.t1 * x') = (y' * c.t1) * x' := by group
        _ = x' * (y' * c.t1) := hrcomm
        _ = (x' * y') * c.t1 := by group
        _ = (y' * x') * c.t1 := by rw [hy'comm]
        _ = y' * (x' * c.t1) := by group
    have ht1fix : c.t1 * x' * c.t1⁻¹ = x' := by
      rw [ht1comm]
      group
    have hx'eqinv : x' = x'⁻¹ := ht1fix.symm.trans (hIinv x' hx'I)
    have hx'2 : x' ^ 2 = 1 := by
      rw [pow_two]
      calc
        x' * x' = x'⁻¹ * x' := congrArg (fun z : G ↦ z * x') hx'eqinv
        _ = 1 := by simp
    have hxsub2 : (⟨x', hx'I⟩ : I) ^ 2 = 1 := by
      apply Subtype.ext
      exact hx'2
    have hxsub1 := eq_one_of_sq_eq_one_of_coprime_two hIodd hxsub2
    exact False.elim (hx'ne (congrArg Subtype.val hxsub1))

private lemma card_conjClass_eq_index_probe
    {G : Type u} [Group G] [Finite G] (x : G) :
    Nat.card (ConjClasses.mk x).carrier =
      (Subgroup.centralizer ({x} : Set G)).index := by
  classical
  let : Fintype G := Fintype.ofFinite G
  have hst := MulAction.card_orbit_mul_card_stabilizer_eq_card_group (ConjAct G) x
  have hst' : Fintype.card (ConjClasses.mk x).carrier *
      Fintype.card (MulAction.stabilizer (ConjAct G) x) = Fintype.card G := by
    simpa [ConjAct.orbit_eq_carrier_conjClasses] using hst
  let e : MulAction.stabilizer (ConjAct G) x ≃
      ↑(Subgroup.centralizer ({x} : Set G)) :=
    { toFun := fun y ↦
        ⟨ConjAct.ofConjAct y.1, by
          rw [Subgroup.mem_centralizer_iff]
          intro z hz
          simp at hz
          rw [hz]
          have hy : y.1 • x = x := y.2
          rw [ConjAct.smul_def] at hy
          have hmain : ConjAct.ofConjAct y.1 * x = x * ConjAct.ofConjAct y.1 := by
            calc
              ConjAct.ofConjAct y.1 * x =
                  (ConjAct.ofConjAct y.1 * x * (ConjAct.ofConjAct y.1)⁻¹) *
                    ConjAct.ofConjAct y.1 := by group
              _ = x * ConjAct.ofConjAct y.1 := by rw [hy]
          exact hmain.symm⟩
      invFun := fun z ↦ ⟨ConjAct.toConjAct (z : G), by
        change ConjAct.toConjAct (z : G) • x = x
        rw [ConjAct.toConjAct_smul]
        exact mul_inv_eq_of_eq_mul
          ((Subgroup.mem_centralizer_iff.mp z.2) x (by simp)).symm⟩
      left_inv := by intro y; apply Subtype.ext; rfl
      right_inv := by intro z; apply Subtype.ext; rfl }
  have hC : Fintype.card (MulAction.stabilizer (ConjAct G) x) =
      Nat.card (↑(Subgroup.centralizer ({x} : Set G))) := by
    rw [Nat.card_eq_fintype_card]
    exact Fintype.card_congr e
  have hN : (Subgroup.centralizer ({x} : Set G)).index *
      Fintype.card (MulAction.stabilizer (ConjAct G) x) = Fintype.card G := by
    rw [hC]
    rw [← Nat.card_eq_fintype_card]
    exact Subgroup.index_mul_card (Subgroup.centralizer ({x} : Set G))
  rw [Nat.card_eq_fintype_card]
  exact Nat.mul_right_cancel
    (by positivity : 0 < Fintype.card (MulAction.stabilizer (ConjAct G) x)) (by
      rw [← hN] at hst'
      exact hst')

private lemma card_t_orbit_eq_H_index_probe
    {G : Type u} [Group G] [Finite G]
    (c : BenderGlauberman.Hyp11 G) :
    Nat.card (↑(MulAction.orbit (ConjAct G) c.t)) = c.H.index := by
  rw [ConjAct.orbit_eq_carrier_conjClasses]
  rw [card_conjClass_eq_index_probe, c.H_eq_centralizer]

public theorem invertedSubgroup_card_coprime_H_index
    {G : Type u} [Group G] [Finite G]
    (c : BenderGlauberman.Hyp11 G)
    {I : Subgroup G}
    (hS0cent : c.S0 ≤ Subgroup.centralizer (I : Set G))
    (hIinv : BenderGlauberman.IsInvertedBy c.t1 I)
    (hInorm : IsNormalIn I c.U)
    (hIleU : I ≤ c.U)
    (hIodd : Nat.Coprime 2 (Nat.card I))
    (hNX : ∀ X : Subgroup G, X ≠ ⊥ → X ≤ I →
      Subgroup.normalizer (X : Set G) ≤ c.H) :
    Nat.Coprime (Nat.card I) c.H.index := by
  classical
  have hUleH : c.U ≤ c.H := by
    rw [← c.H_eq_US]
    exact le_sup_left
  have hInormH : c.H ≤ Subgroup.normalizer (I : Set G) :=
    invertedSubgroup_normal_in_H_probe c hS0cent hIinv hInorm hIleU
  by_contra hcop
  rcases Nat.Prime.not_coprime_iff_dvd.mp hcop with ⟨p, hp, hpI, hpH⟩
  let : Fact p.Prime := ⟨hp⟩
  obtain ⟨x, hxord⟩ := exists_prime_orderOf_dvd_card' (G := I) p hpI
  have hxordG : orderOf (x : G) = p := by
    rw [Subgroup.orderOf_coe]
    exact hxord
  have hxneSub : x ≠ 1 := by
    intro hx1
    apply hp.ne_one
    calc
      p = orderOf x := hxord.symm
      _ = 1 := by rw [hx1]; simp
  have hxne : (x : G) ≠ 1 := by
    intro hx1
    exact hxneSub (Subtype.ext hx1)
  let X : Subgroup G := Subgroup.zpowers (x : G)
  have hXne : X ≠ ⊥ := Subgroup.zpowers_ne_bot.mpr hxne
  have hXI : X ≤ I := Subgroup.zpowers_le.mpr x.2
  have hXp : IsPGroup p X := by
    apply IsPGroup.of_card (n := 1)
    simp [X, Nat.card_zpowers, hxordG]
  let Ω := ↑(MulAction.orbit (ConjAct G) c.t)
  let ρ : X →* ConjAct G :=
    ConjAct.toConjAct.toMonoidHom.comp X.subtype
  let : MulAction X Ω := MulAction.compHom Ω ρ
  let tΩ : Ω := ⟨c.t, MulAction.mem_orbit_self c.t⟩
  have htfix : tΩ ∈ MulAction.fixedPoints X Ω := by
    rw [MulAction.mem_fixedPoints]
    intro a
    apply Subtype.ext
    change (a : G) * c.t * (a : G)⁻¹ = c.t
    have haH : (a : G) ∈ c.H :=
      (hXI a.2 |> hIleU |> hUleH)
    have hacent : (a : G) ∈ Subgroup.centralizer ({c.t} : Set G) := by
      rw [← c.H_eq_centralizer]
      exact haH
    have hacomm : c.t * (a : G) = (a : G) * c.t :=
      (Subgroup.mem_centralizer_iff.mp hacent) c.t (by simp)
    calc
      (a : G) * c.t * (a : G)⁻¹ = (c.t * (a : G)) * (a : G)⁻¹ := by rw [hacomm]
      _ = c.t := by group
  have hfixedUnique : Subsingleton (↑(MulAction.fixedPoints X Ω)) := by
    constructor
    intro z w
    have heq_t : ∀ q : ↑(MulAction.fixedPoints X Ω), q.1 = tΩ := by
      intro q
      apply Subtype.ext
      let y : G := q.1.1
      obtain ⟨g, hg⟩ := MulAction.mem_orbit_iff.mp q.1.2
      have hyeq : ConjAct.ofConjAct g * c.t * (ConjAct.ofConjAct g)⁻¹ = y := by
        simpa [y, ConjAct.smul_def] using hg
      have hyInv : IsInvolution y := by
        constructor
        · intro hy1
          apply c.t_involution.1
          have htback : c.t = (ConjAct.ofConjAct g)⁻¹ * y * ConjAct.ofConjAct g := by
            rw [← hyeq]
            group
          rw [htback, hy1]
          group
        · calc
            y ^ 2 = ConjAct.ofConjAct g * (c.t ^ 2) *
                (ConjAct.ofConjAct g)⁻¹ := by rw [← hyeq]; simp [pow_two]
            _ = 1 := by rw [c.t_involution.2]; group
      have hycent : y ∈ Subgroup.centralizer (X : Set G) := by
        rw [Subgroup.mem_centralizer_iff]
        intro a ha
        let aX : X := ⟨a, ha⟩
        have hfixa := (MulAction.mem_fixedPoints.mp q.2) aX
        have hfixval := congrArg (fun v : Ω ↦ (v : G)) hfixa
        change a * y * a⁻¹ = y at hfixval
        exact mul_inv_eq_iff_eq_mul.mp (by simpa [mul_assoc] using hfixval)
      have hyH : y ∈ c.H :=
        hNX X hXne hXI
          ((Subgroup.centralizer_le_normalizer (X : Set G)) hycent)
      exact involution_centralizing_nontrivial_invertedSubgroup_eq_t_probe
        c hS0cent hIinv hInormH hIodd hIleU hXne hXI hyH hyInv hycent
    apply Subtype.ext
    exact (heq_t z).trans (heq_t w).symm
  have hfixedCard : Nat.card (↑(MulAction.fixedPoints X Ω)) = 1 :=
    Nat.card_eq_one_iff_unique.mpr ⟨hfixedUnique, ⟨⟨tΩ, htfix⟩⟩⟩
  have hmod := hXp.card_modEq_card_fixedPoints Ω
  rw [card_t_orbit_eq_H_index_probe c, hfixedCard] at hmod
  have hp1 : p ∣ 1 := (hmod.dvd_iff (dvd_refl p)).mp hpH
  exact hp.ne_one (Nat.dvd_one.mp hp1)

public theorem forbiddenConfiguration_reflection_inverted_eq_U
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (hfc : ForbiddenConfiguration c)
    {s : G} (hs : c.IsReflection s) :
    invertedElements c.U s = (c.U : Set G) := by
  classical
  let : Fintype G := Fintype.ofFinite G
  have hone := fact_2_preamble_involutions_conjugate_proved hmin
  have hHSU := fact_2_preamble_H_eq_SU_proved hmin c
  obtain ⟨a, ha⟩ :=
    (Subgroup.isCyclic_iff_exists_zpowers_eq_top c.S0).mp c.S0_cyclic
  have haS0 : a ∈ c.S0 := by
    rw [← ha]
    exact Subgroup.mem_zpowers a
  have haS : a ∈ (c.S : Subgroup G) := c.S0_le_S haS0
  have hsInv : IsInvolution s :=
    centralizerSetup_reflection_isInvolution c hs
  let t2 : G := s * a
  have ht2S : t2 ∈ (c.S : Subgroup G) :=
    (c.S : Subgroup G).mul_mem hs.1 haS
  have ht2not : t2 ∉ c.S0 := by
    intro ht2
    have hs0 : t2 * a⁻¹ ∈ c.S0 :=
      c.S0.mul_mem ht2 (c.S0.inv_mem haS0)
    apply hs.2
    simpa [t2, mul_assoc] using hs0
  have ht2Inv : IsInvolution t2 :=
    centralizerSetup_reflection_isInvolution c ⟨ht2S, ht2not⟩
  have htprod : s * t2 = a := by
    have hss : s * s = 1 := by simpa [pow_two] using hsInv.2
    calc
      s * t2 = s * (s * a) := rfl
      _ = (s * s) * a := (mul_assoc s s a).symm
      _ = a := by rw [hss]; simp
  let bg : BenderGlauberman.Hyp11 G := {
    S := c.S
    m := c.m
    one_le_m := c.one_le_m
    dihedralEquiv := c.dihedralEquiv
    S0 := c.S0
    S0_le_S := c.S0_le_S
    S0_cyclic := c.S0_cyclic
    S_index_two := c.S_index_two
    t := c.t
    t_mem_S0 := c.t_mem_S0
    t_involution := c.t_involution
    one_involution_class := hone
    s := s
    s_mem_S := hs.1
    s_not_mem_S0 := hs.2
    s_involution := hsInv
    t1 := s
    t2 := t2
    t1_mem_S := hs.1
    t1_not_mem_S0 := hs.2
    t1_involution := hsInv
    t2_mem_S := ht2S
    t2_not_mem_S0 := ht2not
    t2_involution := ht2Inv
    S0_eq_zpowers := by rw [htprod]; exact ha.symm
    H := c.H
    H_eq_centralizer := c.H_eq_centralizer
    H_eq_US := by simpa [CentralizerSetup.U, sup_comm] using hHSU
  }
  obtain ⟨I1, hI1, hI1norm, hNX1⟩ := hfc.2 s hs
  obtain ⟨I2, hI2, hI2norm, hNX2⟩ := hfc.2 t2 ⟨ht2S, ht2not⟩
  have hUodd : Nat.Coprime 2 (Nat.card c.U) := by
    change Nat.Coprime 2
      (Nat.card (↑((pPrimeCore 2 c.H).map c.H.subtype)))
    rw [Subgroup.card_map_of_injective c.H.subtype_injective]
    exact pPrimeCore_coprime_card (p := 2) (G := c.H)
  have hUleH : c.U ≤ c.H :=
    Subgroup.map_subtype_le (H := c.H) (pPrimeCore 2 c.H)
  have hI1leU : I1 ≤ c.U := by
    intro x hx
    have hx' : x ∈ invertedElements c.U s := by
      rw [← hI1]
      exact hx
    exact hx'.1
  have hI2leU : I2 ≤ c.U := by
    intro x hx
    have hx' : x ∈ invertedElements c.U t2 := by
      rw [← hI2]
      exact hx
    exact hx'.1
  have hI1odd : Nat.Coprime 2 (Nat.card I1) :=
    hUodd.coprime_dvd_right (Subgroup.card_dvd_of_le hI1leU)
  have hI2odd : Nat.Coprime 2 (Nat.card I2) :=
    hUodd.coprime_dvd_right (Subgroup.card_dvd_of_le hI2leU)
  have hI1inv : BenderGlauberman.IsInvertedBy s I1 := by
    intro x hx
    have hx' : x ∈ invertedElements c.U s := by
      rw [← hI1]
      exact hx
    exact hx'.2
  have hI2inv : BenderGlauberman.IsInvertedBy t2 I2 := by
    intro x hx
    have hx' : x ∈ invertedElements c.U t2 := by
      rw [← hI2]
      exact hx
    exact hx'.2
  let : BenderGlauberman.Hyp11KData bg := {
    K1 := I1
    K2 := I2
    K1_le_H := hI1leU.trans hUleH
    K2_le_H := hI2leU.trans hUleH
    K1_odd := hI1odd
    K2_odd := hI2odd
    K1_inverted := hI1inv
    K2_inverted := hI2inv
    K1_maximal := by
      intro X hXH hXodd hXinv x hx
      have hXU : X ≤ c.U :=
        odd_order_subgroup_le_U_of_H_eq_SU hmin c hXH hXodd
      have hx' : x ∈ invertedElements c.U s := ⟨hXU hx, hXinv x hx⟩
      rw [← hI1] at hx'
      exact hx'
    K2_maximal := by
      intro X hXH hXodd hXinv x hx
      have hXU : X ≤ c.U :=
        odd_order_subgroup_le_U_of_H_eq_SU hmin c hXH hXodd
      have hx' : x ∈ invertedElements c.U t2 := ⟨hXU hx, hXinv x hx⟩
      rw [← hI2] at hx'
      exact hx'
  }
  have haCentU : a ∈ Subgroup.centralizer (c.U : Set G) := hfc.1 haS0
  have hact : ∀ x : G, x ∈ c.U →
      t2 * x * t2⁻¹ = s * x * s⁻¹ := by
    intro x hxU
    have hcomm : x * a = a * x :=
      (Subgroup.mem_centralizer_iff.mp haCentU) x hxU
    have hafix : a * x * a⁻¹ = x := by
      rw [← hcomm]
      group
    calc
      t2 * x * t2⁻¹ = s * (a * x * a⁻¹) * s⁻¹ := by simp [t2]; group
      _ = s * x * s⁻¹ := by rw [hafix]
  have hI12 : I1 = I2 := by
    ext x
    change x ∈ (I1 : Set G) ↔ x ∈ (I2 : Set G)
    rw [hI1, hI2]
    constructor
    · rintro ⟨hxU, hxinv⟩
      exact ⟨hxU, by rw [hact x hxU]; exact hxinv⟩
    · rintro ⟨hxU, hxinv⟩
      exact ⟨hxU, by rw [hact x hxU] at hxinv; exact hxinv⟩
  have mem_centralizerIn_fixed (X : Subgroup G) (r x : G) :
      x ∈ centralizerIn X r ↔ x ∈ X ∧ r * x * r⁻¹ = x := by
    constructor
    · intro hx
      refine ⟨hx.1, ?_⟩
      have hcomm : r * x = x * r :=
        (Subgroup.mem_centralizer_iff.mp hx.2) r (by simp)
      rw [hcomm]
      group
    · rintro ⟨hxX, hxfix⟩
      refine ⟨hxX, ?_⟩
      change x ∈ Subgroup.centralizer ({r} : Set G)
      rw [Subgroup.mem_centralizer_iff]
      intro z hz
      have hzr : z = r := by simpa using hz
      rw [hzr]
      exact mul_inv_eq_iff_eq_mul.mp (by simpa [mul_assoc] using hxfix)
  have hB12 : bg.B1 = bg.B2 := by
    ext x
    change x ∈ centralizerIn c.U s ↔ x ∈ centralizerIn c.U t2
    rw [mem_centralizerIn_fixed, mem_centralizerIn_fixed]
    constructor
    · rintro ⟨hxU, hxfix⟩
      exact ⟨hxU, by rw [hact x hxU]; exact hxfix⟩
    · rintro ⟨hxU, hxfix⟩
      exact ⟨hxU, by rw [hact x hxU] at hxfix; exact hxfix⟩
  have hUdecomp : bg.U = bg.B1 ⊔ I1 := by
    apply le_antisymm
    · intro x hxU
      rcases fact_1_5_ii_decomposition bg.t1_involution hUodd
          (fun u hu ↦ BenderGlauberman.S_normalizes_U bg bg.t1 bg.t1_mem_S u hu)
          x hxU with ⟨b, hb, i, hi, hxi⟩
      rw [hxi]
      exact (bg.B1 ⊔ I1).mul_mem
        (_root_.IsConcreteLE.le_iff.mp le_sup_left hb)
        (_root_.IsConcreteLE.le_iff.mp le_sup_right (by
          change i ∈ (I1 : Set G)
          rw [hI1]
          exact hi))
    · exact sup_le inf_le_left hI1leU
  have hK : bg.K = I1 := by
    change I1 ⊓ I2 = I1
    rw [← hI12, inf_idem]
  have hB : bg.B = bg.B1 := by
    simp [BenderGlauberman.Hyp11.B, hB12]
  have hA : bg.B1 ⊓ bg.K2 = ⊥ := by
    apply le_bot_iff.mp
    intro x hx
    have hxB : x ∈ bg.B1 := (Subgroup.mem_inf.mp hx).1
    have hxI2 : x ∈ I2 := (Subgroup.mem_inf.mp hx).2
    have hxI1 : x ∈ I1 := by simpa [hI12] using hxI2
    have hxfix : s * x * s⁻¹ = x :=
      (mem_centralizerIn_fixed c.U s x).mp hxB |>.2
    have hxinv : s * x * s⁻¹ = x⁻¹ := hI1inv x hxI1
    have hxeq : x = x⁻¹ := hxfix.symm.trans hxinv
    have hx2 : x ^ 2 = 1 := by
      rw [pow_two]
      calc
        x * x = x⁻¹ * x := congrArg (fun z : G ↦ z * x) hxeq
        _ = 1 := by simp
    have hxsub2 : (⟨x, hxI1⟩ : I1) ^ 2 = 1 := by
      apply Subtype.ext
      exact hx2
    have hxsub1 := eq_one_of_sq_eq_one_of_coprime_two hI1odd hxsub2
    exact congrArg Subtype.val hxsub1
  have hBU : bg.B ⊔ bg.K = bg.U := by
    rw [hB, hK, ← hUdecomp]
  have hI1eqU : I1 = c.U := by
    by_contra hne
    have hTheoremU : bg.U = (bg.B1 ⊓ bg.K2) ⊔ (bg.B ⊔ bg.K) := by
      rw [hA, hBU]
      simp
    have hTheoremInt : (bg.B1 ⊓ bg.K2) ⊓ (bg.B ⊔ bg.K) = ⊥ := by
      rw [hA]
      simp
    have hTheoremComm : ⁅bg.B1 ⊓ bg.K2, bg.B ⊔ bg.K⁆ = ⊥ := by
      rw [hA]
      simp
    have hTheoremCop : Nat.Coprime (Nat.card bg.K) bg.H.index := by
      rw [hK]
      have hS0centI1 : bg.S0 ≤ Subgroup.centralizer (I1 : Set G) := by
        intro s hs x hx
        exact (Subgroup.mem_centralizer_iff.mp (hfc.1 hs)) x (hI1leU hx)
      exact invertedSubgroup_card_coprime_H_index bg hS0centI1 hI1inv
        hI1norm hI1leU hI1odd hNX1
    have hBne : bg.B ≠ ⊥ := by
      intro hBbot
      apply hne
      calc
        I1 = bg.K := hK.symm
        _ = bg.B ⊔ bg.K := by rw [hBbot]; simp
        _ = bg.U := hBU
        _ = c.U := rfl
    have hBleU : bg.B ≤ bg.U := by
      rw [hB]
      exact inf_le_left
    have hBodd : Odd (Nat.card bg.B) :=
      Nat.coprime_two_left.mp
        (hUodd.coprime_dvd_right (Subgroup.card_dvd_of_le hBleU))
    let : Group.IsSolvable bg.B := odd_order_theorem bg.B hBodd
    let : Nontrivial bg.B := (Subgroup.nontrivial_iff_ne_bot bg.B).mpr hBne
    have hB' : ⁅bg.B, bg.B⁆ ≠ bg.B := by
      intro hperfect
      have hlt := Group.IsSolvable.commutator_lt_top_of_nontrivial (G := bg.B)
      apply hlt.ne
      apply (Subgroup.map_subtype_inj (H := bg.B)).mp
      rw [Subgroup.map_subtype_commutator, hperfect]
      simpa [MonoidHom.range_eq_map] using
        (Subgroup.range_subtype (H := bg.B)).symm
    have hFrob : bg.U ≠ bg.B ⊔ bg.K →
        BenderGlauberman.IsFrobeniusGroupWithKernel (bg.B ⊔ bg.K) bg.K := by
      intro hneBU
      exact False.elim (hneBU hBU.symm)
    exact (BenderGlauberman.theorem_C bg hTheoremU hTheoremInt hTheoremComm
      hTheoremCop hB' hFrob) (minimalCounterexample_isSimple hmin)
  calc
    invertedElements c.U s = (I1 : Set G) := hI1.symm
    _ = (c.U : Set G) := congrArg (fun H : Subgroup G ↦ (H : Set G)) hI1eqU

end

end CFSG.GorensteinWalter
