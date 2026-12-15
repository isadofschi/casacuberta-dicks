/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S3/CoreExchangeRank.lean`.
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
import CFSG.GroupTheory.ElementaryAbelianTransport
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.SectionRank.Ccomm.ElementaryAut
public import CFSG.LocalAnalysis.SectionRank.Ccomm.RankTwo
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PGroup.Omega
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CardSupOfDisjointNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.ComponentLayerPerfect
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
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
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S2.Subnormal
public import CFSG.Walter.Bender1970.S3.ABar
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.CoreExchange
public import CFSG.Walter.Bender1970.S3.CoreExchangeTools
public import CFSG.Walter.Bender1970.S3.Extraspecial
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.HyperplaneCentralizer
public import CFSG.Walter.Bender1970.S3.PCore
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

theorem mem_normalizer_of_map_conj_le {A : Subgroup G} {g : G}
    (h : A.map (MulAut.conj g).toMonoidHom ≤ A) : g ∈ Subgroup.normalizer (A : Set G) :=
  Bender35.mem_normalizer_of_map_conj_eq (Subgroup.eq_of_le_of_card_ge h
    (by rw [Subgroup.card_map_of_injective (MulAut.conj g).injective]))

omit [Finite G] in
theorem isElemAbelian_zpowers {x : G} {p : ℕ} (hx : x ^ p = 1) :
    CFSG.Open.IsElemAbelian p (Subgroup.zpowers x) := CFSG.Open.isElemAbelian_zpowers hx

theorem false_of_cores_swap (hG : BenderCounterexample G) {H M : Subgroup G} (hHco : IsCoatom H)
    (hMco : IsCoatom M) (hMH : M ≠ H) {p : ℕ} (hp : p.Prime)
    (hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H)))
    (h1 : pResidualOf (generalizedFittingSubgroupOf M) p ≤ H) (h2 : qCoreOf H p ≤ M)
    (h3 : pResidualOf (generalizedFittingSubgroupOf H) p ≤ M) (h4 : qCoreOf M p ≤ H) : False := by
  have hFH : generalizedFittingSubgroupOf H ≤ M :=
    (generalizedFitting_le_qCoreOf_sup_pResidualOf H hp).trans (sup_le h2 h3)
  have hFM : generalizedFittingSubgroupOf M ≤ H :=
    (generalizedFitting_le_qCoreOf_sup_pResidualOf M hp).trans (sup_le h4 h1)
  obtain ⟨r, hr, hHr, -⟩ := bender1970_1_6_maximalSubgroups_pGroups hG.isSimpleGroup H M hHco
    hMco hMH.symm hFH hFM
  have := card_primesOfOrder_le_one_of_isPGroup hr hHr
  omega

theorem bender1970_3_9
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G))
    {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) {V : Subgroup G} (hVP : V ≤ qCoreOf H p)
    {s : G} (hs : orderOf s = 2) (hsT : s ∈ (T : Subgroup G)) {M : Subgroup G}
    (hM : M ∈ benderM s) (hMH : M ≠ H)
    (hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H))) (hVM : V ≤ M)
    (habc : Bender39Conditions t H T V p) :
    pResidualOf (generalizedFittingSubgroupOf M) p ≤ H ∧ qCoreOf H p ≤ M ∧
      (V ≤ Subgroup.centralizer ({s} : Set G) →
        rank (qCoreOf H p) = 1 ∧ 1 < rank (qCoreOf M p)) := by
  obtain ⟨hKH, hPM, hKP⟩ :=
    bender1970_3_9_cores_aux hG ht hH T htT hp hp2 hVP hs hsT hM hπ hVM habc
  refine ⟨hKH, hPM, fun hVs => ?_⟩
  have := hG.isSimpleGroup
  have : Fact p.Prime := ⟨hp⟩
  set P := qCoreOf H p with hPdef
  set Q := qCoreOf M p with hQdef
  set K := pResidualOf (generalizedFittingSubgroupOf M) p with hKdef
  have hHco := isCoatom_of_mem_benderM hH
  have hMco := isCoatom_of_mem_benderM hM
  have hCH := centralizer_le_of_mem_benderM hH
  have hTM : (T : Subgroup G) ≤ M := hG.sylow_le_of_mem_benderM T hsT hM
  have htH : t ∈ H := mem_of_mem_benderM hH
  have htM : t ∈ M := hTM htT
  have hMA : IsAStar M := hG.isAStar_of_isCoatom hMco
  have hV1 : V ≠ ⊥ := habc.ne_bot hp.one_lt hHco.1
  have hCV : Subgroup.centralizer (V : Set G) ≤ H := habc.centralizer_le hp.one_lt
  have hPp : IsPGroup p P := qCoreOf_isPGroup H p
  have hQp : IsPGroup p Q := qCoreOf_isPGroup M p
  have hPN : H ≤ Subgroup.normalizer (P : Set G) :=
    le_normalizer_of_isNormalIn (qCoreOf_normal_in H p)
  have hQN : M ≤ Subgroup.normalizer (Q : Set G) :=
    le_normalizer_of_isNormalIn (qCoreOf_normal_in M p)
  have hP1 : P ≠ ⊥ := fun h => hV1 (le_bot_iff.mp (h ▸ hVP))
  have hCPH : Subgroup.centralizer (P : Set G) ≤ H :=
    (Subgroup.centralizer_le_normalizer _).trans
      (hG.normalizer_eq_of_isNormalIn hHco (qCoreOf_normal_in H p) hP1).le
  have hrP1 : 1 ≤ rank P := one_le_rank_of_ne_bot hp hPp hP1
  have hswap : ∀ V' ≤ Q, V' ≤ H → Bender39Conditions s M T V' p → False := by
    intro V' hV'Q hV'H hc
    have hQ1 : Q ≠ ⊥ := fun h => hc.ne_bot hp.one_lt hMco.1 (le_bot_iff.mp (h ▸ hV'Q))
    have hπM := two_le_card_primes_of_benderM hG ht hH hs hM hp hp2 hπ hQ1
    obtain ⟨h3, h4⟩ := bender1970_3_9_cores hG hs hM T hsT hp hp2 hV'Q ht htT hH hπM hV'H hc
    exact false_of_cores_swap hG hHco hMco hMH hp hπ hKH hPM h3 h4
  by_cases hr : rank Q ≤ 2
  ·
    have hPQ : P ≤ Q := bender1970_1_4 hMA.1 hp hPM hPp hr
      (Subgroup.commutator_eq_bot_iff_le_centralizer.mpr (Subgroup.le_centralizer_iff.mp hKP))
    have hlt : rank P < rank Q := by
      by_contra hle
      push Not at hle
      have hΩP := omegaOneCenter_le_of_rank_le hp hQp hPQ hle
      have hQ1 : Q ≠ ⊥ := fun h => hP1 (le_bot_iff.mp (h ▸ hPQ))
      have hΩ1 := omegaOneCenter_ne_bot hp hQp hQ1
      have hΩn : IsNormalIn (omegaOneCenter Q p) M :=
        ⟨(omegaOneCenter_le Q p).trans (qCoreOf_normal_in M p).1, fun m hm z hz =>
          (Subgroup.mem_normalizer_iff.mp
            (le_normalizer_omegaOneCenter (qCoreOf_normal_in M p) p hm) z).mp hz⟩
      have hCPM : Subgroup.centralizer (P : Set G) ≤ M :=
        (Subgroup.centralizer_le hΩP).trans ((Subgroup.centralizer_le_normalizer _).trans
          (hG.normalizer_eq_of_isNormalIn hMco hΩn hΩ1).le)
      obtain ⟨hPF, hPsn⟩ := Bender35.le_and_isSubnormal hp (le_refl P)
      have hEH : componentLayerOf H ≤ Subgroup.centralizer (P : Set G) :=
        (componentLayerOf_le_centralizer_fitting H).trans
          (Subgroup.centralizer_le (qCoreOf_le_fittingSubgroupOf H p hp))
      have hSM : subnormalHull H P ≤ M :=
        sup_le (sup_le hPM (hEH.trans hCPM)) (inf_le_right.trans hCPM)
      have hKF : K ≤ generalizedFittingSubgroupOf M := pResidualOf_le _ p
      have hEK : componentLayerOf M ≤ K :=
        perfect_le_pResidualOf_local _ _ p hp le_sup_right (componentLayerOf_isPerfect M)
      have hQKN : Q ≤ Subgroup.normalizer (K : Set G) :=
        (qCoreOf_normal_in M p).1.trans
          (le_normalizer_of_isNormalIn (pResidualOf_generalizedFitting_isNormalIn M p))
      have hS'F : (Q ⊓ H) ⊔ K ≤ generalizedFittingSubgroupOf M :=
        sup_le (inf_le_left.trans ((qCoreOf_le_fittingSubgroupOf M p hp).trans le_sup_left)) hKF
      have hS'C : generalizedFittingSubgroupOf M ⊓
          Subgroup.centralizer (((Q ⊓ H) ⊔ K : Subgroup G) : Set G) ≤ (Q ⊓ H) ⊔ K := by
        rintro x ⟨hxF, hxC⟩
        obtain ⟨a, ha, k, hk, rfl⟩ :=
          mem_sup_of_le_normalizer hQKN (generalizedFitting_le_qCoreOf_sup_pResidualOf M hp hxF)
        have haC : a ∈ Subgroup.centralizer (P : Set G) := by
          rw [Subgroup.mem_centralizer_iff]
          intro y hy
          have hyS : y ∈ (Q ⊓ H) ⊔ K :=
            (le_sup_left : Q ⊓ H ≤ (Q ⊓ H) ⊔ K) ⟨hPQ hy, (qCoreOf_normal_in H p).1 hy⟩
          have h1 : y * (a * k) = (a * k) * y := (Subgroup.mem_centralizer_iff.mp hxC) y hyS
          have h2 : y * k = k * y := (Subgroup.mem_centralizer_iff.mp (hKP hk)) y hy
          calc y * a = y * (a * k) * k⁻¹ := by group
            _ = (a * k) * y * k⁻¹ := by rw [h1]
            _ = a * (k * y) * k⁻¹ := by group
            _ = a * (y * k) * k⁻¹ := by rw [h2]
            _ = a * y := by group
        exact Subgroup.mul_mem _ ((le_sup_left : Q ⊓ H ≤ _) ⟨ha, hCPH haC⟩)
          ((le_sup_right : K ≤ _) hk)
      exact hMH (bender1970_1_7_iii_equalityOfMaximal hG.isSimpleGroup H hHco (subnormalHull H P)
        (subnormalHull_le_generalizedFitting hPF) (isSubnormal_subnormalHull hPF hPsn)
        (generalizedFitting_inf_centralizer_subnormalHull_le H P) hSM hMco (Or.inl hπ)
        ⟨(Q ⊓ H) ⊔ K, sup_le inf_le_right hKH, hS'F,
          isSubnormal_of_componentLayerOf_le (hEK.trans le_sup_right) hS'F, hS'C⟩).symm
    exact ⟨le_antisymm (by omega) hrP1, by omega⟩
  push Not at hr
  have hQ1 : Q ≠ ⊥ := by
    intro h
    have : rank Q ≤ 1 :=
      rank_le_one_of_card_le hp hQp (by rw [h, Subgroup.card_bot]; exact hp.one_lt.le)
    omega
  have hπM := two_le_card_primes_of_benderM hG ht hH hs hM hp hp2 hπ hQ1
  have hsM : s ∈ M := mem_of_mem_benderM hM
  have hcop2 : ∀ D ≤ Q, Nat.Coprime (Nat.card (Subgroup.zpowers s)) (Nat.card D) := by
    intro D hDQ
    obtain ⟨k, hk⟩ := (hQp.to_le hDQ).exists_card_eq
    rw [Nat.card_zpowers, hs, hk]
    exact Nat.Coprime.pow_right k ((Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2))
  have hsQ : Q ≤ Subgroup.centralizer ({s} : Set G) := by
    by_contra hsQ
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
    have hsV : s ∈ Subgroup.centralizer (V : Set G) := by
      rw [Subgroup.mem_centralizer_iff]
      intro v hv
      exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hVs hv))
    set D := Pbar ⊓ Subgroup.centralizer (V : Set G) with hDdef
    have hsD : s ∈ Subgroup.normalizer (D : Set G) :=
      mem_normalizer_inf hsN (Subgroup.le_normalizer hsV)
    set Vb := ⁅D, Subgroup.zpowers s⁆ with hVbdef
    have hVb1 : Vb ≠ ⊥ := by
      intro h
      apply hPbart
      have hcopp : Nat.Coprime p (orderOf s) := by
        rw [hs]; exact (Nat.coprime_primes hp Nat.prime_two).mpr hp2
      have hT := bender1970_1_1_thompson p hp V (Subgroup.zpowers s) Pbar (hPp.to_le hVP)
        (hQp.to_le hPbarQ) (Bender35.pResidualOf_zpowers_eq hp hcopp) (fun v hv => hPbarC (hVs hv))
        (Subgroup.zpowers_le.mpr hsN) (by
          rw [Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq']
          exact hVs) h
      rw [Subgroup.commutator_eq_bot_iff_le_centralizer]
      exact hT
    have hVbD : Vb ≤ D := commutator_zpowers_le_of_mem_normalizer hsD
    have hVbs : s ∈ Subgroup.normalizer (Vb : Set G) :=
      mem_normalizer_commutator hsD (Subgroup.le_normalizer (Subgroup.mem_zpowers s))
    have hVbA : Vb ∈ benderABar M := hPbarA Vb (hVbD.trans inf_le_left) hVb1 hVbs
    have hCVb : Subgroup.centralizer (Vb : Set G) ≤ M :=
      (Subgroup.centralizer_le_normalizer _).trans (hVbA.2.2.1 hπM)
    have hVbt : ⁅Vb, Subgroup.zpowers s⁆ = Vb :=
      le_antisymm (commutator_zpowers_le_of_mem_normalizer hVbs)
        (commutator_le_commutator_commutator D _ (Subgroup.zpowers_le.mpr hsD)
          (hcop2 D (inf_le_left.trans hPbarQ)))
    exact hswap Vb (hVbD.trans (inf_le_left.trans hPbarQ)) (hVbD.trans (inf_le_right.trans hCV))
      (Or.inl ⟨hCVb, hVbt⟩)
  obtain ⟨X, hXQ, hXcyc, hXexp, hXN⟩ :=
    exists_noncyclic_exponent_le hp hp2 hQp (not_isCyclic_of_two_le_rank hp hQp (by omega))
  set 𝔓 := P ⊔ Q with h𝔓def
  have hPQN : P ≤ Subgroup.normalizer (Q : Set G) := hPM.trans hQN
  have h𝔓 : IsPGroup p 𝔓 := hPp.to_sup_of_normal_right' hQp hPQN
  have hX𝔓 : X ≤ 𝔓 := hXQ.trans le_sup_right
  have h𝔓X : 𝔓 ≤ Subgroup.normalizer (X : Set G) :=
    sup_le (hPQN.trans hXN) (Subgroup.le_normalizer.trans hXN)
  have htt : t * t = 1 := by rw [← pow_two, ← ht, pow_orderOf_eq_one]
  have ht𝔓 : t ∈ Subgroup.normalizer (𝔓 : Set G) := mem_normalizer_sup (hPN htH) (hQN htM)
  have htX : t ∈ Subgroup.normalizer (X : Set G) := hXN (hQN htM)
  obtain ⟨z, hzX, x, hxX, hz1, hz𝔓, hxz, hx𝔓, htz, htx⟩ :=
    exists_typePP hp hp2 h𝔓 hX𝔓 h𝔓X hXexp hXcyc htt ht𝔓 htX
  set Vb := Subgroup.zpowers x ⊔ Subgroup.zpowers z with hVbdef
  have hzp : z ^ p = 1 := hXexp z hzX
  have hxp : x ^ p = 1 := hXexp x hxX
  have hzo : orderOf z = p := orderOf_eq_prime hzp hz1
  have hx1 : x ≠ 1 := fun h => hxz (h ▸ Subgroup.one_mem _)
  have hxo : orderOf x = p := orderOf_eq_prime hxp hx1
  have hzc : ∀ g ∈ 𝔓, g * z = z * g := fun g hg => (Subgroup.mem_centralizer_iff.mp hz𝔓) g hg
  have hxzc : Subgroup.zpowers x ≤
      Subgroup.centralizer ((Subgroup.zpowers z : Subgroup G) : Set G) := by
    rw [centralizer_zpowers_eq', Subgroup.zpowers_le, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact hzc x (hX𝔓 hxX)
  have hVbel : CFSG.Open.IsElemAbelian p Vb :=
    isElemAbelian_sup (isElemAbelian_zpowers hxp) (isElemAbelian_zpowers hzp) hxzc
  have hdisj : Disjoint (Subgroup.zpowers z) (Subgroup.zpowers x) := by
    rw [disjoint_iff]
    set I := Subgroup.zpowers z ⊓ Subgroup.zpowers x with hI
    have hIz : I ≤ Subgroup.zpowers z := inf_le_left
    have hdvd : Nat.card I ∣ p := by
      rw [← hzo, ← Nat.card_zpowers]
      exact Subgroup.card_dvd_of_le hIz
    rcases (Nat.dvd_prime hp).mp hdvd with h | h
    · exact Subgroup.eq_bot_of_card_eq I h
    · exfalso
      apply hxz
      have h1 : I = Subgroup.zpowers z :=
        Subgroup.eq_of_le_of_card_ge hIz (by rw [h, Nat.card_zpowers, hzo])
      have h2 : Subgroup.zpowers z ≤ Subgroup.zpowers x := h1 ▸ inf_le_right
      have h3 : Subgroup.zpowers z = Subgroup.zpowers x :=
        Subgroup.eq_of_le_of_card_ge h2 (by rw [Nat.card_zpowers, Nat.card_zpowers, hzo, hxo])
      rw [h3]
      exact Subgroup.mem_zpowers x
  have hVbcard : Nat.card Vb = p ^ 2 := by
    rw [hVbdef, sup_comm, card_sup_eq_mul_of_disjoint_of_le_normalizer _ _
      (hxzc.trans (Subgroup.centralizer_le_normalizer _)) hdisj, Nat.card_zpowers,
      Nat.card_zpowers, hzo, hxo, pow_two]
  have hVbQ : Vb ≤ Q :=
    sup_le (Subgroup.zpowers_le.mpr (hXQ hxX)) (Subgroup.zpowers_le.mpr (hXQ hzX))
  have hconj_mem : ∀ g, g * x * g⁻¹ ∈ Vb → g * z * g⁻¹ ∈ Vb →
      g ∈ Subgroup.normalizer (Vb : Set G) := by
    intro g hgx hgz
    refine mem_normalizer_of_map_conj_le ?_
    rw [hVbdef, Subgroup.map_sup, MonoidHom.map_zpowers, MonoidHom.map_zpowers]
    exact sup_le (Subgroup.zpowers_le.mpr hgx) (Subgroup.zpowers_le.mpr hgz)
  have hzVb : z ∈ Vb := (le_sup_right : Subgroup.zpowers z ≤ Vb) (Subgroup.mem_zpowers z)
  have hxVb : x ∈ Vb := (le_sup_left : Subgroup.zpowers x ≤ Vb) (Subgroup.mem_zpowers x)
  have h𝔓Vb : 𝔓 ≤ Subgroup.normalizer (Vb : Set G) := by
    intro g hg
    refine hconj_mem g ?_ ?_
    · have h1 : g * x * g⁻¹ = ⁅x, g⁆⁻¹ * x := by simp only [commutatorElement_def]; group
      rw [h1]
      exact Vb.mul_mem ((le_sup_right : Subgroup.zpowers z ≤ Vb)
        (Subgroup.inv_mem _ (hx𝔓 g hg))) hxVb
    · rw [hzc g hg, mul_inv_cancel_right]
      exact hzVb
  have htVb : t ∈ Subgroup.normalizer (Vb : Set G) := by
    refine hconj_mem t htx ?_
    exact (le_sup_right : Subgroup.zpowers z ≤ Vb)
      ((Subgroup.mem_normalizer_iff.mp htz z).mp (Subgroup.mem_zpowers z))
  have hCVb : ∀ y ∈ 𝔓, y ∈ Subgroup.centralizer ({x} : Set G) →
      y ∈ Subgroup.centralizer (Vb : Set G) := by
    intro y hy hyx
    have h1 : Vb ≤ Subgroup.centralizer ({y} : Set G) := by
      refine sup_le (Subgroup.zpowers_le.mpr ?_) (Subgroup.zpowers_le.mpr ?_)
      · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hyx).symm
      · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        exact (hzc y hy).symm
    rw [Subgroup.mem_centralizer_iff]
    intro v hv
    exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (h1 hv)
  obtain ⟨E, hEQ, hE, hEcard⟩ := exists_isElemAbelian_of_le_rank hp hQp (k := 3) hr
  have hE𝔓 : E ≤ 𝔓 := hEQ.trans le_sup_right
  have hhomE := card_le_and_commutator_le_of_commutator_mem hz𝔓 hx𝔓 hE𝔓
  set E₀ := E ⊓ Subgroup.centralizer ({x} : Set G) with hE₀def
  have hE₀V : E₀ ≤ Subgroup.centralizer (Vb : Set G) := fun y hy => hCVb y (hE𝔓 hy.1) hy.2
  have hE₀el : CFSG.Open.IsElemAbelian p E₀ := by
    refine ⟨⟨⟨fun a b => Subtype.ext ?_⟩⟩, fun y hy => hE.2 y hy.1⟩
    have h := congrArg Subtype.val (hE.1.is_comm.comm ⟨a, a.2.1⟩ ⟨b, b.2.1⟩)
    exact h
  have hE' := isElemAbelian_sup hE₀el hVbel hE₀V
  have hE'Q : E₀ ⊔ Vb ≤ Q := sup_le (inf_le_left.trans hEQ) hVbQ
  have hE'card : p ^ 3 ≤ Nat.card (E₀ ⊔ Vb : Subgroup G) := by
    by_cases hEx : E ≤ Subgroup.centralizer ({x} : Set G)
    · have : E ≤ E₀ ⊔ Vb := (le_inf le_rfl hEx).trans le_sup_left
      exact hEcard.trans (Subgroup.card_le_of_le this)
    · have hVbE₀ : ¬ Vb ≤ E₀ := by
        intro h
        apply hEx
        intro e he
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        exact congrArg Subtype.val (hE.1.is_comm.comm ⟨e, he⟩ ⟨x, (h hxVb).1⟩)
      have hlt : E₀ < E₀ ⊔ Vb :=
        lt_of_le_of_ne le_sup_left fun h => hVbE₀ (h ▸ le_sup_right)
      have h1 := card_ge_of_lt' hp (hQp.to_le hE'Q) hlt
      have h2 := hhomE.1
      rw [Nat.card_zpowers, hzo] at h2
      exact hEcard.trans (h2.trans h1)
  have hE'3 : 3 ≤ rank (E₀ ⊔ Vb) := by
    obtain ⟨k, hk⟩ := (hQp.to_le hE'Q).exists_card_eq
    have hk3 : 3 ≤ k := by
      rw [hk] at hE'card
      exact (Nat.pow_le_pow_iff_right hp.one_lt).mp hE'card
    exact hk3.trans (le_rank hp le_rfl hE' hk)
  have hCv : ∀ v ∈ Vb, v ≠ 1 → Subgroup.centralizer ({v} : Set G) ≤ M := fun v hv hv1 =>
    bender1970_3_7 hG hs hM hp hp2 hsQ hE'Q hE' hE'3 ((le_sup_right : Vb ≤ E₀ ⊔ Vb) hv) hv1
  have hVbH : ¬ Vb ≤ H := by
    intro h
    refine hswap Vb hVbQ h (Or.inr (Or.inl ⟨fun v hv hv1 => ⟨?_, hCv v hv hv1⟩, hVbel, hVbcard⟩))
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hsQ (hVbQ hv))).symm
  have hhomP := card_le_and_commutator_le_of_commutator_mem hz𝔓 hx𝔓 (le_sup_left : P ≤ 𝔓)
  rcases habc with ⟨-, hVt⟩ | ⟨hVv, -, hVcard⟩ | ⟨-, -, W, hWT, hW, hWC⟩
  ·
    have hP'C : ⁅P, P⁆ ≤ Subgroup.centralizer (Vb : Set G) := fun y hy =>
      hCVb y ((le_sup_left : P ≤ 𝔓) (Bender35.commutator_self_le P hy)) (hhomP.2 hy)
    have hP' : ⁅P, P⁆ = ⊥ := by
      by_contra hP'1
      obtain ⟨hP'F, hP'sn⟩ := Bender35.le_and_isSubnormal hp (Bender35.commutator_self_le P)
      have hP'A := bender1970_3_1_i hG ht hH hP'1 hP'F hP'sn fun c hc =>
        mem_normalizer_commutator (hPN (hCH hc)) (hPN (hCH hc))
      exact hVbH ((Subgroup.le_centralizer_iff.mp hP'C).trans
        ((Subgroup.centralizer_le_normalizer _).trans (hP'A.2.2.1 hπ)))
    have hPab : P ≤ Subgroup.centralizer (P : Set G) :=
      Subgroup.commutator_eq_bot_iff_le_centralizer.mp hP'
    have htPN := hPN htH
    set U := ⁅P, Subgroup.zpowers t⁆ with hUdef
    have hUP : U ≤ P := commutator_zpowers_le_of_mem_normalizer htPN
    have hU1 : U ≠ ⊥ := by
      intro h
      apply hV1
      rw [← hVt]
      exact le_bot_iff.mp (h ▸ Subgroup.commutator_mono hVP le_rfl)
    have hUC : Subgroup.centralizer ({t} : Set G) ≤ Subgroup.normalizer (U : Set G) := by
      intro c hc
      refine mem_normalizer_commutator (hPN (hCH hc)) (Subgroup.centralizer_le_normalizer _ ?_)
      rw [centralizer_zpowers_eq']
      exact hc
    obtain ⟨hUF, hUsn⟩ := Bender35.le_and_isSubnormal hp hUP
    have hUA := bender1970_3_1_i hG ht hH hU1 hUF hUsn hUC
    have hcopP : Nat.Coprime (Nat.card (Subgroup.zpowers t)) (Nat.card P) := by
      obtain ⟨k, hk⟩ := hPp.exists_card_eq
      rw [Nat.card_zpowers, ht, hk]
      exact Nat.Coprime.pow_right k ((Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2))
    have htC : t ∈ Subgroup.centralizer ({t} : Set G) :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl
    have hUt : ⁅U, Subgroup.zpowers t⁆ = U :=
      le_antisymm (commutator_zpowers_le_of_mem_normalizer (hUC htC))
        (commutator_le_commutator_commutator P _ (Subgroup.zpowers_le.mpr htPN) hcopP)
    have hCP : P ⊓ Subgroup.centralizer (Vb : Set G) = ⊥ := by
      by_contra hCP1
      have htCP : t ∈ Subgroup.normalizer
          ((P ⊓ Subgroup.centralizer (Vb : Set G) : Subgroup G) : Set G) :=
        mem_normalizer_inf htPN (Bender35.mem_normalizer_centralizer htVb)
      obtain ⟨hF, hsn⟩ := Bender35.le_and_isSubnormal hp (inf_le_left :
        P ⊓ Subgroup.centralizer (Vb : Set G) ≤ P)
      have hA := bender1970_3_1_ii hG ht hH hCP1 hF hsn htCP hUA
        (hUP.trans (hPab.trans (Subgroup.centralizer_le inf_le_left))) hUt
      exact hVbH ((Subgroup.le_centralizer_iff.mp inf_le_right).trans
        ((Subgroup.centralizer_le_normalizer _).trans (hA.2.2.1 hπ)))
    have hPcard : Nat.card P ≤ p := by
      have h1 := hhomP.1
      have h2 : P ⊓ Subgroup.centralizer ({x} : Set G) = ⊥ :=
        le_bot_iff.mp (hCP ▸ le_inf inf_le_left fun y hy =>
          hCVb y ((le_sup_left : P ≤ 𝔓) hy.1) hy.2)
      rw [h2, Subgroup.card_bot, Nat.card_zpowers, hzo, mul_one] at h1
      exact h1
    exact ⟨le_antisymm (rank_le_one_of_card_le hp hPp hPcard) hrP1, by omega⟩
  ·
    exfalso
    have hhomV := card_le_and_commutator_le_of_commutator_mem hz𝔓 hx𝔓
      (hVP.trans (le_sup_left : P ≤ 𝔓))
    have h1 : V ⊓ Subgroup.centralizer ({x} : Set G) ≠ ⊥ := by
      intro h
      have h2 := hhomV.1
      rw [h, Subgroup.card_bot, Nat.card_zpowers, hzo, hVcard, mul_one] at h2
      have := hp.one_lt
      nlinarith
    obtain ⟨v, hv1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp h1
    have hvC := hCVb v ((hVP.trans (le_sup_left : P ≤ 𝔓)) v.2.1) v.2.2
    apply hVbH
    have h2 : Vb ≤ Subgroup.centralizer ({(v : G)} : Set G) := by
      intro w hw
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact (Subgroup.mem_centralizer_iff.mp hvC) w hw
    exact h2.trans (hVv v v.2.1 fun h => hv1 (Subtype.ext h)).2
  ·
    exfalso
    have hWcomm : IsMulCommutative W :=
      ⟨⟨fun a b => mul_comm_of_exponent_two hW.exponent_two a b⟩⟩
    have hWexp : ∀ x ∈ W, x ^ 2 = 1 := fun x hx => by
      have h := Monoid.pow_exponent_eq_one (⟨x, hx⟩ : W)
      rw [hW.exponent_two] at h
      exact congrArg Subtype.val h
    have hWcard : 2 ^ 2 ≤ Nat.card W := by rw [hW.card_four]; norm_num
    have hQ2 : ¬ 2 ∣ Nat.card Q := by
      intro h
      obtain ⟨k, hk⟩ := hQp.exists_card_eq
      rw [hk] at h
      exact hp2 ((Nat.prime_dvd_prime_iff_eq Nat.prime_two hp).mp
        (Nat.prime_two.dvd_of_dvd_pow h)).symm
    apply hVbH
    refine hVbQ.trans ((le_iSup_inf_centralizer Nat.prime_two hWcomm hWexp hWcard
      ((hWT.trans hTM).trans hQN) hQ2).trans ?_)
    exact iSup₂_le fun w hw => iSup_le fun hw1 => inf_le_right.trans (hWC w hw hw1)

end CFSG.Walter
