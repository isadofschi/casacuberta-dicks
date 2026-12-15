/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/Walter/Bender1970/S38/NotCyclic.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq
-- VENDOR: `derivedSeries*` → `Subgroup.derivedSeries*` (Mathlib rename).

public import CFSG.Assembly.Defs
import CFSG.FeitThompson.OddOrderTheorem
public import CFSG.Foundations.Basic
public import CFSG.Foundations.FullStandardCore
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
import CFSG.GroupTheory.LocalCores.Components
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.SectionRank.Ccomm.ElementaryAut
public import CFSG.Open.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import CFSG.Walter.Bender1970.S2.Basic
public import CFSG.Walter.Bender1970.S2.Layer
public import CFSG.Walter.Bender1970.S2.Subnormal
public import CFSG.Walter.Bender1970.S3.Basic
public import CFSG.Walter.Bender1970.S3.FStar
public import CFSG.Walter.Bender1970.S3.Setup
public import CFSG.Walter.Bender1970.S38.AbelianNormal
public import CFSG.Walter.Bender1970.S38.Basic
public import CFSG.Walter.Bender1970.S38.Center
public import CFSG.Walter.Bender1970.S38.Component
public import CFSG.Walter.Bender1970.S38.Main
public import CFSG.Walter.JRFacts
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

