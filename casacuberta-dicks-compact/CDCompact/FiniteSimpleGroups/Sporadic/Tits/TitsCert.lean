/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.LieType.Simplicity.TitsBits
import CDCompact.FiniteSimpleGroups.WitnessFree.LayerCert

/-!
# Words of tokens in Axiom's `F₄` model, compared by packed matrices

A table `tab : List (List Letter)` names elements `vG K tab i = evalG K (tab[i])` of the adjoint
group of type `F₄` over `K` (AxiomMath's letters `x i`, `n i`, which are involutions in
characteristic `2`). A word of tokens (`LayerCert.Tok`) expands to a letter word (`twW`), and
`eqT tab a b` compares the packed `52 × 52` matrices over `𝔽₂` of the two expansions
(`evalB`, `evalG_eq_evalG_iff`). It is sound and complete for `twVal (vG K tab)` (`eqT_iff`), so
abelian-layer certificates (`LayerCert.killTop_of_check`) and single equations are checked by
`decide +kernel`.
-/

namespace CDCompact.Tits

open CFSG.Blueprint.Chevalley CFSG.LieType.Ree CFSG.LieType.Simplicity.TitsBits LayerCert

/-- The letter word of a token (letters are involutions: the inverse is the reverse). -/
def tokW (tab : List (List Letter)) (t : Tok) : List Letter :=
  if t.2 then (tab.getD t.1 []).reverse else tab.getD t.1 []

/-- The letter word of a word of tokens. -/
def twW (tab : List (List Letter)) (tw : List Tok) : List Letter :=
  (tw.map (tokW tab)).flatten

/-- Equality of the packed matrices of two words of tokens. -/
def eqT (tab : List (List Letter)) (a b : List Tok) : Bool :=
  Nat.beq (evalB (twW tab a) % 2 ^ 2704) (evalB (twW tab b) % 2 ^ 2704)

variable (K : Type) [Field K]

/-- The named elements of the table, in the adjoint group of type `F₄` over `K`. -/
noncomputable def vG (tab : List (List Letter)) (i : ℕ) : adjointGroup ReeTag.F4.tag K :=
  evalG K (tab.getD i [])

variable {K} [CharP K 2] {tab : List (List Letter)}

theorem evalG_tokW (t : Tok) : evalG K (tokW tab t) = tokVal (vG K tab) t := by
  unfold tokW tokVal vG
  split
  · rw [evalG_inv]
  · rfl

theorem evalG_twW (tw : List Tok) : evalG K (twW tab tw) = twVal (vG K tab) tw := by
  induction tw with
  | nil => rfl
  | cons t tw ih =>
    rw [twW, List.map_cons, List.flatten_cons, evalG_append, evalG_tokW] at *
    rw [ih]
    simp [twVal]

theorem eqT_iff (a b : List Tok) :
    eqT tab a b = true ↔ twVal (vG K tab) a = twVal (vG K tab) b := by
  rw [← evalG_twW, ← evalG_twW, evalG_eq_evalG_iff, eqT, Nat.beq_eq]

theorem eqT_sound (a b : List Tok) (h : eqT tab a b = true) :
    twVal (vG K tab) a = twVal (vG K tab) b :=
  (eqT_iff a b).1 h

theorem eqT_ne (a b : List Tok) (h : eqT tab a b = false) :
    twVal (vG K tab) a ≠ twVal (vG K tab) b := fun e => by
  rw [← eqT_iff] at e
  rw [e] at h
  exact Bool.noConfusion h

omit [CharP K 2] in
theorem twVal_single (i : ℕ) : twVal (vG K tab) [(i, false)] = vG K tab i := by
  simp [twVal, tokVal]

end CDCompact.Tits
