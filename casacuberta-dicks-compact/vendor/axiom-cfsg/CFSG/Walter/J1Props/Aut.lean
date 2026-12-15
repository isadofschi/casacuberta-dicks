/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1Props/Aut.lean`.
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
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
public import CFSG.Walter.J1.Local
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.Normalizer
public import CFSG.Walter.J1.Sylow
public import CFSG.Walter.J1.Tools
public import CFSG.Walter.J1Props.Elt
public import CFSG.Walter.J1Props.Factor
public import CFSG.Walter.J1Props.Facts
public import CFSG.Walter.J1Props.Hyp
public import CFSG.Walter.J1Props.Janko
public import CFSG.Walter.J1Props.Multiplier
public import CFSG.Walter.J1Props.Orbit
public import CFSG.Walter.J1Recog.A5Facts
public import CFSG.Walter.J1Recog.Bridge
public import CFSG.Walter.J1Recog.Coord
public import CFSG.Walter.J1Recog.Inj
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
open scoped Pointwise

@[expose] def wsWord : Word 5 :=
  wt ++ wn ++ wu ++ Word.inv wn ++ wm ++ wu ++ Word.inv wn ++ wt ++ wn ++ wm ++ wu ++ wn ++ wu ++
    Word.inv wn ++ wt

theorem sJ_eq : sJ = elt wsWord := by
  rw [elt_eq_elt_iff]
  decide +kernel

theorem exists_elt (g : walterJ1) : ∃ w : Word 5, elt w = g := by
  obtain ⟨g, hg⟩ := g
  rw [← toMat_range_eq] at hg
  obtain ⟨x, rfl⟩ := hg
  obtain ⟨z, rfl⟩ := QuotientGroup.mk_surjective x
  refine ⟨z.toWord, Subtype.ext ?_⟩
  have hz : (QuotientGroup.mk z : Pres .O1a) = ev PresentedGroup.of z.toWord := by
    rw [← presentedGroup_mk_eq_ev, FreeGroup.mk_toWord]
    rfl
  rw [coe_elt]
  change ev unit z.toWord = toMat (QuotientGroup.mk z)
  rw [hz, toMat_ev]

theorem elt_mem_closure (w : Word 5) : elt w ∈ Subgroup.closure {tJ, nJ, mJ, uJ} := by
  set C := Subgroup.closure ({tJ, nJ, mJ, uJ} : Set walterJ1)
  have hgen : ∀ i : Fin 5, elt (gen i) ∈ C := by
    intro i
    fin_cases i
    · exact Subgroup.subset_closure (Or.inl rfl)
    · exact Subgroup.subset_closure (Or.inr (Or.inl rfl))
    · exact Subgroup.subset_closure (Or.inr (Or.inr (Or.inl rfl)))
    · change sJ ∈ C
      rw [sJ_eq]
      have h1 : tJ ∈ C := Subgroup.subset_closure (by simp)
      have h2 : nJ ∈ C := Subgroup.subset_closure (by simp)
      have h3 : mJ ∈ C := Subgroup.subset_closure (by simp)
      have h4 : uJ ∈ C := Subgroup.subset_closure (by simp)
      simp only [wsWord, elt_append, elt_inv]
      exact C.mul_mem (C.mul_mem (C.mul_mem (C.mul_mem (C.mul_mem (C.mul_mem (C.mul_mem
        (C.mul_mem (C.mul_mem (C.mul_mem (C.mul_mem (C.mul_mem (C.mul_mem (C.mul_mem h1 h2) h4)
        (C.inv_mem h2)) h3) h4) (C.inv_mem h2)) h1) h2) h3) h4) h2) h4) (C.inv_mem h2)) h1
    · exact Subgroup.subset_closure (Or.inr (Or.inr (Or.inr rfl)))
  induction w with
  | nil => rw [elt_nil]; exact C.one_mem
  | cons l w ih =>
    rw [show l :: w = [l] ++ w from rfl, elt_append]
    refine C.mul_mem ?_ ih
    obtain ⟨i, b⟩ := l
    cases b with
    | true => exact hgen i
    | false =>
      rw [show ([(i, false)] : Word 5) = Word.inv (gen i) from rfl, elt_inv]
      exact C.inv_mem (hgen i)

theorem closure_tnmu : Subgroup.closure ({tJ, nJ, mJ, uJ} : Set walterJ1) = ⊤ := by
  rw [eq_top_iff]
  intro g _
  obtain ⟨w, rfl⟩ := exists_elt g
  exact elt_mem_closure w

theorem eq_one_of_fix {φ : MulAut walterJ1} (ht : φ tJ = tJ) (hn : φ nJ = nJ) (hm : φ mJ = mJ)
    (hu : φ uJ = uJ) : φ = 1 := by
  have h : Set.EqOn φ.toMonoidHom (MonoidHom.id walterJ1) ({tJ, nJ, mJ, uJ} : Set walterJ1) := by
    rintro x (rfl | rfl | rfl | rfl)
    exacts [ht, hn, hm, hu]
  have h2 := MonoidHom.eqOn_closure h
  rw [closure_tnmu] at h2
  exact MulEquiv.ext fun g => h2 (Set.mem_univ g)

theorem elems_S₀ {s : walterJ1} (hs : s ∈ S₀) :
    s = 1 ∨ s = tJ ∨ s = xJ ∨ s = x'J ∨ s = xJ * x'J ∨ s = tJ * xJ ∨ s = tJ * x'J ∨
      s = tJ * (xJ * x'J) := by
  have hle : Subgroup.zpowers tJ ≤ Subgroup.normalizer
      ((GorensteinWalter.kleinFourOfCommutingInvolutions xJ x'J rels_F.1 rels_F.2.1
        rels_F.2.2.2.1 : Subgroup walterJ1) : Set walterJ1) := by
    rw [Subgroup.zpowers_le]
    refine J1.mem_normalizer_of_conj_mem fun y hy => ?_
    have hc : ∀ z ∈ ({xJ * x'J, xJ, x'J, 1} : Set walterJ1), tJ * z * tJ⁻¹ = z := by
      have c1 := commute_tJ.1
      have c2 := commute_tJ.2.1
      rintro z (rfl | rfl | rfl | rfl)
      · calc tJ * (xJ * x'J) * tJ⁻¹ = (tJ * xJ) * (x'J * tJ⁻¹) := by group
          _ = (xJ * tJ) * (x'J * tJ⁻¹) := by rw [c1]
          _ = xJ * (tJ * x'J) * tJ⁻¹ := by group
          _ = xJ * (x'J * tJ) * tJ⁻¹ := by rw [c2]
          _ = xJ * x'J := by group
      · rw [← c1, mul_inv_cancel_right]
      · rw [← c2, mul_inv_cancel_right]
      · group
    rw [hc y hy]
    exact hy
  have hs' : s ∈ ((Subgroup.zpowers tJ : Set walterJ1) *
      ((GorensteinWalter.kleinFourOfCommutingInvolutions xJ x'J rels_F.1 rels_F.2.1
        rels_F.2.2.2.1 : Subgroup walterJ1) : Set walterJ1)) := by
    rw [← Subgroup.coe_mul_of_left_le_normalizer_right _ _ hle]
    exact hs
  obtain ⟨a, ha, v, hv, rfl⟩ := Set.mem_mul.mp hs'
  rcases (J1.mem_zpowers_of_orderOf_eq_two orderOf_tJ).mp ha with rfl | rfl
  · change v ∈ ({xJ * x'J, xJ, x'J, 1} : Set walterJ1) at hv
    rw [one_mul]
    rcases hv with rfl | rfl | rfl | rfl <;> simp
  · change v ∈ ({xJ * x'J, xJ, x'J, 1} : Set walterJ1) at hv
    rcases hv with rfl | rfl | rfl | rfl <;> simp

theorem rels_aut : xJ * nJ ≠ nJ * xJ ∧ x'J * nJ ≠ nJ * x'J ∧ xJ * x'J * nJ ≠ nJ * (xJ * x'J) ∧
    tJ * nJ ≠ nJ * tJ ∧ tJ * xJ * nJ ≠ nJ * (tJ * xJ) ∧ tJ * x'J * nJ ≠ nJ * (tJ * x'J) ∧
    tJ * (xJ * x'J) * nJ ≠ nJ * (tJ * (xJ * x'J)) ∧
    mJ * tJ = tJ * mJ ∧ mJ⁻¹ * nJ * mJ = nJ ^ 2 ∧ mJ ^ 3 = 1 ∧ mJ * nJ * mJ⁻¹ = nJ ^ 4 ∧
    mJ * nJ ^ 2 * mJ⁻¹ = nJ ∧ mJ ^ 2 * nJ ^ 4 * (mJ ^ 2)⁻¹ = nJ := by
  simp only [ne_eq, ← elt_inv, ← elt_pow, ← elt_append, elt_eq_one_iff, elt_eq_elt_iff]
  decide +kernel

theorem eq_one_of_mem_S₀_of_commute {s : walterJ1} (hs : s ∈ S₀) (hsn : s * nJ = nJ * s) :
    s = 1 := by
  obtain ⟨r1, r2, r3, r4, r5, r6, r7, -⟩ := rels_aut
  rcases elems_S₀ hs with rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl
  · rfl
  all_goals exfalso
  exacts [r4 hsn, r1 hsn, r2 hsn, r3 hsn, r5 hsn, r6 hsn, r7 hsn]

theorem tJ_mem_S₀ : tJ ∈ S₀ := Subgroup.mem_sup_left (Subgroup.mem_zpowers tJ)

theorem t_mem_sylowS₀ : jankoHyp.t ∈ sylowS₀ := by
  rw [jankoHyp_t]
  exact tJ_mem_S₀

theorem S₀_mul_self {s : walterJ1} (hs : s ∈ S₀) : s * s = 1 :=
  (jankoHyp.sylow_structure sylowS₀).2.1 s hs

theorem S₀_comm {a b : walterJ1} (ha : a ∈ S₀) (hb : b ∈ S₀) : a * b = b * a :=
  congrArg Subtype.val ((hasAbelianSylowTwo sylowS₀).is_comm.comm ⟨a, ha⟩ ⟨b, hb⟩)

theorem rels_m : mJ⁻¹ * tJ * mJ = tJ ∧ mJ⁻¹ * t2J * mJ = t3J ∧
    mJ⁻¹ * t3J * mJ = tJ * t2J * t3J := by
  simp only [← elt_inv, ← elt_append, elt_eq_elt_iff]
  decide +kernel

theorem xJ_mem_S₀ : xJ ∈ S₀ := Subgroup.mem_sup_right (show xJ ∈ ({xJ * x'J, xJ, x'J, 1} :
  Set walterJ1) by simp)

theorem x'J_mem_S₀ : x'J ∈ S₀ := Subgroup.mem_sup_right (show x'J ∈ ({xJ * x'J, xJ, x'J, 1} :
  Set walterJ1) by simp)

theorem S₀_eq_closure : S₀ = Subgroup.closure {tJ, t2J, t3J} := by
  obtain ⟨-, -, -, -, -, -, hx, hx'⟩ := rels_S
  refine le_antisymm S₀_le_closure ?_
  rw [Subgroup.closure_le]
  have h2 : t2J = tJ * xJ := by rw [hx, ← mul_assoc, tJ_mul_self, one_mul]
  have h3 : t3J = tJ * x'J := by rw [hx', ← mul_assoc, tJ_mul_self, one_mul]
  rintro y (rfl | rfl | rfl)
  · exact tJ_mem_S₀
  · rw [SetLike.mem_coe, h2]
    exact S₀.mul_mem tJ_mem_S₀ xJ_mem_S₀
  · rw [SetLike.mem_coe, h3]
    exact S₀.mul_mem tJ_mem_S₀ x'J_mem_S₀

theorem mem_normalizer_S₀ {g : walterJ1} (h1 : g⁻¹ * tJ * g ∈ S₀) (h2 : g⁻¹ * t2J * g ∈ S₀)
    (h3 : g⁻¹ * t3J * g ∈ S₀) : g ∈ Subgroup.normalizer (S₀ : Set walterJ1) := by
  suffices h : g⁻¹ ∈ Subgroup.normalizer (S₀ : Set walterJ1) by
    simpa using Subgroup.inv_mem _ h
  refine J1.mem_normalizer_of_conj_mem fun x hx => ?_
  rw [inv_inv]
  rw [S₀_eq_closure] at hx
  induction hx using Subgroup.closure_induction with
  | mem y hy =>
    rcases hy with rfl | rfl | rfl
    exacts [h1, h2, h3]
  | one => rw [mul_one, inv_mul_cancel]; exact S₀.one_mem
  | mul y z _ _ hy hz =>
    rw [show g⁻¹ * (y * z) * g = (g⁻¹ * y * g) * (g⁻¹ * z * g) by group]
    exact S₀.mul_mem hy hz
  | inv y _ hy =>
    rw [show g⁻¹ * y⁻¹ * g = (g⁻¹ * y * g)⁻¹ by group]
    exact S₀.inv_mem hy

theorem t2J_mem_S₀ : t2J ∈ S₀ := S₀_eq_closure ▸ Subgroup.subset_closure (by simp)

theorem t3J_mem_S₀ : t3J ∈ S₀ := S₀_eq_closure ▸ Subgroup.subset_closure (by simp)

theorem nJ_mem_normalizer : nJ ∈ Subgroup.normalizer (S₀ : Set walterJ1) := by
  obtain ⟨-, -, -, hn1, hn2, hn3, -, -⟩ := rels_S
  refine mem_normalizer_S₀ ?_ ?_ ?_
  · rw [hn1]; exact t2J_mem_S₀
  · rw [hn2]; exact t3J_mem_S₀
  · rw [hn3]; exact S₀.mul_mem tJ_mem_S₀ t3J_mem_S₀

theorem mJ_mem_normalizer : mJ ∈ Subgroup.normalizer (S₀ : Set walterJ1) := by
  obtain ⟨hm1, hm2, hm3⟩ := rels_m
  refine mem_normalizer_S₀ ?_ ?_ ?_
  · rw [hm1]; exact tJ_mem_S₀
  · rw [hm2]; exact t3J_mem_S₀
  · rw [hm3]; exact S₀.mul_mem (S₀.mul_mem tJ_mem_S₀ t2J_mem_S₀) t3J_mem_S₀

@[expose] def PresS (φ : MulAut walterJ1) : Prop := ∀ s, φ s ∈ S₀ ↔ s ∈ S₀

theorem presS_conj_mul {g : walterJ1} (hg : g ∈ Subgroup.normalizer (S₀ : Set walterJ1))
    {φ : MulAut walterJ1} (hφ : PresS φ) : PresS (MulAut.conj g * φ) := by
  intro s
  rw [MulAut.mul_apply, MulAut.conj_apply, ← hφ s]
  exact ((Subgroup.mem_normalizer_iff.mp hg) (φ s)).symm

theorem exists_conj_fix_t (φ : MulAut walterJ1) :
    ∃ g : walterJ1, (MulAut.conj g * φ) tJ = tJ ∧ PresS (MulAut.conj g * φ) := by
  set Q := S₀.map φ.toMonoidHom
  have hcard : Nat.card Q = 8 := by
    rw [Subgroup.card_map_of_injective φ.injective, card_S₀]
  have hP : IsPGroup 2 Q := IsPGroup.of_card (n := 3) (by rw [hcard]; norm_num)
  have hidx : ¬ 2 ∣ Q.index := by
    have := Q.card_mul_index
    rw [hcard, card_walterJ1] at this
    omega
  obtain ⟨g₁, hg₁⟩ := MulAction.exists_smul_eq walterJ1 (hP.toSylow hidx) sylowS₀
  have hpres : PresS (MulAut.conj g₁ * φ) := by
    intro s
    have hmem : ∀ y : walterJ1, y ∈ S₀ ↔ g₁⁻¹ * y * g₁ ∈ Q := by
      intro y
      have : y ∈ ((g₁ • hP.toSylow hidx : Sylow 2 walterJ1) : Subgroup walterJ1) ↔ y ∈ S₀ := by
        rw [hg₁]
        exact Iff.rfl
      rw [← this, Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem,
        MulAut.smul_def, MulAut.conj_inv_apply]
      rfl
    have hsy : ∀ y : walterJ1, y ∈ ((sylowS₀ : Sylow 2 walterJ1) : Subgroup walterJ1) ↔ y ∈ S₀ :=
      fun y => Iff.rfl
    rw [hmem, MulAut.mul_apply, MulAut.conj_apply, show g₁⁻¹ * (g₁ * φ s * g₁⁻¹) * g₁ = φ s by
      group]
    exact Subgroup.mem_map_iff_mem φ.injective
  set φ₁ := MulAut.conj g₁ * φ
  have ht1 : φ₁ tJ ∈ S₀ := (hpres tJ).mpr tJ_mem_S₀
  have ht1' : φ₁ tJ ≠ 1 := by
    rw [Ne, map_eq_one_iff _ φ₁.injective]
    exact ne_one_F.2.2.2.2.2
  obtain ⟨h, hh, hht⟩ := jankoHyp.exists_conj_of_mem_sylow sylowS₀ t_mem_sylowS₀ ht1 ht1'
    tJ_mem_S₀ ne_one_F.2.2.2.2.2
  refine ⟨h * g₁, ?_, ?_⟩
  · rw [map_mul, mul_assoc, MulAut.mul_apply, MulAut.conj_apply]
    exact hht
  · rw [map_mul, mul_assoc]
    exact presS_conj_mul hh hpres

theorem card_K : Nat.card (S₀ ⊔ Subgroup.zpowers nJ : Subgroup walterJ1) = 56 := by
  have h7 : orderOf nJ = 7 := orderOf_yJ (p := 7) (by norm_num)
  rw [GorensteinWalter.card_sup_eq_mul_of_disjoint_of_le_normalizer _ _
    (Subgroup.zpowers_le.mpr nJ_mem_normalizer), card_S₀, Nat.card_zpowers, h7]
  rw [Subgroup.disjoint_def]
  intro y hyS hyn
  have h1 : orderOf y ∣ 8 := card_S₀ ▸ Subgroup.orderOf_dvd_natCard _ hyS
  have h2 : orderOf y ∣ 7 := by
    have := Subgroup.orderOf_dvd_natCard _ hyn
    rwa [Nat.card_zpowers, h7] at this
  have : orderOf y ∣ Nat.gcd 8 7 := Nat.dvd_gcd h1 h2
  rw [show Nat.gcd 8 7 = 1 by norm_num, Nat.dvd_one, orderOf_eq_one_iff] at this
  exact this

theorem mem_K_iff {y : walterJ1} :
    y ∈ (S₀ ⊔ Subgroup.zpowers nJ : Subgroup walterJ1) ↔ ∃ s ∈ S₀, ∃ k : ℤ, y = s * nJ ^ k := by
  rw [← SetLike.mem_coe, Subgroup.coe_mul_of_right_le_normalizer_left _ _
    (Subgroup.zpowers_le.mpr nJ_mem_normalizer), Set.mem_mul]
  constructor
  · rintro ⟨s, hs, z, ⟨k, rfl⟩, rfl⟩
    exact ⟨s, hs, k, rfl⟩
  · rintro ⟨s, hs, k, rfl⟩
    exact ⟨s, hs, nJ ^ k, ⟨k, rfl⟩, rfl⟩

theorem mJ_mem_normalizer_K :
    mJ ∈ Subgroup.normalizer ((S₀ ⊔ Subgroup.zpowers nJ : Subgroup walterJ1) : Set walterJ1) := by
  obtain ⟨-, -, -, -, -, -, -, -, -, -, hmn', -, -⟩ := rels_aut
  refine J1.mem_normalizer_of_conj_mem fun y hy => ?_
  obtain ⟨s, hs, k, rfl⟩ := mem_K_iff.mp hy
  refine mem_K_iff.mpr ⟨mJ * s * mJ⁻¹, ?_, 4 * k, ?_⟩
  · exact (Subgroup.mem_normalizer_iff.mp mJ_mem_normalizer s).mp hs
  · rw [zpow_mul, zpow_ofNat, ← hmn', conj_zpow]
    group

theorem exists_S₀_conj (φ : MulAut walterJ1) (hφ : PresS φ) :
    ∃ s ∈ S₀, (MulAut.conj s * φ) nJ ∈ Subgroup.zpowers nJ := by
  set N := Subgroup.normalizer (S₀ : Set walterJ1)
  set K := (S₀ ⊔ Subgroup.zpowers nJ : Subgroup walterJ1)
  have h7 : orderOf nJ = 7 := orderOf_yJ (p := 7) (by norm_num)
  have hN : Nat.card N = 168 := jankoHyp.card_normalizer_sylow sylowS₀ t_mem_sylowS₀
  have hφn : φ nJ ∈ N := by
    rw [Subgroup.mem_normalizer_iff]
    intro y
    obtain ⟨y', rfl⟩ := φ.surjective y
    rw [← map_inv, ← map_mul, ← map_mul, hφ, hφ]
    exact (Subgroup.mem_normalizer_iff.mp nJ_mem_normalizer) y'
  have hKN : K ≤ N := sup_le Subgroup.le_normalizer (Subgroup.zpowers_le.mpr nJ_mem_normalizer)
  have hmK : Subgroup.zpowers mJ ≤ Subgroup.normalizer (K : Set walterJ1) :=
    Subgroup.zpowers_le.mpr mJ_mem_normalizer_K
  have hKm : Nat.card (K ⊔ Subgroup.zpowers mJ : Subgroup walterJ1) = 168 := by
    have h3 : orderOf mJ = 3 := orderOf_yJ (p := 3) (by norm_num)
    rw [GorensteinWalter.card_sup_eq_mul_of_disjoint_of_le_normalizer _ _ hmK, card_K,
      Nat.card_zpowers, h3]
    rw [Subgroup.disjoint_def]
    intro y hyK hym
    have h1 : orderOf y ∣ 56 := card_K ▸ Subgroup.orderOf_dvd_natCard _ hyK
    have h2 : orderOf y ∣ 3 := by
      have := Subgroup.orderOf_dvd_natCard _ hym
      rwa [Nat.card_zpowers, h3] at this
    have : orderOf y ∣ Nat.gcd 56 3 := Nat.dvd_gcd h1 h2
    rw [show Nat.gcd 56 3 = 1 by norm_num, Nat.dvd_one, orderOf_eq_one_iff] at this
    exact this
  have hNeq : K ⊔ Subgroup.zpowers mJ = N := by
    refine Subgroup.eq_of_le_of_card_ge (sup_le hKN (Subgroup.zpowers_le.mpr mJ_mem_normalizer))
      ?_
    rw [hN, hKm]
  have hNK : N ≤ Subgroup.normalizer (K : Set walterJ1) := by
    rw [← hNeq]
    exact sup_le Subgroup.le_normalizer hmK
  have hKn : (K.subgroupOf N).Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer hKN).mpr hNK
  have hidx : (K.subgroupOf N).index = 3 := by
    have h := Subgroup.relIndex_mul_card K N
    rw [inf_eq_left.mpr hKN, card_K, hN] at h
    change (K.subgroupOf N).index = 3
    rw [← Subgroup.relIndex]
    omega
  have hφnK : φ nJ ∈ K := by
    have h := mem_of_pow_eq_one_of_coprime (K.subgroupOf N) (x := ⟨φ nJ, hφn⟩) (n := 7)
      (Subtype.ext (by rw [Subgroup.coe_pow, ← map_pow, orders_yJ.2.2.1, map_one]; rfl))
      (by rw [hidx]; norm_num)
    exact h
  obtain ⟨s₀, hs₀, k, hk⟩ := mem_K_iff.mp hφnK
  have hk1 : nJ ^ k ≠ 1 := by
    intro h1
    rw [h1, mul_one] at hk
    have h2 : φ nJ * φ nJ = 1 := by rw [hk]; exact S₀_mul_self hs₀
    have : orderOf (φ nJ) ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [pow_two]; exact h2)
    rw [MulEquiv.orderOf_eq, h7] at this
    norm_num at this
  have hnk : nJ ∈ Subgroup.zpowers (nJ ^ k) := by
    have hord : orderOf (nJ ^ k) = 7 := by
      have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
      have hd : orderOf (nJ ^ k) ∣ 7 := orderOf_dvd_of_pow_eq_one (by
        rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, orders_yJ.2.2.1,
          one_zpow])
      rcases (Nat.dvd_prime Fact.out).mp hd with h | h
      · exact absurd (orderOf_eq_one_iff.mp h) hk1
      · exact h
    have hle : Subgroup.zpowers (nJ ^ k) ≤ Subgroup.zpowers nJ :=
      Subgroup.zpowers_le.mpr (Subgroup.zpow_mem_zpowers nJ k)
    have heq : Subgroup.zpowers (nJ ^ k) = Subgroup.zpowers nJ :=
      Subgroup.eq_of_le_of_card_ge hle (by rw [Nat.card_zpowers, Nat.card_zpowers, hord, h7])
    rw [heq]
    exact Subgroup.mem_zpowers nJ
  let μ : S₀ → S₀ := fun s => ⟨s * nJ ^ k * (s : walterJ1)⁻¹ * (nJ ^ k)⁻¹, by
    have : nJ ^ k * (s : walterJ1)⁻¹ * (nJ ^ k)⁻¹ ∈ S₀ :=
      (Subgroup.mem_normalizer_iff.mp (Subgroup.zpow_mem _ nJ_mem_normalizer k) _).mp
        (S₀.inv_mem s.2)
    rw [show (s : walterJ1) * nJ ^ k * (s : walterJ1)⁻¹ * (nJ ^ k)⁻¹ =
      s * (nJ ^ k * (s : walterJ1)⁻¹ * (nJ ^ k)⁻¹) by group]
    exact S₀.mul_mem s.2 this⟩
  have hμ : Function.Injective μ := by
    intro a b hab
    have h := congrArg Subtype.val hab
    simp only [μ] at h
    have hc : ((b : walterJ1)⁻¹ * a) * nJ ^ k = nJ ^ k * ((b : walterJ1)⁻¹ * a) := by
      have h' : (a : walterJ1) * nJ ^ k * (a : walterJ1)⁻¹ = b * nJ ^ k * (b : walterJ1)⁻¹ := by
        have := congrArg (· * nJ ^ k) h
        simpa only [inv_mul_cancel_right] using this
      calc ((b : walterJ1)⁻¹ * a) * nJ ^ k = (b : walterJ1)⁻¹ * (a * nJ ^ k * (a : walterJ1)⁻¹) *
            a := by group
        _ = (b : walterJ1)⁻¹ * (b * nJ ^ k * (b : walterJ1)⁻¹) * a := by rw [h']
        _ = nJ ^ k * ((b : walterJ1)⁻¹ * a) := by group
    have hcn : ((b : walterJ1)⁻¹ * a) * nJ = nJ * ((b : walterJ1)⁻¹ * a) := by
      obtain ⟨j, hj⟩ := hnk
      rw [← hj]
      exact (Commute.zpow_right hc j)
    have := eq_one_of_mem_S₀_of_commute (S₀.mul_mem (S₀.inv_mem b.2) a.2) hcn
    exact Subtype.ext (inv_mul_eq_one.mp this).symm
  obtain ⟨s, hs⟩ := (Finite.injective_iff_surjective.mp hμ) ⟨s₀, hs₀⟩
  have hs' : (s : walterJ1) * nJ ^ k * (s : walterJ1)⁻¹ = φ nJ := by
    have := congrArg Subtype.val hs
    simp only [μ] at this
    rw [hk, ← this]
    group
  refine ⟨(s : walterJ1)⁻¹, S₀.inv_mem s.2, ?_⟩
  rw [MulAut.mul_apply, MulAut.conj_apply, ← hs', inv_inv]
  rw [show (s : walterJ1)⁻¹ * (s * nJ ^ k * (s : walterJ1)⁻¹) * s = nJ ^ k by group]
  exact Subgroup.zpow_mem_zpowers nJ k

theorem rels_R : (nJ⁻¹) ^ 3 * tJ * nJ * tJ * nJ ^ 2 * tJ = 1 ∧
    (nJ ^ 0)⁻¹ ^ 3 * tJ * nJ ^ 0 * tJ * (nJ ^ 0) ^ 2 * tJ ≠ 1 ∧
    (nJ ^ 3)⁻¹ ^ 3 * tJ * nJ ^ 3 * tJ * (nJ ^ 3) ^ 2 * tJ ≠ 1 ∧
    (nJ ^ 5)⁻¹ ^ 3 * tJ * nJ ^ 5 * tJ * (nJ ^ 5) ^ 2 * tJ ≠ 1 ∧
    (nJ ^ 6)⁻¹ ^ 3 * tJ * nJ ^ 6 * tJ * (nJ ^ 6) ^ 2 * tJ ≠ 1 := by
  simp only [ne_eq, ← elt_inv, ← elt_pow, ← elt_append, elt_eq_one_iff]
  decide +kernel

theorem exists_m_conj (φ : MulAut walterJ1) (ht : φ tJ = tJ)
    (hn : φ nJ ∈ Subgroup.zpowers nJ) : ∃ j : ℕ, (MulAut.conj (mJ ^ j) * φ) nJ = nJ := by
  obtain ⟨r0, r1, r3, r5, r6⟩ := rels_R
  obtain ⟨-, -, -, -, -, -, -, -, -, -, -, hm2, hm4⟩ := rels_aut
  have h7 : orderOf nJ = 7 := orderOf_yJ (p := 7) (by norm_num)
  obtain ⟨k, hk⟩ := hn
  have hk' : φ nJ = nJ ^ ((k % 7).toNat) := by
    rw [← hk]
    change nJ ^ k = nJ ^ (k % 7).toNat
    have hmod := zpow_mod_orderOf nJ k
    rw [h7, Nat.cast_ofNat] at hmod
    rw [← zpow_natCast, Int.toNat_of_nonneg (Int.emod_nonneg _ (by norm_num)), hmod]
  have hR : (nJ ^ (k % 7).toNat)⁻¹ ^ 3 * tJ * nJ ^ (k % 7).toNat * tJ *
      (nJ ^ (k % 7).toNat) ^ 2 * tJ = 1 := by
    have := congrArg φ r0
    simp only [map_mul, map_pow, map_inv, map_one, ht] at this
    rwa [hk'] at this
  have hlt : (k % 7).toNat < 7 := by omega
  set i := (k % 7).toNat
  interval_cases i
  · exact absurd hR r1
  · exact ⟨0, by rw [pow_zero, map_one, one_mul, hk', pow_one]⟩
  · refine ⟨1, ?_⟩
    rw [MulAut.mul_apply, MulAut.conj_apply, hk', pow_one]
    exact hm2
  · exact absurd hR r3
  · refine ⟨2, ?_⟩
    rw [MulAut.mul_apply, MulAut.conj_apply, hk']
    exact hm4
  · exact absurd hR r5
  · exact absurd hR r6

theorem fix_m
    (φ : MulAut walterJ1) (ht : φ tJ = tJ) (hn : φ nJ = nJ) : φ mJ = mJ := by
  obtain ⟨-, -, -, -, -, -, -, hmt, hmn, -⟩ := rels_aut
  set c := φ mJ * mJ⁻¹ with hc
  have hct : c * tJ = tJ * c := by
    have h1 : φ mJ * tJ = tJ * φ mJ := by
      have := congrArg φ hmt
      rwa [map_mul, map_mul, ht] at this
    calc c * tJ = φ mJ * (mJ⁻¹ * tJ) := by rw [hc]; group
      _ = φ mJ * (tJ * mJ⁻¹) := by
        rw [show mJ⁻¹ * tJ = tJ * mJ⁻¹ by
          calc mJ⁻¹ * tJ = mJ⁻¹ * (tJ * mJ) * mJ⁻¹ := by group
            _ = mJ⁻¹ * (mJ * tJ) * mJ⁻¹ := by rw [hmt]
            _ = tJ * mJ⁻¹ := by group]
      _ = (φ mJ * tJ) * mJ⁻¹ := by group
      _ = tJ * c := by rw [h1, hc]; group
  have hcn : c * nJ = nJ * c := by
    have h1 : (φ mJ)⁻¹ * nJ * φ mJ = nJ ^ 2 := by
      have := congrArg φ hmn
      rwa [map_mul, map_mul, map_inv, map_pow, hn] at this
    calc c * nJ = φ mJ * (mJ⁻¹ * nJ * mJ) * mJ⁻¹ := by rw [hc]; group
      _ = φ mJ * ((φ mJ)⁻¹ * nJ * φ mJ) * mJ⁻¹ := by rw [hmn, h1]
      _ = nJ * c := by rw [hc]; group
  have hcS : c ∈ Subgroup.centralizer (S₀ : Set walterJ1) := by
    rw [S₀_eq_closure, Subgroup.centralizer_closure]
    rw [Subgroup.mem_centralizer_iff]
    have hconj : ∀ y : walterJ1, y * c = c * y → (nJ⁻¹ * y * nJ) * c = c * (nJ⁻¹ * y * nJ) := by
      intro y hy
      have hcn' : c * nJ⁻¹ = nJ⁻¹ * c := by
        calc c * nJ⁻¹ = nJ⁻¹ * (nJ * c) * nJ⁻¹ := by group
          _ = nJ⁻¹ * (c * nJ) * nJ⁻¹ := by rw [hcn]
          _ = nJ⁻¹ * c := by group
      calc nJ⁻¹ * y * nJ * c = nJ⁻¹ * y * (c * nJ) := by rw [mul_assoc, hcn, ← mul_assoc]
        _ = nJ⁻¹ * (y * c) * nJ := by group
        _ = nJ⁻¹ * (c * y) * nJ := by rw [hy]
        _ = (c * nJ⁻¹) * y * nJ := by rw [hcn']; group
        _ = c * (nJ⁻¹ * y * nJ) := by group
    obtain ⟨-, -, -, hn1, hn2, -, -, -⟩ := rels_S
    have h1 : tJ * c = c * tJ := hct.symm
    have h2 : t2J * c = c * t2J := hn1 ▸ hconj _ h1
    have h3 : t3J * c = c * t3J := hn2 ▸ hconj _ h2
    rintro y (rfl | rfl | rfl)
    exacts [h1, h2, h3]
  have hC := jankoHyp.centralizer_sylow sylowS₀ t_mem_sylowS₀
  change Subgroup.centralizer (S₀ : Set walterJ1) = S₀ at hC
  rw [hC] at hcS
  have hc1 := eq_one_of_mem_S₀_of_commute hcS hcn
  rw [hc, mul_inv_eq_one] at hc1
  exact hc1

theorem rels_u : mJ * uJ * (mJ * uJ) = 1 ∧
    mJ ^ 2 * uJ * (mJ ^ 2 * uJ) = 1 ∧ uJ ≠ mJ * uJ ∧ uJ ≠ mJ ^ 2 * uJ ∧
    mJ * uJ ≠ mJ ^ 2 * uJ ∧ mJ * uJ ≠ 1 ∧ mJ ^ 2 * uJ ≠ 1 ∧
    (mJ * uJ) * mJ * (mJ * uJ)⁻¹ = mJ⁻¹ ∧ (mJ ^ 2 * uJ) * mJ * (mJ ^ 2 * uJ)⁻¹ = mJ⁻¹ ∧
    (mJ * uJ * x'J) ^ 3 ≠ 1 ∧ (mJ ^ 2 * uJ * xJ) ^ 5 ≠ 1 ∧ (tJ * uJ * xJ) ^ 5 ≠ 1 ∧
    (tJ * (mJ * uJ) * xJ) ^ 5 ≠ 1 ∧ (tJ * (mJ ^ 2 * uJ) * xJ) ^ 5 ≠ 1 := by
  simp only [ne_eq, ← elt_inv, ← elt_pow, ← elt_append, elt_eq_one_iff, elt_eq_elt_iff]
  decide +kernel

theorem fix_u
    (φ : MulAut walterJ1) (ht : φ tJ = tJ) (hn : φ nJ = nJ) (hm : φ mJ = mJ) :
    φ uJ = uJ := by
  obtain ⟨x2, -, u2, -, h5, h3, -⟩ := rels_F
  obtain ⟨-, -, -, -, -, hx, hx'⟩ := rels_S
  obtain ⟨-, u1, um, -⟩ := inv_yJ
  obtain ⟨m3, m1, -⟩ := orders_yJ
  obtain ⟨ru2, ru3, ne1, ne2, ne3, ne4, ne5, inv1, inv2, c1, c2, c3, c4, c5⟩ := rels_u
  have hφx : φ xJ = xJ := by
    obtain ⟨-, -, -, hn1, -, -, hx, -⟩ := rels_S
    rw [hx, map_mul, ht, ← hn1, map_mul, map_mul, map_inv, ht, hn]
  have hφx' : φ x'J = x'J := by
    obtain ⟨-, -, -, hn1, hn2, -, -, hx'⟩ := rels_S
    rw [hx', map_mul, ht, ← hn2, ← hn1, map_mul, map_mul, map_inv, map_mul, map_mul, map_inv, ht,
      hn]
  set u' := φ uJ
  have hu'2 : u' * u' = 1 := by rw [← map_mul, u2, map_one]
  have hu't : u' * tJ = tJ * u' := by
    have := congrArg φ commute_tJ.2.2
    rwa [map_mul, map_mul, ht] at this
  have hu'm : u' * mJ * u'⁻¹ = mJ⁻¹ := by
    have := congrArg φ um
    rwa [map_mul, map_mul, map_inv, map_inv, hm] at this
  have hu'x : (u' * xJ) ^ 5 = 1 := by rw [← hφx, ← map_mul, ← map_pow, h5, map_one]
  have hu'x' : (u' * x'J) ^ 3 = 1 := by rw [← hφx', ← map_mul, ← map_pow, h3, map_one]
  have hmF : mJ ∈ FJ := by
    have hmC : mJ ∈ Subgroup.centralizer ({jankoHyp.t} : Set walterJ1) := by
      rw [jankoHyp_t, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact (rels_aut.2.2.2.2.2.2.2.1)
    have h3 : orderOf mJ = 3 := orderOf_yJ (p := 3) (by norm_num)
    have := jankoHyp.mem_F_of_odd hmC (by rw [h3]; decide)
    rwa [jankoHyp_F] at this
  have hset := J1.A5Sub.ncard_inv_three jankoHyp.iso (jankoHyp_F ▸ hmF) m3 m1
  rw [jankoHyp_F] at hset
  have huF : uJ ∈ FJ := mem_F.2.2
  have hmuF : mJ * uJ ∈ FJ := FJ.mul_mem hmF huF
  have hm2uF : mJ ^ 2 * uJ ∈ FJ := FJ.mul_mem (FJ.pow_mem hmF 2) huF
  have hsub : ({uJ, mJ * uJ, mJ ^ 2 * uJ} : Set walterJ1) ⊆
      {f | f ∈ FJ ∧ f ^ 2 = 1 ∧ f ≠ 1 ∧ f * mJ * f⁻¹ = mJ⁻¹} := by
    rintro f (rfl | rfl | rfl)
    · exact ⟨huF, by rw [pow_two]; exact u2, u1, um⟩
    · exact ⟨hmuF, by rw [pow_two]; exact ru2, ne4, inv1⟩
    · exact ⟨hm2uF, by rw [pow_two]; exact ru3, ne5, inv2⟩
  have hcard3 : ({uJ, mJ * uJ, mJ ^ 2 * uJ} : Set walterJ1).ncard = 3 := by
    rw [Set.ncard_insert_of_notMem, Set.ncard_pair ne3]
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff, not_or]
    exact ⟨ne1, ne2⟩
  have heq := Set.eq_of_subset_of_ncard_le hsub (by rw [hset, hcard3]) (Set.toFinite _)
  have hinv : ∀ f : walterJ1, f ∈ FJ → f * f = 1 → f ≠ 1 → f * mJ * f⁻¹ = mJ⁻¹ →
      f = uJ ∨ f = mJ * uJ ∨ f = mJ ^ 2 * uJ := by
    intro f hf hf2 hf1 hfm
    have : f ∈ ({uJ, mJ * uJ, mJ ^ 2 * uJ} : Set walterJ1) := by
      rw [heq]
      exact ⟨hf, by rw [pow_two]; exact hf2, hf1, hfm⟩
    simpa using this
  have hu'C : u' ∈ Subgroup.centralizer ({jankoHyp.t} : Set walterJ1) := by
    rw [jankoHyp_t, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact hu't
  have hu'1 : u' ≠ 1 := by
    rw [Ne, map_eq_one_iff _ φ.injective]
    exact u1
  rcases jankoHyp.mem_centralizer_t.mp hu'C with hF | hF
  · rw [jankoHyp_F] at hF
    rcases hinv u' hF hu'2 hu'1 hu'm with h | h | h
    · exact h
    · rw [h] at hu'x'
      exact absurd hu'x' c1
    · rw [h] at hu'x
      exact absurd hu'x c2
  · rw [jankoHyp_F, jankoHyp_t] at hF
    have hf2 : tJ * u' * (tJ * u') = 1 := by
      calc tJ * u' * (tJ * u') = tJ * (u' * tJ) * u' := by group
        _ = tJ * (tJ * u') * u' := by rw [hu't]
        _ = 1 := by rw [← mul_assoc, tJ_mul_self, one_mul, hu'2]
    have hf1 : tJ * u' ≠ 1 := by
      intro h1
      have hu't' : u' = tJ := by
        calc u' = tJ * (tJ * u') := by rw [← mul_assoc, tJ_mul_self, one_mul]
          _ = tJ := by rw [h1, mul_one]
      rw [hu't', ← rels_aut.2.2.2.2.2.2.2.1, mul_inv_cancel_right] at hu'm
      have : mJ ^ 2 = 1 := by
        rw [pow_two]
        nth_rewrite 2 [hu'm]
        exact mul_inv_cancel mJ
      have h3' := orderOf_dvd_of_pow_eq_one this
      have h3 : orderOf mJ = 3 := orderOf_yJ (p := 3) (by norm_num)
      rw [h3] at h3'
      norm_num at h3'
    have hfm : tJ * u' * mJ * (tJ * u')⁻¹ = mJ⁻¹ := by
      have htm : tJ * mJ = mJ * tJ := rels_aut.2.2.2.2.2.2.2.1.symm
      calc tJ * u' * mJ * (tJ * u')⁻¹ = tJ * (u' * mJ * u'⁻¹) * tJ⁻¹ := by group
        _ = tJ * mJ⁻¹ * tJ⁻¹ := by rw [hu'm]
        _ = mJ⁻¹ := by
          rw [show tJ * mJ⁻¹ = mJ⁻¹ * tJ by
            calc tJ * mJ⁻¹ = mJ⁻¹ * (mJ * tJ) * mJ⁻¹ := by group
              _ = mJ⁻¹ * (tJ * mJ) * mJ⁻¹ := by rw [htm]
              _ = mJ⁻¹ * tJ := by group]
          group
    have hu'eq : u' = tJ * (tJ * u') := by rw [← mul_assoc, tJ_mul_self, one_mul]
    rw [hu'eq] at hu'x
    rcases hinv _ hF hf2 hf1 hfm with h | h | h
    · rw [h] at hu'x
      exact absurd hu'x c3
    · rw [h] at hu'x
      exact absurd hu'x c4
    · rw [h] at hu'x
      exact absurd hu'x c5

theorem J3_aut
    (φ : MulAut walterJ1) : ∃ g : walterJ1, φ = MulAut.conj g := by
  obtain ⟨g₁, ht₁, hp₁⟩ := exists_conj_fix_t φ
  obtain ⟨s, hs, hn₂⟩ := exists_S₀_conj (MulAut.conj g₁ * φ) hp₁
  have ht₂ : (MulAut.conj s * (MulAut.conj g₁ * φ)) tJ = tJ := by
    rw [MulAut.mul_apply, ht₁, MulAut.conj_apply, S₀_comm hs tJ_mem_S₀, mul_inv_cancel_right]
  obtain ⟨j, hn₃⟩ := exists_m_conj _ ht₂ hn₂
  have ht₃ : (MulAut.conj (mJ ^ j) * (MulAut.conj s * (MulAut.conj g₁ * φ))) tJ = tJ := by
    have hmt : mJ ^ j * tJ = tJ * mJ ^ j :=
      (Commute.pow_left (rels_aut.2.2.2.2.2.2.2.1 : Commute mJ tJ) j)
    rw [MulAut.mul_apply, ht₂, MulAut.conj_apply, hmt, mul_inv_cancel_right]
  have hm₃ := fix_m _ ht₃ hn₃
  have hu₃ := fix_u _ ht₃ hn₃ hm₃
  have h1 := eq_one_of_fix ht₃ hn₃ hm₃ hu₃
  refine ⟨(mJ ^ j * s * g₁)⁻¹, ?_⟩
  have h2 : MulAut.conj (mJ ^ j * s * g₁) * φ = 1 := by
    rw [map_mul, map_mul, mul_assoc, mul_assoc]
    exact h1
  rw [map_inv]
  exact (inv_eq_of_mul_eq_one_right h2).symm

end CFSG.Walter.J1Props
