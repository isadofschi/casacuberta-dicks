/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S38/Component.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Assembly.Defs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Extraspecial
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
public import CFSG.Walter.AStar.Subnormal
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.Components
public import CFSG.Walter.Bender1970.S38.Types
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

section CentralQuotient

variable {M : Type*} [Group M] [Finite M]

omit [Finite M] in
theorem eq_one_of_mem_center_of_pow (hZ : Odd (Nat.card (Subgroup.center M))) {x : M}
    (hx : x ∈ Subgroup.center M) {m : ℕ} (hxm : x ^ 2 ^ m = 1) : x = 1 := by
  have h1 : orderOf (⟨x, hx⟩ : Subgroup.center M) ∣ 2 ^ m := by
    apply orderOf_dvd_of_pow_eq_one
    exact Subtype.ext (by simpa using hxm)
  have h2 : orderOf (⟨x, hx⟩ : Subgroup.center M) ∣ Nat.card (Subgroup.center M) :=
    orderOf_dvd_natCard _
  have h3 : Nat.Coprime (2 ^ m) (Nat.card (Subgroup.center M)) :=
    Nat.Coprime.pow_left m (Nat.coprime_two_left.mpr hZ)
  have h4 := Nat.eq_one_of_dvd_coprimes h3 h1 h2
  have h5 : (⟨x, hx⟩ : Subgroup.center M) = 1 := orderOf_eq_one_iff.mp h4
  exact congrArg Subtype.val h5

theorem exists_pow_eq_one_of_isPGroup {P : Subgroup M} (hP : IsPGroup 2 P) :
    ∃ k : ℕ, ∀ x ∈ P, x ^ 2 ^ k = 1 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨k, hk⟩ := hP.exists_card_eq
  refine ⟨k, fun x hx => ?_⟩
  have h := pow_card_eq_one' (G := P) (x := ⟨x, hx⟩)
  rw [hk] at h
  simpa using congrArg Subtype.val h

variable (hZ : Odd (Nat.card (Subgroup.center M)))
include hZ

theorem eq_of_mk_eq_of_isPGroup {P : Subgroup M} (hP : IsPGroup 2 P) {x y : M} (hx : x ∈ P)
    (hy : y ∈ P) (h : (x : M ⧸ Subgroup.center M) = y) : x = y := by
  obtain ⟨k, hk⟩ := exists_pow_eq_one_of_isPGroup hP
  have h1 : x⁻¹ * y ∈ Subgroup.center M := QuotientGroup.eq.mp h
  have h2 := eq_one_of_mem_center_of_pow hZ h1 (hk _ (P.mul_mem (P.inv_mem hx) hy))
  rw [inv_mul_eq_one] at h2
  exact h2

