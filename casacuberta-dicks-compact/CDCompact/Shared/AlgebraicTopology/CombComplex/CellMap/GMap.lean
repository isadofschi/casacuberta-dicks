/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Basic
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1Map
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps
import CDCompact.Shared.AlgebraicTopology.CombComplex.ActWalk

/-!
# A cell map on free groupoids

A `CellMap f : K → K'` induces a map of free groupoids `f.toGMap : GMap K K'`
(`CDCompact.Comb.CombComplex.GMap`): an edge `e` goes to the edge `f.fE e`, conjugated by the
`eqToHom`s coming from `f.src_fE`, `f.tgt_fE`.

* `toGMap_Fm_step`, `toGMap_Fm_wh`: the image of the morphism of a walk is the morphism of the
  mapped walk (`l.map (mapStep f.fE)`).
* `toGMap_Fm_loop`: a non-collapsed 2-cell's attaching loop goes to the attaching loop of its
  image, up to `eqToHom`s.
* `respectsRels_of_noCollapse`: if `f` collapses nothing, it respects the relations, so it induces
  `π₁(K, v₀) →* π₁(K', f v₀)` (`GMap.pi1Hom`).
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb

section WalkMap

variable {V E V' E' : Type} {src tgt : E → V} {src' tgt' : E' → V'} (fV : V → V') (fE : E → E')
  (hs : ∀ e, src' (fE e) = fV (src e)) (ht : ∀ e, tgt' (fE e) = fV (tgt e))

include hs ht in
/-- The image of a walk is a walk (no injectivity needed in this direction). -/
lemma isWalk_map_of : ∀ (x : V) (l : List (E × Bool)), IsWalk src tgt x l →
    IsWalk src' tgt' (fV x) (l.map (mapStep fE))
  | _, [], _ => trivial
  | _, p :: l, h => ⟨by rw [stStart_map fV fE hs ht p, h.1],
      by rw [stEnd_map fV fE hs ht p]; exact isWalk_map_of _ l h.2⟩

end WalkMap

/-- Inverting an `eqToHom`-conjugated morphism. -/
lemma inv_chain2 {D : Type*} [Groupoid D] {X b c Y : D} (hA : X = b) (hC : c = Y) (E : b ⟶ c)
    (h1 : Y = c) (h2 : b = X) :
    (Groupoid.inv (eqToHom hC) ≫ Groupoid.inv E) ≫ Groupoid.inv (eqToHom hA) =
      eqToHom h1 ≫ Groupoid.inv E ≫ eqToHom h2 := by
  subst hA hC; simp [Groupoid.inv_eq_inv]

namespace CellMap

