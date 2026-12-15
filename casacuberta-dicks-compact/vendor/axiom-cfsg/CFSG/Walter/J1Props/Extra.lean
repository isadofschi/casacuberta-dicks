/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1Props/Extra.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Mathlib.Data.Matrix.Notation` → `Mathlib.LinearAlgebra.Matrix.Notation` (Mathlib move).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.NativeSporadicJ1
public import CFSG.Foundations.KCore
public import CFSG.Open.WalterAbelianSylowTwoMilestoneDefs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Gorenstein.Chapter8_2
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.CentralizerCondition
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.Lemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.GroupAction.SeriesPiGroup
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Complements
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.CentralizerControl
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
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
public import CFSG.Walter.J1.A5Inv
public import CFSG.Walter.J1.Bender41
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.Seven
public import CFSG.Walter.J1.SevenIndex
public import CFSG.Walter.J1.SylowOdd
public import CFSG.Walter.J1Props.Elt
public import CFSG.Walter.J1Props.Facts
public import CFSG.Walter.J1Props.Hyp
public import CFSG.Walter.J1Props.NormQuot
public import CFSG.Walter.J1Recog.A5Facts
public import CFSG.Walter.J1Recog.Pres
public import CFSG.Walter.J1Recog.Setup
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
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.End
public import Mathlib.Algebra.Group.MinimalAxioms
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
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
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
public import Mathlib.Analysis.Normed.Ring.Lemmas
public import Mathlib.Analysis.Real.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Pow.NNReal
public import Mathlib.Analysis.SpecialFunctions.Sqrt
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
public import Mathlib.LinearAlgebra.Matrix.Notation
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
public import Mathlib.FieldTheory.IsAlgClosed.Classification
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
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.FreeGroup.Reduce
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
public import Mathlib.GroupTheory.PresentedGroup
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
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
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
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Bool
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.Presentation.GroupPresentation
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.Walter.J1Props

open CFSG.Walter.J1Recog CFSG.Open Word

theorem exists_zpowers_sup_eq {L : Type*} [Group L] (P : Subgroup L) (h : IsCyclic (normQuot P)) :
    ∃ g ∈ Subgroup.normalizer (P : Set L),
      Subgroup.zpowers g ⊔ Subgroup.centralizer (P : Set L) = Subgroup.normalizer (P : Set L) := by
  obtain ⟨q, hq⟩ := h.exists_generator
  obtain ⟨g, rfl⟩ := QuotientGroup.mk_surjective q
  refine ⟨g, g.2, le_antisymm (sup_le (Subgroup.zpowers_le.mpr g.2)
    (Subgroup.centralizer_le_normalizer _)) ?_⟩
  intro n hn
  obtain ⟨k, hk⟩ := hq (QuotientGroup.mk ⟨n, hn⟩)
  have hk' : ((g ^ k)⁻¹ * ⟨n, hn⟩ : Subgroup.normalizer (P : Set L)) ∈
      (Subgroup.centralizer (P : Set L)).subgroupOf (Subgroup.normalizer (P : Set L)) := by
    rw [← QuotientGroup.eq]
    rw [← hk, QuotientGroup.mk_zpow]
  rw [Subgroup.mem_subgroupOf] at hk'
  have : n = (g : L) ^ k * (((g ^ k)⁻¹ * ⟨n, hn⟩ : Subgroup.normalizer (P : Set L)) : L) := by
    simp
  rw [this]
  exact Subgroup.mul_mem_sup (Subgroup.zpow_mem_zpowers _ _) hk'

theorem card_sylow_odd {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) (P : Sylow p walterJ1) :
    Nat.card (P : Subgroup walterJ1) = 1 ∨ Nat.card (P : Subgroup walterJ1) = p := by
  by_cases hd : p ∣ 175560
  · right
    have hp : p = 3 ∨ p = 5 ∨ p = 7 ∨ p = 11 ∨ p = 19 := by
      rcases prime_dvd_card (Fact.out : p.Prime) hd with h | h
      · exact absurd h hp2
      · exact h
    obtain ⟨g, hg⟩ := exists_eq_zpowers_conj hp P
    rw [hg, Nat.card_zpowers, ← MulAut.conj_apply, MulEquiv.orderOf_eq, orderOf_yJ hp]
  · left
    rw [sylow_eq_bot_of_not_dvd hd P, Subgroup.card_bot]

theorem arith_centralizer :
    ∀ pe ∈ [(7, 6), (11, 10), (19, 6)], ∀ a ∈ Nat.divisors 1463, ∀ k ∈ Nat.divisors 120,
      pe.1 ∣ a → pe.2 ∣ k → a ∣ 175560 / (a * k) - 1 → 175560 / (a * k) ≠ 1 → a = pe.1 := by
  decide +kernel

theorem card_normalizer_eq_mul {L : Type*} [Group L] (Q : Subgroup L) :
    Nat.card (Subgroup.normalizer (Q : Set L)) =
      Nat.card (normQuot Q) * Nat.card (Subgroup.centralizer (Q : Set L)) := by
  rw [Subgroup.card_eq_card_quotient_mul_card_subgroup
    ((Subgroup.centralizer (Q : Set L)).subgroupOf (Subgroup.normalizer (Q : Set L))),
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe
      (Subgroup.centralizer_le_normalizer (Q : Set L))).toEquiv]

theorem normalizer_le_normalizer_centralizer {L : Type*} [Group L] (H : Subgroup L) :
    Subgroup.normalizer (H : Set L) ≤
      Subgroup.normalizer ((Subgroup.centralizer (H : Set L) : Subgroup L) : Set L) := by
  intro g hg
  rw [Subgroup.mem_normalizer_iff] at hg ⊢
  intro y
  rw [Subgroup.mem_centralizer_iff, Subgroup.mem_centralizer_iff]
  constructor
  · intro hy h hh
    have hh' : g⁻¹ * h * g ∈ H := (hg _).mpr (by
      rw [show g * (g⁻¹ * h * g) * g⁻¹ = h by group]
      exact hh)
    calc h * (g * y * g⁻¹) = g * ((g⁻¹ * h * g) * y) * g⁻¹ := by group
      _ = g * (y * (g⁻¹ * h * g)) * g⁻¹ := by rw [hy _ hh']
      _ = g * y * g⁻¹ * h := by group
  · intro hy h hh
    have := hy _ ((hg h).mp hh)
    have h2 : g * (h * y) * g⁻¹ = g * (y * h) * g⁻¹ := by
      calc g * (h * y) * g⁻¹ = g * h * g⁻¹ * (g * y * g⁻¹) := by group
        _ = g * y * g⁻¹ * (g * h * g⁻¹) := this
        _ = g * (y * h) * g⁻¹ := by group
    simpa using h2

theorem centralizer_zpowers_eq {L : Type*} [Group L] (x : L) :
    Subgroup.centralizer ((Subgroup.zpowers x : Subgroup L) : Set L) =
      Subgroup.centralizer ({x} : Set L) := by
  rw [Subgroup.zpowers_eq_closure, Subgroup.centralizer_closure]

theorem centralizer_sylow_eq
    {p : ℕ} [Fact p.Prime] (hp : p = 7 ∨ p = 11 ∨ p = 19)
    (P : Sylow p walterJ1) :
    Subgroup.centralizer ((P : Subgroup walterJ1) : Set walterJ1) = P := by
  have hp' : p = 3 ∨ p = 5 ∨ p = 7 ∨ p = 11 ∨ p = 19 := by
    rcases hp with rfl | rfl | rfl <;> simp
  obtain ⟨g, hg⟩ := exists_eq_zpowers_conj hp' P
  set x := g * yJ p * g⁻¹ with hx
  set t := g * iJ p * g⁻¹ with ht
  have hxo : orderOf x = p := by
    rw [hx, ← MulAut.conj_apply, MulEquiv.orderOf_eq, orderOf_yJ hp']
  have hx1 : x ≠ 1 := by
    intro h1
    rw [h1, orderOf_one] at hxo
    exact (Fact.out : p.Prime).one_lt.ne hxo
  have hx30 : Nat.Coprime (orderOf x) 30 := by
    rw [hxo]
    rcases hp with rfl | rfl | rfl <;> norm_num
  obtain ⟨hi, hiy⟩ := iJ_inv hp'
  have hto : orderOf t = 2 := by rw [ht, ← MulAut.conj_apply, MulEquiv.orderOf_eq, hi]
  have htx : t * x * t⁻¹ = x⁻¹ := by
    rw [ht, hx, show g * iJ p * g⁻¹ * (g * yJ p * g⁻¹) * (g * iJ p * g⁻¹)⁻¹ =
      g * (iJ p * yJ p * (iJ p)⁻¹) * g⁻¹ by group, hiy]
    group
  set A := Subgroup.centralizer ({x} : Set walterJ1) with hA
  have hCP : Subgroup.centralizer ((P : Subgroup walterJ1) : Set walterJ1) = A := by
    rw [hg, centralizer_zpowers_eq]
  rw [hCP]
  have hPA : (P : Subgroup walterJ1) ≤ A := by
    rw [hg, Subgroup.zpowers_le, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  set N := Subgroup.normalizer ((A : Subgroup walterJ1) : Set walterJ1)
  have hk := jankoHyp.card_normalizer_eq hx1 hx30 hto htx
  have hmod := jankoHyp.dvd_index_sub_one hx1 hx30 hto htx
  have hA30 := jankoHyp.coprime_card_centralizer hx1 hx30
  set k := Nat.card (N ⊓ Subgroup.centralizer ({t} : Set walterJ1) : Subgroup walterJ1)
  have hk120 : k ∣ 120 := by
    rw [← card_centralizer_of_orderOf_eq_two hto]
    exact Subgroup.card_dvd_of_le inf_le_right
  have hpA : p ∣ Nat.card A := by
    rw [← hxo]
    exact Subgroup.orderOf_dvd_natCard A (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl)
  have hA1463 : Nat.card A ∣ 1463 := by
    have h1 : Nat.card A ∣ 120 * 1463 := by
      rw [show 120 * 1463 = 175560 by norm_num, ← card_walterJ1]
      exact Subgroup.card_subgroup_dvd_card A
    exact (Nat.Coprime.dvd_of_dvd_mul_left (J1.JankoHyp.coprime_of_coprime_thirty hA30) h1)
  set e := Nat.card (normQuot (P : Subgroup walterJ1))
  have he : e ∣ k := by
    have hNP : Subgroup.normalizer ((P : Subgroup walterJ1) : Set walterJ1) ≤ N := by
      rw [hg]
      exact normalizer_le_normalizer_centralizer _ |>.trans (by rw [centralizer_zpowers_eq])
    have h1 := Subgroup.card_dvd_of_le hNP
    rw [card_normalizer_eq_mul, hk, hCP] at h1
    have hpos : 0 < Nat.card A := Nat.card_pos
    rw [mul_comm] at h1
    exact Nat.dvd_of_mul_dvd_mul_left hpos h1
  have hidx : N.index = 175560 / (Nat.card A * k) := by
    have := N.card_mul_index
    rw [hk, card_walterJ1] at this
    have hpos : 0 < Nat.card A * k := Nat.mul_pos Nat.card_pos Nat.card_pos
    rw [← this, Nat.mul_div_cancel_left _ hpos]
  have hne1 : N.index ≠ 1 := by
    intro h1
    have hN : N = ⊤ := Subgroup.index_eq_one.mp h1
    have : A.Normal := by
      rw [← Subgroup.normalizer_eq_top_iff]
      exact hN
    rcases isSimpleGroup_walterJ1.eq_bot_or_eq_top_of_normal A with h0 | h0
    · have : x ∈ A := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
      rw [h0, Subgroup.mem_bot] at this
      exact hx1 this
    · rw [h0, Subgroup.card_top, card_walterJ1] at hA1463
      norm_num at hA1463
  have he' : e = if p = 11 then 10 else 6 := by
    rcases hp with rfl | rfl | rfl
    · exact (J2_seven P).2
    · exact (J2_eleven P).2
    · exact (J2_nineteen P).2
  have hcard : Nat.card A = p := by
    have harith := arith_centralizer
    rw [hidx] at hmod hne1
    have hAd : Nat.card A ∈ Nat.divisors 1463 := Nat.mem_divisors.mpr ⟨hA1463, by norm_num⟩
    have hkd : k ∈ Nat.divisors 120 := Nat.mem_divisors.mpr ⟨hk120, by norm_num⟩
    rcases hp with rfl | rfl | rfl
    · exact harith (7, 6) (by simp) _ hAd k hkd hpA (by rw [he'] at he; simpa using he) hmod hne1
    · exact harith (11, 10) (by simp) _ hAd k hkd hpA (by rw [he'] at he; simpa using he) hmod hne1
    · exact harith (19, 6) (by simp) _ hAd k hkd hpA (by rw [he'] at he; simpa using he) hmod hne1
  refine (Subgroup.eq_of_le_of_card_ge hPA ?_).symm
  rw [hcard, hg, Nat.card_zpowers, hxo]

theorem isSolvable_of_abelian_index_two {G : Type*} [Group G] {H A : Subgroup G} [Finite H]
    (hAH : A ≤ H) (hA : ∀ x ∈ A, ∀ y ∈ A, x * y = y * x) (hidx : Nat.card A * 2 = Nat.card H) :
    Group.IsSolvable H := by
  have : Finite A := Finite.of_injective _ (Subgroup.inclusion_injective hAH)
  set A' := A.subgroupOf H
  have hA'idx : A'.index = 2 := by
    have h := A'.card_mul_index
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hAH).toEquiv] at h
    have hpos : 0 < Nat.card A := Nat.card_pos
    exact Nat.eq_of_mul_eq_mul_left hpos (h.trans hidx.symm)
  have hn : A'.Normal := Subgroup.normal_of_index_eq_two hA'idx
  have h1 : Group.IsSolvable A' := Group.isSolvable_of_comm fun a b =>
    Subtype.ext (Subtype.ext (hA _ a.2 _ b.2))
  have h2 : Group.IsSolvable (H ⧸ A') := by
    have hcyc : IsCyclic (H ⧸ A') := isCyclic_of_prime_card (p := 2) (hp := ⟨Nat.prime_two⟩)
      (by rw [← Subgroup.index_eq_card, hA'idx])
    exact Group.isSolvable_of_comm fun a b => mul_comm' a b
  exact Group.isSolvable_of_ker_le_range A'.subtype (QuotientGroup.mk' A')
    (by rw [QuotientGroup.ker_mk', Subgroup.range_subtype])

theorem isSolvable_centralizer
    {x : walterJ1} (hx1 : x ≠ 1) (hodd : Odd (orderOf x)) :
    Group.IsSolvable (Subgroup.centralizer ({x} : Set walterJ1)) := by
  obtain ⟨p, hp, hpx⟩ := Nat.exists_prime_and_dvd (fun h => hx1 (orderOf_eq_one_iff.mp h))
  have : Fact p.Prime := ⟨hp⟩
  set y := x ^ (orderOf x / p) with hy
  have hyo : orderOf y = p := orderOf_pow_orderOf_div (orderOf_pos x).ne' hpx
  have hle : Subgroup.centralizer ({x} : Set walterJ1) ≤
      Subgroup.centralizer ({y} : Set walterJ1) := by
    intro z hz
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hz ⊢
    exact (Commute.pow_left (hz : Commute z x).symm _).symm
  suffices hs : Group.IsSolvable (Subgroup.centralizer ({y} : Set walterJ1)) from
    Group.isSolvable_of_isSolvable_injective (Subgroup.inclusion_injective hle)
  have hp2 : p ≠ 2 := by
    rintro rfl
    exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr hpx)
  have hpd : p ∣ 175560 := by
    rw [← hyo, ← card_walterJ1]
    exact orderOf_dvd_natCard y
  have hy1 : y ≠ 1 := by
    intro h1
    rw [h1, orderOf_one] at hyo
    exact hp.one_lt.ne hyo
  have hX : Nat.card (Subgroup.zpowers y) = p := by rw [Nat.card_zpowers, hyo]
  rcases prime_dvd_card hp hpd with rfl | rfl | rfl | rfl | rfl | rfl
  · exact absurd rfl hp2
  all_goals first
    | (obtain ⟨u, hu, hXu⟩ := jankoHyp.exists_involution_of_card (Or.inl rfl) hX
       obtain ⟨-, A, -, -, -, hAC, -, -, hA2, -, habel, -⟩ :=
         jankoHyp.bender_4_1_of_centralizer (Or.inl rfl) hX hu hXu
       rw [centralizer_zpowers_eq] at hAC hA2
       exact isSolvable_of_abelian_index_two hAC habel hA2)
    | (obtain ⟨u, hu, hXu⟩ := jankoHyp.exists_involution_of_card (Or.inr rfl) hX
       obtain ⟨-, A, -, -, -, hAC, -, -, hA2, -, habel, -⟩ :=
         jankoHyp.bender_4_1_of_centralizer (Or.inr rfl) hX hu hXu
       rw [centralizer_zpowers_eq] at hAC hA2
       exact isSolvable_of_abelian_index_two hAC habel hA2)
    | (have hy30 : Nat.Coprime (orderOf y) 30 := by rw [hyo]; norm_num
       have hS : IsPGroup _ (Subgroup.zpowers y) := IsPGroup.of_card (n := 1) (by rw [hX, pow_one])
       obtain ⟨t, ht, hty⟩ := J2_inverted hp2 (hS.toSylow (not_dvd_index_of_card (by simp) hX))
       have htyy : t * y * t⁻¹ = y⁻¹ := hty y (Subgroup.mem_zpowers y)
       exact Group.isSolvable_of_comm fun a b => Subtype.ext
         (jankoHyp.commute_of_mem_centralizer hy1 hy30 ht htyy a.2 b.2))

end CFSG.Walter.J1Props
