/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/LocalAnalysis/ProperTwoGeneratedCore/LocalCriterionDenominatorAction.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.Assembly.OrderReductions.InvolutionGraph
public import CFSG.Foundations.KCore
public import CFSG.Foundations.MaxCardThompson
public import CFSG.GroupTheory.PCore.Defs
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionGeometryEmbedding
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionInvariantNormalizer
public import CFSG.LocalAnalysis.ProperTwoGeneratedCore.LocalCriterionMaximalPrimeFixedSets
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingDatum
public import CFSG.LocalAnalysis.ShultStronglyClosedTI.LocalEmbeddingInheritance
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
public import Mathlib.Algebra.Ring.Subring.Basic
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
public import Mathlib.LinearAlgebra.Determinant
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
public import Mathlib.LinearAlgebra.TensorProduct.Tower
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
public import Mathlib.RingTheory.TensorProduct.Finite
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

namespace CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator

open CFSG.ShultStronglyClosedTI
open CFSG.ProperTwoGeneratedCore.LocalCriterionGeometry
open CFSG.ProperTwoGeneratedCore.LocalCriterionInvariantNormalizer
open CFSG.ProperTwoGeneratedCore.LocalCriterionMaximalPrime
open CFSG.BenderSuzuki.PFAppendixIII CFSG.BenderSuzuki.PFchapter1section1
open scoped Pointwise

variable {G : Type*} [Group G]

@[expose] def elementFixedSet (H : Subgroup G) (x : G) : Set (pointRightCosetSpace H) :=
  {a | pointRightCosetMul H a x = a}

@[expose] def denominatorFourGroup (u t : G) : Subgroup G :=
  Subgroup.closure ({u, t} : Set G)

theorem right_involution_flip_reverse (H : Subgroup G) (t : G)
    (ht : orderOf t = 2) (a b : pointRightCosetSpace H)
    (hab : pointRightCosetMul H a t = b) : pointRightCosetMul H b t = a := by
  have htt : t * t = 1 := by
    have hp := pow_orderOf_eq_one t
    rw [ht, pow_two] at hp
    exact hp
  rw [← hab, pointRightCosetMul_mul, htt, pointRightCosetMul_one]

theorem right_pair_flip_normalizes (H : Subgroup G) (t : G)
    (ht : orderOf t = 2) (a b : pointRightCosetSpace H)
    (hab : pointRightCosetMul H a t = b) :
    t ∈ Subgroup.normalizer
      ((rightCosetStabilizer H a ⊓ rightCosetStabilizer H b : Subgroup G) : Set G) := by
  have hba := right_involution_flip_reverse H t ht a b hab
  have htinv := inv_eq_self_of_orderOf_eq_two ht
  have hforward : ∀ x ∈ rightCosetStabilizer H a ⊓ rightCosetStabilizer H b,
      t * x * t⁻¹ ∈ rightCosetStabilizer H a ⊓ rightCosetStabilizer H b := by
    intro x hx
    have hxa := (mem_point_right_stabilizer_iff H a x).mp hx.1
    have hxb := (mem_point_right_stabilizer_iff H b x).mp hx.2
    constructor
    · apply (mem_point_right_stabilizer_iff H a _).mpr
      rw [htinv, ← pointRightCosetMul_mul, ← pointRightCosetMul_mul, hab, hxb, hba]
    · apply (mem_point_right_stabilizer_iff H b _).mpr
      rw [htinv, ← pointRightCosetMul_mul, ← pointRightCosetMul_mul, hba, hxa, hab]
  apply Subgroup.mem_normalizer_iff.mpr
  intro x
  constructor
  · exact hforward x
  · intro hx
    have hb := hforward (t * x * t⁻¹) hx
    have he : t * (t * x * t⁻¹) * t⁻¹ = x := by
      have htt : t * t = 1 := by
        simpa only [ht, pow_two] using pow_orderOf_eq_one t
      rw [htinv]
      calc
        t * (t * x * t) * t = (t * t) * x * (t * t) := by group
        _ = x := by rw [htt, one_mul, mul_one]
    rwa [he] at hb

theorem pair_hull_orbit_premises (H : Subgroup G) (a b : pointRightCosetSpace H)
    (t v : G) (ht : orderOf t = 2) (hflip : pointRightCosetMul H a t = b)
    (L : Subgroup G) (hLC : L ≤ Subgroup.centralizer ({v} : Set G))
    (hLnormal : (L.subgroupOf (Subgroup.centralizer ({v} : Set G))).Normal)
    (htL : t ∈ L) :
    let D := rightCosetStabilizer H a ⊓ rightCosetStabilizer H b
    let W := L ⊓ D
    let E := D ⊓ Subgroup.centralizer ({v} : Set G)
    W ≤ E ∧ t ∈ Subgroup.normalizer (W : Set G) ∧
      ∀ e ∈ E, rightConjugateElem t e * t ∈ W := by
  let D := rightCosetStabilizer H a ⊓ rightCosetStabilizer H b
  let W := L ⊓ D
  let E := D ⊓ Subgroup.centralizer ({v} : Set G)
  have hCN := (Subgroup.normal_subgroupOf_iff_le_normalizer hLC).mp hLnormal
  have htD := right_pair_flip_normalizes H t ht a b hflip
  have htW : t ∈ Subgroup.normalizer (W : Set G) :=
    Subgroup.inf_normalizer_le_normalizer_inf ⟨L.le_normalizer htL, htD⟩
  refine ⟨fun _ hx => ⟨hx.2, hLC hx.1⟩, htW, ?_⟩
  intro e he
  have hteL : rightConjugateElem t e ∈ L :=
    (Subgroup.mem_normalizer_iff''.mp (hCN he.2) t).mp htL
  refine ⟨L.mul_mem hteL htL, ?_⟩
  have hea := (mem_point_right_stabilizer_iff H a e).mp he.1.1
  have heb := (mem_point_right_stabilizer_iff H b e).mp he.1.2
  have heia := (mem_point_right_stabilizer_iff H a e⁻¹).mp
    ((rightCosetStabilizer H a).inv_mem he.1.1)
  have heib := (mem_point_right_stabilizer_iff H b e⁻¹).mp
    ((rightCosetStabilizer H b).inv_mem he.1.2)
  have hba := right_involution_flip_reverse H t ht a b hflip
  constructor
  · apply (mem_point_right_stabilizer_iff H a _).mpr
    simp only [rightConjugateElem, ← pointRightCosetMul_mul, heia, hflip, heb, hba]
  · apply (mem_point_right_stabilizer_iff H b _).mpr
    simp only [rightConjugateElem, ← pointRightCosetMul_mul, heib, hba, hea, hflip]

