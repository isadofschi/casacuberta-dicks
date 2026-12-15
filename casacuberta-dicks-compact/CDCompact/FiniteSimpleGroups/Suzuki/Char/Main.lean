/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.Assembly
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.FiniteSimpleGroups.Data.Groups
import CDCompact.FiniteSimpleGroups.PSL2.Odd3Char

/-!
# `suzukiCharExt`: the degree `(q − 1)r/2` character of `Sz(q)`

Proof of `CDCompact.suzukiCharExt` ([Sz,
Thm. 13], [SC25, Prop. 7.8]).

* `Assembly.lean` (`model_char`) builds the irreducible character `χ` of the TauCeti model
  `Sz(q) = suzukiGroup n` with `χ(1) = (q − 1)2^n`, `χ|_B = η` irreducible, `χ = −2^n` on
  `u(0,1)`, `χ = 0` on nontrivial elements of order dividing `q − 1`.
* Here: the **Borel clause** for an arbitrary subgroup `B'` of order `q²(q − 1)`: by Suzuki's
  subgroup theorem (`subgroup_classification`) and orders, `B'` is conjugate to `B`
  (`borel_conj`); involutions form one class (`inv_conj`); unitarization
  (`exists_unitary_of_mem_blocksIrr`) and transport along `G ≃* Sz(q)`.
-/

open CDCompact.Suzuki CDCompact.Suzuki.Points CDCompact.Suzuki.Ovoid CFSG
  CFSG.TwoRankLowerBound.Helpers
open scoped BigOperators Classical

namespace CDCompact

namespace SuzukiChar

variable {n : ℕ}

