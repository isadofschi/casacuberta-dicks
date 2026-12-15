/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section10Proposition102Hall.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section2.proposition_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.II1Section4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Lemma83
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma101
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma104
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma106
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Proposition102Core
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Proposition102Nilpotent
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Proposition102PrimeSupport
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection12.lemma_12_3_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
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
# Section 10, Proposition 10.2: Hall assembly

This module assembles the Hall part of Proposition 10.2(b).  The route keeps
the Lemma 10.6 prime set explicit until its ambient-card property identifies
it with the actual prime support of `C_A(P)`.  No conclusion of Proposition
10.2, Theorem 6, or Theorem SE is used as an input.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise

universe u

/-- A Hall prime set supported in the ambient group is the actual support of
the Hall subgroup. -/
public theorem proposition102_hall_primeSet_eq_of_prime_dvd_ambient_card
    {X : Type u} [Group X] [Finite X]
    {D C : Subgroup X} {pi : Set Nat.Primes}
    (hCD : C ≤ D)
    (hHall : IsHallSubgroup pi (C.subgroupOf D))
    (hpiD : ∀ q : Nat.Primes, q ∈ pi → q.val ∣ Nat.card D) :
    pi = subgroupPrimeSet C := by
  ext q
  constructor
  · intro hqpi
    have hqD : q.val ∣ Nat.card D := hpiD q hqpi
    have hqprod : q.val ∣ Nat.card (C.subgroupOf D) * (C.subgroupOf D).index := by
      simpa [Subgroup.card_mul_index] using hqD
    rcases q.property.dvd_mul.mp hqprod with hqCsub | hqidx
    · simpa [subgroupPrimeSet, natCard_subgroupOf_eq C D hCD] using hqCsub
    · exact (hHall.p_in_pi_of_p_dvd_index q hqidx hqpi).elim
  · intro hqC
    apply hHall.p_in_pi_of_p_dvd_card q
    simpa [subgroupPrimeSet, natCard_subgroupOf_eq C D hCD] using hqC

/-- Convert a normal complement in `D` to the corresponding complement of
subgroups of `D`. -/
public theorem proposition102_normalComplement_subtype_isComplement
    {X : Type u} [Group X]
    {D C K : Subgroup X}
    (hcomp : IsNormalComplementIn D C K) :
    (K.subgroupOf D).IsComplement' (C.subgroupOf D) := by
  classical
  have hKle : K ≤ D := hcomp.le_M
  have hCle : C ≤ D := by
    rw [← hcomp.sup_eq]
    exact le_sup_right
  have hKnormal : (K.subgroupOf D).Normal := by
    simpa using hcomp.normal_in_M
  let : (K.subgroupOf D).Normal := hKnormal
  have hdisj : Disjoint (K.subgroupOf D) (C.subgroupOf D) := by
    rw [Subgroup.disjoint_def]
    intro x hxK hxC
    apply Subtype.ext
    exact Subgroup.disjoint_def.mp hcomp.disjoint_D hxK hxC
  apply Subgroup.isComplement'_of_disjoint_and_mul_eq_univ hdisj
  rw [Set.eq_univ_iff_forall]
  intro x
  have hsupTop : K.subgroupOf D ⊔ C.subgroupOf D = ⊤ := by
    calc
      K.subgroupOf D ⊔ C.subgroupOf D = (K ⊔ C).subgroupOf D :=
        (Subgroup.subgroupOf_sup hKle hCle).symm
      _ = D.subgroupOf D := by rw [hcomp.sup_eq]
      _ = ⊤ := Subgroup.subgroupOf_self D
  have hxSup : x ∈ K.subgroupOf D ⊔ C.subgroupOf D := by simp [hsupTop]
  rcases (Subgroup.mem_sup_of_normal_left
    (s := K.subgroupOf D) (t := C.subgroupOf D)).1 hxSup with
    ⟨k, hk, c, hc, hkc⟩
  exact Set.mem_mul.mpr ⟨k, hk, c, hc, hkc⟩

