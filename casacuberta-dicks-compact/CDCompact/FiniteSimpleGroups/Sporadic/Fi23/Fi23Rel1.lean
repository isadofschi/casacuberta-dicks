/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Gens

/-!
# `Fi₂₃` in dimension `253`: relators, part 1/5

The relators `0`–`16` of `fi23Presentation` hold at `Ca, …, Cj`, checked by
`decide +kernel` (about 48 matrix products). Written in the form that
`simp` gives to `Relator.eval` of `fi23Presentation_transcribed`; assembled in `Fi23Model`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

/-- Relator `0` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator0 : Ca ^ 2 = 1 := by decide +kernel

/-- Relator `1` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator1 : Cb ^ 2 = 1 := by decide +kernel

/-- Relator `2` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator2 : Cc ^ 2 = 1 := by decide +kernel

/-- Relator `3` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator3 : Cd ^ 2 = 1 := by decide +kernel

/-- Relator `4` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator4 : Ce ^ 2 = 1 := by decide +kernel

/-- Relator `5` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator5 : Cf ^ 2 = 1 := by decide +kernel

/-- Relator `6` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator6 : Cg ^ 2 = 1 := by decide +kernel

/-- Relator `7` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator7 : Ch ^ 2 = 1 := by decide +kernel

/-- Relator `8` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator8 : Ci ^ 2 = 1 := by decide +kernel

/-- Relator `9` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator9 : Cj ^ 2 = 1 := by decide +kernel

/-- Relator `10` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator10 : (Ca * Cb) ^ 3 = 1 := by decide +kernel

/-- Relator `11` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator11 : (Cb * Cc) ^ 3 = 1 := by decide +kernel

/-- Relator `12` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator12 : (Cc * Cd) ^ 3 = 1 := by decide +kernel

/-- Relator `13` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator13 : (Cd * Ce) ^ 3 = 1 := by decide +kernel

/-- Relator `14` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator14 : (Ce * Cf) ^ 3 = 1 := by decide +kernel

/-- Relator `15` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator15 : (Cf * Cg) ^ 3 = 1 := by decide +kernel

/-- Relator `16` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator16 : (Cg * Cj) ^ 3 = 1 := by decide +kernel

end CDCompact.Fi23253
