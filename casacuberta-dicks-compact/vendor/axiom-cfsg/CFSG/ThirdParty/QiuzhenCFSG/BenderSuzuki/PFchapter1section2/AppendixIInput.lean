/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/BenderSuzuki/PFchapter1section2/AppendixIInput.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_6_2
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.V.theorem_8_14
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixI.proposition_1
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_3
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_4_b
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.proposition_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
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
# Chapter I, Section 2, Proposition 3: Appendix I input
-/

namespace CFSG.BenderSuzuki
namespace PFchapter1section2

open PFchapter1section1 PFAppendixIII

/-- The canonical Section 2 subgroup `W`, defined before `K` is known to be a
subgroup, has the centralizer description used in the proof of Proposition 2. -/
public theorem peterfalvi_chapter1_section2_canonical_W_eq_D_centralizer_involutions
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q V W : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hV_eq : V = peterfalviV D t)
    (hW_eq : W = peterfalviW V (peterfalviKSet D t)) :
    W = D ⊓ Subgroup.centralizer ({x : G | x ∈ H ∧ IsInvolution x}) := by
  classical
  obtain ⟨p, hp, _hpuniq⟩ :=
    _root_.CFSG.BenderSuzuki.PFchapter1section1.proposition_4_b H D Q t hA1
  let s : G := p.1
  have hsStructure : ∃ r : G, r ∈ Q ∧ t * s * t = r⁻¹ * t * r :=
    ⟨p.2, hp.2.2.1, hp.2.2.2⟩
  have hW :=
    (_root_.CFSG.BenderSuzuki.PFchapter1section1.proposition_5 H D Q t s hA1
      hp.1 hp.2.1 hsStructure).2
  calc
    W = peterfalviW V (peterfalviKSet D t) := hW_eq
    _ = peterfalviW (peterfalviV D t) (peterfalviKSet D t) := by rw [hV_eq]
    _ = D ⊓ Subgroup.centralizer ({x : G | x ∈ H ∧ IsInvolution x}) := hW

/-- The canonical `W` is normal in `D`.  This does not require the anti-fixed
set to have been packaged as a subgroup. -/
public theorem peterfalvi_chapter1_section2_canonical_W_normal_D
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q V W : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hV_eq : V = peterfalviV D t)
    (hW_eq : W = peterfalviW V (peterfalviKSet D t)) :
    (W.subgroupOf D).Normal := by
  classical
  let Iset : Set G := {x : G | x ∈ H ∧ IsInvolution x}
  have hW_eq_centralizer : W = D ⊓ Subgroup.centralizer Iset := by
    simpa [Iset] using
      peterfalvi_chapter1_section2_canonical_W_eq_D_centralizer_involutions
        H D Q V W t hA1 hV_eq hW_eq
  have hWleD : W ≤ D := by
    rw [hW_eq_centralizer]
    exact inf_le_left
  rw [Subgroup.normal_subgroupOf_iff hWleD]
  intro x d hxW hdD
  rw [hW_eq_centralizer] at hxW ⊢
  refine ⟨D.mul_mem (D.mul_mem hdD hxW.1) (D.inv_mem hdD), ?_⟩
  change d * x * d⁻¹ ∈ Subgroup.centralizer Iset
  rw [Subgroup.mem_centralizer_iff]
  intro y hyI
  have hdyH : rightConjugateElem y d ∈ Iset := by
    refine ⟨?_, isInvolution_rightConjugateElem hyI.2⟩
    exact H.mul_mem
      (H.mul_mem (H.inv_mem (hA1.D_le_H hdD)) hyI.1)
      (hA1.D_le_H hdD)
  have hcomm : rightConjugateElem y d * x = x * rightConjugateElem y d :=
    (Subgroup.mem_centralizer_iff.mp hxW.2) (rightConjugateElem y d) hdyH
  calc
    y * (d * x * d⁻¹) = d * (rightConjugateElem y d * x) * d⁻¹ := by
      simp [rightConjugateElem, mul_assoc]
    _ = d * (x * rightConjugateElem y d) * d⁻¹ := by rw [hcomm]
    _ = (d * x * d⁻¹) * y := by simp [rightConjugateElem, mul_assoc]

