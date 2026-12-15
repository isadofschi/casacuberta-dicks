/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.Transitivity
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Mathieu.TwentyFour.Order

/-!
# `M24` is `5`-transitive

The tables and the transversal lists below are copied verbatim from TauCeti
(`TauCeti/GroupTheory/SpecificGroups/CFSG/Sporadic/Mathieu/TwentyFour/Order.lean`), where they are `private`; TauCeti uses them to compute `card_M24` by sifting. Their
memberships in `M24` are re-checked here (words in the ATLAS generators). `coverCheck` then shows
that the lists of level `i < 5` fix `0, …, i - 1` and move `i` onto every other point, which gives
`5`-transitivity (`CDCompact.Mathieu.isMultiplyPretransitive_of_coverCheck`).
-/

namespace CDCompact.Mathieu.D24

open TauCeti.Sporadic Equiv MulAction

/-- The generator `M24.a`, given by its table of images; it is an involution. -/
def aTable : Equiv.Perm (Fin 24) where
  toFun := ![3, 6, 16, 0, 12, 8, 1, 14, 5, 18, 17, 20, 4, 15, 7, 13, 2, 10, 9, 23, 11, 22, 21, 19]
  invFun := ![3, 6, 16, 0, 12, 8, 1, 14, 5, 18, 17, 20, 4, 15, 7, 13, 2, 10, 9, 23, 11, 22, 21, 19]
  left_inv := by decide
  right_inv := by decide

/-- The generator `M24.b`, given by its tables of images and inverse images. -/
def bTable : Equiv.Perm (Fin 24) where
  toFun := ![3, 20, 8, 5, 17, 0, 6, 7, 14, 4, 10, 11, 16, 1, 2, 12, 15, 9, 23, 19, 13, 21, 18, 22]
  invFun := ![5, 13, 14, 0, 9, 3, 6, 7, 2, 17, 10, 11, 15, 20, 8, 16, 12, 4, 22, 19, 1, 21, 23, 18]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0`, given by its tables of images and inverse images;
by `g1_eq` it is a word in the ATLAS generators. -/
def g1 : Equiv.Perm (Fin 24) where
  toFun := ![0, 6, 12, 5, 15, 2, 13, 8, 3, 22, 4, 1, 9, 16, 7, 20, 14, 10, 17, 18, 11, 23, 21, 19]
  invFun := ![0, 11, 5, 8, 10, 3, 1, 14, 7, 12, 17, 20, 2, 6, 16, 4, 13, 18, 19, 23, 15, 22, 9, 21]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0`, given by its tables of images and inverse images;
by `h1_eq` it is a word in the ATLAS generators. -/
def h1 : Equiv.Perm (Fin 24) where
  toFun := ![0, 3, 11, 15, 5, 8, 2, 19, 4, 9, 12, 6, 23, 7, 18, 1, 16, 17, 22, 13, 20, 21, 14, 10]
  invFun := ![0, 15, 6, 1, 8, 4, 11, 13, 5, 9, 23, 2, 10, 19, 22, 3, 16, 17, 14, 7, 20, 21, 18, 12]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1`, given by its tables of images and inverse images;
by `g2_eq` it is a word in the tables of the previous level. -/
def g2 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 6, 11, 20, 22, 15, 5, 9, 13, 3, 8, 10, 17, 16, 7, 4, 21, 14, 23, 2, 19, 18, 12]
  invFun := ![0, 1, 20, 10, 16, 7, 2, 15, 11, 8, 12, 3, 23, 9, 18, 6, 14, 13, 22, 21, 4, 17, 5, 19]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1`, given by its tables of images and inverse images;