theorem conj_mem_of_mk_mem {P : Subgroup M} (hP : IsPGroup 2 P) {n : M}
    (hn : ∀ v ∈ P, ((n * v * n⁻¹ : M) : M ⧸ Subgroup.center M) ∈
      P.map (QuotientGroup.mk' (Subgroup.center M))) {v : M} (hv : v ∈ P) : n * v * n⁻¹ ∈ P := by
  obtain ⟨k, hk⟩ := exists_pow_eq_one_of_isPGroup hP
  obtain ⟨v', hv', hv'eq⟩ := hn v hv
  set z := v'⁻¹ * (n * v * n⁻¹) with hz
  have hzZ : z ∈ Subgroup.center M := QuotientGroup.eq.mp hv'eq
  have hcomm : Commute v'⁻¹ (n * v * n⁻¹) := by
    have h1 : n * v * n⁻¹ = v' * z := by rw [hz, mul_inv_cancel_left]
    rw [h1]
    exact (Commute.inv_left (Commute.refl v')).mul_right
      ((Subgroup.mem_center_iff.mp hzZ v'⁻¹))
  have hzk : z ^ 2 ^ k = 1 := by
    rw [hz, hcomm.mul_pow, inv_pow, hk v' hv', inv_one, one_mul, conj_pow, hk v hv,
      mul_one, mul_inv_cancel]
  have hz1 := eq_one_of_mem_center_of_pow hZ hzZ hzk
  rw [hz, inv_mul_eq_one] at hz1
  rw [← hz1]
  exact hv'

end CentralQuotient

section Component

variable {G : Type} [Group G] [Finite G] {H K : Subgroup G}

theorem component_sylow_le_normalizer (hHA : IsAStar H) (hK : IsComponentOf K H) (T : Sylow 2 G)
    (hTH : (T : Subgroup G) ≤ H) : (T : Subgroup G) ≤ Subgroup.normalizer (K : Set G) := by
  intro s hs
  have hK' := fstar_isComponentOf_subgroupOf_top hK
  have hsT : (⟨s, hTH hs⟩ : H) ∈ ((T.subtype hTH : Sylow 2 H) : Subgroup H) := by
    rw [Sylow.coe_subtype, Subgroup.mem_subgroupOf]
    exact hs
  have h1 := sylow_le_normalizer_of_isComponentOf' hHA.1 (T.subtype hTH) hK' hsT
  rw [← Subgroup.subgroupOf_normalizer_eq hK.1, Subgroup.mem_subgroupOf] at h1
  exact h1

theorem component_exists_inner (hHA : IsAStar H) (hK : IsComponentOf K H) (T : Sylow 2 G)
    (hTH : (T : Subgroup G) ≤ H) {s : G} (hs : s ∈ (T : Subgroup G)) :
    ∃ ℓ ∈ (T : Subgroup G) ⊓ K, ∀ x ∈ K, s * x * s⁻¹ = ℓ * x * ℓ⁻¹ := by
  have hsT : (⟨s, hTH hs⟩ : H) ∈ ((T.subtype hTH : Sylow 2 H) : Subgroup H) := by
    rw [Sylow.coe_subtype, Subgroup.mem_subgroupOf]
    exact hs
  obtain ⟨ℓ, ⟨hℓT, hℓK⟩, hℓ⟩ :=
    exists_inner_mem_sylow_inf hHA.1 (T.subtype hTH) (fstar_isComponentOf_subgroupOf_top hK) hsT
  have hℓT' : (ℓ : G) ∈ (T : Subgroup G) := hℓT
  refine ⟨ℓ, ⟨hℓT', hℓK⟩, fun x hx => ?_⟩
  exact congrArg Subtype.val (hℓ ⟨x, hK.1 hx⟩ hx)

theorem component_exists_sylow (hK : IsComponentOf K H) (T : Sylow 2 G)
    (hTH : (T : Subgroup G) ≤ H) :
    ∃ P : Sylow 2 K, (P : Subgroup K).map K.subtype = (T : Subgroup G) ⊓ K := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨P', hP'⟩ := exists_sylow_map_eq_inf_of_isSubnormal (T.subtype hTH) hK.2.1
  let e : K.subgroupOf H ≃* K := Subgroup.subgroupOfEquivOfLe hK.1
  have he : Function.Surjective e.toMonoidHom := fun y => ⟨e.symm y, e.apply_symm_apply y⟩
  refine ⟨P'.mapSurjective he, ?_⟩
  rw [Sylow.coe_mapSurjective]
  ext x
  constructor
  · rintro ⟨_, ⟨y, hy, rfl⟩, rfl⟩
    have hy' : (y : H) ∈ ((T.subtype hTH : Sylow 2 H) : Subgroup H) ⊓ K.subgroupOf H := by
      rw [← hP']
      exact ⟨y, hy, rfl⟩
    rw [Sylow.coe_subtype] at hy'
    exact ⟨hy'.1, hy'.2⟩
  · rintro ⟨hxT, hxK⟩
    have hx' : (⟨x, hK.1 hxK⟩ : H) ∈ ((T.subtype hTH : Sylow 2 H) : Subgroup H) ⊓
        K.subgroupOf H := by
      rw [Sylow.coe_subtype]
      exact ⟨hxT, hxK⟩
    rw [← hP'] at hx'
    obtain ⟨y, hy, hyx⟩ := hx'
    refine ⟨e y, ⟨y, hy, rfl⟩, ?_⟩
    have := congrArg Subtype.val hyx
    exact this

theorem component_odd_center (hHA : IsAStar H) (hK : IsComponentOf K H) :
    Odd (Nat.card (Subgroup.center K)) := by
  have hab : HasAbelianSylowTwo K :=
    (hHA.1.subgroup (K.subgroupOf H)).of_surjective (f := (Subgroup.subgroupOfEquivOfLe hK.1))
      (Subgroup.subgroupOfEquivOfLe hK.1).surjective
  exact odd_card_center_of_isQuasisimple hK.2.2 hab

theorem component_bender38Type
    (hHA : IsAStar H) (hK : IsComponentOf K H) :
    Bender38Type (K ⧸ Subgroup.center K) := by
  have h := hHA.isTypeL2_or_isTypeJR (fstar_isComponentOf_subgroupOf_top hK)
  have e := subgroupOfQuotientCenterEquiv hK.1
  have h' : IsTypeL2 (K ⧸ Subgroup.center K) ∨ IsTypeJR (K ⧸ Subgroup.center K) := by
    rcases h with h | h
    · exact Or.inl (h.of_mulEquiv e)
    · exact Or.inr (h.of_mulEquiv e)
  exact bender38Type_of_isTypeL2_or_isTypeJR (IsQuasisimple.exists_mul_ne_mul hK.2.2) h'

end Component

section Facts

variable {G : Type} [Group G] [Finite G]

theorem mem_normalizer_of_conj_mem' {S : Subgroup G} {g : G}
    (h : ∀ x ∈ S, g * x * g⁻¹ ∈ S) : g ∈ Subgroup.normalizer (S : Set G) := by
  have hS : S.map (MulAut.conj g).toMonoidHom = S := by
    refine Subgroup.eq_of_le_of_card_ge ?_
      (Subgroup.card_map_of_injective (MulAut.conj g).injective).ge
    rintro _ ⟨x, hx, rfl⟩
    exact h x hx
  rw [Subgroup.mem_normalizer_iff]
  intro x
  refine ⟨h x, fun hx => ?_⟩
  rw [← hS] at hx
  obtain ⟨y, hy, hyx⟩ := hx
  rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at hyx
  have : x = y := by
    have := congrArg (fun z => g⁻¹ * z * g) hyx
    simpa [mul_assoc] using this.symm
  rw [this]
  exact hy

structure Bender38Component (K Q : Subgroup G) : Prop where
  le : Q ≤ K
  odd_center : Odd (Nat.card (Subgroup.center K))
  sq_eq_one : ∀ v ∈ Q, v ^ 2 = 1
  four_le_card : 4 ≤ Nat.card Q
  card_eq : Nat.card Q = 2 ^ (Nat.card K).factorization 2
  isConj : ∀ u ∈ K, ∀ v ∈ K, orderOf u = 2 → orderOf v = 2 → ∃ k ∈ K, k * u * k⁻¹ = v
  trans : ∀ u ∈ Q, u ≠ 1 → ∀ v ∈ Q, v ≠ 1 →
    ∃ n ∈ K, (∀ x ∈ Q, n * x * n⁻¹ ∈ Q) ∧ n * u * n⁻¹ = v
  even : 8 < Nat.card Q → ∃ d ∈ K, (∀ x ∈ Q, d * x * d⁻¹ ∈ Q) ∧
    (∀ n ∈ K, (∀ x ∈ Q, n * x * n⁻¹ ∈ Q) →
      ∃ m : ℕ, ∀ v ∈ Q, n * v * n⁻¹ = d ^ m * v * (d ^ m)⁻¹) ∧
    (∀ n ∈ K, (∀ x ∈ Q, n * x * n⁻¹ ∈ Q) → ∀ u ∈ Q, u ≠ 1 → n * u * n⁻¹ = u →
      ∀ v ∈ Q, n * v * n⁻¹ = v)
  psl : Nat.card Q = 4 → ∃ p f : ℕ, ∃ _ : Fact p.Prime, Odd p ∧ 0 < f ∧ 5 ≤ p ^ f ∧
    Nonempty (K ⧸ Subgroup.center K ≃* PSL(2, GaloisField p f))

variable {H K : Subgroup G}

theorem bender38Component
    (hHA : IsAStar H) (hK : IsComponentOf K H) (T : Sylow 2 G)
    (hTH : (T : Subgroup G) ≤ H) (hTab : IsMulCommutative (T : Subgroup G)) :
    Bender38Component K ((T : Subgroup G) ⊓ K) := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set Q := (T : Subgroup G) ⊓ K with hQ
  obtain ⟨P, hP⟩ := component_exists_sylow hK T hTH
  have hZ := component_odd_center hHA hK
  have hBT := component_bender38Type hHA hK
  set ψ : K →* K ⧸ Subgroup.center K := QuotientGroup.mk' (Subgroup.center K) with hψ
  have hψs : Function.Surjective ψ := QuotientGroup.mk'_surjective _
  set Pb : Sylow 2 (K ⧸ Subgroup.center K) := P.mapSurjective hψs with hPb
  have hPb' : (Pb : Subgroup (K ⧸ Subgroup.center K)) = (P : Subgroup K).map ψ :=
    Sylow.coe_mapSurjective _ _
  have hPp : IsPGroup 2 (P : Subgroup K) := P.isPGroup
  have hmemQ : ∀ x : K, (x : G) ∈ Q ↔ x ∈ (P : Subgroup K) := by
    intro x
    rw [hQ, ← hP]
    constructor
    · rintro ⟨y, hy, hyx⟩
      rwa [← Subtype.ext hyx]
    · intro hx
      exact ⟨x, hx, rfl⟩
  have hinj : ∀ x ∈ (P : Subgroup K), ∀ y ∈ (P : Subgroup K), ψ x = ψ y → x = y :=
    fun x hx y hy h => eq_of_mk_eq_of_isPGroup hZ hPp hx hy h
  have hcardQ : Nat.card Q = Nat.card (P : Subgroup K) := by
    rw [hQ, ← hP, Subgroup.card_map_of_injective K.subtype_injective]
  have hcardPb : Nat.card (Pb : Subgroup (K ⧸ Subgroup.center K)) = Nat.card (P : Subgroup K) := by
    refine (Nat.card_congr (Equiv.ofBijective (fun x : (P : Subgroup K) =>
      (⟨ψ x, hPb' ▸ ⟨x, x.2, rfl⟩⟩ : (Pb : Subgroup (K ⧸ Subgroup.center K))))
      ⟨fun x y h => Subtype.ext (hinj x x.2 y y.2 (congrArg Subtype.val h)), fun z => ?_⟩)).symm
    have hz : (z : K ⧸ Subgroup.center K) ∈ (P : Subgroup K).map ψ := hPb' ▸ z.2
    obtain ⟨x, hx, hxz⟩ := hz
    exact ⟨⟨x, hx⟩, Subtype.ext hxz⟩
  have hψP : ∀ x ∈ (P : Subgroup K), ψ x ∈ (Pb : Subgroup (K ⧸ Subgroup.center K)) :=
    fun x hx => hPb' ▸ ⟨x, hx, rfl⟩
  have hPb_mem : ∀ z ∈ (Pb : Subgroup (K ⧸ Subgroup.center K)), ∃ x ∈ (P : Subgroup K),
      ψ x = z := fun z hz => by
    rw [hPb'] at hz
    obtain ⟨x, hx, rfl⟩ := hz
    exact ⟨x, hx, rfl⟩
  have hsq : ∀ v ∈ Q, v ^ 2 = 1 := by
    intro v hv
    obtain ⟨k, hk⟩ := exists_pow_eq_one_of_isPGroup hPp
    have hvK : v ∈ K := hv.2
    have hvP := (hmemQ ⟨v, hvK⟩).mp hv
    have h1 := (hBT.sylow Pb).1 _ (hψP _ hvP)
    rw [← map_pow] at h1
    have h2 : (⟨v, hvK⟩ : K) ^ 2 ∈ Subgroup.center K := by
      rwa [hψ, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff] at h1
    have h3 := eq_one_of_mem_center_of_pow hZ h2 (hk _ ((P : Subgroup K).pow_mem hvP 2))
    simpa using congrArg Subtype.val h3
  have hconj : ∀ u ∈ K, ∀ v ∈ K, orderOf u = 2 → orderOf v = 2 → ∃ k ∈ K, k * u * k⁻¹ = v := by
    intro u hu v hv hu2 hv2
    have hord : ∀ x : K, orderOf (x : G) = 2 → orderOf (ψ x) = 2 := by
      intro x hx2
      rw [Subgroup.orderOf_coe] at hx2
      have h1 : ψ x ^ 2 = 1 := by rw [← map_pow, ← hx2, pow_orderOf_eq_one, map_one]
      refine orderOf_eq_prime h1 fun h => ?_
      have h2 : x ∈ Subgroup.center K := by
        rwa [hψ, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff] at h
      have h3 := eq_one_of_mem_center_of_pow hZ h2 (m := 1) (by
        rw [pow_one, ← hx2, pow_orderOf_eq_one])
      rw [h3, orderOf_one] at hx2
      omega
    obtain ⟨c, hc⟩ := isConj_iff.mp (hBT.isConj _ _ (hord ⟨u, hu⟩ hu2) (hord ⟨v, hv⟩ hv2))
    obtain ⟨c', rfl⟩ := hψs c
    refine ⟨c', c'.2, ?_⟩
    rw [← map_inv, ← map_mul, ← map_mul] at hc
    set w : K := c' * ⟨u, hu⟩ * c'⁻¹ with hw
    have hz : w⁻¹ * ⟨v, hv⟩ ∈ Subgroup.center K := QuotientGroup.eq.mp hc
    have hw2 : w ^ 2 = 1 := by
      rw [hw, conj_pow]
      have : (⟨u, hu⟩ : K) ^ 2 = 1 := Subtype.ext (by
        rw [Subgroup.coe_pow, ← hu2, pow_orderOf_eq_one]; rfl)
      rw [this, mul_one, mul_inv_cancel]
    have hv2' : (⟨v, hv⟩ : K) ^ 2 = 1 := Subtype.ext (by
      rw [Subgroup.coe_pow, ← hv2, pow_orderOf_eq_one]; rfl)
    have hcomm : Commute w⁻¹ ⟨v, hv⟩ := by
      have h1 : (⟨v, hv⟩ : K) = w * (w⁻¹ * ⟨v, hv⟩) := by rw [mul_inv_cancel_left]
      rw [h1]
      exact (Commute.inv_left (Commute.refl w)).mul_right
        (Subgroup.mem_center_iff.mp hz w⁻¹)
    have hz2 : (w⁻¹ * ⟨v, hv⟩) ^ 2 ^ 1 = 1 := by
      rw [pow_one, hcomm.mul_pow, inv_pow, hw2, inv_one, one_mul, hv2']
    have hz1 := eq_one_of_mem_center_of_pow hZ hz hz2
    rw [inv_mul_eq_one] at hz1
    exact congrArg Subtype.val hz1
  have hPab : IsMulCommutative (P : Subgroup K) := by
    refine ⟨⟨fun a b => ?_⟩⟩
    have ha : ((a : K) : G) ∈ (T : Subgroup G) := ((hmemQ a).mpr a.2).1
    have hb : ((b : K) : G) ∈ (T : Subgroup G) := ((hmemQ b).mpr b.2).1
    have := congrArg Subtype.val (hTab.is_comm.comm ⟨_, ha⟩ ⟨_, hb⟩)
    exact Subtype.ext (Subtype.ext this)
  have htrans : ∀ u ∈ Q, u ≠ 1 → ∀ v ∈ Q, v ≠ 1 →
      ∃ n ∈ K, (∀ x ∈ Q, n * x * n⁻¹ ∈ Q) ∧ n * u * n⁻¹ = v := by
    intro u hu hu1 v hv hv1
    have hu2 : orderOf u = 2 := orderOf_eq_prime (hsq u hu) hu1
    have hv2 : orderOf v = 2 := orderOf_eq_prime (hsq v hv) hv1
    obtain ⟨c, hcK, hc⟩ := hconj u hu.2 v hv.2 hu2 hv2
    set u' : K := ⟨u, hu.2⟩
    set v' : K := ⟨v, hv.2⟩
    set c' : K := ⟨c, hcK⟩
    have hu'P : u' ∈ (P : Subgroup K) := (hmemQ u').mp hu
    have hv'P : v' ∈ (P : Subgroup K) := (hmemQ v').mp hv
    have hcv : c'⁻¹⁻¹ * u' * c'⁻¹ = v' := Subtype.ext (by simpa using hc)
    obtain ⟨n, hn, hneq⟩ := Sylow.conj_eq_normalizer_conj_of_mem P u' c'⁻¹ hu'P (hcv ▸ hv'P)
    rw [hcv] at hneq
    refine ⟨((n⁻¹ : K) : G), (n⁻¹ : K).2, fun x hx => ?_, ?_⟩
    · have hxP := (hmemQ ⟨x, hx.2⟩).mp hx
      have h1 := (Subgroup.mem_normalizer_iff.mp
        ((Subgroup.normalizer ((P : Subgroup K) : Set K)).inv_mem hn) _).mp hxP
      exact (hmemQ _).mpr h1
    · have := congrArg Subtype.val hneq
      simpa using this.symm
  have hconjP : ∀ n : K, ψ n ∈ Subgroup.normalizer
      ((Pb : Subgroup (K ⧸ Subgroup.center K)) : Set (K ⧸ Subgroup.center K)) →
      ∀ x ∈ (P : Subgroup K), n * x * n⁻¹ ∈ (P : Subgroup K) := by
    intro n hn x hx
    refine conj_mem_of_mk_mem hZ hPp (fun v hv => ?_) hx
    have h1 := (Subgroup.mem_normalizer_iff.mp hn (ψ v)).mp (hψP v hv)
    rw [← hPb']
    rw [← map_inv, ← map_mul, ← map_mul] at h1
    exact h1
  have hnormPb : ∀ n : K, (∀ x ∈ (P : Subgroup K), n * x * n⁻¹ ∈ (P : Subgroup K)) →
      ψ n ∈ Subgroup.normalizer
        ((Pb : Subgroup (K ⧸ Subgroup.center K)) : Set (K ⧸ Subgroup.center K)) := by
    intro n hn
    refine mem_normalizer_of_conj_mem' fun z hz => ?_
    obtain ⟨x, hx, rfl⟩ := hPb_mem z hz
    rw [← map_inv, ← map_mul, ← map_mul]
    exact hψP _ (hn x hx)
  have hnormQ : ∀ (n : G) (hnK : n ∈ K), (∀ x ∈ Q, n * x * n⁻¹ ∈ Q) →
      ∀ x ∈ (P : Subgroup K), (⟨n, hnK⟩ : K) * x * (⟨n, hnK⟩ : K)⁻¹ ∈ (P : Subgroup K) :=
    fun n hnK hnQ x hx => (hmemQ _).mp (hnQ _ ((hmemQ x).mpr hx))
  have heven : 8 < Nat.card Q → ∃ d ∈ K, (∀ x ∈ Q, d * x * d⁻¹ ∈ Q) ∧
      (∀ n ∈ K, (∀ x ∈ Q, n * x * n⁻¹ ∈ Q) →
        ∃ m : ℕ, ∀ v ∈ Q, n * v * n⁻¹ = d ^ m * v * (d ^ m)⁻¹) ∧
      (∀ n ∈ K, (∀ x ∈ Q, n * x * n⁻¹ ∈ Q) → ∀ u ∈ Q, u ≠ 1 → n * u * n⁻¹ = u →
        ∀ v ∈ Q, n * v * n⁻¹ = v) := by
    intro h8
    have h8' : 8 < Nat.card (Pb : Subgroup (K ⧸ Subgroup.center K)) := by
      rwa [hcardPb, ← hcardQ]
    obtain ⟨db, hdb, hcyc, hfree⟩ := hBT.normalizer Pb h8'
    obtain ⟨d, rfl⟩ := hψs db
    have hdP := hconjP d hdb
    have hdN : d ∈ Subgroup.normalizer ((P : Subgroup K) : Set K) :=
      mem_normalizer_of_conj_mem' hdP
    refine ⟨(d : G), d.2, fun x hx => (hmemQ _).mpr (hdP _ ((hmemQ ⟨x, hx.2⟩).mp hx)),
      fun n hnK hnQ => ?_, fun n hnK hnQ u hu hu1 hnu v hv => ?_⟩
    · obtain ⟨m, hm⟩ := hcyc _ (hnormPb _ (hnormQ n hnK hnQ))
      refine ⟨m, fun v hv => ?_⟩
      have hv'P := (hmemQ ⟨v, hv.2⟩).mp hv
      have h1 := hm _ (hψP _ hv'P)
      rw [← map_pow, ← map_inv, ← map_mul, ← map_mul, ← map_inv, ← map_mul, ← map_mul] at h1
      have hdm : d ^ m * ⟨v, hv.2⟩ * (d ^ m)⁻¹ ∈ (P : Subgroup K) :=
        (Subgroup.mem_normalizer_iff.mp
          ((Subgroup.normalizer ((P : Subgroup K) : Set K)).pow_mem hdN m) _).mp hv'P
      have h2 := hinj _ (hnormQ n hnK hnQ _ hv'P) _ hdm h1
      have := congrArg Subtype.val h2
      simpa using this
    · have hu'P := (hmemQ ⟨u, hu.2⟩).mp hu
      have hv'P := (hmemQ ⟨v, hv.2⟩).mp hv
      have hψu1 : ψ ⟨u, hu.2⟩ ≠ 1 := by
        intro h
        apply hu1
        have := hinj _ hu'P 1 (P : Subgroup K).one_mem (by rw [h, map_one])
        exact congrArg Subtype.val this
      have hfix : ψ ⟨n, hnK⟩ * ψ ⟨u, hu.2⟩ * (ψ ⟨n, hnK⟩)⁻¹ = ψ ⟨u, hu.2⟩ := by
        rw [← map_inv, ← map_mul, ← map_mul]
        congr 1
        exact Subtype.ext hnu
      have h1 := hfree _ (hnormPb _ (hnormQ n hnK hnQ)) _ (hψP _ hu'P) hψu1 hfix _ (hψP _ hv'P)
      rw [← map_inv, ← map_mul, ← map_mul] at h1
      have h2 := hinj _ (hnormQ n hnK hnQ _ hv'P) _ hv'P h1
      exact congrArg Subtype.val h2
  refine ⟨inf_le_right, hZ, hsq, ?_, ?_, hconj, htrans, heven, fun h4 => ?_⟩
  · rw [hcardQ, ← hcardPb]
    exact (hBT.sylow Pb).2
  · rw [hcardQ]
    exact Sylow.card_eq_multiplicity P
  · exact hBT.psl Pb (by rw [hcardPb, ← hcardQ, h4])

end Facts

end CFSG.Walter
