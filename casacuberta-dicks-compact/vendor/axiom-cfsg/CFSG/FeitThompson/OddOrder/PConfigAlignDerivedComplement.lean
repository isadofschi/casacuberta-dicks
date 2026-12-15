/-
From AxiomMath/CFSG (https://github.com/AxiomMath/CFSG), commit 965a077, file `CFSG/FeitThompson/OddOrder/PConfigAlignDerivedComplement.lean`.
Copyright the AxiomMath/CFSG authors. Released under Apache 2.0 license as described in the file
vendor/axiom-cfsg/LICENSE.
Modified for cd-compact: imports pruned; other changes are marked `-- VENDOR:`.
-/
module
-- VENDOR: `open Subgroup` → `open _root_.Subgroup` (inside `namespace CFSG.FeitThompson` it meant `CFSG.FeitThompson.Subgroup` only).

public import CFSG.FeitThompson.Definitions.LocalTypesIIThroughV
public import CFSG.FeitThompson.Definitions.NormalSylowHallCore
public import CFSG.FeitThompson.Definitions.TheWitnessedPConfiguration
import CFSG.FeitThompson.Foundations.CoprimeAbelianComplementsConjugate
public import CFSG.FeitThompson.Foundations.HallContainsNormalPrimeSupport
import CFSG.FeitThompson.Foundations.QuotientActsOnAbelianNormal
import CFSG.FeitThompson.Foundations.SolvableGroupElemAbelianMinNormal
import CFSG.FeitThompson.Foundations.SolvableHallConjugacy
import CFSG.FeitThompson.Foundations.SubgroupProductQuotient
public import CFSG.FeitThompson.Local.HallCoreLargestNilpotentNormalHall
import CFSG.FeitThompson.OddOrder.LocalTypesConjugationInvariant
public import Mathlib.Algebra.BigOperators.GroupWithZero.Action
public import Mathlib.Algebra.Field.ZMod
public import Mathlib.Algebra.Group.Pointwise.Set.Basic
public import Mathlib.Algebra.Group.Pointwise.Set.Card
public import Mathlib.Algebra.Group.Subgroup.Basic
public import Mathlib.Algebra.Group.Subgroup.Lattice
public import Mathlib.Algebra.Group.Subgroup.Pointwise
public import Mathlib.Algebra.Group.Subgroup.ZPowers.Basic
public import Mathlib.Algebra.Module.ZMod
public import Mathlib.Algebra.Order.Ring.Abs
public import Mathlib.Basic.Finite.Defs
public import Mathlib.Data.Nat.Prime.Defs
public import Mathlib.Data.Nat.Totient
public import Mathlib.Data.Rat.Cast.Order
public import Mathlib.Data.Rat.Floor
public import Mathlib.Data.Set.Card
public import Mathlib.Data.SetLike.Fintype
public import Mathlib.Data.ZMod.Basic
public import Mathlib.FieldTheory.Finiteness
public import Mathlib.GroupTheory.Commutator.Basic
public import Mathlib.GroupTheory.Complement
public import Mathlib.GroupTheory.Coset.Card
public import Mathlib.GroupTheory.GroupAction.ConjAct
public import Mathlib.GroupTheory.GroupAction.Defs
public import Mathlib.GroupTheory.GroupAction.Hom
public import Mathlib.GroupTheory.Index
public import Mathlib.GroupTheory.IsPerfect
public import Mathlib.GroupTheory.Nilpotent
public import Mathlib.GroupTheory.NoncommCoprod
public import Mathlib.GroupTheory.OrderOfElement
public import Mathlib.GroupTheory.PGroup
public import Mathlib.GroupTheory.QuotientGroup.Basic
public import Mathlib.GroupTheory.QuotientGroup.Defs
public import Mathlib.GroupTheory.SemidirectProduct
public import Mathlib.GroupTheory.Solvable
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Basic
public import Mathlib.GroupTheory.SpecificGroups.Cyclic.Subgroup
public import Mathlib.GroupTheory.Subgroup.Centralizer
public import Mathlib.GroupTheory.Subgroup.Simple
public import Mathlib.GroupTheory.Sylow
public import Mathlib.LinearAlgebra.FreeModule.PID
public import Mathlib.Order.Atoms
public import Mathlib.Order.CompletePartialOrder
public import Mathlib.Order.Setoid.Partition
public import Mathlib.RepresentationTheory.Homological.GroupCohomology.LowDegree
public import Mathlib.RingTheory.Flat.FaithfullyFlat.Basic
public import Mathlib.RingTheory.Flat.TorsionFree
public import Mathlib.RingTheory.SimpleRing.Principal
public import Mathlib.SetTheory.Cardinal.Finite
public import Mathlib.Tactic.Abel
public import Mathlib.Tactic.Group
public import Mathlib.Tactic.NormNum.Abs
public import Mathlib.Tactic.NormNum.DivMod
public import Mathlib.Tactic.NormNum.OfScientific

namespace CFSG.FeitThompson

public section

set_option autoImplicit true
set_option maxSynthPendingDepth 3

open _root_.Subgroup Pointwise

variable {G : Type*} [Group G]

theorem isComplement'_subgroupOf_commutator_of_sup_of_disjoint {M W : Subgroup G}
    (hsup : ⁅M, M⁆ ⊔ W = M) (hdisj : Disjoint (⁅M, M⁆ : Subgroup G) W) :
    ((⁅M, M⁆ : Subgroup G).subgroupOf M).IsComplement' (W.subgroupOf M) := by
  have hWM : W ≤ M := hsup ▸ le_sup_right
  have := normal_subgroupOf_commutator_self M
  refine (isComplement'_of_sup_eq_top_of_inf_eq_bot ?_ ?_).symm
  · rw [← Subgroup.subgroupOf_sup (Subgroup.commutator_le_self M) hWM, hsup,
      Subgroup.subgroupOf_self]
  · rw [Subgroup.subgroupOf, Subgroup.subgroupOf, ← Subgroup.comap_inf, disjoint_iff.1 hdisj]
    simp

private theorem natCard_subgroupOf_eq_of_le {H K : Subgroup G} (h : H ≤ K) :
    Nat.card (H.subgroupOf K) = Nat.card H :=
  Nat.card_congr (Subgroup.subgroupOfEquivOfLe h).toEquiv

theorem relIndex_eq_natCard_commutator_of_sup_of_disjoint {M W : Subgroup G}
    (hsup : ⁅M, M⁆ ⊔ W = M) (hdisj : Disjoint (⁅M, M⁆ : Subgroup G) W) :
    W.relIndex M = Nat.card (⁅M, M⁆ : Subgroup G) := by
  have h := (isComplement'_subgroupOf_commutator_of_sup_of_disjoint hsup hdisj).index_eq_card
  rwa [natCard_subgroupOf_eq_of_le (Subgroup.commutator_le_self M)] at h

theorem natCard_eq_mul_of_sup_of_disjoint {M W : Subgroup G}
    (hsup : ⁅M, M⁆ ⊔ W = M) (hdisj : Disjoint (⁅M, M⁆ : Subgroup G) W) :
    Nat.card M = Nat.card (⁅M, M⁆ : Subgroup G) * Nat.card W := by
  have hWM : W ≤ M := hsup ▸ le_sup_right
  have h := (isComplement'_subgroupOf_commutator_of_sup_of_disjoint hsup hdisj).card_mul_card
  rwa [natCard_subgroupOf_eq_of_le (Subgroup.commutator_le_self M),
    natCard_subgroupOf_eq_of_le hWM, eq_comm] at h

theorem isHallSubgroup_subgroupOf_primeFactors {M W : Subgroup G} (hWM : W ≤ M)
    (h : (Nat.card W).Coprime (W.relIndex M)) :
    IsHallSubgroup ((Nat.card W).primeFactors : Set ℕ) (W.subgroupOf M) := by
  rw [isHallSubgroup_iff]
  refine ⟨?_, ?_⟩
  · rw [isPiNumber_iff, natCard_subgroupOf_eq_of_le hWM]
    exact fun p hp => hp
  · rw [isPiNumber_iff]
    intro p hp
    have hp1 : p ∣ W.relIndex M := Nat.dvd_of_mem_primeFactors hp
    simp only [Set.mem_compl_iff, Finset.mem_coe]
    intro hmem
    exact (Nat.prime_of_mem_primeFactors hp).one_lt.ne'
      (Nat.eq_one_of_dvd_one (h ▸ Nat.dvd_gcd (Nat.dvd_of_mem_primeFactors hmem) hp1))

theorem map_conj_eq_of_map_conj_subgroupOf {M A B : Subgroup G} (hA : A ≤ M) (hB : B ≤ M)
    {g : M} (h : (A.subgroupOf M).map ((MulAut.conj g : M ≃* M) : M →* M) = B.subgroupOf M) :
    A.map ((MulAut.conj (g : G) : G ≃* G) : G →* G) = B := by
  have hcomp : (M.subtype).comp ((MulAut.conj g : M ≃* M) : M →* M)
      = ((MulAut.conj (g : G) : G ≃* G) : G →* G).comp M.subtype := by
    ext x; simp [MulAut.conj_apply]
  have hmap := congrArg (fun S : Subgroup M => S.map M.subtype) h
  simp only [Subgroup.map_map, hcomp] at hmap
  rwa [← Subgroup.map_map, Subgroup.subgroupOf_map_subtype, Subgroup.subgroupOf_map_subtype,
    inf_eq_left.2 hA, inf_eq_left.2 hB] at hmap

variable [Finite G]

theorem exists_mem_map_conj_eq_and_isWitnessedPConfiguration
    {M E₀ V₁ V₂ W₁ : Subgroup G} [Group.IsSolvable M]
    (hc : IsWitnessedPConfiguration M E₀ V₁ V₂)
    (hsup : ⁅M, M⁆ ⊔ W₁ = M) (hdisj : Disjoint (⁅M, M⁆ : Subgroup G) W₁) :
    ∃ y ∈ M, V₁.map (MulAut.conj y⁻¹ : G →* G) = W₁ ∧
      IsWitnessedPConfiguration M (E₀.map (MulAut.conj y⁻¹ : G →* G)) W₁
        (V₂.map (MulAut.conj y⁻¹ : G →* G)) := by
  have hWM : W₁ ≤ M := hsup ▸ le_sup_right
  have hcard : Nat.card W₁ = Nat.card V₁ :=
    Nat.eq_of_mul_eq_mul_left (Nat.card_pos (α := (⁅M, M⁆ : Subgroup G)))
      ((natCard_eq_mul_of_sup_of_disjoint hsup hdisj).symm.trans hc.natCard_M_eq)
  have hidx : W₁.relIndex M = V₁.relIndex M := by
    rw [relIndex_eq_natCard_commutator_of_sup_of_disjoint hsup hdisj,
      hc.relIndex_W₁_eq_natCard_commutator]
  have hWhall : (Nat.card W₁).Coprime (W₁.relIndex M) := by
    rw [hcard, hidx]; exact hc.hall_W₁
  obtain ⟨g, hg⟩ := exists_map_conj_eq_of_isHallSubgroup
    (isHallSubgroup_subgroupOf_primeFactors hc.le_M_W₁ hc.hall_W₁)
    (hcard ▸ isHallSubgroup_subgroupOf_primeFactors hWM hWhall)
  have hmap : V₁.map ((MulAut.conj (g : G) : G ≃* G) : G →* G) = W₁ :=
    map_conj_eq_of_map_conj_subgroupOf hc.le_M_W₁ hWM hg
  have hconj := hc.conj (g : G)⁻¹
  rw [inv_inv, show M.map (MulAut.conj (g : G) : G →* G) = M from
    Subgroup.conj_smul_eq_self_of_mem g.2, hmap] at hconj
  exact ⟨(g : G)⁻¹, inv_mem g.2, by rw [inv_inv]; exact hmap, by rw [inv_inv]; exact hconj⟩

theorem exists_map_conj_eq_of_ambient_hypotheses (_hsimple : IsSimpleGroup G)
    (_hna : ¬ IsMulCommutative G) (_hodd : Odd (Nat.card G))
    (hsolv : ∀ K : Subgroup G, K ≠ ⊤ → Group.IsSolvable K) {M E₀ V₁ V₂ W₁ : Subgroup G}
    (_hM : IsCoatom M) (hc : IsWitnessedPConfiguration M E₀ V₁ V₂)
    (_hW₁M : W₁ ≤ M) (hsup : ⁅M, M⁆ ⊔ W₁ = M) (hdisj : Disjoint (⁅M, M⁆ : Subgroup G) W₁) :
    ∃ y ∈ M, V₁.map (MulAut.conj y⁻¹ : G →* G) = W₁ ∧
      IsWitnessedPConfiguration M (E₀.map (MulAut.conj y⁻¹ : G →* G)) W₁
        (V₂.map (MulAut.conj y⁻¹ : G →* G)) :=
  have := hsolv M hc.lt_top.ne
  exists_mem_map_conj_eq_and_isWitnessedPConfiguration hc hsup hdisj

theorem eq_of_isWitnessedPConfiguration_of_map_conj
    {M E₀ V₁ V₂ E W₁ W₂ : Subgroup G} [Group.IsSolvable M]
    (hc : IsWitnessedPConfiguration M E₀ V₁ V₂) (hc' : IsWitnessedPConfiguration M E W₁ W₂)
    (hsup : ⁅M, M⁆ ⊔ W₁ = M) (hdisj : Disjoint (⁅M, M⁆ : Subgroup G) W₁) :
    ∃ y ∈ M, V₁.map (MulAut.conj y⁻¹ : G →* G) = W₁ ∧
      V₂.map (MulAut.conj y⁻¹ : G →* G) = W₂ := by
  obtain ⟨y, hyM, hy₁, hy⟩ := exists_mem_map_conj_eq_and_isWitnessedPConfiguration hc hsup hdisj
  exact ⟨y, hyM, hy₁, hy.eq_of_eq_W₁ hc'⟩

theorem exists_mem_map_conj_eq_and_isPConfigurationIIToIV
    {M E₀ V₁ V₂ W₁ : Subgroup G} [Group.IsSolvable M]
    (hc : IsPConfigurationIIToIV M E₀ V₁ V₂)
    (hsup : ⁅M, M⁆ ⊔ W₁ = M) (hdisj : Disjoint (⁅M, M⁆ : Subgroup G) W₁) :
    ∃ y ∈ M, V₁.map (MulAut.conj y⁻¹ : G →* G) = W₁ ∧
      IsPConfigurationIIToIV M (E₀.map (MulAut.conj y⁻¹ : G →* G)) W₁
        (V₂.map (MulAut.conj y⁻¹ : G →* G)) := by
  obtain ⟨y, hyM, hy₁, hy⟩ := exists_mem_map_conj_eq_and_isWitnessedPConfiguration
    hc.isWitnessedPConfiguration hsup hdisj
  refine ⟨y, hyM, hy₁, hy, ?_, hc.isTIWithNormalizer_fittingRawSharp⟩
  rw [← hy₁, Subgroup.card_map_of_injective (MulAut.conj y⁻¹ : G ≃* G).injective]
  exact hc.prime_natCard_W₁

end

end CFSG.FeitThompson
