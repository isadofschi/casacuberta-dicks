/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/Section9.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Hall.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Interfaces
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Lemma83
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Proposition84
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.StrongEmbeddingIntersections
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Theorem6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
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
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Mackey
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection10.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection11.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection12.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_14
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_16
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_18
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_19
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection13.PFsection13_Common
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_11_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_12
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_14
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_15
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_16
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Field
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Quotient
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_SourceData
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_CalT
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Correction
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_9_Delta
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_Conclusion
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_11
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection2.PFsection2_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection3.PFsection3_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_5_to_10
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection4.PFsection4_9
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_2
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_3
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_5
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection5.PFsection5_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_4
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_5_c
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_7
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection6.PFsection6_8
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_a
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection7.PFsection7_8_b
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection8.PFsection8_13
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection9.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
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
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.TypeStar
public import Mathlib.Algebra.Group.Subgroup.Ker

namespace CFSG
end CFSG
open CFSG

/-!
# Section 9: minimal normal supplements

The source fixes a subgroup `W` minimal subject to `W ◁ M` and
`W D = M`, then sets `E = W ∩ D`.  This file begins the Sections 9--11
argument by proving the structural facts that follow directly from that
choice.  The focal-subgroup and local-normalizer analysis of Lemmas 9.2--9.9
is layered on top of these facts.
-/

noncomputable section

namespace CFSG.BenderSuzuki

open PFAppendixIII PFchapter1section1
open scoped Pointwise

universe u

namespace IsMinimalNormalSupplement

/-- Source `(9B)`: if `W` is normal in `M` and `D ≤ M`, then
`E = W ∩ D` is normal in `D`. -/
public theorem inf_normal_in_right
    {X : Type u} [Group X]
    {M D W : Subgroup X}
    (hW : IsMinimalNormalSupplement M D W)
    (hDle : D ≤ M) :
    ((W ⊓ D).subgroupOf D).Normal := by
  rw [Subgroup.normal_subgroupOf_iff inf_le_right]
  intro w d hw hd
  have hWprop : IsNormalSupplement M D W := hW.prop
  refine ⟨?_, ?_⟩
  · exact (Subgroup.normal_subgroupOf_iff hWprop.le_M).mp
      hWprop.normal_in_M w d hw.1 (hDle hd)
  · exact D.mul_mem (D.mul_mem hd hw.2) (D.inv_mem hd)

/-- Minimality eliminates any smaller normal supplement of the same `D`. -/
public theorem eq_of_normalSupplement_le
    {X : Type u} [Group X]
    {M D W Q : Subgroup X}
    (hW : IsMinimalNormalSupplement M D W)
    (hQ : IsNormalSupplement M D Q)
    (hQW : Q ≤ W) :
    Q = W :=
  hW.eq_of_le hQ hQW

/-- A minimal normal supplement disjoint from `D` is already a normal
complement inside `M`. -/
public theorem isNormalComplementIn_of_disjoint
    {X : Type u} [Group X]
    {M D W : Subgroup X}
    (hW : IsMinimalNormalSupplement M D W)
    (hdisjoint : Disjoint W D) :
    IsNormalComplementIn M D W :=
  { le_M := hW.prop.le_M
    normal_in_M := hW.prop.normal_in_M
    sup_eq := hW.prop.sup_eq
    disjoint_D := hdisjoint }

end IsMinimalNormalSupplement

namespace IsNormalSupplement

