/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section11Lemma115Disjointness.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_2_d
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.ConjugateAction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.II1Section4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Lemma83
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma101
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma104
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Proposition102Final
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Proposition102Fitting
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma114Models
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma115Centralizer
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma115Core
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma115Fixed
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma115FixedSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma115Subgroup
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingFusion
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingIntersections
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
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
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.MinimalAxioms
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
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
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
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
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
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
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
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Section 11, Lemma 11.5: the `r'`-core of `V`

This module isolates the solvable-group step used in part (c).  In a finite
solvable group, an `r`-group Fitting subgroup forces the `r'`-core to vanish.
Proposition 10.2 supplies exactly that Fitting hypothesis for the selected
subgroup `V`, while odd-order solvability supplies the solvability instance.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise

universe u

/-- In a finite solvable group, an `r`-group Fitting subgroup forces the
`r'`-core to be trivial. -/
public theorem lemma115_pPrimeCore_eq_bot_of_solvable_fitting_isPGroup
    {G : Type u} [Group G] [Finite G]
    {p : ℕ} (hp : p.Prime)
    (hsolv : Group.IsSolvable G)
    (hFp : IsPGroup p (fittingSubgroup G)) :
    pPrimeCore p G = ⊥ := by
  let : Fact p.Prime := ⟨hp⟩
  let : Group.IsSolvable G := hsolv
  rw [pPrimeCore_eq_bot_iff]
  intro K hKnorm hKcop
  by_contra hKne
  have hfitK_ne_bot : fittingSubgroup K ≠ ⊥ := by
    intro hfitK
    have hcardK : Nat.card K = 1 :=
      (fitting_eq_bot_iff_card_eq_one_of_solvable K).mp hfitK
    exact hKne ((Subgroup.card_eq_one (H := K)).1 hcardK)
  let L : Subgroup G := (fittingSubgroup K).map K.subtype
  have hL_ne_bot : L ≠ ⊥ := by
    intro hLbot
    exact hfitK_ne_bot
      (Subgroup.map_injective K.subtype_injective (by simpa [L] using hLbot))
  have hL_normal : L.Normal := by
    let : K.Normal := hKnorm
    let : (fittingSubgroup K).Characteristic :=
      fittingSubgroup_characteristic
    change ((fittingSubgroup K).map K.subtype).Normal
    infer_instance
  have hL_nilpotent : Group.IsNilpotent L := by
    have : Group.IsNilpotent (fittingSubgroup K) := by infer_instance
    let e : fittingSubgroup K ≃* L :=
      Subgroup.equivMapOfInjective
        (f := K.subtype) (fittingSubgroup K) K.subtype_injective
    exact Group.nilpotent_of_mulEquiv (G := fittingSubgroup K) (G' := L) e
  have hL_le_fitting : L ≤ fittingSubgroup G :=
    proposition102_normal_nilpotent_le_fitting hL_normal hL_nilpotent
  have hL_p : IsPGroup p L := by
    let Lsub : Subgroup (fittingSubgroup G) :=
      L.subgroupOf (fittingSubgroup G)
    have hLsub_p : IsPGroup p Lsub := hFp.to_subgroup Lsub
    have e : Lsub ≃* L :=
      Subgroup.subgroupOfEquivOfLe
        (H := L) (K := fittingSubgroup G) hL_le_fitting
    exact hLsub_p.of_equiv e
  have hLcop : Nat.Coprime p (Nat.card L) := by
    have hL_dvd_fitK : Nat.card L ∣ Nat.card (fittingSubgroup K) := by
      simpa [L] using
        Subgroup.card_map_dvd (H := fittingSubgroup K) K.subtype
    have hfitK_dvd_K : Nat.card (fittingSubgroup K) ∣ Nat.card K :=
      Subgroup.card_subgroup_dvd_card (fittingSubgroup K)
    exact Nat.Coprime.of_dvd_right
      (hL_dvd_fitK.trans hfitK_dvd_K) hKcop
  rcases hL_p.exists_card_eq with ⟨n, hn⟩
  by_cases hn0 : n = 0
  · exact hL_ne_bot
      ((Subgroup.card_eq_one (H := L)).1 (by simp [hn, hn0]))
  · have hpdvd : p ∣ Nat.card L := by
      rw [hn]
      exact dvd_pow_self p hn0
    exact (hp.coprime_iff_not_dvd.mp hLcop) hpdvd

/-- Proposition 10.2's Fitting `r`-group conclusion gives
`O_{r'}(V)=1`. -/
public theorem lemma115_pPrimeCore_V_eq_bot
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M) (htM : t ∉ M)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (h102 : Proposition102Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t)) t d) :
    pPrimeCore h102.exponent.r
      (peterfalviV (M ⊓ rightConjugate M t) t) = ⊥ := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  let V : Subgroup X := peterfalviV D t
  have hDodd : Odd (Nat.card D) := by
    simpa [D] using hM.inf_rightConjugate_card_odd htM
  have hVleD : V ≤ D := by
    simp [V, peterfalviV]
  have hVodd : Odd (Nat.card V) :=
    hDodd.of_dvd_nat (Subgroup.card_dvd_of_le hVleD)
  have hFambient : IsPGroup h102.exponent.r (fittingSubgroupOf V) := by
    rw [h102.fitting_eq_derived_inf]
    simpa [D, V] using h102.derived_inf_isPGroup
  let : Fact h102.exponent.r.Prime := ⟨h102.exponent.r_prime⟩
  have hFinternal : IsPGroup h102.exponent.r (fittingSubgroup V) := by
    let e : fittingSubgroup V ≃* fittingSubgroupOf V :=
      Subgroup.equivMapOfInjective (f := V.subtype)
        (fittingSubgroup V) V.subtype_injective
    exact hFambient.of_equiv e.symm
  exact lemma115_pPrimeCore_eq_bot_of_solvable_fitting_isPGroup
    h102.exponent.r_prime (odd_order_theorem V hVodd) hFinternal

