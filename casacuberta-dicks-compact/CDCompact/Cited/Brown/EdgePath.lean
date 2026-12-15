/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.Surjective

/-!
# Brown's edge-path formula

This file states and proves Brown's formula [Br], in the form used in [SC25]: a closed edge path
`ω = (a₁e₁^{ε₁}, …, aₙeₙ^{εₙ})` at the base vertex determines the element

```
i(ω) = ι_{v₀}(h₁) · x_{e₁}^{ε₁} · ι_{v₁}(h₂) · x_{e₂}^{ε₂} ⋯ x_{eₙ}^{εₙ} · ι_{v₀}(g₁g₂⋯gₙ)⁻¹
```

of the presented group `Γ`, where `gᵢ = hᵢ g_{eᵢ}^{εᵢ}`.  It is used for the differential of the
word map induced by a closed edge path [SC25], so it is proved as a theorem
(`Word.compare_iClosed`) rather than left implicit in an isomorphism.

## The encoding

* `Step` is one term `a e^{ε}` of the word: a chosen edge representative `e`, translated by `a`,
  traversed forwards or backwards.  Its source and target vertices are read off Brown's data
  (`t(e) = g_e · w(e)`), so a step *is* an edge path between two named vertices.
* `Word` is a composable list of steps starting at the base vertex, **indexed by the vertex
  reached**.  Indexing by the endpoint is what makes the composability equation `s.srcVertex = x`
  an equation with a *variable* on one side, so that `subst` applies and the induction never has
  to transport an edge path across a propositional equality.
* `Word.hom` is the edge path of the word; `Word.iBrown` is the product above without the final
  correction factor, and `Word.iClosed` adds `ι_{v₀}(g₁⋯gₙ)⁻¹`.

Brown's `hᵢ` and `gᵢ` are not extra data.  `gᵢ` is the group element of the representative
presentation of the vertex reached after step `i` (`Word.rep`), and `hᵢ` is the element of the
vertex group relating that presentation to the one the next step starts from — this is
`Choices.rep_mem`, and `Choices.compare_ι_rep` is exactly the statement that it contributes the
factor `ι(hᵢ)`.

## Convention: the formula computes the inverse

`compare (w.iClosed) = (iTop v₀ ω)⁻¹`, not `iTop v₀ ω`.  The reason is the composition convention
documented in `Cited.Brown.Semidirect`: `CategoryTheory.End` multiplies contravariantly
(`f * g = g ≫ f`), so a product of loops read left to right traverses the *rightmost* factor first,
whereas Brown's formula is read in path order.  Brown's word and the loop it describes
therefore differ by an inversion, which both reverses the order of the factors and inverts each of
them.

Equivalently `compare (w.iClosed) = iTop v₀ (ω⁻¹)`: Brown's `i` is a homomorphism from `π₁` with
the opposite composition order, the same discrepancy that forces `Deck(proj) ≃* (π₁ X x₀)ᵐᵒᵖ` in
the topological theory.  Nothing about the formula itself changes: each factor of Brown's word
appears, with Brown's `hᵢ`, `x_{eᵢ}^{εᵢ}` and correction factor.
-/

universe u v w s t

open CategoryTheory Quiver

set_option backward.isDefEq.respectTransparency false

namespace IsGGraph.Choices

variable {G : Type u} {X : Type v} [Group G] [Quiver.{w} X]
  [MulAction G X] [MulAction G (Edges X)] [IsGGraph G X]

/-- One term `a e^{ε}` of an edge word: the chosen edge representative `e`, translated by `a`, and
traversed forwards or backwards. -/
inductive Step (c : Choices.{u, v, w, s, t} G X) : Type max u t
  /-- The edge `a · e`, traversed from `a · s(e)` to `a g_e · w(e)`. -/
  | fwd (a : G) (e : c.E)
  /-- The edge `a · e`, traversed backwards. -/
  | bwd (a : G) (e : c.E)

namespace Step

variable {c : Choices.{u, v, w, s, t} G X}

/-- The vertex a step starts at. -/
def srcVertex : Step c → X
  | .fwd a e => a • c.vrep (c.src e)
  | .bwd a e => (a * c.g e) • c.vrep (c.tgt e)

/-- The vertex a step ends at. -/
def tgtVertex : Step c → X
  | .fwd a e => (a * c.g e) • c.vrep (c.tgt e)
  | .bwd a e => a • c.vrep (c.src e)

/-- The representative data of the source of a step, read off Brown's data. -/
def srcRep : ∀ st : Step c, c.Rep st.srcVertex
  | .fwd a e => ⟨c.src e, a, rfl⟩
  | .bwd a e => ⟨c.tgt e, a * c.g e, rfl⟩

