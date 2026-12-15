/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/PSL24.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_14
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_8_27
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_8_3_split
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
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
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4C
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

open scoped MatrixGroups IsMulCommutative Pointwise

section PSL24

variable {L : Type*} [Group L]

theorem card_of_psl24 (e : L ≃* PSL(2, GaloisField 2 2)) : Nat.card L = 60 := by
  rw [Nat.card_congr e.toEquiv]
  have hK : Nat.card (GaloisField 2 2) = 4 := by rw [GaloisField.card 2 2 (by norm_num)]; norm_num
  have : CharP (GaloisField 2 2) 2 := inferInstance
  have hcenter := CFSG.BenderSuzuki.External.huppert614_card_center_of_neg_one_eq_one
    (K := GaloisField 2 2) (CharTwo.neg_eq 1)
  have hcard := CFSG.BenderSuzuki.External.huppert614_card_psl_mul_center
    (K := GaloisField 2 2)
  rw [hK, hcenter] at hcard
  norm_num at hcard
  exact hcard

theorem isSimpleGroup_of_psl24 (e : L ≃* PSL(2, GaloisField 2 2)) : IsSimpleGroup L := by
  have : IsSimpleGroup PSL(2, GaloisField 2 2) :=
    Matrix.ProjectiveSpecialLinearGroup.rank_two_simple (by
      rw [GaloisField.card 2 2 (by norm_num)]; norm_num)
  exact e.isSimpleGroup

theorem orderOf_dvd_of_psl24 [Finite L] (e : L ≃* PSL(2, GaloisField 2 2)) (x : L) :
    orderOf x ∣ 4 ∨ orderOf x ∣ 3 ∨ orderOf x ∣ 5 := by
  set K := GaloisField 2 2
  have hK : Nat.card K = 2 ^ 2 := GaloisField.card 2 2 (by norm_num)
  by_cases hx : e x = 1
  · left
    rw [← MulEquiv.orderOf_eq e, hx, orderOf_one]
    exact one_dvd _
  let P : Sylow 2 PSL(2, K) := default
  obtain ⟨U, S, -, hU, -, hS, hpart⟩ :=
    CFSG.BenderSuzuki.External.huppert_II_8_5_a_psl2_cover (F := K) (p := 2) (f := 2) hK P
  rw [hK] at hU hS
  norm_num at hU hS
  have hP : Nat.card (P : Subgroup PSL(2, K)) = 4 := by
    rw [Sylow.card_eq_multiplicity, Nat.card_congr e.symm.toEquiv, card_of_psl24 e,
      show (60 : ℕ) = 2 ^ 2 * 15 by norm_num, Nat.factorization_mul (by norm_num) (by norm_num),
      Finsupp.add_apply, Nat.Prime.factorization_pow Nat.prime_two,
      Nat.factorization_eq_zero_of_not_dvd (by norm_num)]
    simp
  obtain ⟨T, ⟨hxT, hT⟩, -⟩ := hpart (e x) hx
  rw [← MulEquiv.orderOf_eq e]
  rcases hT with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩
  · left
    have := Subgroup.orderOf_dvd_natCard _ hxT
    rwa [Subgroup.card_map_of_injective (MulAut.conj g).injective, hP] at this
  · right; left
    have := Subgroup.orderOf_dvd_natCard _ hxT
    rwa [Subgroup.card_map_of_injective (MulAut.conj g).injective, hU] at this
  · right; right
    have := Subgroup.orderOf_dvd_natCard _ hxT
    rwa [Subgroup.card_map_of_injective (MulAut.conj g).injective, hS] at this

