/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.CosetComplex

/-!
# [OS02, Lemma 5.2]: `2`-cycles in the coset complex `⟨K₀, K₁, K₂⟩_G`

For subgroups `K₀, K₁, K₂` of a finite group `G`, with `K^e` the edge subgroups,
`K = K₀ ∩ K₁ ∩ K₂` and `G' = K₀ ⊔ K₁ ⊔ K₂` (see `CDCompact.CosetComplex`):

* `exists_cycle` ([OS02, Lemma 5.2] in integral form): if
  `[G:K] + Σᵢ [G:Kᵢ] > Σₑ [G:K^e] + [G:G']` (`CountIneq`), there is a nonzero integral
  `2`-cycle. The proof is a rank count over `ℤ`: `rk d₁ ≥ |V| - [G:G']` because the coset graph
  has at most `[G:G']` components (`CosetComplex.ker_augmentation_le_range_d₁`).
* `exists_cycle_one`: translating by `G`, the cycle can be taken nonzero on the triangle `1·K`.
-/

open Finsupp Module CDCompact.CosetComplex

namespace CDCompact.OS5.Coset

variable {G : Type} [Group G] (K : Fin 3 → Subgroup G)

/-- The counting hypothesis of [OS02, Lemma 5.2], integral form:
`[G:K] + Σᵢ [G:Kᵢ] > Σₑ [G:K^e] + [G:G']`. -/
def CountIneq : Prop :=
  Nat.card (Triangle K) + (Nat.card (G ⧸ K 0) + Nat.card (G ⧸ K 1) + Nat.card (G ⧸ K 2)) >
    Nat.card (G ⧸ edgeSubgroup K 0) + Nat.card (G ⧸ edgeSubgroup K 1) +
      Nat.card (G ⧸ edgeSubgroup K 2) + Nat.card (G ⧸ supSubgroup K)

variable [Finite G]

/-- **[OS02, Lemma 5.2]** (integral counting form): if
`[G:K] + Σᵢ [G:Kᵢ] > Σₑ [G:K^e] + [G:G']`, the coset complex has a nonzero `2`-cycle. -/
theorem exists_cycle
    (h : Nat.card (Triangle K) + (Nat.card (G ⧸ K 0) + Nat.card (G ⧸ K 1) + Nat.card (G ⧸ K 2)) >
      Nat.card (G ⧸ edgeSubgroup K 0) + Nat.card (G ⧸ edgeSubgroup K 1) +
        Nat.card (G ⧸ edgeSubgroup K 2) + Nat.card (G ⧸ supSubgroup K)) :
    ∃ z : Triangle K →₀ ℤ, z ≠ 0 ∧ d₂ K z = 0 := by
  by_contra hne
  push Not at hne
  have hker : LinearMap.ker (d₂ K) = ⊥ := by
    rw [eq_bot_iff]
    intro z hz
    by_contra hz0
    exact hne z hz0 hz
  have finrank_fs (α : Type) [Finite α] : finrank ℤ (α →₀ ℤ) = Nat.card α := by
    have := Fintype.ofFinite α
    rw [Module.finrank_finsupp_self, Nat.card_eq_fintype_card]
  have cT : finrank ℤ (Triangle K →₀ ℤ) = Nat.card (Triangle K) := finrank_fs _
  have cE : finrank ℤ (Edge K →₀ ℤ) = Nat.card (G ⧸ edgeSubgroup K 0) +
      Nat.card (G ⧸ edgeSubgroup K 1) + Nat.card (G ⧸ edgeSubgroup K 2) := by
    rw [finrank_fs, Nat.card_sigma, Fin.sum_univ_three]
  have cV : finrank ℤ (Vertex K →₀ ℤ) =
      Nat.card (G ⧸ K 0) + Nat.card (G ⧸ K 1) + Nat.card (G ⧸ K 2) := by
    rw [finrank_fs, Nat.card_sigma, Fin.sum_univ_three]
  -- `d₂` is injective
  have h2 := LinearMap.finrank_range_add_finrank_ker (d₂ K)
  rw [hker, finrank_bot, add_zero, cT] at h2
  -- `range d₂ ≤ ker d₁`
  have hle : LinearMap.range (d₂ K) ≤ LinearMap.ker (d₁ K) := by
    rintro _ ⟨z, rfl⟩
    exact d₁_d₂ K z
  have h2le := Submodule.finrank_mono hle
  have h1 := LinearMap.finrank_range_add_finrank_ker (d₁ K)
  -- `rk d₁ ≥ |V| - [G:G']`
  have hε := LinearMap.finrank_range_add_finrank_ker (augmentation K)
  have hεle : finrank ℤ (LinearMap.range (augmentation K)) ≤ Nat.card (G ⧸ supSubgroup K) := by
    rw [← finrank_fs]
    exact Submodule.finrank_le _
  have hkε := Submodule.finrank_mono (ker_augmentation_le_range_d₁ K)
  omega

/-- **[OS02, Lemma 5.2]**, normalized: the `2`-cycle can be taken nonzero on the triangle `1·K`. -/
theorem exists_cycle_one
    (h : Nat.card (Triangle K) + (Nat.card (G ⧸ K 0) + Nat.card (G ⧸ K 1) + Nat.card (G ⧸ K 2)) >
      Nat.card (G ⧸ edgeSubgroup K 0) + Nat.card (G ⧸ edgeSubgroup K 1) +
        Nat.card (G ⧸ edgeSubgroup K 2) + Nat.card (G ⧸ supSubgroup K)) :
    ∃ z : Triangle K →₀ ℤ, z ((1 : G) : Triangle K) ≠ 0 ∧ d₂ K z = 0 := by
  obtain ⟨z, hz0, hz⟩ := exists_cycle K h
  obtain ⟨t, ht⟩ := Finsupp.ne_iff.mp hz0
  induction t using QuotientGroup.induction_on with
  | H g =>
  refine ⟨translateTriangle K g⁻¹ z, ?_, ?_⟩
  · have hinj : Function.Injective (g⁻¹ • · : Triangle K → Triangle K) := MulAction.injective g⁻¹
    have := mapDomain_apply_of_injective hinj z ((g : G) : Triangle K)
    simp only [translateTriangle, lmapDomain_apply]
    rw [show ((1 : G) : Triangle K) = g⁻¹ • ((g : G) : Triangle K) by
      rw [MulAction.Quotient.smul_mk, smul_eq_mul, inv_mul_cancel], this]
    simpa using ht
  · rw [d₂_translateTriangle, hz, map_zero]

end CDCompact.OS5.Coset
