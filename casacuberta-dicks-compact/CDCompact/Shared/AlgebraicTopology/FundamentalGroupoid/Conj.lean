/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Morphisms equal up to `eqToHom`s at the ends

`Conj m m'` says `m = eqToHom h₁ ≫ m' ≫ eqToHom h₂`. This is the right notion when the objects
agree only propositionally. It is closed under composition, inverses and functors. In
`SingleObj Γ` it is plain equality (`Conj.map_singleObj`).
-/

open CategoryTheory

namespace CDCompact.Bridge

universe u v

variable {D : Type u} [Category.{v} D]

/-- `m` and `m'` agree up to `eqToHom`s at the ends. -/
def Conj {a b a' b' : D} (m : a ⟶ b) (m' : a' ⟶ b') : Prop :=
  ∃ (h₁ : a = a') (h₂ : b' = b), m = eqToHom h₁ ≫ m' ≫ eqToHom h₂

namespace Conj

lemma refl {a b : D} (m : a ⟶ b) : Conj m m := ⟨rfl, rfl, by simp⟩

lemma symm {a b a' b' : D} {m : a ⟶ b} {m' : a' ⟶ b'} (h : Conj m m') : Conj m' m := by
  obtain ⟨h₁, h₂, rfl⟩ := h
  subst h₁ h₂
  exact ⟨rfl, rfl, by simp⟩

lemma trans {a b a' b' a'' b'' : D} {m : a ⟶ b} {m' : a' ⟶ b'} {m'' : a'' ⟶ b''}
    (h : Conj m m') (h' : Conj m' m'') : Conj m m'' := by
  obtain ⟨h₁, h₂, rfl⟩ := h
  obtain ⟨h₁', h₂', rfl⟩ := h'
  subst h₁ h₂ h₁' h₂'
  exact ⟨rfl, rfl, by simp⟩

lemma comp {a b c a' b' c' : D} {m₁ : a ⟶ b} {m₂ : b ⟶ c} {m₁' : a' ⟶ b'} {m₂' : b' ⟶ c'}
    (h₁ : Conj m₁ m₁') (h₂ : Conj m₂ m₂') : Conj (m₁ ≫ m₂) (m₁' ≫ m₂') := by
  obtain ⟨e₁, e₂, rfl⟩ := h₁
  obtain ⟨e₃, e₄, rfl⟩ := h₂
  subst e₁ e₂ e₄
  exact ⟨rfl, rfl, by simp⟩

lemma eqToHom_left {a a' b : D} (h : a = a') (m : a' ⟶ b) : Conj (eqToHom h ≫ m) m :=
  ⟨h, rfl, by simp⟩

lemma eqToHom_right {a b b' : D} (m : a ⟶ b) (h : b = b') : Conj (m ≫ eqToHom h) m :=
  ⟨rfl, h, by simp⟩

lemma inv {D : Type u} [Groupoid.{v} D] {a b a' b' : D} {m : a ⟶ b} {m' : a' ⟶ b'}
    (h : Conj m m') : Conj (CategoryTheory.inv m) (CategoryTheory.inv m') := by
  obtain ⟨h₁, h₂, rfl⟩ := h
  subst h₁ h₂
  exact ⟨rfl, rfl, by simp⟩

lemma map {D' : Type*} [Category D'] (F : D ⥤ D') {a b a' b' : D} {m : a ⟶ b} {m' : a' ⟶ b'}
    (h : Conj m m') : Conj (F.map m) (F.map m') := by
  obtain ⟨h₁, h₂, rfl⟩ := h
  subst h₁ h₂
  exact ⟨rfl, rfl, by simp⟩

/-- A morphism of `SingleObj Γ`, read in `Γ`. -/
def _root_.CDCompact.Bridge.toG {Γ : Type*} [Monoid Γ] {a b : SingleObj Γ} (m : a ⟶ b) : Γ := m

/-- In a one-object category, `Conj` is equality. -/
lemma eq_singleObj {Γ : Type*} [Monoid Γ] {a b a' b' : SingleObj Γ} {m : a ⟶ b} {m' : a' ⟶ b'}
    (h : Conj m m') : toG m = toG m' := by
  obtain ⟨h₁, h₂, rfl⟩ := h
  subst h₁ h₂
  simp

end Conj

end CDCompact.Bridge
