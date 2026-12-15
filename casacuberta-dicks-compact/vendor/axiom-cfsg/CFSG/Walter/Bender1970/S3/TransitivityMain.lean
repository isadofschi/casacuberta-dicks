/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S3/TransitivityMain.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17iii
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
public import CFSG.Walter.Bender1970.S2.OddCentralizerSubgroup
public import CFSG.Walter.Bender1970.S2.OddFitting
public import CFSG.Walter.Bender1970.S3.ABar
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.Coprime
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.Tools
public import CFSG.Walter.Bender1970.S3.TransitivitySetup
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

namespace Bender37

variable {G : Type} [Group G] [Finite G] (S : Bender37 G)

theorem W_le_centralizer_of_le_V {R : Subgroup G} (hRV : R ≤ S.V) :
    S.W ≤ Subgroup.centralizer (R : Set G) :=
  S.W_le_centralizer_V.trans (Subgroup.centralizer_le hRV)

theorem W_le_centralizer_singleton {v : G} (hv : v ∈ S.V) :
    S.W ≤ Subgroup.centralizer ({v} : Set G) :=
  S.W_le_centralizer_V.trans (Subgroup.centralizer_le (Set.singleton_subset_iff.mpr hv))

include S in
theorem centralizer_ne_top {R : Subgroup G} (hR : R ≠ ⊥) :
    Subgroup.centralizer (R : Set G) ≠ ⊤ := by
  intro h
  apply hR
  rw [eq_bot_iff]
  intro r hr
  have hc : r ∈ Subgroup.center G := by
    rw [Subgroup.mem_center_iff]
    intro g
    have hg : g ∈ Subgroup.centralizer (R : Set G) := h ▸ Subgroup.mem_top g
    exact ((Subgroup.mem_centralizer_iff.mp hg) r hr).symm
  rwa [S.hG.center_eq_bot] at hc

theorem ne_bot_of_card {R : Subgroup G} (hR2 : S.p ^ 2 ≤ Nat.card R) : R ≠ ⊥ := by
  intro h
  rw [h, Subgroup.card_bot] at hR2
  have := S.hp.one_lt
  nlinarith

theorem not_isCyclic {R : Subgroup G} (hRV : R ≤ S.V) (hR2 : S.p ^ 2 ≤ Nat.card R) :
    ¬ IsCyclic R := by
  intro hcyc
  have h1 : Monoid.exponent R ∣ S.p :=
    Monoid.exponent_dvd_of_forall_pow_eq_one fun x => Subtype.ext (S.hVexp x (hRV x.2))
  rw [IsCyclic.exponent_eq_card] at h1
  have h2 := Nat.le_of_dvd S.hp.pos h1
  have := S.hp.one_lt
  nlinarith

theorem isMulCommutative_of_le_V {R : Subgroup G} (hRV : R ≤ S.V) : IsMulCommutative R := by
  refine ⟨⟨fun a b => Subtype.ext ?_⟩⟩
  have h := congrArg Subtype.val (S.hVcomm.is_comm.comm ⟨a, hRV a.2⟩ ⟨b, hRV b.2⟩)
  exact h

theorem sup_W_ne_top {K : Subgroup G} (hK : K ∈ S.U) (hK1 : K ≠ ⊥) : K ⊔ S.W ≠ ⊤ := by
  have := S.hG.isSimpleGroup
  intro h
  have hN : K.Normal := by
    rw [← Subgroup.normalizer_eq_top_iff, eq_top_iff, ← h]
    exact sup_le Subgroup.le_normalizer hK.2.1
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal K with h' | h'
  · exact hK1 h'
  · exact hK.1 h'

