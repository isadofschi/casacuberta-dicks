/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps
import CDCompact.Shared.AlgebraicTopology.CombComplex.Quot

/-!
# Substituting edges by walks

`SubstData K` consists of:
* a `G`-invariant set `D` of edges to delete, each `e ∈ D` replaced by an equivariant walk `ρ e`
  of kept edges from `src e` to `tgt e`;
* a `G`-invariant set `DF` of 2-cells to delete.

`S.subst` keeps all vertices, the edges outside `D` and the 2-cells outside `DF`. Each deleted edge
in a remaining attaching walk is replaced by `ρ e`, or by its reverse when traversed backwards.

In the proof of [SC25, Thm 3.8] this is the pushout along the retraction `r_H : X^H → XOS^H`: the
deleted cells are the orbits of cells of `X^H ∖ XOS^H`, and `ρ e` is the tree path in `XOS^H`
between the endpoints.
-/

open CategoryTheory Finsupp Set

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-- Data of an edge substitution. -/
structure SubstData where
  D : Set K.E
  DF : Set K.F
  smul_D : ∀ (g : G) e, e ∈ D → g • e ∈ D
  smul_DF : ∀ (g : G) σ, σ ∈ DF → g • σ ∈ DF
  ρ : K.E → List ({e : K.E // e ∉ D} × Bool)
  ρ_walk : ∀ e ∈ D, IsWalk (fun e' : {e : K.E // e ∉ D} => K.src e'.1) (fun e' => K.tgt e'.1)
    (K.src e) (ρ e)
  ρ_end : ∀ e ∈ D, walkEnd (fun e' : {e : K.E // e ∉ D} => K.src e'.1) (fun e' => K.tgt e'.1)
    (K.src e) (ρ e) = K.tgt e
  ρ_smul : ∀ (g : G) e, e ∈ D → ρ (g • e) = (ρ e).map (mapStep fun e' =>
    (⟨g • e'.1, fun h => e'.2 (by simpa using smul_D g⁻¹ _ h)⟩ : {e : K.E // e ∉ D}))

namespace SubstData

variable {K} (S : K.SubstData)

lemma smul_D_iff (g : G) (e : K.E) : g • e ∈ S.D ↔ e ∈ S.D :=
  ⟨fun h => by simpa using S.smul_D g⁻¹ _ h, S.smul_D g e⟩
lemma smul_DF_iff (g : G) (σ : K.F) : g • σ ∈ S.DF ↔ σ ∈ S.DF :=
  ⟨fun h => by simpa using S.smul_DF g⁻¹ _ h, S.smul_DF g σ⟩

/-- Kept edges. -/
abbrev SE := {e : K.E // e ∉ S.D}
/-- Kept 2-cells. -/
abbrev SF := {σ : K.F // σ ∉ S.DF}

instance seAct : MulAction G S.SE where
  smul g e := ⟨g • e.1, fun h => e.2 ((S.smul_D_iff g _).mp h)⟩
  one_smul e := Subtype.ext (one_smul G e.1)
  mul_smul g h e := Subtype.ext (mul_smul g h e.1)

instance sfAct : MulAction G S.SF where
  smul g σ := ⟨g • σ.1, fun h => σ.2 ((S.smul_DF_iff g _).mp h)⟩
  one_smul σ := Subtype.ext (one_smul G σ.1)
  mul_smul g h σ := Subtype.ext (mul_smul g h σ.1)

/-- Endpoints of kept edges. -/
abbrev ssrc (e : S.SE) : K.V := K.src e.1
abbrev stgt (e : S.SE) : K.V := K.tgt e.1

lemma ρ_smul' (g : G) (e : K.E) (he : e ∈ S.D) :
    S.ρ (g • e) = (S.ρ e).map (mapStep (g • · : S.SE → S.SE)) := S.ρ_smul g e he

open Classical in
/-- The image of a signed edge: itself if kept, `ρ e` (or its reverse) if deleted. -/
noncomputable def sstep (p : K.E × Bool) : List (S.SE × Bool) :=
  if h : p.1 ∉ S.D then [(⟨p.1, h⟩, p.2)] else if p.2 then S.ρ p.1 else rev (S.ρ p.1)

lemma sstep_of_mem {p : K.E × Bool} (h : p.1 ∉ S.D) : S.sstep p = [(⟨p.1, h⟩, p.2)] := by
  classical
  unfold sstep; rw [dite_eq_left h]

lemma sstep_of_not_true {e : K.E} (h : ¬ e ∉ S.D) : S.sstep (e, true) = S.ρ e := by
  classical
  unfold sstep; rw [dite_eq_right h]; rfl

lemma sstep_of_not_false {e : K.E} (h : ¬ e ∉ S.D) : S.sstep (e, false) = rev (S.ρ e) := by
  classical
  unfold sstep; rw [dite_eq_right h]; rfl

/-- A substituted walk. -/
noncomputable def swalk (l : List (K.E × Bool)) : List (S.SE × Bool) := l.flatMap S.sstep

lemma sstep_walk (p : K.E × Bool) :
    IsWalk S.ssrc S.stgt (stStart K.src K.tgt p) (S.sstep p) ∧
      walkEnd S.ssrc S.stgt (stStart K.src K.tgt p) (S.sstep p) = stEnd K.src K.tgt p := by
  rcases p with ⟨e, b⟩
  by_cases h : e ∉ S.D
  · rw [S.sstep_of_mem (p := (e, b)) h]
    cases b <;> exact ⟨⟨rfl, trivial⟩, rfl⟩
  · have hD : e ∈ S.D := not_not.mp h
    cases b
    · rw [S.sstep_of_not_false h]
      have := isWalk_rev _ _ (S.ρ_walk e hD)
      rw [S.ρ_end e hD] at this
      exact this
    · rw [S.sstep_of_not_true h]
      exact ⟨S.ρ_walk e hD, S.ρ_end e hD⟩

lemma walk_swalk : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    IsWalk S.ssrc S.stgt x (S.swalk l) ∧
      walkEnd S.ssrc S.stgt x (S.swalk l) = walkEnd K.src K.tgt x l
  | x, [], _ => ⟨trivial, rfl⟩
  | _, p :: l, ⟨rfl, h2⟩ => by
    have ih := walk_swalk _ l h2
    have hs := S.sstep_walk p
    simp only [swalk, List.flatMap_cons] at ih ⊢
    rw [isWalk_append, walkEnd_append, hs.2]
    exact ⟨⟨hs.1, ih.1⟩, ih.2⟩

lemma rev_map {E E' : Type} (f : E → E') (l : List (E × Bool)) :
    rev (l.map (mapStep f)) = (rev l).map (mapStep f) := by
  simp only [rev, List.map_reverse, List.map_map]
  congr 2

lemma sstep_smul (g : G) (p : K.E × Bool) :
    S.sstep (g • p.1, p.2) = (S.sstep p).map fun q => (g • q.1, q.2) := by
  rcases p with ⟨e, b⟩
  by_cases h : e ∉ S.D
  · have h' : g • e ∉ S.D := fun h' => h ((S.smul_D_iff g e).mp h')
    rw [S.sstep_of_mem (p := (g • e, b)) h', S.sstep_of_mem (p := (e, b)) h]
    rfl
  · have hD : e ∈ S.D := not_not.mp h
    have h' : ¬ g • e ∉ S.D := not_not.mpr (S.smul_D g e hD)
    cases b
    · rw [S.sstep_of_not_false h', S.sstep_of_not_false h, S.ρ_smul' g e hD, rev_map]
      rfl
    · rw [S.sstep_of_not_true h', S.sstep_of_not_true h, S.ρ_smul' g e hD]
      rfl

lemma swalk_smul (g : G) (l : List (K.E × Bool)) :
    S.swalk (l.map fun p => (g • p.1, p.2)) = (S.swalk l).map fun p => (g • p.1, p.2) := by
  simp only [swalk, List.flatMap_map, List.map_flatMap]
  congr 1
  funext p
  exact S.sstep_smul g p

lemma swalk_cons (p : K.E × Bool) (l : List (K.E × Bool)) :
    S.swalk (p :: l) = S.sstep p ++ S.swalk l := by
  simp [swalk]

/-- **The substituted complex.** -/
@[reducible] noncomputable def subst : CombComplex G where
  V := K.V
  E := S.SE
  F := S.SF
  src := S.ssrc
  tgt := S.stgt
  smul_src g e := K.smul_src g e.1
  smul_tgt g e := K.smul_tgt g e.1
  base σ := K.base σ.1
  walk σ := S.swalk (K.walk σ.1)
  isWalk σ := (S.walk_swalk _ _ (K.isWalk σ.1)).1
  closed σ := by rw [(S.walk_swalk _ _ (K.isWalk σ.1)).2, K.closed]
  smul_base g σ := K.smul_base g σ.1
  smul_walk g σ := by
    show S.swalk (K.walk (g • σ.1)) = _
    rw [K.smul_walk, S.swalk_smul]

/-! ### `π₁` -/

open Classical in
/-- The substitution on free groupoids: kept edges go to edges, deleted edges to `ρ e`. -/
noncomputable def gmap : GMap K S.subst where
  fV := id
  fE e := if h : e ∉ S.D then edgeHom S.subst ⟨e, h⟩
    else S.subst.wh (K.src e) (S.ρ e) (S.ρ_walk e (not_not.mp h)) (K.tgt e)
      (S.ρ_end e (not_not.mp h))

lemma gmap_fE_of_mem {e : K.E} (h : e ∉ S.D) : S.gmap.fE e = edgeHom S.subst ⟨e, h⟩ := by
  classical
  simp only [gmap]; rw [dite_eq_left h]

lemma gmap_fE_of_not {e : K.E} (h : ¬ e ∉ S.D) : S.gmap.fE e =
    S.subst.wh (K.src e) (S.ρ e) (S.ρ_walk e (not_not.mp h)) (K.tgt e) (S.ρ_end e (not_not.mp h)) := by
  classical
  simp only [gmap]; rw [dite_eq_right h]

lemma wh_single (L : CombComplex G) (q : L.E × Bool) (h : IsWalk L.src L.tgt
    (stStart L.src L.tgt q) [q]) (hy : walkEnd L.src L.tgt (stStart L.src L.tgt q) [q] =
      stEnd L.src L.tgt q) : L.wh _ [q] h _ hy = stepHom L q := by
  simp only [wh, walkHom, eqToHom_refl, Category.id_comp]
  erw [Category.comp_id]
  exact Category.comp_id (stepHom L q)

/-- The image of a step. -/
lemma Fm_step (p : K.E × Bool) : S.gmap.Fm (stepHom K p) =
    S.subst.wh (stStart K.src K.tgt p) (S.sstep p) (S.sstep_walk p).1 (stEnd K.src K.tgt p)
      (S.sstep_walk p).2 := by
  rcases p with ⟨e, b⟩
  by_cases h : e ∉ S.D
  · rw [S.subst.wh_congr (S.sstep_of_mem (p := (e, b)) h) _ (by cases b <;> exact ⟨rfl, trivial⟩)
      _ _ (by cases b <;> rfl)]
    cases b
    · rw [GMap.Fm_step_false, S.gmap_fE_of_mem h]
      exact (wh_single S.subst (⟨e, h⟩, false) _ _).symm
    · rw [GMap.Fm_step_true, S.gmap_fE_of_mem h]
      exact (wh_single S.subst (⟨e, h⟩, true) _ _).symm
  · have hD : e ∈ S.D := not_not.mp h
    cases b
    · have hr := isWalk_rev _ _ (S.ρ_walk e hD)
      rw [S.ρ_end e hD] at hr
      rw [S.subst.wh_congr (x := stStart K.src K.tgt (e, false)) (S.sstep_of_not_false h) _
        hr.1 (stEnd K.src K.tgt (e, false)) _ hr.2]
      rw [GMap.Fm_step_false, S.gmap_fE_of_not h]
      refine (S.subst.wh_rev _ _ _ _ _ _ _).symm
    · rw [S.subst.wh_congr (x := stStart K.src K.tgt (e, true)) (S.sstep_of_not_true h) _
        (S.ρ_walk e hD) (stEnd K.src K.tgt (e, true)) _ (S.ρ_end e hD)]
      rw [GMap.Fm_step_true, S.gmap_fE_of_not h]
      rfl

/-- **The image of a walk is the substituted walk.** -/
lemma Fm_wh (l : List (K.E × Bool)) : ∀ (x : K.V) (h : IsWalk K.src K.tgt x l) (y : K.V)
    (hy : walkEnd K.src K.tgt x l = y),
    S.gmap.Fm (K.wh x l h y hy) = S.subst.wh x (S.swalk l) (S.walk_swalk x l h).1 y
      (by rw [(S.walk_swalk x l h).2]; exact hy) := by
  induction l with
  | nil =>
    intro x h y hy
    subst hy
    simp only [wh, eqToHom_refl, Category.comp_id]
    show S.gmap.Fm (𝟙 (vtx K x)) = 𝟙 _
    rw [GMap.Fm_id]
  | cons p l ih =>
    intro x h y hy
    have h1 : stStart K.src K.tgt p = x := h.1
    subst h1
    have hs := S.sstep_walk p
    rw [wh_cons, GMap.Fm_comp, S.Fm_step, ih (stEnd K.src K.tgt p) h.2 y hy]
    have happ : IsWalk S.ssrc S.stgt (stStart K.src K.tgt p) (S.sstep p ++ S.swalk l) := by
      rw [isWalk_append, hs.2]; exact ⟨hs.1, (S.walk_swalk _ l h.2).1⟩
    rw [S.subst.wh_congr (S.swalk_cons p l) _ happ _ _
      (by rw [walkEnd_append, hs.2, (S.walk_swalk _ l h.2).2]; exact hy)]
    rw [S.subst.wh_append _ (S.sstep p) (S.swalk l) happ (stEnd K.src K.tgt p) hs.2 y]
    rfl

/-- The substitution respects relations, if the walks of the deleted 2-cells become trivial. -/
lemma respectsRels (hDF : ∀ σ ∈ S.DF, S.subst.wh (K.base σ) (S.swalk (K.walk σ))
    (S.walk_swalk _ _ (K.isWalk σ)).1 (K.base σ)
      (by rw [(S.walk_swalk _ _ (K.isWalk σ)).2, K.closed]) = 𝟙 _) (v₀ : K.V) :
    S.gmap.RespectsRels v₀ := by
  intro σ
  have hl : loop K σ = K.wh (K.base σ) (K.walk σ) (K.isWalk σ) (K.base σ) (K.closed σ) := rfl
  rw [hl, S.Fm_wh]
  by_cases hσ : σ ∉ S.DF
  · exact killed_of_eq (killed_loop (K' := S.subst) ⟨σ, hσ⟩) rfl
  · rw [hDF σ (not_not.mp hσ)]
    exact killed_id _

/-- **`π₁(K) → π₁(K')` is onto** for connected `K`. -/
theorem pi1_surjective (hDF : ∀ σ ∈ S.DF, S.subst.wh (K.base σ) (S.swalk (K.walk σ))
    (S.walk_swalk _ _ (K.isWalk σ)).1 (K.base σ)
      (by rw [(S.walk_swalk _ _ (K.isWalk σ)).2, K.closed]) = 𝟙 _)
    (hK : K.Acyclic) (v₀ : K.V) :
    Function.Surjective (S.gmap.pi1Hom (S.respectsRels hDF v₀)) := by
  refine S.gmap.pi1Hom_surjective_of_lifts _ (fun y => ⟨y, rfl⟩) (hom_of_acyclic hK v₀) ?_ ?_
  · intro x x' hxx
    change x = x' at hxx
    subst hxx
    exact ⟨𝟙 _, by rw [GMap.Fm_id]; rfl⟩
  · intro e'
    refine ⟨K.src e'.1, K.tgt e'.1, edgeHom K e'.1, rfl, rfl, ?_⟩
    rw [GMap.Fm_edge, S.gmap_fE_of_mem e'.2]
    have h1 : ∀ h : vtx S.subst (S.gmap.fV (K.src e'.1)) = vtx S.subst (S.subst.src e'),
        eqToHom h = 𝟙 _ := fun _ => rfl
    have h2 : ∀ h : vtx S.subst (S.subst.tgt e') = vtx S.subst (S.gmap.fV (K.tgt e'.1)),
        eqToHom h = 𝟙 _ := fun _ => rfl
    erw [h1, h2]
    erw [Category.id_comp, Category.comp_id]

/-! ### Chains -/

open Classical in
/-- The image of a cell under the substitution chain map. -/
noncomputable def pcell : ∀ n, K.S n → (S.subst.S n →₀ ℤ)
  | 0 => fun _ => 0
  | 1 => fun _ => single PUnit.unit 1
  | 2 => fun v => single v 1
  | 3 => fun e => if h : e ∉ S.D then single (⟨e, h⟩ : S.SE) 1 else walkChain (S.ρ e)
  | 4 => fun σ => if h : σ ∉ S.DF then single (⟨σ, h⟩ : S.SF) 1 else 0
  | _ + 5 => fun _ => 0

/-- **The substitution chain map.** -/
noncomputable def proj (n : ℕ) : (K.S n →₀ ℤ) →ₗ[ℤ] (S.subst.S n →₀ ℤ) :=
  linearCombination ℤ (S.pcell n)

lemma proj_single (n : ℕ) (s : K.S n) (c : ℤ) : S.proj n (single s c) = c • S.pcell n s := by
  rw [proj, linearCombination_single]

lemma pcell3_of_mem {e : K.E} (h : e ∉ S.D) : S.pcell 3 e = single (⟨e, h⟩ : S.SE) 1 := by
  simp only [pcell]; rw [dite_eq_left h]

lemma pcell3_of_not {e : K.E} (h : ¬ e ∉ S.D) : S.pcell 3 e = walkChain (S.ρ e) := by
  simp only [pcell]; rw [dite_eq_right h]

lemma pcell4_of_not {σ : K.F} (h : ¬ σ ∉ S.DF) : S.pcell 4 σ = 0 := by
  simp only [pcell]; rw [dite_eq_right h]

lemma pcell4_of_mem {σ : K.F} (h : σ ∉ S.DF) : S.pcell 4 σ = single (⟨σ, h⟩ : S.SF) 1 := by
  simp only [pcell]; rw [dite_eq_left h]

lemma proj2_eq (x : K.V →₀ ℤ) : S.proj 2 x = x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy]
  | single v c => rw [proj_single]; simp [pcell]

lemma proj1_eq (x : PUnit →₀ ℤ) : S.proj 1 x = x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy]
  | single u c => rw [proj_single]; simp [pcell]

lemma proj3_walkChain : ∀ l : List (K.E × Bool),
    S.proj 3 (walkChain l) = walkChain (S.swalk l)
  | [] => by simp [walkChain, swalk]
  | p :: l => by
    rw [walkChain, map_add, proj3_walkChain l, S.swalk_cons, walkChain_append]
    congr 1
    rcases p with ⟨e, b⟩
    by_cases h : e ∉ S.D
    · have h1 : S.proj 3 (single e 1) = single (⟨e, h⟩ : S.SE) 1 := by
        rw [proj_single, S.pcell3_of_mem h, one_smul]
      rw [S.sstep_of_mem (p := (e, b)) h]
      cases b <;> simp [walkChain, h1]
    · have h1 : S.proj 3 (single e 1) = walkChain (S.ρ e) := by
        rw [proj_single, S.pcell3_of_not h, one_smul]
      cases b
      · rw [S.sstep_of_not_false h, walkChain_rev]
        simp [h1]
      · rw [S.sstep_of_not_true h]
        simp [h1]

/-- `π` is a chain map, if the deleted 2-cells have null substituted boundary. -/
lemma proj_comm (hDFc : ∀ σ ∈ S.DF, walkChain (S.swalk (K.walk σ)) = 0) :
    ∀ n (x : K.S (n + 1) →₀ ℤ), S.subst.d n (S.proj (n + 1) x) = S.proj n (K.d n x) := by
  intro n x
  induction x using Finsupp.induction_linear with
  | zero => simp only [map_zero]
  | add x y hx hy => simp only [map_add, hx, hy]
  | single s c =>
    rw [proj_single, map_zsmul]
    match n, s with
    | 0, s => simp
    | 1, v =>
      rw [d_one_apply, d_one_apply, CDCompact.Tree.aug_single, proj_single]
      simp [pcell, CDCompact.Tree.aug]
    | 2, e =>
      change _ = S.proj 2 (CDCompact.Tree.bd K.src K.tgt (single e c))
      rw [S.proj2_eq, CDCompact.Tree.bd_single]
      by_cases h : e ∉ S.D
      · rw [S.pcell3_of_mem h]
        change c • CDCompact.Tree.bd S.ssrc S.stgt (single _ 1) = _
        rw [CDCompact.Tree.bd_single, one_smul]
      · rw [S.pcell3_of_not h]
        change c • CDCompact.Tree.bd S.ssrc S.stgt (walkChain (S.ρ e)) = _
        rw [S.subst.bd_walkChain (K.src e) _ (S.ρ_walk e (not_not.mp h)),
          S.ρ_end e (not_not.mp h)]
    | 3, σ =>
      rw [d_three_single, map_zsmul, S.proj3_walkChain]
      by_cases hσ : σ ∉ S.DF
      · rw [S.pcell4_of_mem hσ, d_three_single, one_smul]
      · rw [S.pcell4_of_not hσ, map_zero, smul_zero, hDFc σ (not_not.mp hσ), smul_zero]
    | _ + 4, s => simp

lemma proj_surj (n : ℕ) (z : S.subst.S n →₀ ℤ) : ∃ x, S.proj n x = z := by
  have hit : ∀ s' : S.subst.S n, ∃ s, S.pcell n s = single s' 1 := by
    intro s'
    match n, s' with
    | 0, s' => exact isEmptyElim (α := PEmpty) s'
    | 1, s' => exact ⟨PUnit.unit, rfl⟩
    | 2, v => exact ⟨v, rfl⟩
    | 3, e => exact ⟨e.1, S.pcell3_of_mem e.2⟩
    | 4, σ => exact ⟨σ.1, S.pcell4_of_mem σ.2⟩
    | _ + 5, s' => exact isEmptyElim (α := PEmpty) s'
  induction z using Finsupp.induction_linear with
  | zero => exact ⟨0, map_zero _⟩
  | add x y hx hy =>
    obtain ⟨x', rfl⟩ := hx
    obtain ⟨y', rfl⟩ := hy
    exact ⟨x' + y', map_add _ _ _⟩
  | single s' c =>
    obtain ⟨s, hs⟩ := hit s'
    exact ⟨single s c, by rw [proj_single, hs, smul_single, smul_eq_mul, mul_one]⟩

/-- Lifting kept-edge chains to `K`. -/
noncomputable abbrev lift (c : S.SE →₀ ℤ) : K.E →₀ ℤ := mapDomain Subtype.val c

open Classical in
/-- The part of an edge chain on deleted edges, corrected by the substituted walks. -/
noncomputable def R : (K.E →₀ ℤ) →ₗ[ℤ] (K.E →₀ ℤ) :=
  linearCombination ℤ fun e => if e ∈ S.D then single e 1 - S.lift (walkChain (S.ρ e)) else 0

lemma decomp (x : K.E →₀ ℤ) : x = S.lift (S.proj 3 x) + S.R x := by
  classical
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add a b ha hb =>
    rw [map_add, map_add]
    conv_lhs => rw [ha, hb]
    simp only [lift, mapDomain_add]
    abel
  | single e n =>
    rw [proj_single, R, linearCombination_single]
    simp only [lift]
    rw [mapDomain_smul]
    by_cases h : e ∉ S.D
    · rw [S.pcell3_of_mem h, ite_eq_right h, mapDomain_single, smul_zero, add_zero, smul_single,
        smul_eq_mul, mul_one]
    · rw [S.pcell3_of_not h, ite_eq_left (not_not.mp h), smul_sub, add_sub_cancel, smul_single,
        smul_eq_mul, mul_one]

/-- **Acyclicity of the substitution.** Each `e - ρ e`, for `e` deleted, must bound a chain of
deleted 2-cells. -/
theorem acyclic_subst (hK : K.Acyclic) (hDFc : ∀ σ ∈ S.DF, walkChain (S.swalk (K.walk σ)) = 0)
    (hfill : ∀ e ∈ S.D, ∃ y ∈ supported ℤ ℤ S.DF,
      K.d 3 y = single e 1 - S.lift (walkChain (S.ρ e))) : S.subst.Acyclic := by
  classical
  have kc : ∀ m (z : K.S (m + 1) →₀ ℤ), S.proj m (K.d m z) = 0 →
      ∃ y, S.proj (m + 1) y = 0 ∧ K.d m y = K.d m z := by
    intro m z hz
    match m with
    | 0 => exact ⟨0, map_zero _, by simp⟩
    | 1 => rw [S.proj1_eq] at hz; exact ⟨0, map_zero _, by rw [map_zero, hz]⟩
    | 2 => rw [S.proj2_eq] at hz; exact ⟨0, map_zero _, by rw [map_zero, hz]⟩
    | 3 =>
      set c := K.d 3 z
      have hcR : c = S.R c := by
        have := S.decomp c
        rw [hz] at this
        simp only [lift, mapDomain_zero, zero_add] at this
        exact this
      choose yf hyfs hyfd using hfill
      let Y : (K.E →₀ ℤ) →ₗ[ℤ] (K.F →₀ ℤ) :=
        linearCombination ℤ fun e => if h : e ∈ S.D then yf e h else 0
      have hYd : ∀ x, K.d 3 (Y x) = S.R x := by
        intro x
        induction x using Finsupp.induction_linear with
        | zero => simp
        | add a b ha hb => rw [map_add, map_add, ha, hb, map_add]
        | single e n =>
          simp only [Y, R, linearCombination_single, map_zsmul]
          by_cases h : e ∈ S.D
          · rw [dite_eq_left h, ite_eq_left h, hyfd e h]
          · rw [dite_eq_right h, ite_eq_right h, map_zero]
      have hYs : ∀ x, Y x ∈ supported ℤ ℤ S.DF := fun x =>
        map_mem_of_supported Y (S := univ) (fun e _ => by
          simp only [Y, linearCombination_single, one_smul]
          split_ifs with h
          · exact hyfs e h
          · exact zero_mem _) x (by simp)
      refine ⟨Y c, ?_, by rw [hYd, ← hcR]⟩
      have := map_mem_of_supported (S.proj 4) (N := ⊥)
        (fun σ hσ => by
          rw [proj_single, S.pcell4_of_not (not_not.mpr hσ), smul_zero]; exact zero_mem _)
        (Y c) (hYs c)
      rwa [Submodule.mem_bot] at this
    | _ + 4 => exact ⟨0, map_zero _, by simp⟩
  intro m z' _ hz'
  obtain ⟨z, rfl⟩ := S.proj_surj (m + 1) z'
  have h1 : S.proj m (K.d m z) = 0 := by rw [← S.proj_comm hDFc]; exact hz'
  obtain ⟨y, hy, hdy⟩ := kc m z h1
  obtain ⟨w, -, hw⟩ := hK m (z - y) Submodule.mem_top (by
    change K.d m (z - y) = 0
    rw [map_sub, hdy, sub_self])
  refine ⟨S.proj (m + 2) w, Submodule.mem_top, ?_⟩
  change S.subst.d (m + 1) _ = _
  rw [S.proj_comm hDFc]
  change S.proj (m + 1) (K.d (m + 1) w) = _
  rw [hw, map_sub, hy, sub_zero]

lemma hasFixedVertex_subst_iff : S.subst.HasFixedVertex ↔ K.HasFixedVertex := Iff.rfl

end SubstData

end CDCompact.Comb.CombComplex
