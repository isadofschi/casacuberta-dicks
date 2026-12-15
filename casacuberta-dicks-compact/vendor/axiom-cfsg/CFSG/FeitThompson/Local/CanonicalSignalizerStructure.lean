/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/CanonicalSignalizerStructure.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).
-- VENDOR: `mem_centralizer_singleton_iff` → `CFSG.VendorCompat.mem_centralizer_singleton_iff_eq` (upstream equation form).
public import CFSG.VendorCompat.CentralizerEq

public import CFSG.FeitThompson.Definitions.AlphaCore
public import CFSG.FeitThompson.Definitions.CanonicalCentralizerSignalizerFrom
public import CFSG.FeitThompson.Definitions.DadeData
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.ExtraspecialFinitePGroup
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawNormalPrimeSetCore
public import CFSG.FeitThompson.Definitions.SigmaPrimesAndSigmaCore
public import CFSG.FeitThompson.Definitions.SupportMultiplicity
public import CFSG.FeitThompson.Definitions.TheLocalFrobeniusTypePredicate
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.CoprimeSolvableFixedCosetLifting
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.Local.InvariantRankTwoFactorsFixedFreeCycle
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.Local.SigmaOvergroupConjugacy
import CFSG.FeitThompson.Local.SignalizerAuxiliaryBase
import CFSG.FeitThompson.Local.SignalizerRegularActionFromBase
import CFSG.FeitThompson.OddOrder.MaximalSubgroupsSelfNormalizing
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.NoInducedIrreducibleFixedOrbitOrder
public import CFSG.FeitThompson.Representations.OddOrderNonrealCharacters
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import CFSG.FeitThompson.Statements.KappaResidualCoreStatements
public import CFSG.FeitThompson.Statements.NonconjugateOutsideSigmaStatements
public import CFSG.FeitThompson.Statements.SignalizerTypeStatements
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

namespace CFSG.FeitThompson.Proofs

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise CFSG.FeitThompson
  CFSG.FeitThompson
  CFSG.FeitThompson.Prep09

universe u

section

variable {G : Type*} [Group G]

theorem conjBy_eq_conjSub (Y : Subgroup G) (g : G) : conjBy Y g = conjSub g Y := by
  ext y; simp [mem_conjBy, mem_conjSub]

theorem normalizer_coe_bot : normalizer ((⊥ : Subgroup G) : Set G) = ⊤ :=
  Subgroup.normalizer_eq_top_iff.2 inferInstance

