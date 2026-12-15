/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S2/OddCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import CFSG.Adapters.GeneralizedFitting
import CFSG.Assembly.Defs
import CFSG.Assembly.Subnormal
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
import CFSG.Foundations.KCore
import CFSG.Foundations.KCoreOpen
import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
import CFSG.Mathlib.GroupTheory.Basic
import CFSG.Open.Defs
import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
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
import CFSG.Walter.Bender1970.S2.AutEven
import CFSG.Walter.Bender1970.S2.AutJR
import CFSG.Walter.Bender1970.S2.AutOdd
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.Components
public import CFSG.Walter.Bender1970.S2.Cyclic
public import CFSG.Walter.Bender1970.S2.OddFitting
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Defs
public import CFSG.Walter.JRFacts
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
public import Mathlib.Data.Fintype.Perm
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
public import Mathlib.FieldTheory.KummerPolynomial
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Centralizer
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
public import Mathlib.RingTheory.AdjoinRoot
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
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.Norm.Defs
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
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
open scoped Pointwise commutatorElement

theorem pow_conj_eq_mul_pow {G : Type*} [Group G] {w x c : G} (h : w * x * w⁻¹ = x * c)
    (hc : w * c = c * w) (j : ℕ) : w ^ j * x * (w ^ j)⁻¹ = x * c ^ j := by
  induction j with
  | zero => simp
  | succ j ih =>
    have hc' : w * c ^ j * w⁻¹ = c ^ j := by
      rw [(Commute.pow_right hc j).eq, mul_inv_cancel_right]
    calc w ^ (j + 1) * x * (w ^ (j + 1))⁻¹ = w * (w ^ j * x * (w ^ j)⁻¹) * w⁻¹ := by group
      _ = w * (x * c ^ j) * w⁻¹ := by rw [ih]
      _ = (w * x * w⁻¹) * (w * c ^ j * w⁻¹) := by group
      _ = x * c ^ (j + 1) := by rw [h, hc', mul_assoc, ← pow_succ']

section CoreFree

variable {Y : Type} [Group Y] [Finite Y]

