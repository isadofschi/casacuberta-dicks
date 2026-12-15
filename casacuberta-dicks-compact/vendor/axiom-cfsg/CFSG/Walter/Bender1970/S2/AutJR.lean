/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S2/AutJR.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2Cardinality
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Bender1970.S2.Basic
import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Defs
public import CFSG.Walter.JRFacts
import CFSG.Walter.PSL2Facts.FieldAut
public import CFSG.Walter.PSL2Facts.Odd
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
open scoped MatrixGroups

theorem isQuasisimple_of_isSimpleGroup' {Q : Type*} [Group Q] [IsSimpleGroup Q]
    (hQ : ∃ a b : Q, a * b ≠ b * a) :
    GorensteinWalter.IsQuasisimple Q ∧ Subgroup.center Q = ⊥ := by
  obtain ⟨a, b, hab⟩ := hQ
  have hZ : Subgroup.center Q = ⊥ := by
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (Subgroup.center Q) with h | h
    · exact h
    · exact absurd (Subgroup.mem_center_iff.mp (by rw [h]; exact Subgroup.mem_top b) a) hab
  have hP : commutator Q = ⊤ := by
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (commutator Q) with h | h
    · refine absurd ?_ hab
      rw [← commutatorElement_eq_one_iff_mul_comm, ← Subgroup.mem_bot, ← h, commutator_def]
      exact Subgroup.commutator_mem_commutator (Subgroup.mem_top a) (Subgroup.mem_top b)
    · exact h
  let e : Q ⧸ Subgroup.center Q ≃* Q :=
    (QuotientGroup.quotientMulEquivOfEq hZ).trans QuotientGroup.quotientBot
  have hne : a ≠ b := fun h => hab (by rw [h])
  exact ⟨⟨nontrivial_of_ne a b hne, hP, e.isSimpleGroup⟩, hZ⟩

theorem exists_pow_orderOf_eq_prime {G : Type*} [Group G] [Finite G] {g : G} (hg : g ≠ 1)
    (hodd : Odd (orderOf g)) : ∃ (k r : ℕ), r.Prime ∧ r ≠ 2 ∧ orderOf (g ^ k) = r := by
  have h1 : orderOf g ≠ 1 := fun h => hg (orderOf_eq_one_iff.mp h)
  set r := (orderOf g).minFac with hr
  have hrp : r.Prime := Nat.minFac_prime h1
  have hrd : r ∣ orderOf g := Nat.minFac_dvd _
  refine ⟨orderOf g / r, r, hrp, ?_, orderOf_pow_orderOf_div (orderOf_pos g).ne' hrd⟩
  intro h2
  rw [h2] at hrd
  exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr hrd)

