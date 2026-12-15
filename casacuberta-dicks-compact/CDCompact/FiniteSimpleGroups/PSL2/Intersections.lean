/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Dickson
import CDCompact.Shared.GroupTheory.MaxSolvableList
import CDCompact.Shared.GroupTheory.Subgroup.Card
import CDCompact.Shared.GroupTheory.Solvable
import CDCompact.Shared.GroupTheory.Subgroup.DihedralCard

/-!
# Intersections of Borel and dihedral subgroups of `PSL₂(2ⁿ)`

Two-term intersection rows for the maximal solvable subgroups `B`, `N = N(T)`, `Np = N(Tp)` of
`G = PSL₂(q)`, `q = 2ⁿ ≥ 4` (inputs of `CDCompact.MaxSolvable.InterList`), and solvability of
`B`, `N`, `Np`. Main results (namespace `PSL2.Inter`):

* `eq_bot_or_cj_zpowers`: in `PSL₂(q)`, a subgroup of order `≤ 2` is `⊥` or a conjugate of
  `⟨c⟩` for a fixed involution `c` (one class of involutions);
* `stabilizer_inf_stabilizer`: the stabilizer of two distinct points is a conjugate of `T`;
* the orders `|B| = q(q-1)`, `|T| = q-1`, `|N| = 2(q-1)`, `|Tp| = q+1`, `|Np| = 2(q+1)` in
  characteristic `2` (`card_borel₂`, …) and the coprimality `gcd(q+1, q(q-1)) = 1`;
* the rows (`Good c X`: `X = ⊥`, a conjugate of `T`, or a conjugate of `⟨c⟩`):
  `good_borel_borel`, `good_borel_monomial`, `good_monomial_borel`, `good_monomial_monomial`,
  `good_nonsplit_nonsplit`, `good_of_card_dvd_two` (the rows involving `Np` and another type, by
  orders), and the candidate rows `splitTorus_inf_cj_borel`, `splitTorus_inf_cj_monomial`,
  `splitTorus_inf_cj_nonsplit`.
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_mono conjugateBy_mul inf_conjugateBy_eq map_conj_one mem_conjugateBy)
open MulAction OnePoint
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2.Inter

/-! ### `PSL₂(q)`, any `q` -/

section Field

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