by `h2_eq` it is a word in the tables of the previous level. -/
def h2 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 13, 22, 17, 6, 18, 4, 9, 3, 7, 16, 19, 5, 21, 14, 8, 20, 11, 10, 23, 12, 2, 15]
  invFun := ![0, 1, 22, 9, 7, 13, 5, 10, 16, 8, 19, 18, 21, 2, 15, 23, 11, 4, 6, 12, 17, 14, 3, 20]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1, 2`, given by its tables of images and inverse images;
by `g3_eq` it is a word in the tables of the previous level. -/
def g3 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 2, 5, 20, 19, 22, 11, 17, 3, 4, 15, 12, 10, 21, 6, 14, 16, 13, 23, 18, 8, 7, 9]
  invFun := ![0, 1, 2, 9, 10, 3, 15, 22, 21, 23, 13, 7, 12, 18, 16, 11, 17, 8, 20, 5, 4, 14, 6, 19]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1, 2`, given by its tables of images and inverse images;
by `h3_eq` it is a word in the tables of the previous level. -/
def h3 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 2, 21, 20, 14, 11, 13, 7, 4, 19, 16, 23, 22, 9, 15, 3, 8, 10, 12, 5, 6, 17, 18]
  invFun := ![0, 1, 2, 16, 9, 20, 21, 8, 17, 14, 18, 6, 19, 7, 5, 15, 11, 22, 23, 10, 4, 3, 13, 12]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1, 2, 3`, given by its tables of images and inverse images;
by `g4_eq` it is a word in the tables of the previous level. -/
def g4 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 2, 3, 12, 21, 17, 11, 22, 5, 14, 18, 8, 9, 6, 7, 13, 20, 23, 4, 10, 16, 19, 15]
  invFun := ![0, 1, 2, 3, 19, 9, 14, 15, 12, 13, 20, 7, 4, 16, 10, 23, 21, 6, 11, 22, 17, 5, 8, 18]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1, 2, 3`, given by its tables of images and inverse images;
by `h4_eq` it is a word in the tables of the previous level. -/
def h4 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 2, 3, 20, 23, 13, 15, 14, 12, 18, 10, 5, 11, 17, 22, 21, 16, 6, 9, 7, 8, 4, 19]
  invFun := ![0, 1, 2, 3, 22, 12, 18, 20, 21, 19, 11, 13, 9, 6, 8, 7, 17, 14, 10, 23, 4, 16, 15, 5]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1, 2, 3, 4`, given by its tables of images and inverse images;
by `g5_eq` it is a word in the tables of the previous level. -/
def g5 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 2, 3, 4, 9, 21, 19, 18, 20, 23, 8, 15, 12, 14, 13, 10, 7, 11, 17, 5, 22, 6, 16]
  invFun := ![0, 1, 2, 3, 4, 20, 22, 17, 11, 5, 16, 18, 13, 15, 14, 12, 23, 19, 8, 7, 9, 6, 21, 10]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1, 2, 3, 4`, given by its tables of images and inverse images;
