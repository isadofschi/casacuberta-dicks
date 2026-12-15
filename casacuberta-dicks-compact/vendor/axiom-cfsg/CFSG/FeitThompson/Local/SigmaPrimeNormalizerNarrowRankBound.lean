/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaPrimeNormalizerNarrowRankBound.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.ProductSubgroupsCardinality
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Foundations.SylowContainmentConjugacy
import CFSG.FeitThompson.Foundations.SylowNormalizerSelfNormalizing
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.HallCutoffPrimeTorsionNormal
import CFSG.FeitThompson.Local.KappaResidualInPrescribedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.OutsideSigmaKappaSylowCoreNilpotent
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaComplementPrimeForcesRankAtMostOne
import CFSG.FeitThompson.Local.SigmaCoreConjugation
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerCommonFactor
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerOutsideNarrowPrimeFactor
import CFSG.FeitThompson.OddOrder.MaximalOvergroupExistence
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaCentralizerTransitivity
import CFSG.FeitThompson.OddOrder.SigmaPrimesWellDefined
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Defs
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
public import Mathlib.Algebra.Field.Defs
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.ConjFinite
public import Mathlib.Algebra.Group.End
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Actions
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Defs
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Group.TypeTags.Finite
public import Mathlib.Algebra.Module.LinearMap.Defs
public import Mathlib.Algebra.Module.Pi
public import Mathlib.Algebra.Module.Torsion.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.MonoidAlgebra.Basic
public import Mathlib.Algebra.Order.Algebra
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.GroupWithZero.Finset
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Floor.Extended
public import Mathlib.Algebra.Order.Interval.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.AlgebraMap
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.Complex.UpperHalfPlane.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Analysis.MeanInequalities
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Basic.Real.Basic
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Finset.Card
public import Mathlib.Data.Fintype.Basic
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.GCD.BigOperators
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.Set.Card.Arithmetic
public import Mathlib.Data.Set.Finite.Basic
public import Mathlib.Data.Set.Lattice.Bounded
public import Mathlib.Data.Set.Lattice.Disjoint
public import Mathlib.Data.Set.Lattice.Image
public import Mathlib.Data.Set.Lattice.Indexed
public import Mathlib.Data.Set.Lattice.Order
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.Sym.Sym2.Init
public import Mathlib.Data.ZMod.Basic
public import Mathlib.Data.ZMod.QuotientGroup
public import Mathlib.FieldTheory.Finite.Basic
public import Mathlib.FieldTheory.Finite.GaloisField
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.FieldTheory.IsAlgClosed.AlgebraicClosure
public import Mathlib.FieldTheory.IsAlgClosed.Basic
public import Mathlib.FieldTheory.Separable
public import Mathlib.FieldTheory.SplittingField.Construction
public import Mathlib.Geometry.Euclidean.Volume.Basic
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.FiniteAbelian.Duality
public import Mathlib.GroupTheory.FixedPointFree
public import Mathlib.GroupTheory.Focal
public import Mathlib.GroupTheory.Frattini
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.FixingSubgroup
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.GroupAction.Ring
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
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.Rank
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.GroupTheory.Transfer
public import Mathlib.LinearAlgebra.Basis.Basic
public import Mathlib.LinearAlgebra.BilinearForm.Orthogonal
public import Mathlib.LinearAlgebra.Dimension.Finrank
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
public import Mathlib.LinearAlgebra.FixedSubmodule
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.LinearAlgebra.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.Basis
public import Mathlib.LinearAlgebra.Matrix.Charpoly.Minpoly
public import Mathlib.LinearAlgebra.Matrix.FiniteDimensional
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Basic
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.Chebyshev
public import Mathlib.NumberTheory.Height.NumberField
public import Mathlib.NumberTheory.Height.Projectivization
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
public import Mathlib.NumberTheory.Niven
public import Mathlib.NumberTheory.SelbergSieve
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Basic
public import Mathlib.RepresentationTheory.Character
public import Mathlib.RepresentationTheory.FiniteIndex
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RepresentationTheory.Induced
public import Mathlib.RepresentationTheory.Invariants
public import Mathlib.RepresentationTheory.Irreducible
public import Mathlib.RepresentationTheory.Maschke
public import Mathlib.RepresentationTheory.Semisimple
public import Mathlib.RepresentationTheory.Submodule
public import Mathlib.RingTheory.Coprime.Lemmas
public import Mathlib.RingTheory.DedekindDomain.Basic
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.IntegralClosure.Algebra.Basic
public import Mathlib.RingTheory.IntegralClosure.IsIntegral.Defs
public import Mathlib.RingTheory.IntegralClosure.IsIntegralClosure.Basic
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.Polynomial.Cyclotomic.Roots
public import Mathlib.RingTheory.Polynomial.Resultant.Basic
public import Mathlib.RingTheory.Radical.NatInt
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.RingTheory.WittVector.IsPoly
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.ENatToNat
public import Mathlib.Tactic.Echelon.Zsqrtd
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Inclusion.Extension.Core.Core
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Hypotheses
public import Mathlib.Tactic.Inclusion.Extension.IntervalDyadicReal.Rational
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init
public import Mathlib.Topology.Sheaves.Presheaf
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson

