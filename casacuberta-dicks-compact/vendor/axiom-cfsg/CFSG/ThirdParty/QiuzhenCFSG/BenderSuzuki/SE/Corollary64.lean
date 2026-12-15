/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Corollary64.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.ConjugateAction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingConjugacy
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingCounting
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingFusion
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingIntersections
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4Induction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.corollary_11_2_a
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.theorem_6_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection8.theorem_8_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Gorenstein.Chapter8_2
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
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
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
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
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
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
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# Corollary 6.4

This file follows the source proof at `docs/cfsg-vol4.tex`, Corollary 6.4.
For a non-base point fixed by `K = I_W(z)`, normalization of
`O_{p'}(O_{2'}(D))` forces that subgroup to be trivial.  Glauberman's
`ZJ` theorem then rules out normalization of `Omega_1(Z(J(R)))`, and hence
of `R`, for the indicated `p`-subgroups of the two-point stabilizer.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise

universe u

private theorem normalizer_le_normalizer_map_subtype_of_characteristic
    {G : Type u} [Group G] (H : Subgroup G) (K : Subgroup H)
    [K.Characteristic] :
    Subgroup.normalizer (H : Set G) ≤
      Subgroup.normalizer (K.map H.subtype : Set G) := by
  classical
  refine subgroup_le_normalizer_of_conj_mem (K.map H.subtype)
    (Subgroup.normalizer (H : Set G)) ?_
  intro g x hx
  rcases Subgroup.mem_map.mp hx with ⟨xH, hxK, rfl⟩
  let gH : Subgroup.normalizer (H : Set G) := ⟨g, g.property⟩
  have hfix :
      Subgroup.comap (Subgroup.normalizerMonoidHom H gH).toMonoidHom K = K :=
    (inferInstance : K.Characteristic).fixed
      (Subgroup.normalizerMonoidHom H gH)
  have hxComap :
      xH ∈ Subgroup.comap
        (Subgroup.normalizerMonoidHom H gH).toMonoidHom K := by
    rw [hfix]
    exact hxK
  exact ⟨(Subgroup.normalizerMonoidHom H gH) xH, hxComap, by
    simp [gH, mul_assoc, Subgroup.normalizerMonoidHom_apply_apply_coe]⟩

