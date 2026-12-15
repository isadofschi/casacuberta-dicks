/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Basic

/-!
# Helpers for the recursion L3 and for `cond2_*`, `zsig`

Prefixed `rb_`; finiteness, orders, `M5_gen` and Sylow `3` come from `Basic.lean`.

* `l3n k = 6q(q² − 1)`, `q = 2^k`: the number of L3 (`gcd(|H|, 6q(q²−1)) = 1`), with
  `rb_card_M1_dvd` … `rb_card_M4_one_dvd`: the orders of `M1, M2, M3, M4 1` divide a power of it,
  so a subgroup of order prime to it lying in one of them is trivial (`rb_eq_bot_of_coprime`);
* `rb_coprime_M5C`: `gcd(|M5C|, 6q(q²−1)) = 1`;
* `rb_le_of_index_three`: `N ⊴ M` of index `3`, `H ≤ M`, `3 ∤ |H|` ⇒ `H ≤ N`;
* `rb_coatom_cases`: a coatom containing a nontrivial subgroup of order prime to `l3n k` is a
  conjugate of `M5` or an automorphic image of some `M4 j`, `j ≥ 2`;
* `rb_valid`: `²A₂(2^j)` is a valid index for `j ≥ 2` (for `j = 1`, `U₃(2)` has no carrier);
* `rb_eq_of_cyclic`: subgroups of a cyclic subgroup are determined by their order.
-/

