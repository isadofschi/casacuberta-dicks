/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.CategoryTheory.Groupoid
import Mathlib.Algebra.Group.Equiv.Defs

/-!
# Endomorphisms as bare morphisms

`IsGGraph.EndHom X` is `X ⟶ X` with the multiplication `f * g = g ≫ f` (a monoid; a group in a
groupoid), `EndHom.map F X` is the induced monoid hom, and `EndHom.conjEquiv p` is conjugation by
a groupoid morphism `p`. It is the pre-2026
`CategoryTheory.End`, kept so that elements of vertex groups *are* morphisms. Used for `pi1` and
`Gamma` in `Cited/Brown/Semidirect.lean` and for the fundamental groups of combinatorial
complexes.
-/

open CategoryTheory

namespace IsGGraph

/-- Endomorphisms as bare morphisms, multiplied like functions: `f * g = g ≫ f`.  This is the
pre-2026 `CategoryTheory.End` (then a synonym for `X ⟶ X`); current Mathlib wraps it in a
structure, which would force `.asHom`/`.of` on every element of `pi1` and `Gamma`. -/
def EndHom {C : Type*} [Category C] (X : C) : Type _ := X ⟶ X

namespace EndHom

variable {C : Type*}

instance [Category C] (X : C) : Monoid (EndHom X) where
  one := (𝟙 X : X ⟶ X)
  mul f g := ((g : X ⟶ X) ≫ (f : X ⟶ X) : X ⟶ X)
  mul_assoc f g h := (Category.assoc (h : X ⟶ X) (g : X ⟶ X) (f : X ⟶ X)).symm
  one_mul f := Category.comp_id (f : X ⟶ X)
  mul_one f := Category.id_comp (f : X ⟶ X)

instance [Groupoid C] (X : C) : Group (EndHom X) where
  inv f := Groupoid.inv (f : X ⟶ X)
  inv_mul_cancel f := Groupoid.comp_inv (f : X ⟶ X)

theorem mul_def [Category C] {X : C} (f g : EndHom X) : f * g = ((g : X ⟶ X) ≫ f : X ⟶ X) :=
  rfl

theorem one_def [Category C] {X : C} : (1 : EndHom X) = (𝟙 X : X ⟶ X) := rfl

theorem inv_def [Groupoid C] {X : C} (f : EndHom X) : f⁻¹ = Groupoid.inv (f : X ⟶ X) := rfl

/-- Conjugation by a morphism `p : X ⟶ Y` of a groupoid, `f ↦ p⁻¹ ≫ f ≫ p`, as an isomorphism
of endomorphism groups. -/
def conjEquiv [Groupoid C] {X Y : C} (p : X ⟶ Y) : EndHom X ≃* EndHom Y where
  toFun f := (Groupoid.inv p ≫ (f : X ⟶ X) ≫ p : Y ⟶ Y)
  invFun f := (p ≫ (f : Y ⟶ Y) ≫ Groupoid.inv p : X ⟶ X)
  left_inv f := by
    have h : ∀ g : X ⟶ X, p ≫ (Groupoid.inv p ≫ g ≫ p) ≫ Groupoid.inv p = g := fun g => by
      simp [Groupoid.inv_eq_inv]
    exact h f
  right_inv f := by
    have h : ∀ g : Y ⟶ Y, Groupoid.inv p ≫ (p ≫ g ≫ Groupoid.inv p) ≫ p = g := fun g => by
      simp [Groupoid.inv_eq_inv]
    exact h f
  map_mul' f g := by
    have h : ∀ a b : X ⟶ X, Groupoid.inv p ≫ (b ≫ a) ≫ p =
        (Groupoid.inv p ≫ b ≫ p) ≫ (Groupoid.inv p ≫ a ≫ p) := fun a b => by
      simp [Groupoid.inv_eq_inv]
    exact h f g

/-- A functor induces a monoid hom on endomorphisms (the old `Functor.mapEnd`). -/
def map {D : Type*} [Category C] [Category D] (F : C ⥤ D) (X : C) :
    EndHom X →* EndHom (F.obj X) where
  toFun f := F.map (f : X ⟶ X)
  map_one' := F.map_id X
  map_mul' f g := F.map_comp (g : X ⟶ X) (f : X ⟶ X)

end EndHom

end IsGGraph
