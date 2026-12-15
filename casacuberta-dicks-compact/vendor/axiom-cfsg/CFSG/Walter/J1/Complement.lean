/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/Complement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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

variable {G : Type*} [Group G] [Finite G]

theorem exists_odd_complement {K T : Subgroup G} (hTK : T ≤ K) (hT2 : IsPGroup 2 T)
    (hmax : ∀ R : Subgroup G, R ≤ K → IsPGroup 2 R → T ≤ R → R = T)
    (hNC : ∀ n ∈ K, n ∈ Subgroup.normalizer (T : Set G) → ∀ x ∈ T, n * x = x * n) :
    ∃ O : Subgroup G, O ≤ K ∧ (O.subgroupOf K).Normal ∧ ¬ 2 ∣ Nat.card O ∧
      Nat.card O * Nat.card T = Nat.card K ∧ ∀ g ∈ K, Odd (orderOf g) → g ∈ O := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set P₀ := T.subgroupOf K
  have eP : P₀ ≃* T := Subgroup.subgroupOfEquivOfLe hTK
  have hP₀ : IsPGroup 2 P₀ := hT2.of_equiv eP.symm
  obtain ⟨Q, hQ⟩ := hP₀.exists_le_sylow
  have hQT : (Q : Subgroup K).map K.subtype = T := by
    apply hmax _ (Subgroup.map_subtype_le _) (Q.isPGroup.map _)
    intro x hx
    exact ⟨⟨x, hTK hx⟩, hQ (by simpa [P₀, Subgroup.mem_subgroupOf] using hx), rfl⟩
  have hQP : (Q : Subgroup K) = P₀ := by
    rw [← Subgroup.comap_map_eq_self_of_injective K.subtype_injective (Q : Subgroup K), hQT]
    rfl
  have hNCQ : Subgroup.normalizer ((Q : Subgroup K) : Set K) ≤
      Subgroup.centralizer ((Q : Subgroup K) : Set K) := by
    intro n hn
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    have hnT : (n : G) ∈ Subgroup.normalizer (T : Set G) := by
      refine mem_normalizer_of_conj_mem fun x hx => ?_
      have hxQ : (⟨x, hTK hx⟩ : K) ∈ (Q : Subgroup K) := by
        rw [hQP]
        simpa [P₀, Subgroup.mem_subgroupOf] using hx
      have := (Subgroup.mem_normalizer_iff.mp hn _).mp hxQ
      rw [hQP] at this
      simpa [P₀, Subgroup.mem_subgroupOf] using this
    have hyT : (y : G) ∈ T := by
      rw [hQP] at hy
      simpa [P₀, Subgroup.mem_subgroupOf] using hy
    exact Subtype.ext (hNC n n.2 hnT y hyT).symm
  set φ := MonoidHom.transferSylow Q hNCQ
  have hcomp : Subgroup.IsComplement' φ.ker (Q : Subgroup K) :=
    MonoidHom.ker_transferSylow_isComplement' Q hNCQ
  refine ⟨φ.ker.map K.subtype, Subgroup.map_subtype_le _, ?_, ?_, ?_, ?_⟩
  · rw [Subgroup.subgroupOf, Subgroup.comap_map_eq_self_of_injective K.subtype_injective]
    exact MonoidHom.normal_ker φ
  · rw [Subgroup.card_map_of_injective K.subtype_injective]
    exact MonoidHom.not_dvd_card_ker_transferSylow Q hNCQ
  · have hQcard : Nat.card (Q : Subgroup K) = Nat.card T := by
      rw [show Nat.card (Q : Subgroup K) = Nat.card P₀ from
        congrArg (fun H : Subgroup K => Nat.card H) hQP]
      exact Nat.card_congr eP.toEquiv
    rw [Subgroup.card_map_of_injective K.subtype_injective, ← hcomp.card_mul_card, hQcard]
  · intro g hg hodd
    refine ⟨⟨g, hg⟩, ?_, rfl⟩
    rw [SetLike.mem_coe, MonoidHom.mem_ker]
    have h1 : orderOf (φ ⟨g, hg⟩) ∣ orderOf g := by
      apply orderOf_dvd_of_pow_eq_one
      rw [← map_pow]
      have : (⟨g, hg⟩ : K) ^ orderOf g = 1 := Subtype.ext (by simp [pow_orderOf_eq_one])
      rw [this, map_one]
    obtain ⟨k, hk⟩ := Q.isPGroup (φ ⟨g, hg⟩)
    have h2 : orderOf (φ ⟨g, hg⟩) ∣ 2 ^ k := orderOf_dvd_of_pow_eq_one hk
    have hcop : Nat.Coprime (orderOf g) (2 ^ k) :=
      Nat.Coprime.pow_right k (Nat.coprime_two_right.mpr hodd)
    exact orderOf_eq_one_iff.mp (Nat.Coprime.eq_one_of_dvd
      (Nat.Coprime.coprime_dvd_left h1 hcop) h2)

