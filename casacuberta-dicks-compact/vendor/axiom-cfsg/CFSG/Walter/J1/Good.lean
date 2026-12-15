/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/Good.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.J1.A5
public import CFSG.Walter.J1.A5Sub
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Classify
public import CFSG.Walter.J1.Complement
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.MaxInv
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

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

omit [Finite G] in
theorem prime_of_three_or_five {p : ℕ} (hp : p = 3 ∨ p = 5) : p.Prime := by
  rcases hp with rfl | rfl <;> norm_num

omit [Finite G] in
theorem odd_of_three_or_five {p : ℕ} (hp : p = 3 ∨ p = 5) : Odd p := by
  rcases hp with rfl | rfl <;> decide

omit [Finite G] in
theorem exists_gen {U : Subgroup G} {p : ℕ} (hp : p = 3 ∨ p = 5) (hUp : Nat.card U = p) :
    ∃ u ∈ U, u ≠ 1 ∧ U = Subgroup.zpowers u ∧ u ^ p = 1 := by
  have hpp := prime_of_three_or_five hp
  obtain ⟨u, hu, hu1⟩ := exists_ne_one_of_card hUp hpp.one_lt
  exact ⟨u, hu, hu1, eq_zpowers_of_card_prime hpp hUp hu hu1, by
    rw [← hUp]; exact pow_card_eq_one_of_mem hu⟩

theorem mem_of_commute_F {U : Subgroup G} (hUF : U ≤ h.F) {p : ℕ} (hp : p = 3 ∨ p = 5)
    (hUp : Nat.card U = p) {f : G} (hf : f ∈ h.F)
    (hfU : f ∈ Subgroup.centralizer (U : Set G)) : f ∈ U := by
  obtain ⟨u, hu, hu1, hUu, hup⟩ := exists_gen hp hUp
  have hc : u * f = f * u := Subgroup.mem_centralizer_iff.mp hfU u hu
  rw [hUu]
  rcases hp with rfl | rfl
  · exact A5Sub.mem_zpowers_of_commute_three h.iso (hUF hu) hf hup hu1 hc
  · exact A5Sub.mem_zpowers_of_commute_five h.iso (hUF hu) hf hup hu1 hc

theorem mem_centralizer_of_mem_centralizer_t {U : Subgroup G} (hUF : U ≤ h.F) {p : ℕ}
    (hp : p = 3 ∨ p = 5) (hUp : Nat.card U = p) {x : G}
    (hxU : x ∈ Subgroup.centralizer (U : Set G))
    (hxt : x ∈ Subgroup.centralizer ({h.t} : Set G)) : x ∈ U ∨ h.t * x ∈ U := by
  have htU : h.t ∈ Subgroup.centralizer (U : Set G) := by
    rw [Subgroup.mem_centralizer_iff]
    intro u hu
    exact h.commute_of_mem_F (hUF hu)
  rcases h.mem_centralizer_t.mp hxt with hxF | hxF
  · exact Or.inl (h.mem_of_commute_F hUF hp hUp hxF hxU)
  · exact Or.inr (h.mem_of_commute_F hUF hp hUp hxF (Subgroup.mul_mem _ htU hxU))

theorem t_mem_centralizer_of_le_F {U : Subgroup G} (hUF : U ≤ h.F) :
    h.t ∈ Subgroup.centralizer (U : Set G) := by
  rw [Subgroup.mem_centralizer_iff]
  intro u hu
  exact h.commute_of_mem_F (hUF hu)

omit [Finite G] in
theorem eq_one_of_two_of_odd {X : Subgroup G} (hX : Odd (Nat.card X)) {x : G} (hx : x ∈ X)
    {k : ℕ} (hk : x ^ 2 ^ k = 1) : x = 1 := by
  have h1 : orderOf x ∣ Nat.card X := Subgroup.orderOf_dvd_natCard X hx
  have h2 : orderOf x ∣ 2 ^ k := orderOf_dvd_of_pow_eq_one hk
  have hcop : Nat.Coprime (Nat.card X) (2 ^ k) :=
    Nat.Coprime.pow_right k (Nat.coprime_two_right.mpr hX)
  exact orderOf_eq_one_iff.mp (Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left h1 hcop)
    h2)

