/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S3/FStar.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.GroupTheory.SubnormalJoin
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarCommute
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Bender1970.S2.Subnormal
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
public import Mathlib.Algebra.BigOperators.Ring.Nat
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
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.MinimalAxioms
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
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.End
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
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Nontrivial.Defs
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
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.CardEmbedding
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
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.Quaternion
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Center
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Center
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SesquilinearForm
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.ToLinearEquiv
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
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
public import Mathlib.RingTheory.RootsOfUnity.Basic
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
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
public import Mathlib.Tactic.Measurability.Init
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
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.Walter

open CFSG.GorensteinWalter

universe u

variable {G : Type u} [Group G]

theorem isSubnormal_subgroupOf_of_le {K Y A : Subgroup G} (hKY : K ≤ Y) (hYA : Y ≤ A)
    (hK : (K.subgroupOf A).IsSubnormal) : (K.subgroupOf Y).IsSubnormal := by
  have h1 := isSubnormal_subgroupOf_of_subnormal_of_le (Subgroup.subgroupOf_mono A hKY) hK
  let ψ : Y →* (Y.subgroupOf A) :=
    { toFun := fun y => ⟨⟨y, hYA y.2⟩, y.2⟩, map_one' := rfl, map_mul' := fun _ _ => rfl }
  convert h1.comap ψ using 1
  ext y
  exact Iff.rfl

theorem isSubnormal_subgroupOf_of_isNormalIn {A B : Subgroup G} (h : IsNormalIn A B) :
    (A.subgroupOf B).IsSubnormal :=
  isSubnormal_subgroupOf_of_le_normalizer h.1 (le_normalizer_of_isNormalIn h)

theorem isSubnormal_subgroupOf_of_isSubnormal_generalizedFitting {S A : Subgroup G}
    (hSF : S ≤ generalizedFittingSubgroupOf A)
    (hS : (S.subgroupOf (generalizedFittingSubgroupOf A)).IsSubnormal) :
    (S.subgroupOf A).IsSubnormal :=
  fstar_isSubnormal_subgroupOf_of_subnormal_subgroupOf_normal hSF hS
    (generalizedFittingSubgroupOf_le A) (generalizedFittingSubgroupOf_isNormalIn A)

variable [Finite G]

theorem fittingSubgroupOf_le_of_isSubnormal {A S : Subgroup G} (hSA : S ≤ A)
    (hS : (S.subgroupOf A).IsSubnormal) :
    CFSG.fittingSubgroupOf S ≤ CFSG.fittingSubgroupOf A := by
  classical
  rcases (Subgroup.IsSubnormal.isSubnormal_iff (G := ↥A) (H := S.subgroupOf A)).1 hS with
    ⟨n, f, hmono, hnorm, hf0, hfn⟩
  have hmain : ∀ i : ℕ, i ≤ n →
      CFSG.fittingSubgroupOf S ≤ CFSG.fittingSubgroupOf ((f i).map A.subtype) := by
    intro i hi
    induction i with
    | zero =>
      have hK0 : (f 0).map A.subtype = S := by
        rw [hf0]
        exact Subgroup.map_subgroupOf_eq_of_le hSA
      rw [hK0]
    | succ i ih =>
      set Ni : Subgroup G := (f i).map A.subtype
      set Nip : Subgroup G := (f (i + 1)).map A.subtype
      have hNiNip : IsNormalIn Ni Nip := by
        refine ⟨Subgroup.map_mono (f := A.subtype) (hmono (Nat.le_succ i)), ?_⟩
        intro a ha x hx
        rcases (Subgroup.mem_map).1 hx with ⟨x0, hx0, rfl⟩
        rcases (Subgroup.mem_map).1 ha with ⟨a0, ha0, rfl⟩
        have hconj : a0 * x0 * a0⁻¹ ∈ f i :=
          (Subgroup.normal_subgroupOf_iff (hmono (Nat.le_succ i))).mp (hnorm i)
            x0 a0 hx0 ha0
        exact Subgroup.mem_map.mpr ⟨a0 * x0 * a0⁻¹, hconj, by simp [mul_assoc]⟩
      have hFnorm : IsNormalIn (CFSG.fittingSubgroupOf Ni) Nip :=
        fstar_characteristic_subgroupOf_map_normal_in (F := Ni)
          (K := CFSG.fittingSubgroup ↥Ni) inferInstance hNiNip
      have hFleF' : CFSG.fittingSubgroupOf Ni ≤ CFSG.fittingSubgroupOf Nip :=
        le_fittingSubgroupOf_of_isNormalIn_nilpotent
          (fun x hx => hNiNip.1 (Subgroup.map_subtype_le _ hx)) hFnorm
          (CFSG.fittingSubgroupOf_isNilpotent Ni)
      exact (ih (Nat.le_of_succ_le hi)).trans hFleF'
  have htop : (f n).map A.subtype = A := by
    rw [hfn]
    ext x
    simp
  exact (hmain n le_rfl).trans (le_of_eq (by rw [htop]))

