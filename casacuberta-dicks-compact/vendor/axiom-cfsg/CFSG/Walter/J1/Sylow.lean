/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/Sylow.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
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
public import CFSG.Walter.J1.A5Sub
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Defs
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

open scoped Pointwise

open scoped IsMulCommutative in
theorem eq_one_of_mem_sylow_of_commute_normalizer {G : Type*} [Group G] [Finite G]
    [IsSimpleGroup G] (hnonab : ∃ a b : G, a * b ≠ b * a) {p : ℕ} [Fact p.Prime] (S : Sylow p G)
    [IsMulCommutative (S : Subgroup G)] {z : G} (hzS : z ∈ S)
    (hz : ∀ n ∈ Subgroup.normalizer ((S : Subgroup G) : Set G), n * z = z * n) : z = 1 := by
  classical
  let φ : G →* S := MonoidHom.transfer (MonoidHom.id S)
  have key : ∀ (k : ℕ) (g₀ : G), g₀⁻¹ * z ^ k * g₀ ∈ (S : Subgroup G) →
      g₀⁻¹ * z ^ k * g₀ = z ^ k := by
    intro k g₀ hk
    obtain ⟨n, hn, heq⟩ := Sylow.conj_eq_normalizer_conj_of_mem S (z ^ k) g₀
      (S.toSubgroup.pow_mem hzS k) hk
    rw [heq]
    have hc : Commute n (z ^ k) := Commute.pow_right (hz n hn) k
    rw [mul_assoc, ← hc.eq, ← mul_assoc, inv_mul_cancel, one_mul]
  have hφz : φ z = ⟨z ^ (S : Subgroup G).index, _⟩ :=
    MonoidHom.transfer_eq_pow (MonoidHom.id S) z key
  have hker : φ.ker = ⊤ := by
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal φ.ker with h | h
    · exfalso
      obtain ⟨a, b, hab⟩ := hnonab
      apply hab
      apply (MonoidHom.ker_eq_bot_iff φ).mp h
      rw [map_mul, map_mul, mul_comm]
    · exact h
  have h1 : z ^ (S : Subgroup G).index = 1 := by
    have h : φ z = 1 := (MonoidHom.mem_ker).mp (hker ▸ Subgroup.mem_top z)
    rw [hφz] at h
    exact congrArg Subtype.val h
  have h2 : orderOf z ∣ Nat.card (S : Subgroup G) := Subgroup.orderOf_dvd_natCard _ hzS
  exact orderOf_eq_one_iff.mp (Nat.Coprime.eq_one_of_dvd
    (Nat.Coprime.coprime_dvd_left h2 S.card_coprime_index) (orderOf_dvd_of_pow_eq_one h1))

theorem disjoint_orbit_of_not_mem {A X : Type*} [Group A] [MulAction A X] {x y : X}
    (hy : y ∉ MulAction.orbit A x) : Disjoint (MulAction.orbit A x) (MulAction.orbit A y) := by
  rw [Set.disjoint_left]
  intro w hwx hwy
  have h1 : MulAction.orbit A w = MulAction.orbit A x := MulAction.orbit_eq_iff.mpr hwx
  have h2 : MulAction.orbit A w = MulAction.orbit A y := MulAction.orbit_eq_iff.mpr hwy
  exact hy (MulAction.orbit_eq_iff.mp (h2.symm.trans h1))

