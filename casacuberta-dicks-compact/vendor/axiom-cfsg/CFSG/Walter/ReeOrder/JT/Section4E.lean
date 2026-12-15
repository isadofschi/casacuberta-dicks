/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/ReeOrder/JT/Section4E.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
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
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.JT.Section4A
public import CFSG.Walter.ReeOrder.JT.Section4B
public import CFSG.Walter.ReeOrder.JT.Section4C
public import CFSG.Walter.ReeOrder.JT.Section4D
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

section IndexTwo

variable {X : Type*} [Group X] {N M : Subgroup X}

theorem mul_mem_iff_of_relIndex_two (hMi : (M.subgroupOf N).index = 2) {a b : X} (ha : a ∈ N)
    (hb : b ∈ N) : a * b ∈ M ↔ (a ∈ M ↔ b ∈ M) := by
  have := Subgroup.mul_mem_iff_of_index_two hMi (a := ⟨a, ha⟩) (b := ⟨b, hb⟩)
  simpa [Subgroup.mem_subgroupOf] using this

theorem mem_of_relIndex_two_of_odd [Finite X] (hMi : (M.subgroupOf N).index = 2) {x : X}
    (hxN : x ∈ N) (hx : Odd (orderOf x)) : x ∈ M := by
  have hsq : x * x ∈ M := by
    have := Subgroup.mul_self_mem_of_index_two hMi ⟨x, hxN⟩
    simpa [Subgroup.mem_subgroupOf] using this
  obtain ⟨k, hk⟩ := hx
  have : x = (x * x) ^ (k + 1) := by
    rw [← pow_two, ← pow_mul, show 2 * (k + 1) = orderOf x + 1 by omega, pow_succ,
      pow_orderOf_eq_one, one_mul]
  rw [this]
  exact M.pow_mem hsq _

theorem conj_mem_centralizer_of_mem_normalizer {V : Subgroup X} {g : X}
    (hg : g ∈ Subgroup.normalizer (V : Set X)) {y : X}
    (hy : y ∈ Subgroup.centralizer (V : Set X)) :
    g * y * g⁻¹ ∈ Subgroup.centralizer (V : Set X) := by
  rw [Subgroup.mem_centralizer_iff] at hy ⊢
  intro z hz
  have hz' : g⁻¹ * z * g ∈ V := by
    have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) z).mp hz
    simpa using this
  have := hy _ hz'
  calc z * (g * y * g⁻¹) = g * ((g⁻¹ * z * g) * y) * g⁻¹ := by group
    _ = g * (y * (g⁻¹ * z * g)) * g⁻¹ := by rw [this]
    _ = g * y * g⁻¹ * z := by group

end IndexTwo

namespace Config

variable {G : Type} [Group G] [Finite G] {h : JTHyp G} (c : Config h)

theorem S_le_normalizer_R
    (hp : h.p ≠ 2) {R : Subgroup G} (hRQ : R ≤ c.Q) :
    (c.S : Subgroup G) ≤ Subgroup.normalizer (R : Set G) :=
  c.toSetup.S_le_centralizer_T.trans
    (c.toSetup.centralizer_T_le_normalizer_T.trans (c.normalizer_T_le_normalizer_R hp hRQ))

end Config

structure IndexTwo {X : Type*} [Group X] (N : Subgroup X) where
  M : Subgroup X
  le : M ≤ N
  normal : (M.subgroupOf N).Normal
  index : (M.subgroupOf N).index = 2

namespace IndexTwo

variable {G : Type} [Group G] [Finite G] {h : JTHyp G} {c : Config h} {R : Subgroup G}
  (d : IndexTwo (Subgroup.normalizer (R : Set G)))

theorem Q_le
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) : c.Q ≤ d.M := fun _ hx =>
  mem_of_relIndex_two_of_odd d.index ((c.normalizer_T_le_normalizer_R hp hRQ)
    (c.toSetup.centralizer_T_le_normalizer_T (c.toSetup.Q_le_centralizer_T hx)))
    ((c.toSetup.mem_Q_iff hp).mp hx).2

theorem μ_mem
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) : c.μ ∈ d.M :=
  mem_of_relIndex_two_of_odd d.index (c.normalizer_T_le_normalizer_R hp hRQ c.μ_mem_NT)
    (by rw [c.orderOf_μ]; decide)

