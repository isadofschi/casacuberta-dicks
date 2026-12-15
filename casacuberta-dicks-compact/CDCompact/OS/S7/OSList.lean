/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Groups
import CDCompact.FiniteSimpleGroups.WitnessFree.Defs
import CDCompact.FiniteSimpleGroups.WitnessFree.PSL2Suzuki

/-!
# Quotients on the [OS02] list

[OS02, p. 49] needs, for the subgroups `Kᵢ` of the sporadic groups, that no quotient of `Kᵢ` is on
the list of [OS02, Theorem A]. The verifications in `FiniteSimpleGroups/Sporadic/` show the
stronger, list-free statement that no quotient of `Kᵢ` is witness-free simple
(`IsWitnessFreeSimple`); this file links the two.

* `IsOSGroup.isWitnessFreeSimple`: every group on the [OS02] list is witness-free simple:
  - `PSL₂(2^k)` has no element of order `4`;
  - `PSL₂(q)`, `q ≡ ±3 mod 8`, has order not divisible by `8`, while a witness gives a `D₈`;
  - `|Sz(q)|` is prime to `3`;
* `noOSQuotient_of_noWitnessFreeQuotient`: hence "no witness-free simple quotient" implies
  "no quotient on the [OS02] list";
* `noOSQuotient_of_card_dvd_168`: a group of order dividing `168` has no quotient on the [OS02]
  list. This is used for `K₁ ≅ 2³:7:3 < J₁` ([OS02, Table 5]), which contains no witness, so it is
  an argument about orders: the only `PSL₂(q)` of order `84` or `168` is `PSL₂(7)`, and
  `7 ≢ ±3 mod 8`.
-/

namespace CDCompact

/-- **Every group on the [OS02] list is witness-free simple.** -/
theorem IsOSGroup.isWitnessFreeSimple {G : Type} [Group G] (h : IsOSGroup G) :
    IsWitnessFreeSimple G := by
  rcases h with ⟨k, hk, h⟩ | ⟨p, k, h5, hq8, h⟩ | ⟨n, hn, h⟩
  · have hq : 4 ≤ 2 ^ k := by
      calc 4 = 2 ^ 2 := by norm_num
        _ ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk
    refine .of_two_dvd_card (h.isSimpleGroup hq) (h.two_dvd_card (by omega))
      (h.sixty_le_card hq) fun c t r hc _ _ _ ↦ ?_
    have := orderOf_le_of_pow_eq_one (by norm_num)
      (h.sq_eq_one_of_pow_four c (hc ▸ pow_orderOf_eq_one c))
    omega
  · have hk : k ≠ 0 := by rintro rfl; simp at h5
    exact .of_two_dvd_card (h.isSimpleGroup (by omega)) (h.two_dvd_card hk)
      (h.sixty_le_card (by omega)) fun c t r hc ht htc _ ↦
        h.not_eight_dvd_card hq8 (eight_dvd_card_of_dihedral c t hc ht htc)
  · exact .of_two_dvd_card (h.isSimpleGroup hn) (h.two_dvd_card hn) (h.sixty_le_card hn)
      fun _ _ r _ _ _ hr ↦ h.not_three_dvd_card hn (hr ▸ orderOf_dvd_natCard r)

/-- **No witness-free simple quotient implies no quotient on the [OS02] list.** -/
theorem noOSQuotient_of_noWitnessFreeQuotient {K : Type} [Group K]
    (h : ∀ (N : Subgroup K) [N.Normal], ¬ IsWitnessFreeSimple (K ⧸ N)) :
    ∀ (N : Subgroup K) [N.Normal], ¬ IsOSGroup (K ⧸ N) :=
  fun N _ hN ↦ h N hN.isWitnessFreeSimple

/-- `q (q² - 1) = c g` with `g ∈ {1, 2}`, `q ≥ 4`, `60 ≤ c`, `c ∣ 168` forces `q = 7`. -/
private lemma eq_seven_of_psl_order {q c g : ℕ} (hq : 4 ≤ q) (hg1 : 1 ≤ g) (hg2 : g ≤ 2)
    (h : c * g = q * (q ^ 2 - 1)) (h60 : 60 ≤ c) (hd : c ∣ 168) : q = 7 := by
  have hc168 : c ≤ 168 := Nat.le_of_dvd (by norm_num) hd
  obtain ⟨m, hm⟩ := hd
  have hm1 : 1 ≤ m := by rcases m with _ | m <;> omega
  have hm2 : m ≤ 2 := by
    by_contra hc
    have : c * 3 ≤ c * m := Nat.mul_le_mul_left _ (by omega)
    omega
  by_cases h7 : q ≤ 7
  · interval_cases q <;> interval_cases m <;> interval_cases g <;> omega
  · have h8 : 8 ≤ q := by omega
    have h64 : 64 ≤ q ^ 2 := by nlinarith
    have : 8 * 63 ≤ q * (q ^ 2 - 1) := Nat.mul_le_mul h8 (by omega)
    have : c * g ≤ 168 * 2 := Nat.mul_le_mul hc168 hg2
    omega

/-- **No group on the [OS02] list has order dividing `168`.** -/
theorem IsOSGroup.not_card_dvd_168 {G : Type} [Group G] (h : IsOSGroup G) :
    ¬ Nat.card G ∣ 168 := by
  intro hd
  have h60 := h.isWitnessFreeSimple.sixty_le_card
  rcases h with ⟨k, hk, h⟩ | ⟨p, k, h5, hq8, h⟩ | ⟨n, hn, h⟩
  · have hc := h.card_mul_gcd (by omega)
    have h4 : 2 ^ 2 ∣ 2 ^ k := pow_dvd_pow 2 hk
    have h4' : 4 ≤ 2 ^ k := Nat.le_of_dvd (by positivity) h4
    have := eq_seven_of_psl_order h4' (Nat.gcd_pos_of_pos_left _ (by norm_num))
      (Nat.gcd_le_left _ (by norm_num)) hc h60 hd
    omega
  · have hk : k ≠ 0 := by rintro rfl; simp at h5
    have hc := h.card_mul_gcd hk
    have := eq_seven_of_psl_order (by omega) (Nat.gcd_pos_of_pos_left _ (by norm_num))
      (Nat.gcd_le_left _ (by norm_num)) hc h60 hd
    omega
  · have hc := h.card_eq hn
    have hle := Nat.le_of_dvd (by norm_num) hd
    set q := 2 ^ (2 * n + 1)
    have hq : 8 ≤ q := by
      calc 8 = 2 ^ 3 := by norm_num
        _ ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    have h64 : 64 ≤ q ^ 2 := by nlinarith
    have : 64 * 65 * 7 ≤ q ^ 2 * (q ^ 2 + 1) * (q - 1) :=
      Nat.mul_le_mul (Nat.mul_le_mul h64 (by omega)) (by omega)
    omega

/-- **A group of order dividing `168` has no quotient on the [OS02] list.** -/
theorem noOSQuotient_of_card_dvd_168 {K : Type} [Group K] (hK : Nat.card K ∣ 168) :
    ∀ (N : Subgroup K) [N.Normal], ¬ IsOSGroup (K ⧸ N) :=
  fun N _ hQ ↦ hQ.not_card_dvd_168 ((Subgroup.card_quotient_dvd_card N).trans hK)

end CDCompact
