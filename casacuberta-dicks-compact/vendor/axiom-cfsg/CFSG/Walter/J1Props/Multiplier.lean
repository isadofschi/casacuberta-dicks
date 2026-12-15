/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1Props/Multiplier.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CardSupOfDisjointNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourOfCommutingInvolutions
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
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.Tools
public import CFSG.Walter.J1Props.Elt
public import CFSG.Walter.J1Props.Factor
public import CFSG.Walter.J1Props.Facts
public import CFSG.Walter.J1Props.Orbit
public import CFSG.Walter.J1Recog.A5Facts
public import CFSG.Walter.J1Recog.Pres
public import CFSG.Walter.W67.CentralExt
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
open scoped Pointwise

section Central

variable {E : Type*} [Group E]

theorem isMulCommutative_of_map_cyclic {G : Type*} [Group G] (π : E →* G)
    (hZ : π.ker ≤ Subgroup.center E) (P : Subgroup E) (hc : IsCyclic (P.map π)) :
    IsMulCommutative P := by
  obtain ⟨⟨_, g, hg, rfl⟩, hgen⟩ := hc.exists_generator
  have hform : ∀ a ∈ P, ∃ (k : ℤ) (z : E), z ∈ π.ker ∧ a = z * g ^ k := by
    intro a ha
    obtain ⟨k, hk⟩ := hgen ⟨π a, a, ha, rfl⟩
    refine ⟨k, a * (g ^ k)⁻¹, ?_, by group⟩
    have hk' : π g ^ k = π a := congrArg Subtype.val hk
    rw [MonoidHom.mem_ker, map_mul, map_inv, map_zpow, hk', mul_inv_cancel]
  refine ⟨⟨fun a b => Subtype.ext ?_⟩⟩
  obtain ⟨i, z, hz, ha⟩ := hform a a.2
  obtain ⟨j, w, hw, hb⟩ := hform b b.2
  have hzc := Subgroup.mem_center_iff.mp (hZ hz)
  have hwc := Subgroup.mem_center_iff.mp (hZ hw)
  change (a : E) * b = b * a
  rw [ha, hb]
  calc z * g ^ i * (w * g ^ j) = z * (g ^ i * w) * g ^ j := by group
    _ = z * (w * g ^ i) * g ^ j := by rw [hwc]
    _ = z * w * (g ^ i * g ^ j) := by group
    _ = w * z * (g ^ i * g ^ j) := by rw [← hzc w]
    _ = w * z * (g ^ j * g ^ i) := by rw [← zpow_add, ← zpow_add, add_comm]
    _ = w * (z * g ^ j) * g ^ i := by group
    _ = w * (g ^ j * z) * g ^ i := by rw [← hzc (g ^ j)]
    _ = w * g ^ j * (z * g ^ i) := by group

@[expose] def comm (x y : E) : E := x * y * x⁻¹ * y⁻¹

omit [Group E] in
theorem comm_def [Group E] (x y : E) : comm x y = x * y * x⁻¹ * y⁻¹ := rfl

theorem comm_mul_central_left {x y z : E} (hz : z ∈ Subgroup.center E) :
    comm (x * z) y = comm x y := by
  have hzc := Subgroup.mem_center_iff.mp hz
  rw [comm_def, comm_def, mul_inv_rev]
  calc x * z * y * (z⁻¹ * x⁻¹) * y⁻¹ = x * (z * y) * z⁻¹ * x⁻¹ * y⁻¹ := by group
    _ = x * (y * z) * z⁻¹ * x⁻¹ * y⁻¹ := by rw [hzc]
    _ = x * y * x⁻¹ * y⁻¹ := by group

theorem comm_mul_central_right {x y z : E} (hz : z ∈ Subgroup.center E) :
    comm x (y * z) = comm x y := by
  have hzc := Subgroup.mem_center_iff.mp hz
  rw [comm_def, comm_def, mul_inv_rev]
  calc x * (y * z) * x⁻¹ * (z⁻¹ * y⁻¹) = x * y * (z * x⁻¹) * z⁻¹ * y⁻¹ := by group
    _ = x * y * (x⁻¹ * z) * z⁻¹ * y⁻¹ := by rw [hzc]
    _ = x * y * x⁻¹ * y⁻¹ := by group

theorem comm_conj {x y v : E} (h : comm x y ∈ Subgroup.center E) :
    comm (v⁻¹ * x * v) (v⁻¹ * y * v) = comm x y := by
  have hc := Subgroup.mem_center_iff.mp h
  calc comm (v⁻¹ * x * v) (v⁻¹ * y * v) = v⁻¹ * comm x y * v := by simp only [comm_def]; group
    _ = comm x y * v⁻¹ * v := by rw [hc v⁻¹]
    _ = comm x y := by group

theorem comm_swap (x y : E) : comm y x = (comm x y)⁻¹ := by
  rw [comm_def, comm_def]
  group

theorem comm_self (x : E) : comm x x = 1 := by
  rw [comm_def]
  group

theorem comm_mul_right {x y w : E} (h : comm x w ∈ Subgroup.center E) :
    comm x (y * w) = comm x y * comm x w := by
  have hc := Subgroup.mem_center_iff.mp h
  calc comm x (y * w) = comm x y * (y * comm x w * y⁻¹) := by simp only [comm_def]; group
    _ = comm x y * (comm x w * y * y⁻¹) := by rw [hc y]
    _ = comm x y * comm x w := by group

theorem commute_of_lift {Z : Subgroup E} (hZ : Z ≤ Subgroup.center E) {a₁ a₂ a₃ v : E}
    (h12 : comm a₁ a₂ ∈ Z) (h13 : comm a₁ a₃ ∈ Z) (h23 : comm a₂ a₃ ∈ Z)
    (hv1 : a₂⁻¹ * (v⁻¹ * a₁ * v) ∈ Z) (hv2 : a₃⁻¹ * (v⁻¹ * a₂ * v) ∈ Z)
    (hv3 : (a₁ * a₃)⁻¹ * (v⁻¹ * a₃ * v) ∈ Z) :
    a₁ * a₂ = a₂ * a₁ ∧ a₁ * a₃ = a₃ * a₁ ∧ a₂ * a₃ = a₃ * a₂ := by
  have e1 : v⁻¹ * a₁ * v = a₂ * (a₂⁻¹ * (v⁻¹ * a₁ * v)) := by group
  have e2 : v⁻¹ * a₂ * v = a₃ * (a₃⁻¹ * (v⁻¹ * a₂ * v)) := by group
  have e3 : v⁻¹ * a₃ * v = a₁ * a₃ * ((a₁ * a₃)⁻¹ * (v⁻¹ * a₃ * v)) := by group
  have k12 : comm a₁ a₂ = comm a₂ a₃ := by
    rw [← comm_conj (v := v) (hZ h12), e1, e2, comm_mul_central_left (hZ hv1),
      comm_mul_central_right (hZ hv2)]
  have k13 : comm a₁ a₃ = 1 := by
    have h21 : comm a₂ a₁ ∈ Subgroup.center E := by
      rw [comm_swap]
      exact Subgroup.inv_mem _ (hZ h12)
    rw [← comm_conj (v := v) (hZ h13), e1, e3, comm_mul_central_left (hZ hv1),
      comm_mul_central_right (hZ hv3), comm_mul_right (hZ h23), comm_swap, k12,
      inv_mul_cancel]
  have k23 : comm a₂ a₃ = 1 := by
    have h33 : comm a₃ a₃ ∈ Subgroup.center E := by
      rw [comm_self]
      exact Subgroup.one_mem _
    rw [← comm_conj (v := v) (hZ h23), e2, e3, comm_mul_central_left (hZ hv2),
      comm_mul_central_right (hZ hv3), comm_mul_right h33, comm_self, mul_one, comm_swap, k13,
      inv_one]
  have hc : ∀ x y : E, comm x y = 1 → x * y = y * x := fun x y h => by
    rw [comm_def] at h
    calc x * y = x * y * x⁻¹ * y⁻¹ * (y * x) := by group
      _ = y * x := by rw [h, one_mul]
  exact ⟨hc _ _ (k12.trans k23), hc _ _ k13, hc _ _ k23⟩

end Central

noncomputable abbrev t2J : walterJ1 := elt (Word.conj wt wn)

noncomputable abbrev t3J : walterJ1 := elt (Word.conj wt (Word.pow wn 2))

theorem rels_S : tJ * t2J = t2J * tJ ∧ tJ * t3J = t3J * tJ ∧ t2J * t3J = t3J * t2J ∧
    nJ⁻¹ * tJ * nJ = t2J ∧ nJ⁻¹ * t2J * nJ = t3J ∧ nJ⁻¹ * t3J * nJ = tJ * t3J ∧
    xJ = tJ * t2J ∧ x'J = tJ * t3J := by
  simp only [← elt_inv, ← elt_append, elt_eq_elt_iff]
  decide +kernel

noncomputable abbrev S₀ : Subgroup walterJ1 :=
  Subgroup.zpowers tJ ⊔ GorensteinWalter.kleinFourOfCommutingInvolutions xJ x'J
    rels_F.1 rels_F.2.1 rels_F.2.2.2.1

theorem card_S₀ : Nat.card S₀ = 8 := by
  obtain ⟨n1, n2, n3, -⟩ := ne_one_F
  set V := GorensteinWalter.kleinFourOfCommutingInvolutions xJ x'J rels_F.1 rels_F.2.1
    rels_F.2.2.2.1
  have hV : Nat.card V = 4 := (GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions
    xJ x'J rels_F.1 rels_F.2.1 n1 n2 n3 rels_F.2.2.2.1).card_four
  have hVF : V ≤ FJ := by
    intro y hy
    change y ∈ ({xJ * x'J, xJ, x'J, 1} : Set walterJ1) at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact FJ.mul_mem mem_F.1 mem_F.2.1
    · exact mem_F.1
    · exact mem_F.2.1
    · exact FJ.one_mem
  show Nat.card ↥(Subgroup.zpowers tJ ⊔ V) = 8
  rw [sup_comm, GorensteinWalter.card_sup_eq_mul_of_disjoint_of_le_normalizer _ _ ?_ ?_, hV,
    Nat.card_zpowers, orderOf_tJ]
  · rw [Subgroup.zpowers_le]
    refine J1.mem_normalizer_of_conj_mem fun y hy => ?_
    rw [← CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (F_le_centralizer (hVF hy)),
      mul_inv_cancel_right]
    exact hy
  · rw [Subgroup.disjoint_def]
    intro y hyV hy
    rcases (J1.mem_zpowers_of_orderOf_eq_two orderOf_tJ).mp hy with rfl | rfl
    · rfl
    · exact absurd (hVF hyV) tJ_not_mem_F

theorem isPGroup_S₀ : IsPGroup 2 S₀ := IsPGroup.of_card (n := 3) (by rw [card_S₀]; norm_num)

theorem not_two_dvd_index_S₀ : ¬ 2 ∣ S₀.index := by
  have := S₀.card_mul_index
  rw [card_S₀, card_walterJ1] at this
  omega

noncomputable abbrev sylowS₀ : Sylow 2 walterJ1 := isPGroup_S₀.toSylow not_two_dvd_index_S₀

theorem S₀_le_closure : S₀ ≤ Subgroup.closure {tJ, t2J, t3J} := by
  obtain ⟨-, -, -, -, -, -, hx, hx'⟩ := rels_S
  have h1 : tJ ∈ Subgroup.closure {tJ, t2J, t3J} := Subgroup.subset_closure (by simp)
  have h2 : t2J ∈ Subgroup.closure {tJ, t2J, t3J} := Subgroup.subset_closure (by simp)
  have h3 : t3J ∈ Subgroup.closure {tJ, t2J, t3J} := Subgroup.subset_closure (by simp)
  have hx1 : xJ ∈ Subgroup.closure {tJ, t2J, t3J} := hx ▸ Subgroup.mul_mem _ h1 h2
  have hx2 : x'J ∈ Subgroup.closure {tJ, t2J, t3J} := hx' ▸ Subgroup.mul_mem _ h1 h3
  refine sup_le (Subgroup.zpowers_le.mpr h1) ?_
  intro y hy
  change y ∈ ({xJ * x'J, xJ, x'J, 1} : Set walterJ1) at hy
  rcases hy with rfl | rfl | rfl | rfl
  · exact Subgroup.mul_mem _ hx1 hx2
  · exact hx1
  · exact hx2
  · exact Subgroup.one_mem _

theorem exists_sylow_two_isMulCommutative {E : Type*} [Group E] [Finite E] (π : E →* walterJ1)
    (hπ : Function.Surjective π) (hZ : π.ker ≤ Subgroup.center E) :
    ∃ Q : Sylow 2 E, IsMulCommutative (Q : Subgroup E) := by
  obtain ⟨c12, c13, c23, hn1, hn2, hn3, -, -⟩ := rels_S
  obtain ⟨a₁, ha₁⟩ := hπ tJ
  obtain ⟨a₂, ha₂⟩ := hπ t2J
  obtain ⟨a₃, ha₃⟩ := hπ t3J
  obtain ⟨v, hv⟩ := hπ nJ
  have hcomm : ∀ {x y : E} {x' y' : walterJ1}, π x = x' → π y = y' → x' * y' = y' * x' →
      comm x y ∈ π.ker := by
    intro x y x' y' hx hy hxy
    rw [MonoidHom.mem_ker, comm_def, map_mul, map_mul, map_mul, map_inv, map_inv, hx, hy, hxy]
    group
  obtain ⟨k12, k13, k23⟩ := commute_of_lift (v := v) hZ (hcomm ha₁ ha₂ c12) (hcomm ha₁ ha₃ c13)
    (hcomm ha₂ ha₃ c23)
    (by rw [MonoidHom.mem_ker, map_mul, map_inv, map_mul, map_mul, map_inv, ha₁, ha₂, hv, hn1,
      inv_mul_cancel])
    (by rw [MonoidHom.mem_ker, map_mul, map_inv, map_mul, map_mul, map_inv, ha₂, ha₃, hv, hn2,
      inv_mul_cancel])
    (by rw [MonoidHom.mem_ker, map_mul, map_inv, map_mul, map_mul, map_mul, map_inv, ha₁, ha₃,
      hv, hn3, inv_mul_cancel])
  set K := Subgroup.closure ({a₁, a₂, a₃} ∪ (π.ker : Set E)) with hK
  have hKc : IsMulCommutative K := by
    apply Subgroup.isMulCommutative_closure
    have hz : ∀ z ∈ (π.ker : Set E), ∀ y : E, Commute z y := fun z hz y =>
      (Subgroup.mem_center_iff.mp (hZ hz) y).symm
    rintro x hx y hy -
    rcases hx with (rfl | rfl | rfl) | hx
    · rcases hy with (rfl | rfl | rfl) | hy
      · exact Commute.refl _
      · exact k12
      · exact k13
      · exact (hz y hy x).symm
    · rcases hy with (rfl | rfl | rfl) | hy
      · exact k12.symm
      · exact Commute.refl _
      · exact k23
      · exact (hz y hy x).symm
    · rcases hy with (rfl | rfl | rfl) | hy
      · exact k13.symm
      · exact k23.symm
      · exact Commute.refl _
      · exact (hz y hy x).symm
    · exact hz x hx y
  have hpre : ∀ w : E, π w ∈ S₀ → w ∈ K := by
    intro w hw
    have hmap : Subgroup.closure ({tJ, t2J, t3J} : Set walterJ1) =
        (Subgroup.closure ({a₁, a₂, a₃} : Set E)).map π := by
      rw [MonoidHom.map_closure]
      congr 1
      simp [Set.image_insert_eq, ha₁, ha₂, ha₃]
    obtain ⟨k, hk, hkw⟩ := (hmap ▸ S₀_le_closure hw : π w ∈ _)
    have hkK : k ∈ K := Subgroup.closure_mono Set.subset_union_left hk
    have hker : k⁻¹ * w ∈ K := Subgroup.subset_closure (Or.inr (by
      rw [SetLike.mem_coe, MonoidHom.mem_ker, map_mul, map_inv, hkw, inv_mul_cancel]))
    have : w = k * (k⁻¹ * w) := by group
    rw [this]
    exact K.mul_mem hkK hker
  obtain ⟨Q⟩ : Nonempty (Sylow 2 E) := inferInstance
  obtain ⟨S', hS'⟩ := (Q.isPGroup.map π).exists_le_sylow
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq walterJ1 S' sylowS₀
  obtain ⟨ĝ, hĝ⟩ := hπ g
  refine ⟨ĝ • Q, ⟨⟨fun a b => Subtype.ext ?_⟩⟩⟩
  have hmem : ∀ q ∈ ((ĝ • Q : Sylow 2 E) : Subgroup E), q ∈ K := by
    intro q hq
    rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem, MulAut.smul_def,
      MulAut.conj_inv_apply] at hq
    apply hpre
    have h1 : π (ĝ⁻¹ * q * ĝ) ∈ (S' : Subgroup walterJ1) := hS' ⟨_, hq, rfl⟩
    have h2 : g * π (ĝ⁻¹ * q * ĝ) * g⁻¹ ∈ ((g • S' : Sylow 2 walterJ1) : Subgroup walterJ1) := by
      rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem, MulAut.smul_def,
        MulAut.conj_inv_apply]
      convert h1 using 1
      group
    rw [hg] at h2
    have h3 : g * π (ĝ⁻¹ * q * ĝ) * g⁻¹ = π q := by
      rw [map_mul, map_mul, map_inv, hĝ]
      group
    rw [h3] at h2
    exact h2
  have := congrArg Subtype.val (hKc.is_comm.comm ⟨a, hmem a a.2⟩ ⟨b, hmem b b.2⟩)
  change (a : E) * b = b * a
  exact this

theorem isCyclic_of_isPGroup {p : ℕ} [hp : Fact p.Prime] (hp2 : p ≠ 2) {H : Subgroup walterJ1}
    (hH : IsPGroup p H) : IsCyclic H := by
  obtain ⟨k, hk⟩ := hH.exists_card_eq
  have hdvd : p ^ k ∣ 175560 := hk ▸ card_walterJ1 ▸ Subgroup.card_subgroup_dvd_card H
  have hk1 : k ≤ 1 := by
    by_contra h
    have hp2d : p ^ 2 ∣ 175560 := (pow_dvd_pow p (by omega)).trans hdvd
    have hpd : p ∣ 175560 := (dvd_pow_self p two_ne_zero).trans hp2d
    rcases prime_dvd_card hp.out hpd with rfl | rfl | rfl | rfl | rfl | rfl
    · exact hp2 rfl
    all_goals norm_num at hp2d
  interval_cases k
  · rw [pow_zero] at hk
    have : Subsingleton H := (Nat.card_eq_one_iff_unique.mp hk).1
    exact isCyclic_of_subsingleton
  · rw [pow_one] at hk
    exact isCyclic_of_prime_card hk

theorem J3_multiplier {E : Type*} [Group E] [Finite E] (π : E →* walterJ1)
    (hπ : Function.Surjective π) (hZ : π.ker ≤ Subgroup.center E) (hE : commutator E = ⊤) :
    π.ker = ⊥ := by
  have h := W67.inf_commutator_eq_bot hZ (fun p hp _ => ?_)
  · rwa [hE, inf_top_eq] at h
  have : Fact p.Prime := ⟨hp⟩
  refine ⟨this, ?_⟩
  by_cases hp2 : p = 2
  · subst hp2
    exact exists_sylow_two_isMulCommutative π hπ hZ
  · obtain ⟨P⟩ : Nonempty (Sylow p E) := inferInstance
    exact ⟨P, isMulCommutative_of_map_cyclic π hZ P
      (isCyclic_of_isPGroup hp2 (P.isPGroup.map π))⟩

end CFSG.Walter.J1Props
