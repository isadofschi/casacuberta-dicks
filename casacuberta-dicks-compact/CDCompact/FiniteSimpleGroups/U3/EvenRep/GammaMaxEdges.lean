/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Cond2
import CDCompact.FiniteSimpleGroups.U3.EvenRep.L2Even
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Basic

/-!
# `U₃(2^k)`: arithmetic and orders of the coatoms, group theory

Proper subgroups and conjugates (`gm_ne_top_of_le`, `gm_conjS_ne_top`), arithmetic of primes
(`gm_three_dvd_sq_sub`, `gm_coprime_two`, `gm_prime_ne_three_of_dvd_three`), even coatoms
(`gm_even_of_coatom`, `gm_not_M5_of_even`), `gm_card_M1_eq`, `gm_card_PSL`.

The linking relation `GmLink` of `Δ(MAX_{[n]})/G` and its edges are in
`OS/S6/U3EvenRep/GammaMaxEdges.lean`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_inv_conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep PSL2
open scoped MatrixGroups

set_option linter.unusedSectionVars false

namespace CDCompact.U3EvenRep

variable {G : Type} [Group G]

/-! ### The linking relation -/

lemma gm_ne_top_of_le {A B : Subgroup G} (h : A ≤ B) (hB : B ≠ ⊤) : A ≠ ⊤ :=
  fun hA => hB (top_le_iff.mp (hA ▸ h))

lemma gm_conjS_ne_top {A : Subgroup G} (g : G) (hA : A ≠ ⊤) : conjugateBy g A ≠ ⊤ := by
  intro h; apply hA
  rw [← conjugateBy_inv_conjugateBy g A, h]
  exact Subgroup.map_top_of_surjective _ (MulAut.conj g⁻¹).surjective

/-! ### Arithmetic -/

lemma gm_three_dvd_sq_sub (j : ℕ) : 3 ∣ (2 ^ j) ^ 2 - 1 := by
  have h4 : (2 ^ j) ^ 2 = 4 ^ j := by rw [← pow_mul, mul_comm, pow_mul]; norm_num
  have hm : 4 ^ j % 3 = 1 := by rw [Nat.pow_mod]; norm_num
  rw [h4]; exact Nat.dvd_of_mod_eq_zero (by omega)

lemma gm_coprime_two {p : ℕ} (hp : p.Prime) (hp2 : p ≠ 2) : Nat.Coprime 2 p :=
  (Nat.coprime_primes Nat.prime_two hp).mpr (Ne.symm hp2)

lemma gm_prime_ne_three_of_dvd_three {p : ℕ} (hp : p.Prime) (h : p ∣ 3) : p = 3 :=
  (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp h

variable {k : ℕ}

/-- A coatom which is not a conjugate of `M5` has even order. -/
lemma gm_even_of_coatom (S : U3EvenStd G k) {V : Subgroup G} (hV : IsCoatom V)
    (h5 : ¬ ∃ g, V = conjugateBy g S.M5) : Even (Nat.card V) := by
  rcases coatom_cases S hV with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | h | ⟨j, hj, hc⟩
  · rw [card_conjugateBy]; exact even_card_M1 S
  · rw [card_conjugateBy]; exact even_card_M2 S
  · rw [card_conjugateBy]; exact even_card_M3 S
  · exact absurd h h5
  · rw [hc]; exact even_card_M4 S hj

/-- An even order coatom is not a conjugate of `M5`. -/
lemma gm_not_M5_of_even (S : U3EvenStd G k) {V : Subgroup G} (hVe : Even (Nat.card V)) :
    ¬ ∃ g, V = conjugateBy g S.M5 := by
  rintro ⟨g, rfl⟩
  rw [card_conjugateBy] at hVe
  exact Nat.not_even_iff_odd.mpr (odd_card_M5 S) hVe

/-- `|M1| = q³ (q − 1) |M2C|`. -/
lemma gm_card_M1_eq (S : U3EvenStd G k) :
    Nat.card S.M1 = (2 ^ k) ^ 3 * (2 ^ k - 1) * Nat.card S.M2C := by
  apply u3_eq_of_mul_u3d (q := 2 ^ k)
  rw [S.card_M1, mul_assoc, S.card_M2C, rb_sq_sub_one (rb_one_le_two_pow k)]
  ring

/-! ### The edges of the class graph -/

/-- `|L₂(2^j)| = 2^j ((2^j)² − 1)`. -/
lemma gm_card_PSL (j : ℕ) (hj : j ≠ 0) :
    haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
    Nat.card PSL(2, GaloisField 2 j) = 2 ^ j * ((2 ^ j) ^ 2 - 1) := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have h := card_PSL_galois 2 j hj
  have hodd : Odd (2 ^ j - 1) := by
    have : 1 ≤ 2 ^ j := Nat.one_le_two_pow
    have he : Even (2 ^ j) := Nat.even_pow.mpr ⟨even_two, hj⟩
    obtain ⟨m, hm⟩ := he
    exact ⟨m - 1, by omega⟩
  have hg : Nat.gcd 2 (2 ^ j - 1) = 1 := Nat.coprime_two_left.mpr hodd
  rw [hg, mul_one] at h
  rw [h, ← pow_mul, mul_comm j 2]

end CDCompact.U3EvenRep
