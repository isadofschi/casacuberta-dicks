/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.NumberTheory.PrimitivePrimeDivisors.Zsigmondy

/-!
# Zsigmondy's theorem for `aⁿ - 1`

The case `b = 1` of TauCeti's Bang–Zsigmondy theorem `TauCeti.exists_prime_dvd_pow_sub_pow`:
for `a ≥ 2`, `n ≥ 3` and `(a, n) ≠ (2, 6)`, the number `aⁿ - 1` has a primitive prime divisor.
-/

namespace Nat

/-- **Zsigmondy** for `aⁿ - 1`: for `a ≥ 2`, `n ≥ 3`, `(a, n) ≠ (2, 6)`, some prime divides
`aⁿ - 1` but no `aᵐ - 1` with `0 < m < n`. -/
theorem exists_prime_dvd_pow_sub_one_primitive {a n : ℕ} (ha : 2 ≤ a) (hn : 3 ≤ n)
    (h26 : (a, n) ≠ (2, 6)) :
    ∃ p : ℕ, p.Prime ∧ p ∣ a ^ n - 1 ∧ ∀ m, 0 < m → m < n → ¬ p ∣ a ^ m - 1 := by
  obtain ⟨p, hp, hdvd, hmin⟩ := TauCeti.exists_prime_dvd_pow_sub_pow (a := a) (b := 1) (n := n)
    Nat.one_pos (by omega) (Nat.coprime_one_right a) (by omega) (fun h => by omega)
    (fun h => by
      by_cases h2 : a = 2
      · exact absurd (by rw [h2, h]) h26
      · exact Or.inl h2)
  refine ⟨p, hp, by simpa using hdvd, fun m hm hmn => ?_⟩
  simpa using hmin m hm hmn

end Nat
