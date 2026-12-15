/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyGens

/-!
# `Ly` in dimension `111`: relators, part 2/4

The relators `22`–`41` of `Lyons.presentation` hold at `Ca, …, Cz`, checked by
`decide +kernel` (about 292 matrix products). Written in the form that `simp` gives to
`Relator.eval` of `Lyons.presentation_transcribed` (`Relator.eval_conj`: `s⁻¹ * r * s`,
`Relator.eval_div`: `r / s`, `Relator.eval_commInvInv`: `r⁻¹ * s⁻¹ * r * s`); assembled in `LyModel`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

/-- Relator `22` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator22 : Cb⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) * Cb / (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) = 1 := by decide +kernel

/-- Relator `23` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator23 : Ce / (Cb⁻¹ ^ 2 * (Ca⁻¹ * Cc⁻¹ * Ca * Cc) * Ca⁻¹ * Cc * Ca * Cd * Cc * Cb * Ca * Cb⁻¹ * Cd * Cc * Cd) = 1 := by decide +kernel

/-- Relator `24` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator24 : Ce ^ 2 = 1 := by decide +kernel

/-- Relator `25` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator25 : Ce⁻¹ * Cc * Ce / (Cb * (Cb⁻¹ * Cc * Cb) * Cb * Cc⁻¹) = 1 := by decide +kernel

/-- Relator `26` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator26 : Ce⁻¹ * (Cb⁻¹ * Cc * Cb) * Ce / (Cb ^ 2 * Ca * (Ca⁻¹ * Cc * Ca) * Cc⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ * Ca⁻¹) = 1 := by decide +kernel

/-- Relator `27` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator27 : Ce⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹) * Ce / (Cb ^ 2 * (Cb⁻¹ * Cc * Cb)⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)) = 1 := by decide +kernel

/-- Relator `28` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator28 : Ce⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) * Ce / (Cc * (Cb⁻¹ * Cc * Cb)⁻¹ * Cc * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹) = 1 := by decide +kernel

/-- Relator `29` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator29 : Ce * (Ca ^ 2) * Ce / (Ca * (Cb ^ 2) * Ca * Cb⁻¹ * Ca * Cc * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹) = 1 := by decide +kernel

/-- Relator `30` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator30 : Ce⁻¹ * Cb * Ce / (Cc * (Cb⁻¹ * Cc * Cb)⁻¹ * ((Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ ^ 2)) = 1 := by decide +kernel

/-- Relator `31` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator31 : Ce * Ca * (Cb ^ 2) * Ca * Cb⁻¹ * Ca * Ce / (Ca ^ 2 * Cc * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹) = 1 := by decide +kernel

/-- Relator `32` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator32 : Ce * (Ca⁻¹ * Cc * Ca) * Ce * (Ca⁻¹ * Cc * Ca)⁻¹ * Ce * (Ca⁻¹ * Cc * Ca) * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ * Ca * (Cb⁻¹ * Cc * Cb) * (Ca ^ 3) = 1 := by decide +kernel

/-- Relator `33` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator33 : Cd / (Ca * (Cb ^ 2) * Ca⁻¹ * Cb⁻¹ * Cc⁻¹ * (Cb⁻¹⁻¹ * Cc * Cb⁻¹)⁻¹ * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ * Ca * Ce * Ca * Ce * Ca * (Ca⁻¹ * Cc * Ca)⁻¹ * Cb * Ce) = 1 := by decide +kernel

/-- Relator `34` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator34 : Cd ^ 2 / (Ca ^ 4) = 1 := by decide +kernel

/-- Relator `35` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator35 : Cb⁻¹ * Cd⁻¹ * Cb * Cd = 1 := by decide +kernel

/-- Relator `36` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator36 : Cd⁻¹ * Ca * Cd / (Ca ^ 3) = 1 := by decide +kernel

/-- Relator `37` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator37 : (Cd * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))) ^ 5 = 1 := by decide +kernel

/-- Relator `38` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator38 : Cd * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) * Cd * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca))⁻¹ * Cd * (Cc⁻¹ * (Ca⁻¹ * Cc * Ca)⁻¹ * Cc * (Ca⁻¹ * Cc * Ca)) * (Ca⁻¹ ^ 2) = 1 := by decide +kernel

/-- Relator `39` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator39 : Cz⁻¹ * Cc * Cz / (Ca⁻¹ * Cb⁻¹ * Ca⁻¹ * Cb * Cc⁻¹ * Cb⁻¹ * Ca * Cc⁻¹ * Cb * Ca) = 1 := by decide +kernel

/-- Relator `40` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator40 : Cz⁻¹ * (Ca⁻¹ * Cc * Ca) * Cz / (Cb⁻¹ ^ 2 * Ca * Cc * Ca⁻¹ * Cb * Cc * Cb) = 1 := by decide +kernel

/-- Relator `41` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator41 : Cz⁻¹ * (Cb⁻¹ * Cc * Cb) * Cz / (Ca⁻¹ * Cb⁻¹ * Ca⁻¹ * Cc * Ca * Cb * Ca) = 1 := by decide +kernel

end CDCompact.Ly111
