/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/HSeven.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.J1.A5
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Coprime
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.HStruct
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.Signalizer
public import CFSG.Walter.J1.Tools
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Associated
public import Mathlib.Algebra.BigOperators.Field
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Defs
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Field
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.PUnit
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.Antidiag.Prod
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Group.Finset
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Chebyshev
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Field.Power
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorial.DoubleFactorial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.ModEq
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Finite.Range
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Alternating
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.MvPolynomial.Symmetric.Defs
public import Mathlib.RingTheory.MvPolynomial.Symmetric.NewtonIdentities
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Basify
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ComputeDegree
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.FieldSimp
public import Mathlib.Tactic.FinCases
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.Monotonicity.Lemmas
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.Ineq
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Pow
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop

public section

namespace CFSG.Walter.J1

section General

variable {K : Type*} [Group K] [Finite K]

theorem ncard_orderOf_eq_prime {p : ℕ} [Fact p.Prime] (hP : ∀ P : Sylow p K, Nat.card P = p) :
    {x : K | orderOf x = p}.ncard = Nat.card (Sylow p K) * (p - 1) := by
  classical
  have : Fintype K := Fintype.ofFinite K
  have : Fintype (Sylow p K) := Fintype.ofFinite _
  have hpp : p.Prime := Fact.out
  set t : Sylow p K → Finset K := fun P => (Finset.univ.filter (· ∈ P)).erase 1
  have hset : {x : K | orderOf x = p}.toFinset = (Finset.univ : Finset (Sylow p K)).biUnion t := by
    ext x
    simp only [Set.mem_toFinset, Set.mem_ofPred_eq, Finset.mem_biUnion, Finset.mem_univ,
      true_and, t, Finset.mem_erase, Finset.mem_filter]
    constructor
    · intro hx
      have hZ : IsPGroup p (Subgroup.zpowers x) :=
        IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx, pow_one])
      obtain ⟨P, hP⟩ := hZ.exists_le_sylow
      refine ⟨P, fun h1 => ?_, hP (Subgroup.mem_zpowers x)⟩
      rw [h1, orderOf_one] at hx
      exact hpp.one_lt.ne hx
    · rintro ⟨P, hx1, hxP⟩
      have hdvd : orderOf x ∣ p := by
        rw [← hP P, ← Subgroup.orderOf_mk x hxP]
        exact orderOf_dvd_natCard _
      rcases (Nat.dvd_prime hpp).mp hdvd with h1 | h1
      · exact absurd (orderOf_eq_one_iff.mp h1) hx1
      · exact h1
  have hdisj : ((Finset.univ : Finset (Sylow p K)) : Set (Sylow p K)).PairwiseDisjoint t := by
    intro P _ P' _ hPP'
    rw [Function.onFun, Finset.disjoint_left]
    intro x hx hx'
    simp only [t, Finset.mem_erase, Finset.mem_filter, Finset.mem_univ, true_and] at hx hx'
    apply hPP'
    apply Sylow.ext
    rw [eq_zpowers_of_card_prime hpp (hP P) hx.2 hx.1,
      eq_zpowers_of_card_prime hpp (hP P') hx'.2 hx'.1]
  rw [Set.ncard_eq_toFinset_card', hset, Finset.card_biUnion hdisj]
  have hcard : ∀ P : Sylow p K, (t P).card = p - 1 := by
    intro P
    simp only [t]
    rw [Finset.card_erase_of_mem (by simp)]
    have h1 : (Finset.univ.filter (· ∈ P)).card = Nat.card P := by
      rw [Nat.card_eq_fintype_card, ← Fintype.card_coe]
      exact Fintype.card_congr (Equiv.subtypeEquivRight (fun x => by simp; rfl))
    rw [h1, hP P]
  rw [Finset.sum_congr rfl (fun P _ => hcard P), Finset.sum_const, Finset.card_univ,
    smul_eq_mul, Nat.card_eq_fintype_card]

theorem mem_normalizer_zpowers_iff {x y : K} :
    x ∈ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup K) : Set K) ↔
      x * y * x⁻¹ ∈ Subgroup.zpowers y := by
  constructor
  · intro hx
    exact (Subgroup.mem_normalizer_iff.mp hx y).mp (Subgroup.mem_zpowers y)
  · intro hx
    refine mem_normalizer_of_conj_mem fun z hz => ?_
    obtain ⟨k, rfl⟩ := hz
    rw [← conj_zpow]
    exact Subgroup.zpow_mem _ hx k

end General

theorem coe_mem_zpowers_iff {G : Type*} [Group G] {L : Subgroup G} {y z : L} :
    (z : G) ∈ Subgroup.zpowers (y : G) ↔ z ∈ Subgroup.zpowers y := by
  simp only [Subgroup.mem_zpowers_iff]
  constructor
  · rintro ⟨k, hk⟩
    exact ⟨k, Subtype.ext (by simpa using hk)⟩
  · rintro ⟨k, rfl⟩
    exact ⟨k, by simp⟩

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

include h in
theorem eq_one_of_mem_sylow_of_normalizes (Q : Sylow 2 G) {y s : G}
    (hyN : y ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G)) (hy : orderOf y = 7)
    (hsQ : s ∈ Q) (hsy : s * y * s⁻¹ ∈ Subgroup.zpowers y) : s = 1 := by
  set c := s * y * s⁻¹ * y⁻¹
  have hcy : c ∈ Subgroup.zpowers y := Subgroup.mul_mem _ hsy (Subgroup.inv_mem _
    (Subgroup.mem_zpowers y))
  have hcQ : c ∈ (Q : Subgroup G) := by
    have : y * s⁻¹ * y⁻¹ ∈ (Q : Subgroup G) :=
      (Subgroup.mem_normalizer_iff.mp hyN _).mp (Subgroup.inv_mem _ hsQ)
    rw [show c = s * (y * s⁻¹ * y⁻¹) by simp only [c]; group]
    exact Subgroup.mul_mem _ hsQ this
  have hc7 : orderOf c ∣ 7 := by
    have := Subgroup.orderOf_dvd_natCard _ hcy
    rwa [Nat.card_zpowers, hy] at this
  have hc2 : orderOf c ∣ 2 :=
    orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact h.mul_self_of_mem_sylow' Q hcQ)
  have hc1 : c = 1 := by
    rw [← orderOf_eq_one_iff]
    exact Nat.eq_one_of_dvd_coprimes (by norm_num : Nat.Coprime 7 2) hc7 hc2
  have hcomm : y * s = s * y := by
    have : s * y * s⁻¹ = y := by rw [← mul_inv_eq_one]; exact hc1
    calc y * s = s * y * s⁻¹ * s := by rw [this]
      _ = s * y := by group
  by_contra hs1
  have hs2 : orderOf s = 2 := orderOf_eq_two_iff.mpr ⟨h.mul_self_of_mem_sylow' Q hsQ, hs1⟩
  have := h.eq_one_of_coprime_of_commute (x := s) (y := y) (by rw [hy]; norm_num)
    (Or.inl hs2) hcomm
  rw [this, orderOf_one] at hy
  omega