/-- If `M = W D`, `D` has odd order, and `S` is a `2`-subgroup of `M`,
then `S` lies in the normal supplement `W`.  The proof passes to the
quotient by `W`: the factorization makes that quotient an odd divisor of
`D`, while the image of `S` is both odd and a `2`-group. -/
public theorem two_subgroup_le_of_odd
    {X : Type u} [Group X] [Finite X]
    {M D W S : Subgroup X}
    (hDle : D ≤ M) (hDodd : Odd (Nat.card D))
    (hW : IsNormalSupplement M D W)
    (hSle : S ≤ M) (hS2 : IsPGroup 2 S) :
    S ≤ W := by
  let WM : Subgroup M := W.subgroupOf M
  let DM : Subgroup M := D.subgroupOf M
  have : WM.Normal := by
    simpa [WM] using hW.normal_in_M
  let q : M →* M ⧸ WM := QuotientGroup.mk' WM
  have hsupM : WM ⊔ DM = ⊤ := by
    calc
      WM ⊔ DM = (W ⊔ D).subgroupOf M := by
        simpa [WM, DM] using
          (Subgroup.subgroupOf_sup (A := W) (A' := D) (B := M)
            hW.le_M hDle).symm
      _ = M.subgroupOf M := by
        simpa using congrArg (Subgroup.subgroupOf · M) hW.sup_eq
      _ = ⊤ := Subgroup.subgroupOf_self M
  have hWMmap : WM.map q = ⊥ := by
    apply (Subgroup.map_eq_bot_iff (H := WM) (f := q)).2
    simp [q]
  have hDMmap : DM.map q = ⊤ := by
    have htopmap : (⊤ : Subgroup M).map q = ⊤ := by
      rw [← MonoidHom.range_eq_map]
      exact MonoidHom.range_eq_top.mpr (QuotientGroup.mk'_surjective WM)
    calc
      DM.map q = ⊥ ⊔ DM.map q := (bot_sup_eq _).symm
      _ = WM.map q ⊔ DM.map q := by rw [hWMmap]
      _ = (WM ⊔ DM).map q := (Subgroup.map_sup _ _ _).symm
      _ = (⊤ : Subgroup M).map q := by rw [hsupM]
      _ = ⊤ := htopmap
  have hdiv : Nat.card (M ⧸ WM) ∣ Nat.card DM := by
    have hmapdiv : Nat.card (DM.map q) ∣ Nat.card DM :=
      Subgroup.card_map_dvd (H := DM) q
    simpa [hDMmap] using hmapdiv
  have hquotOdd : Odd (Nat.card (M ⧸ WM)) := by
    apply Odd.of_dvd_nat hDodd
    simpa [DM, natCard_subgroupOf_eq D M hDle] using hdiv
  let SM : Subgroup M := S.subgroupOf M
  have hSM2 : IsPGroup 2 SM :=
    hS2.of_equiv (Subgroup.subgroupOfEquivOfLe hSle).symm
  let Sbar : Subgroup (M ⧸ WM) := SM.map q
  have hSbar2 : IsPGroup 2 Sbar := by
    simpa [Sbar] using hSM2.map q
  have hSbarOdd : Odd (Nat.card Sbar) := by
    apply hquotOdd.of_dvd_nat
    simpa only [Subgroup.card_top] using
      (Subgroup.card_dvd_of_le (H := Sbar)
        (K := (⊤ : Subgroup (M ⧸ WM))) le_top)
  have hSbarCard : Nat.card Sbar = 1 := by
    rcases hSbar2.card_eq_or_dvd with hcard | htwo
    · exact hcard
    · exact False.elim (hSbarOdd.not_two_dvd_nat htwo)
  have hSbarBot : Sbar = ⊥ := Subgroup.card_eq_one.mp hSbarCard
  intro s hs
  have hsM : (⟨s, hSle hs⟩ : M) ∈ SM := hs
  have hqone : q ⟨s, hSle hs⟩ = 1 := by
    have : q ⟨s, hSle hs⟩ ∈ Sbar := Subgroup.mem_map_of_mem q hsM
    simpa [hSbarBot] using this
  have hsWM : (⟨s, hSle hs⟩ : M) ∈ WM :=
    (QuotientGroup.eq_one_iff (N := WM) (x := ⟨s, hSle hs⟩)).1 hqone
  exact hsWM

end IsNormalSupplement

namespace Proposition84NormalizerFactor

/-- Restrict the Proposition 8.4 normalizer factorization from `M` to a
normal supplement `W`.  Once the `2`-factor `S` lies in `W`, intersecting
the factorization with `W` replaces `N_D(Y)` by `N_{W \cap D}(Y)`. -/
public theorem normalizerIn_normalSupplement_eq_mul
    {X : Type u} [Group X] [Finite X]
    {M D W Y S : Subgroup X}
    (hS : Proposition84NormalizerFactor M D Y S)
    (hDle : D ≤ M) (hDodd : Odd (Nat.card D))
    (hW : IsNormalSupplement M D W) :
    (normalizerIn W Y : Set X) =
      (S : Set X) * (normalizerIn (W ⊓ D) Y : Set X) := by
  have hSW : S ≤ W :=
    hW.two_subgroup_le_of_odd hDle hDodd hS.le_M hS.isPGroup_two
  apply Set.Subset.antisymm
  · intro x hx
    have hxNM : x ∈ normalizerIn M Y := ⟨hW.le_M hx.1, hx.2⟩
    have hxprod : x ∈
        (S : Set X) * (normalizerIn D Y : Set X) := by
      change x ∈ (S : Set X) *
        ((D ⊓ Subgroup.normalizer (Y : Set X) : Subgroup X) : Set X)
      rw [← hS.normalizerIn_eq_mul]
      exact hxNM
    rw [Set.mem_mul] at hxprod ⊢
    rcases hxprod with ⟨s, hsS, d, hdD, hsd⟩
    have hdW : d ∈ W := by
      have hprodW : s * d ∈ W := by
        rw [hsd]
        exact hx.1
      have := W.mul_mem (W.inv_mem (hSW hsS)) hprodW
      simpa [mul_assoc] using this
    exact ⟨s, hsS, d, ⟨⟨hdW, hdD.1⟩, hdD.2⟩, hsd⟩
  · intro x hx
    rw [Set.mem_mul] at hx
    rcases hx with ⟨s, hsS, d, hdE, hsd⟩
    refine ⟨?_, ?_⟩
    · rw [← hsd]
      exact W.mul_mem (hSW hsS) hdE.1.1
    · rw [← hsd]
      exact (Subgroup.normalizer (Y : Set X)).mul_mem
        (hS.le_normalizerIn hsS).2 hdE.2

/-- For an odd prime `p`, the Proposition 8.4 `2`-factor belongs to the
`p'`-core of its normalizer inside a normal supplement. -/
public theorem le_pPrimeCore_normalizerIn_of_odd
    {X : Type u} [Group X] [Finite X]
    {M D W Y S : Subgroup X} {p : ℕ} [Fact p.Prime]
    (hS : Proposition84NormalizerFactor M D Y S)
    (hDle : D ≤ M) (hDodd : Odd (Nat.card D))
    (hW : IsNormalSupplement M D W) (hpOdd : Odd p) :
    S ≤ (pPrimeCore p (normalizerIn W Y)).map
      (normalizerIn W Y).subtype := by
  let NM : Subgroup X := normalizerIn M Y
  let NW : Subgroup X := normalizerIn W Y
  have hSW : S ≤ W :=
    hW.two_subgroup_le_of_odd hDle hDodd hS.le_M hS.isPGroup_two
  have hSNW : S ≤ NW := by
    intro s hs
    exact ⟨hSW hs, (hS.le_normalizerIn hs).2⟩
  have hNWNM : NW ≤ NM := by
    intro n hn
    exact ⟨hW.le_M hn.1, hn.2⟩
  let SNW : Subgroup NW := S.subgroupOf NW
  have hSNWnormal : SNW.Normal := by
    apply (Subgroup.normal_subgroupOf_iff hSNW).2
    intro s n hs hn
    exact (Subgroup.normal_subgroupOf_iff hS.le_normalizerIn).1
      hS.normal_in_normalizerIn s n hs (hNWNM hn)
  have hpne2 : p ≠ 2 := by
    intro h
    subst p
    exact (by decide : ¬ Odd 2) hpOdd
  obtain ⟨n, hn⟩ := hS.isPGroup_two.exists_card_eq
  have hpcop : Nat.Coprime p (Nat.card S) := by
    rw [hn]
    exact ((Nat.coprime_primes (Fact.out : Nat.Prime p)
      Nat.prime_two).2 hpne2).pow_right n
  have hSNWcop : Nat.Coprime p (Nat.card SNW) := by
    simpa [SNW, natCard_subgroupOf_eq S NW hSNW] using hpcop
  have hcore : SNW ≤ pPrimeCore p NW :=
    le_sSup ⟨hSNWnormal, hSNWcop⟩
  intro s hs
  exact Subgroup.mem_map.mpr
    ⟨⟨s, hSNW hs⟩, hcore hs, rfl⟩

/-- The exact contradiction to source `(9E)` supplied by Proposition 8.4:
inside a normal supplement, the normalizer is the product of its `p'`-core
and the normalizer inside `W \cap D`. -/
public theorem normalizerIn_normalSupplement_eq_pPrimeCore_mul
    {X : Type u} [Group X] [Finite X]
    {M D W Y S : Subgroup X} {p : ℕ} [Fact p.Prime]
    (hS : Proposition84NormalizerFactor M D Y S)
    (hDle : D ≤ M) (hDodd : Odd (Nat.card D))
    (hW : IsNormalSupplement M D W) (hpOdd : Odd p) :
    (normalizerIn W Y : Set X) =
      (((pPrimeCore p (normalizerIn W Y)).map
        (normalizerIn W Y).subtype : Subgroup X) : Set X) *
        (normalizerIn (W ⊓ D) Y : Set X) := by
  let O : Subgroup X :=
    (pPrimeCore p (normalizerIn W Y)).map
      (normalizerIn W Y).subtype
  have hSO : S ≤ O := by
    simpa [O] using hS.le_pPrimeCore_normalizerIn_of_odd
      hDle hDodd hW hpOdd
  have hfactor := hS.normalizerIn_normalSupplement_eq_mul
    hDle hDodd hW
  apply Set.Subset.antisymm
  · intro x hx
    have hxprod : x ∈
        (S : Set X) * (normalizerIn (W ⊓ D) Y : Set X) := by
      rw [← hfactor]
      exact hx
    rw [Set.mem_mul] at hxprod ⊢
    rcases hxprod with ⟨s, hsS, e, he, hse⟩
    exact ⟨s, hSO hsS, e, he, hse⟩
  · intro x hx
    rw [Set.mem_mul] at hx
    rcases hx with ⟨o, ho, e, he, hoe⟩
    refine ⟨?_, ?_⟩
    · rw [← hoe]
      exact W.mul_mem
        ((Subgroup.map_subtype_le (pPrimeCore p
          (normalizerIn W Y)) ho).1) he.1.1
    · rw [← hoe]
      exact (Subgroup.normalizer (Y : Set X)).mul_mem
        ((Subgroup.map_subtype_le (pPrimeCore p
          (normalizerIn W Y)) ho).2) he.2

end Proposition84NormalizerFactor

namespace IsStronglyEmbedded

/-- Proposition 8.4 rules out source `(9E)` for any subgroup `Y` that has
a nontrivial subnormal subgroup with nontrivial Peterfalvi normalizer.  This
is the checked normalizer calculation used in Lemma 9.4. -/
public theorem proposition84_normalizerIn_eq_pPrimeCore_mul
    {X : Type u} [Group X] [Finite X]
    {M W Y Y₁ : Subgroup X} {t : X} {p : ℕ} [Fact p.Prime]
    (hM : IsStronglyEmbedded M) (htM : t ∉ M)
    (d83 : Lemma83Data M t)
    (h84 : Proposition84Statement M t d83.u)
    (hYV :
      Y ≤ (M ⊓ rightConjugate M t) ⊓
        Subgroup.centralizer ({t} : Set X))
    (hY₁ : Y₁ ≠ ⊥) (hY₁Y : Y₁ ≤ Y)
    (hsubnormal : (Y₁.subgroupOf Y).IsSubnormal)
    (hI : HasNontrivialPeterfalviNormalizer
      (M ⊓ rightConjugate M t) t Y₁)
    (hW : IsNormalSupplement M (M ⊓ rightConjugate M t) W)
    (hpOdd : Odd p) :
    (normalizerIn W Y : Set X) =
      (((pPrimeCore p (normalizerIn W Y)).map
        (normalizerIn W Y).subtype : Subgroup X) : Set X) *
        (normalizerIn (W ⊓ (M ⊓ rightConjugate M t)) Y : Set X) := by
  obtain ⟨S, hS⟩ := h84.exists_factor d83 hYV hY₁ hY₁Y
    hsubnormal hI
  exact hS.normalizerIn_normalSupplement_eq_pPrimeCore_mul
    inf_le_left (hM.inf_rightConjugate_card_odd htM) hW hpOdd

/-- In the Section 9 setup, `E = W ∩ D` has odd order because it is a
subgroup of the distinct-conjugate intersection `D = M ∩ M^t`. -/
public theorem minimalNormalSupplement_inf_right_card_odd
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M) (htM : t ∉ M) :
    Odd (Nat.card
      (W ⊓ (M ⊓ rightConjugate M t) : Subgroup X)) := by
  apply Odd.of_dvd_nat (hM.inf_rightConjugate_card_odd htM)
  exact Subgroup.card_dvd_of_le inf_le_right

/-- The Odd Order Theorem gives the solvability assertion following source
`(9B)`. -/
public theorem minimalNormalSupplement_inf_right_solvable
    {X : Type u} [Group X] [Finite X]
    {M W : Subgroup X} {t : X}
    (hM : IsStronglyEmbedded M) (htM : t ∉ M) :
    Group.IsSolvable
      (W ⊓ (M ⊓ rightConjugate M t) : Subgroup X) := by
  exact odd_order_theorem _
    (hM.minimalNormalSupplement_inf_right_card_odd htM)

end IsStronglyEmbedded

end CFSG.BenderSuzuki
