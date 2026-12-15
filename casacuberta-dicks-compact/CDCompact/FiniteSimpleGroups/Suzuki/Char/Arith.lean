/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Subgroups

/-!
# The arithmetic step of the Suzuki character

Real arithmetic only. With `r ≥ 4` and `q = r²/2`, let `δ₁, δ₂ ∈ {−1, 0, 1}` be the values of an
irreducible character `χ` of `Sz(q)` on the two anisotropic tori, `D = χ(1)` and
`s = ⟨χ|_B, χ|_B⟩`. The global sums over the partition of `Sz(q)` give
* `(E1)` `D = (q−1)/4 · [(q²−q+r)δ₁ + (q²−q−r)δ₂]`,
* `(E2)` `(q²+1)q²(q−1)s = q²(q−1)(q²+1) + q²D² − q²(q−1)/4 · [(q²−q+r)δ₁² + (q²−q−r)δ₂²]`,

and the Borel subgroup gives `D = (q−1)(r/2 + rb + a)` and `s ≥ (1+b)² + b² + a²` (`b, a`
real). `suzuki_arith` shows that the only solution with `D > 0` is `(δ₁, δ₂) = (1, −1)`, and then
`D = r(q−1)/2`, `s = 1`.

The three spurious positive cases `(1,0)`, `(0,1)`, `(1,1)` are excluded by
`s ≥ (K² + (K+r)² + 1)/(2q+2)`, `K = D/(q−1) − r/2` (minimum over real `b`, identity
`sq_identity`), against the forced value of `s`; the gaps are
`(r⁴−8r²±8r−16)/(16(q²+1))·(…)` and `(r⁴−4r²−4)(…)`, positive for `r ≥ 4`.
-/

namespace CDCompact.SuzukiChar

/-- Minimizing `(1+b)² + b² + (K − rb)²` over real `b`. -/
theorem sq_identity (r K b : ℝ) :
    (2 + r * r) * ((1 + b) ^ 2 + b ^ 2 + (K - r * b) ^ 2) - (K ^ 2 + (K + r) ^ 2 + 1) =
      ((2 + r * r) * b + (1 - K * r)) ^ 2 := by
  ring

theorem lower_bound (r K b a s : ℝ) (ha : a = K - r * b) (hs : (1 + b) ^ 2 + b ^ 2 + a ^ 2 ≤ s) :
    K ^ 2 + (K + r) ^ 2 + 1 ≤ (2 + r * r) * s := by
  have h := sq_identity r K b
  have hp : 0 ≤ ((2 + r * r) * b + (1 - K * r)) ^ 2 := sq_nonneg _
  have hrr : 0 ≤ 2 + r * r := by nlinarith [sq_nonneg r]
  subst ha
  nlinarith [mul_le_mul_of_nonneg_left hs hrr]


/-- A spurious case: `D = (q−1)X/4` and `s = P` with a positive gap. -/
theorem no_case {r D s a b X P : ℝ} (hr : 4 ≤ r) (hDv : D = (r * r / 2 - 1) * (X / 4))
    (hsv : s = P)
    (hgap : 0 < (X / 4 - r / 2) ^ 2 + (X / 4 - r / 2 + r) ^ 2 + 1 - (2 + r * r) * P)
    (hE3 : D = (r * r / 2 - 1) * (r / 2 + r * b + a)) (hE4 : (1 + b) ^ 2 + b ^ 2 + a ^ 2 ≤ s) :
    False := by
  have hq1 : r * r / 2 - 1 ≠ 0 := by nlinarith
  have hX : X / 4 = r / 2 + r * b + a := mul_left_cancel₀ hq1 (hDv.symm.trans hE3)
  have hK : a = (X / 4 - r / 2) - r * b := by linarith
  have hlow := lower_bound r (X / 4 - r / 2) b a s hK hE4
  rw [hsv] at hlow
  linarith

theorem pos_of_shift {r : ℝ} (hr : 4 ≤ r) (c₄ c₃ c₂ c₁ c₀ : ℝ) (h₄ : 0 ≤ c₄) (h₃ : 0 ≤ c₃)
    (h₂ : 0 ≤ c₂) (h₁ : 0 ≤ c₁) (h₀ : 0 < c₀) :
    0 < c₄ * (r - 4) ^ 4 + c₃ * (r - 4) ^ 3 + c₂ * (r - 4) ^ 2 + c₁ * (r - 4) + c₀ := by
  have ht : 0 ≤ r - 4 := by linarith
  positivity

/-- The common normalization of `(E2)`: `s` from `D`. -/
theorem s_eq {r s : ℝ} (hr : 4 ≤ r) {P : ℝ}
    (hE2 : 4 * (((r * r / 2) ^ 2 + 1) * (r * r / 2) ^ 2 * (r * r / 2 - 1) * s) = P) :
    s = P / (4 * (((r * r / 2) ^ 2 + 1) * (r * r / 2) ^ 2 * (r * r / 2 - 1))) := by
  have hq1 : 0 < r * r / 2 - 1 := by nlinarith
  have hc : 4 * (((r * r / 2) ^ 2 + 1) * (r * r / 2) ^ 2 * (r * r / 2 - 1)) ≠ 0 := by positivity
  rw [eq_div_iff hc, ← hE2]
  ring

