/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.OrderComplex.OrderChains

/-!
# Triangles and monotone (possibly degenerate) tuples in order complexes

* `tri a b c`: the `2`-simplex `(a < b < c)` of `Δ(α)`; `linearCombination_bdChain_three`
  evaluates an indicator functional on the boundary of a `3`-simplex.
* `nd₂ a b c` is the `2`-chain `(a < b < c)` when strict and `0` otherwise; `nd₁ a b` likewise.
  For `a ≤ b ≤ c` the boundary formula `od (nd₂ a b c) = nd₁ b c - nd₁ a c + nd₁ a b` holds
  (`od_nd₂`), degenerate cases included. This makes simplicial maps into order complexes
  (barycentric subdivisions, isotropy maps) chain maps without case analysis.
-/

open Finsupp

namespace CDCompact.Nerve

variable {α : Type} [PartialOrder α]

/-- The triangle `(a, b, c)`. -/
def tri (a b c : α) (h1 : a < b) (h2 : b < c) : Chain α 2 :=
  ⟨![a, b, c], by
    refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
    fin_cases i
    · exact h1
    · exact h2⟩

lemma tri_ext {σ : Chain α 2} {h1 : σ.1 0 < σ.1 1} {h2 : σ.1 1 < σ.1 2} :
    tri (σ.1 0) (σ.1 1) (σ.1 2) h1 h2 = σ := by
  apply Subtype.ext
  funext i
  fin_cases i <;> rfl

lemma linearCombination_bdChain_three (P : α → α → α → Prop) [∀ a b c, Decidable (P a b c)] (τ : Chain α 3) :
    linearCombination ℤ (fun σ : Chain α 2 => if P (σ.1 0) (σ.1 1) (σ.1 2) then (1 : ℤ) else 0)
      (bdChain τ) =
    (if P (τ.1 1) (τ.1 2) (τ.1 3) then 1 else 0) - (if P (τ.1 0) (τ.1 2) (τ.1 3) then 1 else 0)
      + (if P (τ.1 0) (τ.1 1) (τ.1 3) then 1 else 0)
      - (if P (τ.1 0) (τ.1 1) (τ.1 2) then 1 else 0) := by
  rw [bdChain, map_sum, Fin.sum_univ_four]
  simp only [map_zsmul, linearCombination_single, one_smul]
  have e : ∀ (i : Fin 4) (k : Fin 3), (τ.face i).1 k = τ.1 (i.succAbove k) := fun _ _ => rfl
  simp only [e]
  have a : ((0 : Fin 4).succAbove 0, (0 : Fin 4).succAbove 1, (0 : Fin 4).succAbove 2) =
    (1, 2, 3) := by decide
  have b : ((1 : Fin 4).succAbove 0, (1 : Fin 4).succAbove 1, (1 : Fin 4).succAbove 2) =
    (0, 2, 3) := by decide
  have c : ((2 : Fin 4).succAbove 0, (2 : Fin 4).succAbove 1, (2 : Fin 4).succAbove 2) =
    (0, 1, 3) := by decide
  have d : ((3 : Fin 4).succAbove 0, (3 : Fin 4).succAbove 1, (3 : Fin 4).succAbove 2) =
    (0, 1, 2) := by decide
  simp only [Prod.mk.injEq] at a b c d
  rw [a.1, a.2.1, a.2.2, b.1, b.2.1, b.2.2, c.1, c.2.1, c.2.2, d.1, d.2.1, d.2.2]
  split_ifs <;> simp

open Classical in
/-- The `1`-chain `(a < b)`, or `0`. -/
noncomputable def nd₁ (a b : α) : Chain α 1 →₀ ℤ :=
  if h : a < b then single ⟨![a, b], by
    refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
    fin_cases i; exact h⟩ 1 else 0

open Classical in
/-- The `2`-chain `(a < b < c)`, or `0`. -/
noncomputable def nd₂ (a b c : α) : Chain α 2 →₀ ℤ :=
  if h : a < b ∧ b < c then single (tri a b c h.1 h.2) 1 else 0

lemma nd₁_self (a : α) : nd₁ a a = 0 := by simp [nd₁]

lemma nd₂_left (a c : α) : nd₂ a a c = 0 := by simp [nd₂]

lemma nd₂_right (a b : α) : nd₂ a b b = 0 := by simp [nd₂]

lemma nd₁_of_lt {a b : α} (h : a < b) (h' : StrictMono ![a, b]) :
    nd₁ a b = single ⟨![a, b], h'⟩ 1 := by
  simp [nd₁, h]

lemma nd₁_face (a b c : α) (h1 : a < b) (h2 : b < c) (i : Fin 3) (h : (![a, b, c] : Fin 3 → α)
    (i.succAbove 0) < (![a, b, c] : Fin 3 → α) (i.succAbove 1)) :
    nd₁ ((![a, b, c] : Fin 3 → α) (i.succAbove 0)) ((![a, b, c] : Fin 3 → α) (i.succAbove 1)) =
      single ((tri a b c h1 h2).face i) 1 := by
  rw [nd₁, dif_pos h]
  congr 1
  apply Subtype.ext
  funext k
  fin_cases k <;> rfl

/-- **Boundary of a monotone triple.** -/
theorem od_nd₂ {a b c : α} (hab : a ≤ b) (hbc : b ≤ c) :
    od α 3 (nd₂ a b c) = nd₁ b c - nd₁ a c + nd₁ a b := by
  rcases hab.lt_or_eq with h1 | rfl
  · rcases hbc.lt_or_eq with h2 | rfl
    · rw [nd₂, dif_pos ⟨h1, h2⟩, od_two_single, one_smul, bdChain, Fin.sum_univ_three]
      have e0 := nd₁_face a b c h1 h2 0 h2
      have e1 := nd₁_face a b c h1 h2 1 (h1.trans h2)
      have e2 := nd₁_face a b c h1 h2 2 h1
      rw [show (0 : Fin 3).succAbove 0 = 1 from rfl, show (0 : Fin 3).succAbove 1 = 2 from rfl]
        at e0
      rw [show (1 : Fin 3).succAbove 0 = 0 from rfl, show (1 : Fin 3).succAbove 1 = 2 from rfl]
        at e1
      rw [show (2 : Fin 3).succAbove 0 = 0 from rfl, show (2 : Fin 3).succAbove 1 = 1 from rfl]
        at e2
      simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two,
        Matrix.head_cons, Matrix.tail_cons] at e0 e1 e2
      rw [e0, e1, e2]
      simp only [Fin.val_zero, pow_zero, one_smul, Fin.val_one, pow_one, neg_smul,
        Fin.val_two]
      abel
    · rw [nd₂_right, map_zero, nd₁_self]
      abel
  · rw [nd₂_left, map_zero, nd₁_self]
    abel

/-- Coefficients of `nd₂`. -/
lemma nd₂_apply_self {a b c : α} (h1 : a < b) (h2 : b < c) :
    nd₂ a b c (tri a b c h1 h2) = 1 := by
  simp [nd₂, h1, h2]

lemma nd₂_apply_ne {a b c : α} (σ : Chain α 2) (h : ¬ (σ.1 0 = a ∧ σ.1 1 = b ∧ σ.1 2 = c)) :
    nd₂ a b c σ = 0 := by
  classical
  unfold nd₂
  split_ifs with hh
  · rw [single_apply, if_neg]
    rintro rfl
    exact h ⟨rfl, rfl, rfl⟩
  · rfl

end CDCompact.Nerve
