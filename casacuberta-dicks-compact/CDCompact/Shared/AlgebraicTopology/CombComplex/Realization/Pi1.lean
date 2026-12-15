/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Subdivision.Converse
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.TriLoops
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic

/-!
# `K` is simply connected iff its realization `K.RC` is (any `K`)

For a combinatorial 2-complex `K` (no finiteness), with the realization `K.RC = |K.tri|`:

* `simplyConnected_triComb_of_model`: for any `Q : EqCW H K.RC`, the model `M Q`
  simply connected ⇒ `triComb K` simply connected (converse of `simplyConnected_model`).
  The graph maps `tG : M Q → triComb K`, `pG : triComb K → M Q` of `TriModel.lean` satisfy
  `tG ∘ pG = id` on graphs (`tG_pG_edge`), and `tG` respects the relations (`tG_respectsRels`,
  from `triLoops`).
* `joined_of_connected`: a CW complex whose model `M Q` is combinatorially connected is path
  connected (every point is joined to a `0`-cell, `TauCeti.exists_joined_skeletonLT`; the
  endpoints of a `1`-cell are joined in its closed cell).
* **`simplyConnectedSpace_RC_iff`**: `SimplyConnectedSpace K.RC ↔ Comb.SimplyConnected K`.

Chain: `K` ⇔ `triComb K` (`simplyConnected_triComb_iff`) ⇔ `M Q` (`simplyConnected_model` and its
converse, with `triLoops`) ⇔ `K.RC` (`pi1MulEquivC`, plus path connectivity).
-/

open Set Topology Topology.RelCWComplex CategoryTheory
open CDCompact.Bridge CDCompact.Bridge.Model CDCompact.Comb CDCompact.Comb.CombComplex
open CDCompact.Comb

noncomputable section

namespace CDCompact.Bridge

/-! ### `M Q` simply connected ⇒ `triComb K` simply connected -/

section Model

variable {G : Type} [Group G] {K : CombComplex G}
variable {H : Type} [Group H] [MulAction H K.RC] {Q : EqCW H K.RC}

lemma conj_seg {a b a' b' : K.TV} (h : IsEdge a b) (h' : IsEdge a' b') (ha : a = a')
    (hb : b = b') : Conj (seg h) (seg h') := by
  subst ha hb; exact Conj.refl _

/-- `tG` sends the segment morphism `segM` of `{x, y}` in `M Q` to the segment of `triComb K`. -/
lemma tG_segM (hE : EdgeEnds Q) {x y : K.TV} (h : IsEdge x y) :
    Conj ((tG Q hE).Fm (segM hE h)) (seg h) := by
  have hedge : Conj ((tG Q hE).F.map (edgeHom (M Q) (eCell h)))
      (seg (isEdge_ends hE (eCell h))) := TriRet.conj_of_eq (GMap.F_edge _ _)
  rcases ends_cases hE h with ⟨h1, h2⟩ | ⟨h1, h2⟩
  · obtain ⟨hx, hy⟩ := src_eq_of hE h h1
    have hc : Conj (segM hE h) (edgeHom (M Q) (eCell h)) := by
      rw [segM_of_src hE h (eCell h) hx hy]
      exact (TriRet.conj_eqToHom_left _ _).trans (TriRet.conj_eqToHom_right _ _)
    exact ((Conj.map (tG Q hE).F hc).trans hedge).trans (conj_seg _ _ h1 h2)
  · obtain ⟨hx, hy⟩ := src_eq_of_not hE h (fun h' => h.1 (h'.symm.trans h1))
    have hc : Conj (segM hE h) (Groupoid.inv (edgeHom (M Q) (eCell h))) := by
      rw [segM_of_tgt hE h (eCell h) hx hy]
      exact (TriRet.conj_eqToHom_left _ _).trans (TriRet.conj_eqToHom_right _ _)
    refine ((Conj.map (tG Q hE).F hc).trans ?_)
    refine (TriRet.conj_of_eq (map_ginv _ _)).trans ?_
    refine (TriRet.conj_ginv (hedge.trans (conj_seg _ h.symm h1 h2))).trans ?_
    rw [← seg_symm h.symm]
    exact Conj.refl _

lemma tG_pG_edge (hE : EdgeEnds Q) (e : TriE K) :
    (tG Q hE).Fm ((pG Q hE).fE e) =
      eqToHom (congrArg (vtx (triComb K)) (vert_vcell ((triComb K).src e))) ≫
        edgeHom (triComb K) e ≫
        eqToHom (congrArg (vtx (triComb K)) (vert_vcell ((triComb K).tgt e))).symm := by
  have he : IsEdge e.1.1 e.1.2 := ⟨ne_of_lt e.2.1, e.2.2⟩
  have hc : Conj ((tG Q hE).Fm ((pG Q hE).fE e)) (edgeHom (triComb K) e) := by
    refine (tG_segM hE he).trans ?_
    rw [seg_of_lt he e.2.1]
    exact Conj.refl _
  obtain ⟨h₁, h₂, h⟩ := hc
  exact h

