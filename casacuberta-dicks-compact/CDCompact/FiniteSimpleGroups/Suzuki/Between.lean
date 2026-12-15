/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Borel
import CDCompact.Shared.GroupTheory.Subgroup.Closure

/-!
# `Sz(q)`: subgroups between `T` and `B`, and the subgroup `R = Z(S) T`

`G = Sz(q)`, `q = 2^(2n+1)`, `n ≥ 1`, `Z = Z(S) = {u(0, b)}`.

* `mem_R`, `card_R`: `R = Z ⊔ T = {h(κ) u(0, b)}` has order `q(q-1)`;
* **`T_between`**: every subgroup `T ≤ H ≤ B` is `T`, `R` or `B` (`T` acts transitively on
  `Z^#` by `b ↦ b κ^(-θ)` and on `(S/Z)^#` by `a ↦ κ^(θ-2) a`, `gcd(θ-2, q-1) = 1`; squares of
  elements outside `Z` are nontrivial elements of `Z`) ([OS02, proof of Lemma 6.2]);
* arithmetic: `coprime_p`, `coprime_m` (`gcd(q-1, q ± r + 1) = 1`, `r = 2^(n+1)`), via
  `(q+r+1)(q-r+1) = q²+1`.
-/

open TauCeti TauCeti.Suzuki

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.Suzuki

variable {n : ℕ}

/-! ### Arithmetic -/

theorem sq_add_one_eq_mul {q r : ℕ} (hr : r * r = 2 * q) (hrq : r ≤ q) :
    q ^ 2 + 1 = (q + r + 1) * (q - r + 1) := by
  zify [hrq]
  have : (r : ℤ) * r = 2 * q := by exact_mod_cast hr
  linear_combination this

theorem coprime_sub_one_sq_add_one {q : ℕ} (hq : 1 ≤ q) (hodd : Odd (q - 1)) :
    Nat.Coprime (q - 1) (q ^ 2 + 1) := by
  obtain ⟨m, rfl⟩ : ∃ m, q = m + 1 := ⟨q - 1, by omega⟩
  rw [Nat.add_sub_cancel] at hodd ⊢
  have : (m + 1) ^ 2 + 1 = 2 + (m + 2) * m := by ring
  rw [this, Nat.coprime_add_mul_right_right, Nat.coprime_two_right]
  exact hodd

