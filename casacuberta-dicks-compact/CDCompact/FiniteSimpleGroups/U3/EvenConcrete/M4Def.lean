/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4

/-!
# `M4E j`: definition, order, `M4_iso`, `M4_pgu`
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)

theorem pgu_data {j : ℕ} (h : IsU3SubIndex k j) (h3 : k / j = 3 ∧ u3d (2 ^ k) = 3) :
    k = 3 * j ∧ Odd j := by
  refine ⟨?_, ?_⟩
  · rw [← h3.1]; exact (Nat.div_mul_cancel h.1).symm
  · have hk := h3.2
    rw [u3d_two_pow] at hk
    have hko : ¬ Even k := fun he => by rw [if_pos he] at hk; exact absurd hk (by norm_num)
    exact Nat.not_even_iff_odd.1 (fun he => hko ((subIdx_even_iff h).1 he))

/-- The root `λ` defining `δ` in the `PGU` case. -/
def pguRoot {j : ℕ} (h : IsU3SubIndex k j) (h3 : k / j = 3 ∧ u3d (2 ^ k) = 3) : Kˣ :=
  (exists_pgu_root hF (pgu_data h h3).1 (pgu_data h h3).2).choose

theorem pguRoot_spec {j : ℕ} (h : IsU3SubIndex k j) (h3 : k / j = 3 ∧ u3d (2 ^ k) = 3) :
    pguRoot hF h h3 ^ (2 ^ k + 1) = 1 ∧ (pguRoot hF h h3 : K) ^ 3 ∈ fixF K (2 * j) ∧
      (pguRoot hF h h3 : K) ∉ fixF K (2 * j) :=
  (exists_pgu_root hF (pgu_data h h3).1 (pgu_data h h3).2).choose_spec

/-- `δ = diag(λ, λ⁻², λ)`. -/
def pguδ {j : ℕ} (h : IsU3SubIndex k j) (h3 : k / j = 3 ∧ u3d (2 ^ k) = 3) : SUJ K 2 k :=
  diagElt hF (pguRoot hF h h3)

theorem diagElt_inv (t : Kˣ) : diagElt hF t⁻¹ = (diagElt hF t)⁻¹ := by
  rw [← torusEquiv_symm_apply, ← torusEquiv_symm_apply, map_inv]
  rfl

theorem diagElt_pow (t : Kˣ) (n : ℕ) : diagElt hF (t ^ n) = (diagElt hF t) ^ n := by
  rw [← torusEquiv_symm_apply, ← torusEquiv_symm_apply, map_pow]
  rfl

section Delta

variable {j : ℕ} (h : IsU3SubIndex k j) (h3 : k / j = 3 ∧ u3d (2 ^ k) = 3)

theorem pguδ_normalizes :
    ∀ s ∈ subSU K hF h.1 (subIdx_odd h), pguδ hF h h3 * s * (pguδ hF h h3)⁻¹ ∈
      subSU K hF h.1 (subIdx_odd h) := by
  obtain ⟨hl1, hl3, -⟩ := pguRoot_spec hF h h3
  set l := pguRoot hF h h3
  have hl1' : l⁻¹ ^ (2 ^ k + 1) = 1 := by rw [inv_pow, hl1, inv_one]
  have hl0 : (l : K) ≠ 0 := l.ne_zero
  set F := fixF K (2 * j)
  have c3 : ∀ x : K, x = (l : K) ^ 3 → x ∈ F := fun x hx => hx ▸ hl3
  have ci3 : ∀ x : K, x = ((l : K) ^ 3)⁻¹ → x ∈ F := fun x hx => hx ▸ inv_mem hl3
  have c1 : ∀ x : K, x = 1 → x ∈ F := fun x hx => hx ▸ one_mem F
  intro s hs
  rw [mem_subSU] at hs ⊢
  intro a b
  rw [pguδ, ← diagElt_inv, mx_mul, mx_mul, mx_diagElt_of_root hF hl1, mx_diagElt_of_root hF hl1',
    Matrix.mul_diagonal, Matrix.diagonal_mul]
  have hd : ∀ a b : Fin 3, (![(l : K), (l : K)⁻¹ ^ 2, l] a) * (![((l⁻¹ : Kˣ) : K),
      ((l⁻¹ : Kˣ) : K)⁻¹ ^ 2, ((l⁻¹ : Kˣ) : K)] b) ∈ F := by
    intro a b
    fin_cases a <;> fin_cases b <;> simp [Units.val_inv_eq_inv_val] <;>
      first
      | exact hl3
      | exact inv_mem hl3
      | (apply c3; field_simp; done)
      | (apply ci3; field_simp; done)
      | (apply c3; ring_nf; done)
      | (apply ci3; field_simp; ring_nf; done)
      | (apply c1; field_simp; done)
  have e : ![(l : K), (l : K)⁻¹ ^ 2, l] a * mx s a b * ![((l⁻¹ : Kˣ) : K),
      ((l⁻¹ : Kˣ) : K)⁻¹ ^ 2, ((l⁻¹ : Kˣ) : K)] b = (![(l : K), (l : K)⁻¹ ^ 2, l] a *
      ![((l⁻¹ : Kˣ) : K), ((l⁻¹ : Kˣ) : K)⁻¹ ^ 2, ((l⁻¹ : Kˣ) : K)] b) * mx s a b := by ring
  rw [e]
  exact mul_mem (hd a b) (hs a b)

