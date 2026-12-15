/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaPrimeNormalizerEmbeddingSylows.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.AlphaPrimesOfAFiniteGroup
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AlphaPrimesInSigmaPrimes
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingOverlapPrimeCoreNoncyclic
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NoncyclicSigmaNormalizer
import CFSG.FeitThompson.Local.OddNoncyclicNormalPlane
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaNormalizerNonconjugateMaximal
import CFSG.FeitThompson.OddOrder.PGroupNormalizerCondition
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.OddOrder.SigmaPrimesWellDefined
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.Group.Finset.Indicator
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
public import Mathlib.Algebra.DirectSum.Module
public import Mathlib.Algebra.EuclideanDomain.Int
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
public import Mathlib.Algebra.Order.BigOperators.Expect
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
public import Mathlib.Analysis.SpecialFunctions.Bernstein
public import Mathlib.Analysis.SpecialFunctions.Gamma.Basic
public import Mathlib.Analysis.SpecialFunctions.Trigonometric.DerivHyp
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Enumerative.DyckWord
public import Mathlib.Combinatorics.SimpleGraph.Triangle.Removal
public import Mathlib.Data.Fintype.EquivFin
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.NNRat.Floor
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Choose.Multinomial
public import Mathlib.Data.Nat.Factorization.Basic
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Card
public import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
public import Mathlib.LinearAlgebra.Matrix.Module
public import Mathlib.LinearAlgebra.Matrix.NonsingularInverse
public import Mathlib.LinearAlgebra.Matrix.Permutation
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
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
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson

universe u

variable {G : Type u} [Group G] [Finite G] {q : ℕ}

