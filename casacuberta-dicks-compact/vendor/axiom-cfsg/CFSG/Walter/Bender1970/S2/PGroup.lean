/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S2/PGroup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import CFSG.FeitThompson.OddOrderTheorem
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
import CFSG.GroupTheory.LocalCores.Components
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Proposition12
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Commutator.FocalSubgroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ElementaryAbelian
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Fitting.Faithful
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Frattini.CoprimeAction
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_24SolvableOddP
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.AStar.Basic
public import CFSG.Walter.AStar.Components
public import CFSG.Walter.AStar.Subnormal
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.PSL2Overgroups
public import CFSG.Walter.Defs
public import CFSG.Walter.JRFacts
public import CFSG.Walter.PSL2Facts.Even
public import CFSG.Walter.PSL2Facts.OddMaximal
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
open scoped MatrixGroups commutatorElement

theorem commutator_le_commutator_commutator {Q : Type*} [Group Q] [Finite Q] (W R : Subgroup Q)
    (hRW : R ≤ Subgroup.normalizer (W : Set Q)) (hcop : Nat.Coprime (Nat.card R) (Nat.card W)) :
    ⁅W, R⁆ ≤ ⁅⁅W, R⁆, R⁆ := by
  classical
  have : Subgroup.Normalizes R W := ⟨hRW⟩
  have h2 : CFSG.commutatorAction₂ (A := R) (G := W) = CFSG.commutatorAction (A := R) (G := W) :=
    CFSG.commutatorAction₂_eq_commutatorAction_of_coprime (G := W) (A := R) hcop
  have hmap : (CFSG.commutatorAction (A := R) (G := W)).map W.subtype = ⁅W, R⁆ := by
    simpa using CFSG.commutatorAction_subgroup_conj_map_eq_commutator W R hRW
  have hmap2 : (CFSG.commutatorAction₂ (A := R) (G := W)).map W.subtype ≤ ⁅⁅W, R⁆, R⁆ := by
    let C : Subgroup W := CFSG.commutatorAction (A := R) (G := W)
    let S : Set W := {x : W | ∃ a : R, ∃ h : W, h ∈ C ∧ x = h⁻¹ * (a • h)}
    calc (CFSG.commutatorAction₂ (A := R) (G := W)).map W.subtype =
          (Subgroup.closure S).map W.subtype := rfl
      _ = Subgroup.closure (W.subtype '' S) := by
        simpa using (MonoidHom.map_closure (f := W.subtype) S)
      _ ≤ ⁅⁅W, R⁆, R⁆ := by
        refine (Subgroup.closure_le (K := ⁅⁅W, R⁆, R⁆)).2 ?_
        rintro _ ⟨y, hy, rfl⟩
        rcases hy with ⟨a, h, hhC, rfl⟩
        have hhcomm : (h : Q) ∈ ⁅W, R⁆ := by
          rw [← hmap]
          exact Subgroup.mem_map_of_mem W.subtype hhC
        have hcomm : ⁅(h : Q)⁻¹, (a : Q)⁆ ∈ ⁅⁅W, R⁆, R⁆ :=
          Subgroup.commutator_mem_commutator ((⁅W, R⁆ : Subgroup Q).inv_mem hhcomm) a.2
        simpa [commutatorElement_def, Subgroup.conjMulDistribMulActionOfLeNormalizer_smul_coe,
          hRW, mul_assoc] using hcomm
  intro x hx
  rw [← hmap, ← h2] at hx
  exact hmap2 hx

theorem conj_eq_inv_of_inf_centralizer_eq_bot {G : Type*} [Group G] [Finite G] {R : Subgroup G}
    {s : G} (hs : s * s = 1) (hsR : s ∈ Subgroup.normalizer (R : Set G))
    (hfix : R ⊓ Subgroup.centralizer ({s} : Set G) = ⊥) {r : G} (hr : r ∈ R) :
    s * r * s⁻¹ = r⁻¹ := by
  classical
  have hsinv : s⁻¹ = s := inv_eq_of_mul_eq_one_right hs
  let φ : R → R := fun x => ⟨(x : G)⁻¹ * (s * x * s⁻¹), R.mul_mem (R.inv_mem x.2)
    ((Subgroup.mem_normalizer_iff.mp hsR x).mp x.2)⟩
  have hφ : Function.Injective φ := by
    intro x y hxy
    have h1 : (x : G)⁻¹ * (s * x * s⁻¹) = (y : G)⁻¹ * (s * y * s⁻¹) := congrArg Subtype.val hxy
    have h2 : (y : G) * (x : G)⁻¹ ∈ R ⊓ Subgroup.centralizer ({s} : Set G) := by
      refine ⟨R.mul_mem y.2 (R.inv_mem x.2), ?_⟩
      show (y : G) * (x : G)⁻¹ ∈ Subgroup.centralizer ({s} : Set G)
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have h3 : s * ((y : G) * (x : G)⁻¹) * s⁻¹ = (y : G) * (x : G)⁻¹ := by
        calc s * ((y : G) * (x : G)⁻¹) * s⁻¹ = (s * y * s⁻¹) * (s * x * s⁻¹)⁻¹ := by group
          _ = (y : G) * (x : G)⁻¹ := by
            rw [show s * (x : G) * s⁻¹ = x * ((y : G)⁻¹ * (s * y * s⁻¹)) by rw [← h1]; group]
            group
      calc (y : G) * (x : G)⁻¹ * s = (s * ((y : G) * (x : G)⁻¹) * s⁻¹) * s := by rw [h3]
        _ = s * ((y : G) * (x : G)⁻¹) := by group
    rw [hfix, Subgroup.mem_bot, mul_inv_eq_one] at h2
    exact Subtype.ext h2.symm
  have hφs : Function.Surjective φ := Finite.surjective_of_injective hφ
  obtain ⟨x, hx⟩ := hφs ⟨r, hr⟩
  have hrx : r = (x : G)⁻¹ * (s * x * s⁻¹) := (congrArg Subtype.val hx).symm
  rw [hrx]
  calc s * ((x : G)⁻¹ * (s * x * s⁻¹)) * s⁻¹ = s * (x : G)⁻¹ * s * x * (s * s)⁻¹ := by group
    _ = s * (x : G)⁻¹ * s * x := by rw [hs, inv_one, mul_one]
    _ = s * (x : G)⁻¹ * s⁻¹ * x := by rw [hsinv]
    _ = ((x : G)⁻¹ * (s * x * s⁻¹))⁻¹ := by group

