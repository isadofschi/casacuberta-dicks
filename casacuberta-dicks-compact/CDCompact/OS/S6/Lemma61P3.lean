/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.L2Class
import CDCompact.FiniteSimpleGroups.Data.RankOneData
import CDCompact.OS.S1.Defs
import CDCompact.OS.Defs
import CDCompact.OS.Chain.Defs
import CDCompact.OS.S5.Prop54
import CDCompact.OS.S5.Cor57
import CDCompact.OS.S6.L2Families

/-!
# [OS02, Lemma 6.1], Case 1 (`p = 3`)

`G = L₂(3^k)` with `k` even, or `G = PGL₂(3^k)`. Apply [OS02, Prop. 5.4] (`osProp54Perm`) to
`K₁ = G₀(1) = PGL₂(3) ≅ Σ₄`, `K₂ = B` (upper triangular), `K₃ = N` (monomial):
`K₁₂ ≅ D₆`, `K₁₃ ≅ C₂²`, `K₂₃ = T`, `K = K₁ ∩ T ≅ C₂`. The counting inequality reduces to
`|G| > 4q(q-1)`.
-/

open Subgroup (card_conjugateBy conjugateBy mem_normalizer_of_conjugateBy_eq)
open scoped MatrixGroups
open TauCeti CDCompact.OS5

namespace CDCompact.RankOne

/-- The counting inequality of [OS02, Lemma 5.2] for Case 1, in terms of the indices. -/
private lemma count_arith_p3 (c q δ iK iK1 iB iN iT i13 i12 : ℕ) (hq : 9 ≤ q) (hδ2 : δ ≤ 2)
    (hc : c * δ = q * (q ^ 2 - 1)) (h1 : 2 * iK = c) (h2 : 24 * iK1 = c) (h3 : iB = q + 1)
    (h4 : 2 * iN = q * (q + 1)) (h5 : iT = q * (q + 1)) (h6 : 4 * i13 = c) (h7 : 6 * i12 = c) :
    iK + (iK1 + iB + iN) > iT + i13 + i12 + 1 := by
  have hle : q * (q ^ 2 - 1) ≤ 2 * c := by
    rw [← hc, mul_comm 2]; exact Nat.mul_le_mul_left c hδ2
  have hq2 : 1 ≤ q ^ 2 := Nat.one_le_pow _ _ (by omega)
  have hbig : 4 * (q * q) < c + 4 * q := by
    zify [hq2] at hle ⊢
    have hq' : (9 : ℤ) ≤ q := by exact_mod_cast hq
    nlinarith [mul_nonneg (by linarith : (0 : ℤ) ≤ q - 1) (by linarith : (0 : ℤ) ≤ q - 7)]
  have e1 : q * (q + 1) = q * q + q := by ring
  rw [e1] at h4 h5
  generalize q * q = Q at *
  omega

variable {G : Type} [Group G] [Finite G] {k : ℕ} [Fact (Nat.Prime 3)] {pgl : Bool}

