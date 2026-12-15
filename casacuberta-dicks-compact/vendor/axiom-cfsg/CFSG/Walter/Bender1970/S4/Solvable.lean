/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S4/Solvable.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `Subsingleton Y'` from `Group.IsPerfect.subsingleton_of_isMulCommutative` (no longer an instance).
-- VENDOR: `map_derivedSeries_*` → `Subgroup.map_derivedSeries_*` (ambiguous with the deprecated root aliases).
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
import CFSG.FeitThompson.OddOrderTheorem
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.KCoreOpen
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.Layer
public import CFSG.LocalAnalysis.ComponentClassification.TwoResidual
public import CFSG.LocalAnalysis.SectionRank.Ccomm.ElementaryAut
public import CFSG.LocalAnalysis.SectionRank.Ccomm.FrattiniAut
public import CFSG.LocalAnalysis.SectionRank.Ccomm.PGroupBasics
public import CFSG.LocalAnalysis.SectionRank.Ccomm.RankTwo
public import CFSG.LocalAnalysis.SectionRank.Ccomm.Supercritical
public import CFSG.LocalAnalysis.SectionRank.PRank
public import CFSG.Open.LocalVocabulary
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PStability
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.Burnside.NormalComplement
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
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
public import CFSG.Walter.AStar.Basic
public import CFSG.Walter.Bender1970.S1.GLTwo
public import CFSG.Walter.Bender1970.S1.PCoreRankTwo
public import CFSG.Walter.Bender1970.S1.QdNotInvolved
public import CFSG.Walter.Bender1970.S1.Rank
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.Generation
public import CFSG.Walter.Bender1970.S2.OddFitting
public import CFSG.Walter.Bender1970.S3.ABar
public import CFSG.Walter.Bender1970.S3.Abelian
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.OStar
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.Setup
public import CFSG.Walter.Bender1970.S3.TransitivitySetup
public import CFSG.Walter.Bender1970.S38.AbelianNormal
public import CFSG.Walter.Bender1970.S38.Types
public import CFSG.Walter.Bender1970.S4.Rank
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
import all CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PStability

public section

namespace CFSG.Walter

open CFSG.GorensteinWalter CFSG.Open CFSG.SectionRank CFSG.SectionRank.Ccomm

section Perfect

variable {G : Type*} [Group G]

theorem le_ker_of_isPerfect {A : Type*} [Group A] [Group.IsSolvable A] (K : Subgroup G)
    [Group.IsPerfect K] (f : G →* A) : K ≤ f.ker := by
  have : Group.IsPerfect (f.comp K.subtype).range := Group.IsPerfect.range _
  have : Subsingleton (f.comp K.subtype).range := by
    by_contra h
    rw [not_subsingleton_iff_nontrivial] at h
    exact Group.IsPerfect.not_isSolvable (f.comp K.subtype).range inferInstance
  intro k hk
  have h1 : (⟨f k, ⟨k, hk⟩, rfl⟩ : (f.comp K.subtype).range) = 1 := Subsingleton.elim _ _
  exact congrArg Subtype.val h1

theorem eq_bot_of_isPerfect_of_le_isSolvable {K L : Subgroup G} [Group.IsPerfect K] (hKL : K ≤ L)
    (hL : Group.IsSolvable L) : K = ⊥ := by
  have : Group.IsSolvable K :=
    Group.isSolvable_of_isSolvable_injective (f := Subgroup.inclusion hKL)
      (Subgroup.inclusion_injective hKL)
  have : Subsingleton K := by
    by_contra h
    rw [not_subsingleton_iff_nontrivial] at h
    exact Group.IsPerfect.not_isSolvable K inferInstance
  exact Subgroup.eq_bot_of_subsingleton K

theorem exists_derivedSeries_succ_eq (X : Type*) [Group X] [Finite X] :
    ∃ n : ℕ, Subgroup.derivedSeries X (n + 1) = Subgroup.derivedSeries X n := by
  by_contra h
  push Not at h
  have key : ∀ n : ℕ, Nat.card (Subgroup.derivedSeries X n) + n ≤ Nat.card X := by
    intro n
    induction n with
    | zero => rw [Subgroup.derivedSeries_zero, Subgroup.card_top, add_zero]
    | succ n ih =>
      have hle : Subgroup.derivedSeries X (n + 1) ≤ Subgroup.derivedSeries X n :=
        Subgroup.derivedSeries_antitone X (Nat.le_succ n)
      have hlt : Nat.card (Subgroup.derivedSeries X (n + 1)) < Nat.card (Subgroup.derivedSeries X n) :=
        Subgroup.card_lt_of_lt (lt_of_le_of_ne hle (h n))
      omega
  have h1 := key (Nat.card X)
  have h2 := Nat.card_pos (α := Subgroup.derivedSeries X (Nat.card X))
  omega

