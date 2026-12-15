/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.GroupTheory.SpecificGroups.Alternating

/-!
# Point stabilizers in alternating groups

`alternatingGroup.stabilizerMulEquiv a`: the stabilizer of a point `a` in the alternating group
`A(α)` is isomorphic to the alternating group `A(α ∖ {a})` of the remaining points (restriction
of permutations, inverse: extension by the identity at `a`).
-/

open Equiv Equiv.Perm MulAction

namespace alternatingGroup

variable {α : Type*} [Fintype α] [DecidableEq α]

omit [Fintype α] [DecidableEq α] in
private lemma perm_ne_iff {f : Perm α} {a : α} (ha : f a = a) (x : α) :
    f x ≠ a ↔ x ≠ a := by
  refine not_congr ⟨fun h => f.injective (h.trans ha.symm), ?_⟩
  rintro rfl; exact ha

/-- **The point stabilizer in `A(α)` is `A(α ∖ {a})`.** -/
def stabilizerMulEquiv (a : α) :
    stabilizer (alternatingGroup α) a ≃* alternatingGroup {x // x ≠ a} where
  toFun g := ⟨((g : alternatingGroup α) : Perm α).subtypePerm
      (perm_ne_iff (mem_stabilizer_iff.mp g.2)), by
    rw [mem_alternatingGroup, sign_subtypePerm _ _ (fun x hx => by
      rintro rfl; exact hx (mem_stabilizer_iff.mp g.2))]
    exact (g : alternatingGroup α).2⟩
  invFun σ := ⟨⟨Equiv.Perm.ofSubtype (σ : Perm {x // x ≠ a}), by
      rw [mem_alternatingGroup, sign_ofSubtype]; exact σ.2⟩, by
    rw [mem_stabilizer_iff]
    exact Equiv.Perm.ofSubtype_apply_of_not_mem _ (by simp)⟩
  left_inv g := by
    ext x
    simp only
    exact congrArg (fun f : Perm α => f x) (Equiv.Perm.ofSubtype_subtypePerm _ (fun y hy => by
      rintro rfl; exact hy (mem_stabilizer_iff.mp g.2)))
  right_inv σ := by
    ext x
    simp only
    exact congrArg (fun f : Perm {x // x ≠ a} => (f x : α))
      (Equiv.Perm.subtypePerm_ofSubtype _)
  map_mul' g h := by
    ext x
    rfl

end alternatingGroup
