/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection14/Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection14.theorem_14_7
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection16.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection9.Defs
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
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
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
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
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
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
# Peterfalvi, Section 14: basic notation

This file records book-facing vocabulary for Peterfalvi, Section 14,
`Non-existence of G`.
-/

noncomputable section

open scoped BigOperators

attribute [local instance] Fintype.ofFinite

namespace CFSG.Section14

universe u

/-- The standing context for PF Section 14 before Hypothesis `(14.3)`: PF
Hypothesis `(13.1)` together with Hypothesis `(14.1)`. -/
@[expose] public def hypothesis_14_context_data
    {G : Type u} [Group G] [Finite G]
    (Smax Tmax W W1 W2 P Q U V C D : Subgroup G)
    (Sfam : Finset (Section1.ClassFunction Smax))
    (Tfam : Finset (Section1.ClassFunction Tmax))
    (τS : Section1.ClassFunction Smax →ₗ[ℂ] Section1.ClassFunction G)
    (τT : Section1.ClassFunction Tmax →ₗ[ℂ] Section1.ClassFunction G)
    (p q u v c d : ℕ) : Prop :=
  Section13.hypothesis_13_1_sourceData Smax Tmax W W1 W2 P Q U V C D
      Sfam Tfam τS τT p q u v c d ∧
    q < p

/-- The explicit finite-field semidirect-product model asserted in PF
`(14.2)(a)`.

This is written as an embedding of the Appendix C model
`F_{p^q} ⋊ U*` into the ambient group whose image is `P ⊔ U`; equivalently,
it is the source isomorphism `PU ≅ F_{p^q} ⋊ U*`, with `P`, `U`, and `W₂`
identified with the additive field, the norm-one multiplicative subgroup, and
the prime-field additive subgroup. -/
@[expose] public def theorem_14_2_a_fieldIsoData
    {G : Type u} [Group G]
    (P U W2 : Subgroup G)
    (p q : ℕ) : Prop :=
  ∃ hp : Nat.Prime p, ∃ _hq : Nat.Prime q,
    letI : Fact p.Prime := ⟨hp⟩
    ∃ σ : appendixCH p q →* G,
      Function.Injective σ ∧
        Subgroup.map σ (⊤ : Subgroup (appendixCH p q)) = P ⊔ U ∧
        Subgroup.map σ (appendixCPInH p q) = P ∧
        Subgroup.map σ (appendixCUInH p q) = U ∧
        Subgroup.map σ (appendixCP0InH p q) = W2

/-- Consequences of the finite-field model in PF `(14.2)(a)` that are used by
later interfaces.  They are kept separate from the source isomorphism data so
statement audits can see which fields are genuine source content and which are
derived bookkeeping. -/
@[expose] public def theorem_14_2_a_consequence_data
    {G : Type u} [Group G] [Finite G]
    (P U W2 : Subgroup G)
    (p q : ℕ) : Prop :=
  Nat.Prime p ∧
    Nat.Prime q ∧
    IsElementaryAbelian p P ∧
    IsMulCommutative U ∧
    Nat.card P = p ^ q ∧
    Nat.card U = (p ^ q - 1) / (p - 1) ∧
    W2 ≤ P ∧
    Nat.card W2 = p ∧
    Nat.Coprime ((p ^ q - 1) / (p - 1)) (p - 1)

/-- The finite-field model asserted in PF `(14.2)(a)`, together with the
standard cardinal and arithmetic consequences used downstream. -/
@[expose] public def theorem_14_2_a_data
    {G : Type u} [Group G] [Finite G]
    (P U W2 : Subgroup G)
    (p q : ℕ) : Prop :=
  theorem_14_2_a_fieldIsoData P U W2 p q ∧
    theorem_14_2_a_consequence_data P U W2 p q

