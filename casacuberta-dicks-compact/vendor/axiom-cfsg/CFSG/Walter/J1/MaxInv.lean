/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/MaxInv.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CardSupOfDisjointNormalizer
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
public import CFSG.Walter.J1.A5Sub
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Complement
public import CFSG.Walter.J1.Defs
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

variable {G : Type*} [Group G]

@[expose] def IsFour (a b : G) : Prop :=
  orderOf a = 2 ∧ orderOf b = 2 ∧ a ≠ b ∧ a * b = b * a

@[expose] def IsInv (a b : G) (M : Subgroup G) : Prop :=
  Odd (Nat.card M) ∧ a ∈ Subgroup.normalizer (M : Set G) ∧ b ∈ Subgroup.normalizer (M : Set G)

@[expose] def IsMaxInv (a b : G) (M : Subgroup G) : Prop :=
  IsInv a b M ∧ ∀ M' : Subgroup G, IsInv a b M' → M ≤ M' → M' = M

namespace IsFour

variable {a b : G}

theorem mul_self_a (hT : IsFour a b) : a * a = 1 := (orderOf_eq_two_iff.mp hT.1).1

theorem mul_self_b (hT : IsFour a b) : b * b = 1 := (orderOf_eq_two_iff.mp hT.2.1).1

theorem a_ne_one (hT : IsFour a b) : a ≠ 1 := (orderOf_eq_two_iff.mp hT.1).2

theorem b_ne_one (hT : IsFour a b) : b ≠ 1 := (orderOf_eq_two_iff.mp hT.2.1).2

theorem mul_ne_one (hT : IsFour a b) : a * b ≠ 1 := by
  intro h1
  apply hT.2.2.1
  rw [eq_inv_of_mul_eq_one_right h1, inv_eq_of_mul_eq_one_right hT.mul_self_a]

theorem mul_ne_a (hT : IsFour a b) : a * b ≠ a := fun h1 => hT.b_ne_one (by simpa using h1)

theorem mul_ne_b (hT : IsFour a b) : a * b ≠ b := fun h1 => hT.a_ne_one (by simpa using h1)

theorem mul_self_mul (hT : IsFour a b) : a * b * (a * b) = 1 := by
  calc a * b * (a * b) = a * (b * a) * b := by group
    _ = a * (a * b) * b := by rw [hT.2.2.2]
    _ = 1 := by rw [← mul_assoc, hT.mul_self_a, one_mul, hT.mul_self_b]

theorem orderOf_mul (hT : IsFour a b) : orderOf (a * b) = 2 :=
  orderOf_eq_two_iff.mpr ⟨hT.mul_self_mul, hT.mul_ne_one⟩

theorem swap (hT : IsFour a b) : IsFour b a := ⟨hT.2.1, hT.1, hT.2.2.1.symm, hT.2.2.2.symm⟩

theorem a_mul_mul (hT : IsFour a b) : a * (a * b) = b := by
  rw [← mul_assoc, hT.mul_self_a, one_mul]

theorem b_mul_mul (hT : IsFour a b) : b * (a * b) = a := by
  rw [← mul_assoc, ← hT.2.2.2, mul_assoc, hT.mul_self_b, mul_one]

theorem mul_mul_a (hT : IsFour a b) : a * b * a = b := by
  rw [mul_assoc, ← hT.2.2.2, ← mul_assoc, hT.mul_self_a, one_mul]

theorem mul_right (hT : IsFour a b) : IsFour a (a * b) :=
  ⟨hT.1, hT.orderOf_mul, hT.mul_ne_a.symm, by rw [hT.a_mul_mul, hT.mul_mul_a]⟩

end IsFour

namespace IsInv

variable {a b : G} {M : Subgroup G}

theorem swap (hM : IsInv a b M) : IsInv b a M := ⟨hM.1, hM.2.2, hM.2.1⟩

theorem mul_right (hM : IsInv a b M) : IsInv a (a * b) M :=
  ⟨hM.1, hM.2.1, Subgroup.mul_mem _ hM.2.1 hM.2.2⟩

theorem of_mul_right (hT : IsFour a b) (hM : IsInv a (a * b) M) : IsInv a b M :=
  ⟨hM.1, hM.2.1, by rw [← hT.a_mul_mul]; exact Subgroup.mul_mem _ hM.2.1 hM.2.2⟩

theorem mul_mem (hM : IsInv a b M) : a * b ∈ Subgroup.normalizer (M : Set G) :=
  Subgroup.mul_mem _ hM.2.1 hM.2.2

end IsInv

namespace IsMaxInv