theorem qCoreOf_inf_mem_U {X : Subgroup G} (hWX : S.W ≤ X) (hX : X ≠ ⊤) {q : ℕ} (hq : q.Prime)
    (hqπ : q ∉ S.primes) {Y : Subgroup G} (hWY : S.W ≤ Subgroup.normalizer (Y : Set G)) :
    qCoreOf X q ⊓ Y ∈ S.U := by
  obtain ⟨hinv, -, hodd, -, -⟩ := S.qCoreOf_props hWX hq hqπ
  have hWN : S.W ≤ Subgroup.normalizer ((qCoreOf X q ⊓ Y : Subgroup G) : Set G) := fun w hw =>
    mem_normalizer_inf (le_normalizer_of_isNormalIn (qCoreOf_normal_in X q) (hWX hw)) (hWY hw)
  refine ⟨fun h => hX (eq_top_iff.mpr (h ▸ inf_le_left.trans (Subgroup.map_subtype_le _))), hWN,
    commutator_zpowers_eq_self_of_conj_eq_inv (hWN S.t_mem_W) (fun x hx => hinv x hx.1)
      (Odd.of_dvd_nat hodd (Subgroup.card_dvd_of_le inf_le_left))⟩

theorem not_dvd_card_qCoreOf {X : Subgroup G} {q : ℕ} (hq : q.Prime) (hqπ : q ∉ S.primes) :
    ¬ S.p ∣ Nat.card (qCoreOf X q) := by
  have : Fact q.Prime := ⟨hq⟩
  intro h
  obtain ⟨k, hk⟩ := (qCoreOf_isPGroup X q).exists_card_eq
  rw [hk] at h
  exact S.ne_p_of_not_mem_primes hqπ ((Nat.prime_dvd_prime_iff_eq S.hp hq).mp
    (S.hp.dvd_of_dvd_pow h)).symm

theorem V_component
    {X : Subgroup G} (hWX : S.W ≤ X) (hX : X ≠ ⊤) {L : Subgroup G}
    (hL : IsComponentOf L X) :
    S.V ≤ Subgroup.normalizer (L : Set G) ∧
      (∀ R ≤ S.V, ¬ R ≤ Subgroup.centralizer (L : Set G) → ∀ w ∈ S.V,
        ∃ r ∈ R, r⁻¹ * w ∈ Subgroup.centralizer (L : Set G)) ∧
      Nat.card S.V ≤ S.p * Nat.card (S.V ⊓ Subgroup.centralizer (L : Set G) : Subgroup G) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hXA := S.hG.isAStar X hX
  have htX := S.t_mem hWX
  have htp : IsPGroup 2 (Subgroup.zpowers (⟨S.t, htX⟩ : X)) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, Subgroup.orderOf_mk, S.ht, pow_one])
  obtain ⟨T, hT⟩ := htp.exists_le_sylow
  obtain ⟨-, -, hE⟩ := bender1970_2_5_subgroup hXA htX S.ht T (hT (Subgroup.mem_zpowers _)) rfl
  obtain ⟨hUN, hn, hcyc, -⟩ := hE L hL
  have hVU := S.V_le_oddCoreOf hWX
  have hcyc' : IsCyclic (oddCoreOf (CFSG.fittingSubgroupOf (X ⊓ Subgroup.centralizer
      ({S.t} : Set G))) ⧸ (Subgroup.centralizer (L : Set G)).subgroupOf
        (oddCoreOf (CFSG.fittingSubgroupOf (X ⊓ Subgroup.centralizer ({S.t} : Set G))))) := hcyc
  exact ⟨hVU.trans hUN, fun R hRV hRL w hw =>
    exists_mem_inv_mul_mem_of_isCyclic hcyc' hVU S.hp S.hVexp hRV hRL hw,
    card_le_mul_card_inf_of_isCyclic hcyc' hVU S.hp S.hVexp⟩

