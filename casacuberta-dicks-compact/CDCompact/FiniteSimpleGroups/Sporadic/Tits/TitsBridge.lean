/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Tits.TitsGen
import CDCompact.FiniteSimpleGroups.Data.SporadicData
import CFSG.LieType.Chevalley.PerfectSimpleRoot
import CFSG.RankThree.PartTwo.Census.Carrier.ReeF4Index

/-!
# The Tits group as `D = [F, F]`, `F = ²F₄(2)`

Let `F = reeFixed ReeTag.F4 K 0` (`|K| = 2`) and `D = [F, F]` (`titsD`).
* `center_titsD_eq_bot`: `Z(D) = 1` (`Z(D)` is normalized by `D`, so by AxiomMath's
  `TitsData.eq_bot_or_eq_of_le` it is `1` or `D`, and `D` is nonabelian).
* `nonempty_titsGroup_equiv`, `titsEquiv`: TauCeti's carrier `TitsGroup = titsIndex.Group` is
  `≅ D`. TauCeti's carrier is `DerivedCentralQuotient` of the fixed points of its Steinberg
  endomorphism, which AxiomMath identifies with `D ⧸ Z(D)` for `K` the TauCeti fixed field
  (`nonempty_candidate_equiv_tits`); then `Z(D) = 1`.
* `normal_of_closure_eq_top`: a subgroup of a finite group whose conjugates by a generating set
  lie in it is normal.
* `closure_range_eq_top_of_conj`: a nontrivial family in `D` whose generated subgroup is
  stable under conjugation by `g₀, g₁, z₁, z₂` generates `D` (`TitsGen`, then `le_of_normal`).
-/

noncomputable section

namespace CDCompact.Tits

open CFSG.Blueprint.Chevalley CFSG.LieType.Chevalley CFSG.LieType.Ree CFSG.LieType.Simplicity

/-! ### Normality from generators -/

/-- In a finite group, a subgroup is normal as soon as its conjugates by the elements of a
generating set lie in it. -/
theorem normal_of_closure_eq_top {G : Type*} [Group G] [Finite G] {H : Subgroup G} {S : Set G}
    (hS : Subgroup.closure S = ⊤) (hconj : ∀ s ∈ S, ∀ h ∈ H, s * h * s⁻¹ ∈ H) : H.Normal := by
  have htop : Subgroup.normalizer (H : Set G) = ⊤ := by
    rw [eq_top_iff, ← hS, Subgroup.closure_le]
    intro s hs
    exact Subgroup.mem_normalizer_fintype (hconj s hs)
  exact Subgroup.normalizer_eq_top_iff.1 htop

/-! ### `D = [F, F]` -/

section General

variable (K : Type) [Field K] [Finite K] [CharP K ReeTag.F4.prime]

/-- `D = [F, F]`, `F = reeFixed ReeTag.F4 K 0`; for `|K| = 2` this is the Tits group. -/
abbrev titsD : Subgroup (reeFixed ReeTag.F4 K 0) := commutator (reeFixed ReeTag.F4 K 0)

instance finite_reeFixed : Finite (reeFixed ReeTag.F4 K 0) := by
  have := generated_group_finite ReeTag.F4.tag K
  infer_instance

instance finite_titsD : Finite (titsD K) := inferInstance

variable {K}

