/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/ThirdParty/QiuzhenCFSG/GorensteinWalter/Section4/SecondCasePSL2UniformReflectionFixed.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.ClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.BenderGlauberman.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.II.theorem_6_11
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.theorem_3_4
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection1.theorem_1_17
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection10.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection2.EndFieldRep
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.BGsection3.Defs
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.HallSubgroups.Core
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
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.CentralizerSetupFittingNormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Classification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.DGroupQuotientNotTwoGroup
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Defs
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GW1965
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.GWLemma21Trichotomy
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.LinearThreeEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.PSL2ProjectiveLine
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.QdSLNotInvolvedOfDihedralSylowTwo
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.S4SubgroupClassification
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section1
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_16
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_17i
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.Bender1970_18
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section2.FStarSubnormal
public import CFSG.ThirdParty.QiuzhenCFSG.GorensteinWalter.Section4.Defs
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
# The uniform fixed centralizer of the reflections in the PSL₂ branch

The linear equation-(10) data needs, for the two reflection classes of the
ambient Sylow `2`-subgroup, the uniform identity `C_U(r) = B` (equation
(5) in its reflection-uniform form).  This module derives it from the two
source facts of equations (5) and (9) of
`refs/bender-dihedral-sylow.tex`:

* equation (5): the fixed part `F = C_{F(U)}(s)` of the Fitting subgroup
  has normalizer `N_G(F) = M`, which upgrades the decomposition's
  `B = C_{U∩M}(s)` to the full centralizer `C_U(s)`; and
* equation (9): `S0 = C_S(U)`, which makes any two reflections
  `r, s ∈ S \ S0` congruent modulo `S0 ≤ C_G(U)`, so `C_U(r) = C_U(s)`.

The two source facts enter as the exact needed identities (`hS0centU` and
`hNF`); the equality `C_U(r) = B` itself is proved, not assumed.
-/

noncomputable section

namespace CFSG.GorensteinWalter

universe u

/-! ## Membership in `centralizerIn` -/

/-- Membership in the centralizer of `s` inside `X`. -/
private theorem mem_centralizerIn_iff' {G : Type u} [Group G]
    (X : Subgroup G) (s c : G) :
    c ∈ centralizerIn X s ↔ c ∈ X ∧ s * c * s⁻¹ = c := by
  constructor
  · intro hc
    refine ⟨hc.1, ?_⟩
    have hcs : s * c = c * s :=
      (Subgroup.mem_centralizer_iff (g := c) (s := ({s} : Set G))).1 hc.2 s (by simp)
    calc
      s * c * s⁻¹ = c * s * s⁻¹ := by rw [hcs]
      _ = c := by simp
  · intro hc
    refine ⟨hc.1, ?_⟩
    change c ∈ Subgroup.centralizer ({s} : Set G)
    rw [Subgroup.mem_centralizer_iff]
    intro z hz
    have hzs : z = s := by simpa using hz
    rw [hzs]
    have hcs : s * c = c * s := by
      calc
        s * c = (s * c * s⁻¹) * s := by group
        _ = c * s := by rw [hc.2]
    exact hcs

/-! ## The index-two reflection congruence -/

/-- The cyclic subgroup `S0` has index two in `S`. -/
private lemma S0_index_of_centralizerSetup {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) :
    ((c.S0 : Subgroup G).subgroupOf (c.S : Subgroup G)).index = 2 := by
  classical
  have hmap : (c.S0.subgroupOf (c.S : Subgroup G)).map (c.S : Subgroup G).subtype = c.S0 := by
    ext y
    constructor
    · intro hy
      rcases (Subgroup.mem_map.mp hy) with ⟨x, hx, rfl⟩
      exact (Subgroup.mem_subgroupOf.mp hx)
    · intro hy
      refine Subgroup.mem_map.mpr ⟨⟨y, c.S0_le_S hy⟩, ?_, rfl⟩
      exact (Subgroup.mem_subgroupOf (H := c.S0) (K := (c.S : Subgroup G))
        (h := ⟨y, c.S0_le_S hy⟩)).mpr hy
  have h1 := Subgroup.card_mul_index (c.S0.subgroupOf (c.S : Subgroup G))
  have hc : Nat.card ↥(c.S0.subgroupOf (c.S : Subgroup G)) = Nat.card ↥c.S0 := by
    have hcs := Subgroup.card_subtype (c.S : Subgroup G) (c.S0.subgroupOf (c.S : Subgroup G))
    rw [hmap] at hcs
    exact hcs.symm
  rw [hc, c.S_index_two] at h1
  have hpos : 0 < Nat.card ↥c.S0 := Nat.card_pos
  exact Nat.mul_right_cancel hpos (by simpa [Nat.mul_comm, Nat.mul_left_comm, Nat.mul_assoc] using h1)

