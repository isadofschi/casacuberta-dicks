/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Gens

/-!
# `Fi₂₃` in dimension `253`: relators, part 4/5

The relators `49`–`55` of `fi23Presentation` hold at `Ca, …, Cj`, checked by
`decide +kernel` (about 37 matrix products). Written in the form that
`simp` gives to `Relator.eval` of `fi23Presentation_transcribed`; assembled in `Fi23Model`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

/-- Relator `49` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator49 : (Cf * Ci) ^ 2 = 1 := by decide +kernel

/-- Relator `50` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator50 : (Cf * Cj) ^ 2 = 1 := by decide +kernel

/-- Relator `51` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator51 : (Cg * Ch) ^ 2 = 1 := by decide +kernel

/-- Relator `52` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator52 : (Cg * Ci) ^ 2 = 1 := by decide +kernel

/-- Relator `53` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator53 : (Ch * Cj) ^ 2 = 1 := by decide +kernel

/-- Relator `54` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator54 : (Ci * Cj) ^ 2 = 1 := by decide +kernel

/-- Relator `55` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator55 : (Cd * Cc * Cb * Cd * Ce * Cf * Cd * Ch * Ci) ^ 10 = 1 := by decide +kernel

end CDCompact.Fi23253