include h in
theorem card_sylow_seven_H (Q : Sylow 2 G)
    (P : Sylow 7 (Subgroup.normalizer ((Q : Subgroup G) : Set G))) : Nat.card P = 7 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  obtain ⟨k, hk⟩ := P.isPGroup.exists_card_eq
  have h1 : 7 ^ k ∣ 168 := by
    rw [← hk, ← h.card_normalizer_sylow'' Q]
    exact Subgroup.card_subgroup_dvd_card _
  have h2 : 7 ∣ 7 ^ k := by
    rw [← hk]
    have := Sylow.pow_dvd_card_of_pow_dvd_card P (n := 1) (by
      rw [h.card_normalizer_sylow'' Q]; norm_num)
    simpa using this
  rw [hk]
  have hk2 : k < 2 := by
    by_contra hk2
    push Not at hk2
    have : 7 ^ 2 ∣ 168 := (pow_dvd_pow 7 hk2).trans h1
    norm_num at this
  interval_cases k <;> simp_all

include h in
theorem card_sylow_seven (Q : Sylow 2 G) :
    Nat.card (Sylow 7 (Subgroup.normalizer ((Q : Subgroup G) : Set G))) = 8 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  set H := Subgroup.normalizer ((Q : Subgroup G) : Set G)
  have hmod := card_sylow_modEq_one 7 H
  obtain ⟨P⟩ := (inferInstance : Nonempty (Sylow 7 H))
  have hdvd := Sylow.card_dvd_index P
  have hidx : (P : Subgroup H).index = 24 := by
    have := (P : Subgroup H).card_mul_index
    rw [h.card_sylow_seven_H Q P, h.card_normalizer_sylow'' Q] at this
    omega
  rw [hidx] at hdvd
  have hmem : Nat.card (Sylow 7 H) ∈ Nat.divisors 24 := Nat.mem_divisors.mpr ⟨hdvd, by norm_num⟩
  have : Nat.divisors 24 = {1, 2, 3, 4, 6, 8, 12, 24} := by decide
  rw [this] at hmem
  simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
  unfold Nat.ModEq at hmod
  have hne1 : Nat.card (Sylow 7 H) ≠ 1 := by
    intro h1
    have : Subsingleton (Sylow 7 H) := (Nat.card_eq_one_iff_unique.mp h1).1
    have hPn := Sylow.normal_of_subsingleton P
    obtain ⟨y, hyP, hy1⟩ := exists_ne_one_of_card (h.card_sylow_seven_H Q P) (by norm_num)
    obtain ⟨a, haQ, -, -, ha, -⟩ := h.exists_four_of_sylow Q
    have haH : a ∈ H := Subgroup.le_normalizer haQ
    have hy7 : orderOf (y : G) = 7 := by
      have hdvd7 : orderOf y ∣ 7 := by
        rw [← h.card_sylow_seven_H Q P, ← Subgroup.orderOf_mk y hyP]
        exact orderOf_dvd_natCard _
      rw [Subgroup.orderOf_coe]
      rcases (Nat.dvd_prime (by norm_num)).mp hdvd7 with h0 | h0
      · exact absurd (orderOf_eq_one_iff.mp h0) hy1
      · exact h0
    have hay : a * y * a⁻¹ ∈ Subgroup.zpowers (y : G) := by
      have h3 : (⟨a, haH⟩ : H) * y * (⟨a, haH⟩ : H)⁻¹ ∈ (P : Subgroup H) :=
        hPn.conj_mem y hyP _
      rw [eq_zpowers_of_card_prime (by norm_num) (h.card_sylow_seven_H Q P) hyP hy1] at h3
      exact coe_mem_zpowers_iff.mpr h3
    have := h.eq_one_of_mem_sylow_of_normalizes Q y.2 hy7 haQ hay
    exact (orderOf_eq_two_iff.mp ha).2 this
  rcases hmem with h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 <;> rw [h0] at hmod hne1 ⊢ <;> omega

