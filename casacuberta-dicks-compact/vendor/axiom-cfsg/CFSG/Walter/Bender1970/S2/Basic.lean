/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S2/Basic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
import CFSG.Foundations.QuasisimpleMulEquiv
import CFSG.GroupTheory.LocalCores.Components
import CFSG.GroupTheory.LocalCores.Layer.CentralExtension
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.Walter.AStar.Basic
public import CFSG.Walter.AStar.CenterOdd
public import CFSG.Walter.AStar.Components
public import CFSG.Walter.AStar.N1
public import CFSG.Walter.AStar.Subnormal
public import CFSG.Walter.Defs
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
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
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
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
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.Nat.Even
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Ker
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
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
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Ring.Subring.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.ExponentialBounds
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Functor.Functorial
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Basic
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.EReal.Inv
public import Mathlib.Data.Fin.VecNotation
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Int.Notation
public import Mathlib.Data.Int.Order.Units
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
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
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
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
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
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
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.ExteriorPower.Basis
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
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
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Coalgebra.IsFrobenius
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.HopfAlgebra.Basic
public import Mathlib.RingTheory.Ideal.Basic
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
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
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
public import Mathlib.Tactic.Eqns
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
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.NumberTheory.ArithmeticFunction.Misc

public section

namespace CFSG.Walter

open CFSG.GorensteinWalter
open scoped MatrixGroups commutatorElement

@[expose] def IsTypeL2Even (L : Type*) [Group L] : Prop :=
  ∃ f : ℕ, 2 ≤ f ∧ Nonempty (L ≃* PSL(2, GaloisField 2 f))

@[expose] def IsTypeL2Odd (L : Type*) [Group L] : Prop :=
  ∃ p f : ℕ, ∃ _hp : Fact p.Prime, Odd p ∧ 0 < f ∧ 5 ≤ p ^ f ∧
    (p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) ∧ Nonempty (L ≃* PSL(2, GaloisField p f))

theorem isTypeL2_iff {L : Type*} [Group L] : IsTypeL2 L ↔ IsTypeL2Even L ∨ IsTypeL2Odd L :=
  Iff.rfl

theorem IsTypeL2.of_mulEquiv {A B : Type*} [Group A] [Group B] (e : A ≃* B) (h : IsTypeL2 A) :
    IsTypeL2 B := by
  rcases h with ⟨f, hf, ⟨φ⟩⟩ | ⟨p, f, hp, hpodd, hf, h5, h8, ⟨φ⟩⟩
  · exact Or.inl ⟨f, hf, ⟨e.symm.trans φ⟩⟩
  · exact Or.inr ⟨p, f, hp, hpodd, hf, h5, h8, ⟨e.symm.trans φ⟩⟩

theorem map_centralizer_mulEquiv {A B : Type*} [Group A] [Group B] (e : A ≃* B) (S : Set A) :
    (Subgroup.centralizer S).map e.toMonoidHom = Subgroup.centralizer (e '' S) := by
  ext y
  rw [Subgroup.mem_map_equiv, Subgroup.mem_centralizer_iff, Subgroup.mem_centralizer_iff]
  constructor
  · rintro h _ ⟨x, hx, rfl⟩
    have h' := h x hx
    apply e.symm.injective
    rw [map_mul, map_mul, MulEquiv.symm_apply_apply]
    exact h'
  · intro h x hx
    have h' := h (e x) ⟨x, hx, rfl⟩
    apply e.injective
    rw [map_mul, map_mul, MulEquiv.apply_symm_apply]
    exact h'

theorem map_centralizer_singleton_mulEquiv {A B : Type*} [Group A] [Group B] (e : A ≃* B)
    (a : A) : (Subgroup.centralizer ({a} : Set A)).map e.toMonoidHom =
      Subgroup.centralizer ({e a} : Set B) := by
  rw [map_centralizer_mulEquiv, Set.image_singleton]

