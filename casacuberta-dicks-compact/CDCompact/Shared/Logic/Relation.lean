/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Logic.Relation

/-!
# Images of equivalence closures

`Relation.EqvGen.map`: a map sending `r`-related elements to `s`-related elements sends
`EqvGen r`-related elements to `EqvGen s`-related elements.
-/

namespace Relation

theorem EqvGen.map {α β : Type*} {r : α → α → Prop} {s : β → β → Prop} (f : α → β)
    (h : ∀ a b, r a b → s (f a) (f b)) {a b : α} (hab : EqvGen r a b) :
    EqvGen s (f a) (f b) := by
  induction hab with
  | rel x y hxy => exact .rel _ _ (h x y hxy)
  | refl x => exact .refl _
  | symm x y _ ih => exact .symm _ _ ih
  | trans x y z _ _ ih1 ih2 => exact .trans _ _ _ ih1 ih2

end Relation
