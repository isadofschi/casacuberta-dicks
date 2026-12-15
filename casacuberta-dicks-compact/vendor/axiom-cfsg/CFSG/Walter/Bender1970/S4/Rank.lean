/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S4/Rank.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.SectionRank.Ccomm.ElementaryAut
public import CFSG.LocalAnalysis.SectionRank.Ccomm.RankTwo
public import CFSG.LocalAnalysis.SectionRank.PRank
public import CFSG.Open.Defs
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
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CardSupOfDisjointNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.KleinFourOfCommutingInvolutions
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17iii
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
public import CFSG.Walter.Bender1970.S1.Burnside
public import CFSG.Walter.Bender1970.S1.GLTwo
public import CFSG.Walter.Bender1970.S1.QdNotInvolved
public import CFSG.Walter.Bender1970.S1.Rank
public import CFSG.Walter.Bender1970.S2.OddFitting
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S3.ABar
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.CoreExchange
public import CFSG.Walter.Bender1970.S3.CoreExchangeRank
public import CFSG.Walter.Bender1970.S3.CoreExchangeTools
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.Setup
public import CFSG.Walter.Bender1970.S3.Singleton
public import CFSG.Walter.Bender1970.S3.Transitivity
public import CFSG.Walter.Bender1970.S3.TransitivityMain
public import CFSG.Walter.Bender1970.S3.TransitivitySetup
public import CFSG.Walter.Bender1970.S38.AbelianNormal
public import CFSG.Walter.Bender1970.S38.ActionMain
public import CFSG.Walter.Bender1970.S4.FStar
public import CFSG.Walter.Bender1970.S4.RankTools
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

open CFSG.GorensteinWalter
open scoped commutatorElement

variable {G : Type} [Group G] [Finite G]

namespace Bender42

theorem benderM_eq_of_typePP
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G))
    {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H)))
    (hQ2 : 2 ≤ rank (qCoreOf H p)) {V : Subgroup G} (hVQ : V ≤ qCoreOf H p)
    (hVel : CFSG.Open.IsElemAbelian p V) (hVcard : Nat.card V = p ^ 2)
    (hVC : ∀ v ∈ V, v ≠ 1 → Subgroup.centralizer ({v} : Set G) ≤ H) {s : G}
    (hs : orderOf s = 2) (hsT : s ∈ (T : Subgroup G))
    (hsV : V ≤ Subgroup.centralizer ({s} : Set G)) : benderM s = {H} := by
  by_contra hne
  obtain ⟨M, hM, hMH⟩ := hG.exists_mem_benderM_ne hs hne
  have htQ := hG.qCoreOf_le_centralizer_of_mem_benderM ht hH hp hp2
  have habc : Bender39Conditions t H T V p := by
    refine Or.inr (Or.inl ⟨fun v hv hv1 => ⟨?_, hVC v hv hv1⟩, hVel, hVcard⟩)
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (htQ (hVQ hv))).symm
  have h := (bender1970_3_9 hG ht hH T htT hp hp2 hVQ hs hsT hM hMH hπ
    (hsV.trans (centralizer_le_of_mem_benderM hM)) habc).2.2 hsV
  omega

