/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S3/TransitivitySetup.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.Open.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.CentralizerLemmas
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.theorem_7_4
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17ii
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.QCoreConjugate
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import CFSG.Walter.Bender1970.S2.Layer
public import CFSG.Walter.Bender1970.S2.OddFitting
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S2.Subnormal
public import CFSG.Walter.Bender1970.S3.ABar
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.Coprime
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.HyperplaneCentralizer
public import CFSG.Walter.Bender1970.S3.OStar
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.Setup
public import CFSG.Walter.Bender1970.S3.Tools
public import CFSG.Walter.Bender1970.S3.TransitivityTools
public import Certificates.Data.A5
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

structure Bender37 (G : Type) [Group G] [Finite G] where
  hG : BenderCounterexample G
  t : G
  ht : orderOf t = 2
  H : Subgroup G
  hH : IsCoatom H
  hCH : Subgroup.centralizer ({t} : Set G) ≤ H
  p : ℕ
  hp : p.Prime
  hp2 : p ≠ 2
  V : Subgroup G
  hVP : V ≤ qCoreOf H p
  hVcomm : IsMulCommutative V
  hVexp : ∀ x ∈ V, x ^ p = 1
  hV3 : p ^ 3 ≤ Nat.card V
  htV : V ≤ Subgroup.centralizer ({t} : Set G)
  htF : generalizedFittingSubgroupOf H ≤ Subgroup.centralizer ({t} : Set G)
  hCV : Subgroup.centralizer (V : Set G) ≤ H

namespace Bender37

variable {G : Type} [Group G] [Finite G] (S : Bender37 G)

@[expose] def primes : Set ℕ := primesOfOrder (CFSG.fittingSubgroupOf S.H)

@[expose] def W : Subgroup G :=
  generalizedFittingSubgroupOf S.H ⊓ Subgroup.centralizer (S.V : Set G)

@[expose] def pieces (X : Subgroup G) : Set (Subgroup G) :=
  {P | (∃ q : ℕ, q.Prime ∧ q ∉ S.primes ∧ P = qCoreOf X q) ∨ (IsComponentOf P X ∧ ¬ P ≤ S.H)}

@[expose] def Q (X : Subgroup G) : Subgroup G := sSup (S.pieces X)

@[expose] def U : Set (Subgroup G) :=
  {K | K ≠ ⊤ ∧ S.W ≤ Subgroup.normalizer (K : Set G) ∧ ⁅K, Subgroup.zpowers S.t⁆ = K}

@[expose] def orbit (L : Subgroup G) : Subgroup G :=
  sSup {L' | ∃ w ∈ S.W, L' = L.map (MulAut.conj w).toMonoidHom}

theorem t_mul_t : S.t * S.t = 1 := by rw [← pow_two, ← S.ht, pow_orderOf_eq_one]

theorem t_mem_centralizer : S.t ∈ Subgroup.centralizer ({S.t} : Set G) :=
  CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl

theorem t_mem_H : S.t ∈ S.H := S.hCH S.t_mem_centralizer

theorem t_mem_centralizer_F :
    S.t ∈ Subgroup.centralizer (generalizedFittingSubgroupOf S.H : Set G) := by
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (S.htF hx)

theorem t_mem_F : S.t ∈ generalizedFittingSubgroupOf S.H :=
  Bender35.inf_centralizer_le_generalizedFitting S.H ⟨S.t_mem_H, S.t_mem_centralizer_F⟩

theorem t_mem_fitting : S.t ∈ CFSG.fittingSubgroupOf S.H := by
  refine generalizedFittingSubgroupOf_inf_centralizer_le S.H ⟨S.t_mem_F, ?_⟩
  exact Subgroup.centralizer_le (le_sup_right : componentLayerOf S.H ≤ _) S.t_mem_centralizer_F

theorem V_isPGroup : IsPGroup S.p S.V := (qCoreOf_isPGroup S.H S.p).to_le S.hVP

theorem p_dvd_card_V : S.p ∣ Nat.card S.V := by
  have : Fact S.p.Prime := ⟨S.hp⟩
  obtain ⟨k, hk⟩ := S.V_isPGroup.exists_card_eq
  have h3 := S.hV3
  rw [hk] at h3 ⊢
  have hk1 : 1 ≤ k := by
    by_contra h
    push Not at h
    have : k = 0 := by omega
    rw [this, pow_zero] at h3
    have := Nat.pow_le_pow_right S.hp.pos (show 1 ≤ 3 by norm_num)
    have := S.hp.one_lt
    nlinarith
  exact dvd_pow_self S.p (by omega)

