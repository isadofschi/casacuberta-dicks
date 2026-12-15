/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S2/AutOdd.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `hv` restated with `multiplicity` (padicValNat lemmas now use `multiplicity`).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import Mathlib.NumberTheory.Multiplicity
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PGammaL2
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Bender1970.S2.Basic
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
public import Mathlib.Analysis.SpecialFunctions.Log.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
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
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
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

public section

namespace CFSG.Walter

open CFSG.GorensteinWalter
open scoped MatrixGroups

theorem mul_sq_le_pow {q₀ r : ℕ} (hq₀ : 5 ≤ q₀) (hr : 3 ≤ r) : r * (q₀ + 1) ^ 2 ≤ q₀ ^ r := by
  induction r, hr using Nat.le_induction with
  | base => nlinarith [Nat.mul_le_mul hq₀ hq₀]
  | succ r hr ih =>
    have h1 : r + 1 ≤ q₀ * r := by nlinarith
    calc (r + 1) * (q₀ + 1) ^ 2 ≤ (q₀ * r) * (q₀ + 1) ^ 2 := Nat.mul_le_mul_right _ h1
      _ = q₀ * (r * (q₀ + 1) ^ 2) := by ring
      _ ≤ q₀ * q₀ ^ r := Nat.mul_le_mul_left _ ih
      _ = q₀ ^ (r + 1) := by ring

theorem lt_ordCompl_pow_sub_one {q₀ r : ℕ} (hq₀ : 3 ≤ q₀) (hodd : Odd q₀) (hr : r.Prime)
    (hr2 : r ≠ 2) : q₀ - 1 < ordCompl[r] (q₀ ^ r - 1) := by
  have : Fact r.Prime := ⟨hr⟩
  have hrodd : Odd r := hr.odd_of_ne_two hr2
  have hr3 : 3 ≤ r := by
    have := hr.two_le
    omega
  have hlt : q₀ < q₀ ^ r := by
    calc q₀ = q₀ ^ 1 := (pow_one q₀).symm
      _ < q₀ ^ r := Nat.pow_lt_pow_right (by omega) (by omega)
  by_cases hdvd : r ∣ q₀ - 1
  · have hrq : ¬ r ∣ q₀ := by
      intro h
      have h1 : r ∣ q₀ - (q₀ - 1) := Nat.dvd_sub h hdvd
      rw [show q₀ - (q₀ - 1) = 1 by omega] at h1
      exact hr.one_lt.ne' (Nat.dvd_one.mp h1)
    have hv : multiplicity r (q₀ ^ r - 1 ^ r) = multiplicity r (q₀ - 1) + multiplicity r r :=
      padicValNat.pow_sub_pow hrodd (by omega : 1 < q₀) hdvd hrq hr.ne_zero
    rw [one_pow, padicValNat_self] at hv
    have hproj : ordProj[r] (q₀ ^ r - 1) = r * ordProj[r] (q₀ - 1) := by
      rw [Nat.factorization_def _ hr, Nat.factorization_def _ hr, hv, pow_succ, mul_comm]
    have hproj_le : ordProj[r] (q₀ - 1) ≤ q₀ - 1 := Nat.ordProj_le r (by omega)
    have hNeq := Nat.ordProj_mul_ordCompl_eq_self (q₀ ^ r - 1) r
    have hq₀5 : 5 ≤ q₀ := by
      obtain ⟨k, hk⟩ := hdvd
      have h2 : 2 ∣ q₀ - 1 := by
        rcases hodd with ⟨j, hj⟩
        exact ⟨j, by omega⟩
      have hk2 : 2 ∣ k := by
        rw [hk] at h2
        exact (Nat.Coprime.dvd_mul_left (Nat.coprime_two_left.mpr hrodd)).mp h2
      rcases hk2 with ⟨j, rfl⟩
      have hj : j ≠ 0 := by
        rintro rfl
        omega
      have : r * (2 * j) ≥ 6 := by nlinarith [Nat.one_le_iff_ne_zero.mpr hj]
      omega
    have hbig := mul_sq_le_pow hq₀5 hr3
    by_contra hle
    push Not at hle
    have h1 : q₀ ^ r - 1 ≤ r * (q₀ - 1) * (q₀ - 1) := by
      calc q₀ ^ r - 1 = ordProj[r] (q₀ ^ r - 1) * ordCompl[r] (q₀ ^ r - 1) := hNeq.symm
        _ ≤ (r * (q₀ - 1)) * (q₀ - 1) :=
          Nat.mul_le_mul (by rw [hproj]; exact Nat.mul_le_mul_left _ hproj_le) hle
    obtain ⟨a, rfl⟩ : ∃ a, q₀ = a + 1 := ⟨q₀ - 1, by omega⟩
    simp only [Nat.add_sub_cancel] at h1
    have h2 : r * a * a + 4 * r * (a + 1) = r * (a + 1 + 1) ^ 2 := by ring
    have h3 : 2 ≤ 4 * r * (a + 1) := by nlinarith
    omega
  · have hnd : ¬ r ∣ q₀ ^ r - 1 := by
      intro h
      apply hdvd
      have h1 : ((q₀ ^ r - 1 : ℕ) : ZMod r) = 0 := (ZMod.natCast_eq_zero_iff _ _).mpr h
      rw [Nat.cast_sub (Nat.one_le_pow _ _ (by omega)), Nat.cast_pow, ZMod.pow_card,
        Nat.cast_one] at h1
      rw [← ZMod.natCast_eq_zero_iff, Nat.cast_sub (by omega), Nat.cast_one]
      exact h1
    have hcompl : ordCompl[r] (q₀ ^ r - 1) = q₀ ^ r - 1 := by
      rw [Nat.factorization_eq_zero_of_not_dvd hnd, pow_zero, Nat.div_one]
    rw [hcompl]
    omega

