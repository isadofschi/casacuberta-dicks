/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyGens

/-!
# `Ly` in dimension `111`: relators, part 4/4

The relators `52`–`52` of `Lyons.presentation` hold at `Ca, …, Cz`, checked by
`decide +kernel` (about 45 matrix products). Written in the form that `simp` gives to
`Relator.eval` of `Lyons.presentation_transcribed` (`Relator.eval_conj`: `s⁻¹ * r * s`,
`Relator.eval_div`: `r / s`, `Relator.eval_commInvInv`: `r⁻¹ * s⁻¹ * r * s`); assembled in `LyModel`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

/-- Relator `52` of `Lyons.presentation` (indices from `0`) at the generators. -/
theorem relator52 : Cz * (Cb * Cd) * Cz * (Cb ^ 2 * Ca⁻¹ * Cb⁻¹ * Ca⁻¹ * (Cb ^ 2) * Cc⁻¹ * Ca * Cc * Ca⁻¹ * Cc⁻¹ * Cd * Cc⁻¹ * (Cb ^ 2) * Ca⁻¹ * Cc * Cb) * Cz⁻¹ * (Cd⁻¹ * Cb⁻¹) * Cz⁻¹ * (Cc⁻¹ * Ca⁻¹ * Cc * Cb * Cc⁻¹ * Cd⁻¹ * Cc * Ca⁻¹ * Cc * Ca * Cc * Cb⁻¹ * Ca⁻¹ * Cb⁻¹ * Ca⁻¹ * Cb) = 1 := by decide +kernel

end CDCompact.Ly111