open Subgroup (card_conjugateBy conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep

namespace CDCompact.U3EvenRep

/-- `6q(q² − 1)` for `q = 2^k`: L3 concerns subgroups of order prime to it. -/
def l3n (k : ℕ) : ℕ := 6 * 2 ^ k * ((2 ^ k) ^ 2 - 1)

/-! ### Arithmetic -/

lemma rb_sq_sub_one {q : ℕ} (hq : 1 ≤ q) : q ^ 2 - 1 = (q + 1) * (q - 1) := by
  obtain ⟨r, rfl⟩ : ∃ r, q = r + 1 := ⟨q - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  apply Nat.sub_eq_of_eq_add
  ring

lemma rb_one_le_two_pow (k : ℕ) : 1 ≤ 2 ^ k := Nat.one_le_two_pow

lemma rb_succ_dvd_sq_sub_one {q : ℕ} (hq : 1 ≤ q) : q + 1 ∣ q ^ 2 - 1 := by
  rw [rb_sq_sub_one hq]; exact dvd_mul_right _ _

lemma rb_six_dvd_l3n (k : ℕ) : 6 ∣ l3n k := by
  unfold l3n; rw [mul_assoc]; exact dvd_mul_right _ _

lemma rb_three_dvd_l3n (k : ℕ) : 3 ∣ l3n k := (by norm_num : 3 ∣ 6).trans (rb_six_dvd_l3n k)

lemma rb_two_dvd_l3n (k : ℕ) : 2 ∣ l3n k := (by norm_num : 2 ∣ 6).trans (rb_six_dvd_l3n k)

lemma rb_q_dvd_l3n (k : ℕ) : 2 ^ k ∣ l3n k := by
  unfold l3n; exact Dvd.dvd.mul_right (dvd_mul_left _ _) _

lemma rb_sq_dvd_l3n (k : ℕ) : (2 ^ k) ^ 2 - 1 ∣ l3n k := by
  unfold l3n; exact dvd_mul_left _ _

lemma rb_succ_dvd_l3n (k : ℕ) : 2 ^ k + 1 ∣ l3n k :=
  (rb_succ_dvd_sq_sub_one (rb_one_le_two_pow k)).trans (rb_sq_dvd_l3n k)

lemma rb_sq_sub_dvd {j k : ℕ} (hj : j ∣ k) : (2 ^ j) ^ 2 - 1 ∣ (2 ^ k) ^ 2 - 1 := by
  obtain ⟨m, rfl⟩ := hj
  have e : (2 ^ (j * m)) ^ 2 = ((2 ^ j) ^ 2) ^ m := by
    rw [← pow_mul, ← pow_mul, ← pow_mul]; ring_nf
  rw [e]
  simpa [one_pow] using Nat.sub_dvd_pow_sub_pow ((2 ^ j) ^ 2) 1 m

lemma rb_l3n_dvd {j k : ℕ} (hk : 0 < k) (hj : j ∣ k) : l3n j ∣ l3n k := by
  unfold l3n
  exact mul_dvd_mul (mul_dvd_mul_left 6 (pow_dvd_pow 2 (Nat.le_of_dvd hk hj))) (rb_sq_sub_dvd hj)

lemma rb_coprime_of {a n b e : ℕ} (hc : Nat.Coprime a n) (hd : b ∣ n ^ e) : Nat.Coprime a b :=
  (Nat.Coprime.pow_right e hc).coprime_dvd_right hd

lemma rb_not_dvd_of_coprime {a n r : ℕ} (hr : 1 < r) (hrn : r ∣ n) (hc : Nat.Coprime a n) :
    ¬ r ∣ a := by
  intro h
  have := Nat.Coprime.coprime_dvd_right hrn hc
  have h1 := Nat.Coprime.eq_one_of_dvd (Nat.Coprime.symm this) h
  omega

lemma rb_not_three_dvd {a k : ℕ} (hc : Nat.Coprime a (l3n k)) : ¬ 3 ∣ a :=
  rb_not_dvd_of_coprime (by norm_num) (rb_three_dvd_l3n k) hc

lemma rb_not_two_dvd {a k : ℕ} (hc : Nat.Coprime a (l3n k)) : ¬ 2 ∣ a :=
  rb_not_dvd_of_coprime (by norm_num) (rb_two_dvd_l3n k) hc

lemma rb_u3d_two : u3d 2 = 3 := by decide

/-- `q² − q + 1 = q(q − 1) + 1`. -/
lemma rb_B_eq {q : ℕ} (hq : 1 ≤ q) : q ^ 2 - q + 1 = q * (q - 1) + 1 := by
  have h : q ≤ q ^ 2 := Nat.le_self_pow two_ne_zero q
  zify [h, hq]; ring

/-- `(q² − q + 1) + 3q = (q + 1)²`. -/
lemma rb_B_add {q : ℕ} : q ^ 2 - q + 1 + 3 * q = (q + 1) ^ 2 := by
  have h : q ≤ q ^ 2 := Nat.le_self_pow two_ne_zero q
  zify [h]; ring

lemma rb_B_odd (k : ℕ) (hk : 0 < k) : Odd ((2 ^ k) ^ 2 - 2 ^ k + 1) := by
  have h1 : 2 ^ k % 2 = 0 := Nat.two_pow_mod_two_eq_zero.mpr hk
  have h2 : (2 ^ k) ^ 2 % 2 = 0 := by simp [Nat.pow_mod, h1]
  have h : 2 ^ k ≤ (2 ^ k) ^ 2 := Nat.le_self_pow two_ne_zero _
  rw [Nat.odd_iff]; omega

lemma rb_prime_dvd_two_pow {r k : ℕ} (hr : r.Prime) (h : r ∣ 2 ^ k) : r = 2 :=
  (Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp (hr.dvd_of_dvd_pow h)

/-! ### Group helpers -/

variable {G : Type} [Group G] {k : ℕ}

lemma rb_k_pos (S : U3EvenStd G k) : 0 < k := by have := S.two_le; omega

lemma rb_sq_sub_pos (S : U3EvenStd G k) : 1 ≤ (2 ^ k) ^ 2 - 1 := by
  have h := std_four_le S
  have : 16 ≤ (2 ^ k) ^ 2 := by nlinarith
  omega

lemma rb_two_dvd_card (S : U3EvenStd G k) : 2 ∣ Nat.card G := by
  have h := u3_even_of_mul_u3d S.card_G (even_iff_two_dvd.mpr ?_)
  · exact even_iff_two_dvd.mp h
  · exact Dvd.dvd.mul_right (Dvd.dvd.mul_right
      (dvd_pow (dvd_pow_self 2 (rb_k_pos S).ne') three_ne_zero) _) _

lemma rb_card_M1_dvd (S : U3EvenStd G k) : Nat.card S.M1 ∣ l3n k ^ 3 := by
  refine (Dvd.intro (u3d (2 ^ k)) S.card_M1).trans ?_
  refine Dvd.intro (216 * ((2 ^ k) ^ 2 - 1) ^ 2) ?_
  unfold l3n; ring

lemma rb_card_M2_dvd (S : U3EvenStd G k) : Nat.card S.M2 ∣ l3n k ^ 2 := by
  refine (Dvd.intro (u3d (2 ^ k)) S.card_M2).trans ?_
  have h := rb_succ_dvd_sq_sub_one (rb_one_le_two_pow k)
  refine (mul_dvd_mul (dvd_refl (2 ^ k * ((2 ^ k) ^ 2 - 1))) h).trans ?_
  refine Dvd.intro (36 * 2 ^ k) ?_
  unfold l3n; ring

lemma rb_card_M3_dvd (S : U3EvenStd G k) : Nat.card S.M3 ∣ l3n k ^ 2 := by
  refine (Dvd.intro (u3d (2 ^ k)) S.card_M3).trans ?_
  have h6 : 6 * (2 ^ k + 1) ∣ l3n k := by
    unfold l3n
    rw [rb_sq_sub_one (rb_one_le_two_pow k), mul_assoc]
    exact mul_dvd_mul_left 6 (Dvd.dvd.mul_left (dvd_mul_right _ _) _)
  rw [sq (l3n k), sq, ← mul_assoc]
  exact mul_dvd_mul h6 (rb_succ_dvd_l3n k)

lemma rb_card_M4_one_dvd (S : U3EvenStd G k) (hj : IsU3SubIndex k 1) :
    Nat.card (S.M4 1) ∣ l3n k ^ 3 := by
  have h := S.card_M4 1 hj
  simp only [pow_one, Nat.div_one] at h
  rw [rb_u3d_two] at h
  have hg : Nat.gcd k (u3d (2 ^ k)) ∣ 3 :=
    (Nat.gcd_dvd_right _ _).trans (u3_d_dvd_three _)
  have h216 : Nat.card (S.M4 1) ∣ 216 := by
    apply Nat.dvd_of_mul_dvd_mul_right (by norm_num : 0 < 3)
    rw [h]
    exact mul_dvd_mul_left _ hg
  refine h216.trans ?_
  have := pow_dvd_pow_of_dvd (rb_six_dvd_l3n k) 3
  norm_num at this
  exact this

lemma rb_eq_bot_of_coprime [Finite G] {H M : Subgroup G} {n e : ℕ} (hHM : H ≤ M)
    (hM : Nat.card M ∣ n ^ e) (hc : Nat.Coprime (Nat.card H) n) : H = ⊥ :=
  Subgroup.card_eq_one.mp
    (Nat.Coprime.eq_one_of_dvd (rb_coprime_of hc hM) (Subgroup.card_dvd_of_le hHM))

lemma rb_index_three [Finite G] {N M : Subgroup G} (hNM : N ≤ M)
    (hc : Nat.card M = 3 * Nat.card N) : (N.subgroupOf M).index = 3 := by
  have h1 := (N.subgroupOf M).card_mul_index
  rw [Subgroup.card_subgroupOf_eq_card_inf, inf_eq_right.mpr hNM, hc] at h1
  have hpos : 0 < Nat.card N := Nat.card_pos
  exact Nat.eq_of_mul_eq_mul_left hpos (by rw [h1]; ring)

/-- `N ⊴ M` of index `3`, `H ≤ M` with `3 ∤ |H|` ⇒ `H ≤ N`. -/
lemma rb_le_of_index_three [Finite G] {N M H : Subgroup G} (hNM : N ≤ M)
    (hn : (N.subgroupOf M).Normal) (hc : Nat.card M = 3 * Nat.card N) (hHM : H ≤ M)
    (h3 : ¬ 3 ∣ Nat.card H) : H ≤ N := by
  intro h hh
  have hp := Subgroup.pow_index_mem (N.subgroupOf M) (⟨h, hHM hh⟩ : M)
  rw [rb_index_three hNM hc] at hp
  have h3N : h ^ 3 ∈ N := by simpa [Subgroup.mem_subgroupOf] using hp
  have hco : Nat.Coprime 3 (orderOf h) := by
    rw [Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
    exact fun hd => h3 (hd.trans (Subgroup.orderOf_dvd_natCard H hh))
  obtain ⟨m, hm⟩ := exists_pow_eq_self_of_coprime hco
  rw [← hm]; exact N.pow_mem h3N m

/-- `N ⊴ M` (as `subgroupOf`), `x ∈ M`, `u ∈ N` ⇒ `x u x⁻¹ ∈ N`. -/
lemma rb_conj_mem {N M : Subgroup G} (hn : (N.subgroupOf M).Normal) (hNM : N ≤ M) {x u : G}
    (hx : x ∈ M) (hu : u ∈ N) : x * u * x⁻¹ ∈ N := by
  have := hn.conj_mem ⟨u, hNM hu⟩ (by simpa [Subgroup.mem_subgroupOf] using hu) ⟨x, hx⟩
  simpa [Subgroup.mem_subgroupOf] using this

lemma rb_valid {j : ℕ} (hj : 0 < j) (h2 : 2 ≤ j) :
    (LieTypeIndex.twistedA 2 ⟨2, j, Nat.prime_two, hj⟩).Valid := by
  simp only [LieTypeIndex.valid_iff, LieTypeIndex.inStandardRange_iff,
    LieTypeIndex.isDuplicateRepresentative_iff, PrimePower.card_def]
  refine ⟨⟨le_rfl, fun _ => ?_⟩, not_false⟩
  calc 3 ≤ 2 ^ 2 := by norm_num
    _ ≤ 2 ^ j := Nat.pow_le_pow_right (by norm_num) h2

lemma rb_mapE_lt {G' : Type} [Group G'] {e : G ≃* G'} {A B : Subgroup G} :
    mapE e A < mapE e B ↔ A < B :=
  (MulEquiv.mapSubgroup e).lt_iff_lt

lemma rb_mapE_symm {G' : Type} [Group G'] (e : G ≃* G') (A : Subgroup G) :
    mapE e.symm (mapE e A) = A := by
  ext x
  rw [mem_mapE, mem_mapE, MulEquiv.symm_symm, MulEquiv.symm_apply_apply]

lemma rb_mapE_symm_of {G' : Type} [Group G'] {e : G ≃* G'} {A : Subgroup G} {B : Subgroup G'}
    (h : A.map e.toMonoidHom = B) : mapE e.symm B = A := by
  rw [← h]; exact rb_mapE_symm e A

/-- **Coatoms over a subgroup of order prime to `6q(q²−1)`**: a conjugate of `M5`, or an
automorphic image of `M4 j` with `j ≥ 2` (`M1, M2, M3, M4 1` have orders dividing a power of
`6q(q²−1)`). -/
lemma rb_coatom_cases (S : U3EvenStd G k) {M H : Subgroup G} (hM : IsCoatom M) (hHM : H ≤ M)
    (hH : H ≠ ⊥) (hc : Nat.Coprime (Nat.card H) (l3n k)) :
    (∃ g : G, M = conjugateBy g S.M5) ∨
      ∃ j, IsU3SubIndex k j ∧ 2 ≤ j ∧ ∃ σ : G ≃* G, M.map σ.toMonoidHom = S.M4 j := by
  have := std_finite S
  rcases S.max_cover M hM with ⟨g, rfl⟩ | ⟨g, rfl⟩ | ⟨g, rfl⟩ | h5 | ⟨j, hj, σ, hσ⟩
  · exact absurd (rb_eq_bot_of_coprime hHM (by rw [card_conjugateBy]; exact rb_card_M1_dvd S) hc) hH
  · exact absurd (rb_eq_bot_of_coprime hHM (by rw [card_conjugateBy]; exact rb_card_M2_dvd S) hc) hH
  · exact absurd (rb_eq_bot_of_coprime hHM (by rw [card_conjugateBy]; exact rb_card_M3_dvd S) hc) hH
  · exact Or.inl h5
  · by_cases h2 : 2 ≤ j
    · exact Or.inr ⟨j, hj, h2, σ, hσ⟩
    · have hj1 : j = 1 := by
        have := u3_subIndex_pos (rb_k_pos S).ne' hj; omega
      subst hj1
      have hle : mapE σ H ≤ S.M4 1 := by
        have : mapE σ H ≤ mapE σ M := mapE_le_mapE.mpr hHM
        rwa [show mapE σ M = S.M4 1 from hσ] at this
      have := rb_eq_bot_of_coprime hle (rb_card_M4_one_dvd S hj) (by rw [card_mapE]; exact hc)
      exact absurd (by rwa [← mapE_bot (e := σ), mapE_eq_mapE] at this) hH

/-- In a cyclic subgroup `C`, subgroups of `C` of equal order are equal. -/
lemma rb_eq_of_cyclic [Finite G] {C A B : Subgroup G} (hC : IsCyclic C) (hA : A ≤ C)
    (hB : B ≤ C) (h : Nat.card A = Nat.card B) : A = B := by
  have e : A.subgroupOf C = B.subgroupOf C := by
    rw [IsCyclic.subgroup_eq_iff_card_eq, Subgroup.card_subgroupOf_eq_card_inf, Subgroup.card_subgroupOf_eq_card_inf,
      inf_eq_right.mpr hA, inf_eq_right.mpr hB, h]
  rw [Subgroup.subgroupOf_inj, inf_eq_left.mpr hA, inf_eq_left.mpr hB] at e
  exact e

/-- `gcd(|M5C|, 6q(q²−1)) = 1` (`|M5C| d = q² − q + 1`; `3 ∤ |M5C|`). -/
lemma rb_coprime_M5C (S : U3EvenStd G k) : Nat.Coprime (Nat.card S.M5C) (l3n k) := by
  have hB := S.card_M5C
  have hBd : Nat.card S.M5C ∣ (2 ^ k) ^ 2 - 2 ^ k + 1 := Dvd.intro _ hB
  have hodd : Odd (Nat.card S.M5C) := u3_odd_of_mul_u3d hB (rb_B_odd k (rb_k_pos S))
  have h3 : ¬ 3 ∣ Nat.card S.M5C := by
    intro h
    exact u3_not_three_mul_d_dvd (2 ^ k) (hB ▸ mul_dvd_mul_right h _)
  have hq1 := rb_one_le_two_pow k
  apply Nat.coprime_of_dvd
  intro r hr hr1 hr2
  have hrB : r ∣ (2 ^ k) ^ 2 - 2 ^ k + 1 := hr1.trans hBd
  -- `r = 2` and `r = 3` are excluded
  have h2 : r ≠ 2 := by
    rintro rfl; exact (Nat.not_even_iff_odd.mpr hodd) (even_iff_two_dvd.mpr hr1)
  have h3' : r ≠ 3 := by rintro rfl; exact h3 hr1
  have hq : ¬ r ∣ 2 ^ k := fun h => h2 (rb_prime_dvd_two_pow hr h)
  have hqm : ¬ r ∣ 2 ^ k - 1 := by
    intro h
    rw [rb_B_eq hq1] at hrB
    have := (Nat.dvd_add_right (Dvd.dvd.mul_left h _)).mp hrB
    exact hr.one_lt.ne' (Nat.dvd_one.mp this)
  have hqp : ¬ r ∣ 2 ^ k + 1 := by
    intro h
    have h1 : r ∣ (2 ^ k + 1) ^ 2 := Dvd.dvd.pow h two_ne_zero
    rw [← rb_B_add] at h1
    have h2' := (Nat.dvd_add_right hrB).mp h1
    rcases (Nat.Prime.dvd_mul hr).mp h2' with h | h
    · exact h3' ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_three).mp h)
    · exact hq h
  unfold l3n at hr2
  rw [rb_sq_sub_one hq1] at hr2
  rcases (Nat.Prime.dvd_mul hr).mp hr2 with h | h
  · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
    · rcases (Nat.Prime.dvd_mul hr).mp (show r ∣ 2 * 3 by simpa using h) with h | h
      · exact h2 ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_two).mp h)
      · exact h3' ((Nat.prime_dvd_prime_iff_eq hr Nat.prime_three).mp h)
    · exact hq h
  · rcases (Nat.Prime.dvd_mul hr).mp h with h | h
    · exact hqp h
    · exact hqm h

end CDCompact.U3EvenRep
