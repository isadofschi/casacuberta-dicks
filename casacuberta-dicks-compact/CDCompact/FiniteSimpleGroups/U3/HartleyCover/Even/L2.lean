/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Subfield
import CDCompact.Shared.GroupTheory.Subgroup.Card
import CDCompact.Shared.GroupTheory.Subgroup.Commute

/-!
# Dickson corollaries in `PSL₂(2^f)` (branches `L₂` and `Sz`)

From the vendored isomorphism-type list `dickson_psl2_subgroup_list`, for `G = PSL₂(2^f)`:

* `eq_top_of_four_pow_le_card` (`f ≥ 2`): a subgroup of order `≥ 4^f` is everything. (A subgroup
  containing two Sylow 2-subgroups with trivial intersection has order `≥ q²`.)
* `three_dvd_card_of_two_subgroups`: a subgroup `L` containing 2-subgroups `E₁, E₂` with `4 ∣ |E₁|`
  and two non-commuting elements `a ∈ E₁`, `b ∈ E₂` has order divisible by 3.
* `sq_eq_one_of_isPGroup`: 2-elements of `PSL₂(2^f)` are involutions (Sylow subgroups are
  elementary abelian).
-/

open Matrix CFSG
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover.Even

section Arith

theorem gcd_two_pow_sub_one {m : ℕ} (hm : m ≠ 0) : Nat.gcd 2 (2 ^ m - 1) = 1 := by
  have h1 : 1 ≤ 2 ^ m := Nat.one_le_two_pow
  have hodd : Odd (2 ^ m - 1) := by
    have : Even (2 ^ m) := (Nat.even_pow.mpr ⟨even_two, hm⟩)
    obtain ⟨k, hk⟩ := this
    exact ⟨k - 1, by omega⟩
  exact (Nat.coprime_two_left.mpr hodd)

