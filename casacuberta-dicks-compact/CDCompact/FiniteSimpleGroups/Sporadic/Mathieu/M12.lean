/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.Transitivity
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Twelve.Basic

/-!
# `M12` is `5`-transitive

The tables and the transversal lists below are copied verbatim from TauCeti
(`TauCeti/GroupTheory/SpecificGroups/Sporadic/Mathieu/Twelve/Basic.lean`), where they are `private`; TauCeti uses them to compute `card_M12` by sifting. Their
memberships in `M12` are re-checked here (words in the ATLAS generators). `coverCheck` then shows
that the lists of level `i < 5` fix `0, …, i - 1` and move `i` onto every other point, which gives
`5`-transitivity (`CDCompact.Mathieu.isMultiplyPretransitive_of_coverCheck`).
-/

namespace CDCompact.Mathieu.D12

open TauCeti.Sporadic Equiv MulAction

/-- The generator `M12.a`, given by its table of images; it is an involution. -/
def aTable : Equiv.Perm (Fin 12) where
  toFun := ![3, 1, 9, 0, 10, 11, 6, 7, 8, 2, 4, 5]
  invFun := ![3, 1, 9, 0, 10, 11, 6, 7, 8, 2, 4, 5]
  left_inv := by decide
  right_inv := by decide

/-- The generator `M12.b`, given by its tables of images and inverse images. -/
def bTable : Equiv.Perm (Fin 12) where
  toFun := ![7, 2, 3, 1, 11, 9, 5, 8, 0, 6, 4, 10]
  invFun := ![8, 3, 1, 2, 10, 6, 9, 0, 7, 5, 11, 4]
  left_inv := by decide
  right_inv := by decide

/-- A permutation fixing `0`, given by its tables of images and inverse images; by
`g1_eq` it is a word in the ATLAS generators. -/
def g1 : Equiv.Perm (Fin 12) where
  toFun := ![0, 10, 8, 1, 3, 7, 4, 6, 9, 5, 11, 2]
  invFun := ![0, 3, 11, 4, 6, 9, 7, 5, 2, 8, 1, 10]
  left_inv := by decide
  right_inv := by decide

/-- A permutation fixing `0`, given by its tables of images and inverse images; by
`h1_eq` it is a word in the ATLAS generators. -/
def h1 : Equiv.Perm (Fin 12) where
  toFun := ![0, 2, 9, 10, 5, 1, 3, 11, 8, 4, 7, 6]
  invFun := ![0, 5, 1, 6, 9, 4, 11, 10, 8, 2, 3, 7]
  left_inv := by decide
  right_inv := by decide

/-- A permutation fixing `0, 1`, given by its tables of images and inverse images; by
`g2_eq` it is a word in the ATLAS generators. -/
def g2 : Equiv.Perm (Fin 12) where
  toFun := ![0, 1, 8, 11, 6, 5, 2, 10, 4, 9, 3, 7]
  invFun := ![0, 1, 6, 10, 8, 5, 4, 11, 2, 9, 7, 3]
  left_inv := by decide
  right_inv := by decide

/-- A permutation fixing `0, 1`, given by its tables of images and inverse images; by
`h2_eq` it is a word in the ATLAS generators. -/
def h2 : Equiv.Perm (Fin 12) where
  toFun := ![0, 1, 11, 4, 6, 10, 9, 7, 8, 3, 2, 5]
  invFun := ![0, 1, 10, 9, 3, 11, 4, 7, 8, 6, 5, 2]
  left_inv := by decide
  right_inv := by decide

/-- A permutation fixing `0, 1, 2`, given by its tables of images and inverse images; by
`g3_eq` it is a word in the ATLAS generators. -/
def g3 : Equiv.Perm (Fin 12) where
  toFun := ![0, 1, 2, 9, 3, 5, 7, 11, 6, 10, 4, 8]
  invFun := ![0, 1, 2, 4, 10, 5, 8, 6, 11, 3, 9, 7]
  left_inv := by decide
  right_inv := by decide

/-- A permutation fixing `0, 1, 2`, given by its tables of images and inverse images; by
`h3_eq` it is a word in the ATLAS generators. -/
def h3 : Equiv.Perm (Fin 12) where
  toFun := ![0, 1, 2, 4, 5, 11, 7, 8, 9, 6, 10, 3]
  invFun := ![0, 1, 2, 11, 3, 4, 9, 6, 7, 8, 10, 5]
  left_inv := by decide
  right_inv := by decide

/-- A permutation fixing `0, 1, 2, 3`, given by its tables of images and inverse images; by
`g4_eq` it is a word in the ATLAS generators. -/
def g4 : Equiv.Perm (Fin 12) where
  toFun := ![0, 1, 2, 3, 9, 11, 4, 5, 6, 8, 7, 10]
  invFun := ![0, 1, 2, 3, 6, 7, 8, 10, 9, 4, 11, 5]
  left_inv := by decide
  right_inv := by decide

/-- A permutation fixing `0, 1, 2, 3`, given by its tables of images and inverse images; by
`h4_eq` it is a word in the ATLAS generators. -/
def h4 : Equiv.Perm (Fin 12) where
  toFun := ![0, 1, 2, 3, 7, 9, 5, 8, 11, 10, 6, 4]
  invFun := ![0, 1, 2, 3, 11, 6, 10, 4, 7, 5, 9, 8]
  left_inv := by decide
  right_inv := by decide

theorem g1_eq :
    g1 = bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ *
      aTable * bTable⁻¹ * aTable * bTable * aTable * bTable := by
  decide +kernel

