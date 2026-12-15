/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section2/Lemma27TwoCoreInHhat.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.BaerCore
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.MinimalCounterexample
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarCommute
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FittingOddCoreEquality
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma22
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27IndexTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27Infra
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Lemma27PiCentralizes
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.PreambleHSU
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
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
# `O₂(M)` sits inside `O₂(Ĥ)` for Lemma 2.7

The paper's `O₂(M) = 1` step is split into two honest pieces:

1. `O₂(M)` centralizes `F(U) = O_{2'}(F(Ĥ))` by Bender 1.7(ii), and then
   Fact 1.1(iv) upgrades this to centralization of `U` (using that
   `N_G(F(U)) = Ĥ`, so `O₂(M) ≤ Ĥ` and hence acts on `U`).
2. Any `2`-subgroup of `Ĥ` that centralizes `U` lies in `O₂(Ĥ)`; this is a
   Sylow-transport argument inside `Ĥ`.
-/

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u

private local instance fact_prime_two : Fact (Nat.Prime 2) := ⟨by decide⟩

/-- `O(H)` is normal in `H`, in ambient form. -/
private theorem oddCoreOf_isNormalIn {G : Type u} [Group G]
    (H : Subgroup G) : IsNormalIn (oddCoreOf H) H := by
  refine ⟨?_, ?_⟩
  · intro x hx
    rcases (Subgroup.mem_map).1 hx with ⟨y, _hy, rfl⟩
    exact y.2
  · intro h hh x hx
    rcases (Subgroup.mem_map).1 hx with ⟨y, hy, rfl⟩
    refine Subgroup.mem_map.mpr
      ⟨(⟨h, hh⟩ : ↥H) * y * (⟨h, hh⟩ : ↥H)⁻¹, ?_, by simp⟩
    exact (pPrimeCore_normal (p := 2) (G := ↥H)).conj_mem y hy (⟨h, hh⟩ : ↥H)

/-- The Fitting subgroup of a nontrivial finite solvable group is
nontrivial. -/
private theorem nontrivial_of_subgroup_ne_bot {G : Type u} [Group G] [Finite G]
    (H : Subgroup G) (hH : H ≠ ⊥) : Nontrivial (↥H) := by
  classical
  have hcard : 1 < Nat.card (↥H) :=
    (Subgroup.one_lt_card_iff_ne_bot (H := H)).2 hH
  let : Fintype (↥H) := Fintype.ofFinite _
  exact (Fintype.one_lt_card_iff_nontrivial (α := ↥H)).mp (by
    simpa [Nat.card_eq_fintype_card] using hcard)

/-- The Fitting subgroup of a nontrivial finite solvable group is
nontrivial. -/
private theorem fittingSubgroup_ne_bot_of_solvable
    {G : Type u} [Group G] [Finite G]
    (hGnt : Nontrivial G) (hsolv : Group.IsSolvable G) : (fittingSubgroup G) ≠ ⊥ := by
  classical
  let : Group.IsSolvable G := hsolv
  obtain ⟨M, hMnormal, hMne, hMmin⟩ := exists_minimal_normal hsolv hGnt
  have : M.Normal := hMnormal
  have : IsMinimalNormal M := ⟨fun K hKnorm hKle => by
    by_cases hKbot : K = ⊥
    · exact Or.inl hKbot
    · exact Or.inr (hMmin K hKnorm hKle hKbot)⟩
  have hMleF : M ≤ fittingSubgroup G := by
    have hMleZ : M ≤ centerIn (G := G) (fittingSubgroup G) :=
      minimalNormal_solvable_le_centerIn_fittingSubgroup M
    exact hMleZ.trans (by intro x hx; exact hx.1)
  intro hF
  have hMbot : M = ⊥ := le_bot_iff.mp (hMleF.trans (le_of_eq hF))
  exact hMne hMbot