theorem three_dvd_four_pow_sub_one (m : ℕ) : 3 ∣ 2 ^ (2 * m) - 1 := by
  rw [pow_mul]
  have h : 1 ≡ (2 ^ 2) ^ m [MOD 3] := by
    simpa using (show (1 : ℕ) ≡ 2 ^ 2 [MOD 3] by decide).pow m
  exact (Nat.modEq_iff_dvd' (Nat.one_le_pow _ _ (by norm_num))).mp h

end Arith

variable {f : ℕ}

local notation "Gf" f => PSL(2, GaloisField 2 f)

theorem card_GF2 (hf : f ≠ 0) : Nat.card (GaloisField 2 f) = 2 ^ f := GaloisField.card 2 f hf

theorem card_psl2_two (hf : f ≠ 0) : Nat.card (Gf f) = 2 ^ f * (2 ^ (2 * f) - 1) := by
  have h := PSL2.card_PSL_galois 2 f hf
  rwa [gcd_two_pow_sub_one hf, mul_one] at h

theorem card_pgl2_two (hf : f ≠ 0) :
    Nat.card (Matrix.ProjGenLinGroup (Fin 2) (GaloisField 2 f)) = 2 ^ f * (2 ^ (2 * f) - 1) := by
  classical
  let := Fintype.ofFinite (GaloisField 2 f)
  exact PSL2.card_PGL_of_card _ (GaloisField.fintype_card 2 f hf)

theorem card_A4 : Nat.card (alternatingGroup (Fin 4)) = 12 := by
  rw [nat_card_alternatingGroup]; simp [Nat.factorial]

theorem card_A5 : Nat.card (alternatingGroup (Fin 5)) = 60 := by
  rw [nat_card_alternatingGroup]; simp [Nat.factorial]

theorem not_sq_modEq_one_sixteen (hf : f ≠ 0) : ¬ (2 ^ f) ^ 2 ≡ 1 [MOD 16] := by
  intro h
  have h2 : 2 ∣ (2 ^ f) ^ 2 := dvd_pow (dvd_pow_self 2 hf) two_ne_zero
  have := (Nat.ModEq.dvd_iff h (show 2 ∣ 16 by norm_num)).mp h2
  omega

/-- The rows of Dickson's list, specialized to `p = 2`, with orders. -/
theorem dickson_two (hf : f ≠ 0) (L : Subgroup (Gf f)) :
    (Nat.card L ≤ 2 ^ f ∧ IsMulCommutative L) ∨
    (Nat.card L ≤ 2 ^ f + 1 ∧ IsMulCommutative L) ∨
    (∃ z, Odd z ∧ z ≤ 2 ^ f + 1 ∧ Nat.card L = 2 * z) ∨
    Nat.card L = 12 ∨ Nat.card L = 60 ∨
    (∃ (E : Subgroup L), E.Normal ∧ IsMulCommutative E ∧ IsPGroup 2 E ∧
      Nat.card E ≤ 2 ^ f ∧ Odd E.index ∧ E.index ≤ 2 ^ f - 1) ∨
    (∃ m, m ≠ 0 ∧ m ∣ f ∧ Nat.card L = 2 ^ m * (2 ^ (2 * m) - 1)) ∨
    (∃ m, m ≠ 0 ∧ 2 * m ∣ f ∧ Nat.card L = 2 ^ m * (2 ^ (2 * m) - 1)) := by
  have hF := card_GF2 hf
  have hg := gcd_two_pow_sub_one hf
  have hq : 2 ≤ 2 ^ f := le_self_pow₀ (by norm_num) hf
  have hoddp : Odd (2 ^ f + 1) := (Nat.even_pow.mpr ⟨even_two, hf⟩).add_one
  have hoddm : Odd (2 ^ f - 1) := by
    obtain ⟨k, hk⟩ := Nat.even_pow.mpr ⟨even_two, hf⟩
    exact ⟨k - 1, by omega⟩
  rcases Glauberman.Dickson.dickson_psl2_subgroup_list hF L with
    ⟨m, hm, hc, hel⟩ | ⟨z, hz, hc, hcyc⟩ | ⟨z, hz2, hz, ⟨e⟩⟩ | ⟨-, ⟨e⟩⟩ | ⟨h16, -⟩ | ⟨-, ⟨e⟩⟩ |
      ⟨m, t, hm1, hmf, htm, ht, E, C, hEn, hEel, hEc, hCcyc, hCc, hdisj, hsup, -, φ, -, ⟨e⟩⟩ |
      ⟨m, hm, ⟨e⟩⟩ | ⟨m, hm, ⟨e⟩⟩
  · left
    exact ⟨hc ▸ Nat.pow_le_pow_right (by norm_num) hm, hel.toIsMulCommutative⟩
  · right; left
    rw [hg, Nat.div_one, Nat.div_one] at hz
    refine ⟨?_, ⟨⟨fun a b => (IsCyclic.commGroup (α := L)).mul_comm a b⟩⟩⟩
    rcases hz with hz | hz
    · exact hc ▸ Nat.le_of_dvd (by omega) hz
    · exact hc ▸ (Nat.le_of_dvd (by omega) hz).trans (by omega)
  · right; right; left
    rw [hg, Nat.div_one, Nat.div_one] at hz
    refine ⟨z, ?_, ?_, by rw [Nat.card_congr e.toEquiv, DihedralGroup.nat_card]⟩
    · rcases hz with hz | hz
      · exact hoddp.of_dvd_nat hz
      · exact hoddm.of_dvd_nat hz
    · rcases hz with hz | hz
      · exact Nat.le_of_dvd (by omega) hz
      · exact (Nat.le_of_dvd (by omega) hz).trans (by omega)
  · right; right; right; left
    rw [Nat.card_congr e.toEquiv, card_A4]
  · exact absurd h16 (not_sq_modEq_one_sixteen hf)
  · right; right; right; right; left
    rw [Nat.card_congr e.toEquiv, card_A5]
  · right; right; right; right; right; left
    rw [hg, Nat.div_one] at ht
    have hcardL : Nat.card L = Nat.card E * Nat.card C := by
      rw [Nat.card_congr e.toEquiv, SemidirectProduct.card]
    have hidx : E.index = t := by
      have := E.card_mul_index
      rw [hcardL, hCc] at this
      exact Nat.eq_of_mul_eq_mul_left Nat.card_pos this
    refine ⟨E, hEn, hEel.toIsMulCommutative, IsElementaryAbelian.isPGroup 2 E, ?_, ?_, ?_⟩
    · rw [hEc]; exact Nat.pow_le_pow_right (by norm_num) hmf
    · rw [hidx]; exact hoddm.of_dvd_nat ht
    · rw [hidx]; exact Nat.le_of_dvd (by omega) ht
  · right; right; right; right; right; right; left
    have hm0 : m ≠ 0 := by
      rintro rfl
      exact hf (Nat.eq_zero_of_zero_dvd hm)
    refine ⟨m, hm0, hm, ?_⟩
    rw [Nat.card_congr e.toEquiv, card_psl2_two hm0]
  · right; right; right; right; right; right; right
    have hm0 : m ≠ 0 := by
      rintro rfl
      exact hf (Nat.eq_zero_of_zero_dvd (by simpa using hm))
    refine ⟨m, hm0, hm, ?_⟩
    rw [Nat.card_congr e.toEquiv, card_pgl2_two hm0]

theorem two_pow_mul_lt (m : ℕ) : 2 ^ m * (2 ^ (2 * m) - 1) < 2 ^ (3 * m) := by
  have h1 : 1 ≤ 2 ^ (2 * m) := Nat.one_le_two_pow
  have h2 : 0 < 2 ^ m := by positivity
  have : 2 ^ (3 * m) = 2 ^ m * 2 ^ (2 * m) := by rw [← pow_add]; ring_nf
  rw [this]
  exact Nat.mul_lt_mul_of_pos_left (by omega) h2

/-- **Dickson, `L₂` corollary.** In `PSL₂(2^f)`, `f ≥ 2`, a subgroup of order `≥ 4^f` is
everything. -/
theorem eq_top_of_four_pow_le_card (hf : 2 ≤ f) (L : Subgroup (Gf f))
    (h : 2 ^ (2 * f) ≤ Nat.card L) : L = ⊤ := by
  have hf0 : f ≠ 0 := by omega
  have hq4 : 4 ≤ 2 ^ f := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  have hqq : 2 ^ (2 * f) = 2 ^ f * 2 ^ f := by rw [two_mul, pow_add]
  have hsq : 2 * (2 ^ f + 1) < 2 ^ f * 2 ^ f := by nlinarith
  have htop : Nat.card L = Nat.card (Gf f) → L = ⊤ := Subgroup.eq_top_of_card_eq L
  have hsmall : ∀ m, m ≠ 0 → m ∣ f → m ≠ f → 2 ^ m * (2 ^ (2 * m) - 1) < 2 ^ (2 * f) := by
    intro m _ hm hmf
    obtain ⟨c, rfl⟩ := hm
    have hc : 2 ≤ c := by
      rcases c with _ | _ | c
      · simp at hf0
      · simp at hmf
      · omega
    calc 2 ^ m * (2 ^ (2 * m) - 1) < 2 ^ (3 * m) := two_pow_mul_lt m
      _ ≤ 2 ^ (2 * (m * c)) := Nat.pow_le_pow_right (by norm_num) (by nlinarith)
  rcases dickson_two hf0 L with ⟨hc, -⟩ | ⟨hc, -⟩ | ⟨z, -, hz, hc⟩ | hc | hc | ⟨E, -, -, -, hE, -, hi⟩ |
      ⟨m, hm0, hm, hc⟩ | ⟨m, hm0, hm, hc⟩
  · nlinarith
  · nlinarith
  · nlinarith
  · nlinarith
  · have hf2 : f = 2 := by
      by_contra hne
      have : 2 ^ 3 ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) (by omega)
      nlinarith
    subst hf2
    exact htop (by rw [hc, card_psl2_two (by norm_num)]; norm_num)
  · have := E.card_mul_index
    have hq1 : E.index ≤ 2 ^ f - 1 := hi
    have : Nat.card E * E.index ≤ 2 ^ f * (2 ^ f - 1) := Nat.mul_le_mul hE hi
    have : 2 ^ f * (2 ^ f - 1) < 2 ^ f * 2 ^ f := Nat.mul_lt_mul_of_pos_left (by omega) (by omega)
    omega
  · by_cases hmf : m = f
    · subst hmf
      exact htop (by rw [hc, card_psl2_two hm0])
    · exact absurd h (not_le.mpr (hc ▸ hsmall m hm0 hm hmf))
  · have hmf : m ≠ f := by
      rintro rfl
      have := Nat.le_of_dvd (by omega) hm
      omega
    exact absurd h (not_le.mpr (hc ▸ hsmall m hm0 (Dvd.dvd.trans (dvd_mul_left m 2) hm) hmf))

