/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S4/ComponentTools.lean`.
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
public import CFSG.Open.Defs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFchapter1section1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.PStability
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.NormalizerEqOfNontrivialNormalInCoatom
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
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
public import CFSG.Walter.Bender1970.S1.GLTwo
public import CFSG.Walter.Bender1970.S1.QdNotInvolved
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.Components
public import CFSG.Walter.Bender1970.S2.Layer
public import CFSG.Walter.Bender1970.S2.PGroup
public import CFSG.Walter.Bender1970.S2.Subnormal
public import CFSG.Walter.Bender1970.S3.ABar
public import CFSG.Walter.Bender1970.S3.CoreExchange
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.PCore
public import CFSG.Walter.Bender1970.S3.TransitivityMain
public import CFSG.Walter.Bender1970.S3.TransitivitySetup
public import CFSG.Walter.Bender1970.S38.Basic
public import CFSG.Walter.Bender1970.S38.Component
public import CFSG.Walter.Bender1970.S4.Solvable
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

variable {G : Type} [Group G] [Finite G]

section General

omit [Finite G] in
theorem isPerfect_of_isComponentOf {K A : Subgroup G} (hK : IsComponentOf K A) :
    Group.IsPerfect K :=
  Group.isPerfect_def.mpr hK.2.2.2.1

omit [Finite G] in
theorem le_componentLayerOf_of_isComponentOf {K A : Subgroup G} (hK : IsComponentOf K A) :
    K ≤ componentLayerOf A :=
  le_sSup (s := {E | IsComponentOf E A}) hK

omit [Finite G] in
theorem isComponentOf_of_le {K A Y : Subgroup G} (hK : IsComponentOf K A) (hKY : K ≤ Y)
    (hYA : Y ≤ A) : IsComponentOf K Y :=
  ⟨hKY, isSubnormal_subgroupOf_of_le hKY hYA hK.2.1, hK.2.2⟩

omit [Finite G] in
theorem not_le_centralizer_self_of_isComponentOf {K A : Subgroup G} (hK : IsComponentOf K A) :
    ¬ K ≤ Subgroup.centralizer (K : Set G) := by
  intro h
  obtain ⟨a, b, hab⟩ := exists_mul_ne_mul_of_isQuasisimple hK.2.2
  exact hab (Subtype.ext ((Subgroup.mem_centralizer_iff.mp (h a.2)) b b.2).symm)

omit [Finite G] in
theorem ne_bot_of_isComponentOf {K A : Subgroup G} (hK : IsComponentOf K A) : K ≠ ⊥ := by
  intro h
  apply not_le_centralizer_self_of_isComponentOf hK
  rw [h]
  exact bot_le

theorem le_centralizer_of_isComponentOf_ne {K K' A : Subgroup G} (hK : IsComponentOf K A)
    (hK' : IsComponentOf K' A) (hne : K ≠ K') : K ≤ Subgroup.centralizer (K' : Set G) :=
  Subgroup.commutator_eq_bot_iff_le_centralizer.mp
    ((isComponentOf_eq_or_commutator_eq_bot hK hK').resolve_left hne)

theorem eq_of_isComponentOf_of_le {K K' A : Subgroup G} (hK : IsComponentOf K A)
    (hK' : IsComponentOf K' A) (h : K ≤ K') : K = K' := by
  by_contra hne
  exact not_le_centralizer_self_of_isComponentOf hK
    ((le_centralizer_of_isComponentOf_ne hK hK' hne).trans (Subgroup.centralizer_le h))

omit [Finite G] in
theorem mem_normalizer_componentLayerOf {A : Subgroup G} {g : G}
    (hg : g ∈ Subgroup.normalizer (A : Set G)) :
    g ∈ Subgroup.normalizer (componentLayerOf A : Set G) := by
  unfold componentLayerOf
  exact mem_normalizer_sSup_of_map_mem (fun K hK => isComponentOf_map_conj hK hg)
    (fun K hK => isComponentOf_map_conj hK (Subgroup.inv_mem _ hg))

omit [Finite G] in
theorem le_componentLayerOf_of_isPerfect {Y P : Subgroup G}
    (hY : Group.IsSolvable (Y ⧸ (componentLayerOf Y).subgroupOf Y)) (hPY : P ≤ Y)
    [Group.IsPerfect P] : P ≤ componentLayerOf Y := by
  have : Group.IsPerfect (P.subgroupOf Y) :=
    Group.IsPerfect.ofSurjective (f := (Subgroup.subgroupOfEquivOfLe hPY).symm.toMonoidHom)
      (Subgroup.subgroupOfEquivOfLe hPY).symm.surjective
  have h := le_ker_of_isPerfect (P.subgroupOf Y)
    (QuotientGroup.mk' ((componentLayerOf Y).subgroupOf Y))
  rw [QuotientGroup.ker_mk'] at h
  intro x hx
  have hx' : (⟨x, hPY hx⟩ : Y) ∈ P.subgroupOf Y := Subgroup.mem_subgroupOf.mpr hx
  exact Subgroup.mem_subgroupOf.mp (h hx')

theorem le_normalizer_of_isPGroup_of_isComponentOf_subgroup {X P L : Subgroup G}
    (hX : HasAbelianSylowTwo X) (hPX : P ≤ X) (hP : IsPGroup 2 P) (hL : IsComponentOf L X) :
    P ≤ Subgroup.normalizer (L : Set G) := by
  have hP' : IsPGroup 2 (P.subgroupOf X) := hP.of_equiv (Subgroup.subgroupOfEquivOfLe hPX).symm
  have h1 := le_normalizer_of_isPGroup_of_isComponentOf hX hP'
    (fstar_isComponentOf_subgroupOf_top hL)
  intro x hx
  have h2 := h1 (Subgroup.mem_subgroupOf.mpr hx : (⟨x, hPX hx⟩ : X) ∈ P.subgroupOf X)
  rw [← Subgroup.subgroupOf_normalizer_eq hL.1, Subgroup.mem_subgroupOf] at h2
  exact h2

theorem mem_normalizer_of_orderOf_eq_two {X L : Subgroup G} (hX : HasAbelianSylowTwo X)
    {x : G} (hxX : x ∈ X) (hx : orderOf x = 2) (hL : IsComponentOf L X) :
    x ∈ Subgroup.normalizer (L : Set G) :=
  le_normalizer_of_isPGroup_of_isComponentOf_subgroup hX (Subgroup.zpowers_le.mpr hxX)
    (IsPGroup.of_card (n := 1) (by rw [Nat.card_zpowers, hx, pow_one])) hL
    (Subgroup.mem_zpowers x)

omit [Finite G] in
theorem mem_centralizer_of_conj_mem {x g j : G}
    (hg : g ∈ Subgroup.centralizer ({x} : Set G))
    (h : g * j * g⁻¹ ∈ Subgroup.centralizer ({x} : Set G)) :
    j ∈ Subgroup.centralizer ({x} : Set G) := by
  have h1 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp h
  have h2 := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hg
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  have h3 : g * (j * x) * g⁻¹ = g * (x * j) * g⁻¹ := by
    calc g * (j * x) * g⁻¹ = (g * j * g⁻¹) * (g * x * g⁻¹) := by group
      _ = (g * j * g⁻¹) * x := by rw [h2, mul_inv_cancel_right]
      _ = x * (g * j * g⁻¹) := h1
      _ = (g * x * g⁻¹) * (g * j * g⁻¹) := by rw [h2, mul_inv_cancel_right]
      _ = g * (x * j) * g⁻¹ := by group
  simpa using h3

omit [Finite G] in
theorem le_commutator_zpowers_of_not_le_centralizer {L : Subgroup G}
    (hL : GorensteinWalter.IsQuasisimple L)
    {x : G} (hxL : x ∈ Subgroup.normalizer (L : Set G))
    (h : ¬ L ≤ Subgroup.centralizer ({x} : Set G)) : L ≤ ⁅L, Subgroup.zpowers x⁆ := by
  have hcL : ⁅L, Subgroup.zpowers x⁆ ≤ L := commutator_zpowers_le_of_mem_normalizer hxL
  refine le_of_not_le_centralizer hL (Subgroup.normalizer_commutator_ge_left L _) le_rfl
    (hcL.trans Subgroup.le_normalizer) fun hC => h ?_
  have hc := mem_centralizer_of_commutator_mem_center hL.2.1 (c := x) fun l hl => by
    have hmem : x * l * x⁻¹ * l⁻¹ ∈ ⁅L, Subgroup.zpowers x⁆ := by
      rw [Subgroup.commutator_comm]
      exact Subgroup.commutator_mem_commutator (Subgroup.mem_zpowers x) hl
    refine ⟨⟨x * l * x⁻¹ * l⁻¹, hcL hmem⟩, Subgroup.mem_center_iff.mpr fun y => ?_, rfl⟩
    exact Subtype.ext ((Subgroup.mem_centralizer_iff.mp (hC y.2)) _ hmem).symm
  intro l hl
  rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
  exact (Subgroup.mem_centralizer_iff.mp hc) l hl

end General

omit [Finite G] in
theorem map_conj_map_conj (K : Subgroup G) (a b : G) :
    (K.map (MulAut.conj a).toMonoidHom).map (MulAut.conj b).toMonoidHom =
      K.map (MulAut.conj (b * a)).toMonoidHom := by
  rw [Subgroup.map_map]
  congr 1
  ext x
  simp [mul_assoc]

omit [Finite G] in
theorem normalizer_sSup_isComponentOf_eq [IsSimpleGroup G] {H K : Subgroup G}
    (hHco : IsCoatom H) (𝒯 : Subgroup G → Prop)
    (h𝒯 : ∀ (J : Subgroup G) (g : G), 𝒯 J → 𝒯 (J.map (MulAut.conj g).toMonoidHom))
    (hK : IsComponentOf K H) (hPK : 𝒯 K) :
    Subgroup.normalizer ((sSup {J | IsComponentOf J H ∧ 𝒯 J} : Subgroup G) : Set G) = H := by
  set N := sSup {J | IsComponentOf J H ∧ 𝒯 J} with hNdef
  have hKN : K ≤ N := le_sSup ⟨hK, hPK⟩
  have hNH : N ≤ H := sSup_le fun J hJ => hJ.1.1
  have hN1 : N ≠ ⊥ := fun h0 => ne_bot_of_isComponentOf hK (le_bot_iff.mp (h0 ▸ hKN))
  have hHN : H ≤ Subgroup.normalizer (N : Set G) := fun g hg =>
    mem_normalizer_sSup_of_map_mem
      (fun J hJ => ⟨isComponentOf_map_conj hJ.1 (Subgroup.le_normalizer hg), h𝒯 J g hJ.2⟩)
      (fun J hJ => ⟨isComponentOf_map_conj hJ.1 (Subgroup.le_normalizer (H.inv_mem hg)),
        h𝒯 J g⁻¹ hJ.2⟩)
  exact normalizer_eq_of_nontrivial_normal_in_coatom ‹_› hHco hNH hN1
    ((Subgroup.normal_subgroupOf_iff_le_normalizer hNH).mpr hHN)

theorem le_normalizer_of_forall_map_conj_eq {Y K : Subgroup G} (hY : IsAStar Y)
    (hK : IsComponentOf K Y) (T : Sylow 2 G) (hTY : (T : Subgroup G) ≤ Y)
    (huniq : ∀ a ∈ Y, ∀ b ∈ Y, K.map (MulAut.conj a).toMonoidHom ≠ K →
      K.map (MulAut.conj b).toMonoidHom ≠ K →
        K.map (MulAut.conj a).toMonoidHom = K.map (MulAut.conj b).toMonoidHom) :
    Y ≤ Subgroup.normalizer (K : Set G) := by
  by_contra hcon
  obtain ⟨g, hgY, hgN⟩ := Set.not_subset.mp hcon
  set K' := K.map (MulAut.conj g).toMonoidHom with hK'
  have hK'K : K' ≠ K := fun h => hgN (map_conj_eq_iff_mem_normalizer.mp h)
  set A := (Subgroup.normalizer (K : Set G)).subgroupOf Y with hA
  have hmemA : ∀ b : Y, b ∈ A ↔ K.map (MulAut.conj (b : G)).toMonoidHom = K := fun b => by
    rw [Subgroup.mem_subgroupOf, map_conj_eq_iff_mem_normalizer]
  have hinj : ∀ (b : G) (A₁ A₂ : Subgroup G), A₁.map (MulAut.conj b).toMonoidHom =
      A₂.map (MulAut.conj b).toMonoidHom → A₁ = A₂ :=
    fun b _ _ h => Subgroup.map_injective (MulAut.conj b).injective h
  have hA2 : A.index = 2 := by
    rw [Subgroup.index_eq_two_iff]
    refine ⟨⟨g, hgY⟩, fun b => xor_iff_iff_not.mpr ⟨fun hbg hb => ?_, fun hb => ?_⟩⟩
    · rw [hmemA, Subgroup.coe_mul, ← map_conj_map_conj] at hbg
      rw [hmemA] at hb
      exact hK'K (hinj b K' K (hbg.trans hb.symm))
    · rw [hmemA] at hb
      rw [hmemA, Subgroup.coe_mul, ← map_conj_map_conj]
      by_contra hne
      have h1 := huniq _ (Y.mul_mem b.2 hgY) _ b.2
        (by rw [← map_conj_map_conj]; exact hne) hb
      rw [← map_conj_map_conj] at h1
      exact hK'K (hinj b K' K h1)
  have hTA : (T : Subgroup G).subgroupOf Y ≤ A := fun x hx =>
    Subgroup.mem_subgroupOf.mpr (component_sylow_le_normalizer hY hK T hTY hx)
  have hodd : ¬ 2 ∣ ((T.subtype hTY : Sylow 2 Y) : Subgroup Y).index := Sylow.not_dvd_index _
  rw [Sylow.coe_subtype] at hodd
  have h := Subgroup.index_dvd_of_le hTA
  rw [hA2] at h
  exact hodd h

theorem le_normalizer_of_forall_eq {Y K : Subgroup G} (hY : IsAStar Y) (hK : IsComponentOf K Y)
    (T : Sylow 2 G) (hTY : (T : Subgroup G) ≤ Y)
    (huniq : ∀ J₁ J₂ : Subgroup G, IsComponentOf J₁ Y → IsComponentOf J₂ Y → J₁ ≠ K → J₂ ≠ K →
      J₁ = J₂) :
    Y ≤ Subgroup.normalizer (K : Set G) :=
  le_normalizer_of_forall_map_conj_eq hY hK T hTY fun _ ha _ hb h1 h2 =>
    huniq _ _ (isComponentOf_map_conj hK (Subgroup.le_normalizer ha))
      (isComponentOf_map_conj hK (Subgroup.le_normalizer hb)) h1 h2

theorem isComponentOf_of_isComponentOf_inf_centralizer {H K J : Subgroup G}
    (hK : IsComponentOf K H) (hJ : IsComponentOf J (H ⊓ Subgroup.centralizer (K : Set G))) :
    IsComponentOf J H := by
  by_contra hJH
  set C := H ⊓ Subgroup.centralizer (K : Set G) with hCdef
  have hJC : J ≤ C := hJ.1
  have hJH' : J ≤ H := hJC.trans inf_le_left
  have hFC : CFSG.fittingSubgroupOf H ≤ C :=
    le_inf (CFSG.fittingSubgroupOf_le H) ((fittingSubgroupOf_le_centralizer_layer H).trans
      (Subgroup.centralizer_le (le_componentLayerOf_of_isComponentOf hK)))
  have hFs : Group.IsSolvable (CFSG.fittingSubgroupOf H) := by
    have := CFSG.fittingSubgroupOf_isNilpotent H
    infer_instance
  have hJF : CFSG.fittingSubgroupOf H ≤ Subgroup.centralizer (J : Set G) :=
    Subgroup.le_centralizer_iff.mp (Subgroup.commutator_eq_bot_iff_le_centralizer.mp
      (isComponentOf_commutator_eq_bot_of_isSolvable hJ hFs hFC
        (inf_le_left.trans (le_normalizer_of_isNormalIn (fittingSubgroupOf_isNormalIn H)))))
  have hJE : componentLayerOf H ≤ Subgroup.centralizer (J : Set G) := by
    refine sSup_le fun L hL => ?_
    by_cases hLK : L = K
    · rw [hLK]
      exact Subgroup.le_centralizer_iff.mp (hJC.trans inf_le_right)
    · have hLC : IsComponentOf L C := isComponentOf_of_le hL
        (le_inf hL.1 (le_centralizer_of_isComponentOf_ne hL hK hLK)) inf_le_left
      rcases isComponentOf_eq_or_commutator_eq_bot hJ hLC with h | h
      · exact absurd (h ▸ hL) hJH
      · exact Subgroup.le_centralizer_iff.mp (Subgroup.commutator_eq_bot_iff_le_centralizer.mp h)
  have hJF' : J ≤ Subgroup.centralizer (generalizedFittingSubgroupOf H : Set G) :=
    Subgroup.le_centralizer_iff.mp (sup_le hJF hJE)
  have hJFs : J ≤ generalizedFittingSubgroupOf H :=
    fun j hj => Bender35.inf_centralizer_le_generalizedFitting H ⟨hJH' hj, hJF' hj⟩
  exact not_le_centralizer_self_of_isComponentOf hJ (hJF'.trans (Subgroup.centralizer_le hJFs))

theorem centralizer_le_and_eq_of_forall_isComponentOf [IsSimpleGroup G] {H K : Subgroup G}
    (hHco : IsCoatom H) (hK : IsComponentOf K H) (𝒯 : Subgroup G → Prop)
    (h𝒯 : ∀ (J : Subgroup G) (g : G), 𝒯 J → 𝒯 (J.map (MulAut.conj g).toMonoidHom))
    (hPK : 𝒯 K)
    (h : ∀ J : Subgroup G, IsComponentOf J H → 𝒯 J → J ≠ K →
      IsComponentOf J (Subgroup.centralizer (K : Set G))) :
    Subgroup.centralizer (K : Set G) ≤ H ∧
      Subgroup.normalizer ((sSup {J | IsComponentOf J H ∧ 𝒯 J} : Subgroup G) : Set G) = H ∧
      sSup {J | IsComponentOf J H ∧ 𝒯 J} =
        K ⊔ sSup {J | IsComponentOf J (Subgroup.centralizer (K : Set G)) ∧ 𝒯 J} := by
  set C := Subgroup.centralizer (K : Set G) with hCdef
  set N := sSup {J | IsComponentOf J H ∧ 𝒯 J} with hNdef
  set NC := sSup {J | IsComponentOf J C ∧ 𝒯 J} with hNCdef
  have hKN : K ≤ N := le_sSup ⟨hK, hPK⟩
  have hNorm : Subgroup.normalizer (N : Set G) = H :=
    normalizer_sSup_isComponentOf_eq hHco 𝒯 h𝒯 hK hPK
  have hEN : componentLayerOf C ≤ Subgroup.normalizer (N : Set G) := by
    refine sSup_le fun J' hJ' => ?_
    intro x hx
    refine mem_normalizer_sSup fun J hJ => ?_
    by_cases hJK : J = K
    · rw [hJK]
      exact Subgroup.centralizer_le_normalizer _ (hJ'.1 hx)
    · rcases isComponentOf_eq_or_commutator_eq_bot hJ' (h J hJ.1 hJ.2 hJK) with h' | h'
      · exact Subgroup.le_normalizer (h' ▸ hx)
      · exact Subgroup.centralizer_le_normalizer _
          ((Subgroup.commutator_eq_bot_iff_le_centralizer.mp h') hx)
  have hECH : componentLayerOf C ≤ H := hEN.trans hNorm.le
  have hcomp : ∀ J', IsComponentOf J' C → IsComponentOf J' H := fun J' hJ' =>
    isComponentOf_of_isComponentOf_inf_centralizer hK
      (isComponentOf_of_le hJ'
        (le_inf ((le_componentLayerOf_of_isComponentOf hJ').trans hECH) hJ'.1) inf_le_right)
  have hNeq : N = K ⊔ NC := by
    apply le_antisymm
    · refine sSup_le fun J hJ => ?_
      by_cases hJK : J = K
      · exact hJK ▸ le_sup_left
      · exact (le_sSup (s := {J | IsComponentOf J C ∧ 𝒯 J}) ⟨h J hJ.1 hJ.2 hJK, hJ.2⟩).trans
          le_sup_right
    · exact sup_le hKN (sSup_le fun J' hJ' => le_sSup ⟨hcomp J' hJ'.1, hJ'.2⟩)
  have hCN : C ≤ Subgroup.normalizer (N : Set G) := by
    intro g hg
    rw [hNeq]
    refine mem_normalizer_sup (Subgroup.centralizer_le_normalizer _ hg) ?_
    exact mem_normalizer_sSup_of_map_mem
      (fun J hJ => ⟨isComponentOf_map_conj hJ.1 (Subgroup.le_normalizer hg), h𝒯 J g hJ.2⟩)
      (fun J hJ => ⟨isComponentOf_map_conj hJ.1 (Subgroup.le_normalizer (C.inv_mem hg)),
        h𝒯 J g⁻¹ hJ.2⟩)
  exact ⟨hCN.trans hNorm.le, hNorm, hNeq⟩

theorem exists_isComponentOf_of_le
    {X Y : Subgroup G} (hX : HasAbelianSylowTwo X)
    (hY : IsAStar Y) (hYs : Group.IsSolvable (Y ⧸ (componentLayerOf Y).subgroupOf Y)) {x : G}
    (hxX : x ∈ X) (hxY : x ∈ Y) (hx : orderOf x = 2)
    (hCY : Y ⊓ Subgroup.centralizer ({x} : Set G) ≤ X) {L : Subgroup G}
    (hL : IsComponentOf L X) (hLY : L ≤ Y) :
    ∃ L' : Subgroup G, IsComponentOf L' Y ∧ L ≤ L' ∧
      (L = L' ∨ (IsTypeL2Odd (L ⧸ Subgroup.center L) ∧ IsTypeJR (L' ⧸ Subgroup.center L') ∧
        L ≤ Subgroup.centralizer ({x} : Set G))) := by
  have := isPerfect_of_isComponentOf hL
  have hLE : L ≤ componentLayerOf Y := le_componentLayerOf_of_isPerfect hYs hLY
  have hxN : x ∈ Subgroup.normalizer (L : Set G) := mem_normalizer_of_orderOf_eq_two hX hxX hx hL
  by_cases hLx : L ≤ Subgroup.centralizer ({x} : Set G)
  ·
    set Y₀ := componentLayerOf Y ⊓ Subgroup.centralizer ({x} : Set G) with hY₀
    have hY₀X : Y₀ ≤ X := (inf_le_inf_right _ (componentLayerOf_isNormalIn Y).1).trans hCY
    have hLY₀ : IsComponentOf L Y₀ := isComponentOf_of_le hL (le_inf hLE hLx) hY₀X
    set E := componentLayerOf Y₀ with hE
    have hLE' : L ≤ E := le_componentLayerOf_of_isComponentOf hLY₀
    have hEY₀ : E ≤ Y₀ := sSup_le fun J hJ => hJ.1
    have hLEc : IsComponentOf L E := isComponentOf_of_le hLY₀ hLE' hEY₀
    have hEt : Y ⊓ Subgroup.centralizer ({x} : Set G) ≤ Subgroup.normalizer (E : Set G) :=
      fun g hg => mem_normalizer_componentLayerOf (mem_normalizer_inf
        (mem_normalizer_componentLayerOf (Subgroup.le_normalizer hg.1))
        (Subgroup.le_normalizer hg.2))
    exact bender1970_2_3_subgroup hY hxY hx (hEY₀.trans inf_le_left) hEt hLEc
  ·
    set 𝒲 : Set (Subgroup G) := {J | IsComponentOf J X ∧ J ≤ Y ∧
      ¬ J ≤ Subgroup.centralizer ({x} : Set G)} with h𝒲
    set W := sSup 𝒲 with hW
    have hL𝒲 : L ∈ 𝒲 := ⟨hL, hLY, hLx⟩
    have hLW : L ≤ W := le_sSup hL𝒲
    have hWY : W ≤ Y := sSup_le fun J hJ => hJ.2.1
    have hWN : ∀ J ∈ 𝒲, W ≤ Subgroup.normalizer (J : Set G) := fun J hJ =>
      sSup_le fun J' hJ' => by
        rcases isComponentOf_eq_or_commutator_eq_bot hJ'.1 hJ.1 with h | h
        · exact h ▸ Subgroup.le_normalizer
        · exact (Subgroup.commutator_eq_bot_iff_le_centralizer.mp h).trans
            (Subgroup.centralizer_le_normalizer _)
    have hmap : ∀ g ∈ Y ⊓ Subgroup.centralizer ({x} : Set G), ∀ J ∈ 𝒲,
        J.map (MulAut.conj g).toMonoidHom ∈ 𝒲 := by
      intro g hg J hJ
      refine ⟨isComponentOf_map_conj hJ.1 (Subgroup.le_normalizer (hCY hg)), ?_, ?_⟩
      · rintro _ ⟨j, hj, rfl⟩
        exact Y.mul_mem (Y.mul_mem hg.1 (hJ.2.1 hj)) (Y.inv_mem hg.1)
      · intro hcon
        exact hJ.2.2 fun j hj => mem_centralizer_of_conj_mem hg.2 (hcon ⟨j, hj, rfl⟩)
    have hWt : Y ⊓ Subgroup.centralizer ({x} : Set G) ≤ Subgroup.normalizer (W : Set G) :=
      fun g hg => mem_normalizer_sSup_of_map_mem (hmap g hg) (hmap g⁻¹ (Subgroup.inv_mem _ hg))
    have hWE : W ≤ componentLayerOf W := sSup_le fun J hJ =>
      le_sSup (⟨le_sSup hJ, isSubnormal_subgroupOf_of_le_normalizer (le_sSup hJ) (hWN J hJ),
        hJ.1.2.2⟩ : IsComponentOf J W)
    have hWF : generalizedFittingSubgroupOf W = W :=
      le_antisymm (generalizedFittingSubgroupOf_le W) (hWE.trans le_sup_right)
    obtain ⟨hWF', hWsn⟩ := bender1970_2_4_subgroup hY hxY hx hWY hWt hWF
    have hLc : L ≤ ⁅W, Subgroup.zpowers x⁆ :=
      (le_commutator_zpowers_of_not_le_centralizer hL.2.2 hxN hLx).trans
        (Subgroup.commutator_mono hLW le_rfl)
    have hWx : ⁅W, Subgroup.zpowers x⁆ ≤ W := commutator_zpowers_le_of_mem_normalizer
      (hWt ⟨hxY, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr rfl⟩)
    have hLsn : (L.subgroupOf ⁅W, Subgroup.zpowers x⁆).IsSubnormal :=
      isSubnormal_subgroupOf_of_le_normalizer hLc (hWx.trans (hWN L hL𝒲))
    have hL' : (L.subgroupOf Y).IsSubnormal :=
      isSubnormal_subgroupOf_of_isSubnormal_generalizedFitting (hLc.trans hWF')
        (isSubnormal_subgroupOf_trans hLc hLsn hWsn)
    exact ⟨L, ⟨hLY, hL', hL.2.2⟩, le_rfl, Or.inl rfl⟩

end CFSG.Walter
