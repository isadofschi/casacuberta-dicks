/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Membership in `Finsupp.supported`

Elementwise companions of Mathlib's `Finsupp.lmapDomain_supported` and `Finsupp.restrictDom`:

* `Finsupp.mapDomain_mem_supported`: if `f` maps `s` into `t`, then `mapDomain f` sends vectors
  supported on `s` to vectors supported on `t`;
* `Finsupp.filter_mem_supported`: `Finsupp.filter` preserves the support condition;
* `Finsupp.filter_mem_supported_setOf`: `x.filter p` is supported on `{a | p a}`.
-/

namespace Finsupp

variable {α β M R : Type*} [Semiring R] [AddCommMonoid M] [Module R M]

theorem mapDomain_mem_supported (f : α → β) {s : Set α} {t : Set β} (hf : Set.MapsTo f s t)
    {x : α →₀ M} (hx : x ∈ supported M R s) : mapDomain f x ∈ supported M R t := by
  classical
  rw [mem_supported] at hx ⊢
  intro b hb
  obtain ⟨a, ha, rfl⟩ := Finset.mem_image.mp (mapDomain_support hb)
  exact hf (hx ha)

theorem filter_mem_supported (p : α → Prop) [DecidablePred p] {s : Set α} {x : α →₀ M}
    (hx : x ∈ supported M R s) : x.filter p ∈ supported M R s := by
  rw [mem_supported, support_filter]
  exact (Finset.coe_subset.mpr (Finset.filter_subset _ _)).trans hx

theorem filter_mem_supported_setOf (p : α → Prop) [DecidablePred p] (x : α →₀ M) :
    x.filter p ∈ supported M R {a | p a} := by
  rw [mem_supported, support_filter]
  intro a ha
  exact (Finset.mem_filter.mp ha).2

end Finsupp
