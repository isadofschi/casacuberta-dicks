/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.GCW.Tree.FixedPoint

/-!
# Combinatorics of finite trees: leaves and leaf removal

For an `IsTree src tgt` (see `CDCompact.Tree.FixedPoint`) with at least one edge:

* `IsTree.exists_leaf`: there is a vertex incident to exactly one edge;
* `IsTree.removeLeaf`: deleting that leaf and its edge leaves a tree (`leafSrc`, `leafTgt`);
* `IsTree.single_vertex`: a tree without edges has exactly one vertex.
-/

open Finsupp

namespace CDCompact.Tree

universe u

variable {V E : Type u} {src tgt : E → V}

namespace IsTree

variable (ht : IsTree src tgt)
include ht

/-- A finite tree with an edge has a leaf: a vertex meeting exactly one edge. -/
theorem exists_leaf [Finite V] [Finite E] (hE : Nonempty E) :
    ∃ (ℓ : V) (e : E), (src e = ℓ ∨ tgt e = ℓ) ∧ ∀ e', (src e' = ℓ ∨ tgt e' = ℓ) → e' = e := by
  classical
  have := Fintype.ofFinite V
  have := Fintype.ofFinite E
  have hcard := ht.card_vertices
  obtain ⟨e₀⟩ := hE
  have hEpos : 0 < Fintype.card E := Fintype.card_pos_iff.mpr ⟨e₀⟩
  let inc : V → Finset E := fun v => Finset.univ.filter (fun e => src e = v ∨ tgt e = v)
  have hdeg_sum : ∑ v, (inc v).card = 2 * Fintype.card E := by
    have h1 : ∀ v, (inc v).card = (Finset.univ.filter (fun e => src e = v)).card +
        (Finset.univ.filter (fun e => tgt e = v)).card := by
      intro v
      rw [← Finset.card_union_of_disjoint]
      · congr 1; ext e; simp [inc]
      · rw [Finset.disjoint_filter]
        intro e _ h1 h2
        exact ht.src_ne_tgt e (h1.trans h2.symm)
    simp only [h1, Finset.sum_add_distrib]
    rw [← Finset.card_eq_sum_card_fiberwise (fun e _ => Finset.mem_univ (src e)),
      ← Finset.card_eq_sum_card_fiberwise (fun e _ => Finset.mem_univ (tgt e))]
    simp [two_mul]
  obtain ⟨v, hv⟩ : ∃ v, (inc v).card < 2 := by
    by_contra hall
    push Not at hall
    have := Finset.sum_le_sum (fun v (_ : v ∈ Finset.univ) => hall v)
    simp only [Finset.sum_const, Finset.card_univ, smul_eq_mul] at this
    omega
  have hV2 : 1 < Fintype.card V := by omega
  obtain ⟨w, hw⟩ := Fintype.exists_ne_of_one_lt_card hV2 v
  obtain ⟨e, he⟩ := ht.exists_edge_at hw.symm
  refine ⟨v, e, he, fun e' he' => ?_⟩
  exact Finset.card_le_one.mp (Nat.le_of_lt_succ hv) e' (by simp [inc, he']) e (by simp [inc, he])

/-- A tree with no edges has exactly one vertex. -/
theorem single_vertex [Finite V] [Finite E] (hE : IsEmpty E) :
    Subsingleton V ∧ Nonempty V := by
  have := Fintype.ofFinite V
  have := Fintype.ofFinite E
  have hcard := ht.card_vertices
  have h0 : Fintype.card E = 0 := Fintype.card_eq_zero_iff.mpr hE
  refine ⟨Fintype.card_le_one_iff_subsingleton.mp (by omega), ht.nonempty⟩

end IsTree

/-! ### Leaf removal -/

section Leaf

variable (src tgt) {ℓ : V} {e : E}

