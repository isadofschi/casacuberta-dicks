/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Representations.SuitableRep
import CDCompact.CD.Lie.CentralizerU
import CDCompact.FiniteSimpleGroups.Data.GroupFacts
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.Shared.GroupTheory.Subgroup.Normalizer
import CDCompact.Shared.Data.Nat.Lemmas
import CDCompact.FiniteSimpleGroups.Data.Groups
import CDCompact.FiniteSimpleGroups.PSL2.EvenChar.Main
import CDCompact.FiniteSimpleGroups.PSL2.Odd3Char
import CDCompact.FiniteSimpleGroups.Suzuki.Char.Main

/-!
# Representation-theoretic inputs for the families of Theorem B

For each family (`PSL₂(2ⁿ)`, `PSL₂(q)` with `q ≡ 3 mod 8`, `Sz(q)`) we derive from the
character values (`psl2EvenCharExt`, `psl2Odd3CharExt`, `suzukiCharExt`) and the group data
(`FiniteSimpleGroups/Data/OSListData.lean`) a representation `ρ : G →* U(m)` with
`FamilyRepFacts ρ B Dm T`:

* `norm_top`, `norm_B`: `⟨χ, χ⟩_G = 1`, `⟨χ|_B, χ|_B⟩ = 1`; `schur_B`: Schur form on `B`;
* `suitable`: [SC25, Prop. 7.10] (ii)–(v) for `(Dm, T, ⟨y⟩)`, every involution `y ∈ Dm`;
* `suitable_conj`: the same for `(conjugateBy a Dm, conjugateBy a T, conjugateBy b ⟨c₀⟩)` whenever `conjugateBy b ⟨c₀⟩ ≤ conjugateBy a Dm`.

Generic part: `suitable_of`, `suitable_conj_of`, `FamilyRepFacts.of`.

**Explicit hypothesis.** The data structures do not contain the cyclicity of the torus `T`; it is
taken as the hypothesis `hT : IsCyclic D.T` (true: `T ≅ F_q^×` for `PSL₂(2ⁿ)` and `Sz(q)`,
`T` = image of the split torus of `SL₂(q)` for `q` odd). The inversion `y t y⁻¹ = t⁻¹` of `T` by
the involutions of `Dm` is *derived* (from `Subgroup.normalizer (T : Set G) = Dm`, `T_comm`, one class of involutions and
the normalizer of `⟨c⟩` / `⟨ρ²⟩`).

## Source

[SC25, §7]: the representations of [SC25, Prop. 7.10] for the families of Theorem B.
-/

open Subgroup (conjugateBy)

namespace CDCompact.FamilyRep

open CDCompact.OSExamples
open Matrix

variable {G : Type} [Group G]

/-! ### The dihedral vertex group: suitable `A`, `C` -/