theorem eq_zpowers_t {U : Subgroup G} (hUF : U ≤ h.F) {p : ℕ} (hp : p = 3 ∨ p = 5)
    (hUp : Nat.card U = p) {R : Subgroup G} (hR : IsPGroup 2 R)
    (hRU : R ≤ Subgroup.centralizer (U : Set G)) (htR : Subgroup.zpowers h.t ≤ R) :
    R = Subgroup.zpowers h.t := by
  have hUodd : Odd (Nat.card U) := hUp ▸ odd_of_three_or_five hp
  obtain ⟨S, hRS⟩ := hR.exists_le_sylow
  have hSab := h.abelian_sylow S
  have htS : h.t ∈ S := hRS (htR (Subgroup.mem_zpowers _))
  refine le_antisymm (fun x hx => ?_) htR
  have hxt : x ∈ Subgroup.centralizer ({h.t} : Set G) := h.sylow_le_centralizer S htS (hRS hx)
  rw [mem_zpowers_of_orderOf_eq_two h.orderOf_t]
  obtain ⟨k, hk⟩ := hR ⟨x, hx⟩
  have hk' : x ^ 2 ^ k = 1 := by simpa using congrArg Subtype.val hk
  rcases h.mem_centralizer_of_mem_centralizer_t hUF hp hUp (hRU hx) hxt with hxU | hxU
  · exact Or.inl (eq_one_of_two_of_odd hUodd hxU hk')
  · right
    obtain ⟨j, hj⟩ := hR ⟨h.t * x, R.mul_mem (htR (Subgroup.mem_zpowers _)) hx⟩
    have hj' : (h.t * x) ^ 2 ^ j = 1 := by simpa using congrArg Subtype.val hj
    have := eq_one_of_two_of_odd hUodd hxU hj'
    have hx' : x = h.t⁻¹ := eq_inv_of_mul_eq_one_right this
    rw [hx', h.t_inv]

theorem exists_oddPart {U : Subgroup G} (hUF : U ≤ h.F) {p : ℕ} (hp : p = 3 ∨ p = 5)
    (hUp : Nat.card U = p) :
    ∃ A : Subgroup G, A ≤ Subgroup.centralizer (U : Set G) ∧
      (A.subgroupOf (Subgroup.centralizer (U : Set G))).Normal ∧ ¬ 2 ∣ Nat.card A ∧
      Nat.card A * 2 = Nat.card (Subgroup.centralizer (U : Set G)) ∧
      ∀ x ∈ Subgroup.centralizer (U : Set G), Odd (orderOf x) → x ∈ A := by
  have htU := h.t_mem_centralizer_of_le_F hUF
  have ht2 : IsPGroup 2 (Subgroup.zpowers h.t) := IsPGroup.of_card (n := 1) (by
    rw [Nat.card_zpowers, h.orderOf_t, pow_one])
  obtain ⟨A, hAK, hAN, hA2, hAcard, hAodd⟩ := exists_odd_complement
    (K := Subgroup.centralizer (U : Set G)) (T := Subgroup.zpowers h.t)
    ((Subgroup.zpowers_le).mpr htU) ht2
    (fun R hRK hR2 htR => h.eq_zpowers_t hUF hp hUp hR2 hRK htR)
    (by
      intro n _ hnT x hx
      have hnt : n * h.t * n⁻¹ = h.t := by
        rcases (mem_zpowers_of_orderOf_eq_two h.orderOf_t).mp
          ((Subgroup.mem_normalizer_iff.mp hnT h.t).mp (Subgroup.mem_zpowers _)) with h1 | h1
        · exfalso
          apply h.t_ne_one
          have := congrArg (fun w => n⁻¹ * w * n) h1
          simpa [mul_assoc] using this
        · exact h1
      have hnt' : n * h.t = h.t * n := by
        calc n * h.t = (n * h.t * n⁻¹) * n := by group
          _ = h.t * n := by rw [hnt]
      obtain ⟨k, rfl⟩ := hx
      exact (Commute.zpow_right hnt' k).eq)
  refine ⟨A, hAK, hAN, hA2, ?_, hAodd⟩
  rw [← hAcard, Nat.card_zpowers, h.orderOf_t]

theorem exists_inv_of_le_F {U : Subgroup G} (hUF : U ≤ h.F) {p : ℕ} (hp : p = 3 ∨ p = 5)
    (hUp : Nat.card U = p) :
    ∃ τ ∈ h.F, orderOf τ = 2 ∧ ∀ u ∈ U, τ * u * τ⁻¹ = u⁻¹ := by
  obtain ⟨u, hu, hu1, hUu, hup⟩ := exists_gen hp hUp
  obtain ⟨τ, hτF, hτ2, hτ1, hτu⟩ := A5Sub.exists_inv h.iso (hUF hu) hu1 (by
    rcases hp with rfl | rfl
    · rw [show (15 : ℕ) = 3 * 5 by norm_num, pow_mul, hup, one_pow]
    · rw [show (15 : ℕ) = 5 * 3 by norm_num, pow_mul, hup, one_pow])
  refine ⟨τ, hτF, orderOf_eq_prime hτ2 hτ1, fun v hv => ?_⟩
  rw [hUu] at hv
  obtain ⟨k, rfl⟩ := hv
  change τ * u ^ k * τ⁻¹ = (u ^ k)⁻¹
  rw [← MulAut.conj_apply, map_zpow, MulAut.conj_apply, hτu, inv_zpow]

theorem oddPart_classify {U : Subgroup G} (hUF : U ≤ h.F) {p : ℕ} (hp : p = 3 ∨ p = 5)
    (hUp : Nat.card U = p) :
    ∃ τ ∈ h.F, ∃ A : Subgroup G, IsFour h.t τ ∧ (∀ u ∈ U, τ * u * τ⁻¹ = u⁻¹) ∧
      IsMaxInv h.t τ A ∧ A ≤ Subgroup.centralizer (U : Set G) ∧ U ≤ A ∧
      A ⊓ Subgroup.centralizer ({h.t} : Set G) = U ∧
      Nat.card A * 2 = Nat.card (Subgroup.centralizer (U : Set G)) ∧
      (∀ x ∈ Subgroup.centralizer (U : Set G), Odd (orderOf x) → x ∈ A) ∧
      (∀ x ∈ A, ∀ y ∈ A, x * y = y * x) ∧
      (Nat.card A = 3 ∨ Nat.card A = 5 ∨ Nat.card A = 15 ∨ Nat.card A = 27 ∨
        Nat.card A = 125) := by
  have hpp := prime_of_three_or_five hp
  have hUodd : Odd (Nat.card U) := hUp ▸ odd_of_three_or_five hp
  obtain ⟨τ, hτF, hτ, hτU⟩ := h.exists_inv_of_le_F hUF hp hUp
  obtain ⟨A, hAK, hAN, hA2, hAcard, hAodd⟩ := h.exists_oddPart hUF hp hUp
  have hAoddc : Odd (Nat.card A) := Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp hA2)
  have hT : IsFour h.t τ := ⟨h.orderOf_t, hτ, fun h1 => h.t_not_mem (h1 ▸ hτF),
    (h.commute_of_mem_F hτF).symm⟩
  obtain ⟨u, hu, hu1, hUu, hup⟩ := exists_gen hp hUp
  have hUab : ∀ x ∈ U, ∀ y ∈ U, x * y = y * x := by
    rw [hUu]
    rintro _ ⟨i, rfl⟩ _ ⟨j, rfl⟩
    exact (Commute.zpow_zpow_self u i j).eq
  have hUC : U ≤ Subgroup.centralizer (U : Set G) := fun x hx =>
    Subgroup.mem_centralizer_iff.mpr fun y hy => hUab y hy x hx
  have hUA : U ≤ A := fun x hx => hAodd x (hUC hx)
    (Odd.of_dvd_nat hUodd (Subgroup.orderOf_dvd_natCard U hx))
  have htC := h.t_mem_centralizer_of_le_F hUF
  have hτN : τ ∈ Subgroup.normalizer ((Subgroup.centralizer (U : Set G) : Subgroup G) :
      Set G) := by
    refine mem_normalizer_of_conj_mem fun x hx => Subgroup.mem_centralizer_iff.mpr fun v hv => ?_
    have hv' : τ⁻¹ * v * τ ∈ U := by
      have hτinv : τ⁻¹ = τ := inv_eq_of_mul_eq_one_right ((orderOf_eq_two_iff).mp hτ).1
      have e : τ⁻¹ * v * τ = τ * v * τ⁻¹ := by rw [hτinv]
      rw [e, hτU v hv]
      exact U.inv_mem hv
    have := Subgroup.mem_centralizer_iff.mp hx _ hv'
    calc v * (τ * x * τ⁻¹) = τ * ((τ⁻¹ * v * τ) * x) * τ⁻¹ := by group
      _ = τ * (x * (τ⁻¹ * v * τ)) * τ⁻¹ := by rw [this]
      _ = τ * x * τ⁻¹ * v := by group
  have hnormA : ∀ s ∈ Subgroup.normalizer ((Subgroup.centralizer (U : Set G) : Subgroup G) :
      Set G), s ∈ Subgroup.normalizer (A : Set G) := by
    intro s hs
    refine mem_normalizer_of_conj_mem fun x hx => hAodd _
      ((Subgroup.mem_normalizer_iff.mp hs x).mp (hAK hx)) ?_
    rw [← MulAut.conj_apply, MulEquiv.orderOf_eq]
    exact Odd.of_dvd_nat hAoddc (Subgroup.orderOf_dvd_natCard A hx)
  have hAinv : IsInv h.t τ A := ⟨hAoddc, hnormA _ (Subgroup.le_normalizer htC), hnormA τ hτN⟩
  obtain ⟨M, hAM, hM⟩ := exists_isMaxInv hAinv
  obtain ⟨hMab, hMcard⟩ := h.abelian_and_card hT hM
  have hMC : M ≤ Subgroup.centralizer (U : Set G) := fun x hx =>
    Subgroup.mem_centralizer_iff.mpr fun y hy => hMab y (hAM (hUA hy)) x hx
  have hMA : M ≤ A := fun x hx => hAodd x (hMC hx)
    (Odd.of_dvd_nat hM.1.1 (Subgroup.orderOf_dvd_natCard M hx))
  have hAeq : M = A := le_antisymm hMA hAM
  subst hAeq
  have hCt : M ⊓ Subgroup.centralizer ({h.t} : Set G) = U := by
    refine le_antisymm (fun x hx => ?_) (le_inf hUA fun x hx =>
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (h.commute_of_mem_F (hUF hx)))
    rcases h.mem_centralizer_of_mem_centralizer_t hUF hp hUp (hMC hx.1) hx.2 with hxU | hxU
    · exact hxU
    · exfalso
      have h1 : h.t = (h.t * x) * x⁻¹ := by group
      have hodd : Odd (orderOf h.t) := by
        have hc : Commute (h.t * x) x⁻¹ := by
          have hxt : x * h.t = h.t * x := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx.2
          show (h.t * x) * x⁻¹ = x⁻¹ * (h.t * x)
          calc (h.t * x) * x⁻¹ = h.t := by group
            _ = x⁻¹ * (x * h.t) := by group
            _ = x⁻¹ * (h.t * x) := by rw [hxt]
        have h2 : orderOf (h.t * x) ∣ Nat.card U := Subgroup.orderOf_dvd_natCard U hxU
        have h3 : orderOf x⁻¹ ∣ Nat.card M := by
          rw [orderOf_inv]; exact Subgroup.orderOf_dvd_natCard M hx.1
        have h4 := Commute.orderOf_mul_dvd_mul_orderOf hc
        rw [h1]
        exact Odd.of_dvd_nat (hUodd.mul hM.1.1) (h4.trans (Nat.mul_dvd_mul h2 h3))
      rw [h.orderOf_t] at hodd
      exact absurd hodd (by decide)
  refine ⟨τ, hτF, M, hT, hτU, hM, hMC, hUA, hCt, hAcard, hAodd, hMab, ?_⟩
  rcases hMcard with h1 | h1 | h1 | h1 | h1 | h1
  · exfalso
    have := Subgroup.card_le_of_le hUA
    rw [h1, hUp] at this
    exact absurd this (by rcases hp with rfl | rfl <;> norm_num)
  all_goals simp [h1]

end JankoHyp

end CFSG.Walter.J1