end Perfect

section GLTwo

theorem matrix_fin_two_eq_one_or_neg_one {k : Type*} [Field k] {M : Matrix (Fin 2) (Fin 2) k}
    (h2 : (2 : k) ≠ 0) (hM : M * M = 1) (hdet : M.det = 1) : M = 1 ∨ M = -1 := by
  obtain ⟨a, b, c, d, rfl⟩ : ∃ a b c d, M = !![a, b; c, d] :=
    ⟨M 0 0, M 0 1, M 1 0, M 1 1, Matrix.eta_fin_two M⟩
  rw [Matrix.det_fin_two_of] at hdet
  rw [Matrix.mul_fin_two, Matrix.one_fin_two] at hM
  have e00 := congrFun (congrFun hM 0) 0
  have e01 := congrFun (congrFun hM 0) 1
  have e10 := congrFun (congrFun hM 1) 0
  simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.empty_val', Matrix.cons_val_fin_one] at e00 e01 e10
  have hs : a + d ≠ 0 := fun hs => h2 (by linear_combination -e00 - hdet + a * hs)
  have hb : b = 0 :=
    (mul_eq_zero.1 (show b * (a + d) = 0 by linear_combination e01)).resolve_right hs
  have hc : c = 0 :=
    (mul_eq_zero.1 (show c * (a + d) = 0 by linear_combination e10)).resolve_right hs
  subst hb hc
  have ha0 : a ≠ 0 := fun ha => by rw [ha] at e00; simp at e00
  have hd : d = a := sub_eq_zero.1 ((mul_eq_zero.1 (show a * (d - a) = 0 by
    linear_combination hdet - e00)).resolve_left ha0)
  subst hd
  rcases mul_eq_zero.1 (show (d - 1) * (d + 1) = 0 by linear_combination e00) with ha | ha
  · left
    rw [sub_eq_zero.1 ha, Matrix.one_fin_two]
  · right
    rw [eq_neg_of_add_eq_zero_left ha, Matrix.one_fin_two]
    ext i j
    fin_cases i <;> fin_cases j <;> simp