omit [Finite G] in
theorem fittingSubgroupOf_eq_self_of_isNilpotent {S : Subgroup G} (hS : Group.IsNilpotent S) :
    CFSG.fittingSubgroupOf S = S := by
  have h : CFSG.fittingSubgroup S = ⊤ := CFSG.fitting_eq_top_of_nilpotent S
  rw [CFSG.fittingSubgroupOf, h, ← MonoidHom.range_eq_map, Subgroup.range_subtype]

theorem le_fittingSubgroupOf_of_isSubnormal {A S : Subgroup G} (hSA : S ≤ A)
    (hS : (S.subgroupOf A).IsSubnormal) (hSn : Group.IsNilpotent S) :
    S ≤ CFSG.fittingSubgroupOf A := by
  calc S = CFSG.fittingSubgroupOf S := (fittingSubgroupOf_eq_self_of_isNilpotent hSn).symm
    _ ≤ CFSG.fittingSubgroupOf A := fittingSubgroupOf_le_of_isSubnormal hSA hS

omit [Finite G] in
theorem isComponentOf_of_isSubnormal {A S K : Subgroup G} (hSA : S ≤ A)
    (hS : (S.subgroupOf A).IsSubnormal) (hK : IsComponentOf K S) : IsComponentOf K A :=
  ⟨hK.1.trans hSA, isSubnormal_subgroupOf_trans hK.1 hK.2.1 hS, hK.2.2⟩

omit [Finite G] in
theorem componentLayerOf_le_of_isSubnormal {A S : Subgroup G} (hSA : S ≤ A)
    (hS : (S.subgroupOf A).IsSubnormal) : componentLayerOf S ≤ componentLayerOf A :=
  sSup_le fun _ hK => le_sSup (isComponentOf_of_isSubnormal hSA hS hK)

theorem generalizedFittingSubgroupOf_le_of_isSubnormal {A S : Subgroup G} (hSA : S ≤ A)
    (hS : (S.subgroupOf A).IsSubnormal) :
    generalizedFittingSubgroupOf S ≤ generalizedFittingSubgroupOf A :=
  sup_le_sup (fittingSubgroupOf_le_of_isSubnormal hSA hS)
    (componentLayerOf_le_of_isSubnormal hSA hS)

omit [Finite G] in
theorem isNilpotent_of_le {K F : Subgroup G} (hF : Group.IsNilpotent F) (hKF : K ≤ F) :
    Group.IsNilpotent K :=
  Group.nilpotent_of_surjective (Subgroup.subgroupOfEquivOfLe hKF).toMonoidHom
    (Subgroup.subgroupOfEquivOfLe hKF).surjective

theorem componentLayerOf_le_sup_centralizer {A V : Subgroup G} (hVA : V ≤ A)
    (hV : (V.subgroupOf A).IsSubnormal) :
    componentLayerOf A ≤ V ⊔ Subgroup.centralizer (V : Set G) := by
  refine sSup_le fun K hK => ?_
  rcases fstar_component_le_or_commutator_eq_bot_of_subnormal_subgroupOf hVA hV hK with h | h
  · exact h.trans le_sup_left
  · exact (Subgroup.commutator_eq_bot_iff_le_centralizer.mp h).trans le_sup_right

omit [Finite G] in
theorem componentLayerOf_isNormalIn_generalizedFitting (A : Subgroup G) :
    IsNormalIn (componentLayerOf A) (generalizedFittingSubgroupOf A) :=
  ⟨le_sup_right, fun h hh k hk =>
    (componentLayerOf_isNormalIn A).2 h (generalizedFittingSubgroupOf_le A hh) k hk⟩