/-- Lemma 3.9 in the form used by Corollary 6.4: an involution of the base
stabilizer and an involution fixing a distinct point have an odd product, so
there is an outside involution interchanging the two points. -/
public theorem IsStronglyEmbedded.corollary64_exists_swap
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) {z : X}
    (hzM : z ∈ M) (hz : IsInvolution z)
    {beta : conjugateCosetSpace M}
    (hbetaNe : beta ≠ (QuotientGroup.mk 1 : conjugateCosetSpace M)) :
    ∃ t : X, IsInvolution t ∧ t ∉ M ∧
      t • (QuotientGroup.mk 1 : conjugateCosetSpace M) = beta ∧
      t • beta = (QuotientGroup.mk 1 : conjugateCosetSpace M) := by
  rcases QuotientGroup.mk_surjective beta with ⟨g, rfl⟩
  let s : X := rightConjugateElem z g⁻¹
  have hs : IsInvolution s := isInvolution_rightConjugateElem hz
  have hsFix : s • (QuotientGroup.mk g : conjugateCosetSpace M) =
      QuotientGroup.mk g := by
    apply MulAction.mem_stabilizer_iff.mp
    rw [conjugateCoset_stabilizer]
    exact rightConjugateElem_mem_rightConjugate hzM
  have hsNotM : s ∉ M := by
    intro hsM
    have hsBase : s • (QuotientGroup.mk 1 : conjugateCosetSpace M) =
        QuotientGroup.mk 1 := by
      apply MulAction.mem_stabilizer_iff.mp
      simpa [baseCoset_stabilizer] using hsM
    exact hbetaNe ((hM.involution_fixed_coset_unique hs).unique hsFix hsBase)
  have hzs : z ≠ s := by
    intro h
    exact hsNotM (h ▸ hzM)
  have hodd : Odd (orderOf (z * s)) :=
    hM.orderOf_mul_odd_of_mem_not_mem hzM hz hsNotM hs
  obtain ⟨t, ht, hzt⟩ :=
    exists_involution_conjugator_of_odd_product hz hs hzs hodd
  have htt : t * t = 1 := by
    simpa [pow_two] using ht.sq_eq_one
  have hst : s * t = t * z := by
    rw [← hzt]
    simp [rightConjugateElem, ht.inv_eq_self, htt, mul_assoc]
  have hzBase : z • (QuotientGroup.mk 1 : conjugateCosetSpace M) =
      QuotientGroup.mk 1 := by
    apply MulAction.mem_stabilizer_iff.mp
    simpa [baseCoset_stabilizer] using hzM
  have htBase : t • (QuotientGroup.mk 1 : conjugateCosetSpace M) =
      QuotientGroup.mk g := by
    apply (hM.involution_fixed_coset_unique hs).unique
    · calc
        s • (t • (QuotientGroup.mk 1 : conjugateCosetSpace M)) =
            (s * t) • (QuotientGroup.mk 1 : conjugateCosetSpace M) := by
              rw [smul_smul]
        _ = (t * z) • (QuotientGroup.mk 1 : conjugateCosetSpace M) := by
              rw [hst]
        _ = t • (z • (QuotientGroup.mk 1 : conjugateCosetSpace M)) := by
              rw [smul_smul]
        _ = t • (QuotientGroup.mk 1 : conjugateCosetSpace M) := by
              rw [hzBase]
    · exact hsFix
  have htBeta : t • (QuotientGroup.mk g : conjugateCosetSpace M) =
      QuotientGroup.mk 1 := by
    calc
      t • (QuotientGroup.mk g : conjugateCosetSpace M) =
          t • (t • (QuotientGroup.mk 1 : conjugateCosetSpace M)) := by
            rw [htBase]
      _ = (t * t) • (QuotientGroup.mk 1 : conjugateCosetSpace M) := by
            rw [smul_smul]
      _ = QuotientGroup.mk 1 := by rw [htt]; simp
  have htM : t ∉ M := by
    intro htM
    have htFix : t • (QuotientGroup.mk 1 : conjugateCosetSpace M) =
        QuotientGroup.mk 1 := by
      apply MulAction.mem_stabilizer_iff.mp
      simpa [baseCoset_stabilizer] using htM
    exact hbetaNe (htBase.symm.trans htFix)
  exact ⟨t, ht, htM, htBase, htBeta⟩

/-- The ambient image of `O_{2'}(D)`. -/
@[expose] public def corollary64OddCore
    {X : Type u} [Group X] (D : Subgroup X) : Subgroup X :=
  (twoPrimeCore D).map D.subtype

/-- The source notation `theta(D) = O_{p'}(O_{2'}(D))`, embedded in the
ambient group. -/
@[expose] public def corollary64Theta
    {X : Type u} [Group X] (p : ℕ) (D : Subgroup X) : Subgroup X :=
  (pPrimeCore p (corollary64OddCore D)).map
    (corollary64OddCore D).subtype

/-- The source subgroup `Omega_1(Z(J(R)))`, embedded in the ambient group. -/
@[expose] public def corollary64Z
    {X : Type u} [Group X] (p : Nat.Primes) (R : Subgroup X) : Subgroup X :=
  (omega₁ (G := thompsonCenter R) (p := p.val)).map
    (thompsonCenter R).subtype

/-- Characteristicity of `Z(J(R))` and `Omega_1` transports normalization of
`R` to normalization of the Corollary 6.4 subgroup `Z`. -/
public theorem normalizer_le_normalizer_corollary64Z
    {X : Type u} [Group X] [Finite X] {p : Nat.Primes}
    (R : Subgroup X) :
    Subgroup.normalizer (R : Set X) ≤
      Subgroup.normalizer (corollary64Z p R : Set X) := by
  have hRZJ : Subgroup.normalizer (R : Set X) ≤
      Subgroup.normalizer (thompsonCenter R : Set X) :=
    normalizer_le_normalizer_thompsonCenter R
  have hZJZ : Subgroup.normalizer (thompsonCenter R : Set X) ≤
      Subgroup.normalizer (corollary64Z p R : Set X) := by
    let J : Subgroup X := thompsonCenter R
    have hchar : (omega₁ (G := J) (p := p.val)).Characteristic :=
      omega₁_characteristic (G := J) (p := p.val)
    simpa [J, corollary64Z] using
      normalizer_le_normalizer_map_subtype_of_characteristic
        J (omega₁ (G := J) (p := p.val))
  exact hRZJ.trans hZJZ

