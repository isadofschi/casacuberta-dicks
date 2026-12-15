/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma62Count

/-!
# [OS02, Lemma 6.2] for `L₂(q)`

Apply Prop. 5.4 to `K₁ = σ⁻¹ G₀`, `K₂ = σ⁻¹ B`, `K₃ = σ⁻¹ N` (`pb σ`), where `K₁` is a maximal
member of `F` containing the given `L₂(q₀)`.
-/

open Subgroup (conjugateBy mem_normalizer_of_conjugateBy_eq)
open Subgroup (isSolvable_of_le)
open CDCompact CDCompact.OS5 CDCompact.Smith
open scoped MatrixGroups

namespace CDCompact.RankOne

lemma subDelta_pos (p k j : ℕ) (pgl : Bool) : 0 < subDelta p k j pgl := by
  unfold subDelta
  split_ifs
  · exact one_pos
  · exact Nat.gcd_pos_of_pos_left _ two_pos

lemma l2Delta_pos (q : ℕ) (pgl : Bool) : 0 < l2Delta q pgl := by
  unfold l2Delta
  split_ifs
  · exact one_pos
  · exact Nat.gcd_pos_of_pos_left _ two_pos

lemma delta_cases (p k i : ℕ) (hp : p.Prime) (hk : 1 ≤ k) (hi : 1 ≤ i) :
    (l2Delta (p ^ k) false = 1 ∧ subDelta p k i false = 1) ∨
    (l2Delta (p ^ k) false = 2 ∧ subDelta p k i false = 2) ∨
    (p ≠ 2 ∧ l2Delta (p ^ k) false = 2 ∧ subDelta p k i false = 1) := by
  have hpp : 0 < p := hp.pos
  by_cases h2 : p = 2
  · subst h2
    left
    have e1 : Nat.gcd 2 (2 ^ k - 1) = 1 := by
      have : ¬ 2 ∣ 2 ^ k - 1 := by
        have : 2 ∣ 2 ^ k := dvd_pow_self 2 (by omega)
        have : 0 < 2 ^ k := by positivity
        omega
      exact (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).2 this
    have e2 : Nat.gcd 2 (2 ^ i - 1) = 1 := by
      have : ¬ 2 ∣ 2 ^ i - 1 := by
        have : 2 ∣ 2 ^ i := dvd_pow_self 2 (by omega)
        have : 0 < 2 ^ i := by positivity
        omega
      exact (Nat.Prime.coprime_iff_not_dvd Nat.prime_two).2 this
    simp [l2Delta, subDelta, subIsPGL, e1, e2]
  · have hodd : Odd p := hp.odd_of_ne_two h2
    have e1 : Nat.gcd 2 (p ^ k - 1) = 2 := by
      have : 2 ∣ p ^ k - 1 := by
        obtain ⟨t, ht⟩ := hodd.pow (n := k)
        omega
      exact Nat.gcd_eq_left this
    have e2 : Nat.gcd 2 (p ^ i - 1) = 2 := by
      have : 2 ∣ p ^ i - 1 := by
        obtain ⟨t, ht⟩ := hodd.pow (n := i)
        omega
      exact Nat.gcd_eq_left this
    by_cases hev : (k / i) % 2 = 0
    · right; right
      simp [l2Delta, subDelta, subIsPGL, e1, h2, hev]
    · right; left
      simp [l2Delta, subDelta, subIsPGL, e1, e2, h2, hev]

variable {G : Type} [Group G] [Finite G]

private lemma arith_a (q0 m : ℕ) (h4 : 4 ≤ q0) (hm : q0 + 1 ≤ m) :
    2 * m + q0 * m + q0 * 2 < q0 * 2 * m := by
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le h4
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hm
  nlinarith [Nat.zero_le (b * b), Nat.zero_le (c * b), Nat.zero_le c]

private lemma arith_b (q0 m : ℕ) (h7 : 7 ≤ q0) (hm : q0 + 1 ≤ 2 * m) :
    2 * m + q0 * m + q0 * 2 < q0 * 2 * m := by
  obtain ⟨r, rfl⟩ := Nat.exists_eq_add_of_le h7
  nlinarith [Nat.mul_le_mul_left (r + 5) hm, Nat.zero_le (r * r)]

