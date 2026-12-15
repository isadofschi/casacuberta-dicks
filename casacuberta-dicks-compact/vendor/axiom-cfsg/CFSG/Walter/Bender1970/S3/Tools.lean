/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S3/Tools.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

import CFSG.Adapters.GeneralizedFitting
import CFSG.Assembly.Defs
import CFSG.Assembly.Subnormal
public import CFSG.Foundations.FullStandardCore
import CFSG.Foundations.KCore
import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
import CFSG.LocalAnalysis.ComponentClassification.GeneralizedFitting
import CFSG.LocalAnalysis.ComponentClassification.InvolutionDiagonal
import CFSG.LocalAnalysis.ComponentClassification.OuterAutomorphisms
import CFSG.Mathlib.GroupTheory.Basic
import CFSG.Open.Defs
import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GeneralizedFittingSubgroupConjugate
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.NormalizerEqOfNontrivialNormalInCoatom
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_19
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S2.Transport
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.Setup
public import Mathlib
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.Algebra.ZMod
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
public import Mathlib.Algebra.Field.MinimalAxioms
public import Mathlib.Algebra.Field.Subfield.Basic
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Action.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Basic
public import Mathlib.Algebra.Group.Commute.Basic
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.ForwardDiff
public import Mathlib.Algebra.Group.Hom.Defs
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
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Basic
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.StablyFree.Basic
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.MvPolynomial.Funext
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
public import Mathlib.Algebra.Order.Ring.GeomSum
public import Mathlib.Algebra.Order.Ring.Nat
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Int
public import Mathlib.Algebra.Order.Star.Rat
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Degree.Defs
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.Eval.Defs
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Action.End
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Defs
public import Mathlib.Algebra.Ring.Int.Parity
public import Mathlib.Algebra.Ring.IsFormallyReal
public import Mathlib.Algebra.Ring.MinimalAxioms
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
public import Mathlib.Combinatorics.SimpleGraph.AdjMatrix
public import Mathlib.Combinatorics.SimpleGraph.Basic
public import Mathlib.Combinatorics.SimpleGraph.Clique
public import Mathlib.Combinatorics.SimpleGraph.Connectivity.Connected
public import Mathlib.Combinatorics.SimpleGraph.DegreeSum
public import Mathlib.Combinatorics.SimpleGraph.Finite
public import Mathlib.Combinatorics.SimpleGraph.LapMatrix
public import Mathlib.Combinatorics.SimpleGraph.Maps
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Combinatorics.SimpleGraph.Walk.Maps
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
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
public import Mathlib.Data.Matrix.Mul
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Factorization.PrimePow
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.GCD.Prime
public import Mathlib.Data.Nat.MaxPowDiv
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
public import Mathlib.Data.Set.Finite.Lemmas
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
public import Mathlib.FieldTheory.AlgebraicClosure
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.Fixed
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.Galois.IsGaloisGroup
public import Mathlib.FieldTheory.IntermediateField.Adjoin.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.Minpoly.Finite
public import Mathlib.FieldTheory.Normal.Basic
public import Mathlib.FieldTheory.Perfect
public import Mathlib.FieldTheory.PrimeField
public import Mathlib.FieldTheory.PrimitiveElement
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Defs
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Basic
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.CardCommute
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Jordan
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Period
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.Ring
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.GroupAction.Transitive
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Centralizer
public import Mathlib.GroupTheory.Perm.Cycle.Basic
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.List
public import Mathlib.GroupTheory.Perm.Subgroup
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.PresentedGroup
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
public import Mathlib.LinearAlgebra.Basis.Fin
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Determinant
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Finite
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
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
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Coeff
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Hermitian
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.MvPolynomial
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
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Quotient.Card
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SesquilinearForm.Basic
public import Mathlib.LinearAlgebra.SesquilinearForm.Star
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.Logic.Equiv.Fintype
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.ArithmeticFunction.Misc
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Fermat
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.AddCharacter
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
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
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Interval.Set.Nat
public import Mathlib.Order.Lattice.Nat
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.Equiv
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
public import Mathlib.RingTheory.Artinian.Module
public import Mathlib.RingTheory.Coalgebra.CoassocSimps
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
public import Mathlib.RingTheory.Ideal.NatInt
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Localization.Rat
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
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.PrincipalIdealDomain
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
public import Mathlib.RingTheory.TensorProduct.Maps
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Trace.Basic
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
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.FieldTheory.Finite.MinpolyOrbit
public import TauCeti.GroupTheory.DerivedCentralQuotient
public import TauCeti.GroupTheory.FixedPointCandidate
public import TauCeti.GroupTheory.OrderOfElement.Basic
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Assembly.LieType
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Suzuki.Candidate
public import TauCeti.GroupTheory.SpecificGroups.CFSG.TypeA.Agreement

