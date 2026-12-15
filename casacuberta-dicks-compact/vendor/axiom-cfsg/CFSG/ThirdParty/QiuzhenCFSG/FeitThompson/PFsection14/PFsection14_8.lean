/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/FeitThompson/PFsection14/PFsection14_8.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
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
import Mathlib.Analysis.Complex.Exponential
import Mathlib.Analysis.SpecialFunctions.Log.Monotone

namespace CFSG
end CFSG
open CFSG

/-!
# Peterfalvi, Section 14: theorem (14.8)
-/

noncomputable section

open scoped BigOperators Pointwise

attribute [local instance] Fintype.ofFinite

namespace CFSG.Section14

universe u v w

/-! ## (14.8) -/


public theorem section14_log_five_gt_six_fifths :
    Real.log (5 : ℝ) > (6 : ℝ) / 5 := by
  change (6 : ℝ) / 5 < Real.log 5
  rw [← Real.exp_lt_exp]
  have hexp_one : Real.exp (1 : ℝ) < 3 := by
    have h := Real.exp_bound' (x := (1 : ℝ)) (n := 4)
      (by norm_num) (by norm_num) (by norm_num)
    norm_num [Finset.sum_range_succ, pow_succ, Nat.factorial] at h ⊢
    linarith
  have hexp_fifth : Real.exp ((1 : ℝ) / 5) < 4 / 3 := by
    have h := Real.exp_bound' (x := ((1 : ℝ) / 5)) (n := 2)
      (by norm_num) (by norm_num) (by norm_num)
    norm_num [Finset.sum_range_succ, pow_succ, Nat.factorial] at h ⊢
    linarith
  rw [Real.exp_log (by norm_num : (0 : ℝ) < 5)]
  have hsplit : Real.exp ((6 : ℝ) / 5) = Real.exp (1 + (1 / 5 : ℝ)) := by
    norm_num
  rw [hsplit, Real.exp_add]
  have hprod : Real.exp (1 : ℝ) * Real.exp ((1 : ℝ) / 5) < 3 * (4 / 3 : ℝ) :=
    mul_lt_mul hexp_one hexp_fifth.le (by positivity) (by positivity)
  nlinarith

public theorem section14_deriv_log_div_add_one (x : ℝ)
    (hx : x ≠ 0) (hx1 : x + 1 ≠ 0) :
    deriv (fun x : ℝ => Real.log x / (x + 1)) x =
      ((x + 1) / x - Real.log x) / (x + 1) ^ 2 := by
  change deriv ((fun x : ℝ => Real.log x) / (fun x : ℝ => x + 1)) x = _
  rw [deriv_div (Real.differentiableAt_log hx) (by fun_prop) hx1]
  rw [Real.deriv_log, show deriv (fun x : ℝ => x + 1) x = 1 by simp]
  field_simp [hx, hx1]

public theorem section14_strictAntiOn_log_div_add_one :
    StrictAntiOn (fun x : ℝ => Real.log x / (x + 1)) (Set.Ici 5) := by
  refine strictAntiOn_of_deriv_neg (convex_Ici 5) ?hcont ?hderiv
  · apply ContinuousOn.div
    · exact ContinuousOn.log continuousOn_id (fun x hx => by
        have hx5 : (5 : ℝ) ≤ x := hx
        linarith)
    · exact continuousOn_id.add continuousOn_const
    · intro x hx
      have hx5 : (5 : ℝ) ≤ x := hx
      linarith
  · intro x hx
    have hx5 : 5 < x := by simpa [interior_Ici] using hx
    have hxpos : 0 < x := by linarith
    have hxne : x ≠ 0 := ne_of_gt hxpos
    have hx1ne : x + 1 ≠ 0 := by linarith
    rw [section14_deriv_log_div_add_one x hxne hx1ne]
    apply div_neg_of_neg_of_pos
    · have hle : (x + 1) / x ≤ (6 : ℝ) / 5 := by
        field_simp [hxne]
        nlinarith
      have hlog : (6 : ℝ) / 5 < Real.log x :=
        lt_trans section14_log_five_gt_six_fifths (Real.log_lt_log (by norm_num) hx5)
      linarith
    · positivity

