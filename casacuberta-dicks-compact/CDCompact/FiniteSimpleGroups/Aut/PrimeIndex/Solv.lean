/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Aut.PrimeIndex.Frobenius
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even
import CDCompact.Shared.NumberTheory.ThreePowModEight
import CDCompact.Shared.GroupTheory.Subgroup.Involution

/-!
# `PSL₂(q)`: solvable subgroups meeting `S` and `T`, and the Frobenius property of `B`

The clauses `solv_unique` and `frobenius` of
`L2FieldAutData`, at the level of `PSL₂(q)`.

* `le_borel_of_solvable`: for `q = 2^k` or `q ≡ ±3 (8)`, a solvable `H ≤ PSL₂(q)` containing
  nontrivial `s ∈ S` and `t ∈ T` lies in `B` (Dickson: `B` by the unique fixed point of `s`; a
  conjugate of `N` is excluded by the fixed points of `s`, `s²` resp. `t`, `t²`; a conjugate of
  `Np` and the small groups `A₄, Σ₄, L₂(3), PGL₂(3)` by orders; for `q` even we use
  `PSL2Even.cover_even`);
* `le_splitTorus_of_frobenius`: `X ≤ B` with `X ∩ S = 1` containing a nontrivial `t ∈ T` lies in
  `T` (`[x, t] ∈ S ∩ X = 1`, so `x` permutes the fixed points `0, ∞` of `t`).
-/

open Subgroup (mem_conjugateBy)
open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open PSL2

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

theorem orderOf_unipotent {s : PSL(2, F)} (hs : s ∈ unipotent F) (hs1 : s ≠ 1) :
    orderOf s = ringChar F := by
  haveI : Fact (ringChar F).Prime := ⟨CharP.char_is_prime F (ringChar F)⟩
  obtain ⟨x, rfl⟩ := mem_unipotent_iff.mp hs
  apply orderOf_eq_prime _ hs1
  rw [← AddChar.map_nsmul_eq_pow, nsmul_eq_mul, CharP.cast_eq_zero, zero_mul,
    AddChar.map_zero_eq_one]

/-- `X ≤ B`, `X ∩ S = 1`, `1 ≠ t ∈ X ∩ T` ⟹ `X ≤ T`. -/
theorem le_splitTorus_of_frobenius {X : Subgroup PSL(2, F)} (hXB : X ≤ borel F)
    (hXS : X ⊓ unipotent F = ⊥) {t : PSL(2, F)} (htX : t ∈ X) (htT : t ∈ splitTorus F)
    (ht1 : t ≠ 1) : X ≤ splitTorus F := by
  intro x hx
  have hc : x * t * x⁻¹ * t⁻¹ ∈ X ⊓ unipotent F :=
    ⟨X.mul_mem (X.mul_mem (X.mul_mem hx htX) (X.inv_mem hx)) (X.inv_mem htX),
      commutator_mem_unipotent (hXB hx) (splitTorus_le_borel htT)⟩
  rw [hXS, Subgroup.mem_bot, mul_inv_eq_one, mul_inv_eq_iff_eq_mul] at hc
  have hfix : t • (x • ((0 : F) : OnePoint F)) = x • ((0 : F) : OnePoint F) := by
    rw [← mul_smul, ← hc, mul_smul, htT.2]
  rcases eq_zero_or_infty_of_mem_splitTorus htT ht1 hfix with h | h
  · exact ⟨hXB hx, h⟩
  · exfalso
    have hi : x • (∞ : OnePoint F) = ∞ := hXB hx
    rw [← hi, smul_left_cancel_iff] at h
    exact coe_ne_infty 0 h

/-! ### The case analysis -/