/-- A conjugate of a centralizer element by a normalizer element of `U`
still centralizes `U`. -/
private theorem conj_mem_centralizer_of_mem_centralizer_of_mem_normalizer
    {G : Type u} [Group G]
    (U : Subgroup G) {g x : G}
    (hgN : g ∈ Subgroup.normalizer (U : Set G))
    (hxC : x ∈ Subgroup.centralizer (U : Set G)) :
    g⁻¹ * x * g ∈ Subgroup.centralizer (U : Set G) := by
  rw [Subgroup.mem_centralizer_iff]
  intro u hu
  have hgu : g * u * g⁻¹ ∈ U := (Subgroup.mem_normalizer_iff.mp hgN u).1 hu
  have hx : x * (g * u * g⁻¹) = (g * u * g⁻¹) * x :=
    (Subgroup.mem_centralizer_iff.mp hxC (g * u * g⁻¹) hgu).symm
  have h1 : (g⁻¹ * x * g) * u = g⁻¹ * (x * (g * u * g⁻¹)) * g := by group
  have h2 : g⁻¹ * (x * (g * u * g⁻¹)) * g =
      g⁻¹ * ((g * u * g⁻¹) * x) * g := by rw [hx]
  have h3 : g⁻¹ * ((g * u * g⁻¹) * x) * g = u * (g⁻¹ * x * g) := by group
  exact (h1.trans (h2.trans h3)).symm

