/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section11Lemma113Disjoint.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Compat
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Corollary713
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.II1Section4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.InvolutionCore
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition82
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section10Lemma103
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section11Lemma113Core
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Section9Lemma97
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingCentralizerCosets
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingCounting
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Invariant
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
# Section 11, Lemma 11.3: the disjoint branch

These helpers formalize the group-theoretic part of the branch
`M° ∩ [E,E] = 1`.  An invariant Sylow `2`-subgroup contains a central
involution.  Peterfalvi transitivity then puts every involution of `M` in its
center, so the involution core is elementary abelian.  The resulting
cardinality identity is the exact input to the numerical `[II1; 4.7]`
callback.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise

universe u

/-- The Peterfalvi anti-fixed set has the same cardinality as the set of
involutions in the strongly embedded subgroup. -/
public theorem lemma113_peterfalviKSet_card_eq_involutionsInSet
    {X : Type u} [Group X] [Finite X]
    {M : Subgroup X} {z t : X}
    (hM : IsStronglyEmbedded M)
    (hzM : z ∈ M) (hz : IsInvolution z)
    (ht : IsInvolution t) (htM : t ∉ M) :
    Nat.card {k : X //
      k ∈ peterfalviKSet (M ⊓ rightConjugate M t) t} =
      Nat.card {y : X // y ∈ involutionsInSet M} := by
  let I := {k : X //
    k ∈ peterfalviKSet (M ⊓ rightConjugate M t) t}
  let Z := {y : X // y ∈ involutionsInSet M}
  let F : I → Z := fun k =>
    ⟨rightConjugateElem z (k : X),
      ⟨by
        have hkM : (k : X) ∈ M := k.property.1.1
        dsimp [rightConjugateElem]
        exact M.mul_mem (M.mul_mem (M.inv_mem hkM) hzM) hkM,
       isInvolution_rightConjugateElem hz⟩⟩
  have hFsurj : Function.Surjective F := by
    intro y
    obtain ⟨k, hkI, hzy⟩ :=
      hM.exists_mem_peterfalviKSet_of_involution_mem
        hzM hz ht htM y.property.1 y.property.2
    refine ⟨⟨k, hkI⟩, ?_⟩
    exact Subtype.ext hzy
  have hFinj : Function.Injective F := by
    intro k1 k2 hk12
    have hconj :
        rightConjugateElem z (k1 : X) =
          rightConjugateElem z (k2 : X) :=
      congrArg Subtype.val hk12
    have hcentral : (k1 : X) * (k2 : X)⁻¹ ∈
        Subgroup.centralizer ({z} : Set X) :=
      mul_inv_mem_centralizer_singleton_iff_rightConjugateElem_eq.mpr hconj
    let s1 : X := (k1 : X) * t
    let s2 : X := (k2 : X) * t
    have hsInv (k : I) : IsInvolution ((k : X) * t) := by
      have htk : t * (k : X) * t = (k : X)⁻¹ := by
        simpa [rightConjugateElem, ht.inv_eq_self] using k.property.2
      have hsq : ((k : X) * t) ^ 2 = 1 := by
        rw [pow_two]
        calc
          ((k : X) * t) * ((k : X) * t) =
              (k : X) * (t * (k : X) * t) := by group
          _ = (k : X) * (k : X)⁻¹ := by rw [htk]
          _ = 1 := by simp
      refine ⟨?_, hsq⟩
      intro hone
      apply htM
      have hkM : (k : X) ∈ M := k.property.1.1
      have htEq : t = (k : X)⁻¹ * ((k : X) * t) := by simp
      rw [htEq, hone]
      simpa using M.inv_mem hkM
    have hs1Inv : IsInvolution s1 := by simpa [s1] using hsInv k1
    have hs2Inv : IsInvolution s2 := by simpa [s2] using hsInv k2
    have hs2notM : s2 ∉ M := by
      intro hs2M
      apply htM
      have hk2M : (k2 : X) ∈ M := k2.property.1.1
      have htEq : t = (k2 : X)⁻¹ * s2 := by simp [s2]
      rw [htEq]
      exact M.mul_mem (M.inv_mem hk2M) hs2M
    have hcoset : s1 * s2⁻¹ ∈
        Subgroup.centralizer ({z} : Set X) := by
      have heq : s1 * s2⁻¹ = (k1 : X) * (k2 : X)⁻¹ := by
        simp [s1, s2]
      rw [heq]
      exact hcentral
    obtain ⟨u, hu, huUnique⟩ :=
      hM.existsUnique_involution_in_centralizer_rightCoset
        hzM hz hs2notM
    have hs1u : s1 = u := huUnique s1 ⟨hcoset, hs1Inv⟩
    have hs2u : s2 = u := huUnique s2 ⟨by simp, hs2Inv⟩
    apply Subtype.ext
    have hs12 : s1 = s2 := hs1u.trans hs2u.symm
    have hcancel := congrArg (fun x : X => x * t⁻¹) hs12
    simpa [s1, s2, mul_assoc] using hcancel
  exact Nat.card_congr (Equiv.ofBijective F ⟨hFinj, hFsurj⟩)

/-- If the Peterfalvi set lies in a subgroup preserving a Sylow `2`-subgroup
of the involution core, then the core is elementary abelian of order `2^b`
for some `b ≥ 2`, and the Peterfalvi set has order `2^b - 1`. -/
public theorem lemma113_invariant_sylow_two_forces_core_card
    {X : Type u} [Group X] [Finite X]
    {M H : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (hrank : TwoRankAtLeastTwo (involutionCore M))
    (hHnormC : H ≤ Subgroup.normalizer
      ((involutionCoreIn M : Subgroup X) : Set X))
    (S : Sylow 2 (involutionCoreIn M))
    (hSinv :
      let _ : Subgroup.Normalizes H (involutionCoreIn M) := ⟨hHnormC⟩
      IsInvariant H (involutionCoreIn M)
        (S : Subgroup (involutionCoreIn M)))
    (hIleH : peterfalviKSet
      (M ⊓ rightConjugate M t) t ⊆ H) :
    ∃ b : ℕ,
      2 ≤ b ∧
        Nat.card (involutionCoreIn M) = 2 ^ b ∧
        Nat.card {k : X // k ∈ peterfalviKSet
          (M ⊓ rightConjugate M t) t} = 2 ^ b - 1 := by
  classical
  let C : Subgroup X := involutionCoreIn M
  let S0 : Subgroup C := (S : Subgroup C)
  have hCM : C ≤ M := by
    simpa [C] using involutionCoreIn_le M
  let fX : involutionCore M →* X :=
    M.subtype.comp (involutionCore M).subtype
  let fC : involutionCore M →* C :=
    fX.codRestrict C (by
      intro z
      exact Subgroup.mem_map_of_mem M.subtype z.property)
  have hfC : Function.Injective fC := by
    intro a b hab
    have habX : ((a : M) : X) = ((b : M) : X) := by
      change fX a = fX b
      exact congrArg (fun z : C => (z : X)) hab
    exact Subtype.ext (Subtype.ext habX)
  have hrankC : TwoRankAtLeastTwo C :=
    hrank.map_of_injective fC hfC
  obtain ⟨E, hEcard, _hEsq⟩ :=
    TwoRankAtLeastTwo.exists_subgroup hrankC
  have htwoC : 2 ∣ Nat.card C := by
    have hfourC : 4 ∣ Nat.card C := by
      simpa [hEcard] using Subgroup.card_subgroup_dvd_card E
    exact dvd_trans (by norm_num : 2 ∣ 4) hfourC
  have hSne : S0 ≠ ⊥ := by
    simpa [S0] using S.ne_bot_of_dvd_card htwoC
  let : Nontrivial S0 :=
    (Subgroup.nontrivial_iff_ne_bot S0).2 hSne
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hCenterNontrivial : Nontrivial (Subgroup.center S0) := by
    simpa [S0] using S.isPGroup.center_nontrivial
  have hCenterTwo : IsPGroup 2 (Subgroup.center S0) := by
    have hS0p : IsPGroup 2 S0 := by
      simpa [S0] using S.isPGroup
    exact hS0p.to_subgroup (Subgroup.center S0)
  have htwoCenter : 2 ∣ Nat.card (Subgroup.center S0) := by
    rcases (IsPGroup.nontrivial_iff_card
      (p := 2) (G := Subgroup.center S0) hCenterTwo).mp
        hCenterNontrivial with ⟨n, hn, hcard⟩
    rw [hcard]
    exact dvd_pow_self 2 (Nat.pos_iff_ne_zero.mp hn)
  obtain ⟨z0, hzOrder⟩ :=
    exists_prime_orderOf_dvd_card'
      (G := Subgroup.center S0) 2 htwoCenter
  let zS : S0 := (z0 : S0)
  let zC : C := (zS : C)
  let z : X := (zC : X)
  have hzOrderS : orderOf zS = 2 := by
    simpa [zS] using (Subgroup.orderOf_coe z0).trans hzOrder
  have hzData := orderOf_eq_prime_iff.mp hzOrderS
  have hzInvS : IsInvolution zS := ⟨hzData.2, hzData.1⟩
  have hzInvC : IsInvolution zC :=
    IsInvolution.map_of_injective hzInvS S0.subtype
      S0.subtype_injective
  have hzInv : IsInvolution z :=
    IsInvolution.map_of_injective hzInvC C.subtype
      C.subtype_injective
  have hzM : z ∈ M := hCM zC.property
  let : Subgroup.Normalizes H C :=
    ⟨by simpa [C] using hHnormC⟩
  have hSinv' : IsInvariant H C S0 := by
    simpa [C, S0] using hSinv
  let : IsInvariant H C S0 := hSinv'
  let : IsInvariant H S0 (Subgroup.center S0) := center_isInvariant
  let ZS : Subgroup C := (Subgroup.center S0).map S0.subtype
  have hZSinv : IsInvariant H C ZS := by
    simpa [ZS] using
      (isInvariant_map_subtype S0 (Subgroup.center S0))
  let : IsInvariant H C ZS := hZSinv
  have hzZS : zC ∈ ZS := by
    exact Subgroup.mem_map.mpr ⟨zS, z0.property, rfl⟩
  have hInvolutionsLeZS :
      ∀ (y : X) (hyM : y ∈ M) (hyInv : IsInvolution y),
        (⟨y, involution_mem_involutionCoreIn hyM hyInv⟩ : C) ∈ ZS := by
    intro y hyM hyInv
    obtain ⟨k, hkI, hzk⟩ :=
      hM.exists_mem_peterfalviKSet_of_involution_mem
        hzM hzInv ht htM hyM hyInv
    let kH : H := ⟨k, hIleH hkI⟩
    let yC : C := ⟨y, involution_mem_involutionCoreIn hyM hyInv⟩
    have hsmul : kH⁻¹ • zC ∈ ZS :=
      (IsInvariant.invariant
        (A := H) (G := C) (H := ZS) kH⁻¹ zC).1 hzZS
    have hsmulEq : kH⁻¹ • zC = yC := by
      apply Subtype.ext
      change ((kH⁻¹ • zC : C) : X) = y
      rw [Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe]
      simpa [rightConjugateElem, kH, zC, z] using hzk
    rwa [hsmulEq] at hsmul
  have hcoreLeZS : involutionCore C ≤ ZS := by
    rw [involutionCore_eq_closure, Subgroup.closure_le]
    intro x hx
    have hxInv : IsInvolution (x : X) :=
      IsInvolution.map_of_injective hx C.subtype C.subtype_injective
    have hxM : (x : X) ∈ M := hCM x.property
    simpa using hInvolutionsLeZS (x : X) hxM hxInv
  have hZSeq : ZS = ⊤ := by
    apply top_unique
    rw [← involutionCore_involutionCoreIn_eq_top M]
    simpa [C] using hcoreLeZS
  have hS0eq : S0 = ⊤ := by
    apply top_unique
    rw [← hZSeq]
    exact Subgroup.map_subtype_le (Subgroup.center S0)
  have hCcomm : IsMulCommutative C := by
    have hZScomm : IsMulCommutative ZS := by
      dsimp [ZS]
      infer_instance
    let : IsMulCommutative ZS := hZScomm
    refine ⟨⟨?_⟩⟩
    intro x y
    let xZ : ZS := ⟨x, by rw [hZSeq]; exact Subgroup.mem_top x⟩
    let yZ : ZS := ⟨y, by rw [hZSeq]; exact Subgroup.mem_top y⟩
    exact congrArg Subtype.val (hZScomm.is_comm.comm xZ yZ)
  let : IsMulCommutative C := hCcomm
  have hsqC : ∀ x : C, x ^ 2 = 1 := by
    intro x
    have hxcore : x ∈ involutionCore C := by
      rw [show involutionCore C = ⊤ by
        simpa [C] using involutionCore_involutionCoreIn_eq_top M]
      exact Subgroup.mem_top x
    rw [involutionCore_eq_closure] at hxcore
    exact Subgroup.closure_induction
      (p := fun y _hy => y ^ 2 = 1)
      (fun y hy => (show IsInvolution y from hy).sq_eq_one)
      (by simp)
      (by
        intro a b _ha _hb ha hb
        have habpow : (a * b) ^ 2 = a ^ 2 * b ^ 2 :=
          ((commute_iff_eq a b).mpr (hCcomm.is_comm.comm a b)).mul_pow 2
        rw [habpow]
        simp [ha, hb])
      (by
        intro a _ha ha
        simp [inv_pow, ha])
      hxcore
  obtain ⟨b, hScard⟩ := S.isPGroup.exists_card_eq
  have hCcard : Nat.card C = 2 ^ b := by
    have hScard' : Nat.card S0 = 2 ^ b := by
      simpa [S0] using hScard
    rw [hS0eq] at hScard'
    simpa using hScard'
  have hb : 2 ≤ b := by
    have hfourLeC : 4 ≤ Nat.card C := by
      simpa [hEcard] using
        Nat.card_le_card_of_injective E.subtype E.subtype_injective
    rw [hCcard] at hfourLeC
    by_contra hnot
    have hb' : b = 0 ∨ b = 1 := by omega
    rcases hb' with rfl | rfl <;> norm_num at hfourLeC
  let Z := {y : X // y ∈ involutionsInSet M}
  let Csharp := {c : C // c ≠ 1}
  let eZC : Z ≃ Csharp :=
    { toFun := fun y =>
        ⟨⟨(y : X), involution_mem_involutionCoreIn
            y.property.1 y.property.2⟩,
          by
            intro hyOne
            exact y.property.2.ne_one
              (congrArg (fun q : C => (q : X)) hyOne)⟩
      invFun := fun c =>
        ⟨((c : C) : X),
          ⟨hCM (c : C).property,
            ⟨by
                intro hcOne
                exact c.property (Subtype.ext hcOne),
              congrArg Subtype.val (hsqC (c : C))⟩⟩⟩
      left_inv := by
        intro y
        rfl
      right_inv := by
        intro c
        rfl }
  have hZcard : Nat.card Z = Nat.card C - 1 := by
    calc
      Nat.card Z = Nat.card Csharp := Nat.card_congr eZC
      _ = Nat.card C - 1 := by
        let : Fintype C := Fintype.ofFinite C
        let : Fintype Csharp := Fintype.ofFinite Csharp
        simp [Csharp, Nat.card_eq_fintype_card]
  have hIcard : Nat.card {k : X // k ∈ peterfalviKSet
      (M ⊓ rightConjugate M t) t} = 2 ^ b - 1 := by
    calc
      Nat.card {k : X // k ∈ peterfalviKSet
          (M ⊓ rightConjugate M t) t} = Nat.card Z := by
        simpa [Z] using
          lemma113_peterfalviKSet_card_eq_involutionsInSet
            hM hzM hzInv ht htM
      _ = Nat.card C - 1 := hZcard
      _ = 2 ^ b - 1 := by rw [hCcard]
  exact ⟨b, hb, by simpa [C] using hCcard, hIcard⟩

/-- In the disjoint branch, the existing Sylow-coprimality and invariant
Sylow reductions supply the hypotheses of the preceding cardinal theorem. -/
public theorem lemma113_disjoint_branch_endpoint
    {X : Type u} [Group X] [Finite X]
    {r : ℕ} {M H : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M)
    (ht : IsInvolution t) (htM : t ∉ M)
    (hr : r.Prime)
    (hHleM : H ≤ M)
    (hHsyl : theorem4bIsSylowSubgroupOf r H M)
    (hCnormal :
      ((involutionCoreIn M).subgroupOf M).Normal)
    (hinf : involutionCoreIn M ⊓ H = ⊥)
    (hHnormC : H ≤ Subgroup.normalizer
      ((involutionCoreIn M : Subgroup X) : Set X))
    (hrank : TwoRankAtLeastTwo (involutionCore M))
    (hIleH : peterfalviKSet
      (M ⊓ rightConjugate M t) t ⊆ H) :
    ∃ b : ℕ,
      2 ≤ b ∧
        Nat.card (involutionCoreIn M) = 2 ^ b ∧
        Nat.card {k : X // k ∈ peterfalviKSet
          (M ⊓ rightConjugate M t) t} = 2 ^ b - 1 := by
  have hcop : Nat.Coprime r (Nat.card (involutionCoreIn M)) :=
    lemma113_coprime_card_of_normal_disjoint_sylow
      hr (involutionCoreIn_le M) hHleM hHsyl hCnormal hinf
  have hHp : IsPGroup r H := by
    rcases hHsyl with ⟨P, rfl⟩
    exact P.isPGroup.map M.subtype
  obtain ⟨S, hSinv⟩ :=
    lemma113_exists_invariant_sylow_two
      hr hHp hHnormC hcop
  exact lemma113_invariant_sylow_two_forces_core_card
    hM ht htM hrank hHnormC S hSinv hIleH

end CFSG.BenderSuzuki
