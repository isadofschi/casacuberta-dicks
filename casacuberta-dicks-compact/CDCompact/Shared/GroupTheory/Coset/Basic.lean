/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# The maps `G ⧸ A → G ⧸ B` for `A ≤ B`

API for Mathlib's `Subgroup.quotientMapOfLE`:

* `Subgroup.quotientMapOfLE_quotientMapOfLE`: the maps compose along `A ≤ B ≤ C`;
* `Subgroup.quotientMapOfLE_smul`: they are equivariant for left translation by `G`.
-/

namespace Subgroup

variable {G : Type*} [Group G]

theorem quotientMapOfLE_quotientMapOfLE {A B C : Subgroup G} (h : A ≤ B) (h' : B ≤ C)
    (x : G ⧸ A) : quotientMapOfLE h' (quotientMapOfLE h x) = quotientMapOfLE (h.trans h') x := by
  induction x using QuotientGroup.induction_on with
  | H g => rfl

theorem quotientMapOfLE_smul {A B : Subgroup G} (h : A ≤ B) (a : G) (x : G ⧸ A) :
    quotientMapOfLE h (a • x) = a • quotientMapOfLE h x := by
  induction x using QuotientGroup.induction_on with
  | H g => rfl

end Subgroup