include h in
theorem card_normalizer_sylow_seven (Q : Sylow 2 G)
    (P : Sylow 7 (Subgroup.normalizer ((Q : Subgroup G) : Set G))) :
    Nat.card (Subgroup.normalizer (((P : Subgroup (Subgroup.normalizer
      ((Q : Subgroup G) : Set G)))) : Set (Subgroup.normalizer ((Q : Subgroup G) : Set G)))) =
      21 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have h1 := Sylow.card_eq_index_normalizer P
  rw [h.card_sylow_seven Q] at h1
  have := (Subgroup.normalizer (((P : Subgroup (Subgroup.normalizer
    ((Q : Subgroup G) : Set G)))) : Set (Subgroup.normalizer
      ((Q : Subgroup G) : Set G)))).card_mul_index
  have h2 : (Subgroup.normalizer (((P : Subgroup (Subgroup.normalizer
      ((Q : Subgroup G) : Set G)))) : Set (Subgroup.normalizer
        ((Q : Subgroup G) : Set G)))).index = 8 := h1.symm
  rw [h2, h.card_normalizer_sylow'' Q] at this
  omega

include h in
theorem ncard_orderOf_seven (Q : Sylow 2 G) :
    {y : G | y ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G) ∧ orderOf y = 7}.ncard = 48 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  set H := Subgroup.normalizer ((Q : Subgroup G) : Set G)
  have h1 := ncard_orderOf_eq_prime (K := H) (p := 7) (h.card_sylow_seven_H Q)
  rw [h.card_sylow_seven Q] at h1
  have hset : {y : G | y ∈ H ∧ orderOf y = 7} = Subtype.val '' {x : H | orderOf x = 7} := by
    ext y
    simp only [Set.mem_ofPred_eq, Set.mem_image]
    constructor
    · rintro ⟨hy, hy7⟩
      exact ⟨⟨y, hy⟩, by rw [Subgroup.orderOf_mk]; exact hy7, rfl⟩
    · rintro ⟨x, hx, rfl⟩
      exact ⟨x.2, by rw [Subgroup.orderOf_coe]; exact hx⟩
  rw [hset, Set.ncard_image_of_injective _ Subtype.val_injective, h1]

