/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Prop31.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterBasis
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterDecomposition
public import CFSG.CharacterTheory.TwoRankLowerBound.CharacterExpansion
public import CFSG.CharacterTheory.TwoRankLowerBound.FiniteCharacters
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.W1Basic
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
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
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
public import Mathlib.RingTheory.Ideal.NatInt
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Walter.W67

namespace Prop31

variable {X : Type*} [Group X]

theorem inv_eq_self {x : X} (hx : x * x = 1) : x⁻¹ = x := inv_eq_of_mul_eq_one_right hx

theorem conj_mul_eq_inv {a b : X} (ha : a * a = 1) (hb : b * b = 1) :
    a * (a * b) * a⁻¹ = (a * b)⁻¹ := by
  rw [inv_eq_self ha, mul_inv_rev, inv_eq_self ha, inv_eq_self hb, ← mul_assoc, ha, one_mul]

theorem conj_mul_eq_inv' {a b : X} (ha : a * a = 1) (hb : b * b = 1) :
    b * (a * b) * b⁻¹ = (a * b)⁻¹ := by
  rw [inv_eq_self hb, mul_inv_rev, inv_eq_self ha, inv_eq_self hb]
  calc b * (a * b) * b = b * a * (b * b) := by group
    _ = b * a := by rw [hb, mul_one]

