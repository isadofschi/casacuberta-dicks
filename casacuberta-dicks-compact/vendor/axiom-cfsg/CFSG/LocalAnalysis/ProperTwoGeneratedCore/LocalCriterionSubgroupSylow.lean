/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionSubgroupSylow.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module

public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ComponentClassification.OddCore
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometry
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometryEmbedding
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometryZStar
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometryZStarFactorization
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionOddQuotientLifting
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingDatum
public import CFSG.LocalAnalysis.ZStar.AbstractStepV
public import CFSG.LocalAnalysis.ZStar.BrauerBlockLift
public import CFSG.LocalAnalysis.ZStar.BrauerCoefficientFormula
public import CFSG.LocalAnalysis.ZStar.BrauerPrincipal
public import CFSG.LocalAnalysis.ZStar.BrauerProjection
public import CFSG.LocalAnalysis.ZStar.CentralizerInduction
public import CFSG.LocalAnalysis.ZStar.ClassProductValue
public import CFSG.LocalAnalysis.ZStar.ClassSums
public import CFSG.LocalAnalysis.ZStar.ComponentFourierSpectral
public import CFSG.LocalAnalysis.ZStar.ComponentIntegralLattice
public import CFSG.LocalAnalysis.ZStar.ComponentResidueFourier
public import CFSG.LocalAnalysis.ZStar.DihedralCentralizer
public import CFSG.LocalAnalysis.ZStar.Helpers
public import CFSG.LocalAnalysis.ZStar.ModularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.OddNormalBlock
public import CFSG.LocalAnalysis.ZStar.OddRootResidue
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCandidate
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockCharacterStability
public import CFSG.LocalAnalysis.ZStar.PrincipalBlockFourierStability
public import CFSG.LocalAnalysis.ZStar.PrincipalRegularPower
public import CFSG.LocalAnalysis.ZStar.RegularBrauerQuotient
public import CFSG.LocalAnalysis.ZStar.RegularIdempotent
public import CFSG.LocalAnalysis.ZStar.TwoAdicStepVII
public import CFSG.LocalAnalysis.ZStar.WedderburnCharacters
public import CFSG.Open.FusionDefs
public import CFSG.Open.OrderForm
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Huppert.IV.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Isaacs.VII.lemma_7_7
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.External.Suzuki.VI.proposition_2_9
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.PFAppendixIII.Basic
public import CFSG.ThirdParty.QiuzhenCFSG.BenderSuzuki.SE.Basic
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
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_1
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_3
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_4
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_5
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_6
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.PFsection1.PFsection1_7_Core
public import CFSG.ThirdParty.QiuzhenCFSG.FeitThompson.SubgroupConjAction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.CharacterValues
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Completeness
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.ConjClassFunction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Divisibility
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.Orthogonality
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Character.SimpleCriteria
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.CyclicQuotientExtension
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.ExtendScalars
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Induction
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.Maschke
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEnd
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepEquiv
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.RepMap
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.SubrepresentationLattice
public import CFSG.ThirdParty.QiuzhenCFSG.Theory.Representation.kerRepresentation
public import Mathlib
public import Mathlib.Algebra.Algebra.Subalgebra.Pi
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.ModEq
public import Mathlib.Algebra.Central.End
public import Mathlib.Algebra.Central.Matrix
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.CharP.Lemmas
public import Mathlib.Algebra.CharP.LinearMaps
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.GCDMonoid.FinsetLemmas
public import Mathlib.Algebra.Group.Action.Defs
public import Mathlib.Algebra.Group.Action.Faithful
public import Mathlib.Algebra.Group.Conj
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.Defs
public import Mathlib.Algebra.Group.Equiv.Finite
public import Mathlib.Algebra.Group.Equiv.TypeTags
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Finite
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Map
public import Mathlib.Algebra.Group.Subgroup.Order
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.GroupWithZero.Basic
public import Mathlib.Algebra.GroupWithZero.Submonoid.CancelMulZero
public import Mathlib.Algebra.GroupWithZero.TransferInstance
public import Mathlib.Algebra.Module.NatInt
public import Mathlib.Algebra.Module.Projective
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.MonoidAlgebra.MapDomain
public import Mathlib.Algebra.MonoidAlgebra.Module
public import Mathlib.Algebra.MvPolynomial.Equiv
public import Mathlib.Algebra.Notation.Bracket
public import Mathlib.Algebra.Notation.Defs
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Order.Ring.Star
public import Mathlib.Algebra.Order.Star.Real
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Basic
public import Mathlib.Algebra.Ring.GeomSum
public import Mathlib.Algebra.Ring.Parity
public import Mathlib.Analysis.CStarAlgebra.Classes
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Exponential
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.Normed.Field.Instances
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Complex.CircleAddChar
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Log.Monotone
public import Mathlib.Analysis.SpecialFunctions.Sqrt
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Complex.BigOperators
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Logic.Basic
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Quiver.ReflQuiver
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.NatDivisors
public import Mathlib.Data.Finsupp.Pointwise
public import Mathlib.Data.Int.GCD
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Factorization
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Prime.Basic
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.Defs
public import Mathlib.Data.ZMod.Units
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finite.Trace
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Classification
public import Mathlib.FieldTheory.Minpoly.Field
public import Mathlib.Geometry.Euclidean.Altitude
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.DoubleCoset
public import Mathlib.GroupTheory.Exponent
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.MultipleTransitivity
public import Mathlib.GroupTheory.GroupAction.OfQuotient
public import Mathlib.GroupTheory.GroupAction.Quotient
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IndexNormal
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.IsSubnormal
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.Schreier
public import Mathlib.GroupTheory.SchurZassenhaus
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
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
public import Mathlib.LinearAlgebra.Dimension.Constructions
public import Mathlib.LinearAlgebra.Dimension.Free
public import Mathlib.LinearAlgebra.Dual.Lemmas
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Minpoly
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FreeModule.Finite.Basic
public import Mathlib.LinearAlgebra.FreeModule.Finite.Matrix
public import Mathlib.LinearAlgebra.GeneralLinearGroup.AlgEquiv
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Lagrange
public import Mathlib.LinearAlgebra.Matrix.BilinearForm
public import Mathlib.LinearAlgebra.Matrix.Block
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Projective
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.ProjectiveSpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.SpecialLinearGroup
public import Mathlib.LinearAlgebra.Matrix.ToLin
public import Mathlib.LinearAlgebra.Matrix.Trace
public import Mathlib.LinearAlgebra.Projectivization.Action
public import Mathlib.LinearAlgebra.Projectivization.Cardinality
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.StdBasis
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.LinearAlgebra.Trace
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.JacobiSum.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.MulChar.Lemmas
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Basic
public import Mathlib.NumberTheory.NumberField.Cyclotomic.Galois
public import Mathlib.NumberTheory.Padics.Complex
public import Mathlib.NumberTheory.Padics.RingHoms
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.Atoms.Finite
public import Mathlib.Order.BourbakiWitt
public import Mathlib.Order.CompletePartialOrder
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
public import Mathlib.RingTheory.AlgebraicIndependent.Adjoin
public import Mathlib.RingTheory.Etale.Weakly
public import Mathlib.RingTheory.Finiteness.Cardinality
public import Mathlib.RingTheory.Flat.Basic
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Algebra
public import Mathlib.RingTheory.Henselian
public import Mathlib.RingTheory.Ideal.Basic
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.LittleWedderburn
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Nilpotent.Basic
public import Mathlib.RingTheory.PiTensorProduct
public import Mathlib.RingTheory.PicardGroup
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Basic
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Eval
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RegularLocalRing.Defs
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.Complex
public import Mathlib.RingTheory.RootsOfUnity.Lemmas
public import Mathlib.RingTheory.SimpleModule.Basic
public import Mathlib.RingTheory.SimpleModule.IsAlgClosed
public import Mathlib.RingTheory.SimpleModule.Isotypic
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.TensorProduct.IsBaseChangeHom
public import Mathlib.RingTheory.TotallySplit
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.RingTheory.ZMod.Torsion
public import Mathlib.RingTheory.ZMod.UnitsCyclic
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.SetTheory.Cardinal.NatCard
public import Mathlib.Tactic
public import Mathlib.Tactic.Basic
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.NormNum.Irrational
public import Mathlib.Tactic.NormNum.IsCoprime
public import Mathlib.Tactic.NormNum.IsSquare
public import Mathlib.Tactic.NormNum.LegendreSymbol
public import Mathlib.Tactic.NormNum.ModEq
public import Mathlib.Tactic.NormNum.NatFib
public import Mathlib.Tactic.NormNum.NatLog
public import Mathlib.Tactic.NormNum.NatSqrt
public import Mathlib.Tactic.NormNum.Ordinal
public import Mathlib.Tactic.NormNum.Parity
public import Mathlib.Tactic.NormNum.Prime
public import Mathlib.Tactic.NormNum.RealSqrt
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.TypeStar
public import Mathlib.Topology.Algebra.Semigroup
public import Mathlib.Topology.Connected.Separation
public import Mathlib.Topology.Separation.CompletelyRegular
public import Mathlib.Topology.Sheaves.Init
public import Std.Tactic.BVDecide.Normalize.Prop
public import TauCeti.GroupTheory.SpecificGroups.CFSG.Classification

