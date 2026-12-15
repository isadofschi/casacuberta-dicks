/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Ree.Std.Facts
import CDCompact.FiniteSimpleGroups.PSL2.KleinFour
import CDCompact.FiniteSimpleGroups.PSL2.Centralizers
import CDCompact.Shared.GroupTheory.Subgroup.Commute

/-!
# Helpers for the `ReeStd` derivation

* `card_mod_sixteen`, `card_eq_eight_mul`: `|²G₂(q)| ≡ 8 (16)`;
* `elem_of_card_eight`: every subgroup of order `8` of a group with `ReeAx` is elementary
  abelian (conjugate to Axiom's `E₈`);
* `InvData`: the involution data (`x₀`, `L`, `φ : L ≃* L₂(q)`) chosen from `ReeAx`.
-/

open Subgroup (mem_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep
open scoped MatrixGroups

namespace CDCompact.ReeStdProof

/-! ### Orders -/

lemma rq_mod_sixteen (m : ℕ) : rq m % 16 = 3 ∨ rq m % 16 = 11 := by
  induction m with
  | zero => left; rfl
  | succ n ih =>
    have e : rq (n + 1) = rq n * 9 := by
      rw [rq, rq, show 2 * (n + 1) + 1 = 2 * n + 1 + 2 by ring, pow_add]
      norm_num
    rw [e, Nat.mul_mod]
    rcases ih with h | h <;> rw [h] <;> norm_num

lemma card_mod_sixteen (m : ℕ) : rq m ^ 3 * (rq m ^ 3 + 1) * (rq m - 1) % 16 = 8 := by
  have hq1 : 1 ≤ rq m := Nat.one_le_pow _ _ (by norm_num)
  have hsub : (rq m - 1) % 16 = (rq m % 16 + 15) % 16 := by omega
  rw [Nat.mul_mod, Nat.mul_mod (rq m ^ 3), Nat.add_mod (rq m ^ 3), Nat.pow_mod, hsub]
  rcases rq_mod_sixteen m with h | h <;> rw [h] <;> norm_num

lemma rq_mod_eight (m : ℕ) : rq m % 8 = 3 := by
  rcases rq_mod_sixteen m with h | h <;> omega

section Ree

variable {G : Type} [Group G] {m : ℕ}

lemma ReeAx.finite (h : ReeAx G m) : Finite G := by
  apply Nat.finite_of_card_ne_zero
  rw [h.card_G]
  have := rq_mod_eight m
  exact mul_ne_zero (mul_ne_zero (by positivity) (by positivity)) (by omega)

lemma ReeAx.card_eq_eight_mul (h : ReeAx G m) : ∃ k, Nat.card G = 8 * k ∧ ¬ 2 ∣ k := by
  have h16 := card_mod_sixteen m
  rw [← h.card_G] at h16
  refine ⟨Nat.card G / 8, by omega, by omega⟩

lemma ReeAx.not_sixteen_dvd (h : ReeAx G m) : ¬ 16 ∣ Nat.card G := by
  have h16 := card_mod_sixteen m
  rw [← h.card_G] at h16
  omega

/-- Every subgroup of order `8` is elementary abelian (it is a Sylow `2`-subgroup, conjugate to
Axiom's `E₈`). -/
lemma ReeAx.elem_of_card_eight (h : ReeAx G m) (E : Subgroup G) (hE : Nat.card E = 8) :
    ∀ e ∈ E, e ^ 2 = 1 := by
  haveI := h.finite
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨E₀, hE₀, hE₀2⟩ := h.elem8
  obtain ⟨k, hk, hk2⟩ := h.card_eq_eight_mul
  have hp : ∀ {X : Subgroup G}, Nat.card X = 8 → IsPGroup 2 X := fun hX =>
    IsPGroup.of_card (n := 3) (by rw [hX]; norm_num)
  obtain ⟨g, -, hg⟩ := IsPGroup.exists_le_conjugateBy_of_card_eq_mul (St := ⊤) (P := E₀) (Q := E) le_top (hp hE₀)
    (k := k) (by rw [Subgroup.card_top, hk, hE₀]) hk2 (hp hE) le_top
  intro e he
  have h1 := hE₀2 _ (mem_conjugateBy.mp (hg he))
  have : e = g * (g⁻¹ * e * g) * g⁻¹ := by group
  rw [this, conj_pow, h1, mul_one, mul_inv_cancel]

end Ree

/-! ### The involution data -/

/-- `x₀`, `L`, `φ : L ≃* L₂(q)` with `C(x₀) = ⟨x₀⟩ × L` and one class of involutions. -/
structure InvData (G : Type) [Group G] (m : ℕ) where
  x₀ : G
  L : Subgroup G
  ord : orderOf x₀ = 2
  conj : ∀ y : G, orderOf y = 2 → ∃ g : G, g * y * g⁻¹ = x₀
  le : L ≤ Subgroup.centralizer {x₀}
  not_mem : x₀ ∉ L
  cent : Subgroup.centralizer {x₀} = Subgroup.zpowers x₀ ⊔ L
  φ : L ≃* PSL(2, GaloisField 3 (2 * m + 1))

/-- A choice of `InvData` from `ReeAx`. -/
noncomputable def ReeAx.invData {G : Type} [Group G] {m : ℕ} (h : ReeAx G m) : InvData G m :=
  let x₀ := h.invol.choose
  let L := h.invol.choose_spec.choose
  have hL := h.invol.choose_spec.choose_spec
  { x₀ := x₀, L := L, ord := hL.1, conj := hL.2.1, le := hL.2.2.1, not_mem := hL.2.2.2.1,
    cent := hL.2.2.2.2.1, φ := hL.2.2.2.2.2.some }

end CDCompact.ReeStdProof