/-- Conjugation by `D/W` on `Q0`, with its representative formula.  The
centralizer description of `W` proves both well-definedness and faithfulness. -/
public theorem peterfalvi_chapter1_section2_canonical_quotient_conjugation_action
    {G : Type*} [Group G]
    (H D W Q0 : Subgroup G)
    (hDleH : D ≤ H)
    (hQ0_def : ∀ x : G, x ∈ Q0 ↔ x = 1 ∨ (x ∈ H ∧ IsInvolution x))
    (hW_eq :
      W = D ⊓ Subgroup.centralizer ({x : G | x ∈ H ∧ IsInvolution x}))
    (hWD : (W.subgroupOf D).Normal) :
    letI : (W.subgroupOf D).Normal := hWD
    ∃ rhoD : (D ⧸ W.subgroupOf D) →* MulAut Q0,
      Function.Injective rhoD ∧
        ∀ d : D, ∀ q : Q0,
          rhoD (QuotientGroup.mk d) q =
            ⟨rightConjugateElem (q : G) (d : G)⁻¹, by
              rw [hQ0_def]
              rcases (hQ0_def (q : G)).mp q.property with hq_one | hq
              · left
                simp [hq_one, rightConjugateElem]
              · right
                have hdH : (d : G) ∈ H := hDleH d.property
                refine ⟨?_, by
                  simpa [rightConjugateElem] using
                    (isInvolution_rightConjugateElem (g := (d : G)⁻¹) hq.2)⟩
                simpa [rightConjugateElem] using
                  H.mul_mem (H.mul_mem hdH hq.1) (H.inv_mem hdH)⟩ := by
  classical
  let : (W.subgroupOf D).Normal := hWD
  have hclosed :
      ∀ d : G, d ∈ D → ∀ q : G, q ∈ Q0 → d * q * d⁻¹ ∈ Q0 := by
    intro d hdD q hqQ0
    apply (hQ0_def _).mpr
    rcases (hQ0_def q).mp hqQ0 with hq_one | hq
    · left
      simp [hq_one]
    · right
      have hdH : d ∈ H := hDleH hdD
      refine ⟨H.mul_mem (H.mul_mem hdH hq.1) (H.inv_mem hdH), ?_⟩
      simpa [rightConjugateElem] using
        (isInvolution_rightConjugateElem (g := d⁻¹) hq.2)
  have hDnorm : D ≤ Subgroup.normalizer (Q0 : Set G) := by
    intro d hdD
    rw [Subgroup.mem_normalizer_iff]
    intro q
    constructor
    · exact hclosed d hdD q
    · intro hq
      have hback := hclosed d⁻¹ (D.inv_mem hdD) (d * q * d⁻¹) hq
      simpa [mul_assoc] using hback
  let : Subgroup.Normalizes D Q0 := ⟨hDnorm⟩
  let conjHom : D →* MulAut Q0 := MulDistribMulAction.toMulAut D Q0
  have hWker : W.subgroupOf D ≤ conjHom.ker := by
    intro w hwW
    change conjHom w = 1
    apply MulEquiv.ext
    intro q
    apply Subtype.ext
    change (w : G) * (q : G) * (w : G)⁻¹ = (q : G)
    have hwW' : (w : G) ∈ W := hwW
    rw [hW_eq] at hwW'
    rcases (hQ0_def (q : G)).mp q.property with hq_one | hq
    · simp [hq_one]
    · have hcomm : (w : G) * (q : G) = (q : G) * (w : G) :=
        ((Subgroup.mem_centralizer_iff.mp hwW'.2) (q : G) hq).symm
      rw [hcomm]
      simp
  have hker_le : conjHom.ker ≤ W.subgroupOf D := by
    intro d hd
    have hdInv : d⁻¹ ∈ conjHom.ker := conjHom.ker.inv_mem hd
    have hfix : ∀ x : G, x ∈ Q0 → rightConjugateElem x (d : G) = x := by
      intro x hxQ0
      let q : Q0 := ⟨x, hxQ0⟩
      have heq : conjHom d⁻¹ q = q := by
        have h := MonoidHom.mem_ker.mp hdInv
        exact congrArg (fun f : MulAut Q0 => f q) h
      have hcoe := congrArg Subtype.val heq
      simpa [conjHom, q, rightConjugateElem] using hcoe
    have hdW : (d : G) ∈ W := by
      rw [hW_eq]
      refine ⟨d.property, ?_⟩
      change (d : G) ∈
        Subgroup.centralizer ({x : G | x ∈ H ∧ IsInvolution x})
      rw [Subgroup.mem_centralizer_iff]
      intro x hx
      have hxQ0 : x ∈ Q0 := (hQ0_def x).mpr (Or.inr hx)
      have hxd := hfix x hxQ0
      calc
        x * (d : G) = (d : G) * rightConjugateElem x (d : G) := by
          simp [rightConjugateElem, mul_assoc]
        _ = (d : G) * x := by rw [hxd]
    exact hdW
  have hker : conjHom.ker = W.subgroupOf D := le_antisymm hker_le hWker
  let rhoD : (D ⧸ W.subgroupOf D) →* MulAut Q0 :=
    QuotientGroup.lift (W.subgroupOf D) conjHom hWker
  have hrho_ker : rhoD.ker = ⊥ := by
    change (QuotientGroup.lift (W.subgroupOf D) conjHom hWker).ker = ⊥
    rw [QuotientGroup.ker_lift, hker, QuotientGroup.map_mk'_self]
  refine ⟨rhoD, (MonoidHom.ker_eq_bot_iff rhoD).mp hrho_ker, ?_⟩
  intro d q
  change
    (QuotientGroup.lift (W.subgroupOf D) conjHom hWker)
      (QuotientGroup.mk d) q = _
  rw [QuotientGroup.lift_mk]
  apply Subtype.ext
  simp [conjHom, rightConjugateElem,
    Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe]

/-- The canonical `D/W` action is transitive on the nonidentity elements of
`Q0`; Section 1 Proposition 3 supplies the required element directly in `D`. -/
public theorem peterfalvi_chapter1_section2_canonical_quotient_transitive_on_Q0_nontrivial
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q W Q0 : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hQ0_def : ∀ x : G, x ∈ Q0 ↔ x = 1 ∨ (x ∈ H ∧ IsInvolution x))
    (hWD : (W.subgroupOf D).Normal)
    (rhoD : (D ⧸ W.subgroupOf D) →* MulAut Q0)
    (hrhoD_coe : ∀ d : D, ∀ q : Q0,
      ((rhoD (QuotientGroup.mk d) q : Q0) : G) =
        rightConjugateElem (q : G) (d : G)⁻¹) :
    letI : (W.subgroupOf D).Normal := hWD
    letI : MulDistribMulAction (D ⧸ W.subgroupOf D) Q0 :=
      MulDistribMulAction.compHom Q0 rhoD
    ∀ x : Q0, x ≠ 1 → ∀ y : Q0, y ≠ 1 →
      ∃ d : D ⧸ W.subgroupOf D, d • x = y := by
  classical
  let : (W.subgroupOf D).Normal := hWD
  let : MulDistribMulAction (D ⧸ W.subgroupOf D) Q0 :=
    MulDistribMulAction.compHom Q0 rhoD
  intro x hx y hy
  have hxG : (x : G) ≠ 1 := fun h => hx (Subtype.ext h)
  have hyG : (y : G) ≠ 1 := fun h => hy (Subtype.ext h)
  have hxHI : (x : G) ∈ H ∧ IsInvolution (x : G) := by
    rcases (hQ0_def (x : G)).mp x.property with hx1 | hxHI
    · exact False.elim (hxG hx1)
    · exact hxHI
  have hyHI : (y : G) ∈ H ∧ IsInvolution (y : G) := by
    rcases (hQ0_def (y : G)).mp y.property with hy1 | hyHI
    · exact False.elim (hyG hy1)
    · exact hyHI
  rcases
      ((PFchapter1section1.proposition_3 H D Q t hA1).2
        (x : G) hxHI.1 hxHI.2 (y : G)).mp hyHI with
    ⟨k, hkD, hconj⟩
  let d : D := ⟨k⁻¹, D.inv_mem hkD.1⟩
  refine ⟨QuotientGroup.mk d, ?_⟩
  change rhoD (QuotientGroup.mk d) x = y
  apply Subtype.ext
  rw [hrhoD_coe d x]
  simpa [d] using hconj

/-- First sentence of the Proposition 3 proof, preliminary containment:
`KW` lies in `D`, so the quotient subgroup `KW/W` can be formed inside `D/W`
once the normality of `W` is available. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input_KW_le_D
    {G : Type*} [Group G]
    (D K V W : Subgroup G)
    (hKleD : K ≤ D)
    (hWleV : W ≤ V)
    (hVleD : V ≤ D) :
    K ⊔ W ≤ D := by
  exact sup_le hKleD (hWleV.trans hVleD)

/-- First sentence of the Proposition 3 proof, Section 1 Proposition 5
specialization: `W` is `D` intersected with the centralizer of all involutions
of `H`. This is the exact local use of Section 1, Proposition 5. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input_W_eq_D_centralizer_involutions
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q K V W : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hK_def : ∀ x : G, x ∈ K ↔ x ∈ D ∧ rightConjugateElem x t = x⁻¹)
    (hV_eq : V = peterfalviV D t)
    (hW_eq : W = peterfalviW V (K : Set G)) :
    W = D ⊓ Subgroup.centralizer ({x : G | x ∈ H ∧ IsInvolution x}) := by
  classical
  obtain ⟨p, hp, _hpuniq⟩ := _root_.CFSG.BenderSuzuki.PFchapter1section1.proposition_4_b H D Q t hA1
  let s : G := p.1
  have hsH : s ∈ H := hp.1
  have hsI : IsInvolution s := hp.2.1
  have hsStructure : ∃ r : G, r ∈ Q ∧ t * s * t = r⁻¹ * t * r :=
    ⟨p.2, hp.2.2.1, hp.2.2.2⟩
  have hW :=
    (_root_.CFSG.BenderSuzuki.PFchapter1section1.proposition_5 H D Q t s hA1
      hsH hsI hsStructure).2
  calc
    W = peterfalviW V (K : Set G) := hW_eq
    _ = peterfalviW (peterfalviV D t) (K : Set G) := by rw [hV_eq]
    _ = peterfalviW (peterfalviV D t) (peterfalviKSet D t) := by
      congr 1
      ext x
      simp [peterfalviKSet, hK_def]
    _ = D ⊓ Subgroup.centralizer ({x : G | x ∈ H ∧ IsInvolution x}) := hW

/-- First sentence of the Proposition 3 proof: the preceding Section 1
centralizer description makes `W` normal in `D`. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input_W_normal_D
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q K V W : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hK_def : ∀ x : G, x ∈ K ↔ x ∈ D ∧ rightConjugateElem x t = x⁻¹)
    (hV_eq : V = peterfalviV D t)
    (hWleV : W ≤ V)
    (hW_eq : W = peterfalviW V (K : Set G))
    (hVleD : V ≤ D) :
    (W.subgroupOf D).Normal := by
  classical
  let Iset : Set G := {x : G | x ∈ H ∧ IsInvolution x}
  have hW_eq_centralizer : W = D ⊓ Subgroup.centralizer Iset := by
    simpa [Iset] using
      peterfalvi_chapter1_section2_proposition_3_appendixI_input_W_eq_D_centralizer_involutions
        H D Q K V W t hA1 hK_def hV_eq hW_eq
  have hWleD : W ≤ D := hWleV.trans hVleD
  rw [Subgroup.normal_subgroupOf_iff hWleD]
  intro x d hxW hdD
  rw [hW_eq_centralizer] at hxW ⊢
  refine ⟨D.mul_mem (D.mul_mem hdD hxW.1) (D.inv_mem hdD), ?_⟩
  change d * x * d⁻¹ ∈ Subgroup.centralizer Iset
  rw [Subgroup.mem_centralizer_iff]
  intro y hyI
  have hdyH : rightConjugateElem y d ∈ Iset := by
    refine ⟨?_, isInvolution_rightConjugateElem hyI.2⟩
    exact
      H.mul_mem
        (H.mul_mem (H.inv_mem (hA1.D_le_H hdD)) hyI.1)
        (hA1.D_le_H hdD)
  have hcomm : rightConjugateElem y d * x = x * rightConjugateElem y d :=
    (Subgroup.mem_centralizer_iff.mp hxW.2) (rightConjugateElem y d) hdyH
  calc
    y * (d * x * d⁻¹) = d * (rightConjugateElem y d * x) * d⁻¹ := by
      simp [rightConjugateElem, mul_assoc]
    _ = d * (x * rightConjugateElem y d) * d⁻¹ := by
      rw [hcomm]
    _ = (d * x * d⁻¹) * y := by
      simp [rightConjugateElem, mul_assoc]

