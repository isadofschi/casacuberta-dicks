/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Finite groups acting on finite trees have a fixed vertex

A *finite tree* is given by finite sets of vertices `V` and edges `E`, endpoint maps
`src tgt : E → V`, and the condition that the augmented incidence complex
`0 → ℤ[E] → ℤ[V] → ℤ → 0`, with `e ↦ δ_{tgt e} - δ_{src e}`, is exact (`IsTree`). This is the
form produced by the cellular chains of a `1`-dimensional acyclic CW complex. A group acting
on `V` and `E` compatibly with `src` and `tgt` (so without inversions) fixes a vertex
(`IsTree.exists_fixed`).

The proof is by leaf pruning, done on chains:
* `|V| = |E| + 1` (rank–nullity over `ℤ`), so `∑ deg = 2|V| - 2` and some vertex has degree
  `≤ 1`. A tree has no loops and no isolated vertex once `|V| ≥ 2`.
* If every vertex is a leaf, the tree is one edge, and that edge is fixed.
* Otherwise the vertices of degree `≥ 2` span an invariant subtree with fewer vertices. A
  reduced cycle on it bounds a chain `c`, and `c` vanishes on each leaf edge because evaluating
  at the leaf gives `± c_e = 0`.

This is [Serre, *Trees*, I.6.1, Prop. 19] for finite trees, which is the case used in [OS02, §4].

## References

* [Serre] J.-P. Serre, *Trees*, Springer, 1980.
-/

open Finsupp

namespace CDCompact.Tree

universe u

variable {V E : Type u}

/-- The incidence boundary `e ↦ δ_{tgt e} - δ_{src e}`. -/
noncomputable def bd (src tgt : E → V) : (E →₀ ℤ) →ₗ[ℤ] (V →₀ ℤ) :=
  linearCombination ℤ (fun e => single (tgt e) 1 - single (src e) 1)

/-- The augmentation. -/
noncomputable def aug : (V →₀ ℤ) →ₗ[ℤ] ℤ := linearCombination ℤ (fun _ => 1)

/-- A tree: nonempty, `H₁ = 0`, and reduced `H₀ = 0`. -/
structure IsTree (src tgt : E → V) : Prop where
  nonempty : Nonempty V
  injective : Function.Injective (bd src tgt)
  exact : ∀ z, aug z = 0 → ∃ c, bd src tgt c = z

variable {src tgt : E → V}

@[simp] lemma bd_single (e : E) (n : ℤ) :
    bd src tgt (single e n) = n • (single (tgt e) 1 - single (src e) 1) := by
  simp [bd]

@[simp] lemma aug_single (v : V) (n : ℤ) : aug (single v n) = n := by simp [aug]

lemma aug_bd (c : E →₀ ℤ) : aug (bd src tgt c) = 0 := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
  | single e n => simp

lemma bd_apply [Fintype E] [DecidableEq V] (c : E →₀ ℤ) (v : V) :
    bd src tgt c v = ∑ e, c e * ((if tgt e = v then 1 else 0) - (if src e = v then 1 else 0)) := by
  classical
  rw [bd, linearCombination_apply, Finsupp.sum_fintype _ _ (by simp), Finset.sum_apply']
  refine Finset.sum_congr rfl fun e _ => ?_
  simp [single_apply]

namespace IsTree

variable (ht : IsTree src tgt)
include ht

lemma src_ne_tgt (e : E) : src e ≠ tgt e := by
  intro h
  have := ht.injective (a₁ := single e 1) (a₂ := 0) (by simp [h])
  simpa using congrArg (fun f => f e) this

lemma card_vertices [Fintype V] [Fintype E] : Fintype.card V = Fintype.card E + 1 := by
  have hsurj : LinearMap.range (aug : (V →₀ ℤ) →ₗ[ℤ] ℤ) = ⊤ := by
    obtain ⟨v⟩ := ht.nonempty
    refine LinearMap.range_eq_top.mpr fun n => ⟨single v n, by simp⟩
  have hker : LinearMap.ker (aug : (V →₀ ℤ) →ₗ[ℤ] ℤ) = LinearMap.range (bd src tgt) := by
    ext z
    refine ⟨fun hz => ?_, ?_⟩
    · obtain ⟨c, hc⟩ := ht.exact z hz
      exact ⟨c, hc⟩
    · rintro ⟨c, rfl⟩
      exact aug_bd c
  have h := LinearMap.finrank_range_add_finrank_ker (aug : (V →₀ ℤ) →ₗ[ℤ] ℤ)
  rw [hsurj, hker, finrank_top, Module.finrank_self,
    (LinearEquiv.ofInjective _ ht.injective).finrank_eq.symm, Module.finrank_finsupp_self,
    Module.finrank_finsupp_self] at h
  omega

/-- No isolated vertex in a tree with two vertices. -/
lemma exists_edge_at [Fintype E] [DecidableEq V] {v w : V} (hvw : v ≠ w) :
    ∃ e, src e = v ∨ tgt e = v := by
  by_contra hne
  push Not at hne
  obtain ⟨c, hc⟩ := ht.exact (single v 1 - single w 1) (by simp)
  have h := congrArg (fun f => f v) hc
  simp only [bd_apply, Finsupp.sub_apply, single_eq_same, single_apply, hvw.symm, ite_false] at h
  rw [Finset.sum_eq_zero fun e _ => by simp [(hne e).1, (hne e).2]] at h
  simp at h

/-- Evaluating a boundary at a leaf. -/
lemma bd_apply_leaf [Fintype E] [DecidableEq V] {ℓ : V} {e : E}
    (hle : ∀ e', (src e' = ℓ ∨ tgt e' = ℓ) → e' = e) (he : src e = ℓ ∨ tgt e = ℓ)
    (c : E →₀ ℤ) : bd src tgt c ℓ = c e ∨ bd src tgt c ℓ = - c e := by
  rw [bd_apply, Finset.sum_eq_single e (fun e' _ hne => by
      have : ¬(src e' = ℓ ∨ tgt e' = ℓ) := fun h => hne (hle e' h)
      push Not at this
      simp [this.1, this.2]) (by simp)]
  rcases he with h | h
  · have : tgt e ≠ ℓ := fun h' => ht.src_ne_tgt e (h.trans h'.symm)
    right; simp [h, this]
  · have : src e ≠ ℓ := fun h' => ht.src_ne_tgt e (h'.trans h.symm)
    left; simp [h, this]

