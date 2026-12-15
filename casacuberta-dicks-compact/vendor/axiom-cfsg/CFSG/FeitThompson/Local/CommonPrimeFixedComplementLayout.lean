/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/Local/CommonPrimeFixedComplementLayout.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.AdmissibleCoprimeActionQuadruple
public import CFSG.FeitThompson.Definitions.ElementActingQuadraticallyOnAGroup
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Foundations.FittingCharacteristicNilpotent
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.PGroupNilpotent
public import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.ChiefFactorCentralizationCentralSeries
public import CFSG.FeitThompson.Local.ChiefFactorIrreducibleModule
public import CFSG.FeitThompson.Local.ClassTwoPrimeTorsionCharacteristic
public import CFSG.FeitThompson.Local.CommonPrimeFixedNormalSylow
public import CFSG.FeitThompson.Local.CoprimeDisplacementFixedInDerived
public import CFSG.FeitThompson.Local.FittingModuleFaithfulAction
public import CFSG.FeitThompson.Local.FrattiniQuotientAutomorphismKernelPGroup
public import CFSG.FeitThompson.Local.FrattiniQuotientPPowerElementaryAbelian
public import CFSG.FeitThompson.Local.InvariantHallPiSubgroupExtension
public import CFSG.FeitThompson.Local.MinimalPrimeCentralizerCounterexample
public import CFSG.FeitThompson.Local.MixedFittingCentralizerPrimeSupport
public import CFSG.FeitThompson.Local.PLengthOneNormalSeries
public import CFSG.FeitThompson.Local.PiCoreLargestNormalSubgroup
public import CFSG.FeitThompson.Local.PrimeActionChiefFactorsBelowFitting
public import CFSG.FeitThompson.Local.PrimeCentralizerSpecialFixedLine
public import CFSG.FeitThompson.Local.PrimeFixedMinimalQuotient
public import CFSG.FeitThompson.Local.PrimeFixedSectionExtension
public import CFSG.FeitThompson.Local.RankTwoSectionChiefFactorCentralization
public import CFSG.FeitThompson.Local.ReducedKernelExponentPrimeSpecial
import CFSG.FeitThompson.OddOrder.CommutingSubgroupsJoinProduct
public import CFSG.FeitThompson.OddOrder.RankTwoKernelSmallerComplementPrimes
public import CFSG.FeitThompson.OddOrder.SemidirectReassociation
public import CFSG.FeitThompson.Representations.ComplementConjEndomorphismBasisOrbits
public import CFSG.FeitThompson.Representations.ExtraspecialAbelianNormalSqrtIndex
public import CFSG.FeitThompson.Representations.ExtraspecialQuotientAlternatingForm
public import CFSG.FeitThompson.Representations.MinimalActionPrimeGroupElementary
public import CFSG.FeitThompson.Representations.PrimeComplementNoFixedVectorCentralizes
public import CFSG.FeitThompson.Representations.ZeroFixedSpacePrimeComplementCentralizes
public import Mathlib.Algebra.BigOperators.Finprod
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.BigOperators.Ring.Finset
public import Mathlib.Algebra.CharP.Algebra
public import Mathlib.Algebra.CharP.CharAndCard
public import Mathlib.Algebra.DirectSum.LinearMap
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
public import Mathlib.LinearAlgebra.Eigenspace.Basic
public import Mathlib.LinearAlgebra.Eigenspace.Charpoly
public import Mathlib.LinearAlgebra.Eigenspace.Pi
public import Mathlib.LinearAlgebra.Eigenspace.Semisimple
public import Mathlib.LinearAlgebra.Eigenspace.Triangularizable
public import Mathlib.LinearAlgebra.Eigenspace.Zero
public import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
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

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open Pointwise _root_.Subgroup

universe u

variable {X : Type u} [Group X] {q : ℕ} {S K Z D : Subgroup X}

theorem exists_eq_pow_of_isPiNumber_singleton {q n : ℕ} (hn : n ≠ 0)
    (h : IsPiNumber ({q} : Set ℕ) n) : ∃ a, n = q ^ a :=
  ⟨n.primeFactorsList.length, Nat.eq_prime_pow_of_unique_prime_dvd hn
    (fun hd hdvd => isPiNumber_iff.1 h _ (Nat.mem_primeFactors.2 ⟨hd, hdvd, hn⟩))⟩

theorem not_dvd_of_isPiNumber_compl_singleton {q n : ℕ} (hq : q.Prime) (hn : n ≠ 0)
    (h : IsPiNumber ({q}ᶜ : Set ℕ) n) : ¬ q ∣ n :=
  fun hd => isPiNumber_iff.1 h q (Nat.mem_primeFactors.2 ⟨hq, hd, hn⟩) rfl

