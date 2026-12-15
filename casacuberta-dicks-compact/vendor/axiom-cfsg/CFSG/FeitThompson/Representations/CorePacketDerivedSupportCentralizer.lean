/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Representations/CorePacketDerivedSupportCentralizer.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.KappaPrimes
public import CFSG.FeitThompson.Definitions.NarrowPGroupsAndBetaPrimes
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.SolvableHallExistence
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.KappaDerivedComplement
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaOvergroupConjugacy
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
import CFSG.FeitThompson.Representations.CanonicalPiSetComponent
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.KappaCandidateStatements
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
public import CFSG.FeitThompson.Statements.TauThirteenTypeIStatements
public import Mathlib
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
public import Mathlib.Tactic.Basify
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup CFSG.FeitThompson
  CFSG.FeitThompson
  CFSG.FeitThompson.Prep05

universe u

variable {G : Type*} [Group G]

theorem signalizer_eq_sigmaSignalizer [Finite G] (x : G) :
    signalizer x = sigmaSignalizer x := (rfl)

theorem exists_pow_eq_of_commute_of_coprime_orderOf {x r : G} (h : Commute x r)
    (hcop : (orderOf x).Coprime (orderOf r)) (hx : orderOf x ≠ 0) (hr : orderOf r ≠ 0) :
    ∃ k : ℕ, (x * r) ^ k = x := by
  have hxpi : CoprimeComponent.IsPiNumber (↑(orderOf x).primeFactors : Set ℕ) (orderOf x) :=
    CoprimeComponent.isPiNumber_iff_forall_prime.2
      ⟨Nat.pos_of_ne_zero hx, fun p hp hpd => Nat.mem_primeFactors.2 ⟨hp, hpd, hx⟩⟩
  have hrpi : CoprimeComponent.IsPiPrimeNumber
      (↑(orderOf x).primeFactors : Set ℕ) (orderOf r) := by
    refine CoprimeComponent.isPiPrimeNumber_iff_forall_prime.2
      ⟨Nat.pos_of_ne_zero hr, fun p hp hpd hmem => ?_⟩
    exact Nat.Prime.not_coprime_iff_dvd.2 ⟨p, hp, Nat.dvd_of_mem_primeFactors hmem, hpd⟩ hcop
  have hcomp := CoprimeComponent.piComponent_eq_of_commute h hxpi hrpi
  obtain ⟨k, hk⟩ := CoprimeComponent.piComponent_mem_powers
    (↑(orderOf x).primeFactors : Set ℕ) (x * r)
  exact ⟨k, by simpa using hk.trans hcomp⟩

theorem exists_isHallPiOf_of_isSolvable [Finite G] (π : Set ℕ) {N : Subgroup G}
    (hsolv : Group.IsSolvable ↥N) : ∃ J : Subgroup G, Prep03.IsHallPiOf π J N := by
  have := hsolv
  obtain ⟨H, hH⟩ := exists_isHallSubgroup (X := ↥N) π
  have hrel : (H.map N.subtype).relIndex N = H.index := by
    rw [Subgroup.relIndex, Subgroup.subgroupOf,
      Subgroup.comap_map_eq_self_of_injective N.subtype_injective]
  refine ⟨H.map N.subtype, Subgroup.map_subtype_le _, fun p hp => ?_, fun p hp => ?_⟩
  · rw [Subgroup.card_subtype] at hp
    exact isPiNumber_iff.1 hH.natCard p hp
  · rw [hrel] at hp
    exact isPiNumber_iff.1 hH.index p hp

