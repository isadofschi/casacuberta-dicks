/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1/CardEq.lean`.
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
public import CFSG.Walter.J1.A5Sub
public import CFSG.Walter.J1.Arith
public import CFSG.Walter.J1.BenderLemma
public import CFSG.Walter.J1.Coprime
public import CFSG.Walter.J1.CosetClassify
public import CFSG.Walter.J1.CountSeven
public import CFSG.Walter.J1.CountSums
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.HSeven
public import CFSG.Walter.J1.HStruct
public import CFSG.Walter.J1.Inv
public import CFSG.Walter.J1.Seven
public import CFSG.Walter.J1.SevenIndex
public import CFSG.Walter.J1.Sylow
public import CFSG.Walter.J1.Tools
public import CFSG.Walter.J1.Weights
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

omit [Finite G] in
theorem sum_ite_eq [Fintype G] (H : Subgroup G) (k c : ℕ)
    [DecidablePred (fun u : G => orderOf u = 2 ∧ u ∉ H)] :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H),
      (if cosetInvolutions H (rightCoset H u) = k then c else 0) =
      c * (involutionsOf H k).ncard := by
  classical
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, smul_eq_mul, mul_comm]
  congr 1
  rw [Finset.filter_filter, Set.ncard_eq_toFinset_card']
  congr 1
  ext u
  rw [Set.mem_toFinset]
  simp [involutionsOf, mem_involutions, and_assoc]

omit [Finite G] in
theorem sum_ite_benderC [Fintype G] (H : Subgroup G)
    [DecidablePred (fun u : G => orderOf u = 2 ∧ u ∉ H)]
    [∀ u : G, Decidable (cosetInvolutions H (rightCoset H u) = 1 ∧
      (∃ g ∈ H, g ≠ 1 ∧ g * u = u * g))] :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H),
      (if cosetInvolutions H (rightCoset H u) = 1 ∧ (∃ g ∈ H, g ≠ 1 ∧ g * u = u * g) then 2
        else 0) = 2 * benderC H := by
  classical
  rw [Finset.sum_ite, Finset.sum_const_zero, add_zero, Finset.sum_const, smul_eq_mul, mul_comm]
  congr 1
  rw [Finset.filter_filter, benderC, Set.ncard_eq_toFinset_card']
  congr 1
  ext u
  rw [Set.mem_toFinset]
  simp [involutionsOf, mem_involutions, and_assoc]

omit [Finite G] in
theorem sum_ite_eq_zero [Fintype G] (H : Subgroup G) (k : ℕ) (f : G → ℕ)
    [DecidablePred (fun u : G => orderOf u = 2 ∧ u ∉ H)]
    (hk : (involutionsOf H k).ncard = 0) :
    ∑ u ∈ Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H),
      (if cosetInvolutions H (rightCoset H u) = k then f u else 0) = 0 := by
  refine Finset.sum_eq_zero fun u hu => ?_
  split_ifs with hn
  · exfalso
    rw [Set.ncard_eq_zero (Set.toFinite _), Set.eq_empty_iff_forall_notMem] at hk
    simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hu
    exact hk u ⟨mem_involutions.mpr hu.1, hu.2, hn⟩
  · rfl

include h in
theorem count_relations (Q : Sylow 2 G) {d : ℕ}
    (hd3 : ∀ X : Subgroup G, Nat.card X = 3 →
      {u : G | orderOf u = 2 ∧ u ∈ Subgroup.centralizer (X : Set G)}.ncard = 2 * d - 1 ∧
      {u : G | orderOf u = 2 ∧ ∀ x ∈ X, u * x * u⁻¹ = x⁻¹}.ncard = 6 * d)
    {y₀ : G} (hy₀H : y₀ ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G))
    (hy₀ : orderOf y₀ = 7) :
    ∃ b0 b1 b2 b3 b6 b7 c m : ℕ,
      {u : G | orderOf u = 2}.ncard = 7 + (b1 + 2 * b2 + 3 * b3 + 6 * b6 + 7 * b7) ∧
      (Subgroup.normalizer ((Q : Subgroup G) : Set G)).index =
        1 + (b0 + b1 + b2 + b3 + b6 + b7) ∧
      b2 = 0 ∧ b6 = 28 ∧ 3 * b3 + 168 = 168 * d ∧
      7 * b7 = 8 * {u : G | orderOf u = 2 ∧ u * y₀ * u⁻¹ = y₀⁻¹}.ncard ∧
      2 * c + 112 * (if {u : G | orderOf u = 2 ∧ u * y₀ * u⁻¹ = y₀⁻¹}.ncard = 0 then 0 else 1)
        + 112 = 112 * d ∧
      b1 = c + 168 * m := by
  classical
  have : Fintype G := Fintype.ofFinite G
  set H := Subgroup.normalizer ((Q : Subgroup G) : Set G) with hH
  set U := Finset.univ.filter (fun u : G => orderOf u = 2 ∧ u ∉ H)
  set Jk : ℕ → ℕ := fun k => (involutionsOf H k).ncard
  have hJk : ∀ k, Jk k = k * cosetCount H k := fun k => involutionsOf_ncard H k
  have hW : ∀ u ∈ U, _ := fun u hu => h.weights Q hH (Finset.mem_filter.mp hu).2.1
    (Finset.mem_filter.mp hu).2.2 (n := cosetInvolutions H (rightCoset H u)) rfl
  have S2 := h.sum_invOrd_two Q hH
  have S6 := h.sum_invOrd_six Q hH
  have S3 := h.sum_invOrd_three Q hH (fun X hX => (hd3 X hX).2)
  have S7 := h.sum_invOrd_seven Q hH hy₀H hy₀
  have Sk := h.sum_kap Q hH (fun X hX => (hd3 X hX).1)
  have Sk7 := h.sum_kap_mul_invOrd_seven Q hH hy₀H hy₀
  rw [Finset.sum_congr rfl (fun u hu => (hW u hu).2.1), Finset.sum_add_distrib, sum_ite_eq,
    sum_ite_eq] at S2
  rw [Finset.sum_congr rfl (fun u hu => (hW u hu).2.2.1), sum_ite_eq] at S6
  rw [Finset.sum_congr rfl (fun u hu => (hW u hu).2.2.2.1), Finset.sum_add_distrib, sum_ite_eq,
    sum_ite_eq] at S3
  rw [Finset.sum_congr rfl (fun u hu => (hW u hu).2.2.2.2.1), sum_ite_eq] at S7
  have hJ2 : Jk 2 = 0 := by simp only [Jk]; omega
  have hJ6 : Jk 6 = 168 := by simp only [Jk]; omega
  have hkap : ∀ u ∈ U, kap H u =
      (if cosetInvolutions H (rightCoset H u) = 1 ∧ (∃ g ∈ H, g ≠ 1 ∧ g * u = u * g) then 2
        else 0) + (if cosetInvolutions H (rightCoset H u) = 2 then kap H u else 0) +
        (if cosetInvolutions H (rightCoset H u) = 7 then kap H u else 0) := by
    intro u hu
    obtain ⟨h0, -, -, -, -, h1, h36⟩ := hW u hu
    rcases h0 with h0 | h0 | h0 | h0 | h0 <;> rw [h0]
    · obtain ⟨hk, hk2⟩ := h1 h0
      by_cases hC : ∃ g ∈ H, g ≠ 1 ∧ g * u = u * g
      · simp [hC, hk2.mpr hC]
      · simp only [hC, and_false, ite_false]
        rcases hk with hk | hk
        · simp [hk]
        · exact absurd (hk2.mp hk) hC
    · simp
    · simp [h36 (Or.inl h0)]
    · simp [h36 (Or.inr h0)]
    · simp
  rw [Finset.sum_congr rfl hkap, Finset.sum_add_distrib, Finset.sum_add_distrib,
    sum_ite_benderC, sum_ite_eq_zero H 2 _ hJ2, add_zero] at Sk
  have hk7 : ∀ u ∈ U, kap H u * invOrd H u 7 =
      6 * (if cosetInvolutions H (rightCoset H u) = 7 then kap H u else 0) := by
    intro u hu
    rw [(hW u hu).2.2.2.2.1]
    split_ifs <;> ring
  rw [Finset.sum_congr rfl hk7, ← Finset.mul_sum] at Sk7
  have hJ : {u : G | orderOf u = 2}.ncard = 7 + (Jk 1 + Jk 2 + Jk 3 + Jk 6 + Jk 7) := by
    have h1 := Set.ncard_inter_add_ncard_sdiff_eq_ncard {u : G | orderOf u = 2} (H : Set G)
    have h2 : ({u : G | orderOf u = 2} ∩ (H : Set G)).ncard = 7 := by
      rw [← h.ncard_involutions_normalizer Q]
      congr 1
    have h3 : ({u : G | orderOf u = 2} \ (H : Set G)).ncard = U.card := by
      rw [Set.ncard_eq_toFinset_card']
      congr 1
      ext u
      rw [Set.mem_toFinset]
      simp [U]
    have h4 : U.card = Jk 1 + Jk 2 + Jk 3 + Jk 6 + Jk 7 := by
      have : ∀ u ∈ U, (1 : ℕ) = (if cosetInvolutions H (rightCoset H u) = 1 then 1 else 0) +
          (if cosetInvolutions H (rightCoset H u) = 2 then 1 else 0) +
          (if cosetInvolutions H (rightCoset H u) = 3 then 1 else 0) +
          (if cosetInvolutions H (rightCoset H u) = 6 then 1 else 0) +
          (if cosetInvolutions H (rightCoset H u) = 7 then 1 else 0) := by
        intro u hu
        rcases (hW u hu).1 with h0 | h0 | h0 | h0 | h0 <;> simp [h0]
      rw [Finset.card_eq_sum_ones, Finset.sum_congr rfl this, Finset.sum_add_distrib,
        Finset.sum_add_distrib, Finset.sum_add_distrib, Finset.sum_add_distrib, sum_ite_eq,
        sum_ite_eq, sum_ite_eq, sum_ite_eq, sum_ite_eq]
      simp only [Jk, one_mul]
    rw [← h1, h2, h3, h4]
  have hcard : 168 ≤ Nat.card G := by
    rw [← h.card_normalizer_sylow'' Q]
    exact Nat.card_le_card_of_injective _ Subtype.val_injective
  have hI : H.index = 1 + (cosetCount H 0 + cosetCount H 1 + cosetCount H 2 + cosetCount H 3 +
      cosetCount H 6 + cosetCount H 7) := by
    rw [index_eq]
    congr 1
    have hsub : ({0, 1, 2, 3, 6, 7} : Finset ℕ) ⊆ Finset.range (Nat.card G + 1) := by
      intro k hk
      simp only [Finset.mem_insert, Finset.mem_singleton] at hk
      rw [Finset.mem_range]
      omega
    rw [← Finset.sum_subset hsub]
    · simp [Finset.sum_insert]
      ring
    · intro k _ hk
      simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hk
      have h0 : Jk k = 0 := by
        simp only [Jk]
        rw [Set.ncard_eq_zero (Set.toFinite _), Set.eq_empty_iff_forall_notMem]
        rintro u ⟨hu, huH, hnu⟩
        have := (hW u (by simp [U, mem_involutions.mp hu, huH])).1
        rw [hnu] at this
        omega
      rw [hJk] at h0
      rcases Nat.mul_eq_zero.mp h0 with h0 | h0
      · exact absurd h0 hk.1
      · exact h0
  obtain ⟨m, hm⟩ := exists_cosetCount_one_eq H
  rw [h.card_normalizer_sylow'' Q] at hm
  refine ⟨cosetCount H 0, cosetCount H 1, cosetCount H 2, cosetCount H 3, cosetCount H 6,
    cosetCount H 7, benderC H, m, ?_, hI, ?_, ?_, ?_, ?_, ?_, by rw [hm]; ring⟩
  · rw [hJ]
    simp only [hJk]
    ring
  · have := hJk 2
    omega
  · have := hJk 6
    omega
  · have := hJk 3
    have := hJk 6
    simp only [Jk] at *
    omega
  · have := hJk 7
    simp only [Jk] at *
    omega
  · simp only [Jk] at *
    omega

include h in
theorem card_eq : Nat.card G = 175560 := by
  classical
  have hs := h.isSimpleGroup
  obtain ⟨Q, -⟩ := h.exists_sylow_mem_t
  obtain ⟨d, hd13, hd3, hd5⟩ := h.exists_d
  obtain ⟨y₀, hy₀H, hy₀⟩ : ∃ y₀ ∈ Subgroup.normalizer ((Q : Subgroup G) : Set G),
      orderOf y₀ = 7 := by
    have h48 := h.ncard_orderOf_seven Q
    obtain ⟨y, hy⟩ := Set.nonempty_of_ncard_ne_zero (by rw [h48]; norm_num)
    exact ⟨y, hy.1, hy.2⟩
  obtain ⟨b0, b1, b2, b3, b6, b7, c, m, hJ, hI, hb2, hb6, hb3, hb7, hc, hm⟩ :=
    h.count_relations Q hd3 hy₀H hy₀
  have hG120 : {u : G | orderOf u = 2}.ncard * 120 = Nat.card G := h.ncard_involutions_mul
  have hG168 : 168 * (Subgroup.normalizer ((Q : Subgroup G) : Set G)).index = Nat.card G := by
    rw [← h.card_normalizer_sylow'' Q]
    exact Subgroup.card_mul_index _
  obtain ⟨P, hP⟩ := h.exists_card_odd (Or.inr rfl)
  have h5 : {u : G | orderOf u = 2}.ncard % 5 = d % 5 := by
    rw [ncard_involutions_mod_five hP, hd5 P hP]
  set r := {u : G | orderOf u = 2 ∧ u * y₀ * u⁻¹ = y₀⁻¹}.ncard with hr
  set J := {u : G | orderOf u = 2}.ncard with hJdef
  set I := (Subgroup.normalizer ((Q : Subgroup G) : Set G)).index with hIdef
  subst hb2 hb6
  have hGJ : 120 * J = 168 * I := by clear * - hG120 hG168; omega
  have h89 : Nat.card G ≠ 74760 := fun h0 => false_of_card_sylow (p := 89) (M := 840)
    (hp := ⟨by norm_num⟩) (by rw [h0]) (by norm_num) (by norm_num) divisors_840_89
  by_cases hr0 : r = 0
  ·
    simp only [hr0, ↓reduceIte] at hc
    have hb7' : b7 = 0 := by clear * - hb7 hr0; omega
    subst hb7'
    rcases arith_e0 hd13 (J := J) (I := I) (b0 := b0) (b3 := b3) (c := c) (m := m)
      (by clear * - hJ hm; omega) (by clear * - hI hm; omega) hb3 (by clear * - hc; omega) hGJ
      h5 with hJ1 | hJ1
    · exact (false_of_card_sylow (p := 73) (M := 840) (hp := ⟨by norm_num⟩)
        (by rw [← hG120, hJ1]) (by norm_num) (by norm_num) divisors_840_73).elim
    · exact absurd (by rw [← hG120, hJ1]) h89
  · simp only [hr0, ↓reduceIte] at hc
    have hd3' : d = 3 := by clear * - hc hd13; omega
    subst hd3'
    obtain ⟨hJr, hb0r⟩ := arith_e1 (J := J) (I := I) (b0 := b0) (b3 := b3) (b7 := b7) (c := c)
      (m := m) (r := r) (by clear * - hJ hm; omega) (by clear * - hI hm; omega) hb3 hb7
      (by clear * - hc; omega) hGJ
    obtain ⟨t', ht', ht'y⟩ : ∃ t', orderOf t' = 2 ∧ t' * y₀ * t'⁻¹ = y₀⁻¹ := by
      obtain ⟨t', ht'⟩ := Set.nonempty_of_ncard_ne_zero hr0
      exact ⟨t', ht'.1, ht'.2⟩
    have hy₀1 : y₀ ≠ 1 := fun h0 => by rw [h0, orderOf_one] at hy₀; omega
    have hy₀c : Nat.Coprime (orderOf y₀) 30 := by rw [hy₀]; norm_num
    have hrA : r = Nat.card (Subgroup.centralizer ({y₀} : Set G)) :=
      h.ncard_inverting_eq hy₀1 hy₀c ht' ht'y
    by_cases hr7 : r = 7
    · rw [hr7] at hJr hb0r
      rcases arith_r7 hJr hb0r (by clear * - h5; omega) with hJ1 | hJ1
      · exact absurd (by rw [← hG120, hJ1]) h89
      · rw [← hG120, hJ1]
    ·
      exfalso
      set A := Subgroup.centralizer ({y₀} : Set G)
      set N := Subgroup.normalizer ((A : Subgroup G) : Set G)
      set L := N ⊓ Subgroup.centralizer ({t'} : Set G)
      have hNA : Nat.card N = Nat.card A * Nat.card L := h.card_normalizer_eq hy₀1 hy₀c ht' ht'y
      have hidx : Nat.card A ∣ N.index - 1 := h.dvd_index_sub_one hy₀1 hy₀c ht' ht'y
      have ht'N : t' ∈ N := mem_normalizer_of_conj_mem fun a ha => by
        rw [h.inv_of_mem_centralizer hy₀1 hy₀c ht' ht'y a ha]
        exact A.inv_mem ha
      have hL120 : Nat.card L ∣ 120 := by
        rw [← h.card_centralizer_involution ht']
        exact Subgroup.card_dvd_of_le inf_le_right
      have hL2 : 2 ∣ Nat.card L := by
        rw [← ht']
        exact Subgroup.orderOf_dvd_natCard L ⟨ht'N, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl⟩
      have hGN := N.card_mul_index
      have h7A : 7 ∣ Nat.card A := by
        rw [← hy₀]
        exact Subgroup.orderOf_dvd_natCard A (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl)
      have hcop := h.coprime_card_centralizer hy₀1 hy₀c
      rw [← hrA] at hNA hidx h7A hcop
      exact arith_index (a := r) (k := Nat.card L) (I := N.index) h7A hr7 hcop hJr hb0r
        (by rw [← hNA, hGN, ← hG120]; ring) hidx hL120 hL2

end JankoHyp

end CFSG.Walter.J1
