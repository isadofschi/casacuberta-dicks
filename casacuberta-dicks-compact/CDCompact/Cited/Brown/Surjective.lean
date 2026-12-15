/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.Compare
import CDCompact.Shared.CategoryTheory.FreeGroupoid

/-!
# The comparison map is surjective

`Cited.Brown.Compare` builds `compare : Γ_presented →* Γ_top`.  This file proves it is
**surjective**: Brown's generators `x_e` and `ι_v(G_v)` really do generate the vertex group of the
semidirect product groupoid.

## The argument

Every morphism of `Semi` out of the base vertex is `conn A ≫ (an edge path) ≫ conn B⁻¹`, where
`conn A` is the chosen path from the base vertex to `x` determined by a presentation
`x = a · vrep v` of `x` through a chosen representative (`Choices.Rep`).  Write `loop q A B` for
that composite.  Then

* `loop` is multiplicative in the edge path (`loop_comp`) — this is *category algebra* in `Semi`,
  not a computation with `eqToHom`s, which is why the whole file stays short;
* a constant path contributes an element of a vertex group (`loop_id_mem`), and a single edge
  contributes an inverse of some `x_e` (`loop_edge_mem`);
* every edge path is a product of edges and inverses of edges
  (`Quiver.FreeGroupoid.induction_on`).

Hence every loop lies in the image, and an arbitrary element `⟨k, p⟩` of `Γ_top` *is* such a loop.

## Connectivity is not needed

`compare_surjective` does not require `X₁` to be connected: an element of
`Γ_top` at `v₀` carries with it an edge path from `k · v₀` to `v₀`, so the vertices it visits are
already in the connected component of `v₀`, and the induction never leaves it.  Connectivity is
what makes `φ` surjective (`phiTop_surjective`), which is a different statement.
-/

universe u v w

open CategoryTheory Quiver

set_option backward.isDefEq.respectTransparency false

namespace IsGGraph.Choices

variable {G : Type u} {X : Type v} [Group G] [Quiver.{w} X]
  [MulAction G X] [MulAction G (Edges X)] [IsGGraph G X] (c : Choices G X)

/-! ### Vertices through their representatives -/

/-- A vertex of `X₁` together with an expression of it through a chosen representative:
`x = a · vrep v`.  Brown's choices guarantee this data exists for every vertex, but not that it is
unique — different data differ by an element of a vertex group, which is exactly what
`loop_id_mem` says. -/
structure Rep (x : X) where
  /-- The index of the orbit representative. -/
  idx : c.V
  /-- The group element carrying the representative to `x`. -/
  elt : G
  /-- The defining equation. -/
  spec : elt • c.vrep idx = x

omit [IsGGraph G X] in
/-- Every vertex admits representative data; this is `Choices.vrep_exists`. -/
theorem rep_nonempty (x : X) : Nonempty (c.Rep x) := by
  obtain ⟨v, a, ha⟩ := c.vrep_exists x
  exact ⟨⟨v, a, ha.symm⟩⟩

/-- The base vertex, with its tautological representative data. -/
def repBase : c.Rep c.basepoint := ⟨c.root, 1, one_smul G _⟩

/-! ### Paths of `Semi` -/

/-- The chosen path of `Semi` from the base vertex to `x`: out along the tree of representatives to
`vrep v`, then translated by `a`. -/
def conn {x : X} (A : c.Rep x) : semiVertex (G := G) c.basepoint ⟶ semiVertex x :=
  homMk A.elt (pathSMul A.elt (c.treeHom A.idx) ≫ eqToHom (congrArg vertex A.spec))

/-- An edge path of `X₁`, as a morphism of `Semi` carrying the trivial group element. -/
def pathHom {x y : X} (q : vertex x ⟶ vertex y) : semiVertex (G := G) x ⟶ semiVertex y :=
  homMk 1 (eqToHom (congrArg vertex (one_smul G x)) ≫ q)

@[simp] theorem pathHom_id (x : X) :
    pathHom (G := G) (𝟙 (vertex x)) = 𝟙 (semiVertex (G := G) x) := by
  rw [pathHom, homMk_id]
  exact homMk_eq rfl (by simp)