/-- `O₂(M)` centralizes `U = O(Ĥ)` under the Lemma 2.7 hypotheses. -/
public theorem twoCoreOf_centralizes_U_of_Lemma27Hypothesis
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (M : Subgroup G)
    (hM : Lemma27Hypothesis c M) (h26 : CentralizerStructure c) :
    twoCoreOf M ≤ Subgroup.centralizer (c.U : Set G) := by
  classical
  rcases hM with ⟨hMproper, hControl, hMnotle, hEt, hSylow, hBranch⟩
  have hU_eq : c.U = oddCoreOf c.Hhat := h26.1
  -- `2 ∈ π(F(Ĥ))`, since the involution `t` lies in `O₂(Ĥ) ≤ F(Ĥ)`.
  have h2π : 2 ∈ primesOfOrder (fittingSubgroupOf c.Hhat) := by
    have ht2 : c.t ∈ twoCoreOf c.Hhat := centralizerStructure_t_mem_twoCore c h26
    have hq2 : twoCoreOf c.Hhat = qCoreOf c.Hhat 2 := by
      rw [twoCoreOf_eq_piCoreOf_2, qCoreOf_eq_piCoreOf_singleton c.Hhat 2 Nat.prime_two]
    have hxt : c.t ∈ qCoreOf c.Hhat 2 := by simpa [hq2] using ht2
    have hxF : c.t ∈ fittingSubgroupOf c.Hhat :=
      qCoreOf_le_fittingSubgroupOf c.Hhat 2 Nat.prime_two hxt
    have hord : orderOf c.t = 2 :=
      orderOf_eq_prime c.t_involution.2 c.t_involution.1
    have h2dvd : 2 ∣ Nat.card (↥(fittingSubgroupOf c.Hhat)) := by
      have hdvd : orderOf c.t ∣ Nat.card (↥(fittingSubgroupOf c.Hhat)) := by
        let : Fintype (↥(fittingSubgroupOf c.Hhat)) := Fintype.ofFinite _
        have h := orderOf_dvd_card (x := (⟨c.t, hxF⟩ : fittingSubgroupOf c.Hhat))
        simpa [Nat.card_eq_fintype_card, Subgroup.orderOf_mk] using h
      rwa [hord] at hdvd
    exact Nat.mem_primeFactors.mpr ⟨Nat.prime_two, h2dvd, Nat.card_pos.ne'⟩
  -- Step 1: `O₂(M) ≤ C_G(F(U))`.
  have hPleCFU : twoCoreOf M ≤ Subgroup.centralizer (c.FU : Set G) := by
    have hOddCent := twoCoreOf_centralizes_oddPart_fittingSubgroupOf_of_control
      (minimalCounterexample_isSimple hmin) c M hControl h2π
    have hEq : piCoreOf (fittingSubgroupOf c.Hhat) {q : ℕ | Odd q} = c.FU := by
      calc
        piCoreOf (fittingSubgroupOf c.Hhat) {q : ℕ | Odd q} =
            fittingSubgroupOf (oddCoreOf c.Hhat) :=
          (fittingSubgroupOf_oddCore_eq_oddPart_fittingSubgroupOf c.Hhat).symm
        _ = fittingSubgroupOf c.U := by rw [hU_eq]
        _ = c.FU := rfl
    simpa [hEq] using hOddCent
  -- `F(U) ≠ 1`: `U` is a nontrivial solvable group.
  have hFU_ne : c.FU ≠ ⊥ := by
    have hU_ne : c.U ≠ ⊥ := (lemma_2_2 hmin c).2
    have hUodd : Odd (Nat.card (↥c.U)) := by
      rw [hU_eq]
      exact odd_card_oddCoreOf c.Hhat
    have hUsolv : Group.IsSolvable (↥c.U) := odd_order_theorem (↥c.U) hUodd
    have hF_ne : (fittingSubgroup (↥c.U)) ≠ ⊥ :=
      fittingSubgroup_ne_bot_of_solvable
        (nontrivial_of_subgroup_ne_bot c.U hU_ne) hUsolv
    intro hFUbot
    have hFUmap : c.FU = (fittingSubgroup (↥c.U)).map c.U.subtype := rfl
    rw [hFUmap] at hFUbot
    exact hF_ne ((Subgroup.map_eq_bot_iff_of_injective
      (H := fittingSubgroup (↥c.U)) (f := c.U.subtype) c.U.subtype_injective).1 hFUbot)
  -- `N_G(F(U)) = Ĥ`: `F(U)` is characteristic in `U ◃ Ĥ`, nontrivial and
  -- proper, so its normalizer cannot be `G`.
  have hFUnormHhat : IsNormalIn c.FU c.Hhat := by
    have hUnormH : IsNormalIn c.U c.Hhat := by
      simpa [hU_eq] using oddCoreOf_isNormalIn c.Hhat
    have hFchar : (fittingSubgroup (↥c.U)).Characteristic := by infer_instance
    have h := fstar_characteristic_subgroupOf_map_normal_in
      (A := c.Hhat) (F := c.U) (K := fittingSubgroup (↥c.U)) hFchar hUnormH
    change IsNormalIn ((fittingSubgroup (↥c.U)).map c.U.subtype) c.Hhat
    exact h
  have hHleNFU : c.Hhat ≤ Subgroup.normalizer (c.FU : Set G) :=
    le_normalizer_of_isNormalIn hFUnormHhat
  have hNFU_eq : Subgroup.normalizer (c.FU : Set G) = c.Hhat := by
    apply (c.Hhat_maximal.ne_top_iff_eq hHleNFU).mp
    intro hNtop
    have hN : c.FU.Normal :=
      (Subgroup.normalizer_eq_top_iff (H := c.FU)).mp hNtop
    rcases (haveI := hN; (minimalCounterexample_isSimple hmin).eq_bot_or_eq_top_of_normal
        c.FU) with hFUbot | hFUtop
    · exact hFU_ne hFUbot
    · have hFUleHhat : c.FU ≤ c.Hhat := hFUnormHhat.1
      rw [hFUtop] at hFUleHhat
      exact c.Hhat_maximal.ne_top (top_unique hFUleHhat)
  -- Now `O₂(M) ≤ Ĥ`, so it acts on `U`.
  have hPleHhat : twoCoreOf M ≤ c.Hhat := by
    intro x hx
    have hxN : x ∈ Subgroup.normalizer (c.FU : Set G) :=
      Subgroup.centralizer_le_normalizer (c.FU : Set G) (hPleCFU hx)
    rw [hNFU_eq] at hxN
    exact hxN
  have hUnormH : IsNormalIn c.U c.Hhat := by
    simpa [hU_eq] using oddCoreOf_isNormalIn c.Hhat
  have hPleNU : twoCoreOf M ≤ Subgroup.normalizer (c.U : Set G) :=
    hPleHhat.trans (le_normalizer_of_isNormalIn hUnormH)
  -- Fact 1.1(iv): `F(U) ≤ U` is normal and self-centralizing in the odd
  -- solvable group `U`.
  have hFUnormU : IsNormalIn c.FU c.U := by
    have hFchar : (fittingSubgroup (↥c.U)).Characteristic := by infer_instance
    have h := fstar_characteristic_subgroupOf_map_normal_in
      (A := c.U) (F := c.U) (K := fittingSubgroup (↥c.U)) hFchar
      (by
        refine ⟨?_, ?_⟩
        · intro x hx; exact hx
        · intro u hu x hx
          exact c.U.mul_mem (c.U.mul_mem hu hx) (c.U.inv_mem hu))
    change IsNormalIn ((fittingSubgroup (↥c.U)).map c.U.subtype) c.U
    exact h
  have hK1norm : ((c.FU).subgroupOf c.U).Normal :=
    Subgroup.normal_subgroupOf_of_le_normalizer (H := c.U) (N := c.FU)
      (le_normalizer_of_isNormalIn hFUnormU)
  have hself : c.U ⊓ Subgroup.centralizer (c.FU : Set G) ≤ c.FU := by
    have hUodd : Odd (Nat.card (↥c.U)) := by
      rw [hU_eq]
      exact odd_card_oddCoreOf c.Hhat
    have hUsolv : Group.IsSolvable (↥c.U) := odd_order_theorem (↥c.U) hUodd
    change c.U ⊓ Subgroup.centralizer
        (((fittingSubgroup (↥c.U)).map c.U.subtype : Subgroup G) : Set G) ≤
      (fittingSubgroup (↥c.U)).map c.U.subtype
    exact fact_1_2_centralizer_fitting_le_fitting c.U hUsolv
  have hPp : IsPGroup 2 (twoCoreOf M) := by
    have hq2 : qCoreOf M 2 = twoCoreOf M := by
      rw [twoCoreOf_eq_piCoreOf_2, qCoreOf_eq_piCoreOf_singleton M 2 Nat.prime_two]
    exact (qCoreOf_isPGroup M 2).of_equiv (MulEquiv.subgroupCongr hq2)
  have hUodd : Odd (Nat.card (↥c.U)) := by
    rw [hU_eq]
    exact odd_card_oddCoreOf c.Hhat
  have hcop : Nat.Coprime (Nat.card (twoCoreOf M)) (Nat.card (↥c.U)) := by
    rcases (IsPGroup.iff_card (p := 2) (G := twoCoreOf M)).mp hPp with ⟨n, hn⟩
    rw [hn]
    exact Nat.Coprime.pow_left n (Nat.coprime_two_left.mpr hUodd)
  have hUsolv : Group.IsSolvable (↥c.U) := odd_order_theorem (↥c.U) hUodd
  exact centralizes_of_normal_selfCentralizing_coprime (twoCoreOf M) c.U c.FU
    hPleNU hFUnormU.1 hK1norm hPleCFU hself hcop hUsolv