variable {a b : G} {M : Subgroup G}

theorem swap (hM : IsMaxInv a b M) : IsMaxInv b a M :=
  ⟨hM.1.swap, fun M' hM' hle => hM.2 M' hM'.swap hle⟩

theorem mul_right (hT : IsFour a b) (hM : IsMaxInv a b M) : IsMaxInv a (a * b) M :=
  ⟨hM.1.mul_right, fun M' hM' hle => hM.2 M' (hM'.of_mul_right hT) hle⟩

end IsMaxInv

theorem exists_isMaxInv [Finite G] {a b : G} {M₀ : Subgroup G} (hM₀ : IsInv a b M₀) :
    ∃ M, M₀ ≤ M ∧ IsMaxInv a b M := by
  have hfin : ({M : Subgroup G | IsInv a b M} : Set (Subgroup G)).Finite := Set.toFinite _
  obtain ⟨M, hM₀M, hmax⟩ := hfin.exists_le_maximal hM₀
  exact ⟨M, hM₀M, hmax.1, fun M' hM' hle => (hmax.2 hM' hle).antisymm hle⟩

theorem mem_normalizer_inf_centralizer [Finite G] {M : Subgroup G} {x y : G}
    (hyM : y ∈ Subgroup.normalizer (M : Set G)) (hxy : x * y = y * x) :
    y ∈ Subgroup.normalizer ((M ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) : Set G) := by
  refine mem_normalizer_of_conj_mem fun z hz => Subgroup.mem_inf.mpr ⟨?_, ?_⟩
  · exact (Subgroup.mem_normalizer_iff.mp hyM z).mp hz.1
  · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hzx : z * x = x * z := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hz.2
    calc y * z * y⁻¹ * x = y * z * (y⁻¹ * x) := by group
      _ = y * z * (x * y⁻¹) := by
        rw [show y⁻¹ * x = x * y⁻¹ by
          calc y⁻¹ * x = y⁻¹ * (x * y) * y⁻¹ := by group
            _ = y⁻¹ * (y * x) * y⁻¹ := by rw [hxy]
            _ = x * y⁻¹ := by group]
      _ = y * (z * x) * y⁻¹ := by group
      _ = y * (x * z) * y⁻¹ := by rw [hzx]
      _ = (y * x) * z * y⁻¹ := by group
      _ = x * (y * z * y⁻¹) := by rw [← hxy]; group

theorem kleinFour_le_normalizer {a b : G} (hT : IsFour a b) {M : Subgroup G}
    (hM : IsInv a b M) :
    GorensteinWalter.kleinFourOfCommutingInvolutions a b hT.mul_self_a hT.mul_self_b hT.2.2.2 ≤
      Subgroup.normalizer (M : Set G) := by
  intro x hx
  rcases (mem_kleinFour_iff hT.mul_self_a hT.mul_self_b hT.2.2.2).mp hx with
    rfl | rfl | rfl | rfl
  · exact hM.mul_mem
  · exact hM.2.1
  · exact hM.2.2
  · exact Subgroup.one_mem _

theorem maxInv_of_complement [Finite G] {a b : G} (hT : IsFour a b) {M : Subgroup G}
    (hM : IsMaxInv a b M) {X : Subgroup G} (hX : IsInv a b X)
    (hMX : M ≤ Subgroup.normalizer (X : Set G)) {O : Subgroup G}
    (hOK : O ≤ Subgroup.normalizer (X : Set G))
    (hON : (O.subgroupOf (Subgroup.normalizer (X : Set G))).Normal) (hO2 : ¬ 2 ∣ Nat.card O)
    (hOcard : Nat.card O * 4 = Nat.card (Subgroup.normalizer (X : Set G)))
    (hOodd : ∀ g ∈ Subgroup.normalizer (X : Set G), Odd (orderOf g) → g ∈ O) :
    (∀ g ∈ Subgroup.normalizer (X : Set G), Odd (orderOf g) → g ∈ M) ∧
      ∀ g ∈ Subgroup.normalizer (X : Set G), ∃ m ∈ M, ∃ s : G,
        (s = 1 ∨ s = a ∨ s = b ∨ s = a * b) ∧ g = m * s := by
  classical
  set K := Subgroup.normalizer (X : Set G)
  set T := GorensteinWalter.kleinFourOfCommutingInvolutions a b hT.mul_self_a hT.mul_self_b
    hT.2.2.2
  have hT4 : IsKleinFour T := GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions
    a b hT.mul_self_a hT.mul_self_b hT.a_ne_one hT.b_ne_one hT.2.2.1 _
  have hOinv : IsInv a b O := by
    have hnorm : ∀ s ∈ K, s ∈ Subgroup.normalizer (O : Set G) := by
      intro s hs
      refine mem_normalizer_of_conj_mem fun x hx => ?_
      have := hON.conj_mem ⟨x, hOK hx⟩ (by simpa [Subgroup.mem_subgroupOf] using hx) ⟨s, hs⟩
      simpa [Subgroup.mem_subgroupOf] using this
    refine ⟨Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp hO2), hnorm a hX.2.1, hnorm b hX.2.2⟩
  have hMO : M ≤ O := fun m hm =>
    hOodd m (hMX hm) (Odd.of_dvd_nat hM.1.1 (Subgroup.orderOf_dvd_natCard M hm))
  have hOM : O = M := hM.2 O hOinv hMO
  subst hOM
  refine ⟨hOodd, fun g hg => ?_⟩
  have hTM : T ≤ Subgroup.normalizer (O : Set G) := kleinFour_le_normalizer hT hM.1
  have hdisj : Disjoint O T := by
    rw [Subgroup.disjoint_def]
    intro x hxO hxT
    have h1 : orderOf x ∣ Nat.card O := Subgroup.orderOf_dvd_natCard O hxO
    have h2 : orderOf x ∣ 4 := hT4.card_four ▸ Subgroup.orderOf_dvd_natCard T hxT
    have hcop : Nat.Coprime (Nat.card O) 4 :=
      Nat.Coprime.pow_right 2 (Nat.coprime_two_right.mpr
        (Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp hO2))) |>.symm.symm |> fun h => by
          simpa using h
    exact orderOf_eq_one_iff.mp (Nat.Coprime.eq_one_of_dvd (Nat.Coprime.coprime_dvd_left h1
      hcop) h2)
  have hsup : O ⊔ T = K := by
    apply Subgroup.eq_of_le_of_card_ge (sup_le hOK (fun x hx => by
      rcases (mem_kleinFour_iff hT.mul_self_a hT.mul_self_b hT.2.2.2).mp hx with
        rfl | rfl | rfl | rfl
      · exact hX.mul_mem
      · exact hX.2.1
      · exact hX.2.2
      · exact Subgroup.one_mem _))
    rw [GorensteinWalter.card_sup_eq_mul_of_disjoint_of_le_normalizer O T hTM hdisj,
      hT4.card_four, hOcard]
  have hgOT : g ∈ ((O ⊔ T : Subgroup G) : Set G) := by rw [hsup]; exact hg
  rw [Subgroup.coe_mul_of_right_le_normalizer_left O T hTM] at hgOT
  obtain ⟨m, hm, s, hs, rfl⟩ := hgOT
  refine ⟨m, hm, s, ?_, rfl⟩
  rcases (mem_kleinFour_iff hT.mul_self_a hT.mul_self_b hT.2.2.2).mp hs with
    rfl | rfl | rfl | rfl
  · exact Or.inr (Or.inr (Or.inr rfl))
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr (Or.inl rfl))
  · exact Or.inl rfl

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

