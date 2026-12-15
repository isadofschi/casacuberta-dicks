/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCaseComponentData.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.NormalSubgroupInvolutionOfOddQuotientImage
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Center
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2PerfectSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QuasisimpleNotTwoGroupQuotient
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17iii
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ComponentNormalOfInvariantPerfectImage
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.NormalOfLinearDerivedModel
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.Defs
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
# Section 4: the component selected in the second case

This module proves `secondCase_componentData`.  The route is:

1. A maximal `M` of the minimal counterexample is a `D`-group.
2. A component `E` of `M` is selected from the nontrivial component layer.
3. The image of `E` in `M / O(M)` is the unique nontrivial perfect
   constituent of the `D`-group model, so `E / Z(E)` is `A₇` or `PSL₂(K)`.
4. The distinguished involution `t` lies in `E` by lifting its odd-kernel
   quotient image back through the odd normal subgroup `O(M)`.
-/

noncomputable section

open scoped Pointwise

namespace CFSG.GorensteinWalter

universe u v

private local instance fact_prime_two : Fact (Nat.Prime 2) := ⟨by decide⟩

/-! ## Local component-layer infrastructure -/

/-- The layer is perfect: every component is perfect and contained in the
layer, so the layer is generated by perfect subgroups of itself. -/
private theorem componentLayerOf_isPerfect {G : Type u} [Group G]
    (N : Subgroup G) :
    Group.IsPerfect (↥(componentLayerOf N)) := by
  apply Subgroup.isPerfect_iff.mpr
  let L : Subgroup G := componentLayerOf N
  apply le_antisymm
  · exact (Subgroup.commutator_le_sup L L).trans (sup_idem L).le
  · rw [componentLayerOf]
    refine sSup_le ?_
    intro E hE
    have hEperf : Group.IsPerfect E := (Group.isPerfect_def).2 hE.2.2.2.1
    have hEE : ⁅E, E⁆ = E := (Subgroup.isPerfect_iff).mp hEperf
    rw [← hEE]
    exact Subgroup.commutator_mono (le_sSup hE) (le_sSup hE)

/-- The layer of a subgroup is normal in that subgroup. -/
private theorem componentLayer_subgroupOf_normal {G : Type u} [Group G]
    (M : Subgroup G) :
    ((componentLayerOf M).subgroupOf M).Normal := by
  apply Subgroup.normal_subgroupOf_of_le_normalizer (H := M) (N := componentLayerOf M)
  intro m hm
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · exact (componentLayerOf_isNormalIn M).2 m hm x
  · intro hx
    have hback := (componentLayerOf_isNormalIn M).2 m⁻¹ (M.inv_mem hm)
      (m * x * m⁻¹) hx
    simpa [mul_assoc] using hback

/-- A nontrivial layer contains a component. -/
private theorem exists_component_of_componentLayerOf_ne_bot {G : Type u} [Group G]
    (N : Subgroup G) (hE : componentLayerOf N ≠ ⊥) :
    ∃ E : Subgroup G, IsComponentOf E N := by
  by_cases hex : ∃ E : Subgroup G, IsComponentOf E N
  · exact hex
  · exfalso
    apply hE
    rw [componentLayerOf]
    apply le_antisymm
    · refine sSup_le (fun E hcomp => ?_)
      have hEbot : E = ⊥ := by
        by_contra hne
        exact hex ⟨E, hcomp⟩
      rw [hEbot]
    · exact bot_le

/-- The two-group quotient branch of `IsDGroup` cannot contain a component. -/
private theorem component_impossible_of_quotient_isTwoGroup
    {G : Type u} [Group G] [Finite G]
    {N E : Subgroup G} (hE : IsComponentOf E N)
    (hQ : IsPGroup 2 (N ⧸ pPrimeCore 2 N)) : False := by
  let O : Subgroup N := pPrimeCore 2 N
  have hOcop : Nat.Coprime 2 (Nat.card O) := by
    simpa [O] using pPrimeCore_coprime_card (p := 2) (G := N)
  have hOodd : Odd (Nat.card O) := Nat.coprime_two_left.mp hOcop
  have hOsolv : Group.IsSolvable O := odd_order_theorem O hOodd
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Group.IsNilpotent (N ⧸ O) :=
    IsPGroup.isNilpotent (by simpa [O] using hQ)
  have hQsolv : Group.IsSolvable (N ⧸ O) := inferInstance
  let : O.Normal := by
    dsimp [O]
    infer_instance
  let : Group.IsSolvable O := hOsolv
  let : Group.IsSolvable (N ⧸ O) := hQsolv
  have hNsolv : Group.IsSolvable N :=
    isSolvable_of_normal_subgroup_and_quotient O
  let : Group.IsSolvable N := hNsolv
  let : Group.IsSolvable (E.subgroupOf N) := inferInstance
  have hEsolv : Group.IsSolvable E :=
    isSolvable_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hE.1)
  let : Nontrivial E := hE.2.2.1
  let : Group.IsPerfect E :=
    ⟨by simpa [derivedSubgroup] using hE.2.2.2.1⟩
  exact Group.IsPerfect.not_isSolvable E hEsolv

