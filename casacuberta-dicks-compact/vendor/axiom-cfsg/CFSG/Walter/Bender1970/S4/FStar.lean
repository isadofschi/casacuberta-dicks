/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S4/FStar.lean`.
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
public import CFSG.LocalAnalysis.SectionRank.Ccomm.ElementaryAut
public import CFSG.LocalAnalysis.SectionRank.Ccomm.RankTwo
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
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Definitions
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem3_2
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.TheoremB
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GeneralizedFittingSubgroupConjugate
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.AmbientSylowZJNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17iii
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_19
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
public import CFSG.Walter.Bender1970.S1.Burnside
public import CFSG.Walter.Bender1970.S1.GLTwo
public import CFSG.Walter.Bender1970.S1.QdNotInvolved
public import CFSG.Walter.Bender1970.S1.Rank
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.CoreExchange
public import CFSG.Walter.Bender1970.S3.CoreExchangeRank
public import CFSG.Walter.Bender1970.S3.HyperplaneCentralizer
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.PGroupFStar
public import CFSG.Walter.Bender1970.S3.Setup
public import CFSG.Walter.Bender1970.S3.Singleton
public import CFSG.Walter.Bender1970.S3.Tools
public import CFSG.Walter.Bender1970.S3.TransitivityMain
public import CFSG.Walter.Bender1970.S3.TransitivitySetup
public import CFSG.Walter.Bender1970.S38.Basic
public import CFSG.Walter.Bender1970.S4.Tools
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

open CFSG.GorensteinWalter CFSG.Glauberman

variable {G : Type} [Group G] [Finite G]

namespace Bender41

theorem false_of_not_isPGroup
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G))
    {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hpt : ⁅Subgroup.zpowers t, qCoreOf H p⁆ ≠ ⊥)
    (hF : ¬ IsPGroup p (generalizedFittingSubgroupOf H)) : False := by
  have : Fact p.Prime := ⟨hp⟩
  have := hG.isSimpleGroup
  obtain ⟨R, hRT, hRr, V, hVP, hV1, hVR, -, hVA, hVtt⟩ :=
    hG.exists_hyperplane_mem_benderABar ht hH T htT hp hp2 hpt
  set P := qCoreOf H p with hPdef
  have hHco := isCoatom_of_mem_benderM hH
  have hP1 : P ≠ ⊥ := fun h => hV1 (le_bot_iff.mp (h ▸ hVP))
  have hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H)) := by
    by_contra hlt
    push Not at hlt
    have hpπ := mem_primesOfOrder_of_qCoreOf_ne_bot hp hP1
    have hfin : (primesOfOrder (generalizedFittingSubgroupOf H)).Finite :=
      (Nat.card (generalizedFittingSubgroupOf H)).primeFactors.finite_toSet
    have hsub : primesOfOrder (generalizedFittingSubgroupOf H) ⊆ {p} := by
      intro r hr
      rw [Nat.card_coe_set_eq] at hlt
      exact Set.mem_singleton_iff.mpr ((Set.ncard_le_one hfin).mp (by omega) r hr p hpπ)
    exact hF (isPGroup_of_primesOfOrder_subset hp hsub)
  have hCV : Subgroup.centralizer (V : Set G) ≤ H :=
    (Subgroup.centralizer_le_normalizer _).trans (hVA.2.2.1 hπ)
  have habc : Bender39Conditions t H T V p := Or.inl ⟨hCV, hVtt⟩
  have key : ∀ s ∈ R, orderOf s = 2 → ∀ M ∈ benderM s, M ≠ H →
      rank P = 1 ∧ 1 < rank (qCoreOf M p) := by
    intro s hsR hs M hM hMH
    have hVs : V ≤ Subgroup.centralizer ({s} : Set G) := by
      intro v hv
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact ((Subgroup.mem_centralizer_iff.mp (hVR hv)) s hsR).symm
    exact (bender1970_3_9 hG ht hH T htT hp hp2 hVP hs (hRT hsR) hM hMH hπ
      (hVs.trans (centralizer_le_of_mem_benderM hM)) habc).2.2 hVs
  obtain ⟨s₀, hs₀R, hs₀, hs₀H⟩ := bender1970_3_3 hG ht hH T htT hRT hRr
  obtain ⟨M₀, hM₀, hM₀H⟩ := hG.exists_mem_benderM_ne hs₀ hs₀H
  have hrP : rank P = 1 := (key s₀ hs₀R hs₀ M₀ hM₀ hM₀H).1
  have hPcyc : IsCyclic P := isCyclic_of_rank_le_one hp hp2 (qCoreOf_isPGroup H p) hrP.le
  obtain ⟨n, -, hnR⟩ := bender1970_1_3 hG.nonabelian T (hG.hasAbelianSylowTwo T) hRT hRr htT ht
  set s := n * t * n⁻¹ with hsdef
  have hs : orderOf s = 2 := by rw [hsdef, ← MulAut.conj_apply, MulEquiv.orderOf_eq, ht]
  have hM : H.map (MulAut.conj n).toMonoidHom ∈ benderM s := map_conj_mem_benderM n hH
  by_cases hMH : H.map (MulAut.conj n).toMonoidHom = H
  ·
    have hnH : n ∈ H := hG.mem_of_map_conj_eq hHco hMH
    set V' := V.map (MulAut.conj n⁻¹).toMonoidHom with hV'def
    have hV'P : V' ≤ P := by
      rintro _ ⟨v, hv, rfl⟩
      exact (qCoreOf_normal_in H p).2 _ (H.inv_mem hnH) _ (hVP hv)
    have hV'V : V' = V := by
      have hcard : Nat.card V' = Nat.card V :=
        Subgroup.card_map_of_injective (MulAut.conj n⁻¹).injective
      have h := (IsCyclic.subgroup_eq_iff_card_eq (H := V'.subgroupOf P)
        (K := V.subgroupOf P)).mpr
        (by rw [natCard_subgroupOf_of_le hV'P, natCard_subgroupOf_of_le hVP, hcard])
      have h' := congrArg (Subgroup.map P.subtype) h
      rwa [Subgroup.map_subgroupOf_eq_of_le hV'P, Subgroup.map_subgroupOf_eq_of_le hVP] at h'
    have htV : V ≤ Subgroup.centralizer ({t} : Set G) := by
      rw [← hV'V]
      rintro _ ⟨v, hv, rfl⟩
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have hsv : s * v = v * s := (Subgroup.mem_centralizer_iff.mp (hVR hv)) s hnR
      change (MulAut.conj n⁻¹) v * t = t * (MulAut.conj n⁻¹) v
      rw [MulAut.conj_apply, inv_inv]
      calc n⁻¹ * v * n * t = n⁻¹ * (v * s) * n := by rw [hsdef]; group
        _ = n⁻¹ * (s * v) * n := by rw [hsv]
        _ = t * (n⁻¹ * v * n) := by rw [hsdef]; group
    apply hV1
    rw [← hVtt, Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq']
    exact htV
  ·
    have h := (key s hnR hs _ hM hMH).2
    have hQ : qCoreOf (H.map (MulAut.conj n).toMonoidHom) p = P.map (MulAut.conj n).toMonoidHom :=
      qCoreOf_conjugateSubgroup H n p
    rw [hQ, rank_map_conj, hrP] at h
    exact lt_irrefl _ h

theorem mem_normalizer_generalizedFittingSubgroupOf {C : Subgroup G} {g : G}
    (hg : g ∈ Subgroup.normalizer (C : Set G)) :
    g ∈ Subgroup.normalizer (generalizedFittingSubgroupOf C : Set G) := by
  rw [← map_conj_eq_iff_mem_normalizer] at hg ⊢
  rw [← generalizedFittingSubgroupOf_conjugateSubgroup]
  change generalizedFittingSubgroupOf (C.map (MulAut.conj g).toMonoidHom) = _
  rw [hg]

theorem false_of_isPGroup
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G))
    {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) (hpt : ⁅Subgroup.zpowers t, qCoreOf H p⁆ ≠ ⊥)
    (hF : IsPGroup p (generalizedFittingSubgroupOf H)) : False := by
  classical
  have : Fact p.Prime := ⟨hp⟩
  have := hG.isSimpleGroup
  obtain ⟨R, hRT, hRr, V, hVP, hV1, hVR, -, hVA, -⟩ :=
    hG.exists_hyperplane_mem_benderABar ht hH T htT hp hp2 hpt
  have hHco := isCoatom_of_mem_benderM hH
  have hH1 : H ≠ ⊥ := fun h => hG.bot_not_isCoatom (h ▸ hHco)
  have hInv := qd_not_involved_of_hasAbelianSylowTwo hG.hasAbelianSylowTwo hp2
  have hFM : ∀ s : G, orderOf s = 2 → ∀ M ∈ benderM s,
      IsPGroup p (generalizedFittingSubgroupOf M) :=
    fun s hs M hM => bender1970_3_6 hG ht hH hp hp2 hF hs hM
  have hπ : Nat.card (primesOfOrder (generalizedFittingSubgroupOf H)) = 1 := by
    rw [primesOfOrder_generalizedFitting_eq_singleton hp hF hH1]
    simp
  have hCV : IsPGroup p (generalizedFittingSubgroupOf (Subgroup.centralizer (V : Set G))) := by
    have h := hVA.2.2.2 hπ
    rw [primesOfOrder_generalizedFitting_eq_singleton hp hF hH1] at h
    exact isPGroup_of_primesOfOrder_subset hp h.le
  have hVp : IsPGroup p V := (qCoreOf_isPGroup H p).to_le hVP
  have hVH : V ≤ H := hVP.trans (qCoreOf_normal_in H p).1
  obtain ⟨s₀, hs₀R, hs₀, hs₀H⟩ := bender1970_3_3 hG ht hH T htT hRT hRr
  obtain ⟨M₀, hM₀, hM₀H⟩ := hG.exists_mem_benderM_ne hs₀ hs₀H
  have hVM₀ : V ≤ M₀ := by
    refine le_trans ?_ (centralizer_le_of_mem_benderM hM₀)
    intro v hv
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact ((Subgroup.mem_centralizer_iff.mp (hVR hv)) s₀ hs₀R).symm
  set 𝒰 : Set (Subgroup G) := {U | V ≤ U ∧ U ≤ H ∧ IsPGroup p U ∧
    ∃ s : G, orderOf s = 2 ∧ ∃ X ∈ benderM s, X ≠ H ∧ U ≤ X} with h𝒰
  have hV𝒰 : V ∈ 𝒰 := ⟨le_rfl, hVH, hVp, s₀, hs₀, M₀, hM₀, hM₀H, hVM₀⟩
  obtain ⟨U, hU𝒰, hUmax⟩ :=
    Set.exists_max_image 𝒰 (fun U => Nat.card U) (Set.toFinite _) ⟨V, hV𝒰⟩
  obtain ⟨hVU, hUH, hUp, s₁, hs₁, X₀, hX₀, hX₀H, hUX₀⟩ := hU𝒰
  have hU1 : U ≠ ⊥ := fun h => hV1 (le_bot_iff.mp (h ▸ hVU))
  have hSyl : ∀ W ∈ 𝒰, p * Nat.card W ∣ Nat.card G := by
    rintro W ⟨hVW, hWH, hWp, s, hs, X, hX, hXH, hWX⟩
    by_contra hcon
    have hW1 : W ≠ ⊥ := fun h => hV1 (le_bot_iff.mp (h ▸ hVW))
    have hnd : ∀ Y : Subgroup G, ¬ p * Nat.card W ∣ Nat.card Y := fun Y h =>
      hcon (h.trans (Subgroup.card_subgroup_dvd_card Y))
    have h1 := (hG.normalizer_zj_eq hHco hp hp2 hF hWH hWp hW1 (hnd H)).2
    have h2 := (hG.normalizer_zj_eq (isCoatom_of_mem_benderM hX) hp hp2 (hFM s hs X hX) hWX hWp
      hW1 (hnd X)).2
    exact hXH (h2.symm.trans h1)
  have hNU : ¬ Subgroup.normalizer (U : Set G) ≤ H := by
    intro hNH
    have hdvd : p * Nat.card U ∣ Nat.card X₀ := by
      by_contra hcon
      exact (hG.normalizer_zj_eq (isCoatom_of_mem_benderM hX₀) hp hp2 (hFM s₁ hs₁ X₀ hX₀) hUX₀
        hUp hU1 hcon).1 (hSyl U ⟨hVU, hUH, hUp, s₁, hs₁, X₀, hX₀, hX₀H, hUX₀⟩)
    obtain ⟨U₁, hUU₁, hU₁X₀, hU₁N, hU₁p, hU₁card⟩ :=
      exists_le_normalizer_card_eq_mul hp hUX₀ hUp hdvd
    have h := hUmax U₁ ⟨hVU.trans hUU₁, hU₁N.trans hNH, hU₁p, s₁, hs₁, X₀, hX₀, hX₀H, hU₁X₀⟩
    rw [hU₁card] at h
    have hpos := Nat.card_pos (α := U)
    nlinarith [hp.two_le]
  obtain ⟨PB⟩ : Nonempty (Sylow p H) := inferInstance
  have hpH : p ∣ Nat.card H := by
    have : Nontrivial V := (Subgroup.nontrivial_iff_ne_bot V).mpr hV1
    obtain ⟨k, hk, hcard⟩ := (IsPGroup.nontrivial_iff_card hVp).mp inferInstance
    exact (hcard ▸ dvd_pow_self p hk.ne').trans (Subgroup.card_dvd_of_le hVH)
  obtain ⟨PGH, hPGH, -⟩ := exists_ambient_sylow_with_zj_normalizer_eq_of_fstar_pgroup hp2
    hG.isSimpleGroup hInv H hHco hF PB (PB.ne_bot_of_dvd_card hpH)
  have hPGHH : (PGH : Subgroup G) ≤ H := by
    rw [hPGH]
    exact Subgroup.map_subtype_le _
  set 𝒮 : Set (Subgroup G) :=
    {S | U ≤ S ∧ S ≤ H ⊓ Subgroup.normalizer (U : Set G) ∧ IsPGroup p S} with h𝒮
  obtain ⟨S₀, ⟨hUS₀, hS₀HN, hS₀p⟩, hS₀max⟩ := Set.exists_max_image 𝒮 (fun S => Nat.card S)
    (Set.toFinite _) ⟨U, le_rfl, le_inf hUH Subgroup.le_normalizer, hUp⟩
  have hζ : ∀ Y : Subgroup G, S₀ ≤ Y → IsPGroup p Y → Y ≤ H := by
    intro Y hS₀Y hYp
    obtain ⟨PG, hYPG⟩ := hYp.exists_le_sylow
    obtain ⟨g, hg⟩ := MulAction.exists_smul_eq G PGH PG
    have hPG : (PG : Subgroup G) = (PGH : Subgroup G).map (MulAut.conj g).toMonoidHom := by
      rw [← hg, sylow_smul_subgroup_eq_map_conj]
    have hYHg : Y ≤ H.map (MulAut.conj g).toMonoidHom :=
      hYPG.trans (hPG ▸ Subgroup.map_mono hPGHH)
    by_cases hHg : H.map (MulAut.conj g).toMonoidHom = H
    · exact hHg ▸ hYHg
    exfalso
    have hgt : orderOf (g * t * g⁻¹) = 2 := by
      rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, ht]
    have hS₀𝒰 : S₀ ∈ 𝒰 := ⟨hVU.trans hUS₀, hS₀HN.trans inf_le_left, hS₀p, g * t * g⁻¹, hgt,
      _, map_conj_mem_benderM g hH, hHg, hS₀Y.trans hYHg⟩
    have hS₀U : U = S₀ := Subgroup.eq_of_le_of_card_ge hUS₀ (hUmax S₀ hS₀𝒰)
    have hndH : ¬ p * Nat.card U ∣ Nat.card H := by
      intro hdvd
      obtain ⟨U₁, hUU₁, hU₁H, hU₁N, hU₁p, hU₁card⟩ :=
        exists_le_normalizer_card_eq_mul hp hUH hUp hdvd
      have h := hS₀max U₁ ⟨hUU₁, le_inf hU₁H hU₁N, hU₁p⟩
      rw [hU₁card, ← hS₀U] at h
      have hpos := Nat.card_pos (α := U)
      nlinarith [hp.two_le]
    exact (hG.normalizer_zj_eq hHco hp hp2 hF hUH hUp hU1 hndH).1
      (hSyl U ⟨hVU, hUH, hUp, s₁, hs₁, X₀, hX₀, hX₀H, hUX₀⟩)
  set NU := Subgroup.normalizer (U : Set G) with hNUdef
  obtain ⟨x, hxN, hxH⟩ := Set.not_subset.mp hNU
  have hxN' : x ∈ NU := hxN
  set O := qCoreOf NU p with hOdef
  have hOp : IsPGroup p O := qCoreOf_isPGroup NU p
  have hOn := qCoreOf_normal_in NU p
  have hUO : U ≤ O :=
    le_qCoreOf_of_normal_isPGroup NU U p Subgroup.le_normalizer Subgroup.normal_in_normalizer hUp
  have hS₀O : S₀ ≤ Subgroup.normalizer (O : Set G) :=
    (hS₀HN.trans inf_le_right).trans (le_normalizer_of_isNormalIn hOn)
  have hOH : O ≤ H := le_sup_right.trans (hζ _ le_sup_left (hS₀p.to_sup_of_normal_right' hOp hS₀O))
  have hxt : orderOf (x * t * x⁻¹) = 2 := by rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, ht]
  have hHx : H.map (MulAut.conj x).toMonoidHom ≠ H := fun h => hxH (hG.mem_of_map_conj_eq hHco h)
  have hOHx : O ≤ H.map (MulAut.conj x).toMonoidHom := by
    intro o ho
    refine ⟨x⁻¹ * o * x, ?_, ?_⟩
    · have := hOn.2 x⁻¹ (NU.inv_mem hxN') o ho
      rw [inv_inv] at this
      exact hOH this
    · rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      group
  have hOU : U = O := Subgroup.eq_of_le_of_card_ge hUO
    (hUmax O ⟨hVU.trans hUO, hOH, hOp, x * t * x⁻¹, hxt, _, map_conj_mem_benderM x hH, hHx, hOHx⟩)
  set C := Subgroup.centralizer (U : Set G) with hCdef
  have hFC : IsPGroup p (generalizedFittingSubgroupOf C) :=
    bender1970_1_9_centralizer_pGroup p hp hVU hUp hVp hCV
  have hFCC : generalizedFittingSubgroupOf C ≤ C := generalizedFittingSubgroupOf_le C
  have hCNU : C ≤ NU := Subgroup.centralizer_le_normalizer _
  have hFCN : NU ≤ Subgroup.normalizer (generalizedFittingSubgroupOf C : Set G) := fun g hg =>
    mem_normalizer_generalizedFittingSubgroupOf (Bender35.mem_normalizer_centralizer hg)
  have hFCU : generalizedFittingSubgroupOf C ≤ U := by
    rw [hOU]
    exact le_qCoreOf_of_normal_isPGroup NU _ p (hFCC.trans hCNU)
      ((Subgroup.normal_subgroupOf_iff_le_normalizer (hFCC.trans hCNU)).mpr hFCN) hFC
  have hCU : C ≤ U := by
    intro c hc
    have hc' : c ∈ Subgroup.centralizer (generalizedFittingSubgroupOf C : Set G) :=
      Subgroup.centralizer_le hFCU hc
    exact hFCU (Bender35.inf_centralizer_le_generalizedFitting C ⟨hc, hc'⟩)
  obtain ⟨PG, hS₀PG⟩ := hS₀p.exists_le_sylow
  have hPGH : (PG : Subgroup G) ≤ H := hζ _ hS₀PG PG.isPGroup
  have hPG1 : (PG : Subgroup G) ≠ ⊥ := fun h => hU1 (le_bot_iff.mp (h ▸ hUS₀.trans hS₀PG))
  have hndPG : ¬ p * Nat.card PG ∣ Nat.card H := by
    intro hdvd
    rw [PG.card_eq_multiplicity, ← pow_succ'] at hdvd
    exact Nat.pow_succ_factorization_not_dvd Nat.card_pos.ne' hp
      (hdvd.trans (Subgroup.card_subgroup_dvd_card H))
  have hNZ := (hG.normalizer_zj_eq hHco hp hp2 hF hPGH PG.isPGroup hPG1 hndPG).2
  have hUPG : (U : Set G) ⊆ (PG : Subgroup G) := fun u hu => hS₀PG (hUS₀ hu)
  have hxU : conjSubset x (U : Set G) ⊆ (PG : Subgroup G) := by
    rintro _ ⟨u, hu, rfl⟩
    apply hUPG
    have := (Subgroup.mem_normalizer_iff.mp (NU.inv_mem hxN') u).mp hu
    rwa [inv_inv] at this
  obtain ⟨c, n, hcU, hnZ, hxcn⟩ :=
    Glauberman.theoremB hp2 PG hInv (U : Set G) ⟨1, U.one_mem⟩ hUPG x hxU
  have hcH : c ∈ H := hUH (hCU hcU)
  have hnH : n ∈ H := by rwa [hNZ] at hnZ
  exact hxH (hxcn ▸ H.mul_mem hcH hnH)

end Bender41

theorem BenderCounterexample.qCoreOf_le_centralizer_of_mem_benderM
    (hG : BenderCounterexample G)
    {t : G} (ht : orderOf t = 2) {H : Subgroup G} (hH : H ∈ benderM t) {p : ℕ} (hp : p.Prime)
    (hp2 : p ≠ 2) : qCoreOf H p ≤ Subgroup.centralizer ({t} : Set G) := by
  by_contra hcon
  have hpt : ⁅Subgroup.zpowers t, qCoreOf H p⁆ ≠ ⊥ := by
    intro h
    apply hcon
    rw [commutator_zpowers_eq_bot_iff] at h
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact h x hx
  obtain ⟨T, htT⟩ := exists_sylow_two_mem ht
  by_cases hF : IsPGroup p (generalizedFittingSubgroupOf H)
  · exact Bender41.false_of_isPGroup hG ht hH T htT hp hp2 hpt hF
  · exact Bender41.false_of_not_isPGroup hG ht hH T htT hp hp2 hpt hF

theorem bender1970_4_1
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) : t ∈ generalizedFittingSubgroupOf H :=
  mem_generalizedFittingSubgroupOf_of_le_centralizer
    (hG.isAStar_of_isCoatom (isCoatom_of_mem_benderM hH)).1 (mem_of_mem_benderM hH) ht
    fun _ hp hp2 => hG.qCoreOf_le_centralizer_of_mem_benderM ht hH hp hp2

end CFSG.Walter