/-- The normalizing conclusion asserted in PF `(14.2)(b)`. -/
@[expose] public def theorem_14_2_b_data
    {G : Type u} [Group G] [Finite G]
    (Q _W1 W2 U : Subgroup G)
    (q : ℕ) : Prop :=
  IsElementaryAbelian q Q ∧
    W2 ≤ Subgroup.normalizer (Q : Set G) ∧
    ∃ y : G, y ∈ Q ∧ W2.conjBy y ≤ Subgroup.normalizer (U : Set G)

/-- PF Hypothesis `(14.3)`. -/
@[expose] public def hypothesis_14_3_data
    {G : Type u} [Group G] [Finite G]
    (Smax Tmax L H P Q U W1 W2 : Subgroup G)
    (Lfam : Finset (Section1.ClassFunction L))
    (RL : G → Subgroup G)
    (τL τL₁ : Section1.ClassFunction L →ₗ[ℂ] Section1.ClassFunction G)
    (φ : Section1.ClassFunction L)
    (μ01 : Section1.ClassFunction Smax)
    (ν10 : Section1.ClassFunction Tmax)
    (βS : Section1.ClassFunction Smax)
    (βT : Section1.ClassFunction Tmax)
    (βL : Section1.ClassFunction L) : Prop :=
  L ∈ section9MaximalSubgroups G ∧
    Subgroup.normalizer (U : Set G) ≤ L ∧
    section16MFSubgroup L H ∧
    Section8.typeIDefinitionData L H ∧
    Section12.dadeIsometryRelativeToTypeIASet L H RL τL ∧
    Section7.puncturedInducedFamily (H.subgroupOf L) Lfam ∧
    Section5.hypothesis_5_2_b_statement Lfam τL ∧
    Section7.isCoherentExtension Lfam τL τL₁ ∧
    φ ∈ Lfam ∧
    Section1.IsIrreducibleCharacterOnGroup φ ∧
    Section1.degree φ = (H.relIndex L : ℂ) ∧
    βS = Section7.principalInducedCharacter Smax (P ⊔ W1) - μ01 ∧
    βT = Section7.principalInducedCharacter Tmax (Q ⊔ W2) - ν10 ∧
    βL = Section7.theorem_7_8_betaInput L H φ ∧
    ∃ D tildeA tildeA0 tildeA1 : Set G,
      Section8.notation_8_14_source_data L
        (Section12.typeIASet L H) (Section12.typeIASet L H)
        (Section8.a1Set H) D tildeA tildeA0 tildeA1 RL