variable {G G' : Type} [Group G] [Group G'] {K : CombComplex G} {K' : CombComplex G'}
  (f : CellMap K K')

/-- **The map of free groupoids induced by a cell map.** -/
noncomputable def toGMap : GMap K K' where
  fV := f.fV
  fE e := eqToHom (congrArg (vtx K') (f.src_fE e).symm) ≫ edgeHom K' (f.fE e) ≫
    eqToHom (congrArg (vtx K') (f.tgt_fE e))

lemma toGMap_fE (e : K.E) : f.toGMap.fE e = eqToHom (congrArg (vtx K') (f.src_fE e).symm) ≫
    edgeHom K' (f.fE e) ≫ eqToHom (congrArg (vtx K') (f.tgt_fE e)) := rfl

/-- `toGMap.fE e` written with any edge `e'` equal to `f.fE e`. -/
lemma toGMap_fE_of {e : K.E} {e' : K'.E} (h : f.fE e = e') :
    f.toGMap.fE e = eqToHom (congrArg (vtx K')
        ((f.src_fE e).symm.trans (congrArg K'.src h))) ≫ edgeHom K' e' ≫
      eqToHom (congrArg (vtx K') ((congrArg K'.tgt h).symm.trans (f.tgt_fE e))) := by
  subst h; rfl

lemma isWalk_map (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l) :
    IsWalk K'.src K'.tgt (f.fV x) (l.map (mapStep f.fE)) :=
  isWalk_map_of f.fV f.fE f.src_fE f.tgt_fE x l h

lemma walkEnd_map (x : K.V) (l : List (K.E × Bool)) :
    walkEnd K'.src K'.tgt (f.fV x) (l.map (mapStep f.fE)) = f.fV (walkEnd K.src K.tgt x l) :=
  CDCompact.Comb.walkEnd_map f.fV f.fE f.src_fE f.tgt_fE x l

lemma toGMap_Fm_step (p : K.E × Bool) :
    f.toGMap.Fm (stepHom K p) =
      eqToHom (congrArg (vtx K') (stStart_map f.fV f.fE f.src_fE f.tgt_fE p).symm) ≫
        stepHom K' (mapStep f.fE p) ≫
      eqToHom (congrArg (vtx K') (stEnd_map f.fV f.fE f.src_fE f.tgt_fE p)) := by
  rcases p with ⟨e, b⟩
  cases b
  · rw [GMap.Fm_step_false, toGMap_fE]
    show Groupoid.inv (eqToHom _ ≫ edgeHom K' (f.fE e) ≫ eqToHom _) =
      eqToHom _ ≫ Groupoid.inv (edgeHom K' (f.fE e)) ≫ eqToHom _
    rw [ginv_comp, ginv_comp]
    exact inv_chain2 _ _ _ _ _
  · rw [GMap.Fm_step_true]
    rfl

private lemma final_step {a P : Quiver.FreeGroupoid K'.V} {x1 x2 y : K'.V} (hx : x1 = x2)
    (S : P ⟶ vtx K' x1) (ha ha' : a = P) (hb : vtx K' x1 = vtx K' x2)
    (L : List (K'.E × Bool)) (h1 : IsWalk K'.src K'.tgt x1 L) (h2 : IsWalk K'.src K'.tgt x2 L)
    (hy1 : walkEnd K'.src K'.tgt x1 L = y) (hy2 : walkEnd K'.src K'.tgt x2 L = y) :
    (eqToHom ha ≫ S ≫ eqToHom hb) ≫ K'.wh x2 L h2 y hy2 =
      eqToHom ha' ≫ S ≫ K'.wh x1 L h1 y hy1 := by
  subst hx; simp

/-- **Walks map to walks.** -/
lemma toGMap_Fm_wh (l : List (K.E × Bool)) : ∀ (x : K.V) (h : IsWalk K.src K.tgt x l)
    (y : K.V) (hy : walkEnd K.src K.tgt x l = y),
    f.toGMap.Fm (K.wh x l h y hy) =
      K'.wh (f.fV x) (l.map (mapStep f.fE)) (f.isWalk_map x l h) (f.fV y)
        (by rw [f.walkEnd_map, hy]) := by
  induction l with
  | nil =>
    intro x h y hy
    subst hy
    simp only [wh, walkHom, eqToHom_refl, Category.comp_id]
    show f.toGMap.Fm (𝟙 (vtx K x)) = 𝟙 _ ≫ eqToHom _
    rw [GMap.Fm_id]
    simp
  | cons p l ih =>
    intro x h y hy
    have h1 : stStart K.src K.tgt p = x := h.1
    subst h1
    rw [wh_cons, GMap.Fm_comp, toGMap_Fm_step, ih (stEnd K.src K.tgt p) h.2 y hy]
    refine Eq.trans ?_ (wh_cons' (mapStep f.fE p) (l.map (mapStep f.fE))
      (f.fV (stStart K.src K.tgt p)) (stStart_map f.fV f.fE f.src_fE f.tgt_fE p)
      (f.isWalk_map _ (p :: l) h) (f.fV y)
      (by rw [← hy]; exact f.walkEnd_map _ (p :: l))).symm
    exact final_step (stEnd_map f.fV f.fE f.src_fE f.tgt_fE p) _ _ _ _ _ _ _ _ _

/-- **Attaching loops of non-collapsed cells map to attaching loops.** -/
lemma toGMap_Fm_loop {σ : K.F} {τ : K'.F} (h : f.fF σ = some τ) :
    f.toGMap.Fm (loop K σ) =
      eqToHom (congrArg (vtx K') (f.base_fF σ τ h).symm) ≫ loop K' τ ≫
        eqToHom (congrArg (vtx K') (f.base_fF σ τ h)) := by
  have e1 : loop K σ = K.wh _ _ (K.isWalk σ) _ (K.closed σ) := rfl
  have e2 : loop K' τ = K'.wh _ _ (K'.isWalk τ) _ (K'.closed τ) := rfl
  rw [e1, e2, toGMap_Fm_wh]
  rw [wh_transport (f.base_fF σ τ h) (f.walk_fF σ τ h) (h' := K'.isWalk τ) (hy' := K'.closed τ)]

/-- A cell map that collapses nothing respects the relations of `π₁`. -/
lemma respectsRels_of_noCollapse (hf : ∀ σ, f.fF σ ≠ none) (v₀ : K.V) :
    f.toGMap.RespectsRels v₀ := by
  intro σ
  obtain ⟨τ, hτ⟩ := Option.ne_none_iff_exists'.mp (hf σ)
  rw [toGMap_Fm_loop f hτ]
  have := killed_conj (K' := K') (v₀' := f.fV v₀)
    (eqToHom (congrArg (vtx K') (f.base_fF σ τ hτ).symm)) (killed_loop τ)
  refine killed_of_eq this ?_
  rw [ginv_eqToHom]

end CellMap

end CDCompact.Comb
