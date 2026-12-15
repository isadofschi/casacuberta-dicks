/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1Props/Factor.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Mathlib.Data.Matrix.Notation` → `Mathlib.LinearAlgebra.Matrix.Notation` (Mathlib move).
-- VENDOR: `Abelianization` → `Group.Abelianization` (Mathlib move).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Blueprint.NativeSporadicJ1
public import CFSG.Open.WalterAbelianSylowTwoMilestoneDefs
public import CFSG.Sporadic.Bridge.J1
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.Walter.Defs
public import CFSG.Walter.J1.A5
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.Sylow
public import CFSG.Walter.J1.Tools
public import CFSG.Walter.J1Props.Elt
public import CFSG.Walter.J1Props.Orbit
public import CFSG.Walter.J1Props.Transfer
public import CFSG.Walter.J1Recog.Bridge
public import CFSG.Walter.J1Recog.Pres
public import Mathlib
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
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
public import Mathlib.Algebra.Category.FGModuleCat.Abelian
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
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.End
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
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.Submonoid.Units
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.Module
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
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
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
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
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
public import Mathlib.Data.Finset.Sort
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Fintype.Fin
public import Mathlib.Data.Fintype.Lattice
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
public import Mathlib.GroupTheory.GroupAction.OfQuotient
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
public import Mathlib.GroupTheory.SpecificGroups.KleinFour
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.Basis.Defs
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Defs
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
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
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.Bounds.Defs
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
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
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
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
public import TauCeti.GroupTheory.Presentation.GroupPresentation
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation

public section

namespace CFSG.Walter.J1Props

open CFSG.Walter.J1Recog CFSG.Open Word

theorem eq_self_of_pow_odd {Q : Type*} [Group Q] {a : Q} (ha : a * a = 1) (k : ℕ) :
    a ^ (2 * k + 1) = a := by
  rw [pow_succ, pow_mul, pow_two, ha, one_pow, one_mul]

theorem eq_one_of_rels {Q : Type*} [Group Q] {a b c : Q} (ha : a * a = 1) (hb : b * b = 1)
    (hc : c * c = 1) (hab : a * b = b * a) (h5 : (c * a) ^ 5 = 1) (h3 : (c * b) ^ 3 = 1)
    (h5' : (c * a * b) ^ 5 = 1) (h : a = 1 ∨ b = 1 ∨ a * b = 1 ∨ c * b = 1 ∨ c * a = 1) :
    a = 1 ∧ b = 1 ∧ c = 1 := by
  have p5 : ∀ x : Q, x * x = 1 → x ^ 5 = x := fun x hx => eq_self_of_pow_odd hx 2
  have p3 : ∀ x : Q, x * x = 1 → x ^ 3 = x := fun x hx => eq_self_of_pow_odd hx 1
  rcases h with h | h | h | h | h
  · subst h
    rw [mul_one, p5 c hc] at h5
    subst h5
    rw [one_mul, p3 b hb] at h3
    exact ⟨rfl, h3, rfl⟩
  · subst h
    rw [mul_one, p3 c hc] at h3
    subst h3
    rw [one_mul, p5 a ha] at h5
    exact ⟨h5, rfl, rfl⟩
  · have hb' : b = a := by
      calc b = (a * a) * b := by rw [ha, one_mul]
        _ = a * (a * b) := by rw [mul_assoc]
        _ = a := by rw [h, mul_one]
    rw [mul_assoc, h, mul_one, p5 c hc] at h5'
    subst h5'
    rw [one_mul, p5 a ha] at h5
    exact ⟨h5, hb'.trans h5, rfl⟩
  · have hc' : c = b := by
      calc c = c * (b * b) := by rw [hb, mul_one]
        _ = (c * b) * b := by rw [mul_assoc]
        _ = b := by rw [h, one_mul]
    subst hc'
    have hinv : (c * a * c) * (c * a * c) = 1 := by
      calc (c * a * c) * (c * a * c) = c * a * (c * c) * a * c := by group
        _ = 1 := by rw [hc, mul_one, mul_assoc c a a, ha, mul_one, hc]
    rw [p5 _ hinv] at h5'
    have ha1 : a = 1 := by
      calc a = c * (c * a * c) * c := by
            rw [← mul_assoc, ← mul_assoc, hc, one_mul, mul_assoc, hc, mul_one]
        _ = 1 := by rw [h5', mul_one, hc]
    subst ha1
    rw [mul_one, p5 c hc] at h5
    exact ⟨rfl, h5, h5⟩
  · have hc' : c = a := by
      calc c = c * (a * a) := by rw [ha, mul_one]
        _ = (c * a) * a := by rw [mul_assoc]
        _ = a := by rw [h, one_mul]
    subst hc'
    have hab2 : (c * b) * (c * b) = 1 := by
      calc (c * b) * (c * b) = c * (b * c) * b := by group
        _ = c * (c * b) * b := by rw [← hab]
        _ = 1 := by rw [← mul_assoc, hc, one_mul, hb]
    rw [p3 _ hab2] at h3
    have hb' : b = c := by
      calc b = (c * c) * b := by rw [hc, one_mul]
        _ = c * (c * b) := by rw [mul_assoc]
        _ = c := by rw [h3, mul_one]
    subst hb'
    have h15 : (b * b * b) ^ 5 = b := by
      rw [hb, one_mul, p5 b hb]
    rw [h15] at h5'
    exact ⟨h5', h5', h5'⟩

theorem isMulCommutative_sylow {G : Type*} [Group G] [Finite G] {p : ℕ} [Fact p.Prime]
    (S : Sylow p G) (hS : ∀ a ∈ (S : Subgroup G), ∀ b ∈ (S : Subgroup G), a * b = b * a)
    (P : Sylow p G) : IsMulCommutative (P : Subgroup G) := by
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G S P
  refine ⟨⟨fun a b => Subtype.ext ?_⟩⟩
  have ha : (a : G) ∈ ((g • S : Sylow p G) : Subgroup G) := hg ▸ a.2
  have hb : (b : G) ∈ ((g • S : Sylow p G) : Subgroup G) := hg ▸ b.2
  rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem, MulAut.smul_def,
    MulAut.conj_inv_apply] at ha hb
  have h := hS _ ha _ hb
  change (a : G) * b = b * a
  calc (a : G) * b = g * ((g⁻¹ * a * g) * (g⁻¹ * b * g)) * g⁻¹ := by group
    _ = g * ((g⁻¹ * b * g) * (g⁻¹ * a * g)) * g⁻¹ := by rw [h]
    _ = b * a := by group

theorem le_of_isPGroup_of_normal {G : Type*} [Group G] [Finite G] {p : ℕ} [Fact p.Prime]
    {N H K : Subgroup G} [hN : N.Normal] (hH : IsPGroup p H) (hHi : ¬ p ∣ H.index)
    (hK : IsPGroup p K) (hKi : ¬ p ∣ K.index) (hHN : H ≤ N) : K ≤ N := by
  obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G (hH.toSylow hHi) (hK.toSylow hKi)
  intro x hx
  have hx' : x ∈ ((g • hH.toSylow hHi : Sylow p G) : Subgroup G) := by
    rw [hg]
    exact hx
  rw [Sylow.coe_subgroup_smul, Subgroup.mem_pointwise_smul_iff_inv_smul_mem, MulAut.smul_def,
    MulAut.conj_inv_apply] at hx'
  have hx'' : g⁻¹ * x * g ∈ H := hx'
  have := hN.conj_mem _ (hHN hx'') g
  rwa [show g * (g⁻¹ * x * g) * g⁻¹ = x by group] at this

open CFSG.Sporadic.Bridge.J1 in
theorem hasAbelianSylowTwo : HasAbelianSylowTwo walterJ1 := by
  have hle : elemAbelian ≤ walterJ1 := walterJ1_eq ▸ elemAbelian_le
  set E := elemAbelian.subgroupOf walterJ1 with hEdef
  have hE : Nat.card E = 8 := by
    rw [hEdef, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv, card_elemAbelian]
  have hE2 : IsPGroup 2 E := IsPGroup.of_card (n := 3) (by rw [hE]; norm_num)
  have hidx : E.index = 21945 := by
    have := E.card_mul_index
    rw [hE, card_walterJ1] at this
    omega
  have hxor : ∀ i j : Fin 8, vXor i j = vXor j i := by decide
  intro P
  refine isMulCommutative_sylow (hE2.toSylow (by rw [hidx]; norm_num)) ?_ P
  intro a ha b hb
  change a ∈ E at ha
  change b ∈ E at hb
  rw [hEdef, Subgroup.mem_subgroupOf] at ha hb
  obtain ⟨i, hi⟩ := mem_elemAbelian.mp ha
  obtain ⟨j, hj⟩ := mem_elemAbelian.mp hb
  have hi' : mat a = vMat i := hi
  have hj' : mat b = vMat j := hj
  apply mat_injective
  rw [mat_mul, mat_mul, hi', hj', vMat_mul, vMat_mul, hxor]

@[expose] def wx : Word 5 := wt ++ Word.conj wt wn

@[expose] def wx' : Word 5 := wt ++ Word.conj wt (Word.pow wn 2)

noncomputable abbrev xJ : walterJ1 := elt wx

noncomputable abbrev x'J : walterJ1 := elt wx'

noncomputable abbrev FJ : Subgroup walterJ1 := Subgroup.closure {xJ, x'J, uJ}

theorem rels_F : xJ * xJ = 1 ∧ x'J * x'J = 1 ∧ uJ * uJ = 1 ∧ xJ * x'J = x'J * xJ ∧
    (uJ * xJ) ^ 5 = 1 ∧ (uJ * x'J) ^ 3 = 1 ∧ (uJ * xJ * x'J) ^ 5 = 1 := by
  simp only [← elt_append, ← elt_pow, elt_eq_one_iff, elt_eq_elt_iff]
  decide +kernel

theorem ne_one_F : xJ ≠ 1 ∧ x'J ≠ 1 ∧ xJ ≠ x'J ∧ uJ * xJ ≠ 1 ∧ uJ * x'J ≠ 1 ∧ tJ ≠ 1 := by
  simp only [ne_eq, ← elt_append, elt_eq_one_iff, elt_eq_elt_iff]
  decide +kernel

theorem commute_tJ : xJ * tJ = tJ * xJ ∧ x'J * tJ = tJ * x'J ∧ uJ * tJ = tJ * uJ := by
  simp only [← elt_append, elt_eq_elt_iff]
  decide +kernel

theorem tJ_mul_self : tJ * tJ = 1 := by
  simp only [← elt_append, elt_eq_one_iff]
  decide +kernel

theorem orderOf_tJ : orderOf tJ = 2 := J1.orderOf_eq_two_iff.mpr ⟨tJ_mul_self, ne_one_F.2.2.2.2.2⟩

theorem mem_F : xJ ∈ FJ ∧ x'J ∈ FJ ∧ uJ ∈ FJ :=
  ⟨Subgroup.subset_closure (by simp), Subgroup.subset_closure (by simp),
    Subgroup.subset_closure (by simp)⟩

theorem F_le_centralizer : FJ ≤ Subgroup.centralizer ({tJ} : Set walterJ1) := by
  rw [Subgroup.closure_le]
  rintro g (rfl | rfl | rfl) <;> rw [SetLike.mem_coe, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  exacts [commute_tJ.1, commute_tJ.2.1, commute_tJ.2.2]

theorem F_eq_top_of {N : Subgroup FJ} (ha : (⟨xJ, mem_F.1⟩ : FJ) ∈ N)
    (hb : (⟨x'J, mem_F.2.1⟩ : FJ) ∈ N) (hc : (⟨uJ, mem_F.2.2⟩ : FJ) ∈ N) : N = ⊤ := by
  rw [eq_top_iff, ← Subgroup.closure_closure_coe_preimage (k := {xJ, x'J, uJ}),
    Subgroup.closure_le]
  rintro ⟨g, hg⟩ (h | h | h)
  · exact (Subtype.ext h : (⟨g, hg⟩ : FJ) = ⟨xJ, mem_F.1⟩) ▸ ha
  · exact (Subtype.ext h : (⟨g, hg⟩ : FJ) = ⟨x'J, mem_F.2.1⟩) ▸ hb
  · exact (Subtype.ext h : (⟨g, hg⟩ : FJ) = ⟨uJ, mem_F.2.2⟩) ▸ hc

theorem F_eq_top_of_mem {N : Subgroup FJ} [hN : N.Normal]
    (h : (⟨xJ, mem_F.1⟩ : FJ) ∈ N ∨ (⟨x'J, mem_F.2.1⟩ : FJ) ∈ N ∨
      (⟨xJ, mem_F.1⟩ * ⟨x'J, mem_F.2.1⟩ : FJ) ∈ N ∨
      (⟨uJ, mem_F.2.2⟩ * ⟨x'J, mem_F.2.1⟩ : FJ) ∈ N ∨
      (⟨uJ, mem_F.2.2⟩ * ⟨xJ, mem_F.1⟩ : FJ) ∈ N) : N = ⊤ := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := rels_F
  set a : FJ := ⟨xJ, mem_F.1⟩
  set b : FJ := ⟨x'J, mem_F.2.1⟩
  set c : FJ := ⟨uJ, mem_F.2.2⟩
  let π := QuotientGroup.mk' N
  have e : ∀ {y z : FJ}, (y : walterJ1) = z → π y = π z := fun hyz => by rw [Subtype.ext hyz]
  have k1 : π a * π a = 1 := by rw [← map_mul, ← map_one π]; exact e h1
  have k2 : π b * π b = 1 := by rw [← map_mul, ← map_one π]; exact e h2
  have k3 : π c * π c = 1 := by rw [← map_mul, ← map_one π]; exact e h3
  have k4 : π a * π b = π b * π a := by rw [← map_mul, ← map_mul]; exact e h4
  have k5 : (π c * π a) ^ 5 = 1 := by rw [← map_mul, ← map_pow, ← map_one π]; exact e h5
  have k6 : (π c * π b) ^ 3 = 1 := by rw [← map_mul, ← map_pow, ← map_one π]; exact e h6
  have k7 : (π c * π a * π b) ^ 5 = 1 := by
    rw [← map_mul, ← map_mul, ← map_pow, ← map_one π]; exact e h7
  have hmem : ∀ y : FJ, y ∈ N ↔ π y = 1 := fun y => (QuotientGroup.eq_one_iff y).symm
  have hk : π a = 1 ∨ π b = 1 ∨ π a * π b = 1 ∨ π c * π b = 1 ∨ π c * π a = 1 := by
    simp only [← map_mul, ← hmem]
    exact h
  obtain ⟨ha, hb, hc⟩ := eq_one_of_rels k1 k2 k3 k4 k5 k6 k7 hk
  exact F_eq_top_of ((hmem a).mpr ha) ((hmem b).mpr hb) ((hmem c).mpr hc)

theorem F_perfect : commutator FJ = ⊤ := by
  rw [← Group.Abelianization.ker_of]
  have hcomm : ∀ y z : Group.Abelianization FJ, y * z = z * y := fun y z => mul_comm y z
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := rels_F
  set c : FJ := ⟨uJ, mem_F.2.2⟩
  set b : FJ := ⟨x'J, mem_F.2.1⟩
  have hb : b * b = 1 := Subtype.ext h2
  have hc : c * c = 1 := Subtype.ext h3
  have hcb : (c * b) ^ 3 = 1 := Subtype.ext (by rw [Subgroup.coe_pow]; exact h6)
  apply F_eq_top_of_mem
  right; right; right; left
  rw [MonoidHom.mem_ker, map_mul]
  have kb : Group.Abelianization.of b * Group.Abelianization.of b = 1 := by rw [← map_mul, hb, map_one]
  have kc : Group.Abelianization.of c * Group.Abelianization.of c = 1 := by rw [← map_mul, hc, map_one]
  have k3 : (Group.Abelianization.of c * Group.Abelianization.of b) ^ 3 = 1 := by
    rw [← map_mul, ← map_pow, hcb, map_one]
  rwa [mul_pow, eq_self_of_pow_odd kc 1, eq_self_of_pow_odd kb 1] at k3

theorem F_index_ne_two (H : Subgroup FJ) (_ : H.Normal) : H.index ≠ 2 :=
  index_ne_of_perfect F_perfect H Nat.prime_two

theorem tJ_not_mem_F : tJ ∉ FJ := by
  intro htF
  set z : FJ := ⟨tJ, htF⟩
  have hz2 : orderOf z = 2 := by rw [← Subgroup.orderOf_coe]; exact orderOf_tJ
  obtain ⟨P, hP⟩ := (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hz2, pow_one]) :
    IsPGroup 2 (Subgroup.zpowers z)).exists_le_sylow
  have hPab : IsMulCommutative (P : Subgroup FJ) := by
    obtain ⟨S', hS'⟩ := (P.isPGroup.map FJ.subtype).exists_le_sylow
    have hc := hasAbelianSylowTwo S'
    refine ⟨⟨fun a b => ?_⟩⟩
    have ha : ((a : FJ) : walterJ1) ∈ (S' : Subgroup walterJ1) := hS' ⟨a, a.2, rfl⟩
    have hb : ((b : FJ) : walterJ1) ∈ (S' : Subgroup walterJ1) := hS' ⟨b, b.2, rfl⟩
    have hab := congrArg Subtype.val (hc.is_comm.comm ⟨_, ha⟩ ⟨_, hb⟩)
    exact Subtype.ext (Subtype.ext hab)
  have h1 := eq_one_of_mem_sylow_of_commute_normalizer F_index_ne_two P
    (hP (Subgroup.mem_zpowers z)) (fun n _ =>
      Subtype.ext (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (F_le_centralizer n.2)))
  exact ne_one_F.2.2.2.2.2 (congrArg Subtype.val h1)

theorem zpowers_tJ_le_normalizer :
    Subgroup.zpowers tJ ≤ Subgroup.normalizer (FJ : Set walterJ1) := by
  rw [Subgroup.zpowers_le]
  refine J1.mem_normalizer_of_conj_mem fun x hx => ?_
  rw [← CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (F_le_centralizer hx), mul_inv_cancel_right]
  exact hx

theorem card_sup_F : Nat.card (Subgroup.zpowers tJ ⊔ FJ : Subgroup walterJ1) =
    Nat.card FJ * 2 := by
  rw [sup_comm, GorensteinWalter.card_sup_eq_mul_of_disjoint_of_le_normalizer _ _
    zpowers_tJ_le_normalizer, Nat.card_zpowers, orderOf_tJ]
  rw [Subgroup.disjoint_def]
  intro y hyF hy
  rcases (J1.mem_zpowers_of_orderOf_eq_two orderOf_tJ).mp hy with rfl | rfl
  · rfl
  · exact absurd hyF tJ_not_mem_F

theorem sixty_dvd_card_F : 60 ∣ Nat.card FJ := by
  obtain ⟨h1, h2, h3, h4, h5, h6, h7⟩ := rels_F
  obtain ⟨n1, n2, n3, n4, n5, -⟩ := ne_one_F
  let V := GorensteinWalter.kleinFourOfCommutingInvolutions xJ x'J h1 h2 h4
  have hV : Nat.card V = 4 :=
    (GorensteinWalter.isKleinFour_kleinFourOfCommutingInvolutions xJ x'J h1 h2 n1 n2 n3
      h4).card_four
  have hVF : V ≤ FJ := by
    intro y hy
    change y ∈ ({xJ * x'J, xJ, x'J, 1} : Set walterJ1) at hy
    rcases hy with rfl | rfl | rfl | rfl
    · exact FJ.mul_mem mem_F.1 mem_F.2.1
    · exact mem_F.1
    · exact mem_F.2.1
    · exact FJ.one_mem
  have h4d : 4 ∣ Nat.card FJ := hV ▸ Subgroup.card_dvd_of_le hVF
  have : Fact (Nat.Prime 3) := ⟨by norm_num⟩
  have : Fact (Nat.Prime 5) := ⟨by norm_num⟩
  have h3d : 3 ∣ Nat.card FJ := by
    have : orderOf (uJ * x'J) = 3 := orderOf_eq_prime h6 n5
    exact this ▸ Subgroup.orderOf_dvd_natCard FJ (FJ.mul_mem mem_F.2.2 mem_F.2.1)
  have h5d : 5 ∣ Nat.card FJ := by
    have : orderOf (uJ * xJ) = 5 := orderOf_eq_prime h5 n4
    exact this ▸ Subgroup.orderOf_dvd_natCard FJ (FJ.mul_mem mem_F.2.2 mem_F.1)
  have h12 := Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 4 3) h4d h3d
  exact Nat.Coprime.mul_dvd_of_dvd_of_dvd (by norm_num : Nat.Coprime 12 5) h12 h5d

theorem card_centralizer_tJ : Nat.card (Subgroup.centralizer ({tJ} : Set walterJ1)) = 120 := by
  set C := Subgroup.centralizer ({tJ} : Set walterJ1)
  have hle : Subgroup.zpowers tJ ⊔ FJ ≤ C :=
    sup_le (Subgroup.zpowers_le.mpr (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl))
      F_le_centralizer
  have h120 : 120 ∣ Nat.card C := by
    have := Subgroup.card_dvd_of_le hle
    rw [card_sup_F] at this
    obtain ⟨k, hk⟩ := sixty_dvd_card_F
    rw [hk] at this
    exact (Dvd.intro_left _ (by ring) : 120 ∣ 60 * k * 2).trans this
  have hdvd : Nat.card C ∣ 175560 := card_walterJ1 ▸ Subgroup.card_subgroup_dvd_card C
  have hle836 := card_centralizer_tJ_le
  obtain ⟨k, hk⟩ := h120
  have hpos : 0 < Nat.card C := Nat.card_pos
  rw [hk] at hdvd hle836 hpos ⊢
  have hk6 : k ≤ 6 := by omega
  interval_cases k <;> omega

theorem card_F : Nat.card FJ = 60 := by
  have hle : Subgroup.zpowers tJ ⊔ FJ ≤ Subgroup.centralizer ({tJ} : Set walterJ1) :=
    sup_le (Subgroup.zpowers_le.mpr (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl))
      F_le_centralizer
  have h1 := Subgroup.card_le_of_le hle
  rw [card_sup_F, card_centralizer_tJ] at h1
  obtain ⟨k, hk⟩ := sixty_dvd_card_F
  have hpos : 0 < Nat.card FJ := Nat.card_pos
  omega

theorem centralizer_tJ_eq :
    Subgroup.centralizer ({tJ} : Set walterJ1) = Subgroup.zpowers tJ ⊔ FJ := by
  have hle : Subgroup.zpowers tJ ⊔ FJ ≤ Subgroup.centralizer ({tJ} : Set walterJ1) :=
    sup_le (Subgroup.zpowers_le.mpr (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl))
      F_le_centralizer
  refine (Subgroup.eq_of_le_of_card_ge hle ?_).symm
  rw [card_sup_F, card_centralizer_tJ, card_F]

end CFSG.Walter.J1Props