/-- The finite-index `ηᵢⱼ` notation from PF Hypothesis `(13.1)`, specialized
to the `(0 ≤ i < q, 0 ≤ j < p)` range used in PF Section 14. -/
@[expose] public def section14EtaData
    {G : Type u} [Group G] [Finite G]
    (Smax Tmax W W1 W2 : Subgroup G)
    (p q : ℕ)
    (η : Fin q → Fin p → Section1.ClassFunction G) : Prop :=
  ∃ (ω : ℕ → ℕ → Section1.ClassFunction W)
    (ηNat : ℕ → ℕ → Section1.ClassFunction G)
    (μ : ℕ → ℕ → Section1.ClassFunction Smax)
    (ν : ℕ → ℕ → Section1.ClassFunction Tmax)
    (μsum : ℕ → Section1.ClassFunction Smax)
    (νsum : ℕ → Section1.ClassFunction Tmax)
    (δ δ' : ℕ → ℤ)
    (σ : Section1.ClassFunction W →ₗ[ℂ] Section1.ClassFunction G),
      Section13.hypothesis_13_1_characterNotationDataFor Smax Tmax W W1 W2 p q
        ω ηNat μ ν μsum νsum δ δ' σ ∧
        ∀ i j, η i j = ηNat (i : ℕ) (j : ℕ)

/-- A semidirect product statement used in PF `(14.5)`. -/
@[expose] public def theorem_14_5_data
    {G : Type u} [Group G] [Finite G]
    (L H W1 W2 Q : Subgroup G) : Prop :=
  ∃ y : G, y ∈ Q ∧
    Section2.IsInternalSemidirectProduct L H (W1 ⊔ W2.conjBy y)

/-- `U` is characteristic in `H`, with both viewed inside the ambient group. -/
@[expose] public def characteristicSubgroupIn
    {G : Type u} [Group G]
    (U H : Subgroup G) : Prop :=
  U ≤ H ∧ (U.subgroupOf H).Characteristic

/-- PF Hypothesis `(14.10)`. -/
@[expose] public def hypothesis_14_10_data
    {G : Type u} [Group G] [Finite G]
    (M K V : Subgroup G)
    (Mfam : Finset (Section1.ClassFunction M))
    (τM τM₁ : Section1.ClassFunction M →ₗ[ℂ] Section1.ClassFunction G)
    (ψ : Section1.ClassFunction M)
    (βM : Section1.ClassFunction M) : Prop :=
  M ∈ section9MaximalSubgroups G ∧
    Odd (Nat.card M) ∧
    Subgroup.normalizer (V : Set G) ≤ M ∧
    section16MFSubgroup M K ∧
    Section8.typeIDefinitionData M K ∧
    (∃ R : G → Subgroup G,
      Section12.dadeIsometryRelativeToTypeIASet M K R τM ∧
        (∀ tildeAM : Set G,
          Section10.section10TildeAData M K tildeAM →
            Section2.dadeSupport (Section12.typeIASet M K) R = tildeAM) ∧
        ∃ D tildeA tildeA0 tildeA1 : Set G,
          Section8.notation_8_14_source_data M
            (Section12.typeIASet M K) (Section12.typeIASet M K)
            (Section8.a1Set K) D tildeA tildeA0 tildeA1 R) ∧
    Section7.puncturedInducedFamily (K.subgroupOf M) Mfam ∧
    Section5.hypothesis_5_2_b_statement Mfam τM ∧
    Section7.isCoherentExtension Mfam τM τM₁ ∧
    ψ ∈ Mfam ∧
    Section1.IsIrreducibleCharacterOnGroup ψ ∧
    Section1.degree ψ = (K.relIndex M : ℂ) ∧
    βM = Section7.theorem_7_8_betaInput M K ψ

/-- The numerical package in PF `(14.11.1)`. -/
@[expose] public def theorem_14_11_1_data
    {G : Type u} [Group G] [Finite G]
    (M K : Subgroup G)
    (p q u v : ℕ) : Prop :=
  Nat.card K > 2 * p * v ∧
    ((v - 1 : ℕ) : ℝ) / (p : ℝ) >
      ((u - 1 : ℕ) : ℝ) / (q : ℝ) ∧
    ((v - 1 : ℕ) : ℝ) / (p : ℝ) <
      ((Nat.card K - 1 : ℕ) : ℝ) / ((K.relIndex M : ℕ) : ℝ)

/-- The signed expansion package in PF `(14.11.2)`. -/
@[expose] public def theorem_14_11_2_data
    {G : Type u} [Group G] [Finite G]
    (M K : Subgroup G)
    {p q : ℕ}
    (η : Fin q → Fin p → Section1.ClassFunction G)
    (βM ψτ : Section1.ClassFunction G)
    (e : ℕ) : Prop :=
  e = K.relIndex M ∧
    e = p * q ∧
    ∃ ε : Fin q → Fin p → ℤ,
      (∀ i j, ε i j = 1 ∨ ε i j = -1) ∧
        (βM =
          (∑ i : Fin q, ∑ j : Fin p, ((ε i j : ℂ) • η i j)) - ψτ ∨
            βM =
              (∑ i : Fin q, ∑ j : Fin p, ((ε i j : ℂ) • η i j)) +
                Section1.conjugateCharacter ψτ)

/-- The union of all conjugates of the punctured subgroup `H#`. -/
@[expose] public def conjugatesOfPuncturedSubgroup
    {G : Type u} [Group G] (H : Subgroup G) : Set G :=
  {g : G | ∃ x : G, x ∈ H ∧ x ≠ 1 ∧ ∃ a : G, g = a * x * a⁻¹}

/-- The union of all conjugates of a subset. -/
@[expose] public def conjugatesOfSet
    {G : Type u} [Group G] (A : Set G) : Set G :=
  {g : G | ∃ x : G, x ∈ A ∧ ∃ a : G, g = a * x * a⁻¹}

/-- The set `G₀` used in PF `(14.11.3)`, parameterized by the already-defined
set `\widetilde A(M)`. -/
@[expose] public def theorem_14_11_3_G0
    {G : Type u} [Group G]
    (tildeAM : Set G) (W P Q : Subgroup G) : Set G :=
  Set.univ \ (tildeAM ∪ conjugatesOfPuncturedSubgroup W ∪
    conjugatesOfPuncturedSubgroup P ∪ conjugatesOfPuncturedSubgroup Q)

/-- The pointwise lower bound in PF `(14.11.3)`. -/
@[expose] public def theorem_14_11_3_data
    {G : Type u} [Group G] [Finite G]
    (Go : Set G)
    (ψτ : Section1.ClassFunction G) : Prop :=
  ∀ g : G, g ∈ Go → (1 : ℝ) ≤ Complex.normSq (ψτ g)

/-- The displayed inequality and derived squeeze in PF `(14.11.4)`.  The
single real parameter records the term `‖ψ^{τ₁}ρ‖²`, where `ρ` is the map
from PF Hypothesis `(7.1)`. -/
@[expose] public def theorem_14_11_4_inequalityData
    {G : Type u} [Group G] [Finite G]
    (M K W W1 W2 P Q : Subgroup G)
    (Go : Set G)
    (ψτ : Section1.ClassFunction G)
    (psiRhoNormSq : ℝ)
    (p q u v : ℕ) : Prop :=
  let Wexception : Set G := (W : Set G) \ ((W1 : Set G) ∪ (W2 : Set G))
  (1 / (Nat.card G : ℝ)) *
      ((∑ g : Go, Complex.normSq (ψτ g.1)) -
        (Nat.card Go : ℝ) -
        (Nat.card (conjugatesOfSet Wexception) : ℝ) -
        (Nat.card (conjugatesOfPuncturedSubgroup P) : ℝ) -
        (Nat.card (conjugatesOfPuncturedSubgroup Q) : ℝ)) +
      psiRhoNormSq -
        ((Nat.card K - 1 : ℕ) : ℝ) / (Nat.card M : ℝ) ≤ 0 ∧
    1 - ((p * q : ℕ) : ℝ) / (Nat.card K : ℝ) ≤ psiRhoNormSq ∧
    psiRhoNormSq ≤
      1 - 1 / (p : ℝ) - 1 / (q : ℝ) + 1 / ((p * q : ℕ) : ℝ) +
        ((Nat.card P - 1 : ℕ) : ℝ) / ((Nat.card P : ℝ) * (u : ℝ) * (q : ℝ)) +
        ((Nat.card Q - 1 : ℕ) : ℝ) / ((Nat.card Q : ℝ) * (v : ℝ) * (p : ℝ)) +
        ((Nat.card K - 1 : ℕ) : ℝ) / ((Nat.card K : ℝ) * ((p * q : ℕ) : ℝ))

/-- The alternatives in PF `(14.14)`. -/
@[expose] public def theorem_14_14_alternative
    {G : Type u} [Group G] [Finite G]
    (βMτ βLτ φτ ψτ : Section1.ClassFunction G)
    (p q h : ℕ) : Prop :=
  (Section1.scalarProduct G βMτ φτ ≠ 0 ∧
      ((h - 1 : ℕ) : ℝ) / ((p * q : ℕ) : ℝ) ≤
        ((p * q - 1 : ℕ) : ℝ)) ∨
    (Section1.scalarProduct G βLτ ψτ ≠ 0 ∧ q = 3 ∧ p = 5)

end CFSG.Section14