public noncomputable section

namespace CFSG.ProperTwoGeneratedCore.LocalCriterionSubgroupSylow

open CFSG.Open CFSG.BenderSuzuki CFSG.ShultStronglyClosedTI
open CFSG.BenderSuzuki.PFAppendixIII CFSG.BenderSuzuki.PFchapter1section1
open CFSG.ProperTwoGeneratedCore.LocalCriterionGeometry
open scoped Pointwise

universe u v

variable {G : Type u} [Group G]

@[expose] def subgroupRightCosetInclusion (H A : Subgroup G) :
    rightCosetSpace (H.subgroupOf A) → rightCosetSpace H :=
  Quotient.map' A.subtype (by
    intro a b hab
    rw [QuotientGroup.rightRel_apply] at hab ⊢
    exact hab)

theorem subgroupRightCosetInclusion_mk (H A : Subgroup G) (a : A) :
    subgroupRightCosetInclusion H A (rightCosetMk (H.subgroupOf A) a) =
      rightCosetMk H (a : G) := rfl

theorem subgroupRightCosetInclusion_injective (H A : Subgroup G) :
    Function.Injective (subgroupRightCosetInclusion H A) := by
  intro x y
  refine Quotient.inductionOn₂ x y ?_
  intro a b hab
  apply Quotient.sound
  have hrel : QuotientGroup.rightRel H (a : G) (b : G) := Quotient.exact hab
  change QuotientGroup.rightRel (H.subgroupOf A) a b
  rw [QuotientGroup.rightRel_apply] at hrel ⊢
  exact hrel