/-- First sentence of the Proposition 3 proof, faithful-action input for
Appendix I, Proposition 2: by Section 1, Proposition 5, an element of `D` that
centralizes every element of `Q0` is already in `W`; hence `D/W` acts faithfully
on `Q0`. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input_DmodW_faithful_on_Q0
    {G : Type*} [Group G]
    (H D W Q0 : Subgroup G)
    (hQ0_def : ∀ x : G, x ∈ Q0 ↔ x = 1 ∨ (x ∈ H ∧ IsInvolution x))
    (hW_eq_centralizer : W = D ⊓ Subgroup.centralizer ({x : G | x ∈ H ∧ IsInvolution x})) :
    ∀ d : D, (∀ x : G, x ∈ Q0 → rightConjugateElem x (d : G) = x) →
      (d : G) ∈ W := by
  classical
  intro d hfix
  let Iset : Set G := {x : G | x ∈ H ∧ IsInvolution x}
  have hW_eq : W = D ⊓ Subgroup.centralizer Iset := by
    simpa [Iset] using hW_eq_centralizer
  rw [hW_eq]
  refine ⟨d.property, ?_⟩
  change (d : G) ∈ Subgroup.centralizer Iset
  rw [Subgroup.mem_centralizer_iff]
  intro x hxI
  have hxQ0 : x ∈ Q0 := (hQ0_def x).mpr (Or.inr hxI)
  have hxd : rightConjugateElem x (d : G) = x := hfix x hxQ0
  calc
    x * (d : G) = (d : G) * rightConjugateElem x (d : G) := by
      simp [rightConjugateElem, mul_assoc]
    _ = (d : G) * x := by rw [hxd]

