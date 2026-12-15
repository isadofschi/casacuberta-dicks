/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S3/CoreExchange.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.LocalComponents
public import CFSG.LocalAnalysis.SectionRank.Ccomm.ElementaryAut
public import CFSG.LocalAnalysis.SectionRank.Ccomm.RankTwo
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PStability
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
public import CFSG.Walter.Bender1970.S1.GLTwo
public import CFSG.Walter.Bender1970.S1.PCoreRankTwo
public import CFSG.Walter.Bender1970.S1.Rank
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.Generation
public import CFSG.Walter.Bender1970.S2.OddCentralizerSubgroup
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S3.ABar
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.Coprime
public import CFSG.Walter.Bender1970.S3.CoreExchangeTools
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.HyperplaneCentralizer
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.PGroupFStar
public import CFSG.Walter.Bender1970.S3.Setup
public import CFSG.Walter.Bender1970.S3.Tools
public import CFSG.Walter.Bender1970.S3.Transitivity
public import CFSG.Walter.Bender1970.S3.TransitivityMain
public import CFSG.Walter.Bender1970.S3.TransitivitySetup
public import CFSG.Walter.Bender1970.S3.TransitivityTools
public import CFSG.Walter.Defs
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

@[expose] def Bender39Conditions (t : G) (H T V : Subgroup G) (p : ℕ) : Prop :=
  (Subgroup.centralizer (V : Set G) ≤ H ∧ ⁅V, Subgroup.zpowers t⁆ = V) ∨
  ((∀ v ∈ V, v ≠ 1 → t ∈ Subgroup.centralizer ({v} : Set G) ∧
      Subgroup.centralizer ({v} : Set G) ≤ H) ∧ CFSG.Open.IsElemAbelian p V ∧
    Nat.card V = p ^ 2) ∨
  (t ∈ Subgroup.centralizer (V : Set G) ∧ Subgroup.centralizer (V : Set G) ≤ H ∧
    ∃ W ≤ T, IsKleinFour W ∧ ∀ w ∈ W, w ≠ 1 → Subgroup.centralizer ({w} : Set G) ≤ H)

omit [Finite G] in
theorem Bender39Conditions.centralizer_le {t : G} {H T V : Subgroup G} {p : ℕ}
    (h : Bender39Conditions t H T V p) (hp : 1 < p) :
    Subgroup.centralizer (V : Set G) ≤ H := by
  rcases h with ⟨hCV, -⟩ | ⟨hVv, -, hVcard⟩ | ⟨-, hCV, -⟩
  · exact hCV
  · have hV1 : V ≠ ⊥ := by
      intro h
      rw [h, Subgroup.card_bot] at hVcard
      have := Nat.one_lt_pow (by norm_num : 2 ≠ 0) hp
      omega
    obtain ⟨v, hv1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp hV1
    exact (Subgroup.centralizer_le (Set.singleton_subset_iff.mpr v.2)).trans
      (hVv v v.2 fun h => hv1 (Subtype.ext h)).2
  · exact hCV

omit [Finite G] in
theorem Bender39Conditions.ne_bot {t : G} {H T V : Subgroup G} {p : ℕ}
    (h : Bender39Conditions t H T V p) (hp : 1 < p) (hH : H ≠ ⊤) : V ≠ ⊥ := by
  intro hV
  apply hH
  rw [eq_top_iff]
  have := h.centralizer_le hp
  have h1 : Subgroup.centralizer ((⊥ : Subgroup G) : Set G) = ⊤ := by
    ext x
    simp [Subgroup.mem_centralizer_iff]
  rw [hV, h1] at this
  exact this

theorem qCoreOf_two_le_sylow {M : Subgroup G} (T : Sylow 2 G) (hTM : (T : Subgroup G) ≤ M) :
    qCoreOf M 2 ≤ T := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h := T.isPGroup.to_sup_of_normal_right' (qCoreOf_isPGroup M 2)
    (hTM.trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in M 2)))
  have heq := T.maximal_isPGroup.eq_of_le h le_sup_left
  exact le_sup_right.trans heq.ge

omit [Finite G] in
theorem exists_sylow_mem {X : Subgroup G} {t : G} (htX : t ∈ X) (ht : orderOf t = 2) :
    ∃ T : Sylow 2 X, (⟨t, htX⟩ : X) ∈ (T : Subgroup X) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have htp : IsPGroup 2 (Subgroup.zpowers (⟨t, htX⟩ : X)) :=
    IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, Subgroup.orderOf_mk, ht, pow_one])
  obtain ⟨T, hT⟩ := htp.exists_le_sylow
  exact ⟨T, hT (Subgroup.mem_zpowers _)⟩