theorem V_ne_bot : S.V ≠ ⊥ := by
  intro h
  have h1 := S.p_dvd_card_V
  rw [h, Subgroup.card_bot] at h1
  exact S.hp.one_lt.ne' (Nat.dvd_one.mp h1)

theorem odd_card_V : Odd (Nat.card S.V) := by
  have : Fact S.p.Prime := ⟨S.hp⟩
  obtain ⟨k, hk⟩ := S.V_isPGroup.exists_card_eq
  rw [hk]
  exact (S.hp.odd_of_ne_two S.hp2).pow

theorem V_le_fitting : S.V ≤ CFSG.fittingSubgroupOf S.H :=
  S.hVP.trans (qCoreOf_le_fittingSubgroupOf S.H S.p S.hp)

theorem V_le_F : S.V ≤ generalizedFittingSubgroupOf S.H := S.V_le_fitting.trans le_sup_left

theorem V_le_W : S.V ≤ S.W := by
  refine le_inf S.V_le_F fun x hx => ?_
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  exact congrArg Subtype.val (S.hVcomm.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)

theorem W_le_F : S.W ≤ generalizedFittingSubgroupOf S.H := inf_le_left

theorem W_le_H : S.W ≤ S.H := S.W_le_F.trans (generalizedFittingSubgroupOf_isNormalIn S.H).1

theorem W_le_centralizer_V : S.W ≤ Subgroup.centralizer (S.V : Set G) := inf_le_right

theorem W_le_centralizer_t : S.W ≤ Subgroup.centralizer ({S.t} : Set G) := S.W_le_F.trans S.htF

theorem t_mem_W : S.t ∈ S.W := by
  refine ⟨S.t_mem_F, ?_⟩
  show S.t ∈ Subgroup.centralizer (S.V : Set G)
  rw [Subgroup.mem_centralizer_iff]
  intro v hv
  exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (S.htV hv)

theorem W_isSubnormal : (S.W.subgroupOf (generalizedFittingSubgroupOf S.H)).IsSubnormal := by
  refine isSubnormal_of_componentLayerOf_le (le_inf le_sup_right ?_) S.W_le_F
  exact (componentLayerOf_le_centralizer_fitting S.H).trans (Subgroup.centralizer_le S.V_le_fitting)

theorem inf_centralizer_W_le :
    generalizedFittingSubgroupOf S.H ⊓ Subgroup.centralizer (S.W : Set G) ≤ S.W :=
  fun _ hx => ⟨hx.1, Subgroup.centralizer_le S.V_le_W hx.2⟩

theorem W_isSubnormal_H : (S.W.subgroupOf S.H).IsSubnormal :=
  isSubnormal_subgroupOf_trans S.W_le_F S.W_isSubnormal
    (isSubnormal_subgroupOf_of_isNormalIn (generalizedFittingSubgroupOf_isNormalIn S.H))

theorem commutatorElement_mem_center {h : G} (hh : h ∈ S.H) :
    ⁅h, S.t⁆ ∈ generalizedFittingSubgroupOf S.H ⊓
      Subgroup.centralizer (generalizedFittingSubgroupOf S.H : Set G) := by
  set F := generalizedFittingSubgroupOf S.H
  have hFn := generalizedFittingSubgroupOf_isNormalIn S.H
  have hZ : S.t ∈ F ⊓ Subgroup.centralizer (F : Set G) := ⟨S.t_mem_F, S.t_mem_centralizer_F⟩
  have hN : h ∈ Subgroup.normalizer ((F ⊓ Subgroup.centralizer (F : Set G) : Subgroup G) :
      Set G) :=
    mem_normalizer_inf (le_normalizer_of_isNormalIn hFn hh)
      (Bender35.mem_normalizer_centralizer (le_normalizer_of_isNormalIn hFn hh))
  rw [commutatorElement_def]
  exact Subgroup.mul_mem _ ((Subgroup.mem_normalizer_iff.mp hN _).mp hZ) (Subgroup.inv_mem _ hZ)

