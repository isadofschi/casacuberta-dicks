/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.OddRows
import CDCompact.FiniteSimpleGroups.PSL2.Data.Even

/-!
# `PSL2OddData`, part 1: the frame `W, c, Y` and small intersections

`Frame F W c y` collects the facts about the Klein four group `W = {1, c, w, cw}`,
`Tet = N(W)` (order `12`) and an element `y ∈ Tet` of order `3` (`Y = ⟨y⟩`) used in the
construction of `PSL2OddData` for `PSL₂(F)`, `|F| = q ≡ ±3 (8)`, `q ≥ 11`. `exists_frame`
produces one.

`Good W Y c X` says that `X` is trivial or conjugate to one of the candidates `T, W, Y, ⟨c⟩`.
Small subgroups are good (`good_of_card_le_two`, `good_of_card_four`), and so is every proper
subgroup of a conjugate of `Tet` (`good_of_le_cj_tet`).
-/

open Subgroup (card_conjugateBy conjugateBy conjugateBy_conjugateBy_inv conjugateBy_inv_conjugateBy conjugateBy_mono conjugateBy_mul)
open MulAction OnePoint
open scoped MatrixGroups
open CDCompact.OSExamples
open PSL2

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.PSL2Odd

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

/-- The frame `W, c, y` (`Tet = N(W)`, `Y = ⟨y⟩`) for `q ≡ ±3 (8)`, `q ≥ 11`. -/
structure Frame (F : Type) [Field F] [Fintype F] [DecidableEq F] (W : Subgroup PSL(2, F))
    (c y : PSL(2, F)) : Prop where
  hq : 11 ≤ Fintype.card F
  h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5
  hW4 : Nat.card W = 4
  hcW : c ∈ W
  hc : orderOf c = 2
  hWD : W ≤ dplus F
  hNc : Subgroup.normalizer (Subgroup.zpowers c : Set PSL(2, F)) = dplus F
  h12 : Nat.card (Subgroup.normalizer (W : Set PSL(2, F))) = 12
  hDW : dplus F ⊓ Subgroup.normalizer (W : Set PSL(2, F)) = W
  hDWk : ∀ L : Subgroup PSL(2, F), L ≤ dplus F → (∃ g : PSL(2, F), L = conjugateBy g W) →
    ∃ x ∈ dplus F, conjugateBy x W = L
  hTetU : ∀ g : PSL(2, F), W ≤ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) →
    conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) = Subgroup.normalizer (W : Set PSL(2, F))
  hWsq : ∀ x ∈ W, x * x = 1
  hWcomm : ∀ x ∈ W, ∀ z ∈ W, x * z = z * x
  hcent : ∀ x ∈ W, x ≠ 1 → ∀ z ∈ Subgroup.normalizer (W : Set PSL(2, F)), z * x = x * z → z ∈ W
  hyT : y ∈ Subgroup.normalizer (W : Set PSL(2, F))
  hy : orderOf y = 3

theorem exists_frame (hq : 11 ≤ Fintype.card F)
    (h8 : Fintype.card F % 8 = 3 ∨ Fintype.card F % 8 = 5) :
    ∃ (W : Subgroup PSL(2, F)) (c y : PSL(2, F)), Frame F W c y := by
  obtain ⟨c, w, hcc, hww, hcw, hc1, hw1, hcw1, hc, hWD, hNc, h12, hDW, hDWk, hTetU⟩ :=
    klein_frame (by omega) h8
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨y, hy⟩ := exists_prime_orderOf_dvd_card'
    (G := Subgroup.normalizer ((Subgroup.klein c w hcc hww hcw : Subgroup PSL(2, F)) : Set PSL(2, F))) 3
    (by rw [h12]; norm_num)
  refine ⟨Subgroup.klein c w hcc hww hcw, c, y, hq, h8, Subgroup.card_klein hc1 hw1 hcw1, Subgroup.left_mem_klein, hc, hWD,
    hNc, h12, hDW, hDWk, hTetU, fun x hx => Subgroup.mul_self_of_mem_klein hx,
    fun x hx z hz => Subgroup.klein_comm hx hz, klein_cent h8 hc1 hw1 hcw1 (by rw [hNc, hDW]), y.2,
    by rw [Subgroup.orderOf_coe, hy]⟩

/-! ### Basic facts -/

