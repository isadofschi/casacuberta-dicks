/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/CommonFixedActionNilpotentHallQuotient.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.RawFittingSubgroupConstruction
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
public import CFSG.FeitThompson.Foundations.NormalHallContainsPiSubgroups
public import CFSG.FeitThompson.Foundations.NormalNilpotentInFitting
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
import CFSG.FeitThompson.Local.CentralProductPlaneCentralizer
public import CFSG.FeitThompson.Local.CharacteristicCriticalSubgroup
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CommonPrimeFixedComplementLayout
public import CFSG.FeitThompson.Local.CommonPrimeFixedNormalSylow
public import CFSG.FeitThompson.Local.CompetingMaximalFittingPrimeSupport
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingEqualsChiefActionKernel
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
import CFSG.FeitThompson.Local.FittingSplitsNormalHall
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.NilpotentDerivedNormalizerFactorization
public import CFSG.FeitThompson.Local.NilpotentHallCharacteristic
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
import CFSG.FeitThompson.Local.PrimeFixedKernelsEqualFitting
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.OddOrder.SemidirectReassociation
public import CFSG.FeitThompson.Representations.ChiefActionKernelNormalQuotientLayers
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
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
public import Mathlib.Algebra.Order.BigOperators.Expect
public import Mathlib.Algebra.Order.BigOperators.Ring.Finset
public import Mathlib.Algebra.Order.Field.Basic
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Algebra.Polynomial.Roots
public import Mathlib.Algebra.Polynomial.SpecificDegree
public import Mathlib.Algebra.Ring.Action.Submonoid
public import Mathlib.Algebra.Ring.Divisibility.Basic
public import Mathlib.Algebra.Torsor.Defs
public import Mathlib.Analysis.Complex.Basic
public import Mathlib.Analysis.Complex.Norm
public import Mathlib.Analysis.Complex.Order
public import Mathlib.Analysis.Complex.Polynomial.Basic
public import Mathlib.Analysis.InnerProductSpace.PiL2
public import Mathlib.Basic.Complex.Basic
public import Mathlib.Basic.Finite.Defs
public import Mathlib.CategoryTheory.Category.Init
public import Mathlib.Combinatorics.Matroid.Init
public import Mathlib.Data.Int.ModEq
public import Mathlib.Data.Nat.Choose.Basic
public import Mathlib.Data.Nat.Choose.Dvd
public import Mathlib.Data.Nat.Factorization.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Prime.Int
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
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
public import Mathlib.GroupTheory.Abelianization.Finite
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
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
public import Mathlib.GroupTheory.SpecificGroups.ZGroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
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
public import Mathlib.LinearAlgebra.Matrix.Rank
public import Mathlib.LinearAlgebra.Matrix.Unique
public import Mathlib.LinearAlgebra.Semisimple
public import Mathlib.LinearAlgebra.TensorProduct.Pi
public import Mathlib.MeasureTheory.Integral.Bochner.Basic
public import Mathlib.NumberTheory.Basic
public import Mathlib.NumberTheory.LucasLehmer
public import Mathlib.NumberTheory.Multiplicity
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
public import Mathlib.RingTheory.Flat.Equalizer
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.LocalRing.Basic
public import Mathlib.RingTheory.LocalRing.Module
public import Mathlib.RingTheory.RootsOfUnity.AlgebraicallyClosed
public import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Bound.Init
public import Mathlib.Tactic.ContinuousFunctionalCalculus
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.Linarith.Frontend
public import Mathlib.Tactic.LinearCombination
public import Mathlib.Tactic.NoncommRing
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.GCD
public import Mathlib.Tactic.NormNum.OfScientific
public import Mathlib.Tactic.Positivity.Finset
public import Mathlib.Tactic.Ring.RingNF

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

namespace CFSG.FeitThompson

open _root_.Subgroup Pointwise

universe u

variable {X : Type u} [Group X] {q : ℕ} {S K Z D : Subgroup X}