/-- If a Hall complement has prime set `pi`, then support primes of a subgroup
inside the complementary factor are forced outside `pi`; the displayed
definition of `pi` then transfers them to the kernel. -/
public theorem proposition102_prime_dvd_kernel_of_mem_support
    {X : Type u} [Group X] [Finite X]
    {D E H K : Subgroup X} {p : ℕ} [Fact p.Prime]
    {pi : Set Nat.Primes}
    (hHD : H ≤ D) (hHE : H ≤ E) (hED : E ≤ D)
    (hHall : IsHallSubgroup piᶜ (E.subgroupOf D))
    (hcop : Nat.Coprime p (Nat.card H))
    (hpi : ∀ q : Nat.Primes, q ∈ pi ↔
      q.val ∣ Nat.card D ∧ q.val ≠ p ∧
        ¬ q.val ∣ Nat.card K) :
    ∀ q : Nat.Primes, q ∈ subgroupPrimeSet H → q.val ∣ Nat.card K := by
  intro q hq
  have hqHcard : q.val ∣ Nat.card H := by
    simpa [subgroupPrimeSet] using hq
  have hqEcard : q.val ∣ Nat.card (E.subgroupOf D) := by
    have hqEcard' : q.val ∣ Nat.card E :=
      hqHcard.trans (Subgroup.card_dvd_of_le hHE)
    simpa [natCard_subgroupOf_eq E D hED] using hqEcard'
  have hqPiComp : q ∈ piᶜ :=
    hHall.p_in_pi_of_p_dvd_card q hqEcard
  have hqD : q.val ∣ Nat.card D :=
    hqHcard.trans (Subgroup.card_dvd_of_le hHD)
  have hqNotP : q.val ≠ p := by
    intro hqp
    have hpNotH : ¬ p ∣ Nat.card H :=
      (Fact.out : Nat.Prime p).coprime_iff_not_dvd.mp hcop
    exact hpNotH (by simpa [hqp] using hqHcard)
  by_contra hqK
  apply hqPiComp
  exact hpi q |>.2 ⟨hqD, hqNotP, hqK⟩

/-- The local Hall package needed for Proposition 10.2(b). -/
public structure Proposition102HallLocalData
    {X : Type u} [Group X] [Finite X]
    (D E : Subgroup X) (t : X) : Prop where
  derived_normal_D :
    (((derivedSubgroup E).map E.subtype).subgroupOf D).Normal
  derived_hall_D :
    IsHallSubgroup (subgroupPrimeSet ((derivedSubgroup E).map E.subtype))
      (((derivedSubgroup E).map E.subtype).subgroupOf D)
  support_dvd_kernel :
    ∀ q : Nat.Primes,
      q ∈ subgroupPrimeSet ((derivedSubgroup E).map E.subtype) →
      q.val ∣ Nat.card (Subgroup.closure (peterfalviKSet D t))