/-- First sentence of the Proposition 3 proof: the action on `Q0#` is
transitive. This is Section 1 Proposition 3, transported through the Section 2
definitions of `Q0` and `K`. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input_KW_transitive_Q0_nontrivial
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q K W Q0 : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hK_def : ∀ x : G, x ∈ K ↔ x ∈ D ∧ rightConjugateElem x t = x⁻¹)
    (hQ0_def : ∀ x : G, x ∈ Q0 ↔ x = 1 ∨ (x ∈ H ∧ IsInvolution x)) :
    ∀ x : G, x ∈ Q0 → x ≠ 1 →
      ∀ y : G, y ∈ Q0 → y ≠ 1 →
        ∃ a : (K ⊔ W : Subgroup G), rightConjugateElem x (a : G) = y := by
  classical
  intro x hxQ0 hxne y hyQ0 hyne
  have hxHI : x ∈ H ∧ IsInvolution x := by
    rcases (hQ0_def x).mp hxQ0 with hx1 | hxHI
    · exact False.elim (hxne hx1)
    · exact hxHI
  have hyHI : y ∈ H ∧ IsInvolution y := by
    rcases (hQ0_def y).mp hyQ0 with hy1 | hyHI
    · exact False.elim (hyne hy1)
    · exact hyHI
  rcases ((PFchapter1section1.proposition_3 H D Q t hA1).2 x hxHI.1 hxHI.2 y).mp hyHI with
    ⟨k, hkKset, hconj⟩
  have hkK : k ∈ K := (hK_def k).mpr hkKset
  have hkKW : k ∈ K ⊔ W := (show K ≤ K ⊔ W from le_sup_left) hkK
  exact ⟨⟨k, hkKW⟩, hconj⟩

