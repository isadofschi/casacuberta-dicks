/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/Normalizer.lean`.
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
public import CFSG.Walter.J1.A5Sub
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.Sylow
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

theorem exists_two_of_card_four {V : Subgroup G} (hV : Nat.card V = 4) :
    ∃ a ∈ V, ∃ b ∈ V, a ≠ 1 ∧ b ≠ 1 ∧ a ≠ b := by
  classical
  have : Finite V := Nat.finite_of_card_ne_zero (by rw [hV]; norm_num)
  by_contra hcon
  push Not at hcon
  have hsub : (V : Set G) ⊆ {1} ∪ {x | x ∈ V ∧ x ≠ 1} := fun x hx => by
    by_cases hx1 : x = 1
    · exact Or.inl hx1
    · exact Or.inr ⟨hx, hx1⟩
  obtain ⟨a, haV, ha1⟩ : ∃ a ∈ V, a ≠ 1 := by
    by_contra h0
    push Not at h0
    have : V = ⊥ := (Subgroup.eq_bot_iff_forall V).mpr h0
    rw [this, Subgroup.card_bot] at hV
    omega
  have hsub' : (V : Set G) ⊆ {1, a} := fun x hx => by
    by_cases hx1 : x = 1
    · exact Or.inl hx1
    · exact Or.inr (Set.mem_singleton_iff.mpr (hcon a haV x hx ha1 hx1).symm)
  have := Set.ncard_le_ncard hsub' (Set.toFinite _)
  rw [Set.ncard_pair (Ne.symm ha1), ← Nat.card_coe_set_eq, SetLike.coe_sort_coe, hV] at this
  omega

theorem mem_of_card_four {V : Subgroup G} (hVF : V ≤ h.F) (hV : Nat.card V = 4) {a b : G}
    (ha : a ∈ V) (hb : b ∈ V) (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : a ≠ b) {x : G} (hx : x ∈ V) :
    x = 1 ∨ x = a ∨ x = b ∨ x = a * b := by
  classical
  have : Finite V := Nat.finite_of_card_ne_zero (by rw [hV]; norm_num)
  have hab1 : a * b ≠ 1 := by
    intro h1
    have hb' : b = a⁻¹ := eq_inv_of_mul_eq_one_right h1
    have h4 : a ^ 4 = 1 := by
      have := pow_card_eq_one' (G := V) (x := ⟨a, ha⟩)
      rw [hV] at this
      have := congrArg Subtype.val this
      simpa using this
    have hsq : a * a = 1 := by
      have h2 := A5Sub.sq_eq_one_of_pow h.iso (hVF ha) (n := 2) (by norm_num; exact h4)
      rwa [pow_two] at h2
    apply hab
    rw [hb', inv_eq_of_mul_eq_one_right hsq]
  have haab : a * b ≠ a := fun h1 => hb1 (by simpa using h1)
  have hbab : a * b ≠ b := fun h1 => ha1 (by simpa using h1)
  have hsub : ({1, a, b, a * b} : Set G) ⊆ V := by
    rintro y (rfl | rfl | rfl | rfl)
    · exact V.one_mem
    · exact ha
    · exact hb
    · exact V.mul_mem ha hb
  have hcard : ({1, a, b, a * b} : Set G).ncard = 4 := by
    have n1 : (1 : G) ∉ ({a, b, a * b} : Set G) := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or]
      exact ⟨Ne.symm ha1, Ne.symm hb1, Ne.symm hab1⟩
    have n2 : a ∉ ({b, a * b} : Set G) := by
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or]
      exact ⟨hab, Ne.symm haab⟩
    rw [Set.ncard_insert_of_notMem n1, Set.ncard_insert_of_notMem n2,
      Set.ncard_pair (Ne.symm hbab)]
  have heq : ({1, a, b, a * b} : Set G) = V := by
    apply Set.eq_of_subset_of_ncard_le hsub
    · rw [hcard, ← Nat.card_coe_set_eq, SetLike.coe_sort_coe, hV]
  have hx' : x ∈ (V : Set G) := hx
  rw [← heq] at hx'
  rcases hx' with rfl | rfl | rfl | rfl
  · exact Or.inl rfl
  · exact Or.inr (Or.inl rfl)
  · exact Or.inr (Or.inr (Or.inl rfl))
  · exact Or.inr (Or.inr (Or.inr rfl))

theorem exists_three_normalizer {V : Subgroup G} (hVF : V ≤ h.F) (hV : Nat.card V = 4) :
    ∃ c ∈ h.F, orderOf c = 3 ∧ c ∈ Subgroup.normalizer (V : Set G) ∧
      ∀ v ∈ V, c * v * c⁻¹ = v → v = 1 := by
  obtain ⟨a, ha, b, hb, ha1, hb1, hab⟩ := exists_two_of_card_four hV
  have hsq : ∀ x ∈ V, x ^ 2 = 1 := fun x hx => A5Sub.sq_eq_one_of_pow h.iso (hVF hx) (n := 2)
    (by
      have := pow_card_eq_one' (G := V) (x := ⟨x, hx⟩)
      rw [hV] at this
      have := congrArg Subtype.val this
      norm_num
      simpa using this)
  have hcomm : a * b = b * a := by
    have h1 := hsq _ (V.mul_mem ha hb)
    have ha2 := hsq a ha
    have hb2 := hsq b hb
    rw [pow_two] at h1 ha2 hb2
    rw [eq_inv_of_mul_eq_one_left h1, mul_inv_rev, inv_eq_of_mul_eq_one_right ha2,
      inv_eq_of_mul_eq_one_right hb2]
  obtain ⟨c, hcF, hc3, hca, hcb⟩ := A5Sub.four_group h.iso (hVF ha) (hVF hb) (hsq a ha)
    (hsq b hb) ha1 hb1 hab hcomm
  have hc1 : c ≠ 1 := by
    rintro rfl
    apply hab
    simpa using hca
  have hcab : c * (a * b) * c⁻¹ = a := by
    rw [show c * (a * b) * c⁻¹ = (c * a * c⁻¹) * (c * b * c⁻¹) by group, hca, hcb]
    have hb2 := hsq b hb
    rw [pow_two] at hb2
    rw [hcomm, ← mul_assoc, hb2, one_mul]
  have hcN : c ∈ Subgroup.normalizer (V : Set G) := by
    refine mem_normalizer_of_conj_mem fun x hx => ?_
    rcases h.mem_of_card_four hVF hV ha hb ha1 hb1 hab hx with rfl | rfl | rfl | rfl
    · simp
    · rw [hca]; exact hb
    · rw [hcb]; exact V.mul_mem ha hb
    · rw [hcab]; exact ha
  refine ⟨c, hcF, orderOf_eq_prime hc3 hc1, hcN, fun v hv hcv => ?_⟩
  rcases h.mem_of_card_four hVF hV ha hb ha1 hb1 hab hv with h1 | h1 | h1 | h1
  · exact h1
  · rw [h1] at hcv
    exact absurd (hca.symm.trans hcv) (Ne.symm hab)
  · exfalso
    rw [h1, hcb] at hcv
    apply ha1
    have := congrArg (· * b⁻¹) hcv
    simpa using this
  · exfalso
    rw [h1, hcab] at hcv
    apply hb1
    have := congrArg (a⁻¹ * ·) hcv
    simpa using this.symm

theorem card_normalizer_F {V : Subgroup G} (hVF : V ≤ h.F) (hV : Nat.card V = 4) :
    Nat.card (h.F ⊓ Subgroup.normalizer (V : Set G) : Subgroup G) = 12 := by
  set N₀ := h.F ⊓ Subgroup.normalizer (V : Set G)
  have hVN₀ : V ≤ N₀ := le_inf hVF Subgroup.le_normalizer
  obtain ⟨c, hcF, hc3, hcN, -⟩ := h.exists_three_normalizer hVF hV
  have h4 : 4 ∣ Nat.card N₀ := hV ▸ Subgroup.card_dvd_of_le hVN₀
  have h3 : 3 ∣ Nat.card N₀ := hc3 ▸ Subgroup.orderOf_dvd_natCard N₀ ⟨hcF, hcN⟩
  have h60 : Nat.card N₀ ∣ 60 := h.card_F ▸ Subgroup.card_dvd_of_le inf_le_left
  have hne : Nat.card N₀ ≠ 60 := by
    intro h60'
    have hN₀F : N₀ = h.F := Subgroup.eq_of_le_of_card_ge inf_le_left (by rw [h60', h.card_F])
    have : (V.subgroupOf h.F).Normal := by
      rw [Subgroup.normal_subgroupOf_iff_le_normalizer hVF]
      rw [← hN₀F]
      exact inf_le_right
    have hs := A5Sub.isSimpleGroup h.iso
    rcases this.eq_bot_or_eq_top with hb | ht
    · have : Nat.card (V.subgroupOf h.F) = 1 := by rw [hb, Subgroup.card_bot]
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVF).toEquiv, hV] at this
      omega
    · have : Nat.card (V.subgroupOf h.F) = 60 := by
        rw [ht, Subgroup.card_top, h.card_F]
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hVF).toEquiv, hV] at this
      omega
  have h12 : 12 ∣ Nat.card N₀ := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num) h4 h3
  obtain ⟨k, hk⟩ := h12
  have hk5 : k ∣ 5 := by
    rw [hk] at h60
    exact (Nat.mul_dvd_mul_iff_left (by norm_num : 0 < 12)).mp (by simpa using h60)
  rcases (Nat.dvd_prime (by norm_num : Nat.Prime 5)).mp hk5 with rfl | rfl
  · rw [hk]
  · rw [hk] at hne
    omega

theorem mem_normalizer_sylow_of_mem_F (S : Sylow 2 G) (htS : h.t ∈ S) {y : G} (hyF : y ∈ h.F)
    (hyN : y ∈ Subgroup.normalizer (((S : Subgroup G) ⊓ h.F : Subgroup G) : Set G)) :
    y ∈ Subgroup.normalizer ((S : Subgroup G) : Set G) := by
  refine mem_normalizer_of_conj_mem fun s hs => ?_
  have hc := h.commute_of_mem_F hyF
  rcases h.mem_centralizer_t.mp (h.sylow_le_centralizer S htS hs) with hsF | hsF
  · exact ((Subgroup.mem_normalizer_iff.mp hyN s).mp ⟨hs, hsF⟩).1
  · have h1 := ((Subgroup.mem_normalizer_iff.mp hyN _).mp ⟨(S : Subgroup G).mul_mem htS hs,
      hsF⟩).1
    have : y * s * y⁻¹ = h.t * (y * (h.t * s) * y⁻¹) := by
      calc y * s * y⁻¹ = y * (h.t * (h.t * s)) * y⁻¹ := by
            rw [← mul_assoc h.t, h.t_mul_t, one_mul]
        _ = (y * h.t) * (h.t * s) * y⁻¹ := by group
        _ = h.t * (y * (h.t * s) * y⁻¹) := by rw [hc]; group
    rw [this]
    exact (S : Subgroup G).mul_mem htS h1

theorem mem_normalizer_inf_F_of_mem_F (S : Sylow 2 G) {y : G} (hyF : y ∈ h.F)
    (hyN : y ∈ Subgroup.normalizer ((S : Subgroup G) : Set G)) :
    y ∈ Subgroup.normalizer (((S : Subgroup G) ⊓ h.F : Subgroup G) : Set G) :=
  mem_normalizer_of_conj_mem fun x hx =>
    ⟨(Subgroup.mem_normalizer_iff.mp hyN x).mp hx.1,
      h.F.mul_mem (h.F.mul_mem hyF hx.2) (h.F.inv_mem hyF)⟩

theorem card_normalizer_inf_centralizer (S : Sylow 2 G) (htS : h.t ∈ S) :
    Nat.card (Subgroup.normalizer ((S : Subgroup G) : Set G) ⊓
      Subgroup.centralizer ({h.t} : Set G) : Subgroup G) = 24 := by
  set V := (S : Subgroup G) ⊓ h.F
  set N₀ := h.F ⊓ Subgroup.normalizer (V : Set G)
  set M := Subgroup.normalizer ((S : Subgroup G) : Set G) ⊓
    Subgroup.centralizer ({h.t} : Set G)
  have hN₀ : Nat.card N₀ = 12 := h.card_normalizer_F inf_le_right (h.card_inf_F S htS)
  have hN₀M : N₀ ≤ M := fun y hy =>
    ⟨h.mem_normalizer_sylow_of_mem_F S htS hy.1 hy.2, h.le_centralizer hy.1⟩
  have htN : h.t ∈ Subgroup.normalizer ((S : Subgroup G) : Set G) :=
    Subgroup.le_normalizer htS
  have hidx : N₀.relIndex M = 2 := by
    rw [Subgroup.relIndex, Subgroup.index_eq_two_iff]
    refine ⟨⟨h.t, htN, h.t_mem_centralizer⟩, fun b => ?_⟩
    simp only [Subgroup.mem_subgroupOf, Subgroup.coe_mul]
    have hbN := b.2.1
    have hbC := b.2.2
    by_cases hbF : (b : G) ∈ h.F
    · refine Or.inr ⟨⟨hbF, h.mem_normalizer_inf_F_of_mem_F S hbF hbN⟩, fun hbt => h.t_not_mem ?_⟩
      have : h.t = (b : G)⁻¹ * (b * h.t) := by group
      rw [this]
      exact h.F.mul_mem (h.F.inv_mem hbF) hbt.1
    · have hbtF : (b : G) * h.t ∈ h.F := by
        rcases h.mem_centralizer_t.mp hbC with hb' | hb'
        · exact absurd hb' hbF
        · rw [h.commute_of_mem hbC]
          exact hb'
      refine Or.inl ⟨⟨hbtF, h.mem_normalizer_inf_F_of_mem_F S hbtF
        (Subgroup.mul_mem _ hbN htN)⟩, fun hb' => hbF hb'.1⟩
  have h1 := Subgroup.relIndex_mul_card N₀ M
  rw [hidx, inf_eq_left.mpr hN₀M, hN₀] at h1
  omega

theorem card_normalizer_sylow (S : Sylow 2 G) (htS : h.t ∈ S) :
    Nat.card (Subgroup.normalizer ((S : Subgroup G) : Set G)) = 168 := by
  classical
  set N := Subgroup.normalizer ((S : Subgroup G) : Set G)
  let := conjAct N S le_rfl
  set t' : (S : Subgroup G) := ⟨h.t, htS⟩
  have hstab : MulAction.stabilizer N t' =
      (Subgroup.centralizer ({h.t} : Set G)).subgroupOf N := by
    ext n
    rw [MulAction.mem_stabilizer_iff, Subgroup.mem_subgroupOf,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    constructor
    · intro hn
      have := congrArg Subtype.val hn
      change (n : G) * h.t * (n : G)⁻¹ = h.t at this
      calc (n : G) * h.t = ((n : G) * h.t * (n : G)⁻¹) * n := by group
        _ = h.t * n := by rw [this]
    · intro hn
      apply Subtype.ext
      change (n : G) * h.t * (n : G)⁻¹ = h.t
      rw [hn, mul_inv_cancel_right]
  have horbit : MulAction.orbit N t' = {z | z ≠ 1} := by
    ext z
    constructor
    · rintro ⟨n, rfl⟩ h1
      have := congrArg Subtype.val h1
      change (n : G) * h.t * (n : G)⁻¹ = 1 at this
      apply h.t_ne_one
      have := congrArg (fun w => (n : G)⁻¹ * w * n) this
      simpa [mul_assoc] using this
    · intro hz
      obtain ⟨n, hn, hnz⟩ := h.exists_conj_of_mem_sylow S htS htS h.t_ne_one z.2
        (fun h0 => hz (Subtype.ext h0))
      exact ⟨⟨n, hn⟩, Subtype.ext hnz⟩
  have h7 : (MulAction.orbit N t').ncard = 7 := by
    have : ({z | z ≠ 1} : Set (S : Subgroup G)) = (Set.univ : Set (S : Subgroup G)) \ {1} := by
      ext
      simp
    rw [horbit, this, Set.ncard_sdiff_singleton_of_mem (Set.mem_univ _), Set.ncard_univ,
      h.card_sylow S htS]
  have hidx : (MulAction.stabilizer N t').index = 7 := by
    rw [MulAction.index_stabilizer, h7]
  have hstabcard : Nat.card (MulAction.stabilizer N t') = 24 := by
    rw [hstab, ← Subgroup.inf_subgroupOf_right,
      Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_right).toEquiv, inf_comm,
      h.card_normalizer_inf_centralizer S htS]
  have := (MulAction.stabilizer N t').card_mul_index
  rw [hstabcard, hidx] at this
  exact this.symm

theorem exists_not_mem_sylow_commutator (S : Sylow 2 G) (htS : h.t ∈ S) :
    ∃ a ∈ Subgroup.normalizer ((S : Subgroup G) : Set G),
      ∃ b ∈ Subgroup.normalizer ((S : Subgroup G) : Set G), (a * b)⁻¹ * (b * a) ∉ S := by
  by_contra hcon
  push Not at hcon
  have hab := h.abelian_sylow S
  obtain ⟨z, hzF, hz3, hzN, -⟩ := h.exists_three_normalizer
    (inf_le_right : (S : Subgroup G) ⊓ h.F ≤ h.F) (h.card_inf_F S htS)
  have hzNS : z ∈ Subgroup.normalizer ((S : Subgroup G) : Set G) :=
    h.mem_normalizer_sylow_of_mem_F S htS hzF hzN
  have hzt : z * h.t = h.t * z := h.commute_of_mem_F hzF
  have hzC : z ∈ Subgroup.centralizer ((S : Subgroup G) : Set G) := by
    rw [Subgroup.mem_centralizer_iff]
    intro s hs
    by_cases hs1 : s = 1
    · rw [hs1, one_mul, mul_one]
    obtain ⟨n, hn, rfl⟩ := h.exists_conj_of_mem_sylow S htS htS h.t_ne_one hs hs1
    set c : G := (n * z)⁻¹ * (z * n)
    have hcS : c ∈ (S : Subgroup G) := hcon n hn z hzNS
    have hzn : z * n = n * z * c := by simp only [c]; group
    have hct : c * h.t = h.t * c :=
      congrArg Subtype.val (hab.is_comm.comm ⟨c, hcS⟩ ⟨h.t, htS⟩)
    symm
    calc z * (n * h.t * n⁻¹) = (z * n) * h.t * n⁻¹ := by group
      _ = (n * z * c) * h.t * n⁻¹ := by rw [hzn]
      _ = n * z * (c * h.t) * n⁻¹ := by group
      _ = n * z * (h.t * c) * n⁻¹ := by rw [hct]
      _ = n * (z * h.t) * c * n⁻¹ := by group
      _ = n * (h.t * z) * c * n⁻¹ := by rw [hzt]
      _ = n * h.t * n⁻¹ * (n * z * c * n⁻¹) := by group
      _ = n * h.t * n⁻¹ * (z * n * n⁻¹) := by rw [← hzn]
      _ = n * h.t * n⁻¹ * z := by group
  have : z ∈ (S : Subgroup G) := by
    rw [← h.centralizer_sylow S htS]
    exact hzC
  have h8 : orderOf z ∣ 8 := h.card_sylow S htS ▸ Subgroup.orderOf_dvd_natCard _ this
  rw [hz3] at h8
  omega

end JankoHyp

end CFSG.Walter.J1