/-- Proposition 10.2's Hall subgroup contains an ambient Sylow
`r`-subgroup lying in the selected two-point stabilizer `D`. -/
public theorem lemma115_ambient_sylow_r_le_D
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (h102 : Proposition102Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t)) t d) :
    ∃ R : Sylow h102.exponent.r X,
      (R : Subgroup X) ≤ M ⊓ rightConjugate M t := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  let E : Subgroup X := W ⊓ D
  let H : Subgroup X := (derivedSubgroup E).map E.subtype
  let r : Nat.Primes := ⟨h102.exponent.r, h102.exponent.r_prime⟩
  let : Fact h102.exponent.r.Prime := ⟨h102.exponent.r_prime⟩
  have hHleD : H ≤ D :=
    (Subgroup.map_subtype_le (derivedSubgroup E)).trans inf_le_right
  have hrH : h102.exponent.r ∣ Nat.card H := by
    simpa [H, E, D] using h102.exponent.r_dvd_derived_card
  have hHall : IsHallSubgroup (subgroupPrimeSet H) H := by
    simpa [H, E, D] using h102.derived_hall
  have hrPi : r ∈ subgroupPrimeSet H := by
    change (r : ℕ) ∣ Nat.card H
    exact hrH
  let S : Sylow h102.exponent.r H := Sylow.nonempty.some
  let P : Subgroup X := (S : Subgroup H).map H.subtype
  have hPp : IsPGroup h102.exponent.r P :=
    S.isPGroup.map H.subtype
  have hnotHindex : ¬ h102.exponent.r ∣ H.index := by
    intro hdiv
    exact (hHall.p_in_pi_of_p_dvd_index r hdiv) hrPi
  have hnotPindex : ¬ h102.exponent.r ∣ P.index := by
    have hidx : P.index = (S : Subgroup H).index * H.index := by
      simpa [P] using
        Subgroup.index_map_subtype (H := H) (K := (S : Subgroup H))
    rw [hidx]
    exact h102.exponent.r_prime.not_dvd_mul S.not_dvd_index hnotHindex
  let R : Sylow h102.exponent.r X := hPp.toSylow hnotPindex
  refine ⟨R, ?_⟩
  have hR : (R : Subgroup X) = P :=
    IsPGroup.toSylow_coe hPp hnotPindex
  rw [hR]
  exact (Subgroup.map_subtype_le (S : Subgroup H)).trans hHleD