theorem Q_centralizer_le_normalizer
    {R : Subgroup G} (hRV : R ≤ S.V) {v : G} (hvR : v ∈ R)
    (hv1 : v ≠ 1) :
    S.Q (Subgroup.centralizer ({v} : Set G)) ≤
      Subgroup.normalizer (S.Q (Subgroup.centralizer (R : Set G)) : Set G) := by
  set Xv := Subgroup.centralizer ({v} : Set G) with hXv
  set XR := Subgroup.centralizer (R : Set G) with hXR
  set M := S.Q XR with hM
  have hR1 : R ≠ ⊥ := fun h => hv1 (by rw [h] at hvR; exact Subgroup.mem_bot.mp hvR)
  have hWXR : S.W ≤ XR := S.W_le_centralizer_of_le_V hRV
  have hXRt : XR ≠ ⊤ := S.centralizer_ne_top hR1
  have hXRXv : XR ≤ Xv := Subgroup.centralizer_le (Set.singleton_subset_iff.mpr hvR)
  have hWXv : S.W ≤ Xv := hWXR.trans hXRXv
  have hXvt : Xv ≠ ⊤ := S.hG.centralizer_ne_top hv1
  have hMU : M ∈ S.U := S.Q_mem_U hWXR hXRt
  have hMXv : M ≤ S.Q Xv := S.le_Q_of_mem_U hWXv hXvt hMU (S.Q_le.trans hXRXv)
  refine sSup_le fun L hP => ?_
  rcases hP with ⟨q, hq, hqπ, rfl⟩ | ⟨hL, hLH⟩
  ·
    have hcent : S.Q Xv ≤ Subgroup.centralizer (qCoreOf Xv q : Set G) := by
      refine sSup_le fun P' hP' => ?_
      rcases hP' with ⟨r, hr, hrπ, rfl⟩ | ⟨hL', -⟩
      · by_cases hrq : r = q
        · subst hrq
          have hab := (S.qCoreOf_props hWXv hr hrπ).2.1
          intro x hx
          rw [Subgroup.mem_centralizer_iff]
          intro y hy
          exact congrArg Subtype.val (hab.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
        · exact qCoreOf_centralizer_of_ne Xv hq hr (Ne.symm hrq)
      · exact (le_sSup (s := {E : Subgroup G | IsComponentOf E Xv}) hL').trans
          ((componentLayerOf_le_centralizer_fitting Xv).trans
            (Subgroup.centralizer_le (qCoreOf_le_fittingSubgroupOf Xv q hq)))
    exact (Subgroup.le_centralizer_iff.mp (hMXv.trans hcent)).trans
      (Subgroup.centralizer_le_normalizer _)
  ·
    obtain ⟨hVL, hVRL, -⟩ := S.V_component hWXv hXvt hL
    by_cases hRL : R ≤ Subgroup.centralizer (L : Set G)
    ·
      have hLXR : L ≤ XR := Subgroup.le_centralizer_iff.mp hRL
      exact (S.le_Q_of_mem_pieces (X := XR) (Or.inr ⟨IsComponentOf.of_le hL hLXR hXRXv, hLH⟩)).trans
        Subgroup.le_normalizer
    ·
      have hMV : M ≤ ⁅M, S.V⁆ := by
        refine sSup_le fun P' hP' => ?_
        refine le_trans ?_ (Subgroup.commutator_mono (S.le_Q_of_mem_pieces hP') le_rfl)
        rcases hP' with ⟨q, hq, hqπ, rfl⟩ | ⟨hL', hL'H⟩
        · have hVN : S.V ≤ Subgroup.normalizer (qCoreOf XR q : Set G) :=
            (S.V_le_W.trans hWXR).trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in XR q))
          have : Fact q.Prime := ⟨hq⟩
          have hsolv : Group.IsSolvable (qCoreOf XR q) := by
            have := (qCoreOf_isPGroup XR q).isNilpotent
            infer_instance
          have hcop : Nat.Coprime (Nat.card S.V) (Nat.card (qCoreOf XR q)) := by
            have : Fact S.p.Prime := ⟨S.hp⟩
            obtain ⟨a, ha⟩ := S.V_isPGroup.exists_card_eq
            obtain ⟨b, hb⟩ := (qCoreOf_isPGroup XR q).exists_card_eq
            rw [ha, hb]
            exact Nat.Coprime.pow a b ((Nat.coprime_primes S.hp hq).mpr
              (Ne.symm (S.ne_p_of_not_mem_primes hqπ)))
          have h1 := le_sup_commutator_of_coprime hVN hsolv hcop
          have h2 : qCoreOf XR q ⊓ Subgroup.centralizer (S.V : Set G) = ⊥ :=
            le_bot_iff.mp ((inf_le_inf_left _ S.hCV).trans (S.qCoreOf_inf_H hWXR hq hqπ).le)
          rwa [h2, bot_sup_eq] at h1
        · obtain ⟨hVL', -, -⟩ := S.V_component hWXR hXRt hL'
          rcases commutator_eq_bot_or_le_of_isComponentOf hL' hVL' with h | h
          · exfalso
            exact hL'H ((Subgroup.commutator_eq_bot_iff_le_centralizer.mp h).trans S.hCV)
          · exact h
      have hMVL : ⁅M, S.V⁆ ≤ Subgroup.centralizer (L : Set G) := by
        rw [Subgroup.commutator_le]
        intro m hm w hw
        obtain ⟨r, hrR, hrw⟩ := hVRL R hRV hRL w hw
        set c := r⁻¹ * w with hc
        have hmR : m ∈ XR := S.Q_le hm
        have hmr : r * m = m * r := (Subgroup.mem_centralizer_iff.mp hmR) r hrR
        have hmL : m ∈ Subgroup.normalizer (L : Set G) :=
          generalizedFitting_le_normalizer_component hL
            (S.Q_le_generalizedFitting (hMXv hm))
        have hmc : ⁅m, c⁆ ∈ Subgroup.centralizer (L : Set G) := by
          refine commutatorElement_mem_centralizer_of_conj hmL (Or.inl fun n hn => ?_)
          have := (Subgroup.mem_centralizer_iff.mp hrw) n hn
          rw [← this]
          group
        have hrN : r ∈ Subgroup.normalizer
            ((Subgroup.centralizer (L : Set G) : Subgroup G) : Set G) :=
          Bender35.mem_normalizer_centralizer (hVL (hRV hrR))
        have heq : ⁅m, w⁆ = r * ⁅m, c⁆ * r⁻¹ := by
          have hw' : w = r * c := by rw [hc]; group
          rw [hw']
          simp only [commutatorElement_def]
          calc m * (r * c) * m⁻¹ * (r * c)⁻¹ = (m * r) * c * m⁻¹ * c⁻¹ * r⁻¹ := by group
            _ = (r * m) * c * m⁻¹ * c⁻¹ * r⁻¹ := by rw [hmr]
            _ = r * (m * c * m⁻¹ * c⁻¹) * r⁻¹ := by group
        rw [heq]
        exact (Subgroup.mem_normalizer_iff.mp hrN _).mp hmc
      exact (Subgroup.le_centralizer_iff.mp (hMV.trans hMVL)).trans
        (Subgroup.centralizer_le_normalizer _)

theorem le_iSup_Q
    {K : Subgroup G} (hK : K ∈ S.U) {R : Subgroup G} (hRV : R ≤ S.V)
    (hR2 : S.p ^ 2 ≤ Nat.card R) :
    K ≤ ⨆ (v : G) (_ : v ∈ R) (_ : v ≠ 1), S.Q (Subgroup.centralizer ({v} : Set G)) := by
  set J := ⨆ (v : G) (_ : v ∈ R) (_ : v ≠ 1), S.Q (Subgroup.centralizer ({v} : Set G))
  have hJ : ∀ v ∈ R, v ≠ 1 → S.Q (Subgroup.centralizer ({v} : Set G)) ≤ J := fun v hv hv1 =>
    le_iSup₂_of_le (f := fun (v : G) (_ : v ∈ R) =>
      ⨆ (_ : v ≠ 1), S.Q (Subgroup.centralizer ({v} : Set G))) v hv (le_iSup_of_le hv1 le_rfl)
  by_cases hK1 : K = ⊥
  · rw [hK1]
    exact bot_le
  set X := K ⊔ S.W with hXdef
  have hWX : S.W ≤ X := le_sup_right
  have hX : X ≠ ⊤ := S.sup_W_ne_top hK hK1
  refine (S.le_Q_of_mem_U hWX hX hK le_sup_left).trans (sSup_le fun L hP => ?_)
  rcases hP with ⟨q, hq, hqπ, rfl⟩ | ⟨hL, hLH⟩
  · have hRN : R ≤ Subgroup.normalizer (qCoreOf X q : Set G) :=
      (hRV.trans (S.V_le_W.trans hWX)).trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in X q))
    refine (le_iSup_inf_centralizer S.hp (S.isMulCommutative_of_le_V hRV)
      (fun x hx => S.hVexp x (hRV hx)) hR2 hRN (S.not_dvd_card_qCoreOf hq hqπ)).trans
      (iSup₂_le fun e he => iSup_le fun he1 => ?_)
    have hWe := S.W_le_centralizer_singleton (hRV he)
    exact (S.le_Q_of_mem_U hWe (S.hG.centralizer_ne_top he1)
      (S.qCoreOf_inf_mem_U hWX hX hq hqπ (hWe.trans Subgroup.le_normalizer)) inf_le_right).trans
      (hJ e he he1)
  · obtain ⟨u, huR, hu1, hLu⟩ := exists_ne_one_mem_centralizer_of_isComponentOf
      (S.hG.isAStar X hX) (S.t_mem hWX) S.ht (hRV.trans (S.V_le_oddCoreOf hWX))
      (S.not_isCyclic hRV hR2) hL
    have hWu := S.W_le_centralizer_singleton (hRV huR)
    exact (S.le_orbit L).trans ((S.le_Q_of_mem_U hWu (S.hG.centralizer_ne_top hu1)
      (S.orbit_mem_U hWX hX hL hLH) (S.orbit_le hLu (hWu.trans Subgroup.le_normalizer))).trans
      (hJ u huR hu1))

theorem exists_Q_ne_bot
    {K : Subgroup G} (hK : K ∈ S.U) (hK1 : K ≠ ⊥) :
    ∃ R ≤ S.V, S.p ^ 2 ≤ Nat.card R ∧ S.Q (Subgroup.centralizer (R : Set G)) ≠ ⊥ := by
  set X := K ⊔ S.W with hXdef
  have hWX : S.W ≤ X := le_sup_right
  have hX : X ≠ ⊤ := S.sup_W_ne_top hK hK1
  have hQ : S.Q X ≠ ⊥ := fun h =>
    hK1 (le_bot_iff.mp (h ▸ S.le_Q_of_mem_U hWX hX hK le_sup_left))
  obtain ⟨L, hP, hP1⟩ : ∃ P ∈ S.pieces X, P ≠ ⊥ := by
    by_contra hcon
    push Not at hcon
    exact hQ (le_bot_iff.mp (sSup_le fun P hP => (hcon P hP).le))
  rcases hP with ⟨q, hq, hqπ, rfl⟩ | ⟨hL, hLH⟩
  · have hVN : S.V ≤ Subgroup.normalizer (qCoreOf X q : Set G) :=
      (S.V_le_W.trans hWX).trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in X q))
    obtain ⟨B, hBV, hcard, hB⟩ := exists_inf_centralizer_ne_bot S.hp S.hVcomm S.hVexp
      S.V_ne_bot hVN (S.not_dvd_card_qCoreOf hq hqπ) hP1
    have hB2 : S.p ^ 2 ≤ Nat.card B := by
      have h3 := S.hV3
      rw [hcard, pow_succ, mul_comm] at h3
      exact Nat.le_of_mul_le_mul_left h3 S.hp.pos
    refine ⟨B, hBV, hB2, fun h => hB ?_⟩
    have hWB := S.W_le_centralizer_of_le_V hBV
    exact le_bot_iff.mp (h ▸ S.le_Q_of_mem_U hWB (S.centralizer_ne_top (S.ne_bot_of_card hB2))
      (S.qCoreOf_inf_mem_U hWX hX hq hqπ (hWB.trans Subgroup.le_normalizer)) inf_le_right)
  · obtain ⟨-, -, hcard⟩ := S.V_component hWX hX hL
    set R := S.V ⊓ Subgroup.centralizer (L : Set G) with hR
    have hR2 : S.p ^ 2 ≤ Nat.card R := by
      have h3 := S.hV3.trans hcard
      rw [pow_succ, mul_comm] at h3
      exact Nat.le_of_mul_le_mul_left h3 S.hp.pos
    refine ⟨R, inf_le_left, hR2, fun h => ?_⟩
    have hWR := S.W_le_centralizer_of_le_V (inf_le_left : R ≤ S.V)
    have hLR : L ≤ Subgroup.centralizer (R : Set G) :=
      Subgroup.le_centralizer_iff.mp inf_le_right
    have hO := S.le_Q_of_mem_U hWR (S.centralizer_ne_top (S.ne_bot_of_card hR2))
      (S.orbit_mem_U hWX hX hL hLH) (S.orbit_le hLR (hWR.trans Subgroup.le_normalizer))
    rw [h] at hO
    exact ne_bot_of_isComponentOf hL (le_bot_iff.mp ((S.le_orbit L).trans hO))