public section

namespace CFSG.Walter

open CFSG.GorensteinWalter
open scoped commutatorElement

universe u

variable {G : Type u} [Group G] [Finite G]

theorem primesOfOrder_eq_singleton {X : Subgroup G} {p : ℕ} (hp : p.Prime) (hX : IsPGroup p X)
    (hX1 : X ≠ ⊥) : primesOfOrder X = {p} := by
  have : Fact p.Prime := ⟨hp⟩
  obtain ⟨k, hk⟩ := hX.exists_card_eq
  have hk0 : k ≠ 0 := by
    rintro rfl
    rw [pow_zero, Subgroup.card_eq_one] at hk
    exact hX1 hk
  ext q
  simp only [primesOfOrder, Set.mem_ofPred_eq, Set.mem_singleton_iff, hk,
    Nat.primeFactors_prime_pow hk0 hp, Finset.mem_singleton]

theorem exists_isPGroup_of_card_primesOfOrder_eq_one {X : Subgroup G}
    (h : Nat.card (primesOfOrder X) = 1) :
    ∃ p : ℕ, p.Prime ∧ IsPGroup p X ∧ X ≠ ⊥ ∧ primesOfOrder X = {p} := by
  obtain ⟨p, hp⟩ := Set.ncard_eq_one.mp h
  have hpmem : p ∈ primesOfOrder X := hp ▸ Set.mem_singleton p
  have hpp : p.Prime := Nat.prime_of_mem_primeFactors hpmem
  refine ⟨p, hpp, isPGroup_of_primeFactors_subset_singleton X hpp fun r hr => ?_, ?_, hp⟩
  · have : r ∈ primesOfOrder X := hr
    rw [hp] at this
    exact this
  · rintro rfl
    simp [primesOfOrder] at hpmem

theorem isPGroup_of_primesOfOrder_subset {X : Subgroup G} {p : ℕ} (hp : p.Prime)
    (h : primesOfOrder X ⊆ {p}) : IsPGroup p X :=
  isPGroup_of_primeFactors_subset_singleton X hp fun _ hr => h hr

theorem primesOfOrder_subset_of_isPGroup {X : Subgroup G} {p : ℕ} (hp : p.Prime)
    (hX : IsPGroup p X) : primesOfOrder X ⊆ {p} := by
  by_cases hX1 : X = ⊥
  · subst hX1
    intro q hq
    simp [primesOfOrder] at hq
  · rw [primesOfOrder_eq_singleton hp hX hX1]

theorem one_le_card_primesOfOrder {X : Subgroup G} (hX : X ≠ ⊥) :
    1 ≤ Nat.card (primesOfOrder X) := by
  have hfin : (primesOfOrder X).Finite := (Nat.card X).primeFactors.finite_toSet
  have := hfin.to_subtype
  obtain ⟨q, hq⟩ := primesOfOrder_nonempty_of_ne_bot X hX
  have : Nonempty (primesOfOrder X) := ⟨⟨q, hq⟩⟩
  exact Nat.card_pos

theorem card_primesOfOrder_le_one_of_isPGroup {X : Subgroup G} {p : ℕ} (hp : p.Prime)
    (hX : IsPGroup p X) : Nat.card (primesOfOrder X) ≤ 1 := by
  by_cases hX1 : X = ⊥
  · subst hX1
    have : primesOfOrder (⊥ : Subgroup G) = ∅ := by
      ext q
      simp [primesOfOrder]
    rw [this]
    simp
  · rw [primesOfOrder_eq_singleton hp hX hX1]
    simp