/-- The vertices of a `2`-cell of `K.RC`, in increasing order. -/
lemma exists_sorted (s : Finset K.TV) (h : s.card = 3) :
    ∃ a b c, a < b ∧ b < c ∧ s = {a, b, c} := by
  obtain ⟨x, y, z, hxy, hxz, hyz, rfl⟩ := Finset.card_eq_three.mp h
  rcases lt_or_gt_of_ne hxy with h1 | h1 <;> rcases lt_or_gt_of_ne hxz with h2 | h2 <;>
    rcases lt_or_gt_of_ne hyz with h3 | h3
  · exact ⟨x, y, z, h1, h3, rfl⟩
  · exact ⟨x, z, y, h2, h3, by ext; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto⟩
  · exact absurd (h1.trans h3) (not_lt.2 h2.le)
  · exact ⟨z, x, y, h2, h1, by ext; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto⟩
  · exact ⟨y, x, z, h1, h2, by ext; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto⟩
  · exact absurd (h3.trans h1) (not_lt.2 h2.le)
  · exact ⟨y, z, x, h3, h2, by ext; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto⟩
  · exact ⟨z, y, x, h3, h1, by ext; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto⟩

lemma map_triple {D D' : Type*} [Groupoid D] [Groupoid D'] (F : D ⥤ D') {a b c d : D}
    (A : a ⟶ b) (B : b ⟶ c) (C : d ⟶ c) :
    F.map (A ≫ B ≫ Groupoid.inv C) = F.map A ≫ F.map B ≫ Groupoid.inv (F.map C) := by
  simp [Groupoid.inv_eq_inv]

/-- **`tG` respects the relations** (by `triLoops`). -/
theorem tG_respectsRels (hE : EdgeEnds Q) (v : (M Q).V) : (tG Q hE).RespectsRels v := by
  intro f
  have hcard : (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.1.card = 3 :=
    (f : AbstractSimplicialComplex.RealizationCell K.tri 2).2
  obtain ⟨a, b, c, hab, hbc, hs⟩ := exists_sorted _ hcard
  have hface : ({a, b, c} : Finset K.TV) ∈ K.tri.faces :=
    hs ▸ (f : AbstractSimplicialComplex.RealizationCell K.tri 2).1.2
  have h₁ : IsEdge a b := isEdge_of_sub hface (pair_sub_ab _ _ _) hab.ne
  have h₂ : IsEdge b c := isEdge_of_sub hface (pair_sub_bc _ _ _) hbc.ne
  have h₃ : IsEdge a c := isEdge_of_sub hface (pair_sub_ac _ _ _) (hab.trans hbc).ne
  let q : TriF K := ⟨(a, b, c), hab, hbc, hface⟩
  have hW : Killed (triComb K) ((tG Q hE).fV v)
      ((tG Q hE).F.map (segM hE h₁ ≫ segM hE h₂ ≫ Groupoid.inv (segM hE h₃))) := by
    refine killed_of_eq (ℓ := (tG Q hE).F.map (segM hE h₁) ≫ (tG Q hE).F.map (segM hE h₂) ≫
      Groupoid.inv ((tG Q hE).F.map (segM hE h₃))) ?_ (map_triple _ _ _ _).symm
    refine TriRet.killed_of_conj (TriRet.conj_comp (tG_segM hE h₁)
      (TriRet.conj_comp (tG_segM hE h₂) (TriRet.conj_ginv (tG_segM hE h₃))))
      (killed_of_eq (killed_loop (K' := triComb K) q) ?_)
    rw [loop_triComb, seg_of_lt h₁ hab, seg_of_lt h₂ hbc, seg_of_lt h₃ (hab.trans hbc)]
    rfl
  obtain ⟨P, hP | hP⟩ := triLoops Q hE f a b c hab hbc hs h₁ h₂ h₃
  · show Killed _ _ ((tG Q hE).F.map ((M Q).loop f))
    rw [hP]
    exact killed_of_eq (killed_conj ((tG Q hE).F.map P) hW) (map_triple _ _ _ _).symm
  · show Killed _ _ ((tG Q hE).F.map ((M Q).loop f))
    rw [hP]
    exact killed_of_eq (killed_conj ((tG Q hE).F.map P)
      (killed_of_eq (killed_inv hW) (map_ginv _ _).symm)) (map_triple _ _ _ _).symm

variable (Q) in
/-- **Converse of `simplyConnected_model`.** If the model `M Q` of `K.RC` is simply connected,
so is `triComb K`. -/
theorem simplyConnected_triComb_of_model (hM : Comb.SimplyConnected (M Q)) :
    Comb.SimplyConnected (triComb K) := by
  have hE := edgeEnds Q
  obtain ⟨⟨⟨u⟩, hc⟩, hpi⟩ := hM
  refine ⟨⟨⟨vert u⟩, fun a b => ?_⟩, fun w => ?_⟩
  · obtain ⟨q⟩ := hc (vcell a) (vcell b)
    exact ⟨eqToHom (congrArg (vtx (triComb K)) (vert_vcell a).symm) ≫ (tG Q hE).Fm q ≫
      eqToHom (congrArg (vtx (triComb K)) (vert_vcell b))⟩
  · exact subsingleton_pi1_of_gretract (pG Q hE) (tG Q hE) vert_vcell (tG_pG_edge hE) w
      (tG_respectsRels hE _) (hpi _)

variable (Q) in
/-- `simplyConnected_model` and its converse. -/
theorem simplyConnected_model_iff : Comb.SimplyConnected (M Q) ↔ Comb.SimplyConnected K :=
  ⟨fun h => simplyConnected_of_triComb (simplyConnected_triComb_of_model Q h),
    simplyConnected_model_of_triLoops (triLoops Q (edgeEnds Q))⟩

end Model

/-! ### Path connectivity from combinatorial connectivity -/

section PathConn

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
variable {G : Type} [Group G] [MulAction G C] (Q : EqCW G C)

lemma coe_ιC_vOf (p : Graph.P0 C) : ((ιC (vOf p) : C) : X) = p := by
  show ((TauCeti.zeroCellPoint C (vOf p)) : X) = p
  rw [← TauCeti.zeroCellEquiv_apply, vOf, Equiv.apply_symm_apply]

/-- The two ends of a `1`-cell are joined in `C`. -/
lemma joined_ends (c : cell C 1) : Joined (ιC ((M Q).src c)) (ιC ((M Q).tgt c)) := by
  have hmem : ∀ b, ((Graph.endP c b : Graph.P0 C) : X) ∈ closedCell 1 c := fun b =>
    ⟨Graph.pt b, mem_closedBall_zero_iff.mpr (Graph.norm_pt b).le, rfl⟩
  have hJ := ((isPathConnected_closedCell 1 c).joinedIn _ (hmem false) _ (hmem true)).mono
    (closedCell_subset_complex 1 c)
  have h := hJ.joined_subtype
  convert h using 1
  · exact Subtype.ext (coe_ιC_vOf (Graph.endP c false))
  · exact Subtype.ext (coe_ιC_vOf (Graph.endP c true))

/-- Every point of `C` is joined to a `0`-cell. -/
lemma exists_joined_vertex (x : C) : ∃ v : cell C 0, Joined (ιC v) x := by
  obtain ⟨a, ha⟩ := TauCeti.exists_joined_skeletonLT (C := C) (n := 0) rfl
    (skeletonLT C _).subset_complex x
  have h1 : (skeletonLT C ((0 : ℕ) + 1 : ℕ∞) : Set X) = Graph.P0 C := by norm_num
  let p : Graph.P0 C := ⟨a, h1 ▸ a.2⟩
  refine ⟨vOf p, ?_⟩
  convert ha using 1
  exact Subtype.ext (coe_ιC_vOf p)

/-- **A CW complex whose model is combinatorially connected is path connected.** -/
theorem joined_of_connected (hM : Comb.Connected (M Q)) (a b : C) : Joined a b := by
  obtain ⟨u, hu⟩ := exists_joined_vertex a
  obtain ⟨w, hw⟩ := exists_joined_vertex b
  obtain ⟨m⟩ := hM.2 u w
  have hm := prop_of_hom (fun z => Joined (ιC u) (ιC z))
    (fun e => ⟨fun h => h.trans (joined_ends Q e), fun h => h.trans (joined_ends Q e).symm⟩) m
    (Joined.refl _)
  exact hu.symm.trans (hm.trans hw)

/-- Conversely, a path connected nonempty CW complex has a connected model. -/
theorem connected_of_joined [Nonempty C] (hC : ∀ a b : C, Joined a b) : Comb.Connected (M Q) := by
  obtain ⟨v, -⟩ := exists_joined_vertex (Classical.arbitrary C)
  exact ⟨⟨v⟩, fun u w => nonempty_hom Q hC u w⟩

end PathConn

/-! ### R2 -/

variable {G : Type} [Group G]

/-- **R2: a combinatorial 2-complex is simply connected iff its realization is.** No finiteness
assumption. -/
theorem simplyConnectedSpace_RC_iff (K : CombComplex G) :
    SimplyConnectedSpace (K.RC : Set K.RX) ↔ Comb.SimplyConnected K := by
  let Q := EqCW.trivial (K.RC : Set K.RX)
  constructor
  · intro hS
    haveI : PathConnectedSpace (K.RC : Set K.RX) := inferInstance
    haveI : Nonempty (K.RC : Set K.RX) := PathConnectedSpace.nonempty
    have hC : ∀ a b : (K.RC : Set K.RX), Joined a b := fun a b => PathConnectedSpace.joined a b
    have hM : Comb.SimplyConnected (M Q) := by
      refine ⟨connected_of_joined Q hC, fun v₀ => ?_⟩
      exact (pi1MulEquivC Q v₀ dimLE_RC hC).symm.injective.subsingleton
    exact (simplyConnected_model_iff Q).mp hM
  · intro hK
    have hM : Comb.SimplyConnected (M Q) := (simplyConnected_model_iff Q).mpr hK
    exact simplyConnectedSpace_of_comb Q dimLE_RC (joined_of_connected Q hM.1) hM

end CDCompact.Bridge