/-- Generic form of item 2: `T` cyclic of odd order `≥ 3`, `T ≤ Dm`, `|Dm| = 2|T|`, involutions
of `Dm` invert `T`, character `0` on nontrivial elements of order dividing `|T|` and `δ s` on
involutions. -/
theorem suitable_of [Finite G] {m s : ℕ} (ρ : G →* U m) {Dm T : Subgroup G} (δ : ℂ)
    (hδ : δ = 1 ∨ δ = -1) (hT : IsCyclic T) (hTodd : Odd (Nat.card T)) (hT3 : 3 ≤ Nat.card T)
    (hs : 1 ≤ s) (hm : m = Nat.card T * s) (hTle : T ≤ Dm) (hDm : Nat.card Dm = 2 * Nat.card T)
    (hinv : ∀ y ∈ Dm, orderOf y = 2 → ∀ t ∈ T, y * t * y⁻¹ = t⁻¹)
    (htr0 : ∀ g : G, g ≠ 1 → orderOf g ∣ Nat.card T → utr (ρ g) = 0)
    (htr2 : ∀ g : G, orderOf g = 2 → utr (ρ g) = δ * s) :
    ∀ y ∈ Dm, orderOf y = 2 → ∃ A C : U m, SuitableRep ρ Dm T (Subgroup.zpowers y) A C := by
  intro y hyD hy
  obtain ⟨x, hxT⟩ := (Subgroup.isCyclic_iff_exists_zpowers_eq T).mp hT
  have hx : orderOf x = Nat.card T := by rw [← hxT, Nat.card_zpowers]
  have hxmem : x ∈ T := hxT ▸ Subgroup.mem_zpowers x
  have hyT : y ∉ T := by
    intro h
    have := Subgroup.orderOf_dvd_natCard T h
    rw [hy] at this
    exact (Nat.not_even_iff_odd.mpr hTodd) (even_iff_two_dvd.mpr this)
  have hy2 : y * y = 1 := by rw [← pow_two, ← hy, pow_orderOf_eq_one]
  have hyx : y * x * y⁻¹ = x⁻¹ := hinv y hyD hy x hxmem
  have hcl : Subgroup.closure {x, y} = Dm := by
    have hle : Subgroup.closure {x, y} ≤ Dm := by
      rw [Subgroup.closure_le]
      intro z hz
      rcases hz with rfl | hz
      · exact hTle hxmem
      · rw [Set.mem_singleton_iff] at hz; subst hz; exact hyD
    have hTcl : T ≤ Subgroup.closure {x, y} := by
      rw [← hxT, Subgroup.zpowers_le]
      exact Subgroup.subset_closure (Set.mem_insert x _)
    have hyc : y ∈ Subgroup.closure {x, y} := Subgroup.subset_closure (by simp)
    obtain ⟨k, hk⟩ := Subgroup.card_dvd_of_le hTcl
    have hkd : Nat.card (Subgroup.closure {x, y}) ∣ Nat.card Dm := Subgroup.card_dvd_of_le hle
    rw [hDm, hk, mul_comm 2] at hkd
    have hTpos : 0 < Nat.card T := by omega
    have hk2 : k ∣ 2 := Nat.dvd_of_mul_dvd_mul_left hTpos hkd
    have hk1 : k ≠ 1 := by
      rintro rfl
      have : T = Subgroup.closure {x, y} :=
        Subgroup.eq_of_le_of_card_ge hTcl (by rw [hk, mul_one])
      exact hyT (this ▸ hyc)
    have hk0 : k ≠ 0 := by
      rintro rfl
      rw [mul_zero] at hk
      exact (Nat.card_pos (α := Subgroup.closure {x, y})).ne' hk
    have hk' : k = 2 := by
      have := Nat.le_of_dvd (by norm_num) hk2
      interval_cases k <;> simp_all
    exact Subgroup.eq_of_le_of_card_ge hle (by rw [hk, hk', hDm, mul_comm])
  have htx : ∀ i : ℕ, 0 < i → i < Nat.card T →
      trace (ρ (x ^ i) : Matrix (Fin m) (Fin m) ℂ) = 0 := by
    intro i hi0 hin
    apply htr0
    · exact pow_ne_one_of_lt_orderOf (by omega) (hx ▸ hin)
    · apply orderOf_dvd_of_pow_eq_one
      rw [← pow_mul, mul_comm, pow_mul, ← hx, pow_orderOf_eq_one, one_pow]
  have hty : ∀ i : ℕ, trace (ρ (x ^ i * y) : Matrix (Fin m) (Fin m) ℂ) = δ * s := by
    intro i
    apply htr2
    have hconj : y * x ^ i * y⁻¹ = (x ^ i)⁻¹ := by
      have h1 := map_pow (MulAut.conj y) x i
      simp only [MulAut.conj_apply] at h1
      rw [h1, hyx, inv_pow]
    have hsq : (x ^ i * y) ^ 2 = 1 := by
      rw [pow_two]
      calc x ^ i * y * (x ^ i * y) = x ^ i * (y * x ^ i * y⁻¹) * (y * y) := by
            simp only [mul_assoc, inv_mul_cancel_left]
        _ = 1 := by rw [hconj, hy2, mul_one, mul_inv_cancel]
    have hne : x ^ i * y ≠ 1 := fun h => hyT (by
      rw [eq_inv_of_mul_eq_one_right h]; exact T.inv_mem (T.pow_mem hxmem i))
    exact orderOf_eq_prime hsq hne
  obtain ⟨A, C, h⟩ := exists_suitableRep_dihedral ρ x y δ hTodd hT3 hs hm hx hy hyx hδ htx hty
  rw [hcl, hxT] at h
  exact ⟨A, C, h⟩

/-- **Conjugated form**: for `conjugateBy b ⟨c₀⟩ ≤ conjugateBy a Dm` with `c₀` an involution. -/
theorem suitable_conj_of {m : ℕ} (ρ : G →* U m) {Dm T : Subgroup G}
    (hsuit : ∀ y ∈ Dm, orderOf y = 2 → ∃ A C : U m, SuitableRep ρ Dm T (Subgroup.zpowers y) A C)
    (a b c₀ : G) (hc₀ : orderOf c₀ = 2) (hle : conjugateBy b (Subgroup.zpowers c₀) ≤ conjugateBy a Dm) :
    ∃ A C : U m, SuitableRep ρ (conjugateBy a Dm) (conjugateBy a T) (conjugateBy b (Subgroup.zpowers c₀)) A C := by
  have hmem : (MulAut.conj b).toMonoidHom c₀ ∈ conjugateBy a Dm :=
    hle (Subgroup.mem_map_of_mem _ (Subgroup.mem_zpowers c₀))
  obtain ⟨d, hd, hdeq⟩ := Subgroup.mem_map.mp hmem
  have hdo : orderOf d = 2 := by
    have h1 := MulEquiv.orderOf_eq (MulAut.conj a) d
    have h2 := MulEquiv.orderOf_eq (MulAut.conj b) c₀
    have h3 : (MulAut.conj a) d = (MulAut.conj b) c₀ := hdeq
    rw [← h1, h3, h2, hc₀]
  obtain ⟨A, C, h⟩ := hsuit d hd hdo
  have h' := h.conj_subgroups ρ a
  have hz : (Subgroup.zpowers d).map (MulAut.conj a).toMonoidHom = conjugateBy b (Subgroup.zpowers c₀) := by
    rw [MonoidHom.map_zpowers, hdeq, conjugateBy, MonoidHom.map_zpowers]
  rw [hz] at h'
  exact ⟨_, _, h'⟩

/-! ### The package -/

/-- The representation-theoretic inputs of [SC25, §7] for one family. -/
structure FamilyRepFacts [Fintype G] {m : ℕ} (ρ : G →* U m) (B Dm T : Subgroup G) : Prop where
  /-- `⟨χ, χ⟩_G = 1` -/
  norm_top : (Fintype.card G : ℝ)⁻¹ * ∑ g : G, ‖utr (ρ g)‖ ^ 2 = 1
  /-- `⟨χ|_B, χ|_B⟩ = 1` ([SC25, Prop. 7.10 (i)]) -/
  norm_B : (Nat.card B : ℝ)⁻¹ * ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = 1
  /-- Schur form on `B` -/
  schur_B : ∀ A : Matrix (Fin m) (Fin m) ℂ,
    (∀ g ∈ B, A * (ρ g : Matrix (Fin m) (Fin m) ℂ) = (ρ g : Matrix (Fin m) (Fin m) ℂ) * A) →
    ∃ z : ℂ, A = z • (1 : Matrix (Fin m) (Fin m) ℂ)
  /-- [SC25, Prop. 7.10] (ii)–(v) for `(Dm, T, ⟨y⟩)` -/
  suitable : ∀ y ∈ Dm, orderOf y = 2 →
    ∃ A C : U m, SuitableRep ρ Dm T (Subgroup.zpowers y) A C
  /-- the same for conjugates -/
  suitable_conj : ∀ a b c₀ : G, orderOf c₀ = 2 → conjugateBy b (Subgroup.zpowers c₀) ≤ conjugateBy a Dm →
    ∃ A C : U m, SuitableRep ρ (conjugateBy a Dm) (conjugateBy a T) (conjugateBy b (Subgroup.zpowers c₀)) A C

theorem FamilyRepFacts.of [Fintype G] {m : ℕ} (ρ : G →* U m) (B Dm T : Subgroup G)
    (htop : ∑ g : G, ‖utr (ρ g)‖ ^ 2 = (Fintype.card G : ℝ))
    (hB : ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = (Nat.card B : ℝ))
    (hsuit : ∀ y ∈ Dm, orderOf y = 2 →
      ∃ A C : U m, SuitableRep ρ Dm T (Subgroup.zpowers y) A C) :
    FamilyRepFacts ρ B Dm T := by
  have hnB : (Nat.card B : ℝ)⁻¹ * ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = 1 := by
    rw [hB]
    exact inv_mul_cancel₀ (Nat.cast_ne_zero.mpr Nat.card_pos.ne')
  refine ⟨?_, hnB, ?_, hsuit, suitable_conj_of ρ hsuit⟩
  · rw [htop]
    exact inv_mul_cancel₀ (Nat.cast_ne_zero.mpr Fintype.card_ne_zero)
  · classical
    let _ : Fintype B := Fintype.ofFinite B
    apply scalar_of_charNorm_eq_one' ρ B
    rw [← Nat.card_eq_fintype_card, ← finsum_eq_sum_of_fintype]
    exact hnB

/-! ### Arithmetic -/

/-! ### `PSL₂(2ⁿ)` -/

/-- **Even family.** `ρ` of degree `q − 1`, `n_dih = q − 1`, `s = 1`, `δ = −1`. -/
theorem exists_familyRep_even [Fintype G] {n : ℕ} (hn : 2 ≤ n)
    (hG : IsPSL2 G 2 n) (D : PSL2EvenData G (2 ^ n)) (hT : IsCyclic D.T) :
    ∃ ρ : G →* U (2 ^ n - 1), FamilyRepFacts ρ D.B D.Dm D.T := by
  obtain ⟨ρ, htop, hB, h0, h2⟩ := psl2EvenCharExt G n hn hG
  refine ⟨ρ, FamilyRepFacts.of ρ _ _ _ htop (hB _ D.card_B) ?_⟩
  have hq : 4 ≤ 2 ^ n := by
    calc 4 = 2 ^ 2 := rfl
      _ ≤ 2 ^ n := Nat.pow_le_pow_right (by norm_num) hn
  have hTc : Nat.card D.T = 2 ^ n - 1 := D.card_T
  have hcop : Nat.Coprime (Nat.card D.T) (2 ^ n) := by
    rw [hTc]; exact Nat.coprime_sub_one_self (by omega)
  refine suitable_of ρ (-1) (Or.inr rfl) hT (hTc ▸ Nat.odd_two_pow_sub_one (by omega))
    (by omega) le_rfl (by rw [hTc, mul_one])
    (D.normalizer_T ▸ Subgroup.le_normalizer) (by rw [D.card_Dm, hTc]) ?_
    (fun g hg hd => h0 g hg (hTc ▸ hd)) (fun g hg => by rw [h2 g hg]; simp)
  intro y hyD hy t ht
  have hy2 : y * y = 1 := by rw [← pow_two, ← hy, pow_orderOf_eq_one]
  refine Subgroup.conj_eq_inv_of_coprime_natCard D.T_comm (D.normalizer_T ▸ hyD) hy2 hcop (fun u hu => ?_) ht
  rw [← D.card_U]
  exact Subgroup.orderOf_dvd_natCard_of_commute_of_orderOf_eq_two (le_of_eq D.normalizer_c)
    (fun y' hy' => D.core.inv_conj D.c y' D.order_c hy') hy hu

/-! ### `Sz(q)` -/

/-- **Suzuki family.** `q = 2^{2n+1}`, `ρ` of degree `(q − 1) 2ⁿ`, `n_dih = q − 1`, `s = 2ⁿ`,
`δ = −1`; dihedral vertex group `N`, cyclic subgroup `T`. -/
theorem exists_familyRep_suzuki [Fintype G] {n : ℕ} (hn : 1 ≤ n)
    (hG : IsSuzuki G n) (D : SuzukiData G (2 ^ (2 * n + 1)) (2 ^ (n + 1))) (hT : IsCyclic D.T) :
    ∃ ρ : G →* U ((2 ^ (2 * n + 1) - 1) * 2 ^ n), FamilyRepFacts ρ D.B D.N D.T := by
  obtain ⟨ρ, htop, hB, h0, h2⟩ := suzukiCharExt G n hn hG
  refine ⟨ρ, FamilyRepFacts.of ρ _ _ _ htop (hB _ D.card_B) ?_⟩
  have hq : 8 ≤ 2 ^ (2 * n + 1) := by
    calc 8 = 2 ^ 3 := rfl
      _ ≤ 2 ^ (2 * n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
  have hTc : Nat.card D.T = 2 ^ (2 * n + 1) - 1 := D.card_T
  have hcop : Nat.Coprime (Nat.card D.T) ((2 ^ (2 * n + 1)) ^ 2) := by
    rw [hTc]; exact Nat.Coprime.pow_right 2 (Nat.coprime_sub_one_self (by omega))
  have hσ : orderOf (D.ρ ^ 2) = 2 := by
    rw [orderOf_pow_of_dvd (by norm_num) (by rw [D.order_ρ]; norm_num), D.order_ρ]
  refine suitable_of ρ (-1) (Or.inr rfl) hT (hTc ▸ Nat.odd_two_pow_sub_one (by omega))
    (by omega) Nat.one_le_two_pow (by rw [hTc])
    (D.normalizer_T ▸ Subgroup.le_normalizer) (by rw [D.card_N, hTc]) ?_
    (fun g hg hd => h0 g hg (hTc ▸ hd)) (fun g hg => by rw [h2 g hg]; push_cast; ring)
  intro y hyD hy t ht
  have hy2 : y * y = 1 := by rw [← pow_two, ← hy, pow_orderOf_eq_one]
  refine Subgroup.conj_eq_inv_of_coprime_natCard D.T_comm (D.normalizer_T ▸ hyD) hy2 hcop (fun u hu => ?_) ht
  rw [← D.card_S]
  exact Subgroup.orderOf_dvd_natCard_of_commute_of_orderOf_eq_two (le_of_eq D.normalizer_sq)
    (fun y' hy' => D.core.inv_conj (D.ρ ^ 2) y' hσ hy') hy hu

/-! ### `PSL₂(q)`, `q ≡ 3 mod 8` -/

theorem odd_arith {Q t : ℕ} (hQ3 : Q % 8 = 3) (hQ11 : 11 ≤ Q) (ht : 2 * t = Q - 1) :
    t = (Q - 1) / 2 ∧ Odd t ∧ 3 ≤ t ∧ Nat.Coprime t (Q + 1) := by
  have hodd : Odd t := ⟨t / 2, by omega⟩
  refine ⟨by omega, hodd, by omega, ?_⟩
  have hQ : Q + 1 = 2 * (t + 1) := by omega
  rw [hQ]
  refine Nat.Coprime.mul_right ?_ ?_
  · exact Nat.Coprime.symm (Nat.coprime_two_left.mpr hodd)
  · exact Nat.coprime_self_add_right.mpr (Nat.coprime_one_right _)

/-- **Odd family**, `q = pᵏ ≡ 3 mod 8`, `q ≥ 11`. `ρ` of degree `(q − 1)/2`, `n_dih = (q − 1)/2`,
`s = 1`, `δ = +1`. -/
theorem exists_familyRep_odd [Fintype G] {p k : ℕ}
    (hq3 : p ^ k % 8 = 3) (hq11 : 11 ≤ p ^ k) (hG : IsPSL2 G p k) (D : PSL2OddData G p (p ^ k))
    (hT : IsCyclic D.T) :
    ∃ ρ : G →* U ((p ^ k - 1) / 2), FamilyRepFacts ρ D.B D.Dm D.T := by
  obtain ⟨ρ, htop, hB, h0, h2, -⟩ := psl2Odd3CharExt G p k hq3 hq11 hG
  refine ⟨ρ, FamilyRepFacts.of ρ _ _ _ htop (hB _ D.card_B) ?_⟩
  obtain ⟨hTc, hodd, hT3, hcop⟩ := odd_arith hq3 hq11 D.card_T
  have hDm : Nat.card D.Dm = 2 * Nat.card D.T := by rw [D.card_Dm, D.card_T]
  obtain ⟨g₀, hg₀⟩ := D.normalizer_c
  have hdp : dplus (p ^ k) D.Dm D.Dp = D.Dp := by simp only [dplus, hq3, ite_true]
  rw [hdp] at hg₀
  have hK : Nat.card (conjugateBy g₀ D.Dp) = p ^ k + 1 := by
    rw [conjugateBy, Subgroup.card_map_of_injective (MulAut.conj g₀).injective, D.card_Dp]
  refine suitable_of ρ 1 (Or.inl rfl) hT hodd hT3 le_rfl (by rw [hTc, mul_one])
    (D.normalizer_T ▸ Subgroup.le_normalizer) hDm ?_
    (fun g hg hd => h0 g hg (hTc ▸ hd)) (fun g hg => by rw [h2 g hg]; simp)
  intro y hyD hy t ht
  have hy2 : y * y = 1 := by rw [← pow_two, ← hy, pow_orderOf_eq_one]
  refine Subgroup.conj_eq_inv_of_coprime_natCard D.T_comm (D.normalizer_T ▸ hyD) hy2 hcop (fun u hu => ?_) ht
  rw [← hK]
  exact Subgroup.orderOf_dvd_natCard_of_commute_of_orderOf_eq_two (le_of_eq hg₀)
    (fun y' hy' => D.core.inv_conj D.c y' D.order_c hy') hy hu

end CDCompact.FamilyRep