theorem mem_normalizer_of_conjSub_eq_self {M : Subgroup G} {c : G} (h : conjSub c M = M) :
    c ∈ normalizer (M : Set G) := by
  have h' : conjSub c M = conjSub 1 M := by rw [conjSub_one, h]
  simpa using inv_mem (mem_normalizer_of_conjSub_eq h')

theorem sigmaSignalizer_eq_of_isNormalHall [Finite G] {x : G} {R : Subgroup G}
    (hle : R ≤ centralizer ({x} : Set G))
    (hnorm : (R.subgroupOf (centralizer ({x} : Set G))).Normal)
    (hcard : Nat.card ↥R = sigmaMultiplicity x)
    (hcop : (Nat.card ↥R).Coprime (R.relIndex (centralizer ({x} : Set G)))) :
    sigmaSignalizer x = R := by
  have := hnorm
  have hcardsub :
      Nat.card ↥(R.subgroupOf (centralizer ({x} : Set G))) = sigmaMultiplicity x := by
    rw [Nat.card_congr (Subgroup.subgroupOfEquivOfLe hle).toEquiv, hcard]
  have hHall : IsHallPiSubgroup (primeSupport (sigmaMultiplicity x))
      (R.subgroupOf (centralizer ({x} : Set G))) := by
    refine isHallPiSubgroup_iff.2 ⟨fun p hp => ?_, fun p hp hmem => ?_⟩
    · rw [hcardsub] at hp
      exact mem_primeSupport_iff.2
        ⟨Nat.prime_of_mem_primeFactors hp, Nat.dvd_of_mem_primeFactors hp⟩
    ·
      have hpR : p ∣ Nat.card ↥R := hcard ▸ (mem_primeSupport_iff.1 hmem).2
      have hpidx : p ∣ R.relIndex (centralizer ({x} : Set G)) :=
        Nat.dvd_of_mem_primeFactors hp
      have h1 : p ∣ 1 := by
        have hd := Nat.dvd_gcd hpR hpidx
        rwa [hcop] at hd
      exact (Nat.prime_of_mem_primeFactors hp).ne_one (Nat.dvd_one.1 h1)
  rw [sigmaSignalizer_eq, canonicalSignalizer_eq,
    show supportMultiplicity (maximalSubgroups G) sigmaCore x = sigmaMultiplicity x from rfl,
    ← hHall.eq_piCore, Subgroup.map_subgroupOf_eq_of_le hle]

theorem sigmaSignalizer_eq_bot_of_sigmaMultiplicity_eq_one [Finite G] {x : G}
    (h : sigmaMultiplicity x = 1) : sigmaSignalizer x = ⊥ := by
  rw [sigmaSignalizer_eq, canonicalSignalizer_eq,
    show supportMultiplicity (maximalSubgroups G) sigmaCore x = sigmaMultiplicity x from rfl, h,
    primeSupport_one, piCore_empty, Subgroup.map_bot]

theorem conjSub_mem_sigmaSupportingMaximals [Finite G] {x c : G} {M : Subgroup G}
    (hc : c ∈ centralizer ({x} : Set G)) (hM : M ∈ sigmaSupportingMaximals (G := G) x) :
    conjSub c M ∈ sigmaSupportingMaximals (G := G) x := by
  obtain ⟨hMco, hxM⟩ := mem_sigmaSupportingMaximals.1 hM
  refine mem_sigmaSupportingMaximals.2 ⟨isCoatom_conjSub hMco c, ?_⟩
  rw [sigmaCore_conjSub, mem_conjSub]
  have h : c * x = x * c := CFSG.VendorCompat.mem_centralizer_singleton_iff_eq.1 hc
  have hcx : c * x * c⁻¹ = x := by rw [h, mul_inv_cancel_right]
  rw [hcx]
  exact hxM

end

section

variable {G : Type u} [Group G] [Finite G]

theorem exists_auxiliary_data
    (h₁ : Statements.FTS_outside_sigma_plane_structure.{u})
    (h₂ : Statements.FTS_plane_maximal_overgroups.{u})
    (h₃ : Statements.FTS_sigma_prime_separation.{u})
    (hG : Prep09.IsMinimalSimpleOddOrder G) {x : G} (hx : x ∈ sigmaSupport G)
    (hk : 1 < sigmaMultiplicity x) (M : Subgroup G)
    (hM : M ∈ sigmaSupportingMaximals (G := G) x) :
    ∃ N : Subgroup G, IsCoatom N ∧
      centralizer ({x} : Set G) ≤ N ∧ x ∈ M ⊓ N ∧ sigmaPrimes N ∩ sigmaPrimes M = ∅ ∧
      sigmaSignalizer x = centIn (sigmaCore N) {x} ∧
      FreeCore.IsInternalSemidirectProduct N (sigmaCore N) (M ⊓ N) ∧
      ((sigmaSignalizer x).subgroupOf (centralizer ({x} : Set G))).Normal ∧
      (Nat.card ↥(sigmaSignalizer x)).Coprime
        ((sigmaSignalizer x).relIndex (centralizer ({x} : Set G))) ∧
      Nat.card ↥(sigmaSignalizer x) = sigmaMultiplicity x ∧
      (∀ N₁ ∈ sigmaSupportingMaximals (G := G) x, ∀ N₂ ∈ sigmaSupportingMaximals (G := G) x,
        ∃! r : G, r ∈ sigmaSignalizer x ∧ conjSub r N₁ = N₂) := by
  obtain ⟨q, hq, -, Q, hQx, hQcard, N, hNco, -, hNQ, hCN, hxMN, hsd, hsep⟩ :=
    FTS_signalizer_auxiliary_base h₁ h₂ h₃ G hG x hx hk M hM
  have hQp : (Nat.card ↥Q).Prime := by rw [hQcard]; exact hq
  have hCQ : centralizer (Q : Set G) ≤ N := (Subgroup.centralizer_le_normalizer _).trans hNQ
  obtain ⟨⟨hR₀C, hR₀norm, hR₀cop⟩, -, htrans, hR₀card⟩ :=
    FTS_signalizer_regular_action_from_base h₃ G hG x hx M hM N hNco hCN hxMN hsd
      ⟨Q, hQx, hQp, hCQ⟩
  have hRR : sigmaSignalizer x = centIn (sigmaCore N) {x} :=
    sigmaSignalizer_eq_of_isNormalHall hR₀C hR₀norm hR₀card hR₀cop
  exact ⟨N, hNco, hCN, hxMN, hsep, hRR, hsd, hRR ▸ hR₀norm, hRR ▸ hR₀cop, hRR ▸ hR₀card,
    hRR ▸ htrans⟩

end

theorem FTS_canonical_signalizer_structure
    (h₁ : Statements.FTS_outside_sigma_plane_structure.{u})
    (h₂ : Statements.FTS_plane_maximal_overgroups.{u})
    (h₃ : Statements.FTS_sigma_prime_separation.{u}) :
    Statements.FTS_canonical_signalizer_structure.{u} := by
  intro G _ _ hamb x hx
  have hG : Prep09.IsMinimalSimpleOddOrder G :=
    { odd_natCard := hamb.odd_natCard
      isSimpleGroup := hamb.isSimpleGroup
      not_isMulCommutative := hamb.not_isMulCommutative
      isSolvable_of_ne_top := hamb.isSolvable }
  have := hG.isSimpleGroup
  have hna := hG.not_isMulCommutative
  obtain ⟨M₀, hM₀co, hxM₀, hx1⟩ := mem_sigmaSupport.1 hx
  have hM₀ : M₀ ∈ sigmaSupportingMaximals (G := G) x :=
    mem_sigmaSupportingMaximals.2 ⟨hM₀co, hxM₀⟩
  have hfin : (sigmaSupportingMaximals (G := G) x).Finite := Set.toFinite _
  have hk1 : 1 ≤ sigmaMultiplicity (G := G) x := by
    rw [sigmaMultiplicity_eq_ncard]
    exact (Set.ncard_pos hfin).2 ⟨M₀, hM₀⟩
  rcases eq_or_lt_of_le hk1 with hk | hk
  ·
    have hnc : (sigmaSupportingMaximals (G := G) x).ncard = 1 := by
      rw [← sigmaMultiplicity_eq_ncard, ← hk]
    have hsingle : sigmaSupportingMaximals (G := G) x = {M₀} := by
      obtain ⟨T, hT⟩ := Set.ncard_eq_one.1 hnc
      rw [hT] at hM₀ ⊢
      rw [Set.mem_singleton_iff] at hM₀
      rw [hM₀]
    have hRbot : sigmaSignalizer (G := G) x = ⊥ :=
      sigmaSignalizer_eq_bot_of_sigmaMultiplicity_eq_one hk.symm
    have hCM : centralizer ({x} : Set G) ≤ M₀ := by
      intro c hc
      have h := conjSub_mem_sigmaSupportingMaximals hc hM₀
      rw [hsingle, Set.mem_singleton_iff] at h
      rw [← normalizer_coe_eq_of_isCoatom hna hM₀co]
      exact mem_normalizer_of_conjSub_eq_self h
    refine ⟨?_, ?_, ?_, ?_, ?_, ?_⟩
    · rw [hRbot, Subgroup.bot_subgroupOf]; infer_instance
    · exact ⟨hRbot ▸ bot_le, by rw [hRbot]; simp⟩
    · rw [hRbot, ← hk]; simp
    · intro M hM N hN
      rw [hsingle, Set.mem_singleton_iff] at hM hN
      subst hM; subst hN
      refine ⟨⟨1, by rw [hRbot]; exact one_mem _⟩, ?_, ?_⟩
      · simp
      · intro r _
        ext
        have : (r : G) ∈ (⊥ : Subgroup G) := hRbot ▸ r.2
        simpa using this
    · intro M hM
      rw [hsingle, Set.mem_singleton_iff] at hM
      subst hM
      refine ⟨⟨?_, ?_, ?_⟩, ?_⟩
      · rw [hRbot, bot_sup_eq, inf_eq_right.2 hCM]
      · rw [hRbot, normalizer_coe_bot]; exact le_top
      · rw [hRbot]; simp
      · rw [hRbot]; simp
    · intro hne
      exact absurd hRbot hne
  ·
    obtain ⟨-, -, -, -, -, -, -, hnorm, hcop, hcard, htrans⟩ :=
      exists_auxiliary_data h₁ h₂ h₃ hG hx hk M₀ hM₀
    refine ⟨hnorm, ⟨sigmaSignalizer_le_centralizer x, hcop⟩, hcard, ?_, ?_, ?_⟩
    ·
      intro M hM N hN
      obtain ⟨r, ⟨hrR, hrc⟩, huniq⟩ := htrans M hM N hN
      refine ⟨⟨r, hrR⟩, ?_, ?_⟩
      · change conjBy M (r : G) = N
        rw [conjBy_eq_conjSub]; exact hrc
      · intro s hs
        refine Subtype.ext (huniq (s : G) ⟨s.2, ?_⟩)
        rw [← conjBy_eq_conjSub]; exact hs
    ·
      intro M hM
      obtain ⟨hMco, hxM⟩ := mem_sigmaSupportingMaximals.1 hM
      obtain ⟨N, -, -, -, -, hRR, hsd, -, -, -, -⟩ :=
        exists_auxiliary_data h₁ h₂ h₃ hG hx hk M hM
      have hRS : sigmaSignalizer (G := G) x ≤ sigmaCore N := by
        rw [hRR]; exact centIn_le _ _
      have hSM : sigmaCore N ⊓ M = ⊥ := by
        refine le_bot_iff.1 ?_
        rw [← hsd.inf_eq_bot]
        exact le_inf inf_le_left (le_inf inf_le_right (inf_le_left.trans (sigmaCore_le N)))
      have hRM : sigmaSignalizer (G := G) x ⊓ M = ⊥ := by
        refine le_bot_iff.1 ?_
        calc sigmaSignalizer (G := G) x ⊓ M ≤ sigmaCore N ⊓ M := inf_le_inf_right M hRS
          _ = ⊥ := hSM
      refine ⟨⟨?_, ?_, ?_⟩, hRM⟩
      ·
        refine le_antisymm (sup_le (sigmaSignalizer_le_centralizer x) inf_le_right) ?_
        intro c hc
        obtain ⟨r, ⟨hrR, hrc⟩, -⟩ :=
          htrans M hM (conjSub c M) (conjSub_mem_sigmaSupportingMaximals hc hM)
        have hcr : c * r⁻¹ ∈ normalizer (M : Set G) := mem_normalizer_of_conjSub_eq hrc
        have hcrM : c * r⁻¹ ∈ M := by
          rwa [normalizer_coe_eq_of_isCoatom hna hMco] at hcr
        have hcrC : c * r⁻¹ ∈ centralizer ({x} : Set G) :=
          mul_mem hc (inv_mem (sigmaSignalizer_le_centralizer x hrR))
        have hmem : c ∈ (M ⊓ centralizer ({x} : Set G)) ⊔ sigmaSignalizer (G := G) x := by
          have h := Subgroup.mul_mem_sup (Subgroup.mem_inf.2 ⟨hcrM, hcrC⟩) hrR
          rwa [show c * r⁻¹ * r = c by group] at h
        rwa [sup_comm] at hmem
      · exact le_normalizer_of_normal_subgroupOf (sigmaSignalizer_le_centralizer x) hnorm
      · rw [disjoint_iff]
        refine le_bot_iff.1 ?_
        calc sigmaSignalizer (G := G) x ⊓ (M ⊓ centralizer ({x} : Set G))
            ≤ sigmaSignalizer (G := G) x ⊓ M := inf_le_inf_left _ inf_le_left
          _ = ⊥ := hRM
    ·
      intro _ M hM
      obtain ⟨N, hNco, hCN, -, hsep, hRR, -, -, -, -, -⟩ :=
        exists_auxiliary_data h₁ h₂ h₃ hG hx hk M hM
      obtain ⟨hMco, hxM⟩ := mem_sigmaSupportingMaximals.1 hM
      have hRS : sigmaSignalizer (G := G) x ≤ sigmaCore N := by
        rw [hRR]; exact centIn_le _ _
      have hxN : x ∈ N := hCN (mem_centralizer_iff.2 (by simp))
      exact ⟨N, hNco, hCN, hRS, Subgroup.mem_inf.2 ⟨sigmaCore_le M hxM, hxN⟩,
        by rw [Set.inter_comm]; exact hsep⟩

end

end CFSG.FeitThompson.Proofs
