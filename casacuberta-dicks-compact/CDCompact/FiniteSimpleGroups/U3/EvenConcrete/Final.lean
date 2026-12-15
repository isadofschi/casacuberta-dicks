/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Main
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.M4Frame
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Singer

/-!
# The field `KE k = 𝔽_{4^k}`

`KE k = GaloisField 2 (2k)`, the field of the model `PSUJ (KE k) 2 k` of `U₃(2^k)`, and `card_KE`.
The explicit subgroups `M1E, M2E, M3E, M4E j, M5E` carry `U3EvenStd` by
`U3EvenConcrete.u3EvenStdModel` (`FiniteSimpleGroups/U3/HartleyCover/Final.lean`, where
the cover clause, Hartley's theorem `HartleyCover.hartleyCover`, is proved), and
`U3EvenConcrete.u3EvenStdExt` transports this to TauCeti's `U3Group`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne
open scoped MatrixGroups

noncomputable section

namespace CDCompact.U3EvenConcrete

/-- `𝔽_{q²}`, `q = 2^k`. -/
abbrev KE (k : ℕ) : Type := GaloisField 2 (2 * k)

theorem card_KE {k : ℕ} (hk : 1 ≤ k) : Nat.card (KE k) = (2 ^ k) ^ 2 := by
  rw [GaloisField.card _ _ (by omega), ← pow_mul, mul_comm]

end CDCompact.U3EvenConcrete