theorem eq_one_of_commute_of_psl24 [Finite L] (e : L ≃* PSL(2, GaloisField 2 2)) {x y : L}
    (hx : Odd (orderOf x)) (hy : orderOf y = 2) (hxy : x * y = y * x) : x = 1 := by
  have hcop : Nat.Coprime (orderOf x) (orderOf y) := by
    rw [hy]
    exact Nat.coprime_two_right.mpr hx
  have hord := Commute.orderOf_mul_eq_mul_orderOf_of_coprime hxy hcop
  rw [hy] at hord
  have hx3 : orderOf x ∣ 15 := by
    have h60 : orderOf x ∣ 60 := card_of_psl24 e ▸ orderOf_dvd_natCard x
    have : Nat.Coprime (orderOf x) 4 := by
      rw [show (4 : ℕ) = 2 ^ 2 by norm_num]
      exact Nat.Coprime.pow_right 2 (Nat.coprime_two_right.mpr hx)
    exact this.dvd_of_dvd_mul_left (by simpa [show (60 : ℕ) = 4 * 15 by norm_num] using h60)
  rcases orderOf_dvd_of_psl24 e (x * y) with h | h | h <;> rw [hord] at h
  all_goals
    have : orderOf x ∣ 15 := hx3
    have hpos : 0 < orderOf x := orderOf_pos x
    have hle : orderOf x ≤ 15 := Nat.le_of_dvd (by norm_num) hx3
    interval_cases hk : orderOf x <;> first | (exact orderOf_eq_one_iff.mp hk) | omega

theorem card_sylow_of_psl24 [Finite L] (e : L ≃* PSL(2, GaloisField 2 2)) (P : Sylow 2 L) :
    Nat.card (P : Subgroup L) = 4 := by
  rw [Sylow.card_eq_multiplicity, card_of_psl24 e,
    show (60 : ℕ) = 2 ^ 2 * 15 by norm_num, Nat.factorization_mul (by norm_num) (by norm_num),
    Finsupp.add_apply, Nat.Prime.factorization_pow Nat.prime_two,
    Nat.factorization_eq_zero_of_not_dvd (by norm_num)]
  simp

