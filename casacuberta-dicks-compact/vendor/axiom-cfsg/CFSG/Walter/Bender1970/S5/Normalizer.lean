/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S5/Normalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.Defs
public import CFSG.Assembly.Subnormal
import CFSG.FeitThompson.OddOrderTheorem
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DihedralAut
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970API
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.ControlCore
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
public import CFSG.Walter.Bender1970.S1.GLTwo
public import CFSG.Walter.Bender1970.S1.QdNotInvolved
public import CFSG.Walter.Bender1970.S2.OddFitting
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.CoreExchange
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.Setup
public import CFSG.Walter.Bender1970.S3.Singleton
public import CFSG.Walter.Bender1970.S3.Tools
public import CFSG.Walter.Bender1970.S3.TransitivityMain
public import CFSG.Walter.Bender1970.S3.TransitivitySetup
public import CFSG.Walter.Bender1970.S38.ActionMain
public import CFSG.Walter.Bender1970.S38.OddCore
public import CFSG.Walter.Bender1970.S4.ComponentTools
public import CFSG.Walter.Bender1970.S4.Control
public import CFSG.Walter.Bender1970.S4.FStar
public import CFSG.Walter.Bender1970.S4.Restricted
public import CFSG.Walter.Bender1970.S4.Solvable
public import CFSG.Walter.Bender1970.S4.Tools
public import CFSG.Walter.Bender1970.S5.Solvable
public import CFSG.Walter.Bender1970.S5.Tools
public import CFSG.Walter.Transitivity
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

omit [Finite G] in
theorem componentLayerOf_eq_bot_of_isSolvable {X : Subgroup G} (hX : Group.IsSolvable X) :
    componentLayerOf X = ⊥ := by
  refine le_bot_iff.mp (sSup_le fun K hK => ?_)
  have := isPerfect_of_isComponentOf hK
  exact absurd (eq_bot_of_isPerfect_of_le_isSolvable hK.1 hX) (ne_bot_of_isComponentOf hK)