universe u

variable {G : Type u} [Group G]

theorem factorization_natCard_eq_of_coe_eq_mul [Finite G] {p : ℕ} {T D J : Subgroup G}
    (hT : (T : Set G) = (D : Set G) * (J : Set G)) (hpD : ¬ p ∣ Nat.card ↥D) :
    (Nat.card ↥T).factorization p = (Nat.card ↥J).factorization p := by
  have key := natCard_mul_mul_natCard_inf D J
  rw [← hT] at key
  have hTcard : Nat.card ↑(T : Set G) = Nat.card ↥T := rfl
  rw [hTcard] at key
  have hpinf : ¬ p ∣ Nat.card ↥(D ⊓ J) := fun h =>
    hpD (h.trans (Subgroup.card_dvd_of_le inf_le_left))
  have hz1 : (Nat.card ↥(D ⊓ J)).factorization p = 0 :=
    Nat.factorization_eq_zero_of_not_dvd hpinf
  have hz2 : (Nat.card ↥D).factorization p = 0 := Nat.factorization_eq_zero_of_not_dvd hpD
  have h1 : (Nat.card ↥T * Nat.card ↥(D ⊓ J)).factorization p
      = (Nat.card ↥D * Nat.card ↥J).factorization p := by rw [key]
  rw [Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne',
    Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne', Finsupp.add_apply,
    Finsupp.add_apply, hz1, hz2, add_zero, zero_add] at h1
  exact h1

theorem elementaryAbelianPRank_le_of_factorization_eq [Finite G] {p : ℕ} (hp : p.Prime)
    {T J : Subgroup G} (hJT : J ≤ T)
    (hfac : (Nat.card ↥T).factorization p = (Nat.card ↥J).factorization p)
    {n : ℕ} (hrank : elementaryAbelianPRank p ↥J ≤ n) :
    elementaryAbelianPRank p ↥T ≤ n := by
  have := Fact.mk hp
  obtain ⟨P0⟩ := (Sylow.nonempty : Nonempty (Sylow p ↥J))
  have hPJ : (P0 : Subgroup ↥J).map J.subtype ≤ J := Subgroup.map_subtype_le _
  have hPcard : Nat.card ↥((P0 : Subgroup ↥J).map J.subtype)
      = p ^ (Nat.card ↥J).factorization p := by
    rw [Subgroup.card_subtype]; exact P0.card_eq_multiplicity
  have hsyl : _root_.CFSG.FeitThompson.IsSylowIn p T ((P0 : Subgroup ↥J).map J.subtype) :=
    (_root_.CFSG.FeitThompson.isSylowIn_iff_natCard hp (hPJ.trans hJT)).2 (by rw [hPcard, hfac])
  calc elementaryAbelianPRank p ↥T
      = elementaryAbelianPRank p ↥((P0 : Subgroup ↥J).map J.subtype) :=
        (elementaryAbelianPRank_eq_of_isSylowSubgroupOf hp hsyl).symm
    _ ≤ elementaryAbelianPRank p ↥J := elementaryAbelianPRank_le_of_le hp.one_lt hPJ
    _ ≤ n := hrank

