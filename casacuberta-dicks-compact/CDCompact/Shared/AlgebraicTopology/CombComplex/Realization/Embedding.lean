/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Main
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Basic
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.TriMap
import CDCompact.Shared.AlgebraicTopology.CombComplex.Subdivision.Basic
import CDCompact.Shared.AlgebraicTopology.Homotopy.Aspherical
import TauCeti.AlgebraicTopology.SimplicialComplex.Realization.Relabel.Basic
import TauCeti.Topology.Homotopy.HomotopyGroup.Homeomorph

/-!
# Bridge R4: an embedding of comb complexes realizes to a subcomplex

Let `i : CellMap K C` be an embedding of combinatorial 2-complexes (`i.IsEmbedding`). The
triangulation `K.tri` (`Realization/Triangulation.lean`) is built cell by cell:
vertices `v x`, edge points `ep e j`, ring vertices `ring σ k` and centers `ctr σ`. The ring size
of `σ` depends only on the length of its walk, which `walk_fF` preserves. So `i` induces an
injective vertex map `TriMap.tvMap hi.noCollapse : K.TV → C.TV` (`CellMap/TriMap.lean`) that
carries generating simplices to generating
simplices (`image_mem_Gen`), hence faces to faces.

Consequences (all for arbitrary, possibly infinite, `K` and `C`):
* `embSub i hi : CWComplex.Subcomplex C.RC`, the polyhedron of the image complex, whose cells
  are the image faces;
* `embHomeo i hi : K.RX ≃ₜ embSub i hi` (TauCeti relabeling homeomorphism);
* `finite_embSub`: `K` finite ⇒ `embSub i hi` is a finite CW complex;
* `pathConnectedSpace_RX`: `K` connected ⇒ `K.RX` path connected; hence
  `isConnected_embSub`;
* `isAsphericalSpace_congr`: asphericity is a homeomorphism invariant.

The packaged statement is `embedding_subcomplex`.
-/

open Set Topology CDCompact.Comb CDCompact.Comb.CombComplex AbstractSimplicialComplex

noncomputable section

namespace CDCompact.Bridge

/-! ### Asphericity is a homeomorphism invariant -/

theorem isAsphericalSpace_of_homeomorph {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) (h : IsAsphericalSpace X) : IsAsphericalSpace Y := by
  intro n y hn
  haveI := h n (e.symm y) hn
  exact (HomotopyGroup.homeomorphEquivOfEq (N := Fin n) e.symm rfl).subsingleton

theorem isAsphericalSpace_congr {X Y : Type} [TopologicalSpace X] [TopologicalSpace Y]
    (e : X ≃ₜ Y) : IsAsphericalSpace X ↔ IsAsphericalSpace Y :=
  ⟨isAsphericalSpace_of_homeomorph e, isAsphericalSpace_of_homeomorph e.symm⟩

/-! ### Joining points of a weak realization -/

section Joined

variable {ι : Type} {L : AbstractSimplicialComplex ι}

attribute [local instance] Classical.decEq

/-- Two points whose supports lie in a common face are joined by a path. -/
lemma joined_of_support_subset {σ : Finset ι} (hσ : σ ∈ L) {x y : Realization L}
    (hx : x.1.support ⊆ σ) (hy : y.1.support ⊆ σ) : Joined x y := by
  let zx : StandardSimplex σ :=
    ⟨x.1, convexHull_mono (Finset.coe_subset.mpr (Finset.image_subset_image hx))
      (mem_convexHull_carrier L x)⟩
  let zy : StandardSimplex σ :=
    ⟨y.1, convexHull_mono (Finset.coe_subset.mpr (Finset.image_subset_image hy))
      (mem_convexHull_carrier L y)⟩
  obtain ⟨w, hw⟩ := L.isRelLowerSet_faces.prop_of_mem (support_mem L x)
  haveI : Nonempty σ := ⟨⟨w, hx hw⟩⟩
  let e := Finset.standardSimplexHomeomorph σ
  have hj : Joined zx zy := by
    have := (PathConnectedSpace.joined (e zx) (e zy)).map e.symm.continuous
    simpa only [Homeomorph.symm_apply_apply] using this
  have h := hj.map (continuous_faceInclusion L ⟨σ, hσ⟩)
  have ex : faceInclusion L ⟨σ, hσ⟩ zx = x := Subtype.ext (faceInclusion_val _ _ _)
  have ey : faceInclusion L ⟨σ, hσ⟩ zy = y := Subtype.ext (faceInclusion_val _ _ _)
  rwa [ex, ey] at h

lemma joined_vertex_of_mem {t : Finset ι} (ht : t ∈ L) {a b : ι} (ha : a ∈ t) (hb : b ∈ t) :
    Joined (vertex L a) (vertex L b) :=
  joined_of_support_subset ht (by rw [support_vertex]; simpa using ha)
    (by rw [support_vertex]; simpa using hb)