include h in
theorem exists_sylow_seven_eq (Q : Sylow 2 G) {y : G}
    (hyH : y ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G)) (hy : orderOf y = 7) :
    ∃ P : Sylow 7 (Subgroup.normalizer ((Q : Subgroup G) : Set G)),
      (P : Subgroup (Subgroup.normalizer ((Q : Subgroup G) : Set G))) =
        Subgroup.zpowers ⟨y, hyH⟩ := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  have hZ : IsPGroup 7 (Subgroup.zpowers (⟨y, hyH⟩ :
      Subgroup.normalizer ((Q : Subgroup G) : Set G))) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, Subgroup.orderOf_mk, hy, pow_one])
  obtain ⟨P, hP⟩ := hZ.exists_le_sylow
  refine ⟨P, (Subgroup.eq_of_le_of_card_ge hP ?_).symm⟩
  rw [h.card_sylow_seven_H Q P, Nat.card_zpowers, Subgroup.orderOf_mk, hy]

include h in
theorem ncard_normalizer_three (Q : Sylow 2 G) {y : G}
    (hyH : y ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G)) (hy : orderOf y = 7) :
    {x : G | x ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G) ∧
      x * y * x⁻¹ ∈ Subgroup.zpowers y ∧ orderOf x = 3}.ncard = 14 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  set H := Subgroup.normalizer ((Q : Subgroup G) : Set G)
  obtain ⟨P, hP⟩ := h.exists_sylow_seven_eq Q hyH hy
  set N := Subgroup.normalizer ((P : Subgroup H) : Set H)
  have hN21 : Nat.card N = 21 := h.card_normalizer_sylow_seven Q P
  have hmemN : ∀ x : H, x ∈ N ↔ (x : G) * y * (x : G)⁻¹ ∈ Subgroup.zpowers y := by
    intro x
    change x ∈ Subgroup.normalizer ((P : Subgroup H) : Set H) ↔ _
    rw [hP, mem_normalizer_zpowers_iff]
    exact (coe_mem_zpowers_iff (y := (⟨y, hyH⟩ : H)) (z := x * ⟨y, hyH⟩ * x⁻¹)).symm
  have hord : ∀ x : H, x ∈ N → (x ∉ (P : Subgroup H) ↔ orderOf x = 3) := by
    intro x hxN
    constructor
    · intro hxP
      rcases h.orderOf_mem_normalizer Q x.2 with h0 | h0 | h0 | h0 | h0 <;>
        rw [Subgroup.orderOf_coe] at h0
      · exact absurd ((orderOf_eq_one_iff.mp h0) ▸ (P : Subgroup H).one_mem) hxP
      · exfalso
        have := h.eq_one_of_mem_sylow_of_normalizes Q hyH hy
          (mem_sylow_of_orderOf_eq_two Q x.2 (by rw [Subgroup.orderOf_coe, h0]))
          ((hmemN x).mp hxN)
        rw [show x = 1 from Subtype.ext this, orderOf_one] at h0
        omega
      · exact h0
      · exfalso
        set s := x ^ 3
        have hs : orderOf s = 2 := by
          rw [orderOf_pow_of_dvd (by norm_num) (by rw [h0]; norm_num), h0]
        have hsN : s ∈ N := N.pow_mem hxN 3
        have := h.eq_one_of_mem_sylow_of_normalizes Q hyH hy
          (mem_sylow_of_orderOf_eq_two Q s.2 (by rw [Subgroup.orderOf_coe, hs]))
          ((hmemN s).mp hsN)
        rw [show s = 1 from Subtype.ext this, orderOf_one] at hs
        omega
      · exfalso
        apply hxP
        have hZ : IsPGroup 7 (Subgroup.zpowers x) :=
          IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, h0, pow_one])
        have hR := IsPGroup.to_sup_of_normal_left' P.isPGroup hZ ((Subgroup.zpowers_le).mpr hxN)
        have heq := P.maximal_isPGroup.eq_of_ge hR le_sup_left
        rw [← heq]
        exact Subgroup.mem_sup_right (Subgroup.mem_zpowers x)
    · intro hx3 hxP
      have hdvd : orderOf x ∣ 7 := by
        rw [← h.card_sylow_seven_H Q P, ← Subgroup.orderOf_mk x hxP]
        exact orderOf_dvd_natCard _
      rw [hx3] at hdvd
      norm_num at hdvd
  have hcount : {x : H | x ∈ N ∧ orderOf x = 3}.ncard = 14 := by
    have hset : {x : H | x ∈ N ∧ orderOf x = 3} = (N : Set H) \ ((P : Subgroup H) : Set H) := by
      ext x
      simp only [Set.mem_ofPred_eq, Set.mem_sdiff, SetLike.mem_coe]
      constructor
      · rintro ⟨hxN, hx3⟩
        exact ⟨hxN, (hord x hxN).mpr hx3⟩
      · rintro ⟨hxN, hxP⟩
        exact ⟨hxN, (hord x hxN).mp hxP⟩
    have hPN : ((P : Subgroup H) : Set H) ⊆ (N : Set H) := fun x hx =>
      Subgroup.le_normalizer hx
    rw [hset, Set.ncard_sdiff hPN, ← Nat.card_coe_set_eq, ← Nat.card_coe_set_eq,
      SetLike.coe_sort_coe, SetLike.coe_sort_coe, hN21, h.card_sylow_seven_H Q P]
  have hset : {x : G | x ∈ H ∧ x * y * x⁻¹ ∈ Subgroup.zpowers y ∧ orderOf x = 3} =
      Subtype.val '' {x : H | x ∈ N ∧ orderOf x = 3} := by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_image]
    constructor
    · rintro ⟨hxH, hxy, hx3⟩
      exact ⟨⟨x, hxH⟩, ⟨(hmemN _).mpr hxy, by rw [Subgroup.orderOf_mk]; exact hx3⟩, rfl⟩
    · rintro ⟨x, ⟨hxN, hx3⟩, rfl⟩
      exact ⟨x.2, (hmemN x).mp hxN, by rw [Subgroup.orderOf_coe]; exact hx3⟩
  rw [hset, Set.ncard_image_of_injective _ Subtype.val_injective, hcount]