omit [Finite G] in
theorem conj_mem {g : G} (hg : g ∈ Subgroup.normalizer (R : Set G)) {x : G} (hx : x ∈ d.M) :
    g * x * g⁻¹ ∈ d.M := by
  have := d.normal.conj_mem ⟨x, d.le hx⟩ (by rw [Subgroup.mem_subgroupOf]; exact hx) ⟨g, hg⟩
  rw [Subgroup.mem_subgroupOf] at this
  exact this

theorem S_not_le
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) : ¬ (c.S : Subgroup G) ≤ d.M := by
  intro hSM
  have h1 : (d.M.subgroupOf (Subgroup.normalizer (R : Set G))).index ∣
      ((c.S : Subgroup G).subgroupOf (Subgroup.normalizer (R : Set G))).index :=
    Subgroup.index_dvd_of_le (fun x hx => by
      rw [Subgroup.mem_subgroupOf] at hx ⊢; exact hSM hx)
  have h2 : ((c.S : Subgroup G).subgroupOf (Subgroup.normalizer (R : Set G))).index ∣
      (c.S : Subgroup G).index :=
    Subgroup.relIndex_dvd_index_of_le (c.S_le_normalizer_R hp hRQ)
  rw [d.index] at h1
  exact c.S.not_dvd_index (h1.trans h2)

theorem card_S_inf
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) :
    Nat.card ((c.S : Subgroup G) ⊓ d.M : Subgroup G) = 4 := by
  have hSN := c.S_le_normalizer_R hp hRQ
  obtain ⟨s₀, hs₀S, hs₀M⟩ : ∃ s₀ ∈ (c.S : Subgroup G), s₀ ∉ d.M := by
    by_contra hcon
    push Not at hcon
    exact d.S_not_le hp hRQ hcon
  have h2 := card_eq_two_mul_of_xor (H := (c.S : Subgroup G) ⊓ d.M) (K := c.S) inf_le_left
    hs₀S fun b hb => by
      have := mul_mem_iff_of_relIndex_two d.index (hSN hb) (hSN hs₀S)
      constructor
      · intro hbs hbM
        exact hs₀M (this.mp hbs.2 |>.mp hbM.2)
      · intro hbM
        refine ⟨(c.S : Subgroup G).mul_mem hb hs₀S, this.mpr ⟨fun h1 => absurd ⟨hb, h1⟩ hbM,
          fun h1 => absurd h1 hs₀M⟩⟩
  rw [h.card_sylow hp c.S c.t_mem_S] at h2
  omega

theorem isKleinFour_S_inf
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) :
    IsKleinFour ((c.S : Subgroup G) ⊓ d.M : Subgroup G) := by
  refine ⟨d.card_S_inf hp hRQ, ?_⟩
  have hdvd : Monoid.exponent ((c.S : Subgroup G) ⊓ d.M : Subgroup G) ∣ 2 :=
    Monoid.exponent_dvd_of_forall_pow_eq_one fun x => Subtype.ext (by
      rw [Subgroup.coe_pow, pow_two]
      exact h.mul_self_of_mem_sylow hp c.S c.t_mem_S x.2.1)
  rcases (Nat.dvd_prime Nat.prime_two).mp hdvd with h1 | h1
  · exfalso
    have : Subsingleton ((c.S : Subgroup G) ⊓ d.M : Subgroup G) := Monoid.exp_eq_one_iff.mp h1
    have := Nat.card_unique (α := ((c.S : Subgroup G) ⊓ d.M : Subgroup G))
    have := d.card_S_inf hp hRQ
    omega
  · exact h1

theorem card_eq
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) : ∃ k, Odd k ∧ Nat.card d.M = 4 * k := by
  have hSN := c.S_le_normalizer_R hp hRQ
  have h1 := Subgroup.relIndex_mul_card (c.S : Subgroup G) (Subgroup.normalizer (R : Set G))
  rw [inf_eq_left.mpr hSN, h.card_sylow hp c.S c.t_mem_S] at h1
  have hodd : Odd ((c.S : Subgroup G).relIndex (Subgroup.normalizer (R : Set G))) := by
    rw [← Nat.not_even_iff_odd, even_iff_two_dvd]
    exact fun h2 => c.S.not_dvd_index (h2.trans (Subgroup.relIndex_dvd_index_of_le hSN))
  have h2 := (d.M.subgroupOf (Subgroup.normalizer (R : Set G))).card_mul_index
  rw [d.index, Nat.card_congr (Subgroup.subgroupOfEquivOfLe d.le).toEquiv] at h2
  refine ⟨_, hodd, ?_⟩
  omega