theorem mem_primesOfOrder_of_qCoreOf_ne_bot {M : Subgroup G} {p : ℕ} (hp : p.Prime)
    (hQ : qCoreOf M p ≠ ⊥) : p ∈ primesOfOrder (generalizedFittingSubgroupOf M) := by
  have : Fact p.Prime := ⟨hp⟩
  show p ∈ (Nat.card (generalizedFittingSubgroupOf M)).primeFactors
  rw [Nat.mem_primeFactors]
  refine ⟨hp, ?_, Nat.card_pos.ne'⟩
  have : Nontrivial (qCoreOf M p) := (Subgroup.nontrivial_iff_ne_bot _).mpr hQ
  obtain ⟨n, hn, hcard⟩ := (IsPGroup.nontrivial_iff_card (qCoreOf_isPGroup M p)).mp inferInstance
  have h1 : p ∣ Nat.card (qCoreOf M p) := hcard ▸ dvd_pow_self p hn.ne'
  exact h1.trans (Subgroup.card_dvd_of_le
    ((qCoreOf_le_fittingSubgroupOf M p hp).trans le_sup_left))

theorem two_le_card_primes_of_benderM
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) {s : G} (hs : orderOf s = 2) {M : Subgroup G}
    (hM : M ∈ benderM s) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H)))
    (hQ : qCoreOf M p ≠ ⊥) : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf M)) := by
  by_contra hlt
  push Not at hlt
  have hpπ := mem_primesOfOrder_of_qCoreOf_ne_bot hp hQ
  have hfin : (primesOfOrder (generalizedFittingSubgroupOf M)).Finite :=
    (Nat.card (generalizedFittingSubgroupOf M)).primeFactors.finite_toSet
  have hsub : primesOfOrder (generalizedFittingSubgroupOf M) ⊆ {p} := by
    intro r hr
    rw [Nat.card_coe_set_eq] at hlt
    exact Set.mem_singleton_iff.mpr ((Set.ncard_le_one hfin).mp (by omega) r hr p hpπ)
  have hFH := bender1970_3_6 hG hs hM hp hp2 (isPGroup_of_primesOfOrder_subset hp hsub) ht hH
  have := card_primesOfOrder_le_one_of_isPGroup hp hFH
  omega

theorem pResidualOf_ne_bot_of_benderM
    (hG : BenderCounterexample G) {t : G}
    (ht : orderOf t = 2) {H : Subgroup G} (hH : H ∈ benderM t) {s : G} (hs : orderOf s = 2)
    {M : Subgroup G} (hM : M ∈ benderM s) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H))) :
    pResidualOf (generalizedFittingSubgroupOf M) p ≠ ⊥ := by
  intro h
  have hFM := isPGroup_of_pResidualOf_eq_bot _ p hp h
  have hFH := bender1970_3_6 hG hs hM hp hp2 hFM ht hH
  have := card_primesOfOrder_le_one_of_isPGroup hp hFH
  omega

theorem not_dvd_card_qCoreOf {M : Subgroup G} {p q : ℕ} (hp : p.Prime) (hq : q.Prime)
    (hqp : q ≠ p) : ¬ p ∣ Nat.card (qCoreOf M q) := by
  have : Fact q.Prime := ⟨hq⟩
  intro h
  obtain ⟨k, hk⟩ := (qCoreOf_isPGroup M q).exists_card_eq
  rw [hk] at h
  exact hqp ((Nat.prime_dvd_prime_iff_eq hp hq).mp (hp.dvd_of_dvd_pow h)).symm

