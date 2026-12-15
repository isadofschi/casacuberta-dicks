/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section6C.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.ReeOrder.JT.AuxGroup
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4G
public import CFSG.Walter.ReeOrder.JT.Section4IA
public import CFSG.Walter.ReeOrder.JT.Section6B
public import Mathlib
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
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
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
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
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.Defs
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
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.CategoryTheory.Limits.Shapes.ZeroObjects
public import Mathlib.CategoryTheory.Preadditive.Schur
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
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
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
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
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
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
public import Mathlib.GroupTheory.Perm.List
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
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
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
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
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
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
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
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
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
public import Mathlib.RingTheory.TotallySplit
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
public import Mathlib.Topology.Order.Hom.Esakia
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Walter.JT

open scoped IsMulCommutative Pointwise MatrixGroups
open CFSG

variable {G : Type} [Group G] [Finite G]

section General

variable {X : Type*} [Group X] [Finite X]

theorem mem_of_pow_eq_one_of_normal {p : ℕ} [Fact p.Prime] {H N : Subgroup X} (hNH : N ≤ H)
    (hNn : ∀ x ∈ H, x ∈ Subgroup.normalizer (N : Set X)) (hNp : IsPGroup p N) {m : ℕ}
    (hcard : Nat.card H = Nat.card N * m) (hm : Nat.Coprime m p) {y : X} (hy : y ∈ H) {n : ℕ}
    (hyn : y ^ p ^ n = 1) : y ∈ N := by
  have hyp : IsPGroup p (Subgroup.zpowers y) := by
    obtain ⟨k, -, hk⟩ := (Nat.dvd_prime_pow (Fact.out : p.Prime)).mp
      (orderOf_dvd_of_pow_eq_one hyn)
    exact IsPGroup.of_card (by rw [Nat.card_zpowers, hk])
  have hZ := hyp.to_sup_of_normal_right' hNp ((Subgroup.zpowers_le).mpr (hNn y hy))
  set Z := Subgroup.zpowers y ⊔ N with hZdef
  have hZH : Z ≤ H := sup_le ((Subgroup.zpowers_le).mpr hy) hNH
  obtain ⟨j, hj⟩ := hZ.exists_card_eq
  have h1 : Nat.card Z ∣ Nat.card N * m := hcard ▸ Subgroup.card_dvd_of_le hZH
  have h2 : Nat.card Z ∣ Nat.card N :=
    Nat.Coprime.dvd_of_dvd_mul_right (by rw [hj]; exact Nat.Coprime.pow_left j hm.symm) h1
  have heq : N = Z := Subgroup.eq_of_le_of_card_ge le_sup_right
    (Nat.le_of_dvd Nat.card_pos h2)
  rw [heq]
  exact Subgroup.mem_sup_left (Subgroup.mem_zpowers y)

end General

namespace BorelData

variable {h : JTHyp G} (b : BorelData h)

theorem card_mul_sq (K : Subgroup G) (htK : h.t ∈ Subgroup.normalizer (K : Set G))
    (hτK : b.τ ∈ Subgroup.normalizer (K : Set G)) (hK : Odd (Nat.card K)) :
    Nat.card K * Nat.card (K ⊓ Subgroup.centralizer ({h.t} : Set G) ⊓
        Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) ^ 2 =
      Nat.card (K ⊓ Subgroup.centralizer ({h.t} : Set G) : Subgroup G) *
        Nat.card (K ⊓ Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) *
        Nat.card (K ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) : Subgroup G) :=
  card_mul_card_sq_eq_mul h.t_mul_t b.τ_mul_τ h.t_ne_one b.τ_ne_one (Ne.symm b.τ_ne_t)
    b.τ_comm_t.symm K htK hτK hK

