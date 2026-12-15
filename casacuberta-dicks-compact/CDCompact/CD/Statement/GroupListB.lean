/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups

/-!
# The group list of [SC25, Theorem B]

`IsThmBGroup G`: the list of [SC25, Theorem B] (`PSL₂(2^k)`, `k ≥ 2`; `PSL₂(3^k)`, `k ≥ 3` odd;
`PSL₂(q)`, `q ≡ 11, 19 mod 24`; `Sz(2^(2n+1))`, `n ≥ 1`). `InThmBOdd q`: the odd prime powers
`q` of this list.

## Source

[SC25, Theorem B]: the list of groups is the paper's.
-/

namespace CDCompact

/-- The list of [SC25, Theorem B]. -/
def IsThmBGroup (G : Type) [Group G] : Prop :=
  (∃ k, 2 ≤ k ∧ IsPSL2 G 2 k) ∨
  (∃ k, 3 ≤ k ∧ Odd k ∧ IsPSL2 G 3 k) ∨
  (∃ p k, (p ^ k % 24 = 11 ∨ p ^ k % 24 = 19) ∧ IsPSL2 G p k) ∨
  (∃ n, 1 ≤ n ∧ IsSuzuki G n)

/-- `q` is an odd prime power in Theorem B's list. -/
def InThmBOdd (q : ℕ) : Prop :=
  (∃ k, q = 3 ^ k ∧ Odd k ∧ 3 ≤ k) ∨ q % 24 = 11 ∨ q % 24 = 19

end CDCompact
