/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Subdivision.Basic
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.Model
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Main

/-!
# The model of `K.RC` and the combinatorial triangulation `triComb K`

Let `K` be a combinatorial 2-complex and `Q : EqCW H K.RC` any equivariant CW structure datum on
the realization `K.RC = |K.tri|` (e.g. the trivial one). The model `M Q` has the
`0`-, `1`-, `2`-cells of `K.RC` (the simplices of `K.tri`) as vertices, edges and 2-cells; its
edges are oriented by the characteristic maps and its attaching walks are chosen representatives
of `Ψ₁` of the topological attaching loops.

`triComb K` (`Subdivision/Basic.lean`) is the same graph, combinatorially oriented, with the
triangle relators `ab · bc · (ac)⁻¹`.

* `vert`, `vcell`: `0`-cells of `K.RC` ↔ vertices of `K.tri`.
* **Topological inputs**:
  - `EdgeEnds Q`: the endpoints of the `1`-cell of `{a, b}` are the `0`-cells of `a` and `b`
    (in some order). **Proved** (`edgeEnds`), from TauCeti `image_characteristicMap_sphere`;
  - `TriLoops Q hE` (proved in `Realization/TriLoops.lean`, `triLoops`): the attaching loop of the
    `2`-cell of `{a < b < c}` in `M Q` is conjugate, in the free groupoid, to
    `(ab · bc · (ac)⁻¹)^{±1}`, where `xy` is the edge morphism `segM` of `{x, y}` traversed
    from `x` to `y`.
* `subsingleton_pi1_of_gretract` (`CellMap/Pi1Functor.lean`): a graph-level retract `p ∘ t = id`
  of free groupoids, with `p` respecting the relations, transfers triviality of `π₁` from
  the target of `t` back.
* **`simplyConnected_model`**: `EdgeEnds Q → TriLoops Q hE → SimplyConnected (triComb K) →
  SimplyConnected (M Q)`; with `simplyConnected_triComb`,
  `simplyConnected_model_of_simplyConnected`:
  `SimplyConnected K → SimplyConnected (M Q)`.
-/

open Set Topology Topology.RelCWComplex CategoryTheory
open CDCompact.Bridge CDCompact.Bridge.Model CDCompact.Comb CDCompact.Comb.CombComplex
open CDCompact.Comb

noncomputable section

namespace CDCompact.Bridge

/-! ### Groupoid helpers -/

section Helpers

variable {C : Type*} [Groupoid C]

private lemma inv_sandwich {a b c d : C} (h1 : a = b) (g : c ⟶ b) (h2 : c = d) :
    Groupoid.inv (eqToHom h1 ≫ Groupoid.inv g ≫ eqToHom h2) = eqToHom h2.symm ≫ g ≫ eqToHom h1.symm := by
  subst h1 h2; simp [Groupoid.inv_eq_inv]

lemma conj_back {a b : C} (P : a ⟶ b) (W : b ⟶ b) (L : a ⟶ a)
    (h : L = P ≫ W ≫ Groupoid.inv P) : Groupoid.inv P ≫ L ≫ Groupoid.inv (Groupoid.inv P) = W := by
  subst h; simp [Groupoid.inv_eq_inv]

end Helpers

/-! ### `0`-cells and `1`-cells of `K.RC` -/

section RC

variable {G : Type} [Group G] {K : CombComplex G}

/-- The vertex of `K.tri` of a `0`-cell of `K.RC`. -/
def vert (c : cell K.RC 0) : K.TV :=
  (c : AbstractSimplicialComplex.RealizationCell K.tri 0).vertexEmbedding 0

/-- The `0`-cell of `K.RC` of a vertex of `K.tri`. -/
def vcell (a : K.TV) : cell K.RC 0 := AbstractSimplicialComplex.RealizationCell.vertex K.tri a

lemma vert_vcell (a : K.TV) : vert (vcell a) = a :=
  AbstractSimplicialComplex.RealizationCell.vertexEmbedding_vertex a 0

lemma vcell_vert (c : cell K.RC 0) : vcell (vert c) = c :=
  (AbstractSimplicialComplex.RealizationCell.eq_vertex
    (c : AbstractSimplicialComplex.RealizationCell K.tri 0)).symm

