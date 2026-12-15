/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.Choices
import CDCompact.Cited.Brown.Semidirect
import CDCompact.Cited.Brown.Presentation

/-!
# The comparison map `Γ_presented → Γ_top`

Given Brown's choices `c` for a `G`-graph `X₁`, `Cited.Brown.Choices` produces
`c.toBrownData`, and `Cited.Brown.Presentation` presents a group `Γ` from it.  On the other side
`Cited.Brown.Semidirect` builds `Gamma c.basepoint`, the vertex group of the semidirect
product groupoid, sitting in the short exact sequence `1 → π₁(X₁,v₀) → Γ_top → G → 1`.

This file builds the comparison map between the two and shows it is compatible with the projections
to `G`.

## The building blocks

Every morphism of `Semi` out of `semiVertex v₀` is a pair `⟨a, p⟩` with `a : G` and `p` an edge
path from `a • v₀`.  We therefore never compose in `Semi`; we build the group element and the edge
path separately, in `Quiver.FreeGroupoid X`, where the simp set behaves.

* `edgeHom e` is the edge `erep e` as a morphism `vertex (vrep (src e)) ⟶ vertex (g e • vrep (w e))`
  of the fundamental groupoid, with its endpoints rewritten by `erep_src` and `erep_tgt`;
* `treeHom v` is the path from the base vertex to `vrep v` along the tree of representatives, built
  by recursion on `Choices.depth`.
-/

universe u v w

open CategoryTheory Quiver

namespace IsGGraph.Choices

variable {G : Type u} {X : Type v} [Group G] [Quiver.{w} X]
  [MulAction G X] [MulAction G (Edges X)] [IsGGraph G X] (c : Choices G X)

/-- The chosen edge representative `erep e` as a morphism of the fundamental groupoid, with its
endpoints named by Brown's data: it runs from `vrep (s e)` to `g_e · vrep (w e)`. -/
def edgeHom (e : c.E) : vertex (c.vrep (c.src e)) ⟶ vertex (c.g e • c.vrep (c.tgt e)) :=
  eqToHom (congrArg vertex (c.erep_src e).symm) ≫
    edgeToHom (c.erep e).hom ≫
      eqToHom (congrArg vertex (c.erep_tgt e))

/-- The path from the base vertex `v₀` to the representative `vrep v`, along the tree of
representatives.

Tree edges are oriented away from the root and carry `g_e = 1`, so each step really is an edge of
`X₁` between two representative vertices. -/
def treeHom : ∀ v : c.V, vertex c.basepoint ⟶ vertex (c.vrep v) := fun v =>
  match h : c.par v with
  | none => eqToHom (congrArg (fun u => vertex (c.vrep u)) (c.eq_root_of_par_none h).symm)
  | some e =>
      treeHom (c.src e) ≫ eqToHom (congrArg vertex (c.erep_src e).symm) ≫
        edgeToHom (c.erep e).hom ≫
          eqToHom (congrArg vertex (c.erep_tgt_of_par h))
  termination_by v => c.depth v
  decreasing_by exact c.depth_lt h

/-! ### The two equations defining `treeHom` -/

theorem treeHom_root : c.treeHom c.root = 𝟙 (vertex c.basepoint) := by
  rw [treeHom.eq_def]
  split
  · simp
  · rename_i e h
    rw [c.par_root] at h
    exact absurd h (by simp)

theorem treeHom_some {v : c.V} {e : c.E} (h : c.par v = some e) :
    c.treeHom v = c.treeHom (c.src e) ≫ eqToHom (congrArg vertex (c.erep_src e).symm) ≫
      edgeToHom (c.erep e).hom ≫
        eqToHom (congrArg vertex (c.erep_tgt_of_par h)) := by
  conv_lhs => rw [treeHom.eq_def]
  split
  next h' => rw [h] at h'; exact absurd h' (by simp)
  next e' h' =>
    obtain rfl : e' = e := Option.some.inj (h'.symm.trans h)
    rfl

/-- On a tree edge, the tree path is extended by that very edge. -/
theorem treeHom_eq_edgeHom {v : c.V} {e : c.E} (h : c.par v = some e) :
    c.treeHom v = c.treeHom (c.src e) ≫ c.edgeHom e ≫
      eqToHom (congrArg vertex
        (show c.g e • c.vrep (c.tgt e) = c.vrep v by rw [c.par_g h, c.par_tgt h, one_smul])) := by
  rw [treeHom_some c h, edgeHom]
  simp

