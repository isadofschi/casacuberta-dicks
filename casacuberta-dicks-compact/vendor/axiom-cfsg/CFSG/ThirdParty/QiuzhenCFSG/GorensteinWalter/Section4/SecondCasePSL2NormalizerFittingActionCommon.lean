/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCasePSL2NormalizerFittingActionCommon.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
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
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.LinearAlgebra.BlockElementaryMap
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CentralizerSetupFittingNormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PerfectCentralAutomorphism
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ComponentLayerCentralizesSolvableNormalized
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27CommutatorNotLeFU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27ComponentLayer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27IndexTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Infra
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27QuotientIndex
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Solvable
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreInHhat
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27TwoCoreTrivial
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseCentralizerSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentCentralSylow
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCasePSL2NormalizerLayerEquality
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
# Shared infrastructure for the PSL₂ Fact 1.10(ii) normalizer centralization

Common helpers used by the D-group model cases of the classification of
`N = N_G(X)` (the A₇, PSL₂, and PGL₂ quotient cases):

* the odd-order and containment facts for `N_F(X) ≤ F(U) ∩ N`;
* the layer-centralizes-`O₂'(N)` fact and the perfect-layer
  central-automorphism tail: if the induced action on `E(N)/O₂'(N)` is
  trivial, the element centralizes `E(N)`;
* the cardinality bound `|E/Z(E)| ≤ |image of E|` for a quotient with
  kernel contained in the center.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-! ## The Fact 1.10(ii) inner-action hypothesis -/

/-- Bender's Fact 1.10(ii) for the normalizer `N = N_G(X)`: every element of
`F(U) ∩ N` (the odd Fitting part of the transported involution centralizer)
induces an inner automorphism on the component layer `E(N)`.  This is the
semilinear field-projection transport, isolated so that the PSL₂ and PGL₂
model cases can be discharged independently. -/
@[expose] public def secondCase_psl2_normalizer_innerAction
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (X : Subgroup G) : Prop :=
  ∀ p ∈ (c.FU ⊓ Subgroup.normalizer (X : Set G)),
    ∃ ℓ ∈ componentLayerOf (Subgroup.normalizer (X : Set G)),
      ∀ x ∈ componentLayerOf (Subgroup.normalizer (X : Set G)),
        p * x * p⁻¹ = ℓ * x * ℓ⁻¹

/-! ## Small generic helpers -/

/-- The elements of `F` that normalize `X` lie in `F(U) ∩ N_G(X)`. -/
public theorem normalizerInF_le_fu_inter_normalizer
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (F X : Subgroup G)
    (hFleFU : F ≤ c.FU) :
    normalizerInF F X ≤ c.FU ⊓ Subgroup.normalizer (X : Set G) := by
  intro f hf
  exact ⟨hFleFU hf.1, hf.2⟩

/-- An element of `F` has odd order: `F ≤ F(U) ⊆ U = O₂'(H)`. -/
public theorem orderOf_mem_normalizerInF_odd
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (F X : Subgroup G)
    (hFleFU : F ≤ c.FU) {f : G} (hf : f ∈ normalizerInF F X) :
    Odd (orderOf f) := by
  have hfU : f ∈ c.U := fittingSubgroupOf_le c.U (hFleFU hf.1)
  have hUodd : Odd (Nat.card c.U) := by
    change Odd (Nat.card (oddCoreOf c.H))
    exact odd_card_oddCoreOf c.H
  exact Odd.of_dvd_nat hUodd (Subgroup.orderOf_dvd_natCard c.U hfU)

/-- A subgroup containing a nontrivial subgroup is nontrivial. -/
public theorem ne_bot_of_le_ne_bot
    {G : Type u} [Group G] (A B : Subgroup G)
    (hAB : A ≤ B) (hAne : A ≠ ⊥) : B ≠ ⊥ := by
  intro hB
  apply hAne
  rw [hB] at hAB
  exact le_bot_iff.mp hAB