namespace IsCommonPrimeFixedSetup

variable (h : IsCommonPrimeFixedSetup X q S K Z)

include h

variable [Finite X]

theorem exists_isHallSubgroup_subgroupOf_le_normalizer :
    ∃ D : Subgroup X, D ≤ S ∧ IsHallSubgroup ({q}ᶜ : Set ℕ) (D.subgroupOf S) ∧
      K ≤ normalizer (D : Set X) := by
  have : Group.IsSolvable X := h.isSolvable
  have := h.normal_S
  obtain ⟨D, hDS, hDhall, -, hDK⟩ :=
    exists_isHallSubgroup_subgroupOf_ge_le_normalizer (K := S) (A := K) (R := ⊥)
      h.isComplement.sup_eq_top h.coprime ({q}ᶜ) bot_le (by simp) le_normalizer_of_normal
  exact ⟨D, hDS, hDhall, hDK⟩

theorem not_dvd_natCard_K : ¬ q ∣ Nat.card ↥K := fun hd =>
  h.prime.one_lt.ne' (Nat.eq_one_of_dvd_one (h.coprime ▸ Nat.dvd_gcd h.dvd_natCard_S hd))

theorem isNilpotent_pCoreIn : Group.IsNilpotent ↥(pCoreIn q S) :=
  isNilpotent_of_natCard_eq_prime_pow h.prime h.natCard_pCoreIn_eq_pow_factorization_S

theorem inf_pCoreIn_centralizer_eq (k : X) (hk : k ∈ K) (hk1 : k ≠ 1) :
    pCoreIn q S ⊓ centralizer ({k} : Set X) = Z := by
  rw [← inf_eq_left.2 (pCoreIn_le q S), inf_assoc, h.inf_centralizer_S k hk hk1,
    inf_eq_right.2 h.Z_le_pCoreIn]

section HallCompl

variable (hDS : D ≤ S) (hDhall : IsHallSubgroup ({q}ᶜ : Set ℕ) (D.subgroupOf S))

include hDS hDhall

theorem not_dvd_natCard_of_isHallSubgroup : ¬ q ∣ Nat.card ↥D := by
  refine not_dvd_of_isPiNumber_compl_singleton h.prime Nat.card_pos.ne' ?_
  have := hDhall.natCard
  rwa [Nat.card_eq_of_bijective _ (Subgroup.subgroupOfEquivOfLe hDS).bijective] at this

omit h hDS in
theorem exists_relIndex_eq_pow_of_isHallSubgroup : ∃ a, D.relIndex S = q ^ a := by
  refine exists_eq_pow_of_isPiNumber_singleton ?_ ?_
  · rw [← index_subgroupOf]; exact Subgroup.index_ne_zero_of_finite
  · have := hDhall.index
    rw [compl_compl, index_subgroupOf] at this
    exact this

theorem sup_pCoreIn_eq' : pCoreIn q S ⊔ D = S :=
  h.sup_pCoreIn_eq hDS (h.not_dvd_natCard_of_isHallSubgroup hDS hDhall)
    (exists_relIndex_eq_pow_of_isHallSubgroup hDhall)

theorem inf_pCoreIn_eq_bot' : pCoreIn q S ⊓ D = ⊥ :=
  h.inf_pCoreIn_eq_bot (h.not_dvd_natCard_of_isHallSubgroup hDS hDhall)


theorem natCard_mul_natCard_pCoreIn' : Nat.card ↥D * Nat.card ↥(pCoreIn q S) = Nat.card ↥S :=
  h.natCard_mul_natCard_pCoreIn hDS (h.not_dvd_natCard_of_isHallSubgroup hDS hDhall)
    (exists_relIndex_eq_pow_of_isHallSubgroup hDhall)

theorem isNilpotent_of_isHallSubgroup : Group.IsNilpotent ↥D :=
  h.isNilpotent_of_hallQCompl hDS (h.not_dvd_natCard_of_isHallSubgroup hDS hDhall)
    (exists_relIndex_eq_pow_of_isHallSubgroup hDhall)

theorem ne_bot_of_isHallSubgroup : D ≠ ⊥ := by
  intro hb
  refine h.not_isNilpotent_S ?_
  have hQS : pCoreIn q S = S := by
    have := h.sup_pCoreIn_eq' hDS hDhall
    rwa [hb, sup_bot_eq] at this
  have hc := h.natCard_pCoreIn_eq_pow_factorization_S
  rw [hQS] at hc
  exact isNilpotent_of_natCard_eq_prime_pow h.prime hc

