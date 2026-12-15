/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Data.Sym.Sym2

/-!
# Unordered pairs drawn from three elements

For three distinct `t₁ t₂ t₃ : α`:
* `Sym2.false_of_three_mem`: an unordered pair cannot contain all three;
* `Sym2.eq_or_eq_or_eq_of_forall_mem`: a non-diagonal pair with members among them is
  `s(t₁, t₂)`, `s(t₁, t₃)` or `s(t₂, t₃)`.
-/

namespace Sym2

variable {α : Type*} {t₁ t₂ t₃ : α}

theorem false_of_three_mem (h12 : t₁ ≠ t₂) (h13 : t₁ ≠ t₃) (h23 : t₂ ≠ t₃)
    (z : Sym2 α) (h1 : t₁ ∈ z) (h2 : t₂ ∈ z) (h3 : t₃ ∈ z) : False := by
  induction z using Sym2.ind with
  | h a b =>
    rw [Sym2.mem_iff] at h1 h2 h3
    rcases h1 with rfl | rfl <;> rcases h2 with rfl | rfl <;> rcases h3 with rfl | rfl <;>
      simp_all

theorem eq_or_eq_or_eq_of_forall_mem (h12 : t₁ ≠ t₂) (h13 : t₁ ≠ t₃) (h23 : t₂ ≠ t₃)
    (z : Sym2 α) (hd : ¬ z.IsDiag) (hm : ∀ t ∈ z, t = t₁ ∨ t = t₂ ∨ t = t₃) :
    z = s(t₁, t₂) ∨ z = s(t₁, t₃) ∨ z = s(t₂, t₃) := by
  induction z using Sym2.ind with
  | h a b =>
    rw [Sym2.mk_isDiag_iff] at hd
    have ha := hm a (Sym2.mem_mk_left a b)
    have hb := hm b (Sym2.mem_mk_right a b)
    rcases ha with rfl | rfl | rfl <;> rcases hb with rfl | rfl | rfl <;>
      simp_all

end Sym2