theorem r_mul_r (n : ℕ) : 2 ^ (n + 1) * 2 ^ (n + 1) = 2 * 2 ^ (2 * n + 1) := by
  rw [← pow_add, ← pow_succ']
  congr 1
  ring

theorem r_le_q (n : ℕ) : 2 ^ (n + 1) ≤ 2 ^ (2 * n + 1) :=
  Nat.pow_le_pow_right (by norm_num) (by omega)

/-- `gcd(q - 1, q + r + 1) = 1` ([OS02, 3.6(f)]). -/
theorem coprime_p (n : ℕ) :
    Nat.Coprime (2 ^ (2 * n + 1) - 1) (2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1) := by
  refine (coprime_sub_one_sq_add_one Nat.one_le_two_pow odd_q_sub_one).coprime_dvd_right ?_
  rw [sq_add_one_eq_mul (r_mul_r n) (r_le_q n)]
  exact Dvd.intro _ rfl

/-- `gcd(q - 1, q - r + 1) = 1` ([OS02, 3.6(f)]). -/
theorem coprime_m (n : ℕ) :
    Nat.Coprime (2 ^ (2 * n + 1) - 1) (2 ^ (2 * n + 1) - 2 ^ (n + 1) + 1) := by
  refine (coprime_sub_one_sq_add_one Nat.one_le_two_pow odd_q_sub_one).coprime_dvd_right ?_
  rw [sq_add_one_eq_mul (r_mul_r n) (r_le_q n)]
  exact Dvd.intro_left _ rfl

/-! ### `R = Z ⊔ T` -/

variable (n) in
/-- `R = Z(S) ⊔ T`. -/
abbrev R : Subgroup (G n) := Z n ⊔ T n

theorem T_le_normalizer_Z (hn : 1 ≤ n) : T n ≤ Subgroup.normalizer ((Z n : Subgroup (G n)) : Set (G n)) :=
  Subgroup.le_normalizer_of_forall_conj_mem fun t ht z hz => by
    obtain ⟨κ, rfl⟩ := mem_T.mp ht
    obtain ⟨b, rfl⟩ := (mem_Z hn).mp hz
    rw [h_conj_u_zero]
    exact u_zero_mem_Z hn _

theorem mem_R (hn : 1 ≤ n) {x : G n} : x ∈ R n ↔ ∃ κ b, h n κ * u n 0 b = x := by
  rw [R, sup_comm, ← SetLike.mem_coe,
    Subgroup.coe_mul_of_left_le_normalizer_right _ _ (T_le_normalizer_Z hn), Set.mem_mul]
  constructor
  · rintro ⟨t, ht, z, hz, rfl⟩
    obtain ⟨κ, rfl⟩ := mem_T.mp ht
    obtain ⟨b, rfl⟩ := (mem_Z hn).mp hz
    exact ⟨κ, b, rfl⟩
  · rintro ⟨κ, b, rfl⟩
    exact ⟨h n κ, h_mem_T κ, u n 0 b, u_zero_mem_Z hn b, rfl⟩

/-- **`|R| = q(q-1)`**. -/
theorem card_R (hn : 1 ≤ n) : Nat.card (R n) = 2 ^ (2 * n + 1) * (2 ^ (2 * n + 1) - 1) := by
  have e : Nat.card ((Fq n)ˣ × Fq n) = Nat.card (R n) := by
    refine Nat.card_eq_of_bijective (fun p => ⟨h n p.1 * u n 0 p.2,
      (mem_R hn).mpr ⟨_, _, rfl⟩⟩) ⟨?_, ?_⟩
    · rintro ⟨κ, b⟩ ⟨μ, d⟩ hx
      obtain ⟨h1, -, h3⟩ := h_mul_u_inj.mp (congrArg Subtype.val hx)
      simp only at h1 h3
      rw [h1, h3]
    · rintro ⟨x, hx⟩
      obtain ⟨κ, b, rfl⟩ := (mem_R hn).mp hx
      exact ⟨(κ, b), rfl⟩
  rw [← e, Nat.card_prod, card_units_Fq, card_Fq, mul_comm]

theorem Z_le_R : Z n ≤ R n := le_sup_left

theorem T_le_R : T n ≤ R n := le_sup_right

/-! ### Subgroups between `T` and `B` -/

section Between

variable (hn : 1 ≤ n) {H : Subgroup (G n)} (hTH : T n ≤ H)
include hn hTH

/-- If `H ⊇ T` contains a nontrivial element of `Z`, it contains `Z`. -/
theorem Z_le_of_mem {b₀ : Fq n} (hb₀ : b₀ ≠ 0) (hmem : u n 0 b₀ ∈ H) : Z n ≤ H := by
  intro x hx
  obtain ⟨d, rfl⟩ := (mem_Z hn).mp hx
  by_cases hd : d = 0
  · rw [hd, u_zero_zero]; exact H.one_mem
  obtain ⟨κ₁, h₁⟩ := exists_h_conj_u_zero hb₀
  obtain ⟨κ₂, h₂⟩ := exists_h_conj_u_zero hd
  have : u n 0 d = (h n κ₂)⁻¹ * (h n κ₁ * u n 0 b₀ * (h n κ₁)⁻¹) * h n κ₂ := by
    rw [h₁, ← h₂]; group
  rw [this]
  have hk₁ := hTH (h_mem_T κ₁)
  have hk₂ := hTH (h_mem_T κ₂)
  exact H.mul_mem (H.mul_mem (H.inv_mem hk₂)
    (H.mul_mem (H.mul_mem hk₁ hmem) (H.inv_mem hk₁))) hk₂

/-- If `H ⊇ T` contains some `u(a, b)` with `a ≠ 0`, it contains `S`. -/
theorem S_le_of_mem {a b : Fq n} (ha : a ≠ 0) (hmem : u n a b ∈ H) : S n ≤ H := by
  have hsq : u n 0 (a * a ^ 2 ^ (n + 1)) ∈ H := by
    rw [← u_sq]; exact H.mul_mem hmem hmem
  have hZ := Z_le_of_mem hn hTH (mul_ne_zero ha (pow_ne_zero _ ha)) hsq
  intro x hx
  obtain ⟨c, d, rfl⟩ := mem_S.mp hx
  by_cases hc : c = 0
  · rw [hc]; exact hZ (u_zero_mem_Z hn d)
  obtain ⟨κ, hκ⟩ := exists_unit_theta_div_sq hn (Units.mk0 (c / a) (div_ne_zero hc ha))
  have hconj := h_conj_u κ a b
  rw [hκ, Units.val_mk0, div_mul_cancel₀ c ha] at hconj
  set b' := b / (κ : Fq n) ^ 2 ^ (n + 1)
  have hcb' : u n c b' ∈ H := by
    rw [← hconj]
    have hk := hTH (h_mem_T κ)
    exact H.mul_mem (H.mul_mem hk hmem) (H.inv_mem hk)
  have : u n c d = u n c b' * u n 0 (b' + d) := by
    rw [u_mul_u_zero, ← add_assoc, add_self, zero_add]
  rw [this]
  exact H.mul_mem hcb' (hZ (u_zero_mem_Z hn _))

