/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/TauTwoFactorContainsPlaneRegularActions.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ElementaryAbelianPRank
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.TauTwoPrimes
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
import CFSG.FeitThompson.Local.RankOnePlaneCentralizerRegular
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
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
public import CFSG.FeitThompson.Statements.NonabelianAmbientPlaneStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import Mathlib.Algebra.Algebra.Operations
public import Mathlib.Algebra.Algebra.Subalgebra.Basic
public import Mathlib.Algebra.BigOperators.Fin
public import Mathlib.Algebra.BigOperators.Finprod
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
public import Mathlib.RingTheory.WittVector.IsPoly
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
public import Mathlib.Tactic.Polynomial.Basic
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.ReduceModChar
public import Mathlib.Tactic.Ring.RingNF
public import Mathlib.Topology.Sheaves.Init

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson

universe u

variable {G : Type*} [Group G] [Finite G]

theorem exists_prime_orderOf_mem_zpowers {x : G} (hx : x ≠ 1) :
    ∃ (q : ℕ) (y : G), q.Prime ∧ y ∈ zpowers x ∧ orderOf y = q := by
  have h0 : orderOf x ≠ 0 := (orderOf_pos x).ne'
  have h1 : orderOf x ≠ 1 := fun h => hx (orderOf_eq_one_iff.1 h)
  obtain ⟨q, hq, hqdvd⟩ := Nat.exists_prime_and_dvd h1
  have hn0 : orderOf x / q ≠ 0 :=
    Nat.div_ne_zero_iff.2 ⟨hq.ne_zero, Nat.le_of_dvd (Nat.pos_of_ne_zero h0) hqdvd⟩
  refine ⟨q, x ^ (orderOf x / q), hq, pow_mem (mem_zpowers x) _, ?_⟩
  rw [orderOf_pow_of_dvd hn0 (Nat.div_dvd_of_dvd hqdvd), Nat.div_div_self hqdvd h0]