theorem FPF_core_packet_derived_support_centralizer
    (h₁ : Statements.FNI_kappa_local_pair.{u})
    (h₂ : Statements.FNI_kappa_semiprime_complement_existence.{u})
    (h₃ : Statements.FTS_canonical_signalizer_full_support_coprimality.{u})
    (_h₄ : Statements.FTS_canonical_signalizer_structure.{u})
    (h₅ : Statements.FTS_core_centralizing_external_element_dichotomy.{u})
    (h₆ : Statements.FTS_sigma_prime_separation.{u}) :
    Statements.FPF_core_packet_derived_support_centralizer.{u} := by
  intro G _ _ hG M N hM hN hconj hkM hkN x hx hx1 r hr ha
  have _hfin : Fintype G := Fintype.ofFinite G
  have hamb7 : IsFTAmbient G :=
    ⟨hG.isSimpleGroup, hG.not_isMulCommutative, hG.odd_natCard, hG.isSolvable_of_ne_top⟩
  have hamb9 : Prep09.IsMinimalSimpleOddOrder G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  have hamb3 : Prep03.IsAmbient G :=
    ⟨hG.odd_natCard, hG.isSimpleGroup, hG.not_isMulCommutative, hG.isSolvable_of_ne_top⟩
  obtain ⟨haN, ha1, hafix⟩ := mem_fixedSet.1 ha
  have hr' : r ∈ sigmaSignalizer x := by rwa [← signalizer_eq_sigmaSignalizer]
  have hrC : r ∈ centralizer ({x} : Set G) := sigmaSignalizer_le_centralizer x hr'
  have hcomm : Commute x r := (CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hrC).symm
  have hcopRM : Nat.Coprime (Nat.card ↥(sigmaSignalizer x)) (Nat.card ↥M) :=
    (h₃ G hamb7 M hM).2 hkM x hx hx1
  have hordr : orderOf r ∣ Nat.card ↥(sigmaSignalizer x) :=
    (sigmaSignalizer x).orderOf_dvd_natCard hr'
  have hordx : orderOf x ∣ Nat.card ↥M := M.orderOf_dvd_natCard (sigmaCore_le M hx)
  have hcop : (orderOf x).Coprime (orderOf r) :=
    (Nat.Coprime.coprime_dvd_left hordr (Nat.Coprime.coprime_dvd_right hordx hcopRM)).symm
  obtain ⟨k, hk⟩ := exists_pow_eq_of_commute_of_coprime_orderOf hcomm hcop
    (orderOf_pos x).ne' (orderOf_pos r).ne'
  have hxmem : x ∈ zpowers (x * r) := mem_zpowers_iff.2 ⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩
  have hxcomm : x ∈ (⁅N, N⁆ : Subgroup G) := hk ▸ pow_mem haN k
  have hxN : x ∈ N := commutator_le_self N hxcomm
  obtain ⟨⟨z, hz⟩, hz1⟩ := Subgroup.ne_bot_iff_exists_ne_one.1 hafix
  have hz1' : z ≠ 1 := by simpa using hz1
  have hzx : z ∈ centralizerIn (sigmaCore N) (zpowers x) :=
    ⟨hz.1, Subgroup.centralizer_le
      (SetLike.coe_subset_coe.2 (Subgroup.zpowers_le.2 hxmem)) hz.2⟩
  have hzxcomm : x * z = z * x := mem_centralizer_iff.1 hz.2 x hxmem
  have hprimes : ∀ p ∈ (orderOf x).primeFactors, p ∉ sigmaPrimes N := by
    intro p hp hpN
    have hsep := h₆ G hamb9 M N hM hN fun g hg => hconj ⟨g⁻¹, hg⟩
    have hmem : p ∈ sigmaPrimes M ∩ sigmaPrimes N :=
      ⟨primeFactors_orderOf_subset_sigmaPrimes hx p hp, hpN⟩
    rw [hsep] at hmem
    exact hmem
  have hxcentz : x ∈ N ⊓ centralizer ({z} : Set G) :=
    ⟨hxN, CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.2 hzxcomm⟩
  rcases h₅ G hamb7 N hN z hz.1 hz1' x hxcentz hx1 hprimes with ⟨hkappa, -⟩ | ⟨-, huniq⟩
  ·
    exfalso
    obtain ⟨J, hJ⟩ := exists_isHallPiOf_of_isSolvable (kappaPrimes N)
      (hG.isSolvable_of_ne_top N hN.1)
    have hsetup : Prep03.IsKappaSetup G N J (Prep03.cent (sigmaCore N) (J : Set G))
        (J ⊔ Prep03.cent (sigmaCore N) (J : Set G)) :=
      { ambient := hamb3
        isCoatom := hN
        kappa_nonempty := hkN
        isHall_K := hJ
        A_eq := rfl
        Z_eq := rfl }
    obtain ⟨hmain, -, -⟩ := FNI_kappa_derived_complement h₁ h₂ G N J _ _ hsetup
    have hcard : Nat.card (⁅N, N⁆ : Subgroup G) = J.relIndex N :=
      natCard_commutator_eq_relIndex hJ.1 hmain
    obtain ⟨p, hp⟩ : (orderOf x).primeFactors.Nonempty := by
      rw [Nat.nonempty_primeFactors]
      have h0 : orderOf x ≠ 0 := (orderOf_pos x).ne'
      have h1 : orderOf x ≠ 1 := fun h => hx1 (orderOf_eq_one_iff.1 h)
      omega
    have hpdvd : p ∣ J.relIndex N := hcard ▸
      (Nat.dvd_of_mem_primeFactors hp).trans ((⁅N, N⁆ : Subgroup G).orderOf_dvd_natCard hxcomm)
    refine hJ.2.2 p (Nat.mem_primeFactors.2 ⟨Nat.prime_of_mem_primeFactors hp, hpdvd, ?_⟩)
      (hkappa p hp)
    rw [← hcard]
    exact (Nat.card_pos (α := ↥(⁅N, N⁆ : Subgroup G))).ne'
  ·
    refine ⟨⟨(k : ℤ), by rw [zpow_natCast]; exact hk⟩, hxcomm, ?_, huniq, ?_⟩
    · intro hbot
      rw [hbot, mem_bot] at hzx
      exact hz1' hzx
    · intro hle
      exact hconj ((huniq.eq_of_isCoatom hM hle) ▸ isConjugateSubgroup_refl M)

end

end CFSG.FeitThompson.Proofs
