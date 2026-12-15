/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Subgroups

/-!
# The trace character `ε` of `𝔽_q`

`q = 2^(2n+1)`, `θ : x ↦ x^(2^(n+1))`, `tr = Tr_{𝔽_q/𝔽₂}`, and `ε(b) = (−1)^{tr b}`:
* `ε_add`, `ε_zero`, `ε_mul_self`: `ε` is an additive character with values `±1`;
* `ε_one`: `ε(1) = −1` (`tr 1 = 2n+1 = 1`);
* `ε_traceθ`: `ε(c + c^θ) = 1` (`tr` is Frobenius invariant);
* `sum_ε_mul`: `Σ_b ε(γ b) = q·[γ = 0]`;
* `exists_ε_eq_neg_one`: for `a ∉ {0, 1}` there is `c` with `ε(a c^θ + c a^θ) = −1`
  (nondegeneracy of the trace form; this is what makes the irreducible characters of `S` over
  `ε` vanish off `C_S(ρ)`).
-/

open CDCompact.Suzuki
open scoped BigOperators

namespace CDCompact.SuzukiChar

variable {n : ℕ}

instance : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩

noncomputable instance instFintypeFq : Fintype (Fq n) := Fintype.ofFinite _

noncomputable instance instDecEqFq : DecidableEq (Fq n) := Classical.decEq _

noncomputable instance instFintypeG : Fintype (G n) := Fintype.ofFinite _

/-- `Tr : 𝔽_q → 𝔽₂`. -/
noncomputable abbrev tr (n : ℕ) : Fq n →ₗ[ZMod 2] ZMod 2 := Algebra.trace (ZMod 2) (Fq n)

theorem finrank_Fq : Module.finrank (ZMod 2) (Fq n) = 2 * n + 1 :=
  GaloisField.finrank 2 (by omega)

theorem algebraMap_tr (x : Fq n) :
    algebraMap (ZMod 2) (Fq n) (tr n x) = ∑ i ∈ Finset.range (2 * n + 1), x ^ (2 ^ i) := by
  rw [FiniteField.algebraMap_trace_eq_sum_pow, finrank_Fq, Nat.card_zmod]

theorem tr_sq (x : Fq n) : tr n (x ^ 2) = tr n x := by
  apply (algebraMap (ZMod 2) (Fq n)).injective
  rw [algebraMap_tr, algebraMap_tr]
  have h1 : ∑ i ∈ Finset.range (2 * n + 1), (x ^ 2) ^ (2 ^ i) =
      ∑ i ∈ Finset.range (2 * n + 1), x ^ (2 ^ (i + 1)) :=
    Finset.sum_congr rfl fun i _ => by rw [← pow_mul, pow_succ, mul_comm 2 (2 ^ i)]
  rw [h1]
  have h2 := Finset.sum_range_succ (fun i => x ^ (2 ^ i)) (2 * n + 1)
  have h3 := Finset.sum_range_succ' (fun i => x ^ (2 ^ i)) (2 * n + 1)
  rw [pow_q] at h2
  simp only [pow_zero, pow_one] at h3
  linear_combination h3.symm.trans h2

theorem tr_pow_two_pow (k : ℕ) (x : Fq n) : tr n (x ^ (2 ^ k)) = tr n x := by
  induction k with
  | zero => simp
  | succ k ih => rw [pow_succ, pow_mul, tr_sq, ih]

theorem tr_theta (x : Fq n) : tr n (x ^ 2 ^ (n + 1)) = tr n x := tr_pow_two_pow _ x

theorem tr_one : tr n 1 = 1 := by
  have h := Algebra.trace_algebraMap (R := ZMod 2) (S := Fq n) 1
  rw [map_one, finrank_Fq] at h
  rw [h, nsmul_eq_mul, mul_one]
  push_cast
  rw [show (2 : ZMod 2) = 0 by decide, zero_mul, zero_add]

/-- `ε(b) = (−1)^{tr b}`. -/
noncomputable def ε (n : ℕ) (b : Fq n) : ℂ := if tr n b = 0 then 1 else -1

theorem zmod2_cases (z : ZMod 2) : z = 0 ∨ z = 1 := by revert z; decide