theorem exists_max_U
    {K : Subgroup G} (hK : K ∈ S.U) (hK1 : K ≠ ⊥) :
    ∃ M₀ ∈ S.U, M₀ ≠ ⊥ ∧ ∀ K' ∈ S.U, K' ≤ M₀ := by
  obtain ⟨R, hRV, hR2, hM⟩ := S.exists_Q_ne_bot hK hK1
  set M := S.Q (Subgroup.centralizer (R : Set G)) with hMdef
  have hWR := S.W_le_centralizer_of_le_V hRV
  have hMU : M ∈ S.U := S.Q_mem_U hWR (S.centralizer_ne_top (S.ne_bot_of_card hR2))
  have hall : ∀ K' ∈ S.U, K' ≤ Subgroup.normalizer (M : Set G) := fun K' hK' =>
    (S.le_iSup_Q hK' hRV hR2).trans (iSup₂_le fun v hv => iSup_le fun hv1 =>
      S.Q_centralizer_le_normalizer hRV hv hv1)
  set X := Subgroup.normalizer (M : Set G) with hXdef
  have hWX : S.W ≤ X := hMU.2.1
  have hX : X ≠ ⊤ := S.hG.normalizer_ne_top hM hMU.1
  refine ⟨S.Q X, S.Q_mem_U hWX hX, fun h => hK1 ?_,
    fun K' hK' => S.le_Q_of_mem_U hWX hX hK' (hall K' hK')⟩
  exact le_bot_iff.mp (h ▸ S.le_Q_of_mem_U hWX hX hK (hall K hK))