theorem isNilpotent_quotient_subgroupOf_of_sup_eq {N S D : Subgroup X} [N.Normal]
    (hD : Group.IsNilpotent ↥D) (hDS : D ≤ S) (hsup : N ⊔ D = S) :
    Group.IsNilpotent (↥S ⧸ N.subgroupOf S) := by
  have := hD
  refine Group.nilpotent_of_surjective
    ((QuotientGroup.mk' (N.subgroupOf S)).comp (Subgroup.inclusion hDS)) ?_
  intro x
  induction x using QuotientGroup.induction_on with
  | _ s =>
    have hs : (s : X) ∈ ((N ⊔ D : Subgroup X) : Set X) := by rw [hsup]; exact s.2
    rw [Subgroup.coe_mul_of_right_le_normalizer_left N D (le_normalizer_of_normal D N),
      Set.mem_mul] at hs
    obtain ⟨n, hn, d, hd, hnd⟩ := hs
    refine ⟨⟨d, hd⟩, ?_⟩
    have hmem : (⟨d, hDS hd⟩ : ↥S)⁻¹ * s ∈ N.subgroupOf S := by
      rw [Subgroup.mem_subgroupOf]
      change ((⟨d, hDS hd⟩ : ↥S)⁻¹ * s : X) ∈ N
      have heq : ((⟨d, hDS hd⟩ : ↥S)⁻¹ * s : X) = d⁻¹ * n * d := by
        simp only [Subgroup.coe_inv, ← hnd]
        group
      rw [heq]
      simpa using ‹N.Normal›.conj_mem n hn d⁻¹
    change (QuotientGroup.mk (Subgroup.inclusion hDS ⟨d, hd⟩) : ↥S ⧸ N.subgroupOf S)
      = QuotientGroup.mk s
    exact QuotientGroup.eq.2 hmem

theorem fittingRaw_le_sup_centralizer_of_isHallPiSubgroup [Finite X] {π : Set ℕ} {N : Subgroup X}
    (hN : N.Normal) (hnil : Group.IsNilpotent ↥N) (hHall : IsHallPiSubgroup π N) :
    fittingRaw X ≤ N ⊔ centralizer (N : Set X) := by
  have := hnil
  have hFN : (fittingRaw ↥N).map N.subtype = N := by
    rw [fittingRaw_eq_top_of_isNilpotent ↥N, ← MonoidHom.range_eq_map, N.range_subtype]
  have hπ : fittingPiPart π X = N := by
    rw [← map_subtype_fittingRaw_eq_fittingPiPart hN hHall, hFN]
  have hcomm : fittingPiPart πᶜ X ≤ centralizer (N : Set X) := by
    rw [← hπ, ← Subgroup.commutator_eq_bot_iff_le_centralizer, Subgroup.commutator_comm,
      commutator_fittingPiPart_compl]
  rw [← fittingPiPart_sup_compl π X, hπ]
  exact sup_le_sup_left hcomm N

theorem fittingRaw_le_hallCore_sup_centralizer [Finite X] :
    fittingRaw X ≤ hallCore X ⊔ centralizer ((hallCore X : Subgroup X) : Set X) :=
  fittingRaw_le_sup_centralizer_of_isHallPiSubgroup hallCore_normal hallCore_isNilpotent
    (isHallSubgroup_iff_isHallPiSubgroup.1 isHallSubgroup_hallCore)

theorem coe_hallCore_sup_centralizer_hallCore :
    ((hallCore X ⊔ centralizer ((hallCore X : Subgroup X) : Set X) : Subgroup X) : Set X)
      = (hallCore X : Set X) * (centralizer ((hallCore X : Subgroup X) : Set X) : Set X) :=
  Subgroup.coe_mul_of_right_le_normalizer_left _ _ (le_normalizer_of_normal _ _)

namespace IsCommonPrimeFixedSetup

variable (h : IsCommonPrimeFixedSetup X q S K Z) (hDS : D ≤ S)
  (hDhall : IsHallSubgroup ({q}ᶜ : Set ℕ) (D.subgroupOf S))
  (hDK : K ≤ normalizer (D : Set X))

include h

theorem bot_lt_hallCore :
    haveI := h.finite
    ⊥ < hallCore X := by
  have := h.finite
  exact lt_of_lt_of_le h.bot_lt_pCoreIn h.pCoreIn_le_hallCore

include hDS hDhall hDK

theorem isPrimeFixedSectionSetup :
    haveI := h.finite
    IsPrimeFixedSectionSetup X q (pCoreIn q S) D K Z := by
  have := h.finite
  have hQS : pCoreIn q S ≤ S := pCoreIn_le q S
  have hZ : Z = pCoreIn q S ⊓ centralizer (K : Set X) :=
    le_antisymm (le_inf h.Z_le_pCoreIn (h.Z_eq.le.trans inf_le_right))
      ((inf_le_inf_right _ hQS).trans h.Z_eq.ge)
  exact
  { prime := h.prime
    odd_natCard := h.odd_natCard
    isSolvable := h.isSolvable
    normal_Q := h.normal_pCoreIn
    isPGroup_Q := h.isPGroup_pCoreIn
    coe_mul_coe := Subgroup.IsComplement.mul_eq (h.isComplement'_pCoreIn_sup hDS hDhall hDK)
    inf_Q_sup := disjoint_iff.1 (h.isComplement'_pCoreIn_sup hDS hDhall hDK).disjoint
    normal_D := IsCommonPrimeFixedSetup.normal_subgroupOf_sup hDK
    inf_D_K := h.inf_D_K_eq_bot hDS
    coprime_Q := h.coprime_natCard_pCoreIn_sup hDS hDhall hDK
    coprime_D_K := Nat.Coprime.coprime_dvd_left (Subgroup.card_dvd_of_le hDS) h.coprime
    D_ne_bot := h.ne_bot_of_isHallSubgroup hDS hDhall
    K_ne_bot := h.K_ne_bot
    inf_centralizer_D := fun k hk hk1 => h.inf_centralizer_eq_bot_of_mem hDS hDhall k hk hk1
    inf_centralizer_Q := fun k hk hk1 => h.inf_pCoreIn_centralizer_eq k hk hk1
    Z_eq := hZ
    natCard_Z := h.natCard_Z }

theorem fittingRaw_eq_pCoreIn_sup_centralizer :
    haveI := h.finite
    fittingRaw X = pCoreIn q S ⊔ centralizer ((pCoreIn q S : Subgroup X) : Set X) := by
  have := h.finite
  exact (h.isPrimeFixedSectionSetup hDS hDhall hDK).fittingRaw_eq_sup_centralizer_Q
    (h.inf_centralizer_lt_pCoreIn hDS hDhall) (h.isNilpotent_of_isHallSubgroup hDS hDhall)

theorem fittingRaw_le_S :
    haveI := h.finite
    fittingRaw X ≤ S := by
  have := h.finite
  have hle := (h.isPrimeFixedSectionSetup hDS hDhall hDK).fittingRaw_le_sup_Q_D
    (h.inf_centralizer_lt_pCoreIn hDS hDhall) (h.isNilpotent_of_isHallSubgroup hDS hDhall)
  rwa [h.sup_pCoreIn_eq' hDS hDhall] at hle

theorem commutator_S_le_fittingRaw :
    haveI := h.finite
    ⁅S, S⁆ ≤ fittingRaw X := by
  have := h.finite
  have hle := (h.isPrimeFixedSectionSetup hDS hDhall hDK).commutator_sup_Q_D_le_fittingRaw
    (h.inf_centralizer_lt_pCoreIn hDS hDhall) (h.isNilpotent_of_isHallSubgroup hDS hDhall)
  rwa [h.sup_pCoreIn_eq' hDS hDhall] at hle

theorem hallCore_le_S :
    haveI := h.finite
    hallCore X ≤ S := by
  have := h.finite
  exact hallCore_le_fittingRaw.trans (h.fittingRaw_le_S hDS hDhall hDK)

theorem hallCore_sup_eq :
    haveI := h.finite
    hallCore X ⊔ D = S := by
  have := h.finite
  refine le_antisymm (sup_le (h.hallCore_le_S hDS hDhall hDK) hDS) ?_
  rw [← h.sup_pCoreIn_eq' hDS hDhall]
  exact sup_le_sup_right h.pCoreIn_le_hallCore D

theorem isNilpotent_quotient_hallCore :
    haveI := h.finite
    Group.IsNilpotent (↥S ⧸ (hallCore X).subgroupOf S) := by
  have := h.finite
  exact isNilpotent_quotient_subgroupOf_of_sup_eq (h.isNilpotent_of_isHallSubgroup hDS hDhall)
    hDS (h.hallCore_sup_eq hDS hDhall hDK)

theorem fittingRaw_eq_hallCore_sup_centralizer :
    haveI := h.finite
    fittingRaw X = hallCore X ⊔ centralizer ((hallCore X : Subgroup X) : Set X) := by
  have := h.finite
  refine le_antisymm fittingRaw_le_hallCore_sup_centralizer (sup_le hallCore_le_fittingRaw ?_)
  rw [h.fittingRaw_eq_pCoreIn_sup_centralizer hDS hDhall hDK]
  exact le_sup_of_le_right (Subgroup.centralizer_le (by exact_mod_cast h.pCoreIn_le_hallCore))

end IsCommonPrimeFixedSetup

theorem common_prime_fixed_hall_core_quotient {X : Type u} [Group X] {q : ℕ}
    {S K Z D : Subgroup X} (h : IsCommonPrimeFixedSetup X q S K Z) (hDS : D ≤ S)
    (hDhall : IsHallSubgroup ({q}ᶜ : Set ℕ) (D.subgroupOf S))
    (hDK : K ≤ Subgroup.normalizer (D : Set X)) :
    haveI := h.finite
    ⊥ < hallCore X ∧ hallCore X ≤ S ∧
      Group.IsNilpotent (↥S ⧸ (hallCore X).subgroupOf S) ∧
      ⁅S, S⁆ ≤ fittingRaw X ∧
      fittingRaw X = hallCore X ⊔ Subgroup.centralizer ((hallCore X : Subgroup X) : Set X) ∧
      fittingRaw X ≤ S :=
  haveI := h.finite
  ⟨h.bot_lt_hallCore, h.hallCore_le_S hDS hDhall hDK,
    h.isNilpotent_quotient_hallCore hDS hDhall hDK, h.commutator_S_le_fittingRaw hDS hDhall hDK,
    h.fittingRaw_eq_hallCore_sup_centralizer hDS hDhall hDK, h.fittingRaw_le_S hDS hDhall hDK⟩

end CFSG.FeitThompson