theorem IsTypeJR.of_mulEquiv {A B : Type*} [Group A] [Group B] [Finite A] (e : A ≃* B)
    (h : IsTypeJR A) : IsTypeJR B := by
  obtain ⟨hs, hab, hc⟩ := h
  have : IsSimpleGroup A := hs
  refine ⟨e.symm.isSimpleGroup, hab.of_surjective (f := e.toMonoidHom) e.surjective, ?_⟩
  intro t ht
  have ht' : orderOf (e.symm t) = 2 := by rw [MulEquiv.orderOf_eq]; exact ht
  obtain ⟨hco, p, f, hp, L, hpodd, hf, h5, hLC, hLn, ⟨φ⟩, hCL⟩ := hc (e.symm t) ht'
  have hC : (Subgroup.centralizer ({e.symm t} : Set A)).map e.toMonoidHom =
      Subgroup.centralizer ({t} : Set B) := by
    rw [map_centralizer_singleton_mulEquiv, MulEquiv.apply_symm_apply]
  have hLC' : L.map e.toMonoidHom ≤ Subgroup.centralizer ({t} : Set B) :=
    hC ▸ Subgroup.map_mono hLC
  refine ⟨?_, p, f, hp, L.map e.toMonoidHom, hpodd, hf, h5, hLC', ?_, ⟨?_⟩, ?_⟩
  · rw [← hC]
    exact (OrderIso.isCoatom_iff (MulEquiv.mapSubgroup e) _).mpr hco
  · rw [Subgroup.normal_subgroupOf_iff_le_normalizer hLC', ← hC,
      ← Subgroup.map_equiv_normalizer_eq]
    exact Subgroup.map_mono ((Subgroup.normal_subgroupOf_iff_le_normalizer hLC).mp hLn)
  · exact (L.equivMapOfInjective e.toMonoidHom e.injective).symm.trans φ
  · rw [← hC, Subgroup.coe_map, MulEquiv.coe_toMonoidHom, ← map_centralizer_mulEquiv,
      ← Subgroup.map_inf_eq _ _ _ e.injective, hCL, MonoidHom.map_zpowers,
      MulEquiv.coe_toMonoidHom, MulEquiv.apply_symm_apply]

theorem isQuasisimple_of_mulEquiv' {A B : Type*} [Group A] [Group B] (e : A ≃* B)
    (hA : GorensteinWalter.IsQuasisimple A) : GorensteinWalter.IsQuasisimple B := by
  obtain ⟨hnt, hp, hs⟩ := hA
  have hc : (Subgroup.center A).map (e : A →* B) = Subgroup.center B := Subgroup.map_center_eq e
  let e' : A ⧸ Subgroup.center A ≃* B ⧸ Subgroup.center B := QuotientGroup.congr _ _ e hc
  refine ⟨e.symm.toEquiv.nontrivial, ?_, e'.symm.isSimpleGroup⟩
  rw [commutator_def] at hp ⊢
  rw [← Subgroup.map_top_of_surjective (e : A →* B) e.surjective, ← Subgroup.map_commutator, hp]

theorem IsQuasisimple.exists_mul_ne_mul {Q : Type*} [Group Q]
    (hQ : GorensteinWalter.IsQuasisimple Q) :
    ∃ a b : Q ⧸ Subgroup.center Q, a * b ≠ b * a := by
  by_contra h
  push Not at h
  obtain ⟨hnt, hperf, -⟩ := hQ
  have hle : commutator Q ≤ Subgroup.center Q := by
    rw [commutator_def, Subgroup.commutator_le]
    intro x _ y _
    rw [← QuotientGroup.eq_one_iff, ← QuotientGroup.mk'_apply, map_commutatorElement,
      commutatorElement_eq_one_iff_mul_comm]
    exact h _ _
  rw [hperf] at hle
  have hbot : commutator Q = ⊥ := by
    rw [commutator_def, Subgroup.commutator_eq_bot_iff_le_centralizer]
    intro x _
    rw [Subgroup.mem_centralizer_iff]
    intro y _
    exact (Subgroup.mem_center_iff.mp (hle (Subgroup.mem_top y)) x).symm
  rw [hperf] at hbot
  obtain ⟨a, b, hab⟩ := hnt
  exact hab ((Subgroup.mem_bot.mp (hbot ▸ Subgroup.mem_top a)).trans
    (Subgroup.mem_bot.mp (hbot ▸ Subgroup.mem_top b)).symm)