theorem ε_add (a b : Fq n) : ε n (a + b) = ε n a * ε n b := by
  unfold ε
  rw [map_add]
  rcases zmod2_cases (tr n a) with h | h <;> rcases zmod2_cases (tr n b) with h' | h' <;>
    simp [h, h', show (1 + 1 : ZMod 2) = 0 by decide]

@[simp] theorem ε_zero : ε n 0 = 1 := by simp [ε]

theorem ε_mul_self (b : Fq n) : ε n b * ε n b = 1 := by
  unfold ε; split_ifs <;> norm_num

theorem ε_eq_or (b : Fq n) : ε n b = 1 ∨ ε n b = -1 := by
  unfold ε; split_ifs <;> simp

theorem ε_one : ε n 1 = -1 := by
  simp only [ε, tr_one, one_ne_zero, ↓reduceIte]

theorem ε_traceθ (c : Fq n) : ε n (c + c ^ 2 ^ (n + 1)) = 1 := by
  rw [ε_add, ε, ε, tr_theta]
  split_ifs <;> norm_num

theorem ε_theta (c : Fq n) : ε n (c ^ 2 ^ (n + 1)) = ε n c := by
  simp only [ε, tr_theta]

theorem sum_ε : ∑ b : Fq n, ε n b = 0 := by
  have h : ∑ b : Fq n, ε n b = ∑ b : Fq n, ε n (b + 1) :=
    (Fintype.sum_equiv (Equiv.addRight 1) _ _ (fun _ => rfl)).symm
  simp only [ε_add, ε_one, mul_neg, mul_one, Finset.sum_neg_distrib] at h
  linear_combination h / 2

theorem sum_ε_mul (γ : Fq n) :
    ∑ b : Fq n, ε n (γ * b) = if γ = 0 then (2 ^ (2 * n + 1) : ℂ) else 0 := by
  split_ifs with hγ
  · subst hγ
    simp only [zero_mul, ε_zero, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, mul_one]
    rw [← Nat.card_eq_fintype_card, card_Fq]; push_cast; ring
  · rw [← sum_ε (n := n)]
    exact Fintype.sum_equiv (Equiv.mulLeft₀ γ hγ) _ _ (fun _ => rfl)

theorem sum_ε_ne_zero : ∑ b ∈ Finset.univ.erase (0 : Fq n), ε n b = -1 := by
  have := Finset.add_sum_erase Finset.univ (ε n) (Finset.mem_univ 0)
  rw [sum_ε, ε_zero] at this
  linear_combination this

/-- **Nondegeneracy.** For `a ∉ {0, 1}` some `c` has `ε(a c^θ + c a^θ) = −1`. -/
theorem exists_ε_eq_neg_one {a : Fq n} (ha0 : a ≠ 0) (ha1 : a ≠ 1) :
    ∃ c : Fq n, ε n (a * c ^ 2 ^ (n + 1) + c * a ^ 2 ^ (n + 1)) = -1 := by
  set s : Fq n := a ^ 2 ^ (2 * n) with hs
  have hs2 : s ^ 2 = a := by
    rw [hs, ← pow_mul, ← pow_succ]; exact pow_q a
  have hγ : s + a ≠ 0 := by
    intro h
    have hsa : s = a := by
      have : s = -a := eq_neg_of_add_eq_zero_left h
      rwa [CharTwo.neg_eq] at this
    have : a * (a - 1) = 0 := by
      rw [mul_sub, mul_one, ← sq]
      nth_rewrite 1 [← hsa]
      rw [hs2, sub_self]
    rcases mul_eq_zero.mp this with h0 | h1
    · exact ha0 h0
    · exact ha1 (sub_eq_zero.mp h1)
  have htr := (traceForm_nondegenerate (ZMod 2) (Fq n)).1 (s + a)
  simp_rw [Algebra.traceForm_apply] at htr
  by_contra hne
  push Not at hne
  apply hγ
  apply htr
  intro c'
  have hc := hne (c' ^ 2 ^ (n + 1))
  rw [theta_theta, ← mul_pow, ε] at hc
  have e1 : a * c' ^ 2 = (s * c') ^ 2 := by rw [mul_pow, hs2]
  rw [e1, map_add, tr_theta, tr_sq] at hc
  split_ifs at hc with h
  · rw [add_mul, map_add]; rwa [mul_comm c' a] at h
  · exact absurd hc (by norm_num)

end CDCompact.SuzukiChar
