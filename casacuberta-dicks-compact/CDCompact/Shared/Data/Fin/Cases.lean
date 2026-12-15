/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Data.Fin.Basic

/-!
# Case splits on `Fin 2`, `Fin 3`, `Fin 4`

The elements of `Fin n` for `n ≤ 4`, as a disjunction of equalities with numerals, for
`rcases Fin.three_cases j with rfl | rfl | rfl`.
-/

namespace Fin

theorem two_cases (j : Fin 2) : j = 0 ∨ j = 1 := by revert j; decide

theorem three_cases (j : Fin 3) : j = 0 ∨ j = 1 ∨ j = 2 := by revert j; decide

theorem four_cases (j : Fin 4) : j = 0 ∨ j = 1 ∨ j = 2 ∨ j = 3 := by revert j; decide

end Fin