/-- The representative data of the target of a step. -/
def tgtRep : ∀ st : Step c, c.Rep st.tgtVertex
  | .fwd a e => ⟨c.tgt e, a * c.g e, rfl⟩
  | .bwd a e => ⟨c.src e, a, rfl⟩

/-- Brown's generator `x_e^{ε}` attached to a step. -/
noncomputable def xPres : Step c → c.toBrownData.Γ
  | .fwd _ e => c.toBrownData.x e
  | .bwd _ e => (c.toBrownData.x e)⁻¹

end Step

/-- A composable word of steps starting at the base vertex, indexed by the vertex it reaches.

This is Brown's `ω = (a₁e₁^{ε₁}, …, aₙeₙ^{εₙ})`. -/
inductive Word (c : Choices.{u, v, w, s, t} G X) : X → Type max u v t
  /-- The empty word, at the base vertex. -/
  | nil : Word c c.basepoint
  /-- Append a step starting where the word so far ends. -/
  | cons {x : X} (wd : Word c x) (st : Step c) (h : st.srcVertex = x) : Word c st.tgtVertex

variable (c : Choices.{u, v, w, s, t} G X)

/-! ### Transporting representative data -/

/-- Representative data for `x` is representative data for anything equal to `x`. -/
def Rep.transport {x y : X} (A : c.Rep x) (h : x = y) : c.Rep y := ⟨A.idx, A.elt, A.spec.trans h⟩

/-! ### A single translated edge -/

/-- The chosen edge `e`, translated by `a`, as an edge path with its endpoints named by Brown's
data: it runs from `a · s(e)` to `a g_e · w(e)`. -/
noncomputable def edgeStepHom (a : G) (e : c.E) :
    vertex (a • c.vrep (c.src e)) ⟶ vertex ((a * c.g e) • c.vrep (c.tgt e)) :=
  pathSMul a (c.edgeHom e) ≫
    eqToHom (congrArg vertex (mul_smul a (c.g e) (c.vrep (c.tgt e))).symm)

/-- **The loop of a single translated edge is the inverse of Brown's generator `x_e`.**

The inversion is the composition convention, not a different generator; see the module docstring. -/
theorem loop_edgeStepHom (a : G) (i : c.E) :
    c.loop (c.edgeStepHom a i) ⟨c.src i, a, rfl⟩ ⟨c.tgt i, a * c.g i, rfl⟩ = (c.xTop i)⁻¹ := by
  refine c.loop_eq_inv_of ?_
  rw [c.conn_comp_pathHom, conn, xTop, gammaMk_eq_homMk, homMk_comp]
  refine homMk_eq rfl ?_
  rw [edgeStepHom]
  simp only [pathSMul_comp, Category.assoc, Groupoid.inv_eq_inv]
  rw [pathSMul_pathSMul (a := a) (b := c.g i) (k := a * c.g i) rfl (c.treeHom (c.tgt i))]
  simp

namespace Step

variable {c}

/-- The edge path of a step. -/
noncomputable def hom : ∀ st : Step c, vertex st.srcVertex ⟶ vertex st.tgtVertex
  | .fwd a e => c.edgeStepHom a e
  | .bwd a e => Groupoid.inv (c.edgeStepHom a e)

/-- **The loop of a step is the inverse of the image of its generator `x_e^{ε}`.** -/
theorem loop_hom (st : Step c) :
    c.loop st.hom st.srcRep st.tgtRep = (c.compare st.xPres)⁻¹ := by
  cases st with
  | fwd a e => exact (c.loop_edgeStepHom a e).trans (congrArg Inv.inv (c.compare_x e).symm)
  | bwd a e =>
    have h := c.loop_inv (c.edgeStepHom a e) ⟨c.src e, a, rfl⟩ ⟨c.tgt e, a * c.g e, rfl⟩
    rw [c.loop_edgeStepHom a e] at h
    exact h.trans (by rw [xPres, map_inv, c.compare_x e])

end Step

namespace Word

variable {c}

/-- The representative data of the vertex a word reaches.  Its group element is Brown's
`g₁g₂⋯gᵢ`. -/
def rep : ∀ {x : X}, Word c x → c.Rep x
  | _, .nil => c.repBase
  | _, .cons _ st _ => st.tgtRep

/-- The edge path of a word. -/
noncomputable def hom : ∀ {x : X}, Word c x → (vertex c.basepoint ⟶ vertex x)
  | _, .nil => 𝟙 _
  | _, .cons wd st h => wd.hom ≫ eqToHom (congrArg vertex h.symm) ≫ st.hom

