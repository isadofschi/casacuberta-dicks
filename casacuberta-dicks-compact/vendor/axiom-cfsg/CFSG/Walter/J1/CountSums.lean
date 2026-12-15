/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/CountSums.lean`.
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
public import CFSG.Walter.J1.A5Inv
public import CFSG.Walter.J1.CosetClassify
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.HSeven
public import CFSG.Walter.J1.HStruct
public import CFSG.Walter.J1.HThree
public import CFSG.Walter.J1.InvCount
public import CFSG.Walter.J1.Tools
public import CFSG.Walter.J1.Uniform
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

theorem sum_card_filter_comm {α β : Type*} (X : Finset α) (U : Finset β) (R : α → β → Prop)
    [∀ a b, Decidable (R a b)] :
    ∑ u ∈ U, (X.filter (fun x => R x u)).card = ∑ x ∈ X, (U.filter (fun u => R x u)).card := by
  simp only [Finset.card_filter]
  exact Finset.sum_comm

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

omit [Finite G] in
open Classical in
theorem invOrd_eq_card [Fintype G] (H : Subgroup G) (u : G) (k : ℕ) :
    invOrd H u k = ((Finset.univ.filter (fun d : G => d ∈ H ∧ orderOf d = k)).filter
      (fun d => u * d * u⁻¹ = d⁻¹)).card := by
  rw [invOrd, Set.ncard_eq_toFinset_card']
  congr 1
  ext d
  simp only [Set.mem_toFinset, Set.mem_ofPred_eq, Finset.mem_filter, Finset.mem_univ, true_and]
  tauto

omit [Finite G] in
open Classical in
theorem kap_eq_card [Fintype G] (H : Subgroup G) (u : G) :
    kap H u = ((Finset.univ.filter (fun x : G => x ∈ H ∧ orderOf x = 3)).filter
      (fun x => u * x = x * u)).card := by
  rw [kap, Set.ncard_eq_toFinset_card']
  congr 1
  ext d
  simp only [Set.mem_toFinset, Set.mem_ofPred_eq, Finset.mem_filter, Finset.mem_univ, true_and]
  tauto

omit [Finite G] in
theorem card_filter_eq_ncard [Fintype G] (H : Subgroup G) (P : G → Prop)
    [DecidablePred (fun u : G => orderOf u = 2 ∧ u ∉ H)] [DecidablePred P] :
    ((Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H)).filter P).card =
      {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ P u}.ncard := by
  classical
  rw [Set.ncard_eq_toFinset_card']
  congr 1
  ext u
  simp

omit [Finite G] in
open Classical in
theorem card_filter_H_eq_ncard [Fintype G] (H : Subgroup G) (k : ℕ) :
    (Finset.univ.filter (fun x : G => x ∈ H ∧ orderOf x = k)).card =
      {x : G | x ∈ H ∧ orderOf x = k}.ncard := by
  rw [Set.ncard_eq_toFinset_card']
  congr 1
  ext u
  simp

omit [Finite G] in
open Classical in
theorem sum_invOrd_eq [Fintype G] (H : Subgroup G) (k : ℕ) :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H), invOrd H u k =
      ∑ x ∈ Finset.univ.filter (fun x : G => x ∈ H ∧ orderOf x = k),
        {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ u * x * u⁻¹ = x⁻¹}.ncard := by
  simp only [invOrd_eq_card]
  rw [sum_card_filter_comm]
  refine Finset.sum_congr rfl fun x _ => ?_
  exact card_filter_eq_ncard H _

include h in
theorem ncard_commute_outside (Q : Sylow 2 G) {H : Subgroup G}
    (hH : H = Subgroup.normalizer ((Q : Subgroup G) : Set G)) {s : G} (hsH : s ∈ H)
    (hs : orderOf s = 2) :
    {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ u * s * u⁻¹ = s⁻¹}.ncard = 24 := by
  subst hH
  have hsQ := mem_sylow_of_orderOf_eq_two Q hsH hs
  have hsinv : s⁻¹ = s := inv_eq_of_mul_eq_one_right (orderOf_eq_two_iff.mp hs).1
  have hQab := h.abelian_sylow Q
  set A := {u : G | orderOf u = 2 ∧ u * s = s * u}
  set B := {u : G | orderOf u = 2 ∧ u ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G)}
  have hBA : B ⊆ A := by
    rintro u ⟨hu, huH⟩
    exact ⟨hu, congrArg Subtype.val (hQab.is_comm.comm ⟨u, mem_sylow_of_orderOf_eq_two Q huH hu⟩
      ⟨s, hsQ⟩)⟩
  have hset : {u : G | (orderOf u = 2 ∧ u ∉ Subgroup.normalizer ((Q : Subgroup G) : Set G)) ∧
      u * s * u⁻¹ = s⁻¹} = A \ B := by
    ext u
    simp only [Set.mem_ofPred_eq, Set.mem_sdiff, A, B, hsinv]
    constructor
    · rintro ⟨⟨hu, huH⟩, hus⟩
      refine ⟨⟨hu, ?_⟩, fun h0 => huH h0.2⟩
      calc u * s = u * s * u⁻¹ * u := by group
        _ = s * u := by rw [hus]
    · rintro ⟨⟨hu, hus⟩, hn⟩
      exact ⟨⟨hu, fun h0 => hn ⟨hu, h0⟩⟩, by rw [hus, mul_inv_cancel_right]⟩
  rw [hset, Set.ncard_sdiff hBA, h.ncard_commute_involution hs, h.ncard_involutions_normalizer Q]

include h in
theorem ncard_inv_outside (Q : Sylow 2 G) {H : Subgroup G}
    (hH : H = Subgroup.normalizer ((Q : Subgroup G) : Set G)) {x : G} (hxH : x ∈ H)
    (hx : orderOf x = 3 ∨ orderOf x = 6 ∨ orderOf x = 7) :
    {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ u * x * u⁻¹ = x⁻¹} =
      {u : G | orderOf u = 2 ∧ u * x * u⁻¹ = x⁻¹} := by
  subst hH
  ext u
  simp only [Set.mem_ofPred_eq]
  constructor
  · rintro ⟨⟨hu, -⟩, hux⟩
    exact ⟨hu, hux⟩
  · rintro ⟨hu, hux⟩
    exact ⟨⟨hu, fun huH => h.not_mem_of_inv Q hu huH hxH hx hux⟩, hux⟩

omit [Finite G] in
theorem inv_zpowers_iff (x u : G) :
    (∀ z ∈ Subgroup.zpowers x, u * z * u⁻¹ = z⁻¹) ↔ u * x * u⁻¹ = x⁻¹ := by
  constructor
  · intro hz
    exact hz x (Subgroup.mem_zpowers x)
  · rintro hx _ ⟨k, rfl⟩
    change u * x ^ k * u⁻¹ = (x ^ k)⁻¹
    rw [← conj_zpow, hx, inv_zpow]

omit [Finite G] in
theorem mem_centralizer_zpowers_iff (x u : G) :
    u ∈ Subgroup.centralizer ((Subgroup.zpowers x : Subgroup G) : Set G) ↔ u * x = x * u := by
  rw [Subgroup.mem_centralizer_iff]
  constructor
  · intro hz
    exact (hz x (Subgroup.mem_zpowers x)).symm
  · rintro hx _ ⟨k, rfl⟩
    exact (Commute.zpow_left (Commute.symm hx) k).eq

include h in
open Classical in
theorem sum_invOrd_two [Fintype G] (Q : Sylow 2 G) {H : Subgroup G}
    (hH : H = Subgroup.normalizer ((Q : Subgroup G) : Set G)) :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H), invOrd H u 2 = 168 := by
  rw [sum_invOrd_eq, Finset.sum_congr rfl (fun x hx => h.ncard_commute_outside Q hH
    (Finset.mem_filter.mp hx).2.1 (Finset.mem_filter.mp hx).2.2), Finset.sum_const, smul_eq_mul,
    card_filter_H_eq_ncard]
  subst hH
  have : {x : G | x ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G) ∧ orderOf x = 2}.ncard =
      7 := by
    rw [← h.ncard_involutions_normalizer Q]
    congr 1
    ext x
    simp only [Set.mem_ofPred_eq]
    exact and_comm
  rw [this]

include h in
open Classical in
theorem sum_invOrd_six [Fintype G] (Q : Sylow 2 G) {H : Subgroup G}
    (hH : H = Subgroup.normalizer ((Q : Subgroup G) : Set G)) :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H), invOrd H u 6 = 336 := by
  have hterm : ∀ x ∈ Finset.univ.filter (fun x : G => x ∈ H ∧ orderOf x = 6),
      {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ u * x * u⁻¹ = x⁻¹}.ncard = 6 := fun x hx => by
    rw [h.ncard_inv_outside Q hH (Finset.mem_filter.mp hx).2.1
      (Or.inr (Or.inl (Finset.mem_filter.mp hx).2.2)),
      h.ncard_inv_six (Finset.mem_filter.mp hx).2.2]
  rw [sum_invOrd_eq, Finset.sum_congr rfl hterm, Finset.sum_const, smul_eq_mul,
    card_filter_H_eq_ncard]
  subst hH
  rw [h.ncard_orderOf_six Q]

include h in
open Classical in
theorem sum_invOrd_three [Fintype G] (Q : Sylow 2 G) {H : Subgroup G}
    (hH : H = Subgroup.normalizer ((Q : Subgroup G) : Set G)) {d : ℕ}
    (hd : ∀ X : Subgroup G, Nat.card X = 3 →
      {u : G | orderOf u = 2 ∧ ∀ x ∈ X, u * x * u⁻¹ = x⁻¹}.ncard = 6 * d) :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H), invOrd H u 3 =
      56 * (6 * d) := by
  have hterm : ∀ x ∈ Finset.univ.filter (fun x : G => x ∈ H ∧ orderOf x = 3),
      {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ u * x * u⁻¹ = x⁻¹}.ncard = 6 * d := fun x hx => by
    rw [h.ncard_inv_outside Q hH (Finset.mem_filter.mp hx).2.1
      (Or.inl (Finset.mem_filter.mp hx).2.2)]
    have h1 := hd (Subgroup.zpowers x) (by rw [Nat.card_zpowers, (Finset.mem_filter.mp hx).2.2])
    simp only [inv_zpowers_iff] at h1
    exact h1
  rw [sum_invOrd_eq, Finset.sum_congr rfl hterm, Finset.sum_const, smul_eq_mul,
    card_filter_H_eq_ncard]
  subst hH
  rw [h.ncard_orderOf_three Q]

include h in
open Classical in
theorem sum_invOrd_seven [Fintype G] (Q : Sylow 2 G) {H : Subgroup G}
    (hH : H = Subgroup.normalizer ((Q : Subgroup G) : Set G)) {y₀ : G} (hy₀H : y₀ ∈ H)
    (hy₀ : orderOf y₀ = 7) :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H), invOrd H u 7 =
      48 * {u : G | orderOf u = 2 ∧ u * y₀ * u⁻¹ = y₀⁻¹}.ncard := by
  have hterm : ∀ x ∈ Finset.univ.filter (fun x : G => x ∈ H ∧ orderOf x = 7),
      {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ u * x * u⁻¹ = x⁻¹}.ncard =
        {u : G | orderOf u = 2 ∧ u * y₀ * u⁻¹ = y₀⁻¹}.ncard := fun x hx => by
    rw [h.ncard_inv_outside Q hH (Finset.mem_filter.mp hx).2.1
      (Or.inr (Or.inr (Finset.mem_filter.mp hx).2.2))]
    subst hH
    exact h.ncard_inv_seven_eq Q (Finset.mem_filter.mp hx).2.1 hy₀H
      (Finset.mem_filter.mp hx).2.2 hy₀
  rw [sum_invOrd_eq, Finset.sum_congr rfl hterm, Finset.sum_const, smul_eq_mul,
    card_filter_H_eq_ncard]
  subst hH
  rw [h.ncard_orderOf_seven Q]

include h in
theorem ncard_commute_three_outside (Q : Sylow 2 G) {H : Subgroup G}
    (hH : H = Subgroup.normalizer ((Q : Subgroup G) : Set G)) {d : ℕ}
    (hd : ∀ X : Subgroup G, Nat.card X = 3 →
      {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (X : Set G)}.ncard = 2 * d - 1)
    {x : G} (hxH : x ∈ H) (hx : orderOf x = 3) :
    {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ u * x = x * u}.ncard = 2 * d - 2 := by
  subst hH
  set H := Subgroup.normalizer ((Q : Subgroup G) : Set G)
  set A := {u : G | orderOf u = 2 ∧ u * x = x * u}
  set B := {u : G | orderOf u = 2 ∧ u ∈ H ∧ u * x = x * u}
  have hA : A.ncard = 2 * d - 1 := by
    have h1 := hd (Subgroup.zpowers x) (by rw [Nat.card_zpowers, hx])
    simp only [mem_centralizer_zpowers_iff] at h1
    exact h1
  have hB : B.ncard = 1 := by
    have hK := h.card_inf_centralizer_three Q hxH hx
    have : B = (((Q : Subgroup G) ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) : Set G) \
        {1} := by
      ext u
      simp only [Set.mem_ofPred_eq, Set.mem_sdiff, SetLike.mem_coe, Subgroup.mem_inf,
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, Set.mem_singleton_iff, B]
      constructor
      · rintro ⟨hu, huH, hux⟩
        exact ⟨⟨mem_sylow_of_orderOf_eq_two Q huH hu, hux⟩, (orderOf_eq_two_iff.mp hu).2⟩
      · rintro ⟨⟨huQ, hux⟩, hu1⟩
        exact ⟨orderOf_eq_two_iff.mpr ⟨h.mul_self_of_mem_sylow' Q huQ, hu1⟩,
          Subgroup.le_normalizer huQ, hux⟩
    rw [this, Set.ncard_sdiff_singleton_of_mem (by simp), ← Nat.card_coe_set_eq,
      SetLike.coe_sort_coe, hK]
  have hBA : B ⊆ A := fun u hu => ⟨hu.1, hu.2.2⟩
  have hset : {u : G | (orderOf u = 2 ∧ u ∉ H) ∧ u * x = x * u} = A \ B := by
    ext u
    simp only [Set.mem_ofPred_eq, Set.mem_sdiff, A, B]
    constructor
    · rintro ⟨⟨hu, huH⟩, hux⟩
      exact ⟨⟨hu, hux⟩, fun h0 => huH h0.2.1⟩
    · rintro ⟨⟨hu, hux⟩, hn⟩
      exact ⟨⟨hu, fun huH => hn ⟨hu, huH, hux⟩⟩, hux⟩
  rw [hset, Set.ncard_sdiff hBA, hA, hB]
  omega

include h in
open Classical in
theorem sum_kap [Fintype G] (Q : Sylow 2 G) {H : Subgroup G}
    (hH : H = Subgroup.normalizer ((Q : Subgroup G) : Set G)) {d : ℕ}
    (hd : ∀ X : Subgroup G, Nat.card X = 3 →
      {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (X : Set G)}.ncard = 2 * d - 1) :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H), kap H u =
      56 * (2 * d - 2) := by
  simp only [kap_eq_card]
  have hterm : ∀ x ∈ Finset.univ.filter (fun x : G => x ∈ H ∧ orderOf x = 3),
      ((Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H)).filter
        (fun u => u * x = x * u)).card = 2 * d - 2 := fun x hx => by
    rw [card_filter_eq_ncard H (fun u => u * x = x * u)]
    exact h.ncard_commute_three_outside Q hH hd (Finset.mem_filter.mp hx).2.1
      (Finset.mem_filter.mp hx).2.2
  rw [sum_card_filter_comm, Finset.sum_congr rfl hterm, Finset.sum_const, smul_eq_mul,
    card_filter_H_eq_ncard]
  subst hH
  rw [h.ncard_orderOf_three Q]

end JankoHyp

end CFSG.Walter.J1