/-- The `1`-cell of `K.RC` of a 1-simplex `{a, b}`. -/
def eCell {a b : K.TV} (h : IsEdge a b) : cell K.RC 1 :=
  (⟨⟨{a, b}, h.2⟩, Finset.card_pair h.1⟩ : AbstractSimplicialComplex.RealizationCell K.tri 1)

/-- The `2`-cell of `K.RC` of a 2-simplex `{a < b < c}`. -/
def fCell (q : TriF K) : cell K.RC 2 :=
  (⟨⟨{q.1.1, q.1.2.1, q.1.2.2}, q.2.2.2⟩, Finset.card_eq_three.mpr ⟨_, _, _, q.2.1.ne,
    (q.2.1.trans q.2.2.1).ne, q.2.2.1.ne, rfl⟩⟩ :
    AbstractSimplicialComplex.RealizationCell K.tri 2)

variable {H : Type} [Group H] [MulAction H K.RC] (Q : EqCW H K.RC)

/-- **Topological input 1.** The endpoints of the `1`-cell of `{a, b}`, read through the
characteristic map, are the `0`-cells of `a` and `b`. -/
def EdgeEnds : Prop :=
  ∀ c : cell K.RC 1, ({vert ((M Q).src c), vert ((M Q).tgt c)} : Finset K.TV) =
    (c : AbstractSimplicialComplex.RealizationCell K.tri 1).1.1

variable {Q}

lemma isEdge_ends (hE : EdgeEnds Q) (c : cell K.RC 1) :
    IsEdge (vert ((M Q).src c)) (vert ((M Q).tgt c)) := by
  refine ⟨fun h => ?_, ?_⟩
  · have hc := (c : AbstractSimplicialComplex.RealizationCell K.tri 1).2
    rw [← hE c, h] at hc
    simp at hc
  · rw [hE c]; exact (c : AbstractSimplicialComplex.RealizationCell K.tri 1).1.2

/-! ### Topological input 1 holds: endpoints of `1`-cells -/

lemma support_map_zero (c : cell K.RC 0) :
    ((map 0 c ![] : K.RX) : K.TV →₀ ℝ).support = {vert c} := by
  have hmem : (map 0 c ![] : K.RX) ∈ openCell (C := K.RC) 0 c :=
    ⟨![], by simp [Metric.mem_ball], rfl⟩
  rw [openCell_eq] at hmem
  rw [hmem]
  conv_lhs => rw [← vcell_vert c]
  rfl

lemma vert_endP_mem (e : cell K.RC 1) (b : Bool) :
    vert (vOf (Graph.endP e b)) ∈ (e : AbstractSimplicialComplex.RealizationCell K.tri 1).1.1 := by
  have h1 : (map 0 (vOf (Graph.endP e b)) ![] : K.RX) = map 1 e (Graph.pt b) := by
    have := congrArg Subtype.val ((TauCeti.zeroCellEquiv K.RC).apply_symm_apply (Graph.endP e b))
    exact this
  have h2 : (map 1 e (Graph.pt b) : K.RX) ∈
      (e : AbstractSimplicialComplex.RealizationCell K.tri 1).characteristicMap ''
        Metric.sphere 0 1 :=
    ⟨Graph.pt b, mem_sphere_zero_iff_norm.mpr (Graph.norm_pt b), rfl⟩
  rw [AbstractSimplicialComplex.RealizationCell.image_characteristicMap_sphere] at h2
  have h3 := (support_map_zero (vOf (Graph.endP e b))).symm.trans (congrArg (fun x : K.RX => x.1.support) h1)
  have h4 : vert (vOf (Graph.endP e b)) ∈ ((map 1 e (Graph.pt b) : K.RX) : K.TV →₀ ℝ).support := by
    rw [← h3]; exact Finset.mem_singleton_self _
  exact h2.1 h4

lemma vOf_endP_ne (e : cell K.RC 1) : vOf (Graph.endP e false) ≠ vOf (Graph.endP e true) := by
  intro h
  have h1 := congrArg Subtype.val ((TauCeti.zeroCellEquiv K.RC).symm.injective h)
  have h2 : Graph.pt false = Graph.pt true :=
    AbstractSimplicialComplex.RealizationCell.injOn_characteristicMap_closedBall
      (e : AbstractSimplicialComplex.RealizationCell K.tri 1)
      (mem_closedBall_zero_iff.mpr (Graph.norm_pt false).le)
      (mem_closedBall_zero_iff.mpr (Graph.norm_pt true).le) h1
  have := congrFun h2 0
  simp [Graph.pt] at this
  linarith