theorem generalizedFittingSubgroupOf_ne_bot {X : Subgroup G} (hX : X ≠ ⊥) :
    generalizedFittingSubgroupOf X ≠ ⊥ := by
  intro h
  rw [← generalizedFittingSubgroupOf_subgroup_top_eq X, Subgroup.map_eq_bot_iff_of_injective _
    X.subtype_injective] at h
  have hC := CFSG.Adapters.centralizer_generalizedFittingSubgroupOf_top_le (G := X)
  rw [h] at hC
  apply hX
  rw [eq_bot_iff]
  intro x hx
  have hmem : (⟨x, hx⟩ : X) ∈ Subgroup.centralizer ((⊥ : Subgroup X) : Set X) := by
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    rw [Subgroup.coe_bot, Set.mem_singleton_iff] at hy
    rw [hy, one_mul, mul_one]
  exact Subgroup.mem_bot.mpr (congrArg Subtype.val (Subgroup.mem_bot.mp (hC hmem)))

theorem primesOfOrder_generalizedFitting_eq_singleton {X : Subgroup G} {p : ℕ} (hp : p.Prime)
    (hX : IsPGroup p (generalizedFittingSubgroupOf X)) (hX1 : X ≠ ⊥) :
    primesOfOrder (generalizedFittingSubgroupOf X) = {p} :=
  primesOfOrder_eq_singleton hp hX (generalizedFittingSubgroupOf_ne_bot hX1)

