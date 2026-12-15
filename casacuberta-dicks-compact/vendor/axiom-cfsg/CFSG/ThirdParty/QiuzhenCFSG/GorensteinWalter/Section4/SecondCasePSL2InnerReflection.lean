/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCasePSL2InnerReflection.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Infrastructure
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Remaining
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.theorem_3_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection6.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection7.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.LinearAlgebra.BlockElementaryMap
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PCore.PPrimeCore
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConj
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.DicksonExceptionalF9SL3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_2
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Lemma6_3Step7
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.QdSLPCore
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem4_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_1
public import CFSG.ThirdParty.QiuzhenCFSG.Glauberman.Theorem5_2
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2OddInnerFixingKleinFour
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PerfectCentralAutomorphism
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QuotientCenterAutomorphism
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Theorem26Core
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CrossCharBrauer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.DegreeBounds
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.PermutationBasisOrbits
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib.Algebra.Algebra.Defs
public import Mathlib.Algebra.Algebra.Equiv
public import Mathlib.Algebra.Algebra.Hom
public import Mathlib.Algebra.Algebra.Subalgebra.Lattice
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.BigOperators.Ring.Nat
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.IsField
public import Mathlib.Algebra.Field.ULift
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.End
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.AddChar
public import Mathlib.Algebra.Group.Commute.Units
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Equiv.Defs
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Hom.Defs
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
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
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Group.Units.Equiv
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.Defs
public import Mathlib.Algebra.Module.Equiv.Basic
public import Mathlib.Algebra.Module.Equiv.Defs
public import Mathlib.Algebra.Module.LinearMap.Basic
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.LinearMap.End
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.Submodule.Basic
public import Mathlib.Algebra.Module.Submodule.Lattice
public import Mathlib.Algebra.Module.Submodule.Range
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Pointwise.Stabilizer
public import Mathlib.Algebra.Polynomial.Degree.IsMonicOfDegree
public import Mathlib.Algebra.Polynomial.FieldDivision
public import Mathlib.Algebra.Polynomial.Module.AEval
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.QuadraticAlgebra.Basic
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.Defs
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Int.Parity
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Basic.Nontrivial.Defs
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Fintype.CardEmbedding
public import Mathlib.Data.Fintype.Perm
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.List.FinRange
public import Mathlib.Data.List.Permutation
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Lemmas
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.ChevalleyWarning
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.Extension
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.Galois.Basic
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.KummerPolynomial
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.FieldTheory.PrimitiveElement
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.CosetCover
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Basic
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixedPoints
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Primitive
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.GroupAction.SubMulAction
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.Perm.Cycle.Type
public import Mathlib.GroupTheory.Perm.Support
public import Mathlib.GroupTheory.QuotientGroup.Basic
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
public import Mathlib.LinearAlgebra.Basis.VectorSpace
public import Mathlib.LinearAlgebra.BilinearForm.TensorProduct
public import Mathlib.LinearAlgebra.Center
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dimension.FreeAndStrongRankCondition
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Basic
public import Mathlib.LinearAlgebra.FiniteDimensional.Defs
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.Finsupp.VectorSpace
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.LinearIndependent.Lemmas
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.FinTwo
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Matrix.Transvection
public import Mathlib.LinearAlgebra.Pi
public import Mathlib.LinearAlgebra.Projection
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Projectivization.Independence
public import Mathlib.LinearAlgebra.Projectivization.PSL.PSL2
public import Mathlib.LinearAlgebra.QuadraticForm.Basic
public import Mathlib.LinearAlgebra.QuadraticForm.Basis
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.SpecialLinearGroup
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Basic
public import Mathlib.LinearAlgebra.TensorProduct.Basis
public import Mathlib.LinearAlgebra.TensorProduct.Free
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.LinearAlgebra.Transvection.Basic
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LegendreSymbol.QuadraticChar.Basic
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.PadicVal.Basic
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Disjoint
public import Mathlib.Order.Preorder.Finite
public import Mathlib.Order.RelSeries
public import Mathlib.Order.SetNotation
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.Coinduced
public import Mathlib.RepresentationTheory.FinGroupCharZero
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Intertwining
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.AdjoinRoot
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Basic
public import Mathlib.RingTheory.Ideal.Quotient.Operations
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralDomain
public import Mathlib.RingTheory.Length
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Localization.Rat
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.Norm.Basic
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.RationalRoot
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.PowerBasis
public import Mathlib.RingTheory.PrincipalIdealDomain
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleModule.Rank
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.Maps
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.Trace.Basic
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.IntervalCases
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Compactification.OnePoint.ProjectiveLine
import Mathlib.Tactic

