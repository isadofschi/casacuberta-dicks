/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Gens

/-!
# `Fi₂₃` in dimension `253`: relators, part 3/5

The relators `33`–`48` of `fi23Presentation` hold at `Ca, …, Cj`, checked by
`decide +kernel` (about 48 matrix products). Written in the form that
`simp` gives to `Relator.eval` of `fi23Presentation_transcribed`; assembled in `Fi23Model`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

/-- Relator `33` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator33 : (Cb * Cj) ^ 2 = 1 := by decide +kernel

/-- Relator `34` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator34 : (Cc * Ce) ^ 2 = 1 := by decide +kernel

/-- Relator `35` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator35 : (Cc * Cf) ^ 2 = 1 := by decide +kernel

/-- Relator `36` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator36 : (Cc * Cg) ^ 2 = 1 := by decide +kernel

/-- Relator `37` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator37 : (Cc * Ch) ^ 2 = 1 := by decide +kernel

/-- Relator `38` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator38 : (Cc * Ci) ^ 2 = 1 := by decide +kernel

/-- Relator `39` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator39 : (Cc * Cj) ^ 2 = 1 := by decide +kernel

/-- Relator `40` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator40 : (Cd * Cf) ^ 2 = 1 := by decide +kernel

/-- Relator `41` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator41 : (Cd * Cg) ^ 2 = 1 := by decide +kernel

/-- Relator `42` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator42 : (Cd * Ci) ^ 2 = 1 := by decide +kernel

/-- Relator `43` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator43 : (Cd * Cj) ^ 2 = 1 := by decide +kernel

/-- Relator `44` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator44 : (Ce * Cg) ^ 2 = 1 := by decide +kernel

/-- Relator `45` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator45 : (Ce * Ch) ^ 2 = 1 := by decide +kernel

/-- Relator `46` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator46 : (Ce * Ci) ^ 2 = 1 := by decide +kernel

/-- Relator `47` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator47 : (Ce * Cj) ^ 2 = 1 := by decide +kernel

/-- Relator `48` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator48 : (Cf * Ch) ^ 2 = 1 := by decide +kernel

end CDCompact.Fi23253