public theorem section14_log_div_add_one_five_lt_three :
    Real.log (5 : ℝ) / ((5 : ℝ) + 1) <
      Real.log (3 : ℝ) / ((3 : ℝ) + 1) := by
  have hpow : (5 : ℝ) ^ 4 < (3 : ℝ) ^ 6 := by norm_num
  have hlog : Real.log ((5 : ℝ) ^ 4) < Real.log ((3 : ℝ) ^ 6) :=
    Real.log_lt_log (by positivity) hpow
  rw [Real.log_pow, Real.log_pow] at hlog
  norm_num at hlog ⊢
  nlinarith

public theorem section14_log_div_add_one_prime_lt {p q : ℕ}
    (hp : Nat.Prime p) (hq : Nat.Prime q) (h2q : 2 < q) (hqp : q < p) :
    Real.log (p : ℝ) / ((p : ℝ) + 1) <
      Real.log (q : ℝ) / ((q : ℝ) + 1) := by
  by_cases hq3 : q = 3
  · subst q
    have hp5le : 5 ≤ p := by
      have hp2 : p ≠ 2 := by omega
      have hp3 : p ≠ 3 := by omega
      exact Nat.Prime.five_le_of_ne_two_of_ne_three hp hp2 hp3
    by_cases hp5 : p = 5
    · subst p
      simpa using section14_log_div_add_one_five_lt_three
    · have hp5lt : 5 < p := lt_of_le_of_ne hp5le (Ne.symm hp5)
      have h5mem : (5 : ℝ) ∈ Set.Ici (5 : ℝ) := by simp
      have hpmem : (p : ℝ) ∈ Set.Ici (5 : ℝ) := by
        show (5 : ℝ) ≤ p
        exact_mod_cast hp5le
      exact lt_trans
        (section14_strictAntiOn_log_div_add_one h5mem hpmem (by exact_mod_cast hp5lt))
        section14_log_div_add_one_five_lt_three
  · have hq2 : q ≠ 2 := by omega
    have hq5 : 5 ≤ q := Nat.Prime.five_le_of_ne_two_of_ne_three hq hq2 hq3
    have hqmem : (q : ℝ) ∈ Set.Ici (5 : ℝ) := by
      show (5 : ℝ) ≤ q
      exact_mod_cast hq5
    have hpmem : (p : ℝ) ∈ Set.Ici (5 : ℝ) := by
      show (5 : ℝ) ≤ p
      exact_mod_cast (le_trans hq5 hqp.le)
    exact section14_strictAntiOn_log_div_add_one hqmem hpmem (by exact_mod_cast hqp)

public theorem section14_pow_gt_pow_of_prime_lt {p q : ℕ}
    (hp : Nat.Prime p) (hq : Nat.Prime q) (h2q : 2 < q) (hqp : q < p) :
    q ^ (p + 1) > p ^ (q + 1) := by
  have hf := section14_log_div_add_one_prime_lt hp hq h2q hqp
  have hcross :
      Real.log (p : ℝ) * ((q : ℝ) + 1) <
        Real.log (q : ℝ) * ((p : ℝ) + 1) :=
    (div_lt_div_iff₀ (by positivity : (0 : ℝ) < (p : ℝ) + 1)
      (by positivity : (0 : ℝ) < (q : ℝ) + 1)).mp hf
  have hlogpow :
      Real.log ((p : ℝ) ^ (q + 1)) < Real.log ((q : ℝ) ^ (p + 1)) := by
    rw [Real.log_pow, Real.log_pow]
    norm_num at hcross ⊢
    nlinarith
  have hreal : ((p : ℝ) ^ (q + 1)) < ((q : ℝ) ^ (p + 1)) :=
    (Real.log_lt_log_iff (pow_pos (by exact_mod_cast hp.pos) _)
      (pow_pos (by exact_mod_cast hq.pos) _)).mp hlogpow
  exact_mod_cast hreal