/-- `(a²+1)a²(a−1) ≠ c²a²(ac−1)`-type parity lemma: the order of `Sz(2^k)` is not `q²(q−1)`. -/
theorem card_isSz_ne {k m : ℕ} (hkm : k ∣ m) (hm : 0 < m) :
    ((2 ^ k) ^ 2 + 1) * (2 ^ k) ^ 2 * (2 ^ k - 1) ≠ (2 ^ m) ^ 2 * (2 ^ m - 1) := by
  intro h
  have hkle : k ≤ m := Nat.le_of_dvd hm hkm
  have h1m : 2 ≤ 2 ^ m := Nat.le_self_pow (by omega) 2
  rcases Nat.eq_zero_or_pos k with rfl | hk0
  · simp at h
    have : 0 < (2 ^ m) ^ 2 * (2 ^ m - 1) := by
      apply Nat.mul_pos (by positivity); omega
    omega
  rcases eq_or_lt_of_le hkle with rfl | hlt
  · have hpos : 0 < (2 ^ k) ^ 2 * (2 ^ k - 1) := by
      apply Nat.mul_pos (by positivity); omega
    have : ((2 ^ k) ^ 2 + 1) * ((2 ^ k) ^ 2 * (2 ^ k - 1)) = 1 * ((2 ^ k) ^ 2 * (2 ^ k - 1)) := by
      rw [one_mul, ← mul_assoc]; exact h
    have := Nat.eq_of_mul_eq_mul_right hpos this
    have : 0 < (2 ^ k) ^ 2 := by positivity
    omega
  · obtain ⟨j, rfl⟩ : ∃ j, m = k + j := ⟨m - k, by omega⟩
    have hj : 1 ≤ j := by omega
    rw [pow_add] at h
    set a := 2 ^ k with ha
    set c := 2 ^ j with hc
    have ha0 : 0 < a ^ 2 := by positivity
    have h' : (a ^ 2 + 1) * (a - 1) = c ^ 2 * (a * c - 1) := by
      apply Nat.eq_of_mul_eq_mul_left ha0
      calc a ^ 2 * ((a ^ 2 + 1) * (a - 1)) = (a ^ 2 + 1) * a ^ 2 * (a - 1) := by ring
        _ = (a * c) ^ 2 * (a * c - 1) := h
        _ = a ^ 2 * (c ^ 2 * (a * c - 1)) := by ring
    have hae : Even a := by rw [ha]; exact (Nat.even_pow.mpr ⟨even_two, by omega⟩)
    have hce : Even c := by rw [hc]; exact (Nat.even_pow.mpr ⟨even_two, by omega⟩)
    have ha1 : 1 ≤ a := by rw [ha]; exact Nat.one_le_two_pow
    have hodd : Odd ((a ^ 2 + 1) * (a - 1)) := by
      apply Nat.odd_mul.mpr
      constructor
      · exact (Nat.even_pow.mpr ⟨hae, two_ne_zero⟩).add_one
      · obtain ⟨t, ht⟩ := hae
        exact ⟨t - 1, by omega⟩
    have heven : Even (c ^ 2 * (a * c - 1)) :=
      (Nat.even_pow.mpr ⟨hce, two_ne_zero⟩).mul_right _
    rw [h'] at hodd
    exact (Nat.not_even_iff_odd.mpr hodd) heven

/-- **A subgroup of order `q²(q − 1)` is conjugate to `B`.** -/
theorem borel_conj (hn : 1 ≤ n) (B' : Subgroup (G n))
    (hB' : Nat.card B' = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1)) :
    ∃ y : G n, B' = Subgroup.conjugateBy y (B n) := by
  have hG := isSz hn
  have h8 := eight_le_q hn
  have hpos : 0 < (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) := by
    apply Nat.mul_pos (by positivity); omega
  rcases subgroup_classification hG B' with ⟨Q, hQ⟩ | ⟨P, P', hne, hP⟩ | ⟨A, hA, hA'⟩ |
      ⟨k, hk, hSz⟩
  · obtain ⟨y, hy⟩ := nz_eq_cj_B hn Q
    refine ⟨y, ?_⟩
    rw [← hy]
    refine Subgroup.eq_of_le_of_card_ge hQ ?_
    rw [hB', card_normalizer_sylow hn Q]
  · exfalso
    have := Subgroup.card_le_of_le hP
    rw [card_normalizer_tor (torusData hn) (three_le_q hn) hne, hB'] at this
    have h1 : 2 * (2 ^ (2 * n + 1) - 1) < (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) := by
      apply Nat.mul_lt_mul_of_pos_right _ (by omega)
      nlinarith
    omega
  · exfalso
    have := Subgroup.card_le_of_le hA'
    rw [hA.card_normalizer_eq hG, hB'] at this
    have hr := r_lt_q hn
    have hc : Nat.card A ≤ 2 ^ (2 * n + 1) + 2 ^ (n + 1) + 1 := by
      have hr0 : 0 < 2 ^ (n + 1) := by positivity
      rcases hA.card_cases hG with h | h <;> omega
    have h7 : 7 ≤ 2 ^ (2 * n + 1) - 1 := by omega
    nlinarith
  · exfalso
    have hc := CFSG.Quasithin.card_of_isSz hSz
    rw [hB'] at hc
    exact card_isSz_ne hk (by omega) hc.symm

/-- `Σ_{B'} |χ|²` is conjugation invariant. -/
theorem sum_cj (χ : G n → ℂ) (hχ : ∀ x g : G n, χ (g * x * g⁻¹) = χ x) (H : Subgroup (G n))
    (y : G n) : ∑ x : ↥(Subgroup.conjugateBy y H), ‖χ x‖ ^ 2 = ∑ x : ↥H, ‖χ x‖ ^ 2 := by
  refine (Fintype.sum_equiv
    { toFun := fun x : ↥H => (⟨y * x * y⁻¹, mem_cnj.mpr (by simp [mul_assoc])⟩ : ↥(Subgroup.conjugateBy y H))
      invFun := fun z => ⟨y⁻¹ * z * y, mem_cnj.mp z.2⟩
      left_inv := fun x => Subtype.ext (by simp [mul_assoc])
      right_inv := fun z => Subtype.ext (by simp [mul_assoc]) } _ _ (fun x => ?_)).symm
  simp only [Equiv.coe_fn_mk]
  rw [hχ]

end SuzukiChar

/-- **Character of degree `(q − 1) r/2` of `Sz(q)`, `q = 2^{2n+1}`, `r = 2^{n+1}`** ([Sz,
Thm. 13]; [SC25, Prop. 7.8]): irreducible, irreducible on every subgroup of the order of a Borel
subgroup, `0` on the nontrivial elements of order dividing `q − 1` and `−r/2` on the involutions;
for every `G ≅ Sz(q)`, `n ≥ 1`. -/
theorem suzukiCharExt :
    ∀ (G : Type) [Group G] [Fintype G] (n : ℕ), 1 ≤ n → IsSuzuki G n →
      ∃ ρ : G →* U ((2 ^ (2 * n + 1) - 1) * 2 ^ n),
        (∑ g : G, ‖utr (ρ g)‖ ^ 2 = (Fintype.card G : ℝ)) ∧
        (∀ B : Subgroup G, Nat.card B = (2 ^ (2 * n + 1)) ^ 2 * (2 ^ (2 * n + 1) - 1) →
          ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = (Nat.card B : ℝ)) ∧
        (∀ g : G, g ≠ 1 → orderOf g ∣ 2 ^ (2 * n + 1) - 1 → utr (ρ g) = 0) ∧
        (∀ g : G, orderOf g = 2 → utr (ρ g) = -(2 ^ n : ℂ)) := by
  intro G _ _ n hn hG
  obtain ⟨e⟩ := hG
  classical
  obtain ⟨χ, hχ, h1, hB, hinv, hzero⟩ := SuzukiChar.model_char hn
  obtain ⟨ρ0, hρ0⟩ := exists_unitary_of_mem_blocksIrr hχ h1
  have hχv : χ ∈ BlocksVChar (Suzuki.G n) := AddSubgroup.subset_closure hχ
  have hcl : ∀ x g : Suzuki.G n, χ (g * x * g⁻¹) = χ x := fun x g =>
    blocksVChar_isClassFunction hχv x g
  have hnormsq : ∀ z : ℂ, z * starRingEnd ℂ z = ((‖z‖ ^ 2 : ℝ) : ℂ) := fun z => by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
  refine ⟨ρ0.comp e.toMonoidHom, ?_, ?_, ?_, ?_⟩
  · -- `Σ |χ|² = |G|`
    have hn' := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hχ
    simp only [CFSG.BlocksInnerProduct] at hn'
    have hsum : ∑ x : Suzuki.G n, χ x * starRingEnd ℂ (χ x) = Nat.card (Suzuki.G n) := by
      have hc : (Nat.card (Suzuki.G n) : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
      field_simp at hn'
      linear_combination hn'
    have hsumR : ∑ x : Suzuki.G n, ‖χ x‖ ^ 2 = (Nat.card (Suzuki.G n) : ℝ) := by
      simp only [hnormsq] at hsum
      exact_mod_cast hsum
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    show ∑ x, ‖χ (e x)‖ ^ 2 = _
    rw [Fintype.sum_equiv e.toEquiv (fun x => ‖χ (e x)‖ ^ 2) (fun x => ‖χ x‖ ^ 2)
        (fun _ => rfl),
      show (Fintype.card G : ℝ) = Nat.card (Suzuki.G n) by
        rw [← Nat.card_eq_fintype_card, Nat.card_congr e.toEquiv]]
    exact hsumR
  · -- the Borel clause
    intro B hBc
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    rw [finsum_eq_sum_of_fintype]
    set B'' : Subgroup (Suzuki.G n) := B.map e.toMonoidHom with hB''
    have hcard : Nat.card B'' = Nat.card B :=
      Nat.card_congr (B.equivMapOfInjective e.toMonoidHom e.injective).symm.toEquiv
    obtain ⟨y, hy⟩ := SuzukiChar.borel_conj hn B'' (by rw [hcard, hBc])
    have h2 : ∑ b : ↥B, ‖χ (e b)‖ ^ 2 = ∑ c : ↥B'', ‖χ c‖ ^ 2 :=
      Fintype.sum_equiv (B.equivMapOfInjective e.toMonoidHom e.injective).toEquiv _ _
        (fun _ => rfl)
    show ∑ b : ↥B, ‖χ (e b)‖ ^ 2 = _
    rw [h2]
    have h3 : ∑ c : ↥B'', ‖χ c‖ ^ 2 = ∑ c : ↥(Subgroup.conjugateBy y (Suzuki.B n)), ‖χ c‖ ^ 2 := by
      rw [hy]
    rw [h3, SuzukiChar.sum_cj χ hcl, hB, ← hcard, hy, card_cnj]
  · intro g hg1 hgo
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    exact hzero (e g) (by simpa using hg1) (by rwa [MulEquiv.orderOf_eq])
  · intro g hg
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0]
    have he : orderOf (e g) = 2 := by rwa [MulEquiv.orderOf_eq]
    obtain ⟨y, hy⟩ := inv_conj hn (e g) (u n 0 1) he orderOf_u_zero_one
    show χ (e g) = _
    rw [← hcl (e g) y, show y * e g * y⁻¹ = u n 0 1 from hy, hinv]

end CDCompact