theorem orbit_eq_of_ncard_eq_seven {A X : Type*} [Group A] [MulAction A X] [Finite X]
    (T : Set X) (hT : T.ncard = 7) (hTinv : ∀ a : A, ∀ x ∈ T, a • x ∈ T)
    (hodd : ∀ x ∈ T, Odd (MulAction.orbit A x).ncard ∧ (MulAction.orbit A x).ncard ≠ 1) :
    ∀ x ∈ T, MulAction.orbit A x = T := by
  have hsub : ∀ x ∈ T, MulAction.orbit A x ⊆ T := by
    rintro x hx _ ⟨a, rfl⟩
    exact hTinv a x hx
  have hge : ∀ x ∈ T, 3 ≤ (MulAction.orbit A x).ncard := by
    intro x hx
    obtain ⟨⟨k, hk⟩, h1⟩ := hodd x hx
    omega
  intro x hx
  by_contra hne
  have hlt : (MulAction.orbit A x).ncard < 7 :=
    hT ▸ Set.ncard_lt_ncard (LE.le.ssubset_of_ne (hsub x hx) hne)
  obtain ⟨y, hyT, hyx⟩ : ∃ y ∈ T, y ∉ MulAction.orbit A x := by
    by_contra h
    push Not at h
    exact hne (Set.Subset.antisymm (hsub x hx) h)
  have hxy : (MulAction.orbit A x ∪ MulAction.orbit A y).ncard =
      (MulAction.orbit A x).ncard + (MulAction.orbit A y).ncard :=
    Set.ncard_union_eq (disjoint_orbit_of_not_mem hyx)
  have hxyle : (MulAction.orbit A x ∪ MulAction.orbit A y).ncard ≤ 7 :=
    hT ▸ Set.ncard_le_ncard (Set.union_subset (hsub x hx) (hsub y hyT))
  have hx3 : (MulAction.orbit A x).ncard = 3 := by
    obtain ⟨⟨k, hk⟩, _⟩ := hodd x hx
    have := hge y hyT
    omega
  have hy3 : (MulAction.orbit A y).ncard = 3 := by
    obtain ⟨⟨k, hk⟩, _⟩ := hodd y hyT
    have := hge x hx
    omega
  obtain ⟨z, hzT, hzxy⟩ : ∃ z ∈ T, z ∉ MulAction.orbit A x ∪ MulAction.orbit A y := by
    by_contra h
    push Not at h
    have := Set.ncard_le_ncard h
    omega
  have hdz : Disjoint (MulAction.orbit A x ∪ MulAction.orbit A y) (MulAction.orbit A z) :=
    Disjoint.union_left (disjoint_orbit_of_not_mem fun h => hzxy (Or.inl h))
      (disjoint_orbit_of_not_mem fun h => hzxy (Or.inr h))
  have hall := Set.ncard_union_eq hdz
  have hallle : (MulAction.orbit A x ∪ MulAction.orbit A y ∪ MulAction.orbit A z).ncard ≤ 7 :=
    hT ▸ Set.ncard_le_ncard (Set.union_subset (Set.union_subset (hsub x hx) (hsub y hyT))
      (hsub z hzT))
  have := hge z hzT
  omega

