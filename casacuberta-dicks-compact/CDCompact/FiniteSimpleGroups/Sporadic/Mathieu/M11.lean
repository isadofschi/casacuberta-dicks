/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.Transitivity
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.Eleven

/-!
# `M11` is `4`-transitive

The tables and the transversal lists below are copied verbatim from TauCeti
(`TauCeti/GroupTheory/SpecificGroups/Sporadic/Mathieu/Eleven.lean`), where they are `private`; TauCeti uses them to compute `card_M11` by sifting. Their
memberships in `M11` are re-checked here (words in the ATLAS generators). `coverCheck` then shows
that the lists of level `i < 4` fix `0, …, i - 1` and move `i` onto every other point, which gives
`4`-transitivity (`CDCompact.Mathieu.isMultiplyPretransitive_of_coverCheck`).
-/

namespace CDCompact.Mathieu.D11

open TauCeti.Sporadic Equiv MulAction

/-- The generator `M11.a`, given by its table of images; it is an involution. -/
def aTable : Equiv.Perm (Fin 11) where
  toFun := ![0, 9, 2, 10, 6, 5, 4, 8, 7, 1, 3]
  invFun := ![0, 9, 2, 10, 6, 5, 4, 8, 7, 1, 3]
  left_inv := by decide
  right_inv := by decide

/-- The generator `M11.b`, given by its tables of images and inverse images. -/
def bTable : Equiv.Perm (Fin 11) where
  toFun := ![3, 4, 7, 2, 5, 8, 6, 0, 1, 9, 10]
  invFun := ![7, 8, 3, 0, 1, 4, 6, 2, 5, 9, 10]
  left_inv := by decide
  right_inv := by decide

theorem aTable_eq : aTable = M11.a := by decide +kernel

theorem bTable_eq : bTable = M11.b := by decide +kernel

/-- Representatives along the base `0, 1, 2, 3`: for `i < 4`, the list `transversal i` consists of
elements of `M11`, written as words in the ATLAS generators, that fix `0, …, i - 1` and send `i` to
`i, i + 1, …, 10` in turn. -/
def transversal : ℕ → List (Equiv.Perm (Fin 11))
  | 0 => [
      1,
      bTable * aTable * bTable⁻¹,
      bTable * bTable,
      bTable,
      bTable * bTable * aTable * bTable⁻¹,
      bTable⁻¹ * aTable * bTable⁻¹,
      aTable * bTable * bTable * aTable * bTable⁻¹,
      bTable⁻¹,
      aTable * bTable⁻¹,
      aTable * bTable * aTable * bTable⁻¹,
      aTable * bTable]
  | 1 => [
      1,
      bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable,
      bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable,
      bTable⁻¹ * aTable * bTable * bTable * aTable * bTable * aTable,
      bTable * bTable * aTable * bTable * bTable * aTable,
      bTable⁻¹ * aTable * bTable * aTable * bTable * aTable,
      bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * bTable * aTable,
      bTable * bTable * aTable * bTable * aTable * bTable * aTable * bTable * aTable,
      aTable,
      aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable]
  | 2 => [
      1,
      bTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable,
      bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable,
      bTable * bTable * aTable * bTable * aTable * bTable * aTable * bTable,
      bTable⁻¹ * aTable * bTable * bTable * aTable * bTable,
      bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹,
      bTable * bTable * aTable * bTable * aTable * bTable * bTable * aTable * bTable,
      bTable⁻¹ * aTable * bTable * aTable * bTable,
      bTable * bTable * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹]
  | 3 => [
      1,
      bTable * bTable * aTable * bTable * bTable,
      bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable *
        aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable,
      bTable * aTable * bTable * bTable * aTable * bTable⁻¹ * aTable * bTable * bTable * aTable *
        bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable,
      bTable * aTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * bTable *
        aTable * bTable⁻¹,
      bTable * aTable * bTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ * aTable *
        bTable⁻¹ * aTable * bTable * bTable * aTable * bTable * aTable * bTable,
      bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable * aTable * bTable⁻¹ *
        aTable * bTable⁻¹ * aTable * bTable * aTable * bTable * aTable * bTable,
      bTable * aTable * bTable * bTable * aTable * bTable * aTable * bTable⁻¹ * aTable * bTable⁻¹ *
        aTable * bTable⁻¹]
  | _ => []

theorem mem_of_mem_transversal {i : ℕ} {r : Equiv.Perm (Fin 11)} (hr : r ∈ transversal i) :
    r ∈ M11 := by
  have ha : aTable ∈ M11 := aTable_eq ▸ M11.a_mem
  have hb : bTable ∈ M11 := bTable_eq ▸ M11.b_mem
  revert r
  match i with
  | 0 | 1 | 2 | 3 =>
    simp only [transversal, List.forall_mem_cons, List.not_mem_nil, IsEmpty.forall_iff,
      implies_true, and_true, mul_mem_cancel_right ha, mul_mem_cancel_right hb,
      mul_mem_cancel_right (inv_mem hb), ha, hb, inv_mem hb, one_mem]
  | _ + 4 => simp [transversal]

theorem mem_transversal : ∀ i < 4, ∀ r ∈ transversal i, r ∈ M11 :=
  fun _ _ _ ↦ mem_of_mem_transversal

/-- The level-`i` lists fix `0, …, i - 1` and move `i` onto every other point, for `i < 4`. -/
theorem coverCheck_eq_true : coverCheck (Fin.ofNat 11) transversal 4 = true := by
  decide +kernel

/-- **`M11` is `4`-transitive** on `Fin 11`. -/
theorem isMultiplyPretransitive_four : IsMultiplyPretransitive M11 (Fin 11) 4 :=
  isMultiplyPretransitive_of_coverCheck M11 (Fin.ofNat 11) transversal (by decide)
    (fun i hi ↦ mem_transversal i (by omega)) coverCheck_eq_true

end CDCompact.Mathieu.D11
