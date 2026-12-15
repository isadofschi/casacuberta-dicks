/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1Recog/Config.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
public import CFSG.Walter.J1.A5Inv
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.HStruct
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.Sylow
public import CFSG.Walter.J1.Tools
public import CFSG.Walter.J1Recog.A5Facts
public import CFSG.Walter.J1Recog.Coord
public import CFSG.Walter.J1Recog.Gens
public import CFSG.Walter.J1Recog.Local
public import CFSG.Walter.J1Recog.Pres
public import CFSG.Walter.J1Recog.Setup
public import CFSG.Walter.J1Recog.Split
public import CFSG.Walter.J1Recog.Vals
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
public import Mathlib.GroupTheory.FreeGroup.Reduce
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
public import Mathlib.GroupTheory.PresentedGroup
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

namespace CFSG.Walter.J1Recog

open CFSG.Walter.J1

namespace Setup

variable {G : Type} [Group G] [Finite G] (X : Setup G)

theorem not_inv_n_of_mem {v : G} (hv : v ∈ (X.S : Subgroup G)) : v * X.n * v⁻¹ ≠ X.n⁻¹ := by
  intro hvn
  have hv2 : v * v = 1 := X.mem_mul_self hv
  have hvinv : v⁻¹ = v := inv_eq_of_mul_eq_one_right hv2
  have hmem : X.n⁻¹ * v * X.n ∈ (X.S : Subgroup G) := by
    have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ X.n_mem) v).mp hv
    rwa [inv_inv] at this
  have hn2 : X.n⁻¹ * v * X.n * v = X.n⁻¹ ^ 2 := by
    calc X.n⁻¹ * v * X.n * v = X.n⁻¹ * (v * X.n * v⁻¹) := by rw [hvinv]; group
      _ = X.n⁻¹ ^ 2 := by rw [hvn, pow_two]
  have hmem2 : X.n⁻¹ ^ 2 ∈ (X.S : Subgroup G) := by rw [← hn2]; exact Subgroup.mul_mem _ hmem hv
  have h4 : X.n ^ 4 = 1 := by
    have := X.mem_mul_self hmem2
    rw [← pow_add, inv_pow] at this
    exact inv_eq_one.mp this
  apply X.n_ne_one
  calc X.n = X.n ^ 8 * (X.n ^ 7)⁻¹ := by group
    _ = 1 := by rw [show (8 : ℕ) = 4 * 2 from rfl, pow_mul, h4, one_pow, X.n_pow_seven, inv_one,
      mul_one]

theorem not_mem_closure {s : G} (hs : orderOf s = 2) (hsn : s * X.n * s⁻¹ = X.n⁻¹) :
    s ∉ Subgroup.closure {X.t, X.n, X.m} := by
  intro hmem
  have hle : Subgroup.closure {X.t, X.n, X.m} ≤
      Subgroup.normalizer ((X.S : Subgroup G) : Set G) := by
    rw [Subgroup.closure_le]
    rintro x (rfl | rfl | rfl)
    · exact Subgroup.le_normalizer X.t_mem
    · exact X.n_mem
    · exact X.m_mem
  exact X.not_inv_n_of_mem (JankoHyp.mem_sylow_of_orderOf_eq_two X.S (hle hmem) hs) hsn

omit [Finite G] in
theorem comm_eq_one {a b : G} (h : b * a = a * b) : b⁻¹ * a⁻¹ * b * a = 1 := by
  calc b⁻¹ * a⁻¹ * b * a = (a * b)⁻¹ * (b * a) := by group
    _ = 1 := by rw [h, inv_mul_cancel]

