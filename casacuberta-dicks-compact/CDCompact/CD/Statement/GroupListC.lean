/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups

/-!
# The group list of [PSC25, Theorem C]

`IsThmCGroup G`: the list of [PSC25, Theorem C] (`PSL₂(q)`, `q > 5`, `q ≡ 5, 13 mod 24`).
`InThmC q`: the prime powers `q` of this list.

## Source

[PSC25, Theorem C]: the list of groups is the paper's.
-/

namespace CDCompact

/-- The list of [PSC25, Theorem C]. -/
def IsThmCGroup (G : Type) [Group G] : Prop :=
  ∃ p k, 5 < p ^ k ∧ (p ^ k % 24 = 5 ∨ p ^ k % 24 = 13) ∧ IsPSL2 G p k

/-- `q` is in Theorem C's list. -/
def InThmC (q : ℕ) : Prop :=
  5 < q ∧ (q % 24 = 5 ∨ q % 24 = 13)

end CDCompact