theorem pguδ_pow_three : pguδ hF h h3 ^ 3 ∈ subSU K hF h.1 (subIdx_odd h) := by
  obtain ⟨hl1, hl3, -⟩ := pguRoot_spec hF h h3
  set l := pguRoot hF h h3
  have hl1' : (l ^ 3) ^ (2 ^ k + 1) = 1 := by rw [← pow_mul, mul_comm, pow_mul, hl1, one_pow]
  rw [pguδ, ← diagElt_pow, mem_subSU]
  intro a b
  rw [mx_diagElt_of_root hF hl1']
  by_cases hab : a = b
  · subst hab
    fin_cases a <;> simp only [Matrix.diagonal_apply_eq] <;> simp
    all_goals first | exact hl3 | exact pow_mem hl3 2 | exact pow_mem (inv_mem hl3) 2 |
      exact inv_mem (pow_mem hl3 2)
  · rw [Matrix.diagonal_apply_ne _ hab]; exact zero_mem _

theorem pguδ_not_mem : pguδ hF h h3 ∉ subSU K hF h.1 (subIdx_odd h) := by
  obtain ⟨hl1, -, hl⟩ := pguRoot_spec hF h h3
  intro hmem
  have := (mem_subSU hF h.1 (subIdx_odd h)).1 hmem 0 0
  rw [pguδ, mx_diagElt_of_root hF hl1] at this
  simp at this
  exact hl this

end Delta

/-! ### Definition -/

variable (K k) in
open Classical in
/-- **`M4 j`**: `N(U₃(2^j))` for `IsU3SubIndex k j` (`⊥` otherwise). -/
def M4E (j : ℕ) : Subgroup (PSUJ K 2 k) :=
  if h : IsU3SubIndex k j then
    if h3 : k / j = 3 ∧ u3d (2 ^ k) = 3 then
      ((subSU K hF h.1 (subIdx_odd h)) ⊔ Subgroup.zpowers (pguδ hF h h3)).map (proj K 2 k)
    else (subSU K hF h.1 (subIdx_odd h)).map (proj K 2 k)
  else ⊥

theorem M4E_of_not {j : ℕ} (h : IsU3SubIndex k j) (h3 : ¬ (k / j = 3 ∧ u3d (2 ^ k) = 3)) :
    M4E K k hF j = (subSU K hF h.1 (subIdx_odd h)).map (proj K 2 k) := by
  rw [M4E, dif_pos h, dif_neg h3]

theorem M4E_of_pgu {j : ℕ} (h : IsU3SubIndex k j) (h3 : k / j = 3 ∧ u3d (2 ^ k) = 3) :
    M4E K k hF j = ((subSU K hF h.1 (subIdx_odd h)) ⊔
      Subgroup.zpowers (pguδ hF h h3)).map (proj K 2 k) := by
  rw [M4E, dif_pos h, dif_pos h3]

theorem subSU_map_le_M4E {j : ℕ} (h : IsU3SubIndex k j) :
    (subSU K hF h.1 (subIdx_odd h)).map (proj K 2 k) ≤ M4E K k hF j := by
  by_cases h3 : k / j = 3 ∧ u3d (2 ^ k) = 3
  · rw [M4E_of_pgu hF h h3]; exact Subgroup.map_mono le_sup_left
  · rw [M4E_of_not hF h h3]

variable (hk : 2 ≤ k)

include hk in
/-- **`card_M4`**. -/
theorem card_M4E {j : ℕ} (h : IsU3SubIndex k j) :
    Nat.card (M4E K k hF j) * u3d (2 ^ j) =
      (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) * Nat.gcd (k / j) (u3d (2 ^ k)) := by
  have hq := two_pow_ne_two hk
  have hZ := center_le_subSU hF h.1 (subIdx_odd h) hq
  rw [subIdx_gcd_eq h, subIdx_u3d_eq h, ← card_subSU hF h.1 (subIdx_odd h) (subIdx_pos h)]
  by_cases h3 : k / j = 3 ∧ u3d (2 ^ k) = 3
  · rw [if_pos h3, M4E_of_pgu hF h h3, card_map_proj' hF hk (hZ.trans le_sup_left),
      Subgroup.card_sup_zpowers_of_pow_three_mem (pguδ_normalizes hF h h3) (pguδ_pow_three hF h h3)
        (pguδ_not_mem hF h h3), mul_comm]
  · rw [if_neg h3, mul_one, M4E_of_not hF h h3, card_map_proj' hF hk hZ]

end CDCompact.U3EvenConcrete