include h in
theorem inf_centralizer_four_eq_bot {a b : G} (hT : IsFour a b) {M : Subgroup G}
    (hM : Odd (Nat.card M)) :
    M ⊓ Subgroup.centralizer ({a} : Set G) ⊓ Subgroup.centralizer ({b} : Set G) = ⊥ := by
  rw [eq_bot_iff]
  intro y hy
  rw [Subgroup.mem_bot]
  exact h.eq_one_of_commute_four hT.1 hT.2.1 hT.2.2.1 hT.2.2.2
    (Odd.of_dvd_nat hM (Subgroup.orderOf_dvd_natCard M hy.1.1))
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.1.2)
    (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2)

include h in
theorem card_eq_mul {a b : G} (hT : IsFour a b) {M : Subgroup G} (hM : IsInv a b M) :
    Nat.card M = Nat.card (M ⊓ Subgroup.centralizer ({a} : Set G) : Subgroup G) *
      Nat.card (M ⊓ Subgroup.centralizer ({b} : Set G) : Subgroup G) *
      Nat.card (M ⊓ Subgroup.centralizer ({a * b} : Set G) : Subgroup G) := by
  have hBW := card_mul_card_sq_eq_mul hT.mul_self_a hT.mul_self_b hT.a_ne_one hT.b_ne_one
    hT.2.2.1 hT.2.2.2 M hM.2.1 hM.2.2 hM.1
  rw [h.inf_centralizer_four_eq_bot hT hM.1, Subgroup.card_bot, one_pow, mul_one] at hBW
  exact hBW

