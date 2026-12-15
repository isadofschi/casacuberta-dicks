/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S5/PSL2Even.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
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
public import CFSG.Walter.Bender1970.S2.AutEven
public import CFSG.Walter.Bender1970.S2.Inner
public import CFSG.Walter.Bender1970.S38.Component
public import CFSG.Walter.PSL2Facts.Even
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
open scoped MatrixGroups

section PSL2

variable {f : ℕ}

theorem psl2_even_eq_one_of_smul_eq (hf : 2 ≤ f) {P P' : Sylow 2 PSL(2, GaloisField 2 f)}
    (h : P ≠ P') {x : PSL(2, GaloisField 2 f)} (hx : x ∈ (P : Subgroup PSL(2, GaloisField 2 f)))
    (hxP' : x • P' = P') : x = 1 := by
  have h1 : x ∈ Subgroup.normalizer ((P' : Subgroup PSL(2, GaloisField 2 f)) :
      Set PSL(2, GaloisField 2 f)) ⊓ P := ⟨Sylow.smul_eq_iff_mem_normalizer.mp hxP', hx⟩
  rw [psl2_even_normalizer_inf_eq_bot hf (Ne.symm h)] at h1
  exact Subgroup.mem_bot.mp h1

theorem psl2_even_card_sylow_ne (hf : 2 ≤ f) (P : Sylow 2 PSL(2, GaloisField 2 f)) :
    Nat.card {Q : Sylow 2 PSL(2, GaloisField 2 f) // Q ≠ P} = 2 ^ f := by
  classical
  have h1 := psl2_even_card_sylow (show f ≠ 0 by omega)
  have : Fintype (Sylow 2 PSL(2, GaloisField 2 f)) := Fintype.ofFinite _
  rw [Nat.card_eq_fintype_card] at h1 ⊢
  rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq, h1]
  simp

theorem psl2_even_exists_smul_eq (hf : 2 ≤ f) (P : Sylow 2 PSL(2, GaloisField 2 f))
    {P₁ P₂ : Sylow 2 PSL(2, GaloisField 2 f)} (h₁ : P₁ ≠ P) (h₂ : P₂ ≠ P) :
    ∃ x ∈ (P : Subgroup PSL(2, GaloisField 2 f)), x • P₁ = P₂ := by
  classical
  set L := PSL(2, GaloisField 2 f) with hLdef
  have hf0 : f ≠ 0 := by omega
  have hne : ∀ s ∈ (P : Subgroup L), s • P₁ ≠ P := by
    intro s hs h
    apply h₁
    have h1 : s⁻¹ • P = P :=
      Sylow.smul_eq_iff_mem_normalizer.mpr (Subgroup.le_normalizer ((P : Subgroup L).inv_mem hs))
    calc P₁ = s⁻¹ • (s • P₁) := (inv_smul_smul s P₁).symm
      _ = s⁻¹ • P := by rw [h]
      _ = P := h1
  let g : ↥(P : Subgroup L) → {Q : Sylow 2 L // Q ≠ P} := fun s => ⟨(s : L) • P₁, hne s s.2⟩
  have hg : Function.Injective g := by
    intro s s' hss'
    have h1 : (s : L) • P₁ = (s' : L) • P₁ := congrArg Subtype.val hss'
    have h2 : ((s' : L)⁻¹ * s) • P₁ = P₁ := by rw [mul_smul, h1, inv_smul_smul]
    have h3 := psl2_even_eq_one_of_smul_eq hf (Ne.symm h₁)
      ((P : Subgroup L).mul_mem ((P : Subgroup L).inv_mem s'.2) s.2) h2
    rw [inv_mul_eq_one] at h3
    exact Subtype.ext h3.symm
  have hcardP : Nat.card (P : Subgroup L) = 2 ^ f := (psl2_even_sylow_two hf P).2
  have hcard : Nat.card {Q : Sylow 2 L // Q ≠ P} = 2 ^ f := psl2_even_card_sylow_ne hf P
  have hbij : Function.Bijective g := hg.bijective_of_nat_card_le (by rw [hcardP, hcard])
  obtain ⟨s, hs⟩ := hbij.2 ⟨P₂, h₂⟩
  exact ⟨s, s.2, congrArg Subtype.val hs⟩

theorem psl2_even_eq_top_of_normalizer_le (hf : 2 ≤ f) (P : Sylow 2 PSL(2, GaloisField 2 f))
    {Y : Subgroup PSL(2, GaloisField 2 f)}
    (hNY : Subgroup.normalizer ((P : Subgroup PSL(2, GaloisField 2 f)) :
      Set PSL(2, GaloisField 2 f)) ≤ Y)
    {y : PSL(2, GaloisField 2 f)} (hyY : y ∈ Y) (hy : y • P ≠ P) : Y = ⊤ := by
  classical
  have hf0 : f ≠ 0 := by omega
  have hPY : (P : Subgroup PSL(2, GaloisField 2 f)) ≤ Y := Subgroup.le_normalizer.trans hNY
  have htrans : ∀ Q : Sylow 2 PSL(2, GaloisField 2 f), ∃ z ∈ Y, z • P = Q := by
    intro Q
    by_cases hQ : Q = y • P
    · exact ⟨y, hyY, hQ.symm⟩
    · have hyP : (y • P : Sylow 2 PSL(2, GaloisField 2 f)) ≤ Y := by
        intro x hx
        rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem,
          MulAut.smul_def, MulAut.conj_inv_apply] at hx
        have := Y.mul_mem (Y.mul_mem hyY (hPY hx)) (Y.inv_mem hyY)
        simpa [mul_assoc] using this
      obtain ⟨x, hx, hxQ⟩ := psl2_even_exists_smul_eq hf (y • P) (Ne.symm hy) hQ
      exact ⟨x, hyP hx, hxQ⟩
  have : MulAction.IsPretransitive Y (Sylow 2 PSL(2, GaloisField 2 f)) := by
    refine ⟨fun Q₁ Q₂ => ?_⟩
    obtain ⟨z₁, hz₁, hz₁Q⟩ := htrans Q₁
    obtain ⟨z₂, hz₂, hz₂Q⟩ := htrans Q₂
    refine ⟨⟨z₂, hz₂⟩ * ⟨z₁, hz₁⟩⁻¹, ?_⟩
    rw [mul_smul, Subgroup.smul_def, Subgroup.smul_def]
    change (z₂ : PSL(2, GaloisField 2 f)) • ((z₁ : PSL(2, GaloisField 2 f))⁻¹ • Q₁) = Q₂
    rw [← hz₁Q, inv_smul_smul, hz₂Q]
  have hidx := MulAction.index_stabilizer_of_transitive Y P
  have hstab : Nat.card (MulAction.stabilizer Y P) =
      Nat.card (Subgroup.normalizer ((P : Subgroup PSL(2, GaloisField 2 f)) :
        Set PSL(2, GaloisField 2 f))) := by
    refine Nat.card_congr ⟨fun x => ⟨(x : PSL(2, GaloisField 2 f)), ?_⟩,
      fun x => ⟨⟨x, hNY x.2⟩, ?_⟩,
      fun x => rfl, fun x => rfl⟩
    · exact Sylow.smul_eq_iff_mem_normalizer.mp x.2
    · exact Sylow.smul_eq_iff_mem_normalizer.mpr x.2
  have hcardY := (MulAction.stabilizer Y P).card_mul_index
  rw [hstab, hidx, psl2_even_card_normalizer_sylow_two hf0, psl2_even_card_sylow hf0] at hcardY
  apply Subgroup.eq_top_of_card_eq
  rw [← hcardY, psl2_even_card hf0]
  have hq : 1 ≤ 2 ^ f := Nat.one_le_two_pow
  have : (2 ^ f) ^ 2 - 1 = (2 ^ f + 1) * (2 ^ f - 1) := by
    rw [← Nat.sq_sub_sq, one_pow]
  rw [this]
  ring

theorem psl2_even_torus (hf : 2 ≤ f) {P P' : Sylow 2 PSL(2, GaloisField 2 f)} (h : P ≠ P') :
    Odd (Nat.card (Subgroup.normalizer ((P : Subgroup PSL(2, GaloisField 2 f)) :
        Set PSL(2, GaloisField 2 f)) ⊓ Subgroup.normalizer
        ((P' : Subgroup PSL(2, GaloisField 2 f)) : Set PSL(2, GaloisField 2 f)) :
        Subgroup PSL(2, GaloisField 2 f))) ∧
      (∀ u ∈ (P : Subgroup PSL(2, GaloisField 2 f)), u ≠ 1 →
        ∀ v ∈ (P : Subgroup PSL(2, GaloisField 2 f)), v ≠ 1 →
        ∃ r ∈ Subgroup.normalizer ((P : Subgroup PSL(2, GaloisField 2 f)) :
            Set PSL(2, GaloisField 2 f)) ⊓ Subgroup.normalizer
            ((P' : Subgroup PSL(2, GaloisField 2 f)) : Set PSL(2, GaloisField 2 f)),
          r * u * r⁻¹ = v) ∧
      (∃ w ∈ Subgroup.normalizer (((Subgroup.normalizer ((P : Subgroup PSL(2, GaloisField 2 f)) :
            Set PSL(2, GaloisField 2 f)) ⊓ Subgroup.normalizer
            ((P' : Subgroup PSL(2, GaloisField 2 f)) : Set PSL(2, GaloisField 2 f)) :
            Subgroup PSL(2, GaloisField 2 f))) : Set PSL(2, GaloisField 2 f)),
          w • P ≠ P) ∧
      ∀ ℓ : PSL(2, GaloisField 2 f), orderOf ℓ = 2 →
        ¬ Subgroup.normalizer ((P : Subgroup PSL(2, GaloisField 2 f)) :
            Set PSL(2, GaloisField 2 f)) ⊓ Subgroup.normalizer
            ((P' : Subgroup PSL(2, GaloisField 2 f)) : Set PSL(2, GaloisField 2 f)) ≤
          Subgroup.centralizer ({ℓ} : Set PSL(2, GaloisField 2 f)) := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set L := PSL(2, GaloisField 2 f) with hLdef
  have hf0 : f ≠ 0 := by omega
  set NP := Subgroup.normalizer ((P : Subgroup L) : Set L) with hNP
  set NP' := Subgroup.normalizer ((P' : Subgroup L) : Set L) with hNP'
  set R := NP ⊓ NP' with hR
  have hRP : R ⊓ P = ⊥ := by
    rw [eq_bot_iff]
    rintro x ⟨⟨-, hx'⟩, hxP⟩
    have h1 : x ∈ NP' ⊓ P := ⟨hx', hxP⟩
    rwa [hNP', psl2_even_normalizer_inf_eq_bot hf (Ne.symm h)] at h1
  have hRcard : Nat.card R = 2 ^ f - 1 := by
    have horb : MulAction.orbit NP P' = {Q : Sylow 2 L | Q ≠ P} := by
      ext Q
      constructor
      · rintro ⟨n, rfl⟩ hnP
        have hnP' : (n : L) • P' = P := hnP
        have h1 : (n : L) • P = P := Sylow.smul_eq_iff_mem_normalizer.mpr n.2
        exact h (MulAction.injective (n : L) (h1.trans hnP'.symm))
      · intro hQ
        obtain ⟨x, hx, hxQ⟩ := psl2_even_exists_smul_eq hf P (Ne.symm h) hQ
        exact ⟨⟨x, Subgroup.le_normalizer hx⟩, hxQ⟩
    have hidx := MulAction.index_stabilizer NP P'
    rw [horb] at hidx
    have hcardQ : ({Q : Sylow 2 L | Q ≠ P} : Set (Sylow 2 L)).ncard = 2 ^ f := by
      rw [← Nat.card_coe_set_eq]
      exact psl2_even_card_sylow_ne hf P
    rw [hcardQ] at hidx
    have hstab : Nat.card (MulAction.stabilizer NP P') = Nat.card R := by
      refine Nat.card_congr ⟨fun x => ⟨(x : L), x.1.2, ?_⟩, fun x => ⟨⟨x, x.2.1⟩, ?_⟩,
        fun x => rfl, fun x => rfl⟩
      · exact Sylow.smul_eq_iff_mem_normalizer.mp x.2
      · exact Sylow.smul_eq_iff_mem_normalizer.mpr x.2.2
    have h1 := (MulAction.stabilizer NP P').card_mul_index
    rw [hstab, hidx, psl2_even_card_normalizer_sylow_two hf0] at h1
    exact Nat.eq_of_mul_eq_mul_right (by positivity) (h1.trans (mul_comm _ _))
  have hq : 4 ≤ 2 ^ f := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  refine ⟨?_, ?_, ?_, ?_⟩
  ·
    rw [hRcard]
    exact Nat.Even.sub_odd (by omega) (even_iff_two_dvd.mpr (dvd_pow_self 2 hf0)) odd_one
  ·
    intro u hu hu1
    have hCu := psl2_even_centralizer_involution hf P hu hu1
    have hfree : ∀ r ∈ R, r * u * r⁻¹ = u → r = 1 := by
      intro r hr hru
      have hrC : r ∈ Subgroup.centralizer ({u} : Set L) := by
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        calc r * u = r * u * r⁻¹ * r := by group
          _ = u * r := by rw [hru]
      rw [hCu] at hrC
      have : r ∈ R ⊓ P := ⟨hr, hrC⟩
      rwa [hRP, Subgroup.mem_bot] at this
    set T : Set L := {v | v ∈ (P : Subgroup L) ∧ v ≠ 1} with hT
    have hTcard : Nat.card T = 2 ^ f - 1 := by
      have : T = ((P : Subgroup L) : Set L) \ {1} := Set.ext fun v => Iff.rfl
      rw [Nat.card_coe_set_eq, this, Set.ncard_sdiff_singleton_of_mem ((P : Subgroup L).one_mem),
        ← Nat.card_coe_set_eq, SetLike.coe_sort_coe, (psl2_even_sylow_two hf P).2]
    let φ : R → T := fun r => ⟨(r : L) * u * (r : L)⁻¹,
      (Subgroup.mem_normalizer_iff.mp r.2.1 u).mp hu, fun h1 => hu1 (by
        calc u = (r : L)⁻¹ * ((r : L) * u * (r : L)⁻¹) * r := by group
          _ = 1 := by rw [h1]; group)⟩
    have hφ : Function.Injective φ := by
      intro r₁ r₂ h12
      have h' : (r₁ : L) * u * (r₁ : L)⁻¹ = r₂ * u * (r₂ : L)⁻¹ := congrArg Subtype.val h12
      have h1 := hfree ((r₂ : L)⁻¹ * r₁) (R.mul_mem (R.inv_mem r₂.2) r₁.2) (by
        calc (r₂ : L)⁻¹ * r₁ * u * ((r₂ : L)⁻¹ * r₁)⁻¹
            = (r₂ : L)⁻¹ * ((r₁ : L) * u * (r₁ : L)⁻¹) * r₂ := by group
          _ = u := by rw [h']; group)
      rw [inv_mul_eq_one] at h1
      exact Subtype.ext h1.symm
    have hbij : Function.Bijective φ := hφ.bijective_of_nat_card_le (by rw [hRcard, hTcard])
    intro v hv hv1
    obtain ⟨r, hr⟩ := hbij.2 ⟨v, hv, hv1⟩
    exact ⟨r, r.2, congrArg Subtype.val hr⟩
  ·
    obtain ⟨g, hg⟩ := MulAction.exists_smul_eq L P P'
    have hgP' : g • P' ≠ P' := by
      intro h1
      apply h
      calc P = g⁻¹ • (g • P) := (inv_smul_smul g P).symm
        _ = g⁻¹ • (g • P') := by rw [hg, h1]
        _ = P' := inv_smul_smul g P'
    obtain ⟨x, hx, hxP⟩ := psl2_even_exists_smul_eq hf P' hgP' (Ne.symm h).symm
    set w := x * g with hw
    have hwP : w • P = P' := by
      rw [hw, mul_smul, hg]
      exact Sylow.smul_eq_iff_mem_normalizer.mpr (Subgroup.le_normalizer hx)
    have hwP' : w • P' = P := by rw [hw, mul_smul, hxP]
    have hconjN : ∀ {Q : Sylow 2 L} {n : L}, n ∈ Subgroup.normalizer ((Q : Subgroup L) : Set L) →
        w * n * w⁻¹ ∈ Subgroup.normalizer (((w • Q : Sylow 2 L) : Subgroup L) : Set L) := by
      intro Q n hn
      have hn' : n • Q = Q := Sylow.smul_eq_iff_mem_normalizer.mpr hn
      apply Sylow.smul_eq_iff_mem_normalizer.mp
      rw [mul_smul, mul_smul, inv_smul_smul, hn']
    refine ⟨w, mem_normalizer_of_conj_mem' fun r hr => ⟨?_, ?_⟩, ?_⟩
    · have := hconjN hr.2
      rwa [hwP'] at this
    · have := hconjN hr.1
      rwa [hwP] at this
    · rw [hwP]
      exact Ne.symm h
  ·
    intro ℓ hℓ hRℓ
    have hℓp : IsPGroup 2 (Subgroup.zpowers ℓ) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hℓ, pow_one])
    obtain ⟨Q, hQ⟩ := hℓp.exists_le_sylow
    have hℓ1 : ℓ ≠ 1 := by
      rintro rfl
      rw [orderOf_one] at hℓ
      omega
    rw [psl2_even_centralizer_involution hf Q (hQ (Subgroup.mem_zpowers ℓ)) hℓ1] at hRℓ
    have hdvd : Nat.card R ∣ 2 ^ f := (psl2_even_sylow_two hf Q).2 ▸ Subgroup.card_dvd_of_le hRℓ
    rw [hRcard] at hdvd
    obtain ⟨k, -, hk⟩ := (Nat.dvd_prime_pow Nat.prime_two).mp hdvd
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · rw [pow_zero] at hk
      omega
    · have h2 : 2 ∣ 2 ^ f - 1 := hk ▸ dvd_pow_self 2 hk0.ne'
      have h3 : 2 ∣ 2 ^ f := dvd_pow_self 2 hf0
      omega

end PSL2

section Lift

variable {K : Type} [Group K] [Finite K] {f : ℕ} {φ : K →* PSL(2, GaloisField 2 f)}

theorem mem_of_map_mem_of_ker_eq_center (hZ : Odd (Nat.card (Subgroup.center K)))
    (hker : φ.ker = Subgroup.center K) {P : Subgroup K} (hP : IsPGroup 2 P) {s : K} {kS : ℕ}
    (hs : s ^ 2 ^ kS = 1) (hsP : φ s ∈ P.map φ) : s ∈ P := by
  obtain ⟨kP, hkP⟩ := exists_pow_eq_one_of_isPGroup hP
  obtain ⟨p, hp, hps⟩ := hsP
  set z := p⁻¹ * s with hz
  have hzZ : z ∈ Subgroup.center K := by
    rw [← hker, MonoidHom.mem_ker, hz, map_mul, map_inv, hps, inv_mul_cancel]
  have hcomm : Commute p⁻¹ s := by
    have h1 : s = p * z := by rw [hz, mul_inv_cancel_left]
    rw [h1]
    exact (Commute.inv_left (Commute.refl p)).mul_right (Subgroup.mem_center_iff.mp hzZ p⁻¹)
  have hs' : s ^ 2 ^ (kS + kP) = 1 := by rw [pow_add, pow_mul, hs, one_pow]
  have hp' : p ^ 2 ^ (kS + kP) = 1 := by rw [pow_add, mul_comm, pow_mul, hkP p hp, one_pow]
  have hzk : z ^ 2 ^ (kS + kP) = 1 := by
    rw [hz, hcomm.mul_pow, inv_pow, hp', hs', inv_one, one_mul]
  have hz1 := eq_one_of_mem_center_of_pow hZ hzZ hzk
  rw [hz, inv_mul_eq_one] at hz1
  rw [← hz1]
  exact hp

theorem eq_of_map_eq_of_ker_eq_center (hZ : Odd (Nat.card (Subgroup.center K)))
    (hker : φ.ker = Subgroup.center K) {P : Subgroup K} (hP : IsPGroup 2 P) {x y : K}
    (hx : x ∈ P) (hy : y ∈ P) (h : φ x = φ y) : x = y := by
  obtain ⟨k, hk⟩ := exists_pow_eq_one_of_isPGroup hP
  have h1 : x⁻¹ * y ∈ Subgroup.center K := by
    rw [← hker, MonoidHom.mem_ker, map_mul, map_inv, h, inv_mul_cancel]
  have h2 := eq_one_of_mem_center_of_pow hZ h1 (hk _ (P.mul_mem (P.inv_mem hx) hy))
  rw [inv_mul_eq_one] at h2
  exact h2

theorem mem_normalizer_of_map_mem_normalizer (hZ : Odd (Nat.card (Subgroup.center K)))
    (hker : φ.ker = Subgroup.center K) (P : Sylow 2 K) {x : K}
    (hx : φ x ∈ Subgroup.normalizer (((P : Subgroup K).map φ : Subgroup _) :
      Set PSL(2, GaloisField 2 f))) : x ∈ Subgroup.normalizer ((P : Subgroup K) : Set K) := by
  obtain ⟨k, hk⟩ := exists_pow_eq_one_of_isPGroup P.isPGroup
  refine mem_normalizer_of_conj_mem' fun y hy => ?_
  refine mem_of_map_mem_of_ker_eq_center hZ hker P.isPGroup (kS := k) ?_ ?_
  · rw [conj_pow, hk y hy, mul_one, mul_inv_cancel]
  · rw [map_mul, map_mul, map_inv]
    exact (Subgroup.mem_normalizer_iff.mp hx (φ y)).mp ⟨y, hy, rfl⟩

theorem exists_torus_of_surjective (hf : 2 ≤ f) (hK : commutator K = ⊤)
    (hZ : Odd (Nat.card (Subgroup.center K))) (hφ : Function.Surjective φ)
    (hker : φ.ker = Subgroup.center K) (P : Sylow 2 K) :
    ∃ R : Subgroup K, R ≤ Subgroup.normalizer ((P : Subgroup K) : Set K) ∧ Odd (Nat.card R) ∧
      (∀ u ∈ (P : Subgroup K), u ≠ 1 → ∀ v ∈ (P : Subgroup K), v ≠ 1 →
        ∃ r ∈ R, r * u * r⁻¹ = v) ∧
      (∀ ℓ : K, orderOf ℓ = 2 → ¬ R ≤ Subgroup.centralizer ({ℓ} : Set K)) ∧
      ∀ Y : Subgroup K, Subgroup.normalizer ((P : Subgroup K) : Set K) ≤ Y →
        Subgroup.normalizer (R : Set K) ≤ Y → Y = ⊤ := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hf0 : f ≠ 0 := by omega
  set Pb : Sylow 2 PSL(2, GaloisField 2 f) := P.mapSurjective hφ with hPbdef
  have hPb : (Pb : Subgroup PSL(2, GaloisField 2 f)) = (P : Subgroup K).map φ :=
    Sylow.coe_mapSurjective _ _
  obtain ⟨P', hP'⟩ : ∃ P' : Sylow 2 PSL(2, GaloisField 2 f), Pb ≠ P' := by
    have : Nontrivial (Sylow 2 PSL(2, GaloisField 2 f)) := by
      rw [← Finite.one_lt_card_iff_nontrivial, psl2_even_card_sylow hf0]
      have : 1 ≤ 2 ^ f := Nat.one_le_two_pow
      omega
    obtain ⟨P', hP'⟩ := exists_ne Pb
    exact ⟨P', Ne.symm hP'⟩
  obtain ⟨hRodd, hRtr, ⟨w, hwN, hwP⟩, hRinv⟩ := psl2_even_torus hf hP'
  set Rb := Subgroup.normalizer ((Pb : Subgroup PSL(2, GaloisField 2 f)) :
    Set PSL(2, GaloisField 2 f)) ⊓ Subgroup.normalizer ((P' : Subgroup PSL(2, GaloisField 2 f)) :
    Set PSL(2, GaloisField 2 f)) with hRbdef
  set R := Rb.comap φ with hRdef
  have hφP : ∀ {x : K}, φ x ∈ Subgroup.normalizer ((Pb : Subgroup PSL(2, GaloisField 2 f)) :
      Set PSL(2, GaloisField 2 f)) → x ∈ Subgroup.normalizer ((P : Subgroup K) : Set K) :=
    fun hx => mem_normalizer_of_map_mem_normalizer hZ hker P (hPb ▸ hx)
  have hRN : R ≤ Subgroup.normalizer ((P : Subgroup K) : Set K) := fun r hr => hφP hr.1
  have hZ1 : ∀ z ∈ Subgroup.center K, z ^ 2 = 1 → z = 1 := fun z hz hz2 =>
    eq_one_of_mem_center_of_pow hZ hz (m := 1) (by rw [pow_one]; exact hz2)
  have hφne : ∀ x : K, x ^ 2 = 1 → x ≠ 1 → φ x ≠ 1 := fun x hx2 hx1 hφx =>
    hx1 (hZ1 x (by rw [← hker]; exact hφx) hx2)
  refine ⟨R, hRN, ?_, ?_, ?_, ?_⟩
  ·
    by_contra hodd
    rw [Nat.not_odd_iff_even] at hodd
    obtain ⟨r, hr⟩ := exists_prime_orderOf_dvd_card' (G := R) 2 (even_iff_two_dvd.mp hodd)
    have hr2 : (r : K) ^ 2 = 1 := by
      rw [← Subgroup.coe_pow, ← hr, pow_orderOf_eq_one, Subgroup.coe_one]
    have hr1 : (r : K) ≠ 1 := by
      intro h
      rw [← Subgroup.orderOf_coe, h, orderOf_one] at hr
      omega
    have h1 : orderOf (⟨φ r, r.2⟩ : Rb) ∣ 2 := orderOf_dvd_of_pow_eq_one
      (Subtype.ext (by rw [Subgroup.coe_pow, ← map_pow, hr2, map_one]; rfl))
    have h2 : orderOf (⟨φ r, r.2⟩ : Rb) ∣ Nat.card Rb := orderOf_dvd_natCard _
    have h3 : orderOf (⟨φ r, r.2⟩ : Rb) = 1 :=
      Nat.eq_one_of_dvd_coprimes (Nat.coprime_two_left.mpr hRodd) h1 h2
    rw [orderOf_eq_one_iff] at h3
    exact hφne r hr2 hr1 (congrArg Subtype.val h3)
  ·
    obtain ⟨kP, hkP⟩ := exists_pow_eq_one_of_isPGroup P.isPGroup
    have hφ1 : ∀ u ∈ (P : Subgroup K), u ≠ 1 → φ u ≠ 1 := by
      intro u hu hu1 h
      apply hu1
      have h1 : u ∈ Subgroup.center K := by rw [← hker]; exact h
      exact eq_one_of_mem_center_of_pow hZ h1 (hkP u hu)
    intro u hu hu1 v hv hv1
    obtain ⟨rb, hrb, hrbuv⟩ := hRtr (φ u) (hPb ▸ ⟨u, hu, rfl⟩) (hφ1 u hu hu1) (φ v)
      (hPb ▸ ⟨v, hv, rfl⟩) (hφ1 v hv hv1)
    obtain ⟨r, rfl⟩ := hφ rb
    refine ⟨r, hrb, eq_of_map_eq_of_ker_eq_center hZ hker P.isPGroup
      ((Subgroup.mem_normalizer_iff.mp (hRN hrb) u).mp hu) hv ?_⟩
    rw [map_mul, map_mul, map_inv, hrbuv]
  ·
    intro ℓ hℓ hRℓ
    have hℓ2 : ℓ ^ 2 = 1 := by rw [← hℓ, pow_orderOf_eq_one]
    have hℓ1 : ℓ ≠ 1 := by
      rintro rfl
      rw [orderOf_one] at hℓ
      omega
    have hφℓ : orderOf (φ ℓ) = 2 :=
      orderOf_eq_prime (by rw [← map_pow, hℓ2, map_one]) (hφne ℓ hℓ2 hℓ1)
    apply hRinv (φ ℓ) hφℓ
    intro rb hrb
    obtain ⟨r, rfl⟩ := hφ rb
    have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hRℓ (show r ∈ R from hrb))
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← map_mul, ← map_mul, h1]
  ·
    intro Y hNY hNRY
    have hNY' : Subgroup.normalizer ((Pb : Subgroup PSL(2, GaloisField 2 f)) :
        Set PSL(2, GaloisField 2 f)) ≤ Y.map φ := by
      intro xb hxb
      obtain ⟨x, rfl⟩ := hφ xb
      exact ⟨x, hNY (hφP hxb), rfl⟩
    obtain ⟨w₀, rfl⟩ := hφ w
    have hw₀ : w₀ ∈ Subgroup.normalizer (R : Set K) := by
      refine mem_normalizer_of_conj_mem' fun r hr => ?_
      show φ (w₀ * r * w₀⁻¹) ∈ Rb
      rw [map_mul, map_mul, map_inv]
      exact (Subgroup.mem_normalizer_iff.mp hwN (φ r)).mp hr
    have hYtop := psl2_even_eq_top_of_normalizer_le hf Pb hNY' ⟨w₀, hNRY hw₀, rfl⟩ hwP
    apply eq_top_of_sup_center_eq_top hK
    rw [eq_top_iff]
    intro k _
    obtain ⟨y, hy, hyk⟩ := (hYtop ▸ Subgroup.mem_top (φ k) : φ k ∈ Y.map φ)
    have hz : y⁻¹ * k ∈ Subgroup.center K := by
      rw [← hker, MonoidHom.mem_ker, map_mul, map_inv, hyk, inv_mul_cancel]
    have : k = y * (y⁻¹ * k) := by group
    rw [this]
    exact Subgroup.mul_mem_sup hy hz

end Lift

end CFSG.Walter