theorem eq_bot_of_isPerfect_le_mulAut {p : ℕ} [hp : Fact p.Prime] (hp2 : p ≠ 2) {W : Type*}
    [Group W] [Finite W]
    (hcomm : ∀ a b : W, a * b = b * a) (hpow : ∀ a : W, a ^ p = 1) (hcard : Nat.card W ≤ p ^ 2)
    {Y : Subgroup (MulAut W)} (hY : BenderSuzuki.HasAbelianSylow 2 Y) [Group.IsPerfect Y] :
    Y = ⊥ := by
  classical
  have hWp : IsPGroup p W := fun w => ⟨1, by rw [pow_one, hpow]⟩
  obtain ⟨d, hd⟩ := hWp.exists_card_eq
  have hd2 : d ≤ 2 := by
    rw [hd] at hcard
    exact (Nat.pow_le_pow_iff_right hp.out.one_lt).1 hcard
  obtain ⟨e⟩ := nonempty_mulEquiv_of_elementary hcomm hpow hd
  set φ := elemAutEquivGL e with hφ
  set Y' := Y.map φ.toMonoidHom with hY'
  have : Group.IsPerfect Y' := Group.IsPerfect.map _
  suffices hY'1 : Y' = ⊥ by
    rwa [hY', Subgroup.map_eq_bot_iff_of_injective _ φ.injective] at hY'1
  have hY'syl : BenderSuzuki.HasAbelianSylow 2 Y' :=
    hY.of_mulEquiv (Y.equivMapOfInjective φ.toMonoidHom φ.injective)
  have hdet : ∀ g ∈ Y', Matrix.GeneralLinearGroup.det g = 1 := fun g hg =>
    le_ker_of_isPerfect Y' Matrix.GeneralLinearGroup.det hg
  rcases Nat.lt_or_ge d 2 with hlt | hge
  ·
    have hc : ∀ a b : GL (Fin d) (ZMod p), a * b = b * a := by
      interval_cases d
      · intro a b
        exact Subsingleton.elim _ _
      · exact GL_one_comm
    have : IsMulCommutative Y' := ⟨⟨fun a b => Subtype.ext (hc a b)⟩⟩
    haveI := Group.IsPerfect.subsingleton_of_isMulCommutative (G := Y')
    exact Subgroup.eq_bot_of_subsingleton Y'
  have hd2' : d = 2 := le_antisymm hd2 hge
  subst hd2'
  have h2 : (2 : ZMod p) ≠ 0 := by
    intro h
    have h' : ((2 : ℕ) : ZMod p) = 0 := by exact_mod_cast h
    rw [ZMod.natCast_eq_zero_iff] at h'
    exact hp2 ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two).mp h')
  have hinv : ∀ g ∈ Y', g ^ 2 = 1 → g ≠ 1 → g = -1 := by
    intro g hg hg2 hg1
    have hM : (g : Matrix (Fin 2) (Fin 2) (ZMod p)) * g = 1 := by
      rw [← Units.val_mul, ← pow_two, hg2, Units.val_one]
    have hdetM : (g : Matrix (Fin 2) (Fin 2) (ZMod p)).det = 1 := by
      have h' := congrArg Units.val (hdet g hg)
      simpa [Matrix.GeneralLinearGroup.val_det_apply] using h'
    rcases matrix_fin_two_eq_one_or_neg_one h2 hM hdetM with h | h
    · exact absurd (Units.ext h) hg1
    · exact Units.ext (by rw [h, Units.val_neg, Units.val_one])
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨S⟩ : Nonempty (Sylow 2 Y') := inferInstance
  have hScomm : IsMulCommutative (S : Subgroup Y') := hY'syl S
  have hScyc : IsCyclic (S : Subgroup Y') := by
    by_contra hcyc
    obtain ⟨r, hr, E, hES, -, hEexp, hEcard⟩ := exists_elementary_of_not_isCyclic hScomm hcyc
    have hr2 : r = 2 := by
      have : Fact r.Prime := ⟨hr⟩
      have hE1 : Nontrivial E := by
        rw [← Finite.one_lt_card_iff_nontrivial]
        have := hr.two_le
        nlinarith
      obtain ⟨x, hx⟩ := exists_ne (1 : E)
      have hxo : orderOf (x : Y') = r := orderOf_eq_prime (hEexp x x.2)
        (fun h => hx (Subtype.ext h))
      obtain ⟨k, hk⟩ := S.isPGroup ⟨x, hES x.2⟩
      have hdvd : r ∣ 2 ^ k := by
        rw [← hxo]
        exact orderOf_dvd_of_pow_eq_one (by simpa using congrArg Subtype.val hk)
      exact (Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp (hr.dvd_of_dvd_pow hdvd)
    subst hr2
    obtain ⟨a, haE, ha1, -⟩ := exists_mem_ne_one_ne (Q := E) (by nlinarith) (1 : Y')
    obtain ⟨b, hbE, hb1, hba⟩ := exists_mem_ne_one_ne (Q := E) (by nlinarith) a
    have hav := hinv (a : GL (Fin 2) (ZMod p)) a.2
      (by rw [← Subgroup.coe_pow, hEexp a haE, Subgroup.coe_one])
      (fun h => ha1 (Subtype.ext h))
    have hbv := hinv (b : GL (Fin 2) (ZMod p)) b.2
      (by rw [← Subgroup.coe_pow, hEexp b hbE, Subgroup.coe_one])
      (fun h => hb1 (Subtype.ext h))
    exact hba (Subtype.ext (hbv.trans hav.symm))
  have hodd : Odd (Nat.card Y') := by
    by_contra hodd
    have hmin : (Nat.card Y').minFac = 2 :=
      (Nat.minFac_eq_two_iff _).2 (Nat.not_odd_iff_even.mp hodd).two_dvd
    have hNC := hScyc.normalizer_le_centralizer hmin
    have hScenter : (S : Subgroup Y') ≤
        CFSG.centerIn (G := Y') (Subgroup.normalizer ((S : Subgroup Y') : Set Y')) := by
      intro s hs
      refine ⟨S.le_normalizer hs, ?_⟩
      change s ∈ Subgroup.centralizer ((Subgroup.normalizer ((S : Subgroup Y') : Set Y')) : Set Y')
      rw [Subgroup.mem_centralizer_iff]
      intro n hn
      exact ((Subgroup.mem_centralizer_iff.mp (hNC hn)) s hs).symm
    obtain ⟨N, hNn, hNcop, hquot⟩ :=
      CFSG.exists_normal_coprime_subgroup_and_pgroup_quotient_of_sylow_le_center_normalizer 2 S
        hScenter
    have : Group.IsNilpotent (Y' ⧸ N) := hquot.isNilpotent
    have : Group.IsSolvable (Y' ⧸ N) := inferInstance
    have hN : N = ⊤ := by
      have h := le_ker_of_isPerfect (⊤ : Subgroup Y') (QuotientGroup.mk' N)
      rw [QuotientGroup.ker_mk'] at h
      exact top_le_iff.mp h
    apply hodd
    rw [← Subgroup.card_top (G := Y'), ← hN]
    exact hNcop.odd_of_left
  have : Group.IsSolvable Y' := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hodd
  have : Subsingleton Y' := by
    by_contra h
    rw [not_subsingleton_iff_nontrivial] at h
    exact Group.IsPerfect.not_isSolvable Y' inferInstance
  exact Subgroup.eq_bot_of_subsingleton Y'

end GLTwo

variable {G : Type} [Group G] [Finite G]

theorem le_centralizer_of_isPerfect {D Q : Subgroup G} {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hD : HasAbelianSylowTwo D) [Group.IsPerfect D] (hQp : IsPGroup p Q)
    (hDQ : D ≤ Subgroup.normalizer (Q : Set G)) (hQ2 : rank Q ≤ 2) :
    D ≤ Subgroup.centralizer (Q : Set G) := by
  classical
  have : Fact p.Prime := ⟨hp⟩
  by_cases hQ1 : Q = ⊥
  · intro d _
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    rw [hQ1, SetLike.mem_coe, Subgroup.mem_bot] at hy
    rw [hy, one_mul, mul_one]
  have : Nontrivial Q := (Subgroup.nontrivial_iff_ne_bot Q).mpr hQ1
  obtain ⟨D₀, hD₀c, -, hD₀exp, -, -, hker⟩ := supercritical_witness hp2 hQp
  have hD₀p : IsPGroup p D₀ := hQp.to_subgroup D₀
  obtain ⟨-, hWcomm, hWpow⟩ := frattini_quotient_elementary hD₀p
  have hexpD : ∀ x : D₀, x ^ p = 1 := fun x => Subtype.ext (hD₀exp x x.2)
  have hrankD : CFSG.Open.pRank p (⊤ : Subgroup D₀) ≤ 2 := by
    let ι : D₀ →* G := Q.subtype.comp D₀.subtype
    have hι : Function.Injective ι := Q.subtype_injective.comp D₀.subtype_injective
    have hle : (⊤ : Subgroup D₀).map ι ≤ Q := by
      rintro _ ⟨x, -, rfl⟩
      exact (x : Q).2
    calc CFSG.Open.pRank p (⊤ : Subgroup D₀) ≤ CFSG.Open.pRank p ((⊤ : Subgroup D₀).map ι) :=
          pRank_le_map hp.one_lt ι hι ⊤
      _ ≤ CFSG.Open.pRank p Q := pRank_mono hp.one_lt hle
      _ = rank Q := (rank_eq_pRank_of_isPGroup hp hQp).symm
      _ ≤ 2 := hQ2
  have hWcard : Nat.card (D₀ ⧸ frattini D₀) ≤ p ^ 2 :=
    (rank_two_exponent_prime_order_bound hD₀p hexpD hrankD).2
  let _ : MulDistribMulAction D Q := Subgroup.conjMulDistribMulActionOfLeNormalizer D Q hDQ
  let ρ₀ : D →* MulAut Q := MulDistribMulAction.toMulAut D Q
  have hρ₀ : ∀ (d : D) (x : Q), ((ρ₀ d x : Q) : G) = (d : G) * x * (d : G)⁻¹ :=
    fun _ _ => rfl
  let ρ : D →* MulAut (D₀ ⧸ frattini D₀) := (frattiniAction D₀).comp ρ₀
  have hY : BenderSuzuki.HasAbelianSylow 2 ρ.range :=
    ((show BenderSuzuki.HasAbelianSylow 2 D from hD)).mapSurjective ρ.rangeRestrict
      ρ.rangeRestrict_surjective
  have : Group.IsPerfect ρ.range := Group.IsPerfect.range ρ
  have hρ1 : ρ.range = ⊥ := eq_bot_of_isPerfect_le_mulAut hp2 hWcomm hWpow hWcard hY
  have hρ₀ker : ρ₀.range ≤ (frattiniAction D₀).ker := by
    rintro _ ⟨d, rfl⟩
    rw [MonoidHom.mem_ker]
    have : ρ d ∈ ρ.range := ⟨d, rfl⟩
    rw [hρ1, Subgroup.mem_bot] at this
    exact this
  have : Group.IsPerfect ρ₀.range := Group.IsPerfect.range ρ₀
  have hρ₀p : IsPGroup p ρ₀.range := hker.to_le hρ₀ker
  have hρ₀1 : ρ₀.range = ⊥ := by
    have : Group.IsNilpotent ρ₀.range := hρ₀p.isNilpotent
    have : Subsingleton ρ₀.range := by
      by_contra h
      rw [not_subsingleton_iff_nontrivial] at h
      exact Group.IsPerfect.not_isNilpotent ρ₀.range inferInstance
    exact Subgroup.eq_bot_of_subsingleton _
  intro d hd
  rw [Subgroup.mem_centralizer_iff]
  intro x hx
  have h1 : ρ₀ ⟨d, hd⟩ = 1 := by
    have : ρ₀ ⟨d, hd⟩ ∈ ρ₀.range := ⟨_, rfl⟩
    rw [hρ₀1, Subgroup.mem_bot] at this
    exact this
  have h2 := congrArg (fun α : MulAut Q => ((α ⟨x, hx⟩ : Q) : G)) h1
  simp only [hρ₀, MulAut.one_apply] at h2
  calc x * d = d * x * d⁻¹ * d := by rw [h2]
    _ = d * x := by group

instance componentLayerOf_subgroupOf_normal (H : Subgroup G) :
    ((componentLayerOf H).subgroupOf H).Normal :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer (componentLayerOf_isNormalIn H).1).mpr
    (le_normalizer_of_isNormalIn (componentLayerOf_isNormalIn H))

theorem bender1970_4_3
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) :
    Group.IsSolvable (H ⧸ (componentLayerOf H).subgroupOf H) := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hHA := hG.isAStar_of_isCoatom (isCoatom_of_mem_benderM hH)
  obtain ⟨n, hn⟩ := exists_derivedSeries_succ_eq H
  set D := Subgroup.derivedSeries H n with hDdef
  have : Group.IsPerfect D := Subgroup.isPerfect_iff.mpr (by rw [← Subgroup.derivedSeries_succ, hn])
  set D' := D.map H.subtype with hD'def
  have : Group.IsPerfect D' := Group.IsPerfect.map _
  have hD'H : D' ≤ H := Subgroup.map_subtype_le D
  have hDO : D ≤ oStar H := by
    have : (oStar H).Normal := oStar_normal
    have hodd : Odd (Nat.card (H ⧸ oStar H)) := by
      rw [← Subgroup.index_eq_card, oStar, Subgroup.index_comap_of_surjective _
        (QuotientGroup.mk'_surjective _)]
      exact hHA.2.1
    have : Group.IsSolvable (H ⧸ oStar H) := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hodd
    have h := le_ker_of_isPerfect D (QuotientGroup.mk' (oStar H))
    rwa [QuotientGroup.ker_mk'] at h
  have hD2 : D' ≤ Subgroup.centralizer (qCoreOf H 2 : Set G) := by
    set N := H ⊓ Subgroup.centralizer (qCoreOf H 2 : Set G) with hNdef
    set C := N.subgroupOf H with hCdef
    have : C.Normal := (Subgroup.normal_subgroupOf_iff_le_normalizer inf_le_left).mpr
      fun h hh => mem_normalizer_inf (Subgroup.le_normalizer hh)
        (Bender35.mem_normalizer_centralizer
          (le_normalizer_of_isNormalIn (qCoreOf_normal_in H 2) hh))
    obtain ⟨S⟩ : Nonempty (Sylow 2 H) := inferInstance
    have hSC : (S : Subgroup H) ≤ C := by
      intro s hs
      refine Subgroup.mem_subgroupOf.mpr ⟨s.2, ?_⟩
      have hP : IsPGroup 2 ((S : Subgroup H).map H.subtype) := S.isPGroup.map _
      exact le_centralizer_twoCore_of_hasAbelianSylowTwo hHA.1 (Subgroup.map_subtype_le _) hP
        ⟨s, hs, rfl⟩
    have hodd : Odd (Nat.card (H ⧸ C)) := by
      rw [← Subgroup.index_eq_card]
      have h1 : C.index ∣ (S : Subgroup H).index := Subgroup.index_dvd_of_le hSC
      have h2 : ¬ 2 ∣ (S : Subgroup H).index := S.not_dvd_index
      exact Nat.not_even_iff_odd.mp fun he => h2 (he.two_dvd.trans h1)
    have : Group.IsSolvable (H ⧸ C) := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hodd
    have h := le_ker_of_isPerfect D (QuotientGroup.mk' C)
    rw [QuotientGroup.ker_mk'] at h
    rintro _ ⟨x, hx, rfl⟩
    exact (Subgroup.mem_subgroupOf.mp (h hx)).2
  have hDq : ∀ q : ℕ, q.Prime → q ≠ 2 → D' ≤ Subgroup.centralizer (qCoreOf H q : Set G) :=
    fun q hq hq2 => le_centralizer_of_isPerfect hq hq2 (hG.hasAbelianSylowTwo.subgroup D')
      (qCoreOf_isPGroup H q) (hD'H.trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in H q)))
      (Bender42.rank_qCoreOf_le_two hG ht hH hq hq2)
  have hDF : D' ≤ Subgroup.centralizer (CFSG.fittingSubgroupOf H : Set G) := by
    rw [Subgroup.le_centralizer_iff, (show CFSG.fittingSubgroupOf H = _ from CFSG.GorensteinWalter.fittingSubgroupOf_eq_iSup_qCoreOf H)]
    refine iSup_le fun q => ?_
    have hq : q.1.1.Prime := Nat.prime_of_mem_primeFactors q.1.2
    rw [← Subgroup.le_centralizer_iff]
    by_cases hq2 : q.1.1 = 2
    · rw [hq2]
      exact hD2
    · exact hDq q.1.1 hq hq2
  have hDFs : D' ≤ generalizedFittingSubgroupOf H :=
    le_generalizedFittingSubgroupOf_of_le_oStar hHA (Subgroup.map_mono hDO) hDF
  set E' := (componentLayerOf H).subgroupOf H with hE'def
  set F' := (CFSG.fittingSubgroupOf H).subgroupOf H with hF'def
  have hF'eq : F' = CFSG.fittingSubgroup H :=
    Subgroup.comap_map_eq_self_of_injective H.subtype_injective _
  have hDF' : D ≤ F' ⊔ E' := by
    intro x hx
    have hx' : (x : G) ∈ generalizedFittingSubgroupOf H := hDFs ⟨x, hx, rfl⟩
    rw [hF'def, hE'def, ← Subgroup.subgroupOf_sup (CFSG.fittingSubgroupOf_le H)
      (componentLayerOf_isNormalIn H).1]
    exact Subgroup.mem_subgroupOf.mpr hx'
  have hDE : D ≤ E' := by
    set π := QuotientGroup.mk' E' with hπdef
    have : Group.IsPerfect (D.map π) := Group.IsPerfect.map _
    have hF'solv : Group.IsSolvable F' := by
      rw [hF'eq]
      infer_instance
    have hFsolv : Group.IsSolvable (F'.map π) :=
      Group.isSolvable_of_surjective (MonoidHom.subgroupMap_surjective π F')
    have hle : D.map π ≤ F'.map π := by
      calc D.map π ≤ (F' ⊔ E').map π := Subgroup.map_mono hDF'
        _ = F'.map π ⊔ E'.map π := Subgroup.map_sup _ _ _
        _ = F'.map π := by
          rw [(Subgroup.map_eq_bot_iff _).mpr (QuotientGroup.ker_mk' E').ge, sup_bot_eq]
    have hbot := eq_bot_of_isPerfect_of_le_isSolvable hle hFsolv
    rwa [Subgroup.map_eq_bot_iff, hπdef, QuotientGroup.ker_mk'] at hbot
  rw [Group.isSolvable_def]
  refine ⟨n, ?_⟩
  rw [← Subgroup.map_derivedSeries_eq (QuotientGroup.mk'_surjective E') n, ← hDdef, Subgroup.map_eq_bot_iff,
    QuotientGroup.ker_mk']
  exact hDE

end CFSG.Walter
