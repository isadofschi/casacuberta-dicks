/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/SigmaPrimeNormalizerCommonFactor.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
import CFSG.FeitThompson.Local.BetaPrimeDerivedComplement
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FrattiniArgumentNormalSylow
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.MixedFittingComplementCoreEquality
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaPrimeNormalizerEmbeddingSylows
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.IrreducibleCharactersOrthonormalBasis
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.NormalInducedSupportBasis
public import CFSG.FeitThompson.Representations.OddCyclicFactorOrders
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ProductCharactersFullBasis
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.FittingOverlapKappaStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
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
public import Mathlib

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
open CFSG.FeitThompson

universe u

variable {G : Type u} [Group G] {p q : ℕ}

section Aux

variable [Finite G]

theorem prep06_pComplCoreIn_eq (p : ℕ) (X : Subgroup G) :
    Prep06.pComplCoreIn p X = CFSG.FeitThompson.pComplCoreIn p X := by
  rw [CFSG.FeitThompson.pComplCoreIn_eq]; rfl

theorem isPiSubgroup_of_isPGroup {π : Set ℕ} {S : Subgroup G} (hq : q.Prime)
    (hqπ : q ∈ π) (hS : IsPGroup q ↥S) : IsPiSubgroup π S := by
  have := Fact.mk hq
  obtain ⟨n, hn⟩ := hS.exists_card_eq
  refine isPiSubgroup_iff.2 fun r hr => ?_
  have hrp := Nat.prime_of_mem_primeFactors hr
  have hdvd := Nat.dvd_of_mem_primeFactors hr
  rw [hn] at hdvd
  exact ((Nat.prime_dvd_prime_iff_eq hrp hq).1 (hrp.dvd_of_dvd_pow hdvd)) ▸ hqπ

theorem le_of_isHallPiSubgroup_subgroupOf {π : Set ℕ} {K S X : Subgroup G} (hKX : K ≤ X)
    (hnorm : (K.subgroupOf X).Normal) (hHall : IsHallPiSubgroup π (K.subgroupOf X))
    (hSX : S ≤ X) (hS : IsPiSubgroup π S) : S ≤ K := by
  have := hnorm
  have hSπ : IsPiSubgroup π (S.subgroupOf X) :=
    isPiSubgroup_iff.2 fun r hr => isPiSubgroup_iff.1 hS r
      (by rwa [natCard_subgroupOf_of_le hSX] at hr)
  have h' := Subgroup.map_mono (f := X.subtype) (hHall.le_of_isPiSubgroup hSπ)
  rwa [Subgroup.map_subgroupOf_eq_of_le hSX, Subgroup.map_subgroupOf_eq_of_le hKX] at h'

theorem coe_eq_mul_of_normalizer_le (hq : q.Prime) {T D S M : Subgroup G}
    (hDT : D ≤ T) (hnorm : T ≤ normalizer (D : Set G)) (hSD : S ≤ D)
    (hS : Nat.card ↥S = q ^ (Nat.card ↥D).factorization q)
    (hNM : normalizer (S : Set G) ≤ M) :
    (T : Set G) = (D : Set G) * ((M ⊓ T : Subgroup G) : Set G) := by
  have := Fact.mk hq
  have hST : S ≤ T := hSD.trans hDT
  have hDn : (D.subgroupOf T).Normal := normal_subgroupOf_of_le_normalizer hDT hnorm
  refine Set.Subset.antisymm (fun x hx => ?_) ?_
  · obtain ⟨r, hr, n, hn, hrn⟩ := exists_mem_mul_mem_normalizer (X := ↥T)
      (R := D.subgroupOf T) (P := S.subgroupOf T) (p := q)
      (fun y hy => Subgroup.mem_subgroupOf.2 (hSD (Subgroup.mem_subgroupOf.1 hy)))
      (by rw [natCard_subgroupOf_of_le hST, hS, natCard_subgroupOf_of_le hDT])
      (⟨x, hx⟩ : ↥T)
    rw [← Subgroup.subgroupOf_normalizer_eq hST] at hn
    have hx' : x = (r : G) * (n : G) := congrArg (fun y : ↥T => (y : G)) hrn
    exact ⟨(r : G), Subgroup.mem_subgroupOf.1 hr, (n : G),
      ⟨hNM (Subgroup.mem_subgroupOf.1 hn), n.2⟩, hx'.symm⟩
  · rintro x ⟨d, hd, m, hm, rfl⟩
    exact T.mul_mem (hDT hd) hm.2

