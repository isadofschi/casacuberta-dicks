/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Combinatorics.Quiver.GGraph
import CDCompact.Cited.Brown.BrownData

/-!
# Brown's choices: from a `G`-graph to `BrownData`

Brown's presentation of `Γ` is not read off a `G`-graph `X₁` directly; it depends on a number of
*choices* ([Br], [SC25]):

* a **tree of representatives** `T ⊆ X₁`, whose vertex set `V` is a set of representatives of the
  orbits of vertices;
* a set `E` of representatives of the orbits of oriented edges, chosen so that `s(e) ∈ V` for every
  `e ∈ E` and so that every oriented edge of `T` lies in `E`;
* for each `e ∈ E`, the representative `w(e) ∈ V` equivalent to `t(e)`, and an element `g_e ∈ G`
  with `t(e) = g_e · w(e)`, normalized so that `g_e = 1` when `e ∈ T`.

`Choices` bundles exactly that, and `Choices.toBrownData` produces the `BrownData G` that
`Cited.Brown.Presentation` turns into `Γ`.  The vertex and edge groups come out as literal
stabilizers, `G_v = MulAction.stabilizer G (vrep v)` and `G_e = MulAction.stabilizer G (erep e)`.

## `Choices` is data, not a theorem

This file does **not** prove that choices exist.  The existence of a tree of representatives needs
Zorn's lemma in general, and in the applications the choices are given explicitly.

## The tree, and the trap it avoids

The spanning tree is encoded exactly as in `BrownData`: by a parent function `par` together with a
terminating `depth`.  Combined with `par_tgt` and `par_g` this says that a tree edge `e` with
`par v = some e` runs from `vrep (src e)` to `1 • vrep v = vrep v` **in the graph itself** — both
endpoints are representatives, which is what "tree of representatives" means.  Recording the tree
this way means no separate consistency axiom is needed, and `Choices.toBrownData` can pass the
tree fields through unchanged.
-/

universe u v w

open Quiver

namespace IsGGraph

variable {G : Type u} {X : Type v} [Group G] [Quiver.{w} X]
  [MulAction G X] [MulAction G (Edges X)] [IsGGraph G X]

set_option linter.checkUnivs false in
variable (G X) in
/-- **Brown's choices** for a `G`-graph `X₁`: representatives of the orbits of vertices and of
oriented edges, a tree of representatives, and the elements `g_e`.