theorem eq_bot_of_le_commutator {K : Subgroup G} (hKH : K ≤ S.H)
    (hK : K ≤ ⁅K, Subgroup.zpowers S.t⁆) : K = ⊥ := by
  set F := generalizedFittingSubgroupOf S.H
  have h1 : ⁅K, Subgroup.zpowers S.t⁆ ≤ F ⊓ Subgroup.centralizer (F : Set G) :=
    commutator_zpowers_le_of_forall S.ht fun k hk => S.commutatorElement_mem_center (hKH hk)
  have h2 : ⁅K, Subgroup.zpowers S.t⁆ = ⊥ := by
    rw [Subgroup.commutator_comm, commutator_zpowers_eq_bot_iff]
    intro k hk
    have hk' := h1 (hK hk)
    exact ((Subgroup.mem_centralizer_iff.mp hk'.2) S.t S.t_mem_F).symm
  exact le_bot_iff.mp (h2 ▸ hK)

theorem two_mem_primes : 2 ∈ S.primes := by
  show 2 ∈ (Nat.card (CFSG.fittingSubgroupOf S.H)).primeFactors
  rw [Nat.mem_primeFactors]
  refine ⟨Nat.prime_two, ?_, Nat.card_pos.ne'⟩
  have h := Subgroup.orderOf_dvd_natCard _ S.t_mem_fitting
  rwa [S.ht] at h

theorem p_mem_primes : S.p ∈ S.primes := by
  show S.p ∈ (Nat.card (CFSG.fittingSubgroupOf S.H)).primeFactors
  rw [Nat.mem_primeFactors]
  exact ⟨S.hp, S.p_dvd_card_V.trans (Subgroup.card_dvd_of_le S.V_le_fitting), Nat.card_pos.ne'⟩

theorem two_le_card_primes_F :
    2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf S.H)) := by
  have h2 : 2 ∈ primesOfOrder (generalizedFittingSubgroupOf S.H) := by
    show 2 ∈ (Nat.card (generalizedFittingSubgroupOf S.H)).primeFactors
    rw [Nat.mem_primeFactors]
    refine ⟨Nat.prime_two, ?_, Nat.card_pos.ne'⟩
    have h := Subgroup.orderOf_dvd_natCard _ S.t_mem_F
    rwa [S.ht] at h
  have hp : S.p ∈ primesOfOrder (generalizedFittingSubgroupOf S.H) := by
    show S.p ∈ (Nat.card (generalizedFittingSubgroupOf S.H)).primeFactors
    rw [Nat.mem_primeFactors]
    exact ⟨S.hp, S.p_dvd_card_V.trans (Subgroup.card_dvd_of_le S.V_le_F), Nat.card_pos.ne'⟩
  have hfin : (primesOfOrder (generalizedFittingSubgroupOf S.H)).Finite :=
    (Nat.card (generalizedFittingSubgroupOf S.H)).primeFactors.finite_toSet
  rw [Nat.card_coe_set_eq, ← Set.ncard_pair (Ne.symm S.hp2)]
  exact Set.ncard_le_ncard (Set.insert_subset_iff.mpr ⟨h2, Set.singleton_subset_iff.mpr hp⟩) hfin

theorem V_le_oddCoreOf {X : Subgroup G} (hWX : S.W ≤ X) :
    S.V ≤ oddCoreOf (CFSG.fittingSubgroupOf (X ⊓ Subgroup.centralizer ({S.t} : Set G))) := by
  have hVO : S.V ≤ oddCoreOf (CFSG.fittingSubgroupOf S.H) :=
    le_oddCoreOf_of_odd (CFSG.fittingSubgroupOf_isNilpotent S.H) S.V_le_fitting S.odd_card_V
  exact (le_inf hVO (le_inf (S.V_le_W.trans hWX) S.htV)).trans
    (oddCoreOf_fitting_inf_le (inf_le_right.trans S.hCH))

omit [Finite G] in
theorem map_conj_eq_of_mem_normalizer {A : Subgroup G} {g : G}
    (hg : g ∈ Subgroup.normalizer (A : Set G)) : A.map (MulAut.conj g).toMonoidHom = A := by
  ext x
  constructor
  · rintro ⟨y, hy, rfl⟩
    exact (Subgroup.mem_normalizer_iff.mp hg y).mp hy
  · intro hx
    refine ⟨g⁻¹ * x * g, ?_, by rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]; group⟩
    have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) x).mp hx
    simpa using this

