/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S3/Transitivity.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.SectionRank.PRank
public import CFSG.Open.Defs
public import CFSG.Open.LocalVocabulary
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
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
public import CFSG.Walter.Bender1970.S1.Rank
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S2.Subnormal
public import CFSG.Walter.Bender1970.S3.ABar
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.OStar
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.Setup
public import CFSG.Walter.Bender1970.S3.Tools
public import CFSG.Walter.Bender1970.S3.TransitivityMain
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

variable {G : Type} [Group G] [Finite G]

@[expose] def omegaOneCenter (P : Subgroup G) (p : ℕ) : Subgroup G where
  carrier := {z | z ∈ P ∧ z ∈ Subgroup.centralizer (P : Set G) ∧ z ^ p = 1}
  mul_mem' := by
    rintro a b ⟨haP, haC, hap⟩ ⟨hbP, hbC, hbp⟩
    refine ⟨P.mul_mem haP hbP, Subgroup.mul_mem _ haC hbC, ?_⟩
    have hcomm : Commute a b := (Subgroup.mem_centralizer_iff.mp hbC) a haP
    rw [hcomm.mul_pow, hap, hbp, one_mul]
  one_mem' := ⟨P.one_mem, Subgroup.one_mem _, one_pow p⟩
  inv_mem' := by
    rintro a ⟨haP, haC, hap⟩
    exact ⟨P.inv_mem haP, Subgroup.inv_mem _ haC, by rw [inv_pow, hap, inv_one]⟩

omit [Finite G] in
theorem omegaOneCenter_le (P : Subgroup G) (p : ℕ) : omegaOneCenter P p ≤ P := fun _ h => h.1

omit [Finite G] in
theorem omegaOneCenter_le_centralizer (P : Subgroup G) (p : ℕ) :
    omegaOneCenter P p ≤ Subgroup.centralizer (P : Set G) := fun _ h => h.2.1

omit [Finite G] in
theorem pow_eq_one_of_mem_omegaOneCenter {P : Subgroup G} {p : ℕ} {z : G}
    (hz : z ∈ omegaOneCenter P p) : z ^ p = 1 := hz.2.2

theorem omegaOneCenter_ne_bot {P : Subgroup G} {p : ℕ} (hp : p.Prime) (hPp : IsPGroup p P)
    (hP1 : P ≠ ⊥) : omegaOneCenter P p ≠ ⊥ := by
  have : Fact p.Prime := ⟨hp⟩
  have : Nontrivial P := (Subgroup.nontrivial_iff_ne_bot P).mpr hP1
  have hZ : Nontrivial (Subgroup.center P) := hPp.center_nontrivial
  have hdvd : p ∣ Nat.card (Subgroup.center P) := by
    obtain ⟨k, hk⟩ := (hPp.to_subgroup (Subgroup.center P)).exists_card_eq
    have h1 : 1 < Nat.card (Subgroup.center P) := Finite.one_lt_card_iff_nontrivial.mpr hZ
    rw [hk] at h1 ⊢
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [pow_zero] at h1
      exact lt_irrefl 1 h1
    exact dvd_pow_self p hk0
  obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card' (G := Subgroup.center P) p hdvd
  intro h
  have hmem : (((z : Subgroup.center P) : P) : G) ∈ omegaOneCenter P p := by
    refine ⟨(z : P).2, ?_, ?_⟩
    · rw [Subgroup.mem_centralizer_iff]
      intro y hy
      exact congrArg Subtype.val (Subgroup.mem_center_iff.mp z.2 ⟨y, hy⟩)
    · have h1 := pow_orderOf_eq_one z
      rw [hz] at h1
      have h2 := congrArg (fun w : Subgroup.center P => ((w : P) : G)) h1
      simpa using h2
  rw [h, Subgroup.mem_bot] at hmem
  have hz1 : z = 1 := Subtype.ext (Subtype.ext hmem)
  rw [hz1, orderOf_one] at hz
  exact hp.one_lt.ne hz

