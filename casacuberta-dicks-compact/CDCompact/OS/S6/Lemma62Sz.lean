/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma62L2

/-!
# [OS02, Lemma 6.2] for `Sz(q)`

As for `L₂(q)`, with `K₁ = σ⁻¹ G₀`, `K₂ = σ⁻¹ B`, `K₃ = σ⁻¹ N`. The intermediate subgroup
`R = Z(S₀)T₀` is not critical by [OS02, Lemma 3.1(a)] (`osLemma31aChain`), since by `G0_R_over`
every maximal member of `F` above `σ⁻¹R` contains `σ⁻¹B₀`, and `R ≠ B₀`.
-/

open Subgroup (card_conjugateBy conjugateBy mem_normalizer_of_conjugateBy_eq)
open Subgroup (isSolvable_of_le)
open CDCompact CDCompact.OS5 CDCompact.Smith

namespace CDCompact.RankOne

private lemma arith_c (Q m : ℕ) (hQ : 64 ≤ Q) (hm : 9 ≤ m) :
    2 * m + Q * m + Q * 2 < Q * 2 * m := by
  obtain ⟨b, rfl⟩ := Nat.exists_eq_add_of_le hQ
  obtain ⟨c, rfl⟩ := Nat.exists_eq_add_of_le hm
  nlinarith [Nat.zero_le (b * c), Nat.zero_le b, Nat.zero_le c]

variable {G : Type} [Group G] [Finite G]

private lemma R_card_ne (Q q : ℕ) (hQ : 8 ≤ Q) (hq : Q ^ 2 ≤ q) :
    Q * (Q - 1) ≠ Q - 1 ∧ Q * (Q - 1) ≠ 2 * (Q - 1) ∧ Q * (Q - 1) ≠ Q ^ 2 * (Q - 1) ∧
    Q * (Q - 1) ≠ Q ^ 2 * (Q ^ 2 + 1) * (Q - 1) ∧ Q * (Q - 1) ≠ q - 1 ∧
    Q * (Q - 1) ≠ 2 * (q - 1) ∧ Q * (Q - 1) ≠ q ^ 2 * (q - 1) := by
  obtain ⟨T, rfl⟩ : ∃ T, Q = T + 1 := ⟨Q - 1, by omega⟩
  have hq1 : 1 ≤ q := by nlinarith
  obtain ⟨q', rfl⟩ : ∃ q', q = q' + 1 := ⟨q - 1, by omega⟩
  simp only [Nat.add_sub_cancel]
  have hT : 0 < T := by omega
  have hq' : T ^ 2 + 2 * T ≤ q' := by nlinarith
  refine ⟨?_, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · intro h; nlinarith
  · intro h; nlinarith
  · intro h
    have h1 : T + 1 < (T + 1) ^ 2 := by nlinarith
    exact (Nat.mul_lt_mul_of_pos_right h1 hT).ne h
  · intro h
    have h1 : T + 1 < (T + 1) ^ 2 * ((T + 1) ^ 2 + 1) := by nlinarith [sq_nonneg (T + 1)]
    exact (Nat.mul_lt_mul_of_pos_right h1 hT).ne h
  · intro h; nlinarith
  · intro h; nlinarith
  · intro h
    have : q' ≤ (q' + 1) ^ 2 * q' := Nat.le_mul_of_pos_left _ (by positivity)
    nlinarith