/-- **Step (f).** -/
theorem suzuki_arith {r q D s a b : ℝ} {δ₁ δ₂ : ℤ} (hr : 4 ≤ r) (hrr : r * r = 2 * q)
    (hδ₁ : δ₁ = -1 ∨ δ₁ = 0 ∨ δ₁ = 1) (hδ₂ : δ₂ = -1 ∨ δ₂ = 0 ∨ δ₂ = 1)
    (hE1 : 4 * D = (q - 1) * ((q ^ 2 - q + r) * δ₁ + (q ^ 2 - q - r) * δ₂))
    (hE2 : 4 * ((q ^ 2 + 1) * q ^ 2 * (q - 1) * s) = 4 * (q ^ 2 * (q - 1) * (q ^ 2 + 1)) +
      4 * (q ^ 2 * D ^ 2) - q ^ 2 * (q - 1) * ((q ^ 2 - q + r) * δ₁ ^ 2 + (q ^ 2 - q - r) * δ₂ ^ 2))
    (hE3 : D = (q - 1) * (r / 2 + r * b + a)) (hE4 : (1 + b) ^ 2 + b ^ 2 + a ^ 2 ≤ s)
    (hD : 0 < D) :
    δ₁ = 1 ∧ δ₂ = -1 ∧ 2 * D = r * (q - 1) ∧ s = 1 := by
  have hq : q = r * r / 2 := by linarith
  subst hq
  have hq1 : 0 < r * r / 2 - 1 := by nlinarith
  have hpos : 0 < (r * r / 2) ^ 2 - r * r / 2 - r := by nlinarith
  have hs := s_eq hr hE2
  have hc : 4 * (((r * r / 2) ^ 2 + 1) * (r * r / 2) ^ 2 * (r * r / 2 - 1)) ≠ 0 := by positivity
  rcases hδ₁ with h1 | h1 | h1 <;> rcases hδ₂ with h2 | h2 | h2 <;> subst h1 h2 <;>
    push_cast at hE1 hs
  · exfalso; nlinarith
  · exfalso; nlinarith
  · exfalso; nlinarith
  · exfalso; nlinarith
  · exfalso; nlinarith
  · -- (0, 1)
    exfalso
    have hDv : D = (r * r / 2 - 1) * (((r * r / 2) ^ 2 - r * r / 2 - r) / 4) := by linarith
    have hsv : s = (r ^ 6 - 6 * r ^ 4 - 8 * r ^ 3 + 8 * r ^ 2 + 32 * r + 128) / 128 := by
      rw [hs, hDv, div_eq_div_iff hc (by norm_num)]; ring
    refine no_case hr hDv hsv ?_ hE3 hE4
    have e : (((r * r / 2) ^ 2 - r * r / 2 - r) / 4 - r / 2) ^ 2 +
        (((r * r / 2) ^ 2 - r * r / 2 - r) / 4 - r / 2 + r) ^ 2 + 1 -
        (2 + r * r) * ((r ^ 6 - 6 * r ^ 4 - 8 * r ^ 3 + 8 * r ^ 2 + 32 * r + 128) / 128) =
        1 / 16 * (r - 4) ^ 4 + 1 * (r - 4) ^ 3 + 11 / 2 * (r - 4) ^ 2 + 23 / 2 * (r - 4) + 5 := by
      ring
    rw [e]; exact pos_of_shift hr _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · -- (1, −1): the target
    have hDv : 2 * D = r * (r * r / 2 - 1) := by linarith
    refine ⟨rfl, rfl, hDv, ?_⟩
    rw [hs, show D = r * (r * r / 2 - 1) / 2 by linarith]
    rw [div_eq_iff hc]; ring
  · -- (1, 0)
    exfalso
    have hDv : D = (r * r / 2 - 1) * (((r * r / 2) ^ 2 - r * r / 2 + r) / 4) := by linarith
    have hsv : s = (r ^ 6 - 6 * r ^ 4 + 8 * r ^ 3 + 8 * r ^ 2 - 32 * r + 128) / 128 := by
      rw [hs, hDv, div_eq_div_iff hc (by norm_num)]; ring
    refine no_case hr hDv hsv ?_ hE3 hE4
    have e : (((r * r / 2) ^ 2 - r * r / 2 + r) / 4 - r / 2) ^ 2 +
        (((r * r / 2) ^ 2 - r * r / 2 + r) / 4 - r / 2 + r) ^ 2 + 1 -
        (2 + r * r) * ((r ^ 6 - 6 * r ^ 4 + 8 * r ^ 3 + 8 * r ^ 2 - 32 * r + 128) / 128) =
        1 / 16 * (r - 4) ^ 4 + 1 * (r - 4) ^ 3 + 11 / 2 * (r - 4) ^ 2 + 25 / 2 * (r - 4) + 9 := by
      ring
    rw [e]; exact pos_of_shift hr _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)
  · -- (1, 1)
    exfalso
    have hDv : D = (r * r / 2 - 1) * (2 * ((r * r / 2) ^ 2 - r * r / 2) / 4) := by linarith
    have hsv : s = (r ^ 6 - 6 * r ^ 4 + 8 * r ^ 2 + 32) / 32 := by
      rw [hs, hDv, div_eq_div_iff hc (by norm_num)]; ring
    refine no_case hr hDv hsv ?_ hE3 hE4
    have e : (2 * ((r * r / 2) ^ 2 - r * r / 2) / 4 - r / 2) ^ 2 +
        (2 * ((r * r / 2) ^ 2 - r * r / 2) / 4 - r / 2 + r) ^ 2 + 1 -
        (2 + r * r) * ((r ^ 6 - 6 * r ^ 4 + 8 * r ^ 2 + 32) / 32) =
        1 / 4 * (r - 4) ^ 4 + 4 * (r - 4) ^ 3 + 23 * (r - 4) ^ 2 + 56 * (r - 4) + 47 := by
      ring
    rw [e]; exact pos_of_shift hr _ _ _ _ _ (by norm_num) (by norm_num) (by norm_num)
      (by norm_num) (by norm_num)

end CDCompact.SuzukiChar