omit [Finite G] in
theorem fittingSubgroupOf_isNormalIn_generalizedFitting (A : Subgroup G) :
    IsNormalIn (CFSG.fittingSubgroupOf A) (generalizedFittingSubgroupOf A) :=
  ⟨le_sup_left, fun h hh k hk =>
    (fittingSubgroupOf_isNormalIn A).2 h (generalizedFittingSubgroupOf_le A hh) k hk⟩

theorem componentLayerOf_le_centralizer_fitting (A : Subgroup G) :
    componentLayerOf A ≤ Subgroup.centralizer (CFSG.fittingSubgroupOf A : Set G) :=
  Subgroup.commutator_eq_bot_iff_le_centralizer.mp (layer_centralizes_fitting A)

theorem fittingSubgroupOf_le_centralizer_layer (A : Subgroup G) :
    CFSG.fittingSubgroupOf A ≤ Subgroup.centralizer (componentLayerOf A : Set G) :=
  Subgroup.le_centralizer_iff.mp (componentLayerOf_le_centralizer_fitting A)

theorem center_componentLayerOf_le_fitting (A : Subgroup G) :
    (Subgroup.center (componentLayerOf A)).map (componentLayerOf A).subtype ≤
      CFSG.fittingSubgroupOf A := by
  have hZ : IsNormalIn ((Subgroup.center (componentLayerOf A)).map (componentLayerOf A).subtype)
      A :=
    map_characteristic_isNormalIn_of_isNormalIn _ inferInstance (componentLayerOf_isNormalIn A)
  refine le_fittingSubgroupOf_of_isNormalIn_nilpotent hZ.1 hZ ?_
  have : IsMulCommutative ((Subgroup.center (componentLayerOf A)).map
      (componentLayerOf A).subtype) :=
    Subgroup.map_isMulCommutative _ _
  exact CommGroup.isNilpotent

theorem generalizedFittingSubgroupOf_inf_centralizer_le (A : Subgroup G) :
    generalizedFittingSubgroupOf A ⊓ Subgroup.centralizer (componentLayerOf A : Set G) ≤
      CFSG.fittingSubgroupOf A := by
  rintro x ⟨hxF, hxC⟩
  obtain ⟨f, hf, e, he, rfl⟩ :=
    mem_sup_decompose_of_centralizes hxF (componentLayerOf_le_centralizer_fitting A)
  have hfC : f ∈ Subgroup.centralizer (componentLayerOf A : Set G) :=
    fittingSubgroupOf_le_centralizer_layer A hf
  have heC : e ∈ Subgroup.centralizer (componentLayerOf A : Set G) := by
    have : e = f⁻¹ * (f * e) := by group
    rw [this]
    exact mul_mem (inv_mem hfC) hxC
  have heZ : e ∈ (Subgroup.center (componentLayerOf A)).map (componentLayerOf A).subtype := by
    refine ⟨⟨e, he⟩, Subgroup.mem_center_iff.mpr fun y => ?_, rfl⟩
    exact Subtype.ext ((Subgroup.mem_centralizer_iff.mp heC) y y.2)
  exact mul_mem hf (center_componentLayerOf_le_fitting A heZ)

theorem eq_inf_fitting_sup_layer {A Y : Subgroup G} (hEY : componentLayerOf A ≤ Y)
    (hYF : Y ≤ generalizedFittingSubgroupOf A) :
    Y = (Y ⊓ CFSG.fittingSubgroupOf A) ⊔ componentLayerOf A := by
  refine le_antisymm (fun y hy => ?_) (sup_le inf_le_left hEY)
  obtain ⟨f, hf, e, he, rfl⟩ :=
    mem_sup_decompose_of_centralizes (hYF hy) (componentLayerOf_le_centralizer_fitting A)
  have hfY : f ∈ Y := by
    have : f = f * e * e⁻¹ := by group
    rw [this]
    exact mul_mem hy (inv_mem (hEY he))
  exact Subgroup.mul_mem_sup ⟨hfY, hf⟩ he