omit [Finite G] in
theorem mem_kleinFour_iff {a b : G} (ha : a * a = 1) (hb : b * b = 1) (hc : Commute a b)
    {x : G} :
    x ∈ GorensteinWalter.kleinFourOfCommutingInvolutions a b ha hb hc ↔
      x = a * b ∨ x = a ∨ x = b ∨ x = 1 := by
  change x ∈ ({a * b, a, b, 1} : Set G) ↔ _
  simp

omit [Finite G] in
theorem commute_of_odd_of_normalizer {a b n : G} (ha : a * a = 1)
    (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : a ≠ b) {m : ℕ} (hm : Odd m)
    (hnm : n ^ m = 1)
    (hT : ∀ x, x = a ∨ x = b → n * x * n⁻¹ = a * b ∨ n * x * n⁻¹ = a ∨ n * x * n⁻¹ = b)
    (P : G → Prop) (hPa : P a) (hPab : ¬ P (a * b)) (hP : ∀ z, P z → P (n * z * n⁻¹)) :
    n * a = a * n ∧ n * b = b * n := by
  have hinj : ∀ x y : G, n * x * n⁻¹ = n * y * n⁻¹ → x = y := fun x y hxy => by
    simpa using hxy
  have hab1 : a * b ≠ a := fun h1 => hb1 (by simpa using h1)
  have hab2 : a * b ≠ b := fun h1 => ha1 (by simpa using h1)
  have hpow : ∀ x : G, n * (n * x * n⁻¹) * n⁻¹ = x → ∀ k : ℕ,
      n ^ (2 * k) * x * (n ^ (2 * k))⁻¹ = x := by
    intro x hx k
    induction k with
    | zero => simp
    | succ k ih =>
      rw [show 2 * (k + 1) = 2 * k + 2 by ring, pow_add, pow_two]
      calc n ^ (2 * k) * (n * n) * x * (n ^ (2 * k) * (n * n))⁻¹ =
          n ^ (2 * k) * (n * (n * x * n⁻¹) * n⁻¹) * (n ^ (2 * k))⁻¹ := by group
        _ = x := by rw [hx, ih]
  obtain ⟨k, hk⟩ := hm
  have hodd : ∀ x : G, n * (n * x * n⁻¹) * n⁻¹ = x → n * x * n⁻¹ = x := by
    intro x hx
    have := hpow x hx k
    calc n * x * n⁻¹ = n * (n ^ (2 * k) * x * (n ^ (2 * k))⁻¹) * n⁻¹ := by rw [this]
      _ = n ^ m * x * (n ^ m)⁻¹ := by rw [hk, pow_succ']; group
      _ = x := by rw [hnm]; group
  have hconj_mul : n * (a * b) * n⁻¹ = (n * a * n⁻¹) * (n * b * n⁻¹) := by group
  have hPna := hP a hPa
  rcases hT a (Or.inl rfl) with h1 | h1 | h1
  · exact absurd (h1 ▸ hPna) hPab
  ·
    rcases hT b (Or.inr rfl) with h2 | h2 | h2
    ·
      exfalso
      have h3 : n * (a * b) * n⁻¹ = b := by
        rw [hconj_mul, h1, h2, ← mul_assoc, ha, one_mul]
      have := hodd b (by rw [h2, h3])
      rw [this] at h2
      exact hab2 h2.symm
    · exact absurd (hinj _ _ (h1.trans h2.symm)) hab
    · refine ⟨?_, ?_⟩
      · calc n * a = (n * a * n⁻¹) * n := by group
          _ = a * n := by rw [h1]
      · calc n * b = (n * b * n⁻¹) * n := by group
          _ = b * n := by rw [h2]
  ·
    exfalso
    have hPb : P b := h1 ▸ hPna
    rcases hT b (Or.inr rfl) with h2 | h2 | h2
    · exact hPab (h2 ▸ hP b hPb)
    · have := hodd a (by rw [h1, h2])
      exact hab (this.symm.trans h1)
    · exact hab (hinj _ _ (h1.trans h2.symm))

theorem exists_odd_complement_four {K : Subgroup G} {a b : G} (ha : a * a = 1) (hb : b * b = 1)
    (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : a ≠ b) (hc : a * b = b * a) (haK : a ∈ K) (hbK : b ∈ K)
    (hmax : ∀ R : Subgroup G, R ≤ K → IsPGroup 2 R →
      GorensteinWalter.kleinFourOfCommutingInvolutions a b ha hb hc ≤ R →
      R = GorensteinWalter.kleinFourOfCommutingInvolutions a b ha hb hc)
    (P : G → Prop) (hPa : P a) (hPab : ¬ P (a * b)) (hP : ∀ n ∈ K, ∀ z, P z → P (n * z * n⁻¹)) :
    ∃ O : Subgroup G, O ≤ K ∧ (O.subgroupOf K).Normal ∧ ¬ 2 ∣ Nat.card O ∧
      Nat.card O * 4 = Nat.card K ∧ ∀ g ∈ K, Odd (orderOf g) → g ∈ O := by
  classical
  have hcomm : Commute a b := hc
  set T := GorensteinWalter.kleinFourOfCommutingInvolutions a b ha hb hc
  have hT4 : IsKleinFour T := GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions
    a b ha hb ha1 hb1 hab _
  have hmemT : ∀ x, x ∈ T ↔ x = a * b ∨ x = a ∨ x = b ∨ x = 1 := fun x => by
    change x ∈ ({a * b, a, b, 1} : Set G) ↔ _
    simp
  have hTK : T ≤ K := by
    intro x hx
    rcases (hmemT x).mp hx with rfl | rfl | rfl | rfl
    · exact K.mul_mem haK hbK
    · exact haK
    · exact hbK
    · exact K.one_mem
  have hT2 : IsPGroup 2 T := IsPGroup.of_card (n := 2) (by rw [hT4.card_four]; norm_num)
  obtain ⟨O, hOK, hON, hO2, hOcard, hOodd⟩ := exists_odd_complement hTK hT2 hmax (by
    intro n hnK hnT x hx
    have hn0 : orderOf n ≠ 0 := (orderOf_pos n).ne'
    obtain ⟨e, m, hm, hnm⟩ := Nat.exists_eq_two_pow_mul_odd hn0
    have hTconj : ∀ y : G, y ∈ Subgroup.normalizer (T : Set G) → ∀ x, x = a ∨ x = b →
        y * x * y⁻¹ = a * b ∨ y * x * y⁻¹ = a ∨ y * x * y⁻¹ = b := by
      intro y hy x hx
      have hxT : x ∈ T := by
        rcases hx with rfl | rfl
        · exact (hmemT _).mpr (Or.inr (Or.inl rfl))
        · exact (hmemT _).mpr (Or.inr (Or.inr (Or.inl rfl)))
      have hx1 : x ≠ 1 := by rcases hx with rfl | rfl <;> assumption
      rcases (hmemT _).mp ((Subgroup.mem_normalizer_iff.mp hy x).mp hxT) with h1 | h1 | h1 | h1
      · exact Or.inl h1
      · exact Or.inr (Or.inl h1)
      · exact Or.inr (Or.inr h1)
      · exfalso
        apply hx1
        have := congrArg (fun z => y⁻¹ * z * y) h1
        simpa [mul_assoc] using this
    set n' := n ^ 2 ^ e
    have hn'm : n' ^ m = 1 := by
      rw [← pow_mul, ← hnm, pow_orderOf_eq_one]
    have hn'K : n' ∈ K := K.pow_mem hnK _
    have hn'T : n' ∈ Subgroup.normalizer (T : Set G) := Subgroup.pow_mem _ hnT _
    obtain ⟨h1, h2⟩ := commute_of_odd_of_normalizer ha ha1 hb1 hab hm hn'm
      (hTconj n' hn'T) P hPa hPab (fun z hz => hP n' hn'K z hz)
    set n₂ := n ^ m
    have hn₂ : n₂ ^ 2 ^ e = 1 := by
      rw [← pow_mul, mul_comm, ← hnm, pow_orderOf_eq_one]
    have hn₂T : n₂ ∈ T := by
      have hZ : IsPGroup 2 (Subgroup.zpowers n₂) := by
        have hdvd : orderOf n₂ ∣ 2 ^ e := orderOf_dvd_of_pow_eq_one hn₂
        obtain ⟨j, -, hj⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hdvd
        exact IsPGroup.of_card (n := j) (by rw [Nat.card_zpowers, hj])
      have hR := IsPGroup.to_sup_of_normal_left' hT2 hZ (by
        rw [Subgroup.zpowers_le]
        exact Subgroup.pow_mem _ hnT _)
      have hRK : T ⊔ Subgroup.zpowers n₂ ≤ K :=
        sup_le hTK ((Subgroup.zpowers_le).mpr (K.pow_mem hnK _))
      have := hmax _ hRK hR le_sup_left
      rw [← this]
      exact Subgroup.mem_sup_right (Subgroup.mem_zpowers _)
    have hn₂c : ∀ y ∈ T, n₂ * y = y * n₂ := fun y hy =>
      congrArg Subtype.val (hT4.isMulCommutative.is_comm.comm ⟨n₂, hn₂T⟩ ⟨y, hy⟩)
    have hcop : Nat.Coprime m (2 ^ e) := Nat.Coprime.pow_right e (Nat.coprime_two_right.mpr hm)
    have hbez : (1 : ℤ) = m * m.gcdA (2 ^ e) + 2 ^ e * m.gcdB (2 ^ e) := by
      have := Nat.gcd_eq_gcd_ab m (2 ^ e)
      rw [hcop.gcd_eq_one] at this
      exact_mod_cast this
    have hn : n = n₂ ^ m.gcdA (2 ^ e) * n' ^ m.gcdB (2 ^ e) := by
      calc n = n ^ (1 : ℤ) := (zpow_one n).symm
        _ = n ^ ((m : ℤ) * m.gcdA (2 ^ e) + (2 ^ e : ℕ) * m.gcdB (2 ^ e)) := by
          rw [hbez]; push_cast; ring_nf
        _ = n₂ ^ m.gcdA (2 ^ e) * n' ^ m.gcdB (2 ^ e) := by
          rw [zpow_add, zpow_mul, zpow_mul, zpow_natCast, zpow_natCast]
    have hca : n' * a = a * n' := h1
    have hcb : n' * b = b * n' := h2
    have hn'x : n' * x = x * n' := by
      rcases (hmemT x).mp hx with rfl | rfl | rfl | rfl
      · rw [← mul_assoc, hca, mul_assoc, hcb, mul_assoc]
      · exact hca
      · exact hcb
      · simp
    have hn₂x := hn₂c x hx
    rw [hn]
    have e1 : Commute (n₂ ^ m.gcdA (2 ^ e)) x := (Commute.zpow_left hn₂x _)
    have e2 : Commute (n' ^ m.gcdB (2 ^ e)) x := (Commute.zpow_left hn'x _)
    exact (e1.mul_left e2).eq)
  exact ⟨O, hOK, hON, hO2, by rw [← hOcard, hT4.card_four], hOodd⟩

end CFSG.Walter.J1
