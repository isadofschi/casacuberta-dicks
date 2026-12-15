/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Data.Nat.Prime.Basic

/-!
# Prime powers

* `eq_three_of_three_dvd`: a prime `p` with `3 ∣ p ^ k` is `3`;
* `eq_of_prime_pow_eq_prime_pow`: `p ^ k = q ^ l` with `p`, `q` prime and `k ≥ 1` forces `p = q`
  and `k = l`.
-/

namespace CDCompact

lemma eq_three_of_three_dvd {p k : ℕ} (hp : p.Prime) (h : 3 ∣ p ^ k) : p = 3 :=
  ((Nat.prime_dvd_prime_iff_eq Nat.prime_three hp).mp (Nat.prime_three.dvd_of_dvd_pow h)).symm

lemma eq_of_prime_pow_eq_prime_pow {p q k l : ℕ} (hp : p.Prime) (hq : q.Prime) (hk : 1 ≤ k)
    (h : p ^ k = q ^ l) : p = q ∧ k = l := by
  have hpq : p = q := by
    have hdvd : p ∣ q ^ l := h ▸ dvd_pow_self p (by omega)
    exact (Nat.prime_dvd_prime_iff_eq hp hq).mp (hp.dvd_of_dvd_pow hdvd)
  subst hpq
  exact ⟨rfl, Nat.pow_right_injective hp.two_le h⟩

end CDCompact