The fields `src`, `tgt`, `g` are Brown's `s(e)`, `w(e)` and `g_e`.  Note that `tgt e` is the
*representative* equivalent to the actual target of `erep e`, the two being related by
`erep_tgt : (erep e).tgt = g e • vrep (tgt e)`. -/
structure Choices where
  /-- The index type of the chosen vertex representatives. -/
  V : Type*
  /-- The index type of the chosen representatives of oriented edges. -/
  E : Type*
  /-- The chosen representative of the `v`-th orbit of vertices. -/
  vrep : V → X
  /-- The chosen representative of the `e`-th orbit of oriented edges. -/
  erep : E → Edges X
  /-- The index of the source of `erep e`, which is required to be a representative. -/
  src : E → V
  /-- Brown's `w(e)`: the index of the representative equivalent to the target of `erep e`. -/
  tgt : E → V
  /-- Brown's `g_e`, with `t(e) = g_e · w(e)`. -/
  g : E → G
  /-- The source of a chosen edge is a chosen vertex: `s(e) ∈ V`. -/
  erep_src : ∀ e, (erep e).src = vrep (src e)
  /-- The defining property of `w(e)` and `g_e`: `t(e) = g_e · w(e)`. -/
  erep_tgt : ∀ e, (erep e).tgt = g e • vrep (tgt e)
  /-- The chosen vertices meet every orbit. -/
  vrep_exists : ∀ x : X, ∃ (v : V) (a : G), x = a • vrep v
  /-- The chosen vertices meet every orbit at most once; this is what makes `w(e)` well defined. -/
  vrep_unique : ∀ (v v' : V) (a : G), a • vrep v = vrep v' → v = v'
  /-- The chosen oriented edges meet every orbit. -/
  erep_exists : ∀ e : Edges X, ∃ (i : E) (a : G), e = a • erep i
  /-- The chosen oriented edges meet every orbit at most once. -/
  erep_unique : ∀ (i i' : E) (a : G), a • erep i = erep i' → i = i'
  /-- The root of the tree of representatives; `vrep root` is the base vertex `v₀`. -/
  root : V
  /-- `par v` is the tree edge into `v`, so tree edges point away from the root. -/
  par : V → Option E
  /-- A certificate that following `par` terminates. -/
  depth : V → ℕ
  /-- The root has no parent edge. -/
  par_root : par root = none
  /-- Every non-root vertex has a parent edge. -/
  par_isSome : ∀ v, v ≠ root → (par v).isSome
  /-- The parent edge of `v` has `v` as its target representative. -/
  par_tgt : ∀ {v e}, par v = some e → tgt e = v
  /-- Brown's normalization `e ∈ T → g_e = 1`.  With `par_tgt` this says a tree edge runs between
  two representative vertices in the graph itself. -/
  par_g : ∀ {v e}, par v = some e → g e = 1
  /-- Moving to the parent strictly decreases `depth`. -/
  depth_lt : ∀ {v e}, par v = some e → depth (src e) < depth v

namespace Choices

variable (c : Choices G X)

/-- The base vertex `v₀`: the root of the tree of representatives. -/
abbrev basepoint : X := c.vrep c.root

omit [IsGGraph G X] in
/-- A tree edge runs from `vrep (src e)` to `vrep v` **in the graph**: both of its endpoints are
representative vertices, with no twisting by a group element.

This is the content of "tree of representatives", extracted from `par_tgt` and `par_g`. -/
theorem erep_tgt_of_par {v : c.V} {e : c.E} (h : c.par v = some e) :
    (c.erep e).tgt = c.vrep v := by
  rw [c.erep_tgt e, c.par_g h, c.par_tgt h, one_smul]

/-- The vertex group `G_v`: the stabilizer of the chosen vertex representative. -/
abbrev Gv (v : c.V) : Subgroup G := vertexStab G (c.vrep v)

/-- The edge group `G_e`: the stabilizer of the chosen edge representative. -/
abbrev Ge (e : c.E) : Subgroup G := edgeStab G (c.erep e)

theorem Ge_le_Gv_src (e : c.E) : c.Ge e ≤ c.Gv (c.src e) := by
  have h := edgeStab_le_vertexStab_src (G := G) (c.erep e)
  rw [c.erep_src e] at h
  exact h

theorem conj_mem_Gv_tgt (e : c.E) : ∀ a ∈ c.Ge e, (c.g e)⁻¹ * a * c.g e ∈ c.Gv (c.tgt e) := by
  intro a ha
  have h : a • (c.erep e).tgt = (c.erep e).tgt :=
    edgeStab_le_vertexStab_tgt (G := G) (c.erep e) ha
  rw [c.erep_tgt e] at h
  change ((c.g e)⁻¹ * a * c.g e) • c.vrep (c.tgt e) = c.vrep (c.tgt e)
  rw [mul_smul, mul_smul, h, inv_smul_smul]

/-- **Brown's choices produce Brown data.**

The vertex and edge groups are the stabilizers of the chosen representatives; `s`, `w`, `g` and the
whole tree are carried across unchanged.  This is the bridge from the geometry (a `G`-graph) to the
combinatorics that `Cited.Brown.Presentation` turns into `Γ`. -/
def toBrownData : BrownData G where
  V := c.V
  E := c.E
  Gv := c.Gv
  Ge := c.Ge
  src := c.src
  tgt := c.tgt
  g := c.g
  edge_le_src := c.Ge_le_Gv_src
  edge_le_tgt := c.conj_mem_Gv_tgt
  root := c.root
  par := c.par
  depth := c.depth
  par_root := c.par_root
  par_isSome := c.par_isSome
  par_tgt := c.par_tgt
  par_g := c.par_g
  depth_lt := c.depth_lt

@[simp] theorem toBrownData_V : c.toBrownData.V = c.V := rfl
@[simp] theorem toBrownData_E : c.toBrownData.E = c.E := rfl
@[simp] theorem toBrownData_Gv : c.toBrownData.Gv = c.Gv := rfl
@[simp] theorem toBrownData_Ge : c.toBrownData.Ge = c.Ge := rfl
@[simp] theorem toBrownData_src : c.toBrownData.src = c.src := rfl
@[simp] theorem toBrownData_tgt : c.toBrownData.tgt = c.tgt := rfl
@[simp] theorem toBrownData_g : c.toBrownData.g = c.g := rfl
@[simp] theorem toBrownData_root : c.toBrownData.root = c.root := rfl
@[simp] theorem toBrownData_par : c.toBrownData.par = c.par := rfl

/-! ### The tree of representatives, via `BrownData` -/

/-- The set of tree edges. -/
def T : Set c.E := c.toBrownData.T

theorem mem_T_of_par {v : c.V} {e : c.E} (h : c.par v = some e) : e ∈ c.T :=
  c.toBrownData.mem_T_of_par h

/-- A vertex with no parent edge is the root of the tree of representatives. -/
theorem eq_root_of_par_none {v : c.V} (h : c.par v = none) : v = c.root :=
  c.toBrownData.eq_root_of_par_none h

/-- **Induction along the tree of representatives**, from the root outwards. -/
theorem tree_induction {motive : c.V → Prop} (hroot : motive c.root)
    (hstep : ∀ (v : c.V) (e : c.E), c.par v = some e → motive (c.src e) → motive v)
    (v : c.V) : motive v :=
  c.toBrownData.tree_induction hroot hstep v

end Choices

end IsGGraph