omit [Finite G] in
theorem map_conj_map_conj (g h : G) (A : Subgroup G) :
    (A.map (MulAut.conj h).toMonoidHom).map (MulAut.conj g).toMonoidHom =
      A.map (MulAut.conj (g * h)).toMonoidHom := by
  rw [Subgroup.map_map]
  congr 1
  ext x
  simp [mul_assoc]

omit [Finite G] in
theorem map_conj_one (A : Subgroup G) : A.map (MulAut.conj (1 : G)).toMonoidHom = A := by
  ext x
  simp

theorem map_conj_le_H_iff {A : Subgroup G} {h : G} (hh : h ∈ S.H) :
    A.map (MulAut.conj h).toMonoidHom ≤ S.H ↔ A ≤ S.H := by
  conv_lhs => rw [← map_conj_eq_self_of_mem hh]
  exact map_conj_le_map_conj_iff h

variable {X : Subgroup G}

theorem t_mem (hWX : S.W ≤ X) : S.t ∈ X := hWX S.t_mem_W

theorem qCoreOf_inf_H (hWX : S.W ≤ X) {q : ℕ} (hq : q.Prime) (hqπ : q ∉ S.primes) :
    qCoreOf X q ⊓ S.H = ⊥ :=
  bender1970_1_7_i_oddCoreDisjoint S.hG.isSimpleGroup S.H S.hH S.W S.W_le_F S.W_isSubnormal
    S.inf_centralizer_W_le hWX q hq hqπ

theorem qCoreOf_props (hWX : S.W ≤ X) {q : ℕ} (hq : q.Prime) (hqπ : q ∉ S.primes) :
    (∀ x ∈ qCoreOf X q, S.t * x * S.t⁻¹ = x⁻¹) ∧ IsMulCommutative (qCoreOf X q) ∧
      Odd (Nat.card (qCoreOf X q)) ∧
      ⁅qCoreOf X q, Subgroup.zpowers S.t⁆ = qCoreOf X q ∧
      generalizedFittingSubgroupOf X ≤ Subgroup.centralizer (qCoreOf X q : Set G) := by
  refine qCoreOf_props_of_fixedPointFree (S.t_mem hWX) S.ht hq ?_
  exact le_bot_iff.mp ((inf_le_inf_left _ S.hCH).trans (S.qCoreOf_inf_H hWX hq hqπ).le)

theorem ne_p_of_not_mem_primes {q : ℕ} (hqπ : q ∉ S.primes) : q ≠ S.p :=
  fun h => hqπ (h ▸ S.p_mem_primes)

theorem qCoreOf_le_centralizer (hWX : S.W ≤ X) {q : ℕ} (hq : q.Prime) (hqπ : q ∈ S.primes) :
    qCoreOf X q ≤ Subgroup.centralizer ({S.t} : Set G) := by
  by_cases hq2 : q = 2
  · subst hq2
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    have htN : S.t ∈ Subgroup.normalizer (qCoreOf X 2 : Set G) :=
      le_normalizer_of_isNormalIn (qCoreOf_normal_in X 2) (S.t_mem hWX)
    have htp : IsPGroup 2 (Subgroup.zpowers S.t) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, S.ht, pow_one])
    have hP : IsPGroup 2 (Subgroup.zpowers S.t ⊔ qCoreOf X 2 : Subgroup G) :=
      htp.to_sup_of_normal_right' (qCoreOf_isPGroup X 2) (Subgroup.zpowers_le.mpr htN)
    obtain ⟨T, hT⟩ := hP.exists_le_sylow
    have hTab := S.hG.hasAbelianSylowTwo T
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact congrArg Subtype.val (hTab.is_comm.comm
      ⟨x, hT ((le_sup_right : qCoreOf X 2 ≤ Subgroup.zpowers S.t ⊔ qCoreOf X 2) hx)⟩
      ⟨S.t, hT ((le_sup_left : Subgroup.zpowers S.t ≤ Subgroup.zpowers S.t ⊔ qCoreOf X 2)
        (Subgroup.mem_zpowers S.t))⟩)
  · have h17 := bender1970_1_7_ii_commutator_pResidual S.hG.isSimpleGroup S.H S.hH S.W
      S.W_le_F S.W_isSubnormal S.inf_centralizer_W_le hWX q hq hqπ
    have htR : S.t ∈ pResidualOf (generalizedFittingSubgroupOf S.H) q :=
      mem_pResidualOf_of_order_coprime _ q hq S.t_mem_F (by
        rw [S.ht]; exact (Nat.coprime_primes hq Nat.prime_two).mpr hq2)
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have h := Subgroup.commutator_eq_bot_iff_le_centralizer.mp h17 hx
    exact ((Subgroup.mem_centralizer_iff.mp h) S.t htR).symm

