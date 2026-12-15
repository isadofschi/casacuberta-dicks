/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma62Core
import CDCompact.Shared.GroupTheory.Subgroup.Basic

/-!
# [OS02, Lemma 6.2]: the counting inequality

`countIneq_of_orders`: for `K = A ⊓ B ⊓ N` with `|A ⊓ B| = rAB |K|`, `|A ⊓ N| = rAN |K|`,
`|B ⊓ N| = rBN |K|`, `|N| = rN |K|`, the integral counting inequality of [OS02, Lemma 5.2]
(`Coset.CountIneq`, for the pulled-back triple) holds if `(a1)`
`1/rAB + 1/rAN + 1/rBN < 1` or the exceptional pattern `(a2)` `(5, 2, 3, 6)` holds.
-/

open CDCompact CDCompact.OS5

namespace CDCompact.RankOne

variable {G : Type} [Group G] [Finite G]

private lemma index_arith (x iA iB iN iBN iAN iAB iKG rAB rAN rBN rN : ℕ) (hx : 0 < x)
    (h1 : x = rAB * iAB) (h2 : x = rAN * iAN) (h3 : x = rBN * iBN) (h4 : x = rN * iN)
    (hKG : iKG ≤ iA)
    (harith : rAN * rBN + rAB * rBN + rAB * rAN < rAB * rAN * rBN ∨
      (rAB = 5 ∧ rAN = 2 ∧ rBN = 3 ∧ rN = 6)) :
    iBN + iAN + iAB + iKG < x + (iA + iB + iN) := by
  rcases harith with h | ⟨e1, e2, e3, e4⟩
  · have e1 : iAB * (rAB * rAN * rBN) = x * (rAN * rBN) := by rw [h1]; ring
    have e2 : iAN * (rAB * rAN * rBN) = x * (rAB * rBN) := by rw [h2]; ring
    have e3 : iBN * (rAB * rAN * rBN) = x * (rAB * rAN) := by rw [h3]; ring
    have : (iAB + iAN + iBN) * (rAB * rAN * rBN) < x * (rAB * rAN * rBN) := by
      have : (iAB + iAN + iBN) * (rAB * rAN * rBN) =
          x * (rAN * rBN + rAB * rBN + rAB * rAN) := by
        rw [add_mul, add_mul, e1, e2, e3]; ring
      rw [this]
      exact Nat.mul_lt_mul_of_pos_left h hx
    have := Nat.lt_of_mul_lt_mul_right this
    omega
  · subst e1 e2 e3 e4
    omega

/-- The counting inequality for the pulled-back triple, from orders. -/
theorem countIneq_of_orders (σ : G ≃* G) (A B N : Subgroup G) (rAB rAN rBN rN : ℕ)
    (hAB : Nat.card (A ⊓ B : Subgroup G) = rAB * Nat.card (A ⊓ B ⊓ N : Subgroup G))
    (hAN : Nat.card (A ⊓ N : Subgroup G) = rAN * Nat.card (A ⊓ B ⊓ N : Subgroup G))
    (hBN : Nat.card (B ⊓ N : Subgroup G) = rBN * Nat.card (A ⊓ B ⊓ N : Subgroup G))
    (hN : Nat.card N = rN * Nat.card (A ⊓ B ⊓ N : Subgroup G))
    (harith : rAN * rBN + rAB * rBN + rAB * rAN < rAB * rAN * rBN ∨
      (rAB = 5 ∧ rAN = 2 ∧ rBN = 3 ∧ rN = 6)) :
    Coset.CountIneq (Kc (pb σ A) (pb σ B) (pb σ N)) := by
  have hKA : (A ⊓ B ⊓ N) ≤ A⊓B := inf_le_left
  have hKAB : (A ⊓ B ⊓ N) ≤ A ⊓ N := le_inf (inf_le_left.trans inf_le_left) inf_le_right
  have hKBN : (A ⊓ B ⊓ N) ≤ B ⊓ N := le_inf (inf_le_left.trans inf_le_right) inf_le_right
  have hKN : (A ⊓ B ⊓ N) ≤ N := inf_le_right
  have i1 := Subgroup.index_eq_mul_index_of_card_eq_mul_card hAB
  have i2 := Subgroup.index_eq_mul_index_of_card_eq_mul_card hAN
  have i3 := Subgroup.index_eq_mul_index_of_card_eq_mul_card hBN
  have i4 := Subgroup.index_eq_mul_index_of_card_eq_mul_card hN
  have hKG : (A ⊔ B ⊔ N).index ≤ A.index :=
    Nat.le_of_dvd Subgroup.index_pos
      (Subgroup.index_dvd_of_le (le_sup_left.trans le_sup_left))
  have hx : 0 < (A ⊓ B ⊓ N).index := Subgroup.index_pos
  have key := index_arith (A ⊓ B ⊓ N).index A.index B.index N.index (B ⊓ N).index (A ⊓ N).index
    (A ⊓ B).index (A ⊔ B ⊔ N).index rAB rAN rBN rN hx i1 i2 i3 i4 hKG harith
  show (pb σ A ⊓ pb σ B ⊓ pb σ N).index + ((pb σ A).index + (pb σ B).index + (pb σ N).index) >
    (pb σ B ⊓ pb σ N).index + (pb σ A ⊓ pb σ N).index + (pb σ A ⊓ pb σ B).index +
      (pb σ A ⊔ pb σ B ⊔ pb σ N).index
  simp only [← pb_inf, ← pb_sup, index_pb]
  omega

end CDCompact.RankOne
