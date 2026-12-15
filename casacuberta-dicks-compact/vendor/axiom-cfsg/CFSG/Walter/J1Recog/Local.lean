/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1Recog/Local.lean`.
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
public import CFSG.Walter.J1.A5Inv
public import CFSG.Walter.J1.A5Sub
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Bender41
public import CFSG.Walter.J1.CardEq
public import CFSG.Walter.J1.HStruct
public import CFSG.Walter.J1.Inv
public import CFSG.Walter.J1.Seven
public import CFSG.Walter.J1.Tools
public import CFSG.Walter.J1.Weights
public import CFSG.Walter.J1Recog.Setup
public import CFSG.Walter.J1Recog.Tools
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

namespace CFSG.Walter.J1Recog

open CFSG.Walter.J1

namespace Setup

variable {G : Type} [Group G] [Finite G] (X : Setup G)

include X in
theorem counts :
    (∀ Y : Subgroup G, Nat.card Y = 3 →
      {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (Y : Set G)}.ncard = 5) ∧
    (∀ P : Subgroup G, Nat.card P = 5 →
      {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (P : Set G)}.ncard = 3) ∧
    {u : G | orderOf u = 2 ∧ u * X.n * u⁻¹ = X.n⁻¹}.ncard ≠ 0 := by
  obtain ⟨d, hd13, hd3, hd5⟩ := X.h.exists_d
  obtain ⟨b0, b1, b2, b3, b6, b7, c, k, hJ, hI, hb2, hb6, hb3, hb7, hc, hk⟩ :=
    X.h.count_relations X.S hd3 X.n_mem X.orderOf_n
  have hG120 := X.h.ncard_involutions_mul
  have hG168 : 168 * (Subgroup.normalizer ((X.S : Subgroup G) : Set G)).index = Nat.card G := by
    rw [← X.h.card_normalizer_sylow'' X.S]
    exact Subgroup.card_mul_index _
  rw [X.card_G] at hG120 hG168
  set r := {u : G | orderOf u = 2 ∧ u * X.n * u⁻¹ = X.n⁻¹}.ncard
  have hd : d = 3 ∧ r ≠ 0 := by
    by_cases hr : r = 0
    · simp only [hr, ↓reduceIte] at hc
      rw [hr] at hb7
      exfalso
      rcases hd13 with rfl | rfl <;> omega
    · simp only [hr, ↓reduceIte] at hc
      refine ⟨?_, hr⟩
      rcases hd13 with rfl | rfl <;> omega
  obtain ⟨rfl, hr⟩ := hd
  exact ⟨fun Y hY => (hd3 Y hY).1, hd5, hr⟩

include X in
theorem card_centralizer {p : ℕ} (hp : p = 3 ∨ p = 5) {Y : Subgroup G} (hY : Nat.card Y = p) :
    Nat.card (Subgroup.centralizer (Y : Set G)) = 30 := by
  have h := X.h.ncard_centralizing_mul hp hY
  rcases hp with rfl | rfl
  · rw [(X.counts).1 Y hY] at h; omega
  · rw [(X.counts).2.1 Y hY] at h; omega

include X in
theorem exists_A {p : ℕ} (hp : p = 3 ∨ p = 5) {Y : Subgroup G} (hY : Nat.card Y = p) {x : G}
    (hx : orderOf x = 2) (hYx : Y ≤ Subgroup.centralizer ({x} : Set G)) :
    ∃ A : Subgroup G, A ≤ Subgroup.centralizer (Y : Set G) ∧ Y ≤ A ∧
      A ⊓ Subgroup.centralizer ({x} : Set G) = Y ∧ Nat.card A = 15 ∧
      (∀ y ∈ Subgroup.centralizer (Y : Set G), Odd (orderOf y) → y ∈ A) ∧
      (∀ a ∈ A, ∀ b ∈ A, a * b = b * a) ∧
      (A.subgroupOf (Subgroup.centralizer (Y : Set G))).index = 2 := by
  obtain ⟨-, A, -, -, -, hAC, hYA, hAx, hA2, hodd, habel, -⟩ :=
    X.h.bender_4_1_of_centralizer hp hY hx hYx
  have h30 := X.card_centralizer hp hY
  have hA : Nat.card A = 15 := by omega
  refine ⟨A, hAC, hYA, hAx, hA, hodd, habel, ?_⟩
  have h1 := (A.subgroupOf (Subgroup.centralizer (Y : Set G))).card_mul_index
  rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAC).toEquiv, hA, h30] at h1
  omega

omit [Finite G] in
theorem mul_mem_of_index_two {C A : Subgroup G} (hA : (A.subgroupOf C).index = 2) {a b : G}
    (ha : a ∈ C) (hb : b ∈ C) (haA : a ∉ A) (hbA : b ∉ A) : a * b ∈ A := by
  have := (Subgroup.mul_mem_iff_of_index_two hA (a := ⟨a, ha⟩) (b := ⟨b, hb⟩)).mpr
    (iff_of_false (by simpa [Subgroup.mem_subgroupOf] using haA)
      (by simpa [Subgroup.mem_subgroupOf] using hbA))
  simpa [Subgroup.mem_subgroupOf] using this

omit [Finite G] in
theorem not_mem_of_two {A : Subgroup G} (hA : Nat.card A = 15) {a : G} (ha : orderOf a = 2) :
    a ∉ A := by
  intro haA
  have := Subgroup.orderOf_dvd_natCard A haA
  rw [ha, hA] at this
  omega

theorem m_n_conj : X.m * X.n * X.m⁻¹ = X.n ^ 4 := by
  set z := X.m * X.n * X.m⁻¹
  have hz2 : z ^ 2 = X.n := by
    rw [conj_pow, ← X.m_n]
    group
  have hz7 : z ^ 7 = 1 := by rw [conj_pow, X.n_pow_seven]; group
  calc z = z ^ 8 := by rw [show (8 : ℕ) = 7 + 1 from rfl, pow_succ, hz7, one_mul]
    _ = (z ^ 2) ^ 4 := by rw [← pow_mul]
    _ = X.n ^ 4 := by rw [hz2]

theorem exists_s : ∃ s : G, orderOf s = 2 ∧ s * X.n * s⁻¹ = X.n⁻¹ ∧ s * X.m = X.m * s := by
  obtain ⟨v, hv, hvn⟩ := Set.nonempty_of_ncard_ne_zero X.counts.2.2
  have h1 := X.h.ncard_inverting_commute (x := X.n) (t := v) X.n_ne_one
    (by rw [X.orderOf_n]; norm_num) hv hvn X.orderOf_m
    (by rw [X.m_n_conj]; exact Subgroup.npow_mem_zpowers _ _)
  obtain ⟨s, ⟨hs, hsn⟩, hsm⟩ := Set.nonempty_of_ncard_ne_zero (by rw [h1]; norm_num)
  exact ⟨s, hs, hsn, hsm⟩

theorem t_mem_centralizer_m :
    X.t ∈ Subgroup.centralizer ((Subgroup.zpowers X.m : Subgroup G) : Set G) :=
  (mem_centralizer_zpowers_iff' _ _).mpr X.m_t.symm

theorem zpowers_m_le : Subgroup.zpowers X.m ≤ Subgroup.centralizer ({X.t} : Set G) :=
  Subgroup.zpowers_le.mpr X.m_mem_centralizer

theorem card_zpowers_m : Nat.card (Subgroup.zpowers X.m) = 3 := by
  rw [Nat.card_zpowers, X.orderOf_m]

theorem pow_five {x : G} (hx : orderOf x = 2) (hxm : x * X.m = X.m * x) (hxt : x ≠ X.t) :
    (X.t * x) ^ 5 = 1 ∧ X.t * x ≠ 1 := by
  obtain ⟨A, hAC, hUA, -, hA, -, habel, hidx⟩ := X.exists_A (Or.inl rfl) X.card_zpowers_m
    X.h.orderOf_t X.zpowers_m_le
  have hxC : x ∈ Subgroup.centralizer ((Subgroup.zpowers X.m : Subgroup G) : Set G) :=
    (mem_centralizer_zpowers_iff' _ _).mpr hxm
  have htx : X.t * x ∈ A := mul_mem_of_index_two hidx X.t_mem_centralizer_m hxC
    (not_mem_of_two hA X.h.orderOf_t) (not_mem_of_two hA hx)
  have hx2 : x * x = 1 := (orderOf_eq_two_iff.mp hx).1
  have h15 : (X.t * x) ^ 15 = 1 := by
    have := Subgroup.orderOf_dvd_natCard A htx
    rw [hA] at this
    exact orderOf_dvd_iff_pow_eq_one.mp this
  set y := (X.t * x) ^ 5
  have hyA : y ∈ A := A.pow_mem htx 5
  have hy3 : y ^ 3 = 1 := by rw [← pow_mul]; exact h15
  have hty : X.t * y * X.t⁻¹ = y⁻¹ := by
    have hinv : X.t * (X.t * x) * X.t⁻¹ = (X.t * x)⁻¹ := by
      rw [mul_inv_rev, X.h.t_inv, inv_eq_of_mul_eq_one_right hx2, ← mul_assoc, X.t_mul_t,
        one_mul]
    show X.t * (X.t * x) ^ 5 * X.t⁻¹ = ((X.t * x) ^ 5)⁻¹
    rw [← conj_pow, hinv, inv_pow]
  have hm1 : X.m ^ 3 = 1 := X.m_pow_three
  have hymem : y ∈ Subgroup.zpowers X.m := by
    by_cases hy1 : y = 1
    · rw [hy1]; exact Subgroup.one_mem _
    have := mem_zpowers_of_comm habel Nat.prime_three (by rw [hA]; norm_num) hyA
      (hUA (Subgroup.mem_zpowers X.m)) hy3 hm1 X.m_ne_one
    exact this
  have hyt : y * X.t = X.t * y := by
    obtain ⟨k, hk⟩ := hymem
    rw [← hk]
    exact (Commute.zpow_left (show Commute X.m X.t from X.m_t) k).eq
  have hy1 : y = 1 := by
    have hyy : y = y⁻¹ := by
      rw [← hty, ← hyt, mul_assoc, mul_inv_cancel, mul_one]
    have hy2 : y ^ 2 = 1 := by rw [pow_two]; nth_rewrite 2 [hyy]; exact mul_inv_cancel y
    calc y = y ^ 3 * (y ^ 2)⁻¹ := by group
      _ = 1 := by rw [hy3, hy2, inv_one, one_mul]
  refine ⟨hy1, fun h1 => hxt ?_⟩
  calc x = X.t * (X.t * x) := by rw [← mul_assoc, X.t_mul_t, one_mul]
    _ = X.t := by rw [h1, mul_one]

omit [Finite G] in
theorem orderOf_conj' (g x : G) : orderOf (g * x * g⁻¹) = orderOf x := by
  rw [← MulAut.conj_apply, MulEquiv.orderOf_eq]

theorem exists_u {s : G} (hs : orderOf s = 2) (hsm : s * X.m = X.m * s) (hst : s ≠ X.t) :
    ∃ u : G, orderOf u = 2 ∧ u * X.t = X.t * u ∧ u * s = s * u ∧ u * X.m * u⁻¹ = X.m⁻¹ := by
  have hm15 : X.m ^ 15 = 1 := by
    rw [show (15 : ℕ) = 3 * 5 from rfl, pow_mul, X.m_pow_three, one_pow]
  obtain ⟨u₀, hu₀F, hu₀2, hu₀1, hu₀m⟩ :=
    CFSG.Walter.J1.A5Sub.exists_inv X.h.iso X.m_mem_F X.m_ne_one hm15
  have hu₀t : u₀ * X.t = X.t * u₀ := X.h.commute_of_mem_F hu₀F
  have hu₀sq : u₀ * u₀ = 1 := by rw [← pow_two]; exact hu₀2
  have hu₀inv : u₀⁻¹ = u₀ := inv_eq_of_mul_eq_one_right hu₀sq
  have hs2 : s * s = 1 := (orderOf_eq_two_iff.mp hs).1
  have hsinv : s⁻¹ = s := inv_eq_of_mul_eq_one_right hs2
  have htinv : X.t⁻¹ = X.t := X.h.t_inv
  obtain ⟨hp5, hp1⟩ := X.pow_five hs hsm hst
  have : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  obtain ⟨p, hp⟩ : ∃ p, p = X.t * s := ⟨_, rfl⟩
  rw [← hp] at hp5 hp1
  obtain ⟨A, -, -, -, hA, hodd, habel, -⟩ := X.exists_A (Or.inl rfl) X.card_zpowers_m
    X.h.orderOf_t X.zpowers_m_le
  have hpm : p * X.m = X.m * p := by
    rw [hp, mul_assoc, hsm, ← mul_assoc, ← X.m_t, mul_assoc]
  have hpo : orderOf p = 5 := orderOf_eq_prime hp5 hp1
  have hpA : p ∈ A := hodd p ((mem_centralizer_zpowers_iff' _ _).mpr hpm) (by rw [hpo]; decide)
  obtain ⟨q, hq⟩ : ∃ q, q = u₀ * p * u₀⁻¹ := ⟨_, rfl⟩
  have hqm : q * X.m = X.m * q := by
    have h1 := conj_commute (g := u₀) hpm
    rw [hu₀m, ← hq] at h1
    calc q * X.m = X.m * (X.m⁻¹ * q) * X.m := by group
      _ = X.m * (q * X.m⁻¹) * X.m := by rw [h1]
      _ = X.m * q := by group
  have hqo : orderOf q = 5 := by rw [hq, orderOf_conj', hpo]
  have hq5 : q ^ 5 = 1 := by rw [← hqo]; exact pow_orderOf_eq_one q
  have hqA : q ∈ A := hodd q ((mem_centralizer_zpowers_iff' _ _).mpr hqm) (by rw [hqo]; decide)
  have hqmem : q ∈ Subgroup.zpowers p := mem_zpowers_of_comm habel (p := 5) (by norm_num)
    (by rw [hA]; norm_num) hqA hpA hq5 hp5 hp1
  obtain ⟨k, hk5, hqk⟩ := exists_pow_of_mem_zpowers (n := 5) (by norm_num) hp5 hqmem
  have hback : u₀ * q * u₀⁻¹ = p := by
    rw [hq, hu₀inv]
    calc u₀ * (u₀ * p * u₀) * u₀ = (u₀ * u₀) * p * (u₀ * u₀) := by group
      _ = p := by rw [hu₀sq, one_mul, mul_one]
  have hkk : p ^ (k * k) = p ^ 1 := by
    calc p ^ (k * k) = (p ^ k) ^ k := pow_mul p k k
      _ = q ^ k := by rw [hqk]
      _ = u₀ * p ^ k * u₀⁻¹ := by rw [hq, conj_pow]
      _ = u₀ * q * u₀⁻¹ := by rw [hqk]
      _ = p ^ 1 := by rw [pow_one, hback]
  have hmod := pow_eq_pow_iff_modEq.mp hkk
  rw [hpo] at hmod
  interval_cases k
  · exact absurd hmod (by decide)
  ·
    refine ⟨u₀, orderOf_eq_two_iff.mpr ⟨hu₀sq, hu₀1⟩, hu₀t, ?_, hu₀m⟩
    have hup : u₀ * p = p * u₀ := by
      rw [pow_one] at hqk
      rw [← mul_inv_eq_iff_eq_mul, ← hq, hqk]
    have hs' : s = X.t * p := by rw [hp, ← mul_assoc, X.t_mul_t, one_mul]
    rw [hs', ← mul_assoc, hu₀t, mul_assoc, hup, ← mul_assoc]
  · exact absurd hmod (by decide)
  · exact absurd hmod (by decide)
  ·
    have hp4 : p ^ 4 = p⁻¹ := by
      rw [eq_inv_iff_mul_eq_one, ← pow_succ, hp5]
    have hup : u₀ * p * u₀⁻¹ = p⁻¹ := by rw [← hq, hqk, hp4]
    refine ⟨u₀ * X.t, ?_, ?_, ?_, ?_⟩
    · refine orderOf_eq_two_iff.mpr ⟨?_, ?_⟩
      · calc u₀ * X.t * (u₀ * X.t) = u₀ * (X.t * u₀) * X.t := by group
          _ = 1 := by rw [← hu₀t, ← mul_assoc, hu₀sq, one_mul, X.t_mul_t]
      · intro h1
        apply X.t_not_mem_F
        have : X.t = u₀⁻¹ := by
          rw [eq_inv_iff_mul_eq_one, ← hu₀t]; exact h1
        rw [this]
        exact X.F.inv_mem hu₀F
    · rw [← mul_assoc X.t, ← hu₀t]
    · have htp : X.t * p * X.t⁻¹ = p⁻¹ := by
        rw [hp, htinv, mul_inv_rev, hsinv, htinv, ← mul_assoc, X.t_mul_t, one_mul]
      have hconj : (u₀ * X.t) * p * (u₀ * X.t)⁻¹ = p := by
        calc (u₀ * X.t) * p * (u₀ * X.t)⁻¹ = u₀ * (X.t * p * X.t⁻¹) * u₀⁻¹ := by group
          _ = (u₀ * p * u₀⁻¹)⁻¹ := by rw [htp]; group
          _ = p := by rw [hup, inv_inv]
      have hcp : (u₀ * X.t) * p = p * (u₀ * X.t) := mul_inv_eq_iff_eq_mul.mp hconj
      have hs' : s = X.t * p := by rw [hp, ← mul_assoc, X.t_mul_t, one_mul]
      have hut : (u₀ * X.t) * X.t = X.t * (u₀ * X.t) := by rw [← mul_assoc X.t, ← hu₀t]
      rw [hs', ← mul_assoc, hut, mul_assoc, hcp, ← mul_assoc]
    · have htmt : X.t * X.m * X.t⁻¹ = X.m := by
        rw [← X.m_t, mul_inv_cancel_right]
      calc u₀ * X.t * X.m * (u₀ * X.t)⁻¹ = u₀ * (X.t * X.m * X.t⁻¹) * u₀⁻¹ := by group
        _ = X.m⁻¹ := by rw [htmt, hu₀m]

end Setup

end CFSG.Walter.J1Recog