theorem IsQuasisimple.two_dvd_card {Q : Type*} [Group Q] [Finite Q]
    (hQ : GorensteinWalter.IsQuasisimple Q) :
    2 ∣ Nat.card Q := by
  have : IsSimpleGroup (Q ⧸ Subgroup.center Q) := hQ.2.2
  exact (even_card_of_isSimpleGroup (IsQuasisimple.exists_mul_ne_mul hQ)).two_dvd.trans
    (Subgroup.card_quotient_dvd_card _)

theorem odd_card_center_of_isQuasisimple {Q : Type*} [Group Q] [Finite Q]
    (hQ : GorensteinWalter.IsQuasisimple Q)
    (hab : HasAbelianSylowTwo Q) : Odd (Nat.card (Subgroup.center Q)) :=
  odd_card_center_of_perfect hQ.2.1 hab

theorem commutatorElement_mul_left_of_commute' {G : Type*} [Group G] {a c y : G}
    (h : Commute c y) : ⁅a * c, y⁆ = ⁅a, y⁆ := by
  rw [commutatorElement_def, commutatorElement_def, mul_inv_rev]
  calc a * c * y * (c⁻¹ * a⁻¹) * y⁻¹ = a * (c * y * c⁻¹) * a⁻¹ * y⁻¹ := by group
    _ = a * y * a⁻¹ * y⁻¹ := by rw [h.eq, mul_inv_cancel_right]

theorem commutatorElement_mul_right_of_commute' {G : Type*} [Group G] {x b d : G}
    (h : Commute d x) : ⁅x, b * d⁆ = ⁅x, b⁆ := by
  rw [commutatorElement_def, commutatorElement_def, mul_inv_rev]
  calc x * (b * d) * x⁻¹ * (d⁻¹ * b⁻¹) = x * b * (d * x⁻¹ * d⁻¹) * b⁻¹ := by group
    _ = x * b * x⁻¹ * b⁻¹ := by rw [h.inv_right.eq, mul_inv_cancel_right]

