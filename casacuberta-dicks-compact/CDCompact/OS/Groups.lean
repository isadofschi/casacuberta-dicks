/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Data.Groups

/-!
# The group list of Oliver–Segev Theorem A

`IsOSGroup G`: `G` is isomorphic to `PSL₂(2^k)` (`k ≥ 2`), to `PSL₂(q)` (`q ≥ 5`,
`q ≡ ±3 mod 8`) or to `Sz(2^(2n+1))` (`n ≥ 1`) ([OS02, Theorem A]).
-/

namespace CDCompact

/-- The list of Oliver–Segev Theorem A: `PSL₂(2^k)` (`k ≥ 2`), `PSL₂(q)` (`q ≥ 5`,
`q ≡ ±3 mod 8`), `Sz(2^k)` (`k ≥ 3` odd). -/
def IsOSGroup (G : Type) [Group G] : Prop :=
  (∃ k, 2 ≤ k ∧ IsPSL2 G 2 k) ∨
  (∃ p k, 5 ≤ p ^ k ∧ (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) ∧ IsPSL2 G p k) ∨
  (∃ n, 1 ≤ n ∧ IsSuzuki G n)

/-- `IsOSGroup` is invariant under isomorphism. -/
theorem IsOSGroup.of_mulEquiv {G G' : Type} [Group G] [Group G'] (e : G ≃* G')
    (h : IsOSGroup G') : IsOSGroup G := by
  rcases h with ⟨k, hk, hp, ⟨f⟩⟩ | ⟨p, k, h5, h8, hp, ⟨f⟩⟩ | ⟨n, hn, ⟨f⟩⟩
  · exact Or.inl ⟨k, hk, hp, ⟨e.trans f⟩⟩
  · exact Or.inr (Or.inl ⟨p, k, h5, h8, hp, ⟨e.trans f⟩⟩)
  · exact Or.inr (Or.inr ⟨n, hn, ⟨e.trans f⟩⟩)

end CDCompact