/-- No element of the Lemma 11.5 anti-fixed set has order `r`.  Such an
element would lie in a conjugate of the ambient Sylow subgroup in `D` and
therefore fix a conjugate coset, contradicting part (b). -/
public theorem lemma115_B_no_order_r
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (h42 : II1Lemma42PrimeTransfer (X := X))
    (htwo : MulAction.IsMultiplyPretransitive X
      (conjugateCosetSpace M) 2)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (h102 : Proposition102Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t)) t d)
    (h114 : Lemma114Conclusion d83 d) :
    ∀ {x : X},
      x ∈ peterfalviKSet
        (Subgroup.centralizer ({t * d83.u} : Set X)) t →
      orderOf x ≠ h102.exponent.r := by
  intro x hxB hxorder
  have hxne : x ≠ 1 := by
    intro hxone
    have hone : orderOf x = 1 := orderOf_eq_one_iff.mpr hxone
    rw [hxorder] at hone
    exact h102.exponent.r_prime.ne_one hone
  have hfix := lemma115_B_nonidentity_fixedPoints_eq_empty
    hM ht htM d83 htwo h42 d h102 h114 hxB hxne
  obtain ⟨R, hRD⟩ := lemma115_ambient_sylow_r_le_D d h102
  let : Fact h102.exponent.r.Prime := ⟨h102.exponent.r_prime⟩
  have hxpg : IsPGroup h102.exponent.r (Subgroup.zpowers x) := by
    apply IsPGroup.of_card (n := 1)
    simp [Nat.card_zpowers, hxorder]
  obtain ⟨Q, hQ⟩ := hxpg.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq X Q R
  have hxQ : x ∈ (Q : Subgroup X) :=
    hQ (Subgroup.mem_zpowers x)
  have hxconjR : g * x * g⁻¹ ∈ (R : Subgroup X) := by
    rw [← hg, Sylow.coe_subgroup_smul]
    exact ⟨x, hxQ, rfl⟩
  have hxconjM : g * x * g⁻¹ ∈ M := (hRD hxconjR).1
  have hxright : x ∈ rightConjugate M g := by
    have h := rightConjugateElem_mem_rightConjugate (g := g) hxconjM
    simpa [rightConjugateElem, mul_assoc] using h
  have hxfix : x •
      (QuotientGroup.mk g⁻¹ : conjugateCosetSpace M) =
        QuotientGroup.mk g⁻¹ := by
    apply (fixed_coset_iff_mem_rightConjugate M g⁻¹ x).mpr
    simpa using hxright
  have hmem : (QuotientGroup.mk g⁻¹ : conjugateCosetSpace M) ∈
      fixedPointsOfSubgroup X (conjugateCosetSpace M)
        (Subgroup.zpowers x) :=
    mem_fixedPointsOfSubgroup_zpowers_iff.mpr hxfix
  rw [hfix] at hmem
  exact hmem

/-- The generated anti-fixed subgroup has order prime to `r`. -/
public theorem lemma115_closure_B_coprime_r
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (h42 : II1Lemma42PrimeTransfer (X := X))
    (htwo : MulAction.IsMultiplyPretransitive X
      (conjugateCosetSpace M) 2)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (h102 : Proposition102Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t)) t d)
    (h114 : Lemma114Conclusion d83 d) :
    Nat.Coprime h102.exponent.r
      (Nat.card (Subgroup.closure (peterfalviKSet
        (Subgroup.centralizer ({t * d83.u} : Set X)) t))) := by
  let C : Subgroup X := Subgroup.centralizer ({t * d83.u} : Set X)
  let K : Subgroup X := Subgroup.closure (peterfalviKSet C t)
  have hCodd : Odd (Nat.card C) := by
    simpa [C] using
      lemma115_centralizer_tu_odd hM ht htM d83 htwo h42 d h102 h114
  have hCnorm : t ∈ Subgroup.normalizer (C : Set X) := by
    simpa [C] using
      (lemma115_inverter_mem_normalizer_centralizer_singleton (X := X)
        ht (by
          have htt : t * t = 1 := by
            simpa [pow_two] using ht.sq_eq_one
          simp [rightConjugateElem, ht.inv_eq_self,
            d83.u_involution.inv_eq_self, ← mul_assoc, htt]))
  apply h102.exponent.r_prime.coprime_iff_not_dvd.mpr
  intro hdiv
  obtain ⟨x, hxB, hxorder⟩ :=
    lemma115_exists_prime_order_mem_peterfalviKSet_of_dvd_closure
      h42 ht hCodd hCnorm h102.exponent.r_prime
        (by simpa [K, C] using hdiv)
  exact lemma115_B_no_order_r hM ht htM d83 h42 htwo d h102 h114
    hxB hxorder