theorem subgroupRightCosetInclusion_translate (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) (a : A) :
    subgroupRightCosetInclusion H A (rightCosetTranslate (H.subgroupOf A) beta a) =
      rightCosetTranslate H (subgroupRightCosetInclusion H A beta) (a : G) := by
  refine Quotient.inductionOn beta ?_
  intro b
  rfl

theorem subgroupRightCosetInclusion_ne_base (H A : Subgroup G)
    {beta : rightCosetSpace (H.subgroupOf A)}
    (hbeta : beta ≠ rightCosetMk (H.subgroupOf A) 1) :
    subgroupRightCosetInclusion H A beta ≠ rightCosetMk H 1 := by
  intro hbase
  apply hbeta
  apply subgroupRightCosetInclusion_injective H A
  simpa only [subgroupRightCosetInclusion_mk, Subgroup.coe_one] using hbase

theorem subgroupRightCosetStabilizer_mem (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) (a : A) :
    a ∈ rightCosetStabilizer (H.subgroupOf A) beta ↔
      (a : G) ∈ rightCosetStabilizer H (subgroupRightCosetInclusion H A beta) := by
  rw [mem_rightCosetStabilizer_iff, mem_rightCosetStabilizer_iff]
  constructor
  · intro hfix
    rw [← subgroupRightCosetInclusion_translate, hfix]
  · intro hfix
    apply subgroupRightCosetInclusion_injective H A
    rw [subgroupRightCosetInclusion_translate, hfix]