theorem isKleinFour_sylow_of_psl24 [Finite L] (e : L ≃* PSL(2, GaloisField 2 2))
    (P : Sylow 2 L) : IsKleinFour (P : Subgroup L) := by
  have hP := card_sylow_of_psl24 e P
  have hsimple := isSimpleGroup_of_psl24 e
  refine ⟨hP, ?_⟩
  have hncyc : ¬ IsCyclic (P : Subgroup L) := by
    intro hcyc
    have hmin : (Nat.card L).minFac = 2 := by rw [card_of_psl24 e]; norm_num
    have hcomp := IsCyclic.isComplement' hmin hcyc
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal
      (MonoidHom.transferSylow P _).ker with hb | ht
    · have := hcomp.card_mul_card
      rw [hb, Subgroup.card_bot, one_mul, hP, card_of_psl24 e] at this
      omega
    · have := hcomp.card_mul_card
      rw [ht, Subgroup.card_top, hP, card_of_psl24 e] at this
      omega
  have hpow : ∀ y : (P : Subgroup L), y ^ 2 = 1 := by
    intro y
    have hd : orderOf y ∣ 4 := hP ▸ orderOf_dvd_natCard y
    have hne : orderOf y ≠ 4 := fun h4 =>
      hncyc (isCyclic_of_orderOf_eq_card y (by rw [h4, hP]))
    have : orderOf y ∣ 2 := by
      have h4 : (4 : ℕ) = 2 ^ 2 := by norm_num
      rw [h4] at hd
      obtain ⟨k, hk, hk'⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hd
      interval_cases k
      · rw [hk']; exact one_dvd 2
      · rw [hk']; norm_num
      · exact absurd (by rw [hk']; norm_num) hne
    exact orderOf_dvd_iff_pow_eq_one.mp this
  have hdvd : Monoid.exponent (P : Subgroup L) ∣ 2 := Monoid.exponent_dvd_of_forall_pow_eq_one hpow
  rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h1 | h2
  · exfalso
    have : Subsingleton (P : Subgroup L) := Monoid.exp_eq_one_iff.mp h1
    have := Nat.card_unique (α := (P : Subgroup L))
    omega
  · exact h2

theorem centralizer_le_of_psl24 [Finite L] (e : L ≃* PSL(2, GaloisField 2 2)) (P : Sylow 2 L)
    {y : L} (hyP : y ∈ P) (hy1 : y ≠ 1) :
    Subgroup.centralizer ({y} : Set L) = P := by
  have hy2 : orderOf y = 2 := orderOf_eq_prime (by
    rw [pow_two]; exact mul_self_of_isKleinFour' (isKleinFour_sylow_of_psl24 e P) hyP) hy1
  have h2 : IsPGroup 2 (Subgroup.centralizer ({y} : Set L)) := by
    refine IsPGroup.of_card (Nat.eq_prime_pow_of_unique_prime_dvd Nat.card_pos.ne'
      (fun {r} hr hrd => ?_))
    by_contra hr2
    have : Fact r.Prime := ⟨hr⟩
    obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := Subgroup.centralizer ({y} : Set L))
      r hrd
    have hxo : orderOf (x : L) = r := by rw [Subgroup.orderOf_coe, hx]
    have := eq_one_of_commute_of_psl24 e (hxo ▸ hr.odd_of_ne_two hr2) hy2
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp x.2)
    rw [this, orderOf_one] at hxo
    exact hr.one_lt.ne hxo
  have hab := (isKleinFour_sylow_of_psl24 e P).isMulCommutative
  have hPC : (P : Subgroup L) ≤ Subgroup.centralizer ({y} : Set L) := fun x hx =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
      (congrArg Subtype.val (hab.is_comm.comm ⟨x, hx⟩ ⟨y, hyP⟩))
  exact P.maximal_isPGroup.eq_of_ge h2 hPC

theorem exists_inv_of_orderOf_three_of_psl24 [Finite L] (e : L ≃* PSL(2, GaloisField 2 2))
    {x : L} (hx : orderOf x = 3) : ∃ y : L, orderOf y = 2 ∧ y * x * y⁻¹ = x⁻¹ := by
  set K := GaloisField 2 2
  have hK : Nat.card K = 2 ^ 2 := GaloisField.card 2 2 (by norm_num)
  obtain ⟨U₀, w, -, hU₀, -, hwU, hww, hwinv, -, -⟩ :=
    CFSG.BenderSuzuki.External.huppert_II_8_3_split_torus_reflection_data (F := K) hK
  rw [hK] at hU₀
  norm_num at hU₀
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  have hfac : (Nat.card L).factorization 3 = 1 := by
    rw [card_of_psl24 e, show (60 : ℕ) = 3 * 20 by norm_num,
      Nat.factorization_mul (by norm_num) (by norm_num), Finsupp.add_apply,
      Nat.Prime.factorization_self (by norm_num),
      Nat.factorization_eq_zero_of_not_dvd (by norm_num)]
  set U := U₀.map e.symm.toMonoidHom
  have hUcard : Nat.card U = 3 := by
    rw [Subgroup.card_map_of_injective e.symm.injective, hU₀]
  let P₁ : Sylow 3 L := Sylow.ofCard (Subgroup.zpowers x) (by rw [Nat.card_zpowers, hx, hfac]; rfl)
  let P₂ : Sylow 3 L := Sylow.ofCard U (by rw [hUcard, hfac]; rfl)
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq L P₁ P₂
  have hgx : g * x * g⁻¹ ∈ U := by
    have : g * x * g⁻¹ ∈ ((g • P₁ : Sylow 3 L) : Subgroup L) := by
      change g * x * g⁻¹ ∈ MulAut.conj g • (Subgroup.zpowers x)
      exact ⟨x, Subgroup.mem_zpowers x, rfl⟩
    rwa [hg] at this
  obtain ⟨u, hu, hgxu⟩ := hgx
  set w' := e.symm w
  have hw'inv : w' * (g * x * g⁻¹) * w'⁻¹ = (g * x * g⁻¹)⁻¹ := by
    rw [← hgxu]
    simp only [MulEquiv.coe_toMonoidHom, w']
    rw [← map_inv, ← map_mul, ← map_mul, hwinv u hu, map_inv]
  have hw'2 : orderOf w' = 2 := by
    rw [MulEquiv.orderOf_eq]
    refine orderOf_eq_prime (by rw [pow_two]; exact hww) (fun h1 => hwU (h1 ▸ U₀.one_mem))
  have hord : orderOf (g⁻¹ * w' * g) = 2 := by
    have := MulEquiv.orderOf_eq (MulAut.conj g⁻¹) w'
    simp only [MulAut.conj_apply, inv_inv] at this
    rw [this, hw'2]
  refine ⟨g⁻¹ * w' * g, hord, ?_⟩
  have := congrArg (fun z => g⁻¹ * z * g) hw'inv
  rw [show g⁻¹ * w' * g * x * (g⁻¹ * w' * g)⁻¹ = g⁻¹ * (w' * (g * x * g⁻¹) * w'⁻¹) * g by group,
    this]
  group

theorem MulAut.smul_sylow_smul {X : Type*} [Group X] {p : ℕ} (σ : MulAut X) (g : X)
    (P : Sylow p X) : σ • (g • P) = σ g • (σ • P) := by
  apply Sylow.ext
  rw [Sylow.pointwise_smul_def, Sylow.coe_subgroup_smul, Sylow.coe_subgroup_smul,
    Sylow.pointwise_smul_def, ← mul_smul, ← mul_smul]
  congr 1
  ext x
  simp [MulAut.conj_apply]

theorem eq_one_of_mulAut_of_psl24 [Finite L] (e : L ≃* PSL(2, GaloisField 2 2)) (T : Sylow 2 L)
    {l : L} (hl : orderOf l = 3) (hlT : l ∈ Subgroup.normalizer ((T : Subgroup L) : Set L))
    (σ : MulAut L) (hσT : ∀ x ∈ T, σ x = x) (hσl : σ l = l) : σ = 1 := by
  classical
  have hsimple := isSimpleGroup_of_psl24 e
  have hcard := card_of_psl24 e
  have hT4 := card_sylow_of_psl24 e T
  have hTK := isKleinFour_sylow_of_psl24 e T
  set N := Subgroup.normalizer ((T : Subgroup L) : Set L)
  have hCT : Subgroup.centralizer ((T : Subgroup L) : Set L) = T := by
    apply le_antisymm
    · have : Nontrivial (T : Subgroup L) := by
        rw [← Finite.one_lt_card_iff_nontrivial, hT4]; norm_num
      obtain ⟨⟨y, hy⟩, hy1⟩ := exists_ne (1 : (T : Subgroup L))
      have hy1' : y ≠ 1 := fun h0 => hy1 (Subtype.ext h0)
      calc Subgroup.centralizer ((T : Subgroup L) : Set L)
          ≤ Subgroup.centralizer ({y} : Set L) :=
            Subgroup.centralizer_le (Set.singleton_subset_iff.mpr hy)
        _ = T := centralizer_le_of_psl24 e T hy hy1'
    · intro x hx
      rw [Subgroup.mem_centralizer_iff]
      intro y hy
      exact congrArg Subtype.val (hTK.isMulCommutative.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
  have hN12 : Nat.card N = 12 := by
    have h6 := relIndex_inf_centralizer_dvd_six hTK ⊤
    simp only [top_inf_eq, hCT] at h6
    have hodd : ¬ 2 ∣ (T : Subgroup L).relIndex N := fun h2 =>
      T.not_dvd_index (h2.trans (Subgroup.relIndex_dvd_index_of_le Subgroup.le_normalizer))
    have h1 := Subgroup.relIndex_mul_card (T : Subgroup L) N
    rw [inf_eq_left.mpr Subgroup.le_normalizer, hT4] at h1
    have h3 : 3 ∣ Nat.card N := hl ▸ Subgroup.orderOf_dvd_natCard N hlT
    have h4 : (T : Subgroup L).relIndex N ≤ 6 := Nat.le_of_dvd (by norm_num) h6
    interval_cases hk : (T : Subgroup L).relIndex N <;> omega
  have hNgen : N = (T : Subgroup L) ⊔ Subgroup.zpowers l := by
    symm
    apply Subgroup.eq_of_le_of_card_ge (sup_le Subgroup.le_normalizer
      ((Subgroup.zpowers_le).mpr hlT))
    rw [hN12]
    have h4 : 4 ∣ Nat.card ((T : Subgroup L) ⊔ Subgroup.zpowers l : Subgroup L) :=
      hT4 ▸ Subgroup.card_dvd_of_le le_sup_left
    have h3 : 3 ∣ Nat.card ((T : Subgroup L) ⊔ Subgroup.zpowers l : Subgroup L) := by
      rw [← hl, ← Nat.card_zpowers]
      exact Subgroup.card_dvd_of_le le_sup_right
    exact Nat.le_of_dvd Nat.card_pos (Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num) h4 h3)
  have hσN : ∀ x ∈ N, σ x = x := by
    rw [hNgen]
    intro x hx
    have hle : (T : Subgroup L) ⊔ Subgroup.zpowers l ≤
        (σ.toMonoidHom).eqLocus (MonoidHom.id L) :=
      sup_le (fun y hy => hσT y hy) ((Subgroup.zpowers_le).mpr hσl)
    exact hle hx
  have hSyl5 : Nat.card (Sylow 2 L) = 5 := by
    rw [Sylow.card_eq_index_normalizer T]
    change N.index = 5
    have := N.card_mul_index
    rw [hN12, hcard] at this
    omega
  have hker : ∀ g : L, (∀ P : Sylow 2 L, g • P = P) → g = 1 := by
    intro g hg
    set φ := MulAction.toPermHom L (Sylow 2 L)
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal φ.ker with hb | ht
    · have : g ∈ φ.ker := by
        rw [MonoidHom.mem_ker]
        exact Equiv.ext fun P => hg P
      rw [hb] at this
      exact this
    · exfalso
      have hTn : (T : Subgroup L).Normal := by
        rw [← Subgroup.normalizer_eq_top_iff, eq_top_iff]
        intro x _
        have : x ∈ φ.ker := ht ▸ Subgroup.mem_top x
        rw [MonoidHom.mem_ker] at this
        exact Sylow.smul_eq_iff_mem_normalizer.mp (congrArg (· T) (congrArg DFunLike.coe this))
      have := Sylow.unique_of_normal T hTn
      have := Nat.card_unique (α := Sylow 2 L)
      omega
  have hσTT : σ • T = T := by
    apply Sylow.ext
    rw [Sylow.pointwise_smul_def]
    ext x
    rw [Subgroup.mem_pointwise_smul_iff_inv_smul_mem]
    constructor
    · intro hx
      have h1 := hσT _ hx
      rw [MulAut.smul_def] at h1 hx
      have : x = σ (σ⁻¹ x) := by simp
      rw [this, h1]
      exact hx
    · intro hx
      rw [MulAut.smul_def]
      have h1 := hσT _ hx
      have : σ⁻¹ x = x := by
        conv_lhs => rw [← h1]
        simp
      rw [this]
      exact hx
  have hσP : ∀ P : Sylow 2 L, σ • P = P := by
    intro P
    by_cases hPT : P = T
    · rw [hPT]; exact hσTT
    set Y := N ⊓ Subgroup.normalizer ((P : Subgroup L) : Set L)
    have hYT : ∀ y ∈ Y, y ∈ (T : Subgroup L) → y = 1 := by
      intro y hyY hyT
      by_contra hy1
      have hyP : y ∈ (P : Subgroup L) := by
        have h2 : IsPGroup 2 (Subgroup.zpowers y) := (T.isPGroup.to_le
          ((Subgroup.zpowers_le).mpr hyT))
        have := P.maximal_isPGroup.eq_of_ge (IsPGroup.to_sup_of_normal_left' P.isPGroup h2
          ((Subgroup.zpowers_le).mpr hyY.2)) le_sup_left
        rw [← this]
        exact Subgroup.mem_sup_right (Subgroup.mem_zpowers y)
      apply hPT
      apply Sylow.ext
      rw [← centralizer_le_of_psl24 e P hyP hy1, centralizer_le_of_psl24 e T hyT hy1]
    have hYodd : ¬ 2 ∣ Nat.card Y := by
      intro h2
      obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' (G := Y) 2 h2
      have hy2 : orderOf (y : L) = 2 := by rw [Subgroup.orderOf_coe, hy]
      have hyT : (y : L) ∈ (T : Subgroup L) := by
        have h2 : IsPGroup 2 (Subgroup.zpowers (y : L)) := IsPGroup.of_card (n := 1) (by
          rw [Nat.card_zpowers, hy2, pow_one])
        have := T.maximal_isPGroup.eq_of_ge (IsPGroup.to_sup_of_normal_left' T.isPGroup h2
          ((Subgroup.zpowers_le).mpr y.2.1)) le_sup_left
        rw [← this]
        exact Subgroup.mem_sup_right (Subgroup.mem_zpowers _)
      have := hYT _ y.2 hyT
      rw [this, orderOf_one] at hy2
      omega
    have hY3 : 3 ≤ Nat.card Y := by
      have hstab : MulAction.stabilizer N P = (Subgroup.normalizer
          ((P : Subgroup L) : Set L)).subgroupOf N := by
        ext n
        rw [MulAction.mem_stabilizer_iff, Subgroup.mem_subgroupOf]
        exact Sylow.smul_eq_iff_mem_normalizer
      have horb : (MulAction.orbit N P).ncard ≤ 4 := by
        have hsub : MulAction.orbit N P ⊆ {Q | Q ≠ T} := by
          rintro _ ⟨n, rfl⟩ hn
          apply hPT
          have hn' : (n : L) • P = T := hn
          calc P = (n : L)⁻¹ • ((n : L) • P) := (inv_smul_smul _ _).symm
            _ = (n : L)⁻¹ • T := by rw [hn']
            _ = T := Sylow.smul_eq_iff_mem_normalizer.mpr (Subgroup.inv_mem _ n.2)
        have h5 : ({Q | Q ≠ T} : Set (Sylow 2 L)).ncard = 4 := by
          have : ({Q | Q ≠ T} : Set (Sylow 2 L)) = Set.univ \ {T} := by ext; simp
          rw [this, Set.ncard_sdiff_singleton_of_mem (Set.mem_univ _), Set.ncard_univ, hSyl5]
        exact h5 ▸ Set.ncard_le_ncard hsub (Set.toFinite _)
      have h1 := (MulAction.stabilizer N P).card_mul_index
      rw [MulAction.index_stabilizer, hN12] at h1
      rw [hstab, ← Subgroup.inf_subgroupOf_right,
        Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_right).toEquiv, inf_comm] at h1
      change Nat.card Y * _ = 12 at h1
      by_contra hlt
      push Not at hlt
      have : Nat.card Y * (MulAction.orbit N P).ncard ≤ 2 * 4 :=
        Nat.mul_le_mul (by omega) horb
      omega
    have hYcard : Nat.card Y = 3 := by
      have h12 : Nat.card Y ∣ 12 := hN12 ▸ Subgroup.card_dvd_of_le inf_le_left
      have hle : Nat.card Y ≤ 12 := Nat.le_of_dvd (by norm_num) h12
      interval_cases hk : Nat.card Y <;> omega
    have h3 : IsPGroup 3 Y := IsPGroup.of_card (n := 1) (by rw [hYcard, pow_one])
    have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
    have hmod := h3.card_modEq_card_fixedPoints (Sylow 2 L)
    rw [hSyl5] at hmod
    have hfixT : T ∈ MulAction.fixedPoints Y (Sylow 2 L) := fun y =>
      Sylow.smul_eq_iff_mem_normalizer.mpr y.2.1
    have hfixP : P ∈ MulAction.fixedPoints Y (Sylow 2 L) := fun y =>
      Sylow.smul_eq_iff_mem_normalizer.mpr y.2.2
    have hfixσP : σ • P ∈ MulAction.fixedPoints Y (Sylow 2 L) := by
      intro y
      change (y : L) • (σ • P) = σ • P
      rw [← hσN _ y.2.1, ← MulAut.smul_sylow_smul, Sylow.smul_eq_iff_mem_normalizer.mpr y.2.2]
    by_contra hne
    have hσPT : σ • P ≠ T := by
      intro h0
      apply hPT
      rw [← hσTT] at h0
      exact smul_left_cancel σ h0
    have hthree : 3 ≤ Nat.card (MulAction.fixedPoints Y (Sylow 2 L)) := by
      rw [Nat.card_coe_set_eq]
      have hsub : ({T, P, σ • P} : Set (Sylow 2 L)) ⊆ MulAction.fixedPoints Y (Sylow 2 L) := by
        rintro Q (rfl | rfl | rfl)
        · exact hfixT
        · exact hfixP
        · exact hfixσP
      have := Set.ncard_le_ncard hsub (Set.toFinite _)
      rw [Set.ncard_insert_of_notMem (by simp [Ne.symm hPT, Ne.symm hσPT]),
        Set.ncard_insert_of_notMem (by simpa using Ne.symm hne), Set.ncard_singleton] at this
      exact this
    have hle : Nat.card (MulAction.fixedPoints Y (Sylow 2 L)) ≤ 5 := by
      rw [← hSyl5]
      exact Nat.card_le_card_of_injective _ Subtype.val_injective
    have hall : Nat.card (MulAction.fixedPoints Y (Sylow 2 L)) = 5 := by
      have : Nat.card (MulAction.fixedPoints Y (Sylow 2 L)) % 3 = 2 := hmod.symm
      omega
    have hY1 : ∀ y : Y, (y : L) = 1 := by
      intro y
      apply hker
      intro Q
      have hQ : Q ∈ MulAction.fixedPoints Y (Sylow 2 L) := by
        by_contra hQ
        have hsub : MulAction.fixedPoints Y (Sylow 2 L) ⊆ Set.univ \ {Q} := by
          intro Q' hQ'
          refine ⟨Set.mem_univ _, fun h0 => hQ ?_⟩
          rw [Set.mem_singleton_iff] at h0
          rwa [h0] at hQ'
        have := Set.ncard_le_ncard hsub (Set.toFinite _)
        rw [Set.ncard_sdiff_singleton_of_mem (Set.mem_univ _), Set.ncard_univ, hSyl5,
          ← Nat.card_coe_set_eq, hall] at this
        omega
      exact hQ y
    have : Nat.card Y = 1 := by
      rw [Nat.card_eq_one_iff_unique]
      exact ⟨⟨fun a b => Subtype.ext ((hY1 a).trans (hY1 b).symm)⟩, ⟨1⟩⟩
    omega
  ext g
  rw [MulAut.one_apply]
  have key : g⁻¹ * σ g = 1 := by
    apply hker
    intro P
    rw [mul_smul, ← congrArg (σ g • ·) (hσP P), ← MulAut.smul_sylow_smul, hσP, inv_smul_smul]
  calc σ g = g * (g⁻¹ * σ g) := by group
    _ = g := by rw [key, mul_one]

end PSL24

end CFSG.Walter.JT
