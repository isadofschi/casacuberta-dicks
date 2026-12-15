/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/Ward/Fusion.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.CharacterTheory.PSL2Table.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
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
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.ReeOrder.Ward.Quaternion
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
public import Mathlib.RingTheory.PiTensorProduct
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
public import Mathlib.Algebra.Order.Star.Int

public section

open scoped MatrixGroups Pointwise

namespace CFSG.Walter.Ward

open CFSG

variable {G : Type} [Group G]

@[expose] def prodJ (J : G) (hJ : J * J = 1) (H : Subgroup G) (hc : ∀ x ∈ H, x * J = J * x) :
    Subgroup G where
  carrier := {x | x ∈ H ∨ J * x ∈ H}
  one_mem' := Or.inl H.one_mem
  mul_mem' := by
    have hJinv : J⁻¹ = J := inv_eq_of_mul_eq_one_right hJ
    rintro x y (hx | hx) (hy | hy)
    · exact Or.inl (H.mul_mem hx hy)
    · right
      rw [← mul_assoc, ← hc x hx, mul_assoc]
      exact H.mul_mem hx hy
    · right
      rw [← mul_assoc]
      exact H.mul_mem hx hy
    · left
      have e : J * x * J = x := by
        rw [hc _ hx, ← mul_assoc, hJ, one_mul]
      have : x * y = (J * x) * (J * y) := by rw [← mul_assoc, e]
      rw [this]
      exact H.mul_mem hx hy
  inv_mem' := by
    rintro x (hx | hx)
    · exact Or.inl (H.inv_mem hx)
    · right
      have hJinv : J⁻¹ = J := inv_eq_of_mul_eq_one_right hJ
      have hw := hc _ (H.inv_mem hx)
      rw [mul_inv_rev, hJinv] at hw
      have : J * x⁻¹ = (J * x)⁻¹ := by
        rw [mul_inv_rev, hJinv]
        calc J * x⁻¹ = J * (x⁻¹ * J) * J := by rw [mul_assoc, mul_assoc, hJ, mul_one]
          _ = x⁻¹ * J * J * J := by rw [hw]
          _ = x⁻¹ * J := by rw [mul_assoc x⁻¹, hJ, mul_one]
      rw [this]
      exact H.inv_mem hx

theorem mem_prodJ {J : G} {hJ : J * J = 1} {H : Subgroup G} {hc : ∀ x ∈ H, x * J = J * x}
    {x : G} : x ∈ prodJ J hJ H hc ↔ x ∈ H ∨ J * x ∈ H := Iff.rfl