theorem inf_centralizer_eq_bot_of_mem (k : X) (hk : k ∈ K) (hk1 : k ≠ 1) :
    D ⊓ centralizer ({k} : Set X) = ⊥ := by
  have hDZ : D ⊓ centralizer ({k} : Set X) ≤ pCoreIn q S ⊓ D := by
    refine le_inf (le_trans ?_ h.Z_le_pCoreIn) inf_le_left
    rw [← h.inf_centralizer_S k hk hk1]
    exact le_inf (inf_le_left.trans hDS) inf_le_right
  exact le_bot_iff.1 (hDZ.trans (h.inf_pCoreIn_eq_bot' hDS hDhall).le)

theorem inf_centralizer_lt_pCoreIn :
    pCoreIn q S ⊓ centralizer (D : Set X) < pCoreIn q S := by
  refine lt_of_le_of_ne inf_le_left fun heq => h.not_isNilpotent_S ?_
  have hQC : pCoreIn q S ≤ centralizer (D : Set X) := heq.ge.trans inf_le_right
  have hcomm : ∀ x ∈ pCoreIn q S, ∀ y ∈ D, Commute x y := fun x hx y hy =>
    (Subgroup.mem_centralizer_iff.1 (hQC hx) y hy).symm
  have hcoe := coe_sup_eq_mul_of_commute hcomm
  rw [h.sup_pCoreIn_eq' hDS hDhall] at hcoe
  have := h.isNilpotent_pCoreIn
  have := h.isNilpotent_of_isHallSubgroup hDS hDhall
  exact Group.nilpotent_of_mulEquiv
    (mulEquivProdOfCoeEqMul hcoe (h.inf_pCoreIn_eq_bot' hDS hDhall) hcomm)

section Invariant

variable (hDK : K ≤ normalizer (D : Set X))

include hDK

omit [Finite X] hDhall hDK in
theorem inf_D_K_eq_bot : D ⊓ K = ⊥ :=
  le_bot_iff.1 ((inf_le_inf_right K hDS).trans (disjoint_iff.1 h.isComplement.disjoint).le)

omit [Finite X] hDhall in
theorem natCard_sup_D_K : Nat.card ↥(D ⊔ K) = Nat.card ↥D * Nat.card ↥K :=
  natCard_sup_eq_mul_of_le_normalizer hDK (h.inf_D_K_eq_bot hDS)

omit hDhall in
theorem isComplement'_subgroupOf_sup :
    (D.subgroupOf (D ⊔ K)).IsComplement' (K.subgroupOf (D ⊔ K)) := by
  refine Subgroup.isComplement'_of_card_mul_and_disjoint ?_ ?_
  · rw [Nat.card_eq_of_bijective _ (Subgroup.subgroupOfEquivOfLe (le_sup_left (b := K))).bijective,
      Nat.card_eq_of_bijective _ (Subgroup.subgroupOfEquivOfLe (le_sup_right (a := D))).bijective]
    exact (h.natCard_sup_D_K hDS hDK).symm
  · have he : D.subgroupOf (D ⊔ K) ⊓ K.subgroupOf (D ⊔ K) = (D ⊓ K).subgroupOf (D ⊔ K) :=
      (Subgroup.comap_inf _ _ _).symm
    rw [disjoint_iff, he, h.inf_D_K_eq_bot hDS, Subgroup.bot_subgroupOf]

omit h [Finite X] hDS hDhall in
theorem normal_subgroupOf_sup : (D.subgroupOf (D ⊔ K)).Normal :=
  normal_subgroupOf_of_le_normalizer (sup_le Subgroup.le_normalizer hDK)

theorem coprime_natCard_pCoreIn_sup :
    (Nat.card ↥(pCoreIn q S)).Coprime (Nat.card ↥(D ⊔ K)) := by
  rw [h.natCard_pCoreIn_eq_pow_factorization_S, h.natCard_sup_D_K hDS hDK]
  refine Nat.Coprime.pow_left _ ((Nat.Prime.coprime_iff_not_dvd h.prime).2 fun hd => ?_)
  exact (h.prime.dvd_mul.1 hd).elim (h.not_dvd_natCard_of_isHallSubgroup hDS hDhall)
    h.not_dvd_natCard_K

theorem natCard_pCoreIn_mul_natCard_sup :
    Nat.card ↥(pCoreIn q S) * Nat.card ↥(D ⊔ K) = Nat.card X := by
  have h1 := h.natCard_mul_natCard_pCoreIn' hDS hDhall
  have h2 := h.isComplement.card_mul_card
  rw [h.natCard_sup_D_K hDS hDK, ← h2, ← h1]
  ring

theorem isComplement'_pCoreIn_sup : (pCoreIn q S).IsComplement' (D ⊔ K) := by
  refine Subgroup.isComplement'_of_card_mul_and_disjoint
    (h.natCard_pCoreIn_mul_natCard_sup hDS hDhall hDK) ?_
  rw [disjoint_iff]
  exact Subgroup.card_eq_one.1 (Nat.eq_one_of_dvd_coprimes
    (h.coprime_natCard_pCoreIn_sup hDS hDhall hDK)
    (Subgroup.card_dvd_of_le inf_le_left) (Subgroup.card_dvd_of_le inf_le_right))

omit hDS hDhall in
theorem le_normalizer_inf_centralizer :
    D ⊔ K ≤ normalizer ((pCoreIn q S ⊓ centralizer (D : Set X) : Subgroup X) : Set X) := by
  have := h.normal_pCoreIn
  refine le_trans (sup_le ?_ ?_) Subgroup.inf_normalizer_le_normalizer_inf
  · exact le_inf le_normalizer_of_normal
      (Subgroup.le_normalizer.trans (normalizer_le_normalizer_centralizer D))
  · exact le_inf le_normalizer_of_normal (hDK.trans (normalizer_le_normalizer_centralizer D))

end Invariant

end HallCompl

end IsCommonPrimeFixedSetup

theorem exists_hall_qCompl_normalized_by {X : Type u} [Group X] {q : ℕ} {S K Z : Subgroup X}
    (h : IsCommonPrimeFixedSetup X q S K Z) :
    haveI := h.finite
    ∃ D : Subgroup X, D ≤ S ∧ IsHallSubgroup ({q}ᶜ : Set ℕ) (D.subgroupOf S) ∧
      K ≤ Subgroup.normalizer (D : Set X) :=
  haveI := h.finite
  h.exists_isHallSubgroup_subgroupOf_le_normalizer

theorem common_prime_fixed_complement_layout {X : Type u} [Group X] {q : ℕ}
    {S K Z D : Subgroup X} (h : IsCommonPrimeFixedSetup X q S K Z) (hDS : D ≤ S)
    (hDhall : IsHallSubgroup ({q}ᶜ : Set ℕ) (D.subgroupOf S))
    (hDK : K ≤ Subgroup.normalizer (D : Set X)) :
    haveI := h.finite
    D ≠ ⊥ ∧ Group.IsNilpotent ↥D ∧
      (pCoreIn q S ⊔ D = S ∧ pCoreIn q S ⊓ D = ⊥) ∧
      (pCoreIn q S).IsComplement' (D ⊔ K) ∧
      (D.subgroupOf (D ⊔ K)).Normal ∧
      (D.subgroupOf (D ⊔ K)).IsComplement' (K.subgroupOf (D ⊔ K)) ∧
      (Nat.card ↥(pCoreIn q S)).Coprime (Nat.card ↥(D ⊔ K)) ∧
      (∀ k ∈ K, k ≠ 1 → D ⊓ Subgroup.centralizer ({k} : Set X) = ⊥) ∧
      (∀ k ∈ K, k ≠ 1 → pCoreIn q S ⊓ Subgroup.centralizer ({k} : Set X) = Z) ∧
      D ⊔ K ≤ Subgroup.normalizer
        ((pCoreIn q S ⊓ Subgroup.centralizer (D : Set X) : Subgroup X) : Set X) ∧
      pCoreIn q S ⊓ Subgroup.centralizer (D : Set X) < pCoreIn q S :=
  haveI := h.finite
  ⟨h.ne_bot_of_isHallSubgroup hDS hDhall, h.isNilpotent_of_isHallSubgroup hDS hDhall,
    ⟨h.sup_pCoreIn_eq' hDS hDhall, h.inf_pCoreIn_eq_bot' hDS hDhall⟩,
    h.isComplement'_pCoreIn_sup hDS hDhall hDK,
    IsCommonPrimeFixedSetup.normal_subgroupOf_sup hDK,
    h.isComplement'_subgroupOf_sup hDS hDK,
    h.coprime_natCard_pCoreIn_sup hDS hDhall hDK,
    fun k hk hk1 => h.inf_centralizer_eq_bot_of_mem hDS hDhall k hk hk1,
    fun k hk hk1 => h.inf_pCoreIn_centralizer_eq k hk hk1,
    h.le_normalizer_inf_centralizer hDK,
    h.inf_centralizer_lt_pCoreIn hDS hDhall⟩

end

end CFSG.FeitThompson