lemma joined_vertex_of_mem_support (x : Realization L) {w : ι} (hw : w ∈ x.1.support) :
    Joined x (vertex L w) :=
  joined_of_support_subset (support_mem L x) subset_rfl (by rw [support_vertex]; simpa using hw)

end Joined

/-! ### Connectivity of `K.RX` -/

section Connected

variable {G : Type} [Group G] (K : CombComplex G)

open TV

lemma joined_gen {t : Finset K.TV} (ht : t ∈ K.Gen) {a b : K.TV} (ha : a ∈ t) (hb : b ∈ t) :
    Joined (vertex K.tri a) (vertex K.tri b) :=
  joined_vertex_of_mem (L := K.tri) (t := t) (⟨⟨a, ha⟩, t, ht, subset_rfl⟩ : t ∈ K.tri.faces)
    ha hb

lemma joined_edgeGen (e : K.E) {a b : K.TV} {t : Finset K.TV} (ht : t ∈ K.edgeGen e)
    (ha : a ∈ t) (hb : b ∈ t) : Joined (vertex K.tri a) (vertex K.tri b) :=
  (joined_gen K) (Or.inr (Or.inl ⟨e, ht⟩)) ha hb

lemma joined_src_ep0 (e : K.E) :
    Joined (vertex K.tri (v (K.src e))) (vertex K.tri (ep e 0)) :=
  (joined_edgeGen K) e (t := {v (K.src e), ep e 0}) (by simp [edgeGen]) (by simp) (by simp)

lemma joined_ep0_ep1 (e : K.E) : Joined (vertex K.tri (ep e 0)) (vertex K.tri (ep e 1)) :=
  (joined_edgeGen K) e (t := {ep e 0, ep e 1}) (by simp [edgeGen]) (by simp) (by simp)

lemma joined_ep1_tgt (e : K.E) :
    Joined (vertex K.tri (ep e 1)) (vertex K.tri (v (K.tgt e))) :=
  (joined_edgeGen K) e (t := {ep e 1, v (K.tgt e)}) (by simp [edgeGen]) (by simp) (by simp)

lemma joined_edge (e : K.E) :
    Joined (vertex K.tri (v (K.src e))) (vertex K.tri (v (K.tgt e))) :=
  (((joined_src_ep0 K) e).trans ((joined_ep0_ep1 K) e)).trans ((joined_ep1_tgt K) e)

lemma joined_diskGen {σ : K.F} {k : ℕ} (hk : k < K.nr σ) {t : Finset K.TV}
    (ht : t ∈ K.diskGen σ k) {a b : K.TV} (ha : a ∈ t) (hb : b ∈ t) :
    Joined (vertex K.tri a) (vertex K.tri b) :=
  (joined_gen K) (Or.inr (Or.inr ⟨σ, k, hk, ht⟩)) ha hb

lemma joined_ctr_rv (σ : K.F) {k : ℕ} (hk : k < K.nr σ) :
    Joined (vertex K.tri (ctr σ)) (vertex K.tri (K.rv σ k)) :=
  (joined_diskGen K) hk (t := {ctr σ, K.rv σ k, K.rv σ (k + 1)})
    (by unfold diskGen; split_ifs <;> simp) (by simp) (by simp)

lemma joined_rv0_base (σ : K.F) :
    Joined (vertex K.tri (K.rv σ 0)) (vertex K.tri (v (K.base σ))) := by
  have h0 : 0 < K.nr σ := by have := K.three_le_nr σ; omega
  by_cases h : (K.walk σ).length = 0
  · exact (joined_diskGen K) h0 (t := {K.rv σ 0, K.rv σ (0 + 1), v (K.base σ)})
      (by unfold diskGen; rw [if_pos h]; simp) (by simp) (by simp)
  · have := (joined_diskGen K) h0 (t := {K.rv σ 0, K.bpt σ 0, K.bpt σ (0 + 1)})
      (by unfold diskGen; rw [if_neg h]; simp) (a := K.rv σ 0) (b := K.bpt σ 0) (by simp)
      (by simp)
    rwa [CDCompact.Comb.bpt_zero] at this

lemma joined_ctr_base (σ : K.F) :
    Joined (vertex K.tri (ctr σ)) (vertex K.tri (v (K.base σ))) :=
  ((joined_ctr_rv K) σ (by have := K.three_le_nr σ; omega)).trans ((joined_rv0_base K) σ)

