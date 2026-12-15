/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/SE/IG1114.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_6_2
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.V.theorem_8_14
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.FinalTheorem
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Frattini.CoprimeAction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Frattini.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Cardinalities
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CoprimeHall
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Invariant
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Quotient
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
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ElementaryAbelianAction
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
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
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
public import Mathlib.Algebra.Polynomial.SpecificDegree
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
public import Mathlib.GroupTheory.GroupAction.Quotient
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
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
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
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
public import Mathlib.Tactic.TypeStar

namespace CFSG
end CFSG
open CFSG

/-!
# The cross-characteristic core of `[IG; 11.14(i)]`

This file proves the exact part of `[IG; 11.14(i)]` used in Sections 9 and 10
of the Bender--Suzuki argument.  It follows the source proof: pass to the
Frattini quotient of the target `p`-group, use coprime fixed-point lifting,
apply the Hall--Higman representation theorem, and lift triviality through the
Frattini subgroup.
-/

noncomputable section

open scoped Pointwise IsMulCommutative

namespace CFSG.BenderSuzuki

set_option maxHeartbeats 1000000

/-- Cross-characteristic contrapositive of `[IG; 11.14(i)]`.

The actor is `S = A B`, with `A` normal, `B` of prime order, and
`A = [B,A]`.  If `B` has no nonidentity fixed point on the target `p`-group
and the actor and target have coprime orders, then `A` acts trivially on the
target. -/
public theorem ig1114_i_actsTrivially_of_fixedPointSubgroup_eq_bot
    {S T : Type*} [Group S] [Finite S] [Group T] [Finite T]
    [MulDistribMulAction S T]
    {p : ℕ} [Fact p.Prime]
    (A B : Subgroup S)
    (hT : IsPGroup p T)
    (hoddS : Odd (Nat.card S))
    (hA_normal : A.Normal)
    (hAB : A.IsComplement' B)
    (hcopAB : Nat.Coprime (Nat.card A) (Nat.card B))
    (hB_prime : Nat.Prime (Nat.card B))
    (hcopST : Nat.Coprime (Nat.card S) (Nat.card T))
    (hcomm : ⁅B, A⁆ = A)
    (hfixB : fixedPointSubgroup (↥B) T = ⊥) :
    ActsTrivially (A := ↥A) (G := T) := by
  classical
  let : Fact (IsPGroup p T) := ⟨hT⟩
  by_cases hTnon : Nontrivial T
  · let : Nontrivial T := hTnon
    let Phi : Subgroup T := frattini T
    let : Phi.Characteristic := frattini_characteristic
    let : Phi.Normal := inferInstance
    let hPhiInvS : IsInvariant S T Phi :=
      isInvariant_of_characteristic (A := S) (G := T) Phi
    let : MulDistribMulAction S (T ⧸ Phi) :=
      quotientMulDistribMulAction (A := S) (G := T) Phi hPhiInvS
    let : IsElementaryAbelian p (T ⧸ Phi) :=
      isElementaryAbelian_quotient_frattini (R := T) (p := p)
    let rho : Representation (ZMod p) S (Additive (T ⧸ Phi)) :=
      Theory.Representation.ofElementaryAbelianAction
        (A := S) (G := T ⧸ Phi) (p := p)
    have hAcopT : Nat.Coprime (Nat.card A) (Nat.card T) :=
      Nat.Coprime.of_dvd_left (Subgroup.card_subgroup_dvd_card A) hcopST
    have hBcopT : Nat.Coprime (Nat.card B) (Nat.card T) :=
      Nat.Coprime.of_dvd_left (Subgroup.card_subgroup_dvd_card B) hcopST
    let : Group.IsNilpotent T := hT.isNilpotent
    have hsolvT : Group.IsSolvable T := by infer_instance
    let hPhiInvB : IsInvariant (↥B) T Phi :=
      isInvariant_of_characteristic (A := ↥B) (G := T) Phi
    have hfixBq : fixedPointSubgroup (↥B) (T ⧸ Phi) = ⊥ := by
      have heq :=
        fixedPointSubgroup_quotient_eq_map_of_solvable_coprime
          (G := T) (A := ↥B) hsolvT hBcopT Phi hPhiInvB
      rw [heq, hfixB]
      simp
    obtain ⟨n, hTcard⟩ := hT.exists_card_eq
    have hn : n ≠ 0 := by
      intro hn
      have hcardOne : Nat.card T = 1 := by simpa [hn] using hTcard
      exact (Finite.one_lt_card_iff_nontrivial.mpr hTnon).ne hcardOne.symm
    have hpDvdT : p ∣ Nat.card T := by
      rw [hTcard]
      exact dvd_pow_self p hn
    have hpCopS : Nat.Coprime p (Nat.card S) :=
      Nat.Coprime.of_dvd_left hpDvdT hcopST.symm
    have hchar :
        ringChar (ZMod p) = 0 ∨
          Nat.Prime (ringChar (ZMod p)) ∧
            Nat.Coprime (ringChar (ZMod p)) (Nat.card S) := by
      right
      rw [ZMod.ringChar_zmod_n]
      exact ⟨Fact.out, hpCopS⟩
    have hsolvS : Group.IsSolvable S := odd_order_theorem S hoddS
    have hfixRho : rho.fixedSubspace B = ⊥ := by
      exact
        theorem_3_7_fixedSubspace_eq_bot_of_fixedPointSubgroup_eq_bot B hfixBq
    have hcommCent : ⁅B, A⁆ ≤ rho.centralizerIn A :=
      theorem_3_4 A B rho hsolvS hoddS hA_normal hAB hcopAB hB_prime
        hchar hfixRho
    have hACent : A ≤ rho.centralizerIn A := by
      intro x hx
      apply hcommCent
      simpa [hcomm] using hx
    have hfixAq : fixedPointSubgroup (↥A) (T ⧸ Phi) = ⊤ :=
      theorem_3_7_fixedPointSubgroup_eq_top_of_le_centralizerIn A hACent
    have htrivq : ActsTrivially (A := ↥A) (G := T ⧸ Phi) := by
      intro a x
      have hx : x ∈ fixedPointSubgroup (↥A) (T ⧸ Phi) := by
        simp [hfixAq]
      rw [FixedPoints.mem_subgroup] at hx
      exact hx a
    have hsupA :
        fixedPointSubgroup (↥A) T ⊔
            commutatorAction (A := ↥A) (G := T) = ⊤ :=
      fixedPointSubgroup_sup_commutatorAction_eq_top_of_solvable_coprime
        hsolvT hAcopT
    exact
      actsTrivially_of_trivial_quotient_frattini_of_sup_eq_top
        (R := T) (A := ↥A) (p := p) hsupA
        (by simpa [Phi] using htrivq)
  · let : Subsingleton T := not_nontrivial_iff_subsingleton.mp hTnon
    intro a x
    exact Subsingleton.elim (a • x) x

/-- The nilpotent-target form of `[IG; 11.14(i)]`.

Each Sylow subgroup of a finite nilpotent target is characteristic.  The
prime-target theorem therefore applies to each Sylow subgroup, and the Sylow
subgroups generate the target. -/
public theorem ig1114_i_actsTrivially_of_nilpotent_fixedPointSubgroup_eq_bot
    {S T : Type*} [Group S] [Finite S] [Group T] [Finite T]
    [MulDistribMulAction S T]
    (A B : Subgroup S)
    (hTnil : Group.IsNilpotent T)
    (hoddS : Odd (Nat.card S))
    (hA_normal : A.Normal)
    (hAB : A.IsComplement' B)
    (hcopAB : Nat.Coprime (Nat.card A) (Nat.card B))
    (hB_prime : Nat.Prime (Nat.card B))
    (hcopST : Nat.Coprime (Nat.card S) (Nat.card T))
    (hcomm : ⁅B, A⁆ = A)
    (hfixB : fixedPointSubgroup (↥B) T = ⊥) :
    ActsTrivially (A := ↥A) (G := T) := by
  classical
  have htop_le : (⊤ : Subgroup T) ≤ fixedPointSubgroup (↥A) T := by
    rw [← Sylow.iSup_sylow_eq_top (G := T)]
    refine iSup_le fun q ↦ iSup_le fun hq ↦ ?_
    have hqprime : q.Prime := Nat.prime_of_mem_primeFactors hq
    let : Fact q.Prime := ⟨hqprime⟩
    let Q : Sylow q T := default
    have hQnormal : (Q : Subgroup T).Normal :=
      Group.IsNilpotent.sylow_normal hTnil q Q
    let : (Q : Subgroup T).Characteristic :=
      Sylow.characteristic_of_normal Q hQnormal
    let : IsInvariant S T (Q : Subgroup T) :=
      isInvariant_of_characteristic (A := S) (G := T) (Q : Subgroup T)
    have hfixBQ : fixedPointSubgroup (↥B) (Q : Subgroup T) = ⊥ := by
      rw [Subgroup.eq_bot_iff_forall]
      intro x hx
      have hxT : (x : T) ∈ fixedPointSubgroup (↥B) T := by
        rw [FixedPoints.mem_subgroup]
        intro b
        have hx' := hx
        rw [FixedPoints.mem_subgroup] at hx'
        exact congrArg Subtype.val (hx' b)
      rw [hfixB] at hxT
      exact Subtype.ext (by simpa using hxT)
    have hcopSQ : Nat.Coprime (Nat.card S) (Nat.card (Q : Subgroup T)) :=
      Nat.Coprime.of_dvd_right
        (Subgroup.card_subgroup_dvd_card (Q : Subgroup T)) hcopST
    have htrivQ : ActsTrivially (A := ↥A) (G := (Q : Subgroup T)) :=
      ig1114_i_actsTrivially_of_fixedPointSubgroup_eq_bot
        A B Q.isPGroup hoddS hA_normal hAB hcopAB hB_prime hcopSQ
          hcomm hfixBQ
    intro x hx
    rw [FixedPoints.mem_subgroup]
    intro a
    let xQ : (Q : Subgroup T) := ⟨x, hx⟩
    exact congrArg Subtype.val (htrivQ a xQ)
  intro a x
  have hx : x ∈ fixedPointSubgroup (↥A) T := htop_le (by simp)
  rw [FixedPoints.mem_subgroup] at hx
  exact hx a

/-- Coprime action gives the standard identity
`[[R,P],P] = [R,P]` whenever `P` normalizes `R`. -/
public theorem ig1114_commutator_idempotent_of_coprime
    {X : Type*} [Group X] [Finite X]
    (R P : Subgroup X)
    (hcopPR : Nat.Coprime (Nat.card P) (Nat.card R))
    (hPnormR : P ≤ Subgroup.normalizer (R : Set X)) :
    ⁅⁅R, P⁆, P⁆ = ⁅R, P⁆ := by
  let A0 : Subgroup X := ⁅R, P⁆
  let : Subgroup.Normalizes P R := ⟨hPnormR⟩
  have hA0leR : A0 ≤ R := by
    rw [Subgroup.commutator_le]
    intro r hr p hp
    have hpnorm : p ∈ Subgroup.normalizer (R : Set X) := hPnormR hp
    have hconj : p * r⁻¹ * p⁻¹ ∈ R :=
      (Subgroup.mem_normalizer_iff.mp hpnorm r⁻¹).1 (R.inv_mem hr)
    simpa [A0, commutatorElement_def, mul_assoc] using R.mul_mem hr hconj
  have hA0normRP : (A0.subgroupOf (R ⊔ P)).Normal := by
    apply (Subgroup.normal_subgroupOf_iff_le_normalizer
      (show A0 ≤ R ⊔ P from hA0leR.trans le_sup_left)).2
    exact (Subgroup.normal_subgroupOf_iff_le_normalizer
      (commutator_le_sup R P)).1 (commutator_normal_in_sup R P) |>.trans le_rfl
  have hPnormA0 : P ≤ Subgroup.normalizer (A0 : Set X) := by
    have hRPnormA0 : R ⊔ P ≤ Subgroup.normalizer (A0 : Set X) :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer
        (show A0 ≤ R ⊔ P from hA0leR.trans le_sup_left)).mp hA0normRP
    exact le_sup_right.trans hRPnormA0
  let C : Subgroup R := commutatorAction (A := ↥P) (G := ↥R)
  let : IsInvariant (↥P) (↥R) C := by
    simpa [C] using commutatorAction_isInvariant (G := ↥R) (A := ↥P)
  have hCmap : C.map R.subtype = A0 := by
    simpa [C, A0] using
      commutatorAction_subgroup_conj_map_eq_commutator R P hPnormR
  have hC2 : commutatorAction₂ (A := ↥P) (G := ↥R) = C := by
    simpa [C] using commutatorAction₂_eq_commutatorAction_of_coprime
      (G := ↥R) (A := ↥P) hcopPR
  have hDmap :
      (commutatorAction (A := ↥P) (G := ↥C)).map C.subtype = C := by
    calc
      (commutatorAction (A := ↥P) (G := ↥C)).map C.subtype =
          commutatorAction₂ (A := ↥P) (G := ↥R) := by
            simpa [C] using commutatorAction_map_subtype_eq_commutatorAction₂
              (G := ↥R) (A := ↥P)
      _ = C := hC2
  have hDtop : commutatorAction (A := ↥P) (G := ↥C) = ⊤ := by
    apply eq_top_iff.2
    intro x _hx
    have hxmap : (x : R) ∈
        (commutatorAction (A := ↥P) (G := ↥C)).map C.subtype := by
      rw [hDmap]
      exact x.property
    rcases Subgroup.mem_map.mp hxmap with ⟨y, hy, hyx⟩
    have hy_eq_x : y = x := C.subtype_injective hyx
    simpa [hy_eq_x] using hy
  let : Subgroup.Normalizes P A0 := ⟨hPnormA0⟩
  let e : C ≃* A0 :=
    (Subgroup.equivMapOfInjective C R.subtype R.subtype_injective).trans
      (MulEquiv.subgroupCongr hCmap)
  have he_coe (c : C) : ((e c : A0) : X) = ((c : R) : X) := by
    simp [e, Subgroup.coe_equivMapOfInjective_apply]
  have he_smul (a : P) (c : C) : e (a • c) = a • e c := by
    apply Subtype.ext
    rw [he_coe]
    change ((a • (c : R) : R) : X) = ((a • e c : A0) : X)
    simp [Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe, he_coe]
  have hmapD :
      (commutatorAction (A := ↥P) (G := ↥C)).map e.toMonoidHom =
        commutatorAction (A := ↥P) (G := ↥A0) := by
    rw [commutatorAction_eq_closure, commutatorAction_eq_closure]
    rw [MonoidHom.map_closure]
    congr 1
    ext z
    constructor
    · rintro ⟨y, ⟨a, c, rfl⟩, rfl⟩
      refine ⟨a, e c, ?_⟩
      simp [he_smul]
    · rintro ⟨a, x, rfl⟩
      let c : C := e.symm x
      refine ⟨c⁻¹ * (a • c), ⟨a, c, rfl⟩, ?_⟩
      simp [he_smul, c]
  have hAtop : commutatorAction (A := ↥P) (G := ↥A0) = ⊤ := by
    rw [← hmapD, hDtop]
    exact Subgroup.map_top_of_surjective e.toMonoidHom e.surjective
  have hAmap :
      (commutatorAction (A := ↥P) (G := ↥A0)).map A0.subtype =
        ⁅A0, P⁆ :=
    commutatorAction_subgroup_conj_map_eq_commutator A0 P hPnormA0
  have hAeq : ⁅A0, P⁆ = A0 := by
    symm
    calc
      A0 = (⊤ : Subgroup A0).map A0.subtype := by
        ext x
        simp
      _ = (commutatorAction (A := ↥P) (G := ↥A0)).map A0.subtype := by
        rw [hAtop]
      _ = ⁅A0, P⁆ := hAmap
  simpa [A0] using hAeq

/-- A prime-order subgroup acting fixed-point-freely by conjugation makes the
target subgroup nilpotent. -/
public theorem ig1114_nilpotent_of_prime_fixedPointFree
    {X : Type*} [Group X] [Finite X]
    (K P : Subgroup X)
    (hPnormK : P ≤ Subgroup.normalizer (K : Set X))
    (hPprime : Nat.Prime (Nat.card P))
    (hfix : subgroupCentralizerIn K P = ⊥) :
    Group.IsNilpotent K := by
  have hPne : P ≠ ⊥ := by
    intro hPbot
    exact hPprime.ne_one (by simp [hPbot])
  obtain ⟨x, hxne⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hPne
  have hxneX : (x : X) ≠ 1 := by
    intro hx
    apply hxne
    exact Subtype.ext hx
  have hfixed : ∀ y : X, y ∈ P → y ≠ 1 →
      Subgroup.centralizer ({y} : Set X) ⊓ K = ⊥ := by
    intro y hyP hyne
    have hyneP : (⟨y, hyP⟩ : P) ≠ 1 := by
      intro h
      exact hyne (congrArg Subtype.val h)
    have hcent := theorem_3_7_elementCentralizer_eq_bot
      K P hPprime hfix ⟨y, hyP⟩ hyneP
    simpa [elementCentralizerIn, inf_comm] using hcent
  exact
    External.huppert_V_8_14_thompson_fixedPointFree_conjugation_nilpotent_subgroup
      K P hPnormK ⟨x, x.property, hxneX⟩ hfixed

/-- The subgroup-conjugation adapter for `[IG; 11.14(i)]`.

For `A₀ = [R,P]` the coprime-action identity gives `[A₀,P] = A₀`.
If `P` acts fixed-point-freely on `K`, Thompson's theorem makes `K`
nilpotent.  Applying the nilpotent-target form prime by prime then shows that
`A₀` centralizes `K`. -/
public theorem ig1114_i_commutator_le_centralizer_of_fixedPointFree
    {X : Type*} [Group X] [Finite X]
    (K R P : Subgroup X)
    (hPnormR : P ≤ Subgroup.normalizer (R : Set X))
    (hRPnormK : R ⊔ P ≤ Subgroup.normalizer (K : Set X))
    (hoddRP : Odd (Nat.card (R ⊔ P : Subgroup X)))
    (hcopPR : Nat.Coprime (Nat.card P) (Nat.card R))
    (hcopRK : Nat.Coprime (Nat.card R) (Nat.card K))
    (hcopPK : Nat.Coprime (Nat.card P) (Nat.card K))
    (hPprime : Nat.Prime (Nat.card P))
    (hfix : subgroupCentralizerIn K P = ⊥) :
    ⁅R, P⁆ ≤ Subgroup.centralizer (K : Set X) := by
  classical
  let A0 : Subgroup X := ⁅R, P⁆
  let S : Subgroup X := A0 ⊔ P
  have hA0leR : A0 ≤ R := by
    rw [Subgroup.commutator_le]
    intro r hr p hp
    have hpnorm : p ∈ Subgroup.normalizer (R : Set X) := hPnormR hp
    have hconj : p * r⁻¹ * p⁻¹ ∈ R :=
      (Subgroup.mem_normalizer_iff.mp hpnorm r⁻¹).1 (R.inv_mem hr)
    simpa [A0, commutatorElement_def, mul_assoc] using R.mul_mem hr hconj
  have hA0normRP : (A0.subgroupOf (R ⊔ P)).Normal := by
    apply (Subgroup.normal_subgroupOf_iff_le_normalizer
      (show A0 ≤ R ⊔ P from hA0leR.trans le_sup_left)).2
    exact (Subgroup.normal_subgroupOf_iff_le_normalizer
      (commutator_le_sup R P)).1 (commutator_normal_in_sup R P) |>.trans le_rfl
  have hPnormA0 : P ≤ Subgroup.normalizer (A0 : Set X) := by
    have hRPnormA0 : R ⊔ P ≤ Subgroup.normalizer (A0 : Set X) :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer
        (show A0 ≤ R ⊔ P from hA0leR.trans le_sup_left)).mp hA0normRP
    exact le_sup_right.trans hRPnormA0
  have hAeq : ⁅A0, P⁆ = A0 := by
    simpa [A0] using
      ig1114_commutator_idempotent_of_coprime R P hcopPR hPnormR
  have hPnormK : P ≤ Subgroup.normalizer (K : Set X) :=
    le_sup_right.trans hRPnormK
  have hKnil : Group.IsNilpotent K :=
    ig1114_nilpotent_of_prime_fixedPointFree K P hPnormK hPprime hfix
  have hSleRP : S ≤ R ⊔ P :=
    sup_le (hA0leR.trans le_sup_left) le_sup_right
  have hoddS : Odd (Nat.card S) :=
    hoddRP.of_dvd_nat (Subgroup.card_dvd_of_le hSleRP)
  let : Subgroup.Normalizes S K := ⟨hSleRP.trans hRPnormK⟩
  let AS : Subgroup S := A0.subgroupOf S
  let BS : Subgroup S := P.subgroupOf S
  have hASnormal : AS.Normal := by
    have hRPnormA0 : R ⊔ P ≤ Subgroup.normalizer (A0 : Set X) :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer
        (show A0 ≤ R ⊔ P from hA0leR.trans le_sup_left)).mp hA0normRP
    have hSnormA0 : S ≤ Subgroup.normalizer (A0 : Set X) :=
      hSleRP.trans hRPnormA0
    apply (Subgroup.normal_subgroupOf_iff_le_normalizer
      (show A0 ≤ S from le_sup_left)).2
    exact hSnormA0
  let : AS.Normal := hASnormal
  have hcopAB : Nat.Coprime (Nat.card AS) (Nat.card BS) := by
    simpa [AS, BS] using
      coprime_card_subgroupOf_sup_of_le A0 R P hA0leR hcopPR.symm
  have hAB : AS.IsComplement' BS := by
    have hdisj : Disjoint AS BS := by
      rw [disjoint_iff]
      exact (Disjoint.eq_bot (_root_.Subgroup.disjoint_of_coprime_natCard hcopAB))
    apply Subgroup.isComplement'_of_disjoint_and_mul_eq_univ hdisj
    have hsup : AS ⊔ BS = ⊤ := by
      rw [← Subgroup.subgroupOf_sup
        (A := A0) (A' := P) (B := S) le_sup_left le_sup_right]
      simp [S]
    calc
      (AS : Set S) * (BS : Set S) = ((AS ⊔ BS : Subgroup S) : Set S) :=
        (Subgroup.coe_mul_of_right_le_normalizer_left AS BS (by
          rw [Subgroup.normalizer_eq_top (H := AS)]
          exact le_top)).symm
      _ = ((⊤ : Subgroup S) : Set S) := by rw [hsup]
      _ = Set.univ := by simp
  have hBcard : Nat.card BS = Nat.card P := by
    simpa [BS] using natCard_subgroupOf_eq P S le_sup_right
  have hBprime : Nat.Prime (Nat.card BS) := by simpa [hBcard] using hPprime
  have hcopASK : Nat.Coprime (Nat.card AS) (Nat.card K) := by
    rw [show Nat.card AS = Nat.card A0 by
      simpa [AS] using natCard_subgroupOf_eq A0 S le_sup_left]
    exact Nat.Coprime.of_dvd_left (Subgroup.card_dvd_of_le hA0leR) hcopRK
  have hcopBSK : Nat.Coprime (Nat.card BS) (Nat.card K) := by
    rw [hBcard]
    exact hcopPK
  have hcopSK : Nat.Coprime (Nat.card S) (Nat.card K) := by
    rw [← hAB.card_mul_card]
    exact hcopASK.mul_left hcopBSK
  have hcomm : ⁅BS, AS⁆ = AS := by
    have hA0S : A0 ≤ S := by
      dsimp [S]
      exact le_sup_left
    have hPS : P ≤ S := by
      dsimp [S]
      exact le_sup_right
    apply Subgroup.map_injective S.subtype_injective
    rw [commutator_subgroupOf_map_eq S A0 P hA0S hPS]
    rw [Subgroup.commutator_comm, hAeq]
    change A0 = (A0.subgroupOf S).map S.subtype
    exact (Subgroup.map_subgroupOf_eq_of_le hA0S).symm
  have hfixBS : fixedPointSubgroup (↥BS) K = ⊥ := by
    rw [Subgroup.eq_bot_iff_forall]
    intro x hx
    have hxCent : (x : X) ∈ subgroupCentralizerIn K P := by
      refine ⟨x.property, ?_⟩
      change (x : X) ∈ Subgroup.centralizer (P : Set X)
      rw [Subgroup.mem_centralizer_iff]
      intro y hyP
      have hyS : y ∈ S := by
        dsimp [S]
        exact Subgroup.mem_sup_right hyP
      let yS : S := ⟨y, hyS⟩
      let b : BS := ⟨yS, hyP⟩
      have hx' := hx
      rw [FixedPoints.mem_subgroup] at hx'
      have hfixedx := hx' b
      change (b : S) • x = x at hfixedx
      have hval : y * (x : X) * y⁻¹ = (x : X) := by
        simpa [yS, b,
          Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe] using
          congrArg Subtype.val hfixedx
      have hmul := congrArg (fun z : X ↦ z * y) hval
      simpa [mul_assoc] using hmul
    rw [hfix] at hxCent
    have hxoneX : (x : X) = 1 := by simpa using hxCent
    have hxone : x = 1 := Subtype.ext hxoneX
    simp [hxone]
  have htriv : ActsTrivially (A := ↥AS) (G := K) :=
    ig1114_i_actsTrivially_of_nilpotent_fixedPointSubgroup_eq_bot
      AS BS hKnil hoddS hASnormal hAB hcopAB hBprime hcopSK hcomm hfixBS
  intro a haA0
  rw [Subgroup.mem_centralizer_iff]
  intro k hkK
  have haS : a ∈ S := by
    dsimp [S]
    exact Subgroup.mem_sup_left haA0
  let aS : S := ⟨a, haS⟩
  let aAS : AS := ⟨aS, haA0⟩
  let kK : K := ⟨k, hkK⟩
  have hfixed := htriv aAS kK
  change (aAS : S) • kK = kK at hfixed
  have hval : a * k * a⁻¹ = k := by
    simpa [aS, aAS, kK,
      Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe] using
      congrArg Subtype.val hfixed
  have hmul := congrArg (fun z : X ↦ z * a) hval
  have hak : a * k = k * a := by simpa [mul_assoc] using hmul
  exact hak.symm

end CFSG.BenderSuzuki
