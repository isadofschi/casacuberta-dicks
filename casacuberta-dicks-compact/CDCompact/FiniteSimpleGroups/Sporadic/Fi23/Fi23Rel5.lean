/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Gens

/-!
# `Fi₂₃` in dimension `253`: relators, part 5/5

The relators `56`–`56` of `fi23Presentation` hold at `Ca, …, Cj`, checked by
`decide +kernel` (about 15 matrix products). Written in the form that
`simp` gives to `Relator.eval` of `fi23Presentation_transcribed`; assembled in `Fi23Model`.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

/-- Relator `56` of `fi23Presentation` (indices from `0`) at the generators. -/
theorem relator56 : (Ca * Cb * Cc * Cd * Ce * Cf * Ch) ^ 9 = 1 := by decide +kernel

end CDCompact.Fi23253