lemma mbound_eq (d m q0 q : ℕ) (hd : 0 < d) (hq0 : 2 ≤ q0) (hqq : q0 ^ 2 ≤ q)
    (E : m * d * (q0 - 1) = d * (q - 1)) : q0 + 1 ≤ m := by
  have h1 : d * (m * (q0 - 1)) = d * (q - 1) := by rw [← E]; ring
  have h2 := Nat.eq_of_mul_eq_mul_left hd h1
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le (show 1 ≤ q0 by omega)
  simp only [show 1 + a - 1 = a by omega] at h2
  by_contra hcon
  have hm : m ≤ 1 + a := by omega
  have hq : 1 ≤ q := by nlinarith
  have : q = m * a + 1 := by omega
  have := Nat.mul_le_mul_right a hm
  nlinarith

private lemma mbound_ne (m q0 q : ℕ) (hq0 : 2 ≤ q0) (hqq : q0 ^ 2 ≤ q)
    (E : m * 2 * (q0 - 1) = 1 * (q - 1)) : q0 + 1 ≤ 2 * m := by
  obtain ⟨a, rfl⟩ := Nat.exists_eq_add_of_le (show 1 ≤ q0 by omega)
  simp only [show 1 + a - 1 = a by omega] at E
  by_contra hcon
  have hm : 2 * m ≤ 1 + a := by omega
  have hq : 1 ≤ q := by nlinarith
  have : q = m * 2 * a + 1 := by omega
  have := Nat.mul_le_mul_right a hm
  nlinarith

lemma harith_L2 (p k i m : ℕ) (hp : p.Prime) (hk1 : 1 ≤ k) (hi1 : 1 ≤ i) (hq0 : 4 ≤ p ^ i)
    (hqq : (p ^ i) ^ 2 ≤ p ^ k)
    (E : m * l2Delta (p ^ k) false * (p ^ i - 1) = subDelta p k i false * (p ^ k - 1)) :
    2 * m + p ^ i * m + p ^ i * 2 < p ^ i * 2 * m ∨
      (p ^ i = 5 ∧ (2 : ℕ) = 2 ∧ m = 3 ∧ 2 * m = 6) := by
  have hoddi : p ≠ 2 → Odd (p ^ i) := fun h => (hp.odd_of_ne_two h).pow
  rcases delta_cases p k i hp hk1 hi1 with ⟨d1, d2⟩ | ⟨d1, d2⟩ | ⟨hp2, d1, d2⟩
  · rw [d1, d2] at E
    generalize p ^ i = q0 at *
    generalize p ^ k = q at *
    exact Or.inl (arith_a q0 m hq0 (mbound_eq 1 m q0 q one_pos (by omega) hqq (by simpa using E)))
  · rw [d1, d2] at E
    generalize p ^ i = q0 at *
    generalize p ^ k = q at *
    exact Or.inl (arith_a q0 m hq0 (mbound_eq 2 m q0 q two_pos (by omega) hqq E))
  · rw [d1, d2] at E
    have hodd := hoddi hp2
    generalize p ^ i = q0 at *
    generalize p ^ k = q at *
    have hb := mbound_ne m q0 q (by omega) hqq E
    obtain ⟨t, ht⟩ := hodd
    by_cases h5 : q0 = 5
    · subst h5
      by_cases hm3 : m = 3
      · exact Or.inr ⟨rfl, rfl, hm3, by omega⟩
      · left; omega
    · left
      exact arith_b q0 m (by omega) hb

/-- An index-two subgroup gives a family-extension step. -/
lemma mem_of_index_two {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) {M Y : Subgroup G}
    (hM : M ∈ F) (hMY : M ≤ Y) (hcard : Nat.card Y = 2 * Nat.card M) : Y ∈ F := by
  have hpos : 0 < Nat.card M := Nat.card_pos
  have hsub : Nat.card (M.subgroupOf Y) = Nat.card M :=
    Nat.card_congr (Subgroup.subgroupOfEquivOfLe hMY).toEquiv
  have hidx : (M.subgroupOf Y).index = 2 := by
    have h := Subgroup.card_mul_index (M.subgroupOf Y)
    rw [hsub, hcard] at h
    have : Nat.card M * (M.subgroupOf Y).index = Nat.card M * 2 := by rw [h]; ring
    exact Nat.eq_of_mul_eq_mul_left hpos this
  have hnorm : (M.subgroupOf Y).Normal := Subgroup.normal_of_index_eq_two hidx
  have hq : Nat.card (↥Y ⧸ M.subgroupOf Y) = 2 := hidx
  haveI : Fact (Nat.Prime 2) := ⟨Nat.prime_two⟩
  have hcyc : IsCyclic (↥Y ⧸ M.subgroupOf Y) := isCyclic_of_prime_card hq
  have hsolv : Group.IsSolvable (↥Y ⧸ M.subgroupOf Y) := by
    letI := hcyc.commGroup
    exact Group.isSolvable_of_comm (fun a b => mul_comm a b)
  exact hF.ext_mem M hM Y hMY hnorm hsolv