public theorem section14_geom_quotient_minus_one_cast {p q : ℕ}
    (hp2 : 2 ≤ p) (hqpos : 0 < q) :
    ((((p ^ q - 1) / (p - 1) - 1 : ℕ) : ℝ) =
      ((p : ℝ) ^ q - p) / ((p : ℝ) - 1)) := by
  let A : ℕ := (p ^ q - 1) / (p - 1)
  change (((A - 1 : ℕ) : ℝ) = ((p : ℝ) ^ q - p) / ((p : ℝ) - 1))
  have hAone : 1 ≤ A := by
    dsimp [A]
    rw [← Nat.geomSum_eq hp2 q]
    cases q with
    | zero => omega
    | succ n =>
        rw [Finset.sum_range_succ']
        simp
  have hAcast : (A : ℝ) = ((p : ℝ) ^ q - 1) / ((p : ℝ) - 1) := by
    dsimp [A]
    have hdvd : p - 1 ∣ p ^ q - 1 := Nat.sub_one_dvd_pow_sub_one p q
    rw [Nat.cast_div hdvd (by exact_mod_cast (Nat.sub_ne_zero_of_lt hp2))]
    have hpq1 : 1 ≤ p ^ q := by exact pow_pos (by omega : 0 < p) q
    rw [Nat.cast_sub hpq1, Nat.cast_sub (by omega : 1 ≤ p)]
    norm_num
  rw [Nat.cast_sub hAone, hAcast]
  have hpne : (p : ℝ) - 1 ≠ 0 := by
    have hpgt : (1 : ℝ) < p := by exact_mod_cast hp2
    linarith
  field_simp [hpne]
  ring_nf

public theorem section14_ratio_core_of_pow {p q : ℕ}
    (hp : Nat.Prime p) (hq : Nat.Prime q) (h2q : 2 < q)
    (hqp : q < p) (hpow : q ^ (p + 1) > p ^ (q + 1)) :
    (((p : ℝ) ^ q - p) / ((p : ℝ) - 1)) / (q : ℝ) <
      (((q : ℝ) ^ p - q) / ((q : ℝ) - 1)) / (p : ℝ) := by
  have hpgt1 : (1 : ℝ) < p := by exact_mod_cast hp.one_lt
  have hqgt1 : (1 : ℝ) < q := by exact_mod_cast hq.one_lt
  have hqpR : (q : ℝ) < p := by exact_mod_cast hqp
  have hpowR : (p : ℝ) ^ (q + 1) < (q : ℝ) ^ (p + 1) := by exact_mod_cast hpow
  have hp_exp_gt_sq : (p : ℝ) ^ 2 < (p : ℝ) ^ (q + 1) :=
    pow_lt_pow_right₀ hpgt1 (by omega : 2 < q + 1)
  have hdiff_pos : 0 < (p : ℝ) ^ (q + 1) - (p : ℝ) ^ 2 := by nlinarith
  have hsq : (q : ℝ) ^ 2 < (p : ℝ) ^ 2 := by nlinarith
  have hdiff_lt :
      (p : ℝ) ^ (q + 1) - (p : ℝ) ^ 2 <
        (q : ℝ) ^ (p + 1) - (q : ℝ) ^ 2 := by
    nlinarith
  have hprod :
      ((q : ℝ) - 1) * ((p : ℝ) ^ (q + 1) - (p : ℝ) ^ 2) <
        ((p : ℝ) - 1) * ((q : ℝ) ^ (p + 1) - (q : ℝ) ^ 2) := by
    have hpq1 : (q : ℝ) - 1 < (p : ℝ) - 1 := by linarith
    exact mul_lt_mul hpq1 hdiff_lt.le hdiff_pos (by linarith : 0 ≤ (p : ℝ) - 1)
  rw [div_div, div_div]
  rw [div_lt_div_iff₀
    (mul_pos (by linarith : 0 < (p : ℝ) - 1) (by positivity : 0 < (q : ℝ)))
    (mul_pos (by linarith : 0 < (q : ℝ) - 1) (by positivity : 0 < (p : ℝ)))]
  ring_nf at hprod ⊢
  nlinarith

public theorem section14_ratio_ineq_of_bounds {p q u v : ℕ}
    (hp : Nat.Prime p) (hq : Nat.Prime q) (h2q : 2 < q)
    (hqp : q < p) (hu : u ≤ (p ^ q - 1) / (p - 1))
    (hv : v = (q ^ p - 1) / (q - 1))
    (hpow : q ^ (p + 1) > p ^ (q + 1)) :
    ((v - 1 : ℕ) : ℝ) / (p : ℝ) > ((u - 1 : ℕ) : ℝ) / (q : ℝ) := by
  have hcore := section14_ratio_core_of_pow hp hq h2q hqp hpow
  have hAcast := section14_geom_quotient_minus_one_cast (p := p) (q := q)
    hp.two_le hq.pos
  have hBcast := section14_geom_quotient_minus_one_cast (p := q) (q := p)
    hq.two_le hp.pos
  have hu_sub : u - 1 ≤ (p ^ q - 1) / (p - 1) - 1 :=
    Nat.sub_le_sub_right hu 1
  have hu_real :
      ((u - 1 : ℕ) : ℝ) / (q : ℝ) ≤
        (((p ^ q - 1) / (p - 1) - 1 : ℕ) : ℝ) / (q : ℝ) :=
    div_le_div_of_nonneg_right (by exact_mod_cast hu_sub) (by positivity)
  have hv_real :
      ((v - 1 : ℕ) : ℝ) / (p : ℝ) =
        ((((q ^ p - 1) / (q - 1) - 1 : ℕ) : ℝ) / (p : ℝ)) := by
    rw [hv]
  rw [hv_real, hBcast]
  refine lt_of_le_of_lt hu_real ?_
  rw [hAcast]
  exact hcore

public theorem section14_geom_sum_gt_mul_of_two_le {q n : ℕ}
    (hq2 : 2 ≤ q) (hn3 : 3 ≤ n) :
    (∑ k ∈ Finset.range n, q ^ k) > n * q := by
  refine Nat.le_induction ?base ?step n hn3
  · rw [Finset.sum_range_succ, Finset.sum_range_succ, Finset.sum_range_succ]
    simp [pow_two]
    have hq2mul : 2 * q ≤ q * q := Nat.mul_le_mul_right q hq2
    omega
  · intro n hn3 ih
    rw [Finset.sum_range_succ, Nat.succ_mul]
    have hpow_ge : q ≤ q ^ n := by
      exact Nat.le_self_pow (n := n) (by omega : n ≠ 0) q
    have hsum_ge : n * q + 1 ≤ ∑ k ∈ Finset.range n, q ^ k := by omega
    omega

public theorem section14_geom_quotient_gt_mul_of_prime_lt {p q : ℕ}
    (hq : Nat.Prime q) (hqp : q < p) :
    (q ^ p - 1) / (q - 1) > p * q := by
  have hq2 : 2 ≤ q := hq.two_le
  have hp3 : 3 ≤ p := by omega
  have hsum := section14_geom_sum_gt_mul_of_two_le (q := q) (n := p) hq2 hp3
  simpa [Nat.geomSum_eq hq2 p] using hsum

public theorem section14_v_gt_pq_of_case_b_formula
    {G : Type u} [Group G] [Finite G]
    {Tmax D : Subgroup G} {p q v : ℕ}
    (hqp : q < p)
    (hcaseT : Section13.case_9_7_b_for_section13 Tmax D q p v)
    (hv : v = (q ^ p - 1) / (q - 1)) :
    v > p * q := by
  rcases hcaseT with ⟨_hDT, hq, _hp, _hcop, _hdiv⟩
  rw [hv]
  exact section14_geom_quotient_gt_mul_of_prime_lt hq hqp

public theorem section14_v_le_pq_of_real_squeeze {p q u v k : ℕ}
    (hp : 0 < p) (hq3 : 3 ≤ q) (hqp : q < p)
    (hu : 2 * q < u) (hv : 2 * p < v) (hk : 2 * p * v < k)
    (hineq :
      1 / (p : ℝ) + 1 / (q : ℝ) ≤
        ((p * q : ℕ) : ℝ) / (k : ℝ) +
          2 / (((p * q : ℕ) : ℝ)) +
          1 / (((u * q : ℕ) : ℝ)) +
          1 / (((v * p : ℕ) : ℝ))) :
    v ≤ p * q := by
  have hqpos : 0 < q := by omega
  have hupos : 0 < u := by omega
  have hvpos : 0 < v := by omega
  have hkpos : 0 < k := by omega
  have hpposR : (0 : ℝ) < p := by exact_mod_cast hp
  have hqposR : (0 : ℝ) < q := by exact_mod_cast hqpos
  have hkposR : (0 : ℝ) < k := by exact_mod_cast hkpos
  have hpqposR : (0 : ℝ) < ((p * q : ℕ) : ℝ) := by
    exact_mod_cast Nat.mul_pos hp hqpos
  have huqposR : (0 : ℝ) < ((u * q : ℕ) : ℝ) := by
    exact_mod_cast Nat.mul_pos hupos hqpos
  have hvpposR : (0 : ℝ) < ((v * p : ℕ) : ℝ) := by
    exact_mod_cast Nat.mul_pos hvpos hp
  have hsmall :
      2 / (((p * q : ℕ) : ℝ)) + 1 / (((u * q : ℕ) : ℝ)) +
          1 / (((v * p : ℕ) : ℝ)) < 1 / (q : ℝ) := by
    have hp_gt_qR : (q : ℝ) < p := by exact_mod_cast hqp
    have hu_gtR : (2 * q : ℝ) < u := by exact_mod_cast hu
    have hv_gtR : (2 * p : ℝ) < v := by exact_mod_cast hv
    have hterm1 :
        2 / (((p * q : ℕ) : ℝ)) < 2 / ((q : ℝ) * (q : ℝ)) := by
      rw [Nat.cast_mul]
      gcongr
    have hterm2 :
        1 / (((u * q : ℕ) : ℝ)) < 1 / (2 * (q : ℝ) * (q : ℝ)) := by
      rw [Nat.cast_mul]
      gcongr
    have hterm3 :
        1 / (((v * p : ℕ) : ℝ)) < 1 / (2 * (q : ℝ) * (q : ℝ)) := by
      rw [Nat.cast_mul]
      gcongr
      nlinarith
    have hsum_lt :
        2 / (((p * q : ℕ) : ℝ)) + 1 / (((u * q : ℕ) : ℝ)) +
            1 / (((v * p : ℕ) : ℝ)) <
          2 / ((q : ℝ) * (q : ℝ)) + 1 / (2 * (q : ℝ) * (q : ℝ)) +
            1 / (2 * (q : ℝ) * (q : ℝ)) := by
      nlinarith
    have hq3R : (3 : ℝ) ≤ q := by exact_mod_cast hq3
    have hbound :
        2 / ((q : ℝ) * (q : ℝ)) + 1 / (2 * (q : ℝ) * (q : ℝ)) +
            1 / (2 * (q : ℝ) * (q : ℝ)) ≤ 1 / (q : ℝ) := by
      field_simp [ne_of_gt hqposR]
      nlinarith
    exact lt_of_lt_of_le hsum_lt hbound
  have hmain_lt : 1 / (p : ℝ) < ((p * q : ℕ) : ℝ) / (k : ℝ) := by
    nlinarith
  have hk_lt : (k : ℝ) < (p : ℝ) * ((p * q : ℕ) : ℝ) := by
    field_simp [ne_of_gt hpposR, ne_of_gt hkposR] at hmain_lt ⊢
    nlinarith
  have hk_lt_nat : k < p * (p * q) := by exact_mod_cast hk_lt
  have hv_bound : 2 * p * v < p * (p * q) := lt_trans hk hk_lt_nat
  have hv_lt : v < p * q := by
    nlinarith [show 0 < p by exact hp]
  exact Nat.le_of_lt hv_lt


end CFSG.Section14
