/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Defs
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Triangulation

/-!
# The vertex map of triangulations induced by a non-collapsing cell map

A cell map `p : K' → K` that collapses no 2-cell (`hp : ∀ σ, p.fF σ ≠ none`; e.g. an embedding or
a covering) preserves the lengths of attaching walks, hence the ring sizes `nr`. So it induces a
map `tvMap hp : K'.TV → K.TV` of the vertices of the triangulations
(`Realization/Triangulation.lean`) that carries generating simplices to generating simplices
(`image_mem_Gen`) and faces to faces (`image_mem_tri`).

Used by `Realization/Embedding.lean` (embeddings) and `Realization/Covering.lean`
(coverings).
-/

open CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb.TriMap

open TV

variable {G G' : Type} [Group G] [Group G'] {K' : CombComplex G'} {K : CombComplex G}
  {p : CellMap K' K} (hp : ∀ σ, p.fF σ ≠ none)

/-- The 2-cell map (no cell is collapsed). -/
def fFt (σ : K'.F) : K.F := (p.fF σ).get (Option.isSome_iff_ne_none.2 (hp σ))

lemma fF_eq (σ : K'.F) : p.fF σ = some (fFt hp σ) := (Option.some_get _).symm

lemma walk_fFt (σ : K'.F) : K.walk (fFt hp σ) = (K'.walk σ).map (mapStep p.fE) :=
  p.walk_fF _ _ (fF_eq hp σ)

lemma base_fFt (σ : K'.F) : K.base (fFt hp σ) = p.fV (K'.base σ) :=
  p.base_fF _ _ (fF_eq hp σ)

lemma length_walk_fFt (σ : K'.F) : (K.walk (fFt hp σ)).length = (K'.walk σ).length := by
  rw [walk_fFt, List.length_map]

lemma nr_fFt (σ : K'.F) : K.nr (fFt hp σ) = K'.nr σ := by
  simp only [nr, length_walk_fFt]

/-- The vertex map of the triangulations. -/
def tvMap : K'.TV → K.TV
  | .v x => .v (p.fV x)
  | .ep e i => .ep (p.fE e) i
  | .ring σ k hk => .ring (fFt hp σ) k (by rwa [nr_fFt])
  | .ctr σ => .ctr (fFt hp σ)

@[simp] lemma tvMap_v (x : K'.V) : tvMap hp (.v x) = .v (p.fV x) := rfl
@[simp] lemma tvMap_ep (e : K'.E) (i : Fin 2) : tvMap hp (.ep e i) = .ep (p.fE e) i := rfl
@[simp] lemma tvMap_ctr (σ : K'.F) : tvMap hp (.ctr σ) = .ctr (fFt hp σ) := rfl
@[simp] lemma tvMap_ring (σ : K'.F) (k : ℕ) (hk : k < K'.nr σ) :
    tvMap hp (.ring σ k hk) = .ring (fFt hp σ) k (by rwa [nr_fFt]) := rfl

lemma key_tvMap (w : K'.TV) : key (tvMap hp w) = key w := by cases w <;> rfl

lemma stepPts_map (q : K'.E × Bool) :
    K.stepPts (mapStep p.fE q) = (K'.stepPts q).map (tvMap hp) := by
  rcases q with ⟨e, b⟩
  cases b <;> simp [stepPts, mapStep, p.src_fE, p.tgt_fE]

lemma bnd_map (σ : K'.F) : K.bnd (fFt hp σ) = (K'.bnd σ).map (tvMap hp) := by
  simp only [bnd, walk_fFt, List.flatMap_map, List.map_flatMap]
  exact congrArg (fun f => List.flatMap f (K'.walk σ)) (funext fun q => stepPts_map hp q)

lemma bpt_map (σ : K'.F) (k : ℕ) : K.bpt (fFt hp σ) k = tvMap hp (K'.bpt σ k) := by
  simp only [bpt, bnd_map, List.length_map, List.getD_eq_getElem?_getD, List.getElem?_map,
    base_fFt]
  cases (K'.bnd σ)[k % (K'.bnd σ).length]? <;> simp

lemma rv_map (σ : K'.F) (k : ℕ) : K.rv (fFt hp σ) k = tvMap hp (K'.rv σ k) := by
  simp only [rv, tvMap_ring, nr_fFt]

lemma edgeGen_map (e : K'.E) :
    K.edgeGen (p.fE e) = (K'.edgeGen e).map (Finset.image (tvMap hp)) := by
  simp [edgeGen, p.src_fE, p.tgt_fE, Finset.image_insert]

lemma diskGen_map (σ : K'.F) (k : ℕ) :
    K.diskGen (fFt hp σ) k = (K'.diskGen σ k).map (Finset.image (tvMap hp)) := by
  simp only [diskGen, length_walk_fFt, rv_map, bpt_map, base_fFt]
  split_ifs <;> simp [Finset.image_insert]

lemma image_mem_Gen {t : Finset K'.TV} (ht : t ∈ K'.Gen) : t.image (tvMap hp) ∈ K.Gen := by
  rcases ht with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨σ, k, hk, hs⟩
  · exact Or.inl ⟨tvMap hp w, by simp⟩
  · exact Or.inr (Or.inl ⟨p.fE e, by rw [edgeGen_map]; exact List.mem_map_of_mem he⟩)
  · refine Or.inr (Or.inr ⟨fFt hp σ, k, by rwa [nr_fFt], ?_⟩)
    rw [diskGen_map]; exact List.mem_map_of_mem hs

lemma image_mem_tri {s : Finset K'.TV} (hs : s ∈ K'.tri.faces) :
    s.image (tvMap hp) ∈ K.tri.faces := by
  obtain ⟨hne, t, ht, hst⟩ := hs
  exact ⟨hne.image _, t.image (tvMap hp), image_mem_Gen hp ht, Finset.image_subset_image hst⟩

lemma ring_eq_rv {H : Type} [Group H] {L : CombComplex H} (σ : L.F) (i : ℕ) (hi : i < L.nr σ) :
    TV.ring σ i hi = L.rv σ i := by
  simp only [rv, Nat.mod_eq_of_lt hi]

end CDCompact.Comb.TriMap