/-- The source map after deleting the leaf `ℓ` and its unique edge `e`. -/
def leafSrc (hle : ∀ e', (src e' = ℓ ∨ tgt e' = ℓ) → e' = e) :
    {e' : E // e' ≠ e} → {v : V // v ≠ ℓ} :=
  fun e' => ⟨src e'.1, fun h => e'.2 (hle _ (Or.inl h))⟩

/-- The target map after deleting the leaf `ℓ` and its unique edge `e`. -/
def leafTgt (hle : ∀ e', (src e' = ℓ ∨ tgt e' = ℓ) → e' = e) :
    {e' : E // e' ≠ e} → {v : V // v ≠ ℓ} :=
  fun e' => ⟨tgt e'.1, fun h => e'.2 (hle _ (Or.inr h))⟩

variable {src tgt}

lemma mapDomain_bd_leaf (hle : ∀ e', (src e' = ℓ ∨ tgt e' = ℓ) → e' = e)
    (c : {e' : E // e' ≠ e} →₀ ℤ) :
    mapDomain Subtype.val (bd (leafSrc src tgt hle) (leafTgt src tgt hle) c) =
      bd src tgt (mapDomain Subtype.val c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, mapDomain_add, hx, hy, mapDomain_add, map_add]
  | single e n =>
    rw [bd_single, mapDomain_single, bd_single, mapDomain_smul,
      show ∀ a b : {v // v ≠ ℓ} →₀ ℤ, mapDomain Subtype.val (a - b) =
        mapDomain Subtype.val a - mapDomain Subtype.val b from
        fun a b => map_sub (mapDomain.addMonoidHom Subtype.val) a b,
      mapDomain_single, mapDomain_single]
    rfl

/-- Removing a leaf and its edge from a finite tree leaves a tree. -/
theorem IsTree.removeLeaf [Finite V] [Finite E] (ht : IsTree src tgt)
    (hle : ∀ e', (src e' = ℓ ∨ tgt e' = ℓ) → e' = e) (he : src e = ℓ ∨ tgt e = ℓ) :
    IsTree (leafSrc src tgt hle) (leafTgt src tgt hle) := by
  classical
  have := Fintype.ofFinite V
  have := Fintype.ofFinite E
  refine ⟨?_, ?_, ?_⟩
  · by_cases h : src e = ℓ
    · exact ⟨⟨tgt e, fun h' => ht.src_ne_tgt e (h.trans h'.symm)⟩⟩
    · exact ⟨⟨src e, h⟩⟩
  · intro c c' h
    have := congrArg (mapDomain Subtype.val) h
    rw [mapDomain_bd_leaf, mapDomain_bd_leaf] at this
    exact mapDomain_injective Subtype.val_injective (ht.injective this)
  · intro z' hz'
    obtain ⟨c, hc⟩ := ht.exact (mapDomain Subtype.val z') (by rw [aug_mapDomain, hz'])
    have hce : c e = 0 := by
      have hz : bd src tgt c ℓ = 0 := by
        rw [hc]
        exact mapDomain_of_notMem_range _ _ (by rintro ⟨x, hx⟩; exact x.2 hx)
      rcases ht.bd_apply_leaf hle he c with h | h
      · rw [h] at hz; exact hz
      · rw [h, neg_eq_zero] at hz; exact hz
    refine ⟨comapDomain Subtype.val c Subtype.val_injective.injOn, ?_⟩
    apply mapDomain_injective Subtype.val_injective
    rw [mapDomain_bd_leaf, ← hc]
    congr 1
    refine mapDomain_comapDomain _ Subtype.val_injective c ?_
    intro e' he'
    by_contra hne
    have : e' = e := by
      by_contra h
      exact hne ⟨⟨e', h⟩, rfl⟩
    exact (mem_support_iff.mp he') (this ▸ hce)

/-- One edge fewer after leaf removal. -/
lemma card_leaf_edges [Finite E] (e : E) :
    Nat.card {e' : E // e' ≠ e} + 1 = Nat.card E := by
  classical
  have := Fintype.ofFinite E
  simp only [Nat.card_eq_fintype_card]
  rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq]
  have : 0 < Fintype.card E := Fintype.card_pos_iff.mpr ⟨e⟩
  omega

/-- One vertex fewer after leaf removal. -/
lemma card_leaf_vertices [Finite V] (ℓ : V) :
    Nat.card {v : V // v ≠ ℓ} + 1 = Nat.card V := by
  classical
  have := Fintype.ofFinite V
  simp only [Nat.card_eq_fintype_card]
  rw [Fintype.card_subtype_compl, Fintype.card_subtype_eq]
  have : 0 < Fintype.card V := Fintype.card_pos_iff.mpr ⟨ℓ⟩
  omega

end Leaf

end CDCompact.Tree