theorem exists_conj_le_sigmaCore [Finite G] {M : Subgroup G} {q : ℕ} (hq : q.Prime)
    (hHall : IsHallPiSubgroup (sigmaPrimes M) (sigmaCore M)) (hqM : q ∈ sigmaPrimes M)
    {Y : Subgroup G} (hYq : IsPGroup q ↥Y) :
    ∃ g : G, Y ≤ sigmaCore (MulAut.conj g • M) := by
  have := Fact.mk hq
  obtain ⟨Q0⟩ := (Sylow.nonempty : Nonempty (Sylow q ↥(sigmaCore M)))
  have hQS : (Q0 : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype ≤ sigmaCore M :=
    Subgroup.map_subtype_le _
  have hQcard : Nat.card ↥((Q0 : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype)
      = q ^ (Nat.card ↥(sigmaCore M)).factorization q := by
    rw [Subgroup.card_subtype]; exact Q0.card_eq_multiplicity
  have hidx : ¬ q ∣ (sigmaCore M).index := fun hd =>
    hHall.notMem_of_mem_primeFactors_index q
      (Nat.mem_primeFactors.2 ⟨hq, hd, Subgroup.index_ne_zero_of_finite⟩) hqM
  have hfac : (Nat.card ↥(sigmaCore M)).factorization q = (Nat.card G).factorization q := by
    have hmul : Nat.card ↥(sigmaCore M) * (sigmaCore M).index = Nat.card G :=
      Subgroup.card_mul_index _
    rw [← hmul, Nat.factorization_mul Nat.card_pos.ne' Subgroup.index_ne_zero_of_finite,
      Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hidx, add_zero]
  obtain ⟨g, hg⟩ := exists_le_conj_smul_of_isPGroup (hQcard.trans (by rw [hfac])) hYq
  refine ⟨g, hg.trans ?_⟩
  rw [sigmaCore_conj_smul]
  exact Subgroup.pointwise_smul_le_pointwise_smul_iff.2 hQS

theorem elementaryAbelianPRank_inf_normalizer_le_one_of_le_sigmaCore [Finite G]
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_beta_prime_centralizing_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_plane_maximal_overgroups.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : IsOddOrderMinimalSimple G) {M L E Y : Subgroup G} (hM : IsCoatom M) (hL : IsCoatom L)
    (hML : M ≠ L) (hE : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E)
    {p : ℕ} (hp : p.Prime) (hpE : p ∣ Nat.card ↥E) (hpβ : p ∉ betaPrimes G)
    {q : ℕ} (hq : q.Prime) (hqM : q ∈ sigmaPrimes M)
    (hYL : Y ≤ L) (hY : Y ≠ ⊥) (hYq : IsPGroup q ↥Y) (hYS : Y ≤ sigmaCore M) :
    elementaryAbelianPRank p ↥(L ⊓ normalizer (Y : Set G)) ≤ 1 := by
  let _ : Fintype G := Fintype.ofFinite G
  have := hG.isSimpleGroup
  have hYM : Y ≤ M := hYS.trans (sigmaCore_le M)
  by_cases hNM : normalizer (Y : Set G) ≤ M
  ·
    have hne : sigmaCore M ⊓ L ≠ ⊥ := fun h => hY (le_bot_iff.1 (h ▸ le_inf hYS hYL))
    have hrank : elementaryAbelianPRank p ↥(M ⊓ L) ≤ 1 :=
      FBG_sigma_intersection_outside_prime_rank_one h₁ h₆ h₇ h₈ G hG M L hM hL hML E hE p hp hpE hne
    exact le_trans (elementaryAbelianPRank_le_of_le hp.one_lt
      (le_inf (le_trans inf_le_right hNM) inf_le_left)) hrank
  ·
    have hNtop : normalizer (Y : Set G) ≠ ⊤ :=
      (normalizer_lt_top_of_isPGroup hG.not_isMulCommutative hq hY hYq).ne
    obtain ⟨T, hT, hNT⟩ := exists_isCoatom_ge_of_ne_top hNtop
    have hMT : M ≠ T := fun h => hNM (h ▸ hNT)
    have hYT : Y ≤ T := Subgroup.le_normalizer.trans hNT
    have hneT : sigmaCore M ⊓ T ≠ ⊥ := fun h => hY (le_bot_iff.1 (h ▸ le_inf hYS hYT))
    have hrankJ : elementaryAbelianPRank p ↥(M ⊓ T) ≤ 1 :=
      FBG_sigma_intersection_outside_prime_rank_one h₁ h₆ h₇ h₈ G hG M T hM hT hMT E hE p hp hpE
        hneT
    have hfac : ∃ D : Subgroup G, ¬ p ∣ Nat.card ↥D ∧
        (T : Set G) = (D : Set G) * ((M ⊓ T : Subgroup G) : Set G) := by
      by_cases hqT : q ∈ sigmaPrimes T
      · obtain ⟨-, hpD, hprod⟩ := FBG_sigma_prime_normalizer_common_sigma_prime_factor h₁ h₇ h₈ G
          hG M T hM hT hMT q hq hqM Y hYM hY hYq hNT E hE p hp hpE hpβ hqT
          (pComplCoreIn p (⁅T, T⁆ : Subgroup G)) rfl
        exact ⟨_, hpD, hprod⟩
      · obtain ⟨-, hpD, hsdT⟩ := FBG_sigma_prime_normalizer_outside_narrow_prime_factor h₁ h₂ h₃ h₄
          h₅ h₆ h₇ G hG M T hM hT hMT q hq hqM Y hYM hY hYq hNT E hE p hp hpE hpβ hqT
        refine ⟨sigmaCore T, hpD, ?_⟩
        have hcoe := Subgroup.coe_mul_of_right_le_normalizer_left (sigmaCore T) (M ⊓ T)
          (le_trans inf_le_right hsdT.le_normalizer)
        rwa [hsdT.sup_eq] at hcoe
    obtain ⟨D, hpD, hprod⟩ := hfac
    have hrankT : elementaryAbelianPRank p ↥T ≤ 1 :=
      elementaryAbelianPRank_le_of_factorization_eq hp inf_le_right
        (factorization_natCard_eq_of_coe_eq_mul hprod hpD) hrankJ
    exact le_trans (elementaryAbelianPRank_le_of_le hp.one_lt
      (le_trans inf_le_right hNT)) hrankT

theorem elementaryAbelianPRank_inf_normalizer_le_one [Finite G]
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_beta_prime_centralizing_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_plane_maximal_overgroups.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u})
    (hG : IsOddOrderMinimalSimple G) {M L E Y : Subgroup G} (hM : IsCoatom M) (hL : IsCoatom L)
    (hnc : ∀ g : G, L ≠ conjSubgroup M g)
    (hE : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E)
    {p : ℕ} (hp : p.Prime) (hpE : p ∣ Nat.card ↥E) (hpβ : p ∉ betaPrimes G)
    {q : ℕ} (hq : q.Prime) (hqM : q ∈ sigmaPrimes M)
    (hYL : Y ≤ L) (hY : Y ≠ ⊥) (hYq : IsPGroup q ↥Y) :
    elementaryAbelianPRank p ↥(L ⊓ normalizer (Y : Set G)) ≤ 1 := by
  let _ : Fintype G := Fintype.ofFinite G
  obtain ⟨-, hHall, -⟩ := h₁ G hG M hM
  obtain ⟨g, hYS⟩ := exists_conj_le_sigmaCore hq hHall hqM hYq
  refine elementaryAbelianPRank_inf_normalizer_le_one_of_le_sigmaCore h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ hG
    (E := MulAut.conj g • E) (isCoatom_conj_smul hM g) hL ?_ ?_ hp ?_ hpβ hq ?_ hYL hY hYq hYS
  ·
    exact fun h => hnc g⁻¹ (by rw [← h, conjSubgroup_eq, inv_inv, coe_conj_smul_eq_map])
  · rw [sigmaCore_conj_smul]
    exact isInternalSemidirectProduct_conj_smul hE g
  · rwa [natCard_conj_smul]
  · rwa [sigmaPrimes_conj_smul]

