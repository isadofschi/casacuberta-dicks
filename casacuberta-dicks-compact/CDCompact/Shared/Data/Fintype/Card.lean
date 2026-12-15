/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.BigOperators.Group.Finset.Basic
import Mathlib.Data.Fintype.Card
import Mathlib.SetTheory.Cardinal.Finite

/-!
# Counting a subtype fibre by fibre

`Nat.card_subtype_comp_eq_sum`: for `f : α → β` between finite types and a predicate `p` on `β`,
`#{i | p (f i)} = ∑_{b, p b} #{i | f i = b}`.
-/

/-- Counting a subtype along a map, fibre by fibre. -/
theorem Nat.card_subtype_comp_eq_sum {α β : Type*} [Fintype α] [Fintype β] [DecidableEq β]
    (f : α → β) (p : β → Prop) [DecidablePred p] :
    Nat.card {i // p (f i)} = ∑ b ∈ Finset.univ.filter p, Nat.card {i // f i = b} := by
  classical
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype,
    Finset.card_eq_sum_card_fiberwise (f := f) (t := Finset.univ.filter p)
      (fun i hi => by simpa using hi)]
  refine Finset.sum_congr rfl fun b hb => ?_
  rw [Nat.card_eq_fintype_card, Fintype.card_subtype, Finset.filter_filter]
  congr 1
  ext i
  simp only [Finset.mem_filter, Finset.mem_univ, true_and]
  constructor
  · exact fun h => h.2
  · intro h; exact ⟨h ▸ (Finset.mem_filter.mp hb).2, h⟩