namespace CFSG
end CFSG
open CFSG

/-!
# The projective-linear consumer for Section 4 equation (4)

The semilinear field-projection calculation is deliberately kept separate
from this file.  Here we consume its exact endpoint: every odd element of
`F` induces an inner automorphism on `E / Z(E)`.  The reflected torus then
fixes two distinct commuting involutions, so the inner representative is
trivial; perfectness lifts the quotient action to `E`.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

private theorem action_pow_local
    {G : Type u} [Group G]
    {E M : Subgroup G} (f : G) (hf : f ∈ M)
    (hE : IsNormalIn E M) (α : E ≃* E)
    (hα : ∀ x : E, α x =
      ⟨f * (x : G) * f⁻¹, hE.2 f hf (x : G) x.2⟩)
    (n : ℕ) (x : E) :
    (α ^ n) x =
      ⟨f ^ n * (x : G) * (f ^ n)⁻¹,
        hE.2 (f ^ n) (M.pow_mem hf n) (x : G) x.2⟩ := by
  induction n generalizing x with
  | zero => simp
  | succ n ih =>
      rw [pow_succ]
      change (α ^ n) (α x) = _
      rw [ih]
      rw [hα]
      apply Subtype.ext
      simp
      group

/-- If the induced actions of an odd subgroup on the component quotient are
inner, the reflected torus forces the subgroup to centralize the component. -/
public theorem secondCase_psl2_odd_subgroup_centralizes_component_of_inner_reflection
    {G : Type u} [Group G] [Finite G]
    (E M F : Subgroup G)
    (hEcomp : IsComponentOf E M)
    (hEnorm : IsNormalIn E M)
    (hFleM : F ≤ M)
    (hFodd : Odd (Nat.card F))
    (t s : E)
    (htI : IsInvolution (t : G)) (hsI : IsInvolution (s : G))
    (hts : t ≠ s) (htsComm : Commute (t : E) (s : E))
    (hZodd : Odd (Nat.card (Subgroup.center E)))
    (hFcentT : F ≤ Subgroup.centralizer ({(t : G)} : Set G))
    (hFcentS : F ≤ Subgroup.centralizer ({(s : G)} : Set G))
    (T : Subgroup (E ⧸ Subgroup.center E))
    (_hTinv : ∀ x : E ⧸ Subgroup.center E, x ∈ T →
      QuotientGroup.mk' (Subgroup.center E) s * x *
        (QuotientGroup.mk' (Subgroup.center E) s)⁻¹ = x⁻¹)
    (_hTcontain : ∀ X : Subgroup (E ⧸ Subgroup.center E),
      (∀ x : E ⧸ Subgroup.center E, x ∈ X → Odd (orderOf x)) →
        X ≤ Subgroup.centralizer
          ({QuotientGroup.mk' (Subgroup.center E) t} :
            Set (E ⧸ Subgroup.center E)) → X ≤ T)
    (K : Type u) [Field K] [Finite K]
    (hK : IsOddPrimePower (Nat.card K))
    (eQ : Nonempty ((E ⧸ Subgroup.center E) ≃* PSL2 K))
    (hinner : ∀ f : G, (hf : f ∈ F) →
      ∃ α : E ≃* E,
        (∀ x : E, α x =
          ⟨f * (x : G) * f⁻¹,
            hEnorm.2 f (hFleM hf) (x : G) x.2⟩) ∧
        ∃ a : PSL2 K,
          MulAut.congr eQ.some
            (quotientCenterAutomorphism E α) = MulAut.conj a) :
    F ≤ Subgroup.centralizer (E : Set G) := by
  classical
  let : Group.IsPerfect E := (Group.isPerfect_def).2 hEcomp.2.2.2.1
  let q : E →* E ⧸ Subgroup.center E :=
    QuotientGroup.mk' (Subgroup.center E)
  intro f hfF
  have hfM : f ∈ M := hFleM hfF
  obtain ⟨α, hα, a, hαinner⟩ := hinner f hfF
  let φ : MulAut (PSL2 K) :=
    MulAut.congr eQ.some (quotientCenterAutomorphism E α)
  have hforder : Odd (orderOf f) := by
    exact Odd.of_dvd_nat hFodd (Subgroup.orderOf_dvd_natCard F hfF)
  have hfpow : f ^ orderOf f = 1 := pow_orderOf_eq_one f
  have hαpow : α ^ orderOf f = 1 := by
    apply MulEquiv.ext
    intro x
    have hx := action_pow_local f hfM hEnorm α hα (orderOf f) x
    apply Subtype.ext
    simpa [hfpow] using congrArg Subtype.val hx
  have hφpow : φ ^ orderOf f = 1 := by
    dsimp [φ]
    rw [← map_pow, ← map_pow, hαpow]
    apply MulEquiv.ext
    intro x
    simp
  have hφinner : φ = MulAut.conj a := hαinner
  have hαt : α t = t := by
    apply Subtype.ext
    rw [hα t]
    change f * (t : G) * f⁻¹ = (t : G)
    have hcomm :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hFcentT hfF)
    rw [hcomm]
    simp
  have hαs : α s = s := by
    apply Subtype.ext
    rw [hα s]
    change f * (s : G) * f⁻¹ = (s : G)
    have hcomm :=
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp (hFcentS hfF)
    rw [hcomm]
    simp
  have hφt : φ (eQ.some (q t)) = eQ.some (q t) := by
    dsimp [φ]
    rw [MulAut.congr_apply]
    simp
    rw [quotientCenterAutomorphism_apply_mk]
    rw [hαt]
  have hφs : φ (eQ.some (q s)) = eQ.some (q s) := by
    dsimp [φ]
    rw [MulAut.congr_apply]
    simp
    rw [quotientCenterAutomorphism_apply_mk]
    rw [hαs]
  have hqtI : IsInvolution (eQ.some (q t)) := by
    constructor
    · intro h
      have hq : q t = 1 := eQ.some.injective (by simpa using h)
      have htZ : (t : E) ∈ Subgroup.center E :=
        (QuotientGroup.eq_one_iff (N := Subgroup.center E) t).mp hq
      have ht2 : (t : E) ^ 2 = 1 := by
        apply Subtype.ext
        simpa [pow_two] using htI.2
      have htne : (t : E) ≠ 1 := by
        intro ht1
        apply htI.1
        exact congrArg Subtype.val ht1
      have hord2 : orderOf (t : E) = 2 :=
        orderOf_eq_prime (p := 2) ht2 htne
      have h2dvd : 2 ∣ Nat.card (Subgroup.center E) := by
        have hdvd : orderOf (t : E) ∣ Nat.card (Subgroup.center E) :=
          Subgroup.orderOf_dvd_natCard (Subgroup.center E) htZ
        simpa [hord2] using hdvd
      exact hZodd.not_two_dvd_nat h2dvd
    · have ht2 : (t : E) ^ 2 = 1 := by
        apply Subtype.ext
        simpa [pow_two] using htI.2
      have hq2 : (q t) ^ 2 = 1 := by
        rw [← map_pow, ht2]
        simp
      simpa using congrArg eQ.some hq2
  have hqsI : IsInvolution (eQ.some (q s)) := by
    constructor
    · intro h
      have hq : q s = 1 := eQ.some.injective (by simpa using h)
      have hsZ : (s : E) ∈ Subgroup.center E :=
        (QuotientGroup.eq_one_iff (N := Subgroup.center E) s).mp hq
      have hs2 : (s : E) ^ 2 = 1 := by
        apply Subtype.ext
        simpa [pow_two] using hsI.2
      have hsne : (s : E) ≠ 1 := by
        intro hs1
        apply hsI.1
        exact congrArg Subtype.val hs1
      have hord2 : orderOf (s : E) = 2 :=
        orderOf_eq_prime (p := 2) hs2 hsne
      have h2dvd : 2 ∣ Nat.card (Subgroup.center E) := by
        have hdvd : orderOf (s : E) ∣ Nat.card (Subgroup.center E) :=
          Subgroup.orderOf_dvd_natCard (Subgroup.center E) hsZ
        simpa [hord2] using hdvd
      exact hZodd.not_two_dvd_nat h2dvd
    · have hs2 : (s : E) ^ 2 = 1 := by
        apply Subtype.ext
        simpa [pow_two] using hsI.2
      have hq2 : (q s) ^ 2 = 1 := by
        rw [← map_pow, hs2]
        simp
      simpa using congrArg eQ.some hq2
  have hqts : eQ.some (q t) ≠ eQ.some (q s) := by
    intro h
    have hq : q t = q s := eQ.some.injective (by simpa using h)
    have hz : (t : E) * (s : E)⁻¹ ∈ Subgroup.center E := by
      have h := (QuotientGroup.eq_iff_div_mem.mp hq)
      rwa [div_eq_mul_inv] at h
    have htsc : Commute (t : E) ((s : E)⁻¹) := htsComm.inv_right
    have ht2 : (t : E) ^ 2 = 1 := by
      apply Subtype.ext
      simpa [pow_two] using htI.2
    have hs2 : (s : E) ^ 2 = 1 := by
      apply Subtype.ext
      simpa [pow_two] using hsI.2
    have hs2' : ((s : E)⁻¹) ^ 2 = 1 := by
      rw [inv_pow, hs2]
      simp
    have hzsq : ((t : E) * (s : E)⁻¹) ^ 2 = 1 := by
      rw [htsc.mul_pow 2]
      rw [ht2, hs2']
      simp
    have hord2 : orderOf ((t : E) * (s : E)⁻¹) ∣ 2 :=
      (orderOf_dvd_iff_pow_eq_one (x := (t : E) * (s : E)⁻¹) (n := 2)).2 hzsq
    have hordZ : orderOf ((t : E) * (s : E)⁻¹) ∣
        Nat.card (Subgroup.center E) :=
      Subgroup.orderOf_dvd_natCard (Subgroup.center E) hz
    have hord1 : orderOf ((t : E) * (s : E)⁻¹) = 1 := by
      have hcop : Nat.Coprime 2 (Nat.card (Subgroup.center E)) :=
        Nat.coprime_two_left.mpr hZodd
      have hdvd : orderOf ((t : E) * (s : E)⁻¹) ∣ 1 := by
        simpa [hcop.gcd_eq_one] using (Nat.dvd_gcd hord2 hordZ)
      exact Nat.dvd_one.mp hdvd
    have hz1 : (t : E) * (s : E)⁻¹ = 1 :=
      (orderOf_eq_one_iff (x := (t : E) * (s : E)⁻¹)).1 hord1
    have hts' : (t : E) = (s : E) := by
      calc
        (t : E) = (t : E) * (s : E)⁻¹ * (s : E) := by group
        _ = (s : E) := by rw [hz1]; simp
    exact hts hts'
  have hqcomm : Commute (eQ.some (q t)) (eQ.some (q s)) := by
    change eQ.some (q t) * eQ.some (q s) = eQ.some (q s) * eQ.some (q t)
    calc
      eQ.some (q t) * eQ.some (q s) = eQ.some (q t * q s) :=
        (map_mul eQ.some (q t) (q s)).symm
      _ = eQ.some (q (t * s)) := congrArg eQ.some (map_mul q t s).symm
      _ = eQ.some (q (s * t)) := congrArg eQ.some (congrArg q htsComm)
      _ = eQ.some (q s * q t) := congrArg eQ.some (map_mul q s t)
      _ = eQ.some (q s) * eQ.some (q t) := map_mul eQ.some (q s) (q t)
  have hinnerEq : φ = 1 := by
    apply psl2_odd_inner_fixing_commuting_involutions_eq_one K hK φ
      (orderOf f) hforder hφpow (eQ.some (q t)) (eQ.some (q s))
      hqtI hqsI hqts hqcomm hφt hφs
    exact ⟨a, hφinner⟩
  have hqα : ∀ x : E, q (α x) = q x := by
    intro x
    have hx := congrArg
      (fun z : MulAut (PSL2 K) => z (eQ.some (q x))) hinnerEq
    have hx' : (quotientCenterAutomorphism E α) (q x) = q x := by
      have hw : eQ.some ((quotientCenterAutomorphism E α) (q x)) =
          eQ.some (q x) := by
        simpa [φ, MulAut.congr_apply] using hx
      exact eQ.some.injective hw
    rwa [quotientCenterAutomorphism_apply_mk] at hx'
  have hdelta : ∀ x : E, α x * x⁻¹ ∈ Subgroup.center E := by
    intro x
    apply (QuotientGroup.eq_one_iff (N := Subgroup.center E)
      (α x * x⁻¹)).mp
    change q (α x * x⁻¹) = 1
    rw [map_mul, hqα, map_inv]
    simp
  have hαeq : α = MulEquiv.refl E :=
    perfect_central_automorphism_eq inferInstance α (MulEquiv.refl E) hdelta
  intro x hxE
  have hxα := congrArg (fun ψ : E ≃* E => ψ ⟨x, hxE⟩) hαeq
  have hxα' : f * x * f⁻¹ = x := by
    have hval : (α ⟨x, hxE⟩ : G) = x := by
      have hsub : α ⟨x, hxE⟩ = ⟨x, hxE⟩ := by
        simpa using hxα
      exact congrArg Subtype.val hsub
    simpa [hα] using hval
  exact (mul_inv_eq_iff_eq_mul.mp (by simpa [mul_assoc] using hxα')).symm

end CFSG.GorensteinWalter