theorem fos_of_mem_conj (hq : 4 ≤ Fintype.card F) {g y : PSL(2, F)}
    (hy : y ∈ (monomial F).map (MulAut.conj g).toMonoidHom) :
    (y • (g • ((0 : F) : OnePoint F)) = g • ((0 : F) : OnePoint F) ∧
        y • (g • (∞ : OnePoint F)) = g • (∞ : OnePoint F)) ∨
      (y • (g • ((0 : F) : OnePoint F)) = g • (∞ : OnePoint F) ∧
        y • (g • (∞ : OnePoint F)) = g • ((0 : F) : OnePoint F)) := by
  have h := (mem_monomial_iff hq).mp (mem_conjugateBy.mp hy)
  simp only [FixesOrSwaps, mul_smul, inv_smul_eq_iff] at h
  exact h

theorem card_splitTorus_odd_of_two (h2 : ringChar F = 2) : Odd (Nat.card (splitTorus F)) := by
  have he := FiniteField.even_card_iff_char_two.mp h2
  have hq := Fintype.one_lt_card (α := F)
  have h := card_splitTorus (F := F)
  have hg : Nat.gcd 2 (Fintype.card F - 1) = 1 := by
    rw [gcd_two_eq, if_neg]; omega
  rw [hg, mul_one] at h
  rw [h, Nat.odd_iff]; omega