/-- The exact Glauberman `ZJ` consequence used in Corollary 6.4.  This is the
isolated source boundary corresponding to `[IG; 25.4, 25.6]`: when the
`p'`-core of `O R` is trivial and `R` is Sylow, `O R` normalizes
`Omega_1(Z(J(R)))`. -/
public theorem corollary64_zj_normalizer
    {X : Type u} [Group X] [Finite X] {p : Nat.Primes}
    {O R : Subgroup X}
    (hOp : pPrimeCore p.val (↥(O ⊔ R)) = ⊥)
    (_hOnorm : (O.subgroupOf (O ⊔ R)).Normal)
    (hRsylow : theorem4bIsSylowSubgroupOf p.val R (O ⊔ R))
    (hHodd : Odd (Nat.card ↥(O ⊔ R))) :
    O ⊔ R ≤ Subgroup.normalizer (corollary64Z p R : Set X) := by
  classical
  let H : Subgroup X := O ⊔ R
  have hOpH : pPrimeCore p.val H = ⊥ := by simpa [H] using hOp
  let : Fact p.val.Prime := ⟨p.2⟩
  let : Group.IsSolvable H := odd_order_theorem H (by simpa [H] using hHodd)
  obtain ⟨S, hSR⟩ := hRsylow
  have hZJH :
      (centerIn (thompsonSubgroup (S : Subgroup H)) ⊔
        pPrimeCore p.val H).Normal :=
    theorem_6_2 (G := H) (by simpa [H] using hHodd) S
  let ZJH : Subgroup H := centerIn (thompsonSubgroup (S : Subgroup H))
  have hJH : ZJH.Normal := by
    simpa [ZJH, hOpH] using hZJH
  let A : Subgroup X := section8SubgroupInAmbient (S : Subgroup H)
  have hAeq : A = R := by
    simpa [A, H, section8SubgroupInAmbient] using hSR.symm
  have himage : section8SubgroupInAmbient ZJH =
      (centerIn (thompsonSubgroup (⊤ : Subgroup A))).map A.subtype := by
    simpa [ZJH, A] using
      (section8_centerIn_thompsonSubgroup_ambient_eq_top_image S)
  have hJamb : thompsonCenter (G := X) R =
      (ZJH.map H.subtype : Subgroup X) := by
    rw [← hAeq]
    calc
      thompsonCenter (G := X) A =
          (centerIn (thompsonSubgroup (⊤ : Subgroup A))).map A.subtype := by
            exact (thompsonCenter_top_map_subtype (G := X) A).symm
      _ = section8SubgroupInAmbient ZJH := himage.symm
      _ = ZJH.map H.subtype := rfl
  have hJmap_le : (ZJH.map H.subtype : Subgroup X) ≤ H :=
    Subgroup.map_subtype_le ZJH
  have hsubeq :
      (ZJH.map H.subtype : Subgroup X).subgroupOf H = ZJH := by
    ext x
    simp [Subgroup.mem_subgroupOf]
  have hJmapSubNormal :
      ((ZJH.map H.subtype : Subgroup X).subgroupOf H).Normal := by
    rw [hsubeq]
    exact hJH
  have hHnormJmap : H ≤
      Subgroup.normalizer ((ZJH.map H.subtype : Subgroup X) : Set X) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hJmap_le).1
      hJmapSubNormal
  have hHnormJ : H ≤
      Subgroup.normalizer (thompsonCenter (G := X) R : Set X) := by
    rwa [hJamb]
  let J : Subgroup X := thompsonCenter (G := X) R
  have hJOmega : Subgroup.normalizer (J : Set X) ≤
      Subgroup.normalizer
        (((omega₁ (G := J) (p := p.val)).map J.subtype : Subgroup X) :
          Set X) := by
    have : (omega₁ (G := J) (p := p.val)).Characteristic :=
      omega₁_characteristic (G := J) (p := p.val)
    exact section8_normalizer_map_subtype_le_of_characteristic
      (H := J) (K := omega₁ (G := J) (p := p.val))
  simpa [H, J, corollary64Z] using hHnormJ.trans hJOmega

private theorem corollary64_twoPointStabilizer_eq_of_swap
    {X : Type u} [Group X] {M : Subgroup X}
    {t : X} (ht : IsInvolution t)
    {beta : conjugateCosetSpace M}
    (htBase : t • (QuotientGroup.mk 1 : conjugateCosetSpace M) = beta) :
    M ⊓ MulAction.stabilizer X beta = M ⊓ rightConjugate M t := by
  have hstab : MulAction.stabilizer X beta = rightConjugate M t := by
    rw [← htBase]
    simpa [MulAction.Quotient.smul_mk, smul_eq_mul, ht.inv_eq_self] using
      conjugateCoset_stabilizer M t
  rw [hstab]

