/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONGens

/-!
# `O'N` in dimension `154`: relators, part 1

The `21` Coxeter relators (squares and pair powers) hold at `Ca, …, Cg`, checked by `decide +kernel`.
Written in the form that `simp` gives to `Relator.eval` of `onanPresentation_transcribed`
(`Relator.conj r s = s⁻¹ * (r * s)`); assembled in `ONModel`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.ON154

/-- Relator `0` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator0 : Ca ^ 2 = 1 := by decide +kernel

/-- Relator `1` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator1 : Cb ^ 2 = 1 := by decide +kernel

/-- Relator `2` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator2 : Cc ^ 2 = 1 := by decide +kernel

/-- Relator `3` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator3 : Cd ^ 2 = 1 := by decide +kernel

/-- Relator `4` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator4 : Ce ^ 2 = 1 := by decide +kernel

/-- Relator `5` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator5 : Cf ^ 2 = 1 := by decide +kernel

/-- Relator `6` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator6 : (Ca * Cb) ^ 3 = 1 := by decide +kernel

/-- Relator `7` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator7 : (Cb * Cc) ^ 3 = 1 := by decide +kernel

/-- Relator `8` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator8 : (Cc * Cd) ^ 8 = 1 := by decide +kernel

/-- Relator `9` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator9 : (Cd * Ce) ^ 3 = 1 := by decide +kernel

/-- Relator `10` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator10 : (Ce * Cf) ^ 3 = 1 := by decide +kernel

/-- Relator `11` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator11 : (Ca * Cc) ^ 2 = 1 := by decide +kernel

/-- Relator `12` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator12 : (Ca * Cd) ^ 2 = 1 := by decide +kernel

/-- Relator `13` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator13 : (Ca * Ce) ^ 2 = 1 := by decide +kernel

/-- Relator `14` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator14 : (Ca * Cf) ^ 2 = 1 := by decide +kernel

/-- Relator `15` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator15 : (Cb * Cd) ^ 2 = 1 := by decide +kernel

/-- Relator `16` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator16 : (Cb * Ce) ^ 2 = 1 := by decide +kernel

/-- Relator `17` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator17 : (Cb * Cf) ^ 2 = 1 := by decide +kernel

/-- Relator `18` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator18 : (Cc * Ce) ^ 2 = 1 := by decide +kernel

/-- Relator `19` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator19 : (Cc * Cf) ^ 2 = 1 := by decide +kernel

/-- Relator `20` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator20 : (Cd * Cf) ^ 2 = 1 := by decide +kernel

end CDCompact.ON154