theorem H_le_normalizer {M₀ : Subgroup G} (hM₀ : M₀ ∈ S.U) (hM₀1 : M₀ ≠ ⊥)
    (hmax : ∀ K ∈ S.U, K ≤ M₀) : S.H ≤ Subgroup.normalizer (M₀ : Set G) := by
  set X := Subgroup.normalizer (M₀ : Set G) with hXdef
  have hWX : S.W ≤ X := hM₀.2.1
  have hX : X ≠ ⊤ := S.hG.normalizer_ne_top hM₀1 hM₀.1
  have hQ : S.Q X = M₀ :=
    le_antisymm (hmax _ (S.Q_mem_U hWX hX)) (S.le_Q_of_mem_U hWX hX hM₀ Subgroup.le_normalizer)
  have step : ∀ A : Subgroup G, S.W ≤ A → A ≤ X → ∀ k ∈ S.H,
      k ∈ Subgroup.normalizer (A : Set G) → k ∈ X := by
    intro A hWA hAX k hkH hkA
    have h1 := S.map_conj_Q (X := X) hkH
    rw [hQ] at h1
    have hWXk : S.W ≤ X.map (MulAut.conj k).toMonoidHom := by
      intro w hw
      have hwA : w ∈ A.map (MulAut.conj k).toMonoidHom := by
        rw [map_conj_eq_of_mem_normalizer hkA]
        exact hWA hw
      exact Subgroup.map_mono hAX hwA
    have hXk : X.map (MulAut.conj k).toMonoidHom ≠ ⊤ := by
      intro h
      apply hX
      have h2 := map_conj_map_conj_inv k X
      rw [h, Subgroup.map_top_of_surjective _ (MulAut.conj k⁻¹).surjective] at h2
      exact h2.symm
    have h2 : M₀.map (MulAut.conj k).toMonoidHom ≤ M₀ := h1 ▸ hmax _ (S.Q_mem_U hWXk hXk)
    have h3 : M₀.map (MulAut.conj k).toMonoidHom = M₀ :=
      Subgroup.eq_of_le_of_card_ge h2
        (by rw [Subgroup.card_map_of_injective (MulAut.conj k).injective])
    exact Bender35.mem_normalizer_of_map_conj_eq h3
  suffices key : ∀ A : Subgroup S.H, A.IsSubnormal → S.W.subgroupOf S.H ≤ A →
      A.map S.H.subtype ≤ X → S.H ≤ X by
    refine key _ S.W_isSubnormal_H le_rfl ?_
    rw [Subgroup.subgroupOf_map_subtype, inf_of_le_left S.W_le_H]
    exact hWX
  intro A hA
  induction hA with
  | top =>
    intro _ h
    rwa [← MonoidHom.range_eq_map, Subgroup.range_subtype] at h
  | step A K hAK _ hN ih =>
    intro hWA hAX
    refine ih (hWA.trans hAK) ?_
    rintro _ ⟨k, hk, rfl⟩
    refine step (A.map S.H.subtype) ?_ hAX k k.2 ?_
    · intro w hw
      exact ⟨⟨w, S.W_le_H hw⟩, hWA (Subgroup.mem_subgroupOf.mpr hw), rfl⟩
    · have hkN : k ∈ Subgroup.normalizer (A : Set S.H) :=
        ((Subgroup.normal_subgroupOf_iff_le_normalizer hAK).mp hN) hk
      exact Subgroup.le_normalizer_map S.H.subtype ⟨k, hkN, rfl⟩