theorem notMem_sigmaPrimes_of_dvd_natCard_complement {M E : Subgroup G}
    (hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M))
    (hsd : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) E)
    (hp : p.Prime) (hpE : p ∣ Nat.card ↥E) : p ∉ sigmaPrimes M := by
  intro hmem
  have hcard : Nat.card ↥M = Nat.card ↥(sigmaCore M) * Nat.card ↥E := hsd.natCard_eq_mul
  have h1 : Nat.card ↥((sigmaCore M).subgroupOf M) * ((sigmaCore M).subgroupOf M).index
      = Nat.card ↥M := Subgroup.card_mul_index _
  rw [natCard_subgroupOf_of_le (sigmaCore_le M), hcard] at h1
  have hidx : ((sigmaCore M).subgroupOf M).index = Nat.card ↥E :=
    Nat.eq_of_mul_eq_mul_left Nat.card_pos h1
  exact hHall.notMem_of_mem_primeFactors_index p
    (Nat.mem_primeFactors.2 ⟨hp, hidx ▸ hpE, by rw [hidx]; exact Nat.card_pos.ne'⟩) hmem

end Aux

theorem FBG_sigma_prime_normalizer_common_sigma_prime_factor
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FTS_plane_maximal_overgroups.{u})
    (h₃ : Statements.FTS_proper_subgroup_p_length_one.{u}) :
    Statements.FBG_sigma_prime_normalizer_common_sigma_prime_factor.{u} := by
  intro G _ _ hG M T hM hT hMT q hq hqM Y hYM hYbot hYq hYT E hE p hp hpE hpβ hqT D hD
  have hsimple := hG.isSimpleGroup
  have hG06 : Prep06.IsMinimalOddSimple G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨⟨-, hHallM⟩, -, -⟩ := h₁ G hG M hM
  obtain ⟨⟨-, hHallT⟩, -, hSTle⟩ := h₁ G hG T hT
  have hpσM : p ∉ sigmaPrimes M := notMem_sigmaPrimes_of_dvd_natCard_complement hHallM hE hp hpE
  have hpq : p ≠ q := fun h => hpσM (h ▸ hqM)
  have hpodd : Odd p := by
    refine hp.odd_of_ne_two fun h => ?_
    have h2 : (2 : ℕ) ∣ Nat.card G :=
      h ▸ (hpE.trans (Subgroup.card_dvd_of_le hE.right_le)).trans
        (Subgroup.card_subgroup_dvd_card M)
    exact (Nat.not_even_iff_odd.2 hG.odd_natCard) (even_iff_two_dvd.2 h2)
  have hpβT : p ∉ betaPrimes ↥T := by
    rw [betaPrimes_subgroup_eq_sigmaPrimes_inter hG.not_isMulCommutative hG.odd_natCard
      hG.isSolvable_of_ne_top hT]
    exact fun hmem => hpβ hmem.2
  have hDle : D ≤ (⁅T, T⁆ : Subgroup G) :=
    hD ▸ CFSG.FeitThompson.pComplCoreIn_le _ _
  have hDT : D ≤ T := hDle.trans (Subgroup.commutator_le_self T)
  have hDnormT : T ≤ normalizer (D : Set G) := by
    rw [hD]
    exact le_normalizer_pComplCoreIn_of_le_normalizer p
      (le_normalizer_commutator_self (Subgroup.le_normalizer (H := T)))
  have hDnorm : (D.subgroupOf T).Normal := normal_subgroupOf_of_le_normalizer hDT hDnormT
  have hpD : ¬ p ∣ Nat.card ↥D := by
    rw [hD]; exact not_dvd_natCard_pComplCoreIn hp _
  refine ⟨hDnorm, hpD, ?_⟩
  obtain ⟨hDn', -, ⟨k, hk⟩, -, -, -⟩ :=
    FTS_beta_prime_derived_complement h₁ h₃ G hG06 T hT p hp hpodd hpβT
  rw [prep06_pComplCoreIn_eq, ← hD] at hDn' hk
  have hYTle : Y ≤ T := Subgroup.le_normalizer.trans hYT
  obtain ⟨S, hYS, hS⟩ := exists_isSylowSubgroupOf_ge hq (le_inf hYM hYTle) hYq
  obtain ⟨-, hemb, -⟩ := FBG_sigma_prime_normalizer_embedding_sylows h₂ G hG M T hM hT hMT q hq hqM
    Y hYM hYbot hYq hYT
  obtain ⟨hNM, hST⟩ := hemb S hS hYS
  have hSq : IsPGroup q ↥S := IsPGroup.of_card hST.2
  have hSsigma : S ≤ sigmaCore T :=
    le_of_isHallPiSubgroup_subgroupOf (sigmaCore_le T) (sigmaCore_normal_subgroupOf T) hHallT
      hST.1 (isPiSubgroup_of_isPGroup hq hqT hSq)
  have hScomm : S ≤ (⁅T, T⁆ : Subgroup G) := hSsigma.trans hSTle
  have hHallD : IsHallPiSubgroup {r : ℕ | r ≠ p} (D.subgroupOf (⁅T, T⁆ : Subgroup G)) := by
    constructor
    · refine isPiSubgroup_iff.2 fun r hr => ?_
      rw [natCard_subgroupOf_of_le hDle] at hr
      exact fun (hrp : r = p) => hpD (hrp ▸ Nat.dvd_of_mem_primeFactors hr)
    · intro r hr
      rw [show (D.subgroupOf (⁅T, T⁆ : Subgroup G)).index = p ^ k from hk] at hr
      have hrp := Nat.prime_of_mem_primeFactors hr
      have hre : r = p := (Nat.prime_dvd_prime_iff_eq hrp hp).1
        (hrp.dvd_of_dvd_pow (Nat.dvd_of_mem_primeFactors hr))
      simpa using hre
  have hSD : S ≤ D :=
    le_of_isHallPiSubgroup_subgroupOf hDle hDn' hHallD hScomm
      (isPiSubgroup_of_isPGroup hq (by simpa using Ne.symm hpq) hSq)
  have hSylowD : Nat.card ↥S = q ^ (Nat.card ↥D).factorization q := by
    have h1 : (Nat.card ↥T).factorization q ≤ (Nat.card ↥D).factorization q :=
      (hq.pow_dvd_iff_le_factorization Nat.card_pos.ne').1
        (hST.2 ▸ Subgroup.card_dvd_of_le hSD)
    have h2 : (Nat.card ↥D).factorization q ≤ (Nat.card ↥T).factorization q :=
      (hq.pow_dvd_iff_le_factorization Nat.card_pos.ne').1
        ((Nat.ordProj_dvd _ q).trans (Subgroup.card_dvd_of_le hDT))
    rw [hST.2, le_antisymm h1 h2]
  exact coe_eq_mul_of_normalizer_le hq hDT hDnormT hSD hSylowD hNM

end

end CFSG.FeitThompson.Proofs