theorem orderOf_eq_two {u : G} (hu : u = h.t ∨ u = b.τ ∨ u = h.t * b.τ) : orderOf u = 2 := by
  rcases hu with rfl | rfl | rfl
  · exact h.orderOf_t
  · exact b.orderOf_τ
  · refine orderOf_eq_prime ?_ ?_
    · rw [pow_two]
      calc h.t * b.τ * (h.t * b.τ) = h.t * (b.τ * h.t) * b.τ := by group
        _ = h.t * (h.t * b.τ) * b.τ := by rw [b.τ_comm_t]
        _ = (h.t * h.t) * (b.τ * b.τ) := by group
        _ = 1 := by rw [h.t_mul_t, b.τ_mul_τ, one_mul]
    · intro h0
      apply b.τ_ne_t
      calc b.τ = h.t⁻¹ * (h.t * b.τ) := by group
        _ = h.t := by rw [h0, mul_one, inv_eq_of_mul_eq_one_right h.t_mul_t]

theorem C_le_centralizer {u : G} (hu : u = h.t ∨ u = b.τ ∨ u = h.t * b.τ) :
    b.C ≤ Subgroup.centralizer ({u} : Set G) := by
  intro x hx
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  rcases hu with rfl | rfl | rfl
  · exact b.C_comm_t hx
  · exact b.C_comm x hx
  · calc x * (h.t * b.τ) = (x * h.t) * b.τ := by group
      _ = (h.t * x) * b.τ := by rw [b.C_comm_t hx]
      _ = h.t * (x * b.τ) := by group
      _ = h.t * (b.τ * x) := by rw [b.C_comm x hx]
      _ = h.t * b.τ * x := by group

theorem mem_normalizer_inf {K : Subgroup G} {u v : G}
    (huK : u ∈ Subgroup.normalizer (K : Set G)) (huv : u * v = v * u) :
    u ∈ Subgroup.normalizer ((K ⊓ Subgroup.centralizer ({v} : Set G) : Subgroup G) : Set G) := by
  refine mem_normalizer_of_conj_mem fun y hy => Subgroup.mem_inf.mpr ⟨?_, ?_⟩
  · exact (Subgroup.mem_normalizer_iff.mp huK y).mp hy.1
  · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hyv := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2
    have h1 : Commute v u := huv.symm
    have h2 : Commute v y := hyv.symm
    exact ((h1.mul_right h2).mul_right h1.inv_right).symm.eq

variable (hp : h.p ≠ 2) (hq5 : h.q % 8 = 5) (hp3 : h.p ≠ 3)
include hp hq5 hp3