omit [Finite G] in
theorem ne_bot_of_isComponentOf {L A : Subgroup G} (hL : IsComponentOf L A) : L ≠ ⊥ := by
  have : Nontrivial L := hL.2.2.1
  exact (Subgroup.nontrivial_iff_ne_bot L).mp this

theorem t_mem_normalizer_component (hWX : S.W ≤ X) (hX : X ≠ ⊤) {L : Subgroup G}
    (hL : IsComponentOf L X) : S.t ∈ Subgroup.normalizer (L : Set G) :=
  mem_normalizer_of_isComponentOf_of_orderOf (S.hG.isAStar X hX) hL (S.t_mem hWX) S.ht

theorem commutator_component_eq_bot (hWX : S.W ≤ X) (hX : X ≠ ⊤) {L : Subgroup G}
    (hL : IsComponentOf L X) (hLH : L ≤ S.H) : ⁅L, Subgroup.zpowers S.t⁆ = ⊥ := by
  rcases commutator_eq_bot_or_le_of_isComponentOf hL
      (Subgroup.zpowers_le.mpr (S.t_mem_normalizer_component hWX hX hL)) with h | h
  · exact h
  · exact absurd (S.eq_bot_of_le_commutator hLH h) (ne_bot_of_isComponentOf hL)

theorem le_commutator_component (hWX : S.W ≤ X) (hX : X ≠ ⊤) {L : Subgroup G}
    (hL : IsComponentOf L X) (hLH : ¬ L ≤ S.H) : L ≤ ⁅L, Subgroup.zpowers S.t⁆ := by
  rcases commutator_eq_bot_or_le_of_isComponentOf hL
      (Subgroup.zpowers_le.mpr (S.t_mem_normalizer_component hWX hX hL)) with h | h
  · exfalso
    apply hLH
    rw [Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq'] at h
    exact h.trans S.hCH
  · exact h

theorem le_of_mem_pieces {P : Subgroup G} (hP : P ∈ S.pieces X) : P ≤ X := by
  rcases hP with ⟨q, -, -, rfl⟩ | ⟨hL, -⟩
  · exact Subgroup.map_subtype_le _
  · exact hL.1

theorem Q_le : S.Q X ≤ X := sSup_le fun _ hP => S.le_of_mem_pieces hP

theorem le_Q_of_mem_pieces {P : Subgroup G} (hP : P ∈ S.pieces X) : P ≤ S.Q X := le_sSup hP

theorem le_commutator_of_mem_pieces (hWX : S.W ≤ X) (hX : X ≠ ⊤) {P : Subgroup G}
    (hP : P ∈ S.pieces X) : P ≤ ⁅P, Subgroup.zpowers S.t⁆ := by
  rcases hP with ⟨q, hq, hqπ, rfl⟩ | ⟨hL, hLH⟩
  · exact (S.qCoreOf_props hWX hq hqπ).2.2.2.1.ge
  · exact S.le_commutator_component hWX hX hL hLH

theorem map_conj_mem_pieces {P : Subgroup G} (hP : P ∈ S.pieces X) {g : G} (hgX : g ∈ X)
    (hgH : g ∈ S.H) : P.map (MulAut.conj g).toMonoidHom ∈ S.pieces X := by
  rcases hP with ⟨q, hq, hqπ, rfl⟩ | ⟨hL, hLH⟩
  · exact Or.inl ⟨q, hq, hqπ, map_conj_eq_of_mem_normalizer
      (le_normalizer_of_isNormalIn (qCoreOf_normal_in X q) hgX)⟩
  · exact Or.inr ⟨fstar_isComponentOf_conjugateSubgroup_of_mem hL g hgX,
      fun h => hLH ((S.map_conj_le_H_iff hgH).mp h)⟩

theorem W_le_normalizer_Q (hWX : S.W ≤ X) : S.W ≤ Subgroup.normalizer (S.Q X : Set G) :=
  fun _ hw => mem_normalizer_sSup_of_map_mem
    (fun _ hP => S.map_conj_mem_pieces hP (hWX hw) (S.W_le_H hw))
    (fun _ hP => S.map_conj_mem_pieces hP (X.inv_mem (hWX hw)) (S.H.inv_mem (S.W_le_H hw)))

theorem Q_mem_U (hWX : S.W ≤ X) (hX : X ≠ ⊤) : S.Q X ∈ S.U := by
  refine ⟨fun h => hX (eq_top_iff.mpr (h ▸ S.Q_le)), S.W_le_normalizer_Q hWX, le_antisymm
    (commutator_zpowers_le_of_mem_normalizer (S.W_le_normalizer_Q hWX S.t_mem_W)) ?_⟩
  refine sSup_le fun P hP => (S.le_commutator_of_mem_pieces hWX hX hP).trans ?_
  exact Subgroup.commutator_mono (le_sSup hP) le_rfl

theorem Q_le_generalizedFitting : S.Q X ≤ generalizedFittingSubgroupOf X := by
  refine sSup_le fun P hP => ?_
  rcases hP with ⟨q, hq, -, rfl⟩ | ⟨hL, -⟩
  · exact (qCoreOf_le_fittingSubgroupOf X q hq).trans le_sup_left
  · exact (le_sSup (s := {E : Subgroup G | IsComponentOf E X}) hL).trans le_sup_right

theorem generalizedFitting_le_normalizer_component {L : Subgroup G} (hL : IsComponentOf L X) :
    generalizedFittingSubgroupOf X ≤ Subgroup.normalizer (L : Set G) := by
  refine sup_le ?_ (componentLayerOf_le_normalizer_of_isComponentOf hL)
  have h1 : L ≤ Subgroup.centralizer (CFSG.fittingSubgroupOf X : Set G) :=
    (le_sSup (s := {E : Subgroup G | IsComponentOf E X}) hL).trans
      (componentLayerOf_le_centralizer_fitting X)
  exact (Subgroup.le_centralizer_iff.mp h1).trans (Subgroup.centralizer_le_normalizer _)

theorem commutator_le_oStar (hWX : S.W ≤ X) (hX : X ≠ ⊤) :
    ⁅X, Subgroup.zpowers S.t⁆ ≤ (oStar X).map X.subtype := by
  have hO := mem_map_oStar_of_orderOf (S.hG.isAStar X hX) (S.t_mem hWX) S.ht
  refine commutator_zpowers_le_of_forall S.ht fun x hx => ?_
  rw [commutatorElement_def]
  exact Subgroup.mul_mem _ ((Subgroup.mem_normalizer_iff.mp (map_oStar_le_normalizer X hx) _).mp hO)
    (Subgroup.inv_mem _ hO)

theorem commutator_le_centralizer_fitting (hWX : S.W ≤ X) :
    ⁅X, Subgroup.zpowers S.t⁆ ≤ Subgroup.centralizer (CFSG.fittingSubgroupOf X : Set G) := by
  refine commutator_zpowers_le_of_forall S.ht fun x hx => ?_
  rw [(show CFSG.fittingSubgroupOf X = _ from CFSG.GorensteinWalter.fittingSubgroupOf_eq_iSup_qCoreOf X)]
  have hle : (⨆ q : (Nat.card X).primeFactors.attach, qCoreOf X q.1.1) ≤
      Subgroup.centralizer ({⁅x, S.t⁆} : Set G) := by
    refine iSup_le fun q => ?_
    have hq : q.1.1.Prime := Nat.prime_of_mem_primeFactors q.1.2
    have hxN : x ∈ Subgroup.normalizer (qCoreOf X q.1.1 : Set G) :=
      le_normalizer_of_isNormalIn (qCoreOf_normal_in X _) hx
    have hs : (∀ n ∈ qCoreOf X q.1.1, S.t * n * S.t⁻¹ = n) ∨
        (∀ n ∈ qCoreOf X q.1.1, S.t * n * S.t⁻¹ = n⁻¹) := by
      by_cases hqπ : q.1.1 ∈ S.primes
      · left
        intro n hn
        have h := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (S.qCoreOf_le_centralizer hWX hq hqπ hn)
        rw [← h]
        group
      · exact Or.inr (S.qCoreOf_props hWX hq hqπ).1
    have h := commutatorElement_mem_centralizer_of_conj hxN hs
    intro n hn
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (Subgroup.mem_centralizer_iff.mp h) n hn
  rw [Subgroup.mem_centralizer_iff]
  intro y hy
  exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hle hy))