theorem pathHom_comp {x y z : X} (q : vertex x ⟶ vertex y) (r : vertex y ⟶ vertex z) :
    pathHom (G := G) (q ≫ r) = pathHom q ≫ pathHom r := by
  rw [pathHom, pathHom, pathHom, homMk_comp]
  refine homMk_eq (by group) ?_
  rw [pathSMul_comp, pathSMul_one q]
  simp

theorem pathHom_inv {x y : X} (q : vertex x ⟶ vertex y) :
    pathHom (G := G) (Groupoid.inv q) = Groupoid.inv (pathHom q) := by
  have h : pathHom (G := G) q ≫ pathHom (Groupoid.inv q) = 𝟙 _ := by
    rw [← pathHom_comp, Groupoid.comp_inv, pathHom_id]
  rw [Groupoid.inv_eq_inv (pathHom (G := G) q)]
  exact (IsIso.inv_eq_of_hom_inv_id h).symm

/-- The chosen path to `x` followed by an edge path, in one `homMk`.  Composing `conn` with
`pathHom` this way keeps the group element as `A.elt` rather than `1 * A.elt`, which is what makes
the computations below match `pathSMul_pathSMul` syntactically. -/
theorem conn_comp_pathHom {x y : X} (A : c.Rep x) (q : vertex x ⟶ vertex y) :
    c.conn A ≫ pathHom q =
      homMk A.elt (pathSMul A.elt (c.treeHom A.idx) ≫ eqToHom (congrArg vertex A.spec) ≫ q) := by
  rw [conn, pathHom, homMk_comp]
  refine homMk_eq (one_mul _) ?_
  rw [pathSMul_comp, pathSMul_eqToHom, pathSMul_one]
  simp

/-! ### The loop attached to an edge path -/

/-- **The loop at the base vertex determined by an edge path and representative data for its two
endpoints**: out to `x` along `conn A`, across `q`, and home from `y` along `conn B`. -/
noncomputable def loop {x y : X} (q : vertex x ⟶ vertex y) (A : c.Rep x) (B : c.Rep y) :
    Gamma (G := G) c.basepoint :=
  c.conn A ≫ pathHom q ≫ Groupoid.inv (c.conn B)

/-- The loop is identified by the equation `conn A ≫ q = γ ≫ conn B`, which avoids inverses. -/
theorem loop_eq_of {x y : X} {q : vertex x ⟶ vertex y} {A : c.Rep x} {B : c.Rep y}
    {γ : Gamma (G := G) c.basepoint} (h : c.conn A ≫ pathHom q = γ ≫ c.conn B) :
    c.loop q A B = γ := by
  rw [loop, ← Category.assoc, h, Category.assoc, Groupoid.comp_inv, Category.comp_id]

/-- The variant of `loop_eq_of` with the identifying element on the other side; this is the form
used for a single edge, where the natural equation runs `x_e · conn A · e = conn B`. -/
theorem loop_eq_inv_of {x y : X} {q : vertex x ⟶ vertex y} {A : c.Rep x} {B : c.Rep y}
    {γ : Gamma (G := G) c.basepoint} (h : γ ≫ (c.conn A ≫ pathHom q) = c.conn B) :
    c.loop q A B = γ⁻¹ := by
  refine c.loop_eq_of ?_
  rw [← h, ← Category.assoc]
  rw [show (γ⁻¹ : Gamma (G := G) c.basepoint) ≫ γ = 𝟙 _ from Groupoid.inv_comp γ,
    Category.id_comp]

/-- **The loop is multiplicative in the edge path.**  The middle representative data is arbitrary
and cancels. -/
theorem loop_comp {x y z : X} (q : vertex x ⟶ vertex y) (r : vertex y ⟶ vertex z)
    (A : c.Rep x) (B : c.Rep y) (C : c.Rep z) :
    c.loop (q ≫ r) A C = c.loop r B C * c.loop q A B := by
  rw [EndHom.mul_def, loop, loop, loop, pathHom_comp]
  simp

/-- A constant path with unchanged data gives the trivial loop. -/
@[simp] theorem loop_id_self {x : X} (A : c.Rep x) : c.loop (𝟙 (vertex x)) A A = 1 := by
  rw [loop, pathHom_id, EndHom.one_def]
  simp