theorem mem_centralizer_of_commutator_mem_center {G : Type*} [Group G] {K : Subgroup G}
    (hK : commutator K = ⊤) {c : G}
    (hc : ∀ x ∈ K, c * x * c⁻¹ * x⁻¹ ∈ (Subgroup.center K).map K.subtype) :
    c ∈ Subgroup.centralizer (K : Set G) := by
  have hcz : ∀ x ∈ K, ∃ z ∈ K, c * x * c⁻¹ = z * x ∧ ∀ y ∈ K, z * y = y * z := by
    intro x hx
    obtain ⟨z, hz, hzx⟩ := hc x hx
    refine ⟨z, z.2, ?_, fun y hy => ?_⟩
    · rw [Subgroup.coe_subtype] at hzx
      rw [hzx, inv_mul_cancel_right]
    · exact congrArg Subtype.val ((Subgroup.mem_center_iff.mp hz ⟨y, hy⟩).symm)
  set A : Subgroup K := (Subgroup.centralizer ({c} : Set G)).subgroupOf K
  have hA : (⊤ : Subgroup K) ≤ A := by
    rw [← hK, commutator_def, Subgroup.commutator_le]
    intro x _ y _
    rw [Subgroup.mem_subgroupOf, Subgroup.mem_centralizer_iff]
    intro h hh
    rw [Set.mem_singleton_iff.mp hh]
    change c * ⁅(x : G), (y : G)⁆ = ⁅(x : G), (y : G)⁆ * c
    obtain ⟨z, hzK, hzx0, hz⟩ := hcz x x.2
    obtain ⟨w, hwK, hwy0, hw⟩ := hcz y y.2
    have h1 : c * ⁅(x : G), (y : G)⁆ * c⁻¹ = ⁅z * (x : G), w * (y : G)⁆ := by
      rw [← hzx0, ← hwy0]
      group
    have hzw : Commute z w := hz w hwK
    have hzy : Commute z y := hz y y.2
    have hzx : Commute z x := hz x x.2
    have hwx : Commute w x := hw x x.2
    have hwy : Commute w y := hw y y.2
    have h2 : ⁅z * (x : G), w * (y : G)⁆ = ⁅(x : G), (y : G)⁆ := by
      rw [hzx.eq, hwy.eq, commutatorElement_mul_left_of_commute' (hzy.mul_right hzw),
        commutatorElement_mul_right_of_commute' hwx]
    have h3 := h1.trans h2
    calc c * ⁅(x : G), (y : G)⁆ = c * ⁅(x : G), (y : G)⁆ * c⁻¹ * c := by group
      _ = ⁅(x : G), (y : G)⁆ * c := by rw [h3]
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  have hxA := hA (Subgroup.mem_top ⟨x, hx⟩)
  rw [Subgroup.mem_subgroupOf, Subgroup.mem_centralizer_iff] at hxA
  exact (hxA c rfl).symm

section Components

variable {Y : Type*} [Group Y] [Finite Y]

theorem sylow_le_normalizer_of_isComponentOf' (hY : HasAbelianSylowTwo Y) (S : Sylow 2 Y)
    {K : Subgroup Y} (hK : IsComponentOf K ⊤) :
    (S : Subgroup Y) ≤ Subgroup.normalizer (K : Set Y) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hodd := odd_card_center_of_isQuasisimple hK.2.2 (hY.subgroup K)
  have hS := hY S
  have hKc : CFSG.IsComponent K := (isComponent_iff_isComponentOf_top K).mpr hK
  obtain ⟨⟨t, htS, htK⟩, ht1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp
    (sylow_inf_ne_bot_of_isSubnormal S (isSubnormal_of_isComponentOf hK)
      (IsQuasisimple.two_dvd_card hK.2.2))
  have ht1' : t ≠ 1 := fun h => ht1 (Subtype.ext h)
  intro s hs
  rw [Subgroup.mem_normalizer_iff]
  set K' := K.map (MulAut.conj s).toMonoidHom with hK'
  have hK'c : CFSG.IsComponent K' :=
    CFSG.LocalCores.isComponent_map_mulEquiv (MulAut.conj s) hKc
  rcases CFSG.LocalCores.distinct_components_commute hKc hK'c with heq | hcomm
  · intro h
    constructor
    · intro hh
      rw [heq]
      exact ⟨h, hh, MulAut.conj_apply s h⟩
    · intro hh
      rw [heq] at hh
      obtain ⟨k, hk, hkeq⟩ := hh
      rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at hkeq
      have : k = h := by simpa using hkeq
      rwa [← this]
  · exfalso
    have hst : s * t * s⁻¹ = t := by
      rw [setLike_mul_comm hs htS, mul_inv_cancel_right]
    have htK' : t ∈ K' := ⟨t, htK, by rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, hst]⟩
    have hcent : (⟨t, htK⟩ : K) ∈ Subgroup.center K := by
      rw [Subgroup.mem_center_iff]
      intro k
      apply Subtype.ext
      have hkC := Subgroup.commutator_eq_bot_iff_le_centralizer.mp hcomm k.2
      exact ((Subgroup.mem_centralizer_iff.mp hkC) t htK').symm
    obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp S.isPGroup) ⟨t, htS⟩
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [pow_zero, orderOf_eq_one_iff] at hk
      exact ht1' (congrArg Subtype.val hk)
    have h2 : 2 ∣ orderOf (⟨⟨t, htK⟩, hcent⟩ : Subgroup.center K) := by
      rw [Subgroup.orderOf_mk, Subgroup.orderOf_mk]
      rw [Subgroup.orderOf_mk] at hk
      rw [hk]
      exact dvd_pow_self 2 hk0
    exact (Nat.not_even_iff_odd.mpr hodd)
      (even_iff_two_dvd.mpr (h2.trans (orderOf_dvd_natCard _)))