theorem forall_U_eq_bot :
    ∀ K ∈ S.U, K = ⊥ := by
  have := S.hG.isSimpleGroup
  intro K hK
  by_contra hK1
  obtain ⟨M₀, hM₀, hM₀1, hmax⟩ := S.exists_max_U hK hK1
  have hHN := S.H_le_normalizer hM₀ hM₀1 hmax
  rcases S.hH.le_iff.mp hHN with h | h
  · have hn : M₀.Normal := Subgroup.normalizer_eq_top_iff.mp h
    rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal M₀ with h' | h'
    · exact hM₀1 h'
    · exact hM₀.1 h'
  · have hM₀H : M₀ ≤ S.H := h ▸ Subgroup.le_normalizer
    exact hM₀1 (S.eq_bot_of_le_commutator hM₀H hM₀.2.2.ge)

theorem eq_H_of_forall_U_eq_bot (hU : ∀ K ∈ S.U, K = ⊥) {B : Subgroup G} (hB : IsCoatom B)
    (hWB : S.W ≤ B) : S.H = B := by
  have hQB : S.Q B = ⊥ := hU _ (S.Q_mem_U hWB hB.1)
  have hFB : generalizedFittingSubgroupOf B ≤ S.H := by
    refine sup_le ?_ ?_
    · rw [fittingSubgroupOf_eq_iSup_qCoreOf B]
      refine iSup_le fun q => ?_
      have hq := Nat.prime_of_mem_primeFactors q.1.2
      by_cases hqπ : q.1.1 ∈ S.primes
      · exact (S.qCoreOf_le_centralizer hWB hq hqπ).trans S.hCH
      · exact (S.le_Q_of_mem_pieces (Or.inl ⟨_, hq, hqπ, rfl⟩)).trans (hQB ▸ bot_le)
    · refine sSup_le fun L hL => ?_
      by_contra hLH
      exact ne_bot_of_isComponentOf hL
        (le_bot_iff.mp (hQB ▸ S.le_Q_of_mem_pieces (Or.inr ⟨hL, hLH⟩)))
  refine bender1970_1_7_iii_equalityOfMaximal S.hG.isSimpleGroup S.H S.hH S.W S.W_le_F
    S.W_isSubnormal S.inf_centralizer_W_le hWB hB (Or.inl S.two_le_card_primes_F)
    ⟨generalizedFittingSubgroupOf B, hFB, le_rfl, ?_, inf_le_left⟩
  rw [Subgroup.subgroupOf_self]
  exact Subgroup.IsSubnormal.top

theorem centralizer_le
    {v : G} (hv : v ∈ S.V) (hv1 : v ≠ 1) :
    Subgroup.centralizer ({v} : Set G) ≤ S.H := by
  rcases eq_top_or_exists_le_coatom (Subgroup.centralizer ({v} : Set G)) with h | ⟨B, hB, hCB⟩
  · exact absurd h (S.hG.centralizer_ne_top hv1)
  · rw [S.eq_H_of_forall_U_eq_bot S.forall_U_eq_bot hB
      ((S.W_le_centralizer_singleton hv).trans hCB)]
    exact hCB

end Bender37

end CFSG.Walter
