/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONGens

/-!
# `O'N` in dimension `154`: relators, part 2

The `8` additional relators of `GPLTable.ON.1` hold at `Ca, …, Cg`, checked by `decide +kernel`.
Written in the form that `simp` gives to `Relator.eval` of `onanPresentation_transcribed`
(`Relator.conj r s = s⁻¹ * (r * s)`); assembled in `ONModel`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.ON154

/-- Relator `21` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator21 : Cg ^ 4 = 1 := by decide +kernel

/-- Relator `22` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator22 : (Ca * Cf)⁻¹ * Cg ^ 2 = 1 := by decide +kernel

/-- Relator `23` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator23 : (Ca * Cf)⁻¹ * (Cc * Cd) ^ 4 = 1 := by decide +kernel

/-- Relator `24` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator24 : Cc * ((Cd * Cg * Cd * Cg)⁻¹ * (Cc * (Cd * Cg * Cd * Cg))) = 1 := by decide +kernel

/-- Relator `25` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator25 : Cd * ((Cc * Cg * Cc * Cg)⁻¹ * (Cd * (Cc * Cg * Cc * Cg))) = 1 := by decide +kernel

/-- Relator `26` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator26 : (Cb * Cc * Cd * Cg) ^ 5 = 1 := by decide +kernel

/-- Relator `27` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator27 : Cg * Cb * (Cc⁻¹ * (Cg * Cc)) * (Cb⁻¹ * (Cg * Cb)) * (Cc⁻¹ * (Cg * Cc)) = 1 := by decide +kernel

/-- Relator `28` of `onanPresentation` (indices from `0`) at the generators. -/
theorem relator28 : Cg * Ce * (Cd⁻¹ * (Cg * Cd)) * (Ce⁻¹ * (Cg * Ce)) * (Cd⁻¹ * (Cg * Cd)) = 1 := by decide +kernel

end CDCompact.ON154