theorem subgroup_pair_point_stabilizer_map (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) :
    (pairPointStabilizer (H.subgroupOf A) beta).map A.subtype =
      A ⊓ pairPointStabilizer H (subgroupRightCosetInclusion H A beta) := by
  have hmem (a : A) : a ∈ pairPointStabilizer (H.subgroupOf A) beta ↔
      (a : G) ∈ pairPointStabilizer H (subgroupRightCosetInclusion H A beta) := by
    change (a ∈ rightCosetStabilizer (H.subgroupOf A) (rightCosetMk (H.subgroupOf A) 1) ∧
      a ∈ rightCosetStabilizer (H.subgroupOf A) beta) ↔
      ((a : G) ∈ rightCosetStabilizer H (rightCosetMk H 1) ∧
        (a : G) ∈ rightCosetStabilizer H (subgroupRightCosetInclusion H A beta))
    rw [subgroupRightCosetStabilizer_mem, subgroupRightCosetStabilizer_mem,
      subgroupRightCosetInclusion_mk, Subgroup.coe_one]
  ext x
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ⟨a.property, (hmem a).mp ha⟩
  · rintro ⟨hxA, hxB⟩
    exact ⟨⟨x, hxA⟩, (hmem ⟨x, hxA⟩).mpr hxB, rfl⟩

theorem subgroup_pair_group_map_le (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) (t : A) :
    (pairFlipGroup (H.subgroupOf A) beta t).map A.subtype ≤
      pairFlipGroup H (subgroupRightCosetInclusion H A beta) (t : G) := by
  apply Subgroup.map_le_iff_le_comap.mpr
  apply sup_le
  · intro a ha
    have hg := Subgroup.mem_map_of_mem A.subtype ha
    rw [subgroup_pair_point_stabilizer_map] at hg
    exact pairPointStabilizer_le_pairFlipGroup _ _ _ hg.2
  · exact Subgroup.zpowers_le.mpr (flip_mem_pairFlipGroup _ _ _)

@[expose] def subgroupPairGroupHom (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) (t : A) :
    pairFlipGroup (H.subgroupOf A) beta t →*
      pairFlipGroup H (subgroupRightCosetInclusion H A beta) (t : G) where
  toFun a := ⟨((a : A) : G), subgroup_pair_group_map_le H A beta t
    (Subgroup.mem_map_of_mem A.subtype a.property)⟩
  map_one' := rfl
  map_mul' _ _ := rfl

theorem subgroupPairGroupHom_injective (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) (t : A) :
    Function.Injective (subgroupPairGroupHom H A beta t) := by
  intro a b hab
  apply Subtype.ext
  apply Subtype.ext
  exact congrArg (fun q : pairFlipGroup H (subgroupRightCosetInclusion H A beta) (t : G) =>
    (q : G)) hab

theorem subgroup_flip_mem_ambient {H A : Subgroup G} {z : G} (hzA : z ∈ A)
    {beta : rightCosetSpace (H.subgroupOf A)} {t : A}
    (ht : t ∈ rightPairFlipFiber (H.subgroupOf A) (⟨z, hzA⟩ : A) beta) :
    (t : G) ∈ rightPairFlipFiber H z (subgroupRightCosetInclusion H A beta) := by
  refine ⟨?_, ?_⟩
  · obtain ⟨a, ha⟩ := ht.1
    exact ⟨a, congrArg Subtype.val ha⟩
  · have hh := congrArg (subgroupRightCosetInclusion H A) ht.2
    simpa only [subgroupRightCosetInclusion_translate, subgroupRightCosetInclusion_mk,
      Subgroup.coe_one] using hh