section Basic

variable {W : Subgroup PSL(2, F)} {c y : PSL(2, F)} (H : Frame F W c y)
include H

theorem Frame.hq4 : 4 ≤ Fintype.card F := by have := H.hq; omega

theorem Frame.cardT : 2 * Nat.card (splitTorus F) = Fintype.card F - 1 :=
  two_mul_card_splitTorus H.h8

theorem Frame.cardTp : 2 * Nat.card (nonsplitTorus F) = Fintype.card F + 1 :=
  two_mul_card_nonsplitTorus H.h8

theorem Frame.five_le_T : 5 ≤ Nat.card (splitTorus F) := by
  have := H.cardT; have := H.hq; omega

theorem Frame.six_le_Tp : 6 ≤ Nat.card (nonsplitTorus F) := by
  have := H.cardTp; have := H.hq; omega

theorem Frame.cardB : 2 * Nat.card (borel F) = Fintype.card F * (Fintype.card F - 1) := by
  rw [card_borel_eq, ← H.cardT]; ring

theorem Frame.cardN : Nat.card (monomial F) = Fintype.card F - 1 := by
  rw [card_monomial H.hq4, H.cardT]

theorem Frame.cardNp : Nat.card (nonsplitNormalizer F) = Fintype.card F + 1 := by
  rw [card_nonsplitNormalizer, H.cardTp]

theorem Frame.cardY : Nat.card (Subgroup.zpowers y) = 3 := by rw [Nat.card_zpowers, H.hy]

theorem Frame.c_ne_one : c ≠ 1 := by
  intro h; have := H.hc; rw [h, orderOf_one] at this; omega

theorem Frame.y_ne_one : y ≠ 1 := by
  intro h; have := H.hy; rw [h, orderOf_one] at this; omega

theorem Frame.not8 : ¬ 8 ∣ Nat.card PSL(2, F) := not_eight_dvd_card_PSL H.h8

theorem Frame.Y_le_tet : Subgroup.zpowers y ≤ Subgroup.normalizer (W : Set PSL(2, F)) :=
  (Subgroup.zpowers_le).mpr H.hyT

theorem Frame.card_tet_cj (g : PSL(2, F)) :
    Nat.card (conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F)))) = 12 := by
  rw [card_conjugateBy, H.h12]

theorem Frame.card_ne_six {X : Subgroup PSL(2, F)}
    (hX : X ≤ Subgroup.normalizer (W : Set PSL(2, F))) : Nat.card X ≠ 6 :=
  Subgroup.card_ne_six_of_le_normalizer H.hW4 H.h12 H.hcent hX

theorem Frame.card_ne_six_cj {X : Subgroup PSL(2, F)} {g : PSL(2, F)}
    (hX : X ≤ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F)))) : Nat.card X ≠ 6 := by
  rw [← card_conjugateBy g⁻¹ X]
  refine H.card_ne_six ?_
  have := conjugateBy_mono (g := g⁻¹) hX
  rwa [conjugateBy_inv_conjugateBy] at this

/-- `T` lies in no conjugate of `Tet`. -/
theorem Frame.T_not_le_tet (g : PSL(2, F)) :
    ¬ splitTorus F ≤ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) := by
  intro hle
  have hd : Nat.card (splitTorus F) ∣ 12 := H.card_tet_cj g ▸ Subgroup.card_dvd_of_le hle
  have h6 := H.card_ne_six_cj hle
  have h5 := H.five_le_T
  have hT := H.cardT
  have h8 := H.h8
  have hle12 := Nat.le_of_dvd (by norm_num) hd
  interval_cases h : Nat.card (splitTorus F) <;> omega

/-- `Tp` lies in no conjugate of `Tet`. -/
theorem Frame.Tp_not_le_tet (g : PSL(2, F)) :
    ¬ nonsplitTorus F ≤ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))) := by
  intro hle
  have hd : Nat.card (nonsplitTorus F) ∣ 12 := H.card_tet_cj g ▸ Subgroup.card_dvd_of_le hle
  have h6 := H.card_ne_six_cj hle
  have h5 := H.six_le_Tp
  have hT := H.cardTp
  have h8 := H.h8
  have hle12 := Nat.le_of_dvd (by norm_num) hd
  interval_cases h : Nat.card (nonsplitTorus F) <;> omega

end Basic