/-! ### Brown's generators, realized in `Γ_top`

`Cited.Brown.Presentation` presents `Γ` on the edge generators `x_e` and the vertex groups `G_v`.
Here are the elements of `Γ_top = Gamma c.basepoint` that they must be sent to.
-/

/-- **Brown's `ι_v`, realized in `Γ_top`.**  The vertex group `G_v` sits inside `Γ` at its own
vertex `vrep v`, and the tree path carries it to the base vertex. -/
def iotaTop (v : c.V) : c.Gv v →* Gamma (G := G) c.basepoint :=
  (conjBy (c.treeHom v)).comp (stabHom (c.vrep v))

@[simp] theorem phiTop_iotaTop (v : c.V) (a : c.Gv v) :
    phiTop (G := G) c.basepoint (c.iotaTop v a) = (a : G) := rfl

/-- **Brown's `x_e`, realized in `Γ_top`.**

It is the closed loop at the base vertex that runs out along the tree to `w(e)`, is carried by
`g_e` to the actual target `t(e)` of the edge, comes back along the edge to `s(e)`, and returns to
the base vertex along the tree.  Its group component is `g_e`, matching `φ (x_e) = g_e`. -/
def xTop (e : c.E) : Gamma (G := G) c.basepoint :=
  gammaMk (c.g e) (pathSMul (c.g e) (c.treeHom (c.tgt e)) ≫
    Groupoid.inv (c.edgeHom e) ≫ Groupoid.inv (c.treeHom (c.src e)))

@[simp] theorem phiTop_xTop (e : c.E) :
    phiTop (G := G) c.basepoint (c.xTop e) = c.g e := rfl

/-! ### Brown's relations, checked in `Γ_top` -/

/-- **Relation (i)**: a tree edge contributes the trivial generator.

The loop defining `x_e` runs out along the tree to `w(e)`, back along `e`, and home along the tree;
when `e` is itself the tree edge into `w(e)` the first two legs cancel and nothing is left. -/
theorem xTop_eq_one {e : c.E} (h : c.par (c.tgt e) = some e) : c.xTop e = 1 := by
  have hg : c.g e = 1 := c.par_g h
  rw [xTop]
  refine gammaMk_eq hg ?_
  rw [treeHom_eq_edgeHom c h, pathSMul_of_eq_one hg]
  simp only [Category.assoc, eqToHom_trans, eqToHom_refl, Category.comp_id, Groupoid.inv_eq_inv,
    IsIso.hom_inv_id_assoc, IsIso.hom_inv_id]
  exact (eqToHom_trans _ _).symm

/-- Relation (i) in the form `Cited.Brown.Presentation` asks for. -/
theorem xTop_eq_one_of_mem_T {e : c.E} (he : e ∈ c.toBrownData.T) : c.xTop e = 1 := by
  obtain ⟨v, hv⟩ := he
  exact c.xTop_eq_one (by rw [c.par_tgt hv]; exact hv)

/-- The action of an element of the edge group `G_e` on the edge `e`, seen in the fundamental
groupoid: it fixes the edge, up to the transport of its two endpoints. -/
theorem pathSMul_edgeHom (e : c.E) {a : G} (ha : a • c.erep e = c.erep e)
    (hs : a • c.vrep (c.src e) = c.vrep (c.src e))
    (ht : a • (c.g e • c.vrep (c.tgt e)) = c.g e • c.vrep (c.tgt e)) :
    pathSMul a (c.edgeHom e) =
      eqToHom (congrArg vertex hs) ≫ c.edgeHom e ≫ eqToHom (congrArg vertex ht).symm := by
  have hmk : a • Edges.mk (c.erep e).hom = Edges.mk (c.erep e).hom := by
    rw [Edges.mk_hom]; exact ha
  have hx : a • (c.erep e).src = (c.erep e).src := by
    have := congrArg Edges.src ha; simpa using this
  have hy : a • (c.erep e).tgt = (c.erep e).tgt := by
    have := congrArg Edges.tgt ha; simpa using this
  rw [edgeHom]
  simp only [pathSMul_comp, pathSMul_eqToHom, pathSMul_edgeToHom_of_stab _ hmk hx hy,
    Category.assoc, eqToHom_trans, eqToHom_trans_assoc]

/-- **Relation (ii), in multiplicative form**: `ι_{s(e)}(a) · x_e = x_e · ι_{w(e)}(g_e⁻¹ a g_e)`.