/-- Every vertex of the triangulation is joined to a vertex of `K`. -/
lemma exists_joined_v (w : K.TV) : ∃ x : K.V, Joined (vertex K.tri w) (vertex K.tri (v x)) := by
  rcases w with x | ⟨e, j⟩ | ⟨σ, k, hk⟩ | σ
  · exact ⟨x, Joined.refl _⟩
  · fin_cases j
    · exact ⟨K.src e, ((joined_src_ep0 K) e).symm⟩
    · exact ⟨K.tgt e, (joined_ep1_tgt K) e⟩
  · refine ⟨K.base σ, ?_⟩
    rw [CDCompact.Comb.TriMap.ring_eq_rv σ k hk]
    exact ((joined_ctr_rv K) σ hk).symm.trans ((joined_ctr_base K) σ)
  · exact ⟨K.base σ, (joined_ctr_base K) σ⟩

/-- **The realization of a connected comb complex is path connected.** -/
theorem pathConnectedSpace_RX (hK : CDCompact.Comb.Connected K) : PathConnectedSpace K.RX := by
  obtain ⟨⟨a⟩, hc⟩ := hK
  have hv : ∀ y : K.V, Joined (vertex K.tri (v a)) (vertex K.tri (v y)) := fun y => by
    obtain ⟨f⟩ := hc a y
    exact CDCompact.Comb.prop_of_hom (fun z => Joined (vertex K.tri (v a)) (vertex K.tri (v z)))
      (fun e => ⟨fun h => h.trans (joined_edge K e), fun h => h.trans (joined_edge K e).symm⟩) f
      (Joined.refl _)
  have hp : ∀ p : K.RX, Joined p (vertex K.tri (v a)) := fun p => by
    obtain ⟨w, hw⟩ := K.tri.isRelLowerSet_faces.prop_of_mem (support_mem K.tri p)
    obtain ⟨y, hy⟩ := (exists_joined_v K) w
    exact (joined_vertex_of_mem_support p hw).trans (hy.trans (hv y).symm)
  exact ⟨⟨vertex K.tri (v a)⟩, fun p q => (hp p).trans (hp q).symm⟩

end Connected

/-! ### The vertex map induced by an embedding -/

