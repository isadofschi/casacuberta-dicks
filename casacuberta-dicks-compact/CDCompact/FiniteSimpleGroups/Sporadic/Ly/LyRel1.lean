/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyGens

/-!
# `Ly` in dimension `111`: relators, part 1/4

The relators `0`–`21` of `Lyons.presentation` hold at `Ca, …, Cz`, checked by
`decide +kernel` (about 300 matrix products). Written in the form that `simp` gives to
`Relator.eval` of `Lyons.presentation_transcribed` (`Relator.eval_conj`: `s⁻¹ * r * s`,
`Relator.eval_div`: `r / s`, `Relator.eval_commInvInv`: `r⁻¹ * s⁻¹ * r * s`); assembled in `LyModel`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

/-- Relator `0` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator0 : Ca ^ 8 = 1 := by decide +kernel

/-- Relator `1` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator1 : Cb ^ 5 = 1 := by decide +kernel

/-- Relator `2` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator2 : (Ca * Cb) ^ 4 = 1 := by decide +kernel

/-- Relator `3` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator3 : (Ca ^ 2)⁻¹ * Cb⁻¹ * (Ca ^ 2) * Cb = 1 := by decide +kernel

/-- Relator `4` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator4 : (Ca⁻¹ * Cb⁻¹ * Ca * Cb) ^ 3 = 1 := by decide +kernel

/-- Relator `5` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator5 : Cc ^ 5 = 1 := by decide +kernel

/-- Relator `6` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator6 : (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) ^ 5 = 1 := by decide +kernel

/-- Relator `7` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator7 : Cc⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ * Cc * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) = 1 := by decide +kernel

/-- Relator `8` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator8 : (Ca⁻¹ * Cc * Ca)⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ * (Ca⁻¹ * Cc * Ca) * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) = 1 := by decide +kernel

/-- Relator `9` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator9 : (Cb⁻¹ * Cc * Cb)⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ * (Cb⁻¹ * Cc * Cb) * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) = 1 := by decide +kernel

/-- Relator `10` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator10 : (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) = 1 := by decide +kernel

/-- Relator `11` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator11 : Cc⁻¹ * (Cb⁻¹ * Cc * Cb)⁻¹ * Cc * (Cb⁻¹ * Cc * Cb) / ((Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ ^ 2) = 1 := by decide +kernel

/-- Relator `12` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator12 : Cc⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ * Cc * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) / ((Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) ^ 2) = 1 := by decide +kernel

/-- Relator `13` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator13 : (Ca⁻¹ * Cc * Ca)⁻¹ * (Cb⁻¹ * Cc * Cb)⁻¹ * (Ca⁻¹ * Cc * Ca) * (Cb⁻¹ * Cc * Cb) / (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ = 1 := by decide +kernel

/-- Relator `14` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator14 : (Ca⁻¹ * Cc * Ca)⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ * (Ca⁻¹ * Cc * Ca) * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) = 1 := by decide +kernel

/-- Relator `15` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator15 : (Cb⁻¹ * Cc * Cb)⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ * (Cb⁻¹ * Cc * Cb) * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) / (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ = 1 := by decide +kernel

/-- Relator `16` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator16 : Ca⁻¹ * (Ca⁻¹ * Cc * Ca) * Ca / (Cc⁻¹ ^ 2) = 1 := by decide +kernel

/-- Relator `17` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator17 : Ca⁻¹ * (Cb⁻¹ * Cc * Cb) * Ca / ((Cb⁻¹ * Cc * Cb)⁻¹ ^ 2 * Cc * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)) = 1 := by decide +kernel

/-- Relator `18` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator18 : Ca⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) * Ca / (Cc * (Ca⁻¹ * Cc * Ca)⁻¹ * (Cb⁻¹ * Cc * Cb)⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) * Cc * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)) = 1 := by decide +kernel

/-- Relator `19` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator19 : Ca⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) * Ca / ((Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) ^ 2) = 1 := by decide +kernel

/-- Relator `20` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator20 : Cb⁻¹ * (Ca⁻¹ * Cc * Ca) * Cb / (Ca⁻¹ * Cc * Ca * (Cb⁻¹ * Cc * Cb) * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ * Cc⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹) = 1 := by decide +kernel

/-- Relator `21` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator21 : Cb⁻¹ * (Cb⁻¹ * Cc * Cb) * Cb / (Cc ^ 2 * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) * ((Cb⁻¹ * Cc * Cb)⁻¹ ^ 2)) = 1 := by decide +kernel

end CDCompact.Ly111
