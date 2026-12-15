/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section7Signalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_10_12
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Corollary64
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection11.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.TBS.TBS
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
# Section 7: the Thompson--Bender signalizer step

This file proves the group-theoretic core of Lemma 7.6 in
`docs/cfsg-vol4.tex`.  In the intended application `D` is a two-point
stabilizer of odd order, `E ≤ D`, and `W₁` is a `p`-subgroup satisfying
`W₁ C_D(W₁) ≤ E`.  A Sylow `p`-subgroup of that product supplies the
centralizer hypothesis of the Thompson--Bender signalizer lemma, yielding
`theta(E) ≤ theta(D)`.
-/

noncomputable section

namespace CFSG.BenderSuzuki

universe u

/-- Every finite solvable group is `p`-constrained.  This is the exact
constraint input needed when the Thompson--Bender signalizer lemma is applied
inside the odd-order two-point stabilizer in Lemma 7.6. -/
public theorem theorem4b_pConstrainedGroup_of_solvable
    {G : Type u} [Group G] [Finite G] (hsolv : Group.IsSolvable G)
    (p : ℕ) [Fact p.Prime] :
    PConstrainedGroup (G := G) p := by
  classical
  intro Q _hQp hQeq
  let M : Subgroup G := pPrimeCore p G
  let : M.Normal := by
    dsimp [M]
    infer_instance
  let q : G →* G ⧸ M := QuotientGroup.mk' M
  have hQmap : Q.map q = pCore p (G ⧸ M) := by
    calc
      Q.map q = ⊥ ⊔ Q.map q := by simp
      _ = M.map q ⊔ Q.map q := by simp [M, q]
      _ = (M ⊔ Q).map q := (Subgroup.map_sup M Q q).symm
      _ = (Op_p'p p G).map q := by rw [hQeq]
      _ = pCore p (G ⧸ M) := by
        simpa [Op_p'p, M, q] using
          (Subgroup.map_comap_eq_self_of_surjective
            (f := QuotientGroup.mk' (pPrimeCore p G))
            (h := QuotientGroup.mk'_surjective (pPrimeCore p G))
            (H := pCore p (G ⧸ pPrimeCore p G)))
  intro x hx
  have hqxcent : q x ∈ Subgroup.centralizer (Q.map q : Set (G ⧸ M)) := by
    rw [Subgroup.mem_centralizer_iff] at hx ⊢
    intro y hy
    rcases Subgroup.mem_map.mp hy with ⟨a, ha, rfl⟩
    exact congrArg q (hx a ha)
  have hqxcore : q x ∈ pCore p (G ⧸ M) := by
    let : Group.IsSolvable G := hsolv
    have hcoreQ : pPrimeCore p (G ⧸ M) = ⊥ := by
      simpa [M] using (pPrimeCore_quotient_pPrimeCore_eq_bot (G := G) (p := p))
    have hsolvQ : Group.IsSolvable (G ⧸ M) :=
      Group.isSolvable_of_surjective (QuotientGroup.mk'_surjective M)
    have hcent :=
      centralizer_pCore_le_pCore_of_pPrimeCore_eq_bot
        (G := G ⧸ M) hsolvQ (p := p) hcoreQ
    have hqxcent' : q x ∈
        Subgroup.centralizer (pCore p (G ⧸ M) : Set (G ⧸ M)) := by
      rw [← hQmap]
      exact hqxcent
    simpa [M, q] using hcent hqxcent'
  simpa [Op_p'p, M, q] using hqxcore

/-- An element of order `p` centralizing a Sylow `p`-subgroup belongs to that
Sylow subgroup. -/
public theorem theorem4b_order_p_mem_sylow_of_mem_centralizer
    {G : Type u} [Group G] {p : ℕ} [Fact p.Prime]
    (P : Sylow p G) {x : G}
    (hxcent : x ∈ Subgroup.centralizer ((P : Subgroup G) : Set G))
    (hxorder : orderOf x = p) :
    x ∈ (P : Subgroup G) := by
  let Z : Subgroup G := Subgroup.zpowers x
  have hZp : IsPGroup p Z := by
    refine IsPGroup.of_card (p := p) (G := Z) (n := 1) ?_
    simp [Z, Nat.card_zpowers, hxorder]
  have hZnormP : Z ≤ Subgroup.normalizer ((P : Subgroup G) : Set G) := by
    simpa [Z] using
      (Subgroup.zpowers_le.mpr
        (centralizer_le_normalizer (P : Subgroup G) hxcent))
  have hsupP : IsPGroup p ((P : Subgroup G) ⊔ Z : Subgroup G) :=
    IsPGroup.to_sup_of_normal_left' P.isPGroup hZp hZnormP
  have hsupEq : (P : Subgroup G) ⊔ Z = (P : Subgroup G) :=
    P.maximal_isPGroup.eq_of_ge hsupP le_sup_left
  have hxZ : x ∈ Z := by simp [Z]
  have hxSup : x ∈ ((P : Subgroup G) ⊔ Z : Subgroup G) :=
    (show Z ≤ (P : Subgroup G) ⊔ Z from le_sup_right) hxZ
  rwa [hsupEq] at hxSup

/-- Ambient normalization of a subgroup transports to normalization of its
pullback to an ambient subgroup. -/
public theorem theorem4b_subgroupOf_le_normalizer_of_map_le_normalizer
    {X : Type u} [Group X] {D T : Subgroup X} {A : Subgroup D}
    (hA : A.map D.subtype ≤ Subgroup.normalizer (T : Set X)) :
    A ≤ Subgroup.normalizer ((T.subgroupOf D) : Set D) := by
  intro a ha
  have haMap : (a : X) ∈ A.map D.subtype :=
    Subgroup.mem_map.mpr ⟨a, ha, rfl⟩
  have haNorm : (a : X) ∈ Subgroup.normalizer (T : Set X) := hA haMap
  rw [Subgroup.mem_normalizer_iff]
  intro x
  constructor
  · intro hx
    have hxT : (x : X) ∈ T := by
      change (x : X) ∈ T at hx
      exact hx
    have hconjT := (Subgroup.mem_normalizer_iff.mp haNorm (x : X)).mp hxT
    change ((a * x * a⁻¹ : D) : X) ∈ T
    simpa using hconjT
  · intro hx
    have hxConjT : (a : X) * (x : X) * (a : X)⁻¹ ∈ T := by
      change ((a * x * a⁻¹ : D) : X) ∈ T at hx
      exact hx
    have hxT := (Subgroup.mem_normalizer_iff.mp haNorm (x : X)).mpr hxConjT
    change (x : X) ∈ T
    exact hxT

/-- The successive characteristic cores defining `theta(E)` are normalized
by `E`. -/
public theorem theorem4b_section7_theta_le_normalizer
    {X : Type u} [Group X] [Finite X] {p : ℕ} [Fact p.Prime]
    (E : Subgroup X) :
    E ≤ Subgroup.normalizer (corollary64Theta p E : Set X) := by
  let O : Subgroup X := corollary64OddCore E
  let T : Subgroup X := corollary64Theta p E
  have : (twoPrimeCore E).Characteristic := by
    simpa [twoPrimeCore] using
      (pPrimeCore_characteristic (p := 2) (G := E))
  have hNormENormO : Subgroup.normalizer (E : Set X) ≤
      Subgroup.normalizer (O : Set X) := by
    simpa [O, corollary64OddCore] using
      (section8_normalizer_map_subtype_le_of_characteristic
        (H := E) (K := twoPrimeCore E))
  have hNormONormT : Subgroup.normalizer (O : Set X) ≤
      Subgroup.normalizer (T : Set X) := by
    simpa [T, corollary64Theta] using
      (section8_normalizer_map_subtype_le_of_characteristic
        (H := O) (K := pPrimeCore p O))
  exact Subgroup.le_normalizer.trans (hNormENormO.trans hNormONormT)

/-- If a set and its centralizer lie in `E`, then the subgroup it generates
and the centralizer of that generated subgroup lie in `E`.  This is the
closure step converting `(7C)` into `W₁ C_D(W₁) ≤ E`. -/
public theorem theorem4b_closure_sup_centralizer_le
    {G : Type u} [Group G] {K : Set G} {E : Subgroup G}
    (hKE : K ⊆ E)
    (hcent : Subgroup.centralizer K ≤ E) :
    Subgroup.closure K ⊔
      Subgroup.centralizer (Subgroup.closure K : Set G) ≤ E := by
  apply sup_le
  · rw [Subgroup.closure_le]
    exact hKE
  · simpa [Subgroup.centralizer_closure] using hcent

/-- Lemma 7.6, in the exact subgroup form consumed after `(7C)`.

Here `W` is the subgroup `W₁ ≤ D`, and the last hypothesis is the source
containment `W₁ C_D(W₁) ≤ E`, with a subgroup product represented by `⊔`.
Since `D` has odd order, `O₂'(D) = D`, so the source auxiliary group
`D₁ = W₁ O₂'(D)` is simply `D`.  The proof constructs the required Sylow
subgroup, verifies the Thompson--Bender centralizer and coprimality hypotheses,
and concludes `theta(E) ≤ theta(D)`. -/
public theorem theorem4b_lemma76_of_pgroup_centralizer_le_E
    {X : Type u} [Group X] [Finite X] {p : ℕ} [Fact p.Prime]
    {D E : Subgroup X}
    (hpodd : p ≠ 2)
    (hDodd : Odd (Nat.card D))
    (hED : E ≤ D)
    (W : Subgroup D)
    (hWp : IsPGroup p W)
    (hHE : W ⊔ Subgroup.centralizer (W : Set D) ≤ E.subgroupOf D) :
    corollary64Theta p E ≤ corollary64Theta p D := by
  classical
  let OE : Subgroup X := corollary64OddCore E
  let ThetaE : Subgroup X := corollary64Theta p E
  have hOE : OE ≤ E := by
    simpa [OE, corollary64OddCore] using
      (Subgroup.map_subtype_le (twoPrimeCore E))
  have hThetaEOE : ThetaE ≤ OE := by
    simpa [ThetaE, OE, corollary64Theta] using
      (Subgroup.map_subtype_le (pPrimeCore p OE))
  have hThetaED : ThetaE ≤ D := hThetaEOE.trans (hOE.trans hED)
  let K : Subgroup D := ThetaE.subgroupOf D
  let H : Subgroup D := W ⊔ Subgroup.centralizer (W : Set D)
  have hWH : W ≤ H := by exact le_sup_left
  let WH : Subgroup H := W.subgroupOf H
  have hWHp : IsPGroup p WH :=
    hWp.of_equiv (Subgroup.subgroupOfEquivOfLe hWH).symm
  obtain ⟨R, hWHR⟩ := hWHp.exists_le_sylow
  let A : Subgroup D := (R : Subgroup H).map H.subtype
  have hWR : W ≤ A := by
    intro w hw
    let wH : H := ⟨w, hWH hw⟩
    apply Subgroup.mem_map.mpr
    refine ⟨wH, ?_, rfl⟩
    exact hWHR (by
      change (w : D) ∈ W
      exact hw)
  have hAp : IsPGroup p A := by
    exact R.isPGroup.map H.subtype
  have hcentral :
      ∀ x : D,
        x ∈ Subgroup.centralizer (A : Set D) →
          orderOf x = p → x ∈ A := by
    intro x hxcent hxorder
    have hxWcent : x ∈ Subgroup.centralizer (W : Set D) := by
      rw [Subgroup.mem_centralizer_iff]
      intro w hw
      apply Subgroup.mem_centralizer_iff.mp hxcent w
      exact hWR hw
    have hxH : x ∈ H := by
      exact (show Subgroup.centralizer (W : Set D) ≤ H from le_sup_right) hxWcent
    let xH : H := ⟨x, hxH⟩
    have hxHcent : xH ∈ Subgroup.centralizer ((R : Subgroup H) : Set H) := by
      rw [Subgroup.mem_centralizer_iff]
      intro y hy
      apply Subtype.ext
      apply Subgroup.mem_centralizer_iff.mp hxcent (y : D)
      exact Subgroup.mem_map.mpr ⟨y, hy, rfl⟩
    have hxorderH : orderOf xH = p := by
      simpa [xH, Subgroup.orderOf_coe] using hxorder
    have hxR : xH ∈ (R : Subgroup H) :=
      theorem4b_order_p_mem_sylow_of_mem_centralizer R hxHcent hxorderH
    exact Subgroup.mem_map.mpr ⟨xH, hxR, rfl⟩
  have hHmap : H.map D.subtype ≤
      Subgroup.normalizer (ThetaE : Set X) := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨y, hyH, rfl⟩
    have hyEsub : y ∈ E.subgroupOf D := hHE (by simpa [H] using hyH)
    have hyE : ((y : D) : X) ∈ E := by
      exact hyEsub
    exact theorem4b_section7_theta_le_normalizer E hyE
  have hHnorm : H ≤ Subgroup.normalizer (K : Set D) := by
    simpa [K, ThetaE] using
      (theorem4b_subgroupOf_le_normalizer_of_map_le_normalizer hHmap)
  have hAnorm : A ≤ Subgroup.normalizer (K : Set D) := by
    exact (Subgroup.map_subtype_le (R : Subgroup H)).trans hHnorm
  have hThetaCard : Nat.card ThetaE = Nat.card (pPrimeCore p OE) := by
    simpa [ThetaE, OE, corollary64Theta] using
      (Subgroup.card_map_of_injective
        (K := pPrimeCore p OE) (f := OE.subtype) OE.subtype_injective)
  have hThetaCop : Nat.Coprime p (Nat.card ThetaE) := by
    rw [hThetaCard]
    exact pPrimeCore_coprime_card (p := p) (G := OE)
  have hKCard : Nat.card K = Nat.card ThetaE := by
    simpa [K] using
      (Nat.card_congr (Subgroup.subgroupOfEquivOfLe hThetaED).toEquiv)
  obtain ⟨n, hACard⟩ := hAp.exists_card_eq
  have hKACop : Nat.Coprime (Nat.card K) (Nat.card A) := by
    rw [hKCard, hACard]
    exact hThetaCop.symm.pow_right n
  have hKinfA : K ⊓ A = ⊥ :=
    disjoint_iff.mp (Subgroup.disjoint_of_coprime_natCard hKACop)
  have hsolvD : Group.IsSolvable D := odd_order_theorem D hDodd
  have hconstrained : PConstrainedGroup (G := D) p :=
    theorem4b_pConstrainedGroup_of_solvable hsolvD p
  have hKcore : K ≤ pPrimeCore p D :=
    thompson_bender_signalizer_lemma hpodd hconstrained hAp hcentral
      hAnorm hKinfA
  have hmap : K.map D.subtype ≤ (pPrimeCore p D).map D.subtype :=
    Subgroup.map_mono hKcore
  have hKmap : K.map D.subtype = ThetaE := by
    simp [K, Subgroup.subgroupOf_map_subtype, inf_eq_left.mpr hThetaED]
  have hOtop : twoPrimeCore D = ⊤ := by
    apply top_unique
    change (⊤ : Subgroup D) ≤ pPrimeCore 2 D
    exact le_sSup ⟨inferInstance, by simpa using hDodd.coprime_two_left⟩
  have hOddCoreD : corollary64OddCore D = D := by
    dsimp [corollary64OddCore]
    rw [hOtop]
    simpa [MonoidHom.range_eq_map] using
      (Subgroup.range_subtype (H := D))
  rw [hKmap] at hmap
  change ThetaE ≤ corollary64Theta p D
  rw [corollary64Theta, hOddCoreD]
  exact hmap

end CFSG.BenderSuzuki