theorem le_generalizedFitting_of_mem_U (hWX : S.W ≤ X) (hX : X ≠ ⊤) {K : Subgroup G}
    (hK : K ∈ S.U) (hKX : K ≤ X) : K ≤ generalizedFittingSubgroupOf X := by
  calc K = ⁅K, Subgroup.zpowers S.t⁆ := hK.2.2.symm
    _ ≤ ⁅X, Subgroup.zpowers S.t⁆ := Subgroup.commutator_mono hKX le_rfl
    _ ≤ generalizedFittingSubgroupOf X :=
        le_generalizedFittingSubgroupOf_of_le_oStar (S.hG.isAStar X hX)
          (S.commutator_le_oStar hWX hX) (S.commutator_le_centralizer_fitting hWX)

omit S in
theorem generalizedFitting_le_sSup : generalizedFittingSubgroupOf X ≤
    sSup {A | (∃ q : ℕ, q.Prime ∧ A = qCoreOf X q) ∨ IsComponentOf A X} := by
  refine sup_le ?_ ?_
  · rw [fittingSubgroupOf_eq_iSup_qCoreOf X]
    exact iSup_le fun q => le_sSup (Or.inl ⟨q.1.1, Nat.prime_of_mem_primeFactors q.1.2, rfl⟩)
  · exact sSup_le fun L hL => le_sSup (Or.inr hL)

