/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S2/Generation.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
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
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.Inner
public import CFSG.Walter.Bender1970.S2.PSL2Overgroups
public import CFSG.Walter.Defs
public import CFSG.Walter.JRFacts
public import CFSG.Walter.PSL2Facts.Odd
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
open scoped MatrixGroups

@[expose] def InvolutionCentralizersGenerate (L : Type*) [Group L] : Prop :=
  ∀ u v : L, orderOf u = 2 → orderOf v = 2 → u ≠ v →
    Subgroup.centralizer ({u} : Set L) ⊔ Subgroup.centralizer ({v} : Set L) = ⊤

theorem InvolutionCentralizersGenerate.of_mulEquiv {A B : Type*} [Group A] [Group B]
    (e : A ≃* B) (h : InvolutionCentralizersGenerate A) : InvolutionCentralizersGenerate B := by
  intro u v hu hv huv
  have h1 := h (e.symm u) (e.symm v) (by rwa [MulEquiv.orderOf_eq])
    (by rwa [MulEquiv.orderOf_eq]) (fun h' => huv (e.symm.injective h'))
  have h2 := congrArg (Subgroup.map e.toMonoidHom) h1
  rwa [Subgroup.map_sup, map_centralizer_singleton_mulEquiv, map_centralizer_singleton_mulEquiv,
    MulEquiv.apply_symm_apply, MulEquiv.apply_symm_apply,
    Subgroup.map_top_of_surjective _ e.surjective] at h2

theorem centralizer_sup_centralizer_eq_top {L : Type*} [Group L] [Finite L] {u v : L}
    (hu : orderOf u = 2) (hv : orderOf v = 2) (huv : u ≠ v)
    (hmax : IsCoatom (Subgroup.centralizer ({u} : Set L))) (hconj : IsConj u v)
    (hZu : (Subgroup.center (Subgroup.centralizer ({u} : Set L))).map
      (Subgroup.centralizer ({u} : Set L)).subtype = Subgroup.zpowers u)
    (hZv : (Subgroup.center (Subgroup.centralizer ({v} : Set L))).map
      (Subgroup.centralizer ({v} : Set L)).subtype = Subgroup.zpowers v) :
    Subgroup.centralizer ({u} : Set L) ⊔ Subgroup.centralizer ({v} : Set L) = ⊤ := by
  rcases hmax.le_iff.mp (le_sup_left : Subgroup.centralizer ({u} : Set L) ≤ _) with h | h
  · exact h
  · exfalso
    have hle : Subgroup.centralizer ({v} : Set L) ≤ Subgroup.centralizer ({u} : Set L) :=
      h ▸ le_sup_right
    obtain ⟨g, hg⟩ := isConj_iff.mp hconj
    have hcard : Nat.card (Subgroup.centralizer ({v} : Set L)) =
        Nat.card (Subgroup.centralizer ({u} : Set L)) := by
      rw [← hg, centralizer_conj_eq_map]
      exact Nat.card_congr ((MulAut.conj g).subgroupMap _).toEquiv.symm
    have heq : Subgroup.centralizer ({v} : Set L) = Subgroup.centralizer ({u} : Set L) :=
      Subgroup.eq_of_le_of_card_ge hle hcard.ge
    rw [heq] at hZv
    have hvu : v ∈ Subgroup.zpowers u := by
      rw [← hZu, hZv]
      exact Subgroup.mem_zpowers v
    have hv1 : v ≠ 1 := by rintro rfl; simp at hv
    rcases eq_one_or_eq_of_mem_zpowers hu hvu with h1 | h1
    · exact hv1 h1
    · exact huv h1.symm

theorem psl2_involutionCentralizersGenerate
    {p f : ℕ} [Fact p.Prime] (hp : Odd p) (hf : 0 < f)
    (h11 : 11 ≤ p ^ f) (h8 : p ^ f % 8 = 3 ∨ p ^ f % 8 = 5) :
    InvolutionCentralizersGenerate PSL(2, GaloisField p f) := by
  intro u v hu hv huv
  exact centralizer_sup_centralizer_eq_top hu hv huv
    (psl2_odd_centralizer_involution_isCoatom hp hf h11 h8 hu)
    (psl2_odd_isConj_of_orderOf_eq_two hp hf hu hv)
    (psl2_odd_center_centralizer_involution hp hf (by omega) hu)
    (psl2_odd_center_centralizer_involution hp hf (by omega) hv)

