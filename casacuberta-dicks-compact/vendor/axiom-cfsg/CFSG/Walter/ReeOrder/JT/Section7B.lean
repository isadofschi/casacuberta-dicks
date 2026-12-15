/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section7B.lean`.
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
public import CFSG.Dihedral.OriginalSylowControl
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.CyclicSylowNormalOddComplement
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.Character.Basis
public import CFSG.ThirdParty.BrauerInduction.Background.ClassFun.ConjClasses
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Basic
public import CFSG.ThirdParty.BrauerInduction.Background.FDRep.Biproducts
public import CFSG.ThirdParty.BrauerInduction.Background.Group.Conjugacy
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection4.lemma_4_2_b
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourOfCommutingInvolutions
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2Subgroups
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
public import CFSG.Walter.ReeOrder.JT.Basic
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.PSL2
public import CFSG.Walter.ReeOrder.JT.PSL2Torus
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4B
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

section General

variable {X : Type*} [Group X]

theorem eq_mul_of_mem_kleinFour [Finite X] {V : Subgroup X} (hV : IsKleinFour V) {x y z : X}
    (hx : x ∈ V) (hy : y ∈ V) (hz : z ∈ V) (hx1 : x ≠ 1) (hy1 : y ≠ 1) (hxy : x ≠ y)
    (hz1 : z ≠ 1) (hzx : z ≠ x) (hzy : z ≠ y) : z = x * y :=
  congrArg Subtype.val (IsKleinFour.eq_mul_of_ne_all (G := V) (x := ⟨x, hx⟩) (y := ⟨y, hy⟩)
    (z := ⟨z, hz⟩) (fun h0 => hx1 (congrArg Subtype.val h0))
    (fun h0 => hy1 (congrArg Subtype.val h0)) (fun h0 => hxy (congrArg Subtype.val h0))
    (fun h0 => hz1 (congrArg Subtype.val h0)) (fun h0 => hzx (congrArg Subtype.val h0))
    (fun h0 => hzy (congrArg Subtype.val h0)))

theorem exists_normal_odd_of_kleinFour_sylow [Finite X] (V : Sylow 2 X)
    (hV : IsKleinFour (V : Subgroup X)) {u w : X} (hu : u ∈ V) (hw : w ∈ V) (hu1 : u ≠ 1)
    (hw1 : w ≠ 1) (huw : ∀ g : X, g * u * g⁻¹ ≠ w) :
    ∃ M : Subgroup X, M.Normal ∧ Odd (Nat.card M) ∧ Nat.card X = 4 * Nat.card M := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have huw' : u ≠ w := fun h0 => huw 1 (by rw [h0]; group)
  have hVN : ∀ n ∈ Subgroup.normalizer ((V : Subgroup X) : Set X), ∀ x ∈ (V : Subgroup X),
      n * x * n⁻¹ ∈ (V : Subgroup X) := fun n hn x hx =>
    (Subgroup.mem_normalizer_iff.mp hn x).mp hx
  have huwV : u * w ∈ (V : Subgroup X) := (V : Subgroup X).mul_mem hu hw
  obtain ⟨z, hzV, hz1, hz⟩ : ∃ z ∈ (V : Subgroup X), z ≠ 1 ∧
      ∀ n ∈ Subgroup.normalizer ((V : Subgroup X) : Set X), n * z = z * n := by
    by_contra hcon
    push Not at hcon
    obtain ⟨n₁, hn₁, hn₁u⟩ := hcon u hu hu1
    obtain ⟨n₂, hn₂, hn₂w⟩ := hcon w hw hw1
    have hc1 : ∀ {n x : X}, n * x ≠ x * n → n * x * n⁻¹ ≠ x := fun {n x} h0 h1 =>
      h0 (by calc n * x = n * x * n⁻¹ * n := by group
        _ = x * n := by rw [h1])
    have hne1 : ∀ {n x : X}, x ≠ 1 → n * x * n⁻¹ ≠ 1 := fun {n x} hx h0 =>
      hx (by have := congrArg (fun y => n⁻¹ * y * n) h0; simpa [mul_assoc] using this)
    have h1 : n₁ * u * n₁⁻¹ = u * w :=
      eq_mul_of_mem_kleinFour hV hu hw (hVN n₁ hn₁ u hu) hu1 hw1 huw' (hne1 hu1) (hc1 hn₁u)
        (huw n₁)
    have h2 : n₂ * w * n₂⁻¹ = u * w :=
      eq_mul_of_mem_kleinFour hV hu hw (hVN n₂ hn₂ w hw) hu1 hw1 huw' (hne1 hw1)
        (fun h0 => huw n₂⁻¹ (by rw [← h0]; group)) (hc1 hn₂w)
    apply huw (n₂⁻¹ * n₁)
    calc n₂⁻¹ * n₁ * u * (n₂⁻¹ * n₁)⁻¹ = n₂⁻¹ * (n₁ * u * n₁⁻¹) * n₂ := by group
      _ = n₂⁻¹ * (n₂ * w * n₂⁻¹) * n₂ := by rw [h1, h2]
      _ = w := by group
  obtain ⟨M₁, hM₁, hM₁i⟩ :=
    exists_normal_index_eq_of_commute_normalizer V hV.isMulCommutative hzV hz1 hz
  have hM₁card : Nat.card X = 2 * Nat.card M₁ := by
    rw [← Subgroup.card_mul_index M₁, hM₁i, mul_comm]
  have hfac : (Nat.card X).factorization 2 = 2 := by
    have h1 := Sylow.card_eq_multiplicity V
    rw [hV.card_four, show (4 : ℕ) = 2 ^ 2 by norm_num] at h1
    exact (Nat.pow_right_injective le_rfl h1).symm
  have hfac₁ : (Nat.card M₁).factorization 2 = 1 := by
    rw [hM₁card, Nat.factorization_mul (by norm_num) Nat.card_pos.ne', Finsupp.add_apply,
      Nat.Prime.factorization_self Nat.prime_two] at hfac
    omega
  let S₁ : Sylow 2 M₁ := default
  have hS₁ : Nat.card (S₁ : Subgroup M₁) = 2 := by
    rw [Sylow.card_eq_multiplicity, hfac₁, pow_one]
  have hS₁c : IsCyclic (S₁ : Subgroup M₁) := isCyclic_of_prime_card hS₁
  obtain ⟨hKcard, -, -, ⟨-, hKodd, -, -⟩, hKchar⟩ :=
    cyclic_sylow_normal_odd_complement S₁ hS₁c
  refine ⟨(pPrimeCore 2 M₁).map M₁.subtype, ConjAct.normal_of_characteristic_of_normal, ?_, ?_⟩
  · rw [Subgroup.card_map_of_injective M₁.subtype_injective]
    exact hKodd
  · rw [Subgroup.card_map_of_injective M₁.subtype_injective, hKcard, hS₁, hM₁card]
    have h2 : 2 ∣ Nat.card M₁ := hS₁ ▸ Subgroup.card_subgroup_dvd_card (S₁ : Subgroup M₁)
    obtain ⟨k, hk⟩ := h2
    rw [hk]
    omega

end General

namespace Setup

variable {G : Type} [Group G] [Finite G] {h : JTHyp G} (s : Setup h) (hp : h.p ≠ 2)
include hp

theorem exists_conj_le_Q_of_eight_dvd
    {W : Subgroup G} (hWodd : Odd (Nat.card W))
    (h8 : 8 ∣ Nat.card (Subgroup.normalizer (W : Set G))) :
    ∃ g : G, W.map (MulAut.conj g).toMonoidHom ≤ s.Q := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨H, hH⟩ := Sylow.exists_subgroup_card_pow_prime
    (G := Subgroup.normalizer (W : Set G)) 2 (n := 3) (by norm_num; exact h8)
  set H₁ := H.map (Subgroup.normalizer (W : Set G)).subtype
  have hH₁ : Nat.card H₁ = 8 := by
    rw [Subgroup.card_map_of_injective (Subgroup.normalizer (W : Set G)).subtype_injective, hH]
    norm_num
  have hfac : (Nat.card G).factorization 2 = 3 := by
    have h1 := h.card_sylow hp s.S s.t_mem_S
    rw [Sylow.card_eq_multiplicity, show (8 : ℕ) = 2 ^ 3 by norm_num] at h1
    exact Nat.pow_right_injective le_rfl h1
  let S' : Sylow 2 G := Sylow.ofCard H₁ (by rw [hH₁, hfac]; norm_num)
  exact s.lemma_4_2_b hp ⟨hWodd, S', Subgroup.map_subtype_le H⟩

end Setup

namespace JTHyp

variable {G : Type} [Group G] [Finite G] (h : JTHyp G) (hp3 : h.p = 3)
include hp3

theorem exists_normal_odd_normalizer_of_mem_torus
    {C : Subgroup G} (hCF : C ≤ h.F)
    (hC : IsCyclic C) (hCcard : 2 * Nat.card C + 1 = h.q) {x : G} (hxC : x ∈ C) (hx1 : x ≠ 1) :
    ∃ M : Subgroup (Subgroup.normalizer (Subgroup.zpowers x : Set G)), M.Normal ∧
      Odd (Nat.card M) ∧
      Nat.card (Subgroup.normalizer (Subgroup.zpowers x : Set G)) = 4 * Nat.card M := by
  classical
  have hp := h.p_ne_two_of_eq_three hp3
  have hq8 := h.q_mod_eight_of_eq_three hp3
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨w, hU⟩ := exists_torusData_of_isCyclic h.F h.iso hp h.five_lt
    (by rw [← JTHyp.q_eq]; omega) hCF hC hCcard
  have hxF : x ∈ h.F := hCF hxC
  have hwF : w ∈ h.F := hU.w_mem
  have hwx : w * x * w⁻¹ = x⁻¹ := hU.inv x hxC
  have hxodd : Odd (orderOf x) := by
    refine Odd.of_dvd_nat (Nat.odd_iff.mpr ?_) (Subgroup.orderOf_dvd_natCard C hxC)
    omega
  set N₀ := Subgroup.normalizer (Subgroup.zpowers x : Set G) with hN₀def
  have htN : h.t ∈ N₀ := mem_normalizer_zpowers_of_commute (h.commute_of_mem_F hxF).symm
  have hwN : w ∈ N₀ := by
    refine (conj_smul_eq_iff (K := Subgroup.zpowers x)).mp ?_
    change (Subgroup.zpowers x).map (MulAut.conj w).toMonoidHom = Subgroup.zpowers x
    rw [MonoidHom.map_zpowers]
    change Subgroup.zpowers (w * x * w⁻¹) = Subgroup.zpowers x
    rw [hwx, Subgroup.zpowers_inv]
  have htw : Commute h.t w := (h.commute_of_mem_F hwF).symm
  have htne : h.t ≠ w := fun h0 => h.t_not_mem (h0 ▸ hwF)
  have hw1 : w ≠ 1 := fun h0 => hU.w_not_mem (h0 ▸ C.one_mem)
  set V := GorensteinWalter.kleinFourOfCommutingInvolutions h.t w h.t_mul_t hU.w_mul_self htw
    with hVdef
  have hV : IsKleinFour V := GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions
    _ _ _ _ h.t_ne_one hw1 htne htw
  have hmemV : ∀ y, y ∈ V ↔ y = h.t * w ∨ y = h.t ∨ y = w ∨ y = 1 := fun y => Iff.rfl
  have htV : h.t ∈ V := (hmemV _).mpr (Or.inr (Or.inl rfl))
  have hwV : w ∈ V := (hmemV _).mpr (Or.inr (Or.inr (Or.inl rfl)))
  have hVN : V ≤ N₀ := fun y hy => by
    rcases (hmemV y).mp hy with rfl | rfl | rfl | rfl
    · exact N₀.mul_mem htN hwN
    · exact htN
    · exact hwN
    · exact N₀.one_mem
  have hV2 : IsPGroup 2 V := IsPGroup.of_card (n := 2) (by rw [hV.card_four]; norm_num)
  obtain ⟨S', hS'⟩ := hV2.exists_le_sylow
  let s : Setup h := ⟨S', hS' htV, V, hS', hV, htV⟩
  have h8 : ¬ 8 ∣ Nat.card N₀ := by
    intro h8
    obtain ⟨g, hg⟩ := s.exists_conj_le_Q_of_eight_dvd hp
      (by rw [Nat.card_zpowers]; exact hxodd) h8
    have h1 : orderOf x ∣ Nat.card s.Q := by
      have := Subgroup.card_dvd_of_le hg
      rwa [Subgroup.card_map_of_injective (MulAut.conj g).injective, Nat.card_zpowers] at this
    have h4 := s.four_mul_card_Q hp
    rw [h.eps_eq_one_of_eq_three hp3] at h4
    have h4' : 4 * Nat.card s.Q = h.q + 1 := by exact_mod_cast h4
    have h2 : orderOf x ∣ Nat.card C := Subgroup.orderOf_dvd_natCard C hxC
    have h3 : orderOf x ∣ 2 * Nat.card s.Q := dvd_mul_of_dvd_right h1 2
    have h5 : 2 * Nat.card s.Q = Nat.card C + 1 := by omega
    rw [h5] at h3
    have := (Nat.dvd_add_right h2).mp h3
    exact hx1 (orderOf_eq_one_iff.mp (Nat.dvd_one.mp this))
  have hVcard : Nat.card (V.subgroupOf N₀) = 4 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVN).toEquiv, hV.card_four]
  have hfacN : (Nat.card N₀).factorization 2 = 2 := by
    have h4 : 2 ^ 2 ∣ Nat.card N₀ := by
      rw [show (2 : ℕ) ^ 2 = 4 by norm_num, ← hV.card_four]
      exact Subgroup.card_dvd_of_le hVN
    have h8' : ¬ 2 ^ 3 ∣ Nat.card N₀ := by norm_num; exact h8
    rw [Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_two Nat.card_pos.ne'] at h4 h8'
    omega
  let VS : Sylow 2 N₀ := Sylow.ofCard (V.subgroupOf N₀) (by rw [hVcard, hfacN]; norm_num)
  have hVS : IsKleinFour (VS : Subgroup N₀) := by
    have e : (V.subgroupOf N₀) ≃* V := Subgroup.subgroupOfEquivOfLe hVN
    exact ⟨hVcard, by
      change Monoid.exponent (V.subgroupOf N₀) = 2
      rw [Monoid.exponent_eq_of_mulEquiv e, hV.exponent_two]⟩
  have hnc : ∀ g : N₀, g * ⟨h.t, htN⟩ * g⁻¹ ≠ ⟨w, hwN⟩ := by
    intro g hg
    have hg' : (g : G) * h.t * (g : G)⁻¹ = w := congrArg Subtype.val hg
    have hgx : (g : G) * x * (g : G)⁻¹ ∈ Subgroup.zpowers x :=
      (Subgroup.mem_normalizer_iff.mp g.2 x).mp (Subgroup.mem_zpowers x)
    have hz : Subgroup.zpowers ((g : G) * x * (g : G)⁻¹) = Subgroup.zpowers x :=
      Subgroup.eq_of_le_of_card_ge ((Subgroup.zpowers_le).mpr hgx) (by
        rw [Nat.card_zpowers, Nat.card_zpowers, ← MulAut.conj_apply, MulEquiv.orderOf_eq])
    have hxz : x ∈ Subgroup.zpowers ((g : G) * x * (g : G)⁻¹) := hz ▸ Subgroup.mem_zpowers x
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hxz
    have htx : Commute h.t x := (h.commute_of_mem_F hxF).symm
    have hc : Commute w ((g : G) * x * (g : G)⁻¹) := by
      rw [← hg']
      change (g : G) * h.t * (g : G)⁻¹ * ((g : G) * x * (g : G)⁻¹) =
        (g : G) * x * (g : G)⁻¹ * ((g : G) * h.t * (g : G)⁻¹)
      calc (g : G) * h.t * (g : G)⁻¹ * ((g : G) * x * (g : G)⁻¹) =
          (g : G) * (h.t * x) * (g : G)⁻¹ := by group
        _ = (g : G) * (x * h.t) * (g : G)⁻¹ := by rw [htx.eq]
        _ = _ := by group
    have hwx' : w * x = x * w := by
      have := (hc.zpow_right k).eq
      rwa [hk] at this
    have hxx : x = x⁻¹ := by rw [← hwx, hwx', mul_inv_cancel_right]
    apply hx1
    have h2 : orderOf x ∣ 2 := orderOf_dvd_of_pow_eq_one (by
      rw [pow_two]; nth_rewrite 2 [hxx]; exact mul_inv_cancel x)
    rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h1 | h1
    · exact orderOf_eq_one_iff.mp h1
    · rw [h1] at hxodd
      exact absurd hxodd (by decide)
  obtain ⟨M, hMn, hModd, hMcard⟩ := exists_normal_odd_of_kleinFour_sylow VS hVS
    (u := ⟨h.t, htN⟩) (w := ⟨w, hwN⟩) (by
      change (⟨h.t, htN⟩ : N₀) ∈ V.subgroupOf N₀
      rw [Subgroup.mem_subgroupOf]; exact htV)
    (by change (⟨w, hwN⟩ : N₀) ∈ V.subgroupOf N₀; rw [Subgroup.mem_subgroupOf]; exact hwV)
    (fun h0 => h.t_ne_one (congrArg Subtype.val h0)) (fun h0 => hw1 (congrArg Subtype.val h0))
    hnc
  exact ⟨M, hMn, hModd, hMcard⟩

theorem lemma_7_4
    {C : Subgroup G} (hCF : C ≤ h.F) (hC : IsCyclic C)
    (hCcard : 2 * Nat.card C + 1 = h.q) {x : G} (hxC : x ∈ C) (hx1 : x ≠ 1) :
    ¬ 3 ∣ Nat.card (Subgroup.centralizer ({x} : Set G)) := by
  classical
  have hp := h.p_ne_two_of_eq_three hp3
  have hq8 := h.q_mod_eight_of_eq_three hp3
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨w, hU⟩ := exists_torusData_of_isCyclic h.F h.iso hp h.five_lt
    (by rw [← JTHyp.q_eq]; omega) hCF hC hCcard
  have hxF : x ∈ h.F := hCF hxC
  have hwF : w ∈ h.F := hU.w_mem
  have hwx : w * x * w⁻¹ = x⁻¹ := hU.inv x hxC
  have hxodd : Odd (orderOf x) := by
    refine Odd.of_dvd_nat (Nat.odd_iff.mpr ?_) (Subgroup.orderOf_dvd_natCard C hxC)
    omega
  set N₀ := Subgroup.normalizer (Subgroup.zpowers x : Set G) with hN₀def
  have htN : h.t ∈ N₀ := mem_normalizer_zpowers_of_commute (h.commute_of_mem_F hxF).symm
  have hwN : w ∈ N₀ := by
    refine (conj_smul_eq_iff (K := Subgroup.zpowers x)).mp ?_
    change (Subgroup.zpowers x).map (MulAut.conj w).toMonoidHom = Subgroup.zpowers x
    rw [MonoidHom.map_zpowers]
    change Subgroup.zpowers (w * x * w⁻¹) = Subgroup.zpowers x
    rw [hwx, Subgroup.zpowers_inv]
  have htw : Commute h.t w := (h.commute_of_mem_F hwF).symm
  have htne : h.t ≠ w := fun h0 => h.t_not_mem (h0 ▸ hwF)
  have hw1 : w ≠ 1 := fun h0 => hU.w_not_mem (h0 ▸ C.one_mem)
  set V := GorensteinWalter.kleinFourOfCommutingInvolutions h.t w h.t_mul_t hU.w_mul_self htw
    with hVdef
  have hV : IsKleinFour V := GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions
    _ _ _ _ h.t_ne_one hw1 htne htw
  have hmemV : ∀ y, y ∈ V ↔ y = h.t * w ∨ y = h.t ∨ y = w ∨ y = 1 := fun y => Iff.rfl
  have htV : h.t ∈ V := (hmemV _).mpr (Or.inr (Or.inl rfl))
  have hwV : w ∈ V := (hmemV _).mpr (Or.inr (Or.inr (Or.inl rfl)))
  have hVN : V ≤ N₀ := fun y hy => by
    rcases (hmemV y).mp hy with rfl | rfl | rfl | rfl
    · exact N₀.mul_mem htN hwN
    · exact htN
    · exact hwN
    · exact N₀.one_mem
  have hV2 : IsPGroup 2 V := IsPGroup.of_card (n := 2) (by rw [hV.card_four]; norm_num)
  obtain ⟨S', hS'⟩ := hV2.exists_le_sylow
  let s : Setup h := ⟨S', hS' htV, V, hS', hV, htV⟩
  have h8 : ¬ 8 ∣ Nat.card N₀ := by
    intro h8
    obtain ⟨g, hg⟩ := s.exists_conj_le_Q_of_eight_dvd hp
      (by rw [Nat.card_zpowers]; exact hxodd) h8
    have h1 : orderOf x ∣ Nat.card s.Q := by
      have := Subgroup.card_dvd_of_le hg
      rwa [Subgroup.card_map_of_injective (MulAut.conj g).injective, Nat.card_zpowers] at this
    have h4 := s.four_mul_card_Q hp
    rw [h.eps_eq_one_of_eq_three hp3] at h4
    have h4' : 4 * Nat.card s.Q = h.q + 1 := by exact_mod_cast h4
    have h2 : orderOf x ∣ Nat.card C := Subgroup.orderOf_dvd_natCard C hxC
    have h3 : orderOf x ∣ 2 * Nat.card s.Q := dvd_mul_of_dvd_right h1 2
    have h5 : 2 * Nat.card s.Q = Nat.card C + 1 := by omega
    rw [h5] at h3
    have := (Nat.dvd_add_right h2).mp h3
    exact hx1 (orderOf_eq_one_iff.mp (Nat.dvd_one.mp this))
  have hVcard : Nat.card (V.subgroupOf N₀) = 4 := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVN).toEquiv, hV.card_four]
  have hfacN : (Nat.card N₀).factorization 2 = 2 := by
    have h4 : 2 ^ 2 ∣ Nat.card N₀ := by
      rw [show (2 : ℕ) ^ 2 = 4 by norm_num, ← hV.card_four]
      exact Subgroup.card_dvd_of_le hVN
    have h8' : ¬ 2 ^ 3 ∣ Nat.card N₀ := by norm_num; exact h8
    rw [Nat.Prime.pow_dvd_iff_le_factorization Nat.prime_two Nat.card_pos.ne'] at h4 h8'
    omega
  let VS : Sylow 2 N₀ := Sylow.ofCard (V.subgroupOf N₀) (by rw [hVcard, hfacN]; norm_num)
  have hVS : IsKleinFour (VS : Subgroup N₀) := by
    have e : (V.subgroupOf N₀) ≃* V := Subgroup.subgroupOfEquivOfLe hVN
    exact ⟨hVcard, by
      change Monoid.exponent (V.subgroupOf N₀) = 2
      rw [Monoid.exponent_eq_of_mulEquiv e, hV.exponent_two]⟩
  have hnc : ∀ g : N₀, g * ⟨h.t, htN⟩ * g⁻¹ ≠ ⟨w, hwN⟩ := by
    intro g hg
    have hg' : (g : G) * h.t * (g : G)⁻¹ = w := congrArg Subtype.val hg
    have hgx : (g : G) * x * (g : G)⁻¹ ∈ Subgroup.zpowers x :=
      (Subgroup.mem_normalizer_iff.mp g.2 x).mp (Subgroup.mem_zpowers x)
    have hz : Subgroup.zpowers ((g : G) * x * (g : G)⁻¹) = Subgroup.zpowers x :=
      Subgroup.eq_of_le_of_card_ge ((Subgroup.zpowers_le).mpr hgx) (by
        rw [Nat.card_zpowers, Nat.card_zpowers, ← MulAut.conj_apply, MulEquiv.orderOf_eq])
    have hxz : x ∈ Subgroup.zpowers ((g : G) * x * (g : G)⁻¹) := hz ▸ Subgroup.mem_zpowers x
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp hxz
    have htx : Commute h.t x := (h.commute_of_mem_F hxF).symm
    have hc : Commute w ((g : G) * x * (g : G)⁻¹) := by
      rw [← hg']
      change (g : G) * h.t * (g : G)⁻¹ * ((g : G) * x * (g : G)⁻¹) =
        (g : G) * x * (g : G)⁻¹ * ((g : G) * h.t * (g : G)⁻¹)
      calc (g : G) * h.t * (g : G)⁻¹ * ((g : G) * x * (g : G)⁻¹) =
          (g : G) * (h.t * x) * (g : G)⁻¹ := by group
        _ = (g : G) * (x * h.t) * (g : G)⁻¹ := by rw [htx.eq]
        _ = _ := by group
    have hwx' : w * x = x * w := by
      have := (hc.zpow_right k).eq
      rwa [hk] at this
    have hxx : x = x⁻¹ := by rw [← hwx, hwx', mul_inv_cancel_right]
    apply hx1
    have h2 : orderOf x ∣ 2 := orderOf_dvd_of_pow_eq_one (by
      rw [pow_two]; nth_rewrite 2 [hxx]; exact mul_inv_cancel x)
    rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h1 | h1
    · exact orderOf_eq_one_iff.mp h1
    · rw [h1] at hxodd
      exact absurd hxodd (by decide)
  obtain ⟨M, hMn, hModd, hMcard⟩ := exists_normal_odd_of_kleinFour_sylow VS hVS
    (u := ⟨h.t, htN⟩) (w := ⟨w, hwN⟩) (by
      change (⟨h.t, htN⟩ : N₀) ∈ V.subgroupOf N₀
      rw [Subgroup.mem_subgroupOf]; exact htV)
    (by change (⟨w, hwN⟩ : N₀) ∈ V.subgroupOf N₀; rw [Subgroup.mem_subgroupOf]; exact hwV)
    (fun h0 => h.t_ne_one (congrArg Subtype.val h0)) (fun h0 => hw1 (congrArg Subtype.val h0))
    hnc
  set M' := M.map N₀.subtype with hM'def
  have hM'card : Nat.card M' = Nat.card M := Subgroup.card_map_of_injective N₀.subtype_injective
  have hVM' : V ≤ Subgroup.normalizer (M' : Set G) := by
    intro v hv
    refine mem_normalizer_of_conj_mem fun y hy => ?_
    obtain ⟨m, hm, rfl⟩ := hy
    exact ⟨⟨v, hVN hv⟩ * m * ⟨v, hVN hv⟩⁻¹, hMn.conj_mem m hm _, rfl⟩
  obtain ⟨P₀, ⟨hP₀M, hP₀3, hP₀max⟩, hP₀V⟩ := CFSG.DihedralBlueprint.normalized_exists_sylow 2 3
    Nat.prime_two Nat.prime_three V M' hV2 hVM'
    ((Nat.coprime_two_left).mpr (hM'card ▸ hModd))
  change V ≤ Subgroup.normalizer (P₀ : Set G) at hP₀V
  have hdisj : Disjoint V P₀ := by
    rw [Subgroup.disjoint_def]
    intro y hyV hyP
    obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP₀3
    have h1 : orderOf y ∣ 4 := hV.card_four ▸ Subgroup.orderOf_dvd_natCard V hyV
    have h2 : orderOf y ∣ 3 ^ k := hk ▸ Subgroup.orderOf_dvd_natCard P₀ hyP
    exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes (Nat.Coprime.pow_right _ (by norm_num))
      h1 h2)
  set H := V ⊔ P₀ with hHdef
  obtain ⟨k, hk⟩ := IsPGroup.iff_card.mp hP₀3
  have hHcard : Nat.card H = 4 * 3 ^ k := by
    rw [hHdef, card_sup_eq_mul_of_disjoint hP₀V hdisj, hV.card_four, hk]
  have hHprimes : ∀ r : ℕ, r.Prime → r ∣ Nat.card H → r = 2 ∨ r = 3 := by
    intro r hr hrH
    rw [hHcard, show (4 : ℕ) = 2 ^ 2 by norm_num] at hrH
    rcases (Nat.Prime.dvd_mul hr).mp hrH with h1 | h1
    · exact Or.inl ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp (hr.dvd_of_dvd_pow h1))
    · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_three).mp (hr.dvd_of_dvd_pow h1))
  obtain ⟨⟨P₂, hP₂⟩, -⟩ := h.lemma_7_2 hp3 hHprimes (by rw [hHcard]; exact dvd_mul_right 4 _)
  have hVH : V ≤ H := le_sup_left
  have hfacH : (Nat.card H).factorization 2 = 2 := by
    rw [hHcard, Nat.factorization_mul (by norm_num) (by positivity), Finsupp.add_apply,
      show (4 : ℕ) = 2 ^ 2 by norm_num, Nat.Prime.factorization_pow Nat.prime_two,
      Finsupp.single_eq_same, Nat.factorization_eq_zero_of_not_dvd (by
        intro h2
        have := (Nat.prime_dvd_prime_iff_eq Nat.prime_two Nat.prime_three).mp
          (Nat.prime_two.dvd_of_dvd_pow h2)
        omega)]
  let VH : Sylow 2 H := Sylow.ofCard (V.subgroupOf H) (by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVH).toEquiv, hV.card_four, hfacH]
    norm_num)
  have hVHn : (V.subgroupOf H).Normal := by
    have : Unique (Sylow 2 H) := Sylow.unique_of_normal P₂ hP₂
    have hVP : VH = P₂ := Subsingleton.elim _ _
    have : (VH : Subgroup H) = V.subgroupOf H := rfl
    rw [← this, hVP]
    exact hP₂
  have hP₀C : P₀ ≤ Subgroup.centralizer (V : Set G) := by
    intro y hy
    rw [Subgroup.mem_centralizer_iff]
    intro v hv
    have h1 : y * v * y⁻¹ ∈ V := by
      have := hVHn.conj_mem ⟨v, hVH hv⟩ (by rw [Subgroup.mem_subgroupOf]; exact hv)
        ⟨y, Subgroup.mem_sup_right hy⟩
      rw [Subgroup.mem_subgroupOf] at this
      exact this
    have h2 : v * y⁻¹ * v⁻¹ ∈ P₀ :=
      (Subgroup.mem_normalizer_iff.mp (hP₀V hv) y⁻¹).mp (P₀.inv_mem hy)
    have h3 : y * v * y⁻¹ * v⁻¹ = 1 := (Subgroup.disjoint_def.mp hdisj)
      (V.mul_mem h1 (V.inv_mem hv))
      (by rw [show y * v * y⁻¹ * v⁻¹ = y * (v * y⁻¹ * v⁻¹) by group]; exact P₀.mul_mem hy h2)
    calc v * y = (y * v * y⁻¹ * v⁻¹)⁻¹ * y * v := by group
      _ = y * v := by rw [h3, inv_one, one_mul]
  have hk0 : k = 0 := by
    by_contra hk0
    apply h.three_not_dvd_card_centralizer hp3 hV
    exact (dvd_pow_self 3 hk0).trans (hk ▸ Subgroup.card_dvd_of_le hP₀C)
  have hP₀bot : P₀ = ⊥ := by
    rw [← Subgroup.card_eq_one, hk, hk0, pow_zero]
  have hM3 : ¬ 3 ∣ Nat.card M' := by
    intro h3
    obtain ⟨⟨z, hz⟩, hzo⟩ := exists_prime_orderOf_dvd_card' (G := M') 3 h3
    have hz3 : IsPGroup 3 (Subgroup.zpowers z) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, ← hzo, Subgroup.orderOf_mk, pow_one])
    have := hP₀max (Subgroup.zpowers z) ((Subgroup.zpowers_le).mpr hz) hz3
      (hP₀bot ▸ bot_le)
    rw [hP₀bot, Subgroup.zpowers_eq_bot] at this
    rw [Subgroup.orderOf_mk, this, orderOf_one] at hzo
    omega
  have hN₀3 : ¬ 3 ∣ Nat.card N₀ := by
    rw [hMcard, ← hM'card]
    intro h3
    exact hM3 ((Nat.Coprime.dvd_mul_left (by norm_num : Nat.Coprime 3 4)).mp h3)
  intro h3
  apply hN₀3
  refine h3.trans (Subgroup.card_dvd_of_le fun y hy => ?_)
  exact mem_normalizer_zpowers_of_commute (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy)

end JTHyp

end CFSG.Walter.JT