/-- **Brown's word**, for a not necessarily closed edge word:
`ι_{v₀}(h₁) · x_{e₁}^{ε₁} ⋯ ι_{v_{n-1}}(hₙ) · x_{eₙ}^{εₙ}`.

The element `hᵢ` of the vertex group is `Choices.rep_mem`: the vertex reached so far and the source
of the next step are the same vertex, presented through two representatives. -/
noncomputable def iBrown : ∀ {x : X}, Word c x → c.toBrownData.Γ
  | _, .nil => 1
  | _, .cons wd st h =>
      wd.iBrown *
        c.toBrownData.ι wd.rep.idx
          ⟨wd.rep.elt⁻¹ * st.srcRep.elt, c.rep_mem (Rep.transport c st.srcRep h) wd.rep⟩ *
        st.xPres

/-- **Brown's formula, for a word that need not be closed.** -/
theorem compare_iBrown : ∀ {x : X} (wd : Word c x),
    c.compare wd.iBrown = (c.loop wd.hom c.repBase wd.rep)⁻¹ := by
  intro x wd
  induction wd with
  | nil => rw [iBrown, hom, rep, map_one, c.loop_id_self c.repBase, inv_one]
  | cons wd st h ih =>
    subst h
    have hid : eqToHom (congrArg vertex (rfl : st.srcVertex = st.srcVertex).symm) =
        𝟙 (vertex st.srcVertex) := rfl
    have hx : c.compare st.xPres = (c.loop st.hom st.srcRep st.tgtRep)⁻¹ := by
      rw [st.loop_hom, inv_inv]
    have hrep : (Word.cons wd st rfl).rep = st.tgtRep := rfl
    rw [iBrown, hom, map_mul, map_mul, ih,
      c.compare_ι_rep st.srcRep wd.rep, hx, hid, hrep, Category.id_comp,
      c.loop_comp wd.hom st.hom c.repBase st.srcRep st.tgtRep,
      c.loop_comp_id wd.hom c.repBase wd.rep st.srcRep, c.loop_id_symm wd.rep st.srcRep]
    group

/-! ### The closed case: Brown's `i(ω)` -/

/-- **Brown's element `i(ω)` of a closed edge word**: the product above, followed by the correction
factor `ι_{v₀}(g₁g₂⋯gₙ)⁻¹`.

The correction is what makes `φ(i(ω)) = 1`; it is well defined because the accumulated group
element `g₁⋯gₙ` of a *closed* path stabilizes `v₀` (`Choices.rep_mem`). -/
noncomputable def iClosed (wd : Word c c.basepoint) : c.toBrownData.Γ :=
  wd.iBrown *
    (c.toBrownData.ι c.repBase.idx
      ⟨c.repBase.elt⁻¹ * wd.rep.elt, c.rep_mem wd.rep c.repBase⟩)⁻¹

omit [IsGGraph G X] in
@[simp] theorem repBase_idx : (c.repBase).idx = c.root := rfl

omit [IsGGraph G X] in
@[simp] theorem repBase_elt : (c.repBase).elt = 1 := rfl

/-- **Brown's edge-path formula** [Br].

A closed edge word `ω` at the base vertex determines the element `i(ω)` of the presented group `Γ`
given by

```
i(ω) = ι_{v₀}(h₁) · x_{e₁}^{ε₁} ⋯ ι_{v_{n-1}}(hₙ) · x_{eₙ}^{εₙ} · ι_{v₀}(g₁⋯gₙ)⁻¹,
```

and its image under the comparison map is the closed edge path `ω` itself, viewed in `Γ_top`
through the first map `i` of Brown's short exact sequence — up to the inversion forced by the
composition convention, for which see the module docstring. -/
theorem compare_iClosed (wd : Word c c.basepoint) :
    c.compare wd.iClosed = (iTop (G := G) c.basepoint wd.hom)⁻¹ := by
  rw [iClosed, map_mul, map_inv, compare_iBrown wd, c.compare_ι_rep wd.rep c.repBase,
    ← c.loop_repBase wd.hom, c.loop_comp_id wd.hom c.repBase wd.rep c.repBase]
  group

/-- The same formula, with the inversion pushed to the edge path: Brown's `i` is a homomorphism for
the opposite composition order on `π₁`. -/
theorem compare_iClosed' (wd : Word c c.basepoint) :
    c.compare wd.iClosed = iTop (G := G) c.basepoint ((wd.hom : pi1 (V := X) c.basepoint))⁻¹ := by
  rw [compare_iClosed wd, map_inv]

end Word

end IsGGraph.Choices
