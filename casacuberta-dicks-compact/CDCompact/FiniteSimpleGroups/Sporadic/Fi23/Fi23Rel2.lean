/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Gens

/-!
# `Fi₂₃` in dimension `253`: relators, part 2/5

The relators `17`–`32` of `fi23Presentation` hold at `Ca, …, Cj`, checked by
`decide +kernel` (about 50 matrix products). Written in the form that
`simp` gives to `Relator.eval` of `fi23Presentation_transcribed`; assembled in `Fi23Model`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

/-- Relator `17` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator17 : (Cd * Ch) ^ 3 = 1 := by decide +kernel

/-- Relator `18` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator18 : (Ch * Ci) ^ 3 = 1 := by decide +kernel

/-- Relator `19` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator19 : (Ca * Cc) ^ 2 = 1 := by decide +kernel

/-- Relator `20` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator20 : (Ca * Cd) ^ 2 = 1 := by decide +kernel

/-- Relator `21` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator21 : (Ca * Ce) ^ 2 = 1 := by decide +kernel

/-- Relator `22` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator22 : (Ca * Cf) ^ 2 = 1 := by decide +kernel

/-- Relator `23` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator23 : (Ca * Cg) ^ 2 = 1 := by decide +kernel

/-- Relator `24` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator24 : (Ca * Ch) ^ 2 = 1 := by decide +kernel

/-- Relator `25` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator25 : (Ca * Ci) ^ 2 = 1 := by decide +kernel

/-- Relator `26` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator26 : (Ca * Cj) ^ 2 = 1 := by decide +kernel

/-- Relator `27` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator27 : (Cb * Cd) ^ 2 = 1 := by decide +kernel

/-- Relator `28` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator28 : (Cb * Ce) ^ 2 = 1 := by decide +kernel

/-- Relator `29` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator29 : (Cb * Cf) ^ 2 = 1 := by decide +kernel

/-- Relator `30` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator30 : (Cb * Cg) ^ 2 = 1 := by decide +kernel

/-- Relator `31` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator31 : (Cb * Ch) ^ 2 = 1 := by decide +kernel

/-- Relator `32` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator32 : (Cb * Ci) ^ 2 = 1 := by decide +kernel

end CDCompact.Fi23253
