/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S1/EqualityOfMaximalLayer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

import CFSG.FeitThompson.OddOrderTheorem
import CFSG.Foundations.Basic
import CFSG.Foundations.FullStandardCore
import CFSG.GroupTheory.LocalCores.Components
import CFSG.GroupTheory.LocalCores.Layer.CentralExtension
import CFSG.GroupTheory.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.ChiefFactors.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PerfectImageNormalOddIndex
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_19
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
import CFSG.Walter.AStar.Components
public import CFSG.Walter.Defs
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
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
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
public import Mathlib.GroupTheory.SpecificGroups.Alternating.Simple
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.Dihedral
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
public import Mathlib.LinearAlgebra.Projectivization.Action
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

open GorensteinWalter
open scoped commutatorElement

universe u

section Perfect

variable {G : Type*} [Group G]

private theorem commutatorElement_mul_left_of_commute {a c y : G} (h : Commute c y) :
    ⁅a * c, y⁆ = ⁅a, y⁆ := by
  rw [commutatorElement_def, commutatorElement_def, mul_inv_rev]
  calc a * c * y * (c⁻¹ * a⁻¹) * y⁻¹ = a * (c * y * c⁻¹) * a⁻¹ * y⁻¹ := by group
    _ = a * y * a⁻¹ * y⁻¹ := by rw [h.eq, mul_inv_cancel_right]

private theorem commutatorElement_mul_right_of_commute {x b d : G} (h : Commute d x) :
    ⁅x, b * d⁆ = ⁅x, b⁆ := by
  rw [commutatorElement_def, commutatorElement_def, mul_inv_rev]
  calc x * (b * d) * x⁻¹ * (d⁻¹ * b⁻¹) = x * b * (d * x⁻¹ * d⁻¹) * b⁻¹ := by group
    _ = x * b * x⁻¹ * b⁻¹ := by rw [h.inv_right.eq, mul_inv_cancel_right]