theorem exists_ne_one_ne_of_three_le_card {H : Type*} [Group H] [Finite H] (h3 : 3 ≤ Nat.card H) :
    ∃ a b : H, a ≠ 1 ∧ b ≠ 1 ∧ a ≠ b := by
  classical
  have := Fintype.ofFinite H
  have : Nontrivial H := by
    rw [← Finite.one_lt_card_iff_nontrivial]
    omega
  obtain ⟨a, ha⟩ := exists_ne (1 : H)
  refine ⟨a, ?_⟩
  by_contra hcon
  push Not at hcon
  have hsub : (Finset.univ : Finset H) ⊆ {1, a} := by
    intro y _
    by_cases hy : y = 1
    · rw [Finset.mem_insert]
      exact Or.inl hy
    · rw [Finset.mem_insert, Finset.mem_singleton]
      exact Or.inr (hcon y ha hy).symm
  have h1 := Finset.card_le_card hsub
  rw [Finset.card_univ, ← Nat.card_eq_fintype_card] at h1
  have h2 := Finset.card_le_two (a := (1 : H)) (b := a)
  omega

theorem psl2_even_eq_bot_of_centralizer_le_normalizer {f : ℕ} (hf : 2 ≤ f)
    {ℓ : PSL(2, GaloisField 2 f)} (hℓ : orderOf ℓ = 2) {R : Subgroup PSL(2, GaloisField 2 f)}
    (hRodd : Odd (Nat.card R))
    (hCR : Subgroup.centralizer ({ℓ} : Set PSL(2, GaloisField 2 f)) ≤
      Subgroup.normalizer (R : Set PSL(2, GaloisField 2 f))) : R = ⊥ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hp : IsPGroup 2 (Subgroup.zpowers ℓ) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hℓ, pow_one])
  obtain ⟨U, hU⟩ := hp.exists_le_sylow
  have hℓ1 : ℓ ≠ 1 := by rintro rfl; simp at hℓ
  have hCU := psl2_even_centralizer_involution hf U (hU (Subgroup.mem_zpowers ℓ)) hℓ1
  obtain ⟨hUel, hUcard⟩ := psl2_even_sylow_two hf U
  have hUR : (U : Subgroup PSL(2, GaloisField 2 f)) ≤
      Subgroup.normalizer (R : Set PSL(2, GaloisField 2 f)) := hCU ▸ hCR
  have hodd1 : ∀ x ∈ R, ∀ k : ℕ, x ^ (2 ^ k) = 1 → x = 1 := by
    intro x hx k hk
    have h1 : orderOf x ∣ 2 ^ k := orderOf_dvd_of_pow_eq_one hk
    have h3 : orderOf x ∣ Nat.card R := by
      have := orderOf_dvd_natCard (⟨x, hx⟩ : R)
      rwa [Subgroup.orderOf_mk] at this
    have h4 : orderOf x = 1 := Nat.Coprime.eq_one_of_dvd
      (Nat.Coprime.coprime_dvd_left h3 (Nat.Coprime.pow_right k
        (Nat.coprime_two_right.mpr hRodd))) h1
    exact orderOf_eq_one_iff.mp h4
  have hinv : ∀ u ∈ (U : Subgroup PSL(2, GaloisField 2 f)), u ≠ 1 → ∀ r ∈ R,
      u * r * u⁻¹ = r⁻¹ := by
    intro u hu hu1 r hr
    have huo : orderOf u = 2 := orderOf_eq_prime
      (elemPow_eq_one_of_isElementaryAbelian (p := 2)
        (A := (U : Subgroup PSL(2, GaloisField 2 f))) u hu) hu1
    have huu : u * u = 1 := by
      have h := pow_orderOf_eq_one u
      rwa [huo, pow_two] at h
    refine conj_eq_inv_of_inf_centralizer_eq_bot huu (hUR hu) ?_ hr
    rw [eq_bot_iff]
    intro x hx
    obtain ⟨k, hk⟩ := psl2_centralizer_isPGroup_of_charTwo huo ⟨x, hx.2⟩
    exact Subgroup.mem_bot.mpr (hodd1 x hx.1 k (by simpa using congrArg Subtype.val hk))
  obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, ha1, hb1, hab⟩ := exists_ne_one_ne_of_three_le_card (H := U) (by
    rw [hUcard]
    calc 3 ≤ 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf)
  have ha1' : a ≠ 1 := fun h => ha1 (Subtype.ext h)
  have hb1' : b ≠ 1 := fun h => hb1 (Subtype.ext h)
  have hab1 : a * b ≠ 1 := by
    intro h
    apply hab
    apply Subtype.ext
    have h1 : a * a = 1 := by
      have := elemPow_eq_one_of_isElementaryAbelian (p := 2)
        (A := (U : Subgroup PSL(2, GaloisField 2 f))) a ha
      rwa [pow_two] at this
    show a = b
    calc a = a * (a * b) := by rw [h, mul_one]
      _ = (a * a) * b := by group
      _ = b := by rw [h1, one_mul]
  rw [eq_bot_iff]
  intro r hr
  have h1 := hinv (a * b) ((U : Subgroup PSL(2, GaloisField 2 f)).mul_mem ha hb) hab1 r hr
  have h2 : (a * b) * r * (a * b)⁻¹ = r := by
    calc (a * b) * r * (a * b)⁻¹ = a * (b * r * b⁻¹) * a⁻¹ := by group
      _ = a * r⁻¹ * a⁻¹ := by rw [hinv b hb hb1' r hr]
      _ = (a * r * a⁻¹)⁻¹ := by group
      _ = r := by rw [hinv a ha ha1' r hr, inv_inv]
  rw [h2] at h1
  refine Subgroup.mem_bot.mpr (hodd1 r hr 1 ?_)
  calc r ^ (2 ^ 1) = r * r := by rw [pow_one, pow_two]
    _ = r * r⁻¹ := by rw [← h1]
    _ = 1 := mul_inv_cancel r

theorem eq_bot_of_le_commutator_of_isTypeL2_or_isTypeJR
    {L : Type} [Group L] [Finite L]
    (hL : IsTypeL2 L ∨ IsTypeJR L) {ℓ : L} (hℓ : orderOf ℓ = 2) {p : ℕ} (hp : p.Prime)
    (hp2 : p ≠ 2) {R : Subgroup L} (hRp : IsPGroup p R) (hR : R ≤ ⁅R, Subgroup.zpowers ℓ⁆)
    (hCR : Subgroup.centralizer ({ℓ} : Set L) ≤ Subgroup.normalizer (R : Set L)) : R = ⊥ := by
  have hRodd : Odd (Nat.card R) := by
    have : Fact p.Prime := ⟨hp⟩
    obtain ⟨k, hk⟩ := hRp.exists_card_eq
    rw [hk]
    exact (hp.odd_of_ne_two hp2).pow
  have hmaxcase : IsSimpleGroup L → IsCoatom (Subgroup.centralizer ({ℓ} : Set L)) → R = ⊥ := by
    intro hs hmax
    rcases hmax.le_iff.mp hCR with h | h
    · have hRn : R.Normal := Subgroup.normalizer_eq_top_iff.mp h
      rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal R with h1 | h1
      · exact h1
      · exfalso
        have h2 : 2 ∣ Nat.card L := hℓ ▸ orderOf_dvd_natCard ℓ
        rw [← Subgroup.card_top (G := L), ← h1] at h2
        exact (Nat.not_even_iff_odd.mpr hRodd) (even_iff_two_dvd.mpr h2)
    · have hRC : R ≤ Subgroup.centralizer ({ℓ} : Set L) := h ▸ R.le_normalizer
      have h1 : ⁅R, Subgroup.zpowers ℓ⁆ = ⊥ := by
        rw [Subgroup.commutator_eq_bot_iff_le_centralizer]
        intro x hx
        rw [Subgroup.mem_centralizer_iff]
        intro y hy
        obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
        exact (Commute.zpow_left (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hRC hx)).symm k).eq
      exact le_bot_iff.mp (h1 ▸ hR)
  have hevencase : IsTypeL2Even L → R = ⊥ := by
    rintro ⟨f, hf, ⟨e⟩⟩
    have h1 := psl2_even_eq_bot_of_centralizer_le_normalizer hf (ℓ := e ℓ)
      (by rwa [MulEquiv.orderOf_eq]) (R := R.map e.toMonoidHom)
      (by rwa [Subgroup.card_map_of_injective e.injective])
      (by
        rw [← map_centralizer_singleton_mulEquiv, ← Subgroup.map_equiv_normalizer_eq]
        exact Subgroup.map_mono hCR)
    exact (Subgroup.map_eq_bot_iff_of_injective _ e.injective).mp h1
  rcases hL with (hev | ⟨p', f, hp', hpodd, hf, h5, h8, ⟨e⟩⟩) | hJR
  · exact hevencase hev
  · by_cases h11 : 11 ≤ p' ^ f
    · have : IsSimpleGroup PSL(2, GaloisField p' f) :=
        Matrix.ProjectiveSpecialLinearGroup.rank_two_simple
          (by rw [GaloisField.card p' f hf.ne']; omega)
      apply hmaxcase e.isSimpleGroup
      have hmax := psl2_odd_centralizer_involution_isCoatom hpodd hf h11 h8 (t := e ℓ)
        (by rwa [MulEquiv.orderOf_eq])
      have h2 : (Subgroup.centralizer ({e ℓ} : Set PSL(2, GaloisField p' f))).map
          e.symm.toMonoidHom = Subgroup.centralizer ({ℓ} : Set L) := by
        rw [map_centralizer_singleton_mulEquiv, MulEquiv.symm_apply_apply]
      rw [← h2]
      exact (OrderIso.isCoatom_iff (MulEquiv.mapSubgroup e.symm) _).mpr hmax
    · exact hevencase (isTypeL2Even_of_mulEquiv_psl2_five hf (by omega) e)
  · exact hmaxcase hJR.1 (hJR.2.2 ℓ hℓ).1

section ActingAs

variable {Y : Type*} [Group Y]

@[expose] def actingAs (L J : Subgroup Y) (hJL : J ≤ L) : Subgroup Y where
  carrier := {y | y ∈ Subgroup.normalizer (L : Set Y) ∧
    ∃ j ∈ J, ∀ x ∈ L, y * x * y⁻¹ = j * x * j⁻¹}
  mul_mem' := by
    rintro y₁ y₂ ⟨hy₁, j₁, hj₁, h₁⟩ ⟨hy₂, j₂, hj₂, h₂⟩
    refine ⟨Subgroup.mul_mem _ hy₁ hy₂, j₁ * j₂, J.mul_mem hj₁ hj₂, fun x hx => ?_⟩
    have hm : j₂ * x * j₂⁻¹ ∈ L := L.mul_mem (L.mul_mem (hJL hj₂) hx) (L.inv_mem (hJL hj₂))
    calc y₁ * y₂ * x * (y₁ * y₂)⁻¹ = y₁ * (y₂ * x * y₂⁻¹) * y₁⁻¹ := by group
      _ = y₁ * (j₂ * x * j₂⁻¹) * y₁⁻¹ := by rw [h₂ x hx]
      _ = j₁ * (j₂ * x * j₂⁻¹) * j₁⁻¹ := h₁ _ hm
      _ = j₁ * j₂ * x * (j₁ * j₂)⁻¹ := by group
  one_mem' := ⟨Subgroup.one_mem _, 1, J.one_mem, fun x _ => by group⟩
  inv_mem' := by
    rintro y ⟨hy, j, hj, h⟩
    refine ⟨Subgroup.inv_mem _ hy, j⁻¹, J.inv_mem hj, fun x hx => ?_⟩
    have hz : y⁻¹ * x * y ∈ L := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hy) x).mp hx
      simpa using this
    have h1 := h _ hz
    have h2 : y * (y⁻¹ * x * y) * y⁻¹ = x := by group
    rw [h2] at h1
    calc y⁻¹ * x * y⁻¹⁻¹ = y⁻¹ * x * y := by rw [inv_inv]
      _ = j⁻¹ * (j * (y⁻¹ * x * y) * j⁻¹) * j := by group
      _ = j⁻¹ * x * j⁻¹⁻¹ := by rw [← h1, inv_inv]

theorem mem_actingAs {L J : Subgroup Y} (hJL : J ≤ L) {y : Y} :
    y ∈ actingAs L J hJL ↔ y ∈ Subgroup.normalizer (L : Set Y) ∧
      ∃ j ∈ J, ∀ x ∈ L, y * x * y⁻¹ = j * x * j⁻¹ :=
  Iff.rfl

theorem eq_of_conj_eq_of_center_eq_bot {L : Subgroup Y} (hZ : Subgroup.center L = ⊥)
    {a b : Y} (ha : a ∈ L) (hb : b ∈ L) (h : ∀ x ∈ L, a * x * a⁻¹ = b * x * b⁻¹) : a = b := by
  have hc : (⟨b⁻¹ * a, L.mul_mem (L.inv_mem hb) ha⟩ : L) ∈ Subgroup.center L := by
    rw [Subgroup.mem_center_iff]
    intro x
    apply Subtype.ext
    have h1 := h x x.2
    show (x : Y) * (b⁻¹ * a) = b⁻¹ * a * x
    calc (x : Y) * (b⁻¹ * a) = b⁻¹ * (b * x * b⁻¹) * a := by group
      _ = b⁻¹ * (a * x * a⁻¹) * a := by rw [h1]
      _ = b⁻¹ * a * x := by group
  rw [hZ, Subgroup.mem_bot] at hc
  have h2 : b⁻¹ * a = 1 := congrArg Subtype.val hc
  rw [inv_mul_eq_one] at h2
  exact h2.symm

theorem generalizedFittingSubgroupOf_le_actingAs [Finite Y] {L : Subgroup Y}
    (hL : IsComponentOf L ⊤) :
    generalizedFittingSubgroupOf (⊤ : Subgroup Y) ≤ actingAs L L le_rfl := by
  have hLc : CFSG.IsComponent L := (isComponent_iff_isComponentOf_top L).mpr hL
  have hcentral : ∀ y ∈ Subgroup.centralizer (L : Set Y), y ∈ actingAs L L le_rfl := by
    intro y hy
    refine ⟨mem_normalizer_of_mem_centralizer hy, 1, L.one_mem, fun x hx => ?_⟩
    rw [Subgroup.mem_centralizer_iff] at hy
    rw [← hy x hx]
    group
  apply sup_le
  ·
    intro f hf
    apply hcentral
    have hfit : CFSG.fittingSubgroupOf (⊤ : Subgroup Y) ≤ CFSG.fittingSubgroup Y :=
      CFSG.fittingSubgroupOf_le_fittingSubgroup ⊤ Subgroup.normal_top
    have h1 := (CFSG.LocalCores.component_solvable_centralizer (R := CFSG.fittingSubgroup Y)
      inferInstance (CFSG.fittingSubgroup_normal).isSubnormal).1 L hLc
    have h2 := Subgroup.commutator_eq_bot_iff_le_centralizer.mp h1
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    exact (Subgroup.mem_centralizer_iff.mp (h2 hx) f (hfit hf)).symm
  ·
    refine sSup_le fun K hK => ?_
    rcases CFSG.LocalCores.distinct_components_commute
        ((isComponent_iff_isComponentOf_top K).mpr hK) hLc with rfl | h
    · intro k hk
      exact ⟨Subgroup.le_normalizer hk, k, hk, fun x _ => rfl⟩
    · intro k hk
      apply hcentral
      have h2 := Subgroup.commutator_eq_bot_iff_le_centralizer.mp h
      rw [Subgroup.mem_centralizer_iff]
      intro x hx
      exact Subgroup.mem_centralizer_iff.mp (h2 hk) x hx

end ActingAs

theorem eq_one_of_isPGroup_two_of_isPGroup {Y : Type*} [Group Y] {A B : Subgroup Y} {p : ℕ}
    (hp : p.Prime) (hp2 : p ≠ 2) (hA : IsPGroup 2 A) (hB : IsPGroup p B) {x : Y} (hxA : x ∈ A)
    (hxB : x ∈ B) : x = 1 := by
  obtain ⟨a, ha⟩ := hA ⟨x, hxA⟩
  obtain ⟨b, hb⟩ := hB ⟨x, hxB⟩
  have h1 : orderOf x ∣ 2 ^ a := orderOf_dvd_of_pow_eq_one (by simpa using congrArg Subtype.val ha)
  have h2 : orderOf x ∣ p ^ b := orderOf_dvd_of_pow_eq_one (by simpa using congrArg Subtype.val hb)
  have hcop : Nat.Coprime (2 ^ a) (p ^ b) :=
    Nat.Coprime.pow a b ((Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2))
  exact orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes hcop h1 h2)

theorem normal_of_isNormalIn_top' {Y : Type*} [Group Y] {K : Subgroup Y} (h : IsNormalIn K ⊤) :
    K.Normal :=
  ⟨fun k hk g => h.2 g trivial k hk⟩

theorem eq_bot_of_isPGroup_of_pPrimeCore_eq_bot
    {Y : Type} [Group Y] [Finite Y]
    (hO : pPrimeCore 2 Y = ⊥) (hab : HasAbelianSylowTwo Y)
    (htype : ∀ K : Subgroup Y, IsComponentOf K ⊤ → IsTypeL2 K ∨ IsTypeJR K)
    {t : Y} (ht : orderOf t = 2) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) {Q : Subgroup Y}
    (hQp : IsPGroup p Q) (hQ : Q ≤ ⁅Q, Subgroup.zpowers t⁆)
    (hCQ : Subgroup.centralizer ({t} : Set Y) ≤ Subgroup.normalizer (Q : Set Y)) : Q = ⊥ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have htp : IsPGroup 2 (Subgroup.zpowers t) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, ht, pow_one])
  obtain ⟨S, hS⟩ := htp.exists_le_sylow
  have htS : t ∈ (S : Subgroup Y) := hS (Subgroup.mem_zpowers t)
  have hSab := hab S
  set F := CFSG.fittingSubgroup Y with hFdef
  set Fst := generalizedFittingSubgroupOf (⊤ : Subgroup Y) with hFst
  have hF2 : IsPGroup 2 F :=
    CFSG.isPGroup_of_nilpotent_normal _ inferInstance inferInstance hO
  have hFt : F ≤ Subgroup.centralizer ({t} : Set Y) := fun f hf =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (setLike_mul_comm (hF2.le_sylow_of_normal S hf) htS)
  have hFstn : Fst.Normal := normal_of_isNormalIn_top' (generalizedFittingSubgroupOf_isNormalIn ⊤)
  have htF : t ∈ Fst := sylow_le_generalizedFittingSubgroupOf hO hab S htS
  have hQF : Q ≤ Fst := by
    refine hQ.trans ?_
    rw [Subgroup.commutator_le]
    intro q _ z hz
    have hzF : z ∈ Fst := (Subgroup.zpowers_le.mpr htF) hz
    rw [commutatorElement_def]
    exact Fst.mul_mem (hFstn.conj_mem z hzF q) (Fst.inv_mem hzF)
  have hQFit : Q ≤ Subgroup.centralizer (F : Set Y) := by
    intro q hq
    rw [Subgroup.mem_centralizer_iff]
    intro f hf
    have h1 : f * q * f⁻¹ * q⁻¹ ∈ Q :=
      Q.mul_mem ((Subgroup.mem_normalizer_iff.mp (hCQ (hFt hf)) q).mp hq) (Q.inv_mem hq)
    have h2 : f * q * f⁻¹ * q⁻¹ ∈ F := by
      have : f * q * f⁻¹ * q⁻¹ = f * (q * f⁻¹ * q⁻¹) := by group
      rw [this]
      exact F.mul_mem hf ((CFSG.fittingSubgroup_normal).conj_mem _ (F.inv_mem hf) q)
    have h3 := eq_one_of_isPGroup_two_of_isPGroup hp hp2 hF2 hQp h2 h1
    calc f * q = (f * q * f⁻¹ * q⁻¹) * (q * f) := by group
      _ = q * f := by rw [h3, one_mul]
  have hQL : ∀ L : Subgroup Y, IsComponentOf L ⊤ → Q ≤ Subgroup.centralizer (L : Set Y) := by
    intro L hL
    have hZL : Subgroup.center L = ⊥ := center_eq_bot_of_isComponentOf hO hab hL
    obtain ⟨ℓ, hℓL, hℓ⟩ := exists_inner_of_isComponentOf hab S hL htS
    have hinnF := generalizedFittingSubgroupOf_le_actingAs hL
    set N := Subgroup.normalizer (L : Set Y) with hN
    have hQN : Q ≤ N := fun q hq => (hinnF (hQF hq)).1
    have htN : t ∈ N := (hinnF htF).1
    set ρ : N →* MulAut L := L.normalizerMonoidHom with hρ
    set θ : L →* MulAut L := MulAut.conj with hθ
    have hθinj : Function.Injective θ := by
      rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff, ← hZL]
      intro x hx
      rw [Subgroup.mem_center_iff]
      intro y
      have h1 := congrArg (fun α : MulAut L => α y) (MonoidHom.mem_ker.mp hx)
      simp only [hθ, MulAut.conj_apply, MulAut.one_apply] at h1
      calc y * x = x * y * x⁻¹ * x := by rw [h1]
        _ = x * y := by group
    have hρθ : ∀ (y : N) (k : L), (∀ x ∈ L, (y : Y) * x * (y : Y)⁻¹ = k * x * (k : Y)⁻¹) →
        ρ y = θ k := by
      intro y k h
      ext x
      rw [hρ, Subgroup.normalizerMonoidHom_apply_apply_coe, hθ, MulAut.conj_apply]
      simpa using h x x.2
    set Q' := Q.subgroupOf N with hQ'
    set t' : N := ⟨t, htN⟩ with ht'
    set ℓ' : L := ⟨ℓ, hℓL⟩ with hℓ'
    have hρt : ρ t' = θ ℓ' := hρθ t' ℓ' hℓ
    set R₀ := Q'.map ρ with hR₀
    have hR₀θ : R₀ ≤ θ.range := by
      rintro _ ⟨q, hq, rfl⟩
      obtain ⟨-, k, hk, hkq⟩ := hinnF (hQF hq)
      exact ⟨⟨k, hk⟩, (hρθ q ⟨k, hk⟩ hkq).symm⟩
    set R := R₀.comap θ with hR
    have hRmap : R.map θ = R₀ := Subgroup.map_comap_eq_self hR₀θ
    have hRp : IsPGroup p R := by
      have hQ'p : IsPGroup p Q' := hQp.of_equiv (Subgroup.subgroupOfEquivOfLe hQN).symm
      exact (hQ'p.map ρ).comap_of_injective θ hθinj
    have hRcomm : R ≤ ⁅R, Subgroup.zpowers ℓ'⁆ := by
      rw [← Subgroup.map_le_map_iff_of_injective hθinj, Subgroup.map_commutator,
        MonoidHom.map_zpowers, hRmap, ← hρt, ← MonoidHom.map_zpowers, ← Subgroup.map_commutator]
      apply Subgroup.map_mono
      rw [← Subgroup.map_le_map_iff_of_injective N.subtype_injective, Subgroup.map_commutator,
        MonoidHom.map_zpowers, hQ', Subgroup.subgroupOf_map_subtype, inf_of_le_left hQN]
      exact hQ
    have hCR : Subgroup.centralizer ({ℓ'} : Set L) ≤ Subgroup.normalizer (R : Set L) := by
      intro c hc
      have hct : (c : Y) ∈ Subgroup.centralizer ({t} : Set Y) := by
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        have h1 := hℓ c c.2
        have h2 : (c : Y) * ℓ = ℓ * c := congrArg Subtype.val
          (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hc)
        have h3 : ℓ * (c : Y) * ℓ⁻¹ = c := by rw [← h2, mul_inv_cancel_right]
        calc (c : Y) * t = (t * c * t⁻¹) * t := by rw [h1, h3]
          _ = t * c := by group
      have hcN : (c : Y) ∈ N := Subgroup.le_normalizer c.2
      have hcQ' : (⟨c, hcN⟩ : N) ∈ Subgroup.normalizer (Q' : Set N) := by
        rw [hQ', ← Subgroup.subgroupOf_normalizer_eq hQN, Subgroup.mem_subgroupOf]
        exact hCQ hct
      have h1 : ρ ⟨c, hcN⟩ ∈ Subgroup.normalizer (R₀ : Set (MulAut L)) :=
        Subgroup.le_normalizer_map ρ ⟨_, hcQ', rfl⟩
      have h2 : ρ ⟨c, hcN⟩ = θ c := hρθ ⟨c, hcN⟩ c (fun x _ => rfl)
      rw [h2] at h1
      exact Subgroup.le_normalizer_comap θ h1
    have hR1 : R = ⊥ := by
      by_cases hℓ1 : ℓ' = 1
      · rw [hℓ1, Subgroup.zpowers_one_eq_bot, Subgroup.commutator_bot_right] at hRcomm
        exact le_bot_iff.mp hRcomm
      · have hℓ2 : orderOf ℓ' = 2 := by
          have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
          refine orderOf_eq_prime (hθinj ?_) hℓ1
          rw [map_pow, ← hρt, ← map_pow, map_one]
          have ht2 : t' ^ 2 = 1 := by
            apply Subtype.ext
            have h := pow_orderOf_eq_one t
            rw [ht] at h
            simpa using h
          rw [ht2, map_one]
        exact eq_bot_of_le_commutator_of_isTypeL2_or_isTypeJR (htype L hL) hℓ2 hp hp2 hRp
          hRcomm hCR
    have hR₀1 : R₀ = ⊥ := by rw [← hRmap, hR1, Subgroup.map_bot]
    intro q hq
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    have h1 : ρ ⟨q, hQN hq⟩ = 1 := by
      have : ρ ⟨q, hQN hq⟩ ∈ R₀ := ⟨⟨q, hQN hq⟩, hq, rfl⟩
      rwa [hR₀1, Subgroup.mem_bot] at this
    have h2 : ((ρ ⟨q, hQN hq⟩ ⟨x, hx⟩ : L) : Y) = x := by rw [h1]; rfl
    have h3 := Subgroup.normalizerMonoidHom_apply_apply_coe L ⟨q, hQN hq⟩ ⟨x, hx⟩
    rw [← hρ, h2] at h3
    calc x * q = (q * x * q⁻¹) * q := by rw [← h3]
      _ = q * x := by group
  have hQC : Q ≤ Subgroup.centralizer (Fst : Set Y) := by
    rw [Subgroup.le_centralizer_iff]
    refine sup_le ?_ (sSup_le fun L hL => ?_)
    · have hfit : CFSG.fittingSubgroupOf (⊤ : Subgroup Y) ≤ F :=
        CFSG.fittingSubgroupOf_le_fittingSubgroup ⊤ Subgroup.normal_top
      exact hfit.trans (Subgroup.le_centralizer_iff.mp hQFit)
    · exact Subgroup.le_centralizer_iff.mp (hQL L hL)
  have hQFfit : Q ≤ CFSG.fittingSubgroupOf (⊤ : Subgroup Y) := fun q hq =>
    centralizer_generalizedFitting_intersection_le_fittingSubgroupOf ⟨hQC hq, hQF hq⟩
  have hfit : CFSG.fittingSubgroupOf (⊤ : Subgroup Y) ≤ F :=
    CFSG.fittingSubgroupOf_le_fittingSubgroup ⊤ Subgroup.normal_top
  rw [eq_bot_iff]
  intro q hq
  exact Subgroup.mem_bot.mpr (eq_one_of_isPGroup_two_of_isPGroup hp hp2 hF2 hQp (hfit (hQFfit hq))
    hq)

theorem centralizer_zpowers_eq' {G : Type*} [Group G] (x : G) :
    Subgroup.centralizer ((Subgroup.zpowers x : Subgroup G) : Set G) =
      Subgroup.centralizer ({x} : Set G) := by
  rw [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure]

theorem commutator_zpowers_le_of_mem_normalizer {G : Type*} [Group G] {Q : Subgroup G} {t : G}
    (htQ : t ∈ Subgroup.normalizer (Q : Set G)) : ⁅Q, Subgroup.zpowers t⁆ ≤ Q := by
  rw [Subgroup.commutator_le]
  intro q hq z hz
  have hzQ : z ∈ Subgroup.normalizer (Q : Set G) := (Subgroup.zpowers_le.mpr htQ) hz
  rw [commutatorElement_def]
  have h1 : q * z * q⁻¹ * z⁻¹ = q * (z * q⁻¹ * z⁻¹) := by group
  rw [h1]
  exact Q.mul_mem hq ((Subgroup.mem_normalizer_iff.mp hzQ q⁻¹).mp (Q.inv_mem hq))

theorem mem_normalizer_commutator {G : Type*} [Group G] {A B : Subgroup G} {g : G}
    (hA : g ∈ Subgroup.normalizer (A : Set G)) (hB : g ∈ Subgroup.normalizer (B : Set G)) :
    g ∈ Subgroup.normalizer ((⁅A, B⁆ : Subgroup G) : Set G) := by
  have key : ∀ g : G, g ∈ Subgroup.normalizer (A : Set G) →
      g ∈ Subgroup.normalizer (B : Set G) → ∀ x ∈ ⁅A, B⁆, g * x * g⁻¹ ∈ ⁅A, B⁆ := by
    intro g hA hB x hx
    have h1 : ⁅A, B⁆.map (MulAut.conj g).toMonoidHom ≤ ⁅A, B⁆ := by
      rw [Subgroup.map_commutator]
      refine Subgroup.commutator_mono ?_ ?_
      · rintro _ ⟨a, ha, rfl⟩
        exact (Subgroup.mem_normalizer_iff.mp hA a).mp ha
      · rintro _ ⟨b, hb, rfl⟩
        exact (Subgroup.mem_normalizer_iff.mp hB b).mp hb
    exact h1 ⟨x, hx, rfl⟩
  rw [Subgroup.mem_normalizer_iff]
  intro x
  refine ⟨key g hA hB x, fun hx => ?_⟩
  have h := key g⁻¹ (Subgroup.inv_mem _ hA) (Subgroup.inv_mem _ hB) _ hx
  simpa [mul_assoc] using h

theorem le_pCore_of_isPGroup_of_le_commutator
    {X : Type} [Group X] [Finite X] (hX : IsAStar X)
    {t : X} (ht : orderOf t = 2) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) {Q : Subgroup X}
    (hQp : IsPGroup p Q) (hQ : Q ≤ ⁅Q, Subgroup.zpowers t⁆)
    (hCQ : Subgroup.centralizer ({t} : Set X) ≤ Subgroup.normalizer (Q : Set X)) :
    Q ≤ pCore p X := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : Fact p.Prime := ⟨hp⟩
  set O := pPrimeCore 2 X with hOdef
  set q : X →* X ⧸ O := QuotientGroup.mk' O with hq
  have hOodd : Odd (Nat.card O) := Nat.coprime_two_left.mp pPrimeCore_coprime_card
  have htC : t ∈ Subgroup.centralizer ({t} : Set X) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
  have hQeq : ⁅Q, Subgroup.zpowers t⁆ = Q :=
    le_antisymm (commutator_zpowers_le_of_mem_normalizer (hCQ htC)) hQ
  have htp : IsPGroup 2 (Subgroup.zpowers t) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, ht, pow_one])
  have htO : t ∉ O := by
    intro h
    have h2 : 2 ∣ Nat.card O := ht ▸ Subgroup.orderOf_dvd_natCard O h
    exact (Nat.not_even_iff_odd.mpr hOodd) (even_iff_two_dvd.mpr h2)
  have hQO : Q ≤ O := by
    set Qb := Q.map q with hQb
    have htb : orderOf (q t) = 2 := by
      have h1 : q t ≠ 1 := by
        rw [hq, QuotientGroup.mk'_apply, Ne, QuotientGroup.eq_one_iff]
        exact htO
      have h2 : (q t) ^ 2 = 1 := by
        have h := pow_orderOf_eq_one t
        rw [ht] at h
        rw [← map_pow, h, map_one]
      exact orderOf_eq_prime h2 h1
    have hQbp : IsPGroup p Qb := hQp.map q
    have hQb1 : Qb ≤ ⁅Qb, Subgroup.zpowers (q t)⁆ := by
      rw [← MonoidHom.map_zpowers, ← Subgroup.map_commutator]
      exact Subgroup.map_mono hQ
    have hCQb : Subgroup.centralizer ({q t} : Set (X ⧸ O)) ≤
        Subgroup.normalizer (Qb : Set (X ⧸ O)) := by
      have : Fact (IsPGroup 2 (Subgroup.zpowers t)) := ⟨htp⟩
      have hC := centralizer_map_quotient_eq_map_centralizer (p := 2) (Subgroup.zpowers t) O
        inferInstance (Nat.coprime_two_left.mpr hOodd)
      simp only at hC
      rw [MonoidHom.map_zpowers] at hC
      have hC1 : Subgroup.centralizer ({q t} : Set (X ⧸ O)) =
          (Subgroup.centralizer ({t} : Set X)).map q := by
        rw [← centralizer_zpowers_eq', ← centralizer_zpowers_eq']
        exact hC
      rw [hC1]
      exact (Subgroup.map_mono hCQ).trans (Subgroup.le_normalizer_map q)
    have hQbot := eq_bot_of_isPGroup_of_pPrimeCore_eq_bot
      (pPrimeCore_quotient_pPrimeCore_eq_bot 2) (hX.1.quotient O)
      (fun K hK => (hX.2.2 K hK).2) htb hp hp2 hQbp hQb1 hCQb
    have := (Subgroup.map_eq_bot_iff _).mp hQbot
    rwa [hq, QuotientGroup.ker_mk'] at this
  set Y₀ := O ⊔ Subgroup.zpowers t with hY₀
  have hOY : O ≤ Y₀ := le_sup_left
  have htY : t ∈ Y₀ := (le_sup_right : Subgroup.zpowers t ≤ Y₀) (Subgroup.mem_zpowers t)
  have hQY : Q ≤ Y₀ := hQO.trans hOY
  set O' := O.subgroupOf Y₀ with hO'
  set t' : Y₀ := ⟨t, htY⟩ with ht'
  have hY₀solv : Group.IsSolvable Y₀ := by
    have hO'solv : Group.IsSolvable O' := by
      have := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hOodd
      exact Group.isSolvable_of_surjective
        (f := (Subgroup.subgroupOfEquivOfLe hOY).symm.toMonoidHom) (MulEquiv.surjective _)
    have hgen : ∀ y : Y₀, ∃ k : ℤ,
        (QuotientGroup.mk y : Y₀ ⧸ O') = (QuotientGroup.mk t' : Y₀ ⧸ O') ^ k := by
      intro y
      have hy : (y : X) ∈ Subgroup.zpowers t ⊔ O := by rw [sup_comm]; exact y.2
      obtain ⟨z, hz, o, ho, hzo⟩ := Subgroup.mem_sup_of_normal_right.mp hy
      obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp hz
      refine ⟨k, ?_⟩
      rw [← QuotientGroup.mk_zpow, QuotientGroup.eq, Subgroup.mem_subgroupOf]
      have h1 : ((y⁻¹ * t' ^ k : Y₀) : X) = o⁻¹ := by
        rw [Subgroup.coe_mul, Subgroup.coe_inv, Subgroup.coe_zpow, ← hzo]
        show (t ^ k * o)⁻¹ * t ^ k = o⁻¹
        group
      rw [h1]
      exact O.inv_mem ho
    have hQsolv : Group.IsSolvable (Y₀ ⧸ O') := by
      refine Group.isSolvable_of_comm fun a b => ?_
      obtain ⟨x, rfl⟩ := QuotientGroup.mk_surjective a
      obtain ⟨y, rfl⟩ := QuotientGroup.mk_surjective b
      obtain ⟨i, hi⟩ := hgen x
      obtain ⟨j, hj⟩ := hgen y
      rw [hi, hj, ← zpow_add, ← zpow_add, add_comm]
    exact Group.isSolvable_of_ker_le_range O'.subtype (QuotientGroup.mk' O')
      (by rw [QuotientGroup.ker_mk', Subgroup.range_subtype])
  have ht'inv : BenderSuzuki.PFAppendixIII.IsInvolution t' := by
    refine ⟨fun h => ?_, Subtype.ext ?_⟩
    · have h1 : t = 1 := congrArg Subtype.val h
      rw [h1, orderOf_one] at ht
      omega
    · have h := pow_orderOf_eq_one t
      rw [ht] at h
      simpa using h
  set Q' := Q.subgroupOf Y₀ with hQ'
  have hQ'p : IsPGroup p Q' := hQp.of_equiv (Subgroup.subgroupOfEquivOfLe hQY).symm
  have hCQ' : Subgroup.centralizer ({t'} : Set Y₀) ≤ Subgroup.normalizer (Q' : Set Y₀) := by
    intro y hy
    rw [hQ', ← Subgroup.subgroupOf_normalizer_eq hQY, Subgroup.mem_subgroupOf]
    apply hCQ
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hy ⊢
    exact congrArg Subtype.val hy
  have hQ'comm : ⁅Q', Subgroup.zpowers t'⁆ = Q' := by
    apply Subgroup.map_injective Y₀.subtype_injective
    rw [Subgroup.map_commutator, MonoidHom.map_zpowers, hQ', Subgroup.subgroupOf_map_subtype,
      inf_of_le_left hQY]
    exact hQeq
  have h1 := GorensteinWalter.bender1970_2_4_solvable_oddP_selfCommutator_le_pCore Q' p
    hY₀solv hp (hp.odd_of_ne_two hp2) (hX.1.subgroup Y₀) ht'inv hQ'p hCQ' hQ'comm
  set P₁ := (pCore p Y₀).map Y₀.subtype ⊓ O with hP₁
  have hP₁p : IsPGroup p P₁ := ((pCore_isPGroup (p := p) (G := Y₀)).map Y₀.subtype).to_le
    inf_le_left
  have hle1 : P₁.subgroupOf O ≤ pCore p O := by
    apply le_sSup
    refine ⟨⟨fun x hx g => ?_⟩, hP₁p.of_equiv (Subgroup.subgroupOfEquivOfLe inf_le_right).symm⟩
    rw [Subgroup.mem_subgroupOf] at hx ⊢
    obtain ⟨⟨y, hyp, hyx⟩, hxO⟩ := hx
    refine ⟨⟨⟨g, hOY g.2⟩ * y * ⟨g, hOY g.2⟩⁻¹, ?_, ?_⟩, ?_⟩
    · exact (pCore_normal (p := p) (G := Y₀)).conj_mem y hyp _
    · rw [Subgroup.coe_subtype] at hyx ⊢
      simp [hyx]
    · exact O.mul_mem (O.mul_mem g.2 hxO) (O.inv_mem g.2)
  have hle2 : (pCore p O).map O.subtype ≤ pCore p X := by
    apply le_sSup
    refine ⟨⟨fun x hx g => conj_mem_map_of_characteristic ?_ hx⟩,
      (pCore_isPGroup (p := p) (G := O)).map O.subtype⟩
    rw [Subgroup.normalizer_eq_top_iff.mpr inferInstance]
    exact Subgroup.mem_top g
  intro x hx
  have hxP₁ : x ∈ P₁ := ⟨⟨⟨x, hQY hx⟩, h1 hx, rfl⟩, hQO hx⟩
  exact hle2 ⟨⟨x, hQO hx⟩, hle1 hxP₁, rfl⟩

theorem bender1970_2_4_pGroup
    {X : Type} [Group X] [Finite X] (hX : IsAStar X) {t : X}
    (ht : orderOf t = 2) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) {P : Subgroup X}
    (hPp : IsPGroup p P)
    (hCP : Subgroup.centralizer ({t} : Set X) ≤ Subgroup.normalizer (P : Set X)) :
    ⁅P, Subgroup.zpowers t⁆ ≤ pCore p X := by
  have : Fact p.Prime := ⟨hp⟩
  have htP : t ∈ Subgroup.normalizer (P : Set X) :=
    hCP (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl)
  have hQP : ⁅P, Subgroup.zpowers t⁆ ≤ P := commutator_zpowers_le_of_mem_normalizer htP
  have hQp : IsPGroup p (⁅P, Subgroup.zpowers t⁆ : Subgroup X) := hPp.to_le hQP
  have hcop : Nat.Coprime (Nat.card (Subgroup.zpowers t)) (Nat.card P) := by
    obtain ⟨k, hk⟩ := hPp.exists_card_eq
    rw [Nat.card_zpowers, ht, hk]
    exact Nat.Coprime.pow_right k ((Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2))
  have hQ : ⁅P, Subgroup.zpowers t⁆ ≤ ⁅⁅P, Subgroup.zpowers t⁆, Subgroup.zpowers t⁆ :=
    commutator_le_commutator_commutator P (Subgroup.zpowers t) (Subgroup.zpowers_le.mpr htP) hcop
  have hCQ : Subgroup.centralizer ({t} : Set X) ≤
      Subgroup.normalizer ((⁅P, Subgroup.zpowers t⁆ : Subgroup X) : Set X) := by
    intro c hc
    refine mem_normalizer_commutator (hCP hc) (mem_normalizer_of_mem_centralizer ?_)
    rw [centralizer_zpowers_eq']
    exact hc
  exact le_pCore_of_isPGroup_of_le_commutator hX ht hp hp2 hQp hQ hCQ

theorem bender1970_2_4_pGroup_subgroup
    {G : Type} [Group G] [Finite G] {H : Subgroup G}
    (hH : IsAStar H) {t : G} (htH : t ∈ H) (ht : orderOf t = 2) {p : ℕ} (hp : p.Prime)
    (hp2 : p ≠ 2) {P : Subgroup G} (hPH : P ≤ H) (hPp : IsPGroup p P)
    (hCP : H ⊓ Subgroup.centralizer ({t} : Set G) ≤ Subgroup.normalizer (P : Set G)) :
    ⁅P, Subgroup.zpowers t⁆ ≤ qCoreOf H p := by
  set t' : H := ⟨t, htH⟩
  set P' := P.subgroupOf H
  have hP'p : IsPGroup p P' := hPp.of_equiv (Subgroup.subgroupOfEquivOfLe hPH).symm
  have hCP' : Subgroup.centralizer ({t'} : Set H) ≤ Subgroup.normalizer (P' : Set H) := by
    intro x hx
    rw [← Subgroup.subgroupOf_normalizer_eq hPH, Subgroup.mem_subgroupOf]
    apply hCP
    refine ⟨x.2, ?_⟩
    show (x : G) ∈ Subgroup.centralizer ({t} : Set G)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hx ⊢
    exact congrArg Subtype.val hx
  have h1 := bender1970_2_4_pGroup hH (t := t') (by rw [Subgroup.orderOf_mk]; exact ht) hp hp2
    hP'p hCP'
  have h2 := Subgroup.map_mono (f := H.subtype) h1
  rwa [Subgroup.map_commutator, MonoidHom.map_zpowers, Subgroup.subgroupOf_map_subtype,
    inf_of_le_left hPH] at h2

end CFSG.Walter