/-- The generated anti-fixed subgroup is disjoint from the fixed subgroup
`V`, because their intersection is a normal `r'`-subgroup of `V` and
`O_{r'}(V)=1`. -/
public theorem lemma115_closure_B_disjoint_V
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (h42 : II1Lemma42PrimeTransfer (X := X))
    (htwo : MulAction.IsMultiplyPretransitive X
      (conjugateCosetSpace M) 2)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (h102 : Proposition102Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t)) t d)
    (h114 : Lemma114Conclusion d83 d) :
    Disjoint
      (Subgroup.closure (peterfalviKSet
        (Subgroup.centralizer ({t * d83.u} : Set X)) t))
      (peterfalviV (M ⊓ rightConjugate M t) t) := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  let C : Subgroup X := Subgroup.centralizer ({t * d83.u} : Set X)
  let K : Subgroup X := Subgroup.closure (peterfalviKSet C t)
  let V : Subgroup X := peterfalviV D t
  have hVeq : peterfalviV C t = V := by
    simpa [C, D, V] using
      lemma115_peterfalviV_centralizer_tu_eq hM ht d83
  obtain ⟨_hleft, _hright, hKnorm, _hsup⟩ :=
    lemma115_centralizer_tu_decomposition
      hM ht htM d83 htwo h42 d h102 h114
  have hKcop : Nat.Coprime h102.exponent.r (Nat.card K) := by
    simpa [K, C] using
      lemma115_closure_B_coprime_r
        hM ht htM d83 h42 htwo d h102 h114
  have hVcore : pPrimeCore h102.exponent.r V = ⊥ := by
    simpa [D, V] using lemma115_pPrimeCore_V_eq_bot hM htM d h102
  have hKleC : K ≤ C := by
    rw [Subgroup.closure_le]
    intro x hx
    exact hx.1
  have hVleC : V ≤ C := by
    rw [← hVeq]
    exact inf_le_left
  let Kc : Subgroup C := K.subgroupOf C
  have hKcNorm : Kc.Normal := by
    simpa [Kc] using hKnorm
  let i : V →* C :=
    { toFun := fun x => ⟨(x : X), hVleC x.property⟩
      map_one' := by ext; simp
      map_mul' := by intro x y; ext; simp }
  let J : Subgroup V := Kc.comap i
  have hJnormal : J.Normal := hKcNorm.comap i
  have hJeq : J = K.subgroupOf V := by
    dsimp [J, Kc, i]
    ext x
    change (x : X) ∈ K ↔ (x : X) ∈ K
    rfl
  have hcardJ : Nat.card J = Nat.card (K ⊓ V : Subgroup X) := by
    rw [hJeq]
    calc
      Nat.card (K.subgroupOf V) =
          Nat.card ((K.subgroupOf V).map V.subtype) := by
            symm
            exact Subgroup.card_map_of_injective V.subtype_injective
      _ = Nat.card (K ⊓ V : Subgroup X) := by
        rw [Subgroup.subgroupOf_map_subtype]
  have hJcop : Nat.Coprime h102.exponent.r (Nat.card J) := by
    rw [hcardJ]
    exact Nat.Coprime.of_dvd_right
      (Subgroup.card_dvd_of_le inf_le_left) hKcop
  have hJbot : J = ⊥ := by
    apply (pPrimeCore_eq_bot_iff (G := V)
      (p := h102.exponent.r)).mp hVcore
    · exact hJnormal
    · exact hJcop
  apply (Subgroup.subgroupOf_eq_bot).mp
  rw [← hJeq]
  exact hJbot

/-- Part (c), before adding the normal-complement packaging: the anti-fixed
set is the carrier of its closure subgroup, is abelian and odd, and has
order coprime to the Fitting subgroup of `V`. -/
public theorem lemma115_B_subgroup_properties
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (h42 : II1Lemma42PrimeTransfer (X := X))
    (htwo : MulAction.IsMultiplyPretransitive X
      (conjugateCosetSpace M) 2)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (h102 : Proposition102Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t)) t d)
    (h114 : Lemma114Conclusion d83 d) :
    let C : Subgroup X := Subgroup.centralizer ({t * d83.u} : Set X)
    let B : Subgroup X := Subgroup.closure (peterfalviKSet C t)
    let V : Subgroup X := peterfalviV (M ⊓ rightConjugate M t) t
    (B : Set X) = peterfalviKSet C t ∧
      IsMulCommutative B ∧ Odd (Nat.card B) ∧
      Nat.Coprime (Nat.card B)
        (Nat.card (fittingSubgroupOf V)) := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  let C : Subgroup X := Subgroup.centralizer ({t * d83.u} : Set X)
  let B : Subgroup X := Subgroup.closure (peterfalviKSet C t)
  let V : Subgroup X := peterfalviV D t
  have hCodd : Odd (Nat.card C) := by
    simpa [C] using
      lemma115_centralizer_tu_odd hM ht htM d83 htwo h42 d h102 h114
  have hCnorm : t ∈ Subgroup.normalizer (C : Set X) := by
    simpa [C] using
      (lemma115_inverter_mem_normalizer_centralizer_singleton (X := X)
        ht (by
          have htt : t * t = 1 := by
            simpa [pow_two] using ht.sq_eq_one
          simp [rightConjugateElem, ht.inv_eq_self,
            d83.u_involution.inv_eq_self, ← mul_assoc, htt]))
  have hVeq : peterfalviV C t = V := by
    simpa [C, D, V] using
      lemma115_peterfalviV_centralizer_tu_eq hM ht d83
  have hdisj : Disjoint B (peterfalviV C t) := by
    rw [hVeq]
    simpa [B, C, D, V] using
      lemma115_closure_B_disjoint_V
        hM ht htM d83 h42 htwo d h102 h114
  have hBset : (B : Set X) = peterfalviKSet C t :=
    lemma115_closure_peterfalviKSet_eq_set_of_disjoint
      ht hCnorm hCodd hdisj
  have hBcomm : IsMulCommutative B :=
    lemma115_peterfalviKernel_commutative_of_eq_set hBset
  have hBleC : B ≤ C := by
    rw [Subgroup.closure_le]
    intro x hx
    exact hx.1
  have hBodd : Odd (Nat.card B) :=
    hCodd.of_dvd_nat (Subgroup.card_dvd_of_le hBleC)
  have hBcopR : Nat.Coprime h102.exponent.r (Nat.card B) := by
    simpa [B, C] using
      lemma115_closure_B_coprime_r
        hM ht htM d83 h42 htwo d h102 h114
  have hFp : IsPGroup h102.exponent.r (fittingSubgroupOf V) := by
    rw [h102.fitting_eq_derived_inf]
    simpa [D, V] using h102.derived_inf_isPGroup
  have hBcopF : Nat.Coprime (Nat.card B)
      (Nat.card (fittingSubgroupOf V)) := by
    let : Fact h102.exponent.r.Prime := ⟨h102.exponent.r_prime⟩
    rcases hFp.exists_card_eq with ⟨n, hn⟩
    rw [hn]
    exact hBcopR.symm.pow_right n
  exact ⟨hBset, hBcomm, hBodd, hBcopF⟩

end CFSG.BenderSuzuki
