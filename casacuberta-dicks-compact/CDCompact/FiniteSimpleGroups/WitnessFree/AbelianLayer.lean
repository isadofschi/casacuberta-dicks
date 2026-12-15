/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.WitnessFree.Witness
import CDCompact.Shared.GroupTheory.Subgroup.Closure

/-!
# Abelian layers die in witness-free simple quotients

A witness-free simple group is simple and noncommutative. Hence a normal subgroup that is
abelian modulo a killed subgroup is killed (`killsWitnessFree_of_abelian_layer`). Iterating
along an abelian series kills a normal 2-subgroup without any witness.
-/

namespace CDCompact

/-- **Abelian layer.** A normal subgroup that is abelian modulo a killed subgroup is killed. -/
theorem killsWitnessFree_of_abelian_layer {K : Type} [Group K] (H₀ N : Subgroup K) [hN : N.Normal]
    (h₀ : KillsWitnessFree H₀) (hcomm : ∀ a ∈ N, ∀ b ∈ N, a * b * a⁻¹ * b⁻¹ ∈ H₀) :
    KillsWitnessFree N := by
  intro Q _ hQ φ hφ
  have hb := h₀ Q hQ φ hφ
  have hmem : ∀ z ∈ H₀, φ z = 1 := fun z hz => by
    rw [← Subgroup.mem_bot, ← hb]; exact Subgroup.mem_map_of_mem φ hz
  have := hQ.isSimpleGroup
  have := hN.map φ hφ
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal (N.map φ) with h | h
  · exact h
  · exfalso
    refine hQ.not_commutative fun x y => ?_
    have hx : x ∈ N.map φ := h ▸ Subgroup.mem_top x
    have hy : y ∈ N.map φ := h ▸ Subgroup.mem_top y
    obtain ⟨a, ha, rfl⟩ := Subgroup.mem_map.1 hx
    obtain ⟨b, hb', rfl⟩ := Subgroup.mem_map.1 hy
    have h1 := hmem _ (hcomm a ha b hb')
    simp only [map_mul, map_inv] at h1
    calc φ a * φ b = φ a * φ b * (φ a)⁻¹ * (φ b)⁻¹ * (φ b * φ a) := by group
      _ = φ b * φ a := by rw [h1, one_mul]

end CDCompact