/-- **Topological input 1 holds.** -/
theorem edgeEnds (Q : EqCW H K.RC) : EdgeEnds Q := by
  intro e
  have hs := vert_endP_mem e false
  have ht := vert_endP_mem e true
  have hne : vert (vOf (Graph.endP e false)) ≠ vert (vOf (Graph.endP e true)) := fun h =>
    vOf_endP_ne e (by rw [← vcell_vert (vOf (Graph.endP e false)), h, vcell_vert])
  exact Finset.eq_of_subset_of_card_le (Finset.insert_subset hs (Finset.singleton_subset_iff.2 ht))
    (by rw [(e : AbstractSimplicialComplex.RealizationCell K.tri 1).2]; exact le_of_eq (Finset.card_pair hne).symm)

lemma eCell_eq {a b : K.TV} (h : IsEdge a b) (c : cell K.RC 1)
    (hc : (c : AbstractSimplicialComplex.RealizationCell K.tri 1).1.1 = {a, b}) :
    eCell h = c :=
  AbstractSimplicialComplex.RealizationCell.ext hc.symm

lemma ends_cases (hE : EdgeEnds Q) {x y : K.TV} (h : IsEdge x y) :
    (vert ((M Q).src (eCell h)) = x ∧ vert ((M Q).tgt (eCell h)) = y) ∨
      (vert ((M Q).src (eCell h)) = y ∧ vert ((M Q).tgt (eCell h)) = x) := by
  have hp := hE (eCell h)
  have hne := (isEdge_ends hE (eCell h)).1
  have hs : vert ((M Q).src (eCell h)) ∈ ({x, y} : Finset K.TV) := by
    show _ ∈ (eCell h : AbstractSimplicialComplex.RealizationCell K.tri 1).1.1
    rw [← hp]; exact Finset.mem_insert_self _ _
  have ht : vert ((M Q).tgt (eCell h)) ∈ ({x, y} : Finset K.TV) := by
    show _ ∈ (eCell h : AbstractSimplicialComplex.RealizationCell K.tri 1).1.1
    rw [← hp]; exact Finset.mem_insert_of_mem (Finset.mem_singleton_self _)
  simp only [Finset.mem_insert, Finset.mem_singleton] at hs ht
  rcases hs with hs | hs <;> rcases ht with ht | ht
  · exact absurd (hs.trans ht.symm) hne
  · exact Or.inl ⟨hs, ht⟩
  · exact Or.inr ⟨hs, ht⟩
  · exact absurd (hs.trans ht.symm) hne

lemma src_eq_of (hE : EdgeEnds Q) {x y : K.TV} (h : IsEdge x y)
    (hs : vert ((M Q).src (eCell h)) = x) :
    vcell x = (M Q).src (eCell h) ∧ (M Q).tgt (eCell h) = vcell y := by
  rcases ends_cases hE h with ⟨h1, h2⟩ | ⟨h1, _⟩
  · exact ⟨(congrArg vcell h1).symm.trans (vcell_vert _), (vcell_vert _).symm.trans (congrArg vcell h2)⟩
  · exact absurd (h1.symm.trans hs) h.1.symm

lemma src_eq_of_not (hE : EdgeEnds Q) {x y : K.TV} (h : IsEdge x y)
    (hs : vert ((M Q).src (eCell h)) ≠ x) :
    vcell x = (M Q).tgt (eCell h) ∧ (M Q).src (eCell h) = vcell y := by
  rcases ends_cases hE h with ⟨h1, _⟩ | ⟨h1, h2⟩
  · exact absurd h1 hs
  · exact ⟨(congrArg vcell h2).symm.trans (vcell_vert _), (vcell_vert _).symm.trans (congrArg vcell h1)⟩

