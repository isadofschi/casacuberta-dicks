/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.SpecificGroups.Alternating
import Mathlib.GroupTheory.GroupAction.MultipleTransitivity

/-!
# `Aₙ` is `4`-transitive for `n ≥ 6`

Proof of `CDCompact.alternatingFourTransitive` from
Mathlib's `(n-2)`-transitivity of `Aₙ`.
-/

namespace CDCompact

/-- **Alternating groups are `4`-transitive**: `Aₙ` acts
`4`-transitively on `n` points for `n ≥ 6`. -/
theorem alternatingFourTransitive :
    ∀ n : ℕ, 6 ≤ n → MulAction.IsMultiplyPretransitive (alternatingGroup (Fin n)) (Fin n) 4 := by
  intro n hn
  haveI := alternatingGroup.isMultiplyPretransitive (Fin n)
  exact MulAction.isMultiplyPretransitive_of_le (n := Nat.card (Fin n) - 2)
    (by simp; omega) (by simp)

end CDCompact
