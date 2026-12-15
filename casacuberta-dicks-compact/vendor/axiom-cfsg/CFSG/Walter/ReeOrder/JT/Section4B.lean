/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section4B.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.FeitThompson.OddOrderTheorem
public import CFSG.GroupTheory.SolvableHallNodes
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourOfCommutingInvolutions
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

open scoped IsMulCommutative Pointwise

section General

variable {X : Type*} [Group X] [Finite X]

theorem exists_abelian_le_of_isSolvable {Y : Subgroup X} (hY : Group.IsSolvable Y)
    (hY1 : Y ≠ ⊥) :
    ∃ M : Subgroup X, M ≤ Y ∧ M ≠ ⊥ ∧ M ≤ Subgroup.centralizer (M : Set X) ∧
      Subgroup.normalizer (Y : Set X) ≤ Subgroup.normalizer (M : Set X) := by
  classical
  have hex : ∃ n, Subgroup.derivedSeries Y n = ⊥ := (Group.isSolvable_def Y).mp hY
  set n := Nat.find hex with hn
  have hn0 : n ≠ 0 := by
    intro h0
    have := Nat.find_spec hex
    rw [← hn, h0, Subgroup.derivedSeries_zero] at this
    apply hY1
    rw [eq_bot_iff]
    intro x hx
    have : (⟨x, hx⟩ : Y) ∈ (⊤ : Subgroup Y) := Subgroup.mem_top _
    rw [‹(⊤ : Subgroup Y) = ⊥›, Subgroup.mem_bot] at this
    exact Subgroup.mem_bot.mpr (congrArg Subtype.val this)
  set M₀ := Subgroup.derivedSeries Y (n - 1)
  have hM₀ : M₀ ≠ ⊥ := Nat.find_min hex (by omega)
  have hM₀ab : ⁅M₀, M₀⁆ = ⊥ := by
    rw [← Subgroup.derivedSeries_succ, Nat.sub_add_cancel (Nat.one_le_iff_ne_zero.mpr hn0)]
    exact Nat.find_spec hex
  refine ⟨M₀.map Y.subtype, Subgroup.map_subtype_le _, ?_, ?_, ?_⟩
  · intro h0
    apply hM₀
    rw [eq_bot_iff]
    intro x hx
    have : (x : X) ∈ M₀.map Y.subtype := ⟨x, hx, rfl⟩
    rw [h0, Subgroup.mem_bot] at this
    exact Subgroup.mem_bot.mpr (Subtype.ext this)
  · rintro _ ⟨a, ha, rfl⟩
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨b, hb, rfl⟩
    have := Subgroup.commutator_eq_bot_iff_le_centralizer.mp hM₀ab ha
    exact congrArg Subtype.val ((Subgroup.mem_centralizer_iff.mp this) b hb)
  · intro g hg
    refine mem_normalizer_of_conj_mem ?_
    rintro _ ⟨a, ha, rfl⟩
    let φ : Y ≃* Y :=
      { toFun := fun y => ⟨g * y * g⁻¹, (Subgroup.mem_normalizer_iff.mp hg y).mp y.2⟩
        invFun := fun y => ⟨g⁻¹ * y * g, by
          have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) y).mp y.2
          simpa using this⟩
        left_inv := fun y => Subtype.ext (by simp [mul_assoc])
        right_inv := fun y => Subtype.ext (by simp [mul_assoc])
        map_mul' := fun x y => Subtype.ext (by simp [mul_assoc]) }
    have hmap := Subgroup.map_derivedSeries_eq (f := φ.toMonoidHom) φ.surjective (n - 1)
    have : φ a ∈ M₀ := by
      change φ a ∈ Subgroup.derivedSeries Y (n - 1)
      rw [← hmap]
      exact ⟨a, ha, rfl⟩
    exact ⟨φ a, this, rfl⟩

end General

namespace PSL2Facts