open Classical in
/-- The morphism of the free groupoid of `M Q` traversing the `1`-cell of `{x, y}` from the
`0`-cell of `x` to that of `y`. -/
def segM (hE : EdgeEnds Q) {x y : K.TV} (h : IsEdge x y) :
    vtx (M Q) (vcell x) ⟶ vtx (M Q) (vcell y) :=
  if hs : vert ((M Q).src (eCell h)) = x then
    eqToHom (congrArg (vtx (M Q)) (src_eq_of hE h hs).1) ≫ edgeHom (M Q) (eCell h) ≫
      eqToHom (congrArg (vtx (M Q)) (src_eq_of hE h hs).2)
  else
    eqToHom (congrArg (vtx (M Q)) (src_eq_of_not hE h hs).1) ≫
      Groupoid.inv (edgeHom (M Q) (eCell h)) ≫
      eqToHom (congrArg (vtx (M Q)) (src_eq_of_not hE h hs).2)

lemma segM_of_src (hE : EdgeEnds Q) {x y : K.TV} (h : IsEdge x y) (c : cell K.RC 1)
    (hx : vcell x = (M Q).src c) (hy : (M Q).tgt c = vcell y) :
    segM hE h = eqToHom (congrArg (vtx (M Q)) hx) ≫ edgeHom (M Q) c ≫
      eqToHom (congrArg (vtx (M Q)) hy) := by
  have hc : eCell h = c := eCell_eq h c (by
    rw [← hE c, ← hx, ← hy.symm, vert_vcell, vert_vcell])
  subst hc
  have hs : vert ((M Q).src (eCell h)) = x := by rw [← hx, vert_vcell]
  unfold segM
  rw [dif_pos hs]

lemma segM_of_tgt (hE : EdgeEnds Q) {x y : K.TV} (h : IsEdge x y) (c : cell K.RC 1)
    (hx : vcell x = (M Q).tgt c) (hy : (M Q).src c = vcell y) :
    segM hE h = eqToHom (congrArg (vtx (M Q)) hx) ≫ Groupoid.inv (edgeHom (M Q) c) ≫
      eqToHom (congrArg (vtx (M Q)) hy) := by
  have hc : eCell h = c := eCell_eq h c (by
    rw [← hE c, ← hx, hy, vert_vcell, vert_vcell, Finset.pair_comm])
  subst hc
  have hs : vert ((M Q).src (eCell h)) ≠ x := by
    rw [hy, vert_vcell]; exact h.1.symm
  unfold segM
  rw [dif_neg hs]

