/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma62Sz

/-!
# [OS02, Lemma 6.2]

`osLemma62Perm`: for `G = L₂(q)` or `Sz(q)` and a separating family containing a nonsolvable
`L₂(q₀)` resp. `Sz(q₀)`, `(G, F) ∉ 𝒰` (chain level). The proofs are in `Lemma62L2.lean`
(`lemma62_L2`) and `Lemma62Sz.lean` (`lemma62_Sz`), via [OS02, Prop. 5.4] (`OS5.osProp54Perm`).
-/

namespace CDCompact.RankOne

open scoped MatrixGroups

/-- **[OS02, Lemma 6.2]**. Let `G = L₂(q)` or `Sz(q)` and `F` a separating
family containing a nonsolvable `L₂(q₀)` resp. `Sz(q₀)` (`q₀` a power of `p` with exponent
dividing that of `q`). Then `(G, F) ∉ 𝒰`.

**[OS02, Lemma 6.2]** (chain form). -/
theorem osLemma62Perm :
    (∀ (G : Type) [Group G] [Finite G] (p k : ℕ) [Fact p.Prime], L2Data G p k false →
      ∀ F : Set (Subgroup G), IsSeparatingFamily F →
      (∃ H ∈ F, ∃ j, 1 ≤ j ∧ j ∣ k ∧ 4 ≤ p ^ j ∧ Nonempty (H ≃* PSL(2, GaloisField p j))) →
      ¬ OSChain.InUPerm G F) ∧
    (∀ (G : Type) [Group G] [Finite G] (n : ℕ), SzSubgroupData G n →
      ∀ F : Set (Subgroup G), IsSeparatingFamily F →
      (∃ H ∈ F, ∃ j, 1 ≤ j ∧ (2 * j + 1) ∣ (2 * n + 1) ∧ Nonempty (H ≃* TauCeti.suzukiGroup j)) →
      ¬ OSChain.InUPerm G F) :=
  ⟨fun G _ _ p k _ D F hF hH => lemma62_L2 p k D F hF (by
      obtain ⟨H, hHF, j, hj1, hjk, hj4, hiso⟩ := hH
      exact ⟨H, hHF, j, hj1, hjk, hj4, hiso⟩),
   fun G _ _ n D F hF hH => lemma62_Sz n D F hF hH⟩

end CDCompact.RankOne