@[expose] def subgroupPairOddIntersection (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) (t : A) : Subgroup A :=
  (pairOddCore H (subgroupRightCosetInclusion H A beta)).subgroupOf A ⊓
    pairFlipGroup (H.subgroupOf A) beta t

theorem subgroup_pair_odd_intersection_map (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) (t : A) :
    (subgroupPairOddIntersection H A beta t).map A.subtype =
      pairOddCore H (subgroupRightCosetInclusion H A beta) ⊓
        (pairFlipGroup (H.subgroupOf A) beta t).map A.subtype := by
  ext x
  constructor
  · rintro ⟨a, ha, rfl⟩
    exact ⟨ha.1, Subgroup.mem_map_of_mem A.subtype ha.2⟩
  · rintro ⟨hxJ, a, haK, hax⟩
    change (a : G) = x at hax
    have haJ : (a : G) ∈ pairOddCore H (subgroupRightCosetInclusion H A beta) := by
      rw [hax]
      exact hxJ
    exact ⟨a, ⟨haJ, haK⟩, hax⟩

theorem subgroup_pair_odd_intersection_comap (H A : Subgroup G)
    (beta : rightCosetSpace (H.subgroupOf A)) (t : A) :
    (((pairOddCore H (subgroupRightCosetInclusion H A beta)).subgroupOf
      (pairFlipGroup H (subgroupRightCosetInclusion H A beta) (t : G))).comap
        (subgroupPairGroupHom H A beta t)).map
          (pairFlipGroup (H.subgroupOf A) beta t).subtype =
      subgroupPairOddIntersection H A beta t := by
  ext a
  constructor
  · rintro ⟨b, hb, rfl⟩
    exact ⟨hb, b.property⟩
  · rintro ⟨haJ, haK⟩
    exact ⟨⟨a, haK⟩, haJ, rfl⟩

theorem subgroup_pair_odd_intersection_normal_odd [Finite G]
    {H A : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z) (hzA : z ∈ A)
    {beta : rightCosetSpace (H.subgroupOf A)}
    (hbeta : beta ≠ rightCosetMk (H.subgroupOf A) 1) {t : A}
    (ht : t ∈ rightPairFlipFiber (H.subgroupOf A) (⟨z, hzA⟩ : A) beta) :
    ((subgroupPairOddIntersection H A beta t).subgroupOf
      (pairFlipGroup (H.subgroupOf A) beta t)).Normal ∧
        Odd (Nat.card (subgroupPairOddIntersection H A beta t)) := by
  let K := pairFlipGroup H (subgroupRightCosetInclusion H A beta) (t : G)
  let KA := pairFlipGroup (H.subgroupOf A) beta t
  let J := (pairOddCore H (subgroupRightCosetInclusion H A beta)).subgroupOf K
  let f := subgroupPairGroupHom H A beta t
  have hbetag := subgroupRightCosetInclusion_ne_base H A hbeta
  have htG := subgroup_flip_mem_ambient hzA ht
  let : J.Normal := pairOddCore_normal_in_pair_group h.distinguished_order hbetag htG
  have hJodd : Odd (Nat.card J) := by
    change Odd (Nat.card ((pairOddCore H (subgroupRightCosetInclusion H A beta)).subgroupOf K))
    rw [← pair_group_oddCore_subgroupOf_eq h.distinguished_order hbetag htG]
    exact CFSG.ComponentClassification.OddCore.odd_card K
  have hpreodd : Odd (Nat.card (J.comap f)) := hJodd.of_dvd_nat
    (Subgroup.card_comap_dvd_of_injective J f (subgroupPairGroupHom_injective H A beta t))
  have hmap : (J.comap f).map KA.subtype = subgroupPairOddIntersection H A beta t :=
    subgroup_pair_odd_intersection_comap H A beta t
  constructor
  · rw [← hmap]
    have heq : ((J.comap f).map KA.subtype).subgroupOf KA = J.comap f :=
      Subgroup.comap_map_eq_self_of_injective KA.subtype_injective _
    rw [heq]
    infer_instance
  · rw [← hmap, Subgroup.card_subtype]
    exact hpreodd