/-- A conjugate of `N` cannot contain both `s` and `t`. -/
theorem not_le_conj_monomial (hq : 4 ≤ Fintype.card F) {H : Subgroup PSL(2, F)}
    {s t : PSL(2, F)} (hsH : s ∈ H) (hsS : s ∈ unipotent F) (hs1 : s ≠ 1) (htH : t ∈ H)
    (htT : t ∈ splitTorus F) (ht1 : t ≠ 1) {g : PSL(2, F)}
    (hg : H ≤ (monomial F).map (MulAut.conj g).toMonoidHom) : False := by
  have hfs := fos_of_mem_conj hq (hg hsH)
  have hft := fos_of_mem_conj hq (hg htH)
  set u := g • ((0 : F) : OnePoint F)
  set v := g • (∞ : OnePoint F)
  have huv : u ≠ v := smul_zero_ne_smul_infty g
  have hsI : s • (∞ : OnePoint F) = ∞ := unipotent_le_borel hsS
  have hos := orderOf_unipotent hsS hs1
  rcases hfs with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · exact not_fix_two_of_dvd_orderOf (hos ▸ dvd_rfl) huv h1 h2
  · have hu : u ≠ ∞ := by
      intro hu; rw [hu, hsI] at h1; exact huv (hu.trans h1)
    have hv : v ≠ ∞ := by
      intro hv; rw [hv, hsI] at h2; exact huv (h2.symm.trans hv.symm)
    have hss1 : (s * s) • u = u := by rw [mul_smul, h1, h2]
    have hss2 : (s * s) • v = v := by rw [mul_smul, h2, h1]
    by_cases hc2 : ringChar F = 2
    · -- use `t`
      have hodd := card_splitTorus_odd_of_two hc2
      have key : ∀ t' ∈ splitTorus F, t' ≠ 1 → t' • u = u → t' • v = v → False := by
        intro t' ht' ht'1 hu' hv'
        rcases eq_zero_or_infty_of_mem_splitTorus ht' ht'1 hu' with hu0 | hu0
        · rcases eq_zero_or_infty_of_mem_splitTorus ht' ht'1 hv' with hv0 | hv0
          · exact huv (hu0.trans hv0.symm)
          · exact hv hv0
        · exact hu hu0
      rcases hft with ⟨k1, k2⟩ | ⟨k1, k2⟩
      · exact key t htT ht1 k1 k2
      · refine key (t * t) ((splitTorus F).mul_mem htT htT) ?_ (by rw [mul_smul, k1, k2])
          (by rw [mul_smul, k2, k1])
        intro htt
        exact ht1 (Subgroup.eq_one_of_mem_of_mul_self_eq_one_of_odd_card hodd htT htt)
    · have hss : s * s ∈ unipotent F := (unipotent F).mul_mem hsS hsS
      have hss1' : s * s ≠ 1 := by
        intro h
        have h' := orderOf_dvd_of_pow_eq_one (x := s) (n := 2) (by rw [sq]; exact h)
        rw [hos] at h'
        have hp := (CharP.char_is_prime F (ringChar F)).two_le
        exact hc2 (le_antisymm (Nat.le_of_dvd two_pos h') hp)
      exact not_fix_two_of_dvd_orderOf (orderOf_unipotent hss hss1' ▸ dvd_rfl) huv hss1 hss2

theorem orderOf_dvd_of_mem_conj {K : Subgroup PSL(2, F)} {g y : PSL(2, F)}
    (hy : y ∈ K.map (MulAut.conj g).toMonoidHom) : orderOf y ∣ Nat.card K := by
  have h := Subgroup.orderOf_dvd_natCard _ hy
  rwa [Subgroup.card_map_of_injective (MulEquiv.injective _)] at h

/-- A conjugate of `Np` cannot contain both `s` and `t`. -/
theorem not_le_conj_nonsplit {H : Subgroup PSL(2, F)}
    {s t : PSL(2, F)} (hsH : s ∈ H) (hsS : s ∈ unipotent F) (hs1 : s ≠ 1) (htH : t ∈ H)
    (htT : t ∈ splitTorus F) (ht1 : t ≠ 1) {g : PSL(2, F)}
    (hg : H ≤ (nonsplitNormalizer F).map (MulAut.conj g).toMonoidHom) : False := by
  have hNp := card_nonsplitNormalizer' (F := F)
  have hq := Fintype.one_lt_card (α := F)
  have hpq := ringChar_dvd_card (F := F)
  have hpp := (CharP.char_is_prime F (ringChar F))
  by_cases hc2 : ringChar F = 2
  · have he := FiniteField.even_card_iff_char_two.mp hc2
    have hg1 : Nat.gcd 2 (Fintype.card F - 1) = 1 := by
      rw [gcd_two_eq, if_neg]; omega
    rw [hg1, mul_one] at hNp
    have h1 := orderOf_dvd_of_mem_conj (hg htH)
    rw [hNp] at h1
    have h2 : orderOf t ∣ Fintype.card F - 1 := by
      have := Subgroup.orderOf_dvd_natCard _ htT
      have h := card_splitTorus (F := F)
      rw [hg1, mul_one] at h
      rwa [h] at this
    have hcop : Nat.Coprime (Fintype.card F - 1) (2 * (Fintype.card F + 1)) := by
      have hm := he
      have hodd : Nat.Coprime (Fintype.card F - 1) 2 := by
        rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_two, Nat.two_dvd_ne_zero]
        omega
      apply Nat.Coprime.mul_right hodd
      have : Fintype.card F + 1 = 2 + (Fintype.card F - 1) := by omega
      rw [this, Nat.coprime_add_self_right]
      exact hodd
    exact ht1 (orderOf_eq_one_iff.mp ((Nat.Coprime.coprime_dvd_left h2 hcop).eq_one_of_dvd h1))
  · have hg2 : Nat.gcd 2 (Fintype.card F - 1) = 2 := by
      rw [gcd_two_eq, if_pos]
      have := FiniteField.odd_card_of_char_ne_two hc2
      omega
    rw [hg2] at hNp
    have h1 := orderOf_dvd_of_mem_conj (hg hsH)
    rw [orderOf_unipotent hsS hs1] at h1
    have h1' : ringChar F ∣ Fintype.card F + 1 := by
      have : Nat.card (nonsplitNormalizer F) = Fintype.card F + 1 := by omega
      rwa [this] at h1
    have := Nat.dvd_sub h1' hpq
    rw [Nat.add_sub_cancel_left] at this
    exact hpp.one_lt.ne' (Nat.dvd_one.mp this)

/-- `H ≤ g B g⁻¹` and `1 ≠ s ∈ H ∩ S` ⟹ `H ≤ B`. -/
theorem le_borel_of_le_conj {H : Subgroup PSL(2, F)} {s : PSL(2, F)} (hsH : s ∈ H)
    (hsS : s ∈ unipotent F) (hs1 : s ≠ 1) {g : PSL(2, F)}
    (hg : H ≤ (borel F).map (MulAut.conj g).toMonoidHom) : H ≤ borel F := by
  rwa [conj_borel_eq_of_mem_unipotent hsS hs1 (hg hsH)] at hg

/-- Small groups (`|H| ∣ 24`) cannot contain `s` and `t` when `p` is odd and `q ≡ ±3 (8)`. -/
theorem not_small {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k) (hk : k ≠ 0)
    (hq : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) {H : Subgroup PSL(2, F)} (hH : Nat.card H ∣ 24)
    {s t : PSL(2, F)} (hsH : s ∈ H) (hsS : s ∈ unipotent F) (hs1 : s ≠ 1) (htH : t ∈ H)
    (htT : t ∈ splitTorus F) (ht1 : t ≠ 1) : False := by
  have hpF : ringChar F = p := ringChar_eq_of_card hF hk
  have h1 : p ∣ 24 := by
    have := Subgroup.orderOf_dvd_natCard _ hsH
    rw [orderOf_unipotent hsS hs1, hpF] at this
    exact this.trans hH
  have hp3 : p = 2 ∨ p = 3 := by
    have h24 : (24 : ℕ) = 2 ^ 3 * 3 := by norm_num
    rw [h24] at h1
    rcases (Nat.Prime.dvd_mul hp.out).mp h1 with h | h
    · exact Or.inl (Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_two |>.mp
        (hp.out.dvd_of_dvd_pow h))
    · exact Or.inr ((Nat.prime_dvd_prime_iff_eq hp.out Nat.prime_three).mp h)
  rcases hp3 with rfl | rfl
  · have : 2 ^ k % 2 = 0 := Nat.mod_eq_zero_of_dvd (dvd_pow_self 2 hk)
    omega
  · have h3 := (Nat.even_or_odd k).imp Nat.three_pow_mod_eight_of_even
      Nat.three_pow_mod_eight_of_odd
    have hq3 : 3 ^ k % 8 = 3 := by omega
    have hT := card_splitTorus (F := F)
    rw [hF] at hT
    have hg : Nat.gcd 2 (3 ^ k - 1) = 2 := by
      rw [gcd_two_eq, if_pos]; omega
    rw [hg] at hT
    have h3d : 3 ∣ 3 ^ k := dvd_pow_self 3 hk
    have hcop : Nat.Coprime (Nat.card (splitTorus F)) 24 := by
      have h24 : (24 : ℕ) = 2 ^ 3 * 3 := by norm_num
      rw [h24]
      apply Nat.Coprime.mul_right
      · apply Nat.Coprime.pow_right
        rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_two, Nat.two_dvd_ne_zero]
        omega
      · rw [Nat.coprime_comm, Nat.Prime.coprime_iff_not_dvd Nat.prime_three]
        intro h
        obtain ⟨m, hm⟩ := h3d
        have hpos : 1 ≤ 3 ^ k := Nat.one_le_pow _ _ (by norm_num)
        obtain ⟨c, hc⟩ := h
        omega
    have ht2 := Subgroup.orderOf_dvd_natCard _ htT
    have ht3 := (Subgroup.orderOf_dvd_natCard _ htH).trans hH
    exact ht1 (orderOf_eq_one_iff.mp ((Nat.Coprime.coprime_dvd_left ht2 hcop).eq_one_of_dvd ht3))

/-- **Solvable subgroups meeting `S` and `T`** (`q = 2^k` or `q ≡ ±3 (8)`): they lie in `B`. -/
theorem le_borel_of_solvable {p k : ℕ} [hp : Fact p.Prime] (hF : Fintype.card F = p ^ k)
    (h4 : 4 ≤ p ^ k) (hq : p = 2 ∨ p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) {H : Subgroup PSL(2, F)}
    (hH : Group.IsSolvable H) {s t : PSL(2, F)} (hsH : s ∈ H) (hsS : s ∈ unipotent F)
    (hs1 : s ≠ 1) (htH : t ∈ H) (htT : t ∈ splitTorus F) (ht1 : t ≠ 1) : H ≤ borel F := by
  have hk : k ≠ 0 := by rintro rfl; simp at h4
  have hq4 : 4 ≤ Fintype.card F := hF ▸ h4
  rcases hq with rfl | hq
  · rcases PSL2Even.cover_even hF hq4 H with ⟨i, g, hg⟩ | hns
    · fin_cases i
      · exact le_borel_of_le_conj hsH hsS hs1 hg
      · exact (not_le_conj_monomial hq4 hsH hsS hs1 htH htT ht1 hg).elim
      · exact (not_le_conj_nonsplit hsH hsS hs1 htH htT ht1 hg).elim
    · exact (hns hH).elim
  have hsmall : Nat.card H ∣ 24 → H ≤ borel F := fun h =>
    (not_small hF hk hq h hsH hsS hs1 htH htT ht1).elim
  have h24 : Nat.card (Equiv.Perm (Fin 4)) = 24 := by
    rw [Nat.card_perm, Nat.card_eq_fintype_card, Fintype.card_fin]; rfl
  rcases dickson_conj hF h4 H with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | he | he | he |
      ⟨j, hj1, -, he | he⟩
  · exact le_borel_of_le_conj hsH hsS hs1 hg
  · exact (not_le_conj_monomial hq4 hsH hsS hs1 htH htT ht1 hg).elim
  · exact (not_le_conj_nonsplit hsH hsS hs1 htH htT ht1 hg).elim
  · obtain ⟨e⟩ := he
    apply hsmall
    rw [Nat.card_congr e.toEquiv]
    have := Subgroup.card_subgroup_dvd_card (alternatingGroup (Fin 4))
    rwa [h24] at this
  · obtain ⟨e⟩ := he
    apply hsmall
    rw [Nat.card_congr e.toEquiv, h24]
  · obtain ⟨e⟩ := he
    exact (Group.not_isSolvable_of_mulEquiv e PSL2Even.not_isSolvable_A5 hH).elim
  · obtain ⟨e⟩ := he
    let _ := Fintype.ofFinite (GaloisField p j)
    by_cases hj4 : 4 ≤ p ^ j
    · exact (Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PSL _
        (by rw [GaloisField.fintype_card p j (by omega)]; exact hj4)) hH).elim
    · have hp2 := hp.out.two_le
      have hj : j = 1 := by
        by_contra hj
        have : p ^ 2 ≤ p ^ j := Nat.pow_le_pow_right (by omega) (by omega)
        nlinarith
      subst hj
      have hp3 : p = 2 ∨ p = 3 := by simp at hj4; omega
      apply hsmall
      have h := card_PSL_galois p 1 one_ne_zero
      rw [Nat.card_congr e.toEquiv]
      rcases hp3 with rfl | rfl
      · norm_num at h; rw [h]; norm_num
      · norm_num at h
        have : Nat.card PSL(2, GaloisField 3 1) = 12 := by omega
        rw [this]; norm_num
  · obtain ⟨e⟩ := he
    let _ := Fintype.ofFinite (GaloisField p j)
    by_cases hj4 : 4 ≤ p ^ j
    · exact (Group.not_isSolvable_of_mulEquiv e (not_isSolvable_PGL _
        (by rw [GaloisField.fintype_card p j (by omega)]; exact hj4)) hH).elim
    · have hp2 := hp.out.two_le
      have hj : j = 1 := by
        by_contra hj
        have : p ^ 2 ≤ p ^ j := Nat.pow_le_pow_right (by omega) (by omega)
        nlinarith
      subst hj
      have hp3 : p = 2 ∨ p = 3 := by simp at hj4; omega
      apply hsmall
      rw [Nat.card_congr e.toEquiv, card_PGL_of_card _ (GaloisField.fintype_card p 1 one_ne_zero)]
      rcases hp3 with rfl | rfl <;> norm_num

end CDCompact.AutPrimeIndex

end
