/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SupportedPlaneSylowNormalizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ConventionForPLengthAtMostOne
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.LocalComplementaryPrimeConstraint
public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.MaximalANormalizedQSubgroups
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.PowerOperationOnClassFunctions
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NilpotentNormalizerCondition
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
import CFSG.FeitThompson.Local.CentralPlaneConstrainedTransitivity
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
import CFSG.FeitThompson.Local.ConstrainedCentralizerCoreCoverage
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
import CFSG.FeitThompson.Local.FiniteNilpotentSubnormal
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.MaximalElementaryAbelianConstrained
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.Local.SmallRankLineInMaximalPlane
import CFSG.FeitThompson.Local.SubnormalConstrainedTransitivity
import CFSG.FeitThompson.Local.SubnormalNormalizerFactorization
import CFSG.FeitThompson.Local.ThompsonTransitivityRankThreeScn
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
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
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TypeIIIIVExclusionStatements
public import Mathlib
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
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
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
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson

universe u

variable {G : Type*} [Group G] [Finite G] {p q : ℕ}

omit [Finite G] in
theorem subgroupPrimeSupport_eq_singleton {A : Subgroup G} (hp : p.Prime)
    (hAcard : Nat.card A = p ^ 2) : subgroupPrimeSupport A = {p} := by
  rw [subgroupPrimeSupport_def, hAcard, Nat.primeFactors_prime_pow two_ne_zero hp]
  simp

omit [Finite G] in
theorem subgroupPrimeSupportCompl_eq_of_card {A : Subgroup G} (hp : p.Prime)
    (hAcard : Nat.card A = p ^ 2) :
    subgroupPrimeSupportCompl A = {r : ℕ | r.Prime ∧ r ≠ p} := by
  ext r
  simp [mem_subgroupPrimeSupportCompl_iff, subgroupPrimeSupport_eq_singleton hp hAcard]