variable {G : Type*} [Group G] [Finite G] {F : Subgroup G} {p f : ℕ}

omit [Finite G] in
theorem inf_normalizer_eq (hF : PSL2Facts F p f) {a : G} (haF : a ∈ F) (ha : orderOf a = 2)
    {A : Subgroup G} (hAF : A ≤ F) (hAa : A ≤ Subgroup.centralizer ({a} : Set G)) (hA : A ≠ ⊥)
    (hodd : Odd (Nat.card A)) :
    F ⊓ Subgroup.normalizer (A : Set G) = F ⊓ Subgroup.centralizer ({a} : Set G) := by
  obtain ⟨U, w, hU, haU, -⟩ := hF.even_torus a haF ha
  have hAU : A ≤ U := by
    intro x hx
    have hx' : x ∈ F ⊓ Subgroup.centralizer ({a} : Set G) := ⟨hAF hx, hAa hx⟩
    rw [hU.centralizer_eq haU ha, hU.mem_sup_iff] at hx'
    rcases hx' with hxU | hxU
    · exact hxU
    · have hx2 : orderOf x ∣ 2 := orderOf_dvd_of_pow_eq_one (by
        rw [pow_two]; exact hU.mul_self_of_mul_mem hxU)
      have hxo : Odd (orderOf x) := Odd.of_dvd_nat hodd (Subgroup.orderOf_dvd_natCard _ hx)
      have : orderOf x = 1 := by
        rcases (Nat.dvd_prime Nat.prime_two).mp hx2 with h1 | h1
        · exact h1
        · rw [h1] at hxo
          exact absurd hxo (by decide)
      rw [orderOf_eq_one_iff.mp this]
      exact U.one_mem
  rw [hU.normalizer A hAU hA, hU.centralizer_eq haU ha]