theorem involution_mem_odd_normal_class {N : Subgroup G} [N.Normal]
    (hodd : Odd (Nat.card N)) {s t : G} (hs : IsInvolution s) (ht : IsInvolution t)
    (hprod : s * t ∈ N) : s ∈ conjugacyWithin N t := by
  let f := QuotientGroup.mk' N
  have htinv : t⁻¹ = t := inv_eq_of_mul_eq_one_right
    (by simpa only [pow_two] using ht.sq_eq_one)
  have heq : f s = f t := by
    change (QuotientGroup.mk s : G ⧸ N) = QuotientGroup.mk t
    apply QuotientGroup.eq_iff_div_mem.mpr
    simpa only [div_eq_mul_inv, htinv] using hprod
  have hkerodd : Odd (Nat.card f.ker) := by
    change Odd (Nat.card (QuotientGroup.mk' N).ker)
    rwa [QuotientGroup.ker_mk']
  obtain ⟨n, hn, hconj⟩ :=
    CFSG.ProperTwoGeneratedCore.involutions_kernel_conjugate f hkerodd hs ht heq
  have hnN : n ∈ N := by
    change n ∈ (QuotientGroup.mk' N).ker at hn
    rwa [QuotientGroup.ker_mk'] at hn
  refine ⟨⟨n⁻¹, N.inv_mem hnN⟩, ?_⟩
  change n⁻¹⁻¹ * t * n⁻¹ = s
  rw [inv_inv, ← hconj]
  unfold rightConjugateElem
  group

theorem subgroup_pair_flip_product_mem_intersection [Finite G]
    {H A : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z) (hzA : z ∈ A)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace (H.subgroupOf A)}
    (hbeta : beta ≠ rightCosetMk (H.subgroupOf A) 1) {t s : A}
    (ht : t ∈ rightPairFlipFiber (H.subgroupOf A) (⟨z, hzA⟩ : A) beta)
    (hs : s ∈ rightPairFlipFiber (H.subgroupOf A) (⟨z, hzA⟩ : A) beta) :
    s * t ∈ subgroupPairOddIntersection H A beta t := by
  have htG := subgroup_flip_mem_ambient hzA ht
  have hsG := subgroup_flip_mem_ambient hzA hs
  have hI := pair_inverted_set_eq_products h S hzS hzcenter
    (subgroupRightCosetInclusion_ne_base H A hbeta) htG
  have hprod : (s : G) * t ∈
      pairInvertedSet H (subgroupRightCosetInclusion H A beta) (t : G) := by
    rw [hI]
    exact ⟨(s : G), hsG, rfl⟩
  have hzorder : orderOf (⟨z, hzA⟩ : A) = 2 := by
    simpa only [Subgroup.orderOf_mk] using h.distinguished_order
  exact ⟨hprod.1, pairPointStabilizer_le_pairFlipGroup _ _ _
    (pair_flip_product_mem hzorder ht hs)⟩

theorem subgroup_pair_flip_mem_odd_coset [Finite G]
    {H A : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z) (hzA : z ∈ A)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace (H.subgroupOf A)}
    (hbeta : beta ≠ rightCosetMk (H.subgroupOf A) 1) {t s : A}
    (ht : t ∈ rightPairFlipFiber (H.subgroupOf A) (⟨z, hzA⟩ : A) beta)
    (hs : s ∈ rightPairFlipFiber (H.subgroupOf A) (⟨z, hzA⟩ : A) beta) :
    ∃ n : subgroupPairOddIntersection H A beta t, t * (n : A) = s := by
  have hzorder : orderOf (⟨z, hzA⟩ : A) = 2 := by
    simpa only [Subgroup.orderOf_mk] using h.distinguished_order
  have htorder := order_two_of_mem_pointClass hzorder ht.1
  have hsorder := order_two_of_mem_pointClass hzorder hs.1
  have hprod := subgroup_pair_flip_product_mem_intersection h hzA S hzS hzcenter hbeta ht hs
  have hts : t * s ∈ subgroupPairOddIntersection H A beta t := by
    have hh := (subgroupPairOddIntersection H A beta t).inv_mem hprod
    simpa only [mul_inv_rev, inv_eq_self_of_orderOf_eq_two htorder,
      inv_eq_self_of_orderOf_eq_two hsorder] using hh
  refine ⟨⟨t * s, hts⟩, ?_⟩
  have htt : t * t = 1 := by
    simpa only [pow_two] using (orderOf_eq_prime_iff.mp htorder).1
  change t * (t * s) = s
  rw [← mul_assoc, htt, one_mul]

theorem subgroup_pair_flip_fiber_eq_odd_class [Finite G]
    {H A : Subgroup G} {z : G} (h : InvolutionPointLocalEmbedding H z) (hzA : z ∈ A)
    (S : Sylow 2 G) (hzS : z ∈ (S : Subgroup G))
    (hzcenter : (⟨z, hzS⟩ : (S : Subgroup G)) ∈ Subgroup.center (S : Subgroup G))
    {beta : rightCosetSpace (H.subgroupOf A)}
    (hbeta : beta ≠ rightCosetMk (H.subgroupOf A) 1) {t : A}
    (ht : t ∈ rightPairFlipFiber (H.subgroupOf A) (⟨z, hzA⟩ : A) beta) :
    rightPairFlipFiber (H.subgroupOf A) (⟨z, hzA⟩ : A) beta =
      conjugacyWithin (subgroupPairOddIntersection H A beta t) t := by
  let KA := pairFlipGroup (H.subgroupOf A) beta t
  let N := subgroupPairOddIntersection H A beta t
  have hNle : N ≤ KA := inf_le_right
  have hN := subgroup_pair_odd_intersection_normal_odd h hzA hbeta ht
  let : (N.subgroupOf KA).Normal := hN.1
  have hNodd : Odd (Nat.card (N.subgroupOf KA)) := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hNle).toEquiv]
    exact hN.2
  have hzorder : orderOf (⟨z, hzA⟩ : A) = 2 := by
    simpa only [Subgroup.orderOf_mk] using h.distinguished_order
  let tK : KA := ⟨t, flip_mem_pairFlipGroup _ _ _⟩
  have htI : IsInvolution tK := (orderOf_eq_prime_iff.mp
    (by rw [Subgroup.orderOf_mk]; exact order_two_of_mem_pointClass hzorder ht.1)).symm
  ext s
  constructor
  · intro hs
    let sK : KA := ⟨s, pair_flip_mem_group hzorder ht hs⟩
    have hsI : IsInvolution sK := (orderOf_eq_prime_iff.mp
      (by rw [Subgroup.orderOf_mk]; exact order_two_of_mem_pointClass hzorder hs.1)).symm
    have hprod : sK * tK ∈ N.subgroupOf KA :=
      subgroup_pair_flip_product_mem_intersection h hzA S hzS hzcenter hbeta ht hs
    obtain ⟨n, hn⟩ := involution_mem_odd_normal_class hNodd hsI htI hprod
    refine ⟨⟨((n : KA) : A), n.property⟩, ?_⟩
    exact congrArg (fun k : KA => (k : A)) hn
  · rintro ⟨n, rfl⟩
    exact pair_group_conjugate_flip_mem hzorder hbeta ht ht (hNle n.property)

end CFSG.ProperTwoGeneratedCore.LocalCriterionSubgroupSylow