theorem IsTypeJR.involutionCentralizersGenerate {L : Type} [Group L] [Finite L]
    (hL : IsTypeJR L) : InvolutionCentralizersGenerate L := by
  intro u v hu hv huv
  exact centralizer_sup_centralizer_eq_top hu hv huv (hL.2.2 u hu).1
    (hL.isConj_of_orderOf_eq_two hu hv) (hL.center_centralizer hu) (hL.center_centralizer hv)

theorem involutionCentralizersGenerate_of_not_even
    {L : Type} [Group L] [Finite L]
    (hL : IsTypeL2 L ∨ IsTypeJR L) (h2 : ¬ IsTypeL2Even L) :
    InvolutionCentralizersGenerate L := by
  rcases hL with (heL | ⟨p, f, hp, hpodd, hf, h5, h8, ⟨e⟩⟩) | hL
  · exact absurd heL h2
  · by_cases h11 : 11 ≤ p ^ f
    · exact (psl2_involutionCentralizersGenerate hpodd hf h11 h8).of_mulEquiv e.symm
    · exact absurd (isTypeL2Even_of_mulEquiv_psl2_five hf (by omega) e) h2
  · exact hL.involutionCentralizersGenerate

theorem bender1970_2_6
    {X : Type} [Group X] [Finite X] (hX : IsAStar X) {U : Subgroup X}
    (hU : IsKleinFour U) {E : Subgroup X} (hE : IsComponentOf E ⊤)
    (hE2 : ¬ IsTypeL2Even (E ⧸ Subgroup.center E)) :
    E = ⨆ (s : X) (_ : s ∈ U) (_ : s ≠ 1), E ⊓ Subgroup.centralizer ({s} : Set X) := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have := hU
  set W := ⨆ (s : X) (_ : s ∈ U) (_ : s ≠ 1), E ⊓ Subgroup.centralizer ({s} : Set X) with hW
  have hWE : W ≤ E := iSup₂_le fun s _ => iSup_le fun _ => inf_le_left
  have hsW : ∀ s ∈ U, s ≠ 1 → E ⊓ Subgroup.centralizer ({s} : Set X) ≤ W := fun s hs hs1 =>
    le_iSup₂_of_le (f := fun s (_ : s ∈ U) => ⨆ (_ : s ≠ 1),
      E ⊓ Subgroup.centralizer ({s} : Set X)) s hs (le_iSup_of_le hs1 le_rfl)
  refine le_antisymm ?_ hWE
  by_cases hcent : ∃ s ∈ U, s ≠ 1 ∧ E ≤ Subgroup.centralizer ({s} : Set X)
  · obtain ⟨s, hs, hs1, hEs⟩ := hcent
    exact (le_inf le_rfl hEs).trans (hsW s hs hs1)
  push Not at hcent
  have hU2 : IsPGroup 2 U := IsPGroup.of_card (n := 2) (by rw [IsKleinFour.card_four]; norm_num)
  have hsq : ∀ s ∈ U, s * s = 1 := fun s hs =>
    congrArg Subtype.val (IsKleinFour.mul_self (⟨s, hs⟩ : U))
  have hinner : ∀ s ∈ U, ∃ k ∈ E, ∀ x ∈ E, s * x * s⁻¹ = k * x * k⁻¹ := fun s hs =>
    exists_inner_of_isPGroup hX.1 hU2 hE hs
  obtain ⟨a, ha, ha1, b, hb, hb1, hab⟩ : ∃ a ∈ U, a ≠ 1 ∧ ∃ b ∈ U, b ≠ 1 ∧ a ≠ b := by
    have := Fintype.ofFinite U
    have : Nontrivial U := by
      rw [← Finite.one_lt_card_iff_nontrivial, IsKleinFour.card_four]
      norm_num
    obtain ⟨⟨a, ha⟩, ha1⟩ := exists_ne (1 : U)
    refine ⟨a, ha, fun h => ha1 (Subtype.ext h), ?_⟩
    by_contra hcon
    push Not at hcon
    have hsub : (Finset.univ : Finset U) ⊆ {1, ⟨a, ha⟩} := by
      intro y _
      by_cases hy : (y : X) = 1
      · rw [Finset.mem_insert]
        exact Or.inl (Subtype.ext hy)
      · rw [Finset.mem_insert, Finset.mem_singleton]
        exact Or.inr (Subtype.ext (hcon y y.2 hy).symm)
    have h1 := Finset.card_le_card hsub
    rw [Finset.card_univ, IsKleinFour.card_four'] at h1
    have h2 := Finset.card_le_two (a := (1 : U)) (b := ⟨a, ha⟩)
    omega
  have hab1 : a * b ≠ 1 := by
    intro h
    apply hab
    have h' : b = a⁻¹ := (eq_inv_of_mul_eq_one_right h)
    rw [h', inv_eq_of_mul_eq_one_right (hsq a ha)]
  obtain ⟨ka, hka, hkaconj⟩ := hinner a ha
  obtain ⟨kb, hkb, hkbconj⟩ := hinner b hb
  set Z := Subgroup.center E with hZdef
  set π : E →* E ⧸ Z := QuotientGroup.mk' Z with hπ
  have hZodd : Odd (Nat.card Z) := odd_card_center_of_isQuasisimple hE.2.2 (hX.1.subgroup E)
  have htriv : ∀ s : X, ∀ k (hk : k ∈ E), (∀ x ∈ E, s * x * s⁻¹ = k * x * k⁻¹) →
      π ⟨k, hk⟩ = 1 → E ≤ Subgroup.centralizer ({s} : Set X) := fun s k hk hsk h1 =>
    le_centralizer_of_mk_eq_one hk hsk h1
  have hinv : ∀ s ∈ U, s ≠ 1 → ∀ k (hk : k ∈ E), (∀ x ∈ E, s * x * s⁻¹ = k * x * k⁻¹) →
      orderOf (π ⟨k, hk⟩) = 2 := fun s hs hs1 k hk hsk =>
    orderOf_mk_eq_two_of_inner (hsq s hs) hk hsk (hcent s hs hs1)
  set ua : E ⧸ Z := π ⟨ka, hka⟩ with hua
  set ub : E ⧸ Z := π ⟨kb, hkb⟩ with hub
  have hua2 := hinv a ha ha1 ka hka hkaconj
  have hub2 := hinv b hb hb1 kb hkb hkbconj
  have huab : ua ≠ ub := by
    intro h
    have habconj : ∀ x ∈ E, (a * b) * x * (a * b)⁻¹ = (ka * kb) * x * (ka * kb)⁻¹ := by
      intro x hx
      have hm : kb * x * kb⁻¹ ∈ E := E.mul_mem (E.mul_mem hkb hx) (E.inv_mem hkb)
      calc (a * b) * x * (a * b)⁻¹ = a * (b * x * b⁻¹) * a⁻¹ := by group
        _ = a * (kb * x * kb⁻¹) * a⁻¹ := by rw [hkbconj x hx]
        _ = ka * (kb * x * kb⁻¹) * ka⁻¹ := hkaconj _ hm
        _ = (ka * kb) * x * (ka * kb)⁻¹ := by group
    have h1 : π ⟨ka * kb, E.mul_mem hka hkb⟩ = 1 := by
      have : (⟨ka * kb, E.mul_mem hka hkb⟩ : E) = ⟨ka, hka⟩ * ⟨kb, hkb⟩ := rfl
      rw [this, map_mul, ← hua, ← hub, ← h, ← pow_two, ← hua2, pow_orderOf_eq_one]
    exact hcent (a * b) (U.mul_mem ha hb) hab1 (htriv (a * b) (ka * kb) _ habconj h1)
  have hgen : InvolutionCentralizersGenerate (E ⧸ Z) :=
    involutionCentralizersGenerate_of_not_even (hX.isTypeL2_or_isTypeJR hE) hE2
  have htop := hgen ua ub hua2 hub2 huab
  have hlift : ∀ s ∈ U, ∀ k (hk : k ∈ E), (∀ x ∈ E, s * x * s⁻¹ = k * x * k⁻¹) →
      ((Subgroup.centralizer ({s} : Set X)).subgroupOf E).map π =
        Subgroup.centralizer ({π ⟨k, hk⟩} : Set (E ⧸ Z)) := by
    intro s hs k hk hsk
    have hcomap : (Subgroup.centralizer ({s} : Set X)).subgroupOf E =
        (Subgroup.centralizer ({π ⟨k, hk⟩} : Set (E ⧸ Z))).comap π := by
      ext x
      rw [Subgroup.mem_subgroupOf, Subgroup.mem_comap]
      exact mem_centralizer_iff_of_inner hZodd (hsq s hs) hk hsk x
    rw [hcomap, Subgroup.map_comap_eq_self_of_surjective (QuotientGroup.mk'_surjective Z)]
  set Ca := (Subgroup.centralizer ({a} : Set X)).subgroupOf E with hCa
  set Cb := (Subgroup.centralizer ({b} : Set X)).subgroupOf E with hCb
  have hsup : (Ca ⊔ Cb) ⊔ Z = ⊤ := by
    have h1 : (Ca ⊔ Cb).map π = ⊤ := by
      rw [Subgroup.map_sup, hlift a ha ka hka hkaconj, hlift b hb kb hkb hkbconj]
      exact htop
    have h2 := congrArg (Subgroup.comap π) h1
    rwa [Subgroup.comap_map_eq, Subgroup.comap_top, hπ, QuotientGroup.ker_mk'] at h2
  have hCab : Ca ⊔ Cb = ⊤ := eq_top_of_sup_center_eq_top hE.2.2.2.1 hsup
  intro x hx
  have hx' : (⟨x, hx⟩ : E) ∈ Ca ⊔ Cb := hCab ▸ Subgroup.mem_top _
  have hle : (Ca ⊔ Cb).map E.subtype ≤ W := by
    rw [Subgroup.map_sup]
    refine sup_le ?_ ?_
    · rintro _ ⟨y, hy, rfl⟩
      exact hsW a ha ha1 ⟨y.2, hy⟩
    · rintro _ ⟨y, hy, rfl⟩
      exact hsW b hb hb1 ⟨y.2, hy⟩
  exact hle ⟨⟨x, hx⟩, hx', rfl⟩

theorem isKleinFour_of_mulEquiv {A B : Type*} [Group A] [Group B] (e : A ≃* B)
    (h : IsKleinFour A) : IsKleinFour B :=
  ⟨(Nat.card_congr e.toEquiv).symm.trans h.card_four,
    (Monoid.exponent_eq_of_mulEquiv e).symm.trans h.exponent_two⟩

theorem bender1970_2_6_subgroup
    {G : Type} [Group G] [Finite G] {H : Subgroup G}
    (hH : IsAStar H) {U : Subgroup G} (hUH : U ≤ H) (hU : IsKleinFour U) {E : Subgroup G}
    (hE : IsComponentOf E H) (hE2 : ¬ IsTypeL2Even (E ⧸ Subgroup.center E)) :
    E = ⨆ (s : G) (_ : s ∈ U) (_ : s ≠ 1), E ⊓ Subgroup.centralizer ({s} : Set G) := by
  set U' := U.subgroupOf H
  set E' := E.subgroupOf H
  let eE : E' ≃* E := Subgroup.subgroupOfEquivOfLe hE.1
  have hU' : IsKleinFour U' := isKleinFour_of_mulEquiv (Subgroup.subgroupOfEquivOfLe hUH).symm hU
  have hE' : IsComponentOf E' ⊤ := fstar_isComponentOf_subgroupOf_top hE
  have hE2' : ¬ IsTypeL2Even (E' ⧸ Subgroup.center E') := by
    rintro ⟨f, hf, ⟨φ⟩⟩
    exact hE2 ⟨f, hf, ⟨(QuotientGroup.congr _ _ eE (Subgroup.map_center_eq eE)).symm.trans φ⟩⟩
  have hmain := bender1970_2_6 hH hU' hE' hE2'
  refine le_antisymm ?_ (iSup₂_le fun s _ => iSup_le fun _ => inf_le_left)
  intro x hx
  have hx' : (⟨x, hE.1 hx⟩ : H) ∈ E' := hx
  rw [hmain] at hx'
  have hle : (⨆ (s : H) (_ : s ∈ U') (_ : s ≠ 1),
      E' ⊓ Subgroup.centralizer ({s} : Set H)).map H.subtype ≤
      ⨆ (s : G) (_ : s ∈ U) (_ : s ≠ 1), E ⊓ Subgroup.centralizer ({s} : Set G) := by
    rw [Subgroup.map_iSup]
    refine iSup_le fun s => ?_
    rw [Subgroup.map_iSup]
    refine iSup_le fun hs => ?_
    rw [Subgroup.map_iSup]
    refine iSup_le fun hs1 => ?_
    have hsU : (s : G) ∈ U := hs
    have hs1' : (s : G) ≠ 1 := fun h => hs1 (Subtype.ext h)
    refine le_trans ?_ (le_iSup₂_of_le (f := fun (t : G) (_ : t ∈ U) => ⨆ (_ : t ≠ 1),
      E ⊓ Subgroup.centralizer ({t} : Set G)) (s : G) hsU (le_iSup_of_le hs1' le_rfl))
    rintro _ ⟨y, ⟨hyE, hyC⟩, rfl⟩
    refine ⟨hyE, ?_⟩
    have hyC' : y ∈ Subgroup.centralizer ({s} : Set H) := hyC
    show (y : G) ∈ Subgroup.centralizer ({(s : G)} : Set G)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hyC' ⊢
    exact congrArg Subtype.val hyC'
  exact hle ⟨_, hx', rfl⟩

end CFSG.Walter
