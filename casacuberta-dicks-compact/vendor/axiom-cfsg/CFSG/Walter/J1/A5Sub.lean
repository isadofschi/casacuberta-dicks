/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/A5Sub.lean`.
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
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int

public section

namespace CFSG.Walter.J1

namespace A5Sub

variable {G : Type*} [Group G] {F : Subgroup G} (e : F ≃* alternatingGroup (Fin 5))
include e

@[expose] noncomputable def ι : alternatingGroup (Fin 5) →* G :=
  F.subtype.comp e.symm.toMonoidHom

theorem ι_injective : Function.Injective (ι e) :=
  F.subtype_injective.comp e.symm.injective

theorem ι_apply {x : G} (hx : x ∈ F) : ι e (e ⟨x, hx⟩) = x := by
  simp [ι]

theorem ι_mem (a : alternatingGroup (Fin 5)) : ι e a ∈ F := (e.symm a).2

theorem ι_eq_iff {a b : alternatingGroup (Fin 5)} : ι e a = ι e b ↔ a = b :=
  (ι_injective e).eq_iff

theorem exists_ι {x : G} (hx : x ∈ F) : ∃ a, ι e a = x := ⟨_, ι_apply e hx⟩

theorem ι_eq_one_iff {a : alternatingGroup (Fin 5)} : ι e a = 1 ↔ a = 1 := by
  rw [← map_one (ι e), ι_eq_iff]

theorem card_eq : Nat.card F = 60 := by
  rw [Nat.card_congr e.toEquiv, nat_card_alternatingGroup, Nat.card_eq_fintype_card,
    Fintype.card_fin]
  rfl

theorem pow_eq_one {x : G} (hx : x ∈ F) : x ^ 2 = 1 ∨ x ^ 3 = 1 ∨ x ^ 5 = 1 := by
  obtain ⟨a, rfl⟩ := exists_ι e hx
  simp only [← map_pow, ι_eq_one_iff]
  exact A5.pow_eq_one a

theorem mem_zpowers_of_commute_three {x y : G} (hx : x ∈ F) (hy : y ∈ F) (hx3 : x ^ 3 = 1)
    (hx1 : x ≠ 1) (hxy : x * y = y * x) : y ∈ Subgroup.zpowers x := by
  obtain ⟨a, rfl⟩ := exists_ι e hx
  obtain ⟨b, rfl⟩ := exists_ι e hy
  rw [← map_pow, ι_eq_one_iff] at hx3
  rw [Ne, ι_eq_one_iff] at hx1
  rw [← map_mul, ← map_mul, ι_eq_iff] at hxy
  rcases A5.centralizer_three a b ⟨hx3, hx1, hxy⟩ with h | h | h <;> subst h
  · simp
  · exact Subgroup.mem_zpowers _
  · rw [map_pow]
    exact Subgroup.npow_mem_zpowers _ 2

theorem mem_zpowers_of_commute_five {x y : G} (hx : x ∈ F) (hy : y ∈ F) (hx5 : x ^ 5 = 1)
    (hx1 : x ≠ 1) (hxy : x * y = y * x) : y ∈ Subgroup.zpowers x := by
  obtain ⟨a, rfl⟩ := exists_ι e hx
  obtain ⟨b, rfl⟩ := exists_ι e hy
  rw [← map_pow, ι_eq_one_iff] at hx5
  rw [Ne, ι_eq_one_iff] at hx1
  rw [← map_mul, ← map_mul, ι_eq_iff] at hxy
  rcases A5.centralizer_five a b ⟨hx5, hx1, hxy⟩ with h | h | h | h | h <;> subst h
  · simp
  · exact Subgroup.mem_zpowers _
  all_goals rw [map_pow]; exact Subgroup.npow_mem_zpowers _ _

theorem sq_eq_one_of_commute {x y : G} (hx : x ∈ F) (hy : y ∈ F) (hx2 : x ^ 2 = 1)
    (hx1 : x ≠ 1) (hxy : x * y = y * x) : y ^ 2 = 1 := by
  obtain ⟨a, rfl⟩ := exists_ι e hx
  obtain ⟨b, rfl⟩ := exists_ι e hy
  rw [← map_pow, ι_eq_one_iff] at hx2
  rw [Ne, ι_eq_one_iff] at hx1
  rw [← map_mul, ← map_mul, ι_eq_iff] at hxy
  rw [← map_pow, ι_eq_one_iff]
  exact A5.centralizer_two a b ⟨hx2, hx1, hxy⟩

theorem exists_inv {x : G} (hx : x ∈ F) (hx1 : x ≠ 1) (hodd : x ^ 15 = 1) :
    ∃ y ∈ F, y ^ 2 = 1 ∧ y ≠ 1 ∧ y * x * y⁻¹ = x⁻¹ := by
  obtain ⟨a, rfl⟩ := exists_ι e hx
  rw [← map_pow, ι_eq_one_iff] at hodd
  rw [Ne, ι_eq_one_iff] at hx1
  obtain ⟨b, hb2, hb1, hb⟩ := A5.exists_inv a ⟨hx1, hodd⟩
  refine ⟨ι e b, ι_mem e b, ?_, ?_, ?_⟩
  · rw [← map_pow, hb2, map_one]
  · rwa [Ne, ι_eq_one_iff]
  · rw [← map_inv, ← map_inv, ← map_mul, ← map_mul, hb]

theorem conj_not_mem_zpowers {x y : G} (hx : x ∈ F) (hy : y ∈ F) (hx3 : x ^ 3 = 1)
    (hx1 : x ≠ 1) (hy5 : y ^ 5 = 1) (hy1 : y ≠ 1) :
    x * y * x⁻¹ ∉ Subgroup.zpowers y := by
  obtain ⟨a, rfl⟩ := exists_ι e hx
  obtain ⟨b, rfl⟩ := exists_ι e hy
  rw [← map_pow, ι_eq_one_iff] at hx3 hy5
  rw [Ne, ι_eq_one_iff] at hx1 hy1
  obtain ⟨h1, h2, h3, h4⟩ := A5.three_five a b ⟨hx3, hx1, hy5, hy1⟩
  rintro ⟨k, hk⟩
  have hk' : b ^ k = a * b * a⁻¹ := by
    rw [← ι_eq_iff e, map_zpow, map_mul, map_mul, map_inv]
    exact hk
  have h5 : b ^ (5 : ℤ) = 1 := by exact_mod_cast hy5
  rw [zpow_eq_zpow_emod k h5] at hk'
  have hnn : 0 ≤ k % 5 := Int.emod_nonneg _ (by norm_num)
  have hlt : k % 5 < 5 := Int.emod_lt_of_pos _ (by norm_num)
  obtain ⟨n, hn⟩ : ∃ n : ℕ, k % 5 = n := ⟨(k % 5).toNat, (Int.toNat_of_nonneg hnn).symm⟩
  rw [hn, zpow_natCast] at hk'
  have hn5 : n < 5 := by omega
  interval_cases n
  · rw [pow_zero] at hk'
    apply hy1
    have h0 : a * b * a⁻¹ = 1 := hk'.symm
    rw [mul_inv_eq_one, mul_eq_left] at h0
    exact h0
  · exact h1 (by rw [← hk', pow_one])
  · exact h2 hk'.symm
  · exact h3 hk'.symm
  · exact h4 hk'.symm

theorem four_group {a b : G} (ha : a ∈ F) (hb : b ∈ F) (ha2 : a ^ 2 = 1) (hb2 : b ^ 2 = 1)
    (ha1 : a ≠ 1) (hb1 : b ≠ 1) (hab : a ≠ b) (hc : a * b = b * a) :
    ∃ c ∈ F, c ^ 3 = 1 ∧ c * a * c⁻¹ = b ∧ c * b * c⁻¹ = a * b := by
  obtain ⟨a', rfl⟩ := exists_ι e ha
  obtain ⟨b', rfl⟩ := exists_ι e hb
  rw [← map_pow, ι_eq_one_iff] at ha2 hb2
  rw [Ne, ι_eq_one_iff] at ha1 hb1
  rw [Ne, ι_eq_iff] at hab
  rw [← map_mul, ← map_mul, ι_eq_iff] at hc
  obtain ⟨c, hc3, hca, hcb⟩ := A5.four_group a' b' ⟨ha2, hb2, ha1, hb1, hab, hc⟩
  refine ⟨ι e c, ι_mem e c, ?_, ?_, ?_⟩
  · rw [← map_pow, hc3, map_one]
  · rw [← map_inv, ← map_mul, ← map_mul, hca]
  · rw [← map_inv, ← map_mul, ← map_mul, hcb, map_mul]

theorem ncard_involutions : {x : G | x ∈ F ∧ x ^ 2 = 1 ∧ x ≠ 1}.ncard = 15 := by
  classical
  have h := A5.card_involutions
  have himage : {x : G | x ∈ F ∧ x ^ 2 = 1 ∧ x ≠ 1} =
      ι e '' {a : alternatingGroup (Fin 5) | a ^ 2 = 1 ∧ a ≠ 1} := by
    ext x
    simp only [Set.mem_ofPred_eq, Set.mem_image]
    constructor
    · rintro ⟨hx, hx2, hx1⟩
      obtain ⟨a, rfl⟩ := exists_ι e hx
      refine ⟨a, ⟨?_, ?_⟩, rfl⟩
      · rwa [← map_pow, ι_eq_one_iff] at hx2
      · rwa [Ne, ι_eq_one_iff] at hx1
    · rintro ⟨a, ⟨ha2, ha1⟩, rfl⟩
      refine ⟨ι_mem e a, ?_, ?_⟩
      · rw [← map_pow, ha2, map_one]
      · rwa [Ne, ι_eq_one_iff]
  rw [himage, Set.ncard_image_of_injective _ (ι_injective e)]
  rw [Set.ncard_eq_toFinset_card']
  convert h using 2
  ext a
  simp

theorem isSimpleGroup : IsSimpleGroup F :=
  have : IsSimpleGroup (alternatingGroup (Fin 5)) :=
    alternatingGroup.isSimpleGroup (by simp)
  e.isSimpleGroup

theorem card_ne_fifteen {K : Subgroup G} (hK : K ≤ F) : Nat.card K ≠ 15 := by
  intro h15
  have : IsSimpleGroup F := isSimpleGroup e
  set K' := K.subgroupOf F
  have hK' : Nat.card K' = 15 := by
    rw [← h15]
    exact Nat.card_congr (Subgroup.subgroupOfEquivOfLe hK).toEquiv
  have hidx : K'.index = 4 := by
    have := K'.index_mul_card
    rw [hK', card_eq e] at this
    omega
  have : K'.FiniteIndex := ⟨by rw [hidx]; norm_num⟩
  have hdvd := Subgroup.index_normalCore_dvd_factorial_index K'
  rw [hidx] at hdvd
  rcases (Subgroup.normalCore_normal K').eq_bot_or_eq_top with hb | ht
  · rw [hb, Subgroup.index_bot, card_eq e] at hdvd
    revert hdvd
    decide
  · have hle := Subgroup.normalCore_le K'
    rw [ht, top_le_iff] at hle
    rw [hle, Subgroup.index_top] at hidx
    omega

theorem card_odd {K : Subgroup G} (hK : K ≤ F) (hodd : Odd (Nat.card K)) :
    Nat.card K = 1 ∨ Nat.card K = 3 ∨ Nat.card K = 5 := by
  have hdvd : Nat.card K ∣ 60 := card_eq e ▸ Subgroup.card_dvd_of_le hK
  have h15 := card_ne_fifteen e hK
  have hle : Nat.card K ≤ 60 := Nat.le_of_dvd (by norm_num) hdvd
  obtain ⟨k, hk⟩ := hodd
  interval_cases hc : Nat.card K <;> omega

theorem sq_eq_one_of_pow {x : G} (hx : x ∈ F) {n : ℕ} (hn : x ^ 2 ^ n = 1) : x ^ 2 = 1 := by
  have h2 : orderOf x ∣ 2 ^ n := orderOf_dvd_of_pow_eq_one hn
  rcases pow_eq_one e hx with h | h | h
  · exact h
  · have h3 : orderOf x ∣ 3 := orderOf_dvd_of_pow_eq_one h
    have : orderOf x = 1 := Nat.Coprime.eq_one_of_dvd
      (Nat.Coprime.coprime_dvd_left h3 (Nat.Coprime.pow_right n (by norm_num))) h2
    rw [orderOf_eq_one_iff.mp this, one_pow]
  · have h5 : orderOf x ∣ 5 := orderOf_dvd_of_pow_eq_one h
    have : orderOf x = 1 := Nat.Coprime.eq_one_of_dvd
      (Nat.Coprime.coprime_dvd_left h5 (Nat.Coprime.pow_right n (by norm_num))) h2
    rw [orderOf_eq_one_iff.mp this, one_pow]

theorem card_dvd_four_of_isPGroup {P : Subgroup G} (hP : P ≤ F) (hP2 : IsPGroup 2 P) :
    Nat.card P ∣ 4 := by
  have : Finite F := Nat.finite_of_card_ne_zero (by rw [card_eq e]; norm_num)
  have : Finite P := Finite.of_injective _ (Subgroup.inclusion_injective hP)
  obtain ⟨n, hn⟩ := hP2.exists_card_eq
  have hdvd : Nat.card P ∣ 60 := card_eq e ▸ Subgroup.card_dvd_of_le hP
  rw [hn] at hdvd ⊢
  have hn2 : n ≤ 2 := by
    by_contra hlt
    have : 2 ^ 3 ∣ 60 := (pow_dvd_pow 2 (by omega)).trans hdvd
    revert this
    decide
  exact pow_dvd_pow 2 hn2

theorem inf_centralizer_eq {V : Subgroup G} (hV : V ≤ F) (hV4 : Nat.card V = 4) :
    F ⊓ Subgroup.centralizer (V : Set G) = V := by
  have : Finite F := Nat.finite_of_card_ne_zero (by rw [card_eq e]; norm_num)
  have : Finite V := Nat.finite_of_card_ne_zero (by rw [hV4]; norm_num)
  have hV2 : IsPGroup 2 V := IsPGroup.of_card (n := 2) (by rw [hV4]; norm_num)
  have hsq : ∀ x ∈ V, x ^ 2 = 1 := by
    intro x hx
    obtain ⟨k, hk⟩ := hV2 ⟨x, hx⟩
    have hk' := congrArg Subtype.val hk
    simp only [Subgroup.coe_pow, Subgroup.coe_one] at hk'
    exact sq_eq_one_of_pow e (hV hx) hk'
  have hVab : V ≤ Subgroup.centralizer (V : Set G) := by
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    have h1 := hsq _ (V.mul_mem hy hx)
    have hx' := hsq x hx
    have hy' := hsq y hy
    rw [pow_two] at h1 hx' hy'
    rw [eq_inv_of_mul_eq_one_left h1, mul_inv_rev, inv_eq_of_mul_eq_one_right hx',
      inv_eq_of_mul_eq_one_right hy']
  obtain ⟨v, hvV, hv1⟩ : ∃ v ∈ V, v ≠ 1 := by
    by_contra hcon
    push Not at hcon
    have : V = ⊥ := (Subgroup.eq_bot_iff_forall V).mpr hcon
    rw [this, Subgroup.card_bot] at hV4
    omega
  set C := F ⊓ Subgroup.centralizer (V : Set G)
  have hVC : V ≤ C := le_inf hV hVab
  have : Finite C := Finite.of_injective _ (Subgroup.inclusion_injective (inf_le_left : C ≤ F))
  have hC2 : IsPGroup 2 C := by
    intro x
    refine ⟨1, ?_⟩
    apply Subtype.ext
    have hxF : (x : G) ∈ F := x.2.1
    have hxv : v * x = x * v := Subgroup.mem_centralizer_iff.mp x.2.2 v hvV
    have := sq_eq_one_of_commute e (hV hvV) hxF (hsq v hvV) hv1 hxv
    simpa using this
  have hCdvd := card_dvd_four_of_isPGroup e inf_le_left hC2
  have hle : Nat.card C ≤ 4 := Nat.le_of_dvd (by norm_num) hCdvd
  exact (Subgroup.eq_of_le_of_card_ge hVC (by rw [hV4]; exact hle)).symm

theorem pow_three_or_five {y : G} (hy : y ∈ F) (hodd : Odd (orderOf y)) :
    y ^ 3 = 1 ∨ y ^ 5 = 1 := by
  rcases pow_eq_one e hy with h | h | h
  · left
    have h2 : orderOf y ∣ 2 := orderOf_dvd_of_pow_eq_one h
    have : orderOf y = 1 := by
      rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h1 | h1
      · exact h1
      · rw [h1] at hodd
        exact absurd hodd (by decide)
    rw [orderOf_eq_one_iff.mp this, one_pow]
  · exact Or.inl h
  · exact Or.inr h

theorem conj_eq_inv {y v : G} (hy : y ∈ F) (hv : v ∈ F) (hy1 : y ≠ 1) (hodd : Odd (orderOf y))
    (hv2 : v ^ 2 = 1) (hv1 : v ≠ 1) (hvy : v * y * v⁻¹ ∈ Subgroup.zpowers y) :
    v * y * v⁻¹ = y⁻¹ := by
  have h35 := pow_three_or_five e hy hodd
  obtain ⟨k, hk⟩ := hvy
  have hk' : y ^ k = v * y * v⁻¹ := hk
  have hdisj : v * y * v⁻¹ = 1 ∨ v * y * v⁻¹ = y ∨ v * y * v⁻¹ = y ^ 2 ∨ v * y * v⁻¹ = y ^ 3 ∨
      v * y * v⁻¹ = y ^ 4 := by
    have key : ∀ n : ℤ, 0 < n → n ≤ 5 → y ^ n = 1 → ∃ j : ℕ, j < 5 ∧ y ^ k = y ^ j := by
      intro n hn0 hn5 hn
      rw [zpow_eq_zpow_emod k hn]
      have hnn : 0 ≤ k % n := Int.emod_nonneg _ (by omega)
      have hlt : k % n < n := Int.emod_lt_of_pos _ hn0
      refine ⟨(k % n).toNat, by omega, ?_⟩
      rw [← zpow_natCast, Int.toNat_of_nonneg hnn]
    obtain ⟨j, hj5, hj⟩ : ∃ j : ℕ, j < 5 ∧ y ^ k = y ^ j := by
      rcases h35 with h3 | h5
      · exact key 3 (by norm_num) (by norm_num) (by exact_mod_cast h3)
      · exact key 5 (by norm_num) (by norm_num) (by exact_mod_cast h5)
    rw [← hk', hj]
    interval_cases j <;> simp
  obtain ⟨a, rfl⟩ := exists_ι e hy
  obtain ⟨b, rfl⟩ := exists_ι e hv
  have h15 : a ^ 15 = 1 := by
    rw [← ι_eq_one_iff e, map_pow]
    rcases h35 with h3 | h5
    · rw [show (15 : ℕ) = 3 * 5 by norm_num, pow_mul, h3, one_pow]
    · rw [show (15 : ℕ) = 5 * 3 by norm_num, pow_mul, h5, one_pow]
  rw [Ne, ι_eq_one_iff] at hy1 hv1
  rw [← map_pow, ι_eq_one_iff] at hv2
  simp only [← map_inv, ← map_mul, ← map_pow, ← map_one (ι e), ι_eq_iff] at hdisj ⊢
  exact A5.conj_inv a b ⟨hy1, h15, hv2, hv1, hdisj⟩

theorem eq_bot_of_normalized {L : Subgroup G} (hL : L ≤ F) (hodd : Odd (Nat.card L))
    {a b : G} (ha : a ∈ F) (hb : b ∈ F) (ha2 : a ^ 2 = 1) (hb2 : b ^ 2 = 1) (ha1 : a ≠ 1)
    (hb1 : b ≠ 1) (hab : a ≠ b) (hc : a * b = b * a)
    (haL : a ∈ Subgroup.normalizer (L : Set G)) (hbL : b ∈ Subgroup.normalizer (L : Set G)) :
    L = ⊥ := by
  have : Finite F := Nat.finite_of_card_ne_zero (by rw [card_eq e]; norm_num)
  have : Finite L := Finite.of_injective _ (Subgroup.inclusion_injective hL)
  by_contra hne
  obtain ⟨y, hyL, hy1⟩ : ∃ y ∈ L, y ≠ 1 := by
    by_contra hcon
    push Not at hcon
    exact hne ((Subgroup.eq_bot_iff_forall L).mpr hcon)
  have hyodd : Odd (orderOf y) := Odd.of_dvd_nat hodd (Subgroup.orderOf_dvd_natCard L hyL)
  have hLy : L = Subgroup.zpowers y := by
    have hcard := card_odd e hL hodd
    have hdvd : orderOf y ∣ Nat.card L := Subgroup.orderOf_dvd_natCard L hyL
    have hne1 : orderOf y ≠ 1 := fun h1 => hy1 (orderOf_eq_one_iff.mp h1)
    have hord : orderOf y = Nat.card L := by
      rcases hcard with h1 | h3 | h5
      · rw [h1] at hdvd
        exact absurd (Nat.dvd_one.mp hdvd) hne1
      · rw [h3] at hdvd ⊢
        rcases (Nat.dvd_prime Nat.prime_three).mp hdvd with h | h
        · exact absurd h hne1
        · exact h
      · rw [h5] at hdvd ⊢
        rcases (Nat.dvd_prime Nat.prime_five).mp hdvd with h | h
        · exact absurd h hne1
        · exact h
    refine (Subgroup.eq_of_le_of_card_ge ((Subgroup.zpowers_le).mpr hyL) ?_).symm
    rw [Nat.card_zpowers, hord]
  have hay : a * y * a⁻¹ = y⁻¹ := conj_eq_inv e (hL hyL) ha hy1 hyodd ha2 ha1 (by
    rw [← hLy]
    exact (Subgroup.mem_normalizer_iff.mp haL y).mp hyL)
  have hby : b * y * b⁻¹ = y⁻¹ := conj_eq_inv e (hL hyL) hb hy1 hyodd hb2 hb1 (by
    rw [← hLy]
    exact (Subgroup.mem_normalizer_iff.mp hbL y).mp hyL)
  have hab1 : a * b ≠ 1 := by
    intro h1
    apply hab
    have hb' : b = a⁻¹ := eq_inv_of_mul_eq_one_right h1
    rw [hb']
    rw [pow_two] at ha2
    exact (inv_eq_of_mul_eq_one_right ha2).symm
  have habF : a * b ∈ F := F.mul_mem ha hb
  have hab2 : (a * b) ^ 2 = 1 := by
    rw [pow_two] at ha2 hb2 ⊢
    calc a * b * (a * b) = a * (b * a) * b := by group
      _ = a * (a * b) * b := by rw [hc]
      _ = 1 := by rw [← mul_assoc, ha2, one_mul, hb2]
  have hcy : a * b * y = y * (a * b) := by
    have : (a * b) * y * (a * b)⁻¹ = y := by
      calc (a * b) * y * (a * b)⁻¹ = a * (b * y * b⁻¹) * a⁻¹ := by group
        _ = a * y⁻¹ * a⁻¹ := by rw [hby]
        _ = (a * y * a⁻¹)⁻¹ := by group
        _ = y := by rw [hay, inv_inv]
    calc a * b * y = ((a * b) * y * (a * b)⁻¹) * (a * b) := by group
      _ = y * (a * b) := by rw [this]
  have hy2 := sq_eq_one_of_commute e habF (hL hyL) hab2 hab1 hcy
  have h2 : orderOf y ∣ 2 := orderOf_dvd_of_pow_eq_one hy2
  rcases (Nat.dvd_prime Nat.prime_two).mp h2 with h1 | h1
  · exact hy1 (orderOf_eq_one_iff.mp h1)
  · rw [h1] at hyodd
    exact absurd hyodd (by decide)

theorem exists_conj_eq {X Y : Subgroup G} (hX : X ≤ F) (hY : Y ≤ F) {p : ℕ}
    (hp : p = 3 ∨ p = 5) (hXp : Nat.card X = p) (hYp : Nat.card Y = p) :
    ∃ f ∈ F, X.map (MulAut.conj f).toMonoidHom = Y := by
  have hpp : p.Prime := by rcases hp with rfl | rfl <;> norm_num
  obtain ⟨x, hxX, hx1⟩ := exists_ne_one_of_card hXp hpp.one_lt
  obtain ⟨y, hyY, hy1⟩ := exists_ne_one_of_card hYp hpp.one_lt
  have hXx := eq_zpowers_of_card_prime hpp hXp hxX hx1
  have hYy := eq_zpowers_of_card_prime hpp hYp hyY hy1
  have hxp : x ^ p = 1 := by
    have : Finite X := Nat.finite_of_card_ne_zero (by rw [hXp]; exact hpp.ne_zero)
    have h1 := pow_card_eq_one' (G := X) (x := ⟨x, hxX⟩)
    rw [hXp] at h1
    simpa using congrArg Subtype.val h1
  have hyp : y ^ p = 1 := by
    have : Finite Y := Nat.finite_of_card_ne_zero (by rw [hYp]; exact hpp.ne_zero)
    have h1 := pow_card_eq_one' (G := Y) (x := ⟨y, hyY⟩)
    rw [hYp] at h1
    simpa using congrArg Subtype.val h1
  obtain ⟨a, rfl⟩ := exists_ι e (hX hxX)
  obtain ⟨b, rfl⟩ := exists_ι e (hY hyY)
  rw [← map_pow, ι_eq_one_iff] at hxp hyp
  rw [Ne, ι_eq_one_iff] at hx1 hy1
  have key : ∀ c : alternatingGroup (Fin 5), (c * a * c⁻¹ = b ∨ c * a * c⁻¹ = b ^ 2) →
      ∃ f ∈ F, X.map (MulAut.conj f).toMonoidHom = Y := by
    intro c hc
    refine ⟨ι e c, ι_mem e c, ?_⟩
    rw [hXx, hYy, MonoidHom.map_zpowers]
    change Subgroup.zpowers (ι e c * ι e a * (ι e c)⁻¹) = _
    rw [← map_inv, ← map_mul, ← map_mul]
    rcases hc with hc | hc
    · rw [hc]
    · rw [hc, map_pow]
      apply le_antisymm
      · rw [Subgroup.zpowers_le]
        exact Subgroup.npow_mem_zpowers _ 2
      · rw [Subgroup.zpowers_le]
        rcases hp with rfl | rfl
        · have h3 : ι e b ^ 3 = 1 := by rw [← map_pow, hyp, map_one]
          have h4 : (ι e b ^ 2) ^ 2 = ι e b := by
            rw [← pow_mul, show 2 * 2 = 3 + 1 by norm_num, pow_add, h3, one_mul, pow_one]
          have hmem := Subgroup.npow_mem_zpowers (ι e b ^ 2) 2
          rwa [h4] at hmem
        · have h5 : ι e b ^ 5 = 1 := by rw [← map_pow, hyp, map_one]
          have h6 : (ι e b ^ 2) ^ 3 = ι e b := by
            rw [← pow_mul, show 2 * 3 = 5 + 1 by norm_num, pow_add, h5, one_mul, pow_one]
          have hmem := Subgroup.npow_mem_zpowers (ι e b ^ 2) 3
          rwa [h6] at hmem
  rcases hp with rfl | rfl
  · obtain ⟨c, hc⟩ := A5.conj_three a b ⟨hxp, hx1, hyp, hy1⟩
    exact key c (Or.inl hc)
  · obtain ⟨c, hc⟩ := A5.conj_five a b ⟨hxp, hx1, hyp, hy1⟩
    exact key c hc

theorem mem_normalizer_three {c f g : G} (hc : c ∈ F) (hf : f ∈ F) (hg : g ∈ F)
    (hc3 : c ^ 3 = 1) (hc1 : c ≠ 1) (hf2 : f ^ 2 = 1) (hf1 : f ≠ 1) (hfc : f * c * f⁻¹ = c⁻¹)
    (hgc : g * c * g⁻¹ = c ∨ g * c * g⁻¹ = c ^ 2) :
    g = 1 ∨ g = c ∨ g = c ^ 2 ∨ g = f ∨ g = c * f ∨ g = c ^ 2 * f := by
  obtain ⟨x, rfl⟩ := exists_ι e hc
  obtain ⟨y, rfl⟩ := exists_ι e hf
  obtain ⟨z, rfl⟩ := exists_ι e hg
  rw [← map_pow, ι_eq_one_iff] at hc3 hf2
  rw [Ne, ι_eq_one_iff] at hc1 hf1
  simp only [← map_inv, ← map_mul, ← map_pow, ι_eq_iff, ← map_one (ι e)] at hfc hgc ⊢
  exact A5.normalizer_three x ⟨hc3, hc1⟩ y ⟨hf2, hf1, hfc⟩ z hgc

end A5Sub

end CFSG.Walter.J1