theorem h1_eq :
    h1 = aTable * bTable * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable *
      aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable *
      bTable⁻¹ * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable := by
  decide +kernel

theorem g2_eq :
    g2 = bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable *
      aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable := by
  decide +kernel

theorem h2_eq :
    h2 = bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable⁻¹ *
      aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable *
      bTable⁻¹ * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ *
      aTable * bTable * aTable * bTable⁻¹ := by
  decide +kernel

theorem g3_eq :
    g3 = aTable * bTable⁻¹ * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable *
      bTable⁻¹ * aTable * bTable * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable *
      bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ := by
  decide +kernel

theorem h3_eq :
    h3 = aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable * aTable *
      bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable *
      bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable⁻¹ *
      aTable := by
  decide +kernel

theorem g4_eq :
    g4 = aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable *
      bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable * aTable *
      bTable⁻¹ * aTable := by
  decide +kernel

theorem h4_eq :
    h4 = aTable * bTable * aTable * bTable * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ *
      aTable * bTable⁻¹ * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable *
      bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable := by
  decide +kernel

theorem aTable_eq : aTable = M12.a := by decide +kernel

theorem bTable_eq : bTable = M12.b := by decide +kernel

/-- The ten tables lie in `M12`. -/
theorem tables_mem :
    aTable ∈ M12 ∧ bTable ∈ M12 ∧ g1 ∈ M12 ∧ h1 ∈ M12 ∧ g2 ∈ M12 ∧ h2 ∈ M12 ∧ g3 ∈ M12 ∧
      h3 ∈ M12 ∧ g4 ∈ M12 ∧ h4 ∈ M12 := by
  have ha : aTable ∈ M12 := aTable_eq ▸ M12.a_mem
  have hb : bTable ∈ M12 := bTable_eq ▸ M12.b_mem
  simp only [g1_eq, h1_eq, g2_eq, h2_eq, g3_eq, h3_eq, g4_eq, h4_eq, mul_mem_cancel_right ha,
    mul_mem_cancel_right hb, mul_mem_cancel_right (inv_mem hb), ha, hb, inv_mem hb, and_self]

/-- Representatives along the base `0, 1, 2, 3, 4`: for `i < 5`, the list `transversal i` consists
of elements of `M12`, written as products of at most two of the tables above and their inverses,
that fix `0, …, i - 1` and send `i` to `i, i + 1, …, 11` in turn. -/
def transversal : ℕ → List (Equiv.Perm (Fin 12))
  | 0 => [1, bTable * aTable, bTable⁻¹ * aTable, aTable, g1⁻¹ * aTable, g1⁻¹ * bTable,
      h1⁻¹ * aTable, bTable, bTable⁻¹, h2⁻¹ * aTable, h1 * aTable, g2 * aTable]
  | 1 => [1, h1, g1⁻¹, g3 * g1, h1⁻¹, h4 * g1, h1 * g1, g1 * h1, g3⁻¹ * g1, g1, g1 * g1]
  | 2 => [1, g2⁻¹ * h2, g2 * g2, h4 * g2⁻¹, g2⁻¹, h3⁻¹ * g2, g2, h3 * g2, h2⁻¹, h2]
  | 3 => [1, g3⁻¹, h4⁻¹ * g3, h3 * g3, h4 * g3⁻¹, h3⁻¹ * g3, g3, g3 * g3, h3⁻¹]
  | 4 => [1, h4⁻¹ * g4, g4⁻¹, h4, g4 * g4, g4, h4 * g4, h4⁻¹]
  | _ => []

theorem mem_of_mem_transversal {i : ℕ} {r : Equiv.Perm (Fin 12)} (hr : r ∈ transversal i) :
    r ∈ M12 := by
  obtain ⟨ha, hb, hg1, hh1, hg2, hh2, hg3, hh3, hg4, hh4⟩ := tables_mem
  revert r
  match i with
  | 0 | 1 | 2 | 3 | 4 =>
    simp only [transversal, List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff,
      implies_true, and_true, mul_mem_cancel_right ha, mul_mem_cancel_right hb,
      mul_mem_cancel_right hg1, mul_mem_cancel_right hh1, mul_mem_cancel_right hg2,
      mul_mem_cancel_right hh2,
      mul_mem_cancel_right (inv_mem hg2), mul_mem_cancel_right hg3,
      mul_mem_cancel_right (inv_mem hg3), mul_mem_cancel_right hg4, inv_mem_iff, ha, hb, hg1,
      hh1, hg2, hh2, hg3, hh3, hg4, hh4, one_mem]
  | _ + 5 => simp [transversal]

theorem mem_transversal : ∀ i < 5, ∀ r ∈ transversal i, r ∈ M12 :=
  fun _ _ _ ↦ mem_of_mem_transversal

/-- The level-`i` lists fix `0, …, i - 1` and move `i` onto every other point, for `i < 5`. -/
theorem coverCheck_eq_true : coverCheck (Fin.ofNat 12) transversal 5 = true := by
  decide +kernel

/-- **`M12` is `5`-transitive** on `Fin 12`. -/
theorem isMultiplyPretransitive_five : IsMultiplyPretransitive M12 (Fin 12) 5 :=
  isMultiplyPretransitive_of_coverCheck M12 (Fin.ofNat 12) transversal (by decide)
    (fun i hi ↦ mem_transversal i (by omega)) coverCheck_eq_true

end CDCompact.Mathieu.D12