theorem lt_ordCompl_pow_add_one {q₀ r : ℕ} (hq₀ : 3 ≤ q₀) (hodd : Odd q₀) (hr : r.Prime)
    (hr2 : r ≠ 2) : q₀ + 1 < ordCompl[r] (q₀ ^ r + 1) := by
  have : Fact r.Prime := ⟨hr⟩
  have hrodd : Odd r := hr.odd_of_ne_two hr2
  have hr3 : 3 ≤ r := by
    have := hr.two_le
    omega
  have hlt : q₀ < q₀ ^ r := by
    calc q₀ = q₀ ^ 1 := (pow_one q₀).symm
      _ < q₀ ^ r := Nat.pow_lt_pow_right (by omega) (by omega)
  by_cases hdvd : r ∣ q₀ + 1
  · have hrq : ¬ r ∣ q₀ := by
      intro h
      have h1 : r ∣ q₀ + 1 - q₀ := Nat.dvd_sub hdvd h
      rw [show q₀ + 1 - q₀ = 1 by omega] at h1
      exact hr.one_lt.ne' (Nat.dvd_one.mp h1)
    have hv : multiplicity r (q₀ ^ r + 1 ^ r) = multiplicity r (q₀ + 1) + multiplicity r r :=
      padicValNat.pow_add_pow hrodd hdvd hrq hrodd
    rw [one_pow, padicValNat_self] at hv
    have hproj : ordProj[r] (q₀ ^ r + 1) = r * ordProj[r] (q₀ + 1) := by
      rw [Nat.factorization_def _ hr, Nat.factorization_def _ hr, hv, pow_succ, mul_comm]
    have hproj_le : ordProj[r] (q₀ + 1) ≤ q₀ + 1 := Nat.ordProj_le r (by omega)
    have hNeq := Nat.ordProj_mul_ordCompl_eq_self (q₀ ^ r + 1) r
    have hq₀5 : 5 ≤ q₀ := by
      obtain ⟨k, hk⟩ := hdvd
      have h2 : 2 ∣ q₀ + 1 := by
        rcases hodd with ⟨j, hj⟩
        exact ⟨j + 1, by omega⟩
      have hk2 : 2 ∣ k := by
        rw [hk] at h2
        exact (Nat.Coprime.dvd_mul_left (Nat.coprime_two_left.mpr hrodd)).mp h2
      rcases hk2 with ⟨j, rfl⟩
      have hj : j ≠ 0 := by
        rintro rfl
        omega
      have : r * (2 * j) ≥ 6 := by nlinarith [Nat.one_le_iff_ne_zero.mpr hj]
      omega
    have hbig := mul_sq_le_pow hq₀5 hr3
    by_contra hle
    push Not at hle
    have h1 : q₀ ^ r + 1 ≤ r * (q₀ + 1) * (q₀ + 1) := by
      calc q₀ ^ r + 1 = ordProj[r] (q₀ ^ r + 1) * ordCompl[r] (q₀ ^ r + 1) := hNeq.symm
        _ ≤ (r * (q₀ + 1)) * (q₀ + 1) :=
          Nat.mul_le_mul (by rw [hproj]; exact Nat.mul_le_mul_left _ hproj_le) hle
    have h4 : r * (q₀ + 1) * (q₀ + 1) = r * (q₀ + 1) ^ 2 := by ring
    omega
  · have hnd : ¬ r ∣ q₀ ^ r + 1 := by
      intro h
      apply hdvd
      have h1 : ((q₀ ^ r + 1 : ℕ) : ZMod r) = 0 := (ZMod.natCast_eq_zero_iff _ _).mpr h
      rw [Nat.cast_add, Nat.cast_pow, ZMod.pow_card, Nat.cast_one] at h1
      rw [← ZMod.natCast_eq_zero_iff, Nat.cast_add, Nat.cast_one]
      exact h1
    have hcompl : ordCompl[r] (q₀ ^ r + 1) = q₀ ^ r + 1 := by
      rw [Nat.factorization_eq_zero_of_not_dvd hnd, pow_zero, Nat.div_one]
    rw [hcompl]
    omega