include h in
theorem card_inf_centralizer {x : G} (hx : orderOf x = 2) {M : Subgroup G}
    (hM : Odd (Nat.card M)) :
    Nat.card (M ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) = 1 ∨
      Nat.card (M ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) = 3 ∨
      Nat.card (M ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) = 5 := by
  obtain ⟨g, hg⟩ := h.exists_conj_t_eq hx
  have hodd : Odd (Nat.card (M ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G)) :=
    Odd.of_dvd_nat hM (Subgroup.card_dvd_of_le inf_le_left)
  have hle := (h.conj g).le_F_of_odd (K := M ⊓ Subgroup.centralizer ({x} : Set G))
    (by rw [hg]; exact inf_le_right) hodd
  exact A5Sub.card_odd (h.conj g).iso hle hodd

theorem commute_of_inf_eq_bot {x : G} (hx : x * x = 1) {M : Subgroup G}
    (hxM : x ∈ Subgroup.normalizer (M : Set G))
    (hM : M ⊓ Subgroup.centralizer ({x} : Set G) = ⊥) :
    ∀ y ∈ M, ∀ z ∈ M, y * z = z * y := by
  intro y hy z hz
  have := le_centralizer_of_inv (inv_of_inf_centralizer_eq_bot hx hxM hM) hy
  exact (Subgroup.mem_centralizer_iff.mp this z hz).symm

include h in
theorem maxInv_normalizer {a b : G} (hT : IsFour a b) {M : Subgroup G}
    (hM : IsMaxInv a b M) {X : Subgroup G} (hX : IsInv a b X)
    (hXa : X ⊓ Subgroup.centralizer ({a} : Set G) ≠ ⊥)
    (hXab : X ⊓ Subgroup.centralizer ({a * b} : Set G) = ⊥)
    (hMX : M ≤ Subgroup.normalizer (X : Set G)) :
    (∀ g ∈ Subgroup.normalizer (X : Set G), Odd (orderOf g) → g ∈ M) ∧
      ∀ g ∈ Subgroup.normalizer (X : Set G), ∃ m ∈ M, ∃ s : G,
        (s = 1 ∨ s = a ∨ s = b ∨ s = a * b) ∧ g = m * s := by
  classical
  set K := Subgroup.normalizer (X : Set G)
  set T := GorensteinWalter.kleinFourOfCommutingInvolutions a b hT.mul_self_a hT.mul_self_b
    hT.2.2.2
  have hT4 : IsKleinFour T := GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions
    a b hT.mul_self_a hT.mul_self_b hT.a_ne_one hT.b_ne_one hT.2.2.1 _
  have hX1 : X ≠ ⊥ := fun h0 => hXa (by rw [h0, bot_inf_eq])
  obtain ⟨O, hOK, hON, hO2, hOcard, hOodd⟩ := exists_odd_complement_four (K := K)
    hT.mul_self_a hT.mul_self_b hT.a_ne_one hT.b_ne_one hT.2.2.1 hT.2.2.2 hX.2.1 hX.2.2
    (by
      intro R hRK hR2 hTR
      have h4 := h.card_dvd_four_of_le_normalizer hX.1 hX1 hR2 hRK
      exact (Subgroup.eq_of_le_of_card_ge hTR (by
        rw [hT4.card_four]; exact Nat.le_of_dvd (by norm_num) h4)).symm)
    (fun z => X ⊓ Subgroup.centralizer ({z} : Set G) ≠ ⊥) hXa (by simpa using hXab)
    (by
      intro n hn z hz hcon
      apply hz
      rw [eq_bot_iff]
      intro y hy
      have hy' : n * y * n⁻¹ ∈ X ⊓ Subgroup.centralizer ({n * z * n⁻¹} : Set G) := by
        refine Subgroup.mem_inf.mpr ⟨(Subgroup.mem_normalizer_iff.mp hn y).mp hy.1, ?_⟩
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        have hyz : y * z = z * y := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2
        calc n * y * n⁻¹ * (n * z * n⁻¹) = n * (y * z) * n⁻¹ := by group
          _ = n * (z * y) * n⁻¹ := by rw [hyz]
          _ = n * z * n⁻¹ * (n * y * n⁻¹) := by group
      rw [hcon, Subgroup.mem_bot] at hy'
      rw [Subgroup.mem_bot]
      have := congrArg (fun w => n⁻¹ * w * n) hy'
      simpa [mul_assoc] using this)
  exact maxInv_of_complement hT hM hX hMX hOK hON hO2 hOcard hOodd

end JankoHyp

end CFSG.Walter.J1