/-- Proposition 10.2(b), first assembled in the local subgroup `D`. -/
public theorem proposition102_part_b_hall_D
    {X : Type u} [Group X] [Finite X]
    {M W D : Subgroup X} {t : X}
    (hW : IsMinimalNormalSupplement M D W)
    (hDle : D ≤ M)
    (d : Lemma101Conclusion M W D (W ⊓ D) (peterfalviV D t) t)
    (d106 : Lemma106Conclusion M W D (W ⊓ D)
      (peterfalviV D t) t d)
    (hA : Proposition102PartAConclusion M W D (W ⊓ D)
      (peterfalviV D t) t d) :
    Proposition102HallLocalData D (W ⊓ D) t := by
  classical
  let E : Subgroup X := W ⊓ D
  let p : ℕ := d.choice.p
  let P : Subgroup X := d.choice.P
  let H : Subgroup X := (derivedSubgroup E).map E.subtype
  let C : Subgroup X := lemma104C d
  let K : Subgroup X := Subgroup.closure (peterfalviKSet D t)
  let N : Subgroup X := K ⊔ d.choice.initial.A1
  have hED : E ≤ D := by
    dsimp [E]
    exact inf_le_right
  have hE_normal : (E.subgroupOf D).Normal := by
    dsimp [E]
    simpa using hW.inf_normal_in_right hDle
  have hHnormalD : (H.subgroupOf D).Normal := by
    have hDnormE : D ≤ Subgroup.normalizer (E : Set X) :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer hED).mp hE_normal
    have hNormEnormH : Subgroup.normalizer (E : Set X) ≤
        Subgroup.normalizer (H : Set X) := by
      dsimp [H]
      simpa using
        (section8_normalizer_map_subtype_le_of_characteristic
          (H := E) (K := derivedSubgroup E))
    exact (Subgroup.normal_subgroupOf_iff_le_normalizer
      ((Subgroup.map_subtype_le (derivedSubgroup E)).trans hED)).2
        (hDnormE.trans hNormEnormH)
  have hP_E : P ≤ E := by
    dsimp [P, E]
    rw [d.choice.P_eq_map]
    exact Subgroup.map_subtype_le (d.choice.S : Subgroup E)
  have hH_eq : H = lemma106H d := by
    simpa [H, E] using hA.derived_eq_H
  have hEset : (E : Set X) = (H : Set X) * (P : Set X) := by
    rw [hH_eq]
    simpa [E, P] using hA.E_eq_H_mul_P
  have hHP : E = H ⊔ P := by
    apply le_antisymm
    · intro x hx
      change x ∈ (E : Set X) at hx
      rw [hEset] at hx
      rcases Set.mem_mul.mp hx with ⟨h, hh, p0, hp0, hmul⟩
      rw [← hmul]
      exact (H ⊔ P).mul_mem
        ((show H ≤ H ⊔ P from le_sup_left) hh)
        ((show P ≤ H ⊔ P from le_sup_right) hp0)
    · exact sup_le (Subgroup.map_subtype_le (derivedSubgroup E)) hP_E
  have hcompE : IsNormalComplementIn D C E := by
    have hcomp := d106.normal_complement
    have hsup : H ⊔ P = lemma106H d ⊔ d.choice.P := by
      rw [hH_eq]
    refine { le_M := ?_, normal_in_M := ?_, sup_eq := ?_, disjoint_D := ?_ }
    · rw [hHP, hsup]
      exact hcomp.le_M
    · rw [hHP, hsup]
      exact hcomp.normal_in_M
    · rw [hHP, hsup]
      exact hcomp.sup_eq
    · rw [hHP, hsup]
      exact hcomp.disjoint_D
  have hC_le_D : C ≤ D := by
    rw [← hcompE.sup_eq]
    exact le_sup_right
  have hCsubHall0 : IsHallSubgroup (lemma106Pi d)
      (C.subgroupOf D) := by
    simpa [C] using d106.C_hall_D
  have hPi_eq_C : lemma106Pi d = subgroupPrimeSet C := by
    refine proposition102_hall_primeSet_eq_of_prime_dvd_ambient_card
      hC_le_D hCsubHall0 ?_
    intro q hq
    exact hq.1
  have hEsubComplement :
      (E.subgroupOf D).IsComplement' (C.subgroupOf D) :=
    proposition102_normalComplement_subtype_isComplement hcompE
  have hEHallPi : IsHallSubgroup (lemma106Pi d)ᶜ
      (E.subgroupOf D) :=
    Section14.section14_complement_isHall_compl_of_isHall
      hCsubHall0 hEsubComplement.symm
  have hEHall : IsHallSubgroup (subgroupPrimeSet C)ᶜ
      (E.subgroupOf D) := by
    rw [← hPi_eq_C]
    exact hEHallPi
  have hH_le_N : H ≤ N := by
    have hA_V : d.choice.initial.A1 ≤ peterfalviV D t := by
      rw [d.choice.initial.A1_eq]
      exact inf_le_left
    have hPnormA : P ≤ Subgroup.normalizer
        (d.choice.initial.A1 : Set X) := by
      exact d.choice.P_le_V.trans
        ((Subgroup.normal_subgroupOf_iff_le_normalizer hA_V).mp
          d.choice.initial.A1_normal_V)
    have hAP_le_A : ⁅d.choice.initial.A1, P⁆ ≤ d.choice.initial.A1 := by
      rw [Subgroup.commutator_le]
      intro a ha q hq
      have hqnorm : q ∈ Subgroup.normalizer
          (d.choice.initial.A1 : Set X) := hPnormA hq
      have hconj : q * a⁻¹ * q⁻¹ ∈ d.choice.initial.A1 :=
        (Subgroup.mem_normalizer_iff.mp hqnorm a⁻¹).1
          (d.choice.initial.A1.inv_mem ha)
      simpa [commutatorElement_def, mul_assoc] using
        d.choice.initial.A1.mul_mem ha hconj
    rw [hH_eq]
    apply sup_le
    · exact le_sup_left
    · exact hAP_le_A.trans le_sup_right
  have hN_eq_core : N = (pPrimeCore p D).map D.subtype := by
    simpa [N, K, p] using d.kernel_sup_A1_eq_pPrimeCore
  have hcardN : Nat.card N = Nat.card (pPrimeCore p D) := by
    rw [hN_eq_core, Subgroup.card_map_of_injective D.subtype_injective]
  have hp : p.Prime := by simpa [p] using d.choice.p_prime
  let : Fact p.Prime := ⟨hp⟩
  have hcop_pN : Nat.Coprime p (Nat.card N) := by
    rw [hcardN]
    exact pPrimeCore_coprime_card
  have hcop_pH : Nat.Coprime p (Nat.card H) :=
    Nat.Coprime.of_dvd_right (Subgroup.card_dvd_of_le hH_le_N) hcop_pN
  have hHsubEindex : (H.subgroupOf E).index = p := by
    change (((derivedSubgroup E).map E.subtype).subgroupOf E).index = p
    rw [subgroupOf_map_subtype_eq]
    rw [Subgroup.index_eq_card]
    simpa [E, p, derivedSubgroup] using d.card_abelianization_eq_p
  have hHindexDfactor :
      (H.subgroupOf D).index = p * (E.subgroupOf D).index := by
    have hrel := Subgroup.relIndex_mul_relIndex H E D
      (Subgroup.map_subtype_le (derivedSubgroup E)) hED
    simpa [Subgroup.relIndex, hHsubEindex] using hrel.symm
  have hHD : H ≤ D :=
    (Subgroup.map_subtype_le (derivedSubgroup E)).trans hED
  have hHallD : IsHallSubgroup (subgroupPrimeSet H)
      (H.subgroupOf D) := by
    refine isHallSubgroup_of (G := D)
      (π := subgroupPrimeSet H) (H := H.subgroupOf D) ?_ ?_
    · intro q hq
      simpa [subgroupPrimeSet, natCard_subgroupOf_eq H D hHD] using hq
    · intro q hqSupport hqIndex
      have hqHcard : q.val ∣ Nat.card H := by
        simpa [subgroupPrimeSet] using hqSupport
      have hqEcard : q.val ∣ Nat.card (E.subgroupOf D) := by
        have hqEcard' : q.val ∣ Nat.card E :=
          hqHcard.trans (Subgroup.card_dvd_of_le
            (Subgroup.map_subtype_le (derivedSubgroup E)))
        simpa [natCard_subgroupOf_eq E D hED] using hqEcard'
      have hqEpiComp : q ∈ (subgroupPrimeSet C)ᶜ :=
        hEHall.p_in_pi_of_p_dvd_card q hqEcard
      have hqNotEIndex : ¬ q.val ∣ (E.subgroupOf D).index := by
        intro hqEidx
        exact (hEHall.p_in_pi_of_p_dvd_index q hqEidx) hqEpiComp
      have hqNotP : ¬ q.val ∣ p := by
        have hcop_pq : Nat.Coprime p q.val :=
          Nat.Coprime.of_dvd_right hqHcard hcop_pH
        exact q.property.coprime_iff_not_dvd.mp hcop_pq.symm
      rw [hHindexDfactor] at hqIndex
      exact q.property.not_dvd_mul hqNotP hqNotEIndex hqIndex
  have hSupportK : ∀ q : Nat.Primes,
      q ∈ subgroupPrimeSet H → q.val ∣ Nat.card K := by
    apply proposition102_prime_dvd_kernel_of_mem_support
      (D := D) (E := E) (H := H) (K := K) (p := p)
      (pi := lemma106Pi d) hHD
      (Subgroup.map_subtype_le (derivedSubgroup E)) hED hEHallPi hcop_pH
    intro q
    simp [lemma106Pi, K, p]
  exact {
    derived_normal_D := by simpa [H, E] using hHnormalD
    derived_hall_D := by simpa [H, E] using hHallD
    support_dvd_kernel := by simpa [H, E, K] using hSupportK }

