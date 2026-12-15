/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section7C.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.Burnside.ScalarKernel
public import CFSG.GroupTheory.BurnsideNormalComplement
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Res
public import CFSG.ThirdParty.BrauerInduction.Background.Group.Conjugacy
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.lemma_4_1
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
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
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL24
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4C
public import CFSG.Walter.ReeOrder.JT.Section4D
public import CFSG.Walter.ReeOrder.JT.Section4E
public import CFSG.Walter.ReeOrder.JT.Section4G
public import CFSG.Walter.ReeOrder.JT.Section4H
public import CFSG.Walter.ReeOrder.JT.Section7A
public import Mathlib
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
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.MinimalAxioms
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
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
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
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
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
public import Mathlib.Order.Interval.Set.Nat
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG.Walter.JT

open scoped IsMulCommutative Pointwise MatrixGroups

@[expose] def IsInvolved (X : Type*) [Group X] (G : Type*) [Group G] : Prop :=
  ∃ (K : Subgroup G) (L : Subgroup K) (_ : L.Normal), Nonempty (K ⧸ L ≃* X)

section PSL24

variable {L : Type*} [Group L] [Finite L]

theorem exists_orderOf_three_mem_normalizer_of_psl24 (e : L ≃* PSL(2, GaloisField 2 2))
    (T : Sylow 2 L) :
    ∃ y ∈ Subgroup.normalizer ((T : Subgroup L) : Set L), orderOf y = 3 := by
  have hcard := card_of_psl24 e
  have hT := card_sylow_of_psl24 e T
  have hV := isKleinFour_sylow_of_psl24 e T
  have hsimple := isSimpleGroup_of_psl24 e
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨y, hyT, hy1⟩ : ∃ y ∈ (T : Subgroup L), y ≠ 1 := by
    by_contra hcon
    push Not at hcon
    have : (T : Subgroup L) = ⊥ := (Subgroup.eq_bot_iff_forall _).mpr hcon
    rw [this, Subgroup.card_bot] at hT
    omega
  have hCT : Subgroup.centralizer ((T : Subgroup L) : Set L) ≤ T := by
    intro z hz
    have hzy : z ∈ Subgroup.centralizer ({y} : Set L) :=
      Subgroup.centralizer_le (Set.singleton_subset_iff.mpr hyT) hz
    rwa [centralizer_le_of_psl24 e T hyT hy1] at hzy
  have hNC : ¬ Subgroup.normalizer ((T : Subgroup L) : Set L) ≤
      Subgroup.centralizer ((T : Subgroup L) : Set L) := by
    intro hle
    obtain ⟨K, hK, -, hKi, -⟩ := CFSG.GroupTheory.burnside_normal_complement T hle
    rcases hsimple.eq_bot_or_eq_top_of_normal K with h1 | h1
    · rw [h1, Subgroup.index_bot, hcard, hT] at hKi
      omega
    · rw [h1, Subgroup.index_top, hT] at hKi
      omega
  set N := Subgroup.normalizer ((T : Subgroup L) : Set L) with hNdef
  have hTN : (T : Subgroup L) ≤ N := Subgroup.le_normalizer
  have h6 := relIndex_inf_centralizer_dvd_six hV ⊤
  simp only [top_inf_eq] at h6
  have hCeq : Subgroup.centralizer ((T : Subgroup L) : Set L) = T := le_antisymm hCT
    (fun z hz => Subgroup.mem_centralizer_iff.mpr fun w hw =>
      congrArg Subtype.val (hV.isMulCommutative.is_comm.comm ⟨w, hw⟩ ⟨z, hz⟩))
  rw [hCeq] at h6
  have hrel := Subgroup.relIndex_mul_card (T : Subgroup L) N
  rw [inf_eq_left.mpr hTN, hT] at hrel
  have hN60 : Nat.card N ∣ 60 := hcard ▸ Subgroup.card_subgroup_dvd_card N
  have hr15 : (T : Subgroup L).relIndex N ∣ 15 := by
    rw [← hrel] at hN60
    exact Nat.dvd_of_mul_dvd_mul_right (by norm_num : 0 < 4)
      (by rw [show (60 : ℕ) = 15 * 4 by norm_num] at hN60; exact hN60)
  have hr1 : (T : Subgroup L).relIndex N ≠ 1 := by
    intro h1
    apply hNC
    rw [hCeq]
    exact Subgroup.relIndex_eq_one.mp h1
  have hr3 : (T : Subgroup L).relIndex N = 3 := by
    have h3 : (T : Subgroup L).relIndex N ∣ Nat.gcd 6 15 := Nat.dvd_gcd h6 hr15
    rw [show Nat.gcd 6 15 = 3 by norm_num] at h3
    rcases (Nat.dvd_prime Nat.prime_three).mp h3 with h0 | h0
    · exact absurd h0 hr1
    · exact h0
  obtain ⟨⟨z, hz⟩, hzo⟩ := exists_prime_orderOf_dvd_card' (G := N) 3
    (by rw [← hrel, hr3]; norm_num)
  exact ⟨z, hz, by rw [← hzo, Subgroup.orderOf_mk]⟩

end PSL24

theorem three_pow_odd_mod_five (n : ℕ) : 3 ^ (2 * n + 1) % 5 = 2 ∨ 3 ^ (2 * n + 1) % 5 = 3 := by
  induction n with
  | zero => norm_num
  | succ n ih =>
    rw [show 2 * (n + 1) + 1 = (2 * n + 1) + 2 by ring, pow_add, Nat.mul_mod]
    rcases ih with h | h <;> rw [h] <;> norm_num

namespace JTHyp