/-- The product of two elements of `S \ S0` lies in `S0` (index two). -/
private lemma reflection_product_mem_S0 {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G)
    {r s : G} (hrS : r ∈ (c.S : Subgroup G)) (hr0 : r ∉ c.S0)
    (hsS : s ∈ (c.S : Subgroup G)) (hs0 : s ∉ c.S0) :
    r * s ∈ c.S0 := by
  classical
  let K : Subgroup (↥(c.S : Subgroup G)) :=
    (c.S0 : Subgroup G).subgroupOf (c.S : Subgroup G)
  have hiff := Subgroup.mul_mem_iff_of_index_two (S0_index_of_centralizerSetup c)
    (G := ↥(c.S : Subgroup G)) (H := K) (a := ⟨r, hrS⟩) (b := ⟨s, hsS⟩)
  have hmem : (⟨r, hrS⟩ : ↥(c.S : Subgroup G)) * ⟨s, hsS⟩ ∈ K := by
    rw [hiff]
    dsimp [K]
    simp [Subgroup.mem_subgroupOf, hr0, hs0]
  simpa using (Subgroup.mem_subgroupOf.mp hmem)

/-- For `u ∈ U`, centralizing one reflection of `S \ S0` is equivalent to
centralizing any other: two reflections differ by an element of `S0`, and
`S0 ≤ C_G(U)`. -/
private lemma reflection_fixed_subgroup_eq {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G)
    (hS0centU : (c.S0 : Subgroup G) ≤ Subgroup.centralizer (c.U : Set G))
    {r s : G} (hrS : r ∈ (c.S : Subgroup G)) (hr0 : r ∉ c.S0)
    (hsS : s ∈ (c.S : Subgroup G)) (hs0 : s ∉ c.S0) :
    centralizerIn c.U r = centralizerIn c.U s := by
  classical
  have hw : r * s ∈ c.S0 := reflection_product_mem_S0 c hrS hr0 hsS hs0
  have hwC : r * s ∈ Subgroup.centralizer (c.U : Set G) := hS0centU hw
  ext u
  constructor
  · intro hu
    rw [mem_centralizerIn_iff'] at hu ⊢
    refine ⟨hu.1, ?_⟩
    have hwcom : (r * s) * (u : G) = (u : G) * (r * s) :=
      ((Subgroup.mem_centralizer_iff (g := r * s) (s := (c.U : Set G))).1 hwC (u : G) hu.1).symm
    have hwu : (r * s) * (u : G) * (r * s)⁻¹ = (u : G) := by
      calc
        (r * s) * (u : G) * (r * s)⁻¹ = (u : G) * (r * s) * (r * s)⁻¹ := by rw [hwcom]
        _ = (u : G) := by group
    have hru : r⁻¹ * (u : G) * r = (u : G) := by
      calc
        r⁻¹ * (u : G) * r = r⁻¹ * (r * (u : G) * r⁻¹) * r := by rw [hu.2]
        _ = (u : G) := by group
    calc
      s * (u : G) * s⁻¹ = (r⁻¹ * (r * s)) * (u : G) * (r⁻¹ * (r * s))⁻¹ := by group
      _ = r⁻¹ * ((r * s) * (u : G) * (r * s)⁻¹) * r := by group
      _ = r⁻¹ * (u : G) * r := by rw [hwu]
      _ = (u : G) := hru
  · intro hu
    rw [mem_centralizerIn_iff'] at hu ⊢
    refine ⟨hu.1, ?_⟩
    have hw2 : s * r ∈ c.S0 := reflection_product_mem_S0 c hsS hs0 hrS hr0
    have hw2C : s * r ∈ Subgroup.centralizer (c.U : Set G) := hS0centU hw2
    have hw2com : (s * r) * (u : G) = (u : G) * (s * r) :=
      ((Subgroup.mem_centralizer_iff (g := s * r) (s := (c.U : Set G))).1 hw2C (u : G) hu.1).symm
    have hw2u : (s * r) * (u : G) * (s * r)⁻¹ = (u : G) := by
      calc
        (s * r) * (u : G) * (s * r)⁻¹ = (u : G) * (s * r) * (s * r)⁻¹ := by rw [hw2com]
        _ = (u : G) := by group
    have hsu : s⁻¹ * (u : G) * s = (u : G) := by
      calc
        s⁻¹ * (u : G) * s = s⁻¹ * (s * (u : G) * s⁻¹) * s := by rw [hu.2]
        _ = (u : G) := by group
    calc
      r * (u : G) * r⁻¹ = (s⁻¹ * (s * r)) * (u : G) * (s⁻¹ * (s * r))⁻¹ := by group
      _ = s⁻¹ * ((s * r) * (u : G) * (s * r)⁻¹) * s := by group
      _ = s⁻¹ * (u : G) * s := by rw [hw2u]
      _ = (u : G) := hsu

/-! ## Equation (5): the fixed centralizer `B = C_U(s)` -/

/-- Equation (5) upgrades the decomposition's `B = C_{U∩M}(s)` to the full
centralizer `C_U(s)`: an element of `C_U(s)` normalizes the fixed part
`F = C_{F(U)}(s)` of the Fitting subgroup, hence lies in `N_G(F) = M`
(the equation-(5) normalizer identity `hNF`), so it belongs to `U ∩ M`
and centralizes `s`. -/
private lemma centralizer_U_fixed_eq_B {G : Type u} [Group G] [Finite G]
    (c : CentralizerSetup G) (w : SecondCaseWitness c)
    (s : G) (B : Subgroup G)
    (hB_eq : B = centralizerIn (c.U ⊓ w.M) (s : G))
    (hNF : Subgroup.normalizer (centralizerIn c.FU (s : G) : Set G) = w.M) :
    centralizerIn c.U s = B := by
  classical
  apply le_antisymm
  · intro u hu
    rw [mem_centralizerIn_iff'] at hu
    have huU : u ∈ c.U := hu.1
    have huC : s * u * s⁻¹ = u := hu.2
    have huH : u ∈ c.H := by
      rcases Subgroup.mem_map.mp huU with ⟨p, hp, rfl⟩
      exact p.2
    have huNorm : u ∈ Subgroup.normalizer (centralizerIn c.FU (s : G) : Set G) := by
      rw [Subgroup.mem_set_normalizer_iff]
      intro f
      constructor
      · intro hf
        change f ∈ centralizerIn c.FU (s : G) at hf
        change u * f * u⁻¹ ∈ centralizerIn c.FU (s : G)
        rw [mem_centralizerIn_iff'] at hf ⊢
        refine ⟨?_, ?_⟩
        · exact (centralizerSetup_FU_isNormalIn_H c).2 u huH f hf.1
        · have huCinv : s * u⁻¹ * s⁻¹ = u⁻¹ := by
            calc
              s * u⁻¹ * s⁻¹ = (s * u * s⁻¹)⁻¹ := by group
              _ = u⁻¹ := by rw [huC]
          calc
            s * (u * f * u⁻¹) * s⁻¹ = (s * u * s⁻¹) * (s * f * s⁻¹) * (s * u⁻¹ * s⁻¹) := by group
            _ = u * f * u⁻¹ := by rw [huC, hf.2, huCinv]
      · intro huf
        change u * f * u⁻¹ ∈ centralizerIn c.FU (s : G) at huf
        change f ∈ centralizerIn c.FU (s : G)
        rw [mem_centralizerIn_iff'] at huf ⊢
        refine ⟨?_, ?_⟩
        · have huHinv : u⁻¹ ∈ c.H := c.H.inv_mem huH
          have hconj : u⁻¹ * (u * f * u⁻¹) * (u⁻¹)⁻¹ ∈ c.FU :=
            (centralizerSetup_FU_isNormalIn_H c).2 u⁻¹ huHinv (u * f * u⁻¹) huf.1
          have hconj' : u⁻¹ * (u * f * u⁻¹) * u ∈ c.FU := by
            simpa using hconj
          rwa [show u⁻¹ * (u * f * u⁻¹) * u = f by group] at hconj'
        · have huCinv : s * u⁻¹ * s⁻¹ = u⁻¹ := by
            calc
              s * u⁻¹ * s⁻¹ = (s * u * s⁻¹)⁻¹ := by group
              _ = u⁻¹ := by rw [huC]
          calc
            s * f * s⁻¹ = (s * u⁻¹ * s⁻¹) * (s * (u * f * u⁻¹) * s⁻¹) * (s * u * s⁻¹) := by group
            _ = u⁻¹ * (u * f * u⁻¹) * u := by rw [huCinv, huf.2, huC]
            _ = f := by group
    have huM : u ∈ w.M := by
      rw [hNF] at huNorm
      exact huNorm
    rw [hB_eq]
    rw [mem_centralizerIn_iff']
    exact ⟨⟨huU, huM⟩, huC⟩
  · intro u hu
    rw [hB_eq] at hu
    rw [mem_centralizerIn_iff'] at hu ⊢
    exact ⟨hu.1.1, hu.2⟩

/-! ## The uniform reflection identity -/

/-- In the PSL₂ component branch, every reflection of the ambient Sylow
`2`-subgroup has the same centralizer in `U = O(H)`, equal to the fixed
part `B = C_{U∩M}(s)` of the equation-(1)--(3) decomposition.

The source derives this in two steps (`refs/bender-dihedral-sylow.tex`,
L666--682 and L805--815): equation (5) upgrades `B` to the full
centralizer `C_U(s)` via `N_G(F) = M` for `F = C_{F(U)}(s)`, and the
equation-(9) endpoint `S ⊆ E` with `S0 = C_S(U)` makes all reflections of
`S \ S0` congruent modulo `S0 ≤ C_G(U)`.  The two source facts enter as
the exact needed identities `hS0centU` and `hNF`; `hSleE` is the
equation-(9) source endpoint. -/
public theorem secondCase_psl2_uniform_reflection_fixed
    {G : Type u} [Group G] [Finite G]
    (_hmin : IsMinimalCounterexample G)
    (c : CentralizerSetup G)
    (w : SecondCaseWitness c)
    (d : SecondCaseComponentData w)
    (s : d.E)
    (B : Subgroup G)
    (hB_eq : B = centralizerIn (c.U ⊓ w.M) (s : G))
    (hsS : (s : G) ∈ (c.S : Subgroup G))
    (hsS0 : (s : G) ∉ c.S0)
    (_hSleE : (c.S : Subgroup G) ≤ d.E)
    (hS0centU : (c.S0 : Subgroup G) ≤ Subgroup.centralizer (c.U : Set G))
    (hNF : Subgroup.normalizer (centralizerIn c.FU (s : G) : Set G) = w.M) :
    ∀ r : G, r ∈ (c.S : Subgroup G) → r ∉ c.S0 →
      centralizerIn c.U r = B := by
  classical
  intro r hrS hr0
  have hcong : centralizerIn c.U r = centralizerIn c.U (s : G) :=
    reflection_fixed_subgroup_eq c hS0centU hrS hr0 hsS hsS0
  have hsB : centralizerIn c.U (s : G) = B :=
    centralizer_U_fixed_eq_B c w (s : G) B hB_eq hNF
  rw [hcong, hsB]

end CFSG.GorensteinWalter
