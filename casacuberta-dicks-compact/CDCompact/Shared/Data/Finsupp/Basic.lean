/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Finitely supported functions on a sum type

For `x : α ⊕ β →₀ M`, write `x_l = comapDomain Sum.inl x` and `x_r = comapDomain Sum.inr x`.

* `Finsupp.mapDomain_inl_add_mapDomain_inr`: `x = inl_* x_l + inr_* x_r`;
* `Finsupp.mapDomain_inl_comapDomain_inl`: if `x` vanishes on `β`, then `x = inl_* x_l`.
-/

namespace Finsupp

variable {α β M : Type*} [AddCommMonoid M]

theorem mapDomain_inl_add_mapDomain_inr (x : α ⊕ β →₀ M) :
    mapDomain Sum.inl (comapDomain Sum.inl x Sum.inl_injective.injOn) +
      mapDomain Sum.inr (comapDomain Sum.inr x Sum.inr_injective.injOn) = x := by
  rw [← sumElim_eq_add, comapDomain_sumElim_comapDomain]

theorem mapDomain_inl_comapDomain_inl (x : α ⊕ β →₀ M) (hx : ∀ b, x (Sum.inr b) = 0) :
    mapDomain Sum.inl (comapDomain Sum.inl x Sum.inl_injective.injOn) = x := by
  ext a
  rcases a with a | b
  · rw [mapDomain_apply_of_injective Sum.inl_injective, comapDomain_apply]
  · rw [hx, mapDomain_of_notMem_range _ _ (by simp)]

end Finsupp