private theorem corollary64_theta_eq_bot
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) (hX : IsSimpleGroup X)
    (d : Theorem4bSixA M)
    (hrank : TwoRankAtLeastTwo (involutionCore M))
    (hT2 : Theorem4bProposition63Theorem2 M (involutionsSet X))
    (hinduction : ∀ (H : Subgroup X), H ≠ ⊤ →
      ∀ (N : Subgroup H), IsStronglyEmbedded N →
        TheoremSEConclusion N)
    {t : X} (ht : IsInvolution t) (htM : t ∉ M)
    (hzNorm : d.z ∈ Subgroup.normalizer
      (corollary64Theta d.p (M ⊓ rightConjugate M t) : Set X)) :
    corollary64Theta d.p (M ⊓ rightConjugate M t) = ⊥ := by
  let D : Subgroup X := M ⊓ rightConjugate M t
  let O : Subgroup X := corollary64OddCore D
  let Theta : Subgroup X := corollary64Theta d.p D
  have : (twoPrimeCore D).Characteristic := by
    simpa [twoPrimeCore] using
      (pPrimeCore_characteristic (p := 2) (G := D))
  have hNormDNormO : Subgroup.normalizer (D : Set X) ≤
      Subgroup.normalizer (O : Set X) := by
    simpa [O, corollary64OddCore] using
      normalizer_le_normalizer_map_subtype_of_characteristic
        D (twoPrimeCore D)
  have hNormONormTheta : Subgroup.normalizer (O : Set X) ≤
      Subgroup.normalizer (Theta : Set X) := by
    simpa [Theta, corollary64Theta] using
      normalizer_le_normalizer_map_subtype_of_characteristic
        O (pPrimeCore d.p O)
  have hDNormTheta : D ≤ Subgroup.normalizer (Theta : Set X) :=
    Subgroup.le_normalizer.trans (hNormDNormO.trans hNormONormTheta)
  have htNormD : t ∈ Subgroup.normalizer (D : Set X) := by
    simpa [D] using inf_rightConjugate_mem_normalizer_of_isInvolution M ht
  have htNormTheta : t ∈ Subgroup.normalizer (Theta : Set X) :=
    hNormONormTheta (hNormDNormO htNormD)
  have hzNormTheta : d.z ∈ Subgroup.normalizer (Theta : Set X) := by
    simpa [Theta, D] using hzNorm
  have hcommNorm :
      ⁅D, Subgroup.zpowers t⁆ ≤ Subgroup.normalizer (Theta : Set X) := by
    rw [Subgroup.commutator_le]
    intro x hxD y hyT
    have hxN : x ∈ Subgroup.normalizer (Theta : Set X) := hDNormTheta hxD
    have hyN : y ∈ Subgroup.normalizer (Theta : Set X) :=
      (Subgroup.zpowers_le.mpr htNormTheta) hyT
    exact (Subgroup.normalizer (Theta : Set X)).mul_mem
      ((Subgroup.normalizer (Theta : Set X)).mul_mem
        ((Subgroup.normalizer (Theta : Set X)).mul_mem hxN hyN)
        ((Subgroup.normalizer (Theta : Set X)).inv_mem hxN))
      ((Subgroup.normalizer (Theta : Set X)).inv_mem hyN)
  have hLle : IsStronglyEmbedded.theorem4bProposition63Subgroup M d.z t ≤
      Subgroup.normalizer (Theta : Set X) := by
    change Subgroup.zpowers d.z ⊔ Subgroup.zpowers t ⊔
      ⁅D, Subgroup.zpowers t⁆ ≤ Subgroup.normalizer (Theta : Set X)
    exact sup_le (sup_le (Subgroup.zpowers_le.mpr hzNormTheta)
      (Subgroup.zpowers_le.mpr htNormTheta)) hcommNorm
  have hLtop : IsStronglyEmbedded.theorem4bProposition63Subgroup M d.z t = ⊤ :=
    hM.theorem4bProposition63 hX d hrank hT2 hinduction ht htM
  have hNormTop : Subgroup.normalizer (Theta : Set X) = ⊤ := by
    apply top_unique
    simpa [hLtop] using hLle
  have hThetaNormal : Theta.Normal :=
    Subgroup.normalizer_eq_top_iff.mp hNormTop
  rcases (haveI := hThetaNormal; hX.eq_bot_or_eq_top_of_normal Theta) with hbot | htop
  · simpa [Theta, D] using hbot
  · exfalso
    apply hM.ne_top
    apply top_unique
    have hThetaM : Theta ≤ M := by
      intro x hx
      have hxO : x ∈ O := Subgroup.map_subtype_le _ hx
      have hxD : x ∈ D :=
        Subgroup.map_subtype_le (twoPrimeCore D) hxO
      exact hxD.1
    simpa [htop] using hThetaM