/-- Reversing the edge path inverts the loop. -/
theorem loop_inv {x y : X} (q : vertex x ⟶ vertex y) (A : c.Rep x) (B : c.Rep y) :
    c.loop (Groupoid.inv q) B A = (c.loop q A B)⁻¹ := by
  have h := c.loop_comp q (Groupoid.inv q) A B A
  rw [Groupoid.comp_inv, loop_id_self] at h
  exact eq_inv_of_mul_eq_one_left h.symm

/-! ### The two generating cases -/


/-- Changing the representative data at the far end of a path multiplies the loop by a constant
loop.  This is `loop_comp` with an identity path. -/
theorem loop_comp_id {x y : X} (q : vertex x ⟶ vertex y) (C : c.Rep x) (A B : c.Rep y) :
    c.loop q C B = c.loop (𝟙 (vertex y)) A B * c.loop q C A := by
  conv_lhs => rw [← Category.comp_id q]
  rw [c.loop_comp q (𝟙 (vertex y)) C A B]

/-- Swapping the two presentations inverts the constant loop. -/
theorem loop_id_symm {x : X} (A B : c.Rep x) :
    c.loop (𝟙 (vertex x)) B A = (c.loop (𝟙 (vertex x)) A B)⁻¹ := by
  have h := c.loop_inv (𝟙 (vertex x)) A B
  rwa [show Groupoid.inv (𝟙 (vertex x)) = 𝟙 (vertex x) by simp] at h

/-! ### Two presentations of the same vertex

Representative data for a vertex is not unique: two presentations `x = a · vrep v = b · vrep w`
have `v = w`, and differ by the element `b⁻¹a` of the vertex group `G_v`.  That element is Brown's
`h` in the edge-path formula.
-/

omit [IsGGraph G X] in
theorem rep_smul {x : X} (A B : c.Rep x) : (B.elt⁻¹ * A.elt) • c.vrep A.idx = c.vrep B.idx := by
  calc (B.elt⁻¹ * A.elt) • c.vrep A.idx
      = B.elt⁻¹ • (A.elt • c.vrep A.idx) := mul_smul _ _ _
    _ = B.elt⁻¹ • (B.elt • c.vrep B.idx) := by rw [A.spec, B.spec]
    _ = c.vrep B.idx := inv_smul_smul _ _

omit [IsGGraph G X] in
theorem rep_idx_eq {x : X} (A B : c.Rep x) : A.idx = B.idx :=
  c.vrep_unique _ _ _ (c.rep_smul A B)

omit [IsGGraph G X] in
/-- The element of the vertex group relating two presentations of the same vertex. -/
theorem rep_mem {x : X} (A B : c.Rep x) : B.elt⁻¹ * A.elt ∈ c.Gv B.idx := by
  have h := c.rep_smul A B
  rw [c.rep_idx_eq A B] at h
  exact h

/-- **A constant path is Brown's `ι_v` applied to the comparison element**, when the two
presentations use the same representative. -/
theorem compare_ι_rep' {v : c.V} {a b : G} {x : X} (ha : a • c.vrep v = x) (hb : b • c.vrep v = x)
    (hk : b⁻¹ * a ∈ c.Gv v) :
    c.compare (c.toBrownData.ι v ⟨b⁻¹ * a, hk⟩) =
      c.loop (𝟙 (vertex x)) ⟨v, a, ha⟩ ⟨v, b, hb⟩ := by
  refine (c.compare_ι v ⟨b⁻¹ * a, hk⟩).trans ?_
  refine (c.loop_eq_of ?_).symm
  rw [pathHom_id, Category.comp_id, iotaTop, conn, conn]
  simp only [MonoidHom.coe_comp, Function.comp_apply, stabHom_apply, stabElt, conjBy_gammaMk,
    conjElt]
  simp only [gammaMk_eq_homMk, homMk_comp]
  refine homMk_eq (by group) ?_
  simp only [pathSMul_comp, pathSMul_eqToHom, Category.assoc, Groupoid.inv_eq_inv]
  rw [pathSMul_pathSMul (a := b) (b := b⁻¹ * a) (k := a) (by group) (c.treeHom v)]
  simp