theorem card_prodJ [Finite G] {J : G} (hJ : J * J = 1) {H : Subgroup G}
    (hc : ∀ x ∈ H, x * J = J * x) (hJH : J ∉ H) :
    Nat.card (prodJ J hJ H hc) = 2 * Nat.card H := by
  classical
  let f : Bool × H → prodJ J hJ H hc := fun p =>
    if p.1 then ⟨J * p.2, Or.inr (by rw [← mul_assoc, hJ, one_mul]; exact p.2.2)⟩
    else ⟨p.2, Or.inl p.2.2⟩
  have hf : Function.Bijective f := by
    refine ⟨?_, ?_⟩
    · rintro ⟨b₁, x₁⟩ ⟨b₂, x₂⟩ h12
      have h12' := congrArg Subtype.val h12
      cases b₁ <;> cases b₂ <;> simp only [f, Bool.false_eq_true, ite_false, ite_true] at h12'
      · rw [Subtype.ext h12']
      · exfalso
        apply hJH
        have : J = x₁ * (x₂ : G)⁻¹ := by rw [h12']; group
        rw [this]
        exact H.mul_mem x₁.2 (H.inv_mem x₂.2)
      · exfalso
        apply hJH
        have : J = x₂ * (x₁ : G)⁻¹ := by rw [← h12']; group
        rw [this]
        exact H.mul_mem x₂.2 (H.inv_mem x₁.2)
      · rw [Subtype.ext (mul_left_cancel h12')]
    · rintro ⟨x, hx | hx⟩
      · exact ⟨(false, ⟨x, hx⟩), rfl⟩
      · refine ⟨(true, ⟨J * x, hx⟩), Subtype.ext ?_⟩
        change J * (J * x) = x
        rw [← mul_assoc, hJ, one_mul]
  rw [← Nat.card_congr (Equiv.ofBijective f hf), Nat.card_prod, Nat.card_eq_fintype_card,
    Fintype.card_bool]

namespace ReeTypeHyp

variable [Finite G] (h : ReeTypeHyp G)

abbrev F : Type := GaloisField h.p h.f

noncomputable instance : Fintype h.F := Fintype.ofFinite _

noncomputable instance : DecidableEq h.F := Classical.decEq _

@[expose] noncomputable def κ : PSL(2, h.F) →* G := h.L.subtype.comp h.iso.symm.toMonoidHom

theorem κ_injective : Function.Injective h.κ :=
  h.L.subtype_injective.comp h.iso.symm.injective

theorem κ_mem (y : PSL(2, h.F)) : h.κ y ∈ h.L := (h.iso.symm y).2

theorem mem_L_iff (x : G) : x ∈ h.L ↔ ∃ y, h.κ y = x :=
  ⟨fun hx => ⟨h.iso ⟨x, hx⟩, by simp [κ]⟩, fun ⟨y, hy⟩ => hy ▸ h.κ_mem y⟩

theorem comm_L {x : G} (hx : x ∈ h.L) : x * h.J = h.J * x :=
  (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h.le_centralizer hx))

theorem κ_comm (y : PSL(2, h.F)) : h.κ y * h.J = h.J * h.κ y := h.comm_L (h.κ_mem y)

theorem κ_ne_J (y : PSL(2, h.F)) : h.κ y ≠ h.J := fun hy => h.J_not_mem (hy ▸ h.κ_mem y)

theorem J_mul_J : h.J * h.J = 1 := by
  rw [← sq, ← h.orderOf_J, pow_orderOf_eq_one]

theorem J_ne_one : h.J ≠ 1 := fun h1 => by
  have := h.orderOf_J
  rw [h1, orderOf_one] at this
  omega

theorem J_inv : h.J⁻¹ = h.J := inv_eq_of_mul_eq_one_right h.J_mul_J

theorem centralizer {g : G} (hg : g * h.J = h.J * g) : ∃ y, g = h.κ y ∨ g = h.J * h.κ y := by
  have hle : Subgroup.zpowers h.J ⊔ h.L ≤ prodJ h.J h.J_mul_J h.L (fun x hx => h.comm_L hx) := by
    refine sup_le ?_ fun x hx => Or.inl hx
    rw [Subgroup.zpowers_le]
    exact Or.inr (by rw [h.J_mul_J]; exact h.L.one_mem)
  have hgC : g ∈ Subgroup.centralizer ({h.J} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hg
  rw [h.centralizer_eq] at hgC
  rcases hle hgC with hgL | hgL
  · obtain ⟨y, hy⟩ := (h.mem_L_iff g).mp hgL
    exact ⟨y, Or.inl hy.symm⟩
  · obtain ⟨y, hy⟩ := (h.mem_L_iff _).mp hgL
    refine ⟨y, Or.inr ?_⟩
    rw [hy, ← mul_assoc, h.J_mul_J, one_mul]

theorem ringChar_ne_two : ringChar h.F ≠ 2 := by
  rw [ringChar.eq h.F h.p]
  exact h.p_ne_two

theorem exists_four :
    ∃ v₁ v₂ c : PSL(2, h.F), v₁ * v₁ = 1 ∧ v₂ * v₂ = 1 ∧ v₁ * v₂ = v₂ * v₁ ∧ v₁ ≠ 1 ∧
      v₂ ≠ 1 ∧ v₁ ≠ v₂ ∧ orderOf c = 3 ∧ c * v₁ * c⁻¹ = v₂ ∧ c * v₂ * c⁻¹ = v₁ * v₂ :=
  Quaternion.exists_quaternion h.ringChar_ne_two

include h in
theorem exists_not_commute (S : Sylow 2 G) {z : G} (hzS : z ∈ S) (hz1 : z ≠ 1) :
    ∃ n ∈ Subgroup.normalizer ((S : Subgroup G) : Set G), n * z ≠ z * n := by
  by_contra hcon
  push Not at hcon
  have hab : IsMulCommutative (S : Subgroup G) := (h.elementary_sylow S).toIsMulCommutative
  obtain ⟨H, hHn, hH⟩ := JT.exists_normal_index_eq_of_commute_normalizer S hab hzS hz1 hcon
  exact h.index_ne_two H hHn hH

include h in
theorem exists_conj_of_mem (S : Sylow 2 G) {x y : G} (hx : x ∈ S) (hx1 : x ≠ 1) (hy : y ∈ S)
    (hy1 : y ≠ 1) : ∃ n ∈ Subgroup.normalizer ((S : Subgroup G) : Set G), n * x * n⁻¹ = y := by
  classical
  have hab : IsMulCommutative (S : Subgroup G) := (h.elementary_sylow S).toIsMulCommutative
  set N := Subgroup.normalizer ((S : Subgroup G) : Set G)
  let := JT.conjAct N S le_rfl
  set T : Set (S : Subgroup G) := {z | z ≠ 1}
  have hTcard : T.ncard = 7 := by
    have : T = (Set.univ : Set (S : Subgroup G)) \ {1} := by
      ext
      simp [T]
    rw [this, Set.ncard_sdiff_singleton_of_mem (Set.mem_univ _), Set.ncard_univ,
      h.card_sylow S]
  have hTinv : ∀ a : N, ∀ z ∈ T, a • z ∈ T := by
    intro a z hz h1
    apply hz
    have h1' : ((a • z : (S : Subgroup G)) : G) = 1 := congrArg Subtype.val h1
    change (a : G) * z * (a : G)⁻¹ = 1 at h1'
    apply Subtype.ext
    change (z : G) = 1
    have := congrArg (fun w => (a : G)⁻¹ * w * a) h1'
    simpa [mul_assoc] using this
  have horbit : ∀ z ∈ T, MulAction.orbit N z = T := by
    apply JT.orbit_eq_of_ncard_eq_seven T hTcard hTinv
    intro z hz
    rw [← MulAction.index_stabilizer]
    have hle : (S : Subgroup G).subgroupOf N ≤ MulAction.stabilizer N z := by
      intro s hs
      rw [MulAction.mem_stabilizer_iff]
      apply Subtype.ext
      change (s : G) * z * (s : G)⁻¹ = z
      have := congrArg Subtype.val (hab.is_comm.comm ⟨s, hs⟩ z)
      change (s : G) * z = z * s at this
      rw [this, mul_inv_cancel_right]
    refine ⟨?_, ?_⟩
    · have h1 := Subgroup.index_dvd_of_le hle
      have h2 : ((S : Subgroup G).subgroupOf N).index ∣ (S : Subgroup G).index :=
        Subgroup.relIndex_dvd_index_of_le Subgroup.le_normalizer
      rw [← Nat.not_even_iff_odd, even_iff_two_dvd]
      exact fun h3 => S.not_dvd_index (h3.trans (h1.trans h2))
    · intro h1
      rw [Subgroup.index_eq_one] at h1
      obtain ⟨n, hn, hnz⟩ := h.exists_not_commute S z.2 (fun h0 => hz (Subtype.ext h0))
      apply hnz
      have hmem : (⟨n, hn⟩ : N) ∈ MulAction.stabilizer N z := by
        rw [h1]
        exact Subgroup.mem_top _
      have := congrArg Subtype.val (MulAction.mem_stabilizer_iff.mp hmem)
      change n * z * n⁻¹ = z at this
      calc n * z = (n * z * n⁻¹) * n := by group
        _ = z * n := by rw [this]
  have hxT : (⟨x, hx⟩ : (S : Subgroup G)) ∈ T := fun h0 => hx1 (congrArg Subtype.val h0)
  have hyT : (⟨y, hy⟩ : (S : Subgroup G)) ∈ T := fun h0 => hy1 (congrArg Subtype.val h0)
  rw [← horbit _ hxT] at hyT
  obtain ⟨n, hn⟩ := hyT
  exact ⟨n, n.2, congrArg Subtype.val hn⟩

theorem exists_conj_mem_sylow (S : Sylow 2 G) {x : G} (hx : orderOf x = 2) :
    ∃ g : G, g * x * g⁻¹ ∈ S ∧ g * x * g⁻¹ ≠ 1 := by
  have hx2 : IsPGroup 2 (Subgroup.zpowers x) := IsPGroup.of_card (n := 1) (by
    rw [Nat.card_zpowers, hx, pow_one])
  obtain ⟨S', hS'⟩ := hx2.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G S' S
  refine ⟨g, ?_, ?_⟩
  · rw [← hg]
    change g * x * g⁻¹ ∈ MulAut.conj g • (S' : Subgroup G)
    have := Subgroup.smul_mem_pointwise_smul x (MulAut.conj g) (S' : Subgroup G)
      (hS' (Subgroup.mem_zpowers x))
    simpa [MulAut.smul_def, MulAut.conj_apply] using this
  · intro h1
    have := congrArg (fun w => g⁻¹ * w * g) h1
    simp only [mul_one, inv_mul_cancel, mul_assoc, inv_mul_cancel_left] at this
    rw [this, orderOf_one] at hx
    omega

theorem exists_sylow :
    ∃ (S : Sylow 2 G) (v₁ v₂ c : PSL(2, h.F)), v₁ * v₁ = 1 ∧ v₂ * v₂ = 1 ∧
      v₁ * v₂ = v₂ * v₁ ∧ v₁ ≠ 1 ∧ v₂ ≠ 1 ∧ v₁ ≠ v₂ ∧ orderOf c = 3 ∧ c * v₁ * c⁻¹ = v₂ ∧
      c * v₂ * c⁻¹ = v₁ * v₂ ∧
      (∀ x : G, x ∈ S ↔ (x = 1 ∨ x = h.κ v₁ ∨ x = h.κ v₂ ∨ x = h.κ (v₁ * v₂)) ∨
        (h.J * x = 1 ∨ h.J * x = h.κ v₁ ∨ h.J * x = h.κ v₂ ∨ h.J * x = h.κ (v₁ * v₂))) := by
  obtain ⟨v₁, v₂, c, h1, h2, h12, hv₁, hv₂, hv12, hc, hc1, hc2⟩ := h.exists_four
  set V := GorensteinWalter.kleinFourOfCommutingInvolutions v₁ v₂ h1 h2 h12 with hVdef
  have hV : IsKleinFour V :=
    GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions _ _ h1 h2 hv₁ hv₂ hv12 h12
  have hmemV : ∀ v, v ∈ V ↔ v = v₁ * v₂ ∨ v = v₁ ∨ v = v₂ ∨ v = 1 := fun v => Iff.rfl
  set H := V.map h.κ with hH
  have hHc : ∀ x ∈ H, x * h.J = h.J * x := by
    rintro x ⟨v, -, rfl⟩
    exact h.κ_comm v
  have hJH : h.J ∉ H := by
    rintro ⟨v, -, hv⟩
    exact h.κ_ne_J v hv
  set T := prodJ h.J h.J_mul_J H hHc with hT
  have hTcard : Nat.card T = 2 ^ 3 := by
    rw [hT, card_prodJ h.J_mul_J hHc hJH, hH,
      Subgroup.card_map_of_injective h.κ_injective, hV.card_four]
    norm_num
  obtain ⟨S, hTS⟩ := (IsPGroup.of_card hTcard).exists_le_sylow
  have hST : (S : Subgroup G) = T := by
    refine (Subgroup.eq_of_le_of_card_ge hTS ?_).symm
    rw [h.card_sylow S, hTcard]
    norm_num
  refine ⟨S, v₁, v₂, c, h1, h2, h12, hv₁, hv₂, hv12, hc, hc1, hc2, fun x => ?_⟩
  have hmemH : ∀ y : G, y ∈ H ↔ y = 1 ∨ y = h.κ v₁ ∨ y = h.κ v₂ ∨ y = h.κ (v₁ * v₂) := by
    intro y
    rw [hH, Subgroup.mem_map]
    constructor
    · rintro ⟨v, hv, rfl⟩
      rcases (hmemV v).mp hv with rfl | rfl | rfl | rfl
      · exact Or.inr (Or.inr (Or.inr rfl))
      · exact Or.inr (Or.inl rfl)
      · exact Or.inr (Or.inr (Or.inl rfl))
      · exact Or.inl (map_one _)
    · rintro (rfl | rfl | rfl | rfl)
      · exact ⟨1, V.one_mem, map_one _⟩
      · exact ⟨v₁, (hmemV _).mpr (Or.inr (Or.inl rfl)), rfl⟩
      · exact ⟨v₂, (hmemV _).mpr (Or.inr (Or.inr (Or.inl rfl))), rfl⟩
      · exact ⟨v₁ * v₂, (hmemV _).mpr (Or.inl rfl), rfl⟩
  change x ∈ (S : Subgroup G) ↔ _
  rw [hST, hT, mem_prodJ, hmemH, hmemH]

theorem isConj_J {x : G} (hx : orderOf x = 2) : IsConj x h.J := by
  obtain ⟨S, v₁, v₂, c, -, -, -, -, -, -, -, -, -, hS⟩ := h.exists_sylow
  have hJS : h.J ∈ S := (hS _).mpr (Or.inr (Or.inl h.J_mul_J))
  obtain ⟨g, hgS, hg1⟩ := exists_conj_mem_sylow S hx
  obtain ⟨n, -, hn⟩ := h.exists_conj_of_mem S hgS hg1 hJS h.J_ne_one
  exact isConj_iff.mpr ⟨n * g, by rw [← hn]; group⟩

theorem exists_A : ∃ (A : G) (x : PSL(2, h.F)), orderOf x = 2 ∧ orderOf A = 3 ∧
    A⁻¹ * h.J * A = h.κ x ∧ A⁻¹ * h.κ x * A = h.J * h.κ x := by
  obtain ⟨S, v₁, v₂, c, h1, h2, h12, hv₁, hv₂, hv12, hc, hc1, hc2, hS⟩ := h.exists_sylow
  have hJS : h.J ∈ S := (hS _).mpr (Or.inr (Or.inl h.J_mul_J))
  have hv₁S : h.κ v₁ ∈ S := (hS _).mpr (Or.inl (Or.inr (Or.inl rfl)))
  have hκ1 : ∀ v : PSL(2, h.F), v ≠ 1 → h.κ v ≠ 1 := fun v hv h0 =>
    hv (h.κ_injective (by rw [h0, map_one]))
  obtain ⟨n, hnN, hn⟩ := h.exists_conj_of_mem S hJS h.J_ne_one hv₁S (hκ1 v₁ hv₁)
  have r1 : c⁻¹ * v₁ * c = v₁ * v₂ := by
    have e1 : c⁻¹ * v₂ * c = v₁ := by rw [← hc1]; group
    have e2 : c⁻¹ * (v₁ * v₂) * c = v₂ := by rw [← hc2]; group
    calc c⁻¹ * v₁ * c = (c⁻¹ * (v₁ * v₂) * c) * (c⁻¹ * v₂ * c) := by
          rw [show c⁻¹ * (v₁ * v₂) * c * (c⁻¹ * v₂ * c) = c⁻¹ * (v₁ * (v₂ * v₂)) * c by group,
            h2, mul_one]
      _ = v₂ * v₁ := by rw [e2, e1]
      _ = v₁ * v₂ := h12.symm
  have r2 : c⁻¹ * (v₁ * v₂) * c = v₂ := by rw [← hc2]; group
  have r3 : c⁻¹ * v₂ * c = v₁ := by rw [← hc1]; group
  have hnS : ∀ y ∈ S, n⁻¹ * y * n ∈ S := by
    intro y hy
    have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hnN) y).mp hy
    rw [inv_inv] at this
    exact this
  set A := n⁻¹ * h.κ c * n with hA
  set X := n⁻¹ * h.κ (v₁ * v₂) * n with hX
  set Y := n⁻¹ * h.κ v₂ * n with hY
  have hJn : h.J = n⁻¹ * h.κ v₁ * n := by rw [← hn]; group
  have key : ∀ w, A⁻¹ * (n⁻¹ * h.κ w * n) * A = n⁻¹ * h.κ (c⁻¹ * w * c) * n := by
    intro w
    rw [hA]
    simp only [map_mul, map_inv]
    group
  have hA1 : A⁻¹ * h.J * A = X := by rw [hJn, key, r1]
  have hA2 : A⁻¹ * X * A = Y := by rw [hX, key, r2]
  have hA3 : A⁻¹ * Y * A = h.J := by rw [hY, key, r3, hJn]
  have hXY : X * Y = h.J := by
    rw [hX, hY, hJn]
    simp only [map_mul]
    rw [show n⁻¹ * (h.κ v₁ * h.κ v₂) * n * (n⁻¹ * h.κ v₂ * n) =
      n⁻¹ * (h.κ v₁ * (h.κ v₂ * h.κ v₂)) * n by group, ← map_mul h.κ v₂, h2, map_one, mul_one]
  have hAord : orderOf A = 3 := by
    rw [hA, show n⁻¹ * h.κ c * n = n⁻¹ * h.κ c * n⁻¹⁻¹ by rw [inv_inv], ← MulAut.conj_apply,
      MulEquiv.orderOf_eq, orderOf_injective h.κ h.κ_injective, hc]
  have hXS : X ∈ S := hnS _ ((hS _).mpr (Or.inl (Or.inr (Or.inr (Or.inr rfl)))))
  have hX1 : X ≠ 1 := by
    intro h0
    rw [hX] at h0
    have : h.κ (v₁ * v₂) = 1 := by
      have := congrArg (fun w => n * w * n⁻¹) h0
      simpa [mul_assoc] using this
    refine hκ1 (v₁ * v₂) ?_ this
    intro h0'
    apply hv12
    calc v₁ = v₁ * (v₂ * v₂) := by rw [h2, mul_one]
      _ = (v₁ * v₂) * v₂ := by group
      _ = v₂ := by rw [h0', one_mul]
  have hXJ : X ≠ h.J := by
    intro h0
    rw [h0] at hXY
    have hY1 : Y = 1 := by
      have := congrArg (fun w => h.J * w) hXY
      simpa [← mul_assoc, h.J_mul_J] using this
    rw [hY] at hY1
    have : h.κ v₂ = 1 := by
      have := congrArg (fun w => n * w * n⁻¹) hY1
      simpa [mul_assoc] using this
    exact hκ1 v₂ hv₂ this
  have hYeq : Y = X * h.J := by
    have hXX : X * X = 1 := by
      rw [hX, show n⁻¹ * h.κ (v₁ * v₂) * n * (n⁻¹ * h.κ (v₁ * v₂) * n) =
        n⁻¹ * (h.κ (v₁ * v₂ * (v₁ * v₂))) * n by simp only [map_mul]; group]
      rw [show v₁ * v₂ * (v₁ * v₂) = (v₁ * v₁) * (v₂ * v₂) by
        rw [mul_assoc, ← mul_assoc v₂, ← h12]; group, h1, h2, mul_one, map_one, mul_one,
        inv_mul_cancel]
    calc Y = X * (X * Y) := by rw [← mul_assoc, hXX, one_mul]
      _ = X * h.J := by rw [hXY]
  have hinv : ∀ v : PSL(2, h.F), v ≠ 1 → v = v₁ ∨ v = v₂ ∨ v = v₁ * v₂ → orderOf v = 2 := by
    intro v hv1 hv
    refine orderOf_eq_prime ?_ hv1
    rw [sq]
    rcases hv with rfl | rfl | rfl
    · exact h1
    · exact h2
    · rw [show v₁ * v₂ * (v₁ * v₂) = (v₁ * v₁) * (v₂ * v₂) by
        rw [mul_assoc, ← mul_assoc v₂, ← h12]; group, h1, h2, mul_one]
  rcases (hS X).mp hXS with hXL | hXL
  ·
    obtain ⟨x, hxX, hxV⟩ : ∃ x, X = h.κ x ∧ (x = v₁ ∨ x = v₂ ∨ x = v₁ * v₂) := by
      rcases hXL with h0 | h0 | h0 | h0
      · exact absurd h0 hX1
      · exact ⟨v₁, h0, Or.inl rfl⟩
      · exact ⟨v₂, h0, Or.inr (Or.inl rfl)⟩
      · exact ⟨v₁ * v₂, h0, Or.inr (Or.inr rfl)⟩
    have hx1 : x ≠ 1 := fun h0 => hX1 (by rw [hxX, h0, map_one])
    refine ⟨A, x, hinv x hx1 hxV, hAord, by rw [hA1, hxX], ?_⟩
    rw [← hxX, hA2, hYeq, hxX, h.κ_comm]
  ·
    obtain ⟨x, hxX, hxV⟩ : ∃ x, h.J * X = h.κ x ∧ (x = v₁ ∨ x = v₂ ∨ x = v₁ * v₂) := by
      rcases hXL with h0 | h0 | h0 | h0
      · exfalso
        apply hXJ
        calc X = h.J * (h.J * X) := by rw [← mul_assoc, h.J_mul_J, one_mul]
          _ = h.J := by rw [h0, mul_one]
      · exact ⟨v₁, h0, Or.inl rfl⟩
      · exact ⟨v₂, h0, Or.inr (Or.inl rfl)⟩
      · exact ⟨v₁ * v₂, h0, Or.inr (Or.inr rfl)⟩
    have hx1 : x ≠ 1 := by
      intro h0
      apply hXJ
      calc X = h.J * (h.J * X) := by rw [← mul_assoc, h.J_mul_J, one_mul]
        _ = h.J := by rw [hxX, h0, map_one, mul_one]
    have hXeq : X = h.J * h.κ x := by
      rw [← hxX, ← mul_assoc, h.J_mul_J, one_mul]
    have hYx : Y = h.κ x := by
      rw [hYeq, hXeq, mul_assoc, h.κ_comm, ← mul_assoc, h.J_mul_J, one_mul]
    have hAord' : orderOf A⁻¹ = 3 := by rw [orderOf_inv, hAord]
    refine ⟨A⁻¹, x, hinv x hx1 hxV, hAord', ?_, ?_⟩
    · rw [inv_inv, ← hYx, ← hA3]
      group
    · rw [inv_inv, ← hXeq, ← hYx, ← hA2]
      group

theorem three_le_q : 3 ≤ h.q := by
  have hp := (Fact.out : h.p.Prime)
  have hp3 : 3 ≤ h.p := by have := hp.two_le; have := h.p_ne_two; omega
  calc 3 ≤ h.p := hp3
    _ ≤ h.p ^ h.f := Nat.le_self_pow (by have := h.f_pos; omega) _

theorem q_odd : Odd h.q := ((Fact.out : h.p.Prime).odd_of_ne_two h.p_ne_two).pow

theorem mod_eight :
    h.q % 8 = 3 ∨ h.q % 8 = 5 := by
  by_cases hq5 : 5 < h.q
  · refine (JT.psl2Facts h.L h.iso h.p_ne_two hq5).mod_eight fun P _ hP => ?_
    obtain ⟨S, hS⟩ := hP.exists_le_sylow
    have hab : IsMulCommutative (S : Subgroup G) := (h.elementary_sylow S).toIsMulCommutative
    refine ⟨⟨fun a b => Subtype.ext ?_⟩⟩
    have e := congrArg Subtype.val (hab.is_comm.comm ⟨(a : G), hS a.2⟩ ⟨(b : G), hS b.2⟩)
    exact e
  · have h3 := h.three_le_q
    obtain ⟨k, hk⟩ := h.q_odd
    omega

theorem e_eq : h.e = 1 ∨ h.e = -1 := by
  unfold ReeTypeHyp.e wardSign
  split_ifs <;> simp

theorem q_mod :
    (h.q : ℤ) % 8 = 4 + h.e := by
  unfold ReeTypeHyp.e wardSign
  rcases h.mod_eight with h8 | h8
  · rw [ite_eq_left h8]
    omega
  · rw [ite_eq_right (by omega)]
    omega

theorem mem_normalizer_closure {A J' : G} (hJJ' : h.J * J' = J' * h.J) (hJ'2 : J' * J' = 1)
    (h1 : A⁻¹ * h.J * A = J') (h2 : A⁻¹ * J' * A = h.J * J') :
    A ∈ Subgroup.normalizer (Subgroup.closure ({h.J, J'} : Set G) : Set G) := by
  set H := Subgroup.closure ({h.J, J'} : Set G)
  have hJH : h.J ∈ H := Subgroup.subset_closure (Set.mem_insert _ _)
  have hJ'H : J' ∈ H := Subgroup.subset_closure (Set.mem_insert_of_mem _ rfl)
  have e1 : A * J' * A⁻¹ = h.J := by rw [← h1]; group
  have e2 : A * h.J * A⁻¹ = h.J * J' := by
    have : A⁻¹ * (h.J * J') * A = h.J := by
      rw [show A⁻¹ * (h.J * J') * A = (A⁻¹ * h.J * A) * (A⁻¹ * J' * A) by group, h1, h2,
        ← mul_assoc, ← hJJ', mul_assoc, hJ'2, mul_one]
    calc A * h.J * A⁻¹ = A * (A⁻¹ * (h.J * J') * A) * A⁻¹ := by rw [this]
      _ = h.J * J' := by group
  have hle : H ≤ H.comap (MulAut.conj A).toMonoidHom := by
    rw [Subgroup.closure_le]
    rintro y (rfl | rfl)
    · change A * h.J * A⁻¹ ∈ H
      rw [e2]
      exact H.mul_mem hJH hJ'H
    · change A * y * A⁻¹ ∈ H
      rw [e1]
      exact hJH
  exact JT.mem_normalizer_of_conj_mem fun y hy => hle hy

theorem q_sub_e_ne_four : (h.q : ℤ) - h.e ≠ 4 := by
  intro h4
  obtain ⟨A, x, hx, hA, h1, h2⟩ := h.exists_A
  have hx2 : orderOf (h.κ x) = 2 := by rw [orderOf_injective h.κ h.κ_injective, hx]
  have hxx : h.κ x * h.κ x = 1 := by
    have := pow_orderOf_eq_one (h.κ x)
    rw [hx2, sq] at this
    exact this
  have hAN := h.mem_normalizer_closure (h.κ_comm x).symm hxx h1 h2
  refine h.not_commute (h.κ x) (h.κ_mem x) hx2 1 h.L.one_mem ?_ (by simp) A hA hAN
    (by simp)
  rw [orderOf_one]
  have : ((h.p ^ h.f : ℕ) : ℤ) - wardSign (h.p ^ h.f) = 4 := h4
  push_cast at this ⊢
  linarith

theorem eleven_le_q : 11 ≤ h.q := by
  have h4 := h.q_sub_e_ne_four
  have h3 := h.three_le_q
  unfold ReeTypeHyp.e wardSign at h4
  rcases h.mod_eight with h8 | h8
  · rw [ite_eq_left h8] at h4
    omega
  · rw [ite_eq_right (by omega)] at h4
    omega

end ReeTypeHyp

end CFSG.Walter.Ward
