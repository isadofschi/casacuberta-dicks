/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/Inv.lean`.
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
public import CFSG.Walter.J1.Bender41
public import CFSG.Walter.J1.Classify
public import CFSG.Walter.J1.Coprime
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.Fusion
public import CFSG.Walter.J1.Good
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.SylowOdd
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

theorem card_inf_mul_ncard_inv [Finite G] {A : Subgroup G}
    (habel : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x) (hodd : Odd (Nat.card A)) {s : G}
    (hs : s * s = 1) (hsA : s ∈ Subgroup.normalizer (A : Set G)) :
    Nat.card (A ⊓ Subgroup.centralizer ({s} : Set G) : Subgroup G) *
      {a | a ∈ A ∧ s * a * s⁻¹ = a⁻¹}.ncard = Nat.card A := by
  classical
  have hsinv : s⁻¹ = s := inv_eq_of_mul_eq_one_right hs
  have hσ : ∀ a ∈ A, s * a * s⁻¹ ∈ A := fun a ha => (Subgroup.mem_normalizer_iff.mp hsA a).mp ha
  let f : A →* A :=
    { toFun := fun a => ⟨a * (s * a * s⁻¹)⁻¹, A.mul_mem a.2 (A.inv_mem (hσ a a.2))⟩
      map_one' := by ext; simp
      map_mul' := fun a b => by
        apply Subtype.ext
        simp only [Subgroup.coe_mul]
        have h1 := habel _ (A.inv_mem (hσ a a.2)) _ (A.mul_mem b.2 (A.inv_mem (hσ b b.2)))
        calc (a : G) * b * (s * (a * b) * s⁻¹)⁻¹
            = a * (b * (s * b * s⁻¹)⁻¹ * (s * a * s⁻¹)⁻¹) := by group
          _ = a * ((s * a * s⁻¹)⁻¹ * (b * (s * b * s⁻¹)⁻¹)) := by rw [h1]
          _ = a * (s * a * s⁻¹)⁻¹ * (b * (s * b * s⁻¹)⁻¹) := by group }
  have hf : ∀ a : A, ((f a : A) : G) = a * (s * a * s⁻¹)⁻¹ := fun _ => rfl
  have hker : Nat.card f.ker = Nat.card (A ⊓ Subgroup.centralizer ({s} : Set G) : Subgroup G) := by
    have : f.ker = (Subgroup.centralizer ({s} : Set G)).subgroupOf A := by
      ext a
      rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      constructor
      · intro ha
        have := congrArg Subtype.val ha
        rw [hf] at this
        have h2 : s * a * s⁻¹ = a := (mul_inv_eq_one.mp this).symm
        calc (a : G) * s = s * a * s⁻¹ * s := by rw [h2]
          _ = s * a := by group
      · intro ha
        apply Subtype.ext
        rw [hf, ← ha, mul_inv_cancel_right, mul_inv_cancel]
        rfl
    rw [this, ← Subgroup.inf_subgroupOf_right,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_right).toEquiv, inf_comm]
  have hrange : Nat.card f.range = {a | a ∈ A ∧ s * a * s⁻¹ = a⁻¹}.ncard := by
    have hset : {a | a ∈ A ∧ s * a * s⁻¹ = a⁻¹} = Subtype.val '' (f.range : Set A) := by
      ext x
      simp only [Set.mem_ofPred_eq, Set.mem_image, SetLike.mem_coe, MonoidHom.mem_range]
      constructor
      · rintro ⟨hx, hsx⟩
        obtain ⟨j, hj⟩ := hodd
        refine ⟨⟨x, hx⟩, ⟨⟨x, hx⟩ ^ (j + 1), ?_⟩, rfl⟩
        apply Subtype.ext
        rw [hf]
        simp only [SubgroupClass.coe_pow]
        rw [← conj_pow, hsx, inv_pow, inv_inv, ← pow_add]
        have hxn : x ^ Nat.card A = 1 := pow_card_eq_one_of_mem hx
        rw [show j + 1 + (j + 1) = Nat.card A + 1 by omega, pow_succ, hxn, one_mul]
      · rintro ⟨y, ⟨a, rfl⟩, rfl⟩
        refine ⟨(f a).2, ?_⟩
        rw [hf]
        generalize (a : G) = b
        simp only [mul_inv_rev, inv_inv, hsinv, mul_assoc, hs, mul_one]
    rw [hset, Set.ncard_image_of_injective _ Subtype.val_injective]
    exact (Nat.card_coe_set_eq _).symm
  rw [← hker, ← hrange, ← Subgroup.index_ker, Subgroup.card_mul_index]

theorem mul_mul_self_eq_one_iff {a s : G} (hs : s * s = 1) :
    a * s * (a * s) = 1 ↔ s * a * s⁻¹ = a⁻¹ := by
  have hsinv : s⁻¹ = s := inv_eq_of_mul_eq_one_right hs
  rw [hsinv]
  constructor
  · intro h1
    calc s * a * s = a⁻¹ * (a * s * (a * s)) := by group
      _ = a⁻¹ := by rw [h1, mul_one]
  · intro h1
    calc a * s * (a * s) = a * (s * a * s) * (s⁻¹ * s) := by group
      _ = 1 := by rw [h1, inv_mul_cancel, mul_one, mul_inv_cancel]

theorem card_centralizer_map_conj [Finite G] (X : Subgroup G) (g : G) :
    Nat.card (Subgroup.centralizer ((X.map (MulAut.conj g).toMonoidHom : Subgroup G) : Set G)) =
      Nat.card (Subgroup.centralizer (X : Set G)) := by
  have hle : ∀ (Y : Subgroup G) (k : G), Nat.card (Subgroup.centralizer (Y : Set G)) ≤
      Nat.card (Subgroup.centralizer ((Y.map (MulAut.conj k).toMonoidHom : Subgroup G) :
        Set G)) := by
    intro Y k
    have h1 := Subgroup.map_centralizer_le_centralizer_image (Y : Set G)
      (MulAut.conj k).toMonoidHom
    rw [← Subgroup.coe_map] at h1
    calc Nat.card (Subgroup.centralizer (Y : Set G))
        = Nat.card ((Subgroup.centralizer (Y : Set G)).map (MulAut.conj k).toMonoidHom) :=
          (Subgroup.card_map_of_injective (MulAut.conj k).injective).symm
      _ ≤ _ := Subgroup.card_le_of_le h1
  refine le_antisymm ?_ (hle X g)
  have := hle (X.map (MulAut.conj g).toMonoidHom) g⁻¹
  rwa [map_conj_inv_map_conj] at this

end General

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

include h in
theorem exists_split {p : ℕ} (hp : p = 3 ∨ p = 5) {X : Subgroup G} (hX : Nat.card X = p) :
    ∃ z τ : G, ∃ A : Subgroup G, IsFour z τ ∧ (∀ u ∈ X, τ * u * τ⁻¹ = u⁻¹) ∧
      IsMaxInv z τ A ∧ A ≤ Subgroup.centralizer (X : Set G) ∧ X ≤ A ∧
      A ⊓ Subgroup.centralizer ({z} : Set G) = X ∧
      Nat.card A * 2 = Nat.card (Subgroup.centralizer (X : Set G)) ∧
      (∀ y ∈ A, ∀ w ∈ A, y * w = w * y) ∧ (Nat.card A = p ∨ Nat.card A = 15) ∧
      z ∈ Subgroup.centralizer (X : Set G) ∧ z ∉ A ∧
      ∀ w ∈ Subgroup.centralizer (X : Set G), w ∈ A ∨ w * z ∈ A := by
  obtain ⟨z, hz, hXz⟩ := h.exists_involution_of_card hp hX
  obtain ⟨τ, A, hT, hτX, hM, hAC, hXA, hAz, hA2, -, habel, hAcard⟩ :=
    h.bender_4_1_of_centralizer hp hX hz hXz
  set C := Subgroup.centralizer (X : Set G)
  have hzC : z ∈ C := by
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hXz hx))
  have hzA : z ∉ A := by
    intro hzA
    have h1 : orderOf z ∣ Nat.card A := Subgroup.orderOf_dvd_natCard A hzA
    rw [hz] at h1
    exact (Nat.not_even_iff_odd.mpr hM.1.1) (even_iff_two_dvd.mpr h1)
  have hidx : (A.subgroupOf C).index = 2 := by
    have h1 := (A.subgroupOf C).card_mul_index
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAC).toEquiv, ← hA2] at h1
    have hpos : 0 < Nat.card A := Nat.card_pos
    nlinarith
  refine ⟨z, τ, A, hT, hτX, hM, hAC, hXA, hAz, hA2, habel, hAcard, hzC, hzA, ?_⟩
  intro w hw
  have key := Subgroup.mul_mem_iff_of_index_two hidx (a := ⟨w, hw⟩) (b := ⟨z, hzC⟩)
  simp only [Subgroup.mem_subgroupOf, Subgroup.coe_mul] at key
  by_cases hwA : w ∈ A
  · exact Or.inl hwA
  · exact Or.inr (key.mpr (iff_of_false hwA hzA))

include h in
theorem ncard_centralizing_mul {p : ℕ} (hp : p = 3 ∨ p = 5) {X : Subgroup G}
    (hX : Nat.card X = p) :
    {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (X : Set G)}.ncard * (2 * p) =
      Nat.card (Subgroup.centralizer (X : Set G)) := by
  obtain ⟨z, τ, A, hT, -, hM, hAC, -, hAz, hA2, habel, -, hzC, hzA, hsplit⟩ := h.exists_split hp hX
  have hz2 := hT.mul_self_a
  have hzinv : z⁻¹ = z := inv_eq_of_mul_eq_one_right hz2
  have hset : {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (X : Set G)} =
      (fun a => a * z) '' {a | a ∈ A ∧ z * a * z⁻¹ = a⁻¹} := by
    ext u
    simp only [Set.mem_ofPred_eq, Set.mem_image]
    constructor
    · rintro ⟨hu, huC⟩
      have huA : u ∉ A := by
        intro huA
        have h1 : orderOf u ∣ Nat.card A := Subgroup.orderOf_dvd_natCard A huA
        rw [hu] at h1
        exact (Nat.not_even_iff_odd.mpr hM.1.1) (even_iff_two_dvd.mpr h1)
      have huz : u * z ∈ A := (hsplit u huC).resolve_left huA
      refine ⟨u * z, ⟨huz, ?_⟩, by rw [mul_assoc, hz2, mul_one]⟩
      have huzz : u * z * z = u := by rw [mul_assoc, hz2, mul_one]
      rw [← mul_mul_self_eq_one_iff hz2, huzz]
      exact (orderOf_eq_two_iff.mp hu).1
    · rintro ⟨a, ⟨haA, ha⟩, rfl⟩
      refine ⟨orderOf_eq_two_iff.mpr ⟨(mul_mul_self_eq_one_iff hz2).mpr ha, fun h1 => hzA ?_⟩,
        Subgroup.mul_mem _ (hAC haA) hzC⟩
      have : z = a⁻¹ := eq_inv_of_mul_eq_one_right h1
      rw [this]
      exact A.inv_mem haA
  rw [hset, Set.ncard_image_of_injective _ (mul_left_injective z)]
  have := card_inf_mul_ncard_inv habel hM.1.1 hz2 hM.1.2.1
  rw [hAz, hX] at this
  rw [← hA2, ← this]
  ring

include h in
theorem ncard_inverting {X : Subgroup G} (hX : Nat.card X = 3) :
    (Nat.card (Subgroup.centralizer (X : Set G)) = 6 ∧
        {u : G | orderOf u = 2 ∧ ∀ x ∈ X, u * x * u⁻¹ = x⁻¹}.ncard = 6) ∨
      (Nat.card (Subgroup.centralizer (X : Set G)) = 30 ∧
        {u : G | orderOf u = 2 ∧ ∀ x ∈ X, u * x * u⁻¹ = x⁻¹}.ncard = 18) := by
  obtain ⟨z, τ, A, hT, hτX, hM, hAC, -, hAz, hA2, habel, hAcard, hzC, hzA, hsplit⟩ :=
    h.exists_split (Or.inl rfl) hX
  have hz2 := hT.mul_self_a
  have hτ2 := hT.mul_self_b
  have hzτ2 := hT.mul_self_mul
  have hτinv : τ⁻¹ = τ := inv_eq_of_mul_eq_one_right hτ2
  have hzinv : z⁻¹ = z := inv_eq_of_mul_eq_one_right hz2
  set S₁ := {a | a ∈ A ∧ τ * a * τ⁻¹ = a⁻¹}
  set S₂ := {a | a ∈ A ∧ (z * τ) * a * (z * τ)⁻¹ = a⁻¹}
  have hcomm : ∀ w ∈ Subgroup.centralizer (X : Set G), ∀ x ∈ X, w * x * w⁻¹ = x := by
    intro w hw x hx
    rw [← Subgroup.mem_centralizer_iff.mp hw x hx, mul_inv_cancel_right]
  have hXinv : ∀ w ∈ A, (∀ x ∈ X, w * x * w⁻¹ = x⁻¹) → False := by
    intro w hwA hw
    obtain ⟨x, hx, hx1⟩ := exists_ne_one_of_card hX (by norm_num)
    have h1 := hw x hx
    rw [hcomm w (hAC hwA) x hx] at h1
    have hx3 : x ^ 3 = 1 := by rw [← hX]; exact pow_card_eq_one_of_mem hx
    have h2 : x * x = 1 := by
      calc x * x = x * x⁻¹ := by rw [← h1]
        _ = 1 := mul_inv_cancel x
    apply hx1
    rw [pow_three, h2, mul_one] at hx3
    exact hx3
  have hzτX : ∀ x ∈ X, z * τ * x * (z * τ)⁻¹ = x⁻¹ := by
    intro x hx
    rw [mul_inv_rev, show z * τ * x * (τ⁻¹ * z⁻¹) = z * (τ * x * τ⁻¹) * z⁻¹ by group, hτX x hx,
      hcomm z hzC _ (X.inv_mem hx)]
  have hset : {u : G | orderOf u = 2 ∧ ∀ x ∈ X, u * x * u⁻¹ = x⁻¹} =
      (fun a => a * τ) '' S₁ ∪ (fun a => a * (z * τ)) '' S₂ := by
    ext u
    simp only [Set.mem_ofPred_eq, Set.mem_union, Set.mem_image, S₁, S₂]
    constructor
    · rintro ⟨hu, huX⟩
      have hu2 := (orderOf_eq_two_iff.mp hu).1
      have hwC : u * τ ∈ Subgroup.centralizer (X : Set G) := by
        rw [Subgroup.mem_centralizer_iff]
        intro x hx
        have h1 : u * τ * x * (u * τ)⁻¹ = x := by
          rw [mul_inv_rev, show u * τ * x * (τ⁻¹ * u⁻¹) = u * (τ * x * τ⁻¹) * u⁻¹ by group,
            hτX x hx, show u * x⁻¹ * u⁻¹ = (u * x * u⁻¹)⁻¹ by group, huX x hx, inv_inv]
        calc x * (u * τ) = u * τ * x * (u * τ)⁻¹ * (u * τ) := by rw [h1]
          _ = u * τ * x := by group
      have hwτ : u * τ * τ = u := by rw [mul_assoc, hτ2, mul_one]
      rcases hsplit _ hwC with hwA | hwA
      · refine Or.inl ⟨u * τ, ⟨hwA, ?_⟩, hwτ⟩
        rw [← mul_mul_self_eq_one_iff hτ2, hwτ]
        exact hu2
      · have hu' : u * τ * z * (z * τ) = u := by
          rw [show u * τ * z * (z * τ) = u * τ * (z * z) * τ by group, hz2, mul_one, hwτ]
        refine Or.inr ⟨u * τ * z, ⟨hwA, ?_⟩, hu'⟩
        rw [← mul_mul_self_eq_one_iff hzτ2, hu']
        exact hu2
    · rintro (⟨a, ⟨haA, ha⟩, rfl⟩ | ⟨a, ⟨haA, ha⟩, rfl⟩)
      · refine ⟨orderOf_eq_two_iff.mpr ⟨(mul_mul_self_eq_one_iff hτ2).mpr ha, fun h1 => ?_⟩, ?_⟩
        · have : τ = a⁻¹ := eq_inv_of_mul_eq_one_right h1
          exact hXinv τ (this ▸ A.inv_mem haA) hτX
        · intro x hx
          rw [mul_inv_rev, show a * τ * x * (τ⁻¹ * a⁻¹) = a * (τ * x * τ⁻¹) * a⁻¹ by group,
            hτX x hx, hcomm a (hAC haA) _ (X.inv_mem hx)]
      · refine ⟨orderOf_eq_two_iff.mpr ⟨(mul_mul_self_eq_one_iff hzτ2).mpr ha, fun h1 => ?_⟩,
          ?_⟩
        · have : z * τ = a⁻¹ := eq_inv_of_mul_eq_one_right h1
          exact hXinv (z * τ) (this ▸ A.inv_mem haA) hzτX
        · intro x hx
          rw [mul_inv_rev,
            show a * (z * τ) * x * ((z * τ)⁻¹ * a⁻¹) = a * (z * τ * x * (z * τ)⁻¹) * a⁻¹ by
              group, hzτX x hx, hcomm a (hAC haA) _ (X.inv_mem hx)]
  have hdisj : Disjoint ((fun a => a * τ) '' S₁) ((fun a => a * (z * τ)) '' S₂) := by
    rw [Set.disjoint_left]
    rintro _ ⟨a, ⟨haA, -⟩, rfl⟩ ⟨b, ⟨hbA, -⟩, hab⟩
    have hab : b * (z * τ) = a * τ := hab
    apply hzA
    have : z = b⁻¹ * a := by
      calc z = b⁻¹ * (b * (z * τ)) * τ⁻¹ := by group
        _ = b⁻¹ * (a * τ) * τ⁻¹ := by rw [hab]
        _ = b⁻¹ * a := by group
    rw [this]
    exact A.mul_mem (A.inv_mem hbA) haA
  have hcard : {u : G | orderOf u = 2 ∧ ∀ x ∈ X, u * x * u⁻¹ = x⁻¹}.ncard =
      S₁.ncard + S₂.ncard := by
    rw [hset, Set.ncard_union_eq hdisj, Set.ncard_image_of_injective _ (mul_left_injective τ),
      Set.ncard_image_of_injective _ (mul_left_injective (z * τ))]
  have h1 : Nat.card (A ⊓ Subgroup.centralizer ({τ} : Set G) : Subgroup G) * S₁.ncard =
      Nat.card A := card_inf_mul_ncard_inv habel hM.1.1 hτ2 hM.1.2.2
  have h2 : Nat.card (A ⊓ Subgroup.centralizer ({z * τ} : Set G) : Subgroup G) * S₂.ncard =
      Nat.card A := card_inf_mul_ncard_inv habel hM.1.1 hzτ2 hM.1.mul_mem
  have h3 := h.card_eq_mul hT hM.1
  rw [hAz, hX] at h3
  set c₁ := Nat.card (A ⊓ Subgroup.centralizer ({τ} : Set G) : Subgroup G)
  set c₂ := Nat.card (A ⊓ Subgroup.centralizer ({z * τ} : Set G) : Subgroup G)
  rw [hcard, ← hA2]
  rw [mul_assoc] at h3
  rcases hAcard with hA | hA <;> rw [hA] at h1 h2 h3
  · left
    have hc : c₁ * c₂ = 1 := by omega
    rw [Nat.dvd_one.mp (Dvd.intro _ hc)] at h1
    rw [Nat.dvd_one.mp (Dvd.intro_left _ hc)] at h2
    omega
  · right
    have hc : c₁ * c₂ = 5 := by omega
    have hc₁ : c₁ ∣ 5 := Dvd.intro _ hc
    rcases (Nat.dvd_prime (by norm_num : (5 : ℕ).Prime)).mp hc₁ with hc1 | hc1 <;>
      rw [hc1] at hc h1 <;> [rw [show c₂ = 5 by omega] at h2; rw [show c₂ = 1 by omega] at h2] <;>
      omega

include h in
theorem exists_card_odd {p : ℕ} (hp : p = 3 ∨ p = 5) : ∃ X : Subgroup G, Nat.card X = p := by
  have := Fact.mk (prime_of_three_or_five hp)
  obtain ⟨u, hu⟩ := exists_prime_orderOf_dvd_card' (G := h.F) p (by
    rw [h.card_F]; rcases hp with rfl | rfl <;> norm_num)
  exact ⟨Subgroup.zpowers (u : G), by rw [Nat.card_zpowers, Subgroup.orderOf_coe, hu]⟩

include h in
theorem card_centralizer_eq_of_card {p : ℕ} (hp : p = 3 ∨ p = 5) {X Y : Subgroup G}
    (hX : Nat.card X = p) (hY : Nat.card Y = p) :
    Nat.card (Subgroup.centralizer (X : Set G)) = Nat.card (Subgroup.centralizer (Y : Set G)) := by
  obtain ⟨x, hx, hXx⟩ := h.exists_involution_of_card hp hX
  obtain ⟨y, hy, hYy⟩ := h.exists_involution_of_card hp hY
  obtain ⟨g, hg⟩ := h.exists_conj_of_good hp hX hY hx hy hXx hYy
  rw [← hg, card_centralizer_map_conj]

include h in
theorem card_centralizer_thirty {p q : ℕ} (hpq : p = 3 ∧ q = 5 ∨ p = 5 ∧ q = 3)
    {X Y : Subgroup G} (hX : Nat.card X = p) (hY : Nat.card Y = q)
    (h30 : Nat.card (Subgroup.centralizer (X : Set G)) = 30) :
    Nat.card (Subgroup.centralizer (Y : Set G)) = 30 := by
  have hp : p = 3 ∨ p = 5 := by rcases hpq with ⟨h1, -⟩ | ⟨h1, -⟩ <;> simp [h1]
  have hq : q = 3 ∨ q = 5 := by rcases hpq with ⟨-, h1⟩ | ⟨-, h1⟩ <;> simp [h1]
  obtain ⟨-, -, A, -, -, -, -, hXA, -, hA2, habel, -, -, -, -⟩ := h.exists_split hp hX
  have hA : Nat.card A = 15 := by omega
  have := Fact.mk (prime_of_three_or_five hq)
  obtain ⟨w, hw⟩ := exists_prime_orderOf_dvd_card' (G := A) q (by
    rw [hA]; rcases hpq with ⟨-, rfl⟩ | ⟨-, rfl⟩ <;> norm_num)
  set W := Subgroup.zpowers (w : G)
  have hW : Nat.card W = q := by rw [Nat.card_zpowers, Subgroup.orderOf_coe, hw]
  have hXW : X ≤ Subgroup.centralizer (W : Set G) := by
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨k, rfl⟩
    exact (Commute.zpow_left (habel _ w.2 x (hXA hx)) k).eq
  have hdvd := Subgroup.card_dvd_of_le hXW
  rw [hX] at hdvd
  rw [h.card_centralizer_eq_of_card hq hY hW]
  rcases h.card_centralizer_odd hq hW with h1 | h1 <;> rw [h1] at hdvd ⊢
  rcases hpq with ⟨rfl, rfl⟩ | ⟨rfl, rfl⟩ <;> norm_num at hdvd

include h in
theorem exists_d : ∃ d : ℕ, (d = 1 ∨ d = 3) ∧
    (∀ X : Subgroup G, Nat.card X = 3 →
      {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (X : Set G)}.ncard = 2 * d - 1 ∧
      {u : G | orderOf u = 2 ∧ ∀ x ∈ X, u * x * u⁻¹ = x⁻¹}.ncard = 6 * d) ∧
    (∀ P : Subgroup G, Nat.card P = 5 →
      {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (P : Set G)}.ncard = d) := by
  obtain ⟨X₀, hX₀⟩ := h.exists_card_odd (Or.inl rfl)
  by_cases h30 : Nat.card (Subgroup.centralizer (X₀ : Set G)) = 30
  · refine ⟨3, Or.inr rfl, fun X hX => ?_, fun P hP => ?_⟩
    · have hC : Nat.card (Subgroup.centralizer (X : Set G)) = 30 := by
        rw [h.card_centralizer_eq_of_card (Or.inl rfl) hX hX₀, h30]
      have h1 := h.ncard_centralizing_mul (Or.inl rfl) hX
      refine ⟨by omega, ?_⟩
      rcases h.ncard_inverting hX with ⟨h2, -⟩ | ⟨-, h2⟩
      · omega
      · exact h2
    · have hC := h.card_centralizer_thirty (Or.inl ⟨rfl, rfl⟩) hX₀ hP h30
      have h1 := h.ncard_centralizing_mul (Or.inr rfl) hP
      omega
  · refine ⟨1, Or.inl rfl, fun X hX => ?_, fun P hP => ?_⟩
    · have hC : Nat.card (Subgroup.centralizer (X : Set G)) = 6 := by
        rw [h.card_centralizer_eq_of_card (Or.inl rfl) hX hX₀]
        rcases h.card_centralizer_odd (Or.inl rfl) hX₀ with h1 | h1
        · exact h1
        · exact absurd h1 h30
      have h1 := h.ncard_centralizing_mul (Or.inl rfl) hX
      refine ⟨by omega, ?_⟩
      rcases h.ncard_inverting hX with ⟨-, h2⟩ | ⟨h2, -⟩
      · exact h2
      · omega
    · have hC : Nat.card (Subgroup.centralizer (P : Set G)) = 10 := by
        rcases h.card_centralizer_odd (Or.inr rfl) hP with h1 | h1
        · exact h1
        · exact absurd (h.card_centralizer_thirty (Or.inr ⟨rfl, rfl⟩) hP hX₀ h1) h30
      have h1 := h.ncard_centralizing_mul (Or.inr rfl) hP
      omega

end JankoHyp

end CFSG.Walter.J1
