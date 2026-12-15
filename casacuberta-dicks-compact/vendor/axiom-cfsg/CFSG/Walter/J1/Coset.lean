/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/Coset.lean`.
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
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Classify
public import CFSG.Walter.J1.Coprime
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.HSeven
public import CFSG.Walter.J1.HStruct
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.Normalizer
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

@[expose] def cosetD {G : Type*} [Group G] (H : Subgroup G) (u : G) : Subgroup G :=
  H ⊓ H.map (MulAut.conj u⁻¹).toMonoidHom

theorem mem_cosetD {G : Type*} [Group G] {H : Subgroup G} {u d : G} :
    d ∈ cosetD H u ↔ d ∈ H ∧ u * d * u⁻¹ ∈ H := by
  unfold cosetD
  rw [Subgroup.mem_inf, mem_map_conj, inv_inv]

theorem card_mul_card_le_of_inf_eq_bot {G : Type*} [Group G] {D X Y : Subgroup G} [Finite D]
    (hX : X ≤ D) (hY : Y ≤ D) (hXY : X ⊓ Y = ⊥) : Nat.card X * Nat.card Y ≤ Nat.card D := by
  let φ : X × Y → D := fun p => ⟨p.1 * p.2, D.mul_mem (hX p.1.2) (hY p.2.2)⟩
  have hφ : Function.Injective φ := by
    rintro ⟨a, b⟩ ⟨a', b'⟩ hab
    have h1 : (a : G) * b = a' * b' := congrArg Subtype.val hab
    have h2 : (a' : G)⁻¹ * a = b' * (b : G)⁻¹ := by
      calc (a' : G)⁻¹ * a = (a' : G)⁻¹ * (a * b) * (b : G)⁻¹ := by group
        _ = (a' : G)⁻¹ * (a' * b') * (b : G)⁻¹ := by rw [h1]
        _ = b' * (b : G)⁻¹ := by group
    have h3 : (a' : G)⁻¹ * a ∈ X ⊓ Y :=
      ⟨X.mul_mem (X.inv_mem a'.2) a.2, h2 ▸ Y.mul_mem b'.2 (Y.inv_mem b.2)⟩
    rw [hXY, Subgroup.mem_bot] at h3
    have h4 : (a : G) = a' := by
      calc (a : G) = a' * ((a' : G)⁻¹ * a) := by group
        _ = a' := by rw [h3, mul_one]
    rw [h4] at h1
    exact Prod.ext (Subtype.ext h4) (Subtype.ext (mul_left_cancel h1))
  have := Nat.card_le_card_of_injective φ hφ
  rwa [Nat.card_prod] at this

theorem zpowers_inf_eq_bot {G : Type*} [Group G] {p : ℕ} (hp : p.Prime) {y z : G}
    (hz : orderOf z = p) (hzy : z ∉ Subgroup.zpowers y) :
    Subgroup.zpowers y ⊓ Subgroup.zpowers z = ⊥ := by
  rw [eq_bot_iff]
  rintro w ⟨hwy, hwz⟩
  rw [Subgroup.mem_bot]
  by_contra hw1
  apply hzy
  have hZ : Nat.card (Subgroup.zpowers z) = p := by rw [Nat.card_zpowers, hz]
  have heq := eq_zpowers_of_card_prime hp hZ hwz hw1
  have : z ∈ Subgroup.zpowers w := heq ▸ Subgroup.mem_zpowers z
  exact (Subgroup.zpowers_le).mpr hwy this

namespace JankoHyp

variable {G : Type} [Group G] [Finite G] (h : JankoHyp G)

include h in
theorem eq_of_mem_cosetD (Q : Sylow 2 G) {u : G}
    (huH : u ∉ Subgroup.normalizer ((Q : Subgroup G) : Set G)) {s s' : G}
    (hs : s ∈ cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u)
    (hs' : s' ∈ cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u)
    (hs2 : orderOf s = 2) (hs'2 : orderOf s' = 2) : s = s' := by
  rw [mem_cosetD] at hs hs'
  have hsQ := mem_sylow_of_orderOf_eq_two Q hs.1 hs2
  have hs'Q := mem_sylow_of_orderOf_eq_two Q hs'.1 hs'2
  have hus : u * s * u⁻¹ ∈ Q := mem_sylow_of_orderOf_eq_two Q hs.2
    (by rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hs2])
  have hus' : u * s' * u⁻¹ ∈ Q := mem_sylow_of_orderOf_eq_two Q hs'.2
    (by rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hs'2])
  by_contra hne
  have hQab := h.abelian_sylow Q
  have hcomm : ∀ q ∈ Q, ∀ r ∈ Q, q * r = r * q := fun q hq r hr =>
    congrArg Subtype.val (hQab.is_comm.comm ⟨q, hq⟩ ⟨r, hr⟩)
  apply huH
  have hconj : ∀ q ∈ (Q : Subgroup G), u⁻¹ * q * u⁻¹⁻¹ ∈ (Q : Subgroup G) := by
    intro q hq
    rw [inv_inv]
    have key : ∀ v : G, u * v * u⁻¹ ∈ Q → u⁻¹ * q * u * v = v * (u⁻¹ * q * u) := by
      intro v hv
      have := hcomm q hq _ hv
      calc u⁻¹ * q * u * v = u⁻¹ * (q * (u * v * u⁻¹)) * u := by group
        _ = u⁻¹ * ((u * v * u⁻¹) * q) * u := by rw [this]
        _ = v * (u⁻¹ * q * u) := by group
    exact h.mem_sylow_of_commute_four Q hsQ hs'Q (orderOf_eq_two_iff.mp hs2).2
      (orderOf_eq_two_iff.mp hs'2).2 hne (key s hus) (key s' hus')
  exact inv_mem_iff.mp (mem_normalizer_of_conj_mem hconj)

theorem conj_mem_cosetD {G : Type*} [Group G] {H : Subgroup G} {u d : G} (hu : u * u = 1)
    (hd : d ∈ cosetD H u) : u * d * u⁻¹ ∈ cosetD H u := by
  rw [mem_cosetD] at hd ⊢
  have huinv : u⁻¹ = u := inv_eq_of_mul_eq_one_right hu
  refine ⟨hd.2, ?_⟩
  rw [huinv] at hd ⊢
  rw [show u * (u * d * u) * u = (u * u) * d * (u * u) by group, hu, one_mul, mul_one]
  exact hd.1

include h in
theorem card_cosetD_dvd (Q : Sylow 2 G) (u : G) :
    Nat.card (cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u) ∣ 168 := by
  rw [← h.card_normalizer_sylow'' Q]
  exact Subgroup.card_dvd_of_le inf_le_left

include h in
theorem card_cosetD_dvd_21 (Q : Sylow 2 G) (u : G)
    (h2 : ∀ s ∈ cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u, orderOf s ≠ 2) :
    Nat.card (cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u) ∣ 21 := by
  set D := cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u
  have hodd : ¬ 2 ∣ Nat.card D := by
    intro h0
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    obtain ⟨s, hs⟩ := exists_prime_orderOf_dvd_card' 2 h0
    exact h2 s s.2 (by rw [Subgroup.orderOf_coe, hs])
  have h168 : Nat.card D ∣ 168 := h.card_cosetD_dvd Q u
  have hc : Nat.Coprime (Nat.card D) 8 := by
    rw [show (8 : ℕ) = 2 ^ 3 by norm_num]
    exact Nat.Coprime.pow_right _ ((Nat.coprime_comm.mp ((Nat.Prime.coprime_iff_not_dvd
      Nat.prime_two).mpr hodd)))
  rw [show (168 : ℕ) = 8 * 21 by norm_num] at h168
  exact hc.dvd_of_dvd_mul_left h168

include h in
theorem card_cosetD_dvd_6 (Q : Sylow 2 G) {u : G}
    (huH : u ∉ Subgroup.normalizer ((Q : Subgroup G) : Set G))
    (h7 : ∀ y ∈ cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u, orderOf y ≠ 7) :
    Nat.card (cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u) ∣ 6 := by
  set H := Subgroup.normalizer ((Q : Subgroup G) : Set G)
  set D := cosetD H u
  have h7' : ¬ 7 ∣ Nat.card D := by
    intro h0
    have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
    obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' 7 h0
    exact h7 y y.2 (by rw [Subgroup.orderOf_coe, hy])
  have h4 : ¬ 4 ∣ Nat.card D := by
    intro h0
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    obtain ⟨K, hK⟩ := Sylow.exists_subgroup_card_pow_prime (G := D) 2 (n := 2)
      (by simpa using h0)
    have hK' : Nat.card (K.map D.subtype) = 4 := by
      rw [Subgroup.card_map_of_injective D.subtype_injective, hK]
      norm_num
    obtain ⟨a, ha, b, hb, ha1, hb1, hab⟩ := exists_two_of_card_four hK'
    have hKD : K.map D.subtype ≤ D := Subgroup.map_subtype_le K
    have hsq : ∀ c ∈ K.map D.subtype, c ≠ 1 → orderOf c = 2 := by
      intro c hc hc1
      have hc4 : c ^ 2 ^ 2 = 1 := by
        rw [show (2 : ℕ) ^ 2 = 4 by norm_num, ← hK']
        exact pow_card_eq_one_of_mem hc
      have hcQ := mem_sylow_of_mem_normalizer Q ((mem_cosetD.mp (hKD hc)).1) hc4
      exact orderOf_eq_two_iff.mpr ⟨h.mul_self_of_mem_sylow' Q hcQ, hc1⟩
    exact hab (h.eq_of_mem_cosetD Q huH (hKD ha) (hKD hb) (hsq a ha ha1) (hsq b hb hb1))
  have h168 : Nat.card D ∣ 168 := h.card_cosetD_dvd Q u
  have hmem : Nat.card D ∈ Nat.divisors 168 := Nat.mem_divisors.mpr ⟨h168, by norm_num⟩
  have : Nat.divisors 168 = {1, 2, 3, 4, 6, 7, 8, 12, 14, 21, 24, 28, 42, 56, 84, 168} := by
    decide
  rw [this] at hmem
  simp only [Finset.mem_insert, Finset.mem_singleton] at hmem
  rcases hmem with h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 | h0 |
    h0 <;> rw [h0] at h7' h4 ⊢ <;> omega

section Seven

variable (Q : Sylow 2 G) {u : G} (hu : orderOf u = 2)
  (huH : u ∉ Subgroup.normalizer ((Q : Subgroup G) : Set G)) {y : G}
  (hyD : y ∈ cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u) (hy : orderOf y = 7)

include h huH hyD hy in
theorem orderOf_ne_two_of_seven :
    ∀ s ∈ cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u, orderOf s ≠ 2 := by
  intro s hs hs2
  set D := cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u
  have hys : y * s * y⁻¹ ∈ D := D.mul_mem (D.mul_mem hyD hs) (D.inv_mem hyD)
  have h1 := h.eq_of_mem_cosetD Q huH hys hs
    (by rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hs2]) hs2
  have h2 : y * s = s * y := by
    calc y * s = y * s * y⁻¹ * y := by group
      _ = s * y := by rw [h1]
  have := h.eq_one_of_coprime_of_commute (x := s) (y := y) (by rw [hy]; norm_num)
    (Or.inl hs2) h2
  rw [this, orderOf_one] at hy
  omega

include h huH hyD hy in
theorem mem_zpowers_of_seven {z : G}
    (hzD : z ∈ cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u)
    (hz : orderOf z = 7) : z ∈ Subgroup.zpowers y := by
  set D := cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u
  by_contra hzy
  have h21 : Nat.card D ∣ 21 := h.card_cosetD_dvd_21 Q u (h.orderOf_ne_two_of_seven Q huH hyD hy)
  have hle := card_mul_card_le_of_inf_eq_bot (D := D) ((Subgroup.zpowers_le).mpr hyD)
    ((Subgroup.zpowers_le).mpr hzD) (zpowers_inf_eq_bot (by norm_num) hz hzy)
  rw [Nat.card_zpowers, Nat.card_zpowers, hy, hz] at hle
  have := Nat.le_of_dvd (by norm_num) h21
  omega

include h hu huH hyD hy in
theorem inv_of_seven : ∀ z ∈ Subgroup.zpowers y, u * z * u⁻¹ = z⁻¹ := by
  have hu2 := (orderOf_eq_two_iff.mp hu).1
  have huy := conj_mem_cosetD hu2 hyD
  have huy7 : orderOf (u * y * u⁻¹) = 7 := by
    rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hy]
  have huN : u ∈ Subgroup.normalizer ((Subgroup.zpowers y : Subgroup G) : Set G) :=
    mem_normalizer_zpowers_iff.mpr (h.mem_zpowers_of_seven Q huH hyD hy huy huy7)
  refine inv_of_inf_centralizer_eq_bot hu2 huN ?_
  rw [eq_bot_iff]
  rintro w ⟨hwy, hwu⟩
  rw [Subgroup.mem_bot]
  by_contra hw1
  have hZ : Nat.card (Subgroup.zpowers y) = 7 := by rw [Nat.card_zpowers, hy]
  have heq := eq_zpowers_of_card_prime (by norm_num) hZ hwy hw1
  have hyw : y ∈ Subgroup.zpowers w := heq ▸ Subgroup.mem_zpowers y
  obtain ⟨k, hk⟩ := hyw
  have hyu : y * u = u * y := by
    rw [← hk]
    exact (Commute.zpow_left (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hwu) k).eq
  have := h.eq_one_of_coprime_of_commute (x := u) (y := y) (by rw [hy]; norm_num)
    (Or.inl hu) hyu
  rw [this, orderOf_one] at hy
  omega

include h hu huH hyD hy in
theorem inv_set_eq_of_seven :
    {d | d ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G) ∧ u * d * u⁻¹ = d⁻¹} =
      (Subgroup.zpowers y : Set G) := by
  set H := Subgroup.normalizer ((Q : Subgroup G) : Set G)
  set D := cosetD H u
  have hinv := h.inv_of_seven Q hu huH hyD hy
  ext d
  simp only [Set.mem_ofPred_eq, SetLike.mem_coe]
  constructor
  · rintro ⟨hdH, hdu⟩
    have hdD : d ∈ D := mem_cosetD.mpr ⟨hdH, hdu ▸ H.inv_mem hdH⟩
    rcases h.orderOf_mem_normalizer Q hdH with h0 | h0 | h0 | h0 | h0
    · rw [orderOf_eq_one_iff.mp h0]
      exact Subgroup.one_mem _
    · exact absurd h0 (h.orderOf_ne_two_of_seven Q huH hyD hy d hdD)
    · exfalso
      have hdy : d * y * d⁻¹ ∈ D := D.mul_mem (D.mul_mem hdD hyD) (D.inv_mem hdD)
      have hdy7 : orderOf (d * y * d⁻¹) = 7 := by
        rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hy]
      have h1 := hinv _ (h.mem_zpowers_of_seven Q huH hyD hy hdy hdy7)
      have hyinv := hinv y (Subgroup.mem_zpowers y)
      have hdinv : u * d⁻¹ * u⁻¹ = d := by
        rw [show u * d⁻¹ * u⁻¹ = (u * d * u⁻¹)⁻¹ by group, hdu, inv_inv]
      have h2 : d⁻¹ * y⁻¹ * d = d * y⁻¹ * d⁻¹ := by
        calc d⁻¹ * y⁻¹ * d = (u * d * u⁻¹) * (u * y * u⁻¹) * (u * d⁻¹ * u⁻¹) := by
              rw [hdu, hyinv, hdinv]
          _ = u * (d * y * d⁻¹) * u⁻¹ := by group
          _ = (d * y * d⁻¹)⁻¹ := h1
          _ = d * y⁻¹ * d⁻¹ := by group
      have hd3 : d ^ 3 = 1 := by rw [← h0]; exact pow_orderOf_eq_one d
      have h3 : d * d * y⁻¹ = y⁻¹ * (d * d) := by
        calc d * d * y⁻¹ = d * (d * y⁻¹ * d⁻¹) * d := by group
          _ = d * (d⁻¹ * y⁻¹ * d) * d := by rw [h2]
          _ = y⁻¹ * (d * d) := by group
      have h4 : (d * d) * y = y * (d * d) := by
        calc d * d * y = y * (y⁻¹ * (d * d)) * y := by group
          _ = y * (d * d * y⁻¹) * y := by rw [h3]
          _ = y * (d * d) := by group
      have hdd : (d * d) * (d * d) = d := by
        have : (d * d) * (d * d) = d ^ 3 * d := by
          simp only [pow_succ, pow_zero, one_mul, mul_assoc]
        rw [this, hd3, one_mul]
      have h5 : d * y = y * d := by
        calc d * y = (d * d) * (d * d) * y := by rw [hdd]
          _ = y * ((d * d) * (d * d)) := by
              rw [mul_assoc, h4, ← mul_assoc, h4, mul_assoc]
          _ = y * d := by rw [hdd]
      have := h.eq_one_of_coprime_of_commute (x := d) (y := y) (by rw [hy]; norm_num)
        (Or.inr (Or.inl h0)) h5.symm
      rw [this, orderOf_one] at hy
      omega
    · exfalso
      have hs : orderOf (d ^ 3) = 2 := by
        rw [orderOf_pow_of_dvd (by norm_num) (by rw [h0]; norm_num), h0]
      exact h.orderOf_ne_two_of_seven Q huH hyD hy (d ^ 3) (D.pow_mem hdD 3) hs
    · exact h.mem_zpowers_of_seven Q huH hyD hy hdD h0
  · intro hd
    refine ⟨?_, hinv d hd⟩
    exact (Subgroup.zpowers_le).mpr (mem_cosetD.mp hyD).1 hd

include h huH hyD hy in
theorem conj_mem_zpowers_of_seven {x : G}
    (hxD : x ∈ cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u) :
    x * y * x⁻¹ ∈ Subgroup.zpowers y := by
  set D := cosetD (Subgroup.normalizer ((Q : Subgroup G) : Set G)) u
  exact h.mem_zpowers_of_seven Q huH hyD hy (D.mul_mem (D.mul_mem hxD hyD) (D.inv_mem hxD))
    (by rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, hy])

end Seven

end JankoHyp

end CFSG.Walter.J1
