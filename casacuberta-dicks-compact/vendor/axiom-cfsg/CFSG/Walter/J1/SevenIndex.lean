/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/SevenIndex.lean`.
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
public import CFSG.Walter.J1.Classify
public import CFSG.Walter.J1.Coprime
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.GoodCount
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.Seven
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

include h in
theorem exists_mul_of_involution {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) {w : G} (hw : orderOf w = 2)
    (hwN : w ∈ Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) : Subgroup G) :
      Set G)) :
    w * t ∈ Subgroup.centralizer ({x} : Set G) := by
  set A := Subgroup.centralizer ({x} : Set G)
  have hw2 := (orderOf_eq_two_iff.mp hw).1
  have hwinv : ∀ a ∈ A, w * a * w⁻¹ = a⁻¹ :=
    inv_of_inf_centralizer_eq_bot hw2 hwN (by
      rw [inf_comm]
      rw [eq_bot_iff]
      intro z ⟨hzw, hzx⟩
      have := h.inf_centralizer_eq_bot hx1 hx hw
      rw [eq_bot_iff] at this
      exact this ⟨hzx, hzw⟩)
  have htinv : ∀ a ∈ A, t * a * t⁻¹ = a⁻¹ := h.inv_of_mem_centralizer hx1 hx ht htx
  have h1 : w * t * x * (w * t)⁻¹ = x := by
    rw [mul_inv_rev, show w * t * x * (t⁻¹ * w⁻¹) = w * (t * x * t⁻¹) * w⁻¹ by group,
      htinv x (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl),
      show w * x⁻¹ * w⁻¹ = (w * x * w⁻¹)⁻¹ by group,
      hwinv x (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl), inv_inv]
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  calc w * t * x = w * t * x * (w * t)⁻¹ * (w * t) := by group
    _ = x * (w * t) := by rw [h1]

include h in
theorem exists_mem_centralizer_of_mem_normalizer {x t : G} (hx1 : x ≠ 1)
    (hx : Nat.Coprime (orderOf x) 30) (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) {g : G}
    (hg : g ∈ Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) : Subgroup G) :
      Set G)) :
    ∃ b ∈ Subgroup.centralizer ({x} : Set G), b⁻¹ * g ∈ Subgroup.centralizer ({t} : Set G) := by
  set A := Subgroup.centralizer ({x} : Set G)
  have ht2 := (orderOf_eq_two_iff.mp ht).1
  have htinv : ∀ a ∈ A, t * a * t⁻¹ = a⁻¹ := h.inv_of_mem_centralizer hx1 hx ht htx
  have htN : t ∈ Subgroup.normalizer (A : Set G) :=
    mem_normalizer_of_conj_mem fun a ha => by rw [htinv a ha]; exact A.inv_mem ha
  have hw : orderOf (g * t * g⁻¹) = 2 := by rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, ht]
  have hwN : g * t * g⁻¹ ∈ Subgroup.normalizer (A : Set G) :=
    Subgroup.mul_mem _ (Subgroup.mul_mem _ hg htN) (Subgroup.inv_mem _ hg)
  have ha := h.exists_mul_of_involution hx1 hx ht htx hw hwN
  set a := g * t * g⁻¹ * t
  have hodd : Odd (Nat.card A) := by
    have hc := h.coprime_card_centralizer hx1 hx
    rw [Nat.odd_iff]
    by_contra h0
    have h2 : 2 ∣ Nat.card A := Nat.dvd_of_mod_eq_zero (by omega)
    have := Nat.dvd_gcd h2 (by norm_num : 2 ∣ 30)
    rw [hc] at this
    norm_num at this
  obtain ⟨j, hj⟩ := hodd
  set b := a ^ (j + 1)
  have hbA : b ∈ A := A.pow_mem ha _
  have hb2 : b * b = a := by
    rw [← pow_two, ← pow_mul, show (j + 1) * 2 = Nat.card A + 1 by omega, pow_succ,
      pow_card_eq_one_of_mem ha, one_mul]
  refine ⟨b, hbA, ?_⟩
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  have hbt : b * t * b⁻¹ = g * t * g⁻¹ := by
    have h1 : t * b⁻¹ * t⁻¹ = b := by rw [htinv _ (A.inv_mem hbA), inv_inv]
    calc b * t * b⁻¹ = b * (t * b⁻¹ * t⁻¹) * t := by group
      _ = b * b * t := by rw [h1]
      _ = a * t := by rw [hb2]
      _ = g * t * g⁻¹ := by simp only [a]; rw [mul_assoc, ht2, mul_one]
  calc b⁻¹ * g * t = b⁻¹ * (g * t * g⁻¹) * g := by group
    _ = b⁻¹ * (b * t * b⁻¹) * g := by rw [hbt]
    _ = t * (b⁻¹ * g) := by group

include h in
theorem card_normalizer_eq {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) :
    Nat.card (Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) : Subgroup G) : Set G)) =
      Nat.card (Subgroup.centralizer ({x} : Set G)) *
        Nat.card (Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) : Subgroup G) :
          Set G) ⊓ Subgroup.centralizer ({t} : Set G) : Subgroup G) := by
  set A := Subgroup.centralizer ({x} : Set G)
  set N := Subgroup.normalizer (A : Set G)
  set L := N ⊓ Subgroup.centralizer ({t} : Set G)
  have hbot := h.inf_centralizer_eq_bot hx1 hx ht
  let φ : A × L → N := fun p => ⟨p.1 * p.2, N.mul_mem (Subgroup.le_normalizer p.1.2) p.2.2.1⟩
  have hφ : Function.Bijective φ := by
    constructor
    · rintro ⟨a, l⟩ ⟨a', l'⟩ hal
      have h1 : (a : G) * l = a' * l' := congrArg Subtype.val hal
      have h2 : (a' : G)⁻¹ * a = l' * (l : G)⁻¹ := by
        calc (a' : G)⁻¹ * a = (a' : G)⁻¹ * (a * l) * (l : G)⁻¹ := by group
          _ = (a' : G)⁻¹ * (a' * l') * (l : G)⁻¹ := by rw [h1]
          _ = l' * (l : G)⁻¹ := by group
      have h3 : (a' : G)⁻¹ * a ∈ A ⊓ Subgroup.centralizer ({t} : Set G) :=
        ⟨A.mul_mem (A.inv_mem a'.2) a.2, h2 ▸ Subgroup.mul_mem _ l'.2.2
          (Subgroup.inv_mem _ l.2.2)⟩
      rw [hbot, Subgroup.mem_bot] at h3
      have h4 : (a : G) = a' := by
        calc (a : G) = a' * ((a' : G)⁻¹ * a) := by group
          _ = a' := by rw [h3, mul_one]
      have h5 : (l : G) = l' := by
        rw [h4] at h1
        exact mul_left_cancel h1
      exact Prod.ext (Subtype.ext h4) (Subtype.ext h5)
    · rintro ⟨g, hg⟩
      obtain ⟨b, hbA, hbg⟩ := h.exists_mem_centralizer_of_mem_normalizer hx1 hx ht htx hg
      refine ⟨⟨⟨b, hbA⟩, ⟨b⁻¹ * g, N.mul_mem (N.inv_mem (Subgroup.le_normalizer hbA)) hg,
        hbg⟩⟩, ?_⟩
      apply Subtype.ext
      change b * (b⁻¹ * g) = g
      group
  rw [← Nat.card_congr (Equiv.ofBijective φ hφ), Nat.card_prod]

include h in
theorem mem_of_mem_normalizer {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) {z : G}
    (hz : z ∈ Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) : Subgroup G) : Set G))
    (hzc : Nat.Coprime (orderOf z) 120) : z ∈ Subgroup.centralizer ({x} : Set G) := by
  set A := Subgroup.centralizer ({x} : Set G)
  set N := Subgroup.normalizer (A : Set G)
  obtain ⟨b, hbA, hl⟩ := h.exists_mem_centralizer_of_mem_normalizer hx1 hx ht htx hz
  set l := b⁻¹ * z
  have hlN : l ∈ N := N.mul_mem (N.inv_mem (Subgroup.le_normalizer hbA)) hz
  have hzl : z = b * l := by simp only [l]; group
  have hpow : ∀ n : ℕ, ∃ c ∈ A, (b * l) ^ n = c * l ^ n := by
    intro n
    induction n with
    | zero => exact ⟨1, A.one_mem, by simp⟩
    | succ n ih =>
      obtain ⟨c, hc, hcn⟩ := ih
      have hlnN : l ^ n ∈ N := N.pow_mem hlN n
      refine ⟨c * (l ^ n * b * (l ^ n)⁻¹), A.mul_mem hc
        ((Subgroup.mem_normalizer_iff.mp hlnN b).mp hbA), ?_⟩
      rw [pow_succ, hcn]
      group
  obtain ⟨c, hc, hcn⟩ := hpow (orderOf z)
  rw [← hzl, pow_orderOf_eq_one] at hcn
  have hln : l ^ orderOf z = c⁻¹ := by
    calc l ^ orderOf z = c⁻¹ * (c * l ^ orderOf z) := by group
      _ = c⁻¹ := by rw [← hcn, mul_one]
  have hln1 : l ^ orderOf z = 1 := by
    have hmem : l ^ orderOf z ∈ A ⊓ Subgroup.centralizer ({t} : Set G) :=
      ⟨hln ▸ A.inv_mem hc, Subgroup.pow_mem _ hl _⟩
    rw [h.inf_centralizer_eq_bot hx1 hx ht, Subgroup.mem_bot] at hmem
    exact hmem
  have hl120 : orderOf l ∣ 120 := by
    rw [← h.card_centralizer_involution ht, ← Subgroup.orderOf_mk l hl]
    exact orderOf_dvd_natCard _
  have hl1 : l = 1 := orderOf_eq_one_iff.mp
    (Nat.eq_one_of_dvd_coprimes hzc (orderOf_dvd_of_pow_eq_one hln1) hl120)
  rw [hzl, hl1, mul_one]
  exact hbA

include h in
theorem eq_one_of_conj_mem_normalizer {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) {g a : G}
    (hg : g ∉ Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) : Subgroup G) : Set G))
    (ha : a ∈ Subgroup.centralizer ({x} : Set G))
    (hga : g⁻¹ * a * g ∈ Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) :
      Subgroup G) : Set G)) : a = 1 := by
  set A := Subgroup.centralizer ({x} : Set G)
  by_contra ha1
  have hac : Nat.Coprime (orderOf a) 30 := by
    have h1 : orderOf a ∣ Nat.card A := by
      rw [← Subgroup.orderOf_mk a ha]
      exact orderOf_dvd_natCard _
    exact Nat.Coprime.coprime_dvd_left h1 (h.coprime_card_centralizer hx1 hx)
  have hzc : Nat.Coprime (orderOf (g⁻¹ * a * g)) 120 := by
    rw [show g⁻¹ * a * g = g⁻¹ * a * g⁻¹⁻¹ by rw [inv_inv], ← MulAut.conj_apply,
      MulEquiv.orderOf_eq]
    exact coprime_of_coprime_thirty hac
  have hzA := h.mem_of_mem_normalizer hx1 hx ht htx hga hzc
  have hz1 : g⁻¹ * a * g ≠ 1 := by
    intro h1
    apply ha1
    calc a = g * (g⁻¹ * a * g) * g⁻¹ := by group
      _ = 1 := by rw [h1]; group
  have hCz := h.centralizer_eq_of_mem hx1 hx ht htx hzA hz1
  have hCa := h.centralizer_eq_of_mem hx1 hx ht htx ha ha1
  apply hg
  have hginv : g⁻¹ ∈ Subgroup.normalizer (A : Set G) := by
    refine mem_normalizer_of_conj_mem fun w hw => ?_
    rw [inv_inv]
    have hwa : w ∈ Subgroup.centralizer ({a} : Set G) := hCa ▸ hw
    change g⁻¹ * w * g ∈ Subgroup.centralizer ({x} : Set G)
    rw [← hCz, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hwa
    calc g⁻¹ * w * g * (g⁻¹ * a * g) = g⁻¹ * (w * a) * g := by group
      _ = g⁻¹ * (a * w) * g := by rw [this]
      _ = g⁻¹ * a * g * (g⁻¹ * w * g) := by group
  simpa using Subgroup.inv_mem _ hginv

include h in
theorem dvd_index_sub_one {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) :
    Nat.card (Subgroup.centralizer ({x} : Set G)) ∣
      (Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) : Subgroup G) :
        Set G)).index - 1 := by
  classical
  set A := Subgroup.centralizer ({x} : Set G)
  set N := Subgroup.normalizer (A : Set G)
  set o : G ⧸ N := QuotientGroup.mk 1
  set F : Set (G ⧸ N) := {q | q ≠ o}
  have hmk : ∀ g : G, (QuotientGroup.mk g : G ⧸ N) = o ↔ g ∈ N := by
    intro g
    rw [QuotientGroup.eq, mul_one, inv_mem_iff]
  have hsmul : ∀ (a g : G), a • (QuotientGroup.mk g : G ⧸ N) = QuotientGroup.mk (a * g) :=
    fun a g => MulAction.Quotient.smul_coe N a g
  have hF : ∀ a ∈ A, ∀ q ∈ F, (a : G) • q ∈ F := by
    intro a ha q hq h0
    apply hq
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    rw [hsmul, hmk] at h0
    rw [hmk]
    have : g = a⁻¹ * (a * g) := by group
    rw [this]
    exact N.mul_mem (N.inv_mem (Subgroup.le_normalizer ha)) h0
  let act : MulAction A F :=
    { smul := fun a q => ⟨(a : G) • (q : G ⧸ N), hF a a.2 q q.2⟩
      one_smul := fun q => Subtype.ext (one_smul G (q : G ⧸ N))
      mul_smul := fun a b q => Subtype.ext (mul_smul (a : G) (b : G) (q : G ⧸ N)) }
  have : Finite F := Set.toFinite _ |>.to_subtype
  have hdvd := card_dvd_of_free (K := A) (X := F) (by
    rintro a ⟨q, hq⟩ haq
    have h1 : (a : G) • q = q := congrArg Subtype.val haq
    obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
    have hg : g ∉ N := fun hg => hq ((hmk g).mpr hg)
    rw [hsmul, QuotientGroup.eq] at h1
    have h2 : g⁻¹ * (a : G)⁻¹ * g ∈ N := by simpa [mul_assoc] using h1
    have := h.eq_one_of_conj_mem_normalizer hx1 hx ht htx hg (A.inv_mem a.2) h2
    exact Subtype.ext (by simpa using this))
  have hFcard : Nat.card F = N.index - 1 := by
    rw [Nat.card_coe_set_eq]
    have : F = Set.univ \ {o} := by
      ext q
      simp [F]
    rw [this, Set.ncard_sdiff_singleton_of_mem (Set.mem_univ _), Set.ncard_univ]
    rfl
  rw [← hFcard]
  exact hdvd

end JankoHyp

end CFSG.Walter.J1
