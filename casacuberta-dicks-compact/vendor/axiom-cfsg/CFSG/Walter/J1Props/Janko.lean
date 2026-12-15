/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/J1Props/Janko.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Mathlib.Data.Matrix.Notation` → `Mathlib.LinearAlgebra.Matrix.Notation` (Mathlib move).
-- VENDOR: `Subgroup.Normal.conj_mem h …` → `CFSG.VendorCompat.normal_conj_mem h …` (Normal is a class).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq
-- VENDOR: `CFSG.VendorCompat.normal_conj_mem h …` → `CFSG.VendorCompat.normal_conj_mem h …` (Normal is a class).
public import CFSG.VendorCompat

public import CFSG.Blueprint.NativeSporadicJ1
public import CFSG.Open.WalterAbelianSylowTwoMilestoneDefs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Wielandt
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CardSupOfDisjointNormalizer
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
public import CFSG.Walter.J1.A5Inv
public import CFSG.Walter.J1.A5Sub
public import CFSG.Walter.J1.Basic
public import CFSG.Walter.J1.CardEq
public import CFSG.Walter.J1.Defs
public import CFSG.Walter.J1.MaxInv
public import CFSG.Walter.J1.Signalizer
public import CFSG.Walter.J1.Sylow
public import CFSG.Walter.J1.Tools
public import CFSG.Walter.J1Props.Transfer
public import CFSG.Walter.J1Recog.A5Facts
public import CFSG.Walter.J1Recog.Local
public import CFSG.Walter.J1Recog.Main
public import CFSG.Walter.J1Recog.Pres
public import CFSG.Walter.J1Recog.Setup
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

open CFSG.Walter.J1

structure JankoHyp₀ (G : Type) [Group G] [Finite G] where
  index_ne_two : ∀ H : Subgroup G, H.index ≠ 2
  abelian_sylow : HasAbelianSylowTwo G
  t : G
  orderOf_t : orderOf t = 2
  F : Subgroup G
  le_centralizer : F ≤ Subgroup.centralizer ({t} : Set G)
  t_not_mem : t ∉ F
  centralizer_eq : Subgroup.centralizer ({t} : Set G) = Subgroup.zpowers t ⊔ F
  iso : F ≃* alternatingGroup (Fin 5)

theorem mem_of_pow_eq_one_of_coprime {X : Type*} [Group X] [Finite X] (N : Subgroup X) [N.Normal]
    {x : X} {n : ℕ} (hx : x ^ n = 1) (hn : Nat.Coprime n N.index) : x ∈ N := by
  have h1 : orderOf (x : X ⧸ N) ∣ n := orderOf_dvd_of_pow_eq_one (by
    rw [← QuotientGroup.mk_pow, hx, QuotientGroup.mk_one])
  have h2 : orderOf (x : X ⧸ N) ∣ N.index := by
    rw [Subgroup.index_eq_card]
    exact orderOf_dvd_natCard _
  have h3 : orderOf (x : X ⧸ N) = 1 := Nat.eq_one_of_dvd_coprimes hn h1 h2
  rw [← QuotientGroup.eq_one_iff]
  exact orderOf_eq_one_iff.mp h3

namespace JankoHyp₀

variable {G : Type} [Group G] [Finite G] (h : JankoHyp₀ G)

@[expose] def toJankoHyp (hs : IsSimpleGroup G) : JankoHyp G where
  isSimpleGroup := hs
  abelian_sylow := h.abelian_sylow
  t := h.t
  orderOf_t := h.orderOf_t
  F := h.F
  le_centralizer := h.le_centralizer
  t_not_mem := h.t_not_mem
  centralizer_eq := h.centralizer_eq
  iso := h.iso

include h in
theorem index_ne_two' : ∀ H : Subgroup G, H.Normal → H.index ≠ 2 :=
  fun H _ => h.index_ne_two H

theorem t_mul_t : h.t * h.t = 1 := by
  rw [← pow_two, ← h.orderOf_t, pow_orderOf_eq_one]

theorem t_ne_one : h.t ≠ 1 := by
  intro h1
  have := h.orderOf_t
  rw [h1, orderOf_one] at this
  omega

theorem commute_of_mem_F {x : G} (hx : x ∈ h.F) : x * h.t = h.t * x :=
  CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h.le_centralizer hx)

theorem zpowers_le_normalizer : Subgroup.zpowers h.t ≤ Subgroup.normalizer (h.F : Set G) := by
  rw [Subgroup.zpowers_le]
  refine mem_normalizer_of_conj_mem fun x hx => ?_
  rw [← h.commute_of_mem_F hx, mul_inv_cancel_right]
  exact hx

theorem mem_centralizer_t {x : G} :
    x ∈ Subgroup.centralizer ({h.t} : Set G) ↔ x ∈ h.F ∨ h.t * x ∈ h.F := by
  rw [h.centralizer_eq, ← SetLike.mem_coe,
    Subgroup.coe_mul_of_left_le_normalizer_right _ _ h.zpowers_le_normalizer, Set.mem_mul]
  constructor
  · rintro ⟨a, ha, f, hf, rfl⟩
    rcases (mem_zpowers_of_orderOf_eq_two h.orderOf_t).mp ha with rfl | rfl
    · left
      rwa [one_mul]
    · right
      rwa [← mul_assoc, h.t_mul_t, one_mul]
  · rintro (hx | hx)
    · exact ⟨1, Subgroup.one_mem _, x, hx, one_mul x⟩
    · exact ⟨h.t, Subgroup.mem_zpowers _, h.t * x, hx, by rw [← mul_assoc, h.t_mul_t, one_mul]⟩

theorem mem_F_of_odd {x : G} (hx : x ∈ Subgroup.centralizer ({h.t} : Set G))
    (hodd : Odd (orderOf x)) : x ∈ h.F := by
  rcases h.mem_centralizer_t.mp hx with hx | hx
  · exact hx
  · exfalso
    set y := h.t * x
    have hxy : x = h.t * y := by rw [← mul_assoc, h.t_mul_t, one_mul]
    have hc : Commute h.t y := (h.commute_of_mem_F hx).symm
    obtain ⟨k, hk⟩ := hodd
    have h2 : h.t ^ 2 = 1 := by rw [← h.orderOf_t, pow_orderOf_eq_one]
    have h1 : (h.t * y) ^ (2 * k + 1) = 1 := by
      rw [← hk, ← hxy]
      exact pow_orderOf_eq_one x
    rw [hc.mul_pow, pow_succ h.t, pow_mul, h2, one_pow, one_mul] at h1
    apply h.t_not_mem
    have : h.t = (y ^ (2 * k + 1))⁻¹ := eq_inv_of_mul_eq_one_left h1
    rw [this]
    exact h.F.inv_mem (h.F.pow_mem hx _)

theorem card_F : Nat.card h.F = 60 := A5Sub.card_eq h.iso

theorem card_centralizer : Nat.card (Subgroup.centralizer ({h.t} : Set G)) = 120 := by
  have hdisj : Disjoint (Subgroup.zpowers h.t) h.F := by
    rw [Subgroup.disjoint_def]
    intro x hx hxF
    rcases (mem_zpowers_of_orderOf_eq_two h.orderOf_t).mp hx with rfl | rfl
    · rfl
    · exact absurd hxF h.t_not_mem
  rw [h.centralizer_eq, sup_comm, GorensteinWalter.card_sup_eq_mul_of_disjoint_of_le_normalizer,
    h.card_F, Nat.card_zpowers, h.orderOf_t]
  · exact h.zpowers_le_normalizer
  · exact hdisj.symm

theorem sylow_le_centralizer (S : Sylow 2 G) (htS : h.t ∈ S) :
    (S : Subgroup G) ≤ Subgroup.centralizer ({h.t} : Set G) := by
  intro x hx
  have := h.abelian_sylow S
  exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
    (congrArg Subtype.val (this.is_comm.comm ⟨x, hx⟩ ⟨h.t, htS⟩))

include h in
theorem exists_sylow_mem_t : ∃ S : Sylow 2 G, h.t ∈ S := by
  have ht2 : IsPGroup 2 (Subgroup.zpowers h.t) := IsPGroup.of_card (n := 1) (by
    rw [Nat.card_zpowers, h.orderOf_t, pow_one])
  obtain ⟨S, hS⟩ := ht2.exists_le_sylow
  exact ⟨S, hS (Subgroup.mem_zpowers _)⟩

theorem relIndex_inf_F (S : Sylow 2 G) (htS : h.t ∈ S) :
    ((S : Subgroup G) ⊓ h.F).relIndex S = 2 := by
  rw [Subgroup.relIndex, Subgroup.index_eq_two_iff]
  refine ⟨⟨h.t, htS⟩, fun b => ?_⟩
  simp only [Subgroup.mem_subgroupOf, Subgroup.coe_mul, Subgroup.mem_inf]
  have hbS : (b : G) ∈ (S : Subgroup G) := b.2
  have hbC := h.sylow_le_centralizer S htS hbS
  by_cases hb : (b : G) ∈ h.F
  · refine Or.inr ⟨⟨hbS, hb⟩, fun ⟨_, hbt⟩ => h.t_not_mem ?_⟩
    have : h.t = (b : G)⁻¹ * (b * h.t) := by group
    rw [this]
    exact h.F.mul_mem (h.F.inv_mem hb) hbt
  · refine Or.inl ⟨⟨(S : Subgroup G).mul_mem hbS htS, ?_⟩, fun ⟨_, hb'⟩ => hb hb'⟩
    rcases h.mem_centralizer_t.mp hbC with hb' | hb'
    · exact absurd hb' hb
    · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hbC]
      exact hb'

theorem card_sylow_of_mem (S : Sylow 2 G) (htS : h.t ∈ S) : Nat.card (S : Subgroup G) = 8 := by
  have h1 := Subgroup.relIndex_mul_card ((S : Subgroup G) ⊓ h.F) S
  rw [h.relIndex_inf_F S htS, inf_assoc, inf_comm h.F, ← inf_assoc, inf_idem] at h1
  have hV4 : Nat.card ((S : Subgroup G) ⊓ h.F : Subgroup G) ∣ 4 :=
    A5Sub.card_dvd_four_of_isPGroup h.iso inf_le_right (S.isPGroup.to_le inf_le_left)
  have h8 : 8 ∣ Nat.card (S : Subgroup G) := by
    have : 2 ^ 3 ∣ Nat.card G := by
      have := Subgroup.card_subgroup_dvd_card (Subgroup.centralizer ({h.t} : Set G))
      rw [h.card_centralizer] at this
      exact (by norm_num : 2 ^ 3 ∣ 120).trans this
    exact S.pow_dvd_card_of_pow_dvd_card this
  have hle : Nat.card ((S : Subgroup G) ⊓ h.F : Subgroup G) ≤ 4 := Nat.le_of_dvd (by norm_num) hV4
  have hpos : 0 < Nat.card ((S : Subgroup G) ⊓ h.F : Subgroup G) := Nat.card_pos
  omega

include h in
theorem card_sylow (S : Sylow 2 G) : Nat.card (S : Subgroup G) = 8 := by
  obtain ⟨T, hT⟩ := h.exists_sylow_mem_t
  rw [Sylow.card_eq_multiplicity, ← Sylow.card_eq_multiplicity T, h.card_sylow_of_mem T hT]

theorem mul_self_of_mem_sylow (S : Sylow 2 G) (htS : h.t ∈ S) {x : G} (hx : x ∈ S) :
    x * x = 1 := by
  have hF : ∀ y ∈ (S : Subgroup G) ⊓ h.F, y * y = 1 := by
    intro y hy
    obtain ⟨k, hk⟩ := S.isPGroup ⟨y, hy.1⟩
    have hk' := congrArg Subtype.val hk
    simp only [Subgroup.coe_pow, Subgroup.coe_one] at hk'
    rw [← pow_two]
    exact A5Sub.sq_eq_one_of_pow h.iso hy.2 hk'
  have hxC := h.sylow_le_centralizer S htS hx
  rcases h.mem_centralizer_t.mp hxC with hxF | hxF
  · exact hF x ⟨hx, hxF⟩
  · have hy := hF _ ⟨(S : Subgroup G).mul_mem htS hx, hxF⟩
    have hc : h.t * x = x * h.t := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxC).symm
    calc x * x = (h.t * h.t) * (x * x) := by rw [h.t_mul_t, one_mul]
      _ = h.t * (h.t * x) * x := by group
      _ = h.t * (x * h.t) * x := by rw [hc]
      _ = (h.t * x) * (h.t * x) := by group
      _ = 1 := hy

theorem exists_conj_eq_t {x : G} (hx : orderOf x = 2) : ∃ g : G, g * x * g⁻¹ = h.t :=
  exists_conj_of_orderOf_eq_two h.index_ne_two' h.abelian_sylow h.card_sylow hx h.orderOf_t

theorem sylow_le_of_mem {L : Subgroup G} [L.Normal] {x : G} (hxL : x ∈ L) (hx : orderOf x = 2)
    (S : Sylow 2 G) (htS : h.t ∈ S) : (S : Subgroup G) ≤ L := by
  have hinv : ∀ y : G, orderOf y = 2 → y ∈ L := by
    intro y hy
    obtain ⟨g, hg⟩ := h.exists_conj_eq_t hx
    obtain ⟨k, hk⟩ := h.exists_conj_eq_t hy
    have htL : h.t ∈ L := by rw [← hg]; exact CFSG.VendorCompat.normal_conj_mem inferInstance x hxL g
    have : y = k⁻¹ * h.t * k⁻¹⁻¹ := by rw [← hk]; group
    rw [this]
    exact CFSG.VendorCompat.normal_conj_mem inferInstance _ htL _
  intro s hs
  by_cases hs1 : s = 1
  · rw [hs1]
    exact L.one_mem
  · exact hinv s (orderOf_eq_two_iff.mpr ⟨h.mul_self_of_mem_sylow S htS hs, hs1⟩)

theorem inf_centralizer_t_eq_bot {K : Subgroup G} [hK : K.Normal] (hodd : Odd (Nat.card K)) :
    K ⊓ Subgroup.centralizer ({h.t} : Set G) = ⊥ := by
  have hKF : K ⊓ h.F = ⊥ := by
    have : IsSimpleGroup h.F := A5Sub.isSimpleGroup h.iso
    have hn : ((K ⊓ h.F).subgroupOf h.F).Normal := by
      rw [Subgroup.inf_subgroupOf_right]
      exact hK.subgroupOf h.F
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal ((K ⊓ h.F).subgroupOf h.F) with h0 | h0
    · rw [eq_bot_iff]
      intro x hx
      have : (⟨x, hx.2⟩ : h.F) ∈ (K ⊓ h.F).subgroupOf h.F := hx
      rw [h0, Subgroup.mem_bot] at this
      exact congrArg Subtype.val this
    · exfalso
      have hle : h.F ≤ K := fun x hx => by
        have : (⟨x, hx⟩ : h.F) ∈ (K ⊓ h.F).subgroupOf h.F := h0 ▸ Subgroup.mem_top _
        exact this.1
      have hdvd : Nat.card h.F ∣ Nat.card K := Subgroup.card_dvd_of_le hle
      rw [h.card_F] at hdvd
      obtain ⟨k, hk⟩ := hodd
      omega
  rw [eq_bot_iff]
  intro x ⟨hxK, hxC⟩
  have hodd' : Odd (orderOf x) := Odd.of_dvd_nat hodd (Subgroup.orderOf_dvd_natCard K hxK)
  rw [← hKF]
  exact ⟨hxK, h.mem_F_of_odd hxC hodd'⟩

include h in
theorem eq_bot_of_odd (K : Subgroup G) [hK : K.Normal] (hodd : Odd (Nat.card K)) : K = ⊥ := by
  have hKt := h.inf_centralizer_t_eq_bot hodd
  have hinv : ∀ v : G, orderOf v = 2 → K ⊓ Subgroup.centralizer ({v} : Set G) = ⊥ := by
    intro v hv
    obtain ⟨g, hg⟩ := h.exists_conj_eq_t hv
    rw [eq_bot_iff]
    intro x ⟨hxK, hxC⟩
    have hgx : g * x * g⁻¹ ∈ K ⊓ Subgroup.centralizer ({h.t} : Set G) := by
      refine ⟨hK.conj_mem x hxK g, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
      have hc := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hxC
      rw [← hg]
      calc g * x * g⁻¹ * (g * v * g⁻¹) = g * (x * v) * g⁻¹ := by group
        _ = g * (v * x) * g⁻¹ := by rw [hc]
        _ = g * v * g⁻¹ * (g * x * g⁻¹) := by group
    rw [hKt, Subgroup.mem_bot] at hgx
    rw [Subgroup.mem_bot]
    have := congrArg (fun w => g⁻¹ * w * g) hgx
    simpa [mul_assoc] using this
  obtain ⟨f, hf⟩ := exists_prime_orderOf_dvd_card' (G := h.F) 2 (by rw [h.card_F]; norm_num)
  have hf2 : orderOf (f : G) = 2 := by rwa [Subgroup.orderOf_coe]
  have hff : (f : G) * f = 1 := (orderOf_eq_two_iff.mp hf2).1
  have htf : orderOf (h.t * f) = 2 := by
    refine orderOf_eq_two_iff.mpr ⟨?_, fun h1 => h.t_not_mem ?_⟩
    · have hc := h.commute_of_mem_F f.2
      calc h.t * f * (h.t * f) = h.t * (f * h.t) * f := by group
        _ = h.t * (h.t * f) * f := by rw [hc]
        _ = (h.t * h.t) * (f * f) := by group
        _ = 1 := by rw [h.t_mul_t, hff, one_mul]
    · rw [eq_inv_of_mul_eq_one_left h1]
      exact h.F.inv_mem f.2
  exact eq_bot_of_four_group h.t_mul_t hff (hinv _ h.orderOf_t) (hinv _ hf2) (hinv _ htf)

theorem sylow_le_of_ne_bot {L : Subgroup G} [hL : L.Normal] (hL1 : L ≠ ⊥) (S : Sylow 2 G)
    (htS : h.t ∈ S) : (S : Subgroup G) ≤ L := by
  have heven : 2 ∣ Nat.card L := by
    by_contra hno
    exact hL1 (h.eq_bot_of_odd L (Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp hno)))
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := L) 2 heven
  exact h.sylow_le_of_mem x.2 (by rwa [Subgroup.orderOf_coe]) S htS

theorem centralizer_le_of_odd_index (G₁ : Subgroup G) [hG₁ : G₁.Normal] (hodd : Odd G₁.index) :
    Subgroup.centralizer ({h.t} : Set G) ≤ G₁ := by
  have hco2 : Nat.Coprime 2 G₁.index := Nat.coprime_two_left.mpr hodd
  have htG : h.t ∈ G₁ := mem_of_pow_eq_one_of_coprime G₁ (by rw [pow_two]; exact h.t_mul_t) hco2
  have hFG : h.F ≤ G₁ := by
    have : IsSimpleGroup h.F := A5Sub.isSimpleGroup h.iso
    have hn : (G₁.subgroupOf h.F).Normal := hG₁.subgroupOf h.F
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (G₁.subgroupOf h.F) with h0 | h0
    · exfalso
      let φ : h.F →* G ⧸ G₁ := (QuotientGroup.mk' G₁).comp h.F.subtype
      have hinj : Function.Injective φ := by
        rw [← MonoidHom.ker_eq_bot_iff, eq_bot_iff]
        intro x hx
        have hx' : (x : G) ∈ G₁ := (QuotientGroup.eq_one_iff _).mp hx
        have : x ∈ G₁.subgroupOf h.F := hx'
        rwa [h0] at this
      have hdvd : Nat.card h.F ∣ Nat.card (G ⧸ G₁) := by
        have := Subgroup.card_dvd_of_le (le_top : φ.range ≤ ⊤)
        rw [Subgroup.card_top] at this
        rw [Nat.card_congr (MonoidHom.ofInjective hinj).toEquiv]
        exact this
      rw [h.card_F, ← Subgroup.index_eq_card] at hdvd
      obtain ⟨k, hk⟩ := hodd
      omega
    · intro x hx
      have : (⟨x, hx⟩ : h.F) ∈ G₁.subgroupOf h.F := h0 ▸ Subgroup.mem_top _
      exact this
  rw [h.centralizer_eq]
  exact sup_le (Subgroup.zpowers_le.mpr htG) hFG

include h in
theorem index_ne_two_of_odd_index (G₁ : Subgroup G) [hG₁ : G₁.Normal] (hodd : Odd G₁.index)
    (H : Subgroup G₁) : H.index ≠ 2 := by
  intro hH
  have hCG := h.centralizer_le_of_odd_index G₁ hodd
  have hHn : H.Normal := Subgroup.normal_of_index_eq_two hH
  have h3 : ∀ z : G₁, z ^ 3 = 1 → z ∈ H := fun z hz =>
    mem_of_pow_eq_one_of_coprime H hz (by rw [hH]; norm_num)
  obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card' (G := h.F) 3 (by rw [h.card_F]; norm_num)
  have hy3 : (y : G) ^ 3 = 1 := by rw [← Subgroup.orderOf_coe] at hy; rw [← hy, pow_orderOf_eq_one]
  have hy1 : (y : G) ≠ 1 := by
    intro h1
    rw [← Subgroup.orderOf_coe, h1, orderOf_one] at hy
    omega
  set C := Subgroup.normalClosure ({(y : G)} : Set G) with hC
  set H' := H.map G₁.subtype with hH'
  have hCH : C ≤ H' := by
    rw [hC, Subgroup.normalClosure, Subgroup.closure_le]
    intro x hx
    obtain ⟨a, ha, hax⟩ := Group.mem_conjugatesOfSet_iff.mp hx
    rw [Set.mem_singleton_iff] at ha
    subst ha
    obtain ⟨c, rfl⟩ := isConj_iff.mp hax
    have hmem : c * (y : G) * c⁻¹ ∈ G₁ := hG₁.conj_mem _ (hCG (h.le_centralizer y.2)) c
    refine ⟨⟨_, hmem⟩, h3 _ (Subtype.ext ?_), rfl⟩
    simp only [Subgroup.coe_pow, Subgroup.coe_one]
    rw [conj_pow, hy3, mul_one, mul_inv_cancel]
  have hC1 : C ≠ ⊥ := by
    intro h0
    apply hy1
    have : (y : G) ∈ C := Subgroup.subset_normalClosure (Set.mem_singleton _)
    rwa [h0, Subgroup.mem_bot] at this
  obtain ⟨S, htS⟩ := h.exists_sylow_mem_t
  have hSC := h.sylow_le_of_ne_bot hC1 S htS
  have hSH : (S : Subgroup G) ≤ H' := hSC.trans hCH
  have hrel : H'.relIndex G₁ = 2 := by
    rw [Subgroup.relIndex, hH', Subgroup.subgroupOf,
      Subgroup.comap_map_eq_self_of_injective G₁.subtype_injective]
    exact hH
  have hH'G : H' ≤ G₁ := Subgroup.map_subtype_le H
  have h2 : 2 ∣ (S : Subgroup G).index := by
    rw [← Subgroup.relIndex_mul_index hSH, ← Subgroup.relIndex_mul_index hH'G, hrel]
    exact Dvd.dvd.mul_left (Dvd.intro _ rfl) _
  exact S.not_dvd_index h2

include h in
theorem eq_top_of_odd_index (G₁ : Subgroup G) [hG₁ : G₁.Normal] (hodd : Odd G₁.index) :
    G₁ = ⊤ := by
  have hCG := h.centralizer_le_of_odd_index G₁ hodd
  have htG : h.t ∈ G₁ := hCG (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl)
  obtain ⟨S, htS⟩ := h.exists_sylow_mem_t
  have hSG : (S : Subgroup G) ≤ G₁ := (h.sylow_le_centralizer S htS).trans hCG
  have hab : HasAbelianSylowTwo G₁ := by
    intro Q
    obtain ⟨S', hS'⟩ := (Q.isPGroup.map G₁.subtype).exists_le_sylow
    have hc := h.abelian_sylow S'
    refine ⟨⟨fun a b => ?_⟩⟩
    have ha : ((a : G₁) : G) ∈ (S' : Subgroup G) := hS' ⟨a, a.2, rfl⟩
    have hb : ((b : G₁) : G) ∈ (S' : Subgroup G) := hS' ⟨b, b.2, rfl⟩
    have hab := congrArg Subtype.val (hc.is_comm.comm ⟨_, ha⟩ ⟨_, hb⟩)
    apply Subtype.ext
    apply Subtype.ext
    exact hab
  have h8 : ∀ Q : Sylow 2 G₁, Nat.card (Q : Subgroup G₁) = 8 := by
    intro Q
    rw [Sylow.card_eq_multiplicity, ← Sylow.card_eq_multiplicity (S.subtype hSG),
      Sylow.coe_subtype, Nat.card_congr (Subgroup.subgroupOfEquivOfLe hSG).toEquiv,
      h.card_sylow S]
  have hG₁2 : ∀ H : Subgroup G₁, H.Normal → H.index ≠ 2 := fun H _ =>
    h.index_ne_two_of_odd_index G₁ hodd H
  have ht2 : orderOf (⟨h.t, htG⟩ : G₁) = 2 := by
    rw [← Subgroup.orderOf_coe]
    exact h.orderOf_t
  rw [eq_top_iff]
  intro g _
  have hgt : g * h.t * g⁻¹ ∈ G₁ := hG₁.conj_mem _ htG g
  have hgt2 : orderOf (⟨_, hgt⟩ : G₁) = 2 := by
    rw [← Subgroup.orderOf_coe]
    change orderOf (g * h.t * g⁻¹) = 2
    rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, h.orderOf_t]
  obtain ⟨k, hk⟩ := exists_conj_of_orderOf_eq_two hG₁2 hab h8 hgt2 ht2
  have hk' : (k : G) * (g * h.t * g⁻¹) * (k : G)⁻¹ = h.t := congrArg Subtype.val hk
  have hkg : (k : G) * g ∈ Subgroup.centralizer ({h.t} : Set G) := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    calc (k : G) * g * h.t = (k : G) * (g * h.t * g⁻¹) * (k : G)⁻¹ * ((k : G) * g) := by group
      _ = h.t * ((k : G) * g) := by rw [hk']
  have : g = (k : G)⁻¹ * ((k : G) * g) := by group
  rw [this]
  exact G₁.mul_mem (G₁.inv_mem k.2) (hCG hkg)

include h in
theorem isSimpleGroup : IsSimpleGroup G := by
  have : Nontrivial G := ⟨⟨h.t, 1, h.t_ne_one⟩⟩
  refine ⟨fun L hL => ?_⟩
  by_cases hL1 : L = ⊥
  · exact Or.inl hL1
  · right
    obtain ⟨S, htS⟩ := h.exists_sylow_mem_t
    have hSL := h.sylow_le_of_ne_bot hL1 S htS
    apply h.eq_top_of_odd_index L
    have h1 : L.index ∣ (S : Subgroup G).index := Subgroup.index_dvd_of_le hSL
    have h2 : ¬ 2 ∣ (S : Subgroup G).index := S.not_dvd_index
    exact Nat.odd_iff.mpr (Nat.two_dvd_ne_zero.mp fun h3 => h2 (h3.trans h1))

include h in
theorem nonempty_mulEquiv_walterJ1 : Nonempty (G ≃* CFSG.Open.walterJ1) :=
  J1Recog.nonempty_mulEquiv_walterJ1 (h.toJankoHyp h.isSimpleGroup)

end JankoHyp₀

end CFSG.Walter.J1Props