theorem hVals_eq_one : ∀ v ∈ hVals X.t X.n X.m, v = 1 := by
  have hte : ∀ i, X.t * X.e i = X.e i * X.t := fun i => (X.e_comm_t i).symm
  have he1 : X.n⁻¹ * X.t * X.n = X.e 1 := X.e1_eq.symm
  have he2 : (X.n ^ 2)⁻¹ * X.t * X.n ^ 2 = X.e 2 := rfl
  have htinv := X.h.t_inv
  simp only [hVals, List.mem_cons, List.not_mem_nil, or_false]
  rintro v (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
  · rw [pow_two, X.t_mul_t]
  · exact X.n_pow_seven
  · exact X.m_pow_three
  · rw [X.m_n, inv_pow, mul_inv_cancel]
  · exact comm_eq_one X.m_t.symm
  · rw [he1]; exact comm_eq_one (hte 1)
  · rw [he2]; exact comm_eq_one (hte 2)
  · have : X.n⁻¹ ^ 3 * X.t * X.n * X.t * X.n ^ 2 * X.t =
        (X.n ^ 3)⁻¹ * X.t * X.n ^ 3 * ((X.n ^ 2)⁻¹ * X.t * X.n ^ 2) * X.t := by group
    rw [this, he2, show (X.n ^ 3)⁻¹ * X.t * X.n ^ 3 = X.e 3 from rfl, ← X.rel03, X.e_zero,
      mul_assoc X.t, X.e_mul_self, mul_one, X.t_mul_t]
  · have : X.m⁻¹ * X.n⁻¹ * X.t * X.n * X.m * X.n⁻¹ ^ 2 * X.t * X.n ^ 2 =
        X.m⁻¹ * (X.n⁻¹ * X.t * X.n) * X.m * ((X.n ^ 2)⁻¹ * X.t * X.n ^ 2) := by group
    rw [this, he1, he2, X.m_e, X.e_mul_self]
  · have : X.m⁻¹ * X.n⁻¹ ^ 2 * X.t * X.n ^ 2 * X.m * X.n⁻¹ ^ 2 * X.t * X.n * X.t * X.n * X.t =
        X.m⁻¹ * ((X.n ^ 2)⁻¹ * X.t * X.n ^ 2) * X.m * ((X.n ^ 2)⁻¹ * X.t * X.n ^ 2) *
          (X.n⁻¹ * X.t * X.n) * X.t := by group
    rw [this, he1, he2, X.m_e]
    have h4 : X.e 4 = X.e 1 * (X.e 0 * X.e 2) := by
      have := X.rel_shift 1
      rw [← X.rel03] at this
      exact this.symm
    rw [show 2 * 2 = 4 from rfl, h4, ← X.e_zero]
    calc X.e 1 * (X.e 0 * X.e 2) * X.e 2 * X.e 1 * X.e 0 =
        X.e 1 * X.e 0 * (X.e 2 * X.e 2) * X.e 1 * X.e 0 := by group
      _ = 1 := by
        rw [X.e_mul_self, mul_one, mul_assoc (X.e 1), X.e_comm 0 1, ← mul_assoc, X.e_mul_self,
          one_mul, X.e_mul_self]

theorem ctVals_eq_one {x : G} (hpat : X.Pattern x) : ∀ v ∈ ctVals X.t X.n x, v = 1 := by
  have he5 : x * X.t * (X.n⁻¹ * X.t * X.n) = x * X.e 5 := by
    rw [← X.e1_eq, mul_assoc, ← X.e5_eq]
  have he3 : x * X.t * ((X.n ^ 2)⁻¹ * X.t * X.n ^ 2) = x * X.e 3 := by
    rw [mul_assoc, show (X.n ^ 2)⁻¹ * X.t * X.n ^ 2 = X.e 2 from rfl, ← X.rel03, X.e_zero]
  have he6 : x * (X.n⁻¹ * X.t * X.n) * ((X.n ^ 2)⁻¹ * X.t * X.n ^ 2) = x * X.e 6 := by
    rw [← X.e1_eq, mul_assoc, show (X.n ^ 2)⁻¹ * X.t * X.n ^ 2 = X.e 2 from rfl, X.rel06]
  simp only [ctVals, List.mem_cons, List.not_mem_nil, or_false]
  rintro v (rfl | rfl | rfl)
  · rw [he5]; exact hpat.1.1
  · rw [he3]; exact hpat.2.1.1
  · rw [he6]; exact hpat.2.2.1.1

theorem p1Vals_eq_one {s u : G} (hs : orderOf s = 2) (hsn : s * X.n * s⁻¹ = X.n⁻¹)
    (hsm : s * X.m = X.m * s) (hu : orderOf u = 2) (hut : u * X.t = X.t * u)
    (hus : u * s = s * u) (hum : u * X.m * u⁻¹ = X.m⁻¹) :
    ∀ v ∈ p1Vals X.t X.n X.m s u, v = 1 := by
  have hst : s ≠ X.t := by rintro rfl; exact X.t_not_inv_n hsn
  have hs2 : s * s = 1 := (orderOf_eq_two_iff.mp hs).1
  have hsinv : s⁻¹ = s := inv_eq_of_mul_eq_one_right hs2
  have hu2 : u * u = 1 := (orderOf_eq_two_iff.mp hu).1
  simp only [p1Vals, List.mem_append, List.mem_cons, List.not_mem_nil, or_false]
  rintro v (hv | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
  · exact X.hVals_eq_one v hv
  · rw [pow_two, hs2]
  · exact comm_eq_one hsm
  · rw [pow_two]
    calc s * X.n * (s * X.n) = (s * X.n * s⁻¹) * X.n := by rw [hsinv]; group
      _ = 1 := by rw [hsn, inv_mul_cancel]
  · exact (X.pow_five hs hsm hst).1
  · rw [pow_two, hu2]
  · have huinv : u⁻¹ = u := inv_eq_of_mul_eq_one_right hu2
    rw [pow_two]
    calc u * X.m * (u * X.m) = (u * X.m * u⁻¹) * X.m := by rw [huinv]; group
      _ = 1 := by rw [hum, inv_mul_cancel]
  · exact comm_eq_one hut
  · exact comm_eq_one hus

theorem dvd_card_closure {s u : G} (hs : orderOf s = 2) (hsn : s * X.n * s⁻¹ = X.n⁻¹)
    (hsm : s * X.m = X.m * s) :
    840 ∣ Nat.card (Subgroup.closure (Set.range ![X.t, X.n, X.m, s, u])) := by
  set K := Subgroup.closure (Set.range ![X.t, X.n, X.m, s, u])
  have hst : s ≠ X.t := by rintro rfl; exact X.t_not_inv_n hsn
  have htK : X.t ∈ K := Subgroup.subset_closure ⟨0, rfl⟩
  have hnK : X.n ∈ K := Subgroup.subset_closure ⟨1, rfl⟩
  have hmK : X.m ∈ K := Subgroup.subset_closure ⟨2, rfl⟩
  have hsK : s ∈ K := Subgroup.subset_closure ⟨3, rfl⟩
  have hSK : (X.S : Subgroup G) ≤ K := by
    intro v hv
    rcases X.isCoord.cover hv with rfl | ⟨i, -, rfl⟩
    · exact K.one_mem
    · exact K.mul_mem (K.mul_mem (K.inv_mem (K.pow_mem hnK i)) htK) (K.pow_mem hnK i)
  have h8 : 8 ∣ Nat.card K := X.h.card_sylow' X.S ▸ Subgroup.card_dvd_of_le hSK
  have h3 : 3 ∣ Nat.card K := X.orderOf_m ▸ Subgroup.orderOf_dvd_natCard K hmK
  have h7 : 7 ∣ Nat.card K := X.orderOf_n ▸ Subgroup.orderOf_dvd_natCard K hnK
  have h5 : 5 ∣ Nat.card K := by
    have : Fact (Nat.Prime 5) := ⟨by norm_num⟩
    obtain ⟨h5, h1⟩ := X.pow_five hs hsm hst
    have := Subgroup.orderOf_dvd_natCard K (K.mul_mem htK hsK)
    rwa [orderOf_eq_prime h5 h1] at this
  have h24 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 8 3) h8 h3
  have h120 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 24 5) h24 h5
  exact Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 120 7) h120 h7