end IsTree

/-! ### Restriction to a set of vertices -/

section Restrict

variable (P : V → Prop) (src tgt)

/-- The edges with both endpoints in `P`. -/
abbrev REdge := {e : E // P (src e) ∧ P (tgt e)}

/-- Restricted endpoints. -/
def rsrc : REdge src tgt P → {v // P v} := fun e => ⟨src e.1, e.2.1⟩
/-- Restricted endpoints. -/
def rtgt : REdge src tgt P → {v // P v} := fun e => ⟨tgt e.1, e.2.2⟩

variable {P src tgt}

lemma mapDomain_bd (c : REdge src tgt P →₀ ℤ) :
    mapDomain Subtype.val (bd (rsrc src tgt P) (rtgt src tgt P) c) =
      bd src tgt (mapDomain Subtype.val c) := by
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, mapDomain_add, hx, hy, mapDomain_add, map_add]
  | single e n =>
    rw [bd_single, mapDomain_single, bd_single, mapDomain_smul,
      show ∀ a b : {v // P v} →₀ ℤ, mapDomain Subtype.val (a - b) =
        mapDomain Subtype.val a - mapDomain Subtype.val b from
        fun a b => map_sub (mapDomain.addMonoidHom Subtype.val) a b,
      mapDomain_single, mapDomain_single]
    rfl

lemma aug_mapDomain (z : {v // P v} →₀ ℤ) : aug (mapDomain Subtype.val z) = aug z := by
  induction z using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [mapDomain_add, map_add, hx, hy, map_add]
  | single v n => simp [mapDomain_single]

end Restrict

/-! ### Group actions -/

/-- The action on an invariant subtype. -/
@[reducible] def subAction {G : Type*} [Group G] {α : Type*} [MulAction G α] (p : α → Prop)
    (hp : ∀ (g : G) a, p a → p (g • a)) : MulAction G {a // p a} where
  smul g a := ⟨g • a.1, hp g a.1 a.2⟩
  one_smul a := Subtype.ext (one_smul G a.1)
  mul_smul g h a := Subtype.ext (mul_smul g h a.1)

/-- **A group acting on a finite tree without inversions fixes a vertex.** -/
theorem IsTree.exists_fixed : ∀ (n : ℕ) {V E : Type u} [Finite V] [Finite E]
    {src tgt : E → V} (_ : IsTree src tgt) (_ : Nat.card V = n)
    (G : Type*) [Group G] [MulAction G V] [MulAction G E]
    (_ : ∀ (g : G) e, src (g • e) = g • src e) (_ : ∀ (g : G) e, tgt (g • e) = g • tgt e),
    ∃ v : V, ∀ g : G, g • v = v := by
  intro n
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  intro V E _ _ src tgt ht hn G _ _ _ hs htg
  classical
  have := Fintype.ofFinite V
  have := Fintype.ofFinite E
  have hcard := ht.card_vertices
  rw [Nat.card_eq_fintype_card] at hn
  -- incidence sets and degrees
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
  have hinc_smul : ∀ (g : G) v, (inc (g • v)).card = (inc v).card := by
    intro g v
    refine Finset.card_bij (fun e _ => g⁻¹ • e) ?_ ?_ ?_
    · intro e he
      simp only [inc, Finset.mem_filter, Finset.mem_univ, true_and] at he ⊢
      rw [hs, htg]
      rcases he with h | h
      · left; rw [h, inv_smul_smul]
      · right; rw [h, inv_smul_smul]
    · intro e _ e' _ h; exact smul_left_cancel _ h
    · intro e he
      refine ⟨g • e, ?_, by simp⟩
      simp only [inc, Finset.mem_filter, Finset.mem_univ, true_and] at he ⊢
      rw [hs, htg]
      rcases he with h | h
      · left; rw [h]
      · right; rw [h]
  -- the unique edge at a degree-one vertex
  have hleaf : ∀ ℓ e, (inc ℓ).card ≤ 1 → (src e = ℓ ∨ tgt e = ℓ) →
      ∀ e', (src e' = ℓ ∨ tgt e' = ℓ) → e' = e := by
    intro ℓ e hℓ he e' he'
    exact Finset.card_le_one.mp hℓ e' (by simp [inc, he']) e (by simp [inc, he])
  by_cases hE : Fintype.card E = 0
  · -- a single vertex
    have hV1 : Fintype.card V = 1 := by omega
    obtain ⟨v, hv⟩ := Fintype.card_eq_one_iff.mp hV1
    exact ⟨v, fun g => (hv _).trans (hv v).symm⟩
  by_cases hbig : ∃ v, 2 ≤ (inc v).card
  · -- prune the leaves
    let P : V → Prop := fun v => 2 ≤ (inc v).card
    have hP : ∀ (g : G) v, P v → P (g • v) := fun g v h => by
      change 2 ≤ (inc (g • v)).card; rw [hinc_smul]; exact h
    have hPE : ∀ (g : G) (e : E), P (src e) ∧ P (tgt e) → P (src (g • e)) ∧ P (tgt (g • e)) :=
      fun g e h => by rw [hs, htg]; exact ⟨hP g _ h.1, hP g _ h.2⟩
    let _ : MulAction G {v // P v} := subAction P hP
    let _ : MulAction G (REdge src tgt P) := subAction _ hPE
    obtain ⟨ℓ₀, hℓ₀⟩ : ∃ ℓ, ¬P ℓ := by
      by_contra hall
      push Not at hall
      have := Finset.sum_le_sum (fun v (_ : v ∈ Finset.univ) => hall v)
      simp only [Finset.sum_const, Finset.card_univ, smul_eq_mul] at this
      omega
    have hlt : Nat.card {v // P v} < n := by
      rw [Nat.card_eq_fintype_card, ← hn, Fintype.card_subtype]
      exact Finset.card_lt_card (Finset.filter_ssubset.mpr ⟨ℓ₀, Finset.mem_univ _, hℓ₀⟩)
    -- the restricted tree
    have hsub : IsTree (rsrc src tgt P) (rtgt src tgt P) := by
      refine ⟨⟨⟨_, hbig.choose_spec⟩⟩, ?_, ?_⟩
      · intro c c' h
        have := congrArg (mapDomain Subtype.val) h
        rw [mapDomain_bd, mapDomain_bd] at this
        exact mapDomain_injective Subtype.val_injective (ht.injective this)
      · intro z' hz'
        obtain ⟨c, hc⟩ := ht.exact (mapDomain Subtype.val z') (by rw [aug_mapDomain, hz'])
        have hc0 : ∀ e, ¬(P (src e) ∧ P (tgt e)) → c e = 0 := by
          intro e he
          obtain ⟨ℓ, hℓe, hℓ⟩ : ∃ ℓ, (src e = ℓ ∨ tgt e = ℓ) ∧ ¬ P ℓ := by
            by_cases h1 : P (src e)
            · exact ⟨tgt e, Or.inr rfl, fun h2 => he ⟨h1, h2⟩⟩
            · exact ⟨src e, Or.inl rfl, h1⟩
          have hle := hleaf ℓ e (Nat.le_of_lt_succ (not_le.mp hℓ)) hℓe
          have hz : bd src tgt c ℓ = 0 := by
            rw [hc]
            exact mapDomain_of_notMem_range _ _ (by rintro ⟨x, rfl⟩; exact hℓ x.2)
          rcases ht.bd_apply_leaf hle hℓe c with h | h
          · rw [h] at hz; exact hz
          · rw [h, neg_eq_zero] at hz; exact hz
        refine ⟨comapDomain Subtype.val c Subtype.val_injective.injOn, ?_⟩
        apply mapDomain_injective Subtype.val_injective
        rw [mapDomain_bd, ← hc]
        congr 1
        refine mapDomain_comapDomain _ Subtype.val_injective c ?_
        intro e he
        by_contra hne
        exact (mem_support_iff.mp he) (hc0 e (fun h => hne ⟨⟨e, h⟩, rfl⟩))
    obtain ⟨v, hv⟩ := ih _ hlt hsub rfl G (fun g e => Subtype.ext (hs g e.1))
      (fun g e => Subtype.ext (htg g e.1))
    exact ⟨v.1, fun g => congrArg Subtype.val (hv g)⟩
  · -- every vertex is a leaf: one edge
    push Not at hbig
    have hsum := Finset.sum_le_sum (fun v (_ : v ∈ Finset.univ) =>
      Nat.le_of_lt_succ (hbig v))
    simp only [Finset.sum_const, Finset.card_univ, smul_eq_mul, mul_one] at hsum
    have hE1 : Fintype.card E = 1 := by omega
    obtain ⟨e, he⟩ := Fintype.card_eq_one_iff.mp hE1
    exact ⟨src e, fun g => by rw [← hs, he (g • e), he e]⟩

end CDCompact.Tree