variable {Γ Γ' : Type} [Group Γ] [Group Γ'] {K : CombComplex Γ'} {C : CombComplex Γ}
  (i : CDCompact.Comb.CellMap K C) (hi : i.IsEmbedding)

namespace Emb

open TV CDCompact.Comb.TriMap

/-! The vertex map `tvMap hi.noCollapse : K.TV → C.TV` and its lemmas are in
`CellMap/TriMap.lean`; here: injectivity for embeddings. -/

lemma fFt_injective : Function.Injective (fFt hi.noCollapse) := fun a b h =>
  hi.injF (by rw [fF_eq hi.noCollapse a, fF_eq hi.noCollapse b, h])

lemma tv_injective : Function.Injective (tvMap hi.noCollapse) := by
  intro a b h
  rcases a with x | ⟨e, j⟩ | ⟨σ, k, hk⟩ | σ <;> rcases b with x' | ⟨e', j'⟩ | ⟨σ', k', hk'⟩ | σ' <;>
    simp only [tvMap, TV.v.injEq, TV.ep.injEq, TV.ring.injEq, TV.ctr.injEq, reduceCtorEq] at h ⊢
  · exact hi.injV h
  · exact ⟨hi.injE h.1, h.2⟩
  · exact ⟨fFt_injective i hi h.1, h.2⟩
  · exact fFt_injective i hi h

/-- The vertex map as an embedding. -/
def tvEmb : K.TV ↪ C.TV := ⟨tvMap hi.noCollapse, tv_injective i hi⟩

/-- The image of `K.tri` in `C.TV`. -/
def L : PreAbstractSimplicialComplex C.TV :=
  K.tri.toPreAbstractSimplicialComplex.map (tvEmb i hi)

lemma L_le : L i hi ≤ C.tri.toPreAbstractSimplicialComplex := by
  intro τ hτ
  obtain ⟨σ, hσ, rfl⟩ := PreAbstractSimplicialComplex.mem_map_iff.mp hτ
  exact image_mem_tri hi.noCollapse hσ

end Emb

open Emb

/-! ### The subcomplex -/

/-- **The subcomplex of `C.RC` realizing `K`**: points supported on image faces; its cells are
the image faces. -/
def embSub : CWComplex.Subcomplex (C.RC : Set C.RX) where
  carrier := {y : C.RX | y.1.support ∈ L i hi}
  I n := {c | (c : RealizationCell C.tri n).1.1 ∈ L i hi}
  closed' := isClosed_setOf_support_mem (L_le i hi)
  union' := by
    rw [empty_union]
    ext y
    simp only [mem_iUnion, mem_setOf_eq]
    constructor
    · rintro ⟨n, ⟨c, hc⟩, hy⟩
      rw [CombComplex.openCell_eq] at hy
      rw [show y.1.support = _ from hy]
      exact hc
    · intro hy
      have hne : y.1.support.Nonempty :=
        C.tri.isRelLowerSet_faces.prop_of_mem (support_mem C.tri y)
      let n := y.1.support.card - 1
      have hcard : y.1.support.card = n + 1 :=
        (Nat.sub_add_cancel (Finset.card_pos.mpr hne)).symm
      let c : RealizationCell C.tri n := ⟨⟨y.1.support, support_mem C.tri y⟩, hcard⟩
      refine ⟨n, ⟨c, hy⟩, ?_⟩
      rw [CombComplex.openCell_eq]
      rfl

lemma coe_embSub : ((embSub i hi : CWComplex.Subcomplex (C.RC : Set C.RX)) : Set C.RX) =
    {y : C.RX | y.1.support ∈ L i hi} := rfl

/-- **`K.RX` is homeomorphic to the subcomplex `embSub i hi`.** -/
def embHomeo : K.RX ≃ₜ (embSub i hi : Set C.RX) :=
  PreAbstractSimplicialComplex.realizationRelabelingHomeomorph
    (K := K.tri) (L := C.tri) K.tri.toPreAbstractSimplicialComplex (tvEmb i hi) rfl rfl
    (L_le i hi)

/-- **Finite `K` gives a finite subcomplex.** -/
theorem finite_embSub (hK : CDCompact.Comb.IsFinite K) :
    RelCWComplex.Finite (embSub i hi : Set C.RX) := by
  haveI : Finite K.TV := by obtain ⟨_, _, _⟩ := hK; infer_instance
  refine { eventually_isEmpty_cell := ?_, finite_cell := ?_ }
  · filter_upwards [Filter.eventually_ge_atTop 3] with n hn
    exact ⟨fun c => (isEmpty_realizationCell (K := C) hn).false c.1⟩
  · intro n
    change Finite ((embSub i hi).I n)
    let g : (embSub i hi).I n → Finset C.TV := fun c => (c.1 : RealizationCell C.tri n).1.1
    have hg : Function.Injective g := fun a b h => Subtype.ext (RealizationCell.ext h)
    have hsub : Set.range g ⊆ Set.range (fun s : Finset K.TV => s.image (CDCompact.Comb.TriMap.tvMap hi.noCollapse)) := by
      rintro _ ⟨c, rfl⟩
      obtain ⟨s, -, hs⟩ := PreAbstractSimplicialComplex.mem_map_iff.mp c.2
      exact ⟨s, hs⟩
    haveI : Finite (Set.range g) := ((Set.finite_range _).subset hsub).to_subtype
    exact Finite.of_injective_finite_range hg

/-- **Connected `K` gives a connected subcomplex.** -/
theorem isConnected_embSub (hK : CDCompact.Comb.Connected K) :
    IsConnected (embSub i hi : Set C.RX) := by
  haveI := (pathConnectedSpace_RX K) hK
  rw [isConnected_iff_connectedSpace]
  exact (embHomeo i hi).surjective.connectedSpace (embHomeo i hi).continuous

include hi in
/-- **Bridge R4.** An embedding `K ↪ C` of comb complexes realizes to a subcomplex `E` of
`C.RC` homeomorphic to `K.RX`; `E` is finite if `K` is, and connected if `K` is. -/
theorem embedding_subcomplex :
    ∃ E : CWComplex.Subcomplex (C.RC : Set C.RX), Nonempty (K.RX ≃ₜ (E : Set C.RX)) ∧
      (CDCompact.Comb.IsFinite K → RelCWComplex.Finite (E : Set C.RX)) ∧
      (CDCompact.Comb.Connected K → IsConnected (E : Set C.RX)) :=
  ⟨embSub i hi, ⟨embHomeo i hi⟩, finite_embSub i hi, isConnected_embSub i hi⟩

include hi in
/-- **Bridge R4, with asphericity.** For finite connected `K` the subcomplex is finite and
connected, and it is aspherical exactly when `K.RX` is. -/
theorem embedding_subcomplex_aspherical (hfin : CDCompact.Comb.IsFinite K)
    (hconn : CDCompact.Comb.Connected K) :
    ∃ E : CWComplex.Subcomplex (C.RC : Set C.RX), RelCWComplex.Finite (E : Set C.RX) ∧
      IsConnected (E : Set C.RX) ∧
      (IsAsphericalSpace (E : Set C.RX) ↔ IsAsphericalSpace K.RX) :=
  ⟨embSub i hi, finite_embSub i hi hfin, isConnected_embSub i hi hconn,
    (isAsphericalSpace_congr (embHomeo i hi)).symm⟩

end CDCompact.Bridge