@[expose] noncomputable def sylow
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) : Sylow 2 d.M :=
  Sylow.ofCard (((c.S : Subgroup G) ⊓ d.M).subgroupOf d.M) (by
    obtain ⟨k, hk, hMk⟩ := d.card_eq hp hRQ
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_right).toEquiv, d.card_S_inf hp hRQ,
      hMk, show 4 = 2 ^ 2 by norm_num, Nat.factorization_mul (by norm_num) (by
        rintro rfl; exact absurd hk (by decide)), Finsupp.add_apply,
      Nat.Prime.factorization_pow Nat.prime_two,
      Nat.factorization_eq_zero_of_not_dvd (fun h2 => (Nat.not_even_iff_odd.mpr hk)
        (even_iff_two_dvd.mpr h2))]
    simp)

theorem coe_sylow
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) :
    ((d.sylow hp hRQ : Sylow 2 d.M) : Subgroup d.M) =
      ((c.S : Subgroup G) ⊓ d.M).subgroupOf d.M := rfl

theorem exists_mem_normalizer_not_centralizer
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) :
    ∃ m ∈ d.M, m ∈ Subgroup.normalizer ((((c.S : Subgroup G) ⊓ d.M : Subgroup G)) : Set G) ∧
      m ∉ Subgroup.centralizer ((((c.S : Subgroup G) ⊓ d.M : Subgroup G)) : Set G) := by
  classical
  by_contra hcon
  push Not at hcon
  set V := ((c.S : Subgroup G) ⊓ d.M : Subgroup G)
  set V' := d.sylow hp hRQ
  have hV'V : ∀ y : d.M, y ∈ (V' : Subgroup d.M) ↔ (y : G) ∈ V := fun y => by
    rw [d.coe_sylow hp hRQ, Subgroup.mem_subgroupOf]
  have hNC : Subgroup.normalizer ((V' : Subgroup d.M) : Set d.M) ≤
      Subgroup.centralizer ((V' : Subgroup d.M) : Set d.M) := by
    intro n hn
    have hnN : (n : G) ∈ Subgroup.normalizer (V : Set G) := by
      refine mem_normalizer_of_conj_mem fun v hv => ?_
      have := (Subgroup.mem_normalizer_iff.mp hn ⟨v, hv.2⟩).mp ((hV'V _).mpr hv)
      rw [hV'V] at this
      exact this
    have hnC := hcon n n.2 hnN
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    apply Subtype.ext
    exact (Subgroup.mem_centralizer_iff.mp hnC) y ((hV'V y).mp hy)
  have hcomp := MonoidHom.ker_transferSylow_isComplement' V' hNC
  have hKn : (MonoidHom.transferSylow V' hNC).ker.Normal := MonoidHom.normal_ker _
  generalize (MonoidHom.transferSylow V' hNC).ker = K at hcomp hKn
  obtain ⟨k, hk, hMk⟩ := d.card_eq hp hRQ
  have hKcard : Nat.card K = k := by
    have := hcomp.card_mul_card
    rw [d.coe_sylow hp hRQ, Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_right).toEquiv,
      d.card_S_inf hp hRQ, hMk] at this
    omega
  have hKall : ∀ x : d.M, Odd (orderOf x) → x ∈ K := by
    intro x hx
    have hidx : K.index = 4 := by
      have := K.card_mul_index
      rw [hKcard, hMk] at this
      have hk0 : 0 < k := hk.pos
      exact Nat.eq_of_mul_eq_mul_left hk0 (by rw [this]; ring)
    have h1 : orderOf (QuotientGroup.mk x : d.M ⧸ K) ∣ 4 := by
      rw [← hidx, Subgroup.index]
      exact orderOf_dvd_natCard _
    have h2 : orderOf (QuotientGroup.mk x : d.M ⧸ K) ∣ orderOf x :=
      orderOf_map_dvd (QuotientGroup.mk' K) x
    have h3 : orderOf (QuotientGroup.mk x : d.M ⧸ K) = 1 :=
      Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left h1 (by
        rw [show (4 : ℕ) = 2 ^ 2 by norm_num]
        exact Nat.Coprime.pow_left 2 (Nat.coprime_two_left.mpr hx))) h2
    rw [orderOf_eq_one_iff, QuotientGroup.eq_one_iff] at h3
    exact h3
  have hKodd : ∀ x ∈ K, Odd (orderOf x) := fun x hx => Odd.of_dvd_nat (hKcard ▸ hk)
    (Subgroup.orderOf_dvd_natCard K hx)
  have hSN := c.S_le_normalizer_R hp hRQ
  have hμM := d.μ_mem hp hRQ
  have hμT : ∀ x ∈ c.T, c.μ * x * c.μ⁻¹ = x := by
    intro x hxT
    have hxN : x ∈ Subgroup.normalizer (R : Set G) := hSN (c.le_S hxT)
    set z := x * c.μ * x⁻¹ * c.μ⁻¹
    have hzM : x * c.μ * x⁻¹ ∈ d.M := d.conj_mem hxN hμM
    have hzK : (⟨z, d.M.mul_mem hzM (d.M.inv_mem hμM)⟩ : d.M) ∈ K := by
      have h1 : (⟨x * c.μ * x⁻¹, hzM⟩ : d.M) ∈ K := hKall _ (by
        rw [Subgroup.orderOf_mk, ← MulAut.conj_apply, MulEquiv.orderOf_eq, c.orderOf_μ]; decide)
      have h2 : (⟨c.μ, hμM⟩ : d.M) ∈ K := hKall _ (by
        rw [Subgroup.orderOf_mk, c.orderOf_μ]; decide)
      have heq : (⟨z, d.M.mul_mem hzM (d.M.inv_mem hμM)⟩ : d.M) =
          ⟨x * c.μ * x⁻¹, hzM⟩ * (⟨c.μ, hμM⟩ : d.M)⁻¹ := Subtype.ext rfl
      rw [heq]
      exact K.mul_mem h1 (K.inv_mem h2)
    have hzT : z ∈ c.T := by
      have : c.μ * x⁻¹ * c.μ⁻¹ ∈ c.T :=
        (Subgroup.mem_normalizer_iff.mp c.μ_mem_NT _).mp (c.T.inv_mem hxT)
      have h3 : z = x * (c.μ * x⁻¹ * c.μ⁻¹) := by simp only [z]; group
      rw [h3]
      exact c.T.mul_mem hxT this
    have hz1 : z = 1 := by
      have ho := hKodd _ hzK
      rw [Subgroup.orderOf_mk] at ho
      have h4 : orderOf z ∣ 4 := c.four.card_four ▸ Subgroup.orderOf_dvd_natCard c.T hzT
      have : orderOf z = 1 := Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left h4 (by
        rw [show (4 : ℕ) = 2 ^ 2 by norm_num]
        exact Nat.Coprime.pow_left 2 (Nat.coprime_two_left.mpr ho))) (dvd_refl _)
      exact orderOf_eq_one_iff.mp this
    have : x * c.μ * x⁻¹ = c.μ := by
      have := mul_inv_eq_one.mp hz1
      exact this
    have hxμ : x * c.μ = c.μ * x := by
      calc x * c.μ = (x * c.μ * x⁻¹) * x := by group
        _ = c.μ * x := by rw [this]
    calc c.μ * x * c.μ⁻¹ = x * c.μ * c.μ⁻¹ := by rw [hxμ]
      _ = x := by group
  have : Nontrivial c.T := by
    rw [← Finite.one_lt_card_iff_nontrivial, c.four.card_four]; norm_num
  obtain ⟨⟨x, hx⟩, hx1⟩ := exists_ne (1 : c.T)
  exact hx1 (Subtype.ext (c.μ_fpf x hx (hμT x hx)))

theorem pow_three_mem_centralizer
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) {m : G} (hmM : m ∈ d.M)
    (hmN : m ∈ Subgroup.normalizer ((((c.S : Subgroup G) ⊓ d.M : Subgroup G)) : Set G))
    (hmC : m ∉ Subgroup.centralizer ((((c.S : Subgroup G) ⊓ d.M : Subgroup G)) : Set G)) :
    m ^ 3 ∈ Subgroup.centralizer ((((c.S : Subgroup G) ⊓ d.M : Subgroup G)) : Set G) := by
  set V := ((c.S : Subgroup G) ⊓ d.M : Subgroup G)
  have hV := d.isKleinFour_S_inf hp hRQ
  set A := d.M ⊓ Subgroup.centralizer (V : Set G)
  set B := d.M ⊓ Subgroup.normalizer (V : Set G)
  have hAB : A ≤ B := inf_le_inf_left _ (Subgroup.centralizer_le_normalizer _)
  have hVA : V ≤ A := le_inf inf_le_right fun x hx => Subgroup.mem_centralizer_iff.mpr
    fun y hy => congrArg Subtype.val (hV.isMulCommutative.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
  have hVB : V ≤ B := hVA.trans hAB
  have h6 : A.relIndex B ∣ 6 := relIndex_inf_centralizer_dvd_six hV d.M
  have hodd : ¬ 2 ∣ A.relIndex B := by
    intro h2
    obtain ⟨k, hk, hMk⟩ := d.card_eq hp hRQ
    have h1 := Subgroup.relIndex_dvd_of_le_left B hVA
    have h3 := Subgroup.relIndex_mul_card V B
    rw [inf_eq_left.mpr hVB, hV.card_four] at h3
    have h4 : Nat.card B ∣ 4 * k := hMk ▸ Subgroup.card_dvd_of_le inf_le_left
    have h5 : V.relIndex B ∣ k := by
      rw [← h3, mul_comm 4 k] at h4
      exact Nat.dvd_of_mul_dvd_mul_right (by norm_num : 0 < 4) h4
    exact (Nat.not_even_iff_odd.mpr hk) (even_iff_two_dvd.mpr ((h2.trans h1).trans h5))
  have hne1 : A.relIndex B ≠ 1 := by
    rw [Ne, Subgroup.relIndex_eq_one]
    exact fun hle => hmC (hle ⟨hmM, hmN⟩).2
  have h3 : A.relIndex B = 3 := by
    have hle := Nat.le_of_dvd (by norm_num) h6
    interval_cases hk : A.relIndex B <;> simp_all
  have hnorm : (A.subgroupOf B).Normal := by
    refine ⟨fun x hx g => ?_⟩
    rw [Subgroup.mem_subgroupOf] at hx ⊢
    simp only [Subgroup.coe_mul, Subgroup.coe_inv]
    exact ⟨d.M.mul_mem (d.M.mul_mem g.2.1 hx.1) (d.M.inv_mem g.2.1),
      conj_mem_centralizer_of_mem_normalizer g.2.2 hx.2⟩
  have := Subgroup.pow_index_mem (A.subgroupOf B) (⟨m, hmM, hmN⟩ : B)
  rw [← Subgroup.relIndex, h3, Subgroup.mem_subgroupOf] at this
  exact this.2

theorem exists_conj_mem_S_inf
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) {x : G} (hxM : x ∈ d.M)
    (hx2 : orderOf x = 2) : ∃ g ∈ d.M, g * x * g⁻¹ ∈ (c.S : Subgroup G) ⊓ d.M := by
  have hx2' : IsPGroup 2 (Subgroup.zpowers (⟨x, hxM⟩ : d.M)) := IsPGroup.of_card (n := 1) (by
    rw [Nat.card_zpowers, Subgroup.orderOf_mk, hx2, pow_one])
  obtain ⟨P, hP⟩ := hx2'.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq d.M P (d.sylow hp hRQ)
  refine ⟨g, g.2, ?_⟩
  have hmem : g * ⟨x, hxM⟩ * g⁻¹ ∈ ((d.sylow hp hRQ : Sylow 2 d.M) : Subgroup d.M) := by
    rw [← hg]
    change g * ⟨x, hxM⟩ * g⁻¹ ∈ MulAut.conj g • (P : Subgroup d.M)
    exact ⟨⟨x, hxM⟩, hP (Subgroup.mem_zpowers _), rfl⟩
  rw [d.coe_sylow hp hRQ, Subgroup.mem_subgroupOf] at hmem
  exact hmem

theorem exists_conj_of_orderOf_eq_two
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) {x y : G}
    (hxM : x ∈ d.M) (hyM : y ∈ d.M) (hx2 : orderOf x = 2) (hy2 : orderOf y = 2) :
    ∃ g ∈ d.M, g * x * g⁻¹ = y := by
  set V := ((c.S : Subgroup G) ⊓ d.M : Subgroup G)
  have hV := d.isKleinFour_S_inf hp hRQ
  obtain ⟨g₁, hg₁M, hg₁⟩ := d.exists_conj_mem_S_inf hp hRQ hxM hx2
  obtain ⟨g₂, hg₂M, hg₂⟩ := d.exists_conj_mem_S_inf hp hRQ hyM hy2
  obtain ⟨m, hmM, hmN, hmC⟩ := d.exists_mem_normalizer_not_centralizer hp hRQ
  have hm3 := d.pow_three_mem_centralizer hp hRQ hmM hmN hmC
  have hne : ∀ z : G, orderOf z = 2 → ∀ g : G, g * z * g⁻¹ ≠ 1 := by
    intro z hz g h1
    have : z = 1 := by
      have := congrArg (fun w => g⁻¹ * w * g) h1
      simpa [mul_assoc] using this
    rw [this, orderOf_one] at hz
    omega
  obtain ⟨k, hk⟩ := exists_pow_conj_of_pow_three_mem hV hmN hm3 hmC hg₁ (hne x hx2 g₁) hg₂
    (hne y hy2 g₂)
  refine ⟨g₂⁻¹ * m ^ k * g₁, d.M.mul_mem (d.M.mul_mem (d.M.inv_mem hg₂M) (d.M.pow_mem hmM k))
    hg₁M, ?_⟩
  have := congrArg (fun w => g₂⁻¹ * w * g₂) hk
  rw [show g₂⁻¹ * m ^ k * g₁ * x * (g₂⁻¹ * m ^ k * g₁)⁻¹ =
    g₂⁻¹ * (m ^ k * (g₁ * x * g₁⁻¹) * (m ^ k)⁻¹) * g₂ by group, this]
  group

theorem S_inf_eq_T
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) (hR : R ≠ ⊥) :
    (c.S : Subgroup G) ⊓ d.M = c.T := by
  classical
  set V := ((c.S : Subgroup G) ⊓ d.M : Subgroup G)
  have hV := d.isKleinFour_S_inf hp hRQ
  have hab := h.abelian_sylow c.S
  obtain ⟨u, ⟨huV, huT⟩, hu1⟩ : ∃ u ∈ V ⊓ c.T, u ≠ 1 := by
    by_contra hcon
    push Not at hcon
    let φ : V × c.T → (c.S : Subgroup G) := fun p =>
      ⟨(p.1 : G) * p.2, (c.S : Subgroup G).mul_mem p.1.2.1 (c.le_S p.2.2)⟩
    have hφ : Function.Injective φ := by
      rintro ⟨a, b⟩ ⟨a', b'⟩ hab'
      have h1 : (a : G) * b = a' * b' := congrArg Subtype.val hab'
      have h2 : (a' : G)⁻¹ * a = b' * (b : G)⁻¹ := by
        calc (a' : G)⁻¹ * a = (a' : G)⁻¹ * (a * b) * (b : G)⁻¹ := by group
          _ = (a' : G)⁻¹ * (a' * b') * (b : G)⁻¹ := by rw [h1]
          _ = b' * (b : G)⁻¹ := by group
      have h3 : (a' : G)⁻¹ * a = 1 := hcon _ ⟨V.mul_mem (V.inv_mem a'.2) a.2,
        h2 ▸ c.T.mul_mem b'.2 (c.T.inv_mem b.2)⟩
      have ha : (a : G) = a' := by
        calc (a : G) = a' * ((a' : G)⁻¹ * a) := by group
          _ = a' := by rw [h3, mul_one]
      have hb : (b : G) = b' := by
        calc (b : G) = (a : G)⁻¹ * (a * b) := by group
          _ = (a : G)⁻¹ * (a' * b') := by rw [h1]
          _ = b' := by rw [ha]; group
      exact Prod.ext (Subtype.ext ha) (Subtype.ext hb)
    have := Nat.card_le_card_of_injective φ hφ
    rw [Nat.card_prod, hV.card_four, c.four.card_four, h.card_sylow hp c.S c.t_mem_S] at this
    omega
  have hu2 : orderOf u = 2 := orderOf_eq_prime
    (by rw [pow_two]; exact mul_self_of_isKleinFour' hV huV) hu1
  have hVR : V ≤ (c.S : Subgroup G) ⊓ Subgroup.centralizer (R : Set G) := by
    intro v hv
    refine ⟨hv.1, ?_⟩
    show v ∈ Subgroup.centralizer (R : Set G)
    by_cases hv1 : v = 1
    · rw [hv1]; exact Subgroup.one_mem _
    have hv2 : orderOf v = 2 := orderOf_eq_prime
      (by rw [pow_two]; exact mul_self_of_isKleinFour' hV hv) hv1
    obtain ⟨g, hgM, hg⟩ := d.exists_conj_of_orderOf_eq_two hp hRQ huV.2 hv.2 hu2 hv2
    rw [← hg, Subgroup.mem_centralizer_iff]
    intro x hx
    have hgN := d.le hgM
    have hx' : g⁻¹ * x * g ∈ R := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hgN) x).mp hx
      simpa using this
    have huR : u ∈ Subgroup.centralizer (R : Set G) :=
      Subgroup.centralizer_le hRQ (c.toSetup.T_le_centralizer_Q huT)
    have := (Subgroup.mem_centralizer_iff.mp huR) _ hx'
    calc x * (g * u * g⁻¹) = g * ((g⁻¹ * x * g) * u) * g⁻¹ := by group
      _ = g * (u * (g⁻¹ * x * g)) * g⁻¹ := by rw [this]
      _ = g * u * g⁻¹ * x := by group
  rw [c.S_inf_centralizer_R hp hRQ hR] at hVR
  exact Subgroup.eq_of_le_of_card_ge hVR (by rw [hV.card_four, c.four.card_four])

theorem centralizer_t_inf_normalizer_R
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) (hR : R ≠ ⊥) :
    Subgroup.centralizer ({h.t} : Set G) ⊓ Subgroup.normalizer (R : Set G) =
      Subgroup.centralizer (c.T : Set G) := by
  set dd := c.toSetup.data hp
  have hRv : R ≤ Subgroup.centralizer ({dd.v} : Set G) := fun x hx =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
      ((Subgroup.mem_centralizer_iff.mp (c.toSetup.T_le_centralizer_Q dd.v_mem_T)) x
        (hRQ hx))
  have hRodd : Odd (Nat.card R) :=
    Odd.of_dvd_nat (c.toSetup.odd_card_Q hp) (Subgroup.card_dvd_of_le hRQ)
  have hN := (h.facts hp).inf_normalizer_eq dd.v_mem_F dd.orderOf_v
    (hRQ.trans (c.toSetup.Q_le_F hp)) hRv hR hRodd
  apply le_antisymm
  · rintro x ⟨hxt, hxR⟩
    rw [dd.centralizer_T]
    refine ⟨hxt, ?_⟩
    show x ∈ Subgroup.centralizer ({dd.v} : Set G)
    have htR : h.t ∈ Subgroup.normalizer (R : Set G) :=
      Subgroup.centralizer_le_normalizer _ (Subgroup.centralizer_le hRQ
        (c.toSetup.T_le_centralizer_Q c.t_mem_T))
    have htv := (h.commute_of_mem_F dd.v_mem_F)
    rcases h.mem_centralizer_t.mp hxt with hxF | hxF
    · have : x ∈ h.F ⊓ Subgroup.normalizer (R : Set G) := ⟨hxF, hxR⟩
      rw [hN] at this
      exact this.2
    · have : h.t * x ∈ h.F ⊓ Subgroup.normalizer (R : Set G) :=
        ⟨hxF, Subgroup.mul_mem _ htR hxR⟩
      rw [hN] at this
      have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp this.2
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have : x = h.t * (h.t * x) := by rw [← mul_assoc, h.t_mul_t, one_mul]
      rw [this, mul_assoc, h1, ← mul_assoc, ← htv, mul_assoc]
  · intro x hx
    refine ⟨?_, (c.normalizer_T_le_normalizer_R hp hRQ)
      (c.toSetup.centralizer_T_le_normalizer_T hx)⟩
    rw [dd.centralizer_T] at hx
    exact hx.1

theorem centralizer_t_inf_M
    (hp : h.p ≠ 2) (hRQ : R ≤ c.Q) (hR : R ≠ ⊥) :
    Subgroup.centralizer ({h.t} : Set G) ⊓ d.M = c.T ⊔ c.Q := by
  have hTM : c.T ≤ d.M := by
    rw [← d.S_inf_eq_T hp hRQ hR]; exact inf_le_right
  have hQM := d.Q_le hp hRQ
  have hSQ : (c.S : Subgroup G) ≤ Subgroup.normalizer (c.Q : Set G) :=
    c.toSetup.S_le_centralizer_T.trans (c.toSetup.centralizer_T_le_normalizer_T.trans
      (c.toSetup.normalizer_T_le_normalizer_Q hp))
  apply le_antisymm
  · rintro x ⟨hxt, hxM⟩
    have hxC : x ∈ Subgroup.centralizer (c.T : Set G) := by
      rw [← centralizer_t_inf_normalizer_R (c := c) hp hRQ hR]
      exact ⟨hxt, d.le hxM⟩
    rw [c.toSetup.centralizer_T_eq hp, ← SetLike.mem_coe,
      Subgroup.coe_mul_of_left_le_normalizer_right _ _ hSQ] at hxC
    obtain ⟨a, ha, b, hb, rfl⟩ := hxC
    have haM : a ∈ d.M := by
      have : a = (a * b) * b⁻¹ := by group
      rw [this]
      exact d.M.mul_mem hxM (d.M.inv_mem (hQM hb))
    have haT : a ∈ c.T := by
      rw [← d.S_inf_eq_T hp hRQ hR]
      exact ⟨ha, haM⟩
    exact Subgroup.mul_mem _ (Subgroup.mem_sup_left haT) (Subgroup.mem_sup_right hb)
  · refine sup_le (le_inf ?_ hTM) (le_inf ((c.toSetup.Q_le_F hp).trans h.le_centralizer) hQM)
    exact (c.le_S).trans (h.sylow_le_centralizer c.S c.t_mem_S)

theorem T_sup_Q_le_centralizer
    (hp : h.p ≠ 2) {x y : G} (hx : x ∈ c.T ⊔ c.Q)
    (hy : y ∈ c.T ⊔ c.Q) : x * y = y * x := by
  have hTab := c.four.isMulCommutative
  have hQab : IsMulCommutative c.Q := by
    have := c.toSetup.isCyclic_Q hp
    exact ⟨⟨fun a b => (IsCyclic.commGroup (α := c.Q)).mul_comm a b⟩⟩
  have hTC : c.T ≤ Subgroup.centralizer (c.T : Set G) := fun x hx =>
    Subgroup.mem_centralizer_iff.mpr fun y hy =>
      congrArg Subtype.val (hTab.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
  have hQC : c.Q ≤ Subgroup.centralizer (c.Q : Set G) := fun x hx =>
    Subgroup.mem_centralizer_iff.mpr fun y hy =>
      congrArg Subtype.val (hQab.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
  have h1 : c.T ⊔ c.Q ≤ Subgroup.centralizer (c.T : Set G) ⊓
      Subgroup.centralizer (c.Q : Set G) :=
    sup_le (le_inf hTC c.toSetup.T_le_centralizer_Q)
      (le_inf c.toSetup.Q_le_centralizer_T hQC)
  have hx' := h1 hx
  have h2 : c.T ⊔ c.Q ≤ Subgroup.centralizer ({x} : Set G) :=
    sup_le (fun z hz => CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
        ((Subgroup.mem_centralizer_iff.mp hx'.1) z hz))
      (fun z hz => CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
        ((Subgroup.mem_centralizer_iff.mp hx'.2) z hz))
  exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h2 hy)).symm

end IndexTwo

end CFSG.Walter.JT