omit [Finite G] in
theorem map_subtype_centralizer_subgroupOf {X U : Subgroup G} (hUX : U ≤ X) :
    (Subgroup.centralizer ((U.subgroupOf X : Subgroup X) : Set X)).map X.subtype =
      X ⊓ Subgroup.centralizer (U : Set G) := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    have hy' : y ∈ Subgroup.centralizer ((U.subgroupOf X : Subgroup X) : Set X) := hy
    refine ⟨y.2, ?_⟩
    show (y : G) ∈ Subgroup.centralizer (U : Set G)
    rw [Subgroup.mem_centralizer_iff] at hy' ⊢
    intro u hu
    exact congrArg Subtype.val (hy' ⟨u, hUX hu⟩ (Subgroup.mem_subgroupOf.mpr hu))
  · rintro ⟨hxX, hxC⟩
    have hxC' : x ∈ Subgroup.centralizer (U : Set G) := hxC
    refine ⟨⟨x, hxX⟩, ?_, rfl⟩
    show (⟨x, hxX⟩ : X) ∈ Subgroup.centralizer ((U.subgroupOf X : Subgroup X) : Set X)
    rw [Subgroup.mem_centralizer_iff] at hxC' ⊢
    intro u hu
    exact Subtype.ext (hxC' u (Subgroup.mem_subgroupOf.mp hu))

theorem isPGroup_generalizedFitting_inf_centralizer {X U : Subgroup G} {p : ℕ} (hp : p.Prime)
    (hX : IsPGroup p (generalizedFittingSubgroupOf X)) (hUX : U ≤ X) (hU : IsPGroup p U) :
    IsPGroup p (generalizedFittingSubgroupOf (X ⊓ Subgroup.centralizer (U : Set G))) := by
  have hX' : IsPGroup p (generalizedFittingSubgroupOf (⊤ : Subgroup X)) := by
    have e : generalizedFittingSubgroupOf (⊤ : Subgroup X) ≃* generalizedFittingSubgroupOf X :=
      ((generalizedFittingSubgroupOf (⊤ : Subgroup X)).equivMapOfInjective X.subtype
        X.subtype_injective).trans
        (MulEquiv.subgroupCongr (generalizedFittingSubgroupOf_subgroup_top_eq X))
    exact hX.of_equiv e.symm
  have hU' : IsPGroup p (U.subgroupOf X) := hU.of_equiv (Subgroup.subgroupOfEquivOfLe hUX).symm
  have h := (bender1970_1_8_centralizerNormalizer_pGroup (G := X) p hp hX' _ hU').1
  have hmap := h.map X.subtype
  rwa [generalizedFittingSubgroupOf_map_subtype', map_subtype_centralizer_subgroupOf hUX] at hmap

omit [Finite G] in
theorem commutatorElement_eq_sq_of_conj_eq_inv {t x : G} (h : t * x⁻¹ * t⁻¹ = x) :
    ⁅x, t⁆ = x ^ 2 := by
  rw [commutatorElement_def, pow_two, mul_assoc, mul_assoc, ← mul_assoc t, h]

omit [Finite G] in
theorem isMulCommutative_of_conj_eq_inv {P : Subgroup G} {t : G}
    (hinv : ∀ x ∈ P, t * x * t⁻¹ = x⁻¹) : IsMulCommutative P := by
  refine ⟨⟨fun a b => Subtype.ext ?_⟩⟩
  have h1 := hinv _ (P.mul_mem a.2 b.2)
  rw [show t * ((a : G) * b) * t⁻¹ = (t * a * t⁻¹) * (t * b * t⁻¹) by group, hinv _ a.2,
    hinv _ b.2] at h1
  have h2 : (a : G) * b = ((a : G)⁻¹ * (b : G)⁻¹)⁻¹ := by rw [h1]; group
  rw [Subgroup.coe_mul, Subgroup.coe_mul, h2]
  group

theorem odd_card_of_conj_eq_inv {P : Subgroup G} {t : G}
    (hinv : ∀ x ∈ P, t * x * t⁻¹ = x⁻¹)
    (hfix : P ⊓ Subgroup.centralizer ({t} : Set G) = ⊥) : Odd (Nat.card P) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  by_contra hodd
  rw [Nat.not_odd_iff_even] at hodd
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := P) 2 (even_iff_two_dvd.mp hodd)
  have hx2 : (x : G) * x = 1 := by
    have := pow_orderOf_eq_one (x : G)
    rw [Subgroup.orderOf_coe, hx, pow_two] at this
    exact this
  have hxinv : (x : G)⁻¹ = x := inv_eq_of_mul_eq_one_right hx2
  have hmem : (x : G) ∈ P ⊓ Subgroup.centralizer ({t} : Set G) := by
    refine ⟨x.2, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr ?_⟩
    have h := hinv _ x.2
    rw [hxinv] at h
    calc (x : G) * t = t * x * t⁻¹ * t := by rw [h]
      _ = t * x := by group
  rw [hfix, Subgroup.mem_bot] at hmem
  have hx1 : x = 1 := Subtype.ext hmem
  rw [hx1, orderOf_one] at hx
  exact absurd hx (by norm_num)

omit [Finite G] in
theorem commutator_zpowers_eq_self_of_conj_eq_inv {P : Subgroup G} {t : G}
    (htP : t ∈ Subgroup.normalizer (P : Set G)) (hinv : ∀ x ∈ P, t * x * t⁻¹ = x⁻¹)
    (hodd : Odd (Nat.card P)) : ⁅P, Subgroup.zpowers t⁆ = P := by
  refine le_antisymm (commutator_zpowers_le_of_mem_normalizer htP) fun x hx => ?_
  have hxo : Odd (orderOf x) := by
    have h := Subgroup.orderOf_dvd_natCard P hx
    exact Odd.of_dvd_nat hodd h
  set y := x ^ ((orderOf x + 1) / 2)
  have hy : y ∈ P := P.pow_mem hx _
  have hy2 : y ^ 2 = x := by
    rw [← pow_mul, Nat.div_mul_cancel (even_iff_two_dvd.mp hxo.add_one), pow_succ,
      pow_orderOf_eq_one, one_mul]
  have hty : t * y⁻¹ * t⁻¹ = y := by rw [hinv _ (P.inv_mem hy), inv_inv]
  rw [← hy2, ← commutatorElement_eq_sq_of_conj_eq_inv hty]
  exact Subgroup.commutator_mem_commutator hy (Subgroup.mem_zpowers t)

theorem generalizedFitting_le_centralizer_qCoreOf {A : Subgroup G} {p : ℕ} (hp : p.Prime)
    (hab : IsMulCommutative (qCoreOf A p)) :
    generalizedFittingSubgroupOf A ≤ Subgroup.centralizer (qCoreOf A p : Set G) := by
  refine sup_le ?_ ?_
  · rw [fittingSubgroupOf_eq_iSup_qCoreOf A]
    refine iSup_le fun q => ?_
    have hq : q.1.1.Prime := Nat.prime_of_mem_primeFactors q.1.2
    by_cases hqp : q.1.1 = p
    · rw [hqp]
      intro x hx
      rw [Subgroup.mem_centralizer_iff]
      intro y hy
      exact congrArg Subtype.val (hab.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
    · exact qCoreOf_centralizer_of_ne A hp hq (Ne.symm hqp) |>.trans le_rfl
  · exact (componentLayerOf_le_centralizer_fitting A).trans
      (Subgroup.centralizer_le (qCoreOf_le_fittingSubgroupOf A p hp))

theorem qCoreOf_props_of_fixedPointFree {A : Subgroup G} {t : G} (htA : t ∈ A)
    (ht : orderOf t = 2) {p : ℕ} (hp : p.Prime)
    (hfix : qCoreOf A p ⊓ Subgroup.centralizer ({t} : Set G) = ⊥) :
    (∀ x ∈ qCoreOf A p, t * x * t⁻¹ = x⁻¹) ∧ IsMulCommutative (qCoreOf A p) ∧
      Odd (Nat.card (qCoreOf A p)) ∧
      ⁅qCoreOf A p, Subgroup.zpowers t⁆ = qCoreOf A p ∧
      generalizedFittingSubgroupOf A ≤ Subgroup.centralizer (qCoreOf A p : Set G) := by
  have ht2 : t * t = 1 := by rw [← pow_two, ← ht, pow_orderOf_eq_one]
  have htN : t ∈ Subgroup.normalizer (qCoreOf A p : Set G) :=
    le_normalizer_of_isNormalIn (qCoreOf_normal_in A p) htA
  have hinv : ∀ x ∈ qCoreOf A p, t * x * t⁻¹ = x⁻¹ := fun x hx =>
    conj_eq_inv_of_inf_centralizer_eq_bot ht2 htN hfix hx
  have hab := isMulCommutative_of_conj_eq_inv hinv
  have hodd := odd_card_of_conj_eq_inv hinv hfix
  exact ⟨hinv, hab, hodd, commutator_zpowers_eq_self_of_conj_eq_inv htN hinv hodd,
    generalizedFitting_le_centralizer_qCoreOf hp hab⟩

theorem eq_of_isPGroup_of_isPGroup {X : Subgroup G} {p r : ℕ} (hp : p.Prime) (hr : r.Prime)
    (hXp : IsPGroup p X) (hXr : IsPGroup r X) (hX : X ≠ ⊥) : p = r := by
  have h1 := primesOfOrder_eq_singleton hp hXp hX
  rw [primesOfOrder_eq_singleton hr hXr hX] at h1
  exact (Set.singleton_eq_singleton_iff.mp h1).symm

omit [Finite G] in
theorem isNormalIn_centralizer {K A : Subgroup G} (hK : IsNormalIn K A)
    (hCA : Subgroup.centralizer (K : Set G) ≤ A) :
    IsNormalIn (Subgroup.centralizer (K : Set G)) A := by
  refine ⟨hCA, fun a ha c hc => ?_⟩
  rw [Subgroup.mem_centralizer_iff] at hc ⊢
  intro k hk
  have hk' : a⁻¹ * k * a ∈ K := by
    have := hK.2 a⁻¹ (A.inv_mem ha) k hk
    simpa using this
  have := hc _ hk'
  calc k * (a * c * a⁻¹) = a * ((a⁻¹ * k * a) * c) * a⁻¹ := by group
    _ = a * (c * (a⁻¹ * k * a)) * a⁻¹ := by rw [this]
    _ = a * c * a⁻¹ * k := by group

theorem generalizedFittingSubgroupOf_le_of_isNormalIn {N A : Subgroup G} (hN : IsNormalIn N A) :
    generalizedFittingSubgroupOf N ≤ generalizedFittingSubgroupOf A :=
  generalizedFittingSubgroupOf_le_of_isSubnormal hN.1 (isSubnormal_subgroupOf_of_isNormalIn hN)

theorem BenderCounterexample.normalizer_ne_top {G : Type} [Group G] [Finite G]
    (hG : BenderCounterexample G) {V : Subgroup G} (hV1 : V ≠ ⊥) (hVtop : V ≠ ⊤) :
    Subgroup.normalizer (V : Set G) ≠ ⊤ := by
  have := hG.isSimpleGroup
  intro h
  have hn : V.Normal := Subgroup.normalizer_eq_top_iff.mp h
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal V with h' | h'
  · exact hV1 h'
  · exact hVtop h'

theorem BenderCounterexample.exists_isCoatom_normalizer_le {G : Type} [Group G] [Finite G]
    (hG : BenderCounterexample G) {H V : Subgroup G} (hH : IsCoatom H) (hVH : V ≤ H)
    (hV1 : V ≠ ⊥) : ∃ B : Subgroup G, IsCoatom B ∧ Subgroup.normalizer (V : Set G) ≤ B := by
  rcases eq_top_or_exists_le_coatom (Subgroup.normalizer (V : Set G)) with h | ⟨B, hB, hNB⟩
  · exact absurd h (hG.normalizer_ne_top hV1 fun h' => hH.1 (top_le_iff.mp (h' ▸ hVH)))
  · exact ⟨B, hB, hNB⟩

theorem BenderCounterexample.normalizer_eq_of_isNormalIn {G : Type} [Group G] [Finite G]
    (hG : BenderCounterexample G) {H K : Subgroup G} (hH : IsCoatom H) (hK : IsNormalIn K H)
    (hK1 : K ≠ ⊥) : Subgroup.normalizer (K : Set G) = H :=
  normalizer_eq_of_nontrivial_normal_in_coatom hG.isSimpleGroup hH hK.1 hK1
    ((Subgroup.normal_subgroupOf_iff_le_normalizer hK.1).mpr (le_normalizer_of_isNormalIn hK))

theorem qCoreOf_isNormalIn_generalizedFitting (A : Subgroup G) {p : ℕ} (hp : p.Prime) :
    IsNormalIn (qCoreOf A p) (generalizedFittingSubgroupOf A) :=
  ⟨(qCoreOf_le_fittingSubgroupOf A p hp).trans le_sup_left, fun h hh k hk =>
    (qCoreOf_normal_in A p).2 h (generalizedFittingSubgroupOf_le A hh) k hk⟩

theorem BenderCounterexample.qCoreOf_mem_benderABar {G : Type} [Group G] [Finite G]
    (hG : BenderCounterexample G) {H : Subgroup G} (hH : IsCoatom H) {t : G} (htH : t ∈ H)
    (ht : orderOf t = 2) {p : ℕ} (hp : p.Prime) (hne : qCoreOf H p ≠ ⊥)
    (hfix : qCoreOf H p ⊓ Subgroup.centralizer ({t} : Set G) = ⊥) :
    qCoreOf H p ∈ benderABar H := by
  have hN := hG.normalizer_eq_of_isNormalIn hH (qCoreOf_normal_in H p) hne
  have hnF := qCoreOf_isNormalIn_generalizedFitting H hp
  refine ⟨hnF.1, isSubnormal_subgroupOf_of_isNormalIn hnF, fun _ => hN.le, fun hπ => ?_⟩
  obtain ⟨r, hr, hFr, hF1, hπr⟩ := exists_isPGroup_of_card_primesOfOrder_eq_one hπ
  obtain ⟨-, hab, -, -, -⟩ := qCoreOf_props_of_fixedPointFree htH ht hp hfix
  have hpr : p = r := eq_of_isPGroup_of_isPGroup hp hr (qCoreOf_isPGroup H p)
    (hFr.to_le hnF.1) hne
  have hCH : Subgroup.centralizer (qCoreOf H p : Set G) ≤ H :=
    (Subgroup.centralizer_le_normalizer _).trans hN.le
  have hCn := isNormalIn_centralizer (qCoreOf_normal_in H p) hCH
  have hFC : IsPGroup r (generalizedFittingSubgroupOf (Subgroup.centralizer
      (qCoreOf H p : Set G))) :=
    hFr.to_le (generalizedFittingSubgroupOf_le_of_isNormalIn hCn)
  have hC1 : Subgroup.centralizer (qCoreOf H p : Set G) ≠ ⊥ := by
    intro h
    apply hne
    rw [eq_bot_iff, ← h]
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact congrArg Subtype.val (hab.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
  rw [hπr]
  exact primesOfOrder_generalizedFitting_eq_singleton hr hFC hC1

theorem primesOfOrder_map_conj (X : Subgroup G) (g : G) :
    primesOfOrder (X.map (MulAut.conj g).toMonoidHom) = primesOfOrder X := by
  ext q
  show q ∈ (Nat.card _).primeFactors ↔ q ∈ (Nat.card _).primeFactors
  rw [Subgroup.card_map_of_injective (f := (MulAut.conj g).toMonoidHom) (MulAut.conj g).injective]

omit [Finite G] in
theorem isSubnormal_map_conj {U F : Subgroup G} (g : G) (hU : (U.subgroupOf F).IsSubnormal) :
    ((U.map (MulAut.conj g).toMonoidHom).subgroupOf
      (F.map (MulAut.conj g).toMonoidHom)).IsSubnormal := by
  have hmem : ∀ y ∈ F.map (MulAut.conj g).toMonoidHom, g⁻¹ * y * g ∈ F := by
    rintro _ ⟨x, hx, rfl⟩
    simpa [mul_assoc] using hx
  let ψ : (F.map (MulAut.conj g).toMonoidHom) →* F :=
    { toFun := fun y => ⟨g⁻¹ * y * g, hmem y y.2⟩
      map_one' := Subtype.ext (by simp)
      map_mul' := fun a b => Subtype.ext (by simp only [Subgroup.coe_mul]; group) }
  convert hU.comap ψ using 1
  ext y
  rw [Subgroup.mem_subgroupOf, Subgroup.mem_comap, Subgroup.mem_subgroupOf]
  constructor
  · rintro ⟨x, hx, hxy⟩
    rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply] at hxy
    show g⁻¹ * (y : G) * g ∈ U
    rw [← hxy]
    simpa [mul_assoc] using hx
  · intro h
    refine ⟨g⁻¹ * y * g, h, ?_⟩
    rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
    group

theorem map_conj_mem_benderABar {G : Type} [Group G] [Finite G] {H U : Subgroup G} (g : G)
    (hU : U ∈ benderABar H) :
    U.map (MulAut.conj g).toMonoidHom ∈ benderABar (H.map (MulAut.conj g).toMonoidHom) := by
  have hF : generalizedFittingSubgroupOf (H.map (MulAut.conj g).toMonoidHom) =
      (generalizedFittingSubgroupOf H).map (MulAut.conj g).toMonoidHom :=
    generalizedFittingSubgroupOf_conjugateSubgroup H g
  have hπ : primesOfOrder (generalizedFittingSubgroupOf (H.map (MulAut.conj g).toMonoidHom)) =
      primesOfOrder (generalizedFittingSubgroupOf H) := by
    rw [hF, primesOfOrder_map_conj]
  refine ⟨?_, ?_, fun h2 => ?_, fun h1 => ?_⟩
  · rw [hF]
    exact Subgroup.map_mono hU.1
  · rw [hF]
    exact isSubnormal_map_conj g hU.2.1
  · rw [hπ] at h2
    rw [← Subgroup.map_equiv_normalizer_eq]
    exact Subgroup.map_mono (hU.2.2.1 h2)
  · rw [hπ] at h1 ⊢
    have hC : Subgroup.centralizer ((U.map (MulAut.conj g).toMonoidHom : Subgroup G) : Set G) =
        (Subgroup.centralizer (U : Set G)).map (MulAut.conj g).toMonoidHom := by
      rw [map_centralizer_mulEquiv, Subgroup.coe_map]
      rfl
    rw [hC, ← hU.2.2.2 h1]
    have h := generalizedFittingSubgroupOf_conjugateSubgroup
      (Subgroup.centralizer (U : Set G)) g
    change primesOfOrder (generalizedFittingSubgroupOf
      (conjugateSubgroup (Subgroup.centralizer (U : Set G)) g)) = _
    rw [h, primesOfOrder_map_conj]

end CFSG.Walter