/-- A subgroup of `PSL₂(q)` of order `≤ 2` is `⊥` or a conjugate of `⟨c⟩`, `c` an involution. -/
theorem eq_bot_or_cj_zpowers {c : PSL(2, F)} (hc : orderOf c = 2) {X : Subgroup PSL(2, F)}
    (hX : Nat.card X ≤ 2) : X = ⊥ ∨ ∃ h : PSL(2, F), X = conjugateBy h (Subgroup.zpowers c) := by
  have hpos : 0 < Nat.card X := Nat.card_pos
  rcases (by omega : Nat.card X = 1 ∨ Nat.card X = 2) with h1 | h2
  · exact Or.inl (Subgroup.card_eq_one.mp h1)
  · right
    obtain ⟨x, hx⟩ := exists_prime_orderOf_dvd_card' (G := X) 2 (by rw [h2])
    have hx' : orderOf (x : PSL(2, F)) = 2 := by rw [Subgroup.orderOf_coe]; exact hx
    obtain ⟨h, hh⟩ := involution_conj hc hx'
    refine ⟨h, ?_⟩
    rw [show conjugateBy h (Subgroup.zpowers c) = Subgroup.zpowers (h * c * h⁻¹) from
      Subgroup.zpowers_map_conj c h, hh]
    symm
    apply Subgroup.eq_of_le_of_card_ge
    · rw [Subgroup.zpowers_le]; exact x.2
    · rw [Nat.card_zpowers, hx', h2]

/-- The stabilizer of two distinct points is a conjugate of `T`. -/
theorem stabilizer_inf_stabilizer {a b : OnePoint F} (hab : a ≠ b) :
    ∃ h : PSL(2, F), stabilizer PSL(2, F) a ⊓ stabilizer PSL(2, F) b = conjugateBy h (splitTorus F) := by
  obtain ⟨h, h1, h2⟩ := exists_smul_smul (F := F) (a := ∞) (b := ((0 : F) : OnePoint F))
    (infty_ne_coe 0) hab
  exact ⟨h, by rw [show conjugateBy h (splitTorus F) = _ from conj_splitTorus h, h1, h2]⟩

/-- Membership in a conjugate of `N`: fix or swap `g 0`, `g ∞`. -/
theorem mem_cj_monomial_iff (hq : 4 ≤ Fintype.card F) {g x : PSL(2, F)} :
    x ∈ conjugateBy g (monomial F) ↔
      (x • (g • ((0 : F) : OnePoint F)) = g • ((0 : F) : OnePoint F) ∧
          x • (g • (∞ : OnePoint F)) = g • (∞ : OnePoint F)) ∨
        (x • (g • ((0 : F) : OnePoint F)) = g • (∞ : OnePoint F) ∧
          x • (g • (∞ : OnePoint F)) = g • ((0 : F) : OnePoint F)) := by
  rw [mem_conjugateBy, mem_monomial_iff hq, FixesOrSwaps]
  simp only [mul_smul, inv_smul_eq_iff]

/-- `T ⊓ g N g⁻¹ = ⊥` when `g N g⁻¹ ≠ N` (`|T|` odd, `|T| ≥ 3`). -/
theorem splitTorus_inf_cj_monomial (hq : 4 ≤ Fintype.card F)
    (hodd : Odd (Nat.card (splitTorus F))) (h3 : 3 ≤ Nat.card (splitTorus F)) {g : PSL(2, F)}
    (hne : conjugateBy g (monomial F) ≠ monomial F) : splitTorus F ⊓ conjugateBy g (monomial F) = ⊥ := by
  refine Subgroup.inf_conjugateBy_eq_bot_of_odd_card hodd (fun x hx hxT => mul_self_of_mem_monomial hq hx hxT) ?_ hne
  intro x hx1 hxT hxT'
  have e : conjugateBy g (splitTorus F) = splitTorus F := by
    have h := conj_splitTorus_eq_of_mem (g := 1) (g' := g) hx1
      (by rw [map_conj_one]; exact hxT) hxT'
    rwa [map_conj_one] at h
  exact monomial_unique hq h3 (e ▸ conjugateBy_mono (splitTorus_le_monomial (F := F)))

/-- `Tp ⊓ g Np g⁻¹ = ⊥` when `g Np g⁻¹ ≠ Np` (`|Tp|` odd, `|Tp| ≥ 3`). -/
theorem nonsplitTorus_inf_cj (hodd : Odd (Nat.card (nonsplitTorus F)))
    (h3 : 3 ≤ Nat.card (nonsplitTorus F)) {g : PSL(2, F)}
    (hne : conjugateBy g (nonsplitNormalizer F) ≠ nonsplitNormalizer F) :
    nonsplitTorus F ⊓ conjugateBy g (nonsplitNormalizer F) = ⊥ := by
  refine Subgroup.inf_conjugateBy_eq_bot_of_odd_card hodd (fun x hx hxT => mul_self_of_mem_nonsplitNormalizer hx hxT) ?_ hne
  intro x hx1 hxT hxT'
  refine nonsplitNormalizer_unique h3 ?_
  -- `Tp ≤ N(⟨x⟩) = g N(⟨x'⟩) g⁻¹ ≤ g Np g⁻¹`
  set x' := g⁻¹ * x * g with hx'
  have hx'T : x' ∈ nonsplitTorus F := mem_conjugateBy.mp hxT'
  have hx'1 : x' ≠ 1 := by
    intro e
    apply hx1
    have : x = g * x' * g⁻¹ := by rw [hx']; group
    rw [this, e]; group
  have hR : Subgroup.zpowers x' ≠ ⊥ := by
    intro e
    apply hx'1
    have : x' ∈ (⊥ : Subgroup PSL(2, F)) := e ▸ Subgroup.mem_zpowers x'
    exact Subgroup.mem_bot.mp this
  have hN := normalizer_le_nonsplitNormalizer
    ((Subgroup.zpowers_le (H := nonsplitTorus F)).mpr hx'T) hR
  have hzx : conjugateBy g (Subgroup.zpowers x') = Subgroup.zpowers x := by
    rw [show conjugateBy g (Subgroup.zpowers x') = Subgroup.zpowers (g * x' * g⁻¹) from
      Subgroup.zpowers_map_conj x' g]
    congr 1
    rw [hx']; group
  have hNx : Subgroup.normalizer (Subgroup.zpowers x : Set PSL(2, F)) ≤
      conjugateBy g (nonsplitNormalizer F) := by
    rw [← hzx, show (Subgroup.normalizer ((conjugateBy g (Subgroup.zpowers x') : Subgroup PSL(2, F)) :
      Set PSL(2, F))) = conjugateBy g (Subgroup.normalizer (Subgroup.zpowers x' : Set PSL(2, F))) from
      Subgroup.normalizer_map_conj _ g]
    exact conjugateBy_mono hN
  intro t ht
  exact hNx (Subgroup.mem_normalizer_zpowers_of_commute (nonsplitTorus_comm ht hxT))

end Field

/-! ### Characteristic `2` -/

section Char2

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

theorem card_even (h2 : ringChar F = 2) : Fintype.card F % 2 = 0 :=
  FiniteField.even_card_iff_char_two.mp h2

theorem gcd_eq_one (h2 : ringChar F = 2) : Nat.gcd 2 (Fintype.card F - 1) = 1 := by
  have he := card_even h2
  have h1 := Fintype.one_lt_card (α := F)
  rw [gcd_two_eq, if_neg (by omega)]

theorem card_splitTorus₂ (h2 : ringChar F = 2) :
    Nat.card (splitTorus F) = Fintype.card F - 1 := by
  have h := card_splitTorus (F := F)
  rwa [gcd_eq_one h2, mul_one] at h

theorem card_borel₂ (h2 : ringChar F = 2) :
    Nat.card (borel F) = Fintype.card F * (Fintype.card F - 1) := by
  have h := card_borel (F := F)
  rwa [gcd_eq_one h2, mul_one] at h

theorem card_monomial₂ (h2 : ringChar F = 2) (hq : 4 ≤ Fintype.card F) :
    Nat.card (monomial F) = 2 * (Fintype.card F - 1) := by
  rw [card_monomial hq, card_splitTorus₂ h2]

theorem card_nonsplitTorus₂ (h2 : ringChar F = 2) :
    Nat.card (nonsplitTorus F) = Fintype.card F + 1 := by
  have h := card_nonsplitTorus (F := F)
  rwa [gcd_eq_one h2, mul_one] at h

theorem card_nonsplitNormalizer₂ (h2 : ringChar F = 2) :
    Nat.card (nonsplitNormalizer F) = 2 * (Fintype.card F + 1) := by
  rw [card_nonsplitNormalizer, card_nonsplitTorus₂ h2]

theorem odd_card_splitTorus (h2 : ringChar F = 2) : Odd (Nat.card (splitTorus F)) := by
  rw [card_splitTorus₂ h2, Nat.odd_iff]
  have := card_even h2
  have h1 := Fintype.one_lt_card (α := F)
  omega

theorem odd_card_nonsplitTorus (h2 : ringChar F = 2) : Odd (Nat.card (nonsplitTorus F)) := by
  rw [card_nonsplitTorus₂ h2, Nat.odd_iff]
  have := card_even h2
  omega

theorem three_le_card_splitTorus (h2 : ringChar F = 2) (hq : 4 ≤ Fintype.card F) :
    3 ≤ Nat.card (splitTorus F) := by
  rw [card_splitTorus₂ h2]; omega

theorem three_le_card_nonsplitTorus (h2 : ringChar F = 2) (hq : 4 ≤ Fintype.card F) :
    3 ≤ Nat.card (nonsplitTorus F) := by
  rw [card_nonsplitTorus₂ h2]; omega

/-! #### Arithmetic of `q ± 1` for `q` even -/

theorem coprime_add_one_sub_one {q : ℕ} (he : q % 2 = 0) (hq : 2 ≤ q) :
    Nat.Coprime (q + 1) (q - 1) := by
  rw [Nat.Coprime, show q + 1 = 2 + (q - 1) by omega, Nat.gcd_add_self_left]
  exact Nat.coprime_two_left.mpr (Nat.odd_iff.mpr (by omega))

theorem coprime_add_one_self (q : ℕ) : Nat.Coprime (q + 1) q := by
  rw [Nat.Coprime, show q + 1 = 1 + q by omega, Nat.gcd_add_self_left, Nat.gcd_one_left]

theorem coprime_add_one_two {q : ℕ} (he : q % 2 = 0) : Nat.Coprime (q + 1) 2 :=
  (Nat.coprime_two_right.mpr (Nat.odd_iff.mpr (by omega)))

/-- `d ∣ m`, `d ∣ 2(q+1)` and `(q+1, m) = 1` give `d ∣ 2`. -/
theorem dvd_two_of_dvd {q m d : ℕ} (hcop : Nat.Coprime (q + 1) m) (h1 : d ∣ m)
    (h2 : d ∣ 2 * (q + 1)) : d ∣ 2 :=
  (Nat.Coprime.coprime_dvd_left h1 hcop.symm).dvd_of_dvd_mul_right h2

/-! #### The rows -/

/-- Admissible two-term intersections for `PSL₂(2ⁿ)`: trivial, a conjugate of `T`, or a
conjugate of `⟨c⟩`. -/
def Good (c : PSL(2, F)) (X : Subgroup PSL(2, F)) : Prop :=
  X = ⊥ ∨ (∃ h : PSL(2, F), X = conjugateBy h (splitTorus F)) ∨
    ∃ h : PSL(2, F), X = conjugateBy h (Subgroup.zpowers c)

theorem Good.conjugateBy {c : PSL(2, F)} {X : Subgroup PSL(2, F)} (hX : Good c X) (a : PSL(2, F)) :
    Good c (conjugateBy a X) := by
  rcases hX with rfl | ⟨h, rfl⟩ | ⟨h, rfl⟩
  · exact Or.inl (Subgroup.map_bot _)
  · exact Or.inr (Or.inl ⟨a * h, by rw [conjugateBy_mul]⟩)
  · exact Or.inr (Or.inr ⟨a * h, by rw [conjugateBy_mul]⟩)

theorem good_of_card_le_two {c : PSL(2, F)} (hc : orderOf c = 2) {X : Subgroup PSL(2, F)}
    (hX : Nat.card X ≤ 2) : Good c X := by
  rcases eq_bot_or_cj_zpowers hc hX with h | ⟨h, hh⟩
  · exact Or.inl h
  · exact Or.inr (Or.inr ⟨h, hh⟩)

theorem good_of_card_dvd_two {c : PSL(2, F)} (hc : orderOf c = 2) {X : Subgroup PSL(2, F)}
    (hX : Nat.card X ∣ 2) : Good c X :=
  good_of_card_le_two hc (Nat.le_of_dvd two_pos hX)

/-- The orders of the members of `Good c X`. -/
theorem Good.card {c : PSL(2, F)} (hc : orderOf c = 2) {X : Subgroup PSL(2, F)} (hX : Good c X) :
    Nat.card X = 1 ∨ Nat.card X = Nat.card (splitTorus F) ∨ Nat.card X = 2 := by
  rcases hX with rfl | ⟨h, rfl⟩ | ⟨h, rfl⟩
  · exact Or.inl Subgroup.card_bot
  · exact Or.inr (Or.inl (card_conjugateBy h _))
  · exact Or.inr (Or.inr (by rw [card_conjugateBy, Nat.card_zpowers, hc]))

/-- **Row `(B, B)`**: `B ⊓ g B g⁻¹` is a conjugate of `T` unless `g B g⁻¹ = B`. -/
theorem good_borel_borel (c : PSL(2, F)) {g : PSL(2, F)} (hne : ¬ borel F ≤ conjugateBy g (borel F)) :
    Good c (borel F ⊓ conjugateBy g (borel F)) := by
  have e : conjugateBy g (borel F) = stabilizer PSL(2, F) (g • (∞ : OnePoint F)) := conj_borel g
  by_cases h : g • (∞ : OnePoint F) = ∞
  · exact absurd (by rw [e, h]; exact le_rfl) hne
  · obtain ⟨k, hk⟩ := stabilizer_inf_stabilizer (Ne.symm h)
    exact Or.inr (Or.inl ⟨k, by rw [e]; exact hk⟩)

/-- **Row `(B, N)`** (all `g`). -/
theorem good_borel_monomial {c : PSL(2, F)} (hc : orderOf c = 2) (hq : 4 ≤ Fintype.card F)
    (g : PSL(2, F)) : Good c (borel F ⊓ conjugateBy g (monomial F)) := by
  set a := g • ((0 : F) : OnePoint F) with ha
  set b := g • (∞ : OnePoint F) with hb
  have hab : a ≠ b := smul_zero_ne_smul_infty g
  have hmem : ∀ x, x ∈ borel F ⊓ conjugateBy g (monomial F) ↔
      x • (∞ : OnePoint F) = ∞ ∧ ((x • a = a ∧ x • b = b) ∨ (x • a = b ∧ x • b = a)) := by
    intro x
    rw [Subgroup.mem_inf, mem_cj_monomial_iff hq]
    rfl
  by_cases hbi : b = ∞
  · -- `X = G_∞ ⊓ G_a`
    have hX : borel F ⊓ conjugateBy g (monomial F) = stabilizer PSL(2, F) (∞ : OnePoint F) ⊓ stabilizer PSL(2, F) a := by
      ext x
      rw [hmem, Subgroup.mem_inf, mem_stabilizer_iff, mem_stabilizer_iff]
      constructor
      · rintro ⟨hi, (⟨h1, -⟩ | ⟨h1, h2⟩)⟩
        · exact ⟨hi, h1⟩
        · exact absurd (show a = b by rw [← h2, hbi, hi]) hab
      · rintro ⟨hi, h1⟩
        exact ⟨hi, Or.inl ⟨h1, by rw [hbi]; exact hi⟩⟩
    obtain ⟨k, hk⟩ := stabilizer_inf_stabilizer (hbi ▸ hab.symm : (∞ : OnePoint F) ≠ a)
    exact Or.inr (Or.inl ⟨k, hX.trans hk⟩)
  by_cases hai : a = ∞
  · have hX : borel F ⊓ conjugateBy g (monomial F) = stabilizer PSL(2, F) (∞ : OnePoint F) ⊓ stabilizer PSL(2, F) b := by
      ext x
      rw [hmem, Subgroup.mem_inf, mem_stabilizer_iff, mem_stabilizer_iff]
      constructor
      · rintro ⟨hi, (⟨-, h1⟩ | ⟨h1, h2⟩)⟩
        · exact ⟨hi, h1⟩
        · exact absurd (show a = b by rw [← h1, hai, hi]) hab
      · rintro ⟨hi, h1⟩
        exact ⟨hi, Or.inl ⟨by rw [hai]; exact hi, h1⟩⟩
    obtain ⟨k, hk⟩ := stabilizer_inf_stabilizer (hai ▸ hab : (∞ : OnePoint F) ≠ b)
    exact Or.inr (Or.inl ⟨k, hX.trans hk⟩)
  · -- `∞ ∉ {a, b}`: every nontrivial element swaps `a, b`, so `|X| ≤ 2`
    have hswap : ∀ x ∈ borel F ⊓ conjugateBy g (monomial F), x ≠ 1 → x • a = b ∧ x • b = a := by
      intro x hx hx1
      obtain ⟨hi, h | h⟩ := (hmem x).mp hx
      · exact absurd (eq_one_of_fix_three (Ne.symm hai) (Ne.symm hbi) hab hi h.1 h.2) hx1
      · exact h
    refine good_of_card_le_two hc (Subgroup.card_le_two_of_unique fun x hx y hy hx1 hy1 => ?_)
    obtain ⟨hxa, hxb⟩ := hswap x hx hx1
    obtain ⟨hya, hyb⟩ := hswap y hy hy1
    have hxi := ((hmem x).mp hx).1
    have hyi := ((hmem y).mp hy).1
    have hz : x⁻¹ * y = 1 := by
      refine eq_one_of_fix_three (Ne.symm hai) (Ne.symm hbi) hab ?_ ?_ ?_
      · rw [mul_smul, hyi, inv_smul_eq_iff, hxi]
      · rw [mul_smul, hya, inv_smul_eq_iff, hxa]
      · rw [mul_smul, hyb, inv_smul_eq_iff, hxb]
    rw [inv_mul_eq_one] at hz
    exact hz

/-- **Row `(N, B)`** (all `g`). -/
theorem good_monomial_borel {c : PSL(2, F)} (hc : orderOf c = 2) (hq : 4 ≤ Fintype.card F)
    (g : PSL(2, F)) : Good c (monomial F ⊓ conjugateBy g (borel F)) := by
  rw [inf_conjugateBy_eq]
  exact (good_borel_monomial hc hq g⁻¹).conjugateBy g

/-- **Row `(N, N)`**: `N ⊓ g N g⁻¹` has order `≤ 2` unless `g N g⁻¹ = N` (`q` even). -/
theorem good_monomial_monomial {c : PSL(2, F)} (hc : orderOf c = 2) (h2 : ringChar F = 2)
    (hq : 4 ≤ Fintype.card F) {g : PSL(2, F)} (hne : ¬ monomial F ≤ conjugateBy g (monomial F)) :
    Good c (monomial F ⊓ conjugateBy g (monomial F)) := by
  have hne' : conjugateBy g (monomial F) ≠ monomial F := fun e => hne e.symm.le
  have hT := splitTorus_inf_cj_monomial hq (odd_card_splitTorus h2)
    (three_le_card_splitTorus h2 hq) hne'
  refine good_of_card_le_two hc (Subgroup.card_le_two_of_inf_eq_bot (A := splitTorus F) (w := weyl F)
    (fun x hx => (mem_monomial_iff' hq).mp hx) inf_le_left ?_)
  rw [eq_bot_iff, ← hT]
  exact fun x hx => ⟨hx.2, hx.1.2⟩

/-- **Row `(Np, Np)`**: `Np ⊓ g Np g⁻¹` has order `≤ 2` unless `g Np g⁻¹ = Np` (`q` even). -/
theorem good_nonsplit_nonsplit {c : PSL(2, F)} (hc : orderOf c = 2) (h2 : ringChar F = 2)
    (hq : 4 ≤ Fintype.card F) {g : PSL(2, F)}
    (hne : ¬ nonsplitNormalizer F ≤ conjugateBy g (nonsplitNormalizer F)) :
    Good c (nonsplitNormalizer F ⊓ conjugateBy g (nonsplitNormalizer F)) := by
  have hne' : conjugateBy g (nonsplitNormalizer F) ≠ nonsplitNormalizer F := fun e => hne e.symm.le
  have hT := nonsplitTorus_inf_cj (odd_card_nonsplitTorus h2)
    (three_le_card_nonsplitTorus h2 hq) hne'
  refine good_of_card_le_two hc (Subgroup.card_le_two_of_inf_eq_bot (A := nonsplitTorus F) (w := nsW F)
    (fun x hx => mem_nonsplitNormalizer_iff.mp hx) inf_le_left ?_)
  rw [eq_bot_iff, ← hT]
  exact fun x hx => ⟨hx.2, hx.1.2⟩

/-- **Rows involving `Np` and another type**: if `|H|` divides `m` with `(q+1, m) = 1`, then
`H ⊓ g Np g⁻¹` and `Np ⊓ g H g⁻¹` have order dividing `2`. -/
theorem card_inf_dvd_two (h2 : ringChar F = 2) {m : ℕ}
    (hcop : Nat.Coprime (Fintype.card F + 1) m) {H : Subgroup PSL(2, F)} (hH : Nat.card H ∣ m)
    (g : PSL(2, F)) :
    Nat.card (H ⊓ conjugateBy g (nonsplitNormalizer F) : Subgroup PSL(2, F)) ∣ 2 ∧
      Nat.card (nonsplitNormalizer F ⊓ conjugateBy g H : Subgroup PSL(2, F)) ∣ 2 := by
  constructor
  · refine dvd_two_of_dvd hcop ((Subgroup.card_dvd_of_le inf_le_left).trans hH) ?_
    rw [← card_nonsplitNormalizer₂ h2, ← card_conjugateBy g (nonsplitNormalizer F)]
    exact Subgroup.card_dvd_of_le inf_le_right
  · refine dvd_two_of_dvd hcop ?_ ?_
    · rw [← card_conjugateBy g H] at hH
      exact (Subgroup.card_dvd_of_le inf_le_right).trans hH
    · rw [← card_nonsplitNormalizer₂ h2]
      exact Subgroup.card_dvd_of_le inf_le_left

/-! #### Candidate rows for `T` -/

/-- `T ⊓ g B g⁻¹ = ⊥` unless `T ≤ g B g⁻¹`. -/
theorem splitTorus_inf_cj_borel {g : PSL(2, F)} (hne : ¬ splitTorus F ≤ conjugateBy g (borel F)) :
    splitTorus F ⊓ conjugateBy g (borel F) = ⊥ := by
  have e : conjugateBy g (borel F) = stabilizer PSL(2, F) (g • (∞ : OnePoint F)) := conj_borel g
  rw [e] at hne ⊢
  have hi : g • (∞ : OnePoint F) ≠ ∞ := fun h => hne (by rw [h]; exact splitTorus_le_borel)
  have h0 : g • (∞ : OnePoint F) ≠ ((0 : F) : OnePoint F) := fun h =>
    hne (by rw [h]; exact inf_le_right)
  rw [eq_bot_iff]
  rintro x ⟨⟨hxi, hx0⟩, hxb⟩
  exact eq_one_of_fix_three (coe_ne_infty 0) (Ne.symm h0) (Ne.symm hi) hx0 hxi hxb

/-- `T ⊓ g Np g⁻¹ = ⊥` (`q` even: `(q-1, 2(q+1)) = 1`). -/
theorem splitTorus_inf_cj_nonsplit (h2 : ringChar F = 2) (g : PSL(2, F)) :
    splitTorus F ⊓ conjugateBy g (nonsplitNormalizer F) = ⊥ := by
  have he := card_even h2
  have h1 := Fintype.one_lt_card (α := F)
  have hT := card_splitTorus₂ h2 (F := F)
  have hd := (card_inf_dvd_two h2 (coprime_add_one_sub_one he h1) (H := splitTorus F)
    (by rw [hT]) g).1
  have hd' : Nat.card (splitTorus F ⊓ conjugateBy g (nonsplitNormalizer F) : Subgroup PSL(2, F)) ∣
      Fintype.card F - 1 := hT ▸ Subgroup.card_dvd_of_le inf_le_left
  rw [← Subgroup.card_eq_one]
  rcases (Nat.dvd_prime Nat.prime_two).mp hd with h | h
  · exact h
  · rw [h] at hd'
    omega

end Char2

end PSL2.Inter

end