theorem FBG_sigma_prime_normalizer_narrow_rank_bound
    (h₁ : _root_.CFSG.FeitThompson.Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₃ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₄ : _root_.CFSG.FeitThompson.Statements.FNI_outside_sigma_plane_sylow.{u})
    (h₅ : _root_.CFSG.FeitThompson.Statements.FTS_beta_prime_centralizing_sylow.{u})
    (h₆ : _root_.CFSG.FeitThompson.Statements.FTS_outside_sigma_plane_structure.{u})
    (h₇ : _root_.CFSG.FeitThompson.Statements.FTS_plane_maximal_overgroups.{u})
    (h₈ : _root_.CFSG.FeitThompson.Statements.FTS_proper_subgroup_p_length_one.{u}) :
    _root_.CFSG.FeitThompson.Statements.FBG_sigma_prime_normalizer_narrow_rank_bound.{u} := by
  intro G _ _ hG M L hM hL hnc E hE p hp hpE hpβ q hq hqM Y hYL hY hYq
  have _ : Finite G := Finite.of_fintype G
  exact elementaryAbelianPRank_inf_normalizer_le_one h₁ h₂ h₃ h₄ h₅ h₆ h₇ h₈ hG hM hL hnc hE hp
    hpE hpβ hq hqM hYL hY hYq

end

end CFSG.FeitThompson.Proofs
