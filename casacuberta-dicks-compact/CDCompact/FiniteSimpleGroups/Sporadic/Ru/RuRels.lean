/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ru.RuTables
import CFSG.Alternating.Multipliers.Carmichael

/-!
# `Ru` on `4060` points: the Carmichael relators

Part 2 of `Ru/RuFour.lean` (see its docstring): the Carmichael generators `A k` of `A₈` satisfy
`a_k³ = 1` and `(a_i a_j)² = 1`, one relator per theorem.
-/

namespace CDCompact.Ru4060

open TauCeti TauCeti.Sporadic Equiv
open CFSG.LocalAnalysis.ComponentInitial

/-! ### The Carmichael relators -/

theorem A0_cube : A0 ^ 3 = 1 := by decide +kernel

theorem A1_cube : A1 ^ 3 = 1 := by decide +kernel

theorem A2_cube : A2 ^ 3 = 1 := by decide +kernel

theorem A3_cube : A3 ^ 3 = 1 := by decide +kernel

theorem A4_cube : A4 ^ 3 = 1 := by decide +kernel

theorem A5_cube : A5 ^ 3 = 1 := by decide +kernel

theorem A01_sq : (A0 * A1) ^ 2 = 1 := by
  decide +kernel

theorem A02_sq : (A0 * A2) ^ 2 = 1 := by
  decide +kernel

theorem A03_sq : (A0 * A3) ^ 2 = 1 := by
  decide +kernel

theorem A04_sq : (A0 * A4) ^ 2 = 1 := by
  decide +kernel

theorem A05_sq : (A0 * A5) ^ 2 = 1 := by
  decide +kernel

theorem A12_sq : (A1 * A2) ^ 2 = 1 := by
  decide +kernel

theorem A13_sq : (A1 * A3) ^ 2 = 1 := by
  decide +kernel

theorem A14_sq : (A1 * A4) ^ 2 = 1 := by
  decide +kernel

theorem A15_sq : (A1 * A5) ^ 2 = 1 := by
  decide +kernel

theorem A23_sq : (A2 * A3) ^ 2 = 1 := by
  decide +kernel

theorem A24_sq : (A2 * A4) ^ 2 = 1 := by
  decide +kernel

theorem A25_sq : (A2 * A5) ^ 2 = 1 := by
  decide +kernel

theorem A34_sq : (A3 * A4) ^ 2 = 1 := by
  decide +kernel

theorem A35_sq : (A3 * A5) ^ 2 = 1 := by
  decide +kernel

theorem A45_sq : (A4 * A5) ^ 2 = 1 := by
  decide +kernel

/-- The images of the Carmichael generators of `A₈`. -/
def A : Fin 6 → Perm (Fin 4060) := ![A0, A1, A2, A3, A4, A5]

theorem A_cube : ∀ i, A i ^ 3 = 1 := by
  intro i
  fin_cases i
  exacts [A0_cube, A1_cube, A2_cube, A3_cube, A4_cube, A5_cube]

theorem A_sq_lt : ∀ i j : Fin 6, i < j → (A i * A j) ^ 2 = 1 := by
  intro i j h
  fin_cases i <;> fin_cases j
  · exact absurd h (by decide)
  · exact A01_sq
  · exact A02_sq
  · exact A03_sq
  · exact A04_sq
  · exact A05_sq
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact A12_sq
  · exact A13_sq
  · exact A14_sq
  · exact A15_sq
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact A23_sq
  · exact A24_sq
  · exact A25_sq
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact A34_sq
  · exact A35_sq
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact A45_sq
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)
  · exact absurd h (by decide)

theorem A_sq : ∀ i j, i ≠ j → (A i * A j) ^ 2 = 1 := by
  intro i j hij
  rcases lt_or_gt_of_ne hij with h | h
  · exact A_sq_lt i j h
  · exact sq_mul_comm_eq_one (A_sq_lt j i h)

end CDCompact.Ru4060