theorem pResidualOf_le_of_bender39Conditions
    (hG : BenderCounterexample G) {t : G}
    (ht : orderOf t = 2) {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G)
    (htT : t ∈ (T : Subgroup G)) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) {V : Subgroup G}
    (hVP : V ≤ qCoreOf H p) {s : G} (hsT : s ∈ (T : Subgroup G)) {M : Subgroup G}
    (hM : M ∈ benderM s) (hVM : V ≤ M) (habc : Bender39Conditions t H T V p) :
    pResidualOf (generalizedFittingSubgroupOf M) p ≤ H := by
  have hMco := isCoatom_of_mem_benderM hM
  have hCH := centralizer_le_of_mem_benderM hH
  have hTH : (T : Subgroup G) ≤ H := hG.sylow_le_of_mem_benderM T htT hH
  have hTM : (T : Subgroup G) ≤ M := hG.sylow_le_of_mem_benderM T hsT hM
  have htM : t ∈ M := hTM htT
  have hMA : IsAStar M := hG.isAStar_of_isCoatom hMco
  have hVU : V ≤ Subgroup.centralizer ({t} : Set G) →
      V ≤ oddCoreOf (CFSG.fittingSubgroupOf (M ⊓ Subgroup.centralizer ({t} : Set G))) := by
    intro hVt
    have hVodd : Odd (Nat.card V) := by
      have : Fact p.Prime := ⟨hp⟩
      obtain ⟨k, hk⟩ := ((qCoreOf_isPGroup H p).to_le hVP).exists_card_eq
      rw [hk]
      exact (hp.odd_of_ne_two hp2).pow
    have hVF : V ≤ oddCoreOf (CFSG.fittingSubgroupOf H) :=
      le_oddCoreOf_of_odd (CFSG.fittingSubgroupOf_isNilpotent H)
        (hVP.trans (qCoreOf_le_fittingSubgroupOf H p hp)) hVodd
    exact (le_inf hVF (le_inf hVM hVt)).trans (oddCoreOf_fitting_inf_le (inf_le_right.trans hCH))
  refine (pResidualOf_generalizedFitting_le M hp).trans ?_
  rcases habc with ⟨hCV, hVt⟩ | ⟨hVv, hVel, hVcard⟩ | ⟨htV, hCV, W, hWT, hW, hWC⟩
  ·
    have h24 : ⁅qCoreOf H p ⊓ M, Subgroup.zpowers t⁆ ≤ qCoreOf M p :=
      bender1970_2_4_pGroup_subgroup hMA htM ht hp hp2 inf_le_right
        ((qCoreOf_isPGroup H p).to_le inf_le_left) fun c hc =>
          mem_normalizer_inf (le_normalizer_of_isNormalIn (qCoreOf_normal_in H p) (hCH hc.2))
            (Subgroup.le_normalizer hc.1)
    have hVQ : V ≤ qCoreOf M p := by
      rw [← hVt]
      exact (Subgroup.commutator_mono (le_inf hVP hVM) le_rfl).trans h24
    refine le_trans ?_ hCV
    refine sup_le (sSup_le ?_) ?_
    · rintro _ ⟨q, hq, hqp, rfl⟩
      exact (qCoreOf_centralizer_of_ne M hp hq (Ne.symm hqp)).trans (Subgroup.centralizer_le hVQ)
    · exact (componentLayerOf_le_centralizer_fitting M).trans
        (Subgroup.centralizer_le (hVQ.trans (qCoreOf_le_fittingSubgroupOf M p hp)))
  ·
    have hVt : V ≤ Subgroup.centralizer ({t} : Set G) := by
      intro v hv
      by_cases hv1 : v = 1
      · rw [hv1]
        exact Subgroup.one_mem _
      · have h := (hVv v hv hv1).1
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at h ⊢
        exact h.symm
    have hVcyc : ¬ IsCyclic V := by
      intro hcyc
      have h1 : Monoid.exponent V ∣ p :=
        Monoid.exponent_dvd_of_forall_pow_eq_one fun x => Subtype.ext (hVel.2 x x.2)
      rw [IsCyclic.exponent_eq_card, hVcard] at h1
      have := Nat.le_of_dvd hp.pos h1
      have := hp.one_lt
      nlinarith
    refine sup_le (sSup_le ?_) (sSup_le fun L hL => ?_)
    · rintro _ ⟨q, hq, hqp, rfl⟩
      refine (le_iSup_inf_centralizer hp hVel.1 hVel.2 (by rw [hVcard])
        (hVM.trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in M q)))
        (not_dvd_card_qCoreOf hp hq hqp)).trans ?_
      exact iSup₂_le fun v hv => iSup_le fun hv1 => inf_le_right.trans (hVv v hv hv1).2
    · obtain ⟨u, huV, hu1, hLu⟩ :=
        exists_ne_one_mem_centralizer_of_isComponentOf hMA htM ht (hVU hVt) hVcyc hL
      exact hLu.trans (hVv u huV hu1).2
  ·
    have hVt : V ≤ Subgroup.centralizer ({t} : Set G) := by
      intro v hv
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact (Subgroup.mem_centralizer_iff.mp htV) v hv
    have hWcomm : IsMulCommutative W :=
      ⟨⟨fun a b => mul_comm_of_exponent_two hW.exponent_two a b⟩⟩
    have hWexp : ∀ x ∈ W, x ^ 2 = 1 := fun x hx => by
      have h := Monoid.pow_exponent_eq_one (⟨x, hx⟩ : W)
      rw [hW.exponent_two] at h
      exact congrArg Subtype.val h
    have hWcard : 2 ^ 2 ≤ Nat.card W := by rw [hW.card_four]; norm_num
    have hWM : W ≤ M := hWT.trans hTM
    refine sup_le (sSup_le ?_) (sSup_le fun L hL => ?_)
    · rintro _ ⟨q, hq, hqp, rfl⟩
      by_cases hq2 : q = 2
      · subst hq2
        exact (qCoreOf_two_le_sylow T hTM).trans hTH
      · refine (le_iSup_inf_centralizer Nat.prime_two hWcomm hWexp hWcard
          (hWM.trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in M q)))
          (not_dvd_card_qCoreOf Nat.prime_two hq hq2)).trans ?_
        exact iSup₂_le fun w hw => iSup_le fun hw1 => inf_le_right.trans (hWC w hw hw1)
    · by_cases hL2 : IsTypeL2Even (L ⧸ Subgroup.center L) ∨ IsTypeJR (L ⧸ Subgroup.center L)
      · obtain ⟨T', hT'⟩ := exists_sylow_mem htM ht
        obtain ⟨-, -, hE⟩ := bender1970_2_5_subgroup hMA htM ht T' hT' rfl
        obtain ⟨-, -, -, hiii⟩ := hE L hL
        exact (Subgroup.le_centralizer_iff.mp ((hVU hVt).trans (hiii hL2))).trans hCV
      · push Not at hL2
        rw [bender1970_2_6_subgroup hMA hWM hW hL hL2.1]
        exact iSup₂_le fun w hw => iSup_le fun hw1 => inf_le_right.trans (hWC w hw hw1)

