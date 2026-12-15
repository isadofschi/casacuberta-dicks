/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/GoodCount.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.GroupTheory.SolvableHallNodes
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourOfCommutingInvolutions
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
public import CFSG.Walter.J1.Classify
public import CFSG.Walter.J1.Complement
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.Exclude27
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

section General

variable {G : Type*} [Group G]

theorem card_dvd_of_free {K X : Type*} [Group K] [Finite K] [MulAction K X] [Finite X]
    (hfree : ∀ (k : K) (x : X), k • x = x → k = 1) : Nat.card K ∣ Nat.card X := by
  classical
  have : Fintype K := Fintype.ofFinite K
  have : Fintype X := Fintype.ofFinite X
  rw [Nat.card_eq_fintype_card, Nat.card_eq_fintype_card,
    MulAction.card_eq_sum_card_group_div_card_stabilizer K X]
  refine Finset.dvd_sum fun ω _ => ?_
  have hstab : Fintype.card (MulAction.stabilizer K ω.out) = 1 := by
    rw [Fintype.card_eq_one_iff]
    refine ⟨1, fun k => Subtype.ext ?_⟩
    exact hfree k ω.out (MulAction.mem_stabilizer_iff.mp k.2)
  rw [hstab, Nat.div_one]

@[reducible, expose] def conjActionOn (K : Subgroup G) (S : Set (Subgroup G))
    (hS : ∀ k ∈ K, ∀ Y ∈ S, Y.map (MulAut.conj k).toMonoidHom ∈ S) : MulAction K S where
  smul k Y := ⟨Y.1.map (MulAut.conj (k : G)).toMonoidHom, hS k k.2 Y.1 Y.2⟩
  one_smul Y := Subtype.ext (map_conj_one Y.1)
  mul_smul k l Y := Subtype.ext (map_conj_mul Y.1 k l)

theorem mem_normalizer_of_map_conj_eq [Finite G] {Y : Subgroup G} {k : G}
    (hk : Y.map (MulAut.conj k).toMonoidHom = Y) : k ∈ Subgroup.normalizer (Y : Set G) :=
  mem_normalizer_of_conj_mem fun _ hy => hk ▸ conj_mem_map_conj hy

end General

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

@[expose] def goodSet (A : Subgroup G) : Set (Subgroup G) :=
  {Y | Y ≤ A ∧ Nat.card Y = 3 ∧ ∃ y : G, orderOf y = 2 ∧ Y ≤ Subgroup.centralizer ({y} : Set G)}

omit [Finite G] in
theorem map_conj_mem_goodSet {A : Subgroup G} {k : G} (hk : k ∈ Subgroup.normalizer (A : Set G))
    {Y : Subgroup G} (hY : Y ∈ goodSet A) : Y.map (MulAut.conj k).toMonoidHom ∈ goodSet A := by
  obtain ⟨hYA, hY3, y, hy, hYy⟩ := hY
  refine ⟨?_, ?_, k * y * k⁻¹, ?_, ?_⟩
  · rintro _ ⟨z, hz, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp hk z).mp (hYA hz)
  · rw [Subgroup.card_map_of_injective (MulAut.conj k).injective, hY3]
  · rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hy]
  · rintro _ ⟨z, hz, rfl⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hzy : z * y = y * z := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hYy hz)
    change k * z * k⁻¹ * (k * y * k⁻¹) = k * y * k⁻¹ * (k * z * k⁻¹)
    calc k * z * k⁻¹ * (k * y * k⁻¹) = k * (z * y) * k⁻¹ := by group
      _ = k * (y * z) * k⁻¹ := by rw [hzy]
      _ = k * y * k⁻¹ * (k * z * k⁻¹) := by group

