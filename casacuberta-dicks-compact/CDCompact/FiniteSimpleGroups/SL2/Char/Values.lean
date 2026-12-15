/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.SL2.Char.Character

/-!
# Values of `η` by element orders

Every `g ∈ SL₂(F)` is `±1`, or conjugate to `±unip s` (`s ≠ 0`), or conjugate into the split torus
`splitSL F` (order dividing `q − 1`), or into `T'` (order dividing `q + 1`) (`conj_cases_SL`, lifted
from the vendored `PSL2Table.conj_cases` along `SL₂ → PSL₂`, whose kernel is `{±1}`). Consequences:

* `eta_sub_one`: `η(g) = 0` if `g ≠ 1`, `ord g ≠ 2`, `ord g ∣ q − 1` (such `g` is conjugate into
  neither `ZU` nor `T'`; conjugates in `N' ∖ T'` contribute `J = 0`);
* `eta_odd`: `η(g) = −1` if `g ≠ 1`, `ord g ∣ q + 1` odd (`g ~ t ∈ T'`, `λ₁(t) = 1`);
* `eta_even`: `η(g) = 1` if `ord g ≠ 2`, `ord g ∣ q + 1` even (`t^{d/2} = −1`, `d/2` odd, so
  `λ₁(t) = −1`).
-/

open Matrix CFSG CFSG.PSL2Table CFSG.TwoRankLowerBound.Helpers
open scoped MatrixGroups

namespace CDCompact.SL2Char

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

omit [Fintype F] [DecidableEq F] in
/-- A conjugacy in `PSL₂` lifts to a conjugacy up to sign in `SL₂`. -/
theorem lift_isConj {g s : SL(2, F)} (h : IsConj (mk g) (mk s)) :
    ∃ k : SL(2, F), k⁻¹ * g * k = s ∨ k⁻¹ * g * k = -s := by
  obtain ⟨c, hc⟩ := isConj_iff.mp h
  obtain ⟨k₀, rfl⟩ := mk_surjective c
  refine ⟨k₀⁻¹, ?_⟩
  rw [inv_inv]
  have : mk (k₀ * g * k₀⁻¹) = mk s := by simpa [map_mul, map_inv] using hc
  rcases (mk_eq_mk_iff _ _).mp this with h | h
  · left; exact h.symm
  · right; rw [h, neg_neg]

/-- **Classification of the elements of `SL₂(F)` up to conjugacy.** -/
theorem conj_cases_SL (S : Setup F) (g : SL(2, F)) :
    g = 1 ∨ g = -1 ∨ (∃ k : SL(2, F), ∃ s : F, s ≠ 0 ∧ (k⁻¹ * g * k = unip s ∨
        k⁻¹ * g * k = -unip s)) ∨
      (∃ k : SL(2, F), k⁻¹ * g * k ∈ splitSL F) ∨
      (∃ k : SL(2, F), k⁻¹ * g * k ∈ nonsplitSL S.ν) := by
  rcases conj_cases S.hF S.hq5 S.hν (mk g) with h | h | h | ⟨x, hx, -, h⟩ | ⟨x, hx, -, h⟩
  · rcases (mk_eq_one_iff g).mp h with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · obtain ⟨k, hk⟩ := lift_isConj h
    exact Or.inr (Or.inr (Or.inl ⟨k, 1, one_ne_zero, hk⟩))
  · obtain ⟨k, hk⟩ := lift_isConj h
    exact Or.inr (Or.inr (Or.inl ⟨k, S.ν, S.hν0, hk⟩))
  · obtain ⟨s, hs, rfl⟩ := hx
    obtain ⟨k, hk | hk⟩ := lift_isConj h
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨k, hk ▸ hs⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨k, hk ▸ neg_mem_splitSL hs⟩)))
  · obtain ⟨s, hs, rfl⟩ := hx
    obtain ⟨k, hk | hk⟩ := lift_isConj h
    · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨k, hk ▸ hs⟩)))
    · exact Or.inr (Or.inr (Or.inr (Or.inr ⟨k, hk ▸ neg_mem_nonsplitSL _ hs⟩)))

theorem orderOf_dvd_of_mem_splitSL {t : SL(2, F)} (ht : t ∈ splitSL F) :
    orderOf t ∣ Fintype.card F - 1 := by
  have := Subgroup.orderOf_dvd_natCard (splitSL F) ht
  rwa [card_splitSL] at this