theorem psl2_card_dvd_of_fixed
    {p f r : ℕ} [Fact p.Prime] (hp : Odd p) (hf : 0 < f)
    (h5 : 5 ≤ p ^ f) (h8 : p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) (hr : r.Prime) (hr2 : r ≠ 2)
    (α : MulAut PSL(2, GaloisField p f)) (hα : orderOf α = r)
    (S : Sylow 2 PSL(2, GaloisField p f))
    (hαS : ∀ x ∈ (S : Subgroup PSL(2, GaloisField p f)), α x = x)
    {H : Subgroup PSL(2, GaloisField p f)} (hH : ∀ x ∈ H, α x = x) :
    p ^ f = (p ^ (f / r)) ^ r ∧ 0 < f / r ∧
      Nat.card H ∣ p ^ (f / r) * ((p ^ (f / r)) ^ 2 - 1) / 2 := by
  obtain ⟨-, hrf, ⟨eα⟩⟩ := psl2_mulAut_of_centralizes_sylow_two hp hf h5 h8 hr hr2 α hα S hαS
  have hf' : 0 < f / r := Nat.div_pos (Nat.le_of_dvd hf hrf) hr.pos
  have hpow : p ^ f = (p ^ (f / r)) ^ r := by
    rw [← pow_mul, Nat.div_mul_cancel hrf]
  refine ⟨hpow, hf', ?_⟩
  have hK : Nat.card (GaloisField p (f / r)) = p ^ (f / r) := GaloisField.card p (f / r) hf'.ne'
  have hle : H ≤ α.toMonoidHom.eqLocus (MonoidHom.id _) := fun x hx => hH x hx
  have h1 := Subgroup.card_dvd_of_le hle
  rw [Nat.card_congr eα.toEquiv] at h1
  have h2 := psl2_card_formula (GaloisField p (f / r)) (isOddPrimePower_of_card hK hp hf')
  rw [hK] at h2
  rw [← h2]
  exact h1

variable {L : Type} [Group L] [Finite L]

theorem IsTypeJR.mulAut_eq_one
    (hL : IsTypeJR L) (φ : MulAut L) (hφ : Odd (orderOf φ)) {ℓ : L}
    (hℓ : orderOf ℓ = 2) (hφC : ∀ x ∈ Subgroup.centralizer ({ℓ} : Set L), φ x = x) :
    φ = 1 := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have : IsSimpleGroup L := hL.1
  have h2 : 2 ∣ Nat.card L := hℓ ▸ orderOf_dvd_natCard ℓ
  set C := Subgroup.centralizer ({ℓ} : Set L) with hC
  have hℓp : IsPGroup 2 (Subgroup.zpowers ℓ) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hℓ, pow_one])
  obtain ⟨S, hS⟩ := hℓp.exists_le_sylow
  have hℓS : ℓ ∈ (S : Subgroup L) := hS (Subgroup.mem_zpowers ℓ)
  obtain ⟨hSel, hScard⟩ := hL.sylow_two h2 S
  have hSab' := hL.2.1 S
  have hSab : ∀ x ∈ (S : Subgroup L), ∀ y ∈ (S : Subgroup L), x * y = y * x :=
    fun x hx y hy => setLike_mul_comm hx hy
  have hSC : ∀ {u : L}, u ∈ (S : Subgroup L) →
      (S : Subgroup L) ≤ Subgroup.centralizer ({u} : Set L) := fun hu x hx =>
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (hSab _ hx _ hu)
  obtain ⟨s, hsS, hs1, hsℓ⟩ : ∃ s ∈ (S : Subgroup L), s ≠ 1 ∧ s ≠ ℓ := by
    obtain ⟨⟨a, ha⟩, ⟨b, hb⟩, ha1, hb1, hab⟩ :=
      exists_ne_one_ne_of_three_le_card (H := (S : Subgroup L)) (by rw [hScard]; norm_num)
    by_cases haℓ : a = ℓ
    · exact ⟨b, hb, fun h => hb1 (Subtype.ext h),
        fun h => hab (Subtype.ext (show a = b by rw [haℓ, h]))⟩
    · exact ⟨a, ha, fun h => ha1 (Subtype.ext h), haℓ⟩
  have hs2 : orderOf s = 2 := orderOf_eq_prime
    (elemPow_eq_one_of_isElementaryAbelian (p := 2) (A := (S : Subgroup L)) s hsS) hs1
  obtain ⟨-, p, f, hp, M, hpodd, hf, h5, hMC, hMn, ⟨eM⟩, hCM⟩ := hL.2.2 s hs2
  have h8 := hL.mod_eight hs2 M hpodd hf h5 hMC hMn eM hCM
  obtain ⟨hSMcard, -, -, -⟩ := hL.sylow_two_of_mem S hsS hs2 M hpodd hf h5 hMC hMn eM hCM
  have hcardF : 4 ≤ Nat.card (GaloisField p f) := by
    rw [GaloisField.card p f hf.ne']
    omega
  have : IsSimpleGroup PSL(2, GaloisField p f) :=
    Matrix.ProjectiveSpecialLinearGroup.rank_two_simple hcardF
  have : IsSimpleGroup M := eM.isSimpleGroup
  have hMnab : ∃ a b : M, a * b ≠ b * a := exists_mul_ne_mul_of_mulEquiv_psl2 hcardF eM
  obtain ⟨hMq, hZM⟩ := isQuasisimple_of_isSimpleGroup' hMnab
  set Cs := Subgroup.centralizer ({s} : Set L) with hCs
  have hMnormC : Cs ≤ Subgroup.normalizer (M : Set L) :=
    (Subgroup.normal_subgroupOf_iff_le_normalizer hMC).mp hMn
  have hφs : φ s = s := hφC s (hSC hℓS hsS)
  have hCsφ : Cs.map φ.toMonoidHom = Cs := by
    rw [hCs, map_centralizer_singleton_mulEquiv, hφs]
  set M' := M.map φ.toMonoidHom with hM'
  have hM'C : M' ≤ Cs := by
    rw [← hCsφ]
    exact Subgroup.map_mono hMC
  have hCM' : Cs ≤ Subgroup.normalizer (M' : Set L) := by
    rw [hM', ← Subgroup.map_equiv_normalizer_eq, ← hCsφ]
    exact Subgroup.map_mono hMnormC
  have hMM' : M' = M := by
    have hn : ((M ⊓ M').subgroupOf M).Normal := by
      rw [Subgroup.normal_subgroupOf_iff_le_normalizer inf_le_left]
      exact (le_inf M.le_normalizer (hMC.trans hCM')).trans
        Subgroup.inf_normalizer_le_normalizer_inf
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal ((M ⊓ M').subgroupOf M) with h | h
    · exfalso
      have hbot : M ⊓ M' = ⊥ := by
        rw [eq_bot_iff]
        intro x hx
        have h1 : (⟨x, hx.1⟩ : M) ∈ (M ⊓ M').subgroupOf M := hx
        rw [h, Subgroup.mem_bot] at h1
        exact Subgroup.mem_bot.mpr (congrArg Subtype.val h1)
      have hcomm : ⁅M', M⁆ = ⊥ := by
        rw [← le_bot_iff, ← hbot, Subgroup.commutator_le]
        intro x hx y hy
        rw [commutatorElement_def]
        refine ⟨?_, ?_⟩
        · have h1 : x * y * x⁻¹ * y⁻¹ = (x * y * x⁻¹) * y⁻¹ := rfl
          rw [h1]
          exact M.mul_mem ((Subgroup.mem_normalizer_iff.mp (hMnormC (hM'C hx)) y).mp hy)
            (M.inv_mem hy)
        · have h1 : x * y * x⁻¹ * y⁻¹ = x * (y * x⁻¹ * y⁻¹) := by group
          rw [h1]
          exact M'.mul_mem hx
            ((Subgroup.mem_normalizer_iff.mp (hCM' (hMC hy)) x⁻¹).mp (M'.inv_mem hx))
      have hM'le : M' ≤ Subgroup.zpowers s := by
        rw [← hCM]
        exact le_inf hM'C (Subgroup.commutator_eq_bot_iff_le_centralizer.mp hcomm)
      obtain ⟨a, b, hab⟩ := hMnab
      apply hab
      apply Subtype.ext
      apply φ.injective
      have ha : φ a ∈ Subgroup.zpowers s := hM'le ⟨a, a.2, rfl⟩
      have hb : φ b ∈ Subgroup.zpowers s := hM'le ⟨b, b.2, rfl⟩
      obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp ha
      obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp hb
      rw [Subgroup.coe_mul, Subgroup.coe_mul, map_mul, map_mul, ← hi, ← hj, ← zpow_add,
        ← zpow_add, add_comm]
    · have h1 : M ≤ M' := by
        intro x hx
        have h2 : (⟨x, hx⟩ : M) ∈ (M ⊓ M').subgroupOf M := by
          rw [h]
          exact Subgroup.mem_top _
        exact h2.2
      have hcard : Nat.card M' = Nat.card M := Subgroup.card_map_of_injective φ.injective
      exact (Subgroup.eq_of_le_of_card_ge h1 hcard.le).symm
  have hℓM : ¬ M ≤ C := by
    intro h
    have h1 : ℓ ∈ Cs ⊓ Subgroup.centralizer (M : Set L) := by
      refine ⟨hSC hsS hℓS, ?_⟩
      show ℓ ∈ Subgroup.centralizer (M : Set L)
      rw [Subgroup.mem_centralizer_iff]
      intro x hx
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h hx)
    rw [hCM] at h1
    rcases eq_one_or_eq_of_mem_zpowers hs2 h1 with h1 | h1
    · rw [h1, orderOf_one] at hℓ
      omega
    · exact hsℓ h1.symm
  have hSN : (S : Subgroup L) ≤ Subgroup.normalizer (M : Set L) := (hSC hsS).trans hMnormC
  obtain ⟨m, hmM, hm⟩ := exists_inner_of_isQuasisimple hL.2.1 M hMq S hSN ℓ hℓS
  have hℓℓ : ℓ * ℓ = 1 := by rw [← pow_two, ← hℓ, pow_orderOf_eq_one]
  have hm2 : (⟨m, hmM⟩ : M) ^ 2 = 1 := by
    have hc : (⟨m, hmM⟩ : M) ^ 2 ∈ Subgroup.center M := by
      rw [Subgroup.mem_center_iff]
      intro y
      apply Subtype.ext
      have hy1 := hm y y.2
      have hmy : m * (y : L) * m⁻¹ ∈ M := M.mul_mem (M.mul_mem hmM y.2) (M.inv_mem hmM)
      have hy3 : ℓ * (ℓ * (y : L) * ℓ⁻¹) * ℓ⁻¹ = y := by
        calc ℓ * (ℓ * (y : L) * ℓ⁻¹) * ℓ⁻¹ = (ℓ * ℓ) * y * (ℓ * ℓ)⁻¹ := by group
          _ = y := by rw [hℓℓ]; group
      have hy2 : m * (m * (y : L) * m⁻¹) * m⁻¹ = y := by
        rw [← hm _ hmy, ← hy1]
        exact hy3
      simp only [Subgroup.coe_mul, pow_two]
      calc (y : L) * (m * m) = (m * (m * y * m⁻¹) * m⁻¹) * (m * m) := by rw [hy2]
        _ = m * m * y := by group
    rw [hZM, Subgroup.mem_bot] at hc
    exact hc
  have hm1 : (⟨m, hmM⟩ : M) ≠ 1 := by
    intro h1
    apply hℓM
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have h2 := hm x hx
    have h3 : m = 1 := congrArg Subtype.val h1
    rw [h3, one_mul, inv_one, mul_one] at h2
    calc x * ℓ = (ℓ * x * ℓ⁻¹) * ℓ := by rw [h2]
      _ = ℓ * x := by group
  have hmo : orderOf (⟨m, hmM⟩ : M) = 2 := orderOf_eq_prime hm2 hm1
  have hCMℓ : ∀ x : M, (x : L) ∈ C ↔ x ∈ Subgroup.centralizer ({⟨m, hmM⟩} : Set M) := by
    intro x
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have h1 := hm x x.2
    constructor
    · intro h
      apply Subtype.ext
      rw [Subgroup.coe_mul, Subgroup.coe_mul]
      have h2 : ℓ * (x : L) * ℓ⁻¹ = x := by rw [← h, mul_inv_cancel_right]
      rw [h2] at h1
      calc (x : L) * m = (m * x * m⁻¹) * m := by rw [← h1]
        _ = m * x := by group
    · intro h
      have h2 : (x : L) * m = m * x := by
        have := congrArg Subtype.val h
        rwa [Subgroup.coe_mul, Subgroup.coe_mul] at this
      have h3 : m * (x : L) * m⁻¹ = x := by rw [← h2, mul_inv_cancel_right]
      rw [h3] at h1
      calc (x : L) * ℓ = (ℓ * x * ℓ⁻¹) * ℓ := by rw [h1]
        _ = ℓ * x := by group
  have hφM : ∀ x : M, φ x ∈ M := by
    intro x
    have h : φ x ∈ M' := ⟨x, x.2, rfl⟩
    rwa [hMM'] at h
  have hφM' : ∀ x : M, φ⁻¹ x ∈ M := by
    intro x
    have : (x : L) ∈ M' := hMM'.symm ▸ x.2
    obtain ⟨y, hy, hyx⟩ := this
    rw [← hyx, MulEquiv.coe_toMonoidHom, MulAut.inv_apply_self]
    exact hy
  let φM : MulAut M :=
    { toFun := fun x => ⟨φ x, hφM x⟩
      invFun := fun x => ⟨φ⁻¹ x, hφM' x⟩
      left_inv := fun x => Subtype.ext (MulAut.inv_apply_self _ φ (x : L))
      right_inv := fun x => Subtype.ext (MulAut.apply_inv_self _ φ (x : L))
      map_mul' := fun x y => Subtype.ext (map_mul φ (x : L) (y : L)) }
  have hφMapply : ∀ x : M, ((φM x : M) : L) = φ x := fun x => rfl
  have hpowM : ∀ (k : ℕ) (x : M), (((φM ^ k) x : M) : L) = (φ ^ k) x := by
    intro k
    induction k with
    | zero => intro x; rfl
    | succ k ih =>
      intro x
      rw [pow_succ', MulAut.mul_apply, pow_succ', MulAut.mul_apply, hφMapply, ih]
  have hφMord : Odd (orderOf φM) := by
    refine Odd.of_dvd_nat hφ (orderOf_dvd_of_pow_eq_one ?_)
    apply MulEquiv.ext
    intro x
    apply Subtype.ext
    rw [hpowM, pow_orderOf_eq_one]
    rfl
  have hφMC : ∀ x : M, x ∈ Subgroup.centralizer ({⟨m, hmM⟩} : Set M) → φM x = x := by
    intro x hx
    apply Subtype.ext
    rw [hφMapply]
    exact hφC (x : L) ((hCMℓ x).mpr hx)
  have hφM1 : φM = 1 := by
    by_contra hne
    obtain ⟨k, r, hr, hr2, hrk⟩ := exists_pow_orderOf_eq_prime hne hφMord
    set α := MulAut.congr eM (φM ^ k) with hα
    have hαord : orderOf α = r := by rw [hα, MulEquiv.orderOf_eq, hrk]
    have hαfix : ∀ x : M, (∀ j : ℕ, ((φM ^ j) x : M) = x) → α (eM x) = eM x := by
      intro x hx
      rw [hα]
      show eM ((φM ^ k) (eM.symm (eM x))) = eM x
      rw [MulEquiv.symm_apply_apply, hx k]
    have hpowfix : ∀ x : M, φM x = x → ∀ j : ℕ, (φM ^ j) x = x := by
      intro x hx j
      induction j with
      | zero => rfl
      | succ j ih => rw [pow_succ, MulAut.mul_apply, hx, ih]
    set SM := ((S : Subgroup L) ⊓ M).subgroupOf M with hSM
    have hSMcard' : Nat.card SM = 4 := by
      rw [hSM, Nat.card_congr (Subgroup.subgroupOfEquivOfLe inf_le_right).toEquiv]
      exact hSMcard
    set SP := SM.map eM.toMonoidHom with hSP
    have hSPcard : Nat.card SP = 4 := by
      rw [hSP, Subgroup.card_map_of_injective eM.injective, hSMcard']
    have hK : Nat.card (GaloisField p f) = p ^ f := GaloisField.card p f hf.ne'
    obtain ⟨S₀⟩ := (inferInstance : Nonempty (Sylow 2 PSL(2, GaloisField p f)))
    have hS₀ := psl2_sylow_two_card_eq_four (GaloisField p f) hK hpodd hf h8 S₀
    let SP' : Sylow 2 PSL(2, GaloisField p f) :=
      Sylow.ofCard SP (by rw [hSPcard, ← hS₀, S₀.card_eq_multiplicity])
    have hαSP : ∀ x ∈ (SP' : Subgroup PSL(2, GaloisField p f)), α x = x := by
      intro x hx
      rw [Sylow.coe_ofCard] at hx
      obtain ⟨y, hy, rfl⟩ := hx
      apply hαfix
      apply hpowfix
      apply hφMC
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have hyS : (y : L) ∈ (S : Subgroup L) := (Subgroup.mem_subgroupOf.mp hy).1
      apply Subtype.ext
      rw [Subgroup.coe_mul, Subgroup.coe_mul]
      have h1 : (y : L) ∈ C := hSC hℓS hyS
      have h2 := (hCMℓ y).mp h1
      have h3 := congrArg Subtype.val (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp h2)
      rwa [Subgroup.coe_mul, Subgroup.coe_mul] at h3
    set H := (Subgroup.centralizer ({⟨m, hmM⟩} : Set M)).map eM.toMonoidHom with hH
    have hαH : ∀ x ∈ H, α x = x := by
      rintro _ ⟨y, hy, rfl⟩
      exact hαfix y (hpowfix y (hφMC y hy))
    obtain ⟨hpow, hf', hdvd⟩ := psl2_card_dvd_of_fixed hpodd hf h5 h8 hr hr2 α hαord SP' hαSP
      hαH
    have hHcard : p ^ f - 1 ≤ Nat.card H := by
      have hmo' : orderOf (eM ⟨m, hmM⟩) = 2 := by rw [MulEquiv.orderOf_eq, hmo]
      have hHeq : H = Subgroup.centralizer ({eM ⟨m, hmM⟩} : Set PSL(2, GaloisField p f)) :=
        map_centralizer_singleton_mulEquiv eM _
      rw [hHeq]
      have h1 := psl2_odd_centralizer_involution hpodd hf hmo'
      have hq : p ^ f % 4 = 1 ∨ p ^ f % 4 = 3 := by
        have := Nat.odd_iff.mp (hpodd.pow (n := f))
        omega
      rcases hq with hq | hq
      · rw [(h1.1 hq).1]
      · rw [(h1.2 hq).1]
        omega
    set q₀ := p ^ (f / r) with hq₀
    have hq₀3 : 3 ≤ q₀ := by
      have h1 : 3 ≤ p := by
        have := (Fact.out : p.Prime).two_le
        rcases hpodd with ⟨k, hk⟩
        omega
      calc 3 ≤ p := h1
        _ = p ^ 1 := (pow_one p).symm
        _ ≤ p ^ (f / r) := Nat.pow_le_pow_right (by omega) hf'
    have hr3 : 3 ≤ r := by
      have := hr.two_le
      omega
    have hcube : q₀ ^ 3 ≤ p ^ f := by
      rw [hpow]
      exact Nat.pow_le_pow_right (by omega) hr3
    have hHpos : 0 < q₀ * (q₀ ^ 2 - 1) / 2 := by
      apply Nat.div_pos _ (by norm_num)
      have : 2 ≤ q₀ ^ 2 - 1 := by
        have : 9 ≤ q₀ ^ 2 := by nlinarith
        omega
      nlinarith
    have hle := Nat.le_of_dvd hHpos hdvd
    have hbound : q₀ * (q₀ ^ 2 - 1) ≤ q₀ ^ 3 := by
      have : q₀ * (q₀ ^ 2 - 1) ≤ q₀ * q₀ ^ 2 := Nat.mul_le_mul_left _ (Nat.sub_le _ _)
      calc q₀ * (q₀ ^ 2 - 1) ≤ q₀ * q₀ ^ 2 := this
        _ = q₀ ^ 3 := by ring
    have h27 : 27 ≤ q₀ ^ 3 := by
      calc 27 = 3 ^ 3 := by norm_num
        _ ≤ q₀ ^ 3 := Nat.pow_le_pow_left hq₀3 3
    omega
  have hφMfix : ∀ x ∈ M, φ x = x := by
    intro x hx
    have := congrArg (fun ψ : MulAut M => ((ψ ⟨x, hx⟩ : M) : L)) hφM1
    rw [hφMapply, MulAut.one_apply] at this
    exact this
  have hco := (hL.2.2 ℓ hℓ).1
  have htop : C ⊔ M = ⊤ :=
    hco.2 _ (lt_of_le_of_ne le_sup_left fun h => hℓM (le_sup_right.trans h.symm.le))
  have hle : C ⊔ M ≤ φ.toMonoidHom.eqLocus (MonoidHom.id L) :=
    sup_le (fun x hx => hφC x hx) (fun x hx => hφMfix x hx)
  apply MulEquiv.ext
  intro x
  have hx : x ∈ φ.toMonoidHom.eqLocus (MonoidHom.id L) := hle (htop ▸ Subgroup.mem_top x)
  exact hx

end CFSG.Walter