theorem inf_centralizer_sylow_le_centralizer_component
    (hab : HasAbelianSylowTwo Y)
    (T : Sylow 2 Y) {t : Y} (htT : t ∈ (T : Subgroup Y)) (ht : orderOf t = 2)
    {Q : Subgroup Y} (hQodd : Odd (Nat.card Q)) (hQnil : Group.IsNilpotent Q)
    (hQt : Q ≤ Subgroup.centralizer ({t} : Set Y))
    (hCQ : Subgroup.centralizer ({t} : Set Y) ≤ Subgroup.normalizer (Q : Set Y))
    {L : Subgroup Y} (hL : IsComponentOf L ⊤) (hZL : Subgroup.center L = ⊥)
    (hLt : IsTypeL2 L ∨ IsTypeJR L) :
    Q ⊓ Subgroup.centralizer ((T : Subgroup Y) : Set Y) ≤ Subgroup.centralizer (L : Set Y) := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : IsSimpleGroup (L ⧸ Subgroup.center L) := hL.2.2.2.2
  have : IsSimpleGroup L :=
    ((QuotientGroup.quotientMulEquivOfEq hZL).trans QuotientGroup.quotientBot).symm.isSimpleGroup
  have h2L : 2 ∣ Nat.card L := IsQuasisimple.two_dvd_card hL.2.2
  obtain ⟨ℓ, ⟨hℓT, hℓL⟩, hℓ⟩ := exists_inner_mem_sylow_inf hab T hL htT
  set ℓ' : L := ⟨ℓ, hℓL⟩ with hℓ'
  have htℓ : ∀ x : L, (x : Y) ∈ Subgroup.centralizer ({t} : Set Y) ↔
      x ∈ Subgroup.centralizer ({ℓ'} : Set L) := by
    intro x
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have h1 := hℓ x x.2
    constructor
    · intro h
      apply Subtype.ext
      show (x : Y) * ℓ = ℓ * x
      have h2 : t * (x : Y) * t⁻¹ = x := by rw [← h, mul_inv_cancel_right]
      rw [h2] at h1
      calc (x : Y) * ℓ = (ℓ * x * ℓ⁻¹) * ℓ := by rw [← h1]
        _ = ℓ * x := by group
    · intro h
      have h2 : (x : Y) * ℓ = ℓ * x := congrArg Subtype.val h
      have h3 : ℓ * (x : Y) * ℓ⁻¹ = x := by rw [← h2, mul_inv_cancel_right]
      rw [h3] at h1
      calc (x : Y) * t = (t * x * t⁻¹) * t := by rw [h1]
        _ = t * x := by group
  have htt : t * t = 1 := by rw [← pow_two, ← ht, pow_orderOf_eq_one]
  have hℓ2 : ℓ' ^ 2 = 1 := by
    have hc : ℓ' ^ 2 ∈ Subgroup.center L := by
      rw [Subgroup.mem_center_iff]
      intro y
      apply Subtype.ext
      have hy1 := hℓ y y.2
      have hmy : ℓ * (y : Y) * ℓ⁻¹ ∈ L := L.mul_mem (L.mul_mem hℓL y.2) (L.inv_mem hℓL)
      have hy3 : t * (t * (y : Y) * t⁻¹) * t⁻¹ = y := by
        calc t * (t * (y : Y) * t⁻¹) * t⁻¹ = (t * t) * y * (t * t)⁻¹ := by group
          _ = y := by rw [htt]; group
      have hy2 : ℓ * (ℓ * (y : Y) * ℓ⁻¹) * ℓ⁻¹ = y := by
        rw [← hℓ _ hmy, ← hy1]
        exact hy3
      simp only [Subgroup.coe_mul, pow_two]
      calc (y : Y) * (ℓ * ℓ) = (ℓ * (ℓ * y * ℓ⁻¹) * ℓ⁻¹) * (ℓ * ℓ) := by rw [hy2]
        _ = ℓ * ℓ * y := by group
    rw [hZL, Subgroup.mem_bot] at hc
    exact hc
  obtain ⟨SL, hSL⟩ := exists_sylow_map_eq_inf_of_isSubnormal T (isSubnormal_of_isComponentOf hL)
  have hmemSL : ∀ x : L, x ∈ (SL : Subgroup L) ↔ (x : Y) ∈ (T : Subgroup Y) := by
    intro x
    constructor
    · intro hx
      have : (x : Y) ∈ (SL : Subgroup L).map L.subtype := ⟨x, hx, rfl⟩
      rw [hSL] at this
      exact this.1
    · intro hx
      have : (x : Y) ∈ (SL : Subgroup L).map L.subtype := by
        rw [hSL]
        exact ⟨hx, x.2⟩
      obtain ⟨y, hy, hyx⟩ := this
      rwa [show y = x from Subtype.ext hyx] at hy
  have hℓSL : ℓ' ∈ (SL : Subgroup L) := (hmemSL ℓ').mpr hℓT
  set N := Subgroup.normalizer (L : Set Y) with hN
  set ρ : N →* MulAut L := L.normalizerMonoidHom with hρ
  have hρapply : ∀ (y : N) (x : L), ((ρ y x : L) : Y) = (y : Y) * x * (y : Y)⁻¹ := by
    intro y x
    rw [hρ, Subgroup.normalizerMonoidHom_apply_apply_coe]
  set W := Q ⊓ Subgroup.centralizer ((T : Subgroup Y) : Set Y) with hW
  have hWN : W ≤ N := fun w hw => centralizer_sylow_le_normalizer hab T hL hw.2
  have hcent : ∀ w (hw : w ∈ N), ρ ⟨w, hw⟩ = 1 → w ∈ Subgroup.centralizer (L : Set Y) := by
    intro w hw h
    rw [Subgroup.mem_centralizer_iff]
    intro x hx
    have h1 := hρapply ⟨w, hw⟩ ⟨x, hx⟩
    rw [h, MulAut.one_apply] at h1
    calc x * w = (w * x * w⁻¹) * w := by rw [← h1]
      _ = w * x := by group
  have hodd : ∀ w (hw : w ∈ W), Odd (orderOf (ρ ⟨w, hWN hw⟩)) := by
    intro w hw
    have h1 : orderOf (ρ ⟨w, hWN hw⟩) ∣ orderOf (⟨w, hWN hw⟩ : N) := orderOf_map_dvd ρ _
    rw [Subgroup.orderOf_mk] at h1
    have h2 : orderOf w ∣ Nat.card Q := by
      have := orderOf_dvd_natCard (⟨w, hw.1⟩ : Q)
      rwa [Subgroup.orderOf_mk] at this
    exact Odd.of_dvd_nat hQodd (h1.trans h2)
  have hfixS : ∀ w (hw : w ∈ W), ∀ x ∈ (SL : Subgroup L), ρ ⟨w, hWN hw⟩ x = x := by
    intro w hw x hx
    apply Subtype.ext
    rw [hρapply]
    have hxw := Subgroup.mem_centralizer_iff.mp hw.2 x ((hmemSL x).mp hx)
    show w * (x : Y) * w⁻¹ = x
    rw [← hxw, mul_inv_cancel_right]
  have hcommQ : ∀ w ∈ Q, ∀ x : L, x ∈ Subgroup.centralizer ({ℓ'} : Set L) →
      (x : Y)⁻¹ * (w * x * w⁻¹) ∈ Q := by
    intro w hwQ x hx
    have hxt : (x : Y) ∈ Subgroup.centralizer ({t} : Set Y) := (htℓ x).mpr hx
    have h1 : (x : Y)⁻¹ * w * x ∈ Q := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ (hCQ hxt)) w).mp hwQ
      simpa using this
    have h2 : (x : Y)⁻¹ * (w * x * w⁻¹) = ((x : Y)⁻¹ * w * x) * w⁻¹ := by group
    rw [h2]
    exact Q.mul_mem h1 (Q.inv_mem hwQ)
  have hφC : ∀ w (hw : w ∈ W), ∀ x : L, x ∈ Subgroup.centralizer ({ℓ'} : Set L) →
      ρ ⟨w, hWN hw⟩ x ∈ Subgroup.centralizer ({ℓ'} : Set L) := by
    intro w hw x hx
    rw [← htℓ, hρapply]
    have hwt : w ∈ Subgroup.centralizer ({t} : Set Y) := hQt hw.1
    have hxt : (x : Y) ∈ Subgroup.centralizer ({t} : Set Y) := (htℓ x).mpr hx
    exact Subgroup.mul_mem _ (Subgroup.mul_mem _ hwt hxt) (Subgroup.inv_mem _ hwt)
  set R : Subgroup L := Q.subgroupOf L ⊓ Subgroup.centralizer ({ℓ'} : Set L) with hR
  have hRodd : Odd (Nat.card R) := by
    have h1 : Nat.card R ∣ Nat.card (Q.subgroupOf L) := Subgroup.card_dvd_of_le inf_le_left
    have h2 : Nat.card (Q.subgroupOf L) ∣ Nat.card Q := by
      have h3 : (Q.subgroupOf L).map L.subtype ≤ Q := by
        rintro _ ⟨y, hy, rfl⟩
        exact hy
      have h4 := Subgroup.card_dvd_of_le h3
      rwa [Subgroup.card_map_of_injective L.subtype_injective] at h4
    exact Odd.of_dvd_nat hQodd (h1.trans h2)
  have hRC : R ≤ Subgroup.centralizer ({ℓ'} : Set L) := inf_le_right
  have hCR : Subgroup.centralizer ({ℓ'} : Set L) ≤ Subgroup.normalizer (R : Set L) := by
    intro c hc
    have hct : (c : Y) ∈ Subgroup.centralizer ({t} : Set Y) := (htℓ c).mpr hc
    have h1 : c ∈ Subgroup.normalizer ((Q.subgroupOf L : Subgroup L) : Set L) := by
      rw [Subgroup.mem_normalizer_iff]
      intro h
      rw [Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf]
      simp only [Subgroup.coe_mul, InvMemClass.coe_inv]
      exact Subgroup.mem_normalizer_iff.mp (hCQ hct) h
    exact Subgroup.inf_normalizer_le_normalizer_inf ⟨h1, Subgroup.le_normalizer hc⟩
  have hmemR : ∀ w (hw : w ∈ W), ∀ x : L, x ∈ Subgroup.centralizer ({ℓ'} : Set L) →
      x⁻¹ * ρ ⟨w, hWN hw⟩ x ∈ R := by
    intro w hw x hx
    refine ⟨?_, Subgroup.mul_mem _ (Subgroup.inv_mem _ hx) (hφC w hw x hx)⟩
    show x⁻¹ * ρ ⟨w, hWN hw⟩ x ∈ Q.subgroupOf L
    rw [Subgroup.mem_subgroupOf, Subgroup.coe_mul, InvMemClass.coe_inv, hρapply]
    exact hcommQ w hw.1 x hx
  have hfixR : R = ⊥ → ∀ w (hw : w ∈ W), ∀ x : L,
      x ∈ Subgroup.centralizer ({ℓ'} : Set L) → ρ ⟨w, hWN hw⟩ x = x := by
    intro hR1 w hw x hx
    have h1 := hmemR w hw x hx
    rw [hR1, Subgroup.mem_bot, inv_mul_eq_one] at h1
    exact h1.symm
  intro w hw
  apply hcent w (hWN hw)
  by_cases hℓ1 : ℓ' = 1
  ·
    have hCtop : Subgroup.centralizer ({ℓ'} : Set L) = ⊤ := by
      rw [hℓ1, eq_top_iff]
      intro x _
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, one_mul, mul_one]
    have hRn : R.Normal := by
      rw [← Subgroup.normalizer_eq_top_iff, eq_top_iff, ← hCtop]
      exact hCR
    have hR1 : R = ⊥ := by
      rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal R with h | h
      · exact h
      · exfalso
        rw [← Subgroup.card_top (G := L), ← h] at h2L
        exact (Nat.not_even_iff_odd.mpr hRodd) (even_iff_two_dvd.mpr h2L)
    apply MulEquiv.ext
    intro x
    exact hfixR hR1 w hw x (hCtop ▸ Subgroup.mem_top x)
  have hℓo : orderOf ℓ' = 2 := orderOf_eq_prime hℓ2 hℓ1
  rcases hLt with (hev | hodd') | hJR
  · exact IsTypeL2Even.mulAut_eq_one hev _ (hodd w hw) SL (hfixS w hw)
  ·
    by_contra hne
    obtain ⟨k, r, hr, hr2, hrk⟩ := exists_pow_orderOf_eq_prime hne (hodd w hw)
    have hw1 : w ^ k ∈ W := W.pow_mem hw k
    set n₁ := orderOf (w ^ k) with hn₁
    have hn₁0 : n₁ ≠ 0 := (orderOf_pos (w ^ k)).ne'
    set w' := (w ^ k) ^ (ordCompl[r] n₁) with hw'
    have hw'W : w' ∈ W := W.pow_mem hw1 _
    have hρw' : ρ ⟨w', hWN hw'W⟩ = (ρ ⟨w, hWN hw⟩ ^ k) ^ (ordCompl[r] n₁) := by
      rw [← map_pow, ← map_pow]
      rfl
    have hw'ord : orderOf (ρ ⟨w', hWN hw'W⟩) = r := by
      rw [hρw', Nat.Coprime.orderOf_pow, hrk]
      rw [hrk]
      exact Nat.coprime_ordCompl hr hn₁0
    have hw'r : orderOf w' = ordProj[r] n₁ := by
      rw [hw', orderOf_pow_of_dvd (Nat.ordCompl_pos r hn₁0).ne' (Nat.ordCompl_dvd n₁ r), ← hn₁]
      exact Nat.div_eq_of_eq_mul_left (Nat.ordCompl_pos r hn₁0)
        (Nat.ordProj_mul_ordCompl_eq_self n₁ r).symm
    apply IsTypeL2Odd.false_of_mulAut hodd' hr hr2 _ hw'ord SL (hfixS w' hw'W) hℓSL hℓo
    intro x hx hcop
    set c : Y := (x : Y)⁻¹ * (w' * x * w'⁻¹) with hc
    have hcQ : c ∈ Q := hcommQ w' hw'W.1 x hx
    have hcord : orderOf c = orderOf (x⁻¹ * ρ ⟨w', hWN hw'W⟩ x) := by
      rw [← Subgroup.orderOf_coe, Subgroup.coe_mul, InvMemClass.coe_inv, hρapply]
    rw [← hcord] at hcop
    have hcomm : Commute (⟨c, hcQ⟩ : Q) ⟨w', hw'W.1⟩ := by
      apply Group.IsNilpotent.commute_of_orderOf_coprime
      rw [Subgroup.orderOf_mk, Subgroup.orderOf_mk, hw'r]
      exact Nat.Coprime.pow_right _ hcop
    have hcw : w' * c = c * w' := (congrArg Subtype.val hcomm.eq).symm
    have hconj : w' * x * w'⁻¹ = x * c := by
      rw [hc]
      group
    have h1 := pow_conj_eq_mul_pow hconj hcw (orderOf w')
    rw [pow_orderOf_eq_one, one_mul, inv_one, mul_one, left_eq_mul] at h1
    have h2 : orderOf c ∣ orderOf w' := orderOf_dvd_of_pow_eq_one h1
    rw [hw'r] at h2
    have h3 : orderOf c = 1 := Nat.Coprime.eq_one_of_dvd (Nat.Coprime.pow_right _ hcop) h2
    rw [orderOf_eq_one_iff] at h3
    apply Subtype.ext
    rw [hρapply]
    have : (x : Y)⁻¹ * (w' * x * w'⁻¹) = 1 := h3
    calc w' * (x : Y) * w'⁻¹ = (x : Y) * ((x : Y)⁻¹ * (w' * x * w'⁻¹)) := by group
      _ = x := by rw [this, mul_one]
  ·
    have hR1 : R = ⊥ :=
      (odd_normal_subgroup_centralizer h2L (Or.inr hJR) hℓ2 hRodd hRC hCR).2 (Or.inr hJR)
    exact hJR.mulAut_eq_one _ (hodd w hw) hℓo (hfixR hR1 w hw)

theorem inf_centralizer_sylow_eq_bot
    (hO : pPrimeCore 2 Y = ⊥) (hab : HasAbelianSylowTwo Y)
    (htype : ∀ K : Subgroup Y, IsComponentOf K ⊤ →
      Subgroup.center K = ⊥ ∧ (IsTypeL2 K ∨ IsTypeJR K))
    (T : Sylow 2 Y) {t : Y} (htT : t ∈ (T : Subgroup Y)) (ht : orderOf t = 2)
    {Q : Subgroup Y} (hQodd : Odd (Nat.card Q)) (hQnil : Group.IsNilpotent Q)
    (hQt : Q ≤ Subgroup.centralizer ({t} : Set Y))
    (hCQ : Subgroup.centralizer ({t} : Set Y) ≤ Subgroup.normalizer (Q : Set Y)) :
    Q ⊓ Subgroup.centralizer ((T : Subgroup Y) : Set Y) = ⊥ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set W := Q ⊓ Subgroup.centralizer ((T : Subgroup Y) : Set Y) with hW
  set F := CFSG.fittingSubgroup Y with hF
  set Fst := generalizedFittingSubgroupOf (⊤ : Subgroup Y) with hFst
  have hF2 : IsPGroup 2 F :=
    CFSG.isPGroup_of_nilpotent_normal _ inferInstance inferInstance hO
  have hFT : F ≤ (T : Subgroup Y) := fun f hf => hF2.le_sylow_of_normal T hf
  have hfit : CFSG.fittingSubgroupOf (⊤ : Subgroup Y) ≤ F :=
    CFSG.fittingSubgroupOf_le_fittingSubgroup ⊤ Subgroup.normal_top
  have hWC : W ≤ Subgroup.centralizer (Fst : Set Y) := by
    rw [Subgroup.le_centralizer_iff]
    refine sup_le ?_ (sSup_le fun L hL => ?_)
    · refine hfit.trans (hFT.trans ?_)
      rw [← Subgroup.le_centralizer_iff]
      exact inf_le_right
    · rw [← Subgroup.le_centralizer_iff]
      obtain ⟨hZL, hLt⟩ := htype L hL
      exact inf_centralizer_sylow_le_centralizer_component hab T htT ht hQodd hQnil hQt hCQ hL
        hZL hLt
  have hWFst : W ≤ Fst := hWC.trans CFSG.Adapters.centralizer_generalizedFittingSubgroupOf_top_le
  have hWfit : W ≤ CFSG.fittingSubgroupOf (⊤ : Subgroup Y) := fun w hw =>
    centralizer_generalizedFitting_intersection_le_fittingSubgroupOf ⟨hWC hw, hWFst hw⟩
  rw [eq_bot_iff]
  intro w hw
  obtain ⟨a, ha⟩ := hF2 ⟨w, hfit (hWfit hw)⟩
  have h1 : orderOf w ∣ 2 ^ a :=
    orderOf_dvd_of_pow_eq_one (by simpa using congrArg Subtype.val ha)
  have h2 : orderOf w ∣ Nat.card Q := by
    have := orderOf_dvd_natCard (⟨w, hw.1⟩ : Q)
    rwa [Subgroup.orderOf_mk] at this
  exact Subgroup.mem_bot.mpr (orderOf_eq_one_iff.mp (Nat.Coprime.eq_one_of_dvd
    (Nat.Coprime.coprime_dvd_left h2 (Nat.Coprime.pow_right a
      (Nat.coprime_two_right.mpr hQodd))) h1))

end CoreFree

section AStar

variable {X : Type} [Group X] [Finite X]

theorem bender1970_2_5_inf_centralizer_le
    (hX : IsAStar X) {t : X} (ht : orderOf t = 2)
    (T : Sylow 2 X) (htT : t ∈ (T : Subgroup X)) :
    oddCoreOf (CFSG.fittingSubgroupOf (Subgroup.centralizer ({t} : Set X))) ⊓
      Subgroup.centralizer ((T : Subgroup X) : Set X) ≤ pPrimeCore 2 X := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set U := oddCoreOf (CFSG.fittingSubgroupOf (Subgroup.centralizer ({t} : Set X))) with hU
  set O := pPrimeCore 2 X with hOdef
  set q : X →* X ⧸ O := QuotientGroup.mk' O with hq
  have hqs : Function.Surjective q := QuotientGroup.mk'_surjective O
  have hOodd : Odd (Nat.card O) := Nat.coprime_two_left.mp pPrimeCore_coprime_card
  obtain ⟨hUodd, hUt, hCU⟩ := oddFitting_centralizer_properties t
  have hUnil : Group.IsNilpotent U := by
    set C := Subgroup.centralizer ({t} : Set X)
    have hFC : Group.IsNilpotent (CFSG.fittingSubgroupOf C) := CFSG.fittingSubgroupOf_isNilpotent C
    have hUF : U ≤ CFSG.fittingSubgroupOf C := Subgroup.map_subtype_le _
    have : Group.IsNilpotent (U.subgroupOf (CFSG.fittingSubgroupOf C)) := inferInstance
    exact Group.nilpotent_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hUF)
  have htO : t ∉ O := by
    intro h
    have h2 : 2 ∣ Nat.card O := ht ▸ Subgroup.orderOf_dvd_natCard O h
    exact (Nat.not_even_iff_odd.mpr hOodd) (even_iff_two_dvd.mpr h2)
  have htb : orderOf (q t) = 2 := by
    have h1 : q t ≠ 1 := by
      rw [hq, QuotientGroup.mk'_apply, Ne, QuotientGroup.eq_one_iff]
      exact htO
    have h2 : (q t) ^ 2 = 1 := by
      have h := pow_orderOf_eq_one t
      rw [ht] at h
      rw [← map_pow, h, map_one]
    exact orderOf_eq_prime h2 h1
  set Tb : Sylow 2 (X ⧸ O) := T.mapSurjective hqs with hTb
  have htTb : q t ∈ (Tb : Subgroup (X ⧸ O)) := by
    rw [hTb, Sylow.coe_mapSurjective]
    exact ⟨t, htT, rfl⟩
  set Ub := U.map q with hUbdef
  have hUbodd : Odd (Nat.card Ub) := Odd.of_dvd_nat hUodd (Subgroup.card_map_dvd U q)
  have hUbnil : Group.IsNilpotent Ub := Group.nilpotent_of_surjective (q.subgroupMap U)
    (q.subgroupMap_surjective U)
  have hUbt : Ub ≤ Subgroup.centralizer ({q t} : Set (X ⧸ O)) := by
    rintro _ ⟨u, hu, rfl⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← map_mul, ← map_mul,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hUt hu)]
  have hCUb : Subgroup.centralizer ({q t} : Set (X ⧸ O)) ≤
      Subgroup.normalizer (Ub : Set (X ⧸ O)) := by
    have htp : IsPGroup 2 (Subgroup.zpowers t) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, ht, pow_one])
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
    exact (Subgroup.map_mono hCU).trans (Subgroup.le_normalizer_map q)
  have hbot := inf_centralizer_sylow_eq_bot (pPrimeCore_quotient_pPrimeCore_eq_bot 2)
    (hX.1.quotient O) (fun K hK => hX.2.2 K hK) Tb htTb htb hUbodd hUbnil hUbt hCUb
  intro u hu
  have h1 : q u ∈ Ub ⊓ Subgroup.centralizer ((Tb : Subgroup (X ⧸ O)) : Set (X ⧸ O)) := by
    refine ⟨⟨u, hu.1, rfl⟩, ?_⟩
    show q u ∈ Subgroup.centralizer ((Tb : Subgroup (X ⧸ O)) : Set (X ⧸ O))
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    rw [hTb, Sylow.coe_mapSurjective] at hy
    obtain ⟨s, hs, rfl⟩ := hy
    rw [← map_mul, ← map_mul, Subgroup.mem_centralizer_iff.mp hu.2 s hs]
  rw [hbot, Subgroup.mem_bot, hq, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff] at h1
  exact h1

theorem bender1970_2_5
    (hX : IsAStar X) {t : X} (ht : orderOf t = 2) (T : Sylow 2 X)
    (htT : t ∈ (T : Subgroup X)) {U : Subgroup X}
    (hU : U = oddCoreOf (CFSG.fittingSubgroupOf (Subgroup.centralizer ({t} : Set X)))) :
    U ≤ oStar X ∧ U ⊓ Subgroup.centralizer ((T : Subgroup X) : Set X) ≤ pPrimeCore 2 X ∧
      ∀ E : Subgroup X, IsComponentOf E ⊤ →
        U ≤ Subgroup.normalizer (E : Set X) ∧
          ((Subgroup.centralizer (E : Set X)).subgroupOf U).Normal ∧
          (∀ [((Subgroup.centralizer (E : Set X)).subgroupOf U).Normal],
            IsCyclic (U ⧸ (Subgroup.centralizer (E : Set X)).subgroupOf U)) ∧
          (IsTypeL2Even (E ⧸ Subgroup.center E) ∨ IsTypeJR (E ⧸ Subgroup.center E) →
            U ≤ Subgroup.centralizer (E : Set X)) := by
  have hCU : U ⊓ Subgroup.centralizer ((T : Subgroup X) : Set X) ≤ pPrimeCore 2 X := by
    rw [hU]
    exact bender1970_2_5_inf_centralizer_le hX ht T htT
  obtain ⟨hUO, hE⟩ := bender1970_2_5_of_inf_centralizer_le hX ht T htT hU hCU
  exact ⟨hUO, hCU, hE⟩

end AStar

end CFSG.Walter
