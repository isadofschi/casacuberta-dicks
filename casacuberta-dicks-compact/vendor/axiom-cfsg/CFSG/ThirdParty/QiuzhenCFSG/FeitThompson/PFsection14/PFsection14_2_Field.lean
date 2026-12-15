/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection14/PFsection14_2_Field.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGappendixC.lemma_C_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Quotient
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_Quotient
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection14.PFsection14_2_SourceData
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
# Peterfalvi, Section 14: (14.2) field-model bridge
-/

noncomputable section

open scoped BigOperators Pointwise

attribute [local instance] Fintype.ofFinite

namespace CFSG.Section14

universe u v w

set_option maxHeartbeats 4000000 in
public theorem section14_appendixC_embedding_of_case_b_field_model_source_bridge
    {G : Type u} [Group G] [Finite G]
    {P U W1 W2 C : Subgroup G} {p q u : ℕ}
    (hp : Nat.Prime p) (hq : Nat.Prime q)
    (hfieldW2 :
      Section9.quotientFieldSemidirectModelWithPrimeFieldImageData
        P ⊥ U C W1 W2 p q u)
    (hCbot : C = ⊥)
    (hdisjPU : Disjoint P U)
    (hu : u = (p ^ q - 1) / (p - 1)) :
    letI : Fact p.Prime := ⟨hp⟩
    ∃ σ : appendixCH p q →* G,
      Function.Injective σ ∧
        Subgroup.map σ (⊤ : Subgroup (appendixCH p q)) = P ⊔ U ∧
        Subgroup.map σ (appendixCPInH p q) = P ∧
        Subgroup.map σ (appendixCUInH p q) = U ∧
        Subgroup.map σ (appendixCP0InH p q) = W2 := by
  let : Fact p.Prime := ⟨hp⟩
  let : Fact q.Prime := ⟨hq⟩
  -- Core finite-field conversion for PF `(14.2)(a)`: transport the Section 9
  -- quotient model to the concrete Appendix C `GaloisField p q` semidirect
  -- product, using `C = ⊥`, the norm-one cardinality endpoint, and the
  -- prime-field image clause for `W₂`.
  rcases hfieldW2 with
    ⟨hnormalH0, hnormalC, hW1normU, hCinv, F, fieldInst, fintypeInst, Ustar,
      hFcard, hUstarCard, hUstarCyc, hspan, φH, φU, φW, hactions, hW2⟩
  rcases hactions with ⟨hUaction, hWaction⟩
  let : (⊥ : Subgroup G).subgroupOf P |>.Normal := hnormalH0
  let : (C.subgroupOf U).Normal := hnormalC
  let : Subgroup.Normalizes W1 U := ⟨hW1normU⟩
  let : MulDistribMulAction W1 (U ⧸ C.subgroupOf U) :=
    quotientMulDistribMulAction (A := W1) (G := U) (C.subgroupOf U) hCinv
  let : Field F := fieldInst
  let : Fintype F := fintypeInst
  have hFcard_fintype : Fintype.card F = p ^ q := by
    simpa [Nat.card_eq_fintype_card] using hFcard
  have : CharP F p := charP_of_card_eq_prime_pow (R := F) hFcard_fintype
  let : Algebra (ZMod p) F := ZMod.algebra F p
  let eF : F ≃+* appendixCField p q :=
    Classical.choice (section14_finiteField_ringEquiv_appendixC hp hFcard)
  have hUstarCard_appendix :
      Nat.card Ustar = Nat.card (appendixCNormOneUnits p q) := by
    rw [hUstarCard, hu, appendixCNormOneUnits_natCard (p := p) (q := q)]
  let UstarC : Subgroup (appendixCField p q)ˣ :=
    Ustar.map (Units.map eF.toMonoidHom)
  have hUstarC_card : Nat.card UstarC = Nat.card Ustar := by
    exact Subgroup.card_map_of_injective
      (K := Ustar) (f := Units.map eF.toMonoidHom)
      (Units.map_injective eF.injective)
  have hUstarC_eq_norm :
      UstarC = appendixCNormOneUnits p q := by
    apply section14_cyclic_subgroup_eq_of_natCard_eq
    rw [hUstarC_card, hUstarCard_appendix]
  have hbotSubP : (⊥ : Subgroup G).subgroupOf P = ⊥ :=
    section14_subgroupOf_eq_bot_of_eq_bot (C := (⊥ : Subgroup G)) (U := P) rfl
  let ePquot : P ⧸ (⊥ : Subgroup G).subgroupOf P ≃* P :=
    (QuotientGroup.quotientMulEquivOfEq hbotSubP).trans
      (QuotientGroup.quotientBot (G := P))
  let ePfield : appendixCP p q ≃* Multiplicative F :=
    section14_addEquivToMulEquivMultiplicative (appendixCP p q) F eF.symm.toAddEquiv
  let ePmodel : appendixCP p q ≃* P :=
    (ePfield.trans φH.symm).trans ePquot
  have hCsub_bot : C.subgroupOf U = ⊥ :=
    section14_subgroupOf_eq_bot_of_eq_bot (C := C) (U := U) hCbot
  let eUquot : U ⧸ C.subgroupOf U ≃* U :=
    (QuotientGroup.quotientMulEquivOfEq hCsub_bot).trans
      (QuotientGroup.quotientBot (G := U))
  let eUstarC : Ustar ≃* UstarC :=
    section14_subgroupMapMulEquivOfInjective Ustar (Units.map eF.toMonoidHom)
      (Units.map_injective
        (show Function.Injective eF.toMonoidHom from eF.injective))
  let eNormToUstarC : appendixCNormOneUnits p q ≃* UstarC :=
    section14_subgroupCongr hUstarC_eq_norm.symm
  let eNormToUstar : appendixCNormOneUnits p q ≃* Ustar :=
    eNormToUstarC.trans eUstarC.symm
  let eUmodel : appendixCNormOneUnits p q ≃* U :=
    (eNormToUstar.trans φU.symm).trans eUquot
  let eUmodelInv : appendixCNormOneUnits p q ≃* U :=
    (section14_invMulEquivOfComm (appendixCNormOneUnits p q)).trans eUmodel
  let σP : appendixCP p q →* G := P.subtype.comp ePmodel.toMonoidHom
  let σU : appendixCNormOneUnits p q →* G := U.subtype.comp eUmodelInv.toMonoidHom
  have hcompat :
      ∀ g : appendixCNormOneUnits p q,
        σP.comp (MulEquiv.toMonoidHom (appendixCAction p q g)) =
          (MulEquiv.toMonoidHom (MulAut.conj (σU g))).comp σP := by
    intro g
    ext x
    let xP : appendixCP p q := Multiplicative.ofAdd x
    let xQ : U ⧸ C.subgroupOf U := φU.symm (eNormToUstar g)
    let hP : P := ePmodel xP
    rcases hUaction xQ hP with ⟨hconjMF, hact⟩
    let hconjP : P :=
      ⟨((Quotient.out xQ : U) : G)⁻¹ * (hP : G) *
        ((Quotient.out xQ : U) : G), hconjMF hP⟩
    have heNorm_map :
        Units.map eF.toMonoidHom ((eNormToUstar g : Ustar) : Fˣ) =
          (g : (appendixCField p q)ˣ) := by
      have hsub : eUstarC (eNormToUstar g) = eNormToUstarC g := by
        simp [eNormToUstar]
      exact congrArg (fun z : UstarC => (z : (appendixCField p q)ˣ)) hsub
    have hscalar :
        ePfield ((appendixCAction p q g) xP) =
          Multiplicative.ofAdd (((eNormToUstar g : Ustar) : Fˣ) *
            Multiplicative.toAdd (ePfield xP)) := by
      have heNorm_field :
          eF (((eNormToUstar g : Ustar) : Fˣ) : F) =
            ((g : (appendixCField p q)ˣ) : appendixCField p q) := by
        exact congrArg (fun z : (appendixCField p q)ˣ =>
          (z : appendixCField p q)) heNorm_map
      change eF.symm (Multiplicative.toAdd (((appendixCAction p q) g) xP)) =
        ((eNormToUstar g : Ustar) : Fˣ) * Multiplicative.toAdd (ePfield xP)
      rw [appendixCAction_apply_toAdd]
      apply eF.injective
      rw [eF.apply_symm_apply]
      rw [eF.map_mul (((eNormToUstar g : Ustar) : Fˣ) : F)
        (Multiplicative.toAdd (ePfield xP))]
      rw [heNorm_field]
      congr 1
      change Multiplicative.toAdd xP = eF (eF.symm (Multiplicative.toAdd xP))
      exact (eF.apply_symm_apply (Multiplicative.toAdd xP)).symm
    have hUout : eUquot xQ = Quotient.out xQ :=
      section14_quotient_bot_equiv_apply_eq_out hCsub_bot xQ
    have hφH_hP :
        φH ((QuotientGroup.mk' ((⊥ : Subgroup G).subgroupOf P)) hP) =
          ePfield xP := by
      change φH ((QuotientGroup.mk' ((⊥ : Subgroup G).subgroupOf P))
        (ePquot (φH.symm (ePfield xP)))) = ePfield xP
      rw [section14_quotient_bot_equiv_mk'_apply hbotSubP]
      simp
    have hscalarAction :
        ePfield ((appendixCAction p q g) xP) =
          Multiplicative.ofAdd (((φU xQ : Ustar) : Fˣ) *
            Multiplicative.toAdd
              (φH ((QuotientGroup.mk' ((⊥ : Subgroup G).subgroupOf P)) hP))) := by
      rw [hscalar]
      apply congrArg Multiplicative.ofAdd
      congr 1
      · simp [xQ]
      · rw [hφH_hP]
    have hact' :=
      congrArg (fun z : Multiplicative F => ((ePquot (φH.symm z) : P) : G)) hact
    have hactAction :=
      (congrArg (fun z : Multiplicative F => ((ePquot (φH.symm z) : P) : G))
        hscalarAction).trans hact'.symm
    have hconjP_eval :
        ((ePquot (φH.symm
          (φH ((QuotientGroup.mk' ((⊥ : Subgroup G).subgroupOf P)) hconjP))) :
            P) : G) = (hconjP : G) := by
      have hmk :
          ePquot ((QuotientGroup.mk' ((⊥ : Subgroup G).subgroupOf P)) hconjP) =
            hconjP := by
        simpa [ePquot] using
          (section14_quotient_bot_equiv_mk'_apply_eq
            (A := P) (N := ((⊥ : Subgroup G).subgroupOf P)) hbotSubP hconjP)
      simpa using congrArg (fun z : P => (z : G)) hmk
    have hactAction' := hactAction.trans hconjP_eval
    simpa [σP, σU, ePmodel, eUmodelInv, eUmodel, ePfield, xP, xQ, hP, hconjP,
      section14_addEquivToMulEquivMultiplicative, section14_invMulEquivOfComm,
      MulAut.conj_apply, hUout] using hactAction'
  let σ : appendixCH p q →* G := SemidirectProduct.lift σP σU hcompat
  have hσPimg : Subgroup.map σ (appendixCPInH p q) = P := by
    calc
      Subgroup.map σ (appendixCPInH p q) =
          Subgroup.map σP (⊤ : Subgroup (appendixCP p q)) := by
        simpa [σ, σP, appendixCPInH] using
          (section14_semidirect_lift_map_inl_range
            (N := appendixCP p q) (K := appendixCNormOneUnits p q)
            (H := G) (φ := appendixCAction p q) σP σU hcompat)
      _ = P := by
        simpa [σP] using section14_map_subtype_comp_equiv_top P ePmodel
  have hσUimg : Subgroup.map σ (appendixCUInH p q) = U := by
    calc
      Subgroup.map σ (appendixCUInH p q) =
          Subgroup.map σU (⊤ : Subgroup (appendixCNormOneUnits p q)) := by
        simpa [σ, σU, appendixCUInH] using
          (section14_semidirect_lift_map_inr_range
            (N := appendixCP p q) (K := appendixCNormOneUnits p q)
            (H := G) (φ := appendixCAction p q) σP σU hcompat)
      _ = U := by
        simpa [σU] using section14_map_subtype_comp_equiv_top U eUmodelInv
  refine ⟨σ, ?_, ?_, hσPimg, hσUimg, ?_⟩
  · simpa [σ, σP, σU] using
      (section14_semidirect_lift_injective_of_disjoint_images
        (N := appendixCP p q) (K := appendixCNormOneUnits p q)
        (G := G) (φ := appendixCAction p q)
        (P := P) (U := U) ePmodel eUmodelInv hdisjPU hcompat)
  · rw [← appendixCPInH_sup_appendixCUInH_eq_top (p := p) (q := q),
      Subgroup.map_sup, hσPimg, hσUimg]
  · calc
      Subgroup.map σ (appendixCP0InH p q) =
          Subgroup.map σP (appendixCP0InP p q) := by
        simpa [appendixCP0InH, σ, σP] using
          (section14_semidirect_lift_map_inl_subgroup
            (N := appendixCP p q) (K := appendixCNormOneUnits p q)
            (H := G) (φ := appendixCAction p q) σP σU hcompat
            (appendixCP0InP p q))
      _ = W2 := by
        have hP0model :
            Subgroup.map ePmodel.toMonoidHom (appendixCP0InP p q) =
              W2.subgroupOf P := by
          simpa [ePquot, ePfield, ePmodel] using
            (section14_appendixCP0InP_map_ePmodel_eq_subgroupOf
              (G := G) (F := F) (P := P) (W2 := W2) (p := p) (q := q)
              eF φH hbotSubP hW2)
        simpa [σP] using
          (section14_map_subtype_comp_equiv_eq_of_subgroupOf_eq
            (G := G) (A := appendixCP p q) (P := P) (K := W2)
            hW2.1 ePmodel hP0model)

public theorem section14_theorem_14_2_fieldIso_of_case_b_source_bridge
    {G : Type u} [Group G] [Finite G]
    {Smax P U W1 W2 C : Subgroup G} {p q u : ℕ}
    (hcase : Section13.case_9_7_b_sourceDataForSection13 Smax P U W1 W2 C p q u)
    (hCbot : C = ⊥)
    (hu : u = (p ^ q - 1) / (p - 1)) :
    theorem_14_2_a_fieldIsoData P U W2 p q := by
  have hfieldW2 :
      Section9.quotientFieldSemidirectModelWithPrimeFieldImageData
        P ⊥ U C W1 W2 p q u :=
    Section9.case_9_7_b_fieldSemidirectModelWithPrimeFieldImageData_sec9 hcase
  have _hfield :
      Section9.quotientFieldSemidirectModelData P ⊥ U C W1 p q u :=
    Section9.quotientFieldSemidirectModelData_of_withPrimeFieldImage_sec9 hfieldW2
  have hp : Nat.Prime p :=
    Section9.case_9_7_b_p_prime_sec9 hcase
  have hq : Nat.Prime q :=
    Section9.case_9_7_b_q_prime_sec9 hcase
  have hdisjPU : Disjoint P U := by
    have h92 : Section9.hypothesis_9_2_statement Smax P U W1 W2 q :=
      Section9.case_9_7_b_hypothesis_9_2_sec9 hcase
    rcases h92.typePDefinitionData with
      ⟨_hMF, _hW1cyc, _hW1ne, _hW1hall, _hcompMW1, _hUleD, _hUnil,
        _hW1normU, hcompDU, _hMFnotCyc, _hSecond, _hFitEq, _hFitLeD,
        _hW2le, _hW2cyc, _hW2ne, _hCent, _hHatW⟩
    exact hcompDU.2.2.2
  exact ⟨hp, hq,
    section14_appendixC_embedding_of_case_b_field_model_source_bridge
      hp hq hfieldW2 hCbot hdisjPU hu⟩
end CFSG.Section14