theorem le_oddCoreOf_of_isSolvable {M D : Subgroup G} (hMs : Group.IsSolvable M)
    (T : Sylow 2 G) (hTM : (T : Subgroup G) ≤ M) (hTab : IsMulCommutative (T : Subgroup G))
    (hDM : D ≤ M) (hTD : (T : Subgroup G) ≤ Subgroup.normalizer (D : Set G))
    (hD : Odd (Nat.card D)) : D ≤ oddCoreOf M := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  set Q := CFSG.pPrimeCore 2 M with hQ
  set π := QuotientGroup.mk' Q with hπ
  have hπs : Function.Surjective π := QuotientGroup.mk'_surjective Q
  set T' : Sylow 2 M := T.subtype hTM with hT'
  set Tb : Subgroup (M ⧸ Q) := (T' : Subgroup M).map π with hTb
  set Db : Subgroup (M ⧸ Q) := (D.subgroupOf M).map π with hDb
  set F := generalizedFittingSubgroupOf (⊤ : Subgroup (M ⧸ Q)) with hF
  have hMbs : Group.IsSolvable (M ⧸ Q) := Group.isSolvable_of_surjective hπs
  have hEb : componentLayerOf (⊤ : Subgroup (M ⧸ Q)) = ⊥ := by
    have : Group.IsSolvable (⊤ : Subgroup (M ⧸ Q)) :=
      Group.isSolvable_of_surjective (f := (Subgroup.topEquiv).symm.toMonoidHom)
        (MulEquiv.surjective _)
    exact componentLayerOf_eq_bot_of_isSolvable this
  have hFT : F ≤ Tb := by
    rw [hF, generalizedFittingSubgroupOf, hEb, sup_bot_eq]
    have hn : (CFSG.fittingSubgroupOf (⊤ : Subgroup (M ⧸ Q))).Normal :=
      normal_of_isNormalIn_top' (fittingSubgroupOf_isNormalIn ⊤)
    have hp : IsPGroup 2 (CFSG.fittingSubgroupOf (⊤ : Subgroup (M ⧸ Q))) :=
      CFSG.isPGroup_of_nilpotent_normal _ hn (CFSG.fittingSubgroupOf_isNilpotent _)
        (pPrimeCore_quotient_pPrimeCore_eq_bot 2)
    have h := hp.le_sylow_of_normal (T'.mapSurjective hπs)
    rwa [Sylow.coe_mapSurjective] at h
  have hTbc : ∀ x ∈ Tb, ∀ y ∈ Tb, x * y = y * x := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    rw [← map_mul, ← map_mul]
    congr 1
    have hx' : (x : G) ∈ (T : Subgroup G) := hx
    have hy' : (y : G) ∈ (T : Subgroup G) := hy
    exact Subtype.ext (show (x : G) * y = y * x from
      congrArg Subtype.val (hTab.is_comm.comm ⟨_, hx'⟩ ⟨_, hy'⟩))
  have hTF : Tb ≤ F := fun x hx => Bender35.inf_centralizer_le_generalizedFitting ⊤
    ⟨trivial, Subgroup.mem_centralizer_iff.mpr fun y hy => (hTbc x hx y (hFT hy)).symm⟩
  have hTbp : IsPGroup 2 Tb := T'.isPGroup.map π
  have hDbodd : ∀ x ∈ Db, Odd (orderOf x) := by
    rintro _ ⟨d, hd, rfl⟩
    refine Odd.of_dvd_nat ?_ (orderOf_map_dvd π d)
    have h1 : orderOf d ∣ Nat.card (D.subgroupOf M) := by
      have := orderOf_dvd_natCard (⟨d, hd⟩ : D.subgroupOf M)
      rwa [Subgroup.orderOf_mk] at this
    rw [natCard_subgroupOf_of_le hDM] at h1
    exact Odd.of_dvd_nat hD h1
  have hinter : ∀ x ∈ Db, x ∈ Tb → x = 1 := by
    intro x hxD hxT
    obtain ⟨k, hk⟩ := (IsPGroup.iff_orderOf.mp hTbp) ⟨x, hxT⟩
    rw [Subgroup.orderOf_mk] at hk
    have h1 := hDbodd x hxD
    rw [hk] at h1
    rcases Nat.eq_zero_or_pos k with rfl | hk0
    · rw [pow_zero, orderOf_eq_one_iff] at hk
      exact hk
    · exact absurd h1 (Nat.not_odd_iff_even.mpr ((Nat.even_pow' hk0.ne').mpr even_two))
  have hTbD : ∀ y ∈ Tb, ∀ d ∈ Db, y * d * y⁻¹ ∈ Db := by
    rintro _ ⟨y, hy, rfl⟩ _ ⟨d, hd, rfl⟩
    refine ⟨y * d * y⁻¹, ?_, by rw [map_mul, map_mul, map_inv]⟩
    have hy' : (y : G) ∈ (T : Subgroup G) := hy
    have hd' : (d : G) ∈ D := hd
    show ((y * d * y⁻¹ : M) : G) ∈ D
    exact (Subgroup.mem_normalizer_iff.mp (hTD hy') d).mp hd'
  have hFn := generalizedFittingSubgroupOf_isNormalIn (⊤ : Subgroup (M ⧸ Q))
  have hcomm : ∀ d ∈ Db, ∀ y ∈ Tb, d * y = y * d := by
    intro d hd y hy
    have hc : d * y * d⁻¹ * y⁻¹ = 1 := by
      refine hinter _ ?_ ?_
      · have : d * y * d⁻¹ * y⁻¹ = d * (y * d⁻¹ * y⁻¹) := by group
        rw [this]
        exact Db.mul_mem hd (hTbD y hy d⁻¹ (Db.inv_mem hd))
      · exact Tb.mul_mem (hFT (hFn.2 d trivial y (hTF hy))) (Tb.inv_mem hy)
    calc d * y = d * y * d⁻¹ * y⁻¹ * (y * d) := by group
      _ = y * d := by rw [hc, one_mul]
  have hDF : Db ≤ F := fun d hd => Bender35.inf_centralizer_le_generalizedFitting ⊤
    ⟨trivial, Subgroup.mem_centralizer_iff.mpr fun y hy => (hcomm d hd y (hFT hy)).symm⟩
  intro x hx
  have h1 : π ⟨x, hDM hx⟩ = 1 :=
    hinter _ ⟨⟨x, hDM hx⟩, Subgroup.mem_subgroupOf.mpr hx, rfl⟩
      (hFT (hDF ⟨⟨x, hDM hx⟩, Subgroup.mem_subgroupOf.mpr hx, rfl⟩))
  rw [hπ, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff] at h1
  exact ⟨⟨x, hDM hx⟩, h1, rfl⟩

theorem oddCoreOf_le_centralizer_of_le {X : Subgroup G} {t : G} (htX : t ∈ X)
    (ht : orderOf t = 2)
    (hF : CFSG.fittingSubgroupOf X ≤ Subgroup.centralizer ({t} : Set G)) :
    oddCoreOf X ≤ Subgroup.centralizer ({t} : Set G) := by
  classical
  set Y := oddCoreOf X with hYdef
  set U := Subgroup.zpowers t with hU
  have hYn : IsNormalIn Y X := oddCoreOf_isNormalIn' X
  have hYodd : Odd (Nat.card Y) := odd_card_oddCoreOf X
  have hYs : Group.IsSolvable Y := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hYodd
  have hFY : CFSG.fittingSubgroupOf Y ≤ CFSG.fittingSubgroupOf X :=
    fittingSubgroupOf_le_of_isSubnormal hYn.1 (isSubnormal_subgroupOf_of_isNormalIn hYn)
  have hUF : U ≤ Subgroup.centralizer (CFSG.fittingSubgroupOf Y : Set G) := by
    rw [hU, Subgroup.zpowers_le, Subgroup.mem_centralizer_iff]
    intro f hf
    exact (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hF (hFY hf)))
  have hUY : U ≤ Subgroup.normalizer (Y : Set G) :=
    Subgroup.zpowers_le.mpr (le_normalizer_of_isNormalIn hYn htX)
  have hcop : Nat.Coprime (Nat.card U) (Nat.card Y) := by
    rw [hU, Nat.card_zpowers, ht]
    exact Nat.coprime_two_left.mpr hYodd
  have hFYn : IsNormalIn (CFSG.fittingSubgroupOf Y) Y := fittingSubgroupOf_isNormalIn Y
  have hcomm : ⁅Y, U⁆ ≤ CFSG.fittingSubgroupOf Y := by
    have h1 : ⁅Y, U⁆ ≤ Y ⊓ Subgroup.centralizer (CFSG.fittingSubgroupOf Y : Set G) := by
      rw [Subgroup.commutator_le]
      intro y hy u hu
      refine Subgroup.mem_inf.mpr ⟨?_, ?_⟩
      · rw [commutatorElement_def, show y * u * y⁻¹ * u⁻¹ = y * (u * y⁻¹ * u⁻¹) by group]
        exact Y.mul_mem hy ((Subgroup.mem_normalizer_iff.mp (hUY hu) y⁻¹).mp (Y.inv_mem hy))
      · show ⁅y, u⁆ ∈ Subgroup.centralizer (CFSG.fittingSubgroupOf Y : Set G)
        rw [Subgroup.mem_centralizer_iff]
        intro f hf
        have hf' : y⁻¹ * f * y ∈ CFSG.fittingSubgroupOf Y := by
          have := hFYn.2 y⁻¹ (Y.inv_mem hy) f hf
          rwa [inv_inv] at this
        have huf : u * f = f * u := ((Subgroup.mem_centralizer_iff.mp (hUF hu)) f hf).symm
        have huf' : u * (y⁻¹ * f * y) = (y⁻¹ * f * y) * u :=
          ((Subgroup.mem_centralizer_iff.mp (hUF hu)) _ hf').symm
        have hk1 : u⁻¹ * f = f * u⁻¹ := (Commute.inv_left (show Commute u f from huf)).eq
        rw [commutatorElement_def]
        calc f * (y * u * y⁻¹ * u⁻¹) = y * ((y⁻¹ * f * y) * u) * y⁻¹ * u⁻¹ := by group
          _ = y * (u * (y⁻¹ * f * y)) * y⁻¹ * u⁻¹ := by rw [huf']
          _ = y * u * y⁻¹ * (f * u⁻¹) := by group
          _ = y * u * y⁻¹ * (u⁻¹ * f) := by rw [hk1]
          _ = y * u * y⁻¹ * u⁻¹ * f := by group
    have h2 : Y ⊓ Subgroup.centralizer (CFSG.fittingSubgroupOf Y : Set G) ≤
        CFSG.fittingSubgroupOf Y := by
      intro x hx
      have hx' : x ∈ Y ⊓ Subgroup.centralizer (generalizedFittingSubgroupOf Y : Set G) := by
        refine ⟨hx.1, ?_⟩
        rw [generalizedFittingSubgroupOf, componentLayerOf_eq_bot_of_isSolvable hYs, sup_bot_eq]
        exact hx.2
      have := Bender35.inf_centralizer_le_generalizedFitting Y hx'
      rwa [generalizedFittingSubgroupOf, componentLayerOf_eq_bot_of_isSolvable hYs,
        sup_bot_eq] at this
    exact h1.trans h2
  have hUY' := le_centralizer_of_le_centralizer_commutator hUY hcop
    (Subgroup.le_centralizer_iff.mp (hcomm.trans (Subgroup.le_centralizer_iff.mp hUF)))
  intro y hy
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  exact (Subgroup.mem_centralizer_iff.mp (hUY' (Subgroup.mem_zpowers t))) y hy

namespace Bender52

variable (hG : BenderCounterexample G)
include hG

theorem isSolvable_centralizer
    {s : G} (hs : orderOf s = 2) :
    Group.IsSolvable (Subgroup.centralizer ({s} : Set G)) := by
  have hs1 : s ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at hs
    omega
  obtain ⟨M, hM⟩ := hG.benderM_nonempty hs1
  have := bender1970_5_1 hG hs hM
  exact Group.isSolvable_of_isSolvable_injective
    (f := Subgroup.inclusion (centralizer_le_of_mem_benderM hM)) (Subgroup.inclusion_injective _)

theorem mem_qCoreOf_two
    {t : G} (ht : orderOf t = 2) {H : Subgroup G} (hH : H ∈ benderM t) :
    t ∈ qCoreOf H 2 := by
  have hHs := bender1970_5_1 hG ht hH
  have hF := bender1970_4_1 hG ht hH
  rw [generalizedFittingSubgroupOf, componentLayerOf_eq_bot_of_isSolvable hHs, sup_bot_eq] at hF
  obtain ⟨t', ht', rfl⟩ := hF
  have h2 : (H.subtype t') ^ 2 = 1 := by rw [← ht]; exact pow_orderOf_eq_one _
  refine ⟨t', mem_pCore_of_mem_normal_nilpotent Nat.prime_two inferInstance inferInstance ht'
    (k := 1) ?_, rfl⟩
  rw [pow_one]
  exact Subtype.ext h2

theorem le_of_isPGroup
    {t : G} (ht : orderOf t = 2) {H : Subgroup G} (hH : H ∈ benderM t)
    (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G)) {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2)
    (hOp : qCoreOf H p ≠ ⊥) {Q : Subgroup G} (hQp : IsPGroup p Q)
    (hTQ : (T : Subgroup G) ≤ Subgroup.normalizer (Q : Set G)) : Q ≤ H := by
  classical
  have : Fact p.Prime := ⟨hp⟩
  have hHco := isCoatom_of_mem_benderM hH
  have hTH := hG.sylow_le_of_mem_benderM T htT hH
  have htO := mem_qCoreOf_two hG ht hH
  set p' : Nat.Primes := ⟨p, hp⟩ with hp'
  set ℱ := section7HFamily (⊤ : Subgroup G) (T : Subgroup G) ({p'} : Set Nat.Primes) with hℱ
  have hmemℱ : ∀ {R : Subgroup G}, IsPGroup p R →
      (T : Subgroup G) ≤ Subgroup.normalizer (R : Set G) → R ∈ ℱ := by
    intro R hR hTR
    refine ⟨le_top, fun q hq => ?_, hTR⟩
    obtain ⟨n, hn⟩ := hR.exists_card_eq
    rw [hn] at hq
    exact Set.mem_singleton_iff.mpr
      (Subtype.ext ((Nat.prime_dvd_prime_iff_eq q.2 hp).mp (q.2.dvd_of_dvd_pow hq)))
  have hpg : ∀ R ∈ ℱ, IsPGroup p R := by
    intro R hR
    refine IsPGroup.of_card (Nat.eq_prime_pow_of_unique_prime_dvd Nat.card_pos.ne'
      fun {d} hd hdR => ?_)
    have h1 : (⟨d, hd⟩ : Nat.Primes) = p' := hR.2.1 ⟨d, hd⟩ hdR
    exact congrArg Subtype.val h1
  have hmax : ∀ R ∈ ℱ, ∃ P ∈ section7HStarFamily (⊤ : Subgroup G) (T : Subgroup G)
      ({p'} : Set Nat.Primes), R ≤ P := by
    intro R hR
    obtain ⟨P, ⟨hPℱ, hRP⟩, hPmax⟩ := Set.exists_max_image {P | P ∈ ℱ ∧ R ≤ P}
      (fun P => Nat.card P) (Set.toFinite _) ⟨R, hR, le_rfl⟩
    exact ⟨P, ⟨hPℱ, fun S hPS hS =>
      (Subgroup.eq_of_le_of_card_ge hPS (hPmax S ⟨hS, hRP.trans hPS⟩)).symm⟩, hRP⟩
  obtain ⟨P, hP, hOP⟩ := hmax (qCoreOf H p) (hmemℱ (qCoreOf_isPGroup H p)
    (hTH.trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in H p))))
  have hPp := hpg P hP.1
  have hTP : (T : Subgroup G) ≤ Subgroup.normalizer (P : Set G) := hP.1.2.2
  have hNO : Subgroup.normalizer (qCoreOf H p : Set G) = H :=
    hG.normalizer_eq_of_isNormalIn hHco (qCoreOf_normal_in H p) hOp
  have hCPH : Subgroup.centralizer ((P ⊓ H : Subgroup G) : Set G) ≤ H :=
    (Subgroup.centralizer_le (le_inf hOP (qCoreOf_normal_in H p).1)).trans
      ((Subgroup.centralizer_le_normalizer _).trans hNO.le)
  have htPH : ⁅P ⊓ H, Subgroup.zpowers t⁆ = ⊥ := by
    rw [Subgroup.commutator_eq_bot_iff_le_centralizer, centralizer_zpowers_eq']
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    have hc1 : t * x * t⁻¹ * x⁻¹ ∈ qCoreOf H 2 := by
      rw [show t * x * t⁻¹ * x⁻¹ = t * (x * t⁻¹ * x⁻¹) by group]
      exact (qCoreOf H 2).mul_mem htO ((qCoreOf_normal_in H 2).2 x hx.2 t⁻¹ (inv_mem htO))
    have hc2 : t * x * t⁻¹ * x⁻¹ ∈ P :=
      P.mul_mem ((Subgroup.mem_normalizer_iff.mp (hTP htT) x).mp hx.1) (P.inv_mem hx.1)
    have hc := eq_one_of_isPGroup_two_of_isPGroup hp hp2 (qCoreOf_isPGroup H 2) hPp hc1 hc2
    calc x * t = (t * x * t⁻¹ * x⁻¹)⁻¹ * (t * x) := by group
      _ = t * x := by rw [hc, inv_one, one_mul]
  have hcop : Nat.Coprime p (orderOf t) := by
    rw [ht]
    exact (Nat.coprime_primes hp Nat.prime_two).mpr hp2
  have hT1 := bender1970_1_1_thompson p hp (P ⊓ H) (Subgroup.zpowers t) P
    (hPp.to_le inf_le_left) hPp (Bender35.pResidualOf_zpowers_eq hp hcop)
    (inf_le_left.trans Subgroup.le_normalizer) (Subgroup.zpowers_le.mpr (hTP htT)) htPH
    (le_bot_iff.mp ((Subgroup.commutator_mono (le_inf inf_le_left (inf_le_right.trans hCPH))
      le_rfl).trans htPH.le))
  have hPH : P ≤ H := by
    intro x hx
    apply centralizer_le_of_mem_benderM hH
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    exact (Subgroup.mem_centralizer_iff.mp (hT1 (Subgroup.mem_zpowers t))) x hx
  have htrans := thompson_transitivity T (hG.hasAbelianSylowTwo T) (hG.three_le_rank_sylow T)
    (fun s hs => isSolvable_centralizer hG hs) (q := p') hp2
  obtain ⟨Q', hQ', hQQ'⟩ := hmax Q (hmemℱ hQp hTQ)
  obtain ⟨c, hc⟩ := htrans P hP Q' hQ'
  have hcH : (c : G) ∈ H := centralizer_le_of_mem_benderM hH
    (Subgroup.centralizer_le (Set.singleton_subset_iff.mpr htT) c.2)
  intro x hx
  have hxQ' := hQQ' hx
  rw [hc] at hxQ'
  obtain ⟨y, hy, hyx⟩ := hxQ'
  rw [← hyx, MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  exact H.mul_mem (H.mul_mem hcH (hPH hy)) (H.inv_mem hcH)

end Bender52

theorem bender1970_5_2
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G)) :
    Subgroup.normalizer ((T : Subgroup G) : Set G) ≤ H := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hTab := hG.hasAbelianSylowTwo T
  have hTc : ∀ x ∈ (T : Subgroup G), ∀ y ∈ (T : Subgroup G), x * y = y * x :=
    fun x hx y hy => congrArg Subtype.val (hTab.is_comm.comm ⟨x, hx⟩ ⟨y, hy⟩)
  have hHco := isCoatom_of_mem_benderM hH
  have hHA := hG.isAStar_of_isCoatom hHco
  have hHs := bender1970_5_1 hG ht hH
  have hTH := hG.sylow_le_of_mem_benderM T htT hH
  have hE := componentLayerOf_eq_bot_of_isSolvable hHs
  have htO := Bender52.mem_qCoreOf_two hG ht hH
  have ht1 : t ≠ 1 := by
    rintro rfl
    rw [orderOf_one] at ht
    omega
  have hT1 : (T : Subgroup G) ≠ ⊥ := fun h => ht1 (by rw [h] at htT; exact htT)
  have hTtop : (T : Subgroup G) ≠ ⊤ := fun h => hHco.1 (top_le_iff.mp (h ▸ hTH))
  by_cases hO : oddCoreOf H = ⊥
  ·
    have hHN : H ≤ Subgroup.normalizer ((T : Subgroup G) : Set G) :=
      le_of_oddCoreOf_le hHA (bender1970_4_3 hG ht hH) T hTH (by rw [hO]; exact bot_le)
        (by rw [hE]; exact bot_le) Subgroup.le_normalizer inf_le_right
    exact ((hHco.le_iff.mp hHN).resolve_left (hG.normalizer_ne_top hT1 hTtop)).le
  intro g hg
  set H' := H.map (MulAut.conj g).toMonoidHom with hH'def
  have hgt : orderOf (g * t * g⁻¹) = 2 := by
    rw [← MulAut.conj_apply, MulEquiv.orderOf_eq, ht]
  have hH' : H' ∈ benderM (g * t * g⁻¹) := map_conj_mem_benderM g hH
  have hTH' : (T : Subgroup G) ≤ H' := by
    intro x hx
    refine ⟨g⁻¹ * x * g, hTH ?_, ?_⟩
    · have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ hg) x).mp hx
      rwa [inv_inv] at this
    · rw [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
      group
  have hFt : CFSG.fittingSubgroupOf H' ≤ Subgroup.centralizer ({t} : Set G) := by
    rw [(show CFSG.fittingSubgroupOf H' = _ from CFSG.GorensteinWalter.fittingSubgroupOf_eq_iSup_qCoreOf H')]
    refine iSup_le fun q => ?_
    have hq : q.1.1.Prime := Nat.prime_of_mem_primeFactors q.1.2
    by_cases hq2 : q.1.1 = 2
    ·
      intro x hx
      rw [hq2] at hx
      obtain ⟨x', hx', rfl⟩ := hx
      have hle : CFSG.pCore 2 H' ≤ ((T.subtype hTH' : Sylow 2 H') : Subgroup H') :=
        IsPGroup.le_sylow_of_normal (CFSG.pCore_isPGroup (p := 2) (G := H')) _
      have hxT : (x' : G) ∈ (T : Subgroup G) := hle hx'
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      exact hTc _ hxT t htT
    ·
      have hOq' : qCoreOf H' q.1.1 = (qCoreOf H q.1.1).map (MulAut.conj g).toMonoidHom :=
        qCoreOf_conjugateSubgroup H g q.1.1
      by_cases hOq : qCoreOf H q.1.1 = ⊥
      · rw [hOq', hOq, Subgroup.map_bot]
        exact bot_le
      have hle : qCoreOf H' q.1.1 ≤ H := Bender52.le_of_isPGroup hG ht hH T htT hq hq2 hOq
        (qCoreOf_isPGroup H' q.1.1)
        (hTH'.trans (le_normalizer_of_isNormalIn (qCoreOf_normal_in H' q.1.1)))
      intro x hx
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have hc1 : t * x * t⁻¹ * x⁻¹ ∈ qCoreOf H 2 := by
        rw [show t * x * t⁻¹ * x⁻¹ = t * (x * t⁻¹ * x⁻¹) by group]
        exact (qCoreOf H 2).mul_mem htO ((qCoreOf_normal_in H 2).2 x (hle hx) t⁻¹ (inv_mem htO))
      have hc2 : t * x * t⁻¹ * x⁻¹ ∈ qCoreOf H' q.1.1 :=
        (qCoreOf H' q.1.1).mul_mem ((qCoreOf_normal_in H' q.1.1).2 t (hTH' htT) x hx)
          ((qCoreOf H' q.1.1).inv_mem hx)
      have hc := eq_one_of_isPGroup_two_of_isPGroup hq hq2 (qCoreOf_isPGroup H 2)
        (qCoreOf_isPGroup H' q.1.1) hc1 hc2
      calc x * t = (t * x * t⁻¹ * x⁻¹)⁻¹ * (t * x) := by group
        _ = t * x := by rw [hc, inv_one, one_mul]
  have hO'H : oddCoreOf H' ≤ H :=
    (oddCoreOf_le_centralizer_of_le (hTH' htT) ht hFt).trans (centralizer_le_of_mem_benderM hH)
  have hO'O : oddCoreOf H' ≤ oddCoreOf H := le_oddCoreOf_of_isSolvable hHs T hTH hTab hO'H
    (hTH'.trans (le_normalizer_of_isNormalIn (oddCoreOf_isNormalIn' H')))
    (odd_card_oddCoreOf H')
  have hcard : Nat.card (oddCoreOf H) ≤ Nat.card (oddCoreOf H') := by
    rw [hH'def, oddCoreOf_map_conj, Subgroup.card_map_of_injective (MulAut.conj g).injective]
  have hOeq : oddCoreOf H' = oddCoreOf H := Subgroup.eq_of_le_of_card_ge hO'O hcard
  have h1 := hG.normalizer_eq_of_isNormalIn hHco (oddCoreOf_isNormalIn' H) hO
  have h2 := hG.normalizer_eq_of_isNormalIn (isCoatom_of_mem_benderM hH')
    (oddCoreOf_isNormalIn' H') (hOeq ▸ hO)
  have hHH' : H' = H := by rw [← h2, hOeq, h1]
  exact hG.mem_of_map_conj_eq hHco hHH'

end CFSG.Walter