theorem sylow_two_card_eight_transitive {G : Type*} [Group G] [Finite G] [IsSimpleGroup G]
    (hnonab : ∃ a b : G, a * b ≠ b * a) (S : Sylow 2 G) (hS : IsMulCommutative (S : Subgroup G))
    (hcard : Nat.card (S : Subgroup G) = 8) :
    ∀ x ∈ (S : Subgroup G), x ≠ 1 → ∀ y ∈ (S : Subgroup G), y ≠ 1 →
      ∃ n ∈ Subgroup.normalizer ((S : Subgroup G) : Set G), n * x * n⁻¹ = y := by
  classical
  set Sg := (S : Subgroup G) with hSg
  set N := Subgroup.normalizer (Sg : Set G) with hN
  set φ : N →* MulAut Sg := Sg.normalizerMonoidHom with hφ
  set A : Subgroup (MulAut Sg) := φ.range with hA
  have hcommS : ∀ a b : Sg, a * b = b * a := fun a b => hS.is_comm.comm a b
  have hAodd : Odd (Nat.card A) := by
    have hSN : Sg ≤ N := Subgroup.le_normalizer
    have hker : Sg.subgroupOf N ≤ φ.ker := by
      rw [hφ, Subgroup.normalizerMonoidHom_ker]
      intro x hx
      rw [Subgroup.mem_subgroupOf] at hx ⊢
      rw [Subgroup.mem_centralizer_iff]
      intro y hy
      exact congrArg Subtype.val (hcommS ⟨y, hy⟩ ⟨x, hx⟩)
    have h1 : φ.ker.index = Nat.card A := Subgroup.index_ker φ
    have h2 : φ.ker.index ∣ (Sg.subgroupOf N).index := Subgroup.index_dvd_of_le hker
    have h3 : (Sg.subgroupOf N).index ∣ Sg.index := Subgroup.relIndex_dvd_index_of_le hSN
    rw [← Nat.not_even_iff_odd, even_iff_two_dvd]
    intro h
    rw [← h1] at h
    exact S.not_dvd_index (h.trans (h2.trans h3))
  have hfix : ∀ x : Sg, (∀ a : A, a • x = x) → x = 1 := by
    intro x hx
    apply Subtype.ext
    have : IsMulCommutative (S : Subgroup G) := hS
    refine eq_one_of_mem_sylow_of_commute_normalizer hnonab S x.2 ?_
    intro n hn
    have h := congrArg Subtype.val (hx ⟨φ ⟨n, hn⟩, ⟨n, hn⟩, rfl⟩)
    change (n : G) * x * n⁻¹ = x at h
    calc n * (x : G) = (n * x * n⁻¹) * n := by group
      _ = x * n := by rw [h]
  set T : Set Sg := {x | x ≠ 1} with hT
  have hTcard : T.ncard = 7 := by
    have : T = (Set.univ : Set Sg) \ {1} := by ext; simp [hT]
    rw [this, Set.ncard_sdiff_singleton_of_mem (Set.mem_univ _), Set.ncard_univ, hcard]
  have hTinv : ∀ a : A, ∀ x ∈ T, a • x ∈ T := by
    intro a x hx h
    apply hx
    have h' : (a : MulAut Sg) x = (a : MulAut Sg) 1 := by rw [map_one]; exact h
    exact (a : MulAut Sg).injective h'
  have horbit : ∀ x ∈ T, MulAction.orbit A x = T := by
    apply orbit_eq_of_ncard_eq_seven T hTcard hTinv
    intro x hx
    have hdvd : (MulAction.orbit A x).ncard ∣ Nat.card A := by
      rw [← MulAction.index_stabilizer]
      exact Subgroup.index_dvd_card _
    refine ⟨Odd.of_dvd_nat hAodd hdvd, fun h1 => hx (hfix x ?_)⟩
    intro a
    obtain ⟨y, hy⟩ := Set.ncard_eq_one.mp h1
    have hxo : x ∈ MulAction.orbit A x := MulAction.mem_orbit_self x
    have hao : a • x ∈ MulAction.orbit A x := MulAction.mem_orbit x a
    rw [hy] at hxo hao
    rw [Set.mem_singleton_iff] at hxo hao
    rw [hao, hxo]
  intro x hx hx1 y hy hy1
  have hxT : (⟨x, hx⟩ : Sg) ∈ T := fun h => hx1 (congrArg Subtype.val h)
  have hyT : (⟨y, hy⟩ : Sg) ∈ T := fun h => hy1 (congrArg Subtype.val h)
  rw [← horbit _ hxT] at hyT
  obtain ⟨⟨a, n, rfl⟩, ha⟩ := hyT
  exact ⟨n, n.2, congrArg Subtype.val ha⟩

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

theorem relIndex_inf_F (S : Sylow 2 G) (htS : h.t ∈ S) :
    ((S : Subgroup G) ⊓ h.F).relIndex S = 2 := by
  rw [Subgroup.relIndex, Subgroup.index_eq_two_iff]
  refine ⟨⟨h.t, htS⟩, fun b => ?_⟩
  simp only [Subgroup.mem_subgroupOf, Subgroup.coe_mul, Subgroup.mem_inf]
  have hbS : (b : G) ∈ (S : Subgroup G) := b.2
  have hbC := h.sylow_le_centralizer S htS hbS
  by_cases hb : (b : G) ∈ h.F
  · refine Or.inr ⟨⟨hbS, hb⟩, fun ⟨_, hbt⟩ => h.t_not_mem ?_⟩
    have : h.t = (b : G)⁻¹ * (b * h.t) := by group
    rw [this]
    exact h.F.mul_mem (h.F.inv_mem hb) hbt
  · refine Or.inl ⟨⟨(S : Subgroup G).mul_mem hbS htS, ?_⟩, fun ⟨_, hb'⟩ => hb hb'⟩
    rcases h.mem_centralizer_t.mp hbC with hb' | hb'
    · exact absurd hb' hb
    · rw [h.commute_of_mem hbC]
      exact hb'