theorem commutator_generalizedFitting_le_Q (hWX : S.W ≤ X) (hX : X ≠ ⊤) :
    ⁅generalizedFittingSubgroupOf X, Subgroup.zpowers S.t⁆ ≤ S.Q X := by
  refine (Subgroup.commutator_mono generalizedFitting_le_sSup le_rfl).trans ?_
  refine commutator_sSup_le _ _ _ (fun A hA => ?_) (fun A hA => ?_)
  · rcases hA with ⟨q, hq, rfl⟩ | hL
    · by_cases hqπ : q ∈ S.primes
      · have h : ⁅qCoreOf X q, Subgroup.zpowers S.t⁆ = ⊥ := by
          rw [Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq']
          exact S.qCoreOf_le_centralizer hWX hq hqπ
        rw [h]
        exact bot_le
      · exact (commutator_zpowers_le_of_mem_normalizer (le_normalizer_of_isNormalIn
          (qCoreOf_normal_in X q) (S.t_mem hWX))).trans (le_sSup (Or.inl ⟨q, hq, hqπ, rfl⟩))
    · by_cases hLH : A ≤ S.H
      · rw [S.commutator_component_eq_bot hWX hX hL hLH]
        exact bot_le
      · exact (commutator_zpowers_le_of_mem_normalizer
          (S.t_mem_normalizer_component hWX hX hL)).trans (le_sSup (Or.inr ⟨hL, hLH⟩))
  · have hAX : A ≤ X := by
      rcases hA with ⟨q, -, rfl⟩ | hL
      · exact Subgroup.map_subtype_le _
      · exact hL.1
    intro a ha
    refine mem_normalizer_sSup fun P hP => ?_
    rcases hP with ⟨r, -, -, rfl⟩ | ⟨hL', -⟩
    · exact le_normalizer_of_isNormalIn (qCoreOf_normal_in X r) (hAX ha)
    · rcases hA with ⟨q, hq, rfl⟩ | hL
      · exact generalizedFitting_le_normalizer_component hL'
          ((qCoreOf_le_fittingSubgroupOf X q hq).trans le_sup_left ha)
      · exact componentLayerOf_le_normalizer_of_isComponentOf hL'
          (le_sSup (s := {E : Subgroup G | IsComponentOf E X}) hL ha)

theorem le_Q_of_mem_U (hWX : S.W ≤ X) (hX : X ≠ ⊤) {K : Subgroup G} (hK : K ∈ S.U)
    (hKX : K ≤ X) : K ≤ S.Q X := by
  calc K = ⁅K, Subgroup.zpowers S.t⁆ := hK.2.2.symm
    _ ≤ ⁅generalizedFittingSubgroupOf X, Subgroup.zpowers S.t⁆ :=
        Subgroup.commutator_mono (S.le_generalizedFitting_of_mem_U hWX hX hK hKX) le_rfl
    _ ≤ S.Q X := S.commutator_generalizedFitting_le_Q hWX hX

theorem map_conj_mem_pieces_map {P : Subgroup G} (hP : P ∈ S.pieces X) {h : G} (hh : h ∈ S.H) :
    P.map (MulAut.conj h).toMonoidHom ∈ S.pieces (X.map (MulAut.conj h).toMonoidHom) := by
  rcases hP with ⟨q, hq, hqπ, rfl⟩ | ⟨hL, hLH⟩
  · exact Or.inl ⟨q, hq, hqπ, (qCoreOf_conjugateSubgroup X h q).symm⟩
  · exact Or.inr ⟨IsComponentOf.map_conj hL h, fun h' => hLH ((S.map_conj_le_H_iff hh).mp h')⟩

