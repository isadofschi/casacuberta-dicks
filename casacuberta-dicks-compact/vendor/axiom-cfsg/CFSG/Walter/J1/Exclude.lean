/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/Exclude.lean`.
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
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Classify
public import CFSG.Walter.J1.Complement
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.Good
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.Nu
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

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

include h in
theorem oddPart_classify_of_centralizer {X : Subgroup G} {p : ℕ} (hp : p = 3 ∨ p = 5)
    (hXp : Nat.card X = p) {x : G} (hx : orderOf x = 2)
    (hXx : X ≤ Subgroup.centralizer ({x} : Set G)) :
    ∃ τ : G, ∃ A : Subgroup G, IsFour x τ ∧ (∀ u ∈ X, τ * u * τ⁻¹ = u⁻¹) ∧
      IsMaxInv x τ A ∧ A ≤ Subgroup.centralizer (X : Set G) ∧ X ≤ A ∧
      A ⊓ Subgroup.centralizer ({x} : Set G) = X ∧
      Nat.card A * 2 = Nat.card (Subgroup.centralizer (X : Set G)) ∧
      (∀ y ∈ Subgroup.centralizer (X : Set G), Odd (orderOf y) → y ∈ A) ∧
      (∀ y ∈ A, ∀ z ∈ A, y * z = z * y) ∧
      (Nat.card A = 3 ∨ Nat.card A = 5 ∨ Nat.card A = 15 ∨ Nat.card A = 27 ∨
        Nat.card A = 125) := by
  obtain ⟨g, hg⟩ := h.exists_conj_t_eq hx
  have hXF : X ≤ (h.conj g).F := (h.conj g).le_F_of_odd (by rw [hg]; exact hXx)
    (hXp ▸ odd_of_three_or_five hp)
  obtain ⟨τ, -, A, hT, hτX, hM, h1, h2, h3, h4, h5, h6, h7⟩ :=
    (h.conj g).oddPart_classify hXF hp hXp
  rw [hg] at hT hM h3
  exact ⟨τ, A, hT, hτX, hM, h1, h2, h3, h4, h5, h6, h7⟩

omit [Finite G] in
theorem commute_of_mem_of_conj_mem {a b x : G} (hT : IsFour a b) {A : Subgroup G}
    (hA : IsInv a b A) (hxA : x ∈ A) (hxa : x * a * x⁻¹ = a ∨ x * a * x⁻¹ = b ∨
      x * a * x⁻¹ = a * b) : x * a * x⁻¹ = a := by
  have hcomm : x * a * x⁻¹ * a⁻¹ ∈ A := by
    have : a * x⁻¹ * a⁻¹ ∈ A := (Subgroup.mem_normalizer_iff.mp hA.2.1 _).mp (A.inv_mem hxA)
    rw [show x * a * x⁻¹ * a⁻¹ = x * (a * x⁻¹ * a⁻¹) by group]
    exact A.mul_mem hxA this
  have hodd : Odd (orderOf (x * a * x⁻¹ * a⁻¹)) :=
    Odd.of_dvd_nat hA.1 (Subgroup.orderOf_dvd_natCard A hcomm)
  have hainv : a⁻¹ = a := inv_eq_of_mul_eq_one_right hT.mul_self_a
  rcases hxa with h1 | h1 | h1
  · exact h1
  · exfalso
    rw [h1, hainv] at hodd
    rw [show b * a = a * b from hT.2.2.2.symm, hT.orderOf_mul] at hodd
    exact absurd hodd (by decide)
  · exfalso
    rw [h1, hainv, hT.mul_mul_a, hT.2.1] at hodd
    exact absurd hodd (by decide)

include h in
theorem card_oddPart_ne_125 {a b : G} (hT : IsFour a b) {A : Subgroup G} (hM : IsMaxInv a b A)
    (habel : ∀ y ∈ A, ∀ z ∈ A, y * z = z * y) (hA : Nat.card A = 125)
    (ha : Nat.card (A ⊓ Subgroup.centralizer ({a} : Set G) : Subgroup G) = 5) : False := by
  have hpp : (5 : ℕ).Prime := by norm_num
  have : Fact (Nat.Prime 5) := ⟨hpp⟩
  have hcard := h.card_eq_mul hT hM.1
  have hb' := h.card_inf_centralizer hT.2.1 hM.1.1
  have hab' := h.card_inf_centralizer hT.orderOf_mul hM.1.1
  rw [hA, ha] at hcard
  have hb : Nat.card (A ⊓ Subgroup.centralizer ({b} : Set G) : Subgroup G) = 5 := by
    rcases hb' with h1 | h1 | h1 <;> rcases hab' with h2 | h2 | h2 <;> rw [h1, h2] at hcard <;>
      first | (exfalso; omega) | exact h1
  have hab : Nat.card (A ⊓ Subgroup.centralizer ({a * b} : Set G) : Subgroup G) = 5 := by
    rw [hb] at hcard
    omega
  have hAp : IsPGroup 5 A := IsPGroup.of_card (n := 3) (by rw [hA]; norm_num)
  obtain ⟨ν, hνA, hν3, hcyc⟩ := h.exists_nu hT hM (Or.inr rfl) hAp habel ha hb
  obtain ⟨b', hT', hM', hb'5, hab'5, h1, h2⟩ : ∃ b' : G, IsFour a b' ∧ IsMaxInv a b' A ∧
      Nat.card (A ⊓ Subgroup.centralizer ({b'} : Set G) : Subgroup G) = 5 ∧
      Nat.card (A ⊓ Subgroup.centralizer ({a * b'} : Set G) : Subgroup G) = 5 ∧
      ν * a * ν⁻¹ = b' ∧ ν * b' * ν⁻¹ = a * b' := by
    rcases hcyc with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact ⟨b, hT, hM, hb, hab, h1, h2⟩
    · refine ⟨a * b, hT.mul_right, hM.mul_right hT, hab, by rw [hT.a_mul_mul]; exact hb, h1, ?_⟩
      rw [hT.a_mul_mul, show ν * (a * b) * ν⁻¹ = (ν * a * ν⁻¹) * (ν * b * ν⁻¹) by group, h1, h2,
        hT.mul_mul_a]
  clear hcyc hb hab hT hM
  obtain ⟨y, hy, hy1⟩ := exists_ne_one_of_card ha hpp.one_lt
  set y₁ := ν * y * ν⁻¹
  set y₂ := ν * y₁ * ν⁻¹
  have hνinv : ∀ z ∈ A, ν * z * ν⁻¹ ∈ A := fun z hz =>
    (Subgroup.mem_normalizer_iff.mp hνA z).mp hz
  have hy₁ : y₁ ∈ A ⊓ Subgroup.centralizer ({b'} : Set G) := by
    refine ⟨hνinv y hy.1, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
    have hya : y * a = a * y := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2
    rw [← h1]
    calc ν * y * ν⁻¹ * (ν * a * ν⁻¹) = ν * (y * a) * ν⁻¹ := by group
      _ = ν * (a * y) * ν⁻¹ := by rw [hya]
      _ = ν * a * ν⁻¹ * (ν * y * ν⁻¹) := by group
  have hy₂ : y₂ ∈ A ⊓ Subgroup.centralizer ({a * b'} : Set G) := by
    refine ⟨hνinv y₁ hy₁.1, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
    have hyb : y₁ * b' = b' * y₁ := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy₁.2
    rw [← h2]
    calc ν * y₁ * ν⁻¹ * (ν * b' * ν⁻¹) = ν * (y₁ * b') * ν⁻¹ := by group
      _ = ν * (b' * y₁) * ν⁻¹ := by rw [hyb]
      _ = ν * b' * ν⁻¹ * (ν * y₁ * ν⁻¹) := by group
  have hν3' : ν ^ 3 = 1 := by rw [← hν3, pow_orderOf_eq_one]
  have hy₃ : ν * y₂ * ν⁻¹ = y := by
    calc ν * y₂ * ν⁻¹ = ν ^ 3 * y * (ν ^ 3)⁻¹ := by simp only [y₂, y₁]; rw [pow_three]; group
      _ = y := by rw [hν3']; group
  set w := y * y₁ * y₂
  have hwA : w ∈ A := A.mul_mem (A.mul_mem hy.1 hy₁.1) hy₂.1
  have hwν : w * ν = ν * w := by
    have : ν * w * ν⁻¹ = w := by
      calc ν * w * ν⁻¹ = (ν * y * ν⁻¹) * (ν * y₁ * ν⁻¹) * (ν * y₂ * ν⁻¹) := by
            simp only [w]; group
        _ = y₁ * y₂ * y := by rw [hy₃]
        _ = w := by
          simp only [w]
          rw [habel _ (A.mul_mem hy₁.1 hy₂.1) _ hy.1, ← mul_assoc]
    calc w * ν = (ν * w * ν⁻¹)⁻¹⁻¹ * ν := by rw [this, inv_inv]
      _ = ν * w := by group
  have hw1 : w ≠ 1 := by
    intro hw
    have hfour := h.inf_centralizer_four_eq_bot hT' hM'.1.1
    have hainv : ∀ X : Subgroup G, X ≤ A → X ⊓ Subgroup.centralizer ({a} : Set G) = ⊥ →
        a ∈ Subgroup.normalizer (X : Set G) → ∀ z ∈ X, a * z * a⁻¹ = z⁻¹ :=
      fun X _ hXa haX => inv_of_inf_centralizer_eq_bot hT'.mul_self_a haX hXa
    have hab1 : a * y₁ * a⁻¹ = y₁⁻¹ := by
      refine hainv _ inf_le_left ?_ (mem_normalizer_inf_centralizer hM'.1.2.1 hT'.2.2.2.symm) y₁
        hy₁
      rw [inf_assoc, inf_comm (Subgroup.centralizer _), ← inf_assoc]
      exact hfour
    have hab2 : a * y₂ * a⁻¹ = y₂⁻¹ := by
      refine hainv _ inf_le_left ?_ (mem_normalizer_inf_centralizer hM'.1.2.1 ?_) y₂ hy₂
      · rw [eq_bot_iff]
        intro z hz
        have hza : z * a = a * z := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hz.2
        have hzab : z * (a * b') = (a * b') * z :=
          CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hz.1.2
        have hzb : z * b' = b' * z := by
          calc z * b' = z * (a * (a * b')) := by rw [hT'.a_mul_mul]
            _ = a * (z * (a * b')) := by rw [← mul_assoc, hza, mul_assoc]
            _ = a * (a * b' * z) := by rw [hzab]
            _ = b' * z := by rw [← mul_assoc, ← mul_assoc, hT'.mul_self_a, one_mul]
        have : z ∈ A ⊓ Subgroup.centralizer ({a} : Set G) ⊓
            Subgroup.centralizer ({b'} : Set G) :=
          ⟨⟨hz.1.1, hz.2⟩, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hzb⟩
        rwa [hfour] at this
      · rw [hT'.mul_mul_a, hT'.a_mul_mul]
    have hay : a * y * a⁻¹ = y := by
      rw [← (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy.2), mul_inv_cancel_right]
    have hwy : y = (y₁ * y₂)⁻¹ := by
      rw [eq_inv_iff_mul_eq_one, ← mul_assoc]
      exact hw
    have hy2 : y * y = 1 := by
      have e1 : a * y * a⁻¹ = (a * y₁ * a⁻¹ * (a * y₂ * a⁻¹))⁻¹ := by
        rw [hwy]; group
      rw [hab1, hab2, hay] at e1
      have e2 : (y₁⁻¹ * y₂⁻¹)⁻¹ = y₁ * y₂ := by
        rw [mul_inv_rev, inv_inv, inv_inv, habel _ hy₂.1 _ hy₁.1]
      rw [e2] at e1
      calc y * y = (y₁ * y₂)⁻¹ * (y₁ * y₂) := by rw [← hwy, ← e1]
        _ = 1 := inv_mul_cancel _
    exact hy1 (eq_one_of_mul_self_of_odd (odd_orderOf_of_mem (by rw [ha]; decide) hy) hy2)
  have hνT : ν ∈ Subgroup.normalizer ((GorensteinWalter.kleinFourOfCommutingInvolutions a b'
      hT'.mul_self_a hT'.mul_self_b hT'.2.2.2 : Subgroup G) : Set G) := by
    refine mem_normalizer_of_conj_mem fun z hz => ?_
    have hab3 : ν * (a * b') * ν⁻¹ = a := by
      rw [show ν * (a * b') * ν⁻¹ = (ν * a * ν⁻¹) * (ν * b' * ν⁻¹) by group, h1, h2,
        hT'.b_mul_mul]
    rw [mem_kleinFour_iff hT'.mul_self_a hT'.mul_self_b hT'.2.2.2] at hz ⊢
    rcases hz with rfl | rfl | rfl | rfl
    · exact Or.inr (Or.inl hab3)
    · exact Or.inr (Or.inr (Or.inl h1))
    · exact Or.inl h2
    · simp
  obtain ⟨s, hs, -, -, hsν⟩ := h.exists_involution_commute hT' hν3 hνT
  have hνs : Subgroup.zpowers ν ≤ Subgroup.centralizer ({s} : Set G) := by
    rw [Subgroup.zpowers_le, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact hsν.symm
  obtain ⟨σ, B, hTB, -, hMB, hBC, hXB, hBs, -, hBodd, hBab, hBcard⟩ :=
    h.oddPart_classify_of_centralizer (Or.inl rfl) (by rw [Nat.card_zpowers, hν3]) hs hνs
  have hwC : w ∈ Subgroup.centralizer ((Subgroup.zpowers ν : Subgroup G) : Set G) := by
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨k, rfl⟩
    exact (Commute.zpow_left (hwν.symm) k).eq
  have hwodd : Odd (orderOf w) := odd_orderOf_of_mem (by rw [hA]; decide) hwA
  have hwB : w ∈ B := hBodd w hwC hwodd
  have hνB : ν ∈ B := hXB (Subgroup.mem_zpowers ν)
  have hw5 : orderOf w = 5 := by
    have h1 : orderOf w ∣ 125 := hA ▸ Subgroup.orderOf_dvd_natCard A hwA
    obtain ⟨k, hk3, hk⟩ := (Nat.dvd_prime_pow hpp).mp (show orderOf w ∣ 5 ^ 3 by simpa using h1)
    have h2 : orderOf w ∣ Nat.card B := Subgroup.orderOf_dvd_natCard B hwB
    have h3 : 3 ∣ Nat.card B := hν3 ▸ Subgroup.orderOf_dvd_natCard B hνB
    have hwne : orderOf w ≠ 1 := fun h0 => hw1 (orderOf_eq_one_iff.mp h0)
    interval_cases k
    · simp at hk; exact absurd hk hw1
    · simpa using hk
    · rw [hk] at h2
      rcases hBcard with h0 | h0 | h0 | h0 | h0 <;> rw [h0] at h2 h3 <;> omega
    · rw [hk] at h2
      rcases hBcard with h0 | h0 | h0 | h0 | h0 <;> rw [h0] at h2 h3 <;> omega
  have hB15 : Nat.card B = 15 := by
    have h2 : 5 ∣ Nat.card B := hw5 ▸ Subgroup.orderOf_dvd_natCard B hwB
    have h3 : 3 ∣ Nat.card B := hν3 ▸ Subgroup.orderOf_dvd_natCard B hνB
    rcases hBcard with h0 | h0 | h0 | h0 | h0 <;> rw [h0] at h2 h3 ⊢ <;> omega
  set W := Subgroup.zpowers w
  have hW5 : Nat.card W = 5 := by rw [Nat.card_zpowers, hw5]
  have hBcard' := h.card_eq_mul hTB hMB.1
  rw [hBs, Nat.card_zpowers, hν3, hB15] at hBcard'
  have hWx : ∃ x : G, orderOf x = 2 ∧ W ≤ Subgroup.centralizer ({x} : Set G) := by
    have hσ := h.card_inf_centralizer hTB.2.1 hMB.1.1
    have hsσ := h.card_inf_centralizer hTB.orderOf_mul hMB.1.1
    have hgood : ∀ x : G, orderOf x = 2 →
        Nat.card (B ⊓ Subgroup.centralizer ({x} : Set G) : Subgroup G) = 5 →
        W ≤ Subgroup.centralizer ({x} : Set G) := by
      intro x _ hx5
      set Bx := B ⊓ Subgroup.centralizer ({x} : Set G)
      have hWN : W ≤ Subgroup.normalizer (Bx : Set G) := by
        rw [Subgroup.zpowers_le]
        refine mem_normalizer_of_conj_mem fun z hz => ?_
        rw [hBab w hwB z hz.1, mul_inv_cancel_right]
        exact hz
      have hWB : W ⊔ Bx ≤ B := sup_le ((Subgroup.zpowers_le).mpr hwB) inf_le_left
      by_cases hdisj : Disjoint Bx W
      · exfalso
        have := Subgroup.card_dvd_of_le hWB
        rw [sup_comm, GorensteinWalter.card_sup_eq_mul_of_disjoint_of_le_normalizer Bx W hWN
          hdisj, hx5, hW5, hB15] at this
        norm_num at this
      · rw [Subgroup.disjoint_def] at hdisj
        push Not at hdisj
        obtain ⟨z, hzx, hzW, hz1⟩ := hdisj
        have hWeq := eq_zpowers_of_card_prime hpp hW5 hzW hz1
        rw [hWeq, Subgroup.zpowers_le]
        exact hzx.2
    rcases hσ with h1 | h1 | h1 <;> rcases hsσ with h2 | h2 | h2 <;> rw [h1, h2] at hBcard' <;>
      norm_num at hBcard'
    · exact ⟨_, hTB.orderOf_mul, hgood _ hTB.orderOf_mul h2⟩
    · exact ⟨σ, hTB.2.1, hgood σ hTB.2.1 h1⟩
  obtain ⟨x, hx, hWx⟩ := hWx
  obtain ⟨-, AW, -, -, -, -, hWAW, -, -, hAWodd, -, hAWcard⟩ :=
    h.oddPart_classify_of_centralizer (Or.inr rfl) hW5 hx hWx
  have hAC : A ≤ Subgroup.centralizer (W : Set G) := by
    intro z hz
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨k, rfl⟩
    exact (Commute.zpow_left (habel w hwA z hz) k).eq
  have hAAW : A ≤ AW := fun z hz => hAWodd z (hAC hz) (odd_orderOf_of_mem (by rw [hA]; decide) hz)
  have hAWeq : AW = A := by
    refine (Subgroup.eq_of_le_of_card_ge hAAW ?_).symm
    have := Subgroup.card_dvd_of_le hAAW
    rw [hA] at this ⊢
    rcases hAWcard with h0 | h0 | h0 | h0 | h0 <;> rw [h0] at this ⊢ <;> omega
  have hνC : ν ∈ Subgroup.centralizer (W : Set G) := by
    rw [Subgroup.mem_centralizer_iff]
    rintro _ ⟨k, rfl⟩
    exact (Commute.zpow_left hwν k).eq
  have hνA' : ν ∈ A := hAWeq ▸ hAWodd ν hνC (by rw [hν3]; decide)
  have := commute_of_mem_of_conj_mem hT' hM'.1 hνA' (Or.inr (Or.inl h1))
  exact hT'.2.2.1 (this.symm.trans h1)

end JankoHyp

end CFSG.Walter.J1