omit [Finite G] in
theorem le_normalizer_omegaOneCenter {H P : Subgroup G} (hP : IsNormalIn P H) (p : ℕ) :
    H ≤ Subgroup.normalizer (omegaOneCenter P p : Set G) := by
  have key : ∀ g ∈ H, ∀ z ∈ omegaOneCenter P p, g * z * g⁻¹ ∈ omegaOneCenter P p := by
    rintro g hg z ⟨hzP, hzC, hzp⟩
    refine ⟨hP.2 g hg z hzP, ?_, ?_⟩
    · exact (Subgroup.mem_normalizer_iff.mp (Bender35.mem_normalizer_centralizer
        (le_normalizer_of_isNormalIn hP hg)) z).mp hzC
    · rw [conj_pow, hzp, mul_one, mul_inv_cancel]
  intro h hh
  rw [Subgroup.mem_normalizer_iff]
  intro z
  refine ⟨key h hh z, fun hz => ?_⟩
  have := key h⁻¹ (H.inv_mem hh) _ hz
  simpa [mul_assoc] using this

theorem bender1970_3_7_of_le_centralizer
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2) {H : Subgroup G} (hH : IsCoatom H)
    (hCH : Subgroup.centralizer ({t} : Set G) ≤ H) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (htP : qCoreOf H p ≤ Subgroup.centralizer ({t} : Set G))
    (htF : generalizedFittingSubgroupOf H ≤ Subgroup.centralizer ({t} : Set G))
    {V : Subgroup G} (hVP : V ≤ qCoreOf H p) (hVcomm : IsMulCommutative V)
    (hVexp : ∀ x ∈ V, x ^ p = 1) (hV3 : p ^ 3 ≤ Nat.card V) {v : G} (hv : v ∈ V)
    (hv1 : v ≠ 1) : Subgroup.centralizer ({v} : Set G) ≤ H := by
  set P := qCoreOf H p with hPdef
  set Ω := omegaOneCenter P p with hΩdef
  set V' := V ⊔ Ω with hV'def
  have hPn := qCoreOf_normal_in H p
  have hΩH : H ≤ Subgroup.normalizer (Ω : Set G) := le_normalizer_omegaOneCenter hPn p
  have hV1 : V ≠ ⊥ := by
    intro h
    rw [h, Subgroup.card_bot] at hV3
    have := Nat.one_lt_pow (by norm_num : 3 ≠ 0) hp.one_lt
    omega
  have hP1 : P ≠ ⊥ := fun h => hV1 (le_bot_iff.mp (h ▸ hVP))
  have hΩ1 : Ω ≠ ⊥ := omegaOneCenter_ne_bot hp (qCoreOf_isPGroup H p) hP1
  have hΩn : IsNormalIn Ω H := ⟨(omegaOneCenter_le P p).trans hPn.1, fun h hh z hz =>
    (Subgroup.mem_normalizer_iff.mp (hΩH hh) z).mp hz⟩
  have hNΩ : Subgroup.normalizer (Ω : Set G) = H := hG.normalizer_eq_of_isNormalIn hH hΩn hΩ1
  have hV'P : V' ≤ P := sup_le hVP (omegaOneCenter_le P p)
  have hΩV : Ω ≤ Subgroup.centralizer (V : Set G) :=
    (omegaOneCenter_le_centralizer P p).trans (Subgroup.centralizer_le hVP)
  have hVV : V ≤ Subgroup.centralizer (V : Set G) := by
    intro x hx
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    exact congrArg Subtype.val (hVcomm.is_comm.comm ⟨y, hy⟩ ⟨x, hx⟩)
  have hΩΩ : Ω ≤ Subgroup.centralizer (Ω : Set G) :=
    (omegaOneCenter_le_centralizer P p).trans (Subgroup.centralizer_le (omegaOneCenter_le P p))
  have hV'C : V' ≤ Subgroup.centralizer (V' : Set G) := by
    refine sup_le ?_ ?_
    · rw [Subgroup.le_centralizer_iff]
      exact sup_le hVV hΩV
    · rw [Subgroup.le_centralizer_iff]
      exact sup_le (Subgroup.le_centralizer_iff.mp hΩV) hΩΩ
  have hV'comm : IsMulCommutative V' :=
    ⟨⟨fun a b => Subtype.ext ((Subgroup.mem_centralizer_iff.mp (hV'C b.2)) a a.2)⟩⟩
  have hV'exp : ∀ x ∈ V', x ^ p = 1 := by
    intro x hx
    obtain ⟨a, ha, b, hb, rfl⟩ :=
      mem_sup_of_le_normalizer (hVP.trans (hPn.1.trans hΩH)) hx
    have hcomm : Commute a b := (Subgroup.mem_centralizer_iff.mp (hΩV hb)) a ha
    rw [hcomm.mul_pow, hVexp a ha, pow_eq_one_of_mem_omegaOneCenter hb, one_mul]
  have hV'3 : p ^ 3 ≤ Nat.card V' := hV3.trans (Subgroup.card_le_of_le le_sup_left)
  have hCV' : Subgroup.centralizer (V' : Set G) ≤ H :=
    (Subgroup.centralizer_le (le_sup_right : Ω ≤ V')).trans
      ((Subgroup.centralizer_le_normalizer _).trans hNΩ.le)
  exact (Bender37.mk hG t ht H hH hCH p hp hp2 V' hV'P hV'comm hV'exp hV'3 (hV'P.trans htP)
    htF hCV').centralizer_le (le_sup_left (b := Ω) hv) hv1

theorem qCoreOf_two_le_centralizer (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {X : Subgroup G} (htX : t ∈ X) : qCoreOf X 2 ≤ Subgroup.centralizer ({t} : Set G) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have htN : t ∈ Subgroup.normalizer (qCoreOf X 2 : Set G) :=
    le_normalizer_of_isNormalIn (qCoreOf_normal_in X 2) htX
  have htp : IsPGroup 2 (Subgroup.zpowers t) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, ht, pow_one])
  have hP : IsPGroup 2 (Subgroup.zpowers t ⊔ qCoreOf X 2 : Subgroup G) :=
    htp.to_sup_of_normal_right' (qCoreOf_isPGroup X 2) (Subgroup.zpowers_le.mpr htN)
  obtain ⟨T, hT⟩ := hP.exists_le_sylow
  have hTab := hG.hasAbelianSylowTwo T
  intro x hx
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  exact congrArg Subtype.val (hTab.is_comm.comm
    ⟨x, hT ((le_sup_right : qCoreOf X 2 ≤ Subgroup.zpowers t ⊔ qCoreOf X 2) hx)⟩
    ⟨t, hT ((le_sup_left : Subgroup.zpowers t ≤ Subgroup.zpowers t ⊔ qCoreOf X 2)
      (Subgroup.mem_zpowers t))⟩)

theorem bender1970_3_7_of_not_le_centralizer
    (hG : BenderCounterexample G) {t : G}
    (ht : orderOf t = 2) {H : Subgroup G} (hH : H ∈ benderM t) {p : ℕ} (hp : p.Prime)
    (htP : qCoreOf H p ≤ Subgroup.centralizer ({t} : Set G))
    (htF : ¬ generalizedFittingSubgroupOf H ≤ Subgroup.centralizer ({t} : Set G)) {v : G}
    (hv : v ∈ qCoreOf H p) (hv1 : v ≠ 1) : Subgroup.centralizer ({v} : Set G) ≤ H := by
  have hHco := isCoatom_of_mem_benderM hH
  have hCH := centralizer_le_of_mem_benderM hH
  have htH := mem_of_mem_benderM hH
  have hHA := hG.isAStar_of_isCoatom hHco
  have htC : t ∈ Subgroup.centralizer ({t} : Set G) :=
    CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
  set Vv := Subgroup.zpowers v with hVvdef
  have hVvP : Vv ≤ qCoreOf H p := Subgroup.zpowers_le.mpr hv
  have hVv1 : Vv ≠ ⊥ := by rwa [Ne, Subgroup.zpowers_eq_bot]
  obtain ⟨hVvF, hVvsn⟩ := Bender35.le_and_isSubnormal hp hVvP
  have hVvt : t ∈ Subgroup.normalizer (Vv : Set G) := by
    refine Subgroup.centralizer_le_normalizer _ ?_
    rw [centralizer_zpowers_eq', CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (htP hv)).symm
  obtain ⟨U, hUA, hUV, hUt⟩ : ∃ U ∈ benderABar H, U ≤ Subgroup.centralizer (Vv : Set G) ∧
      ⁅U, Subgroup.zpowers t⁆ = U := by
    by_cases hF : ∀ q : ℕ, q.Prime → qCoreOf H q ≤ Subgroup.centralizer ({t} : Set G)
    ·
      have hFt : CFSG.fittingSubgroupOf H ≤ Subgroup.centralizer ({t} : Set G) := by
        rw [(show CFSG.fittingSubgroupOf H = _ from CFSG.GorensteinWalter.fittingSubgroupOf_eq_iSup_qCoreOf H)]
        exact iSup_le fun q => hF q.1.1 (Nat.prime_of_mem_primeFactors q.1.2)
      have hEt : ¬ componentLayerOf H ≤ Subgroup.centralizer ({t} : Set G) :=
        fun h => htF (sup_le hFt h)
      set 𝒦 := {L : Subgroup G | IsComponentOf L H ∧ ¬ L ≤ Subgroup.centralizer ({t} : Set G)}
        with h𝒦
      obtain ⟨L₀, hL₀, hL₀t⟩ : ∃ L, IsComponentOf L H ∧
          ¬ L ≤ Subgroup.centralizer ({t} : Set G) := by
        by_contra hcon
        push Not at hcon
        exact hEt (sSup_le fun L hL => hcon L hL)
      have htL : ∀ L, IsComponentOf L H → t ∈ Subgroup.normalizer (L : Set G) := fun L hL =>
        mem_normalizer_of_isComponentOf_of_orderOf hHA hL htH ht
      have hLt : ∀ L ∈ 𝒦, L ≤ ⁅L, Subgroup.zpowers t⁆ := by
        intro L hL
        rcases commutator_eq_bot_or_le_of_isComponentOf hL.1
            (Subgroup.zpowers_le.mpr (htL L hL.1)) with h | h
        · exfalso
          apply hL.2
          rw [Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq'] at h
          exact h
        · exact h
      set U := sSup 𝒦 with hUdef
      have hUE : U ≤ componentLayerOf H :=
        sSup_le fun L hL => le_sSup (s := {E : Subgroup G | IsComponentOf E H}) hL.1
      have hU1 : U ≠ ⊥ := fun h => Bender37.ne_bot_of_isComponentOf hL₀
        (le_bot_iff.mp (h ▸ le_sSup (s := 𝒦) ⟨hL₀, hL₀t⟩))
      have hUF : U ≤ generalizedFittingSubgroupOf H := hUE.trans le_sup_right
      have hFN : generalizedFittingSubgroupOf H ≤ Subgroup.normalizer (U : Set G) :=
        fun x hx => mem_normalizer_sSup fun L hL =>
          Bender37.generalizedFitting_le_normalizer_component hL.1 hx
      have hUsn : (U.subgroupOf (generalizedFittingSubgroupOf H)).IsSubnormal :=
        isSubnormal_subgroupOf_of_le_normalizer hUF hFN
      have hUtN : t ∈ Subgroup.normalizer (U : Set G) :=
        mem_normalizer_sSup fun L hL => htL L hL.1
      have hmap : ∀ g ∈ Subgroup.centralizer ({t} : Set G), ∀ L ∈ 𝒦,
          L.map (MulAut.conj g).toMonoidHom ∈ 𝒦 := by
        intro g hg L hL
        refine ⟨fstar_isComponentOf_conjugateSubgroup_of_mem hL.1 g (hCH hg), fun h => hL.2 ?_⟩
        have h' := Subgroup.map_mono (f := (MulAut.conj g⁻¹).toMonoidHom) h
        rwa [map_conj_map_conj_inv, map_conj_eq_self_of_mem (Subgroup.inv_mem _ hg)] at h'
      have hUC : Subgroup.centralizer ({t} : Set G) ≤ Subgroup.normalizer (U : Set G) :=
        fun c hc => mem_normalizer_sSup_of_map_mem (hmap c hc) (hmap c⁻¹ (Subgroup.inv_mem _ hc))
      refine ⟨U, bender1970_3_1_i hG ht hH hU1 hUF hUsn hUC, ?_, ?_⟩
      · exact hUE.trans ((componentLayerOf_le_centralizer_fitting H).trans
          (Subgroup.centralizer_le (hVvP.trans (qCoreOf_le_fittingSubgroupOf H p hp))))
      · exact le_antisymm (commutator_zpowers_le_of_mem_normalizer hUtN)
          (sSup_le fun L hL => (hLt L hL).trans (Subgroup.commutator_mono (le_sSup hL) le_rfl))
    ·
      push Not at hF
      obtain ⟨q, hq, hqt⟩ := hF
      have hqp : q ≠ p := fun h => hqt (h ▸ htP)
      have hq2 : q ≠ 2 := by
        rintro rfl
        exact hqt (qCoreOf_two_le_centralizer hG ht htH)
      have htN : t ∈ Subgroup.normalizer (qCoreOf H q : Set G) :=
        le_normalizer_of_isNormalIn (qCoreOf_normal_in H q) htH
      set U := ⁅qCoreOf H q, Subgroup.zpowers t⁆ with hUdef
      have hUO : U ≤ qCoreOf H q := commutator_zpowers_le_of_mem_normalizer htN
      have hU1 : U ≠ ⊥ := by
        intro h
        apply hqt
        rw [hUdef, Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq'] at h
        exact h
      have hUF : U ≤ generalizedFittingSubgroupOf H :=
        hUO.trans ((qCoreOf_le_fittingSubgroupOf H q hq).trans le_sup_left)
      have hUsn : (U.subgroupOf (generalizedFittingSubgroupOf H)).IsSubnormal :=
        isSubnormal_subgroupOf_trans hUO
          (isSubnormal_subgroupOf_of_le_normalizer hUO (Subgroup.normalizer_commutator_ge_left _ _))
          (isSubnormal_subgroupOf_of_isNormalIn (qCoreOf_isNormalIn_generalizedFitting H hq))
      have hUC : Subgroup.centralizer ({t} : Set G) ≤ Subgroup.normalizer (U : Set G) := by
        intro c hc
        refine mem_normalizer_commutator
          (le_normalizer_of_isNormalIn (qCoreOf_normal_in H q) (hCH hc))
          (Subgroup.centralizer_le_normalizer _ ?_)
        rw [centralizer_zpowers_eq']
        exact hc
      have hcop : Nat.Coprime (Nat.card (Subgroup.zpowers t)) (Nat.card (qCoreOf H q)) := by
        have : Fact q.Prime := ⟨hq⟩
        obtain ⟨k, hk⟩ := (qCoreOf_isPGroup H q).exists_card_eq
        rw [Nat.card_zpowers, ht, hk]
        exact Nat.Coprime.pow_right k ((Nat.coprime_primes Nat.prime_two hq).mpr (Ne.symm hq2))
      refine ⟨U, bender1970_3_1_i hG ht hH hU1 hUF hUsn hUC, ?_, ?_⟩
      · exact hUO.trans ((qCoreOf_centralizer_of_ne H hp hq (Ne.symm hqp)).trans
          (Subgroup.centralizer_le hVvP))
      · exact le_antisymm (commutator_zpowers_le_of_mem_normalizer (hUC htC))
          (commutator_le_commutator_commutator _ _ (Subgroup.zpowers_le.mpr htN) hcop)
  have hVvA := bender1970_3_1_ii hG ht hH hVv1 hVvF hVvsn hVvt hUA hUV hUt
  have hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H)) := by
    by_contra hlt
    push Not at hlt
    have : Fact p.Prime := ⟨hp⟩
    have hvF : v ∈ generalizedFittingSubgroupOf H := hVvF (Subgroup.mem_zpowers v)
    have hpπ : p ∈ primesOfOrder (generalizedFittingSubgroupOf H) := by
      show p ∈ (Nat.card (generalizedFittingSubgroupOf H)).primeFactors
      rw [Nat.mem_primeFactors]
      refine ⟨hp, ?_, Nat.card_pos.ne'⟩
      obtain ⟨k, hk⟩ := (qCoreOf_isPGroup H p).exists_card_eq
      have h1 : orderOf v ∣ p ^ k := by
        rw [← hk]
        exact Subgroup.orderOf_dvd_natCard _ hv
      obtain ⟨m, -, hm⟩ := (Nat.dvd_prime_pow hp).mp h1
      have hm0 : m ≠ 0 := by
        rintro rfl
        rw [pow_zero, orderOf_eq_one_iff] at hm
        exact hv1 hm
      exact (dvd_pow_self p hm0).trans (hm ▸ Subgroup.orderOf_dvd_natCard _ hvF)
    have hfin : (primesOfOrder (generalizedFittingSubgroupOf H)).Finite :=
      (Nat.card (generalizedFittingSubgroupOf H)).primeFactors.finite_toSet
    have hsub : primesOfOrder (generalizedFittingSubgroupOf H) ⊆ {p} := by
      intro r hr
      rw [Nat.card_coe_set_eq] at hlt
      exact Set.mem_singleton_iff.mpr ((Set.ncard_le_one hfin).mp (by omega) r hr p hpπ)
    have hFp : IsPGroup p (generalizedFittingSubgroupOf H) :=
      isPGroup_of_primesOfOrder_subset hp hsub
    have hFn := generalizedFittingSubgroupOf_isNormalIn H
    apply htF
    refine (le_qCoreOf_of_normal_isPGroup H _ p hFn.1 ?_ hFp).trans htP
    exact (Subgroup.normal_subgroupOf_iff_le_normalizer hFn.1).mpr (le_normalizer_of_isNormalIn hFn)
  exact (centralizer_singleton_le_normalizer_zpowers v).trans (hVvA.2.2.1 hπ)

theorem bender1970_3_7
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (htP : qCoreOf H p ≤ Subgroup.centralizer ({t} : Set G)) {V : Subgroup G}
    (hVP : V ≤ qCoreOf H p) (hVel : CFSG.Open.IsElemAbelian p V) (hV3 : 3 ≤ rank V)
    {v : G} (hv : v ∈ V) (hv1 : v ≠ 1) : Subgroup.centralizer ({v} : Set G) ≤ H := by
  by_cases htF : generalizedFittingSubgroupOf H ≤ Subgroup.centralizer ({t} : Set G)
  · have hVp : IsPGroup p V := (qCoreOf_isPGroup H p).to_le hVP
    have hcard : p ^ 3 ≤ Nat.card V := by
      rw [rank_eq_pRank_of_isPGroup hp hVp] at hV3
      obtain ⟨E, hEV, -, hE⟩ := CFSG.SectionRank.exists_pRank hp.one_lt V
      calc p ^ 3 ≤ p ^ CFSG.Open.pRank p V := Nat.pow_le_pow_right hp.pos hV3
        _ = Nat.card E := hE.symm
        _ ≤ Nat.card V := Subgroup.card_le_of_le hEV
    exact bender1970_3_7_of_le_centralizer hG ht (isCoatom_of_mem_benderM hH)
      (centralizer_le_of_mem_benderM hH) hp hp2 htP htF hVP hVel.1 hVel.2 hcard hv hv1
  · exact bender1970_3_7_of_not_le_centralizer hG ht hH hp htP htF (hVP hv) hv1

end CFSG.Walter