theorem eq_of_isSylowSubgroupOf_of_isPGroup (hq : q.Prime) {S K N : Subgroup G}
    (hS : IsSylowSubgroupOf q S N) (hSK : S ≤ K) (hKN : K ≤ N) (hK : IsPGroup q ↥K) : K = S := by
  have := Fact.mk hq
  obtain ⟨n, hn⟩ := hK.exists_card_eq
  have hle : n ≤ (Nat.card ↥N).factorization q :=
    (hq.pow_dvd_iff_le_factorization Nat.card_pos.ne').1 (hn ▸ Subgroup.card_dvd_of_le hKN)
  have hcard : Nat.card ↥K ≤ Nat.card ↥S := by
    rw [hn, hS.2]; exact Nat.pow_le_pow_right hq.pos hle
  exact (Subgroup.eq_of_le_of_card_ge hSK hcard).symm

theorem eq_of_inf_normalizer_le (hq : q.Prime) {S Q : Subgroup G} (hSQ : S ≤ Q)
    (hQ : IsPGroup q ↥Q) (h : Q ⊓ normalizer (S : Set G) ≤ S) : Q = S := by
  have := Fact.mk hq
  by_contra hne
  have hlt : S.subgroupOf Q < ⊤ :=
    lt_top_iff_ne_top.2 fun htop => hne (le_antisymm (Subgroup.subgroupOf_eq_top.1 htop) hSQ)
  obtain ⟨n, hn⟩ := hQ.exists_card_eq
  have hgrow := lt_normalizer_of_natCard_eq_pow hq hn hlt
  rw [← Subgroup.subgroupOf_normalizer_eq hSQ] at hgrow
  refine absurd hgrow (not_lt_of_ge fun x hx => ?_)
  exact Subgroup.mem_subgroupOf.2 (h ⟨x.2, Subgroup.mem_subgroupOf.1 hx⟩)

theorem exists_isSylowSubgroupOf_ge (hq : q.Prime) {X K : Subgroup G} (hKX : K ≤ X)
    (hK : IsPGroup q ↥K) : ∃ P : Subgroup G, K ≤ P ∧ IsSylowSubgroupOf q P X := by
  have := Fact.mk hq
  obtain ⟨S, hS⟩ := (hK.comap_of_injective X.subtype X.subtype_injective).exists_le_sylow
  refine ⟨(S : Subgroup ↥X).map X.subtype, ?_, Subgroup.map_subtype_le _, ?_⟩
  · rw [← Subgroup.map_subgroupOf_eq_of_le hKX]
    exact Subgroup.map_mono hS
  · rw [Subgroup.card_subtype]; exact S.card_eq_multiplicity

theorem dvd_natCard_of_isPGroup_of_ne_bot (hq : q.Prime) {Y K : Subgroup G} (hYq : IsPGroup q ↥Y)
    (hY : Y ≠ ⊥) (hYK : Y ≤ K) : q ∣ Nat.card ↥K := by
  have := Fact.mk hq
  obtain ⟨n, hn⟩ := hYq.exists_card_eq
  have hn0 : n ≠ 0 := by
    rintro rfl
    exact hY (Subgroup.card_eq_one.1 (by simpa using hn))
  exact (dvd_pow_self q hn0).trans (hn ▸ Subgroup.card_dvd_of_le hYK)

theorem normalizer_le_of_isSylowSubgroupOf_inf
    (h₁ : Statements.FTS_plane_maximal_overgroups.{u}) (hG : IsOddOrderMinimalSimple G)
    {M T : Subgroup G} (hM : IsCoatom M) (hq : q.Prime) (hqσ : q ∈ sigmaPrimes M)
    {Y S : Subgroup G} (hYS : Y ≤ S) (hYT : normalizer (Y : Set G) ≤ T)
    (hS : IsSylowSubgroupOf q S (M ⊓ T)) : normalizer (S : Set G) ≤ M := by
  have hSM : S ≤ M := hS.1.trans inf_le_left
  have hSq : IsPGroup q ↥S := IsPGroup.of_card hS.2
  by_cases hcyc : IsCyclic ↥S
  ·
    have hNT : normalizer (S : Set G) ≤ T :=
      (le_normalizer_of_le_of_isCyclic hYS le_rfl).trans hYT
    obtain ⟨Q, hSQ, hQ⟩ := exists_isSylowSubgroupOf_ge hq hSM hSq
    have hQq : IsPGroup q ↥Q := IsPGroup.of_card hQ.2
    have hinf : Q ⊓ normalizer (S : Set G) = S :=
      eq_of_isSylowSubgroupOf_of_isPGroup hq hS (le_inf hSQ Subgroup.le_normalizer)
        (le_inf (inf_le_left.trans hQ.1) (inf_le_right.trans hNT)) (hQq.to_le inf_le_left)
    have hQS : Q = S := eq_of_inf_normalizer_le hq hSQ hQq hinf.le
    obtain ⟨-, P, hPM, hPcard, hPN⟩ := (mem_sigmaPrimes_iff_exists_subgroup hq).1 hqσ
    exact normalizer_le_of_normalizer_le_of_card_eq hq hPM hPcard hSM (hQS ▸ hQ.2) hPN
  ·
    exact FTS_noncyclic_sigma_normalizer h₁ G
      ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
      M S q hM hqσ hSM hSq hcyc

theorem isSylowSubgroupOf_of_normalizer_le (hq : q.Prime) {M T S : Subgroup G}
    (hS : IsSylowSubgroupOf q S (M ⊓ T)) (hNM : normalizer (S : Set G) ≤ M) :
    IsSylowSubgroupOf q S T := by
  have hSq : IsPGroup q ↥S := IsPGroup.of_card hS.2
  obtain ⟨R, hSR, hR⟩ := exists_isSylowSubgroupOf_ge hq (hS.1.trans inf_le_right) hSq
  have hRq : IsPGroup q ↥R := IsPGroup.of_card hR.2
  have hinf : R ⊓ normalizer (S : Set G) = S :=
    eq_of_isSylowSubgroupOf_of_isPGroup hq hS (le_inf hSR Subgroup.le_normalizer)
      (le_inf (inf_le_right.trans hNM) (inf_le_left.trans hR.1)) (hRq.to_le inf_le_left)
  have hRS : R = S := eq_of_inf_normalizer_le hq hSR hRq hinf.le
  exact ⟨hRS ▸ hR.1, hRS ▸ hR.2⟩

theorem FBG_sigma_prime_normalizer_embedding_sylows
    (h₁ : Statements.FTS_plane_maximal_overgroups.{u}) :
    Statements.FBG_sigma_prime_normalizer_embedding_sylows.{u} := by
  intro G _ _ hG M T hM hT hMT q hq hqσ Y hYM hY hYq hYT
  have := hG.isSimpleGroup
  have hqodd : Odd q := by
    refine hq.odd_of_ne_two fun h => ?_
    have h2 : (2 : ℕ) ∣ Nat.card G :=
      h ▸ (dvd_natCard_of_mem_sigmaPrimes hqσ).trans (Subgroup.card_subgroup_dvd_card M)
    exact (Nat.not_even_iff_odd.2 hG.odd_natCard) (even_iff_two_dvd.2 h2)
  have hYTle : Y ≤ T := Subgroup.le_normalizer.trans hYT
  refine ⟨?_, ?_, ?_⟩
  ·
    intro g hg
    refine not_exists_conj_smul_eq_of_normalizer_le hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hM hT hMT hqσ (bot_lt_iff_ne_bot.2 hY) hYM hYq hYT ⟨g⁻¹, ?_⟩
    rw [hg, conj_smul_eq_map_conj]
    rfl
  · intro S hS hYS
    have hNM := normalizer_le_of_isSylowSubgroupOf_inf h₁ hG hM hq hqσ hYS hYT hS
    exact ⟨hNM, isSylowSubgroupOf_of_normalizer_le hq hS hNM⟩
  · by_cases hqT : q ∈ sigmaPrimes T
    · exact Or.inl hqT
    refine Or.inr (mem_tauTwoPrimes_iff.2 ⟨hq, hqT, ?_⟩)
    obtain ⟨S, hYS, hS⟩ := exists_isSylowSubgroupOf_ge hq (le_inf hYM hYTle) hYq
    have hNM := normalizer_le_of_isSylowSubgroupOf_inf h₁ hG hM hq hqσ hYS hYT hS
    have hST := isSylowSubgroupOf_of_normalizer_le hq hS hNM
    have hSq : IsPGroup q ↥S := IsPGroup.of_card hS.2
    have hnc : ¬ IsCyclic ↥S := by
      intro hcyc
      refine hqT ((mem_sigmaPrimes_iff_exists_subgroup hq).2
        ⟨dvd_natCard_of_isPGroup_of_ne_bot hq hYq hY hYTle, S, hST.1, hST.2, ?_⟩)
      exact (le_normalizer_of_le_of_isCyclic hYS le_rfl).trans hYT
    have h2 : 2 ≤ elementaryAbelianPRank q ↥T :=
      le_trans (two_le_elementaryAbelianPRank_of_not_isCyclic hq hqodd hSq hnc)
        (elementaryAbelianPRank_le_of_le hq.one_lt hST.1)
    have hle2 : elementaryAbelianPRank q ↥T ≤ 2 := by
      by_contra hcon
      exact hqT (alphaPrimes_subset_sigmaPrimes hG.not_isMulCommutative hG.odd_natCard
        hG.isSolvable_of_ne_top hT (mem_alphaPrimes.2 ⟨hq, by omega⟩))
    omega

end

end CFSG.FeitThompson.Proofs