end Setup

theorem exists_config {G : Type} [Group G] [Finite G] (h : JankoHyp G) :
    ∃ c : Case, ∃ f : Fin 5 → G, (∀ w ∈ rels c, ev f w = 1) ∧
      f 3 ∉ Subgroup.closure {f 0, f 1, f 2} ∧
      840 ∣ Nat.card (Subgroup.closure (Set.range f)) := by
  obtain ⟨X⟩ := exists_setup h
  obtain ⟨s, u, x, hs, hsn, hsm, hu, hut, hus, hum, hxF, hxu, hpat⟩ := X.exists_gens
  have hP1 := X.p1Vals_eq_one hs hsn hsm hu hut hus hum
  have hCT := X.ctVals_eq_one hpat
  have hnot := X.not_mem_closure hs hsn
  have h840 := X.dvd_card_closure (u := u) hs hsn hsm
  have key : ∀ c : Case, (c = .O1a ∨ c = .O1b → x = u) → (c = .O2a ∨ c = .O2b → x = X.t * u) →
      extraVal c X.t X.n X.m u = 1 →
      ∃ c : Case, ∃ f : Fin 5 → G, (∀ w ∈ rels c, ev f w = 1) ∧
        f 3 ∉ Subgroup.closure {f 0, f 1, f 2} ∧
        840 ∣ Nat.card (Subgroup.closure (Set.range f)) := by
    intro c h1 h2 hextra
    refine ⟨c, ![X.t, X.n, X.m, s, u], ?_, hnot, h840⟩
    rw [forall_ev_rels_iff]
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
      Matrix.cons_val_three, Matrix.cons_val_four, Matrix.head_cons, Matrix.tail_cons]
    intro v hv
    simp only [relVals, List.mem_append, List.mem_singleton] at hv
    rcases hv with (hv | hv) | rfl
    · exact hP1 v hv
    · cases c with
      | O1a => rw [← h1 (Or.inl rfl)] at hv; exact hCT v hv
      | O1b => rw [← h1 (Or.inr rfl)] at hv; exact hCT v hv
      | O2a => rw [← h2 (Or.inl rfl)] at hv; exact hCT v hv
      | O2b => rw [← h2 (Or.inr rfl)] at hv; exact hCT v hv
    · exact hextra
  rcases hxu with rfl | rfl
  · rcases X.split_O1 hs hsn hsm hu hut hus hum hxF hpat with h | h
    · exact key .O1a (fun _ => rfl) (by simp) (Setup.comm_eq_one h)
    · exact key .O1b (fun _ => rfl) (by simp) (Setup.comm_eq_one h)
  · rcases X.split_O2 hs hsn hsm hu hut hus hum hxF hpat with h | h
    · exact key .O2a (by simp) (fun _ => rfl) (Setup.comm_eq_one h)
    · exact key .O2b (by simp) (fun _ => rfl) (Setup.comm_eq_one h)

end CFSG.Walter.J1Recog
