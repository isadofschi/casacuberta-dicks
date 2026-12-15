/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps

/-!
# Morphisms of the free groupoid represented by walks in a set of edges

`K.WalkRep S m` says that the morphism `m` of the free groupoid of the graph of `K` is the
morphism of an edge walk all of whose edges lie in `S` (up to `eqToHom`s at the ends). This
property is closed under identities, composition and inverses, and holds for every edge in `S`.
With `S = univ`, every morphism is a walk (`walkRep_univ`, by `Quiver.FreeGroupoid.hom_rec`).
-/

open CategoryTheory

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- `m` is (up to `eqToHom`s) the morphism of a walk with edges in `S`. -/
def WalkRep (S : Set K.E) {a b : Quiver.FreeGroupoid K.V} (m : a ⟶ b) : Prop :=
  ∃ (x y : K.V) (hx : a = vtx K x) (hy : vtx K y = b) (l : List (K.E × Bool))
    (hl : IsWalk K.src K.tgt x l) (hend : walkEnd K.src K.tgt x l = y),
    (∀ p ∈ l, p.1 ∈ S) ∧ m = eqToHom hx ≫ K.wh x l hl y hend ≫ eqToHom hy

variable {K}

/-- The vertex of an object of the free groupoid. -/
def objV (a : Quiver.FreeGroupoid K.V) : K.V :=
  (show CategoryTheory.Quotient (@Quiver.FreeGroupoid.redStep K.V K.quiver) from a).as

lemma eq_vtx_objV (a : Quiver.FreeGroupoid K.V) : a = vtx K (objV a) := rfl

lemma objV_vtx (x : K.V) : objV (vtx K x) = x := rfl

lemma vtx_injective {x y : K.V} (h : vtx K x = vtx K y) : x = y := by
  rw [← objV_vtx x, ← objV_vtx y, h]

lemma walkRep_eqToHom (S : Set K.E) {a b : Quiver.FreeGroupoid K.V} (h : a = b) :
    K.WalkRep S (eqToHom h) := by
  refine ⟨objV a, objV a, eq_vtx_objV a, (eq_vtx_objV a).symm.trans h, [], trivial, rfl,
    by simp, ?_⟩
  subst h
  simp only [wh, walkHom]
  rfl

lemma walkRep_comp (S : Set K.E) {a b c : Quiver.FreeGroupoid K.V} {m₁ : a ⟶ b} {m₂ : b ⟶ c}
    (h₁ : K.WalkRep S m₁) (h₂ : K.WalkRep S m₂) : K.WalkRep S (m₁ ≫ m₂) := by
  obtain ⟨x₁, y₁, hx₁, hy₁, l₁, hl₁, he₁, hS₁, rfl⟩ := h₁
  obtain ⟨x₂, y₂, hx₂, hy₂, l₂, hl₂, he₂, hS₂, rfl⟩ := h₂
  have hyx : y₁ = x₂ := vtx_injective (hy₁.trans hx₂)
  subst hyx
  have hl : IsWalk K.src K.tgt x₁ (l₁ ++ l₂) :=
    (isWalk_append x₁ l₁ l₂).mpr ⟨hl₁, he₁ ▸ hl₂⟩
  have hend : walkEnd K.src K.tgt x₁ (l₁ ++ l₂) = y₂ := by rw [walkEnd_append, he₁, he₂]
  refine ⟨x₁, y₂, hx₁, hy₂, l₁ ++ l₂, hl, hend, fun p hp => ?_, ?_⟩
  · rcases List.mem_append.mp hp with hp | hp
    · exact hS₁ p hp
    · exact hS₂ p hp
  · rw [wh_append x₁ l₁ l₂ hl y₁ he₁ y₂ hend]
    simp only [Category.assoc, eqToHom_trans_assoc, eqToHom_refl, Category.id_comp]

lemma walkRep_inv (S : Set K.E) {a b : Quiver.FreeGroupoid K.V} {m : a ⟶ b}
    (h : K.WalkRep S m) : K.WalkRep S (inv m) := by
  obtain ⟨x, y, hx, hy, l, hl, he, hS, rfl⟩ := h
  obtain ⟨hl', he'⟩ := isWalk_rev x l hl
  rw [he] at hl' he'
  refine ⟨y, x, hy.symm, hx.symm, rev l, hl', he', fun p hp => ?_, ?_⟩
  · simp only [rev, List.mem_reverse, List.mem_map] at hp
    obtain ⟨q, hq, rfl⟩ := hp
    exact hS q hq
  · rw [wh_rev x l hl y he hl' he', IsIso.inv_comp, IsIso.inv_comp, inv_eqToHom, inv_eqToHom,
      Groupoid.inv_eq_inv, Category.assoc]

lemma walkRep_edge (S : Set K.E) {e : K.E} (he : e ∈ S) : K.WalkRep S (edgeHom K e) := by
  refine ⟨K.src e, K.tgt e, rfl, rfl, [(e, true)], ⟨by simp [stStart], trivial⟩, rfl,
    by simpa using he, ?_⟩
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id, wh, walkHom]
  rfl

/-- Every morphism of the free groupoid is a walk. -/
lemma walkRep_univ {a b : Quiver.FreeGroupoid K.V} (m : a ⟶ b) : K.WalkRep Set.univ m := by
  refine Quiver.FreeGroupoid.hom_rec (motive := fun {x y} m => K.WalkRep Set.univ m)
    ?_ ?_ ?_ ?_ m
  · intro x y f
    obtain ⟨e, rfl, rfl⟩ := f
    exact walkRep_edge _ (Set.mem_univ e)
  · intro x y f
    obtain ⟨e, rfl, rfl⟩ := f
    exact walkRep_inv _ (walkRep_edge _ (Set.mem_univ e))
  · intro x
    exact walkRep_eqToHom _ rfl
  · intro x y z f g hf hg
    exact walkRep_comp _ hf hg

end CDCompact.Comb.CombComplex