/-- Every involution of a finite group lies in a normal subgroup of odd
index. -/
private theorem involution_mem_normal_odd_index_local
    {Q : Type u} [Group Q] [Finite Q]
    (L : Subgroup Q) [L.Normal] (hLindex : Odd L.index)
    {x : Q} (hx : IsInvolution x) : x ∈ L := by
  let pi : Q →* Q ⧸ L := QuotientGroup.mk' L
  have hquotOdd : Odd (Nat.card (Q ⧸ L)) := by
    simpa only [Subgroup.index_eq_card] using hLindex
  have hsquare : (pi x) ^ 2 = 1 := by
    simpa using congrArg pi hx.2
  have hone : pi x = 1 :=
    eq_one_of_sq_eq_one_of_coprime_two hquotOdd.coprime_two_left hsquare
  exact (QuotientGroup.eq_one_iff (N := L) x).mp hone

/-- The quotient image of an involution is an involution. -/
private theorem quotient_involution_of_involution
    {Q : Type u} [Group Q]
    (N : Subgroup Q) [N.Normal] (hNodd : Odd (Nat.card N))
    {x : Q} (hx : IsInvolution x) :
    IsInvolution (QuotientGroup.mk' N x) := by
  constructor
  · intro hqx
    have hxN : x ∈ N :=
      (QuotientGroup.eq_one_iff (N := N) x).mp hqx
    let xN : N := ⟨x, hxN⟩
    have hxNI : IsInvolution xN := by
      constructor
      · intro hone
        exact hx.1 (congrArg Subtype.val hone)
      · exact Subtype.ext hx.2
    have hxNOrder : orderOf xN = 2 :=
      orderOf_eq_prime hxNI.2 hxNI.1
    have htwo : 2 ∣ Nat.card N := by
      rw [← hxNOrder]
      exact orderOf_dvd_natCard xN
    exact hNodd.not_two_dvd_nat htwo
  · simpa using congrArg (QuotientGroup.mk' N) hx.2

private def a7a : Equiv.Perm (Fin 7) := Equiv.swap (0 : Fin 7) 1 * Equiv.swap 1 2
private def a7b : Equiv.Perm (Fin 7) := Equiv.swap (0 : Fin 7) 1 * Equiv.swap 2 3

private lemma a7a_mem : a7a ∈ alternatingGroup (Fin 7) := by
  change Equiv.Perm.sign a7a = 1
  rw [a7a, Equiv.Perm.sign_mul, Equiv.Perm.sign_swap (by decide : (0 : Fin 7) ≠ 1),
    Equiv.Perm.sign_swap (by decide : (1 : Fin 7) ≠ 2)]
  norm_num

private lemma a7b_mem : a7b ∈ alternatingGroup (Fin 7) := by
  change Equiv.Perm.sign a7b = 1
  rw [a7b, Equiv.Perm.sign_mul, Equiv.Perm.sign_swap (by decide : (0 : Fin 7) ≠ 1),
    Equiv.Perm.sign_swap (by decide : (2 : Fin 7) ≠ 3)]
  norm_num

private lemma a7_not_comm : ¬ IsMulCommutative (alternatingGroup (Fin 7)) := by
  intro h
  have h1 : (⟨a7a, a7a_mem⟩ : alternatingGroup (Fin 7)) * ⟨a7b, a7b_mem⟩ =
      ⟨a7b, a7b_mem⟩ * ⟨a7a, a7a_mem⟩ := h.is_comm.comm _ _
  have h2 : a7a * a7b ≠ a7b * a7a := by
    decide
  exact h2 (by
    apply_fun (fun x : alternatingGroup (Fin 7) => (x : Equiv.Perm (Fin 7))) at h1
    simpa [Subgroup.coe_mul] using h1)

/-- The center of `A₇` is trivial. -/
private lemma center_eq_bot_alternatingGroupSeven :
    Subgroup.center (alternatingGroup (Fin 7)) = ⊥ := by
  have hsimple : IsSimpleGroup (alternatingGroup (Fin 7)) :=
    alternatingGroup.isSimpleGroup (by norm_num)
  rcases (@IsSimpleGroup.eq_bot_or_eq_top_of_normal _ _ hsimple
      (Subgroup.center (alternatingGroup (Fin 7))) inferInstance) with hbot | htop
  · exact hbot
  · exfalso
    have hcomm : IsMulCommutative (alternatingGroup (Fin 7)) := by
      refine ⟨⟨fun x y => ?_⟩⟩
      have hx : (x : alternatingGroup (Fin 7)) ∈ Subgroup.center (alternatingGroup (Fin 7)) := by
        rw [htop]
        trivial
      exact (Subgroup.mem_center_iff.mp hx y).symm
    exact a7_not_comm hcomm

/-- The image of the center under a group equivalence is the center. -/
public lemma map_center_eq_center_of_mulEquiv
    {A B : Type u} [Group A] [Group B]
    (e : A ≃* B) :
    (Subgroup.center A).map e.toMonoidHom = Subgroup.center B := by
  apply le_antisymm
  · intro x hx
    rcases hx with ⟨y, hy, rfl⟩
    exact (Subgroup.centerCongr e ⟨y, hy⟩).2
  · intro x hx
    refine ⟨e.symm x, ?_, ?_⟩
    · exact ((Subgroup.centerCongr e).symm ⟨x, hx⟩).2
    · exact e.apply_symm_apply x

/-- If the image of a quasisimple component modulo an odd normal kernel is
isomorphic to a centerless group, then the component's odd core is exactly
its center and the central quotient is that centerless group. -/
private theorem quasisimple_center_quotient_of_simple_image
    {H : Type u} [Group H] [Finite H]
    (E : Subgroup H) (hEq : IsQuasisimple E)
    (O : Subgroup H) [O.Normal] (hOodd : Odd (Nat.card O))
    (S : Type v) [Group S] [Finite S]
    (hScenter : Subgroup.center S = ⊥)
    (e : E.map (QuotientGroup.mk' O) ≃* S) :
    pPrimeCore 2 E = Subgroup.center E ∧
      Nonempty (E ⧸ Subgroup.center E ≃* S) := by
  classical
  let g : E →* E.map (QuotientGroup.mk' O) :=
    ((QuotientGroup.mk' O).comp E.subtype).codRestrict
      (E.map (QuotientGroup.mk' O)) (fun x =>
      Subgroup.mem_map.mpr ⟨x, x.2, rfl⟩)
  have hgsurj : Function.Surjective g := by
    intro y
    rcases Subgroup.mem_map.mp y.2 with ⟨x, hx, hyq⟩
    refine ⟨⟨x, hx⟩, ?_⟩
    apply Subtype.ext
    simpa [g] using hyq
  let f : E →* S := e.toMonoidHom.comp g
  have hfsurj : Function.Surjective f := e.surjective.comp hgsurj
  let N : Subgroup E := f.ker
  have hNleO : N ≤ O.comap E.subtype := by
    intro x hx
    rw [Subgroup.mem_comap]
    have hf1 : (QuotientGroup.mk' O) (E.subtype x) = 1 := by
      have hcomp : e.toMonoidHom (g x) = 1 := MonoidHom.mem_ker.mp hx
      exact congrArg Subtype.val (e.injective (by simpa using hcomp))
    exact (QuotientGroup.eq_one_iff (N := O) (E.subtype x)).mp hf1
  have hNodd : Odd (Nat.card N) := by
    have hNleOcard : Nat.card N ∣ Nat.card (O.comap E.subtype) :=
      Subgroup.card_dvd_of_le hNleO
    have hOcomap_dvd : Nat.card (O.comap E.subtype) ∣ Nat.card O :=
      Subgroup.card_comap_dvd_of_injective O E.subtype E.subtype_injective
    exact Odd.of_dvd_nat hOodd (hNleOcard.trans hOcomap_dvd)
  have hNcop : Nat.Coprime 2 (Nat.card N) := Nat.coprime_two_left.mpr hNodd
  have hNleCore : N ≤ pPrimeCore 2 E := le_sSup ⟨inferInstance, hNcop⟩
  have hZleN : Subgroup.center E ≤ N := by
    intro x hx
    apply MonoidHom.mem_ker.mpr
    have hxcentS : e.toMonoidHom (g x) ∈ Subgroup.center S := by
      rw [Subgroup.mem_center_iff]
      intro y
      rcases hfsurj y with ⟨z, rfl⟩
      have hcommE : z * x = x * z := (Subgroup.mem_center_iff.mp hx z)
      have hf : f (z * x) = f (x * z) := congrArg f hcommE
      simpa [f, g, map_mul] using hf
    have hxbot : e.toMonoidHom (g x) ∈ (⊥ : Subgroup S) := by
      simpa [hScenter] using hxcentS
    exact Subgroup.mem_bot.mp hxbot
  have hP_le_N : pPrimeCore 2 E ≤ N :=
    (pPrimeCore_le_center_of_isQuasisimple hEq).trans hZleN
  have hN_eq_core : N = pPrimeCore 2 E := le_antisymm hNleCore hP_le_N
  have hcore_eq : pPrimeCore 2 E = Subgroup.center E :=
    le_antisymm (pPrimeCore_le_center_of_isQuasisimple hEq)
      (hZleN.trans hNleCore)
  have hker : N = Subgroup.center E := hN_eq_core.trans hcore_eq
  let eQuot : E ⧸ f.ker ≃* S :=
    QuotientGroup.quotientKerEquivOfSurjective f hfsurj
  exact ⟨hcore_eq,
    ⟨(QuotientGroup.quotientMulEquivOfEq (M := Subgroup.center E) (N := f.ker) hker.symm).trans
      eQuot⟩⟩

/-- Transport a central-quotient model of `E.subgroupOf M` to the ambient
component `E`. -/
private theorem component_centerQuotient_transport
    {G : Type u} [Group G] [Finite G]
    {M E : Subgroup G} (hE : IsComponentOf E M)
    (S : Type u) [Group S] [Finite S] :
    Nonempty (((E.subgroupOf M) ⧸ Subgroup.center (E.subgroupOf M)) ≃* S) →
      Nonempty ((E ⧸ Subgroup.center E) ≃* S) := by
  intro hmodel
  let eEi : E.subgroupOf M ≃* E := Subgroup.subgroupOfEquivOfLe hE.1
  exact ⟨(QuotientGroup.congr (Subgroup.center (E.subgroupOf M))
    (Subgroup.center E) eEi (map_center_eq_center_of_mulEquiv eEi)).symm.trans
      hmodel.some⟩

/-- Convert normality of `E.subgroupOf M` inside `M` into the ambient
`IsNormalIn E M`. -/
private theorem normal_ambient_of_normal_subgroupOf
    {G : Type u} [Group G] {M E : Subgroup G} (hE : E ≤ M)
    (hEi : (E.subgroupOf M).Normal) :
    IsNormalIn E M := by
  refine ⟨hE, ?_⟩
  intro m hm e he
  have hnormal : ∀ (a b : G), a ∈ E → b ∈ M → b * a * b⁻¹ ∈ E :=
    (Subgroup.normal_subgroupOf_iff (H := E) (K := M) hE).mp hEi
  exact hnormal e m he hm

/-- The ambient center of `E` is odd when the odd part of the local subgroup
is exactly its local center. -/
private theorem center_odd_of_core_eq_center
    {G : Type u} [Group G] [Finite G]
    {M E : Subgroup G} (hE : E ≤ M)
    (hcore : pPrimeCore 2 (E.subgroupOf M) = Subgroup.center (E.subgroupOf M)) :
    Odd (Nat.card (Subgroup.center E)) := by
  let Ei : Subgroup M := E.subgroupOf M
  have hcopEi : Nat.Coprime 2 (Nat.card (Subgroup.center Ei)) := by
    have hcop : Nat.Coprime 2 (Nat.card (pPrimeCore 2 Ei)) :=
      pPrimeCore_coprime_card (p := 2) (G := Ei)
    simpa [Ei, hcore] using hcop
  have hoddEi : Odd (Nat.card (Subgroup.center Ei)) := Nat.coprime_two_left.mp hcopEi
  let eEi : Ei ≃* E := Subgroup.subgroupOfEquivOfLe hE
  have hcard : Nat.card (Subgroup.center Ei) = Nat.card (Subgroup.center E) :=
    Nat.card_congr (Subgroup.centerCongr eEi).toEquiv
  exact hcard ▸ hoddEi

/-- The selected component of the second-case maximal subgroup, together
with the odd-core quotient machinery. -/
public theorem secondCase_componentData
    {G : Type u} [Group G] [Finite G]
    (hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (w : SecondCaseWitness c) :
    Nonempty (SecondCaseComponentData w) := by
  classical
  let M : Subgroup G := w.M
  have hMmax : IsCoatom M := w.M_maximal
  have hD : IsDGroup (↥M) := properSubgroups_areDGroups hmin M hMmax.ne_top
  have htcM : c.t ∈ M := (componentLayerOf_isNormalIn M).1 w.t_mem_componentLayer
  have hLayer_ne : componentLayerOf M ≠ ⊥ := by
    intro hbot
    have htbot : c.t ∈ (⊥ : Subgroup G) := by
      rw [← hbot]
      exact w.t_mem_componentLayer
    exact c.t_involution.1 (Subgroup.mem_bot.mp htbot)
  obtain ⟨E, hE⟩ := exists_component_of_componentLayerOf_ne_bot M hLayer_ne
  let Ei : Subgroup M := E.subgroupOf M
  have hEi_ne : Ei ≠ ⊥ := by
    intro hbot
    have hmap : Ei.map M.subtype = E := Subgroup.map_subgroupOf_eq_of_le hE.1
    rw [hbot, Subgroup.map_bot] at hmap
    exact (Subgroup.nontrivial_iff_ne_bot E).mp hE.2.2.1 hmap.symm
  have hEi_perf : Group.IsPerfect Ei := by
    let eEi : Ei ≃* E := Subgroup.subgroupOfEquivOfLe hE.1
    let : Group.IsPerfect E := (Group.isPerfect_def).2 hE.2.2.2.1
    exact Group.IsPerfect.ofSurjective (f := eEi.symm.toMonoidHom) eEi.symm.surjective
  have hEisn : Ei.IsSubnormal := hE.2.1
  have hEtopComp : IsComponentOf Ei (⊤ : Subgroup M) :=
    fstar_isComponentOf_subgroupOf_top hE
  have hEq : IsQuasisimple Ei :=
    isQuasisimple_mulEquiv_local (Subgroup.subgroupOfEquivOfLe hE.1).symm hE.2.2
  let O : Subgroup M := pPrimeCore 2 M
  let : O.Normal := by dsimp [O]; infer_instance
  have hOodd : Odd (Nat.card O) := by
    have hcop : Nat.Coprime 2 (Nat.card O) := by
      simpa [O] using pPrimeCore_coprime_card (p := 2) (G := M)
    exact Nat.coprime_two_left.mp hcop
  have hOsolv : Group.IsSolvable O := odd_order_theorem O hOodd
  let q : M →* M ⧸ O := QuotientGroup.mk' O
  let Ebar : Subgroup (M ⧸ O) := Ei.map q
  let tM : M := ⟨c.t, htcM⟩
  have htM : IsInvolution tM := by
    constructor
    · intro h1
      exact c.t_involution.1 (Subtype.ext_iff.mp h1)
    · exact Subtype.ext (by simpa [pow_two] using c.t_involution.2)
  have htqM : IsInvolution (q tM) :=
    quotient_involution_of_involution O hOodd htM
  rcases hD with ⟨_hSylow, htwo⟩ | ⟨_hSylow, hA7⟩ |
    ⟨_hSylow, K, hK, L, hLnormal, hLindex, hLmodel⟩
  · exfalso
    exact component_impossible_of_quotient_isTwoGroup hE htwo
  · -- The `A₇` quotient branch.
    have hEbar_ne : Ebar ≠ ⊥ := by
      intro hbot
      have hEi_le_O : Ei ≤ O := by
        have hker : Ei ≤ q.ker := (Subgroup.map_eq_bot_iff (H := Ei) (f := q)).mp hbot
        simpa [q, QuotientGroup.ker_mk'] using hker
      let : Group.IsSolvable O := hOsolv
      have : Group.IsSolvable Ei := by
        have : Group.IsSolvable (Ei.subgroupOf O) := inferInstance
        exact isSolvable_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hEi_le_O)
      have hE_solv : Group.IsSolvable E := by
        let eEi : Ei ≃* E := Subgroup.subgroupOfEquivOfLe hE.1
        exact isSolvable_of_mulEquiv eEi
      have : Nontrivial E := hE.2.2.1
      have : Group.IsPerfect E := (Group.isPerfect_def).2 hE.2.2.2.1
      exact Group.IsPerfect.not_isSolvable E hE_solv
    have hEbar_perf : Group.IsPerfect Ebar := perfect_map_subgroup Ei q hEi_perf
    have hEbar_sn : Ebar.IsSubnormal :=
      hEisn.map (QuotientGroup.mk'_surjective O)
    have hsimpleQ : IsSimpleGroup (M ⧸ O) :=
      (MulEquiv.isSimpleGroup_congr hA7.some).mpr
        (alternatingGroup.isSimpleGroup (by norm_num))
    have hEbar_top : Ebar = ⊤ := by
      rcases Subgroup.IsSubnormal.eq_bot_or_top_of_isSimpleGroup
        hsimpleQ hEbar_sn with hbot | htop
      · exact False.elim (hEbar_ne hbot)
      · exact htop
    have hEbar_normal : Ebar.Normal := by
      rw [hEbar_top]
      infer_instance
    have hEi_normal : Ei.Normal :=
      component_normal_of_nontrivial_perfect_normal_image
        Ei hEtopComp q hEbar_ne hEbar_perf hEbar_normal
    let eEbar : Ebar ≃* alternatingGroup (Fin 7) :=
      (MulEquiv.subgroupCongr hEbar_top).trans (Subgroup.topEquiv.trans hA7.some)
    let eEbarULift : Ebar ≃* ULift.{u} (alternatingGroup (Fin 7)) :=
      eEbar.trans MulEquiv.ulift.symm
    have hcenterULift :
        Subgroup.center (ULift.{u} (alternatingGroup (Fin 7))) = ⊥ :=
      center_eq_bot_of_mulEquiv
        (MulEquiv.ulift : ULift.{u} (alternatingGroup (Fin 7)) ≃*
          alternatingGroup (Fin 7))
        center_eq_bot_alternatingGroupSeven
    have hmodel := quasisimple_center_quotient_of_simple_image
      Ei hEq O hOodd (ULift.{u} (alternatingGroup (Fin 7)))
      hcenterULift eEbarULift
    have hmodelA7 : Nonempty ((E ⧸ Subgroup.center E) ≃*
        alternatingGroup (Fin 7)) :=
      ⟨(component_centerQuotient_transport hE
        (ULift.{u} (alternatingGroup (Fin 7))) hmodel.2).some.trans
          MulEquiv.ulift⟩
    have htEi : tM ∈ Ei :=
      involution_mem_normal_subgroup_of_quotient_mem_map_odd_kernel
        Ei O hEi_normal (by dsimp [O]; infer_instance) hOodd htM (by
          change q tM ∈ Ebar
          rw [hEbar_top]
          trivial)
    have htE : c.t ∈ E := Subgroup.mem_subgroupOf.mp htEi
    exact ⟨⟨E, hE, htE,
      ComponentQuotientModel.alternating hmodelA7,
      normal_ambient_of_normal_subgroupOf hE.1 hEi_normal,
      center_odd_of_core_eq_center hE.1 hmodel.1⟩⟩
  · -- The linear quotient branch: `PSL₂(K)` or `PGL₂(K)`.
    rcases hLmodel with hPSL | hPGL
    · rcases hPSL with ⟨eL⟩
      have hIm := perfect_subnormal_image_le_normal_odd_index
        Ei hEi_perf hEi_ne hEisn O hOsolv L hLnormal hLindex
      have hEbar_ne : Ebar ≠ ⊥ := hIm.1
      have hEbar_perf : Group.IsPerfect Ebar := hIm.2.1
      have hEbar_sn : Ebar.IsSubnormal := hIm.2.2.1
      have hEbarL : Ebar ≤ L := hIm.2.2.2
      let EL : Subgroup L := Ebar.subgroupOf L
      have hEL_ne : EL ≠ ⊥ := by
        intro hbot
        have hmap : EL.map L.subtype = Ebar :=
          Subgroup.map_subgroupOf_eq_of_le hEbarL
        rw [hbot, Subgroup.map_bot] at hmap
        exact hEbar_ne hmap.symm
      have hEL_perf : Group.IsPerfect EL := by
        let eEL : EL ≃* Ebar := Subgroup.subgroupOfEquivOfLe hEbarL
        let : Group.IsPerfect Ebar := hEbar_perf
        exact Group.IsPerfect.ofSurjective (f := eEL.symm.toMonoidHom) eEL.symm.surjective
      have hEL_sn : EL.IsSubnormal := hEbar_sn.subgroupOf
      let J : Subgroup (PSL2 K) := EL.map eL.toMonoidHom
      have hJ_ne : J ≠ ⊥ := by
        exact (Subgroup.map_eq_bot_iff_of_injective
          (H := EL) (f := eL.toMonoidHom) eL.injective).not.mpr hEL_ne
      have hJ_perf : Group.IsPerfect J := perfect_map_subgroup EL eL.toMonoidHom hEL_perf
      have hJ_sn : J.IsSubnormal := hEL_sn.map eL.surjective
      have hJtop := psl2_perfect_subnormal_eq_top K hK J hJ_ne hJ_perf hJ_sn
      have hEL_top : EL = ⊤ := by
        have hmap : (EL.map eL.toMonoidHom) = ⊤ := by
          have hJ : J = ⊤ := hJtop.2
          simpa [J] using hJ
        apply (Subgroup.map_injective (f := eL.toMonoidHom) eL.injective)
        simpa [J] using hmap
      have hEbar_L : Ebar = L := by
        apply le_antisymm hEbarL
        intro x hxL
        have hxEL : (⟨x, hxL⟩ : L) ∈ EL := by
          rw [hEL_top]
          trivial
        exact Subgroup.mem_subgroupOf.mp hxEL
      have hEbar_normal : Ebar.Normal := by
        rw [hEbar_L]
        infer_instance
      have hEi_normal : Ei.Normal :=
        component_normal_of_nontrivial_perfect_normal_image
          Ei hEtopComp q hEbar_ne hEbar_perf hEbar_normal
      let eEbar : Ebar ≃* PSL2 K :=
        (MulEquiv.subgroupCongr hEbar_L).trans eL
      have hmodel := quasisimple_center_quotient_of_simple_image
        Ei hEq O hOodd (PSL2 K) (psl2_center_eq_bot K) eEbar
      have htqE : q tM ∈ Ebar := by
        rw [hEbar_L]
        have : L.Normal := hLnormal
        exact involution_mem_normal_odd_index_local L hLindex htqM
      have htEi : tM ∈ Ei :=
        involution_mem_normal_subgroup_of_quotient_mem_map_odd_kernel
          Ei O hEi_normal (by dsimp [O]; infer_instance) hOodd htM htqE
      have htE : c.t ∈ E := Subgroup.mem_subgroupOf.mp htEi
      exact ⟨⟨E, hE, htE,
        ComponentQuotientModel.projectiveSpecialLinear K hK
          (component_centerQuotient_transport hE (PSL2 K) hmodel.2),
        normal_ambient_of_normal_subgroupOf hE.1 hEi_normal,
        center_odd_of_core_eq_center hE.1 hmodel.1⟩⟩
    · rcases hPGL with ⟨eL⟩
      have hcenter := quasisimple_component_kernel_eq_center_and_quotient_psl2
        Ei hEq hEisn O hOsolv K hK L hLnormal hLindex eL
      let f : Ei →* Ebar :=
        (q.comp Ei.subtype).codRestrict Ebar (fun x =>
          Subgroup.mem_map.mpr ⟨x, x.2, rfl⟩)
      have hker_eq : f.ker = Subgroup.center Ei := by
        simpa [f] using hcenter.1
      have hker_le_O : f.ker ≤ O.comap Ei.subtype := by
        intro x hx
        rw [Subgroup.mem_comap]
        have hf1 : f x = 1 := MonoidHom.mem_ker.mp hx
        have hq1 : q (Ei.subtype x) = 1 := congrArg Subtype.val hf1
        exact (QuotientGroup.eq_one_iff (N := O) (Ei.subtype x)).mp hq1
      have hker_odd : Odd (Nat.card f.ker) := by
        have hlecard : Nat.card f.ker ∣ Nat.card (O.comap Ei.subtype) :=
          Subgroup.card_dvd_of_le hker_le_O
        have hOcomap_dvd : Nat.card (O.comap Ei.subtype) ∣ Nat.card O :=
          Subgroup.card_comap_dvd_of_injective O Ei.subtype Ei.subtype_injective
        exact Odd.of_dvd_nat hOodd (hlecard.trans hOcomap_dvd)
      have hker_cop : Nat.Coprime 2 (Nat.card f.ker) :=
        Nat.coprime_two_left.mpr hker_odd
      have hker_le_core : f.ker ≤ pPrimeCore 2 Ei := le_sSup ⟨inferInstance, hker_cop⟩
      have hcore_le_center : pPrimeCore 2 Ei ≤ Subgroup.center Ei :=
        pPrimeCore_le_center_of_isQuasisimple hEq
      have hcore_eq_center : pPrimeCore 2 Ei = Subgroup.center Ei := by
        apply le_antisymm hcore_le_center
        simpa [hker_eq] using hker_le_core
      let LE : Subgroup M := (componentLayerOf M).subgroupOf M
      have hLE_normal : LE.Normal := componentLayer_subgroupOf_normal M
      have hLE_perf : Group.IsPerfect LE := by
        let eLE : LE ≃* componentLayerOf M :=
          Subgroup.subgroupOfEquivOfLe (componentLayerOf_isNormalIn M).1
        let : Group.IsPerfect (componentLayerOf M) := componentLayerOf_isPerfect M
        exact Group.IsPerfect.ofSurjective (f := eLE.symm.toMonoidHom) eLE.symm.surjective
      have hLE_ne : LE ≠ ⊥ := by
        intro hbot
        have hEi_le_LE : Ei ≤ LE := by
          intro x hx
          exact Subgroup.mem_subgroupOf.mpr
            ((le_sSup (s := {E' : Subgroup G | IsComponentOf E' M}) hE)
              (Subgroup.mem_subgroupOf.mp hx))
        have hEi_bot : Ei = ⊥ := le_bot_iff.mp (hEi_le_LE.trans (le_of_eq hbot))
        exact hEi_ne hEi_bot
      have hLE_sn : LE.IsSubnormal := hLE_normal.isSubnormal
      let LEbar : Subgroup (M ⧸ O) := LE.map q
      obtain ⟨_, hLEbar_ne, hLEbar_perf, hLEbar_sn, hLEbarL, hJLE⟩ :=
        perfect_subnormal_component_image_in_pgl2
          LE hLE_perf hLE_ne hLE_sn O hOsolv K hK L hLnormal hLindex eL
      obtain ⟨_, hEbar_ne, hEbar_perf, hEbar_sn, hEbarL, hJE⟩ :=
        perfect_subnormal_component_image_in_pgl2
          Ei hEi_perf hEi_ne hEisn O hOsolv K hK L hLnormal hLindex eL
      have hEbar_normal : Ebar.Normal :=
        normal_of_subgroupOf_map_eq_commutator L Ebar hLnormal hEbarL eL hJE
      have hEi_normal : Ei.Normal :=
        component_normal_of_nontrivial_perfect_normal_image
          Ei hEtopComp q hEbar_ne hEbar_perf hEbar_normal
      have hLEbar_le_Ebar : LEbar ≤ Ebar := by
        intro x hx
        have hxL : x ∈ L := hLEbarL hx
        let xL : L := ⟨x, hxL⟩
        have hxJ : eL xL ∈ commutator (PGL2 K) := by
          have hxLL : (⟨x, hxL⟩ : L) ∈ LEbar.subgroupOf L := hx
          have hmem : eL xL ∈ (LEbar.subgroupOf L).map eL.toMonoidHom :=
            Subgroup.mem_map.mpr ⟨⟨x, hxL⟩, hxLL, rfl⟩
          rw [← hJLE]
          exact hmem
        have hmemE : eL xL ∈ (Ebar.subgroupOf L).map eL.toMonoidHom := by
          rw [hJE]
          exact hxJ
        rcases Subgroup.mem_map.mp hmemE with ⟨y, hy, hyeq⟩
        exact Subgroup.mem_subgroupOf.mp (by simpa [eL.injective hyeq] using hy)
      have htqE : q tM ∈ Ebar := by
        have htLE : tM ∈ LE := by
          exact Subgroup.mem_subgroupOf.mpr w.t_mem_componentLayer
        exact hLEbar_le_Ebar (Subgroup.mem_map.mpr ⟨tM, htLE, rfl⟩)
      have htEi : tM ∈ Ei :=
        involution_mem_normal_subgroup_of_quotient_mem_map_odd_kernel
          Ei O hEi_normal (by dsimp [O]; infer_instance) hOodd htM htqE
      have htE : c.t ∈ E := Subgroup.mem_subgroupOf.mp htEi
      exact ⟨⟨E, hE, htE,
        ComponentQuotientModel.projectiveSpecialLinear K hK
          (component_centerQuotient_transport hE (PSL2 K) hcenter.2),
        normal_ambient_of_normal_subgroupOf hE.1 hEi_normal,
        center_odd_of_core_eq_center hE.1 hcore_eq_center⟩⟩

end CFSG.GorensteinWalter