theorem mem_of_isHallPiSubgroup_subgroupOf {π : Set ℕ} {E K : Subgroup G} (hKE : K ≤ E)
    (hK : IsHallPiSubgroup π (K.subgroupOf E)) {y : G} (hy : y ∈ K) {q : ℕ} (hq : q.Prime)
    (hyq : orderOf y = q) : q ∈ π := by
  refine isPiSubgroup_iff.1 hK.isPiSubgroup q (Nat.mem_primeFactors.2 ⟨hq, ?_, Nat.card_pos.ne'⟩)
  rw [Nat.card_congr (subgroupOfEquivOfLe hKE).toEquiv, ← hyq]
  exact K.orderOf_dvd_natCard hy

theorem mem_of_dvd_natCard_of_isHallPiSubgroup_subgroupOf {π : Set ℕ} {E K : Subgroup G}
    (hKE : K ≤ E) (hK : IsHallPiSubgroup π (K.subgroupOf E)) {q : ℕ} (hq : q.Prime)
    (hdvd : q ∣ Nat.card K) : q ∈ π := by
  refine isPiSubgroup_iff.1 hK.isPiSubgroup q (Nat.mem_primeFactors.2 ⟨hq, ?_, Nat.card_pos.ne'⟩)
  rwa [Nat.card_congr (subgroupOfEquivOfLe hKE).toEquiv]

theorem FNI_sigma_complement_regular_factors
    (h₁ : Statements.FNI_outside_sigma_plane_complement_normalizer.{u})
    (h₂ : Statements.FNI_outside_sigma_plane_core_disjoint.{u})
    (h₃ : Statements.FNI_outside_sigma_plane_sylow.{u}) :
    Statements.FNI_sigma_complement_regular_factors.{u} := by
  intro G _ _ hG p M A E E₁ E₂ E₃ hA hE hAE hsplit
  have hnormA : E ≤ normalizer (A : Set G) := (h₁ G hG p M A E hA hE hAE).1
  have hnA : (A.subgroupOf E).Normal := (normal_subgroupOf_iff_le_normalizer hAE).2 hnormA
  have hrank : elementaryAbelianPRank p M = 2 := (h₃ G hG p M A hA).1
  have hp2 : p ∈ tauTwoPrimes M :=
    mem_tauTwoPrimes_iff.2 ⟨hA.prime, hA.notMem_sigmaPrimes, hrank⟩
  have hAcard : Nat.card (A.subgroupOf E) = p ^ 2 := by
    rw [Nat.card_congr (subgroupOfEquivOfLe hAE).toEquiv]
    exact hA.isElementaryAbelianPlane.natCard'
  have hAE₂ : A ≤ E₂ := by
    have hpi : IsPiNumber (tauTwoPrimes M) (Nat.card (A.subgroupOf E)) := by
      refine isPiNumber_iff.2 fun q hq => ?_
      rw [hAcard, Nat.primeFactors_pow _ two_ne_zero, hA.prime.primeFactors,
        Finset.mem_singleton] at hq
      exact hq ▸ hp2
    have h := (isHallSubgroup_iff_isHallPiSubgroup.2 hsplit.isHall_E₂).normal_le hpi
    have h' := Subgroup.map_subtype_le_map_subtype.2 h
    rwa [Subgroup.map_subgroupOf_eq_of_le hAE,
      Subgroup.map_subgroupOf_eq_of_le hsplit.le_E₂] at h'
  refine ⟨hAE₂, ?_⟩
  have hnE₃ : (E₃.subgroupOf E).Normal := hsplit.outer.normal_subgroupOf
  have hE₃centr : E₃ ≤ centralizer (A : Set G) := by
    have hcop : Nat.Coprime (Nat.card (A.subgroupOf E)) (Nat.card (E₃.subgroupOf E)) := by
      rw [hAcard, Nat.card_congr (subgroupOfEquivOfLe hsplit.le_E₃).toEquiv]
      refine Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd hA.prime).2 fun hdvd => ?_)
      have hp3 : p ∈ tau3Primes M := mem_of_dvd_natCard_of_isHallPiSubgroup_subgroupOf
        hsplit.le_E₃ hsplit.isHall_E₃ hA.prime hdvd
      rw [elementaryAbelianPRank_eq_one_of_mem_tau3Primes hp3] at hrank
      exact absurd hrank (by norm_num)
    have hdisj := Subgroup.disjoint_of_coprime_natCard hcop
    intro e he
    refine mem_centralizer_iff.2 fun a ha => ?_
    have hc := commute_of_normal_of_disjoint _ _ hnA hnE₃ hdisj
      ⟨a, hAE ha⟩ ⟨e, hsplit.le_E₃ he⟩ (mem_subgroupOf.2 ha) (mem_subgroupOf.2 he)
    have := congrArg (fun z : E => (z : G)) hc
    simpa using this
  intro x hx hxmem
  obtain ⟨q, y, hq, hyx, hyq⟩ := exists_prime_orderOf_mem_zpowers hx
  have key : q ∉ sigmaPrimes M ∧ elementaryAbelianPRank q M = 1 ∧
      y ∈ E ⊓ centralizer (A : Set G) := by
    rcases hxmem with hx3 | hx1
    · have hy3 : y ∈ E₃ := (zpowers_le.2 hx3) hyx
      have hqτ : q ∈ tau3Primes M :=
        mem_of_isHallPiSubgroup_subgroupOf hsplit.le_E₃ hsplit.isHall_E₃ hy3 hq hyq
      exact ⟨notMem_sigmaPrimes_of_mem_tau3Primes hqτ,
        elementaryAbelianPRank_eq_one_of_mem_tau3Primes hqτ,
        mem_inf.2 ⟨hsplit.le_E₃ hy3, hE₃centr hy3⟩⟩
    · have hy1 : y ∈ E₁ ⊓ centralizer (A : Set G) := (zpowers_le.2 hx1) hyx
      have hqτ : q ∈ tau1Primes M :=
        mem_of_isHallPiSubgroup_subgroupOf hsplit.le_E₁ hsplit.isHall_E₁
          (mem_inf.1 hy1).1 hq hyq
      exact ⟨notMem_sigmaPrimes_of_mem_tau1Primes hqτ,
        elementaryAbelianPRank_eq_one_of_mem_tau1Primes hqτ,
        mem_inf.2 ⟨hsplit.le_E₁ (mem_inf.1 hy1).1, (mem_inf.1 hy1).2⟩⟩
  obtain ⟨hqσ, hqrank, hyE⟩ := key
  have hreg := FNI_rank_one_plane_centralizer_regular h₂ G hG p M A E hA hE hAE q (zpowers y)
    hq hqσ hqrank (zpowers_le.2 hyE) (by rw [Nat.card_zpowers, hyq])
  refine le_bot_iff.1 ?_
  rw [← hreg]
  refine inf_le_inf_left _ ?_
  rw [← centralizer_closure ({x} : Set G), ← zpowers_eq_closure]
  exact centralizer_le (zpowers_le.2 hyx)

end

end CFSG.FeitThompson.Proofs
