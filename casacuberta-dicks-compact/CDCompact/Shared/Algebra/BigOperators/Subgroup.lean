/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Algebra.Group.Subgroup.Basic

/-!
# Sums over finite subgroups

* `Subgroup.sum_coe_eq_sum_of_support`: a sum over a subgroup `L` equals the sum over a finite
  subset of `L` outside which the summand vanishes;
* `Subgroup.sum_coe_eq_sum_coe_of_le`: for `K ≤ L`, the sums over `L` and over `K` agree if the
  summand vanishes on `L ∖ K`.
-/

namespace Subgroup

variable {Γ M : Type*} [Group Γ] [AddCommMonoid M]

/-- A sum over a subgroup equals the sum over a finite subset of it outside which `f` vanishes. -/
theorem sum_coe_eq_sum_of_support (L : Subgroup Γ) [Fintype L] (f : Γ → M) (S : Finset Γ)
    (hSL : ∀ s ∈ S, s ∈ L) (hf : ∀ g ∈ L, g ∉ S → f g = 0) :
    ∑ g : L, f g = ∑ s ∈ S, f s := by
  classical
  have h1 : ∑ g : L, f g = ∑ x ∈ (Finset.univ : Finset L).map (Function.Embedding.subtype (· ∈ L)),
      f x := by rw [Finset.sum_map]; rfl
  rw [h1]
  symm
  apply Finset.sum_subset
  · intro s hs
    simp only [Finset.mem_map, Finset.mem_univ, true_and, Function.Embedding.coe_subtype]
    exact ⟨⟨s, hSL s hs⟩, rfl⟩
  · intro g hg hgS
    simp only [Finset.mem_map, Finset.mem_univ, true_and, Function.Embedding.coe_subtype] at hg
    obtain ⟨x, rfl⟩ := hg
    exact hf _ x.2 hgS

/-- A sum over a subgroup `L` equals the sum over a subgroup `K ≤ L` if `f` vanishes on `L ∖ K`. -/
theorem sum_coe_eq_sum_coe_of_le (L K : Subgroup Γ) [Fintype L] [Fintype K] (f : Γ → M)
    (hKL : K ≤ L) (hf : ∀ g ∈ L, g ∉ K → f g = 0) :
    ∑ g : L, f g = ∑ g : K, f g := by
  classical
  have h1 : ∑ g : K, f g = ∑ x ∈ (Finset.univ : Finset K).map (Function.Embedding.subtype (· ∈ K)),
      f x := by rw [Finset.sum_map]; rfl
  rw [h1]
  apply sum_coe_eq_sum_of_support
  · intro s hs
    simp only [Finset.mem_map, Finset.mem_univ, true_and, Function.Embedding.coe_subtype] at hs
    obtain ⟨x, rfl⟩ := hs
    exact hKL x.2
  · intro g hg hgS
    refine hf g hg fun hgK => hgS ?_
    simp only [Finset.mem_map, Finset.mem_univ, true_and, Function.Embedding.coe_subtype]
    exact ⟨⟨g, hgK⟩, rfl⟩

end Subgroup