theorem map_conj_Q_le {h : G} (hh : h ∈ S.H) :
    (S.Q X).map (MulAut.conj h).toMonoidHom ≤ S.Q (X.map (MulAut.conj h).toMonoidHom) := by
  rw [Q, Subgroup.map_le_iff_le_comap]
  refine sSup_le fun P hP => ?_
  rw [← Subgroup.map_le_iff_le_comap]
  exact le_sSup (S.map_conj_mem_pieces_map hP hh)

theorem map_conj_Q {h : G} (hh : h ∈ S.H) :
    (S.Q X).map (MulAut.conj h).toMonoidHom = S.Q (X.map (MulAut.conj h).toMonoidHom) := by
  refine le_antisymm (S.map_conj_Q_le hh) ?_
  have h1 := S.map_conj_Q_le (X := X.map (MulAut.conj h).toMonoidHom) (S.H.inv_mem hh)
  rw [map_conj_map_conj_inv] at h1
  have h2 := Subgroup.map_mono (f := (MulAut.conj h).toMonoidHom) h1
  rwa [map_conj_inv_map_conj] at h2

theorem le_orbit (L : Subgroup G) : L ≤ S.orbit L :=
  le_sSup ⟨1, S.W.one_mem, (map_conj_one L).symm⟩

theorem orbit_le {L Y : Subgroup G} (hLY : L ≤ Y)
    (hWY : S.W ≤ Subgroup.normalizer (Y : Set G)) : S.orbit L ≤ Y := by
  refine sSup_le ?_
  rintro _ ⟨w, hw, rfl⟩
  rintro _ ⟨l, hl, rfl⟩
  exact (Subgroup.mem_normalizer_iff.mp (hWY hw) l).mp (hLY hl)

theorem W_le_normalizer_orbit (L : Subgroup G) :
    S.W ≤ Subgroup.normalizer (S.orbit L : Set G) := by
  intro w hw
  refine mem_normalizer_sSup_of_map_mem ?_ ?_
  · rintro _ ⟨w', hw', rfl⟩
    exact ⟨w * w', S.W.mul_mem hw hw', map_conj_map_conj w w' L⟩
  · rintro _ ⟨w', hw', rfl⟩
    exact ⟨w⁻¹ * w', S.W.mul_mem (S.W.inv_mem hw) hw', map_conj_map_conj w⁻¹ w' L⟩

theorem orbit_mem_U (hWX : S.W ≤ X) (hX : X ≠ ⊤) {L : Subgroup G} (hL : IsComponentOf L X)
    (hLH : ¬ L ≤ S.H) : S.orbit L ∈ S.U := by
  have hOX : S.orbit L ≤ X := S.orbit_le hL.1 (hWX.trans X.le_normalizer)
  refine ⟨fun h => hX (eq_top_iff.mpr (h ▸ hOX)), S.W_le_normalizer_orbit L, le_antisymm
    (commutator_zpowers_le_of_mem_normalizer (S.W_le_normalizer_orbit L S.t_mem_W)) ?_⟩
  refine sSup_le ?_
  rintro _ ⟨w, hw, rfl⟩
  have hLw : IsComponentOf (L.map (MulAut.conj w).toMonoidHom) X :=
    fstar_isComponentOf_conjugateSubgroup_of_mem hL w (hWX hw)
  have hLwH : ¬ L.map (MulAut.conj w).toMonoidHom ≤ S.H :=
    fun h => hLH ((S.map_conj_le_H_iff (S.W_le_H hw)).mp h)
  exact (S.le_commutator_component hWX hX hLw hLwH).trans
    (Subgroup.commutator_mono (le_sSup ⟨w, hw, rfl⟩) le_rfl)

end Bender37

end CFSG.Walter