theorem isSubnormal_of_componentLayerOf_le {A Y : Subgroup G} (hEY : componentLayerOf A ≤ Y)
    (hYF : Y ≤ generalizedFittingSubgroupOf A) :
    (Y.subgroupOf (generalizedFittingSubgroupOf A)).IsSubnormal := by
  set F := generalizedFittingSubgroupOf A
  have hXF : Y ⊓ CFSG.fittingSubgroupOf A ≤ F := inf_le_left.trans hYF
  have hEF : componentLayerOf A ≤ F := le_sup_right
  have hX : ((Y ⊓ CFSG.fittingSubgroupOf A).subgroupOf F).IsSubnormal :=
    isSubnormal_subgroupOf_trans inf_le_right
      (isSubnormal_of_nilpotent (CFSG.fittingSubgroupOf_isNilpotent A) _ inf_le_right)
      (isSubnormal_subgroupOf_of_isNormalIn (fittingSubgroupOf_isNormalIn_generalizedFitting A))
  have hE : ((componentLayerOf A).subgroupOf F).IsSubnormal :=
    isSubnormal_subgroupOf_of_isNormalIn (componentLayerOf_isNormalIn_generalizedFitting A)
  rw [eq_inf_fitting_sup_layer hEY hYF, Subgroup.subgroupOf_sup hXF hEF]
  exact CFSG.GroupTheory.isSubnormal_sup hX hE

theorem generalizedFittingSubgroupOf_eq_self_of_componentLayerOf_le {A Y : Subgroup G}
    (hEY : componentLayerOf A ≤ Y) (hYF : Y ≤ generalizedFittingSubgroupOf A) :
    generalizedFittingSubgroupOf Y = Y := by
  refine le_antisymm (generalizedFittingSubgroupOf_le Y) ?_
  have hYA : Y ≤ A := hYF.trans (generalizedFittingSubgroupOf_le A)
  refine (eq_inf_fitting_sup_layer hEY hYF).le.trans (sup_le ?_ ?_)
  ·
    have hN : IsNormalIn (Y ⊓ CFSG.fittingSubgroupOf A) Y := by
      refine ⟨inf_le_left, fun h hh k hk => ?_⟩
      rw [Subgroup.mem_inf] at hk ⊢
      exact ⟨Y.mul_mem (Y.mul_mem hh hk.1) (Y.inv_mem hh),
        (fittingSubgroupOf_isNormalIn A).2 h (hYA hh) k hk.2⟩
    have hnil : Group.IsNilpotent (Y ⊓ CFSG.fittingSubgroupOf A : Subgroup G) :=
      isNilpotent_of_le (CFSG.fittingSubgroupOf_isNilpotent A) inf_le_right
    exact (le_fittingSubgroupOf_of_isNormalIn_nilpotent hN.1 hN hnil).trans le_sup_left
  ·
    refine (sSup_le fun K hK => le_sSup (s := {E : Subgroup G | IsComponentOf E Y}) ?_).trans
      le_sup_right
    have hKY : K ≤ Y := (le_sSup hK).trans hEY
    exact ⟨hKY, isSubnormal_subgroupOf_of_le hKY hYA hK.2.1, hK.2.2⟩

@[expose] def subnormalHull (A W : Subgroup G) : Subgroup G :=
  W ⊔ componentLayerOf A ⊔ (CFSG.fittingSubgroupOf A ⊓ Subgroup.centralizer (W : Set G))

omit [Finite G] in
theorem le_subnormalHull (A W : Subgroup G) : W ≤ subnormalHull A W :=
  le_sup_left.trans le_sup_left

omit [Finite G] in
theorem componentLayerOf_le_subnormalHull (A W : Subgroup G) :
    componentLayerOf A ≤ subnormalHull A W :=
  le_sup_right.trans le_sup_left

omit [Finite G] in
theorem subnormalHull_le_generalizedFitting {A W : Subgroup G}
    (hWF : W ≤ generalizedFittingSubgroupOf A) :
    subnormalHull A W ≤ generalizedFittingSubgroupOf A :=
  sup_le (sup_le hWF le_sup_right) (inf_le_left.trans le_sup_left)