/-- First source-sentence quotient transfer: modulo `W`, the image of `KW`
agrees with the image of `K`. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input_KWmodW_eq_KmodW
    {G : Type*} [Group G]
    (D K V W : Subgroup G)
    (hKleD : K ≤ D)
    (hWleV : W ≤ V)
    (hVleD : V ≤ D)
    (hWnormalD : (W.subgroupOf D).Normal) :
    letI : (W.subgroupOf D).Normal := hWnormalD
    ((K ⊔ W).subgroupOf D).map (QuotientGroup.mk' (W.subgroupOf D)) =
      (K.subgroupOf D).map (QuotientGroup.mk' (W.subgroupOf D)) := by
  classical
  let N : Subgroup D := W.subgroupOf D
  let : N.Normal := hWnormalD
  let π : D →* D ⧸ N := QuotientGroup.mk' N
  have hWleD : W ≤ D := hWleV.trans hVleD
  have hsubgroupOf_sup :
      (K ⊔ W).subgroupOf D = K.subgroupOf D ⊔ W.subgroupOf D := by
    exact Subgroup.subgroupOf_sup hKleD hWleD
  calc
    ((K ⊔ W).subgroupOf D).map (QuotientGroup.mk' (W.subgroupOf D)) =
        ((K ⊔ W).subgroupOf D).map π := rfl
    _ = (K.subgroupOf D ⊔ W.subgroupOf D).map π := by rw [hsubgroupOf_sup]
    _ = (K.subgroupOf D).map π ⊔ (W.subgroupOf D).map π := by rw [Subgroup.map_sup]
    _ = (K.subgroupOf D).map π ⊔ ⊥ := by
      rw [QuotientGroup.map_mk'_self (N := N)]
    _ = (K.subgroupOf D).map π := by simp
    _ = (K.subgroupOf D).map (QuotientGroup.mk' (W.subgroupOf D)) := rfl

/-- First source-sentence quotient transfer: Section 2 Proposition 2 cyclicity
of `K` makes `KW/W` cyclic. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input_KWmodW_cyclic_of_K_cyclic
    {G : Type*} [Group G]
    (D K V W : Subgroup G)
    (hKleD : K ≤ D)
    (hWleV : W ≤ V)
    (hVleD : V ≤ D)
    (hWnormalD : (W.subgroupOf D).Normal)
    (hKcyclic : IsCyclic K) :
    letI : (W.subgroupOf D).Normal := hWnormalD
    IsCyclic (((K ⊔ W).subgroupOf D).map
      (QuotientGroup.mk' (W.subgroupOf D))) := by
  classical
  let N : Subgroup D := W.subgroupOf D
  let : N.Normal := hWnormalD
  let π : D →* D ⧸ N := QuotientGroup.mk' N
  have hKcyclic' : IsCyclic (K.subgroupOf D) := by
    have hKcyclic'' : IsCyclic K := by
      simpa [IsCyclic] using hKcyclic
    exact (Subgroup.subgroupOfEquivOfLe hKleD).isCyclic.mpr hKcyclic''
  have hKimage : IsCyclic ((K.subgroupOf D).map π) := by
    let : IsCyclic (K.subgroupOf D) := hKcyclic'
    exact isCyclic_of_surjective (π.subgroupMap (K.subgroupOf D))
      (π.subgroupMap_surjective (K.subgroupOf D))
  have hKW_eq_K :=
    peterfalvi_chapter1_section2_proposition_3_appendixI_input_KWmodW_eq_KmodW
      D K V W hKleD hWleV hVleD hWnormalD
  rw [hKW_eq_K]
  exact hKimage

/-- First source-sentence quotient transfer: Section 2 Proposition 2 normality
of `K` in `D` makes `KW/W` normal in `D/W`. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input_KWmodW_normal_of_K_normal
    {G : Type*} [Group G]
    (D K V W : Subgroup G)
    (hKleD : K ≤ D)
    (hWleV : W ≤ V)
    (hVleD : V ≤ D)
    (hWnormalD : (W.subgroupOf D).Normal)
    (hKnormalD : (K.subgroupOf D).Normal) :
    letI : (W.subgroupOf D).Normal := hWnormalD
    (((K ⊔ W).subgroupOf D).map
      (QuotientGroup.mk' (W.subgroupOf D))).Normal := by
  classical
  let N : Subgroup D := W.subgroupOf D
  let : N.Normal := hWnormalD
  let π : D →* D ⧸ N := QuotientGroup.mk' N
  have hKimage : ((K.subgroupOf D).map π).Normal :=
    Subgroup.Normal.map hKnormalD π (QuotientGroup.mk'_surjective N)
  have hKW_eq_K :=
    peterfalvi_chapter1_section2_proposition_3_appendixI_input_KWmodW_eq_KmodW
      D K V W hKleD hWleV hVleD hWnormalD
  rw [hKW_eq_K]
  exact hKimage

/-- The complete translation of the first sentence before Appendix I,
Proposition 2 is applied. The conclusion is deliberately written as explicit
facts, not as a bundled input structure. -/
public theorem peterfalvi_chapter1_section2_proposition_3_appendixI_input
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q K V W Q0 : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hKleD : K ≤ D)
    (hK_def : ∀ x : G, x ∈ K ↔ x ∈ D ∧ rightConjugateElem x t = x⁻¹)
    (hV_eq : V = peterfalviV D t)
    (hWleV : W ≤ V)
    (hW_eq : W = peterfalviW V (K : Set G))
    (hQ0_def : ∀ x : G, x ∈ Q0 ↔ x = 1 ∨ (x ∈ H ∧ IsInvolution x))
    (hVleD : V ≤ D)
    (hKcyclic : IsCyclic K)
    (hKnormalD : (K.subgroupOf D).Normal) :
    ∃ hWnormalD : (W.subgroupOf D).Normal,
      (K ⊔ W ≤ D) ∧
        (letI : (W.subgroupOf D).Normal := hWnormalD;
          IsCyclic (((K ⊔ W).subgroupOf D).map
            (QuotientGroup.mk' (W.subgroupOf D)))) ∧
        (letI : (W.subgroupOf D).Normal := hWnormalD;
          (((K ⊔ W).subgroupOf D).map
            (QuotientGroup.mk' (W.subgroupOf D))).Normal) ∧
        (∀ d : D, (∀ x : G, x ∈ Q0 → rightConjugateElem x (d : G) = x) →
          (d : G) ∈ W) ∧
        (∀ x : G, x ∈ Q0 → x ≠ 1 →
          ∀ y : G, y ∈ Q0 → y ≠ 1 →
            ∃ a : (K ⊔ W : Subgroup G), rightConjugateElem x (a : G) = y) := by
  classical
  have hKWleD : K ⊔ W ≤ D :=
    peterfalvi_chapter1_section2_proposition_3_appendixI_input_KW_le_D D K V W hKleD hWleV hVleD
  have hWnormalD : (W.subgroupOf D).Normal :=
    peterfalvi_chapter1_section2_proposition_3_appendixI_input_W_normal_D
      H D Q K V W t hA1 hK_def hV_eq hWleV hW_eq hVleD
  have hW_eq_centralizer :
      W = D ⊓ Subgroup.centralizer ({x : G | x ∈ H ∧ IsInvolution x}) :=
    peterfalvi_chapter1_section2_proposition_3_appendixI_input_W_eq_D_centralizer_involutions
      H D Q K V W t hA1 hK_def hV_eq hW_eq
  refine ⟨hWnormalD, hKWleD, ?_, ?_, ?_, ?_⟩
  · simpa using
      peterfalvi_chapter1_section2_proposition_3_appendixI_input_KWmodW_cyclic_of_K_cyclic
        D K V W hKleD hWleV hVleD hWnormalD hKcyclic
  · simpa using
      peterfalvi_chapter1_section2_proposition_3_appendixI_input_KWmodW_normal_of_K_normal
        D K V W hKleD hWleV hVleD hWnormalD hKnormalD
  · exact peterfalvi_chapter1_section2_proposition_3_appendixI_input_DmodW_faithful_on_Q0
      H D W Q0 hQ0_def hW_eq_centralizer
  · exact peterfalvi_chapter1_section2_proposition_3_appendixI_input_KW_transitive_Q0_nontrivial
      H D Q K W Q0 t hA1 hK_def hQ0_def

/-- Proposition 3 proof, distinguished-coordinate sentence plus the Section 1
Proposition 5 input for Appendix I, Proposition 2(b): there is a distinguished
involution `s` in `Q0`, and Section 1, Proposition 5 identifies `V` with its
stabilizer in `D`. -/
public theorem peterfalvi_chapter1_section2_proposition_3_distinguished_involution
    {G Ω : Type*} [Group G] [Finite G] [MulAction G Ω] [Finite Ω]
    (H D Q V Q0 : Subgroup G) (t : G)
    (hA1 : HypothesisA1 G Ω H D Q t)
    (hV_eq : V = peterfalviV D t)
    (hQ0_def : ∀ x : G, x ∈ Q0 ↔ x = 1 ∨ (x ∈ H ∧ IsInvolution x)) :
    ∃ s : G, s ∈ H ∧ IsInvolution s ∧
      (∃ r : G, r ∈ Q ∧ t * s * t = r⁻¹ * t * r) ∧
        s ∈ Q0 ∧
          V = D ⊓ Subgroup.centralizer ({s} : Set G) ∧
            ∀ v : V, rightConjugateElem s (v : G) = s := by
  classical
  obtain ⟨p, hp, _hpuniq⟩ := _root_.CFSG.BenderSuzuki.PFchapter1section1.proposition_4_b H D Q t hA1
  let s : G := p.1
  have hsH : s ∈ H := hp.1
  have hsI : IsInvolution s := hp.2.1
  have hsStructure : ∃ r : G, r ∈ Q ∧ t * s * t = r⁻¹ * t * r :=
    ⟨p.2, hp.2.2.1, hp.2.2.2⟩
  have hsQ0 : s ∈ Q0 := (hQ0_def s).mpr (Or.inr ⟨hsH, hsI⟩)
  have hV_eq' :=
    (_root_.CFSG.BenderSuzuki.PFchapter1section1.proposition_5 H D Q t s hA1
      hsH hsI hsStructure).1
  refine ⟨s, hp.1, hp.2.1, ⟨p.2, hp.2.2.1, hp.2.2.2⟩, hsQ0, ?_, ?_⟩
  · calc
      V = peterfalviV D t := hV_eq
      _ = D ⊓ Subgroup.centralizer ({s} : Set G) := hV_eq'
  intro v
  have hvPeter : (v : G) ∈ peterfalviV D t := by
    rw [← hV_eq]
    exact v.property
  have hvDs : (v : G) ∈ D ⊓ Subgroup.centralizer ({s} : Set G) := by
    simpa [hV_eq'] using hvPeter
  have hcomm : (v : G) * s = s * (v : G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hvDs.2
  calc
    rightConjugateElem s (v : G) = (v : G)⁻¹ * s * (v : G) := rfl
    _ = (v : G)⁻¹ * (s * (v : G)) := by rw [mul_assoc]
    _ = (v : G)⁻¹ * ((v : G) * s) := by rw [← hcomm]
    _ = ((v : G)⁻¹ * (v : G)) * s := by rw [← mul_assoc]
    _ = s := by simp

end PFchapter1section2
end CFSG.BenderSuzuki
