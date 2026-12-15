/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Algebra.Group.Subgroup.Basic

/-!
# Brown data: a graph of subgroups with a rooted spanning tree

This file defines `BrownData G`, the combinatorial input to K. S. Brown's presentation of the
group extension `Γ = π₁(X₁) · G` attached to a `G`-graph `X₁`.

## Why this and not a `G`-graph

Brown's theorem produces, from a `G`-graph `X₁` together with a number of *choices* (a `G`-invariant
orientation `P`, a tree of representatives `T ⊆ X₁`, a set `E` of representatives of `P/G`, and
elements `g_e ∈ G`), a presentation of `Γ`.  The construction of the moduli of representations
`M = ∏_{e ∈ E} C_𝔾(ρ₀(G_e))` and every one of its applications use *only* the resulting
combinatorial data, never the graph `X₁` itself.  We therefore take that data as primitive.

What remains is exactly a **graph of groups realized inside `G`, with a chosen rooted spanning
tree**:  vertex groups `G_v ≤ G`, edge groups `G_e ≤ G`, maps `src`, `tgt`, elements `g_e`, and a
spanning tree with all edges oriented away from the root.

## Conventions, and the trap to avoid

The field `tgt e` is Brown's `w(e)`: the *representative* vertex equivalent to the actual target
`t(e)` of the edge, **not** `t(e)` itself.  The two are related by `t(e) = g_e · w(e)`, and `t(e)`
lives in the graph, which we have deliberately deleted.  So `g` is the only trace of `t(e)` left.

## Main definitions

* `BrownData`: the structure itself.
* `BrownData.T`: the set of tree edges, derived from `par` rather than axiomatized.
* `BrownData.tree_induction`: induction along the spanning tree, from the root outwards.
-/

universe u v w

set_option linter.checkUnivs false in
/-- A **graph of subgroups of `G` with a rooted spanning tree**: the combinatorial data extracted
from a `G`-graph by the choices needed to apply Brown's theorem.

The vertex and edge index types `V` and `E` are the sets of *representatives* of the orbits of
vertices and of oriented edges.  For an edge `e`:

* `src e ∈ V` is the source `s(e)`, which is already a representative;
* `tgt e ∈ V` is Brown's `w(e)`, the representative equivalent to the target `t(e)`;
* `g e ∈ G` is Brown's `g_e`, the chosen element with `t(e) = g_e · w(e)`.

The spanning tree is encoded by the parent function `par`:  `par v` is the tree edge *into* `v`
(so tree edges are oriented away from the root), and `depth` is a certificate that following
parents terminates. -/
structure BrownData (G : Type u) [Group G] where
  /-- Representatives of the orbits of vertices. -/
  V : Type v
  /-- Representatives of the orbits of oriented edges. -/
  E : Type w
  /-- The vertex group `G_v ≤ G`, the stabilizer of the vertex representative `v`. -/
  Gv : V → Subgroup G
  /-- The edge group `G_e ≤ G`, the stabilizer of the edge representative `e`. -/
  Ge : E → Subgroup G
  /-- The source `s(e)` of an edge, which is already a vertex representative. -/
  src : E → V
  /-- Brown's `w(e)`: the vertex *representative* equivalent to the target `t(e)` of `e`.
  This is **not** `t(e)`; the two are related by `t(e) = g e · w(e)`. -/
  tgt : E → V
  /-- Brown's `g_e`: the chosen element of `G` with `t(e) = g_e · w(e)`. -/
  g : E → G
  /-- The edge group is contained in the vertex group at the source: `G_e ⊆ G_{s(e)}`. -/
  edge_le_src : ∀ e, Ge e ≤ Gv (src e)
  /-- The conjugated edge group is contained in the vertex group at `w(e)`:
  `g_e⁻¹ G_e g_e ⊆ G_{w(e)}`.  This holds because `t(e) = g_e · w(e)` and `G_e ⊆ G_{t(e)}`. -/
  edge_le_tgt : ∀ e, ∀ a ∈ Ge e, (g e)⁻¹ * a * g e ∈ Gv (tgt e)
  /-- The root `v₀` of the spanning tree, which is also the base vertex. -/
  root : V
  /-- `par v` is the spanning-tree edge whose target representative is `v`, or `none` at the root.
  Tree edges are thus oriented away from the root. -/
  par : V → Option E
  /-- A certificate that following `par` terminates.  Any function strictly decreasing along the
  parent relation will do; the distance to the root is the intended choice. -/
  depth : V → ℕ
  /-- The root has no parent edge. -/
  par_root : par root = none
  /-- Every non-root vertex has a parent edge. -/
  par_isSome : ∀ v, v ≠ root → (par v).isSome
  /-- A parent edge of `v` indeed has `v` as its target representative. -/
  par_tgt : ∀ {v e}, par v = some e → tgt e = v
  /-- Tree edges carry the trivial choice `g_e = 1`.  This is Brown's convention `e ∈ T → g_e = 1`,
  and it is what makes the relations of type (i) hold. -/
  par_g : ∀ {v e}, par v = some e → g e = 1
  /-- Moving to the parent strictly decreases `depth`. -/
  depth_lt : ∀ {v e}, par v = some e → depth (src e) < depth v

namespace BrownData

variable {G : Type u} [Group G] (D : BrownData G)

/-- The **tree of representatives** `T ⊆ E`: the edges used by the spanning tree.

This is derived from `par` rather than being a field, so no consistency axiom relating `T` and the
tree structure is needed. -/
def T : Set D.E := {e | ∃ v, D.par v = some e}

theorem mem_T_iff {e : D.E} : e ∈ D.T ↔ ∃ v, D.par v = some e := Iff.rfl

theorem mem_T_of_par {v : D.V} {e : D.E} (h : D.par v = some e) : e ∈ D.T := ⟨v, h⟩

/-- A vertex with no parent edge is the root. -/
theorem eq_root_of_par_none {v : D.V} (h : D.par v = none) : v = D.root := by
  by_contra hv
  have := D.par_isSome v hv
  rw [h] at this
  exact Bool.false_ne_true this

/-- Tree edges have `g_e = 1`. -/
theorem g_eq_one_of_mem_T {e : D.E} (he : e ∈ D.T) : D.g e = 1 := by
  obtain ⟨v, hv⟩ := he
  exact D.par_g hv

/-- **Induction along the spanning tree**, from the root outwards.

To prove a statement for every vertex it suffices to prove it at the root and to propagate it along
each tree edge from its source to its target. -/
theorem tree_induction {motive : D.V → Prop} (hroot : motive D.root)
    (hstep : ∀ (v : D.V) (e : D.E), D.par v = some e → motive (D.src e) → motive v)
    (v : D.V) : motive v := by
  match h : D.par v with
  | none => rw [D.eq_root_of_par_none h]; exact hroot
  | some e => exact hstep v e h (tree_induction hroot hstep (D.src e))
termination_by D.depth v
decreasing_by exact D.depth_lt h

end BrownData