/-- Promote local Hall data to the ambient group using the checked
Corollary 7.12/Sylow endpoint. -/
public theorem proposition102_hall_ambient_of_local_normal
    {X : Type u} [Group X] [Finite X]
    {M D H : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (h42 : II1Lemma42PrimeTransfer (X := X))
    (hD : D = M ⊓ rightConjugate M t)
    (hHD : H ≤ D)
    (hNormal : (H.subgroupOf D).Normal)
    (hHallD : IsHallSubgroup (subgroupPrimeSet H) (H.subgroupOf D))
    (hSupport : ∀ q : Nat.Primes, q ∈ subgroupPrimeSet H →
      q.val ∣ Nat.card (Subgroup.closure (peterfalviKSet D t))) :
    IsHallSubgroup (subgroupPrimeSet H) H := by
  let : (H.subgroupOf D).Normal := hNormal
  apply proposition102_hall_of_subgroupOf_and_ambient_sylows hHD hHallD
  intro q hq
  obtain ⟨Q, hQbase⟩ :=
    proposition102_ambient_sylow_of_prime_dvd_kernel
      hM ht htM d83 h42 q.property (by simpa [hD] using hSupport q hq)
  have hQD : (Q : Subgroup X) ≤ D := by
    simpa [hD] using hQbase
  let QD : Subgroup D := (Q : Subgroup X).subgroupOf D
  have hQDp : IsPGroup q.val QD :=
    Q.isPGroup.of_equiv (Subgroup.subgroupOfEquivOfLe hQD).symm
  have hQDle : QD ≤ H.subgroupOf D :=
    section12_pSubgroup_le_normal_hall_of_prime_mem hHallD hq hQDp
  refine ⟨Q, ?_⟩
  intro x hxQ
  have hxQD : (⟨x, hQD hxQ⟩ : D) ∈ QD := hxQ
  exact hQDle hxQD

/-- Proposition 10.2(b)'s Hall conclusion in the ambient group `X`. -/
public theorem proposition102_part_b_hall_X
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (hW : IsMinimalNormalSupplement M
      (M ⊓ rightConjugate M t) W)
    (d : Lemma101Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t)
    (d106 : Lemma106Conclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t d)
    (hA : Proposition102PartAConclusion M W
      (M ⊓ rightConjugate M t)
      (W ⊓ (M ⊓ rightConjugate M t))
      (peterfalviV (M ⊓ rightConjugate M t) t) t d)
    (h42 : II1Lemma42PrimeTransfer (X := X)) :
    let D : Subgroup X := M ⊓ rightConjugate M t
    let E : Subgroup X := W ⊓ D
    let H : Subgroup X := (derivedSubgroup E).map E.subtype
    IsHallSubgroup (subgroupPrimeSet H) H := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  let E : Subgroup X := W ⊓ D
  let H : Subgroup X := (derivedSubgroup E).map E.subtype
  have hLocal : Proposition102HallLocalData D E t := by
    simpa [D, E] using proposition102_part_b_hall_D
      (D := D) hW (by simp [D]) d d106 hA
  have hHD : H ≤ D := by
    exact (Subgroup.map_subtype_le (derivedSubgroup E)).trans inf_le_right
  exact proposition102_hall_ambient_of_local_normal hM ht htM d83 h42
    (by rfl) hHD hLocal.derived_normal_D hLocal.derived_hall_D
    hLocal.support_dvd_kernel

end CFSG.BenderSuzuki
