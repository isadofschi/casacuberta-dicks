/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Prop65
import CDCompact.FiniteSimpleGroups.U3.OddConcrete.Main

/-!
# [OS02, Prop. 6.5] for `q ∈ {3, 5}`

`osProp65Perm` restricted to `q = p^k` odd with `q ≤ 5`, i.e. `q ∈ {3, 5}`, proved from the
carrier data `U3OddConcrete.Q3.u3Case3`, `U3OddConcrete.Q5.u3Case5` (cases `U3Odd.case3`,
`U3Odd.case5` of `OS/S6/Prop65.lean`), finiteness from `U3OddConcrete.card_G`, and `NoU A₇` from
[OS02, Prop. E.3].

* `osProp65Perm_small`: the small-`q` entry point;
* `u3_odd_split`: an odd prime power is `≥ 7` or `∈ {3, 5}`.
-/

open TauCeti

namespace CDCompact.RankOne

open U3Odd

/-- `U₃(q)`, `q` odd, is finite (from `U3OddConcrete.card_G`). -/
lemma u3Group_finite_odd (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid)
    (hp : q.p ≠ 2) : Finite (U3Group q hv) := by
  apply Nat.finite_of_card_ne_zero
  intro h0
  have h := U3OddConcrete.card_G q hv hp
  rw [h0, zero_mul] at h
  have h2 : 2 ≤ q.p ^ q.exponent :=
    le_trans q.prime_p.two_le (Nat.le_self_pow q.exponent_pos.ne' _)
  have hsq : 4 ≤ (q.p ^ q.exponent) ^ 2 :=
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ (q.p ^ q.exponent) ^ 2 := Nat.pow_le_pow_left h2 2
  have h1 : 0 < (q.p ^ q.exponent) ^ 2 - 1 := by omega
  have h3 : 0 < (q.p ^ q.exponent) ^ 3 := by positivity
  have := Nat.mul_pos (Nat.mul_pos h3 h1) (by omega : 0 < (q.p ^ q.exponent) ^ 3 + 1)
  omega

/-- An odd prime power `q` is `≥ 7`, `= 3` or `= 5`. -/
lemma u3_odd_split (q : PrimePower) (hp : q.p ≠ 2) :
    7 ≤ q.p ^ q.exponent ∨ q.p ^ q.exponent = 3 ∨ q.p ^ q.exponent = 5 := by
  have hp3 : 3 ≤ q.p := by have := q.prime_p.two_le; omega
  have hge : q.p ≤ q.p ^ q.exponent := Nat.le_self_pow q.exponent_pos.ne' _
  obtain ⟨m, hm⟩ : Odd (q.p ^ q.exponent) := (q.prime_p.odd_of_ne_two hp).pow
  omega

/-- **[OS02, Prop. 6.5], chain form, `q ∈ {3, 5}`**: `osProp65Perm` for `q = p^k` odd with
`q ≤ 5`. -/
theorem osProp65Perm_small :
    ∀ (q : PrimePower) (hv : (LieTypeIndex.twistedA 2 q).Valid), q.p ≠ 2 →
      q.p ^ q.exponent ≤ 5 →
      ∀ F : Set (Subgroup (U3Group q hv)), IsSeparatingFamily F → ¬ OSChain.InUPerm _ F := by
  intro q hv hp h5 F hF
  have := u3Group_finite_odd q hv hp
  rcases u3_odd_split q hp with h | h | h
  · omega
  · exact case3 (Classical.choice (U3OddConcrete.Q3.u3Case3 q hv h)) hF
  · exact case5 (noU_of_hasFixedPoints2 (osPropE3.1 7 (by norm_num)))
      (Classical.choice (U3OddConcrete.Q5.u3Case5 q hv h)) hF

end CDCompact.RankOne