/-! ### Good subgroups -/

/-- `X` is trivial or conjugate to a candidate `T, W, Y, ⟨c⟩`. -/
def Good (W Y : Subgroup PSL(2, F)) (c : PSL(2, F)) (X : Subgroup PSL(2, F)) : Prop :=
  X = ⊥ ∨ ∃ (j : Fin 4) (g : PSL(2, F)), X = conjugateBy g (oddCands (splitTorus F) W Y c j)

theorem Good.conj {W Y : Subgroup PSL(2, F)} {c : PSL(2, F)} {X : Subgroup PSL(2, F)}
    (hX : Good W Y c X) (a : PSL(2, F)) : Good W Y c (conjugateBy a X) := by
  rcases hX with rfl | ⟨j, g, rfl⟩
  · exact Or.inl (Subgroup.conjugateBy_bot a)
  · exact Or.inr ⟨j, a * g, by rw [conjugateBy_mul]⟩

theorem Good.of_cj {W Y : Subgroup PSL(2, F)} {c : PSL(2, F)} {X : Subgroup PSL(2, F)}
    {a : PSL(2, F)} (hX : Good W Y c (conjugateBy a X)) : Good W Y c X := by
  have := hX.conj a⁻¹
  rwa [conjugateBy_inv_conjugateBy] at this

section Small

variable {W : Subgroup PSL(2, F)} {c y : PSL(2, F)} (H : Frame F W c y)
include H

theorem good_of_card_le_two {X : Subgroup PSL(2, F)} (hX : Nat.card X ≤ 2) :
    Good W (Subgroup.zpowers y) c X := by
  rcases Inter.eq_bot_or_cj_zpowers H.hc hX with h | ⟨h, hh⟩
  · exact Or.inl h
  · exact Or.inr ⟨3, h, hh⟩

theorem good_of_card_four {X : Subgroup PSL(2, F)} (hX : Nat.card X = 4) :
    Good W (Subgroup.zpowers y) c X := by
  obtain ⟨g, hg⟩ := Subgroup.exists_conj_of_card_four H.not8 H.hW4 hX
  exact Or.inr ⟨1, g, hg⟩

/-- Proper subgroups of `Tet` are good. -/
theorem good_of_le_tet {X : Subgroup PSL(2, F)}
    (hX : X ≤ Subgroup.normalizer (W : Set PSL(2, F)))
    (hne : X ≠ Subgroup.normalizer (W : Set PSL(2, F))) : Good W (Subgroup.zpowers y) c X := by
  have hd : Nat.card X ∣ 12 := H.h12 ▸ Subgroup.card_dvd_of_le hX
  have h6 := H.card_ne_six hX
  have h12 : Nat.card X ≠ 12 := fun h => hne (Subgroup.eq_of_le_of_card_ge hX (by rw [h, H.h12]))
  have hle := Nat.le_of_dvd (by norm_num) hd
  have hpos : 0 < Nat.card X := Nat.card_pos
  by_cases h2 : Nat.card X ≤ 2
  · exact good_of_card_le_two H h2
  by_cases h4 : Nat.card X = 4
  · exact good_of_card_four H h4
  have h3 : Nat.card X = 3 := by
    interval_cases h : Nat.card X <;> first | rfl | omega
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨x, -, hx⟩ := Subgroup.exists_conj_of_card_prime_in (p := 3)
    (D := Subgroup.normalizer (W : Set PSL(2, F))) (by rw [H.h12]; norm_num) H.Y_le_tet hX
    H.cardY h3
  exact Or.inr ⟨2, x, hx⟩

/-- Proper subgroups of a conjugate of `Tet` are good. -/
theorem good_of_le_cj_tet {X : Subgroup PSL(2, F)} {g : PSL(2, F)}
    (hX : X ≤ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F))))
    (hne : X ≠ conjugateBy g (Subgroup.normalizer (W : Set PSL(2, F)))) :
    Good W (Subgroup.zpowers y) c X := by
  refine Good.of_cj (a := g⁻¹) (good_of_le_tet H ?_ ?_)
  · have := conjugateBy_mono (g := g⁻¹) hX
    rwa [conjugateBy_inv_conjugateBy] at this
  · intro h
    apply hne
    rw [← h, conjugateBy_conjugateBy_inv g X]

end Small

end CDCompact.PSL2Odd
