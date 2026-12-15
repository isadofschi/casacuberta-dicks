/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyGens

/-!
# `Ly` in dimension `111`: relators, part 3/4

The relators `42`–`51` of `Lyons.presentation` hold at `Ca, …, Cz`, checked by
`decide +kernel` (about 275 matrix products). Written in the form that `simp` gives to
`Relator.eval` of `Lyons.presentation_transcribed` (`Relator.eval_conj`: `s⁻¹ * r * s`,
`Relator.eval_div`: `r / s`, `Relator.eval_commInvInv`: `r⁻¹ * s⁻¹ * r * s`); assembled in `LyModel`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

/-- Relator `42` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator42 : Cz⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) * Cz / (Cb⁻¹ * Ca⁻¹ * Cb * Cc * Cb⁻¹ * Ca * Cb) = 1 := by decide +kernel

/-- Relator `43` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator43 : Cz⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) * Cz / (Cb ^ 2 * Ca⁻¹ * Cb⁻¹ * Cc * Cb * Ca * Cc * (Cb⁻¹ ^ 2) * Cc⁻¹) = 1 := by decide +kernel

/-- Relator `44` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator44 : Cz⁻¹ * Ca * Cz / (Ca⁻¹ ^ 3) = 1 := by decide +kernel

/-- Relator `45` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator45 : Cz⁻¹ * (Cb⁻¹⁻¹ * Ca * Cb⁻¹) * Cz / (Cb * Ca⁻¹ * Cb⁻¹ * (Ca⁻¹ ^ 2)) = 1 := by decide +kernel

/-- Relator `46` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator46 : Cz⁻¹ * ((Cb⁻¹ ^ 2)⁻¹ * Ca * (Cb⁻¹ ^ 2)) * Cz / (Ca * (Cb ^ 2) * Ca * (Cb⁻¹ ^ 2) * Ca⁻¹) = 1 := by decide +kernel

/-- Relator `47` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator47 : Cz ^ 2 / (Ca ^ 2) = 1 := by decide +kernel

/-- Relator `48` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator48 : ((Cb ^ 2)⁻¹ * Ca * (Cb ^ 2) * Cz) ^ 3 * (Ca ^ 2) = 1 := by decide +kernel

/-- Relator `49` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator49 : Cc⁻¹ * Cd⁻¹ * Ca⁻¹ * Cc⁻¹ * Ca⁻¹ * Cb * Cc⁻¹ * Cd⁻¹ * Cz * (Ca⁻¹ * Cd * Cb⁻¹ * Cc⁻¹ * Ca⁻¹ * Cb * Cc⁻¹ * Cd⁻¹ * Cb * Cc⁻¹ * Cb⁻¹ * Ca⁻¹ * Cc⁻¹ * Ca * Cb⁻¹ * Ca * Cb * Ca * Cb⁻¹) * Cz * (Ca⁻¹ * Cc⁻¹ * Cd⁻¹ * Ca * Cc⁻¹ * Cb⁻¹ * Ca * Cc⁻¹ * Cd⁻¹ * Ca⁻¹ * Cc⁻¹ * Ca * Cc * (Cb⁻¹ ^ 2) * Cc⁻¹ * Cb⁻¹ * Ca⁻¹ * (Cb⁻¹ ^ 2)) * Cz = 1 := by decide +kernel

/-- Relator `50` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator50 : Cz⁻¹ * Cd⁻¹ * Cz⁻¹ * (Ca⁻¹ * Cc⁻¹ * Cd⁻¹ * Cb * Ca⁻¹ * Cb⁻¹ * Cc⁻¹ * Cd⁻¹ * Cb * Ca⁻¹ * Cb⁻¹ * Cc⁻¹ * Cb⁻¹ * Ca * (Cb⁻¹ ^ 2) * Ca * Cb⁻¹) * Cz * Cd * Cz * (Ca * Cb * Ca⁻¹ * (Cb ^ 2) * Ca⁻¹ * (Cb ^ 2) * Cc⁻¹ * Ca * Cc * Cb * Cc * Cb⁻¹ * Cd * Cc * (Cb⁻¹ ^ 2) * Cd * Cc * Cb * Cc) = 1 := by decide +kernel

/-- Relator `51` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator51 : Cz * (Cb * Ca * Cb⁻¹ * Ca⁻¹ * (Cb⁻¹ ^ 2) * Ca⁻¹ * Cb⁻¹ * Cc * (Cb ^ 2) * Cc * Cb * Cd * Cc * (Cb⁻¹ ^ 2) * Cd * Cc * Cb * Cc) * Cz * (Ca * (Cb⁻¹ ^ 2) * Ca⁻¹ * Cc * Cb * Cc⁻¹ * Cb * Ca⁻¹ * (Cc⁻¹ ^ 2) * Cd * Cc * Ca * Cc * Ca⁻¹ * Cc * Cb⁻¹ * Cd⁻¹) * Cz⁻¹ * (Cc⁻¹ * Cb⁻¹ * Cc⁻¹ * Cd⁻¹ * (Cb ^ 2) * Cc⁻¹ * Cd⁻¹ * Cb⁻¹ * Cc⁻¹ * (Cb⁻¹ ^ 2) * Cc⁻¹ * Cb * Ca * (Cb ^ 2) * Ca * Cb * Ca⁻¹ * Cb⁻¹) * Cz⁻¹ * (Cd⁻¹ * Ca * Cc * Cb * Cc * Ca⁻¹ * Cc⁻¹ * Cd⁻¹ * Ca * Cb⁻¹ * Ca⁻¹ * Cc * Ca⁻¹ * (Cb⁻¹ ^ 2) * Ca⁻¹ * Cb * Ca⁻¹) = 1 := by decide +kernel

end CDCompact.Ly111