by `h5_eq` it is a word in the tables of the previous level. -/
def h5 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 2, 3, 4, 6, 19, 21, 20, 18, 23, 7, 14, 13, 15, 12, 10, 8, 22, 5, 17, 11, 9, 16]
  invFun := ![0, 1, 2, 3, 4, 19, 5, 11, 17, 22, 16, 21, 15, 13, 12, 14, 23, 20, 9, 6, 8, 7, 18, 10]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1, 2, 3, 4`, given by its tables of images and inverse images;
by `k5_eq` it is a word in the tables of the previous level. -/
def k5 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 2, 3, 4, 11, 14, 15, 12, 13, 23, 17, 19, 18, 21, 20, 10, 5, 9, 8, 7, 6, 22, 16]
  invFun := ![0, 1, 2, 3, 4, 17, 21, 20, 19, 18, 16, 5, 8, 9, 6, 7, 23, 11, 13, 12, 15, 14, 22, 10]
  left_inv := by decide
  right_inv := by decide

/-- A permutation of `M24` fixing `0, 1, 2, 3, 4, 5`, given by its tables of images and inverse
images; by `g6_eq` it is a word in the tables of the previous level. -/
def g6 : Equiv.Perm (Fin 24) where
  toFun := ![0, 1, 2, 3, 4, 5, 19, 18, 21, 20, 16, 17, 7, 6, 9, 8, 23, 22, 12, 13, 14, 15, 11, 10]
  invFun := ![0, 1, 2, 3, 4, 5, 13, 12, 15, 14, 23, 22, 18, 19, 20, 21, 10, 11, 7, 6, 9, 8, 17, 16]
  left_inv := by decide
  right_inv := by decide

theorem g1_eq : g1 = bTable⁻¹ * aTable := by
  decide +kernel

theorem h1_eq : h1 = bTable * aTable * bTable * aTable * bTable * aTable * bTable * aTable *
    bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable⁻¹ *
    aTable * bTable⁻¹ * aTable * bTable⁻¹ := by
  decide +kernel

theorem g2_eq : g2 = h1 * g1 * h1 * g1⁻¹ * h1 := by
  decide +kernel

theorem h2_eq : h2 = g1⁻¹ * g1⁻¹ * h1 * g1⁻¹ * h1 * g1 * g1 * g1 * g1 := by
  decide +kernel

theorem g3_eq : g3 = g2 * h2 * g2⁻¹ * h2 * h2 * g2 * g2 := by
  decide +kernel

theorem h3_eq : h3 = g2 * g2 * g2 * h2 * h2 * h2 * g2 := by
  decide +kernel

theorem g4_eq : g4 = h3⁻¹ * h3⁻¹ * g3⁻¹ * g3⁻¹ * h3 * g3 * h3 := by
  decide +kernel

theorem h4_eq : h4 = h3 * h3 * g3⁻¹ * g3⁻¹ * h3 * h3 := by
  decide +kernel

theorem g5_eq : g5 = g4⁻¹ * h4 * h4 * g4⁻¹ := by
  decide +kernel

theorem h5_eq : h5 = g4⁻¹ * h4 * g4 * h4 * g4⁻¹ * g4⁻¹ * h4 := by
  decide +kernel

theorem k5_eq : k5 = h4⁻¹ * g4⁻¹ * h4 * g4⁻¹ * g4⁻¹ * h4⁻¹ * g4⁻¹ := by
  decide +kernel

theorem g6_eq : g6 = g5 * h5 * h5 * k5⁻¹ := by
  decide +kernel

theorem aTable_eq : aTable = M24.a := by decide +kernel

theorem bTable_eq : bTable = M24.b := by decide +kernel

/-- The fourteen tables lie in `M24`. -/
theorem tables_mem :
    aTable ∈ M24 ∧ bTable ∈ M24 ∧ g1 ∈ M24 ∧ h1 ∈ M24 ∧ g2 ∈ M24 ∧ h2 ∈ M24 ∧ g3 ∈ M24 ∧
      h3 ∈ M24 ∧ g4 ∈ M24 ∧ h4 ∈ M24 ∧ g5 ∈ M24 ∧ h5 ∈ M24 ∧ k5 ∈ M24 ∧ g6 ∈ M24 := by
  have ha : aTable ∈ M24 := aTable_eq ▸ M24.a_mem
  have hb : bTable ∈ M24 := bTable_eq ▸ M24.b_mem
  have hg1 : g1 ∈ M24 := by
    simp only [g1_eq, mul_mem_cancel_right ha, inv_mem_iff, hb]
  have hh1 : h1 ∈ M24 := by
    simp only [h1_eq, mul_mem_cancel_right ha, mul_mem_cancel_right hb,
      mul_mem_cancel_right (inv_mem hb), hb]
  have hg2 : g2 ∈ M24 := by
    simp only [g2_eq, mul_mem_cancel_right hg1, mul_mem_cancel_right (inv_mem hg1),
      mul_mem_cancel_right hh1, hh1]
  have hh2 : h2 ∈ M24 := by
    simp only [h2_eq, mul_mem_cancel_right hg1, mul_mem_cancel_right (inv_mem hg1),
      mul_mem_cancel_right hh1, inv_mem_iff, hg1]
  have hg3 : g3 ∈ M24 := by
    simp only [g3_eq, mul_mem_cancel_right hg2, mul_mem_cancel_right (inv_mem hg2),
      mul_mem_cancel_right hh2, hg2]
  have hh3 : h3 ∈ M24 := by
    simp only [h3_eq, mul_mem_cancel_right hg2, mul_mem_cancel_right hh2, hg2]
  have hg4 : g4 ∈ M24 := by
    simp only [g4_eq, mul_mem_cancel_right hg3, mul_mem_cancel_right (inv_mem hg3),
      mul_mem_cancel_right hh3, mul_mem_cancel_right (inv_mem hh3), inv_mem_iff, hh3]
  have hh4 : h4 ∈ M24 := by
    simp only [h4_eq, mul_mem_cancel_right (inv_mem hg3), mul_mem_cancel_right hh3, hh3]
  have hg5 : g5 ∈ M24 := by
    simp only [g5_eq, mul_mem_cancel_right (inv_mem hg4), mul_mem_cancel_right hh4, inv_mem_iff,
      hg4]
  have hh5 : h5 ∈ M24 := by
    simp only [h5_eq, mul_mem_cancel_right hg4, mul_mem_cancel_right (inv_mem hg4),
      mul_mem_cancel_right hh4, inv_mem_iff, hg4]
  have hk5 : k5 ∈ M24 := by
    simp only [k5_eq, mul_mem_cancel_right (inv_mem hg4), mul_mem_cancel_right hh4,
      mul_mem_cancel_right (inv_mem hh4), inv_mem_iff, hh4]
  have hg6 : g6 ∈ M24 := by
    simp only [g6_eq, mul_mem_cancel_right hh5, mul_mem_cancel_right (inv_mem hk5), hg5]
  exact ⟨ha, hb, hg1, hh1, hg2, hh2, hg3, hh3, hg4, hh4, hg5, hh5, hk5, hg6⟩

/-- Representatives along the base `0, 1, 2, 3, 4, 5, 6`: for `i < 7`, the list `transversal i`
consists of elements of `M24`, written as products of at most three of the tables above and their
inverses, that fix `0, …, i - 1` and send `i` to each point of its basic orbit, in increasing
order. -/
def transversal : ℕ → List (Equiv.Perm (Fin 24))
  | 0 => [1, h1⁻¹ * aTable, g1 * bTable⁻¹, aTable, h1⁻¹ * bTable⁻¹, bTable⁻¹, h2 * bTable⁻¹,
      g2⁻¹ * bTable⁻¹, g1⁻¹ * aTable, h2⁻¹ * aTable, g2⁻¹ * aTable, g2 * aTable, h4⁻¹ * bTable⁻¹,
      h2⁻¹ * bTable⁻¹, h3 * bTable⁻¹, h1 * aTable, h3⁻¹ * aTable, k5⁻¹ * bTable⁻¹,
      g5 * g1⁻¹ * aTable, g3 * bTable⁻¹, h3⁻¹ * bTable⁻¹, h3 * aTable, h2 * aTable, h4 * bTable⁻¹]
  | 1 => [1, h1 * g1, h1, g1⁻¹ * h1⁻¹, h2⁻¹ * g1, g1, g3⁻¹ * g1⁻¹, g2 * g1⁻¹, h2⁻¹ * h1, h4 * g1⁻¹,
      g1⁻¹, g5⁻¹ * h1⁻¹, g1 * g1, g4⁻¹ * g1, h1⁻¹, h2 * g1⁻¹, g4 * g1, h2 * g1, h5 * g1,
      g1⁻¹ * g1⁻¹, h3⁻¹ * g1, g3 * g1, h2⁻¹ * h1⁻¹]
  | 2 => [1, h2⁻¹ * h2⁻¹, g2⁻¹ * g2⁻¹, h2⁻¹ * g2, g2, h4 * g2⁻¹, h5⁻¹ * g2⁻¹, g5⁻¹ * g2⁻¹,
      g4 * g2⁻¹, h3 * g2, g5 * h2, h2, g4⁻¹ * g2, g2 * g2, g4⁻¹ * h2, g4 * g2, h2 * g2, h5 * g2,
      g2⁻¹, h3⁻¹ * g2, h2⁻¹, h2 * g2⁻¹]
  | 3 => [1, h3 * g3⁻¹, g3, h5 * g3, h5⁻¹ * h3, g3 * h3, g3⁻¹, g5 * h3⁻¹, k5 * g3, h4⁻¹ * g3,
      g4⁻¹ * g3⁻¹, h3 * g3, g6 * h3, h3⁻¹, k5⁻¹ * g3, h5 * g3⁻¹, g3 * g3, h3⁻¹ * g3, h3,
      h5⁻¹ * g3⁻¹, h4 * g3]
  | 4 => [1, h4 * g4, h5⁻¹ * g4⁻¹, g6 * g4, g4 * g4, h4⁻¹ * g4, g4 * h4, g6 * h4⁻¹, g4, g5⁻¹ * g4,
      h5 * g4, g5 * g4, g4⁻¹ * g5⁻¹ * g4, g5 * g4⁻¹, g6⁻¹ * g4, g4⁻¹, h4, g5⁻¹ * h4⁻¹, h4⁻¹,
      h4⁻¹ * g4⁻¹]
  | 5 => [1, h5, k5 * g5⁻¹, h5⁻¹ * g5⁻¹, g5, k5, k5⁻¹ * h5⁻¹, k5 * g5, g6⁻¹ * g5, k5⁻¹ * g5⁻¹, k5⁻¹,
      h5 * g5, h5⁻¹, g5⁻¹, g5 * h5, h5⁻¹ * g5]
  | 6 => [1, g6⁻¹, g6]
  | _ => []

theorem mem_transversal : ∀ i < 7, ∀ r ∈ transversal i, r ∈ M24 := by
  obtain ⟨ha, hb, hg1, hh1, hg2, hh2, hg3, hh3, hg4, hh4, hg5, hh5, hk5, hg6⟩ := tables_mem
  intro i hi
  interval_cases i <;>
  simp only [transversal, List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff, implies_true,
    mul_mem_cancel_right ha, mul_mem_cancel_right (inv_mem hb), mul_mem_cancel_right hg1,
    mul_mem_cancel_right (inv_mem hg1), mul_mem_cancel_right hh1,
    mul_mem_cancel_right (inv_mem hh1), mul_mem_cancel_right hg2,
    mul_mem_cancel_right (inv_mem hg2), mul_mem_cancel_right hh2,
    mul_mem_cancel_right (inv_mem hh2), mul_mem_cancel_right hg3,
    mul_mem_cancel_right (inv_mem hg3), mul_mem_cancel_right hh3,
    mul_mem_cancel_right (inv_mem hh3), mul_mem_cancel_right hg4,
    mul_mem_cancel_right (inv_mem hg4), mul_mem_cancel_right hh4,
    mul_mem_cancel_right (inv_mem hh4), mul_mem_cancel_right hg5,
    mul_mem_cancel_right (inv_mem hg5), mul_mem_cancel_right hh5,
    mul_mem_cancel_right (inv_mem hh5), inv_mem_iff, one_mem, ha, hb, hg1, hh1, hg2, hh2, hg3, hh3,
    hg4, hh4, hg5, hh5, hk5, hg6, and_self]

/-- The level-`i` lists fix `0, …, i - 1` and move `i` onto every other point, for `i < 5`. -/
theorem coverCheck_eq_true : coverCheck (Fin.ofNat 24) transversal 5 = true := by
  decide +kernel

/-- **`M24` is `5`-transitive** on `Fin 24`. -/
theorem isMultiplyPretransitive_five : IsMultiplyPretransitive M24 (Fin 24) 5 :=
  isMultiplyPretransitive_of_coverCheck M24 (Fin.ofNat 24) transversal (by decide)
    (fun i hi ↦ mem_transversal i (by omega)) coverCheck_eq_true

end CDCompact.Mathieu.D24