/-- **A constant path contributes an element of a vertex group.** -/
theorem compare_ι_rep {x : X} (A B : c.Rep x) :
    c.compare (c.toBrownData.ι B.idx ⟨B.elt⁻¹ * A.elt, c.rep_mem A B⟩) =
      c.loop (𝟙 (vertex x)) A B := by
  obtain ⟨v, a, ha⟩ := A
  obtain ⟨w, b, hb⟩ := B
  obtain rfl : v = w := c.rep_idx_eq ⟨v, a, ha⟩ ⟨w, b, hb⟩
  exact c.compare_ι_rep' ha hb _

theorem loop_id_mem {x : X} (A B : c.Rep x) :
    c.loop (𝟙 (vertex x)) A B ∈ (c.compare).range :=
  ⟨_, c.compare_ι_rep A B⟩

/-- The chosen edge `erep i`, translated by `a`, as an edge path with named endpoints. -/
theorem edgeToHom_eq_pathSMul_edgeHom {i : c.E} {a : G} {x y : X} (f : x ⟶ y)
    (h : Edges.mk f = a • c.erep i)
    (hx : a • c.vrep (c.src i) = x) (hy : a • (c.g i • c.vrep (c.tgt i)) = y) :
    edgeToHom f =
      eqToHom (congrArg vertex hx).symm ≫ pathSMul a (c.edgeHom i) ≫
        eqToHom (congrArg vertex hy) := by
  have hsrc : x = a • (c.erep i).src := by rw [c.erep_src i, hx]
  have htgt : y = a • (c.erep i).tgt := by rw [c.erep_tgt i, hy]
  have hmk : Edges.mk f = Edges.mk (homSMul a (c.erep i).hom) :=
    h.trans (smul_edges_mk a (c.erep i).hom)
  rw [hom_eq_homOfEq_of_mk_eq f (homSMul a (c.erep i).hom) hmk hsrc htgt, edgeToHom_homOfEq,
    edgeHom]
  simp

/-- **A single edge contributes an inverse of one of Brown's generators.**

