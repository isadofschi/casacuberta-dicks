/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/W67/Section6/Core62A.lean`.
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
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.Open.MatrixModelCore
public import CFSG.Open.StatedDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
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
public import CFSG.Walter.Cited.HuppertPlane
public import CFSG.Walter.ReeOrder.JT.Defs
public import CFSG.Walter.ReeOrder.JT.Section2
public import CFSG.Walter.ReeOrder.Ward.Defs
public import CFSG.Walter.W67.Defs
public import CFSG.Walter.W67.Interface
public import CFSG.Walter.W67.Section6.Core61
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
public import Mathlib.Algebra.Group.Equiv.Finite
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
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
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
public import Mathlib.Analysis.Normed.Field.Instances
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
public import Mathlib.Data.Finsupp.Pointwise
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
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.RingHoms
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
public import Mathlib.RingTheory.Etale.Weakly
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
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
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
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public section

namespace CFSG.Walter.W67.Sec6

variable {G : Type} [Group G]

structure Hyp62 (r : ℕ) [Fact r.Prime] (J d x₀ y₀ : G) (P₀ P₁ M M₁ H₃ : Subgroup G) : Prop where
  r_ne_two : r ≠ 2
  perfect : commutator G = ⊤
  orderOf_J : orderOf J = 2
  P₀_cyc : IsCyclic P₀
  P₀_r : IsPGroup r P₀
  x₀_mem : x₀ ∈ P₀
  orderOf_x₀ : orderOf x₀ = r
  P₀_le : P₀ ≤ Subgroup.centralizer ({J} : Set G)
  normalizer_X : Subgroup.normalizer ((Subgroup.zpowers x₀ : Subgroup G) : Set G) = M
  M_le : M ≤ Subgroup.centralizer ({x₀} : Set G)
  P₁_cyc : IsCyclic P₁
  P₁_r : IsPGroup r P₁
  y₀_mem : y₀ ∈ P₁
  orderOf_y₀ : orderOf y₀ = r
  P₁_inv : ∀ y ∈ P₁, J * y * J⁻¹ = y⁻¹
  P₀_le_N : P₀ ≤ Subgroup.normalizer (P₁ : Set G)
  P₁_le_M : P₁ ≤ M
  P_card : Nat.card ↥(P₀ ⊔ P₁) = r ^ (Nat.card M).factorization r
  d_P₀ : d ∈ Subgroup.centralizer (P₀ : Set G)
  d_P₁ : d ∈ Subgroup.normalizer (P₁ : Set G)
  d_y₀ : d * y₀ * d⁻¹ ≠ y₀
  d_odd : Odd (orderOf d)
  M_pow : ∀ m ∈ M, m ^ Nat.card P₀ ∈ M₁
  P₀_M₁ : P₀ ⊓ M₁ = ⊥
  H_pow : ∀ h ∈ Subgroup.centralizer ({J} : Set G), h ^ Nat.card P₀ ∈ H₃
  P₀_H₃ : P₀ ⊓ H₃ = ⊥
  H_card : (Nat.card (Subgroup.centralizer ({J} : Set G))).factorization r =
    (Nat.card P₀).factorization r
  two_comm : ∀ T : Subgroup G, IsPGroup 2 T → ∀ a ∈ T, ∀ b ∈ T, a * b = b * a
  two_sq : ∀ T : Subgroup G, IsPGroup 2 T → ∀ a ∈ T, a * a = 1
  no_real : ∀ u x t : G, orderOf u = 2 → x ∈ Subgroup.centralizer ({u} : Set G) →
    t ∈ Subgroup.centralizer ({u} : Set G) → t * t = 1 → t * x * t⁻¹ = x⁻¹ →
    IsPGroup r (Subgroup.zpowers x) → x = 1
  CP : ∀ t ∈ Subgroup.centralizer ((P₀ ⊔ P₁ : Subgroup G) : Set G), t * t = 1 → t = 1

theorem eq_of_le_cyclic {A H K : Subgroup G} [Finite A] (hA : IsCyclic A) (hH : H ≤ A)
    (hK : K ≤ A) (hc : Nat.card H = Nat.card K) : H = K := by
  have : Finite H := Finite.of_injective (Subgroup.inclusion hH) (Subgroup.inclusion_injective hH)
  have : Finite K := Finite.of_injective (Subgroup.inclusion hK) (Subgroup.inclusion_injective hK)
  have h1 : H.subgroupOf A = K.subgroupOf A := by
    rw [IsCyclic.subgroup_eq_iff_card_eq, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hH).toEquiv,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe hK).toEquiv, hc]
  have h2 := Subgroup.subgroupOf_inj.mp h1
  rwa [inf_of_le_left hH, inf_of_le_left hK] at h2

abbrev Vsub (x₀ y₀ : G) : Subgroup G := Subgroup.zpowers x₀ ⊔ Subgroup.zpowers y₀

@[expose] def conjAut {S : Subgroup G} {g : G} (hg : g ∈ Subgroup.normalizer (S : Set G)) :
    MulAut S where
  toFun s := ⟨g * s * g⁻¹, (Subgroup.mem_normalizer_iff.mp hg s).mp s.2⟩
  invFun s := ⟨g⁻¹ * s * g, (Subgroup.mem_normalizer_iff.mp hg (g⁻¹ * s * g)).mpr (by
    simp [mul_assoc])⟩
  left_inv s := Subtype.ext (by simp [mul_assoc])
  right_inv s := Subtype.ext (by simp [mul_assoc])
  map_mul' s t := Subtype.ext (by simp [mul_assoc])

theorem conjAut_pow_apply {S : Subgroup G} {g : G} (hg : g ∈ Subgroup.normalizer (S : Set G))
    (n : ℕ) (s : S) : ((conjAut hg ^ n) s : G) = g ^ n * s * (g ^ n)⁻¹ := by
  induction n generalizing s with
  | zero => simp
  | succ n ih =>
    rw [pow_succ', MulAut.mul_apply]
    change g * ((conjAut hg ^ n) s : G) * g⁻¹ = _
    rw [ih, pow_succ']
    group

@[expose] def conjHom {N S : Subgroup G} (hN : N ≤ Subgroup.normalizer (S : Set G)) :
    N →* MulAut S where
  toFun n := conjAut (hN n.2)
  map_one' := MulEquiv.ext fun s => Subtype.ext (by simp [conjAut])
  map_mul' m n := MulEquiv.ext fun s => Subtype.ext (by simp [conjAut, mul_assoc])

theorem conjHom_apply {N S : Subgroup G} (hN : N ≤ Subgroup.normalizer (S : Set G)) (n : N)
    (s : S) : ((conjHom hN n s : S) : G) = n * s * (n : G)⁻¹ := rfl

section Finite

variable [Finite G]

theorem zpowers_eq_of_cyclic {A : Subgroup G} (hA : IsCyclic A) {a b : G} (ha : a ∈ A)
    (hb : b ∈ A) (hab : orderOf a = orderOf b) : Subgroup.zpowers a = Subgroup.zpowers b :=
  eq_of_le_cyclic hA (Subgroup.zpowers_le.mpr ha) (Subgroup.zpowers_le.mpr hb)
    (by rw [Nat.card_zpowers, Nat.card_zpowers, hab])

theorem mem_centralizer_of_pow {r : ℕ} [Fact r.Prime] {S : Subgroup G} (hS : Nat.card S = r)
    {g : G} (hg : g ∈ Subgroup.normalizer (S : Set G)) {k : ℕ} (hgk : g ^ r ^ k = 1) :
    g ∈ Subgroup.centralizer (S : Set G) := by
  have hσ : conjAut hg ^ r ^ k = 1 := by
    refine MulEquiv.ext fun s => Subtype.ext ?_
    rw [conjAut_pow_apply, hgk, one_mul, inv_one, mul_one]
    rfl
  have h1 := Huppert.eq_one_of_card_dvd hσ (by rw [hS])
  rw [Subgroup.mem_centralizer_iff]
  intro s hs
  have h2 := congrArg Subtype.val (DFunLike.congr_fun h1 ⟨s, hs⟩)
  change g * s * g⁻¹ = s at h2
  calc s * g = g * s * g⁻¹ * g := by rw [h2]
    _ = g * s := by group

end Finite

namespace Hyp62

variable {r : ℕ} [Fact r.Prime] {J d x₀ y₀ : G} {P₀ P₁ M M₁ H₃ : Subgroup G}
  (h : Hyp62 r J d x₀ y₀ P₀ P₁ M M₁ H₃)
include h


theorem J_mul_J : J * J = 1 := by rw [← pow_two, ← h.orderOf_J, pow_orderOf_eq_one]

theorem J_inv : J⁻¹ = J := inv_eq_of_mul_eq_one_right h.J_mul_J

theorem r_odd : Odd r := (Fact.out : r.Prime).odd_of_ne_two h.r_ne_two

theorem eq_one_of_sq {Q : Subgroup G} (hQ : IsPGroup r Q) {x : G} (hx : x ∈ Q)
    (hx2 : x * x = 1) : x = 1 := by
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp hQ) ⟨x, hx⟩
  rw [Subgroup.orderOf_mk] at hk
  have h1 : orderOf x ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two, hx2])
  have h2 : Odd (orderOf x) := by rw [hk]; exact h.r_odd.pow
  rcases (Nat.dvd_prime Nat.prime_two).mp h1 with h3 | h3
  · exact orderOf_eq_one_iff.mp h3
  · rw [h3] at h2
    exact absurd h2 (by decide)

theorem odd_orderOf {Q : Subgroup G} (hQ : IsPGroup r Q) {x : G} (hx : x ∈ Q) :
    Odd (orderOf x) := by
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp hQ) ⟨x, hx⟩
  rw [Subgroup.orderOf_mk] at hk
  rw [hk]
  exact h.r_odd.pow

theorem inf_eq_bot : P₀ ⊓ P₁ = ⊥ := by
  rw [eq_bot_iff]
  intro x hx
  obtain ⟨hx₀, hx₁⟩ := Subgroup.mem_inf.mp hx
  rw [Subgroup.mem_bot]
  have h1 := h.P₁_inv x hx₁
  have h2 : J * x * J⁻¹ = x := by
    rw [← (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h.P₀_le hx₀)), mul_inv_cancel_right]
  rw [h2] at h1
  refine h.eq_one_of_sq h.P₀_r hx₀ ?_
  calc x * x = x * x⁻¹ := by rw [← h1]
    _ = 1 := mul_inv_cancel x

theorem mem_P {x : G} : x ∈ P₀ ⊔ P₁ ↔ ∃ b ∈ P₁, ∃ a ∈ P₀, b * a = x := by
  rw [sup_comm]
  exact mem_sup_iff_of_le_normalizer h.P₀_le_N

theorem J_mem_normalizer_P₀ : J ∈ Subgroup.normalizer (P₀ : Set G) :=
  Subgroup.centralizer_le_normalizer _ (Subgroup.mem_centralizer_iff.mpr fun _ ha =>
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h.P₀_le ha)))

theorem d_mem_normalizer : d ∈ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) :=
  mem_normalizer_sup (Subgroup.centralizer_le_normalizer _ h.d_P₀) h.d_P₁

theorem P₀_comm : ∀ a ∈ P₀, ∀ b ∈ P₀, a * b = b * a := comm_of_isCyclic h.P₀_cyc

theorem P₁_comm : ∀ a ∈ P₁, ∀ b ∈ P₁, a * b = b * a := comm_of_isCyclic h.P₁_cyc

theorem x₀_mem_center : x₀ ∈ Subgroup.centralizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) := by
  rw [Subgroup.mem_centralizer_iff]
  intro p hp
  obtain ⟨b, hb, a, ha, rfl⟩ := h.mem_P.mp hp
  have hbx : b * x₀ = x₀ * b :=
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h.M_le (h.P₁_le_M hb)))
  have hax : a * x₀ = x₀ * a := h.P₀_comm a ha x₀ h.x₀_mem
  calc b * a * x₀ = b * (a * x₀) := by group
    _ = b * (x₀ * a) := by rw [hax]
    _ = (b * x₀) * a := by group
    _ = (x₀ * b) * a := by rw [hbx]
    _ = x₀ * (b * a) := by group

theorem x₀_mem_P : x₀ ∈ P₀ ⊔ P₁ := Subgroup.mem_sup_left h.x₀_mem

theorem y₀_mem_P : y₀ ∈ P₀ ⊔ P₁ := Subgroup.mem_sup_right h.y₀_mem

theorem V_le_P : Vsub x₀ y₀ ≤ P₀ ⊔ P₁ :=
  sup_le (Subgroup.zpowers_le.mpr h.x₀_mem_P) (Subgroup.zpowers_le.mpr h.y₀_mem_P)

theorem X_inf_Y : Subgroup.zpowers x₀ ⊓ Subgroup.zpowers y₀ = ⊥ :=
  eq_bot_iff.mpr ((inf_le_inf (Subgroup.zpowers_le.mpr h.x₀_mem)
    (Subgroup.zpowers_le.mpr h.y₀_mem)).trans h.inf_eq_bot.le)

variable [Finite G]

theorem card_P : Nat.card ↥(P₀ ⊔ P₁) = Nat.card P₀ * Nat.card P₁ := by
  rw [sup_comm, card_sup_of_inf_eq_bot h.P₀_le_N (by rw [inf_comm]; exact h.inf_eq_bot),
    mul_comm]

theorem isPGroup_P : IsPGroup r ↥(P₀ ⊔ P₁) := by
  obtain ⟨a, ha⟩ := h.P₀_r.exists_card_eq
  obtain ⟨b, hb⟩ := h.P₁_r.exists_card_eq
  exact IsPGroup.of_card (n := a + b) (by rw [h.card_P, ha, hb, pow_add])

theorem J_mem_normalizer_P₁ : J ∈ Subgroup.normalizer (P₁ : Set G) := by
  apply JT.mem_normalizer_of_conj_mem
  intro y hy
  rw [h.P₁_inv y hy]
  exact P₁.inv_mem hy

theorem J_mem_normalizer : J ∈ Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) :=
  mem_normalizer_sup h.J_mem_normalizer_P₀ h.J_mem_normalizer_P₁

theorem y₀_comm_P₀ {a : G} (ha : a ∈ P₀) : a * y₀ = y₀ * a := by
  have hz : Subgroup.zpowers (a * y₀ * a⁻¹) = Subgroup.zpowers y₀ := by
    have h1 : a * y₀ * a⁻¹ ∈ P₁ :=
      (Subgroup.mem_normalizer_iff.mp (h.P₀_le_N ha) y₀).mp h.y₀_mem
    exact zpowers_eq_of_cyclic h.P₁_cyc h1 h.y₀_mem (orderOf_conj_mul a y₀)
  have hN : a ∈ Subgroup.normalizer ((Subgroup.zpowers y₀ : Subgroup G) : Set G) := by
    apply JT.mem_normalizer_of_conj_mem
    intro y hy
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
    rw [← conj_zpow, ← hz]
    exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) k
  obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp h.P₀_r) ⟨a, ha⟩
  rw [Subgroup.orderOf_mk] at hk
  have hak : a ^ r ^ k = 1 := by rw [← hk, pow_orderOf_eq_one]
  have := mem_centralizer_of_pow (S := Subgroup.zpowers y₀)
    (by rw [Nat.card_zpowers, h.orderOf_y₀]) hN hak
  exact (Subgroup.mem_centralizer_iff.mp this y₀ (Subgroup.mem_zpowers y₀)).symm

theorem y₀_mem_center : y₀ ∈ Subgroup.centralizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) := by
  rw [Subgroup.mem_centralizer_iff]
  intro p hp
  obtain ⟨b, hb, a, ha, rfl⟩ := h.mem_P.mp hp
  have hby : b * y₀ = y₀ * b := h.P₁_comm b hb y₀ h.y₀_mem
  have hay := h.y₀_comm_P₀ ha
  calc b * a * y₀ = b * (a * y₀) := by group
    _ = b * (y₀ * a) := by rw [hay]
    _ = (b * y₀) * a := by group
    _ = (y₀ * b) * a := by rw [hby]
    _ = y₀ * (b * a) := by group

theorem x₀_comm_y₀ : x₀ * y₀ = y₀ * x₀ :=
  Subgroup.mem_centralizer_iff.mp h.y₀_mem_center x₀ h.x₀_mem_P

theorem V_le_center : Vsub x₀ y₀ ≤ Subgroup.centralizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) :=
  sup_le (Subgroup.zpowers_le.mpr h.x₀_mem_center) (Subgroup.zpowers_le.mpr h.y₀_mem_center)

theorem V_comm : ∀ a ∈ Vsub x₀ y₀, ∀ b ∈ Vsub x₀ y₀, a * b = b * a := fun a ha _ hb =>
  (Subgroup.mem_centralizer_iff.mp (h.V_le_center hb) a (h.V_le_P ha))

theorem Y_le_normalizer_X : Subgroup.zpowers y₀ ≤
    Subgroup.normalizer ((Subgroup.zpowers x₀ : Subgroup G) : Set G) := by
  rw [Subgroup.zpowers_le]
  apply Subgroup.centralizer_le_normalizer
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  obtain ⟨n, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
  exact (Commute.zpow_left h.x₀_comm_y₀ n).eq

theorem card_V : Nat.card (Vsub x₀ y₀) = r ^ 2 := by
  rw [Vsub, card_sup_of_inf_eq_bot h.Y_le_normalizer_X h.X_inf_Y, Nat.card_zpowers,
    Nat.card_zpowers, h.orderOf_x₀, h.orderOf_y₀, sq]

theorem mem_V_iff {v : G} : v ∈ Vsub x₀ y₀ ↔
    ∃ a ∈ Subgroup.zpowers x₀, ∃ b ∈ Subgroup.zpowers y₀, a * b = v :=
  mem_sup_iff_of_le_normalizer h.Y_le_normalizer_X

theorem V_pow {v : G} (hv : v ∈ Vsub x₀ y₀) : v ^ r = 1 := by
  obtain ⟨a, ha, b, hb, rfl⟩ := h.mem_V_iff.mp hv
  have hab : Commute a b := h.V_comm a (Subgroup.mem_sup_left ha) b (Subgroup.mem_sup_right hb)
  have key : ∀ (z : G) (n : ℤ), z ^ r = 1 → (z ^ n) ^ r = 1 := fun z n hz => by
    rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, hz, one_zpow]
  have hx : x₀ ^ r = 1 := by rw [← h.orderOf_x₀, pow_orderOf_eq_one]
  have hy : y₀ ^ r = 1 := by rw [← h.orderOf_y₀, pow_orderOf_eq_one]
  obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp ha
  obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hb
  rw [hab.mul_pow, key x₀ i hx, key y₀ j hy, one_mul]

theorem plane : Huppert.Plane r (Vsub x₀ y₀) where
  comm a b := Subtype.ext (h.V_comm a a.2 b b.2)
  pow v := Subtype.ext (by rw [Subgroup.coe_pow, h.V_pow v.2]; rfl)
  card := h.card_V

theorem mem_X_of_pow {a : G} (ha : a ∈ P₀) (har : a ^ r = 1) : a ∈ Subgroup.zpowers x₀ := by
  rcases (Nat.dvd_prime (Fact.out : r.Prime)).mp (orderOf_dvd_of_pow_eq_one har) with h1 | h1
  · rw [orderOf_eq_one_iff.mp h1]
    exact Subgroup.one_mem _
  · rw [zpowers_eq_of_cyclic h.P₀_cyc h.x₀_mem ha (by rw [h1, h.orderOf_x₀])]
    exact Subgroup.mem_zpowers a

theorem mem_Y_of_pow {b : G} (hb : b ∈ P₁) (hbr : b ^ r = 1) : b ∈ Subgroup.zpowers y₀ := by
  rcases (Nat.dvd_prime (Fact.out : r.Prime)).mp (orderOf_dvd_of_pow_eq_one hbr) with h1 | h1
  · rw [orderOf_eq_one_iff.mp h1]
    exact Subgroup.one_mem _
  · rw [zpowers_eq_of_cyclic h.P₁_cyc h.y₀_mem hb (by rw [h1, h.orderOf_y₀])]
    exact Subgroup.mem_zpowers b

theorem mem_V_of {z : G} (hzP : z ∈ P₀ ⊔ P₁)
    (hzC : z ∈ Subgroup.centralizer ((P₀ ⊔ P₁ : Subgroup G) : Set G)) (hzr : z ^ r = 1) :
    z ∈ Vsub x₀ y₀ := by
  obtain ⟨b, hb, a, ha, rfl⟩ := h.mem_P.mp hzP
  have haC : ∀ y ∈ P₁, a * y = y * a := by
    intro y hy
    have h1 := Subgroup.mem_centralizer_iff.mp hzC y (Subgroup.mem_sup_right hy)
    have h2 := h.P₁_comm b hb y hy
    calc a * y = b⁻¹ * (b * a * y) := by group
      _ = b⁻¹ * (y * (b * a)) := by rw [h1]
      _ = b⁻¹ * ((y * b) * a) := by group
      _ = b⁻¹ * ((b * y) * a) := by rw [h2]
      _ = y * a := by group
  have hab : Commute a b := (haC b hb)
  have h1 : (b * a) ^ r = b ^ r * a ^ r := hab.symm.mul_pow r
  rw [h1] at hzr
  have hbr : b ^ r ∈ P₀ ⊓ P₁ := by
    refine Subgroup.mem_inf.mpr ⟨?_, P₁.pow_mem hb r⟩
    have : b ^ r = (a ^ r)⁻¹ := eq_inv_of_mul_eq_one_left hzr
    rw [this]
    exact P₀.inv_mem (P₀.pow_mem ha r)
  rw [h.inf_eq_bot, Subgroup.mem_bot] at hbr
  rw [hbr, one_mul] at hzr
  have hbY := h.mem_Y_of_pow hb hbr
  have haX := h.mem_X_of_pow ha hzr
  have : b * a = a * b := hab.eq.symm
  rw [this]
  exact h.mem_V_iff.mpr ⟨a, haX, b, hbY, rfl⟩

theorem normalizer_le : Subgroup.normalizer ((P₀ ⊔ P₁ : Subgroup G) : Set G) ≤
    Subgroup.normalizer ((Vsub x₀ y₀ : Subgroup G) : Set G) := by
  intro n hn
  apply JT.mem_normalizer_of_conj_mem
  intro v hv
  refine h.mem_V_of ((Subgroup.mem_normalizer_iff.mp hn v).mp (h.V_le_P hv)) ?_ ?_
  · rw [Subgroup.mem_centralizer_iff]
    intro p hp
    have hp' : n⁻¹ * p * n ∈ P₀ ⊔ P₁ :=
      (Subgroup.mem_normalizer_iff.mp hn (n⁻¹ * p * n)).mpr (by simpa [mul_assoc] using hp)
    have h1 := Subgroup.mem_centralizer_iff.mp (h.V_le_center hv) _ hp'
    calc p * (n * v * n⁻¹) = n * (n⁻¹ * p * n * v) * n⁻¹ := by group
      _ = n * (v * (n⁻¹ * p * n)) * n⁻¹ := by rw [h1]
      _ = n * v * n⁻¹ * p := by group
  · rw [conj_pow, h.V_pow hv]
    group

theorem inf_centralizer_eq {S : Subgroup G} (hS : IsPGroup r S) (hPS : P₀ ⊔ P₁ ≤ S) :
    S ⊓ Subgroup.centralizer ({x₀} : Set G) = P₀ ⊔ P₁ := by
  have hle : P₀ ⊔ P₁ ≤ S ⊓ Subgroup.centralizer ({x₀} : Set G) := by
    refine le_inf hPS fun p hp => ?_
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact Subgroup.mem_centralizer_iff.mp h.x₀_mem_center p hp
  refine (Subgroup.eq_of_le_of_card_ge hle ?_).symm
  have hM : S ⊓ Subgroup.centralizer ({x₀} : Set G) ≤ M := by
    rw [← h.normalizer_X]
    intro y hy
    have hy' : y ∈ Subgroup.centralizer ({x₀} : Set G) := (Subgroup.mem_inf.mp hy).2
    apply JT.mem_normalizer_of_conj_mem
    intro z hz
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
    rw [← conj_zpow, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy', mul_inv_cancel_right]
    exact Subgroup.zpow_mem _ (Subgroup.mem_zpowers _) k
  obtain ⟨k, hk⟩ := (hS.to_le (inf_le_left : S ⊓ Subgroup.centralizer ({x₀} : Set G) ≤ S)
    ).exists_card_eq
  have h1 : r ^ k ∣ Nat.card M := hk ▸ Subgroup.card_dvd_of_le hM
  have h2 := (Nat.Prime.pow_dvd_iff_le_factorization Fact.out Nat.card_pos.ne').mp h1
  rw [hk, h.P_card]
  exact Nat.pow_le_pow_right (Fact.out : r.Prime).pos h2

end Hyp62

end CFSG.Walter.W67.Sec6