theorem isSubnormal_subnormalHull {A W : Subgroup G} (hWF : W ≤ generalizedFittingSubgroupOf A)
    (hW : (W.subgroupOf (generalizedFittingSubgroupOf A)).IsSubnormal) :
    ((subnormalHull A W).subgroupOf (generalizedFittingSubgroupOf A)).IsSubnormal := by
  set F := generalizedFittingSubgroupOf A
  have hEF : componentLayerOf A ≤ F := le_sup_right
  have hCF : CFSG.fittingSubgroupOf A ⊓ Subgroup.centralizer (W : Set G) ≤ F :=
    inf_le_left.trans le_sup_left
  have hE : ((componentLayerOf A).subgroupOf F).IsSubnormal :=
    isSubnormal_subgroupOf_of_isNormalIn (componentLayerOf_isNormalIn_generalizedFitting A)
  have hC :
      ((CFSG.fittingSubgroupOf A ⊓ Subgroup.centralizer (W : Set G)).subgroupOf F).IsSubnormal :=
    isSubnormal_subgroupOf_trans inf_le_left
      (isSubnormal_of_nilpotent (CFSG.fittingSubgroupOf_isNilpotent A) _ inf_le_left)
      (isSubnormal_subgroupOf_of_isNormalIn (fittingSubgroupOf_isNormalIn_generalizedFitting A))
  rw [subnormalHull, Subgroup.subgroupOf_sup (sup_le hWF hEF) hCF,
    Subgroup.subgroupOf_sup hWF hEF]
  exact CFSG.GroupTheory.isSubnormal_sup (CFSG.GroupTheory.isSubnormal_sup hW hE) hC

theorem generalizedFitting_inf_centralizer_subnormalHull_le (A W : Subgroup G) :
    generalizedFittingSubgroupOf A ⊓ Subgroup.centralizer (subnormalHull A W : Set G) ≤
      subnormalHull A W := by
  rintro x ⟨hxF, hxC⟩
  have hxE : x ∈ Subgroup.centralizer (componentLayerOf A : Set G) :=
    Subgroup.centralizer_le (componentLayerOf_le_subnormalHull A W) hxC
  have hxW : x ∈ Subgroup.centralizer (W : Set G) :=
    Subgroup.centralizer_le (le_subnormalHull A W) hxC
  exact (le_sup_right : _ ≤ subnormalHull A W)
    ⟨generalizedFittingSubgroupOf_inf_centralizer_le A ⟨hxF, hxE⟩, hxW⟩

theorem subnormalHull_le_sup_centralizer {A W : Subgroup G}
    (hWF : W ≤ generalizedFittingSubgroupOf A)
    (hW : (W.subgroupOf (generalizedFittingSubgroupOf A)).IsSubnormal) :
    subnormalHull A W ≤ W ⊔ Subgroup.centralizer (W : Set G) :=
  sup_le (sup_le le_sup_left (componentLayerOf_le_sup_centralizer
    (hWF.trans (generalizedFittingSubgroupOf_le A))
    (isSubnormal_subgroupOf_of_isSubnormal_generalizedFitting hWF hW)))
    (inf_le_right.trans le_sup_right)

omit [Finite G] in
theorem sup_centralizer_le_normalizer (W : Subgroup G) :
    W ⊔ Subgroup.centralizer (W : Set G) ≤ Subgroup.normalizer (W : Set G) :=
  sup_le Subgroup.le_normalizer (Subgroup.centralizer_le_normalizer _)

theorem qCoreOf_inf_eq_bot_of_sup_centralizer_le (hsimple : IsSimpleGroup G) {A : Subgroup G}
    (hA : IsCoatom A) {V B : Subgroup G} (hVF : V ≤ generalizedFittingSubgroupOf A)
    (hV : (V.subgroupOf (generalizedFittingSubgroupOf A)).IsSubnormal)
    (hVB : V ⊔ Subgroup.centralizer (V : Set G) ≤ B) {q : ℕ} (hq : q.Prime)
    (hqA : q ∉ primesOfOrder (CFSG.fittingSubgroupOf A)) : qCoreOf B q ⊓ A = ⊥ :=
  bender1970_1_7_i_oddCoreDisjoint hsimple A hA (subnormalHull A V)
    (subnormalHull_le_generalizedFitting hVF) (isSubnormal_subnormalHull hVF hV)
    (generalizedFitting_inf_centralizer_subnormalHull_le A V)
    ((subnormalHull_le_sup_centralizer hVF hV).trans hVB) q hq hqA

end CFSG.Walter