Every edge is a translate `a · e` of a chosen representative; the loop it determines, with the
representative data that translation provides, is `x_e⁻¹`. -/
theorem loop_edge_mem_of {i : c.E} {a : G} {x y : X} (f : x ⟶ y) (h : Edges.mk f = a • c.erep i)
    (hx : a • c.vrep (c.src i) = x) (hy : (a * c.g i) • c.vrep (c.tgt i) = y) :
    c.loop (edgeToHom f) ⟨c.src i, a, hx⟩ ⟨c.tgt i, a * c.g i, hy⟩ = (c.xTop i)⁻¹ := by
  have hy' : a • (c.g i • c.vrep (c.tgt i)) = y := by rw [← mul_smul]; exact hy
  refine c.loop_eq_inv_of ?_
  rw [c.conn_comp_pathHom, conn, xTop, gammaMk_eq_homMk, homMk_comp]
  refine homMk_eq rfl ?_
  rw [c.edgeToHom_eq_pathSMul_edgeHom f h hx hy']
  simp only [pathSMul_comp, Category.assoc, Groupoid.inv_eq_inv]
  rw [pathSMul_pathSMul (a := a) (b := c.g i) (k := a * c.g i) rfl (c.treeHom (c.tgt i))]
  simp

/-- **A single edge contributes to the image**, for arbitrary representative data at its two
endpoints. -/
theorem loop_edge_mem {x y : X} (f : x ⟶ y) (A : c.Rep x) (B : c.Rep y) :
    c.loop (edgeToHom f) A B ∈ (c.compare).range := by
  obtain ⟨i, a, hia⟩ := c.erep_exists (Edges.mk f)
  have hx : a • c.vrep (c.src i) = x := by
    have := congrArg Edges.src hia
    simpa [c.erep_src i] using this.symm
  have hy : (a * c.g i) • c.vrep (c.tgt i) = y := by
    have := congrArg Edges.tgt hia
    rw [Edges.tgt_mk, smul_tgt, c.erep_tgt i, ← mul_smul] at this
    exact this.symm
  set A₀ : c.Rep x := ⟨c.src i, a, hx⟩ with hA₀
  set B₀ : c.Rep y := ⟨c.tgt i, a * c.g i, hy⟩ with hB₀
  have key : c.loop (edgeToHom f) A₀ B₀ ∈ (c.compare).range := by
    rw [c.loop_edge_mem_of f hia hx hy]
    exact Subgroup.inv_mem _ ⟨c.toBrownData.x i, c.compare_x i⟩
  have h1 : c.loop (edgeToHom f) A B₀ =
      c.loop (edgeToHom f) A₀ B₀ * c.loop (𝟙 (vertex x)) A A₀ := by
    rw [← c.loop_comp (𝟙 (vertex x)) (edgeToHom f) A A₀ B₀, Category.id_comp]
  have h2 : c.loop (edgeToHom f) A B =
      c.loop (𝟙 (vertex y)) B₀ B * c.loop (edgeToHom f) A B₀ := by
    rw [← c.loop_comp (edgeToHom f) (𝟙 (vertex y)) A B₀ B, Category.comp_id]
  rw [h2, h1]
  exact Subgroup.mul_mem _ (c.loop_id_mem B₀ B)
    (Subgroup.mul_mem _ key (c.loop_id_mem A A₀))


/-- The chosen path from the base vertex to itself is the identity. -/
theorem conn_repBase : c.conn c.repBase = 𝟙 (semiVertex (G := G) c.basepoint) := by
  rw [conn, repBase, homMk_id]
  refine homMk_eq rfl ?_
  simp [c.treeHom_root]

/-- A **closed** edge path at the base vertex, with the tautological data at both ends, is its own
loop: this is the first map `i` of Brown's short exact sequence. -/
theorem loop_repBase (p : vertex c.basepoint ⟶ vertex c.basepoint) :
    c.loop p c.repBase c.repBase = iTop (G := G) c.basepoint p := by
  have hinv : Groupoid.inv (𝟙 (semiVertex (G := G) c.basepoint)) = 𝟙 _ := by simp
  rw [loop, conn_repBase, Category.id_comp, hinv, Category.comp_id, pathHom, iTop_eq_gammaMk,
    gammaMk_eq_homMk]

/-! ### Every loop is in the image -/

/-- **Every edge path gives an element of the image of `compare`.**  This is the induction that
makes the two cases above into the whole theorem. -/
theorem loop_mem {x y : X} (q : vertex x ⟶ vertex y) (A : c.Rep x) (B : c.Rep y) :
    c.loop q A B ∈ (c.compare).range := by
  revert A B
  induction q using Quiver.FreeGroupoid.induction_on with
  | nil x => exact fun A B => c.loop_id_mem A B
  | pos p f ih =>
    intro A B
    obtain ⟨M⟩ := c.rep_nonempty _
    rw [c.loop_comp p (edgeToHom f) A M B]
    exact Subgroup.mul_mem _ (c.loop_edge_mem f M B) (ih A M)
  | neg p f ih =>
    intro A B
    obtain ⟨M⟩ := c.rep_nonempty _
    rw [c.loop_comp p (Groupoid.inv (edgeToHom f)) A M B, c.loop_inv (edgeToHom f) B M]
    exact Subgroup.mul_mem _ (Subgroup.inv_mem _ (c.loop_edge_mem f B M)) (ih A M)

/-- **The comparison map is surjective**: Brown's generators generate `Γ_top`.

Together with `phiTop_comp_compare` and the short exact sequence, this is the surjective half of
Brown's theorem.  No connectivity hypothesis is needed; see the module docstring. -/
theorem compare_surjective : Function.Surjective c.compare := by
  intro γ
  obtain ⟨k, p, rfl⟩ := gammaMk_surjective γ
  have hA : k • c.vrep c.root = k • c.basepoint := rfl
  have key := c.loop_mem p ⟨c.root, k, hA⟩ c.repBase
  have hloop : c.loop p ⟨c.root, k, hA⟩ c.repBase = gammaMk k p := by
    rw [loop, conn, conn, pathHom, repBase]
    simp only [c.treeHom_root, pathSMul_id, Category.id_comp]
    rw [show Groupoid.inv (homMk (G := G) (x := c.basepoint) (y := c.basepoint) 1
        (eqToHom (congrArg vertex (one_smul G (c.vrep c.root))))) = 𝟙 _ by
      rw [← homMk_id]; simp]
    rw [Category.comp_id, homMk_comp, gammaMk_eq_homMk]
    refine homMk_eq (by group) ?_
    simp
  rwa [hloop] at key

end IsGGraph.Choices