theorem card_sylow_and (S : Sylow 2 G) (htS : h.t ∈ S) :
    Nat.card (S : Subgroup G) = 8 ∧ Nat.card ((S : Subgroup G) ⊓ h.F : Subgroup G) = 4 := by
  have h1 := Subgroup.relIndex_mul_card ((S : Subgroup G) ⊓ h.F) S
  rw [h.relIndex_inf_F S htS, inf_assoc, inf_comm h.F, ← inf_assoc, inf_idem] at h1
  have hV4 : Nat.card ((S : Subgroup G) ⊓ h.F : Subgroup G) ∣ 4 :=
    A5Sub.card_dvd_four_of_isPGroup h.iso inf_le_right (S.isPGroup.to_le inf_le_left)
  have h8 : 8 ∣ Nat.card (S : Subgroup G) := by
    have : 2 ^ 3 ∣ Nat.card G := by
      have := Subgroup.card_subgroup_dvd_card (Subgroup.centralizer ({h.t} : Set G))
      rw [h.card_centralizer] at this
      exact (by norm_num : 2 ^ 3 ∣ 120).trans this
    exact S.pow_dvd_card_of_pow_dvd_card this
  have hle : Nat.card ((S : Subgroup G) ⊓ h.F : Subgroup G) ≤ 4 := Nat.le_of_dvd (by norm_num) hV4
  have hpos : 0 < Nat.card ((S : Subgroup G) ⊓ h.F : Subgroup G) := Nat.card_pos
  refine ⟨by omega, by omega⟩

theorem card_sylow (S : Sylow 2 G) (htS : h.t ∈ S) : Nat.card (S : Subgroup G) = 8 :=
  (h.card_sylow_and S htS).1

theorem card_inf_F (S : Sylow 2 G) (htS : h.t ∈ S) :
    Nat.card ((S : Subgroup G) ⊓ h.F : Subgroup G) = 4 :=
  (h.card_sylow_and S htS).2

theorem mul_self_of_mem_inf_F {S : Sylow 2 G} {x : G} (hx : x ∈ (S : Subgroup G) ⊓ h.F) :
    x * x = 1 := by
  obtain ⟨k, hk⟩ := S.isPGroup ⟨x, hx.1⟩
  have hk' := congrArg Subtype.val hk
  simp only [Subgroup.coe_pow, Subgroup.coe_one] at hk'
  rw [← pow_two]
  exact A5Sub.sq_eq_one_of_pow h.iso hx.2 hk'

theorem mul_self_of_mem_sylow (S : Sylow 2 G) (htS : h.t ∈ S) {x : G}
    (hx : x ∈ S) : x * x = 1 := by
  rcases h.mem_centralizer_t.mp (h.sylow_le_centralizer S htS hx) with hxF | hxF
  · exact h.mul_self_of_mem_inf_F ⟨hx, hxF⟩
  · have hy := h.mul_self_of_mem_inf_F (S := S) ⟨(S : Subgroup G).mul_mem htS hx, hxF⟩
    have hc : h.t * x = x * h.t := (h.commute_of_mem (h.sylow_le_centralizer S htS hx)).symm
    calc x * x = (h.t * h.t) * (x * x) := by rw [h.t_mul_t, one_mul]
      _ = h.t * (h.t * x) * x := by group
      _ = h.t * (x * h.t) * x := by rw [hc]
      _ = (h.t * x) * (h.t * x) := by group
      _ = 1 := hy

