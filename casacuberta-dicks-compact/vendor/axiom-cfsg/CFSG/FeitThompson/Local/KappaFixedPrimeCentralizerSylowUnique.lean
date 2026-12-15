/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/KappaFixedPrimeCentralizerSylowUnique.lean`.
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
public import CFSG.FeitThompson.Definitions.TheThreeTauPrimeSets
public import CFSG.FeitThompson.Definitions.UniqueMaximalOvergroup
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.AutomorphismsFixingSubgroupQuotientCommute
public import CFSG.FeitThompson.Local.BetaPrimesSigmaCompatibility
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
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
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.ThreePrimeComplementDecomposition
import CFSG.FeitThompson.OddOrder.NontrivialPSubgroupProper
public import CFSG.FeitThompson.OddOrder.PairedMaximalSubgroupsSwap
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
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SigmaNormalizerTauStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import Mathlib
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
public import Mathlib.Data.Nat.GCD.BigOperators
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup

variable {G : Type*} [Group G] {π : Set ℕ} {p q : ℕ} {M K N Q : Subgroup G}

theorem isHallPiSubgroup_subgroupOf_of_isHallPiOf (h : CFSG.FeitThompson.Prep03.IsHallPiOf π K M) :
    IsHallPiSubgroup π (K.subgroupOf M) := by
  refine isHallPiSubgroup_iff.2 ⟨fun r hr => h.2.1 r ?_, fun r hr => h.2.2 r hr⟩
  rwa [← Subgroup.card_subtype M (K.subgroupOf M), Subgroup.map_subgroupOf_eq_of_le h.1] at hr

theorem factorization_eq_of_isHallPiSubgroup_subgroupOf [Finite G] (hq : q.Prime)
    (hNM : N ≤ M) (h : IsHallPiSubgroup π (N.subgroupOf M)) (hqπ : q ∈ π) :
    (Nat.card ↥M).factorization q = (Nat.card ↥N).factorization q := by
  have hcard : Nat.card ↥(N.subgroupOf M) * (N.subgroupOf M).index = Nat.card ↥M :=
    Subgroup.card_mul_index _
  have hcardN : Nat.card ↥(N.subgroupOf M) = Nat.card ↥N :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hNM).toEquiv
  have hi : (N.subgroupOf M).index ≠ 0 := Subgroup.index_ne_zero_of_finite
  have h0 : Nat.card ↥(N.subgroupOf M) ≠ 0 := Nat.card_pos.ne'
  have hqi : ¬ q ∣ (N.subgroupOf M).index := fun hdvd =>
    (isHallPiSubgroup_iff.1 h).2 q (Nat.mem_primeFactors.2 ⟨hq, hdvd, hi⟩) hqπ
  calc (Nat.card ↥M).factorization q
      = (Nat.card ↥(N.subgroupOf M) * (N.subgroupOf M).index).factorization q := by rw [hcard]
    _ = (Nat.card ↥(N.subgroupOf M)).factorization q
          + ((N.subgroupOf M).index).factorization q := by
        rw [Nat.factorization_mul h0 hi]; rfl
    _ = (Nat.card ↥N).factorization q := by
        rw [hcardN, Nat.factorization_eq_zero_of_not_dvd hqi, add_zero]

theorem le_sigmaCore_of_isPiSubgroup_of_isHallPiSubgroup [Finite G]
    (hHall : IsHallPiSubgroup (sigmaPrimes M) ((sigmaCore M).subgroupOf M))
    (hQM : Q ≤ M) (hQ : IsPiSubgroup (sigmaPrimes M) Q) : Q ≤ sigmaCore M := by
  have h1 : IsPiSubgroup (sigmaPrimes M) (Q.subgroupOf M) := by
    refine isPiSubgroup_iff.2 fun r hr => isPiSubgroup_iff.1 hQ r ?_
    rwa [← Subgroup.card_subtype M (Q.subgroupOf M), Subgroup.map_subgroupOf_eq_of_le hQM] at hr
  have h2 := hHall.le_of_isPiSubgroup h1
  have h3 := Subgroup.map_mono (f := M.subtype) h2
  rwa [Subgroup.map_subgroupOf_eq_of_le hQM,
    Subgroup.map_subgroupOf_eq_of_le (sigmaCore_le M)] at h3

theorem isPiSubgroup_of_natCard_eq_pow (hq : q.Prime) {k : ℕ} (hQ : Nat.card ↥Q = q ^ k)
    (hqπ : q ∈ π) : IsPiSubgroup π Q := by
  refine isPiSubgroup_iff.2 fun r hr => ?_
  rw [hQ] at hr
  obtain ⟨hrp, hrd, -⟩ := Nat.mem_primeFactors.1 hr
  rwa [(Nat.prime_dvd_prime_iff_eq hrp hq).1 (hrp.dvd_of_dvd_pow hrd)]

theorem factorization_eq_of_isInternalSemidirectProduct [Finite G] {A B : Subgroup G}
    (h : FreeCore.IsInternalSemidirectProduct M A B) (hA : ¬ p ∣ Nat.card ↥A) :
    (Nat.card ↥M).factorization p = (Nat.card ↥B).factorization p := by
  rw [h.natCard_eq_mul, Nat.factorization_mul Nat.card_pos.ne' Nat.card_pos.ne',
    Finsupp.add_apply, Nat.factorization_eq_zero_of_not_dvd hA]
  simp

end

end CFSG.FeitThompson

namespace CFSG.FeitThompson.Proofs

public section

open _root_.Subgroup CFSG.FeitThompson CFSG.FeitThompson

universe u

theorem FNI_kappa_fixed_prime_centralizer_and_sylow_uniqueness
    (h₁ : Statements.FBG_sigma_core_normal_hall.{u})
    (h₂ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₃ : Statements.FTS_tau_one_fixed_line_centralizer_unique.{u}) :
    Statements.FNI_kappa_fixed_prime_centralizer_and_sylow_uniqueness.{u} := by
  intro G _ _ M K A Z hsetup
  obtain ⟨hamb, hM, hκ, hKH, hA, -⟩ := hsetup
  have hsimple := hamb.isSimpleGroup
  have hmin : Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hamb.odd_natCard, hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.forall_isSolvable⟩
  have hmin2 : IsOddOrderMinimalSimple G :=
    ⟨hamb.odd_natCard, hamb.isSimpleGroup, hamb.not_isMulCommutative, hamb.forall_isSolvable⟩
  obtain ⟨hHallOf, hHallG, -⟩ := h₁ G hmin2 M hM
  obtain ⟨-, U, E₁, -, -, hsd, -, hE₁bot, hE₁Hall, hE₁K, -, hcentX, hcentK, -⟩ :=
    h₂ G hamb M K hM hκ hKH
  have hsd' : FreeCore.IsInternalSemidirectProduct M (sigmaCore M) (U ⊔ K) :=
    ⟨hsd.2.2.2.1, hsd.2.2.1, disjoint_iff.2 hsd.2.2.2.2⟩
  have hE₁E : E₁ ≤ U ⊔ K := hE₁K.trans le_sup_right
  have hE₁M : E₁ ≤ M := hE₁E.trans hsd.2.1
  have hE₁HallS : IsHallPiSubgroup (tau1Primes M) (E₁.subgroupOf (U ⊔ K)) :=
    isHallPiSubgroup_subgroupOf_of_isHallPiOf hE₁Hall
  have hAE₁ : A = Prep09.centIn (sigmaCore M) (E₁ : Set G) := by
    rw [hA, ← hcentX E₁ hE₁K hE₁bot]; rfl
  have hAS : A ≤ sigmaCore M := by rw [hA]; exact inf_le_left
  have key : ∀ q : ℕ, q.Prime → ∀ X : Subgroup G, X ≤ A → Nat.card ↥X = q →
      IsUniqueMaximalOvergroup (centralizer (X : Set G)) M ∧
        ∀ S : Sylow q ↥(sigmaCore M),
          IsUniqueMaximalOvergroup
            (((S : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype : Subgroup G)) M :=
    fun q hq X hXA hXc =>
      h₃ G hmin M hM (U ⊔ K) hsd.2.1 hsd' E₁ hE₁E hE₁HallS E₁ le_rfl hE₁bot q hq X
        (hAE₁ ▸ hXA) hXc
  obtain ⟨p, hp⟩ : (Nat.card ↥E₁).primeFactors.Nonempty := by
    refine Nat.nonempty_primeFactors.2 (lt_of_le_of_ne Nat.card_pos (Ne.symm ?_))
    exact fun h => hE₁bot (Subgroup.card_eq_one.1 h)
  have hpp : p.Prime := Nat.prime_of_mem_primeFactors hp
  have hpτ : p ∈ tau1Primes M := hE₁Hall.2.1 p hp
  have hpσ : p ∉ sigmaPrimes M := (mem_tau1Primes_iff.1 hpτ).2.2.1
  have hpM : p ∣ Nat.card ↥M := (mem_tau1Primes_iff.1 hpτ).2.1
  have hfacE : 0 < (Nat.card ↥E₁).factorization p :=
    hpp.factorization_pos_of_dvd Nat.card_pos.ne' (Nat.dvd_of_mem_primeFactors hp)
  have hfacM : (Nat.card ↥M).factorization p = (Nat.card ↥E₁).factorization p := by
    have h1 : ¬ p ∣ Nat.card ↥(sigmaCore M) := fun hdvd =>
      hpσ (isPiSubgroup_iff.1 (isPiSubgroup_sigmaCore M) p
        (Nat.mem_primeFactors.2 ⟨hpp, hdvd, Nat.card_pos.ne'⟩))
    rw [factorization_eq_of_isInternalSemidirectProduct hsd' h1,
      factorization_eq_of_isHallPiSubgroup_subgroupOf hpp hE₁E hE₁HallS hpτ]
  have hfp : Fact p.Prime := ⟨hpp⟩
  obtain ⟨SP⟩ : Nonempty (Sylow p ↥E₁) := inferInstance
  set P : Subgroup G := (SP : Subgroup ↥E₁).map E₁.subtype with hPdef
  have hPcard : Nat.card ↥P = p ^ (Nat.card ↥M).factorization p := by
    rw [hPdef, Subgroup.card_subtype, SP.card_eq_multiplicity, hfacM]
  have hPE₁ : P ≤ E₁ := Subgroup.map_subtype_le _
  have hPbot : P ≠ ⊥ := by
    intro h
    have h1 : Nat.card ↥P = 1 := by rw [h]; simp
    rw [hPcard, hfacM] at h1
    exact absurd h1 (Nat.ne_of_gt (Nat.one_lt_pow (by omega) hpp.one_lt))
  have hNPtop : Subgroup.normalizer (P : Set G) ≠ ⊤ :=
    (normalizer_lt_top_of_isPGroup hamb.not_isMulCommutative hpp hPbot
      (IsPGroup.of_card hPcard)).ne
  refine ⟨hA ▸ hcentK, fun q X hq hXA hXc => ?_, fun q Q hq hqA hQ => ?_⟩
  · obtain ⟨hu, -⟩ := key q hq X hXA hXc
    exact ⟨hu.le, fun T hT hTle => hu.eq_of_isCoatom hT hTle⟩
  · have hfq : Fact q.Prime := ⟨hq⟩
    have hqσ : q ∈ sigmaPrimes M :=
      isPiSubgroup_iff.1 hHallG.isPiSubgroup q (Nat.mem_primeFactors.2
        ⟨hq, hqA.trans (Subgroup.card_dvd_of_le hAS), Nat.card_pos.ne'⟩)
    have hQS : Q ≤ sigmaCore M :=
      le_sigmaCore_of_isPiSubgroup_of_isHallPiSubgroup hHallOf.2 hQ.1
        (isPiSubgroup_of_natCard_eq_pow hq hQ.2 hqσ)
    have hcardQ : Nat.card ↥(Q.subgroupOf (sigmaCore M))
        = q ^ (Nat.card ↥(sigmaCore M)).factorization q := by
      rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hQS).toEquiv, hQ.2,
        factorization_eq_of_isHallPiSubgroup_subgroupOf hq (sigmaCore_le M) hHallOf.2 hqσ]
    set S : Sylow q ↥(sigmaCore M) := Sylow.ofCard (Q.subgroupOf (sigmaCore M)) hcardQ with hS
    have hmapS : ((S : Subgroup ↥(sigmaCore M)).map (sigmaCore M).subtype : Subgroup G) = Q := by
      rw [hS, Sylow.coe_ofCard, Subgroup.map_subgroupOf_eq_of_le hQS]
    obtain ⟨x, hxA, hxo⟩ := exists_mem_orderOf_eq_of_dvd hq hqA
    have huniq := (key q hq (zpowers x) (zpowers_le.2 hxA) (by rw [Nat.card_zpowers, hxo])).2 S
    rw [hmapS] at huniq
    refine ⟨fun T hT hQT => huniq.eq_of_isCoatom hT hQT, fun hQA => ?_⟩
    have hQN : Q ≤ Subgroup.normalizer (P : Set G) :=
      le_trans (le_trans (le_trans (le_trans hQA (le_of_eq hAE₁)) inf_le_right)
        (centralizer_le (SetLike.coe_subset_coe.2 hPE₁))) (centralizer_le_normalizer _)
    obtain ⟨T, hT, hNT⟩ :=
      (IsCoatomic.eq_top_or_exists_le_coatom
        (Subgroup.normalizer (P : Set G))).resolve_left hNPtop
    have hNM : Subgroup.normalizer (P : Set G) ≤ M :=
      huniq.eq_of_isCoatom hT (hQN.trans hNT) ▸ hNT
    exact hpσ ((mem_sigmaPrimes_iff_exists_subgroup hpp).2
      ⟨hpM, P, hPE₁.trans hE₁M, hPcard, hNM⟩)

end

end CFSG.FeitThompson.Proofs
