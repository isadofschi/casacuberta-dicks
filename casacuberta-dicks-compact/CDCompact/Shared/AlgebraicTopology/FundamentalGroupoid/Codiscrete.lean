/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Functors out of a fundamental groupoid that only see endpoints

Let `κ : A → K` be locally constant. Every path in `A` stays in one fibre of `κ`
(`eq_of_hom`). So for objects `o : A → D` of a groupoid, base objects `b : K → D` and
morphisms `φ x : b (κ x) ⟶ o x`, sending the class of a path `x ⤳ y` to
`(φ x)⁻¹ ≫ φ y` is a functor `codisc κ b o φ : Π(A) ⥤ D`.

These functors are the building blocks of the graph functor
(`FundamentalGroupoid/GraphFunctor.lean`): on a neighbourhood of the vertices of a CW graph (with
`κ` the retraction onto the vertices) and on the open edges (with `κ` the edge containing a point).
-/

open CategoryTheory

namespace CDCompact.Bridge

universe u v w z

variable {A : Type u} [TopologicalSpace A] {K : Type w}

/-- A locally constant function is constant along paths. -/
lemma eq_of_path {κ : A → K} (hκ : IsLocallyConstant κ) {x y : A} (γ : Path x y) :
    κ x = κ y := by
  have h := (hκ.comp_continuous γ.continuous).apply_eq_of_isPreconnected
    (isPreconnected_univ (α := unitInterval)) (Set.mem_univ 0) (Set.mem_univ 1)
  simpa using h

/-- A locally constant function takes the same value at the endpoints of a morphism of the
fundamental groupoid. -/
lemma eq_of_hom {κ : A → K} (hκ : IsLocallyConstant κ) {x y : FundamentalGroupoid A}
    (p : x ⟶ y) : κ x.as = κ y.as := by
  induction p using Quotient.inductionOn with
  | h γ => exact eq_of_path hκ γ

variable {D : Type v} [Groupoid.{z} D]

/-- **The codiscrete functor.** -/
noncomputable def codisc (κ : A → K) (hκ : IsLocallyConstant κ) (b : K → D) (o : A → D)
    (φ : ∀ x, b (κ x) ⟶ o x) : FundamentalGroupoid A ⥤ D where
  obj x := o x.as
  map {x y} p := inv (φ x.as) ≫ eqToHom (congrArg b (eq_of_hom hκ p)) ≫ φ y.as
  map_id x := by simp
  map_comp p q := by simp

variable (κ : A → K) (hκ : IsLocallyConstant κ) (b : K → D) (o : A → D)
  (φ : ∀ x, b (κ x) ⟶ o x)

@[simp] lemma codisc_obj (x : FundamentalGroupoid A) : (codisc κ hκ b o φ).obj x = o x.as := rfl

lemma codisc_map {x y : FundamentalGroupoid A} (p : x ⟶ y) :
    (codisc κ hκ b o φ).map p =
      inv (φ x.as) ≫ eqToHom (congrArg b (eq_of_hom hκ p)) ≫ φ y.as := rfl

/-- Precomposing a codiscrete functor with a continuous map. -/
lemma map_comp_codisc {B : Type*} [TopologicalSpace B] (f : C(B, A)) :
    FundamentalGroupoid.map f ⋙ codisc κ hκ b o φ =
      codisc (κ ∘ f) (hκ.comp_continuous f.continuous) b (o ∘ f) (fun x => φ (f x)) := rfl

end CDCompact.Bridge

namespace CDCompact.Bridge

variable {A : Type*} [TopologicalSpace A] {K : Type*} {D : Type*} [Groupoid D]
  (κ : A → K) (hκ : IsLocallyConstant κ) (b : K → D) (o : A → D) (φ : ∀ x, b (κ x) ⟶ o x)

/-- Two codiscrete functors with the same objects agree if they agree on all paths. -/
lemma codisc_eq_of {K' : Type*} (κ' : A → K') (hκ' : IsLocallyConstant κ') (b' : K' → D)
    (φ' : ∀ x, b' (κ' x) ⟶ o x)
    (h : ∀ x y (γ : Path x y), inv (φ x) ≫ eqToHom (congrArg b (eq_of_path hκ γ)) ≫ φ y =
      inv (φ' x) ≫ eqToHom (congrArg b' (eq_of_path hκ' γ)) ≫ φ' y) :
    codisc κ hκ b o φ = codisc κ' hκ' b' o φ' := by
  refine CategoryTheory.Functor.hext (fun _ => rfl) fun x y p => heq_of_eq ?_
  induction p using Quotient.inductionOn with
  | h γ => exact h _ _ γ

/-- The value of a codiscrete functor on the class of a path. -/
lemma codisc_map_mk {x y : A} (γ : Path x y) :
    (codisc κ hκ b o φ).map (FundamentalGroupoid.fromPath ⟦γ⟧ :
      FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) =
      inv (φ x) ≫ eqToHom (congrArg b (eq_of_path hκ γ)) ≫ φ y := rfl

/-- Two codiscrete functors with propositionally equal objects agree if they agree on all paths
up to the object identifications. -/
lemma codisc_ext {K' : Type*} (κ' : A → K') (hκ' : IsLocallyConstant κ') (b' : K' → D)
    (o' : A → D) (φ' : ∀ x, b' (κ' x) ⟶ o' x) (ho : ∀ x, o x = o' x)
    (h : ∀ x y (γ : Path x y), inv (φ x) ≫ eqToHom (congrArg b (eq_of_path hκ γ)) ≫ φ y =
      eqToHom (ho x) ≫ (inv (φ' x) ≫ eqToHom (congrArg b' (eq_of_path hκ' γ)) ≫ φ' y) ≫
        eqToHom (ho y).symm) :
    codisc κ hκ b o φ = codisc κ' hκ' b' o' φ' := by
  refine CategoryTheory.Functor.ext (fun x => ho x.as) fun x y p => ?_
  induction p using Quotient.inductionOn with
  | h γ => exact h _ _ γ

/-- Postcomposing a codiscrete functor. -/
lemma codisc_comp {D' : Type*} [Groupoid D'] (H : D ⥤ D') :
    codisc κ hκ b o φ ⋙ H = codisc κ hκ (H.obj ∘ b) (H.obj ∘ o) (fun x => H.map (φ x)) := by
  refine CategoryTheory.Functor.hext (fun _ => rfl) fun x y p => heq_of_eq ?_
  show H.map ((inv (φ x.as) ≫ eqToHom (congrArg b (eq_of_hom hκ p)) ≫ φ y.as :
    o x.as ⟶ o y.as)) = inv (H.map (φ x.as)) ≫ eqToHom _ ≫ H.map (φ y.as)
  rw [Functor.map_comp, Functor.map_comp, Functor.map_inv, eqToHom_map]

end CDCompact.Bridge