theorem exists_sylow_normal
    {Y : Subgroup G} (hYodd : Odd (Nat.card Y))
    (htY : h.t ∈ Subgroup.normalizer (Y : Set G)) (hτY : b.τ ∈ Subgroup.normalizer (Y : Set G))
    (hCY : b.C ≤ Y) :
    ∃ P : Subgroup G, P ≤ Y ∧ IsPGroup h.p P ∧
      (∀ y ∈ Y, ∀ n : ℕ, y ^ h.p ^ n = 1 → y ∈ P) ∧
      Nat.card Y = Nat.card P * Nat.card b.C ∧ ∃ k ≤ 3, Nat.card P = h.q ^ k := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hcp := b.coprime_card_C
  have hc0 : 0 < Nat.card b.C := Nat.card_pos
  have hYu : ∀ u : G, (u = h.t ∨ u = b.τ ∨ u = h.t * b.τ) →
      ∃ e ≤ 1, Nat.card (Y ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) =
        h.q ^ e * Nat.card b.C ∧ (e = 1 → ∃ N : Subgroup G,
          N ≤ Y ⊓ Subgroup.centralizer ({u} : Set G) ∧
          (∀ x ∈ Y ⊓ Subgroup.centralizer ({u} : Set G), x ∈ Subgroup.normalizer (N : Set G)) ∧
          IsPGroup h.p N ∧ Nat.card N = h.q) := by
    intro u hu
    rcases b.card_inf_centralizer hp hq5 hp3 (b.orderOf_eq_two hu) inf_le_right
        (Odd.of_dvd_nat hYodd (Subgroup.card_dvd_of_le inf_le_left))
        (le_inf hCY (b.C_le_centralizer hu)) with h1 | ⟨h1, N, hN⟩
    · exact ⟨0, by norm_num, by rw [h1, pow_zero, one_mul], fun h0 => absurd h0 (by norm_num)⟩
    · exact ⟨1, le_rfl, by rw [h1, pow_one], fun _ => ⟨N, hN⟩⟩
  obtain ⟨e₁, he₁, hc₁, hN₁⟩ := hYu h.t (Or.inl rfl)
  obtain ⟨e₂, he₂, hc₂, hN₂⟩ := hYu b.τ (Or.inr (Or.inl rfl))
  obtain ⟨e₃, he₃, hc₃, hN₃⟩ := hYu (h.t * b.τ) (Or.inr (Or.inr rfl))
  have hYT : Y ⊓ Subgroup.centralizer ({h.t} : Set G) ⊓ Subgroup.centralizer ({b.τ} : Set G) =
      b.C := by
    refine le_antisymm (fun y hy => ?_) (le_inf (le_inf hCY (b.C_le_centralizer (Or.inl rfl)))
      (b.C_le_centralizer (Or.inr (Or.inl rfl))))
    exact b.mem_C_of_commute hp hq5 (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.1.2)
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2)
      (Odd.of_dvd_nat hYodd (Subgroup.orderOf_dvd_natCard _ hy.1.1))
  set k := e₁ + e₂ + e₃ with hkdef
  have hYcard : Nat.card Y = h.q ^ k * Nat.card b.C := by
    have hBW := b.card_mul_sq Y htY hτY hYodd
    rw [hYT, hc₁, hc₂, hc₃] at hBW
    have : Nat.card Y * Nat.card b.C ^ 2 = (h.q ^ k * Nat.card b.C) * Nat.card b.C ^ 2 := by
      rw [hBW, hkdef, pow_add, pow_add]
      ring
    exact Nat.eq_of_mul_eq_mul_right (pow_pos hc0 2) this
  have hT2 : IsPGroup 2 b.T := IsPGroup.of_card (n := 2) (b.isKleinFour_T.card_four.trans
    (by norm_num))
  have hTY : b.T ≤ Subgroup.normalizer (Y : Set G) := by
    intro x hx
    rcases b.mem_T_iff.mp hx with rfl | rfl | rfl | rfl
    · exact Subgroup.mul_mem _ htY hτY
    · exact htY
    · exact hτY
    · exact Subgroup.one_mem _
  have h2Y : ¬ 2 ∣ Nat.card Y := fun h2 =>
    (Nat.not_even_iff_odd.mpr hYodd) (even_iff_two_dvd.mpr h2)
  obtain ⟨P₀, hP₀T⟩ := exists_sylow_normalized_of_coprime hT2 hTY h2Y h.p
  set P := (P₀ : Subgroup Y).map Y.subtype with hPdef
  have hPY : P ≤ Y := Subgroup.map_subtype_le _
  have hPp : IsPGroup h.p P := P₀.isPGroup.map _
  have hPcard : Nat.card P = h.q ^ k := by
    rw [hPdef, Subgroup.card_map_of_injective Y.subtype_injective, P₀.card_eq_multiplicity,
      hYcard, Nat.factorization_mul (pow_ne_zero _ (by
        rw [JTHyp.q_eq]; exact pow_ne_zero _ (Fact.out : h.p.Prime).ne_zero)) hc0.ne',
      Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd
        ((Nat.Prime.coprime_iff_not_dvd Fact.out).mp hcp.symm), add_zero, JTHyp.q_eq, ← pow_mul,
      Nat.Prime.factorization_pow Fact.out, Finsupp.single_eq_same, pow_mul]
  have hPodd : Odd (Nat.card P) := Odd.of_dvd_nat hYodd (Subgroup.card_dvd_of_le hPY)
  have htP : h.t ∈ Subgroup.normalizer (P : Set G) := hP₀T b.t_mem_T
  have hτP : b.τ ∈ Subgroup.normalizer (P : Set G) := hP₀T b.τ_mem_T
  have hPu : ∀ (u : G) (e : ℕ), e ≤ 1 →
      Nat.card (Y ⊓ Subgroup.centralizer ({u} : Set G) : Subgroup G) = h.q ^ e * Nat.card b.C →
      (e = 1 → ∃ N : Subgroup G, N ≤ Y ⊓ Subgroup.centralizer ({u} : Set G) ∧
          (∀ x ∈ Y ⊓ Subgroup.centralizer ({u} : Set G), x ∈ Subgroup.normalizer (N : Set G)) ∧
          IsPGroup h.p N ∧ Nat.card N = h.q) →
      ∃ N : Subgroup G, P ⊓ Subgroup.centralizer ({u} : Set G) ≤ N ∧
        N ≤ Y ⊓ Subgroup.centralizer ({u} : Set G) ∧
        (∀ x ∈ Y ⊓ Subgroup.centralizer ({u} : Set G), x ∈ Subgroup.normalizer (N : Set G)) ∧
        Nat.card N = h.q ^ e := by
    intro u e he hce hNe
    rcases Nat.lt_or_ge e 1 with he0 | he1
    ·
      have he0 : e = 0 := by omega
      refine ⟨⊥, fun y hy => ?_, bot_le, fun x _ => ?_, by rw [he0, pow_zero, Subgroup.card_bot]⟩
      · have hyo : orderOf y ∣ Nat.card b.C := by
          have := Subgroup.orderOf_dvd_natCard _ (show y ∈ Y ⊓ Subgroup.centralizer
            ({u} : Set G) from ⟨hPY hy.1, hy.2⟩)
          rwa [hce, he0, pow_zero, one_mul] at this
        obtain ⟨n, hn⟩ := hPp ⟨y, hy.1⟩
        have hyn : y ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
        have h1 : orderOf y = 1 := Nat.eq_one_of_dvd_coprimes (Nat.Coprime.pow_left n hcp.symm)
          (orderOf_dvd_of_pow_eq_one hyn) hyo
        exact Subgroup.mem_bot.mpr (orderOf_eq_one_iff.mp h1)
      · exact mem_normalizer_of_conj_mem fun y hy => by
          rw [Subgroup.mem_bot] at hy ⊢
          rw [hy, mul_one, mul_inv_cancel]
    · have he1' : e = 1 := by omega
      obtain ⟨N, hNY, hNn, hNp, hNcard⟩ := hNe he1'
      refine ⟨N, fun y hy => ?_, hNY, hNn, by rw [hNcard, he1', pow_one]⟩
      obtain ⟨n, hn⟩ := hPp ⟨y, hy.1⟩
      have hyn : y ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
      exact mem_of_pow_eq_one_of_normal hNY hNn hNp (m := Nat.card b.C)
        (by rw [hce, hNcard, he1', pow_one]) hcp ⟨hPY hy.1, hy.2⟩ hyn
  obtain ⟨N₁, hPN₁, hN₁Y, hN₁n, hN₁c⟩ := hPu h.t e₁ he₁ hc₁ hN₁
  obtain ⟨N₂, hPN₂, hN₂Y, hN₂n, hN₂c⟩ := hPu b.τ e₂ he₂ hc₂ hN₂
  obtain ⟨N₃, hPN₃, hN₃Y, hN₃n, hN₃c⟩ := hPu (h.t * b.τ) e₃ he₃ hc₃ hN₃
  have hPT : P ⊓ Subgroup.centralizer ({h.t} : Set G) ⊓ Subgroup.centralizer ({b.τ} : Set G) =
      ⊥ := by
    rw [eq_bot_iff]
    intro y hy
    have hyC : y ∈ b.C := hYT ▸ (⟨⟨hPY hy.1.1, hy.1.2⟩, hy.2⟩ : y ∈ Y ⊓
      Subgroup.centralizer ({h.t} : Set G) ⊓ Subgroup.centralizer ({b.τ} : Set G))
    have h1 : orderOf y ∣ Nat.card b.C := Subgroup.orderOf_dvd_natCard _ hyC
    obtain ⟨n, hn⟩ := hPp ⟨y, hy.1.1⟩
    have hyn : y ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
    exact Subgroup.mem_bot.mpr (orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes
      (Nat.Coprime.pow_left n hcp.symm) (orderOf_dvd_of_pow_eq_one hyn) h1))
  have hBWP : ∀ P' : Subgroup G, IsPGroup h.p P' → P' ≤ Y →
      h.t ∈ Subgroup.normalizer (P' : Set G) → b.τ ∈ Subgroup.normalizer (P' : Set G) →
      Nat.card P' = Nat.card (P' ⊓ Subgroup.centralizer ({h.t} : Set G) : Subgroup G) *
        Nat.card (P' ⊓ Subgroup.centralizer ({b.τ} : Set G) : Subgroup G) *
        Nat.card (P' ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) : Subgroup G) := by
    intro P' hP'p hP'Y htP' hτP'
    have hBW := b.card_mul_sq P' htP' hτP' (Odd.of_dvd_nat hYodd (Subgroup.card_dvd_of_le hP'Y))
    have hP'T : P' ⊓ Subgroup.centralizer ({h.t} : Set G) ⊓
        Subgroup.centralizer ({b.τ} : Set G) = ⊥ := by
      rw [eq_bot_iff]
      intro y hy
      have hyC : y ∈ b.C := hYT ▸ (⟨⟨hP'Y hy.1.1, hy.1.2⟩, hy.2⟩ : y ∈ Y ⊓
        Subgroup.centralizer ({h.t} : Set G) ⊓ Subgroup.centralizer ({b.τ} : Set G))
      have h1 : orderOf y ∣ Nat.card b.C := Subgroup.orderOf_dvd_natCard _ hyC
      obtain ⟨n, hn⟩ := hP'p ⟨y, hy.1.1⟩
      have hyn : y ^ h.p ^ n = 1 := by simpa using congrArg Subtype.val hn
      exact Subgroup.mem_bot.mpr (orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes
        (Nat.Coprime.pow_left n hcp.symm) (orderOf_dvd_of_pow_eq_one hyn) h1))
    rw [hP'T, Subgroup.card_bot, one_pow, mul_one] at hBW
    exact hBW
  have hPcard' := hBWP P hPp hPY htP hτP
  have hle₁ := Subgroup.card_le_of_le hPN₁
  have hle₂ := Subgroup.card_le_of_le hPN₂
  have hle₃ := Subgroup.card_le_of_le hPN₃
  rw [hN₁c] at hle₁
  rw [hN₂c] at hle₂
  rw [hN₃c] at hle₃
  have hprod : h.q ^ e₁ * h.q ^ e₂ * h.q ^ e₃ = h.q ^ k := by rw [hkdef, pow_add, pow_add]
  have hpos : ∀ X : Subgroup G, 0 < Nat.card X := fun X => Nat.card_pos
  have heq : ∀ {a₁ a₂ a₃ b₁ b₂ b₃ : ℕ}, 0 < a₁ → 0 < a₂ → 0 < a₃ → a₁ ≤ b₁ → a₂ ≤ b₂ →
      a₃ ≤ b₃ → a₁ * a₂ * a₃ = b₁ * b₂ * b₃ → a₁ = b₁ ∧ a₂ = b₂ ∧ a₃ = b₃ := by
    intro a₁ a₂ a₃ b₁ b₂ b₃ h1 h2 h3 h4 h5 h6 h7
    have k1 : a₁ * a₂ * a₃ ≤ b₁ * a₂ * a₃ := Nat.mul_le_mul_right _ (Nat.mul_le_mul_right _ h4)
    have k2 : b₁ * a₂ * a₃ ≤ b₁ * b₂ * a₃ := Nat.mul_le_mul_right _ (Nat.mul_le_mul_left _ h5)
    have k3 : b₁ * b₂ * a₃ ≤ b₁ * b₂ * b₃ := Nat.mul_le_mul_left _ h6
    have hb₁ : 0 < b₁ := lt_of_lt_of_le h1 h4
    have hb₂ : 0 < b₂ := lt_of_lt_of_le h2 h5
    refine ⟨?_, ?_, ?_⟩
    · by_contra hne
      have : a₁ * a₂ * a₃ < b₁ * a₂ * a₃ := Nat.mul_lt_mul_of_pos_right
        (Nat.mul_lt_mul_of_pos_right (lt_of_le_of_ne h4 hne) h2) h3
      omega
    · by_contra hne
      have : b₁ * a₂ * a₃ < b₁ * b₂ * a₃ := Nat.mul_lt_mul_of_pos_right
        (Nat.mul_lt_mul_of_pos_left (lt_of_le_of_ne h5 hne) hb₁) h3
      omega
    · by_contra hne
      have : b₁ * b₂ * a₃ < b₁ * b₂ * b₃ := Nat.mul_lt_mul_of_pos_left (lt_of_le_of_ne h6 hne)
        (Nat.mul_pos hb₁ hb₂)
      omega
  obtain ⟨hq₁, hq₂, hq₃⟩ := heq (hpos _) (hpos _) (hpos _) hle₁ hle₂ hle₃
    (by rw [← hPcard', hPcard, hprod])
  have hPN₁' : P ⊓ Subgroup.centralizer ({h.t} : Set G) = N₁ :=
    Subgroup.eq_of_le_of_card_ge hPN₁ (by rw [hq₁, hN₁c])
  have hPN₂' : P ⊓ Subgroup.centralizer ({b.τ} : Set G) = N₂ :=
    Subgroup.eq_of_le_of_card_ge hPN₂ (by rw [hq₂, hN₂c])
  have hPN₃' : P ⊓ Subgroup.centralizer ({h.t * b.τ} : Set G) = N₃ :=
    Subgroup.eq_of_le_of_card_ge hPN₃ (by rw [hq₃, hN₃c])
  have hCP : b.C ≤ Subgroup.normalizer (P : Set G) := by
    intro x hx
    have hxY := hCY hx
    have hxt : x * h.t = h.t * x := b.C_comm_t hx
    have hxτ : x * b.τ = b.τ * x := b.C_comm x hx
    set P' := P.map (MulAut.conj x).toMonoidHom with hP'def
    have hP'Y : P' ≤ Y := by
      rintro _ ⟨y, hy, rfl⟩
      exact (Subgroup.mem_normalizer_iff.mp (Subgroup.le_normalizer hxY) y).mp (hPY hy)
    have hP'p : IsPGroup h.p P' := hPp.map _
    have hconjN : ∀ {u : G}, x * u = u * x → u ∈ Subgroup.normalizer (P : Set G) →
        u ∈ Subgroup.normalizer (P' : Set G) := by
      intro u hxu huP
      refine mem_normalizer_of_conj_mem fun z hz => ?_
      obtain ⟨y, hy, rfl⟩ := hz
      refine ⟨u * y * u⁻¹, (Subgroup.mem_normalizer_iff.mp huP y).mp hy, ?_⟩
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      have h1 : x⁻¹ * u = u * x⁻¹ := (Commute.inv_left (hxu : Commute x u)).eq
      calc x * (u * y * u⁻¹) * x⁻¹ = (x * u) * y * (x * u)⁻¹ := by group
        _ = (u * x) * y * (u * x)⁻¹ := by rw [hxu]
        _ = u * (x * y * x⁻¹) * u⁻¹ := by group
    have htP' : h.t ∈ Subgroup.normalizer (P' : Set G) := hconjN hxt htP
    have hτP' : b.τ ∈ Subgroup.normalizer (P' : Set G) := hconjN hxτ hτP
    have hNu : ∀ {u : G} {N : Subgroup G}, x * u = u * x →
        (∀ x ∈ Y ⊓ Subgroup.centralizer ({u} : Set G), x ∈ Subgroup.normalizer (N : Set G)) →
        P ⊓ Subgroup.centralizer ({u} : Set G) = N →
        N ≤ P ⊓ P' ⊓ Subgroup.centralizer ({u} : Set G) := by
      intro u N hxu hNn hPN y hy
      have hy' : y ∈ P ⊓ Subgroup.centralizer ({u} : Set G) := hPN ▸ hy
      refine ⟨⟨hy'.1, ?_⟩, hy'.2⟩
      have hxN : x ∈ Subgroup.normalizer (N : Set G) :=
        hNn x ⟨hxY, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hxu⟩
      have hz : x⁻¹ * y * x ∈ N := by
        have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hxN) y).mp hy
        simpa using this
      have hz' : x⁻¹ * y * x ∈ P ⊓ Subgroup.centralizer ({u} : Set G) := hPN ▸ hz
      refine ⟨x⁻¹ * y * x, hz'.1, ?_⟩
      simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      group
    have hxtτ : x * (h.t * b.τ) = h.t * b.τ * x := by
      rw [← mul_assoc, hxt, mul_assoc, hxτ, ← mul_assoc]
    have hinfN : ∀ {u : G}, u ∈ Subgroup.normalizer (P : Set G) →
        u ∈ Subgroup.normalizer (P' : Set G) →
        u ∈ Subgroup.normalizer ((P ⊓ P' : Subgroup G) : Set G) := fun h1 h2 =>
      mem_normalizer_of_conj_mem fun y hy =>
        ⟨(Subgroup.mem_normalizer_iff.mp h1 y).mp hy.1,
          (Subgroup.mem_normalizer_iff.mp h2 y).mp hy.2⟩
    have hI := hBWP (P ⊓ P') (hPp.to_le inf_le_left) (inf_le_left.trans hPY) (hinfN htP htP')
      (hinfN hτP hτP')
    have hk₁ := Subgroup.card_le_of_le (hNu hxt hN₁n hPN₁')
    have hk₂ := Subgroup.card_le_of_le (hNu hxτ hN₂n hPN₂')
    have hk₃ := Subgroup.card_le_of_le (hNu hxtτ hN₃n hPN₃')
    have hge : Nat.card P ≤ Nat.card (P ⊓ P' : Subgroup G) := by
      rw [hI, hPcard', hPN₁', hPN₂', hPN₃']
      exact Nat.mul_le_mul (Nat.mul_le_mul hk₁ hk₂) hk₃
    have hPP' : P ⊓ P' = P := Subgroup.eq_of_le_of_card_ge inf_le_left hge
    have hPP'' : P = P' := Subgroup.eq_of_le_of_card_ge (hPP' ▸ inf_le_right)
      (by rw [hP'def, Subgroup.card_map_of_injective (MulAut.conj x).injective])
    refine mem_normalizer_of_conj_mem fun y hy => ?_
    rw [hPP'']
    exact ⟨y, hy, rfl⟩
  have hdisj : Disjoint b.C P := Subgroup.disjoint_of_coprime_natCard (by
    rw [hPcard, JTHyp.q_eq, ← pow_mul]
    exact Nat.Coprime.pow_right _ hcp)
  have hCPcard := card_sup_eq_mul_of_disjoint hCP hdisj
  have hYeq : b.C ⊔ P = Y := Subgroup.eq_of_le_of_card_ge (sup_le hCY hPY)
    (by rw [hCPcard, hYcard, hPcard, mul_comm])
  have hYN : ∀ y ∈ Y, y ∈ Subgroup.normalizer (P : Set G) := by
    intro y hy
    rw [← hYeq, ← SetLike.mem_coe, Subgroup.coe_mul_of_left_le_normalizer_right _ _ hCP] at hy
    obtain ⟨a, ha, z, hz, rfl⟩ := hy
    exact Subgroup.mul_mem _ (hCP ha) (Subgroup.le_normalizer hz)
  have hYcard' : Nat.card Y = Nat.card P * Nat.card b.C := by rw [hYcard, hPcard]
  refine ⟨P, hPY, hPp, fun y hy n hyn => mem_of_pow_eq_one_of_normal hPY hYN hPp hYcard' hcp hy
    hyn, hYcard', k, by omega, hPcard⟩

end BorelData

end CFSG.Walter.JT
