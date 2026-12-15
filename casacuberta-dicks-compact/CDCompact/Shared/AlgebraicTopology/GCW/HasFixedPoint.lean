/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs

/-!
# Global fixed points

`CDCompact.HasFixedPoint G C`: some point of `C` is fixed by the whole group. It is the conclusion
of the main theorem `casacubertaDicksFinite`, and the negation of `CDCompact.FixedPointFree`
(`fixedPointFree_iff_not_hasFixedPoint`).
-/

namespace CDCompact

variable {X : Type}

/-- Some point of `C` is fixed by the whole group. -/
def HasFixedPoint (G : Type*) [Group G] (C : Set X) [MulAction G C] : Prop :=
  ∃ x : C, ∀ g : G, g • x = x

lemma fixedPointFree_iff_not_hasFixedPoint {G : Type*} [Group G] {C : Set X} [MulAction G C] :
    FixedPointFree G C ↔ ¬ HasFixedPoint G C := by
  simp [FixedPointFree, HasFixedPoint]

end CDCompact