/-- **[OS02, Lemma 6.2], `L₂(q)` case.** -/
theorem lemma62_L2 (p k : ℕ) [Fact p.Prime] (D : L2Data G p k false)
    (F : Set (Subgroup G)) (hF : IsSeparatingFamily F)
    (hH : ∃ H ∈ F, ∃ j, 1 ≤ j ∧ j ∣ k ∧ 4 ≤ p ^ j ∧
      Nonempty (H ≃* PSL(2, GaloisField p j))) :
    ¬ OSChain.InUPerm G F := by
  obtain ⟨H, hHF, j, hj1, hjk, hj4, hiso⟩ := hH
  haveI : Finite (Subgroup G) := Subgroup.instFinite
  obtain ⟨M, hHM, hM⟩ := (Set.toFinite F).exists_le_maximal hHF
  have hMtop : M ≠ ⊤ := fun h => hF.top_notMem (h ▸ hM.1)
  obtain ⟨σ, i, hi1, hik, hilt, hi4, hle, hdich⟩ :=
    D.overgroup rfl j hj1 hjk hj4 H M hHM hMtop (Or.inl hiso)
  have hMY : M ≤ pb σ (D.G0 i) := by
    rw [← pb_map σ M]; exact pb_le_iff.2 hle
  have hMA : M = pb σ (D.G0 i) := by
    rcases hdich with h | h
    · rw [← h, pb_map]
    · exfalso
      have hY : pb σ (D.G0 i) ∈ F :=
        mem_of_index_two hF hM.1 hMY (by rw [card_pb]; exact h)
      have := hM.2 hY hMY
      have h1 : Nat.card (pb σ (D.G0 i)) ≤ Nat.card M := Subgroup.card_le_of_le this
      have h2 : 0 < Nat.card M := Nat.card_pos
      rw [card_pb] at h1
      omega
  -- notation
  have hk1 : 1 ≤ k := le_trans hi1 (Nat.le_of_dvd (by omega) hik)
  have hAn : ¬ Group.IsSolvable (D.G0 i) := D.G0_nonsolvable i hi1 hik hi4
  have hδ0 := subDelta_pos p k i false
  have hδ := l2Delta_pos (p ^ k) false
  have cT0 := D.card_G0_T i hi1 hik
  have cB0 := D.card_G0_B i hi1 hik
  have cN0 := D.card_G0_N i hi1 hik
  have hK : D.G0 i ⊓ D.B ⊓ D.N = D.G0 i ⊓ D.T := by rw [inf_assoc, D.B_inf_N]
  have hKpos : 0 < Nat.card ↥(D.G0 i ⊓ D.T) := Nat.card_pos
  have eB : Nat.card ↥(D.G0 i ⊓ D.B) = p ^ i * Nat.card ↥(D.G0 i ⊓ D.T) :=
    Nat.eq_of_mul_eq_mul_right hδ0 (by rw [cB0, mul_assoc, cT0])
  have eN : Nat.card ↥(D.G0 i ⊓ D.N) = 2 * Nat.card ↥(D.G0 i ⊓ D.T) :=
    Nat.eq_of_mul_eq_mul_right hδ0 (by rw [cN0, mul_assoc, cT0])
  obtain ⟨m, hm⟩ : Nat.card ↥(D.G0 i ⊓ D.T) ∣ Nat.card ↥D.T :=
    Subgroup.card_dvd_of_le inf_le_right
  have hNT : Nat.card ↥D.N = 2 * Nat.card ↥D.T :=
    Nat.eq_of_mul_eq_mul_right hδ (by rw [D.card_N, mul_assoc, D.card_T])
  have E : m * l2Delta (p ^ k) false * (p ^ i - 1) = subDelta p k i false * (p ^ k - 1) := by
    rw [← cT0, ← D.card_T, hm]; ring
  -- sizes
  have hq0 : 4 ≤ p ^ i := hi4
  have hqq : (p ^ i) ^ 2 ≤ p ^ k := by
    obtain ⟨r, hr⟩ := hik
    have hr2 : 2 ≤ r := by
      rcases Nat.lt_or_ge r 2 with h | h
      · interval_cases r
        · omega
        · omega
      · exact h
    rw [← pow_mul, mul_comm]
    exact Nat.pow_le_pow_right (Nat.pos_of_ne_zero (Fact.out : p.Prime).ne_zero)
      (by rw [hr]; nlinarith)
  have hmpos : 0 < m := by
    rcases Nat.eq_zero_or_pos m with h | h
    · rw [h] at hm; simp at hm
      have : 0 < Nat.card ↥D.T := Nat.card_pos
      omega
    · exact h
  have harith := harith_L2 p k i m (Fact.out : p.Prime) hk1 hi1 hi4 hqq E
  -- Data
  have hlt1 : D.G0 i ⊓ D.B ⊓ D.N < D.G0 i ⊓ D.B := by
    rw [hK]
    refine lt_of_le_of_ne (inf_le_inf_left _ D.T_le_B) fun h => ?_
    have := congrArg (fun K : Subgroup G => Nat.card ↥K) h
    rw [eB] at this
    nlinarith
  have hlt2 : D.G0 i ⊓ D.B < D.G0 i := by
    refine lt_of_le_of_ne inf_le_left fun h => hAn ?_
    haveI := D.B_solvable
    exact isSolvable_of_le (H := D.G0 i) (K := D.B) (hK := inferInstance) (by
      rw [← h]; exact inf_le_right)
  have hd : ∀ g, conjugateBy g (D.G0 i) = D.G0 i → conjugateBy g (D.G0 i ⊓ D.B) = D.G0 i ⊓ D.B →
      conjugateBy g (D.G0 i ⊓ D.B ⊓ D.N) = D.G0 i ⊓ D.B ⊓ D.N → g ∈ D.G0 i ⊓ D.B ⊓ D.N := by
    intro g h1 h2 h3
    rw [hK] at h3 ⊢
    have := D.G0_normalizers i hi1 hik (Or.inl hi4)
    have hg : g ∈ Subgroup.normalizer (D.G0 i : Set G) ⊓ Subgroup.normalizer ((D.G0 i ⊓ D.B : Subgroup G) : Set G) ⊓ Subgroup.normalizer ((D.G0 i ⊓ D.T : Subgroup G) : Set G) :=
      ⟨⟨mem_normalizer_of_conjugateBy_eq h1, mem_normalizer_of_conjugateBy_eq h2⟩, mem_normalizer_of_conjugateBy_eq h3⟩
    rwa [this] at hg
  have hcard : Nat.card ↥(D.G0 i ⊓ D.N) ≠ Nat.card ↥(D.G0 i ⊓ D.B) := by
    rw [eN, eB]; intro h; nlinarith
  have hmid : ∀ H : Subgroup G, D.G0 i ⊓ D.B ⊓ D.N < H → H < D.G0 i ⊓ D.B →
      ¬ ChainCritical F (pb σ H) ∧
        ∀ L ∈ Ls (pb σ (D.G0 i)) (pb σ D.B) (pb σ D.N), ∀ g, pb σ H ≠ conjugateBy g L := by
    intro H h1 h2
    exfalso
    rw [hK] at h1
    rcases D.G0_T_max i hi1 hik (Or.inl hi4) H h1.le h2.le with h | h
    · exact h1.ne h.symm
    · exact h2.ne h
  have hmid2 : ∀ H : Subgroup G, D.G0 i ⊓ D.B < H → H < D.G0 i → False := by
    intro H h1 h2
    rcases D.G0_B_coatom i hi1 hik (Or.inl hi4) H h1.le h2.le with h | h
    · exact h1.ne h.symm
    · exact h2.ne h
  have hmax : OSChain.IsMaxIn F (pb σ (D.G0 i)) := by
    rw [← hMA]
    exact ⟨hM.1, fun K hK hle => le_antisymm (hM.2 hK hle) hle⟩
  have D54 := data54_pull hF σ (D.G0 i) D.B D.N hmax D.B_solvable D.N_solvable hAn hlt1 hlt2 hd
    hcard hmid hmid2
  have hcnt := countIneq_of_orders σ (D.G0 i) D.B D.N (p ^ i) 2 m (2 * m)
    (by rw [hK]; exact eB) (by rw [hK]; exact eN)
    (by rw [hK, D.B_inf_N, hm, mul_comm]) (by rw [hK, hNT, hm]; ring) harith
  exact fun hU => osProp54Perm D54 hcnt hU

end CDCompact.RankOne
