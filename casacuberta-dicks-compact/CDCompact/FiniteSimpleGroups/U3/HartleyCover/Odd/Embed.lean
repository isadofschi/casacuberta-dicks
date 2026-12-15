/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Weights
import CDCompact.Shared.GroupTheory.SylowAux

/-!
# Sylow embedding of odd `p`-subgroups ((N))

Inputs for the Sylow embedding `IsPGroup.exists_le_conjugateBy_of_not_dvd_index`:

* `prime_cases`: an odd prime `p ∣ |U₃(q)|` has `q ≡ 1`, `q ≡ −1`, or `q² − q + 1 ≡ 0` (and
  `q ≢ ±1`) mod `p`;
* the index computations: `T̄ = torus Z/Z` (`p ∣ q − 1`), `D̄₃ = d3t Z/Z` (`p ∣ q + 1`, `p ≠ 3`),
  `M3E` (`p = 3 ∣ q + 1`), `M5CE` (`p ∣ q² − q + 1`, `p ∤ q² − 1`);
* `lift_le_conj`: `E ≤ g X̄ g⁻¹` with `Z ≤ X` gives `g⁻¹ x g ∈ X` for `x ∈ Ẽ`.
-/

open Subgroup (conjugateBy mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

/-- `Ẽ ≤ g X g⁻¹` from `E ≤ ḡ X̄ ḡ⁻¹` when `Z ≤ X`. -/
theorem lift_le_conj {E : Subgroup (PSUJ K 2 k)} {X : Subgroup (SUJ K 2 k)}
    (hZ : Subgroup.center (SUJ K 2 k) ≤ X) {g : SUJ K 2 k}
    (hE : E ≤ conjugateBy (proj K 2 k g) (X.map (proj K 2 k))) {x : SUJ K 2 k}
    (hx : proj K 2 k x ∈ E) : g⁻¹ * x * g ∈ X := by
  have h := mem_conjugateBy.mp (hE hx)
  rw [← map_inv, ← map_mul, ← map_mul] at h
  obtain ⟨y, hy, hyx⟩ := h
  have hk' : y⁻¹ * (g⁻¹ * x * g) ∈ (proj K 2 k).ker := by
    rw [MonoidHom.mem_ker, map_mul, map_inv, hyx, inv_mul_cancel]
  rw [ker_proj] at hk'
  have : g⁻¹ * x * g = y * (y⁻¹ * (g⁻¹ * x * g)) := by group
  rw [this]
  exact X.mul_mem hy (hZ hk')

/-! ### Number theory -/

theorem two_ne_zero_zmod {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) : (2 : ZMod p) ≠ 0 := by
  intro h
  have : ((2 : ℕ) : ZMod p) = 0 := by exact_mod_cast h
  rw [ZMod.natCast_eq_zero_iff] at this
  exact hp2 ((Nat.prime_dvd_prime_iff_eq (Fact.out) Nat.prime_two).mp this)

theorem two_pow_ne_zero_zmod {p : ℕ} [Fact p.Prime] (hp2 : p ≠ 2) (m : ℕ) :
    ((2 ^ m : ℕ) : ZMod p) ≠ 0 := by
  push_cast
  exact pow_ne_zero _ (two_ne_zero_zmod hp2)

theorem not_dvd_of_zmod {p n : ℕ} (h : (n : ZMod p) ≠ 0) : ¬ p ∣ n := by
  rwa [← ZMod.natCast_eq_zero_iff]

/-- The three types of odd primes dividing `|U₃(q)|`. -/
theorem prime_cases {p : ℕ} [Fact p.Prime] {q : ℕ} (hq : 1 ≤ q)
    (hpG : p ∣ (q ^ 2 - 1) * (q ^ 3 + 1)) :
    (q : ZMod p) = 1 ∨ (q : ZMod p) = -1 ∨
      ((q : ZMod p) ^ 2 - q + 1 = 0 ∧ (q : ZMod p) ≠ 1 ∧ (q : ZMod p) ≠ -1) := by
  have h := (ZMod.natCast_eq_zero_iff _ p).mpr hpG
  push_cast [Nat.one_le_pow 2 q hq] at h
  have e : ((q : ZMod p) ^ 2 - 1) * ((q : ZMod p) ^ 3 + 1) =
      ((q : ZMod p) - 1) * ((q : ZMod p) + 1) * ((q : ZMod p) + 1) * ((q : ZMod p) ^ 2 - q + 1) := by
    ring
  rw [e] at h
  by_cases h1 : (q : ZMod p) = 1
  · exact Or.inl h1
  by_cases h2 : (q : ZMod p) = -1
  · exact Or.inr (Or.inl h2)
  refine Or.inr (Or.inr ⟨?_, h1, h2⟩)
  have h1' : (q : ZMod p) - 1 ≠ 0 := sub_ne_zero.mpr h1
  have h2' : (q : ZMod p) + 1 ≠ 0 := by
    intro h0; exact h2 (eq_neg_of_add_eq_zero_left h0)
  rcases mul_eq_zero.mp h with h | h
  · rcases mul_eq_zero.mp h with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact absurd h h1'
      · exact absurd h h2'
    · exact absurd h h2'
  · exact h

/-! ### Index computations -/

include hF hk in
/-- `[G : X̄] · N = q³ (q² − 1)(q³ + 1)` from `|X̄| · d = N`. -/
theorem index_mul_card {X : Subgroup (PSUJ K 2 k)} {N : ℕ}
    (hX : Nat.card X * u3d (2 ^ k) = N) :
    X.index * N = (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1) * ((2 ^ k) ^ 3 + 1) := by
  rw [← card_PSUJ (K := K) hF (two_pow_ne_two hk), ← hX, ← X.card_mul_index]
  unfold u3d
  ring

theorem eq_of_mul_eq_mul {a b N : ℕ} (hN : 0 < N) (h : a * N = b * N) : a = b :=
  Nat.eq_of_mul_eq_mul_right hN h

variable (K k) in
/-- `T̄ = torus Z/Z`. -/
abbrev Tbar : Subgroup (PSUJ K 2 k) := (torus K 2 k).map (proj K 2 k)

variable (K k) in
/-- `D̄₃ = d3t Z/Z`. -/
abbrev D3bar : Subgroup (PSUJ K 2 k) := (d3t K k hF).map (proj K 2 k)

include hF hk in
theorem index_Tbar : (Tbar K k).index = (2 ^ k) ^ 3 * ((2 ^ k) ^ 3 + 1) := by
  have h := index_mul_card hF hk (X := Tbar K k)
    (card_map_proj' hF hk (center_le_torus hF (two_pow_ne_two hk)))
  rw [card_torus hF] at h
  have hpos : 0 < (2 ^ k) ^ 2 - 1 := by
    have : 1 < (2 ^ k) ^ 2 := Nat.one_lt_pow (by norm_num) (Nat.one_lt_two_pow (by omega))
    omega
  exact Nat.eq_of_mul_eq_mul_right hpos (by rw [h]; ring)

theorem q_facts (k : ℕ) : 1 ≤ 2 ^ k ∧ 1 ≤ (2 ^ k) ^ 2 ∧ 2 ^ k ≤ (2 ^ k) ^ 2 :=
  ⟨Nat.one_le_two_pow, Nat.one_le_pow _ _ Nat.one_le_two_pow,
    Nat.le_self_pow (by norm_num) _⟩

include hF hk in
theorem index_D3bar : (D3bar K k hF).index =
    (2 ^ k) ^ 3 * (2 ^ k - 1) * ((2 ^ k) ^ 2 - 2 ^ k + 1) := by
  have h := index_mul_card hF hk (X := D3bar K k hF)
    (card_map_proj' hF hk (center_le_d3t hF (two_pow_ne_two hk)))
  rw [card_d3t hF] at h
  obtain ⟨h1, h2, h3⟩ := q_facts k
  apply Nat.eq_of_mul_eq_mul_right (show 0 < (2 ^ k + 1) ^ 2 by positivity)
  rw [h]
  zify [h1, h2, h3]
  ring

include hF hk in
theorem index_M3E : (M3E K k hF).index * 6 =
    (2 ^ k) ^ 3 * (2 ^ k - 1) * ((2 ^ k) ^ 2 - 2 ^ k + 1) := by
  have h := index_mul_card hF hk (X := M3E K k hF) (card_M3E hF hk)
  obtain ⟨h1, h2, h3⟩ := q_facts k
  apply Nat.eq_of_mul_eq_mul_right (show 0 < (2 ^ k + 1) ^ 2 by positivity)
  rw [show (M3E K k hF).index * 6 * (2 ^ k + 1) ^ 2 = (M3E K k hF).index * (6 * (2 ^ k + 1) ^ 2) by
    ring, h]
  zify [h1, h2, h3]
  ring

include hF hk in
theorem index_M5CE : (M5CE K k hF hk).index = (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1) * (2 ^ k + 1) := by
  have h := index_mul_card hF hk (card_M5CE hF hk)
  obtain ⟨h1, h2, h3⟩ := q_facts k
  have hpos : 0 < (2 ^ k) ^ 2 - 2 ^ k + 1 := by omega
  apply Nat.eq_of_mul_eq_mul_right hpos
  rw [h]
  zify [h1, h2, h3]
  ring

end CDCompact.HartleyCover
