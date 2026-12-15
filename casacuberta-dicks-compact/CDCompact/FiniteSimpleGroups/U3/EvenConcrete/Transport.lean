/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv

/-!
# Transport of `U3EvenStd` along a group isomorphism
-/

open Subgroup (conjugateBy)
open TauCeti

namespace CDCompact.U3EvenConcrete

open CDCompact.RankOne

variable {G G' : Type} [Group G] [Group G']

/-- `A ≃* A.map e`. -/
noncomputable def mapEquiv (e : G ≃* G') (A : Subgroup G) : A ≃* A.map e.toMonoidHom :=
  A.equivMapOfInjective e.toMonoidHom e.injective

theorem mapEquiv_apply (e : G ≃* G') (A : Subgroup G) (a : A) :
    (mapEquiv e A a : G') = e a := rfl

/-- **Transport of `U3EvenStd`** along `e : G ≃* G'`. -/
noncomputable def U3EvenStd.ofEquiv {k : ℕ} (e : G ≃* G') (S : U3EvenStd G k) : U3EvenStd G' k where
  two_le := S.two_le
  card_G := by rw [← Nat.card_congr e.toEquiv]; exact S.card_G
  M1 := S.M1.map e.toMonoidHom
  M2 := S.M2.map e.toMonoidHom
  M3 := S.M3.map e.toMonoidHom
  M4 j := (S.M4 j).map e.toMonoidHom
  M5 := S.M5.map e.toMonoidHom
  M2C := S.M2C.map e.toMonoidHom
  M2L := S.M2L.map e.toMonoidHom
  M5C := S.M5C.map e.toMonoidHom
  card_M1 := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact S.card_M1
  card_M2 := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact S.card_M2
  card_M3 := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact S.card_M3
  card_M4 j hj := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact S.card_M4 j hj
  card_M5 := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact S.card_M5
  cover H' hH' := by
    have hH : H'.comap e.toMonoidHom ≠ ⊤ := fun h => hH' (by
      rw [eq_top_iff]; intro x _
      have : e.symm x ∈ H'.comap e.toMonoidHom := h ▸ Subgroup.mem_top _
      simpa using this)
    have hHH : (H'.comap e.toMonoidHom).map e.toMonoidHom = H' :=
      Subgroup.map_comap_eq_self_of_surjective e.surjective _
    rcases S.cover _ hH with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨j, hj, σ, hσ, hc⟩
    · exact Or.inl ⟨e g, by rw [← hHH, Subgroup.conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective]; exact hg⟩
    · exact Or.inr (Or.inl ⟨e g, by rw [← hHH, Subgroup.conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective]; exact hg⟩)
    · exact Or.inr (Or.inr (Or.inl ⟨e g, by rw [← hHH, Subgroup.conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective]; exact hg⟩))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨e g, by
        rw [← hHH, Subgroup.conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective]; exact hg⟩)))
    · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨j, hj, e.symm.trans (σ.trans e), ?_, fun h => ?_⟩)))
      · rw [← hHH, Subgroup.map_map]
        have : (e.symm.trans (σ.trans e)).toMonoidHom.comp e.toMonoidHom =
            e.toMonoidHom.comp σ.toMonoidHom := by
          ext x; simp
        rw [this, ← Subgroup.map_map, Subgroup.map_le_map_iff_of_injective e.injective]
        exact hσ
      · obtain ⟨g, hg⟩ := hc h
        exact ⟨e g, by rw [← hHH, Subgroup.conjugateBy_map_equiv, Subgroup.map_le_map_iff_of_injective e.injective]; exact hg⟩
  M2C_le := Subgroup.map_mono S.M2C_le
  M2L_le := Subgroup.map_mono S.M2L_le
  M2C_inf := by rw [← Subgroup.map_inf_eq _ _ _ e.injective, S.M2C_inf, Subgroup.map_bot]
  M2C_sup := by rw [← Subgroup.map_sup, S.M2C_sup]
  M2C_comm := by
    rintro _ ⟨x, hx, rfl⟩ _ ⟨y, hy, rfl⟩
    simp only [MulEquiv.coe_toMonoidHom, ← map_mul, S.M2C_comm x hx y hy]
  M2C_cyclic := Subgroup.isCyclic_map_equiv e S.M2C_cyclic
  card_M2C := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact S.card_M2C
  M2L_iso := ⟨(mapEquiv e S.M2L).symm.trans S.M2L_iso.some⟩
  M4_iso j hj hv hk hd := ⟨(mapEquiv e (S.M4 j)).symm.trans (S.M4_iso j hj hv hk hd).some⟩
  M4_pgu j hj hv hk hd := by
    obtain ⟨U, hU, hn, hc, ⟨φ⟩⟩ := S.M4_pgu j hj hv hk hd
    exact ⟨U.map e.toMonoidHom, Subgroup.map_mono hU, Subgroup.normal_subgroupOf_map_equiv e hn,
      by rw [Subgroup.card_map_of_injective (MulEquiv.injective _), Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact hc, ⟨(mapEquiv e U).symm.trans φ⟩⟩
  M5C_le := Subgroup.map_mono S.M5C_le
  M5C_normal := Subgroup.normal_subgroupOf_map_equiv e S.M5C_normal
  M5C_cyclic := Subgroup.isCyclic_map_equiv e S.M5C_cyclic
  card_M5C := by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact S.card_M5C
  M5_action := by
    obtain ⟨c, hc, ho, hact⟩ := S.M5_action
    refine ⟨e c, ⟨c, hc, rfl⟩, by rw [MulEquiv.orderOf_eq]; exact ho, ?_⟩
    rintro _ ⟨x, hx, rfl⟩
    simp only [MulEquiv.coe_toMonoidHom, ← map_mul, ← map_inv, ← map_pow, hact x hx]
  simple := haveI := S.simple; e.symm.isSimpleGroup
  M1_Q := by
    obtain ⟨Q, T, hQ, hn, hc, hT, hcyc, hi, hs⟩ := S.M1_Q
    exact ⟨Q.map e.toMonoidHom, T.map e.toMonoidHom, Subgroup.map_mono hQ,
      Subgroup.normal_subgroupOf_map_equiv e hn, by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact hc, Subgroup.map_mono hT,
      Subgroup.isCyclic_map_equiv e hcyc, by rw [← Subgroup.map_inf_eq _ _ _ e.injective, hi, Subgroup.map_bot],
      by rw [← Subgroup.map_sup, hs]⟩
  M3_T := by
    obtain ⟨T, hT, hn, hab, hc, π, hπ, hker⟩ := S.M3_T
    refine ⟨T.map e.toMonoidHom, Subgroup.map_mono hT, Subgroup.normal_subgroupOf_map_equiv e hn, ?_,
      by rw [Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact hc, π.comp (mapEquiv e S.M3).symm.toMonoidHom,
      hπ.comp (mapEquiv e S.M3).symm.surjective, ?_⟩
    · rintro _ ⟨a, ha, rfl⟩ _ ⟨b, hb, rfl⟩
      simp only [MulEquiv.coe_toMonoidHom, ← map_mul, hab a ha b hb]
    · ext x
      rw [MonoidHom.mem_ker, MonoidHom.comp_apply, ← MonoidHom.mem_ker, hker,
        Subgroup.mem_subgroupOf, Subgroup.mem_subgroupOf]
      obtain ⟨y, rfl⟩ := (mapEquiv e S.M3).surjective x
      rw [MulEquiv.coe_toMonoidHom, MulEquiv.symm_apply_apply, mapEquiv_apply]
      constructor
      · intro h; exact ⟨_, h, rfl⟩
      · rintro ⟨z, hz, hze⟩
        rwa [← e.injective hze]
  M1_M2 := by
    obtain ⟨g, h1, h2⟩ := S.M1_M2
    refine ⟨e g, by rw [Subgroup.conjugateBy_map_equiv]; exact Subgroup.map_mono h1, ?_⟩
    rw [Subgroup.conjugateBy_map_equiv, ← Subgroup.map_inf_eq _ _ _ e.injective, Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact h2
  M3_M2 := by
    obtain ⟨g, h⟩ := S.M3_M2
    exact ⟨e g, by rw [Subgroup.conjugateBy_map_equiv, ← Subgroup.map_inf_eq _ _ _ e.injective, Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact h⟩
  M4_M2 j hj := by
    obtain ⟨g, L, hL, ⟨φ⟩⟩ := S.M4_M2 j hj
    refine ⟨e g, L.map e.toMonoidHom, ?_, ⟨(mapEquiv e L).symm.trans φ⟩⟩
    rw [Subgroup.conjugateBy_map_equiv, ← Subgroup.map_inf_eq _ _ _ e.injective]; exact Subgroup.map_mono hL
  M4_M3 h := by
    obtain ⟨g, hg⟩ := S.M4_M3 h
    exact ⟨e g, by rw [Subgroup.conjugateBy_map_equiv, ← Subgroup.map_inf_eq _ _ _ e.injective, Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact hg⟩
  M4_M4 j j' hj hj' hne := by
    obtain ⟨g, hg⟩ := S.M4_M4 j j' hj hj' hne
    exact ⟨e g, by rw [Subgroup.conjugateBy_map_equiv, ← Subgroup.map_inf_eq _ _ _ e.injective, Subgroup.card_map_of_injective (MulEquiv.injective _)]; exact hg⟩

end CDCompact.U3EvenConcrete