Geometrically: pushing a loop at `s(e)` across the edge `e` gives the corresponding loop at `w(e)`,
the conjugation by `g_e` being exactly the change of representative `t(e) = g_e · w(e)`. -/
theorem iotaTop_mul_xTop (e : c.E) (a : c.Ge e) :
    c.iotaTop (c.src e) ⟨(a : G), c.Ge_le_Gv_src e a.2⟩ * c.xTop e =
      c.xTop e * c.iotaTop (c.tgt e)
        ⟨(c.g e)⁻¹ * (a : G) * c.g e, c.conj_mem_Gv_tgt e (a : G) a.2⟩ := by
  have hs : (a : G) • c.vrep (c.src e) = c.vrep (c.src e) := c.Ge_le_Gv_src e a.2
  have ht : (a : G) • (c.g e • c.vrep (c.tgt e)) = c.g e • c.vrep (c.tgt e) := by
    have h := edgeStab_le_vertexStab_tgt (G := G) (c.erep e) a.2
    rwa [c.erep_tgt e] at h
  rw [iotaTop, iotaTop, xTop]
  simp only [MonoidHom.coe_comp, Function.comp_apply, stabHom_apply, conjBy_gammaMk, stabElt,
    conjElt]
  rw [gammaMk_mul, gammaMk_mul]
  refine gammaMk_eq (by group) ?_
  simp only [pathSMul_comp, pathSMul_inv, Category.assoc]
  rw [pathSMul_edgeHom c e a.2 hs ht]
  rw [pathSMul_pathSMul (a := (a : G)) (b := c.g e) (k := (a : G) * c.g e) rfl
    (c.treeHom (c.tgt e))]
  rw [pathSMul_pathSMul (a := c.g e) (b := (c.g e)⁻¹ * (a : G) * c.g e)
    (k := (a : G) * c.g e) (by group) (c.treeHom (c.tgt e))]
  simp

/-- Relation (ii) in the form `Cited.Brown.Presentation` asks for. -/
theorem xTop_inv_mul_iotaTop_mul_xTop (e : c.E) (a : c.Ge e) :
    (c.xTop e)⁻¹ * c.iotaTop (c.src e) ⟨(a : G), c.Ge_le_Gv_src e a.2⟩ * c.xTop e =
      c.iotaTop (c.tgt e)
        ⟨(c.g e)⁻¹ * (a : G) * c.g e, c.conj_mem_Gv_tgt e (a : G) a.2⟩ := by
  rw [mul_assoc, c.iotaTop_mul_xTop e a, ← mul_assoc, inv_mul_cancel, one_mul]

/-! ### The comparison map -/

/-- **The comparison map** `Γ_presented →* Γ_top`.

It sends Brown's edge generator `x_e` to the loop `xTop e` and the vertex group `G_v` to
`iotaTop v`, which is legitimate because those satisfy Brown's two families of relations.  Brown's
theorem is the statement that this map is an isomorphism; surjectivity and injectivity are not
proved here. -/
noncomputable def compare : c.toBrownData.Γ →* Gamma (G := G) c.basepoint :=
  c.toBrownData.lift c.xTop c.iotaTop (fun _ he => c.xTop_eq_one_of_mem_T he)
    (fun e a => c.xTop_inv_mul_iotaTop_mul_xTop e a)

@[simp] theorem compare_x (e : c.E) : c.compare (c.toBrownData.x e) = c.xTop e :=
  c.toBrownData.lift_x _ _ _ _ e

@[simp] theorem compare_ι (v : c.V) (a : c.Gv v) :
    c.compare (c.toBrownData.ι v a) = c.iotaTop v a :=
  c.toBrownData.lift_ι _ _ _ _ v a

/-- **The comparison map is compatible with the two projections to `G`.**

This is the commuting square of Brown's theorem: `φ_top ∘ compare = φ`.  Together with the short
exact sequence of `Cited.Brown.Semidirect` it says that `compare` carries `ker φ` into
`π₁(X₁, v₀)`. -/
theorem phiTop_comp_compare :
    (phiTop (G := G) c.basepoint).comp c.compare = c.toBrownData.φ := by
  refine c.toBrownData.hom_ext (fun e => ?_) (fun v a => ?_)
  · rw [MonoidHom.comp_apply, c.compare_x e, BrownData.φ_x]
    rfl
  · rw [MonoidHom.comp_apply, c.compare_ι v a, BrownData.φ_ι]
    rfl

end IsGGraph.Choices