/-- **Dickson, `Sz` corollary.** A subgroup `L ≤ PSL₂(2^f)` containing 2-subgroups `E₁, E₂`, with
`4 ∣ |E₁|` and non-commuting `a ∈ E₁`, `b ∈ E₂`, has order divisible by 3. -/
theorem three_dvd_card_of_two_subgroups (hf : f ≠ 0) {L E₁ E₂ : Subgroup (Gf f)} (h₁ : E₁ ≤ L)
    (h₂ : E₂ ≤ L) (hp₁ : IsPGroup 2 E₁) (hp₂ : IsPGroup 2 E₂) (h4 : 4 ∣ Nat.card E₁)
    {a b : Gf f} (ha : a ∈ E₁) (hb : b ∈ E₂) (hab : a * b ≠ b * a) : 3 ∣ Nat.card L := by
  have hcomm : ¬ IsMulCommutative L := fun hc =>
    hab (congrArg Subtype.val (hc.is_comm.comm (⟨a, h₁ ha⟩ : L) ⟨b, h₂ hb⟩))
  have h4L : 4 ∣ Nat.card L := h4.trans (Subgroup.card_dvd_of_le h₁)
  rcases dickson_two hf L with ⟨-, hc⟩ | ⟨-, hc⟩ | ⟨z, hz, -, hc⟩ | hc | hc | ⟨E, hEn, hEc, -, -, hEi, -⟩ |
      ⟨m, -, -, hc⟩ | ⟨m, -, -, hc⟩
  · exact absurd hc hcomm
  · exact absurd hc hcomm
  · obtain ⟨k, rfl⟩ := hz
    rw [hc] at h4L
    omega
  · rw [hc]; norm_num
  · rw [hc]; norm_num
  · exfalso
    have hP : ∀ {P : Subgroup (Gf f)}, P ≤ L → IsPGroup 2 P → P.subgroupOf L ≤ E := fun hPL hp =>
      IsPGroup.le_of_odd_index (hp.of_equiv (Subgroup.subgroupOfEquivOfLe hPL).symm) hEi
    have ha' : (⟨a, h₁ ha⟩ : L) ∈ E := hP h₁ hp₁ (by simpa [Subgroup.mem_subgroupOf] using ha)
    have hb' : (⟨b, h₂ hb⟩ : L) ∈ E := hP h₂ hp₂ (by simpa [Subgroup.mem_subgroupOf] using hb)
    exact hab (congrArg Subtype.val (Subgroup.mul_comm_of_isMulCommutative ha' hb'))
  · rw [hc]; exact (three_dvd_four_pow_sub_one m).trans (dvd_mul_left _ _)
  · rw [hc]; exact (three_dvd_four_pow_sub_one m).trans (dvd_mul_left _ _)

/-- 2-elements of `PSL₂(2^f)` are involutions or trivial (Sylow subgroups are elementary abelian). -/
theorem sq_eq_one_of_isPGroup (hf : f ≠ 0) {P : Subgroup (Gf f)} (hP : IsPGroup 2 P) {x : Gf f}
    (hx : x ∈ P) : x ^ 2 = 1 := by
  have : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  obtain ⟨S, hS⟩ := hP.exists_le_sylow
  exact Glauberman.Dickson.psl2_pow_eq_one_of_mem_sylow (card_GF2 hf) S (hS hx)

end CDCompact.HartleyCover.Even
