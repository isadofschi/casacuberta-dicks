/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNGens
import Mathlib.Algebra.Group.Commutator

/-!
# `HN` in dimension `133`: relators, part 2

The relators `10`–`18` (involving `d, t`) of `hnPresentation` hold at `Ca, …, Ct`, checked by `decide +kernel`.
Written in the form that `simp` gives to `Relator.eval` of `hnPresentation_transcribed`
(`Relator.eval_comm`: `⁅r, s⁆ = r * s * r⁻¹ * s⁻¹`); assembled in `HNModel`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.HN133

open commutatorElement

/-- Relator `10` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator10 : Cd ^ 2 = 1 := by decide +kernel

/-- Relator `11` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator11 : (Ca * Cd) ^ 2 = 1 := by decide +kernel

/-- Relator `12` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator12 : ⁅Cb⁻¹, Cd⁻¹⁆ = 1 := by decide +kernel

/-- Relator `13` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator13 : (Cc * Cb * Cc * Cb⁻¹)⁻¹ * Cd * (Cc * Cb * Cc * Cb⁻¹) * (Cc * Cd) ^ 3 = 1 := by decide +kernel

/-- Relator `14` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator14 : Ct ^ 5 = 1 := by decide +kernel

/-- Relator `15` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator15 : Ca⁻¹ * Ct * Ca * Ct ^ 2 = 1 := by decide +kernel

/-- Relator `16` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator16 : Cc⁻¹ * Ct * Cc * Ct⁻¹ ^ 2 = 1 := by decide +kernel

/-- Relator `17` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator17 : ⁅Ct⁻¹, Cb⁻¹⁆ = 1 := by decide +kernel

/-- Relator `18` of `hnPresentation` (indices from `0`) at the generators. -/
theorem relator18 : (Cd * Ct) ^ 3 = 1 := by decide +kernel

end CDCompact.HN133