theorem false_of_isKleinFour
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G))
    {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H)))
    (hQ2 : 2 ≤ rank (qCoreOf H p)) {R : Subgroup G} (hRT : R ≤ T)
    (hRr : rank R = rank (T : Subgroup G) - 1) {v : G} (hvQ : v ∈ qCoreOf H p)
    (hvR : v ∈ Subgroup.centralizer (R : Set G))
    (hvC : Subgroup.centralizer ({v} : Set G) ≤ H) {W : Subgroup G} (hWT : W ≤ T)
    (hW : IsKleinFour W) (hWC : ∀ w ∈ W, w ≠ 1 → Subgroup.centralizer ({w} : Set G) ≤ H) :
    False := by
  have htQ := hG.qCoreOf_le_centralizer_of_mem_benderM ht hH hp hp2
  have hVQ : Subgroup.zpowers v ≤ qCoreOf H p := Subgroup.zpowers_le.mpr hvQ
  have hCV := centralizer_zpowers_eq' v
  have habc : Bender39Conditions t H T (Subgroup.zpowers v) p := by
    refine Or.inr (Or.inr ⟨?_, by rw [hCV]; exact hvC, W, hWT, hW, hWC⟩)
    rw [hCV, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (htQ hvQ)).symm
  obtain ⟨s, hsR, hs, hsH⟩ := bender1970_3_3 hG ht hH T htT hRT hRr
  obtain ⟨M, hM, hMH⟩ := hG.exists_mem_benderM_ne hs hsH
  have hVs : Subgroup.zpowers v ≤ Subgroup.centralizer ({s} : Set G) := by
    rw [Subgroup.zpowers_le, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact ((Subgroup.mem_centralizer_iff.mp hvR) s hsR).symm
  have h := (bender1970_3_9 hG ht hH T htT hp hp2 hVQ hs (hRT hsR) hM hMH hπ
    (hVs.trans (centralizer_le_of_mem_benderM hM)) habc).2.2 hVs
  omega

theorem rank_qCoreOf_le_two
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) :
    rank (qCoreOf H p) ≤ 2 := by
  classical
  have : Fact p.Prime := ⟨hp⟩
  have := hG.isSimpleGroup
  by_contra h3
  push Not at h3
  obtain ⟨T, htT⟩ := exists_sylow_two_mem ht
  set Q := qCoreOf H p with hQdef
  have hQp : IsPGroup p Q := qCoreOf_isPGroup H p
  have htQ : Q ≤ Subgroup.centralizer ({t} : Set G) :=
    hG.qCoreOf_le_centralizer_of_mem_benderM ht hH hp hp2
  have hHco := isCoatom_of_mem_benderM hH
  have hTH := hG.sylow_le_of_mem_benderM T htT hH
  have hTab := hG.hasAbelianSylowTwo T
  have hcommT : ∀ x ∈ (T : Subgroup G), ∀ y ∈ (T : Subgroup G), x * y = y * x :=
    fun x hx y hy => congrArg Subtype.val (hTab.is_comm.comm ⟨x, hx⟩ ⟨y, hy⟩)
  have hQ1 : Q ≠ ⊥ := by
    intro h
    have : rank Q ≤ 1 :=
      rank_le_one_of_card_le hp hQp (by rw [h, Subgroup.card_bot]; exact hp.one_lt.le)
    omega
  have hQ2 : 2 ≤ rank Q := by omega
  have hπ : 2 ≤ Nat.card (primesOfOrder (generalizedFittingSubgroupOf H)) := by
    refine two_le_card_primesOfOrder (Ne.symm hp2) ?_ (mem_primesOfOrder_of_qCoreOf_ne_bot hp hQ1)
    show 2 ∈ (Nat.card (generalizedFittingSubgroupOf H)).primeFactors
    rw [Nat.mem_primeFactors]
    refine ⟨Nat.prime_two, ?_, Nat.card_pos.ne'⟩
    have h := Subgroup.orderOf_dvd_natCard _ (bender1970_4_1 hG ht hH)
    rwa [ht] at h
  obtain ⟨P, hPQ, hPcyc, hPexp, hPN, hPZ⟩ :=
    exists_noncyclic_exponent_le_upperCentral hp hp2 hQp (not_isCyclic_of_two_le_rank hp hQp hQ2)
  have hPp : IsPGroup p P := hQp.to_le hPQ
  have hP1 : P ≠ ⊥ := by
    have : Nontrivial P := Nontrivial.of_not_isCyclic hPcyc
    exact (Subgroup.nontrivial_iff_ne_bot P).mp this
  have hHN : H ≤ Subgroup.normalizer (Q : Set G) :=
    le_normalizer_of_isNormalIn (qCoreOf_normal_in H p)
  have hTP : (T : Subgroup G) ≤ Subgroup.normalizer (P : Set G) := hTH.trans (hHN.trans hPN)
  have hPodd : Odd (Nat.card P) := by
    obtain ⟨k, hk⟩ := hPp.exists_card_eq
    rw [hk]
    exact (hp.odd_of_ne_two hp2).pow
  have hPC : ∀ v ∈ P, v ≠ 1 → Subgroup.centralizer ({v} : Set G) ≤ H := by
    intro v hv hv1
    obtain ⟨E, hEQ, hE, hE3, hvE⟩ :=
      exists_isElemAbelian_rank_three_mem hp hQp (by omega) (hPQ hv) (hPexp v hv) (hPZ v hv)
    exact bender1970_3_7 hG ht hH hp hp2 htQ hEQ hE hE3 hvE hv1
  set A := omegaOneOfComm 2 (T : Subgroup G) hcommT with hAdef
  have hAT : A ≤ T := omegaOneOfComm_le _ hcommT
  have hZPN : (T : Subgroup G) ≤
      Subgroup.normalizer ((P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G) : Set G) :=
    fun x hx => mem_normalizer_inf (hTP hx) (Bender35.mem_normalizer_centralizer (hTP hx))
  have hZPodd : Odd (Nat.card (P ⊓ Subgroup.centralizer (P : Set G) : Subgroup G)) :=
    Odd.of_dvd_nat hPodd (Subgroup.card_dvd_of_le inf_le_left)
  have hZP1 : P ⊓ Subgroup.centralizer (P : Set G) ≠ ⊥ :=
    inf_centralizer_ne_bot_of_isPGroup hp hPp hPp Subgroup.le_normalizer hP1
  obtain ⟨B₁, hB₁, hB₁'⟩ : ∃ B₁ : Subgroup A, B₁.index = 2 ∧
      ¬ (P ⊓ Subgroup.centralizer (P : Set G)) ⊓
        Subgroup.centralizer ((B₁.map A.subtype : Subgroup G) : Set G) ≤ ⊥ := by
    by_contra hcon
    push Not at hcon
    exact hZP1 (le_bot_iff.mp (le_of_forall_hyperplane hcommT htT ht hZPN hZPodd hcon))
  obtain ⟨v₁', hv₁'1⟩ := Subgroup.ne_bot_iff_exists_ne_one.mp (fun h => hB₁' (le_of_eq h))
  set v₁ : G := (v₁' : G) with hv₁def
  have hv₁1 : v₁ ≠ 1 := fun h => hv₁'1 (Subtype.ext h)
  have hv₁P : v₁ ∈ P := v₁'.2.1.1
  have hv₁Z : v₁ ∈ Subgroup.centralizer (P : Set G) := v₁'.2.1.2
  have hv₁R : v₁ ∈ Subgroup.centralizer ((B₁.map A.subtype : Subgroup G) : Set G) := v₁'.2.2
  have hPv₁ : ¬ P ≤ Subgroup.zpowers v₁ := by
    intro h
    apply hPcyc
    have : IsCyclic (P.subgroupOf (Subgroup.zpowers v₁)) := Subgroup.isCyclic _
    exact (Subgroup.subgroupOfEquivOfLe h).isCyclic.mp this
  obtain ⟨B₂, hB₂, hB₂'⟩ : ∃ B₂ : Subgroup A, B₂.index = 2 ∧
      ¬ P ⊓ Subgroup.centralizer ((B₂.map A.subtype : Subgroup G) : Set G) ≤
        Subgroup.zpowers v₁ := by
    by_contra hcon
    push Not at hcon
    exact hPv₁ (le_of_forall_hyperplane hcommT htT ht hTP hPodd hcon)
  obtain ⟨v₂, ⟨hv₂P, hv₂R⟩, hv₂v₁⟩ := Set.not_subset.mp hB₂'
  have hv₁p : v₁ ^ p = 1 := hPexp v₁ hv₁P
  have hv₂p : v₂ ^ p = 1 := hPexp v₂ hv₂P
  have hv₁o : orderOf v₁ = p := orderOf_eq_prime hv₁p hv₁1
  have hv₂1 : v₂ ≠ 1 := fun h => hv₂v₁ (h ▸ Subgroup.one_mem _)
  have hv₂o : orderOf v₂ = p := orderOf_eq_prime hv₂p hv₂1
  set V₂ := Subgroup.zpowers v₁ ⊔ Subgroup.zpowers v₂ with hV₂def
  have h12 : Subgroup.zpowers v₁ ≤
      Subgroup.centralizer ((Subgroup.zpowers v₂ : Subgroup G) : Set G) := by
    rw [centralizer_zpowers_eq', Subgroup.zpowers_le, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact ((Subgroup.mem_centralizer_iff.mp hv₁Z) v₂ hv₂P).symm
  have hV₂el : CFSG.Open.IsElemAbelian p V₂ :=
    isElemAbelian_sup (isElemAbelian_zpowers hv₁p) (isElemAbelian_zpowers hv₂p) h12
  have hdisj : Disjoint (Subgroup.zpowers v₁) (Subgroup.zpowers v₂) := by
    rw [disjoint_iff]
    set I := Subgroup.zpowers v₁ ⊓ Subgroup.zpowers v₂ with hI
    have hI1 : I ≤ Subgroup.zpowers v₁ := inf_le_left
    have hdvd : Nat.card I ∣ p := by
      rw [← hv₁o, ← Nat.card_zpowers]
      exact Subgroup.card_dvd_of_le hI1
    rcases (Nat.dvd_prime hp).mp hdvd with h | h
    · exact Subgroup.eq_bot_of_card_eq I h
    · exfalso
      apply hv₂v₁
      have h1 : I = Subgroup.zpowers v₁ :=
        Subgroup.eq_of_le_of_card_ge hI1 (by rw [h, Nat.card_zpowers, hv₁o])
      have h2 : Subgroup.zpowers v₁ ≤ Subgroup.zpowers v₂ := h1 ▸ inf_le_right
      have h3 : Subgroup.zpowers v₁ = Subgroup.zpowers v₂ :=
        Subgroup.eq_of_le_of_card_ge h2 (by rw [Nat.card_zpowers, Nat.card_zpowers, hv₁o, hv₂o])
      rw [h3]
      exact Subgroup.mem_zpowers v₂
  have hV₂card : Nat.card V₂ = p ^ 2 := by
    rw [hV₂def, card_sup_eq_mul_of_disjoint_of_le_normalizer _ _
      (le_trans (by
        rw [centralizer_zpowers_eq', Subgroup.zpowers_le, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        exact (Subgroup.mem_centralizer_iff.mp hv₁Z) v₂ hv₂P)
        (Subgroup.centralizer_le_normalizer _)) hdisj,
      Nat.card_zpowers, Nat.card_zpowers, hv₁o, hv₂o, pow_two]
  have hV₂P : V₂ ≤ P := sup_le (Subgroup.zpowers_le.mpr hv₁P) (Subgroup.zpowers_le.mpr hv₂P)
  have hV₂Q : V₂ ≤ Q := hV₂P.trans hPQ
  have hV₂C : ∀ v ∈ V₂, v ≠ 1 → Subgroup.centralizer ({v} : Set G) ≤ H :=
    fun v hv hv1 => hPC v (hV₂P hv) hv1
  have hV₂1 : V₂ ≠ ⊥ := fun h => hv₁1 (by
    have : v₁ ∈ V₂ := (le_sup_left : Subgroup.zpowers v₁ ≤ V₂) (Subgroup.mem_zpowers v₁)
    rw [h] at this
    exact Subgroup.mem_bot.mp this)
  set R₁ := B₁.map A.subtype with hR₁def
  have hR₁T : R₁ ≤ T := (Subgroup.map_subtype_le B₁).trans hAT
  have hR₁r : rank R₁ = rank (T : Subgroup G) - 1 := rank_hyperplane T.isPGroup hcommT B₁ hB₁
  have hb : ∀ s ∈ (T : Subgroup G), orderOf s = 2 →
      V₂ ≤ Subgroup.centralizer ({s} : Set G) → benderM s = {H} := fun s hsT hs hsV =>
    benderM_eq_of_typePP hG ht hH T htT hp hp2 hπ hQ2 hV₂Q hV₂el hV₂card hV₂C hs hsT hsV
  have hc : ∀ W ≤ (T : Subgroup G), IsKleinFour W →
      (∀ w ∈ W, w ≠ 1 → Subgroup.centralizer ({w} : Set G) ≤ H) → False :=
    fun W hWT hW hWC => false_of_isKleinFour hG ht hH T htT hp hp2 hπ hQ2 hR₁T hR₁r (hPQ hv₁P)
      hv₁R (hPC v₁ hv₁P hv₁1) hWT hW hWC
  set W₀ := (T : Subgroup G) ⊓ Subgroup.centralizer (V₂ : Set G) with hW₀def
  have huniq : ∀ a ∈ W₀, ∀ b ∈ W₀, a ^ 2 = 1 → b ^ 2 = 1 → a ≠ 1 → b ≠ 1 → a = b := by
    intro a ha b hb' ha2 hb2 ha1 hb1
    by_contra hab
    have hcomm : Commute a b := congrArg Subtype.val (hTab.is_comm.comm ⟨a, ha.1⟩ ⟨b, hb'.1⟩)
    have haa : a * a = 1 := by rw [← pow_two]; exact ha2
    have hbb : b * b = 1 := by rw [← pow_two]; exact hb2
    have hW := isKleinFour_kleinFourOfCommutingInvolutions a b haa hbb ha1 hb1 hab hcomm
    have hWW₀ : kleinFourOfCommutingInvolutions a b haa hbb hcomm ≤ W₀ := by
      intro y hy
      change y ∈ ({a * b, a, b, 1} : Set G) at hy
      simp only [Set.mem_insert_iff, Set.mem_singleton_iff] at hy
      rcases hy with rfl | rfl | rfl | rfl
      · exact W₀.mul_mem ha hb'
      · exact ha
      · exact hb'
      · exact W₀.one_mem
    refine hc _ (hWW₀.trans inf_le_left) hW fun w hw hw1 => ?_
    have hwW₀ := hWW₀ hw
    have hw2 : orderOf w = 2 := by
      refine orderOf_eq_prime ?_ hw1
      have h := Monoid.pow_exponent_eq_one
        (⟨w, hw⟩ : kleinFourOfCommutingInvolutions a b haa hbb hcomm)
      rw [hW.exponent_two] at h
      exact congrArg Subtype.val h
    have hwV : V₂ ≤ Subgroup.centralizer ({w} : Set G) := fun v hv => by
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact (Subgroup.mem_centralizer_iff.mp hwW₀.2) v hv
    have hHw : H ∈ benderM w := by rw [hb w hwW₀.1 hw2 hwV]; rfl
    exact centralizer_le_of_mem_benderM hHw
  have hr3 : rank (T : Subgroup G) = 3 := by
    have hlow := hG.three_le_rank_sylow T
    set W := (B₁ ⊓ B₂).map A.subtype with hWdef
    have hWW₀ : W ≤ W₀ := by
      rintro _ ⟨x, hx, rfl⟩
      refine ⟨hAT x.2, ?_⟩
      show (x : G) ∈ Subgroup.centralizer (V₂ : Set G)
      rw [Subgroup.mem_centralizer_iff]
      intro v hv
      have hle : V₂ ≤ Subgroup.centralizer ({(x : G)} : Set G) := by
        refine sup_le ?_ ?_
        · rw [Subgroup.zpowers_le, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
          exact ((Subgroup.mem_centralizer_iff.mp hv₁R) x ⟨x, hx.1, rfl⟩).symm
        · rw [Subgroup.zpowers_le, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
          exact ((Subgroup.mem_centralizer_iff.mp hv₂R) x ⟨x, hx.2, rfl⟩).symm
      exact CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hle hv)
    have hWsq : ∀ x ∈ W, x ^ 2 = 1 := by
      rintro _ ⟨x, -, rfl⟩
      exact x.2.2
    have hW2 : Nat.card W ≤ 2 := by
      by_contra hlt
      push Not at hlt
      obtain ⟨a, haW, ha1, -⟩ := exists_mem_ne_one_ne (Q := W) hlt 1
      obtain ⟨b, hbW, hb1, hba⟩ := exists_mem_ne_one_ne (Q := W) hlt a
      exact hba (huniq b (hWW₀ hbW) a (hWW₀ haW) (hWsq b hbW) (hWsq a haW) hb1 ha1)
    have hidx : (B₁ ⊓ B₂).index ≤ 4 := (Subgroup.index_inf_le).trans (by rw [hB₁, hB₂])
    have hcardA : Nat.card A = 2 ^ CFSG.Open.pRank 2 (T : Subgroup G) :=
      card_omegaOneOfComm Nat.prime_two _ hcommT T.isPGroup
    have h1 := (B₁ ⊓ B₂).card_mul_index
    rw [hcardA, ← Subgroup.card_map_of_injective A.subtype_injective, ← hWdef] at h1
    have h8 : 2 ^ CFSG.Open.pRank 2 (T : Subgroup G) ≤ 2 ^ 3 := by
      rw [← h1]
      calc Nat.card W * (B₁ ⊓ B₂).index ≤ 2 * 4 := Nat.mul_le_mul hW2 hidx
        _ = 2 ^ 3 := by norm_num
    have h3' := (Nat.pow_le_pow_iff_right (by norm_num : 1 < 2)).mp h8
    rw [rank_eq_pRank_of_isPGroup Nat.prime_two T.isPGroup] at hlow ⊢
    omega
  have hHt : benderM t = {H} := hb t htT ht (hV₂Q.trans htQ)
  have hO2 : qCoreOf H 2 ≤ W₀ := le_inf (qCoreOf_two_le_sylow T hTH)
    ((qCoreOf_centralizer_of_ne H hp Nat.prime_two hp2).trans (Subgroup.centralizer_le hV₂Q))
  have hKW : ∀ K : Subgroup G, IsComponentOf K H → (T : Subgroup G) ⊓ K ≤ W₀ := fun K hK =>
    le_inf inf_le_left (inf_le_right.trans ((le_sSup (s := {E : Subgroup G | IsComponentOf E H})
      hK).trans ((componentLayerOf_le_centralizer_fitting H).trans (Subgroup.centralizer_le
        (hV₂Q.trans (qCoreOf_le_fittingSubgroupOf H p hp))))))
  have htZ : ∀ h ∈ H, h * t * h⁻¹ = t := mem_center_of_forall_eq
    (hG.isAStar_of_isCoatom hHco) T hTH hTab huniq hO2 hKW ht (bender1970_4_1 hG ht hH)
  have hHC : H ≤ Subgroup.centralizer ({t} : Set G) := fun h hh => by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    calc h * t = h * t * h⁻¹ * h := by group
      _ = t * h := by rw [htZ h hh]
  obtain ⟨s, hsR, hs, hsH⟩ := bender1970_3_3 hG ht hH T htT hR₁T hR₁r
  have hsT := hR₁T hsR
  obtain ⟨n, -, hns⟩ := exists_conj_of_rank_eq_three hG.nonabelian T hTab hr3 htT hsT ht hs
  obtain ⟨M, hM, hMH⟩ := hG.exists_mem_benderM_ne hs hsH
  have hMeq : M = H.map (MulAut.conj n).toMonoidHom := by
    have h := benderM_conj_eq_singleton n hHt
    rw [hns] at h
    rw [h] at hM
    exact hM
  have htM : t ∈ M := hG.sylow_le_of_mem_benderM T hsT hM htT
  have hv₁s : v₁ ∈ Subgroup.centralizer ({s} : Set G) := by
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact ((Subgroup.mem_centralizer_iff.mp hv₁R) s hsR).symm
  have hv₁M : v₁ ∈ M := centralizer_le_of_mem_benderM hM hv₁s
  have hQM : qCoreOf M p ≤ Subgroup.centralizer ({t} : Set G) := by
    have hcopp : Nat.Coprime p (orderOf t) := by
      rw [ht]
      exact (Nat.coprime_primes hp Nat.prime_two).mpr hp2
    have hv₁p' : IsPGroup p (Subgroup.zpowers v₁) :=
      IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hv₁o, pow_one])
    have hMN := le_normalizer_of_isNormalIn (qCoreOf_normal_in M p)
    have hT1 := bender1970_1_1_thompson p hp (Subgroup.zpowers v₁) (Subgroup.zpowers t)
      (qCoreOf M p) hv₁p' (qCoreOf_isPGroup M p) (Bender35.pResidualOf_zpowers_eq hp hcopp)
      (Subgroup.zpowers_le.mpr (hMN hv₁M)) (Subgroup.zpowers_le.mpr (hMN htM))
      (by
        rw [Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq',
          Subgroup.zpowers_le]
        exact htQ (hPQ hv₁P))
      (by
        rw [Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq',
          centralizer_zpowers_eq']
        intro x hx
        exact hHC (hPC v₁ hv₁P hv₁1 hx.2))
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (Subgroup.mem_centralizer_iff.mp (hT1 (Subgroup.mem_zpowers t))) x hx
  have hQMH : qCoreOf M p ≤ H := hQM.trans (centralizer_le_of_mem_benderM hH)
  set V' := V₂.map (MulAut.conj n).toMonoidHom with hV'def
  have hQM' : qCoreOf M p = Q.map (MulAut.conj n).toMonoidHom := by
    rw [hMeq]
    exact qCoreOf_conjugateSubgroup H n p
  have hV'Q : V' ≤ qCoreOf M p := by
    rw [hQM']
    exact Subgroup.map_mono hV₂Q
  have hV'el : CFSG.Open.IsElemAbelian p V' := isElemAbelian_map_conj hV₂el n
  have hV'card : Nat.card V' = p ^ 2 := by
    rw [Subgroup.card_map_of_injective (MulAut.conj n).injective, hV₂card]
  have hV'1 : V' ≠ ⊥ := by
    rw [hV'def, Ne, Subgroup.map_eq_bot_iff_of_injective _ (MulAut.conj n).injective]
    exact hV₂1
  have habc' : Bender39Conditions s M T V' p := by
    refine Or.inr (Or.inl ⟨?_, hV'el, hV'card⟩)
    rintro _ ⟨v, hv, rfl⟩ hv1
    have hv1' : v ≠ 1 := fun h => hv1 (by rw [h, map_one])
    refine ⟨?_, ?_⟩
    · rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, MulEquiv.coe_toMonoidHom, MulAut.conj_apply,
        ← hns]
      have htv : t * v = v * t := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (htQ (hV₂Q hv))).symm
      calc n * t * n⁻¹ * (n * v * n⁻¹) = n * (t * v) * n⁻¹ := by group
        _ = n * (v * t) * n⁻¹ := by rw [htv]
        _ = n * v * n⁻¹ * (n * t * n⁻¹) := by group
    · rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, ← map_conj_centralizer_singleton, hMeq]
      exact Subgroup.map_mono (hV₂C v hv hv1')
  have hQM1 : qCoreOf M p ≠ ⊥ := fun h => hV'1 (le_bot_iff.mp (h ▸ hV'Q))
  have hπM := two_le_card_primes_of_benderM hG ht hH hs hM hp hp2 hπ hQM1
  have h := (bender1970_3_9 hG hs hM T hsT hp hp2 hV'Q ht htT hH (Ne.symm hMH) hπM
    (hV'Q.trans hQMH) habc').2.2 (hV'Q.trans hQM)
  have h2 : 2 ≤ rank (qCoreOf M p) := le_rank hp hV'Q hV'el hV'card
  omega

end Bender42

theorem le_qCoreOf_of_le_fittingSubgroupOf {H E : Subgroup G} {q : ℕ} (hq : q.Prime)
    (hEF : E ≤ CFSG.fittingSubgroupOf H) (hE : IsPGroup q E) : E ≤ qCoreOf H q := by
  have : Fact q.Prime := ⟨hq⟩
  intro x hx
  obtain ⟨x', hx'F, rfl⟩ := hEF hx
  obtain ⟨k, hk⟩ := hE ⟨_, hx⟩
  have hk' : x' ^ q ^ k = 1 := Subtype.ext (by
    have := congrArg Subtype.val hk
    simpa using this)
  exact ⟨x', mem_pCore_of_mem_normal_nilpotent hq CFSG.fittingSubgroup_normal
    CFSG.fittingSubgroup_nilpotent hx'F hk', rfl⟩

theorem bender1970_4_2
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) : rank (oddCoreOf (CFSG.fittingSubgroupOf H)) ≤ 2 := by
  set F := CFSG.fittingSubgroupOf H with hFdef
  have hOF : oddCoreOf F ≤ F := Subgroup.map_subtype_le _
  have hodd : Odd (Nat.card (oddCoreOf F)) := odd_card_oddCoreOf F
  refine rank_le fun q hq => ?_
  by_cases hq2 : q = 2
  · subst hq2
    refine (CFSG.SectionRank.pRank_le hq.one_lt fun E hEX hE => ?_).trans (Nat.zero_le 2)
    rw [pow_zero]
    have hEp : IsPGroup 2 E := fun x => ⟨1, by rw [pow_one]; exact Subtype.ext (hE.2 x x.2)⟩
    have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    obtain ⟨k, hk⟩ := hEp.exists_card_eq
    have hdvd : 2 ^ k ∣ Nat.card (oddCoreOf F) := hk ▸ Subgroup.card_dvd_of_le hEX
    rcases k with _ | k
    · rw [hk, pow_zero]
    · exfalso
      exact (Nat.not_even_iff_odd.mpr hodd)
        (even_iff_two_dvd.mpr ((dvd_pow_self 2 (Nat.succ_ne_zero k)).trans hdvd))
  · have : Fact q.Prime := ⟨hq⟩
    refine le_trans ?_ ((pRank_le_rank hq _).trans
      (Bender42.rank_qCoreOf_le_two hG ht hH hq hq2))
    refine CFSG.SectionRank.pRank_le hq.one_lt fun E hEX hE => ?_
    have hEp : IsPGroup q E := fun x => ⟨1, by rw [pow_one]; exact Subtype.ext (hE.2 x x.2)⟩
    obtain ⟨k, hk⟩ := hEp.exists_card_eq
    rw [hk]
    exact Nat.pow_le_pow_right hq.pos
      (CFSG.SectionRank.le_pRank hq.one_lt (le_qCoreOf_of_le_fittingSubgroupOf hq
        (hEX.trans hOF) hEp) hE hk)

end CFSG.Walter
