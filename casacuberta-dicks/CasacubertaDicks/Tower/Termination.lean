/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs

/-!
# Termination of the tower

Every stage `Kᵢ` of the tower is the image of a surjective cell map `fᵢ : Z₀ → Kᵢ`, so it is
finite and has at most as many cells as `Z₀` (`cellCount_le_of_surjective`). Each step strictly
increases the number of cells, so the tower stops at a simply connected stage
(`exists_simplyConnected_stage`). The proof is strong induction on `cellCount Z₀ - cellCount Kᵢ`.
-/

open CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Tower

section

variable {G : Type} [Group G]

/-- The target of a surjective cell map out of a finite complex is finite and has no more cells. -/
theorem cellCount_le_of_surjective {Z K : CombComplex G} (f : CellMap Z K) (hf : f.IsSurjective)
    (hZ : IsFinite Z) : IsFinite K ∧ cellCount K ≤ cellCount Z := by
  obtain ⟨hV, hE, hF⟩ := hZ
  have hV' : Finite K.V := Finite.of_surjective _ hf.surjV
  have hE' : Finite K.E := Finite.of_surjective _ hf.surjE
  choose s hs using hf.surjF
  have hinj : Function.Injective s := by
    intro a b h
    have := hs a
    rw [h, hs b] at this
    exact (Option.some.inj this).symm
  have hF' : Finite K.F := Finite.of_injective s hinj
  refine ⟨⟨hV', hE', hF'⟩, ?_⟩
  unfold cellCount
  have h1 : Nat.card K.V ≤ Nat.card Z.V := Nat.card_le_card_of_surjective _ hf.surjV
  have h2 : Nat.card K.E ≤ Nat.card Z.E := Nat.card_le_card_of_surjective _ hf.surjE
  have h3 : Nat.card K.F ≤ Nat.card Z.F := Nat.card_le_card_of_injective s hinj
  omega

end

/-- **The tower terminates.** Let `f : Z → K` be an equivariant surjection from a finite complex
onto a connected complex, and let `P` be a property of complexes (in the proof of the main
theorem: "the stage embeds in a contractible complex and has no fixed vertex"). Assume that for
every stage `K₀` that is the image of an equivariant surjection `Z → K₀` and is not simply
connected, `P K₀` gives a next stage `K₁` with more cells, also the image of an equivariant
surjection `Z → K₁`, and with `P K₁`. If `P K`, then some stage reachable from `K` is simply
connected and satisfies `P`. -/
theorem exists_simplyConnected_stage (G : Type) [Group G] (Z K : CombComplex G) (f : CellMap Z K)
    (hfeq : f.Equivariant) (hfs : f.IsSurjective) (hZ : IsFinite Z) (hK : IsFinite K)
    (hKc : Connected K) (P : CombComplex G → Prop)
    (step : ∀ (K₀ : CombComplex G) (f₀ : CellMap Z K₀), f₀.Equivariant → f₀.IsSurjective →
      IsFinite K₀ → Connected K₀ → ¬ SimplyConnected K₀ → P K₀ →
      ∃ (K₁ : CombComplex G) (f₁ : CellMap Z K₁), f₁.Equivariant ∧ f₁.IsSurjective ∧
        IsFinite K₁ ∧ Connected K₁ ∧ cellCount K₀ < cellCount K₁ ∧ P K₁)
    (hP : P K) :
    ∃ (K₁ : CombComplex G) (f₁ : CellMap Z K₁), f₁.Equivariant ∧ f₁.IsSurjective ∧
      IsFinite K₁ ∧ SimplyConnected K₁ ∧ P K₁ := by
  suffices H : ∀ n : ℕ, ∀ (K : CombComplex G) (f : CellMap Z K), f.Equivariant → f.IsSurjective →
      IsFinite K → Connected K → cellCount Z - cellCount K = n → P K →
      ∃ (K₁ : CombComplex G) (f₁ : CellMap Z K₁), f₁.Equivariant ∧ f₁.IsSurjective ∧
        IsFinite K₁ ∧ SimplyConnected K₁ ∧ P K₁ from
    H _ K f hfeq hfs hK hKc rfl hP
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
    intro K f hfeq hfs hK hKc hn hP
    by_cases hsc : SimplyConnected K
    · exact ⟨K, f, hfeq, hfs, hK, hsc, hP⟩
    · obtain ⟨K₁, f₁, e₁, s₁, fin₁, c₁, lt, P₁⟩ := step K f hfeq hfs hK hKc hsc hP
      have hb := (cellCount_le_of_surjective f₁ s₁ hZ).2
      exact ih (cellCount Z - cellCount K₁) (by omega) K₁ f₁ e₁ s₁ fin₁ c₁ rfl P₁

end CasacubertaDicks.Tower