include h in
theorem exists_conj_seven (Q : Sylow 2 G) {y y' : G}
    (hy : y ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G))
    (hy' : y' ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G)) (h7 : orderOf y = 7)
    (h7' : orderOf y' = 7) :
    ∃ g ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G),
      g * y * g⁻¹ ∈ Subgroup.zpowers y' := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  obtain ⟨P, hP⟩ := h.exists_sylow_seven_eq Q hy h7
  obtain ⟨P', hP'⟩ := h.exists_sylow_seven_eq Q hy' h7'
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq (Subgroup.normalizer ((Q : Subgroup G) : Set G)) P P'
  refine ⟨g, g.2, ?_⟩
  have h1 : (⟨y, hy⟩ : Subgroup.normalizer ((Q : Subgroup G) : Set G)) ∈
      (P : Subgroup (Subgroup.normalizer ((Q : Subgroup G) : Set G))) :=
    hP ▸ Subgroup.mem_zpowers _
  have h2 : g * ⟨y, hy⟩ * g⁻¹ ∈
      (P' : Subgroup (Subgroup.normalizer ((Q : Subgroup G) : Set G))) := by
    rw [← hg, Sylow.coe_subgroup_smul]
    exact Subgroup.smul_mem_pointwise_smul _ (MulAut.conj g) _ h1
  rw [hP'] at h2
  exact coe_mem_zpowers_iff.mpr h2

end JankoHyp

end CFSG.Walter.J1