/-- **[OS02, Lemma 6.1], Case 1** (`p = 3`). -/
theorem lemma61_p3 (D : L2Data G 3 k pgl) (hsub : subIsPGL 3 k 1 pgl = true)
    {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hyp : ∀ H ∈ F, ¬ Group.IsSolvable H → ∀ j, 1 ≤ j → j < k →
      IsEmpty (H ≃* PSL(2, GaloisField 3 j)) ∧ IsEmpty (H ≃* PGL2 (GaloisField 3 j))) :
    ¬ OSChain.InUPerm G F := by
  set K1 := D.G0 1 with hK1def
  have h1k : (1 : ℕ) ∣ k := one_dvd k
  have hOK : SubOK 3 k 1 pgl := Or.inr ⟨rfl, hsub⟩
  have hδ : subDelta 3 k 1 pgl = 1 := by simp [subDelta, hsub]
  have cK1 : Nat.card K1 = 24 := by
    have := D.card_G0 1 le_rfl h1k
    rw [hδ, mul_one] at this
    rw [this]; norm_num
  have cK12 : Nat.card ↥(K1 ⊓ D.B) = 6 := by
    have := D.card_G0_B 1 le_rfl h1k
    rw [hδ, mul_one] at this
    rw [this]; norm_num
  have cK : Nat.card ↥(K1 ⊓ D.T) = 2 := by
    have := D.card_G0_T 1 le_rfl h1k
    rw [hδ, mul_one] at this
    rw [this]; norm_num
  have cK13 : Nat.card ↥(K1 ⊓ D.N) = 4 := by
    have := D.card_G0_N 1 le_rfl h1k
    rw [hδ, mul_one] at this
    rw [this]; norm_num
  have hKT : K1 ⊓ D.B ⊓ D.N = K1 ⊓ D.T := by rw [inf_assoc, D.B_inf_N]
  have hk2 : 2 ≤ k := by
    by_contra h
    have h4 := D.four_le
    have : 3 ^ k ≤ 3 ^ 1 := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  have hq9 : 9 ≤ 3 ^ k := by
    calc 9 = 3 ^ 2 := by norm_num
      _ ≤ 3 ^ k := Nat.pow_le_pow_right (by norm_num) hk2
  have h3k : 3 ∣ 3 ^ k := dvd_pow_self 3 (by omega)
  have h9k : 9 ∣ 3 ^ k := (pow_dvd_pow 3 hk2 : 3 ^ 2 ∣ 3 ^ k)
  have hδ2 : l2Delta (3 ^ k) pgl ≤ 2 := by
    unfold l2Delta; split
    · norm_num
    · exact Nat.le_of_dvd (by norm_num) (Nat.gcd_dvd_left _ _)
  have hδpos := l2Delta_pos (3 ^ k) pgl
  -- `K₁` is maximal in `F`
  have hK1F : K1 ∈ F := mem_of_solvable hF K1
    (isSolvable_of_card_eq_prime_pow_mul_prime_pow (p := 2) (q := 3) (a := 3) (b := 1)
      Nat.prime_two Nat.prime_three (by rw [cK1]; norm_num))
  have hmax : OSChain.IsMaxIn F K1 := by
    refine ⟨hK1F, fun K hK hle => ?_⟩
    by_contra hne
    have hlt : K1 < K := lt_of_le_of_ne hle (Ne.symm hne)
    have hns := D.G0_one_overgroups rfl hsub K hlt
    obtain ⟨e⟩ := L2Data.nonsolvable_member D (by norm_num) hF hyp hK hns
    have hc : Nat.card K = 60 := by
      rw [Nat.card_congr e.toEquiv, Nat.card_eq_fintype_card, card_alternatingGroup]; rfl
    have := Subgroup.card_dvd_of_le hle
    rw [cK1, hc] at this
    norm_num at this
  have hBF : D.B ∈ F := mem_of_solvable hF _ (L2Data.B_solvable D)
  have hNF : D.N ∈ F := mem_of_solvable hF _ (L2Data.N_solvable D)
  have hnc₂ : ∀ g : G, conjugateBy g D.B ≠ K1 := by
    intro g h
    have hc := card_conjugateBy g D.B
    rw [h, cK1, L2Data.card_B_eq D, D.card_S] at hc
    have : 9 ∣ 24 := hc ▸ dvd_mul_of_dvd_left h9k _
    norm_num at this
  have hnc₃ : ∀ g : G, conjugateBy g D.N ≠ K1 := by
    intro g h
    have hc := card_conjugateBy g D.N
    rw [h, cK1] at hc
    have hN := D.card_N
    rw [← hc] at hN
    generalize 3 ^ k = X at *
    generalize l2Delta X pgl = d at *
    omega
  have hTB : K1 ⊓ D.T ≤ K1 ⊓ D.B := inf_le_inf_left _ D.T_le_B
  have D54 : Data54 F K1 D.B D.N := by
    refine ⟨hF, hmax, hBF, hNF, hnc₂, hnc₃, ?_, ?_, ?_, ?_, ?_⟩
    · rw [hKT]
      refine lt_of_le_of_ne hTB fun h => ?_
      have := congrArg (fun H : Subgroup G => Nat.card H) h
      simp only [cK, cK12] at this
      norm_num at this
    · refine lt_of_le_of_ne inf_le_left fun h => ?_
      have := congrArg (fun H : Subgroup G => Nat.card H) h
      simp only [cK1, cK12] at this
      norm_num at this
    · intro H _
      rw [hKT]
      refine ⟨fun ⟨h1, h2⟩ => ?_, fun ⟨h1, h2⟩ => ?_⟩
      · rcases D.G0_T_max 1 le_rfl h1k hOK H h1.le h2.le with h | h
        · exact h1.ne h.symm
        · exact h2.ne h
      · rcases D.G0_B_coatom 1 le_rfl h1k hOK H h1.le h2.le with h | h
        · exact h1.ne h.symm
        · exact h2.ne h
    · intro g h1 h2 h3
      rw [hKT] at h3 ⊢
      rw [← D.G0_normalizers 1 le_rfl h1k hOK]
      exact ⟨⟨mem_normalizer_of_conjugateBy_eq h1, mem_normalizer_of_conjugateBy_eq h2⟩,
        mem_normalizer_of_conjugateBy_eq h3⟩
    · rintro ⟨g, -, h, -⟩
      have := card_conjugateBy g (K1 ⊓ D.N)
      rw [h, cK12, cK13] at this
      norm_num at this
  apply osProp54Perm D54
  -- the counting inequality
  have hNB : ¬ D.N ≤ D.B := by
    intro h
    have : D.N = D.T := by rw [← D.B_inf_N, inf_eq_right.mpr h]
    have hc := L2Data.card_N_eq D
    rw [this] at hc
    have : 0 < Nat.card D.T := Nat.card_pos
    omega
  have hKG : K1 ⊔ D.B ⊔ D.N = ⊤ := by
    have h1 : D.B ⊔ D.N = ⊤ :=
      D.B_coatom.2 _ (lt_of_le_of_ne le_sup_left fun h => hNB (h ▸ le_sup_right))
    rw [sup_assoc, h1, sup_top_eq]
  show Nat.card (G ⧸ (K1 ⊓ D.B ⊓ D.N)) + (Nat.card (G ⧸ K1) + Nat.card (G ⧸ D.B) +
    Nat.card (G ⧸ D.N)) > Nat.card (G ⧸ (D.B ⊓ D.N)) + Nat.card (G ⧸ (K1 ⊓ D.N)) +
    Nat.card (G ⧸ (K1 ⊓ D.B)) + Nat.card (G ⧸ (K1 ⊔ D.B ⊔ D.N))
  rw [hKG, hKT, D.B_inf_N]
  have i0 : Nat.card (G ⧸ (⊤ : Subgroup G)) = 1 := Subgroup.index_top
  have iK := (K1 ⊓ D.T).card_mul_index
  have iK1 := K1.card_mul_index
  have iB := D.B.card_mul_index
  have iN := D.N.card_mul_index
  have iT := D.T.card_mul_index
  have i13 := (K1 ⊓ D.N).card_mul_index
  have i12 := (K1 ⊓ D.B).card_mul_index
  simp only [Subgroup.index] at iK iK1 iB iN iT i13 i12
  rw [cK] at iK; rw [cK1] at iK1; rw [cK13] at i13; rw [cK12] at i12
  rw [i0]
  have hG := D.card_G
  rw [pow_mul', show (3 ^ k) ^ 2 = 3 ^ k * 3 ^ k by ring] at hG
  have hB := D.card_B
  have hN := D.card_N
  have hT := D.card_T
  set q := 3 ^ k
  set c := Nat.card G
  set δ := l2Delta q pgl
  have hq1 : 0 < q - 1 := by omega
  have hqq : 0 < q * (q - 1) := Nat.mul_pos (by omega) hq1
  -- `|G : B| = q + 1`, `2|G : N| = q(q+1)`, `|G : T| = q(q+1)`
  have hcδ : c * δ = q * (q - 1) * (q + 1) := by
    rw [hG]
    have h1 : 1 ≤ q := by omega
    have h11 : 1 ≤ q * q := by nlinarith
    zify [h1, h11]; ring
  have eB : Nat.card (G ⧸ D.B) = q + 1 := by
    refine Nat.eq_of_mul_eq_mul_left hqq ?_
    calc q * (q - 1) * Nat.card (G ⧸ D.B) = Nat.card D.B * δ * Nat.card (G ⧸ D.B) := by rw [hB]
      _ = (Nat.card D.B * Nat.card (G ⧸ D.B)) * δ := by ring
      _ = c * δ := by rw [iB]
      _ = q * (q - 1) * (q + 1) := hcδ
  have eN : 2 * Nat.card (G ⧸ D.N) = q * (q + 1) := by
    refine Nat.eq_of_mul_eq_mul_left hq1 ?_
    calc (q - 1) * (2 * Nat.card (G ⧸ D.N)) = Nat.card D.N * δ * Nat.card (G ⧸ D.N) := by
          rw [hN]; ring
      _ = (Nat.card D.N * Nat.card (G ⧸ D.N)) * δ := by ring
      _ = c * δ := by rw [iN]
      _ = (q - 1) * (q * (q + 1)) := by rw [hcδ]; ring
  have eT : Nat.card (G ⧸ D.T) = q * (q + 1) := by
    refine Nat.eq_of_mul_eq_mul_left hq1 ?_
    calc (q - 1) * Nat.card (G ⧸ D.T) = Nat.card D.T * δ * Nat.card (G ⧸ D.T) := by rw [hT]
      _ = (Nat.card D.T * Nat.card (G ⧸ D.T)) * δ := by ring
      _ = c * δ := by rw [iT]
      _ = (q - 1) * (q * (q + 1)) := by rw [hcδ]; ring
  have hcq : c * δ = q * (q ^ 2 - 1) := by
    rw [hG, sq]
  exact count_arith_p3 c q δ _ _ _ _ _ _ _ hq9 hδ2 hcq (by rw [← iK]) (by rw [← iK1]) eB eN eT
    (by rw [← i13]) (by rw [← i12])

end CDCompact.RankOne
