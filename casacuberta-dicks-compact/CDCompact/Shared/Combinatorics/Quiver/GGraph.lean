/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Combinatorics.Quiver.Basic
import Mathlib.Combinatorics.Quiver.Symmetric
import Mathlib.Algebra.Group.Action.Defs
import Mathlib.GroupTheory.GroupAction.Basic

/-!
# `G`-graphs

A **`G`-graph** is a `1`-dimensional `G`-CW complex: a graph with a `G`-action that is
*admissible*, meaning the action permutes the open cells and fixes a cell only via the identity.
In particular no group element reverses an edge, so one may choose a `G`-invariant orientation of
the edges and work with oriented edges (as in [SC25, §5] and Brown's presentation theorem).

We encode exactly that: a `Quiver` whose arrows *are* the positively oriented edges, with a
`G`-action on vertices and a `G`-action on the bundled type of arrows, compatible with source and
target.  Admissibility is then automatic — the action permutes oriented edges and preserves source
and target separately, so nothing can reverse an edge.

The payoff of bundling the arrows into `Quiver.Edges` is that both actions are ordinary Mathlib
`MulAction`s on honest types, so `MulAction.stabilizer` gives the paper's `G_v` and `G_e` with no
dependent-type contortions, and the compatibility axioms are equations between vertices rather
than heterogeneous equations between arrows.

## Main definitions

* `Quiver.Edges`: the bundled type of arrows of a quiver.
* `IsGGraph`: the compatibility of the two actions.
* `IsGGraph.act`: the action of `g : G` packaged as a prefunctor `V ⥤q V`, with `act_one` and
  `act_mul`.  This is the form needed to act on `Quiver.FreeGroupoid V`.
-/

universe u v w

namespace Quiver

/-- The bundled type of arrows of a quiver: an arrow together with its source and target.

Bundling lets a group act on arrows by an ordinary `MulAction`. -/
def Edges (V : Type v) [Quiver.{w} V] : Type max v w := Σ x y : V, (x ⟶ y)

namespace Edges

variable {V : Type v} [Quiver.{w} V]

/-- The source of a bundled arrow. -/
def src (e : Edges V) : V := e.1

/-- The target of a bundled arrow. -/
def tgt (e : Edges V) : V := e.2.1

/-- The underlying arrow of a bundled arrow. -/
def hom (e : Edges V) : e.src ⟶ e.tgt := e.2.2

/-- Bundle an arrow together with its source and target. -/
def mk {x y : V} (f : x ⟶ y) : Edges V := ⟨x, y, f⟩

@[simp] theorem src_mk {x y : V} (f : x ⟶ y) : (mk f).src = x := rfl
@[simp] theorem tgt_mk {x y : V} (f : x ⟶ y) : (mk f).tgt = y := rfl
@[simp] theorem hom_mk {x y : V} (f : x ⟶ y) : (mk f).hom = f := rfl
@[simp] theorem mk_hom (e : Edges V) : mk e.hom = e := rfl

/-- Bundling an arrow forgets a transport of its endpoints. -/
@[simp] theorem mk_homOfEq {x y x' y' : V} (f : x ⟶ y) (hx : x = x') (hy : y = y') :
    mk (Quiver.homOfEq f hx hy) = mk f := by
  subst hx; subst hy; rfl

end Edges

end Quiver

open Quiver

/-- A **`G`-graph**: a quiver of positively oriented edges together with compatible `G`-actions on
vertices and on edges.

Admissibility of the underlying action (no group element reverses an edge) is built in: the action
is on *oriented* edges and preserves source and target separately. -/
class IsGGraph (G : Type u) (V : Type v) [Group G] [Quiver.{w} V]
    [MulAction G V] [MulAction G (Edges V)] : Prop where
  /-- The action on edges is compatible with taking sources. -/
  smul_src : ∀ (g : G) (e : Edges V), (g • e).src = g • e.src
  /-- The action on edges is compatible with taking targets. -/
  smul_tgt : ∀ (g : G) (e : Edges V), (g • e).tgt = g • e.tgt

namespace IsGGraph

section Stab

variable (G : Type u) {V : Type v} [Group G] [Quiver.{w} V]
  [MulAction G V] [MulAction G (Edges V)]

/-- The stabilizer `G_v` of a vertex. -/
def vertexStab (v : V) : Subgroup G := MulAction.stabilizer G v

/-- The stabilizer `G_e` of an oriented edge. -/
def edgeStab (e : Edges V) : Subgroup G := MulAction.stabilizer G e

omit [Quiver V] [MulAction G (Edges V)] in
@[simp] theorem mem_vertexStab {v : V} {g : G} : g ∈ vertexStab G v ↔ g • v = v := Iff.rfl
omit [MulAction G V] in
@[simp] theorem mem_edgeStab {e : Edges V} {g : G} : g ∈ edgeStab G e ↔ g • e = e := Iff.rfl

end Stab

variable {G : Type u} {V : Type v} [Group G] [Quiver.{w} V]
  [MulAction G V] [MulAction G (Edges V)] [IsGGraph G V]

attribute [simp] smul_src smul_tgt

/-- The action of `g` on an arrow, with source and target rewritten to the expected form. -/
def homSMul (g : G) {x y : V} (f : x ⟶ y) : (g • x ⟶ g • y) :=
  Quiver.homOfEq (g • Edges.mk f).hom (smul_src g (Edges.mk f)) (smul_tgt g (Edges.mk f))

theorem homSMul_heq (g : G) {x y : V} (f : x ⟶ y) :
    homSMul g f ≍ (g • Edges.mk f).hom :=
  Quiver.homOfEq_heq _ _ _

@[simp] theorem smul_edges_mk (g : G) {x y : V} (f : x ⟶ y) :
    g • Edges.mk f = Edges.mk (homSMul g f) :=
    ((Edges.mk_homOfEq _ _ _).trans (Edges.mk_hom _)).symm
/-- The action of `g : G` on the graph, packaged as a prefunctor.

This is the form in which the action can be pushed through `Quiver.freeGroupoidFunctor` to act on
the fundamental groupoid. -/
@[simps]
def act (g : G) : V ⥤q V where
  obj x := g • x
  map f := homSMul g f

theorem act_one : act (1 : G) = Prefunctor.id V := by
  refine Prefunctor.ext' (fun x => one_smul G x) fun x y f => eq_of_heq ?_
  refine (homSMul_heq (1 : G) f).trans ?_
  exact (congr_arg_heq (fun e : Edges V => e.hom) (one_smul G (Edges.mk f))).trans
    (Quiver.homOfEq_heq _ _ _).symm

theorem act_mul (g h : G) :
    act (V := V) (g * h : G) = (act (V := V) h).comp (act (V := V) g) := by
  refine Prefunctor.ext' (fun x => mul_smul g h x) fun x y f => eq_of_heq ?_
  refine (homSMul_heq (g * h : G) f).trans ?_
  refine HEq.trans ?_ (Quiver.homOfEq_heq _ _ _).symm
  refine (congr_arg_heq (fun e : Edges V => e.hom) (mul_smul g h (Edges.mk f))).trans ?_
  refine HEq.trans ?_ (homSMul_heq g (homSMul h f)).symm
  exact congr_arg_heq (fun e => (g • e).hom) (smul_edges_mk h f)

/-- The stabilizer of an edge is contained in the stabilizer of its source. -/
theorem edgeStab_le_vertexStab_src (e : Edges V) :
    edgeStab G e ≤ vertexStab G e.src := by
  intro g hg
  have h : (g • e).src = e.src := by rw [show g • e = e from hg]
  simpa using h

/-- The stabilizer of an edge is contained in the stabilizer of its target. -/
theorem edgeStab_le_vertexStab_tgt (e : Edges V) :
    edgeStab G e ≤ vertexStab G e.tgt := by
  intro g hg
  have h : (g • e).tgt = e.tgt := by rw [show g • e = e from hg]
  simpa using h


/-- Two arrows with the same bundled form are equal, up to the transport of their endpoints.

This is the general form of `homSMul_eq_homOfEq` (which is the case `f' = g • f`): an equation
between bundled edges is an equation between arrows once the endpoints are identified. -/
theorem hom_eq_homOfEq_of_mk_eq {x y x' y' : V} (f : x ⟶ y) (f' : x' ⟶ y')
    (h : Edges.mk f = Edges.mk f') (hx : x = x') (hy : y = y') :
    f = Quiver.homOfEq f' hx.symm hy.symm := by
  subst hx; subst hy
  refine eq_of_heq ((congr_arg_heq (fun e : Edges V => e.hom) h).trans ?_)
  exact (Quiver.homOfEq_heq _ _ f').symm

end IsGGraph