/-- **`Z([F, F]) = 1`** for `F = ²F₄(2)`. -/
theorem center_titsD_eq_bot (hK : Nat.card K = 2) : Subgroup.center (titsD K) = ⊥ := by
  set D := titsD K
  set T := titsData K hK
  set M : Subgroup (reeFixed ReeTag.F4 K 0) := (Subgroup.center D).map D.subtype
  have hMD : M ≤ D := Subgroup.map_subtype_le _
  have hMn : ∀ d ∈ D, ∀ m ∈ M, d * m * d⁻¹ ∈ M := by
    rintro d hd _ ⟨c, hc, rfl⟩
    refine ⟨c, hc, ?_⟩
    have h' := congrArg Subtype.val (Subgroup.mem_center_iff.1 hc ⟨d, hd⟩)
    simp only [Subgroup.coe_mul] at h'
    simp only [Subgroup.coe_subtype]
    rw [h', mul_inv_cancel_right]
  rcases T.eq_bot_or_eq_of_le hK M hMD hMn with h | h
  · exact (Subgroup.map_eq_bot_iff_of_injective _ (Subgroup.subtype_injective _)).1 h
  · exfalso
    obtain ⟨x, hx, y, hy, hxy⟩ := T.nonabelian
    have hxM : x ∈ M := by rw [h]; exact hx
    obtain ⟨c, hc, rfl⟩ := hxM
    apply hxy
    exact (congrArg Subtype.val (Subgroup.mem_center_iff.1 hc ⟨y, hy⟩)).symm

/-- **Generation of `D` from conjugation-stability.** A family `x` in `D = [F, F]`, not all `1`,
whose generated subgroup of `F` is stable under conjugation by `g₀, g₁, z₁, z₂`, generates `D`. -/
theorem closure_range_eq_top_of_conj {ι : Type*} (hK : Nat.card K = 2) (x : ι → titsD K)
    (hconj : ∀ s ∈ titsGens K, ∀ i, s * (x i : reeFixed ReeTag.F4 K 0) * s⁻¹ ∈
      Subgroup.closure (Set.range fun i => (x i : reeFixed ReeTag.F4 K 0)))
    (hne : ∃ i, x i ≠ 1) :
    Subgroup.closure (Set.range x) = ⊤ := by
  set M := Subgroup.closure (Set.range fun i => (x i : reeFixed ReeTag.F4 K 0))
  have hMs : ∀ s ∈ titsGens K, ∀ m ∈ M, s * m * s⁻¹ ∈ M := by
    intro s hs m hm
    have hle : M ≤ M.comap (MulAut.conj s).toMonoidHom := by
      rw [Subgroup.closure_le]
      rintro _ ⟨i, rfl⟩
      exact hconj s hs i
    exact hle hm
  have hMn : M.Normal := normal_of_closure_eq_top (closure_titsGens_eq_top hK) hMs
  have hmap : M = (Subgroup.closure (Set.range x)).map (titsD K).subtype := by
    rw [MonoidHom.map_closure, ← Set.range_comp]
    rfl
  rcases (titsData K hK).le_of_normal hK M with h | h
  · exfalso
    obtain ⟨i, hi⟩ := hne
    apply hi
    have hxi : (x i : reeFixed ReeTag.F4 K 0) ∈ M := Subgroup.subset_closure ⟨i, rfl⟩
    rw [h, Subgroup.mem_bot] at hxi
    exact Subtype.ext hxi
  · rw [eq_top_iff]
    intro d _
    have hd : (d : reeFixed ReeTag.F4 K 0) ∈ M := h d.2
    rw [hmap] at hd
    obtain ⟨e, he, hed⟩ := hd
    rwa [Subtype.ext hed] at he

end General

/-! ### TauCeti's carrier -/

/-- The field of TauCeti's Tits index (`card_titsField : Nat.card titsField = 2`). -/
abbrev titsField : Type := (TauCeti.TitsLieIndex.of).1.fixedField

instance finite_titsField : Finite titsField := by
  have h : ∀ d : TauCeti.TitsLieIndex, Finite d.1.fixedField := fun _ => inferInstance
  exact h _

instance charP_titsField_prime : CharP titsField ReeTag.F4.prime :=
  (inferInstance : CharP titsField 2)

theorem card_titsField : Nat.card titsField = 2 :=
  CFSG.TauCetiBridge.ReeF4.card_fixedField_tits _

/-- **TauCeti's Tits group is `[F, F]`**, `F = ²F₄(2) = reeFixed ReeTag.F4 titsField 0`. -/
theorem nonempty_titsGroup_equiv : Nonempty (TitsGroup ≃* titsD titsField) := by
  obtain ⟨e₁⟩ := CFSG.TauCetiBridge.ReeF4.nonempty_candidate_equiv_tits TauCeti.TitsLieIndex.of
  have hc := center_titsD_eq_bot card_titsField
  exact ⟨e₁.trans ((QuotientGroup.quotientMulEquivOfEq hc).trans QuotientGroup.quotientBot)⟩

/-- A chosen isomorphism `TitsGroup ≃* [F, F]` (`nonempty_titsGroup_equiv`). -/
def titsEquiv : TitsGroup ≃* titsD titsField :=
  Classical.choice nonempty_titsGroup_equiv

end CDCompact.Tits