variable {G : Type} [Group G] [Finite G] (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem q_mod_five :
    h.q % 5 = 2 ∨ h.q % 5 = 3 := by
  obtain ⟨n, -, hn⟩ := lemma_4_1 h (h.p_ne_two_of_eq_three hp3) ⟨h.f, by rw [JTHyp.q_eq, hp3]⟩
  rw [hn]
  exact three_pow_odd_mod_five n

omit hp3 in
theorem exists_setup_card_normalizer
    (hp : h.p ≠ 2) {V : Subgroup G} (hV : IsKleinFour V) :
    ∃ s : Setup h, Nat.card (Subgroup.normalizer (V : Set G)) = 24 * Nat.card s.Q := by
  have : Nontrivial V := Finite.one_lt_card_iff_nontrivial.mp (by rw [hV.card_four]; norm_num)
  obtain ⟨⟨v, hvV⟩, hv1⟩ := exists_ne (1 : V)
  have hv2 : orderOf v = 2 :=
    orderOf_eq_prime (by rw [pow_two]; exact mul_self_of_isKleinFour' hV hvV)
      (fun h0 => hv1 (Subtype.ext h0))
  obtain ⟨a, ha⟩ := h.exists_conj_eq_t hp hv2
  set V' := V.map (MulAut.conj a).toMonoidHom with hV'def
  have eV : V' ≃* V := (V.equivMapOfInjective _ (MulAut.conj a).injective).symm
  have hV' : IsKleinFour V' :=
    ⟨by rw [Nat.card_congr eV.toEquiv, hV.card_four],
      by rw [Monoid.exponent_eq_of_mulEquiv eV, hV.exponent_two]⟩
  have htV' : h.t ∈ V' := ⟨v, hvV, ha⟩
  have hV'2 : IsPGroup 2 V' := IsPGroup.of_card (n := 2) (by rw [hV'.card_four]; norm_num)
  obtain ⟨S', hS'⟩ := hV'2.exists_le_sylow
  let s : Setup h := ⟨S', hS' htV', V', hS', hV', htV'⟩
  refine ⟨s, ?_⟩
  have hNN : Nat.card (Subgroup.normalizer (V : Set G)) =
      Nat.card (Subgroup.normalizer (V' : Set G)) := by
    rw [← Subgroup.card_map_of_injective (f := (MulAut.conj a).toMonoidHom)
      (MulAut.conj a).injective, Subgroup.map_equiv_normalizer_eq]
  rw [hNN]
  change Nat.card (Subgroup.normalizer (s.T : Set G)) = 24 * Nat.card s.Q
  have h2 := Subgroup.relIndex_mul_card (Subgroup.centralizer (s.T : Set G))
    (Subgroup.normalizer (s.T : Set G))
  rw [s.relIndex_centralizer_T_normalizer_T hp, inf_eq_left.mpr
    s.centralizer_T_le_normalizer_T, s.card_centralizer_T hp] at h2
  omega

omit hp3 in
theorem card_centralizer_of_orderOf_eq_two
    (hp : h.p ≠ 2) {u : G} (hu : orderOf u = 2) :
    Nat.card (Subgroup.centralizer ({u} : Set G)) = h.q * (h.q ^ 2 - 1) := by
  obtain ⟨a, ha⟩ := h.exists_conj_eq_t hp hu
  have hCC : Nat.card (Subgroup.centralizer ({u} : Set G)) =
      Nat.card (Subgroup.centralizer ({h.t} : Set G)) := by
    have := map_centralizer_singleton_of_injective (MulAut.conj a).toMonoidHom
      (MulAut.conj a).injective u
    rw [MonoidHom.range_eq_top.mpr (MulAut.conj a).surjective, top_inf_eq] at this
    rw [← Subgroup.card_map_of_injective (f := (MulAut.conj a).toMonoidHom)
      (MulAut.conj a).injective, this]
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, ha]
  rw [hCC, h.centralizer_eq]
  have htF : Subgroup.zpowers h.t ≤ Subgroup.normalizer (h.F : Set G) := by
    rw [Subgroup.zpowers_le]
    refine Subgroup.centralizer_le_normalizer _ (Subgroup.mem_centralizer_iff.mpr fun y hy => ?_)
    exact h.commute_of_mem_F hy
  have hdisj : Disjoint (Subgroup.zpowers h.t) h.F := by
    rw [Subgroup.disjoint_def]
    intro y hy hyF
    rcases (mem_zpowers_of_orderOf_eq_two h.orderOf_t).mp hy with rfl | rfl
    · rfl
    · exact absurd hyF h.t_not_mem
  rw [card_sup_eq_mul_of_disjoint htF hdisj, Nat.card_zpowers, h.orderOf_t,
    (h.facts hp).card, ← JTHyp.q_eq]
  have hev : 2 ∣ h.q * (h.q ^ 2 - 1) := by
    have hq := (h.facts hp).odd_p.pow (n := h.f)
    rw [← JTHyp.q_eq] at hq
    obtain ⟨k, hk⟩ := hq
    exact Dvd.dvd.mul_left ⟨2 * k * k + 2 * k, by rw [hk]; ring_nf; omega⟩ _
  omega

theorem five_not_dvd_card_normalizer
    {E : Subgroup G} (hE : IsPGroup 2 E) (hE1 : E ≠ ⊥) :
    ¬ 5 ∣ Nat.card (Subgroup.normalizer (E : Set G)) := by
  have hp := h.p_ne_two_of_eq_three hp3
  have h5 := h.q_mod_five hp3
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨S', hS'⟩ := hE.exists_le_sylow
  have hS'8 := ((lemma_2_1 h hp).2.1 S').2
  have hE8 : Nat.card E ∣ 8 := hS'8 ▸ Subgroup.card_dvd_of_le hS'
  obtain ⟨k, hk, hEk⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp
    (show Nat.card E ∣ 2 ^ 3 by norm_num; exact hE8)
  have hsq : ∀ x ∈ E, x * x = 1 := fun x hx => h.mul_self_of_isPGroup_two hp3 hE hx
  interval_cases k
  · exact absurd (Subgroup.card_eq_one.mp (by rw [hEk]; rfl)) hE1
  ·
    obtain ⟨u, huE, hu1⟩ : ∃ u ∈ E, u ≠ 1 := by
      by_contra hcon
      push Not at hcon
      exact hE1 ((Subgroup.eq_bot_iff_forall _).mpr hcon)
    have hu2 : orderOf u = 2 := orderOf_eq_prime (by rw [pow_two]; exact hsq u huE) hu1
    have hEu : E = Subgroup.zpowers u :=
      (Subgroup.eq_of_le_of_card_ge ((Subgroup.zpowers_le).mpr huE)
        (by rw [Nat.card_zpowers, hu2, hEk]; norm_num)).symm
    rw [hEu, normalizer_zpowers_of_orderOf_eq_two hu2,
      h.card_centralizer_of_orderOf_eq_two hp hu2]
    intro h5'
    rcases (Nat.Prime.dvd_mul (by norm_num)).mp h5' with h1 | h1
    · omega
    · have : (h.q ^ 2 - 1) % 5 = 3 := by
        rcases h5 with h2 | h2
        · have : h.q ^ 2 % 5 = 4 := by rw [pow_two, Nat.mul_mod, h2]
          omega
        · have : h.q ^ 2 % 5 = 4 := by rw [pow_two, Nat.mul_mod, h2]
          omega
      omega
  ·
    have hV : IsKleinFour E := by
      refine ⟨by rw [hEk]; norm_num, ?_⟩
      have : Nontrivial E := Finite.one_lt_card_iff_nontrivial.mp (by rw [hEk]; norm_num)
      refine (Monoid.exponent_eq_prime_iff Nat.prime_two).mpr fun x hx1 => ?_
      refine orderOf_eq_prime (Subtype.ext ?_) hx1
      rw [SubgroupClass.coe_pow, pow_two]
      exact hsq x x.2
    obtain ⟨s, hs⟩ := h.exists_setup_card_normalizer hp hV
    rw [hs]
    intro h5'
    have h4 := s.four_mul_card_Q hp
    rw [h.eps_eq_one_of_eq_three hp3] at h4
    have h4' : 4 * Nat.card s.Q = h.q + 1 := by exact_mod_cast h4
    have : 5 ∣ Nat.card s.Q := (Nat.Coprime.dvd_mul_left (by norm_num : Nat.Coprime 5 24)).mp h5'
    omega
  ·
    have hES : E = S' := Subgroup.eq_of_le_of_card_ge hS' (by rw [hS'8, hEk]; norm_num)
    have h21 := ((lemma_2_1 h hp).2.2.2.2.1 S').1
    have h1 := Subgroup.card_mul_index
      ((S' : Subgroup G).subgroupOf (Subgroup.normalizer ((S' : Subgroup G) : Set G)))
    rw [h21, Nat.card_congr (Subgroup.subgroupOfEquivOfLe Subgroup.le_normalizer).toEquiv,
      hS'8] at h1
    rw [hES, ← h1]
    norm_num

end JTHyp

namespace JTHyp

variable {G : Type} [Group G] [Finite G] (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem eq_bot_of_isPGroup_three_of_le_normalizer
    {P W : Subgroup G} (hP : IsPGroup 3 P)
    (hW : IsPGroup 2 W) (hW4 : 4 ∣ Nat.card W)
    (hWP : W ≤ Subgroup.normalizer (P : Set G)) : P = ⊥ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨a, ha⟩ := IsPGroup.iff_card.mp hW
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP
  have hdisj : Disjoint W P := by
    rw [Subgroup.disjoint_def]
    intro y hyW hyP
    have h1 : orderOf y ∣ 2 ^ a := ha ▸ Subgroup.orderOf_dvd_natCard W hyW
    have h2 : orderOf y ∣ 3 ^ k := hk ▸ Subgroup.orderOf_dvd_natCard P hyP
    exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes
      (Nat.Coprime.pow _ _ (by norm_num)) h1 h2)
  set H := W ⊔ P with hHdef
  have hHcard : Nat.card H = 2 ^ a * 3 ^ k := by
    rw [hHdef, card_sup_eq_mul_of_disjoint hWP hdisj, ha, hk]
  have hHprimes : ∀ r : ℕ, r.Prime → r ∣ Nat.card H → r = 2 ∨ r = 3 := by
    intro r hr hrH
    rw [hHcard] at hrH
    rcases (Nat.Prime.dvd_mul hr).mp hrH with h1 | h1
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp (hr.dvd_of_dvd_pow h1))
    · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_three).mp (hr.dvd_of_dvd_pow h1))
  have hW4' : 4 ∣ Nat.card H := hW4.trans (Subgroup.card_dvd_of_le le_sup_left)
  obtain ⟨⟨P₂, hP₂⟩, -⟩ := h.lemma_7_2 hp3 hHprimes hW4'
  have hWH : W ≤ H := le_sup_left
  have hfacH : (Nat.card H).factorization 2 = a := by
    rw [hHcard, Nat.factorization_mul (by positivity) (by positivity), Finsupp.add_apply,
      Nat.Prime.factorization_pow Nat.prime_two, Finsupp.single_eq_same,
      Nat.factorization_eq_zero_of_not_dvd (by
        intro h2
        have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two Nat.prime_three).mp
          (Nat.prime_two.dvd_of_dvd_pow h2)
        omega), add_zero]
  let WH : Sylow 2 H := Sylow.ofCard (W.subgroupOf H) (by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hWH).toEquiv, ha, hfacH])
  have hWHn : (W.subgroupOf H).Normal := by
    have : Unique (Sylow 2 H) := Sylow.unique_of_normal P₂ hP₂
    have hWP' : WH = P₂ := Subsingleton.elim _ _
    have : (WH : Subgroup H) = W.subgroupOf H := rfl
    rw [← this, hWP']
    exact hP₂
  have hPC : P ≤ Subgroup.centralizer (W : Set G) := by
    intro y hy
    rw [Subgroup.mem_centralizer_iff]
    intro v hv
    have h1 : y * v * y⁻¹ ∈ W := by
      have := hWHn.conj_mem ⟨v, hWH hv⟩ (by rw [Subgroup.mem_subgroupOf]; exact hv)
        ⟨y, Subgroup.mem_sup_right hy⟩
      rw [Subgroup.mem_subgroupOf] at this
      exact this
    have h2 : v * y⁻¹ * v⁻¹ ∈ P :=
      (Subgroup.mem_normalizer_iff.mp (hWP hv) y⁻¹).mp (P.inv_mem hy)
    have h3 : y * v * y⁻¹ * v⁻¹ = 1 := (Subgroup.disjoint_def.mp hdisj)
      (W.mul_mem h1 (W.inv_mem hv))
      (by rw [show y * v * y⁻¹ * v⁻¹ = y * (v * y⁻¹ * v⁻¹) by group]; exact P.mul_mem hy h2)
    calc v * y = (y * v * y⁻¹ * v⁻¹)⁻¹ * y * v := by group
      _ = y * v := by rw [h3, inv_one, one_mul]
  obtain ⟨V₀, hV₀⟩ := Sylow.exists_subgroup_card_pow_prime (G := W) 2 (n := 2)
    (by norm_num; exact hW4)
  set V := V₀.map W.subtype with hVdef
  have hVcard : Nat.card V = 4 := by
    rw [Subgroup.card_map_of_injective W.subtype_injective, hV₀]
    norm_num
  have hVW : V ≤ W := Subgroup.map_subtype_le _
  have hV : IsKleinFour V := by
    refine ⟨hVcard, ?_⟩
    have : Nontrivial V := Finite.one_lt_card_iff_nontrivial.mp (by rw [hVcard]; norm_num)
    refine (Monoid.exponent_eq_prime_iff Nat.prime_two).mpr fun x hx1 => ?_
    refine orderOf_eq_prime (Subtype.ext ?_) hx1
    rw [SubgroupClass.coe_pow, pow_two]
    exact h.mul_self_of_isPGroup_two hp3 hW (hVW x.2)
  have hPV : P ≤ Subgroup.centralizer (V : Set G) := hPC.trans (Subgroup.centralizer_le hVW)
  rw [← Subgroup.card_eq_one, hk]
  rcases k with _ | k
  · rfl
  · exfalso
    apply h.three_not_dvd_card_centralizer hp3 hV
    exact (dvd_pow_self 3 (Nat.succ_ne_zero k)).trans (hk ▸ Subgroup.card_dvd_of_le hPV)

theorem exists_commute_of_mem_normalizer_kleinFour
    {V : Subgroup G} (hV : IsKleinFour V)
    {y : G} (hyV : y ∈ Subgroup.normalizer (V : Set G)) (hy : orderOf y = 3) :
    ∃ u : G, orderOf u = 2 ∧ y * u = u * y := by
  have hp := h.p_ne_two_of_eq_three hp3
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have : Nontrivial V := Finite.one_lt_card_iff_nontrivial.mp (by rw [hV.card_four]; norm_num)
  obtain ⟨⟨v, hvV⟩, hv1⟩ := exists_ne (1 : V)
  have hv2 : orderOf v = 2 :=
    orderOf_eq_prime (by rw [pow_two]; exact mul_self_of_isKleinFour' hV hvV)
      (fun h0 => hv1 (Subtype.ext h0))
  obtain ⟨a, ha⟩ := h.exists_conj_eq_t hp hv2
  set V' := V.map (MulAut.conj a).toMonoidHom with hV'def
  have eV : V' ≃* V := (V.equivMapOfInjective _ (MulAut.conj a).injective).symm
  have hV' : IsKleinFour V' :=
    ⟨by rw [Nat.card_congr eV.toEquiv, hV.card_four],
      by rw [Monoid.exponent_eq_of_mulEquiv eV, hV.exponent_two]⟩
  have htV' : h.t ∈ V' := ⟨v, hvV, ha⟩
  have hV'2 : IsPGroup 2 V' := IsPGroup.of_card (n := 2) (by rw [hV'.card_four]; norm_num)
  obtain ⟨S', hS'⟩ := hV'2.exists_le_sylow
  let s : Setup h := ⟨S', hS' htV', V', hS', hV', htV'⟩
  obtain ⟨c, hc⟩ := s.exists_config hp
  set y' := a * y * a⁻¹ with hy'def
  have hy' : orderOf y' = 3 := by rw [hy'def, ← MulAut.conj_apply, MulEquiv.orderOf_eq, hy]
  have hy'N : y' ∈ Subgroup.normalizer (c.T : Set G) := by
    rw [hc]
    change a * y * a⁻¹ ∈ Subgroup.normalizer ((V.map (MulAut.conj a).toMonoidHom : Subgroup G) :
      Set G)
    rw [← Subgroup.map_equiv_normalizer_eq]
    exact ⟨y, hyV, rfl⟩
  set N := Subgroup.normalizer (c.T : Set G) with hNdef
  have hNcard : Nat.card N = 24 * Nat.card c.Q := by
    have h2 := Subgroup.relIndex_mul_card (Subgroup.centralizer (c.T : Set G)) N
    rw [c.toSetup.relIndex_centralizer_T_normalizer_T hp, inf_eq_left.mpr
      c.toSetup.centralizer_T_le_normalizer_T, c.toSetup.card_centralizer_T hp] at h2
    omega
  have h3Q := c.toSetup.three_not_dvd_card_Q hp3
  have hfac : (Nat.card N).factorization 3 = 1 := by
    rw [hNcard, Nat.factorization_mul (by norm_num) Nat.card_pos.ne', Finsupp.add_apply,
      show (24 : ℕ) = 3 * 8 by norm_num, Nat.factorization_mul (by norm_num) (by norm_num),
      Finsupp.add_apply, Nat.Prime.factorization_self Nat.prime_three,
      Nat.factorization_eq_zero_of_not_dvd (by norm_num),
      Nat.factorization_eq_zero_of_not_dvd h3Q]
  let P₁ : Sylow 3 N := Sylow.ofCard (Subgroup.zpowers (⟨y', hy'N⟩ : N)) (by
    rw [Nat.card_zpowers, Subgroup.orderOf_mk, hy', hfac, pow_one])
  let P₂ : Sylow 3 N := Sylow.ofCard (Subgroup.zpowers (⟨c.μ, c.μ_mem_NT⟩ : N)) (by
    rw [Nat.card_zpowers, Subgroup.orderOf_mk, c.orderOf_μ, hfac, pow_one])
  obtain ⟨n, hn⟩ := MulAction.exists_smul_eq N P₂ P₁
  have hy'mem : (⟨y', hy'N⟩ : N) ∈ (n • P₂ : Sylow 3 N) := by
    rw [hn]
    exact Subgroup.mem_zpowers _
  obtain ⟨z, hz, hzy⟩ := hy'mem
  obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
  have hy'eq : y' = (n : G) * c.μ ^ k * (n : G)⁻¹ := by
    have := congrArg Subtype.val hzy
    simpa using this.symm
  refine ⟨a⁻¹ * ((n : G) * c.t₁ * (n : G)⁻¹) * a, ?_, ?_⟩
  · rw [show a⁻¹ * ((n : G) * c.t₁ * (n : G)⁻¹) * a =
      (a⁻¹ * (n : G)) * c.t₁ * (a⁻¹ * (n : G))⁻¹ by group, ← MulAut.conj_apply,
      MulEquiv.orderOf_eq, c.orderOf_t₁]
  · have hcomm : c.μ ^ k * c.t₁ = c.t₁ * c.μ ^ k := (Commute.zpow_left c.comm k).eq
    have hy : y = a⁻¹ * y' * a := by rw [hy'def]; group
    rw [hy, hy'eq]
    calc a⁻¹ * ((n : G) * c.μ ^ k * (n : G)⁻¹) * a * (a⁻¹ * ((n : G) * c.t₁ * (n : G)⁻¹) * a) =
        a⁻¹ * (n : G) * (c.μ ^ k * c.t₁) * (n : G)⁻¹ * a := by group
      _ = a⁻¹ * (n : G) * (c.t₁ * c.μ ^ k) * (n : G)⁻¹ * a := by rw [hcomm]
      _ = _ := by group

end JTHyp

section Quotient

theorem map_normalizer_le {G : Type*} [Group G] [Finite G] {K : Subgroup G} (E : Subgroup K) :
    (Subgroup.normalizer (E : Set K)).map K.subtype ≤
      Subgroup.normalizer ((E.map K.subtype : Subgroup G) : Set G) := by
  rintro _ ⟨n, hn, rfl⟩
  refine mem_normalizer_of_conj_mem fun x hx => ?_
  obtain ⟨e, he, rfl⟩ := hx
  exact ⟨n * e * n⁻¹, (Subgroup.mem_normalizer_iff.mp hn e).mp he, rfl⟩

theorem card_quotient_dvd_of_sup_eq_top {K : Type*} [Group K] [Finite K] {L N : Subgroup K}
    [L.Normal] (hNL : N ⊔ L = ⊤) : Nat.card (K ⧸ L) ∣ Nat.card N := by
  have hmap : N.map (QuotientGroup.mk' L) = ⊤ := by
    rw [eq_top_iff]
    rintro x -
    obtain ⟨k, rfl⟩ := QuotientGroup.mk'_surjective L x
    have hk : k ∈ N ⊔ L := hNL ▸ Subgroup.mem_top k
    rw [← SetLike.mem_coe, Subgroup.coe_mul_of_left_le_normalizer_right _ _
      Subgroup.le_normalizer_of_normal] at hk
    obtain ⟨n, hn, l, hl, rfl⟩ := hk
    refine ⟨n, hn, ?_⟩
    have hl1 : (QuotientGroup.mk' L) l = 1 := (QuotientGroup.eq_one_iff l).mpr hl
    rw [map_mul, hl1, mul_one]
  have := Subgroup.card_map_dvd (H := N) (QuotientGroup.mk' L)
  rwa [hmap, Subgroup.card_top] at this

end Quotient

namespace JTHyp

variable {G : Type} [Group G] [Finite G] (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem odd_card_of_psl24_section
    {K : Subgroup G} {L : Subgroup K} [L.Normal]
    (e : K ⧸ L ≃* PSL(2, GaloisField 2 2)) : ¬ 2 ∣ Nat.card L := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hA60 : Nat.card (K ⧸ L) = 60 := card_of_psl24 e
  intro h2
  obtain ⟨S₂⟩ : Nonempty (Sylow 2 L) := inferInstance
  have hS₂2 : 2 ∣ Nat.card (S₂ : Subgroup L) := by
    have := Sylow.pow_dvd_card_of_pow_dvd_card S₂ (n := 1) (by rw [pow_one]; exact h2)
    rwa [pow_one] at this
  set E := (S₂ : Subgroup L).map L.subtype with hEdef
  have h60 := card_quotient_dvd_of_sup_eq_top (Sylow.normalizer_sup_eq_top S₂)
  rw [hA60] at h60
  set E' := E.map K.subtype with hE'def
  have hE'card : Nat.card E' = Nat.card (S₂ : Subgroup L) := by
    rw [hE'def, Subgroup.card_map_of_injective K.subtype_injective, hEdef,
      Subgroup.card_map_of_injective L.subtype_injective]
  have hE'2 : IsPGroup 2 E' := (S₂.isPGroup.map _).map _
  have hE'1 : E' ≠ ⊥ := by
    intro h0
    rw [h0, Subgroup.card_bot] at hE'card
    rw [← hE'card] at hS₂2
    omega
  apply h.five_not_dvd_card_normalizer hp3 hE'2 hE'1
  have := Subgroup.card_dvd_of_le (map_normalizer_le E)
  rw [Subgroup.card_map_of_injective K.subtype_injective] at this
  exact ((by norm_num : 5 ∣ 60).trans h60).trans this

theorem three_not_dvd_card_of_psl24_section
    {K : Subgroup G} {L : Subgroup K} [L.Normal]
    (e : K ⧸ L ≃* PSL(2, GaloisField 2 2)) : ¬ 3 ∣ Nat.card L := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hA60 : Nat.card (K ⧸ L) = 60 := card_of_psl24 e
  intro h3
  obtain ⟨S₃⟩ : Nonempty (Sylow 3 L) := inferInstance
  have hS₃3 : 3 ∣ Nat.card (S₃ : Subgroup L) := by
    have := Sylow.pow_dvd_card_of_pow_dvd_card S₃ (n := 1) (by rw [pow_one]; exact h3)
    rwa [pow_one] at this
  set E := (S₃ : Subgroup L).map L.subtype with hEdef
  set N₂ := Subgroup.normalizer (E : Set K) with hN₂def
  have h60 := card_quotient_dvd_of_sup_eq_top (Sylow.normalizer_sup_eq_top S₃)
  rw [hA60] at h60
  obtain ⟨W₀, hW₀⟩ := Sylow.exists_subgroup_card_pow_prime (G := N₂) 2 (n := 2)
    (((by norm_num : 2 ^ 2 ∣ 60)).trans h60)
  set W := (W₀.map N₂.subtype).map K.subtype with hWdef
  have hWcard : Nat.card W = 4 := by
    rw [hWdef, Subgroup.card_map_of_injective K.subtype_injective,
      Subgroup.card_map_of_injective N₂.subtype_injective, hW₀]
    norm_num
  set E' := E.map K.subtype with hE'def
  have hWE' : W ≤ Subgroup.normalizer (E' : Set G) :=
    (Subgroup.map_mono (Subgroup.map_subtype_le W₀)).trans (map_normalizer_le E)
  have hE'3 : IsPGroup 3 E' := (S₃.isPGroup.map _).map _
  have hE'card : Nat.card E' = Nat.card (S₃ : Subgroup L) := by
    rw [hE'def, Subgroup.card_map_of_injective K.subtype_injective, hEdef,
      Subgroup.card_map_of_injective L.subtype_injective]
  have hbot := h.eq_bot_of_isPGroup_three_of_le_normalizer hp3 hE'3
    (IsPGroup.of_card (n := 2) (by rw [hWcard]; norm_num)) (by rw [hWcard]) hWE'
  rw [hbot, Subgroup.card_bot] at hE'card
  rw [← hE'card] at hS₃3
  omega

end JTHyp

namespace JTHyp

variable {G : Type} [Group G] [Finite G] (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem lemma_7_6 :
    ¬ IsInvolved PSL(2, GaloisField 2 2) G := by
  classical
  rintro ⟨K, L, hL, ⟨e⟩⟩
  have hp := h.p_ne_two_of_eq_three hp3
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hA60 : Nat.card (K ⧸ L) = 60 := card_of_psl24 e
  have hKL : Nat.card K = 60 * Nat.card L := by
    rw [Subgroup.card_eq_card_quotient_mul_card_subgroup L, hA60]
  have hL2 := h.odd_card_of_psl24_section hp3 e
  have hL3 := h.three_not_dvd_card_of_psl24_section hp3 e
  set φ : K →* K ⧸ L := QuotientGroup.mk' L with hφdef
  have hφeq : ∀ a b : K, φ a = φ b ↔ a⁻¹ * b ∈ L := fun a b => QuotientGroup.eq
  have hfacK : (Nat.card K).factorization 2 = 2 := by
    rw [hKL, Nat.factorization_mul (by norm_num) Nat.card_pos.ne', Finsupp.add_apply,
      show (60 : ℕ) = 2 ^ 2 * 15 by norm_num, Nat.factorization_mul (by norm_num) (by norm_num),
      Finsupp.add_apply, Nat.Prime.factorization_pow Nat.prime_two, Finsupp.single_eq_same,
      Nat.factorization_eq_zero_of_not_dvd (by norm_num),
      Nat.factorization_eq_zero_of_not_dvd hL2]
  obtain ⟨T₀⟩ : Nonempty (Sylow 2 K) := inferInstance
  have hT₀card : Nat.card (T₀ : Subgroup K) = 4 := by
    rw [Sylow.card_eq_multiplicity, hfacK]
    norm_num
  set T₀' := (T₀ : Subgroup K).map K.subtype with hT₀'def
  have hT₀'card : Nat.card T₀' = 4 := by
    rw [hT₀'def, Subgroup.card_map_of_injective K.subtype_injective, hT₀card]
  have hT₀'2 : IsPGroup 2 T₀' := T₀.isPGroup.map _
  have hV : IsKleinFour T₀' := by
    refine ⟨hT₀'card, ?_⟩
    have : Nontrivial T₀' := Finite.one_lt_card_iff_nontrivial.mp (by rw [hT₀'card]; norm_num)
    refine (Monoid.exponent_eq_prime_iff Nat.prime_two).mpr fun x hx1 => ?_
    refine orderOf_eq_prime (Subtype.ext ?_) hx1
    rw [SubgroupClass.coe_pow, pow_two]
    exact h.mul_self_of_isPGroup_two hp3 hT₀'2 x.2
  have hdisj : Disjoint (T₀ : Subgroup K) L := by
    rw [Subgroup.disjoint_def]
    intro x hxT hxL
    have h1 : orderOf x ∣ 4 := hT₀card ▸ Subgroup.orderOf_dvd_natCard _ hxT
    have h2 : orderOf x ∣ Nat.card L := Subgroup.orderOf_dvd_natCard _ hxL
    have hcop : Nat.Coprime 4 (Nat.card L) := by
      rw [show (4 : ℕ) = 2 ^ 2 by norm_num]
      exact Nat.Coprime.pow_left 2 ((Nat.Prime.coprime_iff_not_dvd Nat.prime_two).mpr hL2)
    exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes hcop h1 h2)
  have hinj : Set.InjOn φ ((T₀ : Subgroup K) : Set K) := by
    intro x hx y hy hxy
    have := (hφeq x y).mp hxy
    have h1 : x⁻¹ * y = 1 := (Subgroup.disjoint_def.mp hdisj)
      ((T₀ : Subgroup K).mul_mem ((T₀ : Subgroup K).inv_mem hx) hy) this
    calc x = x * (x⁻¹ * y) := by rw [h1, mul_one]
      _ = y := by group
  set Tb := (T₀ : Subgroup K).map φ with hTbdef
  have hTbcard : Nat.card Tb = 4 := by
    rw [← hT₀card, ← SetLike.coe_sort_coe, hTbdef, Subgroup.coe_map,
      Nat.card_image_of_injOn hinj]
    rfl
  have hfacA : (Nat.card (K ⧸ L)).factorization 2 = 2 := by
    rw [hA60, show (60 : ℕ) = 2 ^ 2 * 15 by norm_num,
      Nat.factorization_mul (by norm_num) (by norm_num), Finsupp.add_apply,
      Nat.Prime.factorization_pow Nat.prime_two, Finsupp.single_eq_same,
      Nat.factorization_eq_zero_of_not_dvd (by norm_num)]
  let TbS : Sylow 2 (K ⧸ L) := Sylow.ofCard Tb (by rw [hTbcard, hfacA]; norm_num)
  obtain ⟨yb, hybN, hyb3⟩ := exists_orderOf_three_mem_normalizer_of_psl24 e TbS
  change yb ∈ Subgroup.normalizer (Tb : Set (K ⧸ L)) at hybN
  set X := (T₀ : Subgroup K) ⊔ L with hXdef
  have hXcomap : X = Tb.comap φ := by
    apply le_antisymm
    · refine sup_le (Subgroup.le_comap_map _ _) (fun l hl => ?_)
      change φ l ∈ Tb
      have hl1 : φ l = 1 := (QuotientGroup.eq_one_iff l).mpr hl
      rw [hl1]
      exact Tb.one_mem
    · intro k hk
      obtain ⟨τ, hτ, hτk⟩ := hk
      have := (hφeq τ k).mp hτk
      rw [show k = τ * (τ⁻¹ * k) by group]
      exact X.mul_mem (Subgroup.mem_sup_left hτ) (Subgroup.mem_sup_right this)
  have hLN : (T₀ : Subgroup K) ≤ Subgroup.normalizer (L : Set K) :=
    fun _ _ => Subgroup.le_normalizer_of_normal (Subgroup.mem_top _)
  have hXcard : Nat.card X = 4 * Nat.card L := by
    rw [hXdef, card_sup_eq_mul_of_disjoint hLN hdisj, hT₀card]
  have hfacX : (Nat.card X).factorization 2 = 2 := by
    rw [hXcard, Nat.factorization_mul (by norm_num) Nat.card_pos.ne', Finsupp.add_apply,
      show (4 : ℕ) = 2 ^ 2 by norm_num, Nat.Prime.factorization_pow Nat.prime_two,
      Finsupp.single_eq_same, Nat.factorization_eq_zero_of_not_dvd hL2]
  obtain ⟨a, ha⟩ := QuotientGroup.mk'_surjective L yb
  change φ a = yb at ha
  have haX : ∀ τ ∈ (T₀ : Subgroup K), a * τ * a⁻¹ ∈ X := by
    intro τ hτ
    rw [hXcomap]
    change φ (a * τ * a⁻¹) ∈ Tb
    rw [map_mul, map_mul, map_inv, ha]
    exact (Subgroup.mem_normalizer_iff.mp hybN (φ τ)).mp ⟨τ, hτ, rfl⟩
  have hT₀X : (T₀ : Subgroup K) ≤ X := le_sup_left
  have haT₀X : (T₀ : Subgroup K).map (MulAut.conj a).toMonoidHom ≤ X := by
    rintro _ ⟨τ, hτ, rfl⟩
    exact haX τ hτ
  let P₁ : Sylow 2 X := Sylow.ofCard ((T₀ : Subgroup K).subgroupOf X) (by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hT₀X).toEquiv, hT₀card, hfacX]
    norm_num)
  let P₂ : Sylow 2 X := Sylow.ofCard
    (((T₀ : Subgroup K).map (MulAut.conj a).toMonoidHom).subgroupOf X) (by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe haT₀X).toEquiv,
      Subgroup.card_map_of_injective (MulAut.conj a).injective, hT₀card, hfacX]
    norm_num)
  obtain ⟨x, hx⟩ := MulAction.exists_smul_eq X P₂ P₁
  have hy₁N : (x : K) * a ∈ Subgroup.normalizer ((T₀ : Subgroup K) : Set K) := by
    refine mem_normalizer_of_conj_mem fun τ hτ => ?_
    have hmem : (⟨a * τ * a⁻¹, haX τ hτ⟩ : X) ∈ (P₂ : Subgroup X) := by
      change _ ∈ ((T₀ : Subgroup K).map (MulAut.conj a).toMonoidHom).subgroupOf X
      rw [Subgroup.mem_subgroupOf]
      exact ⟨τ, hτ, rfl⟩
    have hmem' : x * ⟨a * τ * a⁻¹, haX τ hτ⟩ * x⁻¹ ∈ (P₁ : Subgroup X) := by
      rw [← hx]
      exact ⟨_, hmem, rfl⟩
    change _ ∈ (T₀ : Subgroup K).subgroupOf X at hmem'
    rw [Subgroup.mem_subgroupOf] at hmem'
    simpa [mul_assoc] using hmem'
  have hxTb : φ x ∈ Tb := by
    have : (x : K) ∈ Tb.comap φ := hXcomap ▸ x.2
    exact this
  obtain ⟨τ₀, hτ₀, hτ₀x⟩ := hxTb
  set y₂ := τ₀⁻¹ * ((x : K) * a) with hy₂def
  have hy₂N : y₂ ∈ Subgroup.normalizer ((T₀ : Subgroup K) : Set K) :=
    Subgroup.mul_mem _ (Subgroup.inv_mem _ (Subgroup.le_normalizer hτ₀)) hy₁N
  have hy₂φ : φ y₂ = yb := by
    rw [hy₂def, map_mul, map_mul, map_inv, hτ₀x, ha]
    group
  obtain ⟨e₃, m, hm3, ho⟩ := Nat.exists_eq_pow_mul_and_not_dvd (orderOf_pos y₂).ne' 3
    (by norm_num)
  set y := y₂ ^ m with hydef
  have hm0 : m ≠ 0 := fun h0 => by rw [h0, mul_zero] at ho; exact (orderOf_pos y₂).ne' ho
  have hyo : orderOf y = 3 ^ e₃ := by
    rw [hydef, orderOf_pow_of_dvd hm0 (ho ▸ dvd_mul_left m _), ho,
      Nat.mul_div_cancel _ (Nat.pos_of_ne_zero hm0)]
  have hφy : orderOf (φ y) = 3 := by
    rw [hydef, map_pow, hy₂φ, Nat.Coprime.orderOf_pow (by
      rw [hyb3]; exact (Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hm3), hyb3]
  have hyN : y ∈ Subgroup.normalizer ((T₀ : Subgroup K) : Set K) := Subgroup.pow_mem _ hy₂N m
  have hyN' : (y : G) ∈ Subgroup.normalizer (T₀' : Set G) := map_normalizer_le _ ⟨y, hyN, rfl⟩
  have hy3 : orderOf (y : G) = 3 := by
    rw [Subgroup.orderOf_coe, hyo]
    rcases e₃ with _ | _ | e₃
    · exfalso
      rw [pow_zero, orderOf_eq_one_iff] at hyo
      rw [hyo, map_one, orderOf_one] at hφy
      omega
    · rfl
    · exfalso
      obtain ⟨s, hs⟩ := h.exists_setup_card_normalizer hp hV
      have h9 : 3 ^ (e₃ + 2) ∣ Nat.card (Subgroup.normalizer (T₀' : Set G)) := by
        rw [← hyo, ← Subgroup.orderOf_coe]
        exact Subgroup.orderOf_dvd_natCard _ hyN'
      rw [hs] at h9
      have h9' : 3 ^ 2 ∣ 24 * Nat.card s.Q := (pow_dvd_pow 3 (by omega)).trans h9
      have := s.three_not_dvd_card_Q hp3
      apply this
      have h3 : 3 ∣ 8 * Nat.card s.Q := by
        rw [show (24 : ℕ) = 3 * 8 by norm_num, mul_assoc, show (3 : ℕ) ^ 2 = 3 * 3 by norm_num]
          at h9'
        exact Nat.dvd_of_mul_dvd_mul_left (by norm_num) h9'
      exact (Nat.Coprime.dvd_mul_left (by norm_num : Nat.Coprime 3 8)).mp h3
  obtain ⟨u, hu2, hyu⟩ := h.exists_commute_of_mem_normalizer_kleinFour hp3 hV hyN' hy3
  obtain ⟨ab, -, hab⟩ := exists_inv_of_orderOf_three_of_psl24 e hφy
  obtain ⟨a₁, ha₁⟩ := QuotientGroup.mk'_surjective L ab
  change φ a₁ = ab at ha₁
  have hyK3 : orderOf y = 3 := by rw [← hy3, Subgroup.orderOf_coe]
  set Z := Subgroup.zpowers y ⊔ L with hZdef
  have hdisjZ : Disjoint (Subgroup.zpowers y) L := by
    rw [Subgroup.disjoint_def]
    intro z hz hzL
    have h1 : orderOf z ∣ 3 := hyK3 ▸ orderOf_dvd_of_mem_zpowers hz
    have h2 : orderOf z ∣ Nat.card L := Subgroup.orderOf_dvd_natCard _ hzL
    exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes
      ((Nat.Prime.coprime_iff_not_dvd Nat.prime_three).mpr hL3) h1 h2)
  have hyLN : Subgroup.zpowers y ≤ Subgroup.normalizer (L : Set K) :=
    fun _ _ => Subgroup.le_normalizer_of_normal (Subgroup.mem_top _)
  have hZcard : Nat.card Z = 3 * Nat.card L := by
    rw [hZdef, card_sup_eq_mul_of_disjoint hyLN hdisjZ, Nat.card_zpowers, hyK3]
  have hfacZ : (Nat.card Z).factorization 3 = 1 := by
    rw [hZcard, Nat.factorization_mul (by norm_num) Nat.card_pos.ne', Finsupp.add_apply,
      Nat.Prime.factorization_self Nat.prime_three, Nat.factorization_eq_zero_of_not_dvd hL3]
  have hyZ : Subgroup.zpowers y ≤ Z := le_sup_left
  have ha₁Z : a₁ * y * a₁⁻¹ ∈ Z := by
    have h1 : φ (a₁ * y * a₁⁻¹) = φ y⁻¹ := by
      rw [map_mul, map_mul, map_inv, map_inv, ha₁, hab]
    have h2 := (hφeq _ _).mp h1.symm
    rw [show a₁ * y * a₁⁻¹ = y⁻¹ * ((y⁻¹)⁻¹ * (a₁ * y * a₁⁻¹)) by group]
    exact Z.mul_mem (hyZ (Subgroup.inv_mem _ (Subgroup.mem_zpowers y)))
      (Subgroup.mem_sup_right h2)
  have hzZ : Subgroup.zpowers (a₁ * y * a₁⁻¹) ≤ Z := (Subgroup.zpowers_le).mpr ha₁Z
  let P₃ : Sylow 3 Z := Sylow.ofCard ((Subgroup.zpowers y).subgroupOf Z) (by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hyZ).toEquiv, Nat.card_zpowers, hyK3,
      hfacZ, pow_one])
  let P₄ : Sylow 3 Z := Sylow.ofCard ((Subgroup.zpowers (a₁ * y * a₁⁻¹)).subgroupOf Z) (by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hzZ).toEquiv, Nat.card_zpowers,
      ← MulAut.conj_apply, MulEquiv.orderOf_eq, hyK3, hfacZ, pow_one])
  obtain ⟨x', hx'⟩ := MulAction.exists_smul_eq Z P₄ P₃
  set g := (x' : K) * a₁ with hgdef
  have hgy : g * y * g⁻¹ ∈ Subgroup.zpowers y := by
    have hmem : (⟨a₁ * y * a₁⁻¹, ha₁Z⟩ : Z) ∈ (P₄ : Subgroup Z) := by
      change _ ∈ (Subgroup.zpowers (a₁ * y * a₁⁻¹)).subgroupOf Z
      rw [Subgroup.mem_subgroupOf]
      exact Subgroup.mem_zpowers _
    have hmem' : x' * ⟨a₁ * y * a₁⁻¹, ha₁Z⟩ * x'⁻¹ ∈ (P₃ : Subgroup Z) := by
      rw [← hx']
      exact ⟨_, hmem, rfl⟩
    change _ ∈ (Subgroup.zpowers y).subgroupOf Z at hmem'
    rw [Subgroup.mem_subgroupOf] at hmem'
    rw [hgdef]
    simpa [mul_assoc] using hmem'
  have hφx' : φ x' * φ y = φ y * φ x' := by
    have hx'Z : (x' : K) ∈ Subgroup.zpowers y ⊔ L := x'.2
    rw [← SetLike.mem_coe, Subgroup.coe_mul_of_left_le_normalizer_right _ _ hyLN] at hx'Z
    obtain ⟨z, hz, l, hl, hzl⟩ := hx'Z
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
    have hl1 : φ l = 1 := (QuotientGroup.eq_one_iff l).mpr hl
    rw [← hzl, map_mul, hl1, mul_one, map_zpow]
    exact (Commute.zpow_left (Commute.refl (φ y)) k).eq
  have hφg : φ (g * y * g⁻¹) = (φ y)⁻¹ := by
    have hg' : φ g = φ x' * ab := by rw [hgdef, map_mul, ha₁]
    rw [map_mul, map_mul, map_inv, hg']
    calc φ ↑x' * ab * φ y * (φ ↑x' * ab)⁻¹ = φ ↑x' * (ab * φ y * ab⁻¹) * (φ ↑x')⁻¹ := by
          group
      _ = φ ↑x' * (φ y)⁻¹ * (φ ↑x')⁻¹ := by rw [hab]
      _ = (φ ↑x' * φ y * (φ ↑x')⁻¹)⁻¹ := by group
      _ = (φ y)⁻¹ := by rw [hφx', mul_inv_cancel_right]
  have hgy' : g * y * g⁻¹ = y⁻¹ := by
    rcases (mem_zpowers_iff_of_orderOf_three hyK3).mp hgy with h1 | h1 | h1
    · exfalso
      have : y = 1 := by
        have := congrArg (fun w => g⁻¹ * w * g) h1
        simpa [mul_assoc] using this
      rw [this, orderOf_one] at hyK3
      omega
    · exfalso
      rw [h1] at hφg
      have : φ y ^ 2 = 1 := by
        rw [pow_two]
        nth_rewrite 1 [hφg]
        exact inv_mul_cancel _
      have := orderOf_dvd_of_pow_eq_one this
      rw [hφy] at this
      omega
    · rw [h1, ← inv_eq_of_mul_eq_one_right (show y * y ^ 2 = 1 by
        rw [← pow_succ']; exact pow_three_eq_one_of_orderOf hyK3)]
  refine h.lemma_7_1_a hp3 (x := (y : G)) (u := u) hy3 hu2 hyu (g : G) ?_
  have := congrArg Subtype.val hgy'
  simpa using this

end JTHyp

end CFSG.Walter.JT
