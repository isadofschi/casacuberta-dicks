/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs

/-!
# `H₂ = 0` for subcomplexes

A combinatorial 2-complex has no 3-cells, so `H₂(K) = ker ∂₂` is a subgroup of the 2-chains.

* `h2Zero_of_acyclic`: an acyclic complex has `H₂ = 0`.
* `h2Zero_of_isEmbedding`: `H₂ = 0` passes to subcomplexes, since an embedding is injective on
  2-chains and commutes with `∂₂`.
-/

open CDCompact.Comb CDCompact.Comb.CombComplex Finsupp

namespace CasacubertaDicks.Comb

/-- An acyclic complex has `H₂ = 0`: exactness at the 2-chains, as there are no 3-cells. -/
theorem h2Zero_of_acyclic {Γ : Type} [Group Γ] {K : CombComplex Γ} (h : K.Acyclic) :
    H2Zero K := by
  rw [H2Zero, injective_iff_map_eq_zero]
  intro z hz
  obtain ⟨w, -, hw⟩ := h 3 z Submodule.mem_top hz
  rw [← hw]
  rfl

/-- A subcomplex of a complex with `H₂ = 0` has `H₂ = 0`. -/
theorem h2Zero_of_isEmbedding (Γ Γ' : Type) [Group Γ] [Group Γ'] (K : CombComplex Γ)
    (C : CombComplex Γ') (i : CellMap K C) (hi : i.IsEmbedding) (hC : H2Zero C) : H2Zero K := by
  let g : K.F → C.F := fun σ => (i.fF σ).get (Option.isSome_iff_ne_none.mpr (hi.noCollapse σ))
  have hg : ∀ σ, i.fF σ = some (g σ) := fun σ => by
    simp only [g]; exact (Option.some_get _).symm
  have ginj : Function.Injective g := fun a b h => hi.injF (by rw [hg, hg, h])
  have key : ∀ x : K.F →₀ ℤ, C.d 3 (mapDomain g x) = mapDomain i.fE (K.d 3 x) := by
    intro x
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add, mapDomain_add]
    | single σ c =>
      rw [mapDomain_single]
      change C.d 3 (single (g σ) c) = mapDomain i.fE (K.d 3 (single σ c))
      rw [d_three_single, d_three_single, mapDomain_smul, ← walkChain_map', i.walk_fF σ _ (hg σ)]
  have hinj : Function.Injective (mapDomain g : (K.F →₀ ℤ) → (C.F →₀ ℤ)) :=
    mapDomain_injective ginj
  have hinjE : Function.Injective (mapDomain i.fE : (K.E →₀ ℤ) → (C.E →₀ ℤ)) :=
    mapDomain_injective hi.injE
  rw [H2Zero, injective_iff_map_eq_zero]
  intro x hx
  apply hinj
  apply hC
  change C.d 3 (mapDomain g x) = C.d 3 (mapDomain g 0)
  rw [mapDomain_zero, key]
  have : K.d 3 x = 0 := hx
  rw [this]; simp

end CasacubertaDicks.Comb