theorem hasPLengthLeOne_of_not_dvd_index_comap (hp : p.Prime) {H : Subgroup G}
    (h : ¬ p ∣ (Subgroup.comap (QuotientGroup.mk' (pComplCore p ↥H))
        (pCore p (↥H ⧸ pComplCore p ↥H))).index) :
    HasPLengthLeOne p ↥H := by
  have := Fact.mk hp
  rw [hasPLengthLeOne_iff_not_dvd_index]
  rwa [Subgroup.index_comap_of_surjective _ (QuotientGroup.mk'_surjective _)] at h

theorem isConstrained_of_maximal_plane (hodd : Odd (Nat.card G)) (hp : p.Prime) {A : Subgroup G}
    (hA : Maximal (IsElementaryAbelianSubgroup p) A) (hAcard : Nat.card A = p ^ 2)
    (hA0 : A ≠ ⊥) (hsolv : ∀ H : Subgroup G, H ≠ ⊤ → Group.IsSolvable H)
    (hlen : ∀ H : Subgroup G, H ≠ ⊤ → HasPLengthLeOne p ↥H) :
    IsConstrained A := by
  have hpA : p ∈ subgroupPrimeSupport A := by
    rw [subgroupPrimeSupport_eq_singleton hp hAcard]; rfl
  refine isConstrained_iff.2 fun H hH hAH Y hYH hY hAY => ?_
  have hcop : p.Coprime (Nat.card Y) :=
    (Nat.Prime.coprime_iff_not_dvd hp).2 fun hdvd =>
      (mem_subgroupPrimeSupportCompl_iff.1 (isPiSubgroup_iff.1 hY p
        (Nat.mem_primeFactors.2 ⟨hp, hdvd, Nat.card_pos.ne'⟩))).2 hpA
  have h := le_map_pComplCore_of_maximal_of_le_normalizer hodd hp hA0 hA (hsolv H hH.ne)
    (hlen H hH.ne) hAH hYH hcop hAY
  rwa [pComplCore_eq_piCore, ← subgroupPrimeSupportCompl_eq_of_card (A := A) hp hAcard] at h

omit [Finite G] in
theorem mem_maximalNormalizedPSubgroups_smul {N Q : Subgroup G} (σ : MulAut G)
    (hQ : Q ∈ maximalNormalizedPSubgroups N q) :
    (σ • Q : Subgroup G) ∈ maximalNormalizedPSubgroups (σ • N : Subgroup G) q := by
  have key : ∀ (τ : MulAut G) (R : Subgroup G),
      normalizer ((τ • R : Subgroup G) : Set G) = τ • normalizer (R : Set G) := by
    intro τ R
    rw [show (τ • R) = R.map τ.toMonoidHom from rfl,
      show (τ • normalizer (R : Set G)) = (normalizer (R : Set G)).map τ.toMonoidHom from rfl,
      Subgroup.map_equiv_normalizer_eq]
  have hstep : ∀ (τ : MulAut G) (M R : Subgroup G), IsPGroup q R → M ≤ normalizer (R : Set G) →
      IsPGroup q (τ • R : Subgroup G) ∧
        (τ • M : Subgroup G) ≤ normalizer ((τ • R : Subgroup G) : Set G) := by
    intro τ M R hR hMR
    refine ⟨hR.of_equiv (Subgroup.equivSMul τ R), ?_⟩
    rw [key τ R]
    exact Subgroup.pointwise_smul_le_pointwise_smul_iff.2 hMR
  obtain ⟨h1, h2⟩ := hstep σ N Q (isPGroup_of_mem hQ) (le_normalizer_of_mem hQ)
  refine mem_maximalNormalizedPSubgroups_of_forall h1 h2 fun R hR hNR hQR => ?_
  obtain ⟨h3, h4⟩ := hstep σ⁻¹ (σ • N : Subgroup G) R hR hNR
  rw [inv_smul_smul] at h4
  have hQR' : Q ≤ (σ⁻¹ • R : Subgroup G) := by
    have := Subgroup.pointwise_smul_le_pointwise_smul_iff (a := σ⁻¹).2 hQR
    rwa [inv_smul_smul] at this
  have := eq_of_mem_of_le hQ h3 h4 hQR'
  rw [← this, smul_inv_smul]

theorem FTS_supported_plane_sylow_normalizer
    (h₁ : Statements.FPL_global_sylow_normalizer_derived.{u})
    (h₂ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FTS_supported_plane_sylow_normalizer.{u} := by
  intro G _ _ hG p q hp hq hpq A hA Q _hQp _hAQ hQmem hqC
  have hsimple := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  have hsolv := hG.isSolvable_of_ne_top
  have hodd := hG.odd_natCard
  obtain ⟨hAmax, hAcard⟩ := hA
  have hpf : Fact p.Prime := ⟨hp⟩
  have hA0 : A ≠ ⊥ := fun h => by
    rw [h, Subgroup.card_bot] at hAcard
    exact absurd hAcard (by simpa using (Nat.one_lt_pow two_ne_zero hp.one_lt).ne)
  have hAp : IsPGroup p A := hAmax.prop.isPGroup
  have hAtop : A < ⊤ := lt_top_of_isPGroup hna hp hA0 hAp
  have hπA : subgroupPrimeSupport A = {p} := subgroupPrimeSupport_eq_singleton hp hAcard
  have hqπ : q ∉ subgroupPrimeSupport A := by rw [hπA]; exact fun h => hpq h.symm
  have hlen : ∀ H : Subgroup G, H ≠ ⊤ → HasPLengthLeOne p ↥H := fun H hH =>
    hasPLengthLeOne_of_not_dvd_index_comap hp (h₂ G ⟨hsimple, hna, hodd, hsolv⟩ p hp H hH)
  have hcon : IsConstrained A := isConstrained_of_maximal_plane hodd hp hAmax hAcard hA0 hsolv hlen
  have hconj := exists_mem_constrainedCentralizerCore_conj_inv_smul_eq_of_natCard_eq_sq
    hna hsolv (bot_lt_iff_ne_bot.2 hA0) hAtop hcon hq hqπ hqC hp (le_refl A)
    (Subgroup.le_centralizer A (h := hAmax.prop.isMulCommutative)) hAcard hAmax.prop.pow_eq_one
  obtain ⟨S, hAS⟩ := hAp.exists_le_sylow
  have hSp : IsPGroup p (S : Subgroup G) := S.isPGroup
  have hS0 : (S : Subgroup G) ≠ ⊥ := fun h => hA0 (le_bot_iff.1 (h ▸ hAS))
  have hStop : (S : Subgroup G) < ⊤ := lt_top_of_isPGroup hna hp hS0 hSp
  have hSπ : IsPiSubgroup (subgroupPrimeSupport A) (S : Subgroup G) := by
    rw [hπA]; exact (isPiSubgroup_singleton_iff hp _).2 hSp
  have hsnS : (A.subgroupOf (S : Subgroup G)).IsSubnormal :=
    have : Group.IsNilpotent (S : Subgroup G) := hSp.isNilpotent
    isSubnormal_of_finite_of_isNilpotent _
  have hsubset := (isConstrainedTransitive_of_isSubnormal hodd hsimple hna hsolv
    (bot_lt_iff_ne_bot.2 hA0) hAtop hcon hq hqπ hAS hStop hSπ hsnS hconj).1
  obtain ⟨Q₀, hQ₀⟩ := maximalNormalizedPSubgroups_nonempty (S : Subgroup G) q
  obtain ⟨c, hcK, hceq⟩ := hconj Q₀ (hsubset hQ₀) Q hQmem
  have hcC : c ∈ centralizer (A : Set G) := constrainedCentralizerCore_le_centralizer A hcK
  have hcA : (MulAut.conj c⁻¹ • A : Subgroup G) = A :=
    Subgroup.mem_normalizer_iff_map_conj_eq.1 (centralizer_le_normalizer _ (inv_mem hcC))
  set P : Subgroup G := MulAut.conj c⁻¹ • (S : Subgroup G) with hPdef
  have hAP : A ≤ P := by
    rw [hPdef, ← hcA]; exact Subgroup.pointwise_smul_le_pointwise_smul_iff.2 hAS
  have hQP : Q ∈ maximalNormalizedPSubgroups P q := by
    rw [hPdef, ← hceq]
    exact mem_maximalNormalizedPSubgroups_smul _ hQ₀
  have hPcoe : ((c⁻¹ • S : Sylow p G) : Subgroup G) = P := Sylow.coe_subgroup_smul
  have hPp : IsPGroup p P := hPcoe ▸ (c⁻¹ • S : Sylow p G).isPGroup
  have hP0 : P ≠ ⊥ := fun h => hA0 (le_bot_iff.1 (h ▸ hAP))
  have hPtop : P < ⊤ := lt_top_of_isPGroup hna hp hP0 hPp
  have hPπ : IsPiSubgroup (subgroupPrimeSupport A) P := by
    rw [hπA]; exact (isPiSubgroup_singleton_iff hp _).2 hPp
  have hsnP : (A.subgroupOf P).IsSubnormal :=
    have : Group.IsNilpotent P := hPp.isNilpotent
    isSubnormal_of_finite_of_isNilpotent _
  obtain ⟨hfact, -, hcomm⟩ := normalizer_factorization_and_inf_commutator_le hodd hsimple hna
    hsolv (bot_lt_iff_ne_bot.2 hA0) hAtop hcon hq hqπ hAP hPtop hPπ hsnP hconj hQP
  have hPN : P ≤ ⁅normalizer (P : Set G), normalizer (P : Set G)⁆ := by
    have : Fintype G := Fintype.ofFinite G
    refine h₁ G ⟨hodd, hsimple, hna, hsolv⟩ p hp P hP0 ⟨le_top, ?_⟩
    rw [Subgroup.card_top, ← hPcoe]
    exact (c⁻¹ • S : Sylow p G).card_eq_multiplicity
  refine ⟨c⁻¹ • S, hPcoe ▸ hAP, ?_, ?_⟩
  · rw [hPcoe, show CFSG.FeitThompson.Prep09.pComplCoreIn p (centralizer (P : Set G))
      = CFSG.FeitThompson.pComplCoreIn p (centralizer (P : Set G)) from
      (CFSG.FeitThompson.pComplCoreIn_eq p _).symm,
      ← constrainedCentralizerCore_eq_pComplCoreIn_centralizer hp hPp hP0]
    exact hfact
  · rw [hPcoe]
    exact le_trans (le_inf le_rfl hPN) hcomm

end

end CFSG.FeitThompson.Proofs
