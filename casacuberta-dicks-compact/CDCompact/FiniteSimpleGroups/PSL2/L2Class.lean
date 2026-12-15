/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.L2Basic
import TauCeti.RepresentationTheory.CharacterTable.Solvable
import CDCompact.Shared.GroupTheory.Subgroup.Card
import CDCompact.Shared.GroupTheory.Solvable

/-!
# Consequences of `L2Data` used in [OS02, Lemma 6.1]

* `B = S ⋊ T`, `N`, `Np` are solvable, with `|B| = |S||T|`, `|N| = 2|T|`, `|Np| = 2|Tp|`;
* the order of `G` (`card_G_cases`).

`L2Data.nonsolvable_member` (under the hypothesis of [OS02, Lemma 6.1], every nonsolvable member of
a separating family is `A₅`) is [OS02] material: `OS/S6/L2Families.lean`.
-/

open scoped MatrixGroups
open TauCeti

namespace CDCompact.RankOne

section General

variable {G : Type} [Group G]

lemma l2Delta_pos (q : ℕ) (b : Bool) : 0 < l2Delta q b := by
  unfold l2Delta
  split
  · norm_num
  · exact Nat.gcd_pos_of_pos_left _ (by norm_num)

lemma l2Delta_odd_false {q : ℕ} (hq : Odd q) : l2Delta q false = 2 := by
  unfold l2Delta
  simp only [Bool.false_eq_true, ↓reduceIte]
  obtain ⟨r, rfl⟩ := hq
  rw [show 2 * r + 1 - 1 = 2 * r by omega, Nat.gcd_mul_right_right]

end General

namespace L2Data

variable {G : Type} [Group G] [Finite G] {p k : ℕ} [Fact p.Prime] {pgl : Bool}
  (D : L2Data G p k pgl)
include D

lemma k_ne_zero : k ≠ 0 := by
  rintro rfl
  have := D.four_le
  simp at this

lemma card_B_eq : Nat.card D.B = Nat.card D.S * Nat.card D.T :=
  Nat.eq_of_mul_eq_mul_right (l2Delta_pos (p ^ k) pgl)
    (by rw [D.card_B, mul_assoc, D.card_T, D.card_S])

lemma card_N_eq : Nat.card D.N = 2 * Nat.card D.T :=
  Nat.eq_of_mul_eq_mul_right (l2Delta_pos (p ^ k) pgl)
    (by rw [D.card_N, mul_assoc, D.card_T])

lemma card_Np_eq : Nat.card D.Np = 2 * Nat.card D.Tp :=
  Nat.eq_of_mul_eq_mul_right (l2Delta_pos (p ^ k) pgl)
    (by rw [D.card_Np, mul_assoc, D.card_Tp])

lemma Np_solvable : Group.IsSolvable D.Np := by
  refine Subgroup.isSolvable_of_le_normalizer D.Tp_le_Np (by rw [D.normalizer_Tp])
    (by haveI := D.Tp_cyclic; infer_instance) fun _ => ?_
  apply Group.isSolvable_of_prime_card
  have hc := Subgroup.card_quotient_subgroupOf_mul_card (A := D.Np) D.Tp_le_Np
  rw [card_Np_eq D] at hc
  rw [Nat.eq_of_mul_eq_mul_right Nat.card_pos hc]
  exact Nat.prime_two

/-- The order of `G`, through the isomorphism with `PSL₂` resp. `PGL₂`. -/
lemma card_G_cases (hp2 : p ≠ 2) :
    (pgl = false ∧ Nat.card G * 2 = p ^ k * (p ^ (2 * k) - 1)) ∨
    (pgl = true ∧ Nat.card G = p ^ k * (p ^ (2 * k) - 1)) := by
  cases pgl with
  | false =>
    obtain ⟨e⟩ := D.iso_psl rfl
    exact Or.inl ⟨rfl, by rw [Nat.card_congr e.toEquiv, card_PSL2_GF p hp2 k (k_ne_zero D)]⟩
  | true =>
    obtain ⟨e⟩ := D.iso_pgl rfl
    exact Or.inr ⟨rfl, by rw [Nat.card_congr e.toEquiv, card_PGL2_GF p k (k_ne_zero D)]⟩


end L2Data

end CDCompact.RankOne