theorem pair_second_centralizer_eq (D : Subgroup G) (u t : G)
    (ht : orderOf t = 2) :
    (D ⊓ Subgroup.centralizer ({u * t} : Set G)) ⊓ Subgroup.centralizer ({t} : Set G) =
      D ⊓ Subgroup.centralizer (denominatorFourGroup u t : Set G) := by
  have htt : t * t = 1 := by simpa only [ht, pow_two] using pow_orderOf_eq_one t
  rw [denominatorFourGroup, Subgroup.centralizer_closure]
  ext c
  constructor
  · rintro ⟨⟨hcD, hcv⟩, hct⟩
    have hcV : Commute c (u * t) := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hcv
    have hcT : Commute c t := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp hct
    have hcU : Commute c u := by
      simpa only [mul_assoc, htt, mul_one] using hcV.mul_right hcT
    refine ⟨hcD, Subgroup.mem_centralizer_iff.mpr ?_⟩
    intro x hx
    rcases (Set.mem_insert_iff.mp hx) with rfl | hx
    · exact hcU.eq.symm
    · have hxt : x = t := Set.mem_singleton_iff.mp hx
      subst x
      exact hcT.eq.symm
  · rintro ⟨hcD, hc⟩
    have hcU : Commute c u := (Subgroup.mem_centralizer_iff.mp hc u (by simp)).symm
    have hcT : Commute c t := (Subgroup.mem_centralizer_iff.mp hc t (by simp)).symm
    exact ⟨⟨hcD, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr (hcU.mul_right hcT).eq⟩,
      CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr hcT.eq⟩

variable [Finite G]

theorem pair_hull_intersection_odd {H : Subgroup G} {z : G}
    (h : InvolutionPointLocalEmbedding H z) (a b : pointRightCosetSpace H) (hab : a ≠ b)
    (L : Subgroup G) (hclass : ∀ x ∈ L, orderOf x = 2 → x ∈ involutionPointClass z) :
    Odd (Nat.card (L ⊓ (rightCosetStabilizer H a ⊓ rightCosetStabilizer H b) : Subgroup G)) := by
  let W := L ⊓ (rightCosetStabilizer H a ⊓ rightCosetStabilizer H b)
  apply Nat.not_even_iff_odd.mp
  intro heven
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := W) 2 (even_iff_two_dvd.mp heven)
  have hxG : orderOf (x : G) = 2 := (Subgroup.orderOf_coe x).trans hx
  have hunique := ((involution_point_unique_containment_action
    h.distinguished_mem h.distinguished_order).2 h.unique_containment).2.1
  obtain ⟨c, _, hc⟩ := hunique x (hclass x x.property.1 hxG)
  exact hab (((hc a ((mem_point_right_stabilizer_iff H a x).mp x.property.2.1))).trans
    (hc b ((mem_point_right_stabilizer_iff H b x).mp x.property.2.2)).symm)

omit [Finite G] in
theorem odd_pair_intersection_trivial_centralizer (L W : Subgroup G) (hWL : W ≤ L)
    (t : G) (htL : t ∈ L) (hWodd : Odd (Nat.card W))
    (hCtwo : IsPGroup 2 (Subgroup.centralizer ({(⟨t, htL⟩ : L)} : Set L))) :
    W ⊓ Subgroup.centralizer ({t} : Set G) = ⊥ := by
  let C := Subgroup.centralizer ({(⟨t, htL⟩ : L)} : Set L)
  let f : (W ⊓ Subgroup.centralizer ({t} : Set G) : Subgroup G) →* C :=
    { toFun := fun w => ⟨⟨w, hWL w.property.1⟩,
        CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mpr
          (Subtype.ext (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.mp w.property.2))⟩
      map_one' := rfl
      map_mul' := fun _ _ => rfl }
  have hf : Function.Injective f := by
    intro a b hab
    apply Subtype.ext
    exact congrArg (fun c : C => ((c : L) : G)) hab
  have htwo : IsPGroup 2 (W ⊓ Subgroup.centralizer ({t} : Set G) : Subgroup G) :=
    hCtwo.of_injective f hf
  have hodd : Odd (Nat.card (W ⊓ Subgroup.centralizer ({t} : Set G) : Subgroup G)) :=
    hWodd.of_dvd_nat (Subgroup.card_dvd_of_le inf_le_left)
  let : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  apply Subgroup.card_eq_one.mp
  rcases htwo.card_eq_or_dvd with hc | hc
  · exact hc
  · exact False.elim (hodd.not_two_dvd_nat hc)

end CFSG.ProperTwoGeneratedCore.LocalCriterionDenominator
