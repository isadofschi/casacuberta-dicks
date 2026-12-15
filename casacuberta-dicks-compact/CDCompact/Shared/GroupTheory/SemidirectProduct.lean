/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.SemidirectProduct

/-!
# Subgroups of a semidirect product `N ⋊[φ] G`

Membership in the images of `inl` and `inr` (`SemidirectProduct.mem_range_inl`,
`SemidirectProduct.mem_range_inr`, `SemidirectProduct.mem_map_inl`); `inl N` is normal, meets
`inr G` trivially and together with it generates the whole group; `|inr G| = |G|`.
-/

namespace SemidirectProduct

variable {N G : Type*} [Group N] [Group G] {φ : G →* MulAut N}

theorem mem_map_inl {X : Subgroup N} {g : N ⋊[φ] G} :
    g ∈ X.map (inl : N →* N ⋊[φ] G) ↔ g.left ∈ X ∧ g.right = 1 := by
  constructor
  · rintro ⟨x, hx, rfl⟩; exact ⟨hx, rfl⟩
  · rintro ⟨hx, h1⟩
    refine ⟨g.left, hx, ?_⟩
    ext
    · rfl
    · simp [h1]

theorem mem_range_inl {g : N ⋊[φ] G} : g ∈ (inl : N →* N ⋊[φ] G).range ↔ g.right = 1 := by
  rw [MonoidHom.mem_range]
  constructor
  · rintro ⟨x, rfl⟩; rfl
  · intro h; exact ⟨g.left, by ext <;> simp [h]⟩

theorem mem_range_inr {g : N ⋊[φ] G} : g ∈ (inr : G →* N ⋊[φ] G).range ↔ g.left = 1 := by
  constructor
  · rintro ⟨x, rfl⟩; rfl
  · intro h; exact ⟨g.right, by ext <;> simp [h]⟩

instance normal_range_inl : ((inl : N →* N ⋊[φ] G).range).Normal := by
  rw [range_inl_eq_ker_rightHom]; exact MonoidHom.normal_ker _

theorem range_inl_inf_range_inr :
    (inl : N →* N ⋊[φ] G).range ⊓ (inr : G →* N ⋊[φ] G).range = ⊥ := by
  rw [eq_bot_iff]
  intro g hg
  obtain ⟨h1, h2⟩ := Subgroup.mem_inf.mp hg
  rw [mem_range_inl] at h1
  rw [mem_range_inr] at h2
  rw [Subgroup.mem_bot]
  exact SemidirectProduct.ext h2 h1

theorem range_inl_sup_range_inr :
    (inl : N →* N ⋊[φ] G).range ⊔ (inr : G →* N ⋊[φ] G).range = ⊤ := by
  rw [eq_top_iff]
  intro g _
  rw [← inl_left_mul_inr_right g]
  exact Subgroup.mul_mem _ (Subgroup.mem_sup_left ⟨_, rfl⟩) (Subgroup.mem_sup_right ⟨_, rfl⟩)

theorem card_range_inr : Nat.card (inr : G →* N ⋊[φ] G).range = Nat.card G :=
  (Nat.card_congr (MonoidHom.ofInjective (inr_injective (φ := φ))).toEquiv).symm

/-- A subgroup `Y` meeting `inl X` nontrivially contains `inl x` for some `1 ≠ x ∈ X`. -/
theorem exists_inl_of_ne_bot {Y : Subgroup (N ⋊[φ] G)} {X : Subgroup N}
    (h : Y ⊓ X.map (inl : N →* N ⋊[φ] G) ≠ ⊥) : ∃ x ∈ X, x ≠ 1 ∧ inl x ∈ Y := by
  obtain ⟨⟨g, hgY, x, hx, rfl⟩, hg1⟩ := (Subgroup.ne_bot_iff_exists_ne_one).mp h
  refine ⟨x, hx, fun h' => hg1 ?_, hgY⟩
  apply Subtype.ext
  simp [h']

end SemidirectProduct