theorem bender1970_3_9_cores_aux
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G))
    {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) {V : Subgroup G} (hVP : V ≤ qCoreOf H p)
    {s : G} (hs : orderOf s = 2) (hsT : s ∈ (T : Subgroup G)) {M : Subgroup G}
    (hM : M ∈ benderM s)
    (hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H))) (hVM : V ≤ M)
    (habc : Bender39Conditions t H T V p) :
    pResidualOf (generalizedFittingSubgroupOf M) p ≤ H ∧ qCoreOf H p ≤ M ∧
      pResidualOf (generalizedFittingSubgroupOf M) p ≤
        Subgroup.centralizer (qCoreOf H p : Set G) := by
  have := hG.isSimpleGroup
  have : Fact p.Prime := ⟨hp⟩
  set P := qCoreOf H p with hPdef
  set Q := qCoreOf M p with hQdef
  set K := pResidualOf (generalizedFittingSubgroupOf M) p with hKdef
  have hHco := isCoatom_of_mem_benderM hH
  have hMco := isCoatom_of_mem_benderM hM
  have hCM := centralizer_le_of_mem_benderM hM
  have hTH : (T : Subgroup G) ≤ H := hG.sylow_le_of_mem_benderM T htT hH
  have hsH : s ∈ H := hTH hsT
  have hsM : s ∈ M := mem_of_mem_benderM hM
  have hMA : IsAStar M := hG.isAStar_of_isCoatom hMco
  have hV1 : V ≠ ⊥ := habc.ne_bot hp.one_lt hHco.1
  have hCV : Subgroup.centralizer (V : Set G) ≤ H := habc.centralizer_le hp.one_lt
  have hPp : IsPGroup p P := qCoreOf_isPGroup H p
  have hQp : IsPGroup p Q := qCoreOf_isPGroup M p
  have hPN : H ≤ Subgroup.normalizer (P : Set G) :=
    le_normalizer_of_isNormalIn (qCoreOf_normal_in H p)
  have hQN : M ≤ Subgroup.normalizer (Q : Set G) :=
    le_normalizer_of_isNormalIn (qCoreOf_normal_in M p)
  have hKH : K ≤ H := pResidualOf_le_of_bender39Conditions hG ht hH T htT hp hp2 hVP hsT hM hVM habc
  have hKn : IsNormalIn K M := pResidualOf_generalizedFitting_isNormalIn M p
  have hKQ : K ≤ Subgroup.centralizer (Q : Set G) :=
    pResidualOf_generalizedFitting_le_centralizer M hp
  have hKK : pResidualOf K p = K := pResidualOf_pResidualOf _ p hp
  have hKPM : ⁅K, P ⊓ M⁆ = ⊥ := by
    refine commutator_eq_bot_of_pResidual hp hKK
      (inf_le_right.trans (le_normalizer_of_isNormalIn hKn)) (hKH.trans hPN) inf_le_left
      (hPp.to_le inf_le_right) ?_
    have hKPn : ((K ⊓ P).subgroupOf K).Normal :=
      (Subgroup.normal_subgroupOf_iff_le_normalizer inf_le_left).mpr fun k hk =>
        mem_normalizer_inf (Subgroup.le_normalizer hk) (hPN (hKH hk))
    have h1 : K ⊓ P ≤ qCoreOf K p :=
      le_qCoreOf_of_normal_isPGroup K (K ⊓ P) p inf_le_left hKPn (hPp.to_le inf_le_right)
    have hOKn : IsNormalIn (qCoreOf K p) M :=
      map_characteristic_isNormalIn_of_isNormalIn (pCore p K) inferInstance hKn
    have h2 : qCoreOf K p ≤ Q :=
      le_qCoreOf_of_normal_isPGroup M (qCoreOf K p) p hOKn.1
        ((Subgroup.normal_subgroupOf_iff_le_normalizer hOKn.1).mpr
          (le_normalizer_of_isNormalIn hOKn)) (qCoreOf_isPGroup K p)
    exact (h1.trans h2).trans (Subgroup.le_centralizer_iff.mp hKQ)
  have hPMK : ⁅P ⊓ M, K⁆ = ⊥ := by rw [Subgroup.commutator_comm]; exact hKPM
  set ZQ := Q ⊓ Subgroup.centralizer (Q : Set G) with hZQdef
  set Z := ZQ ⊓ Subgroup.centralizer ((P ⊓ M : Subgroup G) : Set G) with hZdef
  have hVPM : V ≤ P ⊓ M := le_inf hVP hVM
  have hZQn : IsNormalIn ZQ M := ⟨inf_le_left.trans (qCoreOf_normal_in M p).1, fun m hm z hz =>
    (Subgroup.mem_normalizer_iff.mp (mem_normalizer_inf (hQN hm)
      (Bender35.mem_normalizer_centralizer (hQN hm))) z).mp hz⟩
  have hZM : Subgroup.centralizer (Z : Set G) ≤ M := by
    by_cases hr : rank Q ≤ 2
    · have hPMQ : P ⊓ M ≤ Q :=
        bender1970_1_4 hMA.1 hp inf_le_right (hPp.to_le inf_le_left) hr hPMK
      have hQ1 : Q ≠ ⊥ := fun h => hV1 (le_bot_iff.mp (h ▸ hVPM.trans hPMQ))
      have hZQ1 : ZQ ≠ ⊥ := inf_centralizer_ne_bot_of_isPGroup hp hQp hQp Subgroup.le_normalizer hQ1
      have hZQZ : ZQ ≤ Z := le_inf le_rfl fun x hx => Subgroup.centralizer_le hPMQ hx.2
      exact (Subgroup.centralizer_le hZQZ).trans ((Subgroup.centralizer_le_normalizer _).trans
        (hG.normalizer_eq_of_isNormalIn hMco hZQn hZQ1).le)
    · push Not at hr
      have hQ1 : Q ≠ ⊥ := by
        intro h
        have : rank Q ≤ 1 :=
          rank_le_one_of_card_le hp hQp (by rw [h, Subgroup.card_bot]; exact hp.one_lt.le)
        omega
      have hZQ1 : ZQ ≠ ⊥ := inf_centralizer_ne_bot_of_isPGroup hp hQp hQp Subgroup.le_normalizer hQ1
      have hPMZQ : P ⊓ M ≤ Subgroup.normalizer (ZQ : Set G) :=
        inf_le_right.trans (le_normalizer_of_isNormalIn hZQn)
      have hZ1 : Z ≠ ⊥ :=
        inf_centralizer_ne_bot_of_isPGroup hp (hPp.to_le inf_le_left) (hQp.to_le inf_le_left)
          hPMZQ hZQ1
      have hZQ : Z ≤ Q := inf_le_left.trans inf_le_left
      by_cases hsQ : Q ≤ Subgroup.centralizer ({s} : Set G)
      ·
        have hZp : IsPGroup p Z := hQp.to_le hZQ
        have : Nontrivial Z := (Subgroup.nontrivial_iff_ne_bot Z).mpr hZ1
        obtain ⟨n, hn, hcard⟩ := (IsPGroup.nontrivial_iff_card hZp).mp inferInstance
        obtain ⟨z, hz⟩ := exists_prime_orderOf_dvd_card' (G := Z) p
          (by rw [hcard]; exact dvd_pow_self p hn.ne')
        have hzo : orderOf (z : G) = p := by rw [Subgroup.orderOf_coe, hz]
        obtain ⟨E, hEQ, hE, hEcard⟩ := exists_isElemAbelian_of_le_rank hp hQp (k := 3) hr
        have hzE : CFSG.Open.IsElemAbelian p (Subgroup.zpowers (z : G)) := by
          refine ⟨⟨⟨fun a b => Subtype.ext ?_⟩⟩, fun y hy => ?_⟩
          · obtain ⟨i, hi⟩ := Subgroup.mem_zpowers_iff.mp a.2
            obtain ⟨j, hj⟩ := Subgroup.mem_zpowers_iff.mp b.2
            rw [Subgroup.coe_mul, Subgroup.coe_mul, ← hi, ← hj]
            exact (Commute.zpow_zpow_self (z : G) i j).eq
          · obtain ⟨i, rfl⟩ := Subgroup.mem_zpowers_iff.mp hy
            rw [← zpow_natCast, ← zpow_mul, mul_comm, zpow_mul, zpow_natCast, ← hzo,
              pow_orderOf_eq_one, one_zpow]
        have hEz : E ≤ Subgroup.centralizer ((Subgroup.zpowers (z : G) : Subgroup G) : Set G) := by
          rw [centralizer_zpowers_eq']
          intro e he
          rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
          exact (Subgroup.mem_centralizer_iff.mp z.2.1.2) e (hEQ he)
        have hV₀ := isElemAbelian_sup hE hzE hEz
        have hV₀Q : E ⊔ Subgroup.zpowers (z : G) ≤ Q :=
          sup_le hEQ (Subgroup.zpowers_le.mpr (hZQ z.2))
        have hV₀3 : 3 ≤ rank (E ⊔ Subgroup.zpowers (z : G)) := by
          obtain ⟨k, hk⟩ := (hQp.to_le hEQ).exists_card_eq
          have hk3 : 3 ≤ k := by
            rw [hk] at hEcard
            exact (Nat.pow_le_pow_iff_right hp.one_lt).mp hEcard
          exact hk3.trans (le_rank hp le_sup_left hE hk)
        have hz1 : (z : G) ≠ 1 := by
          intro h
          rw [h, orderOf_one] at hzo
          exact hp.one_lt.ne hzo
        have h37 := bender1970_3_7 hG hs hM hp hp2 hsQ hV₀Q hV₀ hV₀3
          ((le_sup_right : Subgroup.zpowers (z : G) ≤ _) (Subgroup.mem_zpowers _)) hz1
        exact (Subgroup.centralizer_le (Set.singleton_subset_iff.mpr z.2)).trans h37
      ·
        have hpt : ⁅Subgroup.zpowers s, Q⁆ ≠ ⊥ := by
          intro h
          apply hsQ
          rw [commutator_zpowers_eq_bot_iff] at h
          intro x hx
          rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
          exact h x hx
        obtain ⟨Pbar, hPbarQ, hPbarC, hPbart, hPbarA⟩ := bender1970_3_5 hG hs hM hp hpt
        have hsC : s ∈ Subgroup.centralizer ({s} : Set G) :=
          CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
        have hsN : s ∈ Subgroup.normalizer (Pbar : Set G) := hPbarC hsC
        set U := ⁅Pbar, Subgroup.zpowers s⁆ with hUdef
        have hU1 : U ≠ ⊥ := by rw [hUdef, Subgroup.commutator_comm]; exact hPbart
        have hUA : U ∈ benderABar M :=
          hPbarA U (commutator_zpowers_le_of_mem_normalizer hsN) hU1
            (mem_normalizer_commutator hsN (Subgroup.le_normalizer (Subgroup.mem_zpowers s)))
        have hcop : Nat.Coprime (Nat.card (Subgroup.zpowers s)) (Nat.card Pbar) := by
          obtain ⟨k, hk⟩ := (hQp.to_le hPbarQ).exists_card_eq
          rw [Nat.card_zpowers, hs, hk]
          exact Nat.Coprime.pow_right k ((Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2))
        have hUt : ⁅U, Subgroup.zpowers s⁆ = U :=
          le_antisymm (commutator_zpowers_le_of_mem_normalizer
            (mem_normalizer_commutator hsN (Subgroup.le_normalizer (Subgroup.mem_zpowers s))))
            (commutator_le_commutator_commutator _ _ (Subgroup.zpowers_le.mpr hsN) hcop)
        have hUZ : U ≤ Subgroup.centralizer (Z : Set G) := by
          rw [Subgroup.le_centralizer_iff]
          exact (inf_le_left.trans inf_le_right).trans (Subgroup.centralizer_le
            ((commutator_zpowers_le_of_mem_normalizer hsN).trans hPbarQ))
        obtain ⟨hZF, hZsn⟩ := Bender35.le_and_isSubnormal hp hZQ
        have hsPM : s ∈ Subgroup.normalizer ((P ⊓ M : Subgroup G) : Set G) :=
          mem_normalizer_inf (hPN hsH) (Subgroup.le_normalizer hsM)
        have hsZ : s ∈ Subgroup.normalizer (Z : Set G) :=
          mem_normalizer_inf (mem_normalizer_inf (hQN hsM)
            (Bender35.mem_normalizer_centralizer (hQN hsM)))
            (Bender35.mem_normalizer_centralizer hsPM)
        have hZA := bender1970_3_1_ii hG hs hM hZ1 hZF hZsn hsZ hUA hUZ hUt
        have hπM := two_le_card_primes_of_benderM hG ht hH hs hM hp hp2 hπ hQ1
        exact (Subgroup.centralizer_le_normalizer _).trans (hZA.2.2.1 hπM)
  have hZQH : Z ≤ Q ⊓ H :=
    le_inf (inf_le_left.trans inf_le_left)
      (inf_le_right.trans ((Subgroup.centralizer_le hVPM).trans hCV))
  have hCQH : Subgroup.centralizer ((Q ⊓ H : Subgroup G) : Set G) ≤ M :=
    (Subgroup.centralizer_le hZQH).trans hZM
  have hKP : Centralizes K P := by
    refine bender1970_1_1_thompson p hp (Q ⊓ H) K P (hQp.to_le inf_le_left) hPp hKK
      (inf_le_right.trans hPN) (hKH.trans hPN) ?_ ?_
    · rw [Subgroup.commutator_eq_bot_iff_le_centralizer]
      exact inf_le_left.trans (Subgroup.le_centralizer_iff.mp hKQ)
    · exact le_bot_iff.mp (hPMK ▸ Subgroup.commutator_mono (inf_le_inf_left _ hCQH) le_rfl)
  have hK1 : K ≠ ⊥ := pResidualOf_ne_bot_of_benderM hG ht hH hs hM hp hp2 hπ
  have hNK : Subgroup.normalizer (K : Set G) = M := hG.normalizer_eq_of_isNormalIn hMco hKn hK1
  exact ⟨hKH, (Subgroup.le_centralizer_iff.mp hKP).trans
    ((Subgroup.centralizer_le_normalizer _).trans hNK.le), hKP⟩

theorem bender1970_3_9_cores
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G))
    {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) {V : Subgroup G} (hVP : V ≤ qCoreOf H p)
    {s : G} (hs : orderOf s = 2) (hsT : s ∈ (T : Subgroup G)) {M : Subgroup G}
    (hM : M ∈ benderM s)
    (hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H))) (hVM : V ≤ M)
    (habc : Bender39Conditions t H T V p) :
    pResidualOf (generalizedFittingSubgroupOf M) p ≤ H ∧ qCoreOf H p ≤ M :=
  (bender1970_3_9_cores_aux hG ht hH T htT hp hp2 hVP hs hsT hM hπ hVM habc).imp_right And.left

end CFSG.Walter