/-- The layer of `N` centralizes the odd core of `N`: the odd core is a
solvable subgroup of `N` normalized by the layer. -/
public theorem layer_centralizes_oddCore
    {G : Type u} [Group G] [Finite G]
    (N : Subgroup G) :
    componentLayerOf N ≤
      Subgroup.centralizer (((pPrimeCore 2 N).map N.subtype) : Set G) := by
  let Oamb : Subgroup G := (pPrimeCore 2 N).map N.subtype
  have hOleN : Oamb ≤ N := Subgroup.map_subtype_le (pPrimeCore 2 N)
  have hOodd : Odd (Nat.card (pPrimeCore 2 N)) :=
    Nat.coprime_two_left.mp (pPrimeCore_coprime_card (p := 2) (G := N))
  have hOsolv : Group.IsSolvable (pPrimeCore 2 N) :=
    odd_order_theorem (pPrimeCore 2 N) hOodd
  have hOamb_solvable : Group.IsSolvable Oamb :=
    isSolvable_of_mulEquiv
      (Subgroup.equivMapOfInjective (pPrimeCore 2 N) N.subtype
        N.subtype_injective)
  have hOamb_normal : IsNormalIn Oamb N := by
    refine ⟨hOleN, ?_⟩
    intro n hn o ho
    rcases Subgroup.mem_map.mp ho with ⟨o0, ho0, rfl⟩
    exact Subgroup.mem_map.mpr
      ⟨(⟨n, hn⟩ : N) * o0 * (⟨n, hn⟩ : N)⁻¹,
        (pPrimeCore_normal (p := 2) (G := N)).conj_mem
          o0 ho0 (⟨n, hn⟩ : N), rfl⟩
  have hL_norm_O : componentLayerOf N ≤ Subgroup.normalizer (Oamb : Set G) :=
    (componentLayerOf_isNormalIn N).1.trans
      (le_normalizer_of_isNormalIn hOamb_normal)
  have hcomm : ⁅componentLayerOf N, Oamb⁆ = ⊥ :=
    componentLayerOf_centralizes_solvable_of_le_normalizer
      N Oamb hOleN hOamb_solvable hL_norm_O
  exact (Subgroup.commutator_eq_bot_iff_le_centralizer
    (H₁ := componentLayerOf N) (H₂ := Oamb)).mp hcomm

/-- Conjugation by `f ∈ N` on a normal subgroup `L` of `N`. -/
@[expose] public def conjOnSubgroup
    {G : Type u} [Group G]
    (N L : Subgroup G) (f : G) (hf : f ∈ N)
    (hLnorm : IsNormalIn L N) : L →* L :=
  { toFun := fun x => ⟨f * (x : G) * f⁻¹, hLnorm.2 f hf (x : G) x.2⟩
    map_one' := by
      apply Subtype.ext
      simp
    map_mul' := by
      intro x y
      apply Subtype.ext
      change f * ((x : G) * (y : G)) * f⁻¹ =
        (f * (x : G) * f⁻¹) * (f * (y : G) * f⁻¹)
      group }

/-- The inverse of `conjOnSubgroup`, conjugation by `f⁻¹`. -/
public def conjOnSubgroupInv
    {G : Type u} [Group G]
    (N L : Subgroup G) (f : G) (hf : f ∈ N)
    (hLnorm : IsNormalIn L N) : L →* L :=
  conjOnSubgroup N L f⁻¹ (N.inv_mem hf) hLnorm

public theorem conjOnSubgroup_left
    {G : Type u} [Group G]
    (N L : Subgroup G) (f : G) (hf : f ∈ N)
    (hLnorm : IsNormalIn L N) (x : L) :
    conjOnSubgroupInv N L f hf hLnorm (conjOnSubgroup N L f hf hLnorm x) = x := by
  apply Subtype.ext
  simp [conjOnSubgroup, conjOnSubgroupInv]
  group

public theorem conjOnSubgroup_right
    {G : Type u} [Group G]
    (N L : Subgroup G) (f : G) (hf : f ∈ N)
    (hLnorm : IsNormalIn L N) (x : L) :
    conjOnSubgroup N L f hf hLnorm (conjOnSubgroupInv N L f hf hLnorm x) = x := by
  apply Subtype.ext
  simp [conjOnSubgroup, conjOnSubgroupInv]
  group

/-- The conjugation automorphism of a normal subgroup induced by an element
of the overgroup. -/
@[expose] public def conjOnSubgroupEquiv
    {G : Type u} [Group G]
    (N L : Subgroup G) (f : G) (hf : f ∈ N)
    (hLnorm : IsNormalIn L N) : L ≃* L :=
  MulEquiv.ofBijective (conjOnSubgroup N L f hf hLnorm) ⟨
    (Function.LeftInverse.injective (conjOnSubgroup_left N L f hf hLnorm)),
    (fun y => ⟨conjOnSubgroupInv N L f hf hLnorm y,
      conjOnSubgroup_right N L f hf hLnorm y⟩)⟩