private theorem corollary64_isSylow_of_contains_oddCore_sylow
    {X : Type u} [Group X] [Finite X] {p : ℕ} (hp : p.Prime)
    {D R : Subgroup X} (hDodd : Odd (Nat.card D))
    (hRp : IsPGroup p R) (hRD : R ≤ D)
    (hcontains : ∃ P₀ : Sylow p (twoPrimeCore D),
      ((((P₀ : Subgroup (twoPrimeCore D)).map
        (twoPrimeCore D).subtype).map D.subtype) : Subgroup X) ≤ R) :
    theorem4bIsSylowSubgroupOf p R D := by
  classical
  let : Fact p.Prime := ⟨hp⟩
  have hOtop : twoPrimeCore D = ⊤ := by
    apply top_unique
    change (⊤ : Subgroup D) ≤ pPrimeCore 2 D
    exact le_sSup ⟨inferInstance, by simpa using hDodd.coprime_two_left⟩
  obtain ⟨P₀, hP₀R⟩ := hcontains
  let PD : Subgroup D :=
    (P₀ : Subgroup (twoPrimeCore D)).map (twoPrimeCore D).subtype
  have hPDcard : Nat.card PD = p ^ (Nat.card D).factorization p := by
    calc
      Nat.card PD = Nat.card (P₀ : Subgroup (twoPrimeCore D)) := by
        exact Subgroup.card_map_of_injective
          (K := (P₀ : Subgroup (twoPrimeCore D)))
          (twoPrimeCore D).subtype_injective
      _ = p ^ (Nat.card (twoPrimeCore D)).factorization p :=
        Sylow.card_eq_multiplicity P₀
      _ = p ^ (Nat.card D).factorization p := by rw [hOtop]; simp
  let PDsyl : Sylow p D := Sylow.ofCard PD hPDcard
  let RD : Subgroup D := R.subgroupOf D
  have hRDp : IsPGroup p RD :=
    hRp.of_equiv (Subgroup.subgroupOfEquivOfLe hRD).symm
  have hPDRD : PD ≤ RD := by
    intro x hx
    exact hP₀R (Subgroup.mem_map_of_mem D.subtype hx)
  have hRDeq : RD = PD := (PDsyl.maximal_isPGroup.eq_of_le hRDp hPDRD).symm
  refine ⟨PDsyl, ?_⟩
  have hRmap : RD.map D.subtype = R := by
    simp [RD, Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr hRD]
  calc
    R = RD.map D.subtype := hRmap.symm
    _ = PD.map D.subtype := by rw [hRDeq]
    _ = (PDsyl : Subgroup D).map D.subtype := rfl

