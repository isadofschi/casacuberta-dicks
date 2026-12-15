/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.CategoryTheory.Groupoid.FreeGroupoid
import Mathlib.CategoryTheory.PathCategory.Basic

/-!
# Generation of the free groupoid by its edges

`Quiver.FreeGroupoid V` is built as paths in `Quiver.Symmetrify V` modulo reducibility, but Mathlib
exposes only its universal property (`Quiver.FreeGroupoid.lift`, `lift_spec`, `lift_unique`).  This
file adds the complementary *generation* statement: every morphism of `Quiver.FreeGroupoid V` is a
composite of images of edges and of inverses of images of edges.

It is packaged as the induction principle `Quiver.FreeGroupoid.induction_on`, which appends one
edge at a time on the right.  This is what allows a statement about the fundamental group of a
graph to be proved by induction on an edge path, and it is stated in Mathlib's generality, so it is
plausibly upstreamable.

## Implementation note

The proof unfolds the construction once, to paths in `Quiver.Symmetrify V`: a morphism of the
quotient category is `Quot.mk _ P` for a path `P` (`Quot.ind`), and the two step cases are the two
constructors of `Sum`, an edge traversed forwards or backwards.  Both steps then hold **by
definitional unfolding** — composition in `CategoryTheory.Quotient` is `Quot.mk` of the composite,
and `Quiver.FreeGroupoid.quotInv` is `Quot.mk` of the reversed path — so no `Quot.sound` is needed.

The auxiliary `H` is stated with the path's endpoint as a bare variable: after `Quot.ind` the
endpoint appears as the projection `((of V).obj y).as`, which `induction` refuses to generalize.
-/

universe u v

namespace Quiver.FreeGroupoid

open CategoryTheory Quiver

variable {V : Type u} [Quiver.{v} V]

/-- **Every morphism of the free groupoid is a product of edges and of inverses of edges.**

To prove a statement about all morphisms of `Quiver.FreeGroupoid V` it suffices to prove it for the
identities and to propagate it along a single edge, traversed in either direction. -/
@[elab_as_elim]
theorem induction_on {motive : ∀ {x y : V}, ((of V).obj x ⟶ (of V).obj y) → Prop}
    (nil : ∀ x : V, motive (𝟙 ((of V).obj x)))
    (pos : ∀ {x y z : V} (p : (of V).obj x ⟶ (of V).obj y) (f : y ⟶ z),
      motive p → motive (p ≫ (of V).map f))
    (neg : ∀ {x y z : V} (p : (of V).obj x ⟶ (of V).obj y) (f : z ⟶ y),
      motive p → motive (p ≫ Groupoid.inv ((of V).map f)))
    {x y : V} (p : (of V).obj x ⟶ (of V).obj y) : motive p := by
  have H : ∀ {w : V} (P : Quiver.Path (V := Symmetrify V) x w),
      motive (x := x) (y := w) (Quot.mk _ P) := by
    intro w P
    induction P with
    | nil => exact nil x
    | cons P e ih =>
      match e with
      | Sum.inl f => exact pos _ f ih
      | Sum.inr f => exact neg _ f ih
  induction p using Quot.ind with
  | _ P => exact H P


/-- In a quiver with no arrows the free groupoid is discrete: a morphism forces its endpoints to
be equal.

This is the cheapest consequence of `induction_on`, and it is what shows that the connectivity
hypothesis of `IsGGraph.phiTop_surjective` cannot be dropped. -/
theorem obj_eq_of_isEmpty [∀ x y : V, IsEmpty (x ⟶ y)] {x y : V}
    (p : (of V).obj x ⟶ (of V).obj y) : x = y := by
  induction p using induction_on with
  | nil _ => rfl
  | pos _ f _ => exact (IsEmpty.false f).elim
  | neg _ f _ => exact (IsEmpty.false f).elim
end Quiver.FreeGroupoid