/-- If the induced action of `f` on the image of the layer in `N/O₂'(N)` is
trivial, then `f` centralizes the layer: the automorphism of the perfect
layer induced by `f` is a central automorphism, hence the identity. -/
public theorem centralizes_layer_of_quotient_action_trivial
    {G : Type u} [Group G] [Finite G]
    (N L : Subgroup G) (f : G)
    (hLleN : L ≤ N) (hLnorm : IsNormalIn L N) (hfN : f ∈ N)
    (hLperf : Group.IsPerfect L)
    (hLcentO : L ≤ Subgroup.centralizer
      (((pPrimeCore 2 N).map N.subtype) : Set G))
    (hquot : ∀ x : L,
      QuotientGroup.mk' (pPrimeCore 2 N)
          (⟨f * (x : G) * f⁻¹, hLnorm.1 (hLnorm.2 f hfN (x : G) x.2)⟩ : N) =
        QuotientGroup.mk' (pPrimeCore 2 N) (⟨(x : G), hLleN x.2⟩ : N)) :
    f ∈ Subgroup.centralizer (L : Set G) := by
  classical
  let O : Subgroup N := pPrimeCore 2 N
  let q : N →* N ⧸ O := QuotientGroup.mk' O
  let α : L ≃* L := conjOnSubgroupEquiv N L f hfN hLnorm
  have hdelta : ∀ x : L, α x * x⁻¹ ∈ Subgroup.center L := by
    intro x
    rw [Subgroup.mem_center_iff]
    intro y
    apply Subtype.ext
    let a : N := ⟨f * (x : G) * f⁻¹, hLnorm.1 (hLnorm.2 f hfN (x : G) x.2)⟩
    let b : N := ⟨(x : G), hLleN x.2⟩
    have hqab : q (a * b⁻¹) = 1 := by
      calc
        q (a * b⁻¹) = q a * q (b⁻¹) := map_mul q a (b⁻¹)
        _ = q a * (q b)⁻¹ := by rw [map_inv]
        _ = q b * (q b)⁻¹ := by rw [hquot x]
        _ = 1 := by simp
    have habO : (a * b⁻¹ : N) ∈ O :=
      (QuotientGroup.eq_one_iff (N := O) (a * b⁻¹)).mp hqab
    have hcO : (f * (x : G) * f⁻¹) * (x : G)⁻¹ ∈
        (pPrimeCore 2 N).map N.subtype := by
      refine Subgroup.mem_map.mpr ⟨a * b⁻¹, habO, ?_⟩
      change ((a * b⁻¹ : N) : G) = (f * (x : G) * f⁻¹) * (x : G)⁻¹
      rfl
    have hcent := (Subgroup.mem_centralizer_iff.mp (hLcentO y.2))
      ((f * (x : G) * f⁻¹) * (x : G)⁻¹) hcO
    change (y : G) * ((f * (x : G) * f⁻¹) * (x : G)⁻¹) =
      (f * (x : G) * f⁻¹) * (x : G)⁻¹ * (y : G)
    exact hcent.symm
  have hαeq : α = MulEquiv.refl L :=
    perfect_central_automorphism_eq hLperf α (MulEquiv.refl L) hdelta
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  have hxα := congrArg (fun ψ : L ≃* L => ψ ⟨x, hx⟩) hαeq
  have hxα' : f * x * f⁻¹ = x := by
    have hsub : α ⟨x, hx⟩ = ⟨x, hx⟩ := by simpa using hxα
    have hval : (α ⟨x, hx⟩ : G) = x := congrArg Subtype.val hsub
    simpa [α, conjOnSubgroupEquiv, conjOnSubgroup] using hval
  exact (mul_inv_eq_iff_eq_mul.mp (by simpa [mul_assoc] using hxα')).symm

/-- For a homomorphism with kernel contained in the center, the central
quotient is no larger than the image. -/
public theorem card_central_quotient_le_card_image_of_central_kernel
    {G H : Type u} [Group G] [Finite G] [Group H] [Finite H]
    (f : G →* H) (hker : f.ker ≤ Subgroup.center G) :
    Nat.card (G ⧸ Subgroup.center G) ≤ Nat.card f.range := by
  classical
  have htopc : Nat.card (↥(⊤ : Subgroup G)) = Nat.card G := by
    exact Nat.card_congr (Subgroup.topEquiv).toEquiv
  have h1 : Nat.card G =
      Nat.card ((⊤ : Subgroup G).map f) *
        Nat.card (((⊤ : Subgroup G) ⊓ f.ker : Subgroup G)) := by
    rw [← htopc]
    exact card_map_eq_card_mul_card_ker f (⊤ : Subgroup G)
  have hrange : (⊤ : Subgroup G).map f = f.range := by
    ext y
    simp [Subgroup.mem_map, MonoidHom.mem_range]
  have h1' : Nat.card G = Nat.card f.range * Nat.card f.ker := by
    have hint : (⊤ : Subgroup G) ⊓ f.ker = f.ker := by
      ext x
      simp
    simpa [hrange, hint, htopc] using h1
  have h2 : Nat.card G = Nat.card (Subgroup.center G) *
      Nat.card (G ⧸ Subgroup.center G) := by
    calc
      Nat.card G = (Subgroup.center G).index * Nat.card (Subgroup.center G) :=
        (Subgroup.index_mul_card (Subgroup.center G)).symm
      _ = Nat.card (G ⧸ Subgroup.center G) * Nat.card (Subgroup.center G) := by
        rw [Subgroup.index_eq_card]
      _ = Nat.card (Subgroup.center G) * Nat.card (G ⧸ Subgroup.center G) := by
        rw [mul_comm]
  have hkz : Nat.card f.ker ≤ Nat.card (Subgroup.center G) :=
    Nat.le_of_dvd Nat.card_pos (Subgroup.card_dvd_of_le hker)
  have hmul : Nat.card f.range * Nat.card f.ker =
      Nat.card (Subgroup.center G) * Nat.card (G ⧸ Subgroup.center G) := by
    rw [← h1', h2]
  have hge : Nat.card (Subgroup.center G) * Nat.card (G ⧸ Subgroup.center G) ≥
      Nat.card f.ker * Nat.card (G ⧸ Subgroup.center G) :=
    Nat.mul_le_mul_right _ hkz
  have hmge : Nat.card f.ker * Nat.card (G ⧸ Subgroup.center G) ≤
      Nat.card f.ker * Nat.card f.range := by
    have h1h : Nat.card f.range * Nat.card f.ker ≥
        Nat.card f.ker * Nat.card (G ⧸ Subgroup.center G) := by
      rw [hmul]
      simpa [mul_comm, mul_left_comm, mul_assoc] using hge
    simpa [mul_comm, mul_left_comm, mul_assoc] using h1h
  exact Nat.le_of_mul_le_mul_left hmge Nat.card_pos

/-! ## The Fact 1.10(ii) Fitting package -/

/-- A normal nilpotent subgroup of odd order (ambient formulation): it lies
in the Fitting subgroup of the ambient group, and in the odd core of that
Fitting subgroup. -/
public theorem normal_nilpotent_odd_le_fitting_oddCore_ambient
    {G : Type u} [Group G] [Finite G]
    (A P : Subgroup G)
    (hPleA : P ≤ A)
    (hPconj : ∀ a ∈ A, ∀ p ∈ P, a * p * a⁻¹ ∈ P)
    (hPnilp : Group.IsNilpotent P)
    (hPodd : Odd (Nat.card P)) :
    P ≤ fittingSubgroupOf A ∧ P ≤ oddCoreOf (fittingSubgroupOf A) := by
  classical
  let P0 : Subgroup A := P.subgroupOf A
  have hP0normal : P0.Normal := by
    refine ⟨?_⟩
    intro n hn g
    apply Subgroup.mem_subgroupOf.mpr
    exact hPconj (g : G) g.2 (n : G) (Subgroup.mem_subgroupOf.mp hn)
  have hP0nilp : Group.IsNilpotent P0 := by
    let : Group.IsNilpotent P := hPnilp
    exact Group.nilpotent_of_mulEquiv (G := P) (G' := P0)
      (Subgroup.subgroupOfEquivOfLe hPleA).symm
  have hP0leF : P0 ≤ fittingSubgroup A := le_sSup ⟨hP0normal, hP0nilp⟩
  have hPleF : P ≤ fittingSubgroupOf A := by
    intro p hp
    change p ∈ Subgroup.map A.subtype (fittingSubgroup A)
    rw [Subgroup.mem_map]
    refine ⟨⟨p, hPleA hp⟩, hP0leF (Subgroup.mem_subgroupOf.mpr hp), rfl⟩
  have hFleA : fittingSubgroupOf A ≤ A := Subgroup.map_subtype_le (fittingSubgroup A)
  have hPoddCop : Nat.Coprime 2 (Nat.card P) := Nat.coprime_two_left.mpr hPodd
  have hPleOC : P ≤ oddCoreOf (fittingSubgroupOf A) := by
    intro p hp
    change p ∈ Subgroup.map (fittingSubgroupOf A).subtype
      (pPrimeCore 2 (fittingSubgroupOf A))
    rw [Subgroup.mem_map]
    refine ⟨⟨p, hPleF hp⟩, ?_, rfl⟩
    have hP0''le : P.subgroupOf (fittingSubgroupOf A) ≤
        pPrimeCore 2 (fittingSubgroupOf A) := by
      apply le_sSup
      refine ⟨?_, ?_⟩
      · refine ⟨?_⟩
        intro n hn g
        apply Subgroup.mem_subgroupOf.mpr
        exact hPconj (g : G) (hFleA g.2) (n : G) (Subgroup.mem_subgroupOf.mp hn)
      · rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hPleF).toEquiv]
        exact hPoddCop
    exact hP0''le (Subgroup.mem_subgroupOf.mpr hp)
  exact ⟨hPleF, hPleOC⟩

/-- The Fact 1.10(ii) input package for the normalizer `N = N_G(X)` of the
second case: with `C = C_N(t) = N ∩ C_G(t)` and `P = F(U) ∩ N`, the
subgroup `P` is normal in `C`, of odd order, nilpotent, contained in
`F(C)`, and contained in `O₂'(F(C))`.  Hence, by Fact 1.10(ii), the
elements of `P` induce inner automorphisms on `E(N)` (formalized as the
hypothesis `secondCase_psl2_normalizer_innerAction`). -/
public theorem secondCase_psl2_normalizer_fitting_package
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (X : Subgroup G) :
    let P : Subgroup G := c.FU ⊓ Subgroup.normalizer (X : Set G)
    let C : Subgroup G := Subgroup.normalizer (X : Set G) ⊓ c.H
    P ≤ C ∧ IsNormalIn P C ∧ Odd (Nat.card P) ∧ Group.IsNilpotent P ∧
      P ≤ fittingSubgroupOf C ∧ P ≤ oddCoreOf (fittingSubgroupOf C) := by
  classical
  let P : Subgroup G := c.FU ⊓ Subgroup.normalizer (X : Set G)
  let C : Subgroup G := Subgroup.normalizer (X : Set G) ⊓ c.H
  have hUleH : c.U ≤ c.H := Subgroup.map_subtype_le (pPrimeCore 2 c.H)
  have hFUleU : c.FU ≤ c.U := Subgroup.map_subtype_le (fittingSubgroup c.U)
  have hFUleH : c.FU ≤ c.H := hFUleU.trans hUleH
  have hPleC : P ≤ C := by
    intro p hp
    exact ⟨hp.2, hFUleH hp.1⟩
  have hPconj : ∀ a ∈ C, ∀ p ∈ P, a * p * a⁻¹ ∈ P := by
    intro a ha p hp
    exact ⟨(centralizerSetup_FU_isNormalIn_H c).2 a ha.2 p hp.1,
      (Subgroup.normalizer (X : Set G)).mul_mem
        ((Subgroup.normalizer (X : Set G)).mul_mem ha.1 hp.2)
        ((Subgroup.normalizer (X : Set G)).inv_mem ha.1)⟩
  have hPodd : Odd (Nat.card P) := by
    have hPleU : P ≤ c.U := by
      intro p hp
      exact hFUleU hp.1
    have hUodd : Odd (Nat.card c.U) := by
      change Odd (Nat.card (oddCoreOf c.H))
      exact odd_card_oddCoreOf c.H
    exact Odd.of_dvd_nat hUodd (Subgroup.card_dvd_of_le hPleU)
  have hPnilp : Group.IsNilpotent P := by
    let : Group.IsNilpotent c.FU := fittingSubgroupOf_isNilpotent c.U
    have hP0 : Group.IsNilpotent (P.subgroupOf c.FU) := by infer_instance
    exact Group.nilpotent_of_mulEquiv (G := P.subgroupOf c.FU) (G' := P)
      (Subgroup.subgroupOfEquivOfLe (show P ≤ c.FU from inf_le_left))
  have hPkg := normal_nilpotent_odd_le_fitting_oddCore_ambient C P hPleC hPconj hPnilp hPodd
  exact ⟨hPleC, ⟨⟨hPleC, hPconj⟩, ⟨hPodd, ⟨hPnilp, hPkg⟩⟩⟩⟩

end CFSG.GorensteinWalter