theorem orderOf_dvd_two_p (S : Setup F) {g k : SL(2, F)} {s : F}
    (h : k⁻¹ * g * k = unip s ∨ k⁻¹ * g * k = -unip s) : orderOf g ∣ 2 * S.p := by
  rw [← EvenChar.orderOf_conj' g k]
  rcases h with h | h <;> rw [h] <;> apply orderOf_dvd_of_pow_eq_one
  · exact (pow_two_p_unip S s).1
  · exact (pow_two_p_unip S s).2

omit [Fintype F] [DecidableEq F] in
theorem conj_ne_one {g k : SL(2, F)} (hg : g ≠ 1) : k⁻¹ * g * k ≠ 1 := by
  intro h
  apply hg
  have : g = k * (k⁻¹ * g * k) * k⁻¹ := by group
  rw [this, h]; group

omit [Fintype F] [DecidableEq F] in
theorem conj_ne_neg_one {g k : SL(2, F)} (hg : g ≠ -1) : k⁻¹ * g * k ≠ -1 := by
  intro h
  apply hg
  have : g = k * (k⁻¹ * g * k) * k⁻¹ := by group
  rw [this, h, mul_neg_one, neg_mul, mul_inv_cancel]

/-- `η(g) = 0` for `g ≠ ±1` of order dividing `n`, `n` "coprime" (up to `2`) to `2q` and `q + 1`. -/
theorem eta_eq_zero_of_dvd (S : Setup F) {g : SL(2, F)} (hg1 : g ≠ 1) (hg2 : g ≠ -1) {n : ℕ}
    (hn : orderOf g ∣ n) (h1 : ∀ d, d ∣ n → d ∣ 2 * Fintype.card F → d ∣ 2)
    (h2 : ∀ d, d ∣ n → d ∣ Fintype.card F + 1 → d ∣ 2) : eta S g = 0 := by
  have hpm : ¬ orderOf g ∣ 2 := fun h =>
    (eq_one_or_neg_one_of_orderOf_dvd_two S.h2 h).elim hg1 hg2
  rw [eta_apply, indA_eq_zero S (fun h => hpm (h1 _ hn h))]
  by_cases hJ : indJ S g = 0
  · rw [hJ, sub_zero]
  · exfalso
    obtain ⟨k, hk⟩ : ∃ k, k⁻¹ * g * k ∈ nN S.ν := by
      by_contra hc
      push_neg at hc
      exact hJ (indJ_eq_zero S hc)
    by_cases hT : k⁻¹ * g * k ∈ nonsplitSL S.ν
    · apply hpm
      apply h2 _ hn
      rw [← EvenChar.orderOf_conj' g k]
      exact orderOf_dvd_of_mem_nonsplitSL S hT
    · apply hJ
      have hcl := blocksVChar_isClassFunction (indJ_mem_blocksVChar S) g k⁻¹
      rw [inv_inv] at hcl
      rw [← hcl]
      exact indJ_of_type2 S (type2_of_mem_nN hk hT)

theorem ne_neg_one_of_orderOf_ne_two (S : Setup F) {g : SL(2, F)} (hg : orderOf g ≠ 2) :
    g ≠ -1 := fun h => hg (by rw [h]; exact orderOf_neg_one_SL S.h2)

/-- **`η = 0` on the elements `≠ 1` of order `≠ 2` dividing `q − 1`.** -/
theorem eta_sub_one (S : Setup F) {g : SL(2, F)} (hg1 : g ≠ 1) (hg2 : orderOf g ≠ 2)
    (hd : orderOf g ∣ Fintype.card F - 1) : eta S g = 0 :=
  eta_eq_zero_of_dvd S hg1 (ne_neg_one_of_orderOf_ne_two S hg2) hd S.cop_sub S.cop_sub_add

/-- An element `≠ ±1` of order dividing `q + 1` is conjugate into `T'`. -/
theorem exists_conj_nonsplit (S : Setup F) {g : SL(2, F)} (hg1 : g ≠ 1) (hg2 : g ≠ -1)
    (hd : orderOf g ∣ Fintype.card F + 1) : ∃ k : SL(2, F), k⁻¹ * g * k ∈ nonsplitSL S.ν := by
  have hpm : ¬ orderOf g ∣ 2 := fun h =>
    (eq_one_or_neg_one_of_orderOf_dvd_two S.h2 h).elim hg1 hg2
  rcases conj_cases_SL S g with h | h | ⟨k, s, -, h⟩ | ⟨k, hk⟩ | h
  · exact absurd h hg1
  · exact absurd h hg2
  · exact absurd (S.cop_p' _ (orderOf_dvd_two_p S h) hd) hpm
  · refine absurd (S.cop_sub_add _ ?_ hd) hpm
    rw [← EvenChar.orderOf_conj' g k]
    exact orderOf_dvd_of_mem_splitSL hk
  · exact h

theorem lamS_pow_eq (S : Setup F) {t : SL(2, F)} (ht : t ∈ nonsplitSL S.ν) (n : ℕ) :
    lamS S ⟨t, nonsplitSL_le_nN _ ht⟩ ^ n =
      lamS S ⟨t ^ n, nonsplitSL_le_nN _ ((nonsplitSL S.ν).pow_mem ht n)⟩ := by
  rw [← map_pow]; rfl

/-- **`η = −1` on the elements `≠ 1` of odd order dividing `q + 1`.** -/
theorem eta_odd (S : Setup F) {g : SL(2, F)} (hg1 : g ≠ 1) (hd : orderOf g ∣ Fintype.card F + 1)
    (hodd : Odd (orderOf g)) : eta S g = -1 := by
  have hg2 : g ≠ -1 := fun h => by
    rw [h, orderOf_neg_one_SL S.h2] at hodd
    exact (by decide : ¬ Odd 2) hodd
  obtain ⟨k, hk⟩ := exists_conj_nonsplit S hg1 hg2 hd
  rw [← eta_conj S g k, eta_of_mem S hk (conj_ne_one hg1) (conj_ne_neg_one hg2)]
  rcases lam1_of_mem S.hF S.h4 S.hν S.hι ⟨_, nonsplitSL_le_nN _ hk⟩ hk with h | h
  · rw [show lamS S ⟨_, nonsplitSL_le_nN _ hk⟩ = 1 from h]
  · exfalso
    have hp := lamS_pow_eq S hk (orderOf g)
    rw [show lamS S ⟨_, nonsplitSL_le_nN _ hk⟩ = -1 from h, hodd.neg_one_pow] at hp
    have : (⟨(k⁻¹ * g * k) ^ orderOf g, nonsplitSL_le_nN _ ((nonsplitSL S.ν).pow_mem hk _)⟩ :
        nN S.ν) = 1 := Subtype.ext (by
      show (k⁻¹ * g * k) ^ orderOf g = 1
      rw [← EvenChar.orderOf_conj' g k]; exact pow_orderOf_eq_one _)
    rw [this, map_one] at hp
    norm_num at hp

/-- **`η = 1` on the elements of even order `≠ 2` dividing `q + 1`.** -/
theorem eta_even (S : Setup F) {g : SL(2, F)} (hg2 : orderOf g ≠ 2)
    (hd : orderOf g ∣ Fintype.card F + 1) (hev : Even (orderOf g)) : eta S g = 1 := by
  have hg1 : g ≠ 1 := fun h => by
    rw [h, orderOf_one] at hev; exact (by decide : ¬ Even 1) hev
  have hg2' := ne_neg_one_of_orderOf_ne_two S hg2
  obtain ⟨k, hk⟩ := exists_conj_nonsplit S hg1 hg2' hd
  set t := k⁻¹ * g * k with ht
  have hord : orderOf t = orderOf g := EvenChar.orderOf_conj' g k
  obtain ⟨e, he⟩ := hev
  have hdpos : 0 < orderOf g := orderOf_pos g
  -- `t^e = −1`
  have hte : t ^ e = -1 := by
    have hsq : orderOf (t ^ e) ∣ 2 := orderOf_dvd_of_pow_eq_one (by
      rw [← pow_mul, mul_comm, two_mul, ← he, ← hord]; exact pow_orderOf_eq_one t)
    rcases eq_one_or_neg_one_of_orderOf_dvd_two S.h2 hsq with h | h
    · exfalso
      have := orderOf_dvd_of_pow_eq_one h
      rw [hord] at this
      have := Nat.le_of_dvd (by omega) this
      omega
    · exact h
  have heodd : Odd e := by
    have hq := S.h4
    obtain ⟨m, hm⟩ := hd
    have : e * m = (Fintype.card F + 1) / 2 := by
      rw [hm, he, show (e + e) * m = 2 * (e * m) by ring, Nat.mul_div_cancel_left _ (by norm_num)]
    have hodd : Odd ((Fintype.card F + 1) / 2) := Nat.odd_iff.mpr (by omega)
    rw [← this] at hodd
    exact (Nat.odd_mul.mp hodd).1
  rw [← eta_conj S g k, eta_of_mem S hk (conj_ne_one hg1) (conj_ne_neg_one hg2')]
  have hp := lamS_pow_eq S hk e
  have : (⟨t ^ e, nonsplitSL_le_nN _ ((nonsplitSL S.ν).pow_mem hk e)⟩ : nN S.ν) =
      ⟨-1, nonsplitSL_le_nN _ (neg_one_mem_nonsplitSL _)⟩ := Subtype.ext hte
  rw [this, lam1_neg_one] at hp
  rcases lam1_of_mem S.hF S.h4 S.hν S.hι ⟨_, nonsplitSL_le_nN _ hk⟩ hk with h | h
  · exfalso
    rw [show lamS S ⟨t, nonsplitSL_le_nN _ hk⟩ = 1 from h, one_pow] at hp
    norm_num at hp
  · rw [show lamS S ⟨t, nonsplitSL_le_nN _ hk⟩ = -1 from h, neg_neg]

end CDCompact.SL2Char