/-- A `2`-subgroup of `Ĥ` that centralizes `U` is contained in `O₂(Ĥ)`. -/
public theorem twoCoreOf_le_twoCoreOf_Hhat_of_Lemma27Hypothesis
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G) (M : Subgroup G)
    (hM : Lemma27Hypothesis c M) (h26 : CentralizerStructure c) :
    twoCoreOf M ≤ twoCoreOf c.Hhat := by
  classical
  rcases hM with ⟨hMproper, hControl, hMnotle, hEt, hSylow, hBranch⟩
  have hPcentU := twoCoreOf_centralizes_U_of_Lemma27Hypothesis hmin c M
    ⟨hMproper, hControl, hMnotle, hEt, hSylow, hBranch⟩ h26
  have hU_eq : c.U = oddCoreOf c.Hhat := h26.1
  have hUnormH : IsNormalIn c.U c.Hhat := by
    simpa [hU_eq] using oddCoreOf_isNormalIn c.Hhat
  have hPleHhat : twoCoreOf M ≤ c.Hhat := by
    have hN_eq : Subgroup.normalizer (c.U : Set G) = c.Hhat := by
      -- `N_G(U) = Ĥ`: `U` is characteristic in `Ĥ`, nontrivial, proper.
      have hHleN : c.Hhat ≤ Subgroup.normalizer (c.U : Set G) :=
        le_normalizer_of_isNormalIn hUnormH
      apply (c.Hhat_maximal.ne_top_iff_eq hHleN).mp
      intro hNtop
      have hN : c.U.Normal :=
        (Subgroup.normalizer_eq_top_iff (H := c.U)).mp hNtop
      rcases (haveI := hN; (minimalCounterexample_isSimple hmin).eq_bot_or_eq_top_of_normal
          c.U) with hUbot | hUtop
      · exact (lemma_2_2 hmin c).2 hUbot
      · have hUleHhat : c.U ≤ c.Hhat := hUnormH.1
        rw [hUtop] at hUleHhat
        exact c.Hhat_maximal.ne_top (top_unique hUleHhat)
    intro x hx
    have hxN : x ∈ Subgroup.normalizer (c.U : Set G) :=
      Subgroup.centralizer_le_normalizer (c.U : Set G) (hPcentU hx)
    rw [hN_eq] at hxN
    exact hxN
  -- The `2`-subgroup `P = O₂(M)` of `Ĥ` is contained in a Sylow `2`-subgroup
  -- `R` of `Ĥ`; since all Sylow subgroups of `Ĥ` are conjugate to `S`, the
  -- centralizer part is transported into `O₂(Ĥ)`.
  let P : Subgroup G := twoCoreOf M
  have hPsubH : P ≤ c.Hhat := by simpa [P] using hPleHhat
  let P' : Subgroup (↥c.Hhat) := P.subgroupOf c.Hhat
  have hP'p : IsPGroup 2 P' := by
    have hPp : IsPGroup 2 P := by
      have hq2 : qCoreOf M 2 = twoCoreOf M := by
        rw [twoCoreOf_eq_piCoreOf_2, qCoreOf_eq_piCoreOf_singleton M 2 Nat.prime_two]
      exact (qCoreOf_isPGroup M 2).of_equiv (MulEquiv.subgroupCongr hq2)
    exact hPp.of_equiv (Subgroup.subgroupOfEquivOfLe hPsubH).symm
  obtain ⟨R, hPR⟩ := IsPGroup.exists_le_sylow (G := ↥c.Hhat) (p := 2) hP'p
  let S' : Sylow 2 (↥c.Hhat) :=
    c.S.subtype ((centralizerSetup_S_le_H c).trans c.H_le_Hhat)
  obtain ⟨h, hR⟩ := MulAction.exists_smul_eq
    (M := ↥c.Hhat) S' R
  let g : G := h
  have hgH : g ∈ c.Hhat := h.property
  have hOnorm : IsNormalIn (twoCoreOf c.Hhat) c.Hhat := by
    have hq2 : twoCoreOf c.Hhat = qCoreOf c.Hhat 2 := by
      rw [twoCoreOf_eq_piCoreOf_2, qCoreOf_eq_piCoreOf_singleton c.Hhat 2 Nat.prime_two]
    simpa [hq2] using qCoreOf_normal_in c.Hhat 2
  have hSinter : (c.S : Subgroup G) ⊓ Subgroup.centralizer (c.U : Set G) =
      twoCoreOf c.Hhat := h26.2.1
  intro x hx
  have hxH : x ∈ c.Hhat := hPsubH hx
  let z : ↥c.Hhat := ⟨x, hxH⟩
  have hzP' : z ∈ P' := hx
  have hzR : z ∈ (R : Subgroup (↥c.Hhat)) := hPR hzP'
  have hzS' : z ∈ (((h • S' : Sylow 2 (↥c.Hhat)) : Subgroup (↥c.Hhat))) := by
    simpa [hR] using hzR
  have hzS_sub : z ∈ (MulAut.conj h • (S' : Subgroup (↥c.Hhat))) := by
    rw [Sylow.coe_subgroup_smul] at hzS'
    exact hzS'
  have hzinvS : (MulAut.conj h)⁻¹ • z ∈ (S' : Subgroup (↥c.Hhat)) :=
    (Subgroup.mem_pointwise_smul_iff_inv_smul_mem
      (a := MulAut.conj h) (S := S') (x := z)).1 hzS_sub
  have hzinv : (h⁻¹ * z * h : ↥c.Hhat) ∈ (S' : Set (↥c.Hhat)) :=
    hzinvS
  let y : G := ((h⁻¹ * z * h : ↥c.Hhat) : G)
  have hyS : y ∈ (c.S : Subgroup G) := by
    have hSmap : (S' : Subgroup (↥c.Hhat)).map c.Hhat.subtype =
        (c.S : Subgroup G) := by
      dsimp [S']
      exact Subgroup.map_subgroupOf_eq_of_le ((centralizerSetup_S_le_H c).trans c.H_le_Hhat)
    rw [← hSmap]
    exact Subgroup.mem_map.mpr ⟨(h⁻¹ * z * h : ↥c.Hhat), hzinv, rfl⟩
  have hgN : g ∈ Subgroup.normalizer (c.U : Set G) :=
    (le_normalizer_of_isNormalIn hUnormH) hgH
  have hxCU : x ∈ Subgroup.centralizer (c.U : Set G) := hPcentU hx
  have hyC : y ∈ Subgroup.centralizer (c.U : Set G) := by
    dsimp [y]
    exact conj_mem_centralizer_of_mem_centralizer_of_mem_normalizer c.U hgN hxCU
  have hyO2 : y ∈ twoCoreOf c.Hhat := by
    have hySC : y ∈ (c.S : Subgroup G) ⊓ Subgroup.centralizer (c.U : Set G) :=
      ⟨hyS, hyC⟩
    rw [hSinter] at hySC
    exact hySC
  have hxeq : x = g * y * g⁻¹ := by
    change x = (h : G) * ((h⁻¹ * z * h : ↥c.Hhat) : G) * (h : G)⁻¹
    simp [z, Subgroup.coe_mul]
    group
  rw [hxeq]
  exact hOnorm.2 g hgH y hyO2

end CFSG.GorensteinWalter
