/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/Seven.lean`.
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
public import CFSG.Walter.J1.Coprime
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.HSeven
public import CFSG.Walter.J1.Inv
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

theorem coprime_thirty_of {n : ℕ} (h2 : ¬ 2 ∣ n) (h3 : ¬ 3 ∣ n) (h5 : ¬ 5 ∣ n) :
    Nat.Coprime n 30 := by
  have c2 : Nat.Coprime n 2 := (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd
    Nat.prime_two).mpr h2))
  have c3 : Nat.Coprime n 3 := (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd
    Nat.prime_three).mpr h3))
  have c5 : Nat.Coprime n 5 := (Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd
    (by norm_num)).mpr h5))
  have : (30 : ℕ) = 2 * 3 * 5 := by norm_num
  rw [this]
  exact Nat.Coprime.mul_right (Nat.Coprime.mul_right c2 c3) c5

theorem coprime_of_coprime_thirty {n : ℕ} (hn : Nat.Coprime n 30) : Nat.Coprime n 120 := by
  have : (120 : ℕ) = 30 * 4 := by norm_num
  rw [this]
  refine Nat.Coprime.mul_right hn ?_
  have : (4 : ℕ) = 2 ^ 2 := by norm_num
  rw [this]
  exact Nat.Coprime.pow_right _ (Nat.Coprime.coprime_dvd_right (by norm_num) hn)

include h in
theorem coprime_card_centralizer {x : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30) :
    Nat.Coprime (Nat.card (Subgroup.centralizer ({x} : Set G))) 30 := by
  have key : ∀ p : ℕ, (p = 2 ∨ p = 3 ∨ p = 5) →
      ¬ p ∣ Nat.card (Subgroup.centralizer ({x} : Set G)) := by
    intro p hp hdvd
    have : Fact p.Prime := ⟨by rcases hp with rfl | rfl | rfl <;> norm_num⟩
    obtain ⟨w, hw⟩ := exists_prime_orderOf_dvd_card' p hdvd
    have hw' : orderOf (w : G) = p := by rw [Subgroup.orderOf_coe, hw]
    apply hx1
    exact h.eq_one_of_coprime_of_commute hx (by rw [hw']; rcases hp with rfl | rfl | rfl <;>
      simp) (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp w.2).symm
  exact coprime_thirty_of (key 2 (Or.inl rfl)) (key 3 (Or.inr (Or.inl rfl)))
    (key 5 (Or.inr (Or.inr rfl)))

include h in
theorem inf_centralizer_eq_bot {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) :
    Subgroup.centralizer ({x} : Set G) ⊓ Subgroup.centralizer ({t} : Set G) = ⊥ := by
  rw [eq_bot_iff]
  intro z ⟨hzx, hzt⟩
  rw [Subgroup.mem_bot]
  have hc := coprime_of_coprime_thirty (h.coprime_card_centralizer hx1 hx)
  have h1 : orderOf z ∣ Nat.card (Subgroup.centralizer ({x} : Set G)) := by
    rw [← Subgroup.orderOf_mk z hzx]
    exact orderOf_dvd_natCard _
  have h2 : orderOf z ∣ 120 := by
    rw [← h.card_centralizer_involution ht, ← Subgroup.orderOf_mk z hzt]
    exact orderOf_dvd_natCard _
  exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes hc h1 h2)

include h in
theorem inv_of_mem_centralizer {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) :
    ∀ w ∈ Subgroup.centralizer ({x} : Set G), t * w * t⁻¹ = w⁻¹ := by
  have ht2 := (orderOf_eq_two_iff.mp ht).1
  have htN : t ∈ Subgroup.normalizer ((Subgroup.centralizer ({x} : Set G) : Subgroup G) :
      Set G) := by
    refine mem_normalizer_of_conj_mem fun w hw => ?_
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hw ⊢
    have h1 : t * w * t⁻¹ * (t * x * t⁻¹) = t * x * t⁻¹ * (t * w * t⁻¹) := by
      calc t * w * t⁻¹ * (t * x * t⁻¹) = t * (w * x) * t⁻¹ := by group
        _ = t * (x * w) * t⁻¹ := by rw [hw]
        _ = t * x * t⁻¹ * (t * w * t⁻¹) := by group
    rw [htx] at h1
    calc t * w * t⁻¹ * x = x * (x⁻¹ * (t * w * t⁻¹)) * x := by group
      _ = x * (t * w * t⁻¹ * x⁻¹) * x := by rw [← h1]
      _ = x * (t * w * t⁻¹) := by group
  exact inv_of_inf_centralizer_eq_bot ht2 htN (h.inf_centralizer_eq_bot hx1 hx ht)

include h in
theorem commute_of_mem_centralizer {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) {v w : G}
    (hv : v ∈ Subgroup.centralizer ({x} : Set G)) (hw : w ∈ Subgroup.centralizer ({x} : Set G)) :
    v * w = w * v := by
  have := le_centralizer_of_inv (h.inv_of_mem_centralizer hx1 hx ht htx) hv
  exact (Subgroup.mem_centralizer_iff.mp this w hw).symm

include h in
theorem centralizer_eq_of_mem {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) {z : G}
    (hz : z ∈ Subgroup.centralizer ({x} : Set G)) (hz1 : z ≠ 1) :
    Subgroup.centralizer ({z} : Set G) = Subgroup.centralizer ({x} : Set G) := by
  have hzc : Nat.Coprime (orderOf z) 30 := by
    have h1 : orderOf z ∣ Nat.card (Subgroup.centralizer ({x} : Set G)) := by
      rw [← Subgroup.orderOf_mk z hz]
      exact orderOf_dvd_natCard _
    exact Nat.Coprime.coprime_dvd_left h1 (h.coprime_card_centralizer hx1 hx)
  have htz : t * z * t⁻¹ = z⁻¹ := h.inv_of_mem_centralizer hx1 hx ht htx z hz
  have hxz : x ∈ Subgroup.centralizer ({z} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hz).symm
  apply le_antisymm
  · intro w hw
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact h.commute_of_mem_centralizer hz1 hzc ht htz hw hxz
  · intro w hw
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact h.commute_of_mem_centralizer hx1 hx ht htx hw hz

include h in
theorem inverting_eq {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) :
    {u : G | orderOf u = 2 ∧ u * x * u⁻¹ = x⁻¹} =
      (fun a => a * t) '' (Subgroup.centralizer ({x} : Set G) : Set G) := by
  have ht2 := (orderOf_eq_two_iff.mp ht).1
  ext u
  simp only [Set.mem_ofPred_eq, Set.mem_image, SetLike.mem_coe]
  constructor
  · rintro ⟨hu, hux⟩
    refine ⟨u * t, ?_, by rw [mul_assoc, ht2, mul_one]⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have h1 : u * t * x * (u * t)⁻¹ = x := by
      rw [mul_inv_rev, show u * t * x * (t⁻¹ * u⁻¹) = u * (t * x * t⁻¹) * u⁻¹ by group, htx,
        show u * x⁻¹ * u⁻¹ = (u * x * u⁻¹)⁻¹ by group, hux, inv_inv]
    calc u * t * x = u * t * x * (u * t)⁻¹ * (u * t) := by group
      _ = x * (u * t) := by rw [h1]
  · rintro ⟨a, ha, rfl⟩
    have hta : t * a * t⁻¹ = a⁻¹ := h.inv_of_mem_centralizer hx1 hx ht htx a ha
    refine ⟨orderOf_eq_two_iff.mpr ⟨(mul_mul_self_eq_one_iff ht2).mpr hta, fun h1 => hx1 ?_⟩, ?_⟩
    · have htC : t ∈ Subgroup.centralizer ({x} : Set G) := by
        have : t = a⁻¹ := eq_inv_of_mul_eq_one_right h1
        rw [this]
        exact Subgroup.inv_mem _ ha
      have h2 : t * x * t⁻¹ = x := by
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp htC, mul_inv_cancel_right]
      rw [htx] at h2
      have h3 : x * x = 1 := by
        calc x * x = x * x⁻¹ := by rw [h2]
          _ = 1 := mul_inv_cancel x
      have h4 : orderOf x ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact h3)
      have h5 : orderOf x = 1 := Nat.Coprime.eq_one_of_dvd
        (Nat.Coprime.coprime_dvd_right (by norm_num : 2 ∣ 30) hx) h4
      exact orderOf_eq_one_iff.mp h5
    · rw [mul_inv_rev, show a * t * x * (t⁻¹ * a⁻¹) = a * (t * x * t⁻¹) * a⁻¹ by group, htx]
      have hax : a * x = x * a := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp ha
      calc a * x⁻¹ * a⁻¹ = (a * x * a⁻¹)⁻¹ := by group
        _ = x⁻¹ := by rw [hax, mul_inv_cancel_right]

include h in
theorem ncard_inverting_eq {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) :
    {u : G | orderOf u = 2 ∧ u * x * u⁻¹ = x⁻¹}.ncard =
      Nat.card (Subgroup.centralizer ({x} : Set G)) := by
  rw [h.inverting_eq hx1 hx ht htx, Set.ncard_image_of_injective _ (mul_left_injective t)]
  exact (Nat.card_coe_set_eq _).symm

end JankoHyp

@[reducible, expose] def conjActionElems {G : Type*} [Group G] (K : Subgroup G) (S : Set G)
    (hS : ∀ k ∈ K, ∀ u ∈ S, k * u * k⁻¹ ∈ S) : MulAction K S where
  smul k u := ⟨k * u * (k : G)⁻¹, hS k k.2 u u.2⟩
  one_smul u := Subtype.ext (by
    change ((1 : K) : G) * u * ((1 : K) : G)⁻¹ = u
    simp)
  mul_smul k l u := Subtype.ext (by
    change ((k : G) * l) * u * ((k : G) * l)⁻¹ = k * (l * u * (l : G)⁻¹) * (k : G)⁻¹
    group)

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

include h in
theorem ncard_inverting_commute {x t : G} (hx1 : x ≠ 1) (hx : Nat.Coprime (orderOf x) 30)
    (ht : orderOf t = 2) (htx : t * x * t⁻¹ = x⁻¹) {w : G} (hw : orderOf w = 3)
    (hwx : w * x * w⁻¹ ∈ Subgroup.zpowers x) :
    {u : G | (orderOf u = 2 ∧ u * x * u⁻¹ = x⁻¹) ∧ u * w = w * u}.ncard = 1 := by
  classical
  set S := {u : G | orderOf u = 2 ∧ u * x * u⁻¹ = x⁻¹}
  set W := Subgroup.zpowers w
  have hwN : w ∈ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G) :=
    mem_normalizer_zpowers_iff.mpr hwx
  have hS : ∀ k ∈ W, ∀ u ∈ S, k * u * k⁻¹ ∈ S := by
    intro k hk u ⟨hu, hux⟩
    have hkN : k ∈ Subgroup.normalizer ((Subgroup.zpowers x : Subgroup G) : Set G) :=
      (Subgroup.zpowers_le).mpr hwN hk
    refine ⟨by rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hu], ?_⟩
    have hk' : k⁻¹ * x * k ∈ Subgroup.zpowers x := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hkN) x).mp
        (Subgroup.mem_zpowers x)
      simpa using this
    obtain ⟨j, hj⟩ := hk'
    have hinv : u * (k⁻¹ * x * k) * u⁻¹ = (k⁻¹ * x * k)⁻¹ := by
      rw [← hj]
      change u * x ^ j * u⁻¹ = (x ^ j)⁻¹
      rw [← conj_zpow, hux, inv_zpow]
    calc k * u * k⁻¹ * x * (k * u * k⁻¹)⁻¹ = k * (u * (k⁻¹ * x * k) * u⁻¹) * k⁻¹ := by group
      _ = x⁻¹ := by rw [hinv]; group
  let := conjActionElems W S hS
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hW3 : IsPGroup 3 W := IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hw, pow_one])
  have : Finite S := Set.toFinite _ |>.to_subtype
  have hmod := hW3.card_modEq_card_fixedPoints S
  have hfix : Nat.card (MulAction.fixedPoints W S) =
      {u : G | (orderOf u = 2 ∧ u * x * u⁻¹ = x⁻¹) ∧ u * w = w * u}.ncard := by
    have hset : {u : G | (orderOf u = 2 ∧ u * x * u⁻¹ = x⁻¹) ∧ u * w = w * u} =
        (fun u : S => (u : G)) '' (MulAction.fixedPoints W S) := by
      ext u
      simp only [Set.mem_ofPred_eq, Set.mem_image]
      constructor
      · rintro ⟨hu, huw⟩
        refine ⟨⟨u, hu⟩, ?_, rfl⟩
        rintro ⟨k, j, rfl⟩
        apply Subtype.ext
        change w ^ j * u * (w ^ j)⁻¹ = u
        rw [(Commute.zpow_left (Commute.symm huw) j).eq, mul_inv_cancel_right]
      · rintro ⟨v, hv, rfl⟩
        refine ⟨v.2, ?_⟩
        have := congrArg Subtype.val (hv ⟨w, Subgroup.mem_zpowers w⟩)
        change w * v * w⁻¹ = v at this
        calc (v : G) * w = w * v * w⁻¹ * w := by rw [this]
          _ = w * v := by group
    rw [hset, Set.ncard_image_of_injective _ Subtype.val_injective, Nat.card_coe_set_eq]
  rw [hfix, Nat.card_coe_set_eq, h.ncard_inverting_eq hx1 hx ht htx] at hmod
  have hle : {u : G | (orderOf u = 2 ∧ u * x * u⁻¹ = x⁻¹) ∧ u * w = w * u}.ncard ≤ 1 := by
    rw [Set.ncard_le_one (Set.toFinite _)]
    rintro u ⟨⟨hu, hux⟩, huw⟩ v ⟨⟨hv, hvx⟩, hvw⟩
    by_contra huv
    have hu2 := (orderOf_eq_two_iff.mp hu).1
    have hv2 := (orderOf_eq_two_iff.mp hv).1
    have hz : u * v ∈ Subgroup.centralizer ({x} : Set G) := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have h1 : u * v * x * (u * v)⁻¹ = x := by
        rw [mul_inv_rev, show u * v * x * (v⁻¹ * u⁻¹) = u * (v * x * v⁻¹) * u⁻¹ by group, hvx,
          show u * x⁻¹ * u⁻¹ = (u * x * u⁻¹)⁻¹ by group, hux, inv_inv]
      calc u * v * x = u * v * x * (u * v)⁻¹ * (u * v) := by group
        _ = x * (u * v) := by rw [h1]
    have hz1 : u * v ≠ 1 := by
      intro h1
      apply huv
      have : u = v⁻¹ := eq_inv_of_mul_eq_one_left h1
      rw [this, inv_eq_of_mul_eq_one_right hv2]
    have hwz : w ∈ Subgroup.centralizer ({u * v} : Set G) := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      calc w * (u * v) = u * w * v := by rw [← mul_assoc, ← huw]
        _ = u * v * w := by rw [mul_assoc, ← hvw, ← mul_assoc]
    rw [h.centralizer_eq_of_mem hx1 hx ht htx hz hz1] at hwz
    have h3 : 3 ∣ Nat.card (Subgroup.centralizer ({x} : Set G)) := by
      rw [← hw, ← Subgroup.orderOf_mk w hwz]
      exact orderOf_dvd_natCard _
    have hc := h.coprime_card_centralizer hx1 hx
    have : Nat.gcd (Nat.card (Subgroup.centralizer ({x} : Set G))) 30 ≠ 1 := by
      intro h1
      have := Nat.dvd_gcd h3 (by norm_num : 3 ∣ 30)
      rw [h1] at this
      norm_num at this
    exact this hc
  have h3 : ¬ 3 ∣ Nat.card (Subgroup.centralizer ({x} : Set G)) := by
    intro h3
    have hc := h.coprime_card_centralizer hx1 hx
    have := Nat.dvd_gcd h3 (by norm_num : 3 ∣ 30)
    rw [hc] at this
    norm_num at this
  unfold Nat.ModEq at hmod
  omega

end JankoHyp

end CFSG.Walter.J1