theorem centralizer_sylow (S : Sylow 2 G) (htS : h.t ∈ S) :
    Subgroup.centralizer ((S : Subgroup G) : Set G) = S := by
  have hab := h.abelian_sylow S
  have hCV := A5Sub.inf_centralizer_eq h.iso (inf_le_right : (S : Subgroup G) ⊓ h.F ≤ h.F)
    (h.card_inf_F S htS)
  apply le_antisymm
  · intro x hx
    have hxt : x ∈ Subgroup.centralizer ({h.t} : Set G) :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
        ((Subgroup.mem_centralizer_iff.mp hx h.t htS).symm)
    have hcV : ∀ y, y ∈ Subgroup.centralizer ((S : Subgroup G) : Set G) →
        y ∈ Subgroup.centralizer (((S : Subgroup G) ⊓ h.F : Subgroup G) : Set G) :=
      fun y hy => Subgroup.centralizer_le
        (s := (((S : Subgroup G) ⊓ h.F : Subgroup G) : Set G))
        (t := ((S : Subgroup G) : Set G)) (fun z hz => hz.1) hy
    rcases h.mem_centralizer_t.mp hxt with hxF | hxF
    · have : x ∈ h.F ⊓ Subgroup.centralizer (((S : Subgroup G) ⊓ h.F : Subgroup G) : Set G) :=
        ⟨hxF, hcV x hx⟩
      rw [hCV] at this
      exact this.1
    · have htC : h.t ∈ Subgroup.centralizer ((S : Subgroup G) : Set G) := by
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        exact congrArg Subtype.val (hab.is_comm.comm ⟨y, hy⟩ ⟨h.t, htS⟩)
      have : h.t * x ∈ h.F ⊓
          Subgroup.centralizer (((S : Subgroup G) ⊓ h.F : Subgroup G) : Set G) :=
        ⟨hxF, hcV _ (Subgroup.mul_mem _ htC hx)⟩
      rw [hCV] at this
      have hx' : x = h.t * (h.t * x) := by rw [← mul_assoc, h.t_mul_t, one_mul]
      rw [hx']
      exact (S : Subgroup G).mul_mem htS this.1
  · intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact congrArg Subtype.val (hab.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)

theorem exists_conj_of_mem_sylow (S : Sylow 2 G) (htS : h.t ∈ S) {x y : G}
    (hx : x ∈ S) (hx1 : x ≠ 1) (hy : y ∈ S) (hy1 : y ≠ 1) :
    ∃ n ∈ Subgroup.normalizer ((S : Subgroup G) : Set G), n * x * n⁻¹ = y := by
  have := h.isSimpleGroup
  exact sylow_two_card_eight_transitive h.nonabelian S (h.abelian_sylow S) (h.card_sylow S htS)
    x hx hx1 y hy hy1

theorem exists_conj_eq_t {x : G} (hx : orderOf x = 2) : ∃ g : G, g * x * g⁻¹ = h.t := by
  have hx2 : IsPGroup 2 (Subgroup.zpowers x) := IsPGroup.of_card (n := 1) (by
    rw [Nat.card_zpowers, hx, pow_one])
  have ht2 : IsPGroup 2 (Subgroup.zpowers h.t) := IsPGroup.of_card (n := 1) (by
    rw [Nat.card_zpowers, h.orderOf_t, pow_one])
  obtain ⟨S', hS'⟩ := hx2.exists_le_sylow
  obtain ⟨S, hS⟩ := ht2.exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G S' S
  have htS : h.t ∈ S := hS (Subgroup.mem_zpowers _)
  have hgx : g * x * g⁻¹ ∈ S := by
    rw [← hg]
    change g * x * g⁻¹ ∈ MulAut.conj g • (S' : Subgroup G)
    have := Subgroup.smul_mem_pointwise_smul x (MulAut.conj g) (S' : Subgroup G)
      (hS' (Subgroup.mem_zpowers x))
    simpa [MulAut.smul_def, MulAut.conj_apply] using this
  have hgx1 : g * x * g⁻¹ ≠ 1 := by
    intro h1
    have := congrArg (fun w => g⁻¹ * w * g) h1
    simp only [mul_one, inv_mul_cancel, mul_assoc, inv_mul_cancel_left] at this
    rw [this, orderOf_one] at hx
    omega
  obtain ⟨n, -, hn⟩ := h.exists_conj_of_mem_sylow S htS hgx hgx1 htS h.t_ne_one
  exact ⟨n * g, by rw [← hn]; group⟩

include h in
theorem isConj_of_orderOf_eq_two {x y : G} (hx : orderOf x = 2) (hy : orderOf y = 2) :
    IsConj x y := by
  obtain ⟨g, hg⟩ := h.exists_conj_eq_t hx
  obtain ⟨k, hk⟩ := h.exists_conj_eq_t hy
  refine isConj_iff.mpr ⟨k⁻¹ * g, ?_⟩
  rw [show k⁻¹ * g * x * (k⁻¹ * g)⁻¹ = k⁻¹ * (g * x * g⁻¹) * k by group, hg, ← hk]
  group

theorem exists_sylow_mem_t : ∃ S : Sylow 2 G, h.t ∈ S := by
  have ht2 : IsPGroup 2 (Subgroup.zpowers h.t) := IsPGroup.of_card (n := 1) (by
    rw [Nat.card_zpowers, h.orderOf_t, pow_one])
  obtain ⟨S, hS⟩ := ht2.exists_le_sylow
  exact ⟨S, hS (Subgroup.mem_zpowers _)⟩

include h in
theorem card_sylow' (S : Sylow 2 G) : Nat.card (S : Subgroup G) = 8 := by
  obtain ⟨T, hT⟩ := h.exists_sylow_mem_t
  rw [Sylow.card_eq_multiplicity, ← Sylow.card_eq_multiplicity T, h.card_sylow T hT]

end JankoHyp

end CFSG.Walter.J1