public theorem corollary64_exists_conjugate_involution_normalizing_sylow
    {X : Type u} [Group X] [Finite X]
    {D R : Subgroup X} {t : X} {p : ℕ}
    (hDodd : Odd (Nat.card D)) (ht : IsInvolution t)
    (htNormD : t ∈ Subgroup.normalizer (D : Set X))
    (hp : Nat.Prime p) (hRsyl : theorem4bIsSylowSubgroupOf p R D) :
    ∃ x : D,
      rightConjugateElem t (x : X) ∈ Subgroup.normalizer (R : Set X) := by
  classical
  let : Fact p.Prime := ⟨hp⟩
  obtain ⟨Q, hQsyl, _hbotQ, htNormQ⟩ :=
    theorem4b_exists_invariant_sylow_containing
      (D := D) (P := (⊥ : Subgroup X)) (z := t) (p := p)
      hDodd ht htNormD hp (IsPGroup.of_bot (p := p) (G := X)) bot_le (by
        apply Subgroup.mem_normalizer_fintype
        intro n hn
        have hnOne : n = 1 := by simpa using hn
        subst n
        simp)
  obtain ⟨Q₀, hQeq⟩ := hQsyl
  obtain ⟨R₀, hReq⟩ := hRsyl
  obtain ⟨x, hx⟩ := MulAction.exists_smul_eq D R₀ Q₀
  have hQconj : Q = R.conjBy (x : X) := by
    rw [hQeq, hReq, ← hx]
    rw [Sylow.coe_subgroup_smul, Subgroup.pointwise_smul_def]
    rw [Subgroup.conjBy]
    change Subgroup.map D.subtype
        (Subgroup.map (MulDistribMulAction.toMonoidHom D (MulAut.conj x))
          (R₀ : Subgroup D)) =
      Subgroup.map ((MulAut.conj (x : X)).toMonoidHom)
        (Subgroup.map D.subtype (R₀ : Subgroup D))
    rw [Subgroup.map_map, Subgroup.map_map]
    congr 1
  have hconjNorm :=
    section11_conjBy_le_normalizer_conjBy_of_le_normalizer
      (Subgroup.zpowers_le.mpr htNormQ) (x : X)⁻¹
  have hconjNormR : (Subgroup.zpowers t).conjBy (x : X)⁻¹ ≤
      Subgroup.normalizer (R : Set X) := by
    simpa [hQconj, Subgroup.conjBy_inv] using hconjNorm
  refine ⟨x, hconjNormR ?_⟩
  rw [Subgroup.conjBy, Subgroup.mem_map]
  refine ⟨t, Subgroup.mem_zpowers t, ?_⟩
  simp [rightConjugateElem]

private theorem corollary64_z_ne_bot
    {X : Type u} [Group X] [Finite X] {p : Nat.Primes}
    {R : Subgroup X} (hRp : IsPGroup p.val R) (hRne : R ≠ ⊥) :
    corollary64Z p R ≠ ⊥ := by
  classical
  let : Fact p.val.Prime := ⟨p.2⟩
  have hJne : thompsonCenter R ≠ ⊥ :=
    section8_centerIn_thompsonSubgroup_ne_bot_of_ne_bot hRp hRne
  have hJp : IsPGroup p.val (thompsonCenter R) :=
    hRp.to_le (thompsonCenter_le R)
  have hcard := IsPGroup.card_eq_or_dvd hJp
  have hpdiv : p.val ∣ Nat.card (thompsonCenter R) := by
    rcases hcard with hcard | hdiv
    · have hJone : thompsonCenter R = ⊥ := by
        apply (Subgroup.card_eq_one (H := thompsonCenter R)).mp
        exact hcard
      exact False.elim (hJne hJone)
    · exact hdiv
  simpa [corollary64Z] using
    omega₁_map_subtype_ne_bot (thompsonCenter R) p.val hpdiv