lemma Ls_cases (σ : G ≃* G) (A B N : Subgroup G) {L : Subgroup G}
    (hL : L ∈ Ls (pb σ A) (pb σ B) (pb σ N)) :
    ∃ X, L = pb σ X ∧ (X = A ∨ X = B ∨ X = N ∨ X = B ⊓ N ∨ X = A ⊓ N ∨ X = A ⊓ B ∨
      X = A ⊓ B ⊓ N) := by
  rcases hL with (⟨ii, rfl⟩ | ⟨e, rfl⟩) | hL
  · fin_cases ii
    · exact ⟨A, rfl, Or.inl rfl⟩
    · exact ⟨B, rfl, Or.inr (Or.inl rfl)⟩
    · exact ⟨N, rfl, Or.inr (Or.inr (Or.inl rfl))⟩
  · fin_cases e
    · exact ⟨B ⊓ N, by simp [CosetComplex.edgeSubgroup, Kc, pb_inf],
        Or.inr (Or.inr (Or.inr (Or.inl rfl)))⟩
    · exact ⟨A ⊓ N, by simp [CosetComplex.edgeSubgroup, Kc, pb_inf],
        Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl))))⟩
    · exact ⟨A ⊓ B, by simp [CosetComplex.edgeSubgroup, Kc, pb_inf],
        Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inl rfl)))))⟩
  · rw [Set.mem_singleton_iff] at hL
    exact ⟨A ⊓ B ⊓ N, by simp [hL, CosetComplex.triangleSubgroup, Kc, pb_inf],
      Or.inr (Or.inr (Or.inr (Or.inr (Or.inr (Or.inr rfl)))))⟩

private lemma card_ne1 (K Q2 : ℕ) (hK : 0 < K) (h : 2 ≤ Q2) : K ≠ Q2 * K := by
  intro e; nlinarith

private lemma card_ne2 (K Q2 : ℕ) (hK : 0 < K) (h : 3 ≤ Q2) : 2 * K ≠ Q2 * K := by
  intro e; nlinarith


