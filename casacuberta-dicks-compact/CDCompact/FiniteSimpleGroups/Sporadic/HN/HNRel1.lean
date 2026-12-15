/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNGens
import Mathlib.Algebra.Group.Commutator

/-!
# `HN` in dimension `133`: relators, part 1

The relators `0`–`9` (on `a, b, c`) of `hnPresentation` hold at `Ca, …, Ct`, checked by `decide +kernel`.
Written in the form that `simp` gives to `Relator.eval` of `hnPresentation_transcribed`
(`Relator.eval_comm`: `⁅r, s⁆ = r * s * r⁻¹ * s⁻¹`); assembled in `HNModel`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.HN133

open commutatorElement

/-- Relator `0` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator0 : Ca ^ 4 = 1 := by decide +kernel

/-- Relator `1` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator1 : ⁅(Ca ^ 2)⁻¹, Cb⁻¹⁆ = 1 := by decide +kernel

/-- Relator `2` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator2 : Cb ^ 7 = 1 := by decide +kernel

/-- Relator `3` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator3 : (Ca * Cb ^ 2) ^ 4 = 1 := by decide +kernel

/-- Relator `4` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator4 : Ca⁻¹ ^ 2 * (Ca * Cb * Ca * Cb ^ 3) ^ 3 = 1 := by decide +kernel

/-- Relator `5` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator5 : ((Ca * Cb) ^ 3 * Ca * Cb⁻¹ ^ 3) ^ 2 = 1 := by decide +kernel

/-- Relator `6` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator6 : Cc ^ 2 * Ca ^ 2 = 1 := by decide +kernel

/-- Relator `7` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator7 : ⁅Ca⁻¹, Cc⁻¹⁆ = 1 := by decide +kernel

/-- Relator `8` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator8 : ⁅(Cb * Ca * Cb)⁻¹, Cc⁻¹⁆ = 1 := by decide +kernel

/-- Relator `9` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator9 : (Cb * Ca * Cb ^ 3 * Cc) ^ 3 = 1 := by decide +kernel

end CDCompact.HN133