variable (Q) in
/-- **Topological input 2.** The attaching loop of the `2`-cell of `{a < b < c}` is conjugate in
the free groupoid of `M Q` to `(ab · bc · (ac)⁻¹)^{±1}` (the attaching map has degree `±1` onto
the boundary triangle). -/
def TriLoops (hE : EdgeEnds Q) : Prop :=
  ∀ (f : cell K.RC 2) (a b c : K.TV), a < b → b < c →
    (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1 = {a, b, c} →
    ∀ (h₁ : IsEdge a b) (h₂ : IsEdge b c) (h₃ : IsEdge a c),
      ∃ P : vtx (M Q) ((M Q).base f) ⟶ vtx (M Q) (vcell a),
        (M Q).loop f = P ≫ (segM hE h₁ ≫ segM hE h₂ ≫ Groupoid.inv (segM hE h₃)) ≫
          Groupoid.inv P ∨
        (M Q).loop f = P ≫ Groupoid.inv (segM hE h₁ ≫ segM hE h₂ ≫ Groupoid.inv (segM hE h₃)) ≫
          Groupoid.inv P

/-! ### The graph maps -/

variable (Q) in
/-- `M Q → triComb K` on graphs. -/
def tG (hE : EdgeEnds Q) : GMap (M Q) (triComb K) where
  fV := vert
  fE c := seg (isEdge_ends hE c)

variable (Q) in
/-- `triComb K → M Q` on graphs. -/
def pG (hE : EdgeEnds Q) : GMap (triComb K) (M Q) where
  fV := vcell
  fE e := segM hE (x := e.1.1) (y := e.1.2) ⟨ne_of_lt e.2.1, e.2.2⟩

lemma pG_tG_edge (hE : EdgeEnds Q) (c : cell K.RC 1) :
    (pG Q hE).Fm ((tG Q hE).fE c) = eqToHom (congrArg (vtx (M Q)) (vcell_vert ((M Q).src c))) ≫
      edgeHom (M Q) c ≫ eqToHom (congrArg (vtx (M Q)) (vcell_vert ((M Q).tgt c))).symm := by
  have he := isEdge_ends hE c
  show (pG Q hE).Fm (seg he) = _
  rcases lt_or_gt_of_ne he.1 with hlt | hgt
  · rw [seg_of_lt he hlt]
    exact ((pG Q hE).Fm_edge _).trans (segM_of_src hE _ c (vcell_vert _) (vcell_vert _).symm)
  · have e1 : seg he = Groupoid.inv (edgeHom (triComb K)
        (⟨(vert ((M Q).tgt c), vert ((M Q).src c)), hgt, he.symm.2⟩ : TriE K)) := by
      rw [← seg_of_lt he.symm hgt]; exact seg_symm he.symm
    refine (congrArg _ e1).trans ((((pG Q hE).Fm_inv _).trans
      (congrArg Groupoid.inv ((pG Q hE).Fm_edge _))).trans ?_)
    exact (congrArg Groupoid.inv (segM_of_tgt hE he.symm c (vcell_vert _) (vcell_vert _).symm)).trans
      (inv_sandwich _ _ _)

lemma loop_triComb (q : TriF K) :
    loop (triComb K) q = edgeHom (triComb K) q.ab ≫ edgeHom (triComb K) q.bc ≫
      Groupoid.inv (edgeHom (triComb K) q.ac) := by
  simp only [CombComplex.loop, CombComplex.walkHom]
  rfl

lemma pG_respectsRels (hE : EdgeEnds Q) (hT : TriLoops Q hE) (w : K.TV) :
    (pG Q hE).RespectsRels w := by
  intro q
  rw [loop_triComb]
  erw [GMap.Fm_comp, GMap.Fm_comp, GMap.Fm_inv, GMap.Fm_edge, GMap.Fm_edge, GMap.Fm_edge]
  obtain ⟨P, hP | hP⟩ := hT (fCell q) q.1.1 q.1.2.1 q.1.2.2 q.2.1 q.2.2.1 rfl
    ⟨ne_of_lt q.ab.2.1, q.ab.2.2⟩ ⟨ne_of_lt q.bc.2.1, q.bc.2.2⟩ ⟨ne_of_lt q.ac.2.1, q.ac.2.2⟩
  · exact killed_of_eq (killed_conj (Groupoid.inv P) (killed_loop (K' := M Q) (fCell q)))
      (conj_back P _ _ hP)
  · exact killed_of_eq (killed_inv (killed_of_eq (killed_conj (Groupoid.inv P)
      (killed_loop (K' := M Q) (fCell q))) (conj_back P _ _ hP))) (ginv_ginv _)

/-! ### The model is simply connected -/

/-- Given the two topological inputs, if `triComb K` is simply connected then so is the
model `M Q` of `K.RC`. -/
theorem simplyConnected_model (hE : EdgeEnds Q) (hT : TriLoops Q hE)
    (hK : SimplyConnected (triComb K)) : SimplyConnected (M Q) := by
  obtain ⟨⟨⟨w⟩, hc⟩, hpi⟩ := hK
  refine ⟨⟨⟨vcell w⟩, fun u u' => ?_⟩, fun v₀ => ?_⟩
  · obtain ⟨q⟩ := hc (vert u) (vert u')
    exact ⟨eqToHom (congrArg (vtx (M Q)) (vcell_vert u).symm) ≫ (pG Q hE).Fm q ≫
      eqToHom (congrArg (vtx (M Q)) (vcell_vert u'))⟩
  · exact subsingleton_pi1_of_gretract (tG Q hE) (pG Q hE) vcell_vert (pG_tG_edge hE) v₀
      (pG_respectsRels hE hT _) (hpi _)

/-- Given the two topological inputs, the model of the realization of a simply
connected combinatorial 2-complex is simply connected. -/
theorem simplyConnected_model_of_simplyConnected (hE : EdgeEnds Q) (hT : TriLoops Q hE)
    (hK : SimplyConnected K) : SimplyConnected (M Q) :=
  simplyConnected_model hE hT (simplyConnected_triComb hK)

/-- `simplyConnected_model_of_simplyConnected` with the input `EdgeEnds` supplied by `edgeEnds`.
The input `TriLoops` is `triLoops` (`Realization/TriLoops.lean`). -/
theorem simplyConnected_model_of_triLoops (hT : TriLoops Q (edgeEnds Q))
    (hK : SimplyConnected K) : SimplyConnected (M Q) :=
  simplyConnected_model_of_simplyConnected (edgeEnds Q) hT hK

end RC

end CDCompact.Bridge