theorem pow_conj_eq_or {w x : X} (hw : w * x * w⁻¹ = x⁻¹) (m : ℕ) :
    w ^ m * x * (w ^ m)⁻¹ = x ∨ w ^ m * x * (w ^ m)⁻¹ = x⁻¹ := by
  induction m with
  | zero => left; simp
  | succ m ih =>
    have hw' : w * x⁻¹ * w⁻¹ = x := by
      have := congrArg (·⁻¹) hw
      simpa [mul_assoc] using this
    rw [pow_succ', mul_inv_rev]
    rcases ih with h | h
    · right
      calc w * w ^ m * x * ((w ^ m)⁻¹ * w⁻¹) = w * (w ^ m * x * (w ^ m)⁻¹) * w⁻¹ := by group
        _ = x⁻¹ := by rw [h, hw]
    · left
      calc w * w ^ m * x * ((w ^ m)⁻¹ * w⁻¹) = w * (w ^ m * x * (w ^ m)⁻¹) * w⁻¹ := by group
        _ = x := by rw [h, hw']

theorem even_central {a b : X} (ha : a * a = 1) (hb : b * b = 1) {k : ℕ}
    (hk : orderOf (a * b) = 2 * k) (hk0 : 0 < k) :
    (a * b) ^ k ≠ 1 ∧ (a * b) ^ k * (a * b) ^ k = 1 ∧ a * (a * b) ^ k = (a * b) ^ k * a ∧
      b * (a * b) ^ k = (a * b) ^ k * b := by
  set w := a * b
  set K := w ^ k
  have hK2 : K * K = 1 := by rw [← pow_add, ← two_mul, ← hk, pow_orderOf_eq_one]
  have hKinv : K⁻¹ = K := inv_eq_self hK2
  have hK1 : K ≠ 1 := by
    intro h1
    have := orderOf_le_of_pow_eq_one hk0 h1
    omega
  have haK : a * K * a⁻¹ = K := by
    rw [show a * K * a⁻¹ = (a * w * a⁻¹) ^ k by rw [conj_pow], conj_mul_eq_inv ha hb, inv_pow,
      hKinv]
  have hbK : b * K * b⁻¹ = K := by
    rw [show b * K * b⁻¹ = (b * w * b⁻¹) ^ k by rw [conj_pow], conj_mul_eq_inv' ha hb, inv_pow,
      hKinv]
  refine ⟨hK1, hK2, ?_, ?_⟩
  · calc a * K = (a * K * a⁻¹) * a := by group
      _ = K * a := by rw [haK]
  · calc b * K = (b * K * b⁻¹) * b := by group
      _ = K * b := by rw [hbK]

theorem odd_conj {a b : X} (ha : a * a = 1) (hb : b * b = 1) {k : ℕ}
    (hk : orderOf (a * b) = 2 * k + 1) : (a * b) ^ k * a * ((a * b) ^ k)⁻¹ = b := by
  set w := a * b
  have haw : ∀ m : ℕ, a * w ^ m * a⁻¹ = (w ^ m)⁻¹ := by
    intro m
    rw [← conj_pow, conj_mul_eq_inv ha hb, inv_pow]
  have h1 : w ^ k * a * (w ^ k)⁻¹ = w ^ (2 * k) * a := by
    have := haw k
    calc w ^ k * a * (w ^ k)⁻¹ = w ^ k * (a * (w ^ k)⁻¹ * a⁻¹) * a := by group
      _ = w ^ k * (a * w ^ k * a⁻¹)⁻¹ * a := by group
      _ = w ^ k * w ^ k * a := by rw [this, inv_inv]
      _ = w ^ (2 * k) * a := by rw [← pow_add, two_mul]
  have h2 : w ^ (2 * k) = w⁻¹ := by
    rw [eq_inv_iff_mul_eq_one, ← pow_succ, ← hk, pow_orderOf_eq_one]
  rw [h1, h2]
  change (a * b)⁻¹ * a = b
  rw [mul_inv_rev, inv_eq_self ha, inv_eq_self hb, mul_assoc, ha, mul_one]

section Counting

variable {G₁ : Type*} [Group G₁] [Finite G₁]

@[reducible, expose] def conjOn (A : Subgroup G₁) : MulAction A G₁ where
  smul a x := a * x * (a : G₁)⁻¹
  one_smul x := by
    change ((1 : A) : G₁) * x * ((1 : A) : G₁)⁻¹ = x
    simp
  mul_smul a b x := by
    change ((a * b : A) : G₁) * x * ((a * b : A) : G₁)⁻¹ =
      (a : G₁) * ((b : G₁) * x * (b : G₁)⁻¹) * (a : G₁)⁻¹
    simp only [Subgroup.coe_mul]
    group

omit [Finite G₁] in
theorem card_conj_orbit (A : Subgroup G₁) (J : G₁) :
    Set.ncard {x : G₁ | ∃ a ∈ A, a * J * a⁻¹ = x} *
      Nat.card (A ⊓ Subgroup.centralizer ({J} : Set G₁) : Subgroup G₁) = Nat.card A := by
  let _ := conjOn A
  have horbit : MulAction.orbit A J = {x : G₁ | ∃ a ∈ A, a * J * a⁻¹ = x} := by
    ext x
    constructor
    · rintro ⟨a, rfl⟩
      exact ⟨a, a.2, rfl⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨⟨a, ha⟩, rfl⟩
  have hstab : MulAction.stabilizer A J = (Subgroup.centralizer ({J} : Set G₁)).subgroupOf A := by
    ext a
    rw [MulAction.mem_stabilizer_iff, Subgroup.mem_subgroupOf,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    change (a : G₁) * J * (a : G₁)⁻¹ = J ↔ _
    constructor
    · intro h
      calc (a : G₁) * J = ((a : G₁) * J * (a : G₁)⁻¹) * a := by group
        _ = J * a := by rw [h]
    · intro h
      rw [h, mul_inv_cancel_right]
  have h1 := (MulAction.stabilizer A J).card_mul_index
  rw [MulAction.index_stabilizer, horbit, hstab, ← Subgroup.inf_subgroupOf_right, inf_comm,
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_left).toEquiv] at h1
  rw [mul_comm]
  exact h1

theorem exists_conj_sylow (M : Subgroup G₁) (P Q : Sylow 2 G₁) (hP : (P : Subgroup G₁) ≤ M)
    (hQ : (Q : Subgroup G₁) ≤ M) :
    ∃ y ∈ M, (∀ x ∈ (P : Subgroup G₁), y * x * y⁻¹ ∈ (Q : Subgroup G₁)) ∧
      ∀ x ∈ (Q : Subgroup G₁), y⁻¹ * x * y ∈ (P : Subgroup G₁) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hsyl : ∀ R : Sylow 2 G₁, (R : Subgroup G₁) ≤ M → ∃ R' : Sylow 2 M,
      (R' : Subgroup M) = (R : Subgroup G₁).subgroupOf M := by
    intro R hR
    have h2 : IsPGroup 2 ((R : Subgroup G₁).subgroupOf M) :=
      R.isPGroup.of_equiv (Subgroup.subgroupOfEquivOfLe hR).symm
    have hidx : ¬ 2 ∣ ((R : Subgroup G₁).subgroupOf M).index := fun h =>
      R.not_dvd_index (h.trans (Subgroup.relIndex_dvd_index_of_le hR))
    exact ⟨h2.toSylow hidx, h2.toSylow_coe hidx⟩
  obtain ⟨P', hP'⟩ := hsyl P hP
  obtain ⟨Q', hQ'⟩ := hsyl Q hQ
  obtain ⟨y, hy⟩ := MulAction.exists_smul_eq M P' Q'
  refine ⟨y, y.2, fun x hx => ?_, fun x hx => ?_⟩
  · have hxP : (⟨x, hP hx⟩ : M) ∈ (P' : Subgroup M) := by
      rw [hP']
      exact hx
    have : (MulAut.conj y) • (⟨x, hP hx⟩ : M) ∈ ((y • P' : Sylow 2 M) : Subgroup M) := by
      rw [Sylow.coe_subgroup_smul]
      exact Subgroup.smul_mem_pointwise_smul _ _ _ hxP
    rw [hy, hQ', Subgroup.mem_subgroupOf] at this
    simpa [MulAut.smul_def, MulAut.conj_apply] using this
  · have hxQ : (⟨x, hQ hx⟩ : M) ∈ ((y • P' : Sylow 2 M) : Subgroup M) := by
      rw [hy, hQ']
      exact hx
    rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem, hP',
      Subgroup.mem_subgroupOf] at hxQ
    simpa [MulAut.smul_def, MulAut.conj_apply, MulAut.inv_def] using hxQ

end Counting

end Prop31

open Prop31 in
theorem prop_3_1 :
    ∀ {G₁ : Type} [Group G₁] [Finite G₁] (M : Subgroup G₁), M ≠ ⊤ →
      (∀ u ∈ M, orderOf u = 2 → Subgroup.centralizer ({u} : Set G₁) ≤ M) →
      (∃ P : Sylow 2 G₁, Subgroup.normalizer ((P : Subgroup G₁) : Set G₁) ≤ M) → ∀ (S : Sylow 2 G₁),
      (S : Subgroup G₁) ≤ M → ∀ {J : G₁}, orderOf J = 2 → J ∈ (S : Subgroup G₁) →
      (∀ s ∈ (S : Subgroup G₁), s * J = J * s) →
      ∃ D : Subgroup G₁, D ≤ M ∧ Odd (Nat.card D) ∧
        ∀ x ∈ M, ∃ d ∈ D, ∃ c ∈ M ⊓ Subgroup.centralizer ({J} : Set G₁), x = d * c := by
  intro G₁ _ _ M hM hcent hnorm S hSM J hJ hJS hJZ
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fintype G₁ := Fintype.ofFinite G₁
  set C := Subgroup.centralizer ({J} : Set G₁) with hCdef
  have hJM : J ∈ M := hSM hJS
  have hCM : C ≤ M := hcent J hJM hJ
  have hinv2 : ∀ {x : G₁}, orderOf x = 2 → x * x = 1 := fun hx => by
    rw [← pow_two, ← hx, pow_orderOf_eq_one]
  have hne1 : ∀ {x : G₁}, orderOf x = 2 → x ≠ 1 := fun hx h1 => by
    rw [h1, orderOf_one] at hx
    omega
  have hJJ : J * J = 1 := hinv2 hJ
  have hcent' : ∀ {u x : G₁}, u ∈ M → orderOf u = 2 → x * u = u * x → x ∈ M := by
    intro u x hu hu2 hxu
    exact hcent u hu hu2 (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hxu)
  have hNS : Subgroup.normalizer ((S : Subgroup G₁) : Set G₁) ≤ M := by
    obtain ⟨P, hPM⟩ := hnorm
    have hPM' : (P : Subgroup G₁) ≤ M := Subgroup.le_normalizer.trans hPM
    obtain ⟨y, hyM, hy1, hy2⟩ := exists_conj_sylow M P S hPM' hSM
    intro n hn
    have hyny : y⁻¹ * n * y ∈ Subgroup.normalizer ((P : Subgroup G₁) : Set G₁) := by
      refine JT.mem_normalizer_of_conj_mem fun x hx => ?_
      have h1 : n * (y * x * y⁻¹) * n⁻¹ ∈ (S : Subgroup G₁) :=
        (Subgroup.mem_normalizer_iff.mp hn _).mp (hy1 x hx)
      have := hy2 _ h1
      rwa [show y⁻¹ * (n * (y * x * y⁻¹) * n⁻¹) * y = y⁻¹ * n * y * x * (y⁻¹ * n * y)⁻¹ by
        group] at this
    have := hPM hyny
    have hn' : n = y * (y⁻¹ * n * y) * y⁻¹ := by group
    rw [hn']
    exact M.mul_mem (M.mul_mem hyM this) (M.inv_mem hyM)
  have hconjM : ∀ X : G₁, X * J * X⁻¹ ∈ M → X ∈ M := by
    intro X hX
    have hu2 : orderOf (X * J * X⁻¹) = 2 := by rw [orderOf_conj_mul, hJ]
    have hSX : ((X • S : Sylow 2 G₁) : Subgroup G₁) ≤ M := by
      intro z hz
      rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem] at hz
      have hz' : X⁻¹ * z * X ∈ (S : Subgroup G₁) := by
        simpa [MulAut.smul_def, MulAut.conj_apply, MulAut.inv_def] using hz
      refine hcent' hX hu2 ?_
      have hc := hJZ _ hz'
      calc z * (X * J * X⁻¹) = X * ((X⁻¹ * z * X) * J) * X⁻¹ := by group
        _ = X * (J * (X⁻¹ * z * X)) * X⁻¹ := by rw [hc]
        _ = X * J * X⁻¹ * z := by group
    obtain ⟨y, hyM, hy1, -⟩ := exists_conj_sylow M (X • S) S hSX hSM
    have hyX : y * X ∈ Subgroup.normalizer ((S : Subgroup G₁) : Set G₁) := by
      refine JT.mem_normalizer_of_conj_mem fun s hs => ?_
      have hXs : X * s * X⁻¹ ∈ ((X • S : Sylow 2 G₁) : Subgroup G₁) := by
        rw [Sylow.coe_subgroup_smul]
        have := Subgroup.smul_mem_pointwise_smul s (MulAut.conj X) (S : Subgroup G₁) hs
        simpa [MulAut.smul_def, MulAut.conj_apply] using this
      have := hy1 _ hXs
      rwa [show y * (X * s * X⁻¹) * y⁻¹ = y * X * s * (y * X)⁻¹ by group] at this
    have : X = y⁻¹ * (y * X) := by group
    rw [this]
    exact M.mul_mem (M.inv_mem hyM) (hNS hyX)
  set Cl : Set G₁ := {x | ∃ a ∈ (⊤ : Subgroup G₁), a * J * a⁻¹ = x} with hCl
  set ClM : Set G₁ := {x | ∃ a ∈ M, a * J * a⁻¹ = x} with hClM
  have hcardCl := card_conj_orbit (⊤ : Subgroup G₁) J
  have hcardClM := card_conj_orbit M J
  rw [top_inf_eq, Subgroup.card_top] at hcardCl
  rw [inf_eq_right.mpr hCM] at hcardClM
  have hClM_eq : ∀ x, x ∈ Cl ∧ x ∈ M ↔ x ∈ ClM := by
    intro x
    constructor
    · rintro ⟨⟨a, -, rfl⟩, hx⟩
      exact ⟨a, hconjM a hx, rfl⟩
    · rintro ⟨a, ha, rfl⟩
      exact ⟨⟨a, Subgroup.mem_top a, rfl⟩, M.mul_mem (M.mul_mem ha hJM) (M.inv_mem ha)⟩
  set Q := G₁ ⧸ M
  have : Fintype Q := Fintype.ofFinite Q
  set ClF : Finset G₁ := Cl.toFinset
  set fiber : Q → Finset G₁ := fun q => ClF.filter (fun x => (x : Q) = q)
  have hsum : ClF.card = ∑ q, (fiber q).card :=
    Finset.card_eq_sum_card_fiberwise (fun x _ => Finset.mem_univ _)
  set a := ClM.ncard with ha
  have hClF : ClF.card = Cl.ncard := (Set.ncard_eq_toFinset_card' Cl).symm
  have hfib1 : (fiber (1 : G₁)).card = a := by
    rw [ha, Set.ncard_eq_toFinset_card']
    congr 1
    ext x
    simp only [fiber, ClF, Finset.mem_filter, Set.mem_toFinset]
    rw [← hClM_eq x]
    constructor
    · rintro ⟨hx, hx1⟩
      refine ⟨hx, ?_⟩
      have := QuotientGroup.eq.mp hx1
      simpa using this
    · rintro ⟨hx, hxM⟩
      refine ⟨hx, QuotientGroup.eq.mpr ?_⟩
      simpa using hxM
  have hCpos : 0 < Nat.card C := Nat.card_pos
  have hnQ : Nat.card Q * Nat.card M = Nat.card G₁ := by
    rw [mul_comm]
    exact M.card_mul_index
  have hClQ : Cl.ncard = Fintype.card Q * a := by
    have h1 : Cl.ncard * Nat.card C = Fintype.card Q * a * Nat.card C := by
      rw [hcardCl, mul_assoc, hcardClM, Fintype.card_eq_nat_card, hnQ]
    exact Nat.eq_of_mul_eq_mul_right hCpos h1
  have hQ2 : 2 ≤ Fintype.card Q := by
    rw [Fintype.card_eq_nat_card]
    have h1 : Nat.card Q ≠ 1 := fun h1 => hM (Subgroup.index_eq_one.mp h1)
    have h0 : Nat.card Q ≠ 0 := by
      intro h0
      rw [h0, zero_mul] at hnQ
      exact Nat.card_pos.ne' hnQ.symm
    omega
  have ha1 : 1 ≤ a := by
    rw [ha, Nat.one_le_iff_ne_zero, Ne, Set.ncard_eq_zero (Set.toFinite _)]
    intro h0
    have : J ∈ ClM := ⟨1, M.one_mem, by group⟩
    rw [h0] at this
    exact this
  obtain ⟨q₁, hq₁, hq₁a⟩ : ∃ q₁ : Q, q₁ ≠ ((1 : G₁) : Q) ∧ a ≤ (fiber q₁).card := by
    by_contra hcon
    push Not at hcon
    have hle : ∑ q ∈ Finset.univ.erase ((1 : G₁) : Q), (fiber q).card ≤
        (Finset.univ.erase ((1 : G₁) : Q)).card • (a - 1) :=
      Finset.sum_le_card_nsmul _ _ _ fun q hq => by
        have := hcon q (Finset.ne_of_mem_erase hq)
        omega
    rw [← Finset.add_sum_erase _ _ (Finset.mem_univ ((1 : G₁) : Q))] at hsum
    rw [Finset.card_erase_of_mem (Finset.mem_univ _), Finset.card_univ, smul_eq_mul] at hle
    rw [hClF, hClQ, hfib1] at hsum
    obtain ⟨n, hn⟩ : ∃ n, Fintype.card Q = n + 2 := ⟨Fintype.card Q - 2, by omega⟩
    obtain ⟨b, hb⟩ : ∃ b, a = b + 1 := ⟨a - 1, by omega⟩
    rw [hn, hb] at hsum hle
    rw [show n + 2 - 1 = n + 1 by omega, show b + 1 - 1 = b by omega] at hle
    nlinarith
  set T := fiber q₁ with hTdef
  have hTmem : ∀ x ∈ T, x ∈ Cl ∧ (x : Q) = q₁ := by
    intro x hx
    simp only [hTdef, fiber, ClF, Finset.mem_filter, Set.mem_toFinset] at hx
    exact hx
  have hTnotM : ∀ x ∈ T, x ∉ M := by
    intro x hx hxM
    apply hq₁
    rw [← (hTmem x hx).2]
    exact QuotientGroup.eq.mpr (by simpa using hxM)
  have hT2 : ∀ x ∈ T, orderOf x = 2 := by
    intro x hx
    obtain ⟨⟨c, -, rfl⟩, -⟩ := hTmem x hx
    rw [orderOf_conj_mul, hJ]
  have hTsame : ∀ x ∈ T, ∀ y ∈ T, x⁻¹ * y ∈ M := by
    intro x hx y hy
    exact QuotientGroup.eq.mp ((hTmem x hx).2.trans (hTmem y hy).2.symm)
  have hTne : T.Nonempty := by
    rw [← Finset.card_pos]
    omega
  obtain ⟨T₁, hT₁⟩ := hTne
  have hT₁inv : T₁⁻¹ = T₁ := inv_eq_self (hinv2 (hT2 T₁ hT₁))
  set D := Subgroup.closure ((fun x => T₁ * x) '' (T : Set G₁)) with hDdef
  have hgenM : ∀ x ∈ T, T₁ * x ∈ M := fun x hx => by
    have := hTsame T₁ hT₁ x hx
    rwa [hT₁inv] at this
  have hDM : D ≤ M := by
    rw [hDdef, Subgroup.closure_le]
    rintro _ ⟨x, hx, rfl⟩
    exact hgenM x hx
  have hT₁N : ∀ d ∈ D, T₁ * d * T₁⁻¹ ∈ D := by
    intro d hd
    induction hd using Subgroup.closure_induction with
    | mem z hz =>
      obtain ⟨x, hx, rfl⟩ := hz
      have hxinv : x⁻¹ = x := inv_eq_self (hinv2 (hT2 x hx))
      have : T₁ * (T₁ * x) * T₁⁻¹ = (T₁ * x)⁻¹ := by
        rw [mul_inv_rev, hxinv, hT₁inv, ← mul_assoc, hinv2 (hT2 T₁ hT₁), one_mul]
      rw [this]
      exact D.inv_mem (Subgroup.subset_closure ⟨x, hx, rfl⟩)
    | one => simp
    | mul y z _ _ hy hz =>
      have : T₁ * (y * z) * T₁⁻¹ = (T₁ * y * T₁⁻¹) * (T₁ * z * T₁⁻¹) := by group
      rw [this]
      exact D.mul_mem hy hz
    | inv y _ hy =>
      have : T₁ * y⁻¹ * T₁⁻¹ = (T₁ * y * T₁⁻¹)⁻¹ := by group
      rw [this]
      exact D.inv_mem hy
  have hDodd : Odd (Nat.card D) := by
    set A := Subgroup.zpowers T₁
    have hA2 : IsPGroup 2 A := IsPGroup.of_card (n := 1) (by
      rw [Nat.card_zpowers, hT2 T₁ hT₁, pow_one])
    have hAN : A ≤ Subgroup.normalizer (D : Set G₁) := by
      rw [Subgroup.zpowers_le]
      exact JT.mem_normalizer_of_conj_mem hT₁N
    let := JT.conjAct A D hAN
    have hmod := hA2.card_modEq_card_fixedPoints D
    have hfix : Nat.card (MulAction.fixedPoints A D) =
        Nat.card (D ⊓ Subgroup.centralizer ({T₁} : Set G₁) : Subgroup G₁) := by
      refine Nat.card_congr
        { toFun := fun d => ⟨d.1, d.1.2, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
          invFun := fun z => ⟨⟨z, z.2.1⟩, fun g => ?_⟩
          left_inv := fun d => rfl
          right_inv := fun z => rfl }
      · have := congrArg Subtype.val (d.2 ⟨T₁, Subgroup.mem_zpowers T₁⟩)
        change T₁ * (d.1 : G₁) * T₁⁻¹ = d.1 at this
        calc (d.1 : G₁) * T₁ = (T₁ * (d.1 : G₁) * T₁⁻¹) * T₁ := by rw [this]
          _ = T₁ * d.1 := by group
      · obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp g.2
        apply Subtype.ext
        change (g : G₁) * z * (g : G₁)⁻¹ = z
        have hc : Commute T₁ (z : G₁) :=
          (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp z.2.2).symm
        rw [← hk, (hc.zpow_left k).eq, mul_inv_cancel_right]
    rw [Nat.odd_iff]
    by_contra h2
    have h2f : 2 ∣ Nat.card (D ⊓ Subgroup.centralizer ({T₁} : Set G₁) : Subgroup G₁) := by
      rw [← hfix]
      apply Nat.dvd_of_mod_eq_zero
      have hm : Nat.card D % 2 = Nat.card (MulAction.fixedPoints A D) % 2 := hmod
      omega
    obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card' 2 h2f
    have hu2 : orderOf (u : G₁) = 2 := by rw [Subgroup.orderOf_coe, hu]
    exact hTnotM T₁ hT₁ (hcent' (hDM u.2.1) hu2
      (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp u.2.2).symm)
  have hodd : ∀ x ∈ T, ∃ k : ℕ, orderOf (J * x) = 2 * k + 1 := by
    intro x hx
    obtain ⟨k, hk⟩ | ⟨k, hk⟩ := Nat.even_or_odd (orderOf (J * x))
    · exfalso
      have hk0 : 0 < k := by
        have hpos := orderOf_pos (J * x)
        omega
      have hk' : orderOf (J * x) = 2 * k := by omega
      obtain ⟨hK1, hK2, hJK, hxK⟩ := even_central hJJ (hinv2 (hT2 x hx)) hk' hk0
      have hK2' : orderOf ((J * x) ^ k) = 2 := orderOf_eq_prime (by rw [pow_two]; exact hK2) hK1
      have hKM : (J * x) ^ k ∈ M := hCM (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hJK.symm)
      exact hTnotM x hx (hcent' hKM hK2' hxK)
    · exact ⟨k, hk⟩
  have hdist : ∀ x ∈ T, ∀ y ∈ T, x * y ∈ C → x = y := by
    intro x hx y hy hxy
    by_contra hne
    set X := x * y
    have hxx := hinv2 (hT2 x hx)
    have hyy := hinv2 (hT2 y hy)
    have hJX : J * X = X * J := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxy).symm
    have hxX : x * X * x⁻¹ = X⁻¹ := conj_mul_eq_inv hxx hyy
    obtain ⟨k, hk⟩ := hodd x hx
    set w := J * x
    have hwX : w * X * w⁻¹ = X⁻¹ := by
      calc w * X * w⁻¹ = J * (x * X * x⁻¹) * J⁻¹ := by simp only [w]; group
        _ = J * X⁻¹ * J⁻¹ := by rw [hxX]
        _ = X⁻¹ := by
          have : J * X⁻¹ = X⁻¹ * J := (Commute.inv_right (hJX : Commute J X)).eq
          rw [this, mul_inv_cancel_right]
    have hw'X : w⁻¹ * X * w⁻¹⁻¹ = X⁻¹ := by
      calc w⁻¹ * X * w⁻¹⁻¹ = (w⁻¹ * X⁻¹ * w)⁻¹ := by group
        _ = (w⁻¹ * (w * X * w⁻¹) * w)⁻¹ := by rw [hwX]
        _ = X⁻¹ := by group
    have hxconj : w ^ k * J * (w ^ k)⁻¹ = x := odd_conj hJJ hxx hk
    have hY := pow_conj_eq_or hw'X k
    have hJY : J * ((w⁻¹) ^ k * X * ((w⁻¹) ^ k)⁻¹) = ((w⁻¹) ^ k * X * ((w⁻¹) ^ k)⁻¹) * J := by
      rcases hY with hY | hY <;> rw [hY]
      · exact hJX
      · exact (Commute.inv_right (hJX : Commute J X)).eq
    have hxX' : x * X * x⁻¹ = X := by
      rw [← hxconj]
      have hwk : (w⁻¹) ^ k = (w ^ k)⁻¹ := inv_pow w k
      rw [hwk, inv_inv] at hJY
      calc w ^ k * J * (w ^ k)⁻¹ * X * (w ^ k * J * (w ^ k)⁻¹)⁻¹ =
          w ^ k * (J * ((w ^ k)⁻¹ * X * w ^ k)) * J⁻¹ * (w ^ k)⁻¹ := by group
        _ = w ^ k * (((w ^ k)⁻¹ * X * w ^ k) * J) * J⁻¹ * (w ^ k)⁻¹ := by rw [hJY]
        _ = X := by group
    have hX2 : X = X⁻¹ := hxX'.symm.trans hxX
    have hXM : X ∈ M := hCM hxy
    by_cases hX1 : X = 1
    · apply hne
      have : x * y = 1 := hX1
      rw [← inv_eq_self hyy]
      exact eq_inv_of_mul_eq_one_left this
    · have hXX : X * X = 1 := by
        calc X * X = X * X⁻¹ := by rw [← hX2]
          _ = 1 := mul_inv_cancel X
      have hXo : orderOf X = 2 := orderOf_eq_prime (by rw [pow_two]; exact hXX) hX1
      apply hTnotM x hx
      refine hcent' hXM hXo ?_
      calc x * X = (x * X * x⁻¹) * x := by group
        _ = X * x := by rw [hxX']
  refine ⟨D, hDM, hDodd, fun m hm => ?_⟩
  set CM := C.subgroupOf M
  have hCMcard : Nat.card CM = Nat.card C :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hCM).toEquiv
  have hidx : Nat.card (M ⧸ CM) = a := by
    have h1 := CM.card_mul_index
    rw [hCMcard, ← hcardClM, mul_comm] at h1
    exact Nat.eq_of_mul_eq_mul_right hCpos h1
  let φ : {x // x ∈ T} → M ⧸ CM := fun x =>
    QuotientGroup.mk (⟨T₁ * x, hgenM x x.2⟩ : M)
  have hφ : Function.Injective φ := by
    intro x y hxy
    have h1 := QuotientGroup.eq.mp hxy
    rw [Subgroup.mem_subgroupOf] at h1
    have h2 : (x : G₁) * y ∈ C := by
      have h3 : (((⟨T₁ * x, hgenM x x.2⟩ : M)⁻¹ * ⟨T₁ * y, hgenM y y.2⟩ : M) : G₁) =
          (x : G₁)⁻¹ * y := by
        simp only [Subgroup.coe_mul, Subgroup.coe_inv]
        group
      rw [h3, inv_eq_self (hinv2 (hT2 x x.2))] at h1
      exact h1
    exact Subtype.ext (hdist x x.2 y y.2 h2)
  have hbij : Function.Bijective φ := by
    refine hφ.bijective_of_nat_card_le ?_
    rw [hidx, Nat.card_eq_fintype_card, Fintype.card_coe]
    exact hq₁a
  obtain ⟨x, hx⟩ := hbij.2 (QuotientGroup.mk (⟨m, hm⟩ : M))
  have h1 := QuotientGroup.eq.mp hx
  rw [Subgroup.mem_subgroupOf] at h1
  refine ⟨T₁ * x, Subgroup.subset_closure ⟨x, x.2, rfl⟩, (T₁ * x)⁻¹ * m, ⟨?_, ?_⟩, by group⟩
  · exact M.mul_mem (M.inv_mem (hgenM x x.2)) hm
  · simpa using h1

end CFSG.Walter.W67