theorem le_normalizer_of_isPGroup_of_isComponentOf (hY : HasAbelianSylowTwo Y) {P : Subgroup Y}
    (hP : IsPGroup 2 P) {K : Subgroup Y} (hK : IsComponentOf K ⊤) :
    P ≤ Subgroup.normalizer (K : Set Y) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨S, hS⟩ := hP.exists_le_sylow
  exact hS.trans (sylow_le_normalizer_of_isComponentOf' hY S hK)

end Components

section Inner

variable {Y : Type} [Group Y] [Finite Y]

theorem exists_inner_of_isQuasisimple (hY : HasAbelianSylowTwo Y) (K : Subgroup Y)
    (hK : GorensteinWalter.IsQuasisimple K) (S : Sylow 2 Y)
    (hSK : (S : Subgroup Y) ≤ Subgroup.normalizer (K : Set Y)) :
    ∀ s ∈ (S : Subgroup Y), ∃ k ∈ K, ∀ x ∈ K, s * x * s⁻¹ = k * x * k⁻¹ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set H : Subgroup Y := K ⊔ (S : Subgroup Y) with hH
  have hKH : K ≤ H := le_sup_left
  have hSH : (S : Subgroup Y) ≤ H := le_sup_right
  have hHN : H ≤ Subgroup.normalizer (K : Set Y) := sup_le Subgroup.le_normalizer hSK
  set K' : Subgroup H := K.subgroupOf H with hK'
  have hK'n : K'.Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hKH).mpr hHN
  set S' : Sylow 2 H := S.subtype hSH with hS'
  set C : Subgroup H := Subgroup.centralizer (K' : Set H) with hC
  have : C.Normal := Subgroup.normal_centralizer
  set π : H →* H ⧸ C := QuotientGroup.mk' C with hπdef
  have hπ : Function.Surjective π := QuotientGroup.mk'_surjective C
  set SW : Sylow 2 (H ⧸ C) := S'.mapSurjective hπ with hSW
  set LW : Subgroup (H ⧸ C) := K'.map π with hLW
  let eK : K' ≃* K := Subgroup.subgroupOfEquivOfLe hKH
  have hK'q : GorensteinWalter.IsQuasisimple K' := isQuasisimple_of_mulEquiv' eK.symm hK
  set ψ : K' →* H ⧸ C := π.comp K'.subtype with hψ
  have hψker : ψ.ker = Subgroup.center K' := by
    ext x
    rw [MonoidHom.mem_ker, hψ, MonoidHom.comp_apply, hπdef, QuotientGroup.mk'_apply,
      QuotientGroup.eq_one_iff, Subgroup.mem_center_iff, hC, Subgroup.mem_centralizer_iff]
    constructor
    · intro hx g
      exact Subtype.ext (hx g g.2)
    · intro hx g hg
      exact congrArg Subtype.val (hx ⟨g, hg⟩)
  have hψrange : ψ.range = LW := by
    rw [hψ, MonoidHom.range_comp, Subgroup.range_subtype]
  let eL : LW ≃* K' ⧸ Subgroup.center K' :=
    (MulEquiv.subgroupCongr hψrange).symm.trans
      ((QuotientGroup.quotientKerEquivRange ψ).symm.trans
        (QuotientGroup.quotientMulEquivOfEq hψker))
  have : IsSimpleGroup (K' ⧸ Subgroup.center K') := hK'q.2.2
  have : IsSimpleGroup LW := eL.isSimpleGroup
  have hLWnonab : ∃ a b : LW, a * b ≠ b * a := by
    obtain ⟨a, b, hab⟩ := IsQuasisimple.exists_mul_ne_mul hK'q
    refine ⟨eL.symm a, eL.symm b, fun h => hab ?_⟩
    simpa using congrArg eL h
  have : LW.Normal := hK'n.map π hπ
  have hCW : Subgroup.centralizer (LW : Set (H ⧸ C)) = ⊥ := by
    rw [eq_bot_iff]
    intro w hw
    obtain ⟨h, rfl⟩ := hπ w
    rw [Subgroup.mem_bot, hπdef, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
    apply mem_centralizer_of_commutator_mem_center hK'q.2.1
    intro k hk
    have h1 := (Subgroup.mem_centralizer_iff.mp hw) (π k) ⟨k, hk, rfl⟩
    have hc1 : h * k * h⁻¹ * k⁻¹ ∈ C := by
      rw [← QuotientGroup.eq_one_iff, ← QuotientGroup.mk'_apply, ← hπdef]
      simp only [map_mul, map_inv]
      rw [← h1]
      group
    have hc2 : h * k * h⁻¹ * k⁻¹ ∈ K' := K'.mul_mem (hK'n.conj_mem k hk h) (K'.inv_mem hk)
    refine ⟨⟨_, hc2⟩, ?_, rfl⟩
    change (⟨_, hc2⟩ : K') ∈ Subgroup.center K'
    rw [← hψker, MonoidHom.mem_ker, hψ, MonoidHom.comp_apply, Subgroup.coe_subtype, hπdef,
      QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
    exact hc1
  have hsup : LW ⊔ (SW : Subgroup (H ⧸ C)) = ⊤ := by
    rw [hSW, Sylow.coe_mapSurjective, hLW, ← Subgroup.map_sup, hS', Sylow.coe_subtype, hK',
      ← Subgroup.subgroupOf_sup hKH hSH, ← hH, Subgroup.subgroupOf_self,
      Subgroup.map_top_of_surjective _ hπ]
  have hSWab : IsMulCommutative (SW : Subgroup (H ⧸ C)) := by
    rw [hSW, Sylow.coe_mapSurjective]
    have : IsMulCommutative (S' : Subgroup H) := by
      rw [hS', Sylow.coe_subtype]
      have := hY S
      exact Subgroup.comap_injective_isMulCommutative (S : Subgroup Y) H.subtype_injective
    exact Subgroup.map_isMulCommutative _ _
  have hmain := sylow_le_of_centralizer_eq_bot SW hSWab LW hLWnonab hCW hsup
  intro s hs
  have hs' : (⟨s, hSH hs⟩ : H) ∈ (S' : Subgroup H) := by
    rw [hS', Sylow.coe_subtype, Subgroup.mem_subgroupOf]
    exact hs
  have hmem : π ⟨s, hSH hs⟩ ∈ LW := by
    apply hmain
    rw [hSW, Sylow.coe_mapSurjective]
    exact ⟨_, hs', rfl⟩
  obtain ⟨k', hk', hk'eq⟩ := hmem
  have hkc : k'⁻¹ * ⟨s, hSH hs⟩ ∈ C := QuotientGroup.eq.mp hk'eq
  refine ⟨(k' : Y), Subgroup.mem_subgroupOf.mp hk', ?_⟩
  intro x hx
  have h' := congrArg Subtype.val ((Subgroup.mem_centralizer_iff.mp hkc) ⟨x, hKH hx⟩
    (Subgroup.mem_subgroupOf.mpr hx))
  simp only [Subgroup.coe_mul, InvMemClass.coe_inv] at h'
  calc s * x * s⁻¹ = (k' : Y) * ((k' : Y)⁻¹ * s * x) * s⁻¹ := by group
    _ = (k' : Y) * (x * ((k' : Y)⁻¹ * s)) * s⁻¹ := by rw [h']
    _ = (k' : Y) * x * (k' : Y)⁻¹ := by group

theorem exists_inner_of_isComponentOf (hY : HasAbelianSylowTwo Y) (S : Sylow 2 Y)
    {K : Subgroup Y} (hK : IsComponentOf K ⊤) {s : Y} (hs : s ∈ (S : Subgroup Y)) :
    ∃ k ∈ K, ∀ x ∈ K, s * x * s⁻¹ = k * x * k⁻¹ :=
  exists_inner_of_isQuasisimple hY K hK.2.2 S (sylow_le_normalizer_of_isComponentOf' hY S hK) s hs

theorem exists_inner_of_isPGroup (hY : HasAbelianSylowTwo Y) {P : Subgroup Y}
    (hP : IsPGroup 2 P) {K : Subgroup Y} (hK : IsComponentOf K ⊤) {s : Y} (hs : s ∈ P) :
    ∃ k ∈ K, ∀ x ∈ K, s * x * s⁻¹ = k * x * k⁻¹ := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨S, hS⟩ := hP.exists_le_sylow
  exact exists_inner_of_isComponentOf hY S hK (hS hs)

theorem exists_mem_componentLayerOf_conj_eq' (hY : HasAbelianSylowTwo Y) (S : Sylow 2 Y) {s : Y}
    (hs : s ∈ (S : Subgroup Y)) :
    ∃ e ∈ componentLayerOf (⊤ : Subgroup Y), ∀ K : Subgroup Y, IsComponentOf K ⊤ →
      ∀ x ∈ K, e * x * e⁻¹ = s * x * s⁻¹ := by
  classical
  have hinner : ∀ K : Subgroup Y, IsComponentOf K ⊤ →
      ∃ k ∈ K, ∀ x ∈ K, s * x * s⁻¹ = k * x * k⁻¹ := fun K hK =>
    exists_inner_of_isComponentOf hY S hK hs
  have hfin : Set.Finite {K : Subgroup Y | IsComponentOf K ⊤} := Set.toFinite _
  suffices h : ∀ F : Finset (Subgroup Y), (∀ K ∈ F, IsComponentOf K ⊤) →
      ∃ e ∈ (⨆ K ∈ F, K), ∀ K ∈ F, ∀ x ∈ K, e * x * e⁻¹ = s * x * s⁻¹ by
    obtain ⟨e, he, hconj⟩ := h hfin.toFinset (fun K hK => hfin.mem_toFinset.mp hK)
    refine ⟨e, ?_, fun K hK => hconj K (hfin.mem_toFinset.mpr hK)⟩
    have hle : (⨆ K ∈ hfin.toFinset, K) ≤ componentLayerOf (⊤ : Subgroup Y) :=
      iSup₂_le fun K hK => le_sSup (hfin.mem_toFinset.mp hK)
    exact hle he
  intro F
  induction F using Finset.induction_on with
  | empty =>
    intro _
    exact ⟨1, one_mem _, fun K hK => absurd hK (Finset.notMem_empty K)⟩
  | insert K₀ F hK₀F ih =>
    intro hF
    obtain ⟨e', he', hconj'⟩ := ih (fun K hK => hF K (Finset.mem_insert_of_mem hK))
    have hK₀ := hF K₀ (Finset.mem_insert_self K₀ F)
    obtain ⟨k₀, hk₀, hk₀conj⟩ := hinner K₀ hK₀
    have hcommF : ∀ K ∈ F, K ≤ Subgroup.centralizer (K₀ : Set Y) := by
      intro K hK
      rcases CFSG.LocalCores.distinct_components_commute
          ((isComponent_iff_isComponentOf_top K).mpr (hF K (Finset.mem_insert_of_mem hK)))
          ((isComponent_iff_isComponentOf_top K₀).mpr hK₀) with h | h
      · exact absurd (h ▸ hK) hK₀F
      · exact Subgroup.commutator_eq_bot_iff_le_centralizer.mp h
    have he'C : e' ∈ Subgroup.centralizer (K₀ : Set Y) := (iSup₂_le hcommF) he'
    refine ⟨e' * k₀, ?_, ?_⟩
    · apply mul_mem
      · have hle : (⨆ K ∈ F, K) ≤ (⨆ K ∈ insert K₀ F, K) :=
          iSup₂_le fun K hK => le_iSup₂ (f := fun K (_ : K ∈ insert K₀ F) => K) K
            (Finset.mem_insert_of_mem hK)
        exact hle he'
      · exact (le_iSup₂ (f := fun K (_ : K ∈ insert K₀ F) => K) K₀
          (Finset.mem_insert_self K₀ F)) hk₀
    · intro K hK x hx
      rcases Finset.mem_insert.mp hK with rfl | hKF
      · rw [hk₀conj x hx]
        have hy : k₀ * x * k₀⁻¹ ∈ K := mul_mem (mul_mem hk₀ hx) (inv_mem hk₀)
        have hc := (Subgroup.mem_centralizer_iff.mp he'C) _ hy
        calc e' * k₀ * x * (e' * k₀)⁻¹ = e' * (k₀ * x * k₀⁻¹) * e'⁻¹ := by group
          _ = k₀ * x * k₀⁻¹ := by rw [← hc, mul_inv_cancel_right]
      · have hxC := hcommF K hKF hx
        have hc := (Subgroup.mem_centralizer_iff.mp hxC) k₀ hk₀
        calc e' * k₀ * x * (e' * k₀)⁻¹ = e' * (k₀ * x * k₀⁻¹) * e'⁻¹ := by group
          _ = e' * x * e'⁻¹ := by rw [hc, mul_inv_cancel_right]
          _ = s * x * s⁻¹ := hconj' K hKF x hx

end Inner

section AStar

variable {X : Type*} [Group X] [Finite X]

theorem IsAStar.component_image (hX : IsAStar X) {K : Subgroup X} (hK : IsComponentOf K ⊤) :
    IsComponentOf (K.map (QuotientGroup.mk' (pPrimeCore 2 X))) ⊤ ∧
      Subgroup.center K = (pPrimeCore 2 X).subgroupOf K ∧
      Nonempty (K ⧸ Subgroup.center K ≃* K.map (QuotientGroup.mk' (pPrimeCore 2 X))) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set O := pPrimeCore 2 X with hO
  set q := QuotientGroup.mk' O with hq
  set Kb := K.map q with hKbdef
  have hOodd : Odd (Nat.card O) := Nat.coprime_two_left.mp pPrimeCore_coprime_card
  have hnle : ¬ K ≤ q.ker := by
    intro h
    rw [hq, QuotientGroup.ker_mk'] at h
    have h2 := (IsQuasisimple.two_dvd_card hK.2.2).trans (Subgroup.card_dvd_of_le h)
    exact (Nat.not_even_iff_odd.mpr hOodd) (even_iff_two_dvd.mpr h2)
  have hKc : CFSG.IsComponent K := (isComponent_iff_isComponentOf_top K).mpr hK
  have hKbc : CFSG.IsComponent Kb :=
    ⟨CFSG.LocalCores.isQuasisimple_map hKc.1 q hnle,
      hKc.2.map (QuotientGroup.mk'_surjective O)⟩
  have hKb : IsComponentOf Kb ⊤ := (isComponent_iff_isComponentOf_top Kb).mp hKbc
  obtain ⟨hZb, -⟩ := hX.2.2 Kb hKb
  set φ := q.subgroupMap K with hφdef
  have hφ : Function.Surjective φ := q.subgroupMap_surjective K
  have hker : φ.ker = O.subgroupOf K := by
    ext x
    rw [MonoidHom.mem_ker, Subgroup.mem_subgroupOf]
    constructor
    · intro h
      exact (QuotientGroup.eq_one_iff _).mp (congrArg Subtype.val h)
    · intro h
      exact Subtype.ext ((QuotientGroup.eq_one_iff _).mpr h)
  have hcenter : Subgroup.center K = O.subgroupOf K := by
    apply le_antisymm
    · intro z hz
      rw [← hker, MonoidHom.mem_ker]
      have h1 : φ z ∈ Subgroup.center Kb := Subgroup.map_center_le_center hφ ⟨z, hz, rfl⟩
      rw [hZb, Subgroup.mem_bot] at h1
      exact h1
    · rcases CFSG.LocalCores.quasisimple_normal_subgroups hKc.1 (N := O.subgroupOf K)
        inferInstance with h | h
      · exfalso
        apply hnle
        rw [hq, QuotientGroup.ker_mk']
        intro x hx
        have h1 : (⟨x, hx⟩ : K) ∈ O.subgroupOf K := h ▸ Subgroup.mem_top _
        exact h1
      · exact h
  exact ⟨hKb, hcenter, ⟨(QuotientGroup.quotientMulEquivOfEq (hcenter.trans hker.symm)).trans
    (QuotientGroup.quotientKerEquivOfSurjective φ hφ)⟩⟩

theorem IsAStar.center_le_pPrimeCore (hX : IsAStar X) {K : Subgroup X}
    (hK : IsComponentOf K ⊤) : (Subgroup.center K).map K.subtype ≤ pPrimeCore 2 X := by
  rw [(hX.component_image hK).2.1]
  rintro _ ⟨x, hx, rfl⟩
  exact hx

theorem IsAStar.isTypeL2_or_isTypeJR (hX : IsAStar X) {K : Subgroup X}
    (hK : IsComponentOf K ⊤) :
    IsTypeL2 (K ⧸ Subgroup.center K) ∨ IsTypeJR (K ⧸ Subgroup.center K) := by
  obtain ⟨hKb, -, ⟨e⟩⟩ := hX.component_image hK
  rcases (hX.2.2 _ hKb).2 with h | h
  · exact Or.inl (h.of_mulEquiv e.symm)
  · exact Or.inr (h.of_mulEquiv e.symm)

end AStar

end CFSG.Walter