set_option maxHeartbeats 800000 in
theorem lemma62_Sz (n : ℕ) (D : SzSubgroupData G n)
    (F : Set (Subgroup G)) (hF : IsSeparatingFamily F)
    (hH : ∃ H ∈ F, ∃ j, 1 ≤ j ∧ (2 * j + 1) ∣ (2 * n + 1) ∧
      Nonempty (H ≃* TauCeti.suzukiGroup j)) :
    ¬ OSChain.InUPerm G F := by
  obtain ⟨H, hHF, j, hj1, hjd, hiso⟩ := hH
  haveI : Finite (Subgroup G) := Subgroup.instFinite
  obtain ⟨M, hHM, hM⟩ := (Set.toFinite F).exists_le_maximal hHF
  have hMtop : M ≠ ⊤ := fun h => hF.top_notMem (h ▸ hM.1)
  obtain ⟨g, i, hi1, hid, hin, hgM⟩ := D.overgroup j hj1 hjd H M hHM hMtop hiso
  let σ : G ≃* G := MulAut.conj g
  have hMA : M = pb σ (D.G0 i) := by
    have h0 : M.map σ.toMonoidHom = D.G0 i := hgM
    rw [← h0, pb_map]
  -- sizes
  have hqq : (2 ^ (2 * i + 1)) ^ 2 ≤ 2 ^ (2 * n + 1) := by
    obtain ⟨r, hr⟩ := hid
    have hr2 : 2 ≤ r := by
      rcases Nat.lt_or_ge r 2 with h | h
      · interval_cases r <;> omega
      · exact h
    rw [← pow_mul]
    exact Nat.pow_le_pow_right (by norm_num) (by rw [hr]; nlinarith)
  have hq8 : 8 ≤ 2 ^ (2 * i + 1) := by
    calc 8 = 2 ^ 3 := by norm_num
      _ ≤ 2 ^ (2 * i + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  generalize hQ : 2 ^ (2 * i + 1) = Q at hq8 hqq
  generalize hq : 2 ^ (2 * n + 1) = q at hqq
  have hAn : ¬ Group.IsSolvable (D.G0 i) := D.G0_nonsolvable i hi1 hid
  have cT0 := D.card_G0_T i hi1 hid
  have cB0 := D.card_G0_B i hi1 hid
  have cN0 := D.card_G0_N i hi1 hid
  have cA0 := D.card_G0 i hi1 hid
  have cR := D.card_R i hi1 hid
  have cT := D.card_T
  have cN := D.card_N
  have cB := D.card_B
  rw [hQ] at cT0 cB0 cN0 cA0 cR
  rw [hq] at cT cN cB
  have hK : D.G0 i ⊓ D.B ⊓ D.N = D.G0 i ⊓ D.T := by rw [inf_assoc, D.B_inf_N]
  have hKpos : 0 < Nat.card ↥(D.G0 i ⊓ D.T) := Nat.card_pos
  have eB : Nat.card ↥(D.G0 i ⊓ D.B) = Q ^ 2 * Nat.card ↥(D.G0 i ⊓ D.T) := by
    rw [cB0, cT0]
  have eN : Nat.card ↥(D.G0 i ⊓ D.N) = 2 * Nat.card ↥(D.G0 i ⊓ D.T) := by
    rw [cN0, cT0]
  obtain ⟨m, hm⟩ : Nat.card ↥(D.G0 i ⊓ D.T) ∣ Nat.card ↥D.T :=
    Subgroup.card_dvd_of_le inf_le_right
  have hNT : Nat.card ↥D.N = 2 * Nat.card ↥D.T := by rw [cN, cT]
  have E : m * 1 * (Q - 1) = 1 * (q - 1) := by
    rw [← cT, hm, cT0]; ring
  have hmb : Q + 1 ≤ m := mbound_eq 1 m Q q one_pos (by omega) (by nlinarith [hq8]) E
  have harith : 2 * m + Q ^ 2 * m + Q ^ 2 * 2 < Q ^ 2 * 2 * m ∨
      (Q ^ 2 = 5 ∧ (2 : ℕ) = 2 ∧ m = 3 ∧ 2 * m = 6) :=
    Or.inl (arith_c (Q ^ 2) m (by nlinarith [hq8]) (by omega))
  -- Data
  have hlt1 : D.G0 i ⊓ D.B ⊓ D.N < D.G0 i ⊓ D.B := by
    rw [hK]
    refine lt_of_le_of_ne (inf_le_inf_left _ D.T_le_B) fun h => ?_
    have := congrArg (fun K : Subgroup G => Nat.card ↥K) h
    rw [eB] at this
    exact card_ne1 _ _ hKpos (by nlinarith) this
  have hlt2 : D.G0 i ⊓ D.B < D.G0 i := by
    refine lt_of_le_of_ne inf_le_left fun h => hAn ?_
    haveI := D.B_solvable
    exact isSolvable_of_le (H := D.G0 i) (K := D.B) (hK := inferInstance) (by
      rw [← h]; exact inf_le_right)
  have hd : ∀ g, conjugateBy g (D.G0 i) = D.G0 i → conjugateBy g (D.G0 i ⊓ D.B) = D.G0 i ⊓ D.B →
      conjugateBy g (D.G0 i ⊓ D.B ⊓ D.N) = D.G0 i ⊓ D.B ⊓ D.N → g ∈ D.G0 i ⊓ D.B ⊓ D.N := by
    intro g h1 h2 h3
    rw [hK] at h3 ⊢
    have := D.G0_normalizers i hi1 hid
    have hg : g ∈ Subgroup.normalizer (D.G0 i : Set G) ⊓ Subgroup.normalizer ((D.G0 i ⊓ D.B : Subgroup G) : Set G) ⊓ Subgroup.normalizer ((D.G0 i ⊓ D.T : Subgroup G) : Set G) :=
      ⟨⟨mem_normalizer_of_conjugateBy_eq h1, mem_normalizer_of_conjugateBy_eq h2⟩, mem_normalizer_of_conjugateBy_eq h3⟩
    rwa [this] at hg
  have hcard : Nat.card ↥(D.G0 i ⊓ D.N) ≠ Nat.card ↥(D.G0 i ⊓ D.B) := by
    rw [eN, eB]; exact card_ne2 _ _ hKpos (by nlinarith)
  have hmid2 : ∀ H : Subgroup G, D.G0 i ⊓ D.B < H → H < D.G0 i → False := by
    intro H h1 h2
    rcases D.G0_B_coatom i hi1 hid H h1.le h2.le with h | h
    · exact h1.ne h.symm
    · exact h2.ne h
  have hBF : pb σ D.B ∈ F := solvable_mem hF (isSolvable_pb σ D.B_solvable)
  have hmax : OSChain.IsMaxIn F (pb σ (D.G0 i)) := by
    rw [← hMA]
    exact ⟨hM.1, fun K hK hle => le_antisymm (hM.2 hK hle) hle⟩
  have hmid : ∀ H : Subgroup G, D.G0 i ⊓ D.B ⊓ D.N < H → H < D.G0 i ⊓ D.B →
      ¬ ChainCritical F (pb σ H) ∧
        ∀ L ∈ Ls (pb σ (D.G0 i)) (pb σ D.B) (pb σ D.N), ∀ g, pb σ H ≠ conjugateBy g L := by
    intro H h1 h2
    rw [hK] at h1
    have hHR : H = szR D.S D.T (D.G0 i) := by
      rcases D.G0_T_between i hi1 hid H h1.le h2.le with h | h | h
      · exact absurd h h1.ne'
      · exact h
      · exact absurd h h2.ne
    subst hHR
    set R := szR D.S D.T (D.G0 i) with hRdef
    constructor
    · -- not critical
      have hRB : R ≤ D.B := h2.le.trans inf_le_right
      have hRF : pb σ R ∈ F := hF.le_mem _ hBF _ (pb_le_iff.2 hRB)
      intro hc
      apply hc
      refine fun m => osLemma31aChain G F
        (fun H H' H'' _ h'' hH hH' => hF.le_mem H'' h'' H' hH') (pb σ R) hRF ?_ m
      rintro ⟨𝓜, hmax𝓜, hsInf⟩
      have hall : pb σ (D.G0 i ⊓ D.B) ≤ sInf 𝓜 := by
        refine le_sInf fun M' hM' => ?_
        have hRM : pb σ R ≤ M' := hsInf ▸ sInf_le hM'
        have hRM' : R ≤ M'.map σ.toMonoidHom := by
          rw [← map_pb σ R]; exact Subgroup.map_mono hRM
        rcases D.G0_R_over i hi1 hid _ hRM' with h | h
        · have hMB : M' ≤ pb σ D.B := by
            rw [← pb_map σ M']; exact pb_le_iff.2 h
          have := (hmax𝓜 M' hM').2 hBF hMB
          exact (pb_le_iff.2 inf_le_right).trans this
        · rw [← pb_map σ M']; exact pb_le_iff.2 h
      rw [← hsInf] at hall
      exact h2.not_ge (pb_le_iff.1 hall)
    · intro L hL g hg
      -- orders
      have hcR : Nat.card ↥R = Q * (Q - 1) := cR
      have hLX : ∃ X : Subgroup G, L = pb σ X ∧ Nat.card ↥X ≠ Q * (Q - 1) := by
        obtain ⟨c1, c2, c3, c4, c5, c6, c7⟩ := R_card_ne Q q hq8 hqq
        obtain ⟨X, hLX, hX⟩ := Ls_cases σ _ _ _ hL
        refine ⟨X, hLX, ?_⟩
        rcases hX with rfl | rfl | rfl | rfl | rfl | rfl | rfl
        · rw [cA0]; exact c4.symm
        · rw [cB]; exact c7.symm
        · rw [cN]; exact c6.symm
        · rw [D.B_inf_N, cT]; exact c5.symm
        · rw [eN, cT0]; exact c2.symm
        · rw [eB, cT0]; exact c3.symm
        · rw [hK, cT0]; exact c1.symm
      obtain ⟨X, rfl, hX⟩ := hLX
      rw [cj_pb] at hg
      have := pb_inj hg
      apply hX
      rw [← card_conjugateBy (σ g) X, ← this]
      exact hcR
  have D54 := data54_pull hF σ (D.G0 i) D.B D.N hmax D.B_solvable D.N_solvable hAn hlt1 hlt2 hd
    hcard hmid hmid2
  have hcnt := countIneq_of_orders σ (D.G0 i) D.B D.N (Q ^ 2) 2 m (2 * m)
    (by rw [hK]; exact eB) (by rw [hK]; exact eN)
    (by rw [hK, D.B_inf_N, hm, mul_comm]) (by rw [hK, hNT, hm]; ring) harith
  exact fun hU => osProp54Perm D54 hcnt hU

end CDCompact.RankOne