/-- An element `h(κ) u(a, b)` of `H ⊇ T` has `u(a, b) ∈ H`. -/
theorem u_mem_of_mem {κ : (Fq n)ˣ} {a b : Fq n} (hx : h n κ * u n a b ∈ H) : u n a b ∈ H := by
  have : u n a b = (h n κ)⁻¹ * (h n κ * u n a b) := by group
  rw [this]
  exact H.mul_mem (H.inv_mem (hTH (h_mem_T κ))) hx

/-- **The subgroups between `T` and `B` are `T`, `R = Z(S) T` and `B`.** -/
theorem T_between (hHB : H ≤ B n) : H = T n ∨ H = R n ∨ H = B n := by
  by_cases h1 : ∃ a b, a ≠ 0 ∧ u n a b ∈ H
  · obtain ⟨a, b, ha, hmem⟩ := h1
    have hS := S_le_of_mem hn hTH ha hmem
    refine Or.inr (Or.inr (le_antisymm hHB fun x hx => ?_))
    obtain ⟨κ, c, d, rfl⟩ := mem_B.mp hx
    exact H.mul_mem (hTH (h_mem_T κ)) (hS (u_mem_S c d))
  push Not at h1
  by_cases h2 : ∃ b, b ≠ 0 ∧ u n 0 b ∈ H
  · obtain ⟨b, hb, hmem⟩ := h2
    have hZ := Z_le_of_mem hn hTH hb hmem
    refine Or.inr (Or.inl (le_antisymm (fun x hx => ?_) (sup_le hZ hTH)))
    obtain ⟨κ, c, d, rfl⟩ := mem_B.mp (hHB hx)
    have hc : c = 0 := by
      by_contra hc
      exact h1 c d hc (u_mem_of_mem hn hTH hx)
    rw [hc]
    exact (mem_R hn).mpr ⟨κ, d, rfl⟩
  push Not at h2
  refine Or.inl (le_antisymm (fun x hx => ?_) hTH)
  obtain ⟨κ, c, d, rfl⟩ := mem_B.mp (hHB hx)
  have hu := u_mem_of_mem hn hTH hx
  have hc : c = 0 := by
    by_contra hc
    exact h1 c d hc hu
  rw [hc] at hu ⊢
  have hd : d = 0 := by
    by_contra hd
    exact h2 d hd hu
  rw [hd, u_zero_zero, mul_one]
  exact h_mem_T κ

end Between

end CDCompact.Suzuki