theorem le_of_isPerfect_of_odd_index {X : Type*} [Group X] [Finite X] {P N : Subgroup X}
    [N.Normal] (hP : Group.IsPerfect P) (hN : Odd N.index) : P ≤ N := by
  have hPP : ⁅P, P⁆ = P := Subgroup.isPerfect_iff.mp hP
  set φ := QuotientGroup.mk' N with hφ
  have hodd : Odd (Nat.card (X ⧸ N)) := hN
  have hsolv : Group.IsSolvable (X ⧸ N) := CFSG.FeitThompson.isSolvable_of_odd_natCard _ hodd
  set Pb := P.map φ with hPb
  have hPbPb : ⁅Pb, Pb⁆ = Pb := by rw [hPb, ← Subgroup.map_commutator, hPP]
  have hle : ∀ k : ℕ, Pb ≤ Subgroup.derivedSeries (X ⧸ N) k := by
    intro k
    induction k with
    | zero => exact le_top
    | succ k ih =>
      rw [Subgroup.derivedSeries_succ, ← hPbPb]
      exact Subgroup.commutator_mono ih ih
  obtain ⟨k, hk⟩ := hsolv.solvable
  have hbot : Pb = ⊥ := le_bot_iff.mp (hk ▸ hle k)
  rw [hPb, Subgroup.map_eq_bot_iff, hφ, QuotientGroup.ker_mk'] at hbot
  exact hbot

variable {G : Type} [Group G] [Finite G]

theorem exists_conj_le_sylow_of_isPGroup {H : Subgroup G} (T : Sylow 2 G)
    (hTH : (T : Subgroup G) ≤ H) {V : Subgroup G} (hVH : V ≤ H) (hVp : IsPGroup 2 V) :
    ∃ h ∈ H, ∀ x ∈ V, h⁻¹ * x * h ∈ (T : Subgroup G) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hVp' : IsPGroup 2 (V.subgroupOf H) :=
    hVp.of_equiv (Subgroup.subgroupOfEquivOfLe hVH).symm
  obtain ⟨S, hS⟩ := hVp'.exists_le_sylow
  obtain ⟨h, hh⟩ := MulAction.exists_smul_eq H (T.subtype hTH) S
  refine ⟨h, h.2, fun x hx => ?_⟩
  have hxS : (⟨x, hVH hx⟩ : H) ∈ (S : Subgroup H) := hS hx
  rw [← hh, Sylow.smul_def, Sylow.pointwise_smul_def,
    Subgroup.mem_pointwise_smul_iff_inv_smul_mem, Sylow.coe_subtype,
    Subgroup.mem_subgroupOf] at hxS
  convert hxS using 1
  simp [MulAut.inv_def, MulAut.conj_symm_apply]

namespace BenderCounterexample

variable (hG : BenderCounterexample G)
include hG

theorem mem_inf_centralizer_of_isCyclic
    {t : G} (ht : orderOf t = 2) {H : Subgroup G}
    (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G)) {K : Subgroup G}
    (hK : IsComponentOf K H)
    (hWcyc : IsCyclic ((T : Subgroup G) ⊓ Subgroup.centralizer (K : Set G) : Subgroup G)) :
    t ∈ (T : Subgroup G) ⊓ Subgroup.centralizer (K : Set G) := by
  classical
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hTH := hG.sylow_le_of_mem_benderM T htT hH
  have hHA := hG.isAStar_of_isCoatom hH.1
  have hTab := hG.hasAbelianSylowTwo T
  have hKQ := hG.bender38Component' hH T htT hK
  have hWne := hG.centralizer_inf_ne_bot ht hH T htT hK
  set W := (T : Subgroup G) ⊓ Subgroup.centralizer (K : Set G) with hWdef
  set Q := (T : Subgroup G) ⊓ K with hQdef
  have hW2 : 2 ∣ Nat.card W := by
    have : Nontrivial W := (Subgroup.nontrivial_iff_ne_bot W).mpr hWne
    obtain ⟨k, hk⟩ := ((T.isPGroup).to_le (inf_le_left : W ≤ T)).exists_card_eq
    rw [hk]
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [pow_zero] at hk
      exact (Finite.one_lt_card_iff_nontrivial.mpr inferInstance).ne' hk
    exact dvd_pow_self 2 hk0
  obtain ⟨w₀, hw₀⟩ := exists_prime_orderOf_dvd_card' (G := W) 2 hW2
  have hw₀2 : orderOf (w₀ : G) = 2 := by rw [Subgroup.orderOf_coe, hw₀]
  obtain ⟨n, hnN, hnt⟩ := hG.exists_conj_of_isCyclic ht hH T htT hK hWcyc w₀.2.1 hw₀2 htT ht
  set c := MulAut.conj n with hc
  set K' := K.map c.toMonoidHom with hK'
  have hK'C : K' ≤ Subgroup.centralizer ({t} : Set G) := by
    rintro _ ⟨k, hk, rfl⟩
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq, ← hnt]
    have h1 : k * w₀ = w₀ * k := Subgroup.mem_centralizer_iff.mp w₀.2.2 k hk
    simp only [MulEquiv.coe_toMonoidHom, hc, MulAut.conj_apply]
    calc n * k * n⁻¹ * (n * ↑w₀ * n⁻¹) = n * (k * w₀) * n⁻¹ := by group
      _ = n * (w₀ * k) * n⁻¹ := by rw [h1]
      _ = n * ↑w₀ * n⁻¹ * (n * k * n⁻¹) := by group
  have hK'H : K' ≤ H := hK'C.trans (centralizer_le_of_mem_benderM hH)
  have hKN : H ≤ Subgroup.normalizer (K : Set G) := fun h hh =>
    map_conj_eq_iff_mem_normalizer.mp (eq_of_isComponentOf_of_isCyclic hHA hK T hTH hTab hWcyc
      (isComponentOf_map_conj hK (Subgroup.le_normalizer hh)))
  set C := H ⊓ Subgroup.centralizer (K : Set G) with hCdef
  have hCn : ∀ h ∈ H, ∀ x ∈ C, h * x * h⁻¹ ∈ C := by
    intro h hh x hx
    refine ⟨H.mul_mem (H.mul_mem hh hx.1) (H.inv_mem hh), ?_⟩
    show h * x * h⁻¹ ∈ Subgroup.centralizer (K : Set G)
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    have hy' : h⁻¹ * y * h ∈ K := by
      have := (Subgroup.mem_normalizer_iff.mp (Subgroup.inv_mem _ (hKN hh)) y).mp hy
      simpa using this
    have h1 := (Subgroup.mem_centralizer_iff.mp hx.2) _ hy'
    calc y * (h * x * h⁻¹) = h * ((h⁻¹ * y * h) * x) * h⁻¹ := by group
      _ = h * (x * (h⁻¹ * y * h)) * h⁻¹ := by rw [h1]
      _ = h * x * h⁻¹ * y := by group
  have hCH : C ≤ H := inf_le_left
  have hCN : H ≤ Subgroup.normalizer (C : Set G) := fun h hh =>
    mem_normalizer_of_conj_mem' fun x hx => hCn h hh x hx
  have hKC : ∀ x ∈ K, x ∈ C → x ∈ (Subgroup.center K).map K.subtype := by
    intro x hxK hxC
    refine ⟨⟨x, hxK⟩, Subgroup.mem_center_iff.mpr fun y => ?_, rfl⟩
    exact Subtype.ext ((Subgroup.mem_centralizer_iff.mp hxC.2) y y.2)
  let eK : K ≃* K' := K.equivMapOfInjective c.toMonoidHom c.injective
  have hK'q : GorensteinWalter.IsQuasisimple K' := isQuasisimple_of_mulEquiv' eK hK.2.2
  have hK'q' : CFSG.IsQuasisimple K' :=
    ⟨⟨hK'q.2.1⟩, hK'q.2.2, IsQuasisimple.exists_mul_ne_mul hK'q⟩
  have hKCH : K ⊔ C ≤ H := sup_le hK.1 hCH
  have hTKC : (T : Subgroup G) ≤ K ⊔ C := by
    intro s hs
    obtain ⟨w, hw, v, hv, rfl⟩ := exists_mul_of_mem_sylow hHA hK T hTH hs
    rw [sup_comm]
    exact Subgroup.mul_mem_sup ⟨hTH hw.1, hw.2⟩ hv.2
  have hK'KC : K' ≤ K ⊔ C := by
    set N := (K ⊔ C).subgroupOf H with hN
    have hNn : N.Normal := ⟨fun x hx g => by
      rw [hN, Subgroup.mem_subgroupOf] at hx ⊢
      have hg : (g : G) ∈ Subgroup.normalizer ((K ⊔ C : Subgroup G) : Set G) :=
        mem_normalizer_sup (hKN g.2) (hCN g.2)
      exact (Subgroup.mem_normalizer_iff.mp hg x).mp hx⟩
    have hNodd : Odd N.index := by
      have h1 : (T : Subgroup G).subgroupOf H ≤ N := fun x hx => hTKC hx
      have h2 : N.index ∣ ((T : Subgroup G).subgroupOf H).index := Subgroup.index_dvd_of_le h1
      have h3 := (T.subtype hTH).not_dvd_index
      rw [Sylow.coe_subtype] at h3
      rw [← Nat.not_even_iff_odd, even_iff_two_dvd]
      exact fun h => h3 (h.trans h2)
    have hP : Group.IsPerfect (K'.subgroupOf H) := by
      have : Group.IsPerfect K' := ⟨hK'q.2.1⟩
      exact Group.IsPerfect.ofSurjective (f := (Subgroup.subgroupOfEquivOfLe hK'H).symm.toMonoidHom)
        (Subgroup.subgroupOfEquivOfLe hK'H).symm.surjective
    have h := le_of_isPerfect_of_odd_index hP hNodd
    intro x hx
    have : (⟨x, hK'H hx⟩ : H) ∈ N := h hx
    exact this
  have hK'notC : ¬ K' ≤ C := by
    intro hle
    set Q' := Q.map c.toMonoidHom with hQ'
    have hQ'K' : Q' ≤ K' := Subgroup.map_mono inf_le_right
    have hQ'p : IsPGroup 2 Q' := (T.isPGroup.to_le inf_le_left).map c.toMonoidHom
    obtain ⟨h, hh, hconj⟩ := exists_conj_le_sylow_of_isPGroup T hTH (hQ'K'.trans hK'H) hQ'p
    have hQ'card : 4 ≤ Nat.card Q' := by
      rw [hQ', Subgroup.card_map_of_injective c.injective]
      exact hKQ.four_le_card
    obtain ⟨a, ha, ha1, -⟩ := exists_mem_ne_one_ne (Q := Q') (by omega) 1
    obtain ⟨b, hb, hb1, hba⟩ := exists_mem_ne_one_ne (Q := Q') (by omega) a
    have hsq' : ∀ x ∈ Q', x ^ 2 = 1 := by
      rintro _ ⟨x, hx, rfl⟩
      rw [← map_pow, hKQ.sq_eq_one x hx, map_one]
    have hmemW : ∀ x ∈ Q', h⁻¹ * x * h ∈ W := by
      intro x hx
      refine ⟨hconj x hx, ?_⟩
      have := (hCn h⁻¹ (H.inv_mem hh) x (hle (hQ'K' hx))).2
      simpa using this
    have hconj1 : ∀ x : G, x ≠ 1 → h⁻¹ * x * h ≠ 1 := fun x hx h1 => hx (by
      calc x = h * (h⁻¹ * x * h) * h⁻¹ := by group
        _ = 1 := by rw [h1]; group)
    have hconjsq : ∀ x ∈ Q', (h⁻¹ * x * h) ^ 2 = 1 := fun x hx => by
      calc (h⁻¹ * x * h) ^ 2 = h⁻¹ * x ^ 2 * h := by rw [pow_two, pow_two]; group
        _ = 1 := by rw [hsq' x hx]; group
    have h1 := eq_of_sq_eq_one_of_isCyclic hWcyc (hmemW b hb) (hmemW a ha) (hconj1 b hb1)
      (hconj1 a ha1) (hconjsq b hb) (hconjsq a ha)
    apply hba
    have := congrArg (fun z => h * z * h⁻¹) h1
    simpa [mul_assoc] using this
  have hNZ : C.subgroupOf K' ≤ Subgroup.center K' := by
    have hNn : (C.subgroupOf K').Normal := ⟨fun x hx g => by
      rw [Subgroup.mem_subgroupOf] at hx ⊢
      exact hCn g (hK'H g.2) x hx⟩
    rcases CFSG.LocalCores.quasisimple_normal_subgroups hK'q' hNn with h | h
    · exfalso
      apply hK'notC
      intro x hx
      have : (⟨x, hx⟩ : K') ∈ C.subgroupOf K' := h ▸ Subgroup.mem_top _
      exact this
    · exact h
  have hK'NK : K' ≤ Subgroup.normalizer (K : Set G) := hK'H.trans hKN
  set φ' : K' →* MulAut K := K.normalizerMonoidHom.comp (Subgroup.inclusion hK'NK) with hφ'
  set φ : K →* MulAut K := K.normalizerMonoidHom.comp (Subgroup.inclusion Subgroup.le_normalizer)
    with hφ
  have hφ'app : ∀ (x : K') (y : K), ((φ' x y : K) : G) = x * y * (x : G)⁻¹ :=
    fun x y => Subgroup.normalizerMonoidHom_apply_apply_coe _ _ _
  have hφapp : ∀ (x : K) (y : K), ((φ x y : K) : G) = x * y * (x : G)⁻¹ :=
    fun x y => Subgroup.normalizerMonoidHom_apply_apply_coe _ _ _
  have hker'C : ∀ x : K', φ' x = 1 → (x : G) ∈ C := by
    intro x hx
    refine ⟨hK'H x.2, ?_⟩
    show (x : G) ∈ Subgroup.centralizer (K : Set G)
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    have h1 := congrArg (fun ψ : MulAut K => ((ψ ⟨y, hy⟩ : K) : G)) hx
    simp only [hφ'app, MulAut.one_apply] at h1
    calc y * x = x * y * (x : G)⁻¹ * x := by rw [h1]
      _ = x * y := by group
  have hker'Z : φ'.ker ≤ Subgroup.center K' := fun x hx => hNZ (hker'C x hx)
  have hkerZ : φ.ker = Subgroup.center K := by
    ext x
    rw [MonoidHom.mem_ker, Subgroup.mem_center_iff]
    constructor
    · intro hx y
      have h1 := congrArg (fun ψ : MulAut K => ((ψ y : K) : G)) hx
      simp only [hφapp, MulAut.one_apply] at h1
      apply Subtype.ext
      show (y : G) * x = x * y
      calc (y : G) * x = x * y * (x : G)⁻¹ * x := by rw [h1]
        _ = x * y := by group
    · intro hx
      ext y
      rw [hφapp, MulAut.one_apply]
      have := congrArg Subtype.val (hx y)
      simp only [Subgroup.coe_mul] at this
      rw [← this, mul_inv_cancel_right]
  have hcard' : Nat.card φ'.ker * Nat.card φ'.range = Nat.card K' := by
    rw [← Subgroup.index_ker, Subgroup.card_mul_index]
  have hcard : Nat.card φ.ker * Nat.card φ.range = Nat.card K := by
    rw [← Subgroup.index_ker, Subgroup.card_mul_index]
  have hK'K : Nat.card K' = Nat.card K := (Nat.card_congr eK.toEquiv).symm
  have hZZ : Nat.card (Subgroup.center K') = Nat.card (Subgroup.center K) := by
    rw [← Subgroup.map_center_eq eK, Subgroup.card_map_of_injective eK.injective]
  have hker'le : Nat.card φ'.ker ≤ Nat.card (Subgroup.center K) :=
    hZZ ▸ Subgroup.card_le_of_le hker'Z
  have hrange_le : φ'.range ≤ φ.range := by
    rintro _ ⟨x, rfl⟩
    have hx : (x : G) ∈ ((K ⊔ C : Subgroup G) : Set G) := hK'KC x.2
    rw [Subgroup.coe_mul_of_left_le_normalizer_right K C (hK.1.trans hCN)] at hx
    obtain ⟨k, hk, c', hc', hkc⟩ := hx
    refine ⟨⟨k, hk⟩, ?_⟩
    ext y
    rw [hφapp, hφ'app, ← hkc]
    have h1 : c' * y = y * c' := ((Subgroup.mem_centralizer_iff.mp hc'.2) y y.2).symm
    calc k * (y : G) * k⁻¹ = k * (c' * y * c'⁻¹) * k⁻¹ := by rw [h1, mul_inv_cancel_right]
      _ = k * c' * y * (k * c')⁻¹ := by group
  have hrange_eq : φ'.range = φ.range := by
    refine Subgroup.eq_of_le_of_card_ge hrange_le ?_
    have hZpos : 0 < Nat.card (Subgroup.center K) := Nat.card_pos
    have h1 : Nat.card φ.ker = Nat.card (Subgroup.center K) := by rw [hkerZ]
    rw [h1] at hcard
    rw [hK'K, ← hcard] at hcard'
    by_contra hlt
    push Not at hlt
    have := Nat.mul_lt_mul_of_le_of_lt hker'le hlt hZpos
    omega
  have hdec : ∀ k ∈ K, ∃ k' ∈ K', ∃ c' ∈ C, k = k' * c' := by
    intro k hk
    obtain ⟨x, hx⟩ : φ ⟨k, hk⟩ ∈ φ'.range := hrange_eq ▸ ⟨⟨k, hk⟩, rfl⟩
    refine ⟨x, x.2, (x : G)⁻¹ * k, ⟨H.mul_mem (H.inv_mem (hK'H x.2)) (hK.1 hk), ?_⟩, by group⟩
    show (x : G)⁻¹ * k ∈ Subgroup.centralizer (K : Set G)
    rw [Subgroup.mem_centralizer_iff]
    intro y hy
    have h1 := congrArg (fun ψ : MulAut K => ((ψ ⟨y, hy⟩ : K) : G)) hx
    simp only [hφapp, hφ'app] at h1
    calc y * ((x : G)⁻¹ * k) = (x : G)⁻¹ * (x * y * (x : G)⁻¹) * k := by group
      _ = (x : G)⁻¹ * (k * y * k⁻¹) * k := by rw [h1]
      _ = (x : G)⁻¹ * k * y := by group
  have htN : t ∈ Subgroup.normalizer (K : Set G) := hKN (hTH htT)
  refine ⟨htT, mem_centralizer_of_commutator_mem_center hK.2.2.2.1 fun x hx => ?_⟩
  obtain ⟨k', hk', c', hc', rfl⟩ := hdec x hx
  have htk' : t * k' = k' * t := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hK'C hk')).symm
  have helt : t * (k' * c') * t⁻¹ * (k' * c')⁻¹ = k' * (t * c' * t⁻¹ * c'⁻¹) * k'⁻¹ := by
    calc t * (k' * c') * t⁻¹ * (k' * c')⁻¹ = (t * k') * c' * t⁻¹ * c'⁻¹ * k'⁻¹ := by group
      _ = (k' * t) * c' * t⁻¹ * c'⁻¹ * k'⁻¹ := by rw [htk']
      _ = k' * (t * c' * t⁻¹ * c'⁻¹) * k'⁻¹ := by group
  have hinC : t * (k' * c') * t⁻¹ * (k' * c')⁻¹ ∈ C := by
    rw [helt]
    exact hCn k' (hK'H hk') _ (C.mul_mem (hCn t (hTH htT) c' hc') (C.inv_mem hc'))
  have hinK : t * (k' * c') * t⁻¹ * (k' * c')⁻¹ ∈ K :=
    K.mul_mem ((Subgroup.mem_normalizer_iff.mp htN _).mp hx) (K.inv_mem hx)
  exact hKC _ hinK hinC

end BenderCounterexample

theorem bender1970_3_8_not_isCyclic
    (hG : BenderCounterexample G) {t : G} (ht : orderOf t = 2)
    {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G) (htT : t ∈ (T : Subgroup G))
    {K : Subgroup G} (hK : IsComponentOf K H)
    (hFstar : ∀ s : G, orderOf s = 2 → ∀ M ∈ benderM s, s ∈ generalizedFittingSubgroupOf M) :
    ¬ IsCyclic ((T : Subgroup G) ⊓ Subgroup.centralizer (K : Set G) : Subgroup G) := by
  intro hWcyc
  have hTH := hG.sylow_le_of_mem_benderM T htT hH
  have hHA := hG.isAStar_of_isCoatom hH.1
  have hTab := hG.hasAbelianSylowTwo T
  have hKQ := hG.bender38Component' hH T htT hK
  have hne1 : ∀ x : G, orderOf x = 2 → x ≠ 1 := fun x hx h => by
    rw [h, orderOf_one] at hx
    omega
  have htW := hG.mem_inf_centralizer_of_isCyclic ht hH T htT hK hWcyc
  have htZ := mem_center_of_isCyclic hHA hK T hTH hTab hWcyc htW ht (hFstar t ht H hH)
  obtain ⟨hHt, hMt⟩ := hG.centralizer_eq_of_central hH.1 (hne1 t ht) htZ
  have ht2 : t ^ 2 = 1 := by rw [← ht, pow_orderOf_eq_one]
  have hM : ∀ s ∈ (T : Subgroup G) ⊓ Subgroup.centralizer (K : Set G), orderOf s = 2 →
      benderM s = {H} := by
    intro s hs hs2
    have hs2' : s ^ 2 = 1 := by rw [← hs2, pow_orderOf_eq_one]
    rw [eq_of_sq_eq_one_of_isCyclic hWcyc hs htW (hne1 s hs2) (hne1 t ht) hs2' ht2]
    exact hMt
  have hNT := bender1970_3_8 hG ht hH T htT hK hFstar hM
  obtain ⟨q, hq, hq1, hqt⟩ := exists_mem_ne_one_ne (Q := (T : Subgroup G) ⊓ K)
    (by have := hKQ.four_le_card; omega) t
  have hq2 : orderOf q = 2 := orderOf_eq_prime (hKQ.sq_eq_one q hq) hq1
  obtain ⟨n, hn, hnq⟩ := hG.exists_conj_of_isCyclic ht hH T htT hK hWcyc htT ht hq.1 hq2
  have hnH := hNT hn
  rw [← hHt, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq] at hnH
  apply hqt
  rw [← hnq]
  calc n * t * n⁻¹ = t * n * n⁻¹ := by rw [hnH]
    _ = t := by group

theorem bender1970_3_8_not_isCyclic_of_isComponentOf_layer
    (hG : BenderCounterexample G)
    {t : G} (ht : orderOf t = 2) {H : Subgroup G} (hH : H ∈ benderM t) (T : Sylow 2 G)
    (htT : t ∈ (T : Subgroup G)) {K : Subgroup G} (hK : IsComponentOf K (componentLayerOf H))
    (hFstar : ∀ s : G, orderOf s = 2 → ∀ M ∈ benderM s, s ∈ generalizedFittingSubgroupOf M) :
    ¬ IsCyclic ((T : Subgroup G) ⊓ Subgroup.centralizer (K : Set G) : Subgroup G) :=
  bender1970_3_8_not_isCyclic hG ht hH T htT (isComponentOf_of_isSubnormal
    (componentLayerOf_isNormalIn H).1
    (isSubnormal_subgroupOf_of_isNormalIn (componentLayerOf_isNormalIn H)) hK) hFstar

end CFSG.Walter