theorem exists_centralizing_involution (hF : PSL2Facts F p f) {V : Subgroup G} (hVF : V ≤ F)
    (hV : IsKleinFour V) {X : Subgroup G} (hXF : X ≤ F) (hodd : Odd (Nat.card X))
    (hVX : V ≤ Subgroup.normalizer (X : Set G)) :
    ∃ v ∈ V, v ≠ 1 ∧ X ≤ Subgroup.centralizer ({v} : Set G) := by
  classical
  have : Nontrivial V := by
    rw [← Finite.one_lt_card_iff_nontrivial, hV.card_four]
    norm_num
  by_cases hX : X = ⊥
  · obtain ⟨⟨v, hv⟩, hv1⟩ := exists_ne (1 : V)
    exact ⟨v, hv, fun h0 => hv1 (Subtype.ext h0), by rw [hX]; exact bot_le⟩
  have hsolv : Group.IsSolvable X := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hodd
  obtain ⟨M, hMX, hM1, hMab, hMN⟩ := exists_abelian_le_of_isSolvable hsolv hX
  have hMF : M ≤ F := hMX.trans hXF
  have hModd : Odd (Nat.card M) := Odd.of_dvd_nat hodd (Subgroup.card_dvd_of_le hMX)
  have hVM : V ≤ Subgroup.normalizer (M : Set G) := hVX.trans hMN
  have hXM : X ≤ Subgroup.normalizer (M : Set G) :=
    Subgroup.le_normalizer.trans hMN
  obtain ⟨⟨a, haV⟩, ha1⟩ := exists_ne (1 : V)
  have ha1' : a ≠ 1 := fun h0 => ha1 (Subtype.ext h0)
  obtain ⟨b, hbV, hb1, hab⟩ : ∃ b ∈ V, b ≠ 1 ∧ a ≠ b := by
    by_contra hcon
    push Not at hcon
    have hsub : (V : Set G) ⊆ {1, a} := fun x hx => by
      by_cases h1 : x = 1
      · exact Or.inl h1
      · exact Or.inr (hcon x hx h1).symm
    have := Set.ncard_le_ncard hsub (Set.toFinite _)
    rw [Set.ncard_pair (Ne.symm ha1'), ← Nat.card_coe_set_eq, SetLike.coe_sort_coe,
      hV.card_four] at this
    omega
  have hcab : Commute a b := by
    have := hV.isMulCommutative.is_comm.comm ⟨a, haV⟩ ⟨b, hbV⟩
    exact congrArg Subtype.val this
  have haa : a * a = 1 := mul_self_of_isKleinFour' hV haV
  have hbb : b * b = 1 := mul_self_of_isKleinFour' hV hbV
  have hab1 : a * b ≠ 1 := by
    intro h1
    apply hab
    rw [← mul_one a, ← h1, ← mul_assoc, haa, one_mul]
  have hCcd : ∀ c ∈ V, ∀ d ∈ V, c ≠ 1 → d ≠ 1 → c ≠ d → ∀ y ∈ M, y * c = c * y →
      y * d = d * y → y = 1 := by
    intro c hcV d hdV hc1 hd1 hcd y hy hyc hyd
    have hyC : y ∈ F ⊓ Subgroup.centralizer (V : Set G) := by
      refine ⟨hMF hy, Subgroup.mem_centralizer_iff.mpr fun x hx => ?_⟩
      by_cases hx1 : x = 1
      · rw [hx1]; simp
      by_cases hxc : x = c
      · rw [hxc]; exact hyc.symm
      by_cases hxd : x = d
      · rw [hxd]; exact hyd.symm
      have := IsKleinFour.eq_mul_of_ne_all (G := V) (x := ⟨c, hcV⟩) (y := ⟨d, hdV⟩)
        (z := ⟨x, hx⟩) (fun h0 => hc1 (congrArg Subtype.val h0))
        (fun h0 => hd1 (congrArg Subtype.val h0)) (fun h0 => hcd (congrArg Subtype.val h0))
        (fun h0 => hx1 (congrArg Subtype.val h0)) (fun h0 => hxc (congrArg Subtype.val h0))
        (fun h0 => hxd (congrArg Subtype.val h0))
      rw [show x = c * d from congrArg Subtype.val this]
      rw [mul_assoc, ← hyd, ← mul_assoc, ← hyc, mul_assoc]
    rw [hF.kleinFour V hVF hV] at hyC
    have h4 : orderOf y ∣ 4 := hV.card_four ▸ Subgroup.orderOf_dvd_natCard V hyC
    have ho : Odd (orderOf y) := Odd.of_dvd_nat hModd (Subgroup.orderOf_dvd_natCard M hy)
    have : orderOf y = 1 := by
      have h4' : (4 : ℕ) = 2 ^ 2 := by norm_num
      rw [h4'] at h4
      obtain ⟨k, hk, hk'⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp h4
      interval_cases k
      · simpa using hk'
      · rw [hk'] at ho; exact absurd ho (by decide)
      · rw [hk'] at ho; exact absurd ho (by decide)
    exact orderOf_eq_one_iff.mp this
  have hc2 : ∀ c ∈ V, c ≠ 1 → orderOf c = 2 := fun c hc hc1 =>
    orderOf_eq_prime (by rw [pow_two]; exact mul_self_of_isKleinFour' hV hc) hc1
  have hpair : ∀ c ∈ V, ∀ d ∈ V, c ≠ 1 → d ≠ 1 → c ≠ d →
      M ⊓ Subgroup.centralizer ({c} : Set G) = ⊥ ∨
        M ⊓ Subgroup.centralizer ({d} : Set G) = ⊥ := by
    intro c hcV d hdV hc1 hd1 hcd
    by_contra hcon
    push Not at hcon
    obtain ⟨hAc, hAd⟩ := hcon
    have hN := hF.inf_normalizer_eq (hVF hcV) (hc2 c hcV hc1)
      (A := M ⊓ Subgroup.centralizer ({c} : Set G)) (inf_le_left.trans hMF) inf_le_right hAc
      (Odd.of_dvd_nat hModd (Subgroup.card_dvd_of_le inf_le_left))
    apply hAd
    rw [eq_bot_iff]
    intro y hy
    have hyN : y ∈ F ⊓ Subgroup.normalizer
        ((M ⊓ Subgroup.centralizer ({c} : Set G) : Subgroup G) : Set G) := by
      refine ⟨hMF hy.1, mem_normalizer_of_conj_mem fun x hx => ?_⟩
      have hxy : x * y = y * x := (Subgroup.mem_centralizer_iff.mp (hMab hy.1)) x hx.1
      rw [show y * x * y⁻¹ = x by rw [← hxy, mul_inv_cancel_right]]
      exact hx
    rw [hN] at hyN
    exact Subgroup.mem_bot.mpr (hCcd c hcV d hdV hc1 hd1 hcd y hy.1
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyN.2)
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2))
  have hBW := card_mul_card_sq_eq_mul haa hbb ha1' hb1 hab hcab M (hVM haV) (hVM hbV) hModd
  have hC0 : M ⊓ Subgroup.centralizer ({a} : Set G) ⊓ Subgroup.centralizer ({b} : Set G) = ⊥ :=
    eq_bot_iff.mpr fun y hy => Subgroup.mem_bot.mpr (hCcd a haV b hbV ha1' hb1 hab y hy.1.1
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.1.2)
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2))
  rw [hC0, Subgroup.card_bot, one_pow, mul_one] at hBW
  have habV : a * b ∈ V := V.mul_mem haV hbV
  have hane : a ≠ a * b := by
    intro h0
    apply hb1
    have := congrArg (a⁻¹ * ·) h0
    simpa using this.symm
  have hbne : b ≠ a * b := by
    intro h0
    apply ha1'
    have := congrArg (· * b⁻¹) h0
    simpa using this.symm
  have hfinish : ∀ c ∈ V, c ≠ 1 → Nat.card M = Nat.card
      (M ⊓ Subgroup.centralizer ({c} : Set G) : Subgroup G) →
      ∃ v ∈ V, v ≠ 1 ∧ X ≤ Subgroup.centralizer ({v} : Set G) := by
    intro c hcV hc1 hcard
    have hMc : M ≤ Subgroup.centralizer ({c} : Set G) := by
      have := Subgroup.eq_of_le_of_card_ge (inf_le_left : M ⊓ Subgroup.centralizer
        ({c} : Set G) ≤ M) (le_of_eq hcard)
      rw [← this]
      exact inf_le_right
    have hN := hF.inf_normalizer_eq (hVF hcV) (hc2 c hcV hc1) hMF hMc hM1 hModd
    refine ⟨c, hcV, hc1, fun x hx => ?_⟩
    have : x ∈ F ⊓ Subgroup.normalizer (M : Set G) := ⟨hXF hx, hXM hx⟩
    rw [hN] at this
    exact this.2
  by_cases hA : M ⊓ Subgroup.centralizer ({a} : Set G) = ⊥
  · by_cases hB : M ⊓ Subgroup.centralizer ({b} : Set G) = ⊥
    · by_cases hAB : M ⊓ Subgroup.centralizer ({a * b} : Set G) = ⊥
      · exfalso
        rw [hA, hB, hAB, Subgroup.card_bot] at hBW
        exact hM1 ((Subgroup.card_eq_one).mp (by simpa using hBW))
      · refine hfinish (a * b) habV hab1 ?_
        rw [hBW, hA, hB, Subgroup.card_bot]
        ring
    · have hAB := (hpair b hbV (a * b) habV hb1 hab1 hbne).resolve_left hB
      refine hfinish b hbV hb1 ?_
      rw [hBW, hA, hAB, Subgroup.card_bot]
      ring
  · have hB := (hpair a haV b hbV ha1' hb1 hab).resolve_left hA
    have hAB := (hpair a haV (a * b) habV ha1' hab1 hane).resolve_left hA
    refine hfinish a haV ha1' ?_
    rw [hBW, hB, hAB, Subgroup.card_bot]
    ring

end PSL2Facts

namespace Setup

variable {G : Type} [Group G] [Finite G] {h : JTHyp G} (s : Setup h) (hp : h.p ≠ 2)
include hp

theorem exists_conj_le_Q_of_le_normalizer
    {K : Subgroup G} (hodd : Odd (Nat.card K))
    (hSK : (s.S : Subgroup G) ≤ Subgroup.normalizer (K : Set G)) :
    ∃ g : G, K.map (MulAut.conj g).toMonoidHom ≤ s.Q := by
  classical
  by_cases hK : K = ⊥
  · exact ⟨1, by rw [hK, Subgroup.map_bot]; exact bot_le⟩
  let : Fintype G := Fintype.ofFinite G
  have hab := h.abelian_sylow s.S
  have hcommS : ∀ x ∈ s.S, ∀ y ∈ s.S, x * y = y * x := fun x hx y hy =>
    congrArg Subtype.val (hab.is_comm.comm ⟨x, hx⟩ ⟨y, hy⟩)
  set I := Finset.univ.filter (fun x : G => x ∈ (s.S : Subgroup G) ∧ x ≠ 1)
  set φ : G → ℕ := fun x => Nat.card (K ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G)
  have htI : h.t ∈ I := Finset.mem_filter.mpr ⟨Finset.mem_univ _, s.t_mem_S, h.t_ne_one⟩
  obtain ⟨t', ht'I, hmax⟩ := Finset.exists_max_image I φ ⟨h.t, htI⟩
  simp only [I, Finset.mem_filter, Finset.mem_univ, true_and] at ht'I hmax
  obtain ⟨ht'S, ht'1⟩ := ht'I
  set d := s.data hp
  have hvS : d.v ∈ s.S := s.le_S d.v_mem_T
  have hX1 : K ⊓ Subgroup.centralizer ({t'} : Set G) ≠ ⊥ := by
    intro hX
    have hall : ∀ x ∈ s.S, x ≠ 1 → K ⊓ Subgroup.centralizer ({x} : Set G) = ⊥ := by
      intro x hxS hx1
      have := hmax x ⟨hxS, hx1⟩
      simp only [φ, hX, Subgroup.card_bot] at this
      exact Subgroup.card_eq_one.mp (le_antisymm this Nat.card_pos)
    have htv1 : h.t * d.v ≠ 1 := fun h0 => d.t_ne_v (by
      rw [← mul_one h.t, ← h0, ← mul_assoc, h.t_mul_t, one_mul])
    have hBW := card_mul_card_sq_eq_mul h.t_mul_t d.v_mul_v h.t_ne_one d.v_ne_one d.t_ne_v
      (hcommS _ s.t_mem_S _ hvS) K (hSK s.t_mem_S) (hSK hvS) hodd
    rw [hall _ s.t_mem_S h.t_ne_one, hall _ hvS d.v_ne_one,
      hall _ ((s.S : Subgroup G).mul_mem s.t_mem_S hvS) htv1, bot_inf_eq, Subgroup.card_bot]
      at hBW
    exact hK (Subgroup.card_eq_one.mp (by simpa using hBW))
  have ht'2 : orderOf t' = 2 := orderOf_eq_prime
    (by rw [pow_two]; exact h.mul_self_of_mem_sylow hp s.S s.t_mem_S ht'S) ht'1
  obtain ⟨g, hg⟩ := h.exists_conj_eq_t hp ht'2
  set h' := h.conj g⁻¹
  have hh't : h'.t = t' := by
    rw [JTHyp.conj_t, ← hg, inv_inv]
    group
  have hh'p : h'.p ≠ 2 := hp
  set X := K ⊓ Subgroup.centralizer ({t'} : Set G)
  have hXodd : Odd (Nat.card X) := Odd.of_dvd_nat hodd (Subgroup.card_dvd_of_le inf_le_left)
  have hXF : X ≤ h'.F := h'.le_F_of_odd (hh't ▸ inf_le_right) hXodd
  have ht'S' : h'.t ∈ s.S := hh't ▸ ht'S
  have hV' := h'.isKleinFour_inf_F hh'p s.S ht'S'
  have hV'X : (s.S : Subgroup G) ⊓ h'.F ≤ Subgroup.normalizer (X : Set G) := by
    intro x hx
    refine mem_normalizer_of_conj_mem fun y hy => ⟨(Subgroup.mem_normalizer_iff.mp
      (hSK hx.1) y).mp hy.1, ?_⟩
    have hxt : x * t' = t' * x := hcommS _ hx.1 _ ht'S
    have hyt : y * t' = t' * y := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2
    show x * y * x⁻¹ ∈ Subgroup.centralizer ({t'} : Set G)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    calc x * y * x⁻¹ * t' = x * y * (x⁻¹ * t') := by group
      _ = x * y * (t' * x⁻¹) := by
        rw [show x⁻¹ * t' = t' * x⁻¹ by
          calc x⁻¹ * t' = x⁻¹ * (t' * x) * x⁻¹ := by group
            _ = x⁻¹ * (x * t') * x⁻¹ := by rw [hxt]
            _ = t' * x⁻¹ := by group]
      _ = x * (y * t') * x⁻¹ := by group
      _ = x * (t' * y) * x⁻¹ := by rw [hyt]
      _ = t' * (x * y * x⁻¹) := by
        rw [show x * (t' * y) * x⁻¹ = (x * t') * y * x⁻¹ by group, hxt]
        group
  obtain ⟨τ, hτV, hτ1, hXτ⟩ := (h'.facts hh'p).exists_centralizing_involution inf_le_right hV'
    hXF hXodd hV'X
  have hτS : τ ∈ s.S := hτV.1
  have hτt : t' ≠ τ := fun h0 => h'.t_not_mem (hh't ▸ h0 ▸ hτV.2)
  have hτ2 : τ * τ = 1 := h.mul_self_of_mem_sylow hp s.S s.t_mem_S hτS
  have ht't : t' * t' = 1 := h.mul_self_of_mem_sylow hp s.S s.t_mem_S ht'S
  have hcτ : Commute t' τ := hcommS _ ht'S _ hτS
  have ht'τ1 : t' * τ ≠ 1 := fun h0 => hτt (by
    rw [← mul_one t', ← h0, ← mul_assoc, ht't, one_mul])
  have hXτ' : X ≤ K ⊓ Subgroup.centralizer ({τ} : Set G) := le_inf inf_le_left hXτ
  have hτeq : K ⊓ Subgroup.centralizer ({τ} : Set G) = X :=
    (Subgroup.eq_of_le_of_card_ge hXτ' (hmax τ ⟨hτS, hτ1⟩)).symm
  have hXt'τ : X ≤ K ⊓ Subgroup.centralizer ({t' * τ} : Set G) := by
    refine le_inf inf_le_left fun x hx => ?_
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.2
    have h2 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hXτ hx)
    rw [← mul_assoc, h1, mul_assoc, h2, mul_assoc]
  have ht'τeq : K ⊓ Subgroup.centralizer ({t' * τ} : Set G) = X :=
    (Subgroup.eq_of_le_of_card_ge hXt'τ (hmax (t' * τ)
      ⟨(s.S : Subgroup G).mul_mem ht'S hτS, ht'τ1⟩)).symm
  have hX3 : K ⊓ Subgroup.centralizer ({t'} : Set G) ⊓ Subgroup.centralizer ({τ} : Set G) =
      X := inf_eq_left.mpr hXτ
  have hBW := card_mul_card_sq_eq_mul ht't hτ2 ht'1 hτ1 hτt hcτ K (hSK ht'S) (hSK hτS) hodd
  rw [hX3, hτeq, ht'τeq] at hBW
  have hXpos : 0 < Nat.card X := Nat.card_pos
  have hKX : Nat.card K = Nat.card X := by
    have : Nat.card K * Nat.card X ^ 2 = Nat.card X * Nat.card X ^ 2 := by rw [hBW]; ring
    exact Nat.eq_of_mul_eq_mul_right (pow_pos hXpos 2) this
  have hKeq : X = K := Subgroup.eq_of_le_of_card_ge inf_le_left (le_of_eq hKX)
  set T' := GorensteinWalter.kleinFourOfCommutingInvolutions t' τ ht't hτ2 hcτ
  have hT' : IsKleinFour T' :=
    GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions _ _ _ _ ht'1 hτ1 hτt _
  have hKT' : K ≤ Subgroup.centralizer (T' : Set G) := by
    intro x hx
    rw [← hKeq] at hx
    have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.2
    have h2 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hXτ hx)
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    change y ∈ ({t' * τ, t', τ, 1} : Set G) at hy
    rcases hy with rfl | rfl | rfl | rfl
    · rw [mul_assoc, ← h2, ← mul_assoc, ← h1, mul_assoc]
    · exact h1.symm
    · exact h2.symm
    · simp
  obtain ⟨g₂, hg₂⟩ := (lemma_2_1 h hp).2.2.2.2.2 T' s.T hT' s.four
  refine ⟨g₂, ?_⟩
  rintro _ ⟨x, hx, rfl⟩
  refine (s.mem_Q_iff hp).mpr ⟨?_, ?_⟩
  · rw [Subgroup.mem_centralizer_iff]
    intro y hy
    rw [← hg₂] at hy
    obtain ⟨y', hy', rfl⟩ := hy
    have := (Subgroup.mem_centralizer_iff.mp (hKT' hx)) y' hy'
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    rw [show g₂ * y' * g₂⁻¹ * (g₂ * x * g₂⁻¹) = g₂ * (y' * x) * g₂⁻¹ by group, this]
    group
  · simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    rw [← MulAut.conj_apply, MulEquiv.orderOf_eq]
    exact Odd.of_dvd_nat hodd (Subgroup.orderOf_dvd_natCard K hx)

theorem lemma_4_2_b
    {K : Subgroup G} (hK : IsTwoSignalizer K) :
    ∃ g : G, K.map (MulAut.conj g).toMonoidHom ≤ s.Q := by
  obtain ⟨hodd, S', hS'⟩ := hK
  obtain ⟨g₀, hg₀⟩ := MulAction.exists_smul_eq G S' s.S
  set K₀ := K.map (MulAut.conj g₀).toMonoidHom
  have hK₀odd : Odd (Nat.card K₀) := by
    rw [Subgroup.card_map_of_injective (MulAut.conj g₀).injective]
    exact hodd
  have hSK₀ : (s.S : Subgroup G) ≤ Subgroup.normalizer (K₀ : Set G) := by
    rw [← hg₀]
    change MulAut.conj g₀ • (S' : Subgroup G) ≤ _
    rintro _ ⟨y, hy, rfl⟩
    refine mem_normalizer_of_conj_mem ?_
    rintro _ ⟨x, hx, rfl⟩
    refine ⟨y * x * y⁻¹, (Subgroup.mem_normalizer_iff.mp (hS' hy) x).mp hx, ?_⟩
    simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, MulDistribMulAction.toMonoidEnd_apply,
      MulDistribMulAction.toMonoidHom_apply, MulAut.smul_def]
    group
  obtain ⟨g, hg⟩ := s.exists_conj_le_Q_of_le_normalizer hp hK₀odd hSK₀
  refine ⟨g * g₀, ?_⟩
  rw [map_conj_mul]
  exact hg

end Setup

end CFSG.Walter.JT