private theorem le_of_isPerfect_of_forall_eq_mul {P M : Subgroup G} (hP : Group.IsPerfect P)
    (h : ∀ x ∈ P, ∃ m ∈ M, ∃ z ∈ P ⊓ Subgroup.centralizer (P : Set G), x = m * z) :
    P ≤ M := by
  rw [← Subgroup.isPerfect_iff.mp hP, Subgroup.commutator_le]
  intro x hx y hy
  obtain ⟨m, hm, z, hz, rfl⟩ := h x hx
  obtain ⟨m', hm', z', hz', rfl⟩ := h y hy
  have hmP : m ∈ P := by simpa using P.mul_mem hx (P.inv_mem hz.1)
  have h1 : Commute z (m' * z') := (Subgroup.mem_centralizer_iff.mp hz.2 _ hy).symm
  have h2 : Commute z' m := (Subgroup.mem_centralizer_iff.mp hz'.2 _ hmP).symm
  rw [commutatorElement_mul_left_of_commute h1, commutatorElement_mul_right_of_commute h2,
    commutatorElement_def]
  exact M.mul_mem (M.mul_mem (M.mul_mem hm hm') (M.inv_mem hm)) (M.inv_mem hm')

private theorem le_of_isPerfect_of_le_sup_normal {P M O : Subgroup G} [O.Normal]
    (hP : Group.IsPerfect P) (hMP : M ≤ P) (hle : P ≤ M ⊔ O)
    (hPO : P ⊓ O ≤ Subgroup.centralizer (P : Set G)) : P ≤ M := by
  refine le_of_isPerfect_of_forall_eq_mul hP fun x hx => ?_
  obtain ⟨m, hm, o, ho, rfl⟩ := Subgroup.mem_sup_of_normal_right.mp (hle hx)
  have hoP : o ∈ P := by simpa using P.mul_mem (P.inv_mem (hMP hm)) hx
  exact ⟨m, hm, o, ⟨hoP, hPO ⟨hoP, ho⟩⟩, rfl⟩

private theorem le_of_isPerfect_of_le_sup_centralizer {P M Z : Subgroup G}
    (hP : Group.IsPerfect P) (hMP : M ≤ P) (hle : P ≤ M ⊔ Z)
    (hZ : Z ≤ Subgroup.centralizer (P : Set G)) : P ≤ M := by
  refine le_of_isPerfect_of_forall_eq_mul hP fun x hx => ?_
  obtain ⟨m, hm, z, hz, rfl⟩ := mem_sup_decompose_of_centralizes (hle hx)
    (hZ.trans (Subgroup.centralizer_le (show (M : Set G) ⊆ P from hMP)))
  have hzP : z ∈ P := by simpa using P.mul_mem (P.inv_mem (hMP hm)) hx
  exact ⟨m, hm, z, ⟨hzP, hZ hz⟩, rfl⟩

private theorem eq_bot_of_isPerfect_of_le_of_isNilpotent {P Q : Subgroup G} (hP : Group.IsPerfect P)
    (hQ : Group.IsNilpotent Q) (hPQ : P ≤ Q) : P = ⊥ := by
  by_contra hne
  have : Nontrivial P := (Subgroup.nontrivial_iff_ne_bot P).mpr hne
  have : Group.IsPerfect P := hP
  have : Group.IsNilpotent P := by
    have : Group.IsNilpotent (P.subgroupOf Q) := inferInstance
    exact Group.nilpotent_of_surjective (Subgroup.subgroupOfEquivOfLe hPQ).toMonoidHom
      (Subgroup.subgroupOfEquivOfLe hPQ).surjective
  exact Group.IsPerfect.not_isNilpotent P this

private theorem normal_of_isNormalIn_top {K : Subgroup G} (h : IsNormalIn K ⊤) : K.Normal :=
  ⟨fun k hk g => h.2 g trivial k hk⟩

end Perfect

theorem le_componentLayerOf_top_of_odd_index {X : Type u} [Group X] [Finite X]
    (hodd : Odd (generalizedFittingSubgroupOf (⊤ : Subgroup (X ⧸ pPrimeCore 2 X))).index)
    {P : Subgroup X} (hP : Group.IsPerfect P)
    (hPF : P ≤ Subgroup.centralizer (fittingSubgroup X : Set X)) :
    P ≤ componentLayerOf (⊤ : Subgroup X) := by
  by_cases hPbot : P = ⊥
  · rw [hPbot]
    exact bot_le
  set N : Subgroup X := Subgroup.normalClosure (P : Set X)
  have hPN : P ≤ N := Subgroup.le_normalClosure
  have hNn : N.Normal := Subgroup.normalClosure_normal
  have hNne : N ≠ ⊥ := fun h => hPbot (le_bot_iff.mp (h ▸ hPN))
  have hNperf : Group.IsPerfect N := by
    apply Subgroup.isPerfect_iff.mpr
    apply le_antisymm (Subgroup.commutator_le_left N N)
    apply Subgroup.normalClosure_le_normal
    intro x hx
    have hx' : x ∈ ⁅P, P⁆ := by
      rw [Subgroup.isPerfect_iff.mp hP]
      exact hx
    exact Subgroup.commutator_mono hPN hPN hx'
  have : (fittingSubgroup X).Normal := fittingSubgroup_normal
  have hNF : N ≤ Subgroup.centralizer (fittingSubgroup X : Set X) :=
    Subgroup.normalClosure_le_normal hPF
  set O : Subgroup X := pPrimeCore 2 X
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hOodd : Odd (Nat.card O) := Nat.coprime_two_left.mp pPrimeCore_coprime_card
  have hOsolv : Group.IsSolvable O := CFSG.FeitThompson.isSolvable_of_odd_natCard O hOodd
  have hFO : _root_.CFSG.fittingSubgroupOf O ≤ fittingSubgroup X :=
    fittingSubgroupOf_le_fittingSubgroup O inferInstance
  have hNOF : N ⊓ O ≤ fittingSubgroup X := by
    have h1 : N ⊓ O ≤ O ⊓ Subgroup.centralizer (_root_.CFSG.fittingSubgroupOf O : Set X) :=
      le_inf inf_le_right (inf_le_left.trans (hNF.trans
        (Subgroup.centralizer_le (show (_root_.CFSG.fittingSubgroupOf O : Set X) ⊆
          fittingSubgroup X from hFO))))
    exact h1.trans ((fact_1_2_centralizer_fitting_le_fitting O hOsolv).trans hFO)
  have hNOC : N ⊓ O ≤ Subgroup.centralizer (N : Set X) := by
    intro z hz
    rw [Subgroup.mem_centralizer_iff]
    intro n hn
    exact (Subgroup.mem_centralizer_iff.mp (hNF hn) z (hNOF hz)).symm
  set q : X →* X ⧸ O := QuotientGroup.mk' O with hqdef
  have hFnormal : (generalizedFittingSubgroupOf (⊤ : Subgroup (X ⧸ O))).Normal :=
    normal_of_isNormalIn_top (generalizedFittingSubgroupOf_isNormalIn ⊤)
  obtain ⟨-, hNqperf, hNqF⟩ :=
    perfect_image_le_normal_odd_index_of_solvable_kernel N hNperf hNne O hOsolv _ hFnormal hodd
  have hNqE : N.map q ≤ componentLayerOf (⊤ : Subgroup (X ⧸ O)) := by
    have hEnormal : (componentLayerOf (⊤ : Subgroup (X ⧸ O))).Normal :=
      normal_of_isNormalIn_top (componentLayerOf_isNormalIn ⊤)
    set ρ := QuotientGroup.mk' (componentLayerOf (⊤ : Subgroup (X ⧸ O))) with hρdef
    have h1 : (N.map q).map ρ ≤ (_root_.CFSG.fittingSubgroupOf (⊤ : Subgroup (X ⧸ O))).map ρ :=
      calc (N.map q).map ρ ≤ (generalizedFittingSubgroupOf (⊤ : Subgroup (X ⧸ O))).map ρ :=
            Subgroup.map_mono hNqF
        _ = (_root_.CFSG.fittingSubgroupOf (⊤ : Subgroup (X ⧸ O))).map ρ ⊔
            (componentLayerOf (⊤ : Subgroup (X ⧸ O))).map ρ := Subgroup.map_sup _ _ _
        _ = (_root_.CFSG.fittingSubgroupOf (⊤ : Subgroup (X ⧸ O))).map ρ := by
            rw [hρdef, QuotientGroup.map_mk'_self, sup_bot_eq]
    have hnil : Group.IsNilpotent
        ((_root_.CFSG.fittingSubgroupOf (⊤ : Subgroup (X ⧸ O))).map ρ) := by
      have : Group.IsNilpotent (_root_.CFSG.fittingSubgroupOf (⊤ : Subgroup (X ⧸ O))) :=
        fittingSubgroupOf_isNilpotent ⊤
      exact Group.nilpotent_of_surjective (ρ.subgroupMap _) (ρ.subgroupMap_surjective _)
    have hperf : Group.IsPerfect ((N.map q).map ρ) := by
      have : Group.IsPerfect (N.map q) := hNqperf
      exact Group.IsPerfect.map ρ
    have hker := (Subgroup.map_eq_bot_iff _).mp
      (eq_bot_of_isPerfect_of_le_of_isNilpotent hperf hnil h1)
    rwa [hρdef, QuotientGroup.ker_mk'] at hker
  have hlift : ∀ L : Subgroup (X ⧸ O), IsComponentOf L ⊤ → L ≤ N.map q →
      L ≤ (N ⊓ componentLayerOf (⊤ : Subgroup X)).map q := by
    intro L hL hLN
    set M : Subgroup X := N ⊓ L.comap q
    let f : M →* L := (q.comp M.subtype).codRestrict L (fun x => x.2.2)
    have hf : Function.Surjective f := by
      rintro ⟨l, hl⟩
      obtain ⟨n, hn, hnl⟩ := hLN hl
      exact ⟨⟨n, hn, show q n ∈ L from hnl ▸ hl⟩, Subtype.ext hnl⟩
    have hker : f.ker ≤ Subgroup.center M := by
      intro x hx
      have hxO : (x : X) ∈ O := by
        have h1 : q x = 1 := congrArg Subtype.val (MonoidHom.mem_ker.mp hx)
        exact (QuotientGroup.eq_one_iff _).mp h1
      rw [Subgroup.mem_center_iff]
      intro y
      apply Subtype.ext
      exact Subgroup.mem_centralizer_iff.mp (hNOC ⟨x.2.1, hxO⟩) y y.2.1
    have hLq : CFSG.IsQuasisimple L := ((isComponent_iff_isComponentOf_top L).mpr hL).1
    obtain ⟨-, -, hsurj⟩ := LocalCores.central_extension_derived_of_surjective f hf hker hLq.1
    have hKq := LocalCores.quasisimple_central_extension_derived_of_surjective f hf hker hLq
    set K : Subgroup X := (commutator M).map M.subtype
    have hKcomp : CFSG.IsComponent K := by
      refine ⟨LocalCores.isQuasisimple_of_mulEquiv
        (Subgroup.equivMapOfInjective _ _ M.subtype_injective) hKq, ?_⟩
      have hMsub : M.IsSubnormal :=
        hNn.isSubnormal.inf ((isSubnormal_of_isComponentOf hL).comap q)
      have hc : (commutator M).Normal := inferInstance
      exact hc.isSubnormal.trans' hMsub
    have hKE : K ≤ componentLayerOf (⊤ : Subgroup X) :=
      le_sSup ((isComponent_iff_isComponentOf_top K).mp hKcomp)
    have hKN : K ≤ N := (Subgroup.map_subtype_le _).trans inf_le_left
    intro l hl
    obtain ⟨k, hk⟩ := hsurj ⟨l, hl⟩
    have hkK : ((k : M) : X) ∈ K := ⟨k, k.2, rfl⟩
    exact ⟨k, ⟨hKN hkK, hKE hkK⟩, congrArg Subtype.val hk⟩
  have hNqle : N.map q ≤ (N ⊓ componentLayerOf (⊤ : Subgroup X)).map q := by
    have hE' : N.map q ≤ sSup {L : Subgroup (X ⧸ O) | IsComponentOf L ⊤ ∧ L ≤ N.map q} := by
      refine le_of_isPerfect_of_le_sup_centralizer hNqperf (sSup_le fun L hL => hL.2)
        (Z := sSup {L : Subgroup (X ⧸ O) | IsComponentOf L ⊤ ∧ ⁅L, N.map q⁆ = ⊥}) ?_ ?_
      · refine hNqE.trans (sSup_le fun L hL => ?_)
        rcases component_le_or_commutator_eq_bot_of_normal hL
            (hNn.map q (QuotientGroup.mk'_surjective O)) with h | h
        · exact le_sup_of_le_left (le_sSup ⟨hL, h⟩)
        · exact le_sup_of_le_right (le_sSup ⟨hL, h⟩)
      · exact sSup_le fun L hL => Subgroup.commutator_eq_bot_iff_le_centralizer.mp hL.2
    exact hE'.trans (sSup_le fun L hL => hlift L hL.1 hL.2)
  have hNle : N ≤ (N ⊓ componentLayerOf (⊤ : Subgroup X)) ⊔ O := by
    have h1 := Subgroup.map_le_iff_le_comap.mp hNqle
    rwa [Subgroup.comap_map_eq, hqdef, QuotientGroup.ker_mk'] at h1
  exact hPN.trans ((le_of_isPerfect_of_le_sup_normal hNperf inf_le_left hNle hNOC).trans
    inf_le_right)

theorem le_componentLayerOf_of_isAStar {G : Type u} [Group G] [Finite G] {B P : Subgroup G}
    (hB : IsAStar ↥B) (hPB : P ≤ B) (hP : Group.IsPerfect P)
    (hPF : P ≤ Subgroup.centralizer (_root_.CFSG.fittingSubgroupOf B : Set G)) :
    P ≤ componentLayerOf B := by
  have hP' : Group.IsPerfect (P.subgroupOf B) := by
    have : Group.IsPerfect P := hP
    exact Group.IsPerfect.ofSurjective (f := (Subgroup.subgroupOfEquivOfLe hPB).symm.toMonoidHom)
      (Subgroup.subgroupOfEquivOfLe hPB).symm.surjective
  have hP'F : P.subgroupOf B ≤ Subgroup.centralizer (fittingSubgroup B : Set B) := by
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    apply Subtype.ext
    exact Subgroup.mem_centralizer_iff.mp (hPF (Subgroup.mem_subgroupOf.mp hx)) (y : G)
      (Subgroup.mem_map.mpr ⟨y, hy, rfl⟩)
  have h := le_componentLayerOf_top_of_odd_index hB.2.1 hP' hP'F
  rw [← componentLayerOf_subgroup_top_eq B]
  intro x hx
  exact Subgroup.mem_map.mpr ⟨⟨x, hPB hx⟩, h (Subgroup.mem_subgroupOf.mpr hx), rfl⟩

end CFSG.Walter