omit [Finite G] in
theorem eq_of_mem_of_mem {Y Y' : Subgroup G} (hY : Nat.card Y = 3) (hY' : Nat.card Y' = 3)
    {z : G} (hz : z ∈ Y) (hz' : z ∈ Y') (hz1 : z ≠ 1) : Y = Y' := by
  rw [eq_zpowers_of_card_prime Nat.prime_three hY hz hz1,
    eq_zpowers_of_card_prime Nat.prime_three hY' hz' hz1]

theorem ncard_goodSet_le {A : Subgroup G} (hA : Nat.card A = 27) :
    (goodSet A).ncard ≤ 13 := by
  classical
  have : Finite (goodSet A) := Set.toFinite _ |>.to_subtype
  have hgen : ∀ Y : goodSet A, ∃ y ∈ (Y : Subgroup G), y ≠ 1 := fun Y =>
    exists_ne_one_of_card Y.2.2.1 (by norm_num)
  choose gen hgenY hgen1 using hgen
  have hgen3 : ∀ Y : goodSet A, gen Y ^ 3 = 1 := fun Y => by
    rw [← Y.2.2.1]; exact pow_card_eq_one_of_mem (hgenY Y)
  let φ : goodSet A × Bool → {z : G // z ∈ A ∧ z ≠ 1} := fun p =>
    if p.2 then ⟨gen p.1, p.1.2.1 (hgenY p.1), hgen1 p.1⟩
    else ⟨(gen p.1)⁻¹, A.inv_mem (p.1.2.1 (hgenY p.1)), inv_ne_one.mpr (hgen1 p.1)⟩
  have hinv : ∀ Y : goodSet A, (gen Y)⁻¹ ≠ gen Y := by
    intro Y h1
    apply hgen1 Y
    have h2 : gen Y * gen Y = 1 := by
      calc gen Y * gen Y = gen Y * (gen Y)⁻¹ := by rw [h1]
        _ = 1 := mul_inv_cancel _
    have h3 := hgen3 Y
    rw [pow_three, h2, mul_one] at h3
    exact h3
  have hφ : Function.Injective φ := by
    rintro ⟨Y, b⟩ ⟨Y', b'⟩ hYY
    have hYY' : ∀ (z : G), z ∈ (Y : Subgroup G) → z ∈ (Y' : Subgroup G) → z ≠ 1 → Y = Y' :=
      fun z hz hz' hz1 => Subtype.ext (eq_of_mem_of_mem Y.2.2.1 Y'.2.2.1 hz hz' hz1)
    cases b <;> cases b' <;> simp only [φ, Bool.false_eq_true, ↓reduceIte, Subtype.mk.injEq]
      at hYY
    ·
      have h1 := inv_injective hYY
      obtain rfl := hYY' (gen Y) (hgenY Y) (h1 ▸ hgenY Y') (hgen1 Y)
      rfl
    ·
      have hmem : gen Y' ∈ (Y : Subgroup G) := hYY ▸ (Y : Subgroup G).inv_mem (hgenY Y)
      obtain rfl := hYY' (gen Y') hmem (hgenY Y') (hgen1 Y')
      exact absurd hYY (hinv Y)
    · have hmem : gen Y ∈ (Y' : Subgroup G) := hYY ▸ (Y' : Subgroup G).inv_mem (hgenY Y')
      obtain rfl := hYY' (gen Y) (hgenY Y) hmem (hgen1 Y)
      exact absurd hYY.symm (hinv Y)
    · obtain rfl := hYY' (gen Y) (hgenY Y) (hYY ▸ hgenY Y') (hgen1 Y)
      rfl
  have hle := Nat.card_le_card_of_injective φ hφ
  rw [Nat.card_prod, Nat.card_eq_fintype_card (α := Bool), Fintype.card_bool] at hle
  have hcard : Nat.card {z : G // z ∈ A ∧ z ≠ 1} = 26 := by
    have : Nat.card {z : G // z ∈ A ∧ z ≠ 1} = ({z : G | z ∈ A ∧ z ≠ 1} : Set G).ncard :=
      (Nat.card_coe_set_eq {z : G | z ∈ A ∧ z ≠ 1})
    rw [this]
    have hset : ({z : G | z ∈ A ∧ z ≠ 1} : Set G) = (A : Set G) \ {1} := by
      ext z; simp
    rw [hset, Set.ncard_sdiff_singleton_of_mem (by simp), ← Nat.card_coe_set_eq,
      SetLike.coe_sort_coe, hA]
  rw [hcard] at hle
  rw [← Nat.card_coe_set_eq]
  omega

include h in
theorem eq_coord_of_good {a b : G} (hT : IsFour a b) {A : Subgroup G} (hM : IsMaxInv a b A)
    (habel : ∀ y ∈ A, ∀ z ∈ A, y * z = z * y) (hA : Nat.card A = 27)
    (ha : Nat.card (A ⊓ Subgroup.centralizer ({a} : Set G) : Subgroup G) = 3)
    (hb : Nat.card (A ⊓ Subgroup.centralizer ({b} : Set G) : Subgroup G) = 3)
    (hab : Nat.card (A ⊓ Subgroup.centralizer ({a * b} : Set G) : Subgroup G) = 3)
    {ν : G} (hνA : ν ∈ Subgroup.normalizer (A : Set G)) (hν3 : orderOf ν = 3) (hνA' : ν ∉ A)
    {X : Subgroup G} (hX : X ∈ goodSet A) :
    X = A ⊓ Subgroup.centralizer ({a} : Set G) ∨ X = A ⊓ Subgroup.centralizer ({b} : Set G) ∨
      X = A ⊓ Subgroup.centralizer ({a * b} : Set G) := by
  classical
  set Aa := A ⊓ Subgroup.centralizer ({a} : Set G)
  set Ab := A ⊓ Subgroup.centralizer ({b} : Set G)
  set Aab := A ⊓ Subgroup.centralizer ({a * b} : Set G)
  set 𝒢 := goodSet A
  set 𝒞 : Set (Subgroup G) := {Aa, Ab, Aab}
  set T := GorensteinWalter.kleinFourOfCommutingInvolutions a b hT.mul_self_a hT.mul_self_b
    hT.2.2.2
  have hT4 : IsKleinFour T := GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions
    a b hT.mul_self_a hT.mul_self_b hT.a_ne_one hT.b_ne_one hT.2.2.1 _
  have hmemT := fun x => mem_kleinFour_iff (x := x) hT.mul_self_a hT.mul_self_b hT.2.2.2
  have hTN : T ≤ Subgroup.normalizer (A : Set G) := kleinFour_le_normalizer hT hM.1
  have hfour := h.inf_centralizer_four_eq_bot hT hM.1.1
  have e4 : b * a = a * b := hT.2.2.2.symm
  have hT1 : IsFour b a := hT.swap
  have hM1 : IsMaxInv b a A := hM.swap
  have hT3 : IsFour (a * b) a := hT.mul_right.swap
  have hM3 : IsMaxInv (a * b) a A := (hM.mul_right hT).swap
  have hAa𝒢 : Aa ∈ 𝒢 := ⟨inf_le_left, ha, a, hT.1, inf_le_right⟩
  have hAb𝒢 : Ab ∈ 𝒢 := ⟨inf_le_left, hb, b, hT.2.1, inf_le_right⟩
  have hAab𝒢 : Aab ∈ 𝒢 := ⟨inf_le_left, hab, a * b, hT.orderOf_mul, inf_le_right⟩
  have h𝒞𝒢 : 𝒞 ⊆ 𝒢 := by
    rintro Y (rfl | rfl | rfl)
    exacts [hAa𝒢, hAb𝒢, hAab𝒢]
  have hne : ∀ {x y : G}, x * y = y * x → orderOf x = 2 → orderOf y = 2 → x ≠ y →
      (x = a ∨ x = b ∨ x = a * b) → (y = a ∨ y = b ∨ y = a * b) →
      A ⊓ Subgroup.centralizer ({x} : Set G) ≠ A ⊓ Subgroup.centralizer ({y} : Set G) := by
    intro x y hxy hx hy hxy' hxT hyT h0
    have hx3 : Nat.card (A ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) = 3 := by
      rcases hxT with rfl | rfl | rfl <;> assumption
    have hT' : IsFour x y := ⟨hx, hy, hxy', hxy⟩
    have := h.inf_centralizer_four_eq_bot hT' hM.1.1
    rw [h0, inf_assoc, inf_idem] at this
    rw [h0, this, Subgroup.card_bot] at hx3
    omega
  have hcab : a * (a * b) = (a * b) * a := by rw [hT.a_mul_mul, hT.mul_mul_a]
  have hcbab : b * (a * b) = (a * b) * b := by rw [hT.b_mul_mul, mul_assoc, hT.mul_self_b,
    mul_one]
  have h12 : Aa ≠ Ab := hne hT.2.2.2 hT.1 hT.2.1 hT.2.2.1 (Or.inl rfl) (Or.inr (Or.inl rfl))
  have h13 : Aa ≠ Aab := hne hcab hT.1 hT.orderOf_mul hT.mul_ne_a.symm (Or.inl rfl)
    (Or.inr (Or.inr rfl))
  have h23 : Ab ≠ Aab := hne hcbab hT.2.1 hT.orderOf_mul hT.mul_ne_b.symm (Or.inr (Or.inl rfl))
    (Or.inr (Or.inr rfl))
  have h𝒞card : 𝒞.ncard = 3 := by
    rw [Set.ncard_insert_of_notMem (by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or]; exact ⟨h12, h13⟩),
      Set.ncard_pair h23]
  have h𝒢3 : 3 ∣ 𝒢.ncard := by
    set K := Subgroup.zpowers ν
    have hKN : ∀ k ∈ K, k ∈ Subgroup.normalizer (A : Set G) := fun k hk =>
      (Subgroup.zpowers_le).mpr hνA hk
    let := conjActionOn K 𝒢 fun k hk Y hY => map_conj_mem_goodSet (hKN k hk) hY
    have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
    have hK3 : IsPGroup 3 K := IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hν3, pow_one])
    have : Finite 𝒢 := (Set.toFinite _).to_subtype
    have hmod := hK3.card_modEq_card_fixedPoints 𝒢
    have hfix : Nat.card (MulAction.fixedPoints K 𝒢) = 0 := by
      rw [Nat.card_eq_zero]
      left
      constructor
      rintro ⟨Y, hY⟩
      have hYν := hY ⟨ν, Subgroup.mem_zpowers ν⟩
      have hYν' : (Y : Subgroup G).map (MulAut.conj ν).toMonoidHom = Y := congrArg Subtype.val hYν
      obtain ⟨hYA, hY3, y, hy, hYy⟩ := Y.2
      exact hνA' (h.mem_of_normalizer_of_orderOf_three habel hA hYA hY3 hy hYy hν3
        (mem_normalizer_of_map_conj_eq hYν'))
    rw [hfix] at hmod
    rw [← Nat.card_coe_set_eq]
    exact (Nat.modEq_zero_iff_dvd.mp hmod)
  have h𝒢4 : 4 ∣ (𝒢 \ 𝒞).ncard := by
    have hS : ∀ k ∈ T, ∀ Y ∈ 𝒢 \ 𝒞, Y.map (MulAut.conj k).toMonoidHom ∈ 𝒢 \ 𝒞 := by
      intro k hk Y hY
      refine ⟨map_conj_mem_goodSet (hTN hk) hY.1, fun hk𝒞 => hY.2 ?_⟩
      have hfix : ∀ Z ∈ 𝒞, Z.map (MulAut.conj k⁻¹).toMonoidHom = Z := by
        have hk' : k⁻¹ ∈ T := T.inv_mem hk
        have hcomm : ∀ x, (x = a ∨ x = b ∨ x = a * b) → k⁻¹ * x = x * k⁻¹ := fun x hx =>
          congrArg Subtype.val (hT4.isMulCommutative.is_comm.comm ⟨k⁻¹, hk'⟩
            ⟨x, (hmemT x).mpr (by rcases hx with rfl | rfl | rfl <;> simp)⟩)
        rintro Z (rfl | rfl | rfl)
        · exact map_conj_eq_of_mem_normalizer (mem_normalizer_inf_centralizer (hTN hk')
            (hcomm a (Or.inl rfl)).symm)
        · exact map_conj_eq_of_mem_normalizer (mem_normalizer_inf_centralizer (hTN hk')
            (hcomm b (Or.inr (Or.inl rfl))).symm)
        · exact map_conj_eq_of_mem_normalizer (mem_normalizer_inf_centralizer (hTN hk')
            (hcomm (a * b) (Or.inr (Or.inr rfl))).symm)
      have := hfix _ hk𝒞
      rw [← map_conj_mul, inv_mul_cancel, map_conj_one] at this
      rw [this]
      exact hk𝒞
    let := conjActionOn T (𝒢 \ 𝒞) hS
    have : Finite (𝒢 \ 𝒞 : Set (Subgroup G)) := (Set.toFinite _).to_subtype
    have := card_dvd_of_free (K := T) (X := (𝒢 \ 𝒞 : Set (Subgroup G))) (by
      rintro ⟨k, hk⟩ ⟨Y, hY⟩ hkY
      have hkY' : (Y : Subgroup G).map (MulAut.conj k).toMonoidHom = Y := congrArg Subtype.val hkY
      have hkN := mem_normalizer_of_map_conj_eq hkY'
      obtain ⟨⟨hYA, hY3, y, hy, hYy⟩, hY𝒞⟩ := hY
      apply Subtype.ext
      change k = 1
      rcases (hmemT k).mp hk with rfl | rfl | rfl | rfl
      · exfalso; apply hY𝒞
        rcases h.eq_coord_of_mem_normalizer hT3 hM3 habel hA hab hYA hY3 hy hYy hkN with
          h1 | h1 | h1
        · exact Or.inr (Or.inr h1)
        · exact Or.inl h1
        · rw [hT.mul_mul_a] at h1; exact Or.inr (Or.inl h1)
      · exfalso; apply hY𝒞
        rcases h.eq_coord_of_mem_normalizer hT hM habel hA ha hYA hY3 hy hYy hkN with
          h1 | h1 | h1
        · exact Or.inl h1
        · exact Or.inr (Or.inl h1)
        · exact Or.inr (Or.inr h1)
      · exfalso; apply hY𝒞
        rcases h.eq_coord_of_mem_normalizer hT1 hM1 habel hA hb hYA hY3 hy hYy hkN with
          h1 | h1 | h1
        · exact Or.inr (Or.inl h1)
        · exact Or.inl h1
        · rw [e4] at h1; exact Or.inr (Or.inr h1)
      · rfl)
    rw [hT4.card_four, Nat.card_coe_set_eq] at this
    exact this
  have hsplit : 𝒢.ncard = 𝒞.ncard + (𝒢 \ 𝒞).ncard := by
    rw [← Set.ncard_union_eq Set.disjoint_sdiff_right, Set.union_sdiff_cancel h𝒞𝒢]
  have hle : 𝒢.ncard ≤ 13 := ncard_goodSet_le hA
  rw [h𝒞card] at hsplit
  have hzero : (𝒢 \ 𝒞).ncard = 0 := by omega
  rw [Set.ncard_eq_zero (Set.toFinite _), Set.sdiff_eq_empty] at hzero
  rcases hzero hX with h1 | h1 | h1
  · exact Or.inl h1
  · exact Or.inr (Or.inl h1)
  · exact Or.inr (Or.inr h1)

end JankoHyp

end CFSG.Walter.J1