/-- Corollary 6.4.  The Sylow-containment hypothesis is the literal source
condition: `R` contains an embedded Sylow `p`-subgroup of `O_{2'}(D)`; Sylow
status in `D` is derived in the proof. -/
public theorem IsStronglyEmbedded.corollary64
    {X : Type u} [Group X] [Finite X] {M : Subgroup X}
    (hM : IsStronglyEmbedded M) (hX : IsSimpleGroup X)
    (d : Theorem4bSixA M)
    (hrank : TwoRankAtLeastTwo (involutionCore M))
    (hT2 : Theorem4bProposition63Theorem2 M (involutionsSet X))
    (hinduction : ∀ (H : Subgroup X), H ≠ ⊤ →
      ∀ (N : Subgroup H), IsStronglyEmbedded N →
        TheoremSEConclusion N)
    {beta : conjugateCosetSpace M}
    (hbetaK : beta ∈ d.kFixedPoints)
    (hbetaNe : beta ≠ (QuotientGroup.mk 1 : conjugateCosetSpace M))
    (hzNormTheta : d.z ∈ Subgroup.normalizer
      (corollary64Theta d.p
        (M ⊓ MulAction.stabilizer X beta) : Set X)) :
    let D : Subgroup X := M ⊓ MulAction.stabilizer X beta
    corollary64Theta d.p D = ⊥ ∧
      ∀ (R : Subgroup X),
        IsPGroup d.p R →
        R ≤ D →
        (∃ P₀ : Sylow d.p (twoPrimeCore D),
          ((((P₀ : Subgroup (twoPrimeCore D)).map
            (twoPrimeCore D).subtype).map D.subtype) : Subgroup X) ≤ R) →
        d.z ∉ Subgroup.normalizer
          (corollary64Z ⟨d.p, d.hp⟩ R : Set X) ∧
          d.z ∉ Subgroup.normalizer (R : Set X) := by
  classical
  let D : Subgroup X := M ⊓ MulAction.stabilizer X beta
  let p' : Nat.Primes := ⟨d.p, d.hp⟩
  obtain ⟨t, ht, htM, htBase, _htBeta⟩ :=
    hM.corollary64_exists_swap d.hzM d.hz hbetaNe
  have hDeq : D = M ⊓ rightConjugate M t :=
    corollary64_twoPointStabilizer_eq_of_swap ht htBase
  have htheta : corollary64Theta d.p D = ⊥ := by
    rw [hDeq]
    apply corollary64_theta_eq_bot hM hX d hrank hT2 hinduction ht htM
    simpa [D, hDeq] using hzNormTheta
  refine ⟨by simpa [D] using htheta, ?_⟩
  intro R hRp hRD hcontains
  change R ≤ D at hRD
  change ∃ P₀ : Sylow d.p (twoPrimeCore D),
    ((((P₀ : Subgroup (twoPrimeCore D)).map
      (twoPrimeCore D).subtype).map D.subtype) : Subgroup X) ≤ R at hcontains
  have hDodd : Odd (Nat.card D) := by
    simpa [D] using hM.base_inf_stabilizer_card_odd hbetaNe
  have hRsyl : theorem4bIsSylowSubgroupOf d.p R D :=
    corollary64_isSylow_of_contains_oddCore_sylow
      d.hp hDodd hRp hRD hcontains
  have htNormD : t ∈ Subgroup.normalizer (D : Set X) := by
    rw [hDeq]
    exact inf_rightConjugate_mem_normalizer_of_isInvolution M ht
  let : Fact d.p.Prime := ⟨d.hp⟩
  have hWfix : d.W ≤ MulAction.stabilizer X beta := by
    intro w hw
    exact MulAction.mem_stabilizer_iff.mpr
      (d.kFixedPoints_subset_fixedPoints hbetaK w hw)
  have hWleD : d.W ≤ D := by
    intro w hw
    exact ⟨d.hWM hw, hWfix hw⟩
  have hpW : d.p ∣ Nat.card d.W := by
    rcases IsPGroup.card_eq_or_dvd d.hWp with hcard | hdiv
    · have hWbot : d.W = ⊥ :=
        (Subgroup.card_eq_one (H := d.W)).mp hcard
      exact False.elim (d.hWne hWbot)
    · exact hdiv
  have hpD : d.p ∣ Nat.card D :=
    hpW.trans (Subgroup.card_dvd_of_le hWleD)
  have hRne : R ≠ ⊥ := by
    obtain ⟨R₀, hReq⟩ := hRsyl
    have hR₀ne : (R₀ : Subgroup D) ≠ ⊥ :=
      Sylow.ne_bot_of_dvd_card R₀ hpD
    intro hRbot
    apply hR₀ne
    apply Subgroup.map_injective D.subtype_injective
    rw [← hReq, hRbot]
    simp
  let O : Subgroup X := corollary64OddCore D
  have hOtop : twoPrimeCore D = ⊤ := by
    apply top_unique
    change (⊤ : Subgroup D) ≤ pPrimeCore 2 D
    exact le_sSup ⟨inferInstance, by simpa using hDodd.coprime_two_left⟩
  have hOeqD : O = D := by
    dsimp only [O, corollary64OddCore]
    rw [hOtop]
    simpa [MonoidHom.range_eq_map] using
      (Subgroup.range_subtype (H := D))
  have hRO : R ≤ O := by simpa [hOeqD] using hRD
  have hsup : O ⊔ R = O := sup_eq_left.mpr hRO
  have hpO : pPrimeCore d.p O = ⊥ := by
    apply Subgroup.map_injective O.subtype_injective
    simpa [corollary64Theta, O] using htheta
  have hOp : pPrimeCore d.p (↥(O ⊔ R)) = ⊥ := by
    rw [hsup]
    exact hpO
  have hOnorm : (O.subgroupOf (O ⊔ R)).Normal := by
    rw [hsup, Subgroup.subgroupOf_self]
    infer_instance
  have hRsylSup : theorem4bIsSylowSubgroupOf d.p R (O ⊔ R) := by
    rw [hsup, hOeqD]
    exact hRsyl
  have hsupNormZ : O ⊔ R ≤ Subgroup.normalizer
      (corollary64Z p' R : Set X) :=
    corollary64_zj_normalizer hOp hOnorm hRsylSup (by
      rw [hsup, hOeqD]
      exact hDodd)
  have hDNormZ : D ≤ Subgroup.normalizer
      (corollary64Z p' R : Set X) := by
    intro y hy
    apply hsupNormZ
    rw [hsup, hOeqD]
    exact hy
  obtain ⟨x, htxNormR⟩ :=
    corollary64_exists_conjugate_involution_normalizing_sylow
      hDodd ht htNormD d.hp hRsyl
  have htxNormZ : rightConjugateElem t (x : X) ∈
      Subgroup.normalizer (corollary64Z p' R : Set X) :=
    normalizer_le_normalizer_corollary64Z R htxNormR
  have hzNotNormZ : d.z ∉ Subgroup.normalizer
      (corollary64Z p' R : Set X) := by
    intro hzNormZ
    let Z : Subgroup X := corollary64Z p' R
    have hxNormZ : (x : X) ∈ Subgroup.normalizer (Z : Set X) :=
      hDNormZ x.property
    have htNormZ : t ∈ Subgroup.normalizer (Z : Set X) := by
      have hprod := (Subgroup.normalizer (Z : Set X)).mul_mem
        ((Subgroup.normalizer (Z : Set X)).mul_mem hxNormZ htxNormZ)
        ((Subgroup.normalizer (Z : Set X)).inv_mem hxNormZ)
      simpa [rightConjugateElem, mul_assoc] using hprod
    have hcommNorm : ⁅D, Subgroup.zpowers t⁆ ≤
        Subgroup.normalizer (Z : Set X) := by
      rw [Subgroup.commutator_le]
      intro a ha b hb
      have haN : a ∈ Subgroup.normalizer (Z : Set X) := hDNormZ ha
      have hbN : b ∈ Subgroup.normalizer (Z : Set X) :=
        (Subgroup.zpowers_le.mpr htNormZ) hb
      exact (Subgroup.normalizer (Z : Set X)).mul_mem
        ((Subgroup.normalizer (Z : Set X)).mul_mem
          ((Subgroup.normalizer (Z : Set X)).mul_mem haN hbN)
          ((Subgroup.normalizer (Z : Set X)).inv_mem haN))
        ((Subgroup.normalizer (Z : Set X)).inv_mem hbN)
    have hLle : IsStronglyEmbedded.theorem4bProposition63Subgroup M d.z t ≤
        Subgroup.normalizer (Z : Set X) := by
      change Subgroup.zpowers d.z ⊔ Subgroup.zpowers t ⊔
        ⁅M ⊓ rightConjugate M t, Subgroup.zpowers t⁆ ≤
          Subgroup.normalizer (Z : Set X)
      rw [← hDeq]
      exact sup_le
        (sup_le (Subgroup.zpowers_le.mpr hzNormZ)
          (Subgroup.zpowers_le.mpr htNormZ)) hcommNorm
    have hLtop : IsStronglyEmbedded.theorem4bProposition63Subgroup
        M d.z t = ⊤ :=
      hM.theorem4bProposition63 hX d hrank hT2 hinduction ht htM
    have hNormTop : Subgroup.normalizer (Z : Set X) = ⊤ := by
      apply top_unique
      simpa [hLtop] using hLle
    have hZnormal : Z.Normal :=
      Subgroup.normalizer_eq_top_iff.mp hNormTop
    have hZne : Z ≠ ⊥ := by
      simpa [Z, p'] using corollary64_z_ne_bot hRp hRne
    rcases (haveI := hZnormal; hX.eq_bot_or_eq_top_of_normal Z) with hZbot | hZtop
    · exact hZne hZbot
    · apply hM.ne_top
      apply top_unique
      have hZleR : Z ≤ R := by
        exact (Subgroup.map_subtype_le
          (omega₁ (G := thompsonCenter R) (p := d.p))).trans
            (thompsonCenter_le R)
      have hZleM : Z ≤ M := hZleR.trans (hRD.trans inf_le_left)
      simpa [hZtop] using hZleM
  refine ⟨by simpa [p'] using hzNotNormZ, ?_⟩
  intro hzNormR
  apply hzNotNormZ
  exact normalizer_le_normalizer_corollary64Z R hzNormR

end CFSG.BenderSuzuki