theorem mem_zpowers_r_one_of_orderOf_ne_two {n : ℕ} {x : DihedralGroup n}
    (hx : orderOf x ≠ 2) : x ∈ Subgroup.zpowers (DihedralGroup.r 1) := by
  rcases x with i | i
  · obtain ⟨k, rfl⟩ := ZMod.intCast_surjective i
    exact ⟨k, DihedralGroup.r_one_zpow k⟩
  · exact absurd (DihedralGroup.orderOf_sr i) hx

theorem psl2_odd_false_of_mulAut
    {p f r : ℕ} [Fact p.Prime] (hp : Odd p) (hf : 0 < f)
    (h5 : 5 ≤ p ^ f) (h8 : p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) (hr : r.Prime) (hr2 : r ≠ 2)
    (α : MulAut PSL(2, GaloisField p f)) (hα : orderOf α = r)
    (S : Sylow 2 PSL(2, GaloisField p f))
    (hαS : ∀ x ∈ (S : Subgroup PSL(2, GaloisField p f)), α x = x)
    {ℓ : PSL(2, GaloisField p f)} (hℓS : ℓ ∈ (S : Subgroup PSL(2, GaloisField p f)))
    (hℓ : orderOf ℓ = 2)
    (hαD : ∀ x ∈ Subgroup.centralizer ({ℓ} : Set PSL(2, GaloisField p f)),
      Nat.Coprime (orderOf (x⁻¹ * α x)) r → α x = x) : False := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨-, hrf, ⟨eα⟩⟩ := psl2_mulAut_of_centralizes_sylow_two hp hf h5 h8 hr hr2 α hα S hαS
  have hf' : 0 < f / r := Nat.div_pos (Nat.le_of_dvd hf hrf) hr.pos
  have hpow : p ^ f = (p ^ (f / r)) ^ r := by rw [← pow_mul, Nat.div_mul_cancel hrf]
  set q₀ := p ^ (f / r) with hq₀
  have hq₀odd : Odd q₀ := hp.pow
  have hq₀3 : 3 ≤ q₀ := by
    have h1 : 3 ≤ p := by
      have := (Fact.out : p.Prime).two_le
      rcases hp with ⟨k, hk⟩
      omega
    calc 3 ≤ p := h1
      _ = p ^ 1 := (pow_one p).symm
      _ ≤ p ^ (f / r) := Nat.pow_le_pow_right (by omega) hf'
  have hrodd : Odd r := hr.odd_of_ne_two hr2
  have hr3 : 3 ≤ r := by
    have := hr.two_le
    omega
  have hmod : p ^ f % 8 = q₀ % 8 := by rw [hpow]; exact pow_mod_eight_of_odd hq₀odd hrodd
  have hq27 : 27 ≤ p ^ f := by
    rw [hpow]
    calc 27 = 3 ^ 3 := by norm_num
      _ ≤ q₀ ^ 3 := Nat.pow_le_pow_left hq₀3 3
      _ ≤ q₀ ^ r := Nat.pow_le_pow_right (by omega) hr3
  set D := Subgroup.centralizer ({ℓ} : Set PSL(2, GaloisField p f)) with hD
  set E := α.toMonoidHom.eqLocus (MonoidHom.id PSL(2, GaloisField p f)) with hE
  have hℓE : ℓ ∈ E := hαS ℓ hℓS
  set ℓE : E := ⟨ℓ, hℓE⟩ with hℓEdef
  have hℓE2 : orderOf (eα ℓE) = 2 := by rw [MulEquiv.orderOf_eq, Subgroup.orderOf_mk, hℓ]
  have hDEmap : (Subgroup.centralizer ({ℓE} : Set E)).map E.subtype = D ⊓ E := by
    ext x
    constructor
    · rintro ⟨y, hy, rfl⟩
      refine ⟨?_, y.2⟩
      show (y : PSL(2, GaloisField p f)) ∈ D
      have hy' : y ∈ Subgroup.centralizer ({ℓE} : Set E) := hy
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hy'
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (congrArg Subtype.val hy')
    · rintro ⟨hxD, hxE⟩
      refine ⟨⟨x, hxE⟩, ?_, rfl⟩
      have hxD' : x ∈ D := hxD
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hxD'
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (Subtype.ext hxD')
  have hDEcard : Nat.card (D ⊓ E : Subgroup PSL(2, GaloisField p f)) =
      Nat.card (Subgroup.centralizer ({eα ℓE} : Set PSL(2, GaloisField p (f / r)))) := by
    rw [← hDEmap, Subgroup.card_map_of_injective E.subtype_injective,
      ← map_centralizer_singleton_mulEquiv eα, Subgroup.card_map_of_injective eα.injective]
  obtain ⟨n, m, ⟨d⟩, hDn, hDEm, hNT⟩ : ∃ n m : ℕ, Nonempty (D ≃* DihedralGroup n) ∧
      Nat.card D = 2 * n ∧ Nat.card (D ⊓ E : Subgroup PSL(2, GaloisField p f)) = m ∧
        m < ordCompl[r] (2 * n) := by
    have hD1 := psl2_odd_centralizer_involution hp hf hℓ
    have hE1 := psl2_odd_centralizer_involution hp hf' hℓE2
    have hq : q₀ % 4 = 1 ∨ q₀ % 4 = 3 := by
      have := Nat.odd_iff.mp hq₀odd
      omega
    rcases hq with hq | hq
    · have hq' : p ^ f % 4 = 1 := by omega
      obtain ⟨hDc, hDd⟩ := hD1.1 hq'
      obtain ⟨hEc, -⟩ := hE1.1 hq
      refine ⟨(p ^ f - 1) / 2, q₀ - 1, hDd, ?_, by rw [hDEcard, hEc], ?_⟩
      · rw [hDc]
        omega
      · rw [show 2 * ((p ^ f - 1) / 2) = q₀ ^ r - 1 by rw [← hpow]; omega]
        exact lt_ordCompl_pow_sub_one hq₀3 hq₀odd hr hr2
    · have hq' : p ^ f % 4 = 3 := by omega
      obtain ⟨hDc, hDd⟩ := hD1.2 hq'
      obtain ⟨hEc, -⟩ := hE1.2 hq
      refine ⟨(p ^ f + 1) / 2, q₀ + 1, hDd, ?_, by rw [hDEcard, hEc], ?_⟩
      · rw [hDc]
        omega
      · rw [show 2 * ((p ^ f + 1) / 2) = q₀ ^ r + 1 by rw [← hpow]; omega]
        exact lt_ordCompl_pow_add_one hq₀3 hq₀odd hr hr2
  have hn0 : n ≠ 0 := by
    intro h
    rw [h, mul_zero] at hDn
    exact (Nat.card_pos (α := D)).ne' hDn
  set g₀ : PSL(2, GaloisField p f) :=
    ((d.symm (DihedralGroup.r 1) : D) : PSL(2, GaloisField p f)) with hg₀
  have hg₀D : g₀ ∈ D := (d.symm (DihedralGroup.r 1)).2
  have hg₀ord : orderOf g₀ = n := by
    rw [hg₀, Subgroup.orderOf_coe, MulEquiv.orderOf_eq, DihedralGroup.orderOf_r_one]
  have hrot : ∀ x ∈ D, orderOf x ≠ 2 → x ∈ Subgroup.zpowers g₀ := by
    intro x hx hx2
    have h1 : d ⟨x, hx⟩ ∈ Subgroup.zpowers (DihedralGroup.r 1) := by
      apply mem_zpowers_r_one_of_orderOf_ne_two
      rwa [MulEquiv.orderOf_eq, Subgroup.orderOf_mk]
    obtain ⟨k, hk⟩ := Subgroup.mem_zpowers_iff.mp h1
    refine Subgroup.mem_zpowers_iff.mpr ⟨k, ?_⟩
    have h2 : d.symm (DihedralGroup.r 1 ^ k) = ⟨x, hx⟩ := by
      rw [hk, MulEquiv.symm_apply_apply]
    rw [map_zpow] at h2
    rw [hg₀, ← Subgroup.coe_zpow, h2]
  have hαD' : ∀ x ∈ D, α x ∈ D := by
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hx ⊢
    rw [← hαS ℓ hℓS, ← map_mul, ← map_mul, hx]
  have hn3 : 3 ≤ n := by
    have : 26 ≤ 2 * n := by
      rw [← hDn]
      have hD1 := psl2_odd_centralizer_involution hp hf hℓ
      have hq : p ^ f % 4 = 1 ∨ p ^ f % 4 = 3 := by
        have := Nat.odd_iff.mp (hp.pow (n := f))
        omega
      rcases hq with hq | hq
      · rw [(hD1.1 hq).1]
        omega
      · rw [(hD1.2 hq).1]
        omega
    omega
  obtain ⟨k, hk⟩ : ∃ k : ℤ, g₀ ^ k = α g₀ := by
    apply Subgroup.mem_zpowers_iff.mp
    apply hrot _ (hαD' g₀ hg₀D)
    rw [MulEquiv.orderOf_eq, hg₀ord]
    omega
  set h₀ := g₀ ^ (ordProj[r] n) with hh₀
  have hh₀ord : orderOf h₀ = ordCompl[r] n := by
    rw [hh₀, orderOf_pow_of_dvd (pow_ne_zero _ hr.ne_zero) (hg₀ord ▸ Nat.ordProj_dvd n r),
      hg₀ord]
  have hαh₀ : α h₀ = h₀ ^ k := by
    rw [hh₀, map_pow, ← hk, ← zpow_natCast, ← zpow_natCast, ← zpow_mul, ← zpow_mul, mul_comm]
  have hfix : Subgroup.zpowers h₀ ≤ D ⊓ E := by
    intro x hx
    obtain ⟨j, rfl⟩ := Subgroup.mem_zpowers_iff.mp hx
    have hxD : h₀ ^ j ∈ D :=
      D.zpow_mem (D.pow_mem hg₀D _) j
    refine ⟨hxD, ?_⟩
    apply hαD _ hxD
    have hmem : (h₀ ^ j)⁻¹ * α (h₀ ^ j) ∈ Subgroup.zpowers h₀ := by
      rw [map_zpow, hαh₀, ← zpow_mul]
      exact Subgroup.mul_mem _ (Subgroup.inv_mem _ (Subgroup.zpow_mem_zpowers h₀ j))
        (Subgroup.zpow_mem_zpowers h₀ (k * j))
    have h1 := orderOf_dvd_of_mem_zpowers hmem
    rw [hh₀ord] at h1
    exact Nat.Coprime.coprime_dvd_left h1 (Nat.coprime_ordCompl hr hn0).symm
  have hK : Nat.card (GaloisField p f) = p ^ f := GaloisField.card p f hf.ne'
  have hS4 := psl2_sylow_two_isKleinFour (GaloisField p f) hK hp hf h8 S
  have hSD : (S : Subgroup PSL(2, GaloisField p f)) ≤ D ⊓ E := by
    intro x hx
    refine ⟨?_, hαS x hx⟩
    apply CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    have := hS4.isMulCommutative
    exact congrArg Subtype.val (this.is_comm.comm ⟨x, hx⟩ ⟨ℓ, hℓS⟩)
  have hSnot : ¬ (S : Subgroup PSL(2, GaloisField p f)) ≤ Subgroup.zpowers h₀ := by
    intro h
    have : IsCyclic ((S : Subgroup PSL(2, GaloisField p f)).subgroupOf (Subgroup.zpowers h₀)) :=
      Subgroup.isCyclic _
    have : IsCyclic (S : Subgroup PSL(2, GaloisField p f)) :=
      isCyclic_of_surjective (Subgroup.subgroupOfEquivOfLe h).toMonoidHom
        (MulEquiv.surjective _)
    exact hS4.not_isCyclic this
  have hdvd :
      Nat.card (Subgroup.zpowers h₀) ∣ Nat.card (D ⊓ E : Subgroup PSL(2, GaloisField p f)) :=
    Subgroup.card_dvd_of_le hfix
  rw [Nat.card_zpowers, hh₀ord, hDEm] at hdvd
  have hne : ordCompl[r] n ≠ m := by
    intro h
    apply hSnot
    have h1 : Subgroup.zpowers h₀ = D ⊓ E := Subgroup.eq_of_le_of_card_ge hfix (by
      rw [hDEm, Nat.card_zpowers, hh₀ord, h])
    rw [h1]
    exact hSD
  have hm0 : 0 < m := by
    rw [← hDEm]
    exact Nat.card_pos
  have h2n : ordCompl[r] (2 * n) = 2 * ordCompl[r] n := by
    rw [Nat.ordCompl_mul]
    congr 1
    rw [Nat.factorization_eq_zero_of_not_dvd (fun h => by
      have := Nat.le_of_dvd (by norm_num) h
      omega), pow_zero, Nat.div_one]
  obtain ⟨c, hc⟩ := hdvd
  rw [h2n] at hNT
  have hc2 : 2 ≤ c := by
    rcases c with _ | _ | c
    · omega
    · omega
    · omega
  nlinarith

theorem IsTypeL2Odd.false_of_mulAut
    {L : Type*} [Group L] [Finite L] (hL : IsTypeL2Odd L)
    {r : ℕ} (hr : r.Prime) (hr2 : r ≠ 2) (α : MulAut L) (hα : orderOf α = r) (S : Sylow 2 L)
    (hαS : ∀ x ∈ (S : Subgroup L), α x = x) {ℓ : L} (hℓS : ℓ ∈ (S : Subgroup L))
    (hℓ : orderOf ℓ = 2)
    (hαD : ∀ x ∈ Subgroup.centralizer ({ℓ} : Set L),
      Nat.Coprime (orderOf (x⁻¹ * α x)) r → α x = x) : False := by
  obtain ⟨p, f, hp, hpodd, hf, h5, h8, ⟨e⟩⟩ := hL
  have hes : Function.Surjective e.toMonoidHom := e.surjective
  have happ : ∀ y : L, MulAut.congr e α (e y) = e (α y) := by
    intro y
    show e (α (e.symm (e y))) = e (α y)
    rw [MulEquiv.symm_apply_apply]
  refine psl2_odd_false_of_mulAut hpodd hf h5 h8 hr hr2 (MulAut.congr e α)
    (by rwa [MulEquiv.orderOf_eq]) (S.mapSurjective hes) ?_ (ℓ := e ℓ) ?_
    (by rwa [MulEquiv.orderOf_eq]) ?_
  · intro x hx
    rw [Sylow.coe_mapSurjective] at hx
    obtain ⟨y, hy, rfl⟩ := hx
    rw [MulEquiv.coe_toMonoidHom, happ, hαS y hy]
  · rw [Sylow.coe_mapSurjective]
    exact ⟨ℓ, hℓS, rfl⟩
  · intro x hx hcop
    obtain ⟨y, rfl⟩ := e.surjective x
    have hy : y ∈ Subgroup.centralizer ({ℓ} : Set L) := by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hx ⊢
      apply e.injective
      rw [map_mul, map_mul]
      exact hx
    have h1 : (e y)⁻¹ * MulAut.congr e α (e y) = e (y⁻¹ * α y) := by
      rw [happ, map_mul, map_inv]
    rw [h1, MulEquiv.orderOf_eq] at hcop
    rw [happ, hαD y hy hcop]

end CFSG.Walter
