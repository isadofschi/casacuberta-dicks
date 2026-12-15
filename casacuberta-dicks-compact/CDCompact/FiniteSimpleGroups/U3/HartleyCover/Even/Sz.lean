/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.SignalizerFunctorTheorem.McBride.Models.NearSolvable.Orders

/-!
# `3 ∤ |Sz(2^{2a+1})|` (branch `Sz`)

`|Sz(q)| = q²(q² + 1)(q − 1)` (vendored `card_sz`), and `q = 2^{2a+1} ≡ 2 (mod 3)`, so the three
factors are `≡ 1, 2, 1 (mod 3)`.
-/

namespace CDCompact.HartleyCover.Even

theorem not_three_dvd_card_sz (a : ℕ) : ¬ 3 ∣ Nat.card (CFSG.Open.Sz a) := by
  rw [CFSG.SignalizerFunctorTheorem.McBride.NearSolvable.card_sz]
  have hq : 2 ^ (2 * a + 1) % 3 = 2 := by
    rw [pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]
    norm_num
  have h1 : 1 ≤ 2 ^ (2 * a + 1) := Nat.one_le_two_pow
  intro h
  have hp : Nat.Prime 3 := Nat.prime_three
  rcases (Nat.Prime.dvd_mul hp).mp h with h | h
  · rcases (Nat.Prime.dvd_mul hp).mp h with h | h
    · have := hp.dvd_of_dvd_pow h
      omega
    · have : (2 ^ (2 * a + 1)) ^ 2 % 3 = 1 := by rw [Nat.pow_mod, hq]
      omega
  · omega

end CDCompact.HartleyCover.Even
