/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCasePSL2QuotientTorusReflection.lean`.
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
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CardSupOfDisjointNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseComponentData
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCasePSL2QuotientTorusCard
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCasePSL2S0LeQuotientTorus
import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.SecondCaseReflectedTorusNormalizer
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerPermutation
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.BrauerSuzuki
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ClassFunction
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
# The reflection attached to the Section 4 quotient torus

This module packages the reflected-dihedral structure carried by
`SecondCasePSL2QuotientTorusCard`: the chosen torus in `E / Z(E)` admits an
involutory reflection which inverts it, and the centralizer of the quotient
involution is exactly the resulting reflected join.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-- The exact reflected-dihedral structure on the chosen quotient torus. -/
public theorem secondCase_psl2_quotient_torus_reflection
    {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (w : SecondCaseWitness c)
    (d : SecondCaseComponentData w)
    (K : Type u) [Field K] [Finite K]
    (torus : SecondCasePSL2QuotientTorusCard d K) :
    let Q : Type u := d.E ⧸ Subgroup.center d.E
    let tQ : Q :=
      QuotientGroup.mk' (Subgroup.center d.E) ⟨c.t, d.t_mem_E⟩
    ∃ s : Q,
      IsInvolution s ∧ s ∉ torus.T ∧
      (∀ x : Q, x ∈ torus.T → s * x * s⁻¹ = x⁻¹) ∧
      Subgroup.centralizer ({tQ} : Set Q) =
        torus.T ⊔ Subgroup.zpowers s := by
  classical
  let Q : Type u := d.E ⧸ Subgroup.center d.E
  let q : d.E →* Q := QuotientGroup.mk' (Subgroup.center d.E)
  let tQ : Q := q ⟨c.t, d.t_mem_E⟩
  change ∃ s : Q,
    IsInvolution s ∧ s ∉ torus.T ∧
    (∀ x : Q, x ∈ torus.T → s * x * s⁻¹ = x⁻¹) ∧
    Subgroup.centralizer ({tQ} : Set Q) =
      torus.T ⊔ Subgroup.zpowers s
  have htQ : IsInvolution tQ := by
    have htE : IsInvolution (⟨c.t, d.t_mem_E⟩ : d.E) := by
      constructor
      · intro h1
        exact c.t_involution.1 (congrArg Subtype.val h1)
      · apply Subtype.ext
        simpa [pow_two] using c.t_involution.2
    change IsInvolution
      (QuotientGroup.mk' (Subgroup.center d.E) ⟨c.t, d.t_mem_E⟩)
    exact quotient_involution_of_involution
      (Subgroup.center d.E) d.center_odd htE
  let e : Q ≃* PSL2 K := torus.modelEquiv.some
  let tP : PSL2 K := e tQ
  have htP : IsInvolution tP := by
    constructor
    · intro h1
      apply htQ.1
      simpa [tP] using congrArg (e.symm : PSL2 K → Q) h1
    · simpa using congrArg e htQ.2
  obtain ⟨T0, s0, hT0cyc, htP_T0, hs0I, hs0_not_T0, hinvT0, hC0⟩ :=
    psl2_reflected_join (K := K) torus.primePower htP
  let T0Q : Subgroup Q := T0.map e.symm.toMonoidHom
  let s0Q : Q := e.symm s0
  have hT0Qcyc : IsCyclic T0Q := by
    let eT : T0 ≃* T0Q := Subgroup.equivMapOfInjective T0
      e.symm.toMonoidHom e.symm.injective
    exact (MulEquiv.isCyclic eT).mp hT0cyc
  have htQ_T0Q : tQ ∈ T0Q := by
    exact Subgroup.mem_map.mpr ⟨tP, htP_T0, by
      simp [tP]⟩
  have hs0Q_I : IsInvolution s0Q := by
    constructor
    · intro h1
      apply hs0I.1
      have h : e.symm s0 = 1 := by simpa [s0Q] using h1
      have h' := congrArg e h
      simpa using h'
    · calc
        s0Q ^ 2 = e.symm.toMonoidHom (s0 ^ 2) := by
          simp [s0Q, map_pow]
        _ = 1 := by rw [hs0I.2]; simp
  have hs0Q_not_T0Q : s0Q ∉ T0Q := by
    intro hsT
    rcases Subgroup.mem_map.mp hsT with ⟨y, hyT0, hyeq⟩
    have hy_eq : y = s0 := by
      apply e.symm.injective
      calc
        e.symm y = s0Q := hyeq
        _ = e.symm s0 := rfl
    exact hs0_not_T0 (by simpa [hy_eq] using hyT0)
  have hinvT0Q : ∀ x : Q, x ∈ T0Q → s0Q * x * s0Q⁻¹ = x⁻¹ := by
    intro x hx
    rcases Subgroup.mem_map.mp hx with ⟨y, hyT0, hx_eq⟩
    calc
      s0Q * x * s0Q⁻¹ = e.symm.toMonoidHom (s0 * y * s0⁻¹) := by
        rw [← hx_eq]
        dsimp [s0Q]
        rw [e.symm.map_mul, e.symm.map_mul, e.symm.map_inv]
      _ = e.symm.toMonoidHom (y⁻¹) := by rw [hinvT0 y hyT0]
      _ = (e.symm.toMonoidHom y)⁻¹ := by rw [e.symm.toMonoidHom.map_inv]
      _ = x⁻¹ := by rw [hx_eq]
  have hC0Q : Subgroup.centralizer ({tQ} : Set Q) =
      T0Q ⊔ Subgroup.zpowers s0Q := by
    have hCmap :
        (Subgroup.centralizer ({tP} : Set (PSL2 K))).map e.symm.toMonoidHom =
          Subgroup.centralizer ({tQ} : Set Q) := by
      ext y
      constructor
      · intro hy
        rcases Subgroup.mem_map.mp hy with ⟨x, hx, rfl⟩
        rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
        have hcomm : x * tP = tP * x :=
          CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hx
        apply e.injective
        calc
          e (e.symm x * tQ) = x * tP := by simp [tP]
          _ = tP * x := hcomm
          _ = e (tQ * e.symm x) := by simp [tP]
      · intro hy
        have hx : e y ∈ Subgroup.centralizer ({tP} : Set (PSL2 K)) := by
          rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
          have hcomm : y * tQ = tQ * y :=
            CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hy
          dsimp [tP]
          rw [← map_mul, ← map_mul]
          exact congrArg e hcomm
        exact Subgroup.mem_map.mpr ⟨e y, hx, by
          simp⟩
    calc
      Subgroup.centralizer ({tQ} : Set Q) =
          (Subgroup.centralizer ({tP} : Set (PSL2 K))).map
            e.symm.toMonoidHom := hCmap.symm
      _ = (T0 ⊔ Subgroup.zpowers s0).map e.symm.toMonoidHom := by rw [hC0]
      _ = T0Q ⊔ Subgroup.zpowers s0Q := by
        rw [Subgroup.map_sup, MonoidHom.map_zpowers]
        rfl
  have hT_cent : torus.T ≤ Subgroup.centralizer ({tQ} : Set Q) := by
    intro x hx
    rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
    rcases torus.T_cyclic with ⟨a, ha⟩
    rcases ha ⟨x, hx⟩ with ⟨n, hn⟩
    rcases ha ⟨tQ, torus.T_contains_t⟩ with ⟨m, hm⟩
    have hab :
        (⟨x, hx⟩ : torus.T) * (⟨tQ, torus.T_contains_t⟩ : torus.T) =
          (⟨tQ, torus.T_contains_t⟩ : torus.T) * (⟨x, hx⟩ : torus.T) := by
      calc
        (⟨x, hx⟩ : torus.T) * (⟨tQ, torus.T_contains_t⟩ : torus.T) =
            a ^ n * a ^ m := by simp [hn, hm]
        _ = a ^ (n + m) := by rw [zpow_add]
        _ = a ^ (m + n) := by rw [add_comm]
        _ = a ^ m * a ^ n := by rw [zpow_add]
        _ = (⟨tQ, torus.T_contains_t⟩ : torus.T) *
            (⟨x, hx⟩ : torus.T) := by simp [← hm, ← hn]
    simpa using congrArg Subtype.val hab
  have hT_le_T0Q : torus.T ≤ T0Q :=
    cyclic_subgroup_containing_involution_le_reflected_torus
      (G := Q) htQ T0Q s0Q hT0Qcyc htQ_T0Q hs0Q_I
      hs0Q_not_T0Q hinvT0Q hC0Q torus.T_cyclic hT_cent
      torus.T_contains_t
  have hs0Q_invT : ∀ x : Q, x ∈ torus.T → s0Q * x * s0Q⁻¹ = x⁻¹ := by
    intro x hx
    exact hinvT0Q x (hT_le_T0Q hx)
  have hs0Q_not_T : s0Q ∉ torus.T := by
    intro hsT
    exact hs0Q_not_T0Q (hT_le_T0Q hsT)
  have hs0Q_norm_T : s0Q ∈ Subgroup.normalizer (torus.T : Set Q) := by
    rw [Subgroup.mem_normalizer_iff]
    intro x
    constructor
    · intro hx
      rw [hs0Q_invT x hx]
      exact torus.T.inv_mem hx
    · intro hx
      have hs2 : s0Q * s0Q = 1 := by
        simpa [pow_two] using hs0Q_I.2
      have hss : s0Q⁻¹ = s0Q :=
        inv_eq_of_mul_eq_one_right hs2
      have hy := hs0Q_invT (s0Q * x * s0Q⁻¹) hx
      have hrecover : s0Q * (s0Q * x * s0Q⁻¹) * s0Q⁻¹ = x := by
        rw [hss]
        calc
          s0Q * (s0Q * x * s0Q) * s0Q =
              (s0Q * s0Q) * x * (s0Q * s0Q) := by group
          _ = x := by rw [hs2]; simp
      rw [hrecover] at hy
      rw [hy]
      exact torus.T.inv_mem hx
  let Zs : Subgroup Q := Subgroup.zpowers s0Q
  have hZs_le_norm : Zs ≤ Subgroup.normalizer (torus.T : Set Q) :=
    Subgroup.zpowers_le.mpr hs0Q_norm_T
  have hs0Q_order : orderOf s0Q = 2 :=
    orderOf_eq_prime (x := s0Q) (p := 2)
      (by simpa [pow_two] using hs0Q_I.2) hs0Q_I.1
  have hZs_card : Nat.card Zs = 2 := by
    simp [Zs, Nat.card_zpowers, hs0Q_order]
  have hT_disjoint_Zs : Disjoint torus.T Zs := by
    rw [Subgroup.disjoint_def]
    intro x hxT hxZ
    by_contra hx1
    have hxOrder : orderOf x = 2 := by
      have hdiv : orderOf x ∣ 2 := by
        rw [← hZs_card]
        exact Subgroup.orderOf_dvd_natCard Zs hxZ
      exact ((Nat.dvd_prime Nat.prime_two).mp hdiv).resolve_left
        (fun h => hx1 (orderOf_eq_one_iff.mp h))
    have hzxle : Subgroup.zpowers x ≤ Zs := Subgroup.zpowers_le.mpr hxZ
    have hzxcard : Nat.card (Subgroup.zpowers x) = 2 := by
      rw [Nat.card_zpowers, hxOrder]
    have hzxEq : Subgroup.zpowers x = Zs :=
      Subgroup.eq_of_le_of_card_ge hzxle (by rw [hZs_card, hzxcard])
    have hs0Q_zx : s0Q ∈ Subgroup.zpowers x := by
      rw [hzxEq]
      exact Subgroup.mem_zpowers s0Q
    exact hs0Q_not_T ((Subgroup.zpowers_le.mpr hxT) hs0Q_zx)
  have hjoin_card :
      Nat.card (torus.T ⊔ Subgroup.zpowers s0Q : Subgroup Q) =
        2 * Nat.card torus.T := by
    change Nat.card (torus.T ⊔ Zs : Subgroup Q) = 2 * Nat.card torus.T
    rw [card_sup_eq_mul_of_disjoint_of_le_normalizer
      torus.T Zs hZs_le_norm hT_disjoint_Zs, hZs_card, Nat.mul_comm]
  have hjoin_le_C : torus.T ⊔ Subgroup.zpowers s0Q ≤
      Subgroup.centralizer ({tQ} : Set Q) := by
    apply sup_le
    · exact hT_cent
    · rw [Subgroup.zpowers_le]
      rw [CFSG.VendorCompat.mem_centralizer_singleton_iff_eq]
      have htinv : tQ⁻¹ = tQ :=
        inv_eq_of_mul_eq_one_right (by simpa [pow_two] using htQ.2)
      calc
        s0Q * tQ = tQ⁻¹ * s0Q := by
          exact mul_inv_eq_iff_eq_mul.mp (hinvT0Q tQ htQ_T0Q)
        _ = tQ * s0Q := by rw [htinv]
  have hC_T : Subgroup.centralizer ({tQ} : Set Q) =
      torus.T ⊔ Subgroup.zpowers s0Q := by
    symm
    apply Subgroup.eq_of_le_of_card_ge hjoin_le_C
    rw [hjoin_card, torus.T_centralizer_card]
  exact ⟨s0Q, hs0Q_I, hs0Q_not_T, hs0Q_invT, hC_T⟩

end CFSG.GorensteinWalter
