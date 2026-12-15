/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1.Walks
import CasacubertaDicks.Tower.Pi1FG

/-!
# A criterion for simple connectivity

* `rels_eq_top_of_edges`: if, for connectors `c v : v₀ ⟶ v`, the base loop `c v₀` and every edge
  loop `c (src e) ≫ e ≫ (c (tgt e))⁻¹` lie in the relations, then the relations are everything.
* `CDCompact.Comb.simplyConnected_of_rels_eq_top` turns this into simple connectivity.
* Helpers: `edge_mem_of_step` (an edge loop can be checked on a signed step), `step_mem_of_wh`
  (and on the one-step walk with free end points), `killed_wh_congr`, `killed_wh_flatten`,
  `wh_eqToHom`.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CasacubertaDicks.Comb

variable {Γ : Type} [Group Γ] (K : CombComplex Γ)

/-- **Connector criterion.** -/
lemma rels_eq_top_of_edges (v₀ : K.V) (c : ∀ v : K.V, vtx K v₀ ⟶ vtx K v)
    (hc : toGraphPi1 K v₀ (c v₀) ∈ rels K v₀)
    (he : ∀ e : K.E, toGraphPi1 K v₀ (c (K.src e) ≫ edgeHom K e ≫ Groupoid.inv (c (K.tgt e))) ∈
      rels K v₀) : rels K v₀ = ⊤ := by
  rw [eq_top_iff, ← graphPi1_closure_eq_top K v₀ c]
  refine (Subgroup.closure_le _).mpr ?_
  rintro x (⟨e, rfl⟩ | hx)
  · exact he e
  · rw [Set.mem_singleton_iff.mp hx]; exact hc

variable {K}

/-- An edge loop can be checked on either orientation of the edge. -/
lemma edge_mem_of_step {v₀ : K.V} (c : ∀ v : K.V, vtx K v₀ ⟶ vtx K v) (p : K.E × Bool)
    (h : toGraphPi1 K v₀ (c (stStart K.src K.tgt p) ≫ stepHom K p ≫
      Groupoid.inv (c (stEnd K.src K.tgt p))) ∈ rels K v₀) :
    toGraphPi1 K v₀ (c (K.src p.1) ≫ edgeHom K p.1 ≫ Groupoid.inv (c (K.tgt p.1))) ∈
      rels K v₀ := by
  rcases p with ⟨e, b⟩
  cases b
  · have h' := inv_mem h
    convert h' using 1
    show c (K.src e) ≫ edgeHom K e ≫ Groupoid.inv (c (K.tgt e)) =
      Groupoid.inv (c (K.tgt e) ≫ Groupoid.inv (edgeHom K e) ≫ Groupoid.inv (c (K.src e)))
    simp [Groupoid.inv_eq_inv]
  · exact h

/-- A step loop, checked on the one-step walk with free end points. -/
lemma step_mem_of_wh {v₀ : K.V} (c : ∀ v : K.V, vtx K v₀ ⟶ vtx K v) (p : K.E × Bool)
    (u v : K.V) (hu : stStart K.src K.tgt p = u) (hv : stEnd K.src K.tgt p = v)
    (hw : IsWalk K.src K.tgt u [p]) (he : walkEnd K.src K.tgt u [p] = v)
    (h : toGraphPi1 K v₀ (c u ≫ K.wh u [p] hw v he ≫ Groupoid.inv (c v)) ∈ rels K v₀) :
    toGraphPi1 K v₀ (c (stStart K.src K.tgt p) ≫ stepHom K p ≫
      Groupoid.inv (c (stEnd K.src K.tgt p))) ∈ rels K v₀ := by
  subst hu hv
  have e : K.wh (stStart K.src K.tgt p) [p] hw (stEnd K.src K.tgt p) he = stepHom K p := by
    have hX : ∀ h' : vtx K (walkEnd K.src K.tgt (stStart K.src K.tgt p) [p]) =
        vtx K (stEnd K.src K.tgt p), eqToHom h' = 𝟙 _ := fun _ => rfl
    simp only [wh, walkHom]
    erw [hX]
    erw [Category.comp_id, Category.comp_id]
    exact Category.id_comp _
  rw [e] at h
  exact h

lemma wh_eqToHom {x : K.V} {l : List (K.E × Bool)} (h : IsWalk K.src K.tgt x l) {y y' : K.V}
    (hy : walkEnd K.src K.tgt x l = y) (e : y = y') :
    K.wh x l h y hy ≫ eqToHom (congrArg (vtx K) e) = K.wh x l h y' (hy.trans e) := by
  subst e; simp

lemma killed_wh_congr {v₀ x x' : K.V} {l l' : List (K.E × Bool)} (hx : x = x') (hl : l = l')
    (h : IsWalk K.src K.tgt x l) (hy : walkEnd K.src K.tgt x l = x)
    (h' : IsWalk K.src K.tgt x' l') (hy' : walkEnd K.src K.tgt x' l' = x')
    (hk : Killed K v₀ (K.wh x l h x hy)) : Killed K v₀ (K.wh x' l' h' x' hy') := by
  subst hx hl; exact hk

lemma killed_wh_flatten {v₀ : K.V} (b : K.V) : ∀ ls : List (List (K.E × Bool)),
    (∀ l ∈ ls, ∃ (h : IsWalk K.src K.tgt b l) (hy : walkEnd K.src K.tgt b l = b),
      Killed K v₀ (K.wh b l h b hy)) →
    ∀ (h : IsWalk K.src K.tgt b ls.flatten) (hy : walkEnd K.src K.tgt b ls.flatten = b),
      Killed K v₀ (K.wh b ls.flatten h b hy)
  | [], _, h, hy => by
    have e : K.wh b [] h b hy = 𝟙 _ := by rw [wh_nil']; rfl
    exact killed_of_eq (killed_id _) (show 𝟙 _ = K.wh b [] h b hy from e.symm)
  | l :: ls, hall, h, hy => by
    obtain ⟨h1, hy1, hk1⟩ := hall l (by simp)
    have h' : IsWalk K.src K.tgt b (l ++ ls.flatten) := by rw [← List.flatten_cons]; exact h
    have hy' : walkEnd K.src K.tgt b (l ++ ls.flatten) = b := by rw [← List.flatten_cons]; exact hy
    have h2 : IsWalk K.src K.tgt b ls.flatten := hy1 ▸ ((isWalk_append _ _ _).mp h').2
    have hy2 : walkEnd K.src K.tgt b ls.flatten = b := by
      rw [walkEnd_append, hy1] at hy'; exact hy'
    have hk2 := killed_wh_flatten b ls (fun l' hl' => hall l' (by simp [hl'])) h2 hy2
    have e : K.wh b (l :: ls).flatten h b hy = K.wh b l h1 b hy1 ≫ K.wh b ls.flatten h2 b hy2 := by
      rw [wh_congr (List.flatten_cons) h h' b hy hy', wh_append b l ls.flatten h' b hy1 b hy']
    rw [e]
    exact killed_comp hk1 hk2

end CasacubertaDicks.Comb
