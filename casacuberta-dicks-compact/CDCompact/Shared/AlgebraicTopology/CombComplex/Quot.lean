/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Pi1Map
import CDCompact.Shared.AlgebraicTopology.CombComplex.Collapse

/-!
# Quotients of combinatorial `G`-2-complexes that delete cells

`QuotData K` consists of:
* an equivariant vertex map `q : V → W`;
* a `G`-invariant set `D` of edges with `q (src e) = q (tgt e)` for `e ∈ D` (the deleted edges);
* a `G`-invariant set `DF` of 2-cells to delete, whose walks only use deleted edges.

`Q.quot` is the complex with vertices `W`, edges `E ∖ D`, 2-cells `F ∖ DF`, and walks with the
deleted edges removed. Forest collapses and collapses of subcomplexes are of this form.

`π₁`:
* `Q.gmap`: the map `K → K/Q`, sending deleted edges to identities.
* `Q.respectsRels`: kept 2-cells go to 2-cells, and deleted ones have trivial image.
* `Q.pi1_surjective`: `π₁(K) → π₁(K/Q)` is onto when `q` is onto, `K` is connected and the
  fibres of `q` are connected through deleted edges.
-/

open CategoryTheory Finsupp Set IsGGraph

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G]

/-! ### Paths from connectivity -/

section Conn

variable {K : CombComplex G}

lemma exists_hom_of_conn {Es : Set K.E} {a b : K.V} (h : Graph.conn K.src K.tgt Es a b) :
    Nonempty (vtx K a ⟶ vtx K b) := by
  induction h with
  | rel x y hxy =>
    obtain ⟨e, -, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
    · exact ⟨(Quiver.FreeGroupoid.of K.V).map ⟨e, rfl, rfl⟩⟩
    · exact ⟨Groupoid.inv ((Quiver.FreeGroupoid.of K.V).map ⟨e, rfl, rfl⟩)⟩
  | refl x => exact ⟨𝟙 _⟩
  | symm x y _ ih => exact ⟨Groupoid.inv ih.some⟩
  | trans x y z _ _ ih1 ih2 => exact ⟨ih1.some ≫ ih2.some⟩

lemma conn_of_acyclic (hK : K.Acyclic) (a b : K.V) : Graph.conn K.src K.tgt univ a b := by
  obtain ⟨w, -, hw⟩ := hK 1 (single b 1 - single a 1) Submodule.mem_top (by
    change K.d 1 _ = 0
    rw [d_one_apply, map_sub, CDCompact.Tree.aug_single, CDCompact.Tree.aug_single, sub_self,
      single_zero])
  exact Graph.conn_of_bd (Es := univ) (by simp) hw

lemma hom_of_acyclic (hK : K.Acyclic) (a b : K.V) : Nonempty (vtx K a ⟶ vtx K b) :=
  exists_hom_of_conn (conn_of_acyclic hK a b)

/-- Paths through edges with trivial image have trivial image. -/
lemma exists_trivial_hom_of_conn {G' : Type} [Group G'] {K' : CombComplex G'} (φ : GMap K K')
    {Es : Set K.E} (hEs : ∀ e ∈ Es, ∃ h : φ.fV (K.src e) = φ.fV (K.tgt e),
      φ.fE e = eqToHom (congrArg (vtx K') h))
    {a b : K.V} (hab : Graph.conn K.src K.tgt Es a b) :
    ∃ (h : φ.fV a = φ.fV b) (q : vtx K a ⟶ vtx K b), φ.Fm q = eqToHom (congrArg (vtx K') h) := by
  induction hab with
  | rel x y hxy =>
    obtain ⟨e, he, (⟨rfl, rfl⟩ | ⟨rfl, rfl⟩)⟩ := hxy
    · obtain ⟨h, hf⟩ := hEs e he
      exact ⟨h, _, by rw [φ.Fm_edge, hf]⟩
    · obtain ⟨h, hf⟩ := hEs e he
      exact ⟨h.symm, Groupoid.inv ((Quiver.FreeGroupoid.of K.V).map ⟨e, rfl, rfl⟩), by
        rw [φ.Fm_inv, φ.Fm_edge, hf, ginv_eqToHom]⟩
  | refl x => exact ⟨rfl, 𝟙 _, by rw [φ.Fm_id, eqToHom_refl]⟩
  | symm x y _ ih =>
    obtain ⟨h, q, hq⟩ := ih
    exact ⟨h.symm, Groupoid.inv q, by rw [φ.Fm_inv, hq, ginv_eqToHom]⟩
  | trans x y z _ _ ih1 ih2 =>
    obtain ⟨h1, q1, hq1⟩ := ih1
    obtain ⟨h2, q2, hq2⟩ := ih2
    exact ⟨h1.trans h2, q1 ≫ q2, by rw [φ.Fm_comp, hq1, hq2, eqToHom_trans]⟩

end Conn

/-! ### The quotient -/

variable (K : CombComplex G)

/-- Data of a quotient deleting cells. -/
structure QuotData where
  W : Type
  [act : MulAction G W]
  q : K.V → W
  smul_q : ∀ (g : G) v, q (g • v) = g • q v
  D : Set K.E
  DF : Set K.F
  smul_D : ∀ (g : G) e, e ∈ D → g • e ∈ D
  smul_DF : ∀ (g : G) σ, σ ∈ DF → g • σ ∈ DF
  q_eq : ∀ e ∈ D, q (K.src e) = q (K.tgt e)
  walk_DF : ∀ σ ∈ DF, ∀ p ∈ K.walk σ, p.1 ∈ D

attribute [instance] QuotData.act

namespace QuotData

variable {K} (Q : K.QuotData)

lemma smul_D_iff (g : G) (e : K.E) : g • e ∈ Q.D ↔ e ∈ Q.D :=
  ⟨fun h => by simpa using Q.smul_D g⁻¹ _ h, Q.smul_D g e⟩
lemma smul_DF_iff (g : G) (σ : K.F) : g • σ ∈ Q.DF ↔ σ ∈ Q.DF :=
  ⟨fun h => by simpa using Q.smul_DF g⁻¹ _ h, Q.smul_DF g σ⟩

/-- Kept edges. -/
abbrev QE := {e : K.E // e ∉ Q.D}
/-- Kept 2-cells. -/
abbrev QF := {σ : K.F // σ ∉ Q.DF}

instance qeAct : MulAction G Q.QE where
  smul g e := ⟨g • e.1, fun h => e.2 ((Q.smul_D_iff g _).mp h)⟩
  one_smul e := Subtype.ext (one_smul G e.1)
  mul_smul g h e := Subtype.ext (mul_smul g h e.1)

instance qfAct : MulAction G Q.QF where
  smul g σ := ⟨g • σ.1, fun h => σ.2 ((Q.smul_DF_iff g _).mp h)⟩
  one_smul σ := Subtype.ext (one_smul G σ.1)
  mul_smul g h σ := Subtype.ext (mul_smul g h σ.1)

open Classical in
/-- A signed edge of the quotient, or `none` if deleted. -/
noncomputable def dstep (p : K.E × Bool) : Option (Q.QE × Bool) :=
  if h : p.1 ∉ Q.D then some (⟨p.1, h⟩, p.2) else none

lemma dstep_of_mem {p : K.E × Bool} (h : p.1 ∉ Q.D) : Q.dstep p = some (⟨p.1, h⟩, p.2) := by
  classical
  unfold dstep; rw [dite_eq_left h]

lemma dstep_of_not {p : K.E × Bool} (h : ¬ p.1 ∉ Q.D) : Q.dstep p = none := by
  classical
  unfold dstep; rw [dite_eq_right h]

/-- Endpoints in the quotient. -/
abbrev qsrc (e : Q.QE) : Q.W := Q.q (K.src e.1)
abbrev qtgt (e : Q.QE) : Q.W := Q.q (K.tgt e.1)

lemma walk_dstep : ∀ (x : K.V) (l : List (K.E × Bool)), IsWalk K.src K.tgt x l →
    IsWalk Q.qsrc Q.qtgt (Q.q x) (l.filterMap Q.dstep) ∧
      walkEnd Q.qsrc Q.qtgt (Q.q x) (l.filterMap Q.dstep) = Q.q (walkEnd K.src K.tgt x l)
  | x, [], _ => ⟨trivial, rfl⟩
  | x, p :: l, h => by
    have ih := walk_dstep _ l h.2
    by_cases hp : p.1 ∉ Q.D
    · rw [List.filterMap_cons_some (Q.dstep_of_mem hp)]
      have hs : stStart Q.qsrc Q.qtgt (⟨p.1, hp⟩, p.2) = Q.q (stStart K.src K.tgt p) := by
        unfold stStart; split_ifs <;> rfl
      have he : stEnd Q.qsrc Q.qtgt (⟨p.1, hp⟩, p.2) = Q.q (stEnd K.src K.tgt p) := by
        unfold stEnd; split_ifs <;> rfl
      refine ⟨⟨by rw [hs, h.1], ?_⟩, ?_⟩
      · rw [he]; exact ih.1
      · simp only [walkEnd]; rw [he]; exact ih.2
    · rw [List.filterMap_cons_none (Q.dstep_of_not hp)]
      have hx : Q.q x = Q.q (stEnd K.src K.tgt p) := by
        rw [← h.1]
        unfold stStart stEnd
        have := Q.q_eq p.1 (not_not.mp hp)
        split_ifs
        · exact this
        · exact this.symm
      rw [hx]
      exact ⟨ih.1, ih.2⟩

lemma filterMap_dstep_smul (g : G) (l : List (K.E × Bool)) :
    (l.map fun p => (g • p.1, p.2)).filterMap Q.dstep =
      (l.filterMap Q.dstep).map fun p => (g • p.1, p.2) := by
  rw [List.filterMap_map, List.map_filterMap]
  refine List.filterMap_congr rfl fun p _ => ?_
  by_cases hp : p.1 ∉ Q.D
  · have hp' : g • p.1 ∉ Q.D := fun h => hp ((Q.smul_D_iff g _).mp h)
    simp only [Function.comp_apply, Q.dstep_of_mem hp, Q.dstep_of_mem (p := (g • p.1, p.2)) hp',
      Option.map_some]
    rfl
  · have hp' : ¬ g • p.1 ∉ Q.D := fun h => hp fun h' => h ((Q.smul_D_iff g _).mpr h')
    simp only [Function.comp_apply, Q.dstep_of_not hp, Q.dstep_of_not (p := (g • p.1, p.2)) hp',
      Option.map_none]

/-- **The quotient complex.** -/
@[reducible] noncomputable def quot : CombComplex G where
  V := Q.W
  E := Q.QE
  F := Q.QF
  src := Q.qsrc
  tgt := Q.qtgt
  smul_src g e := by
    show Q.q (K.src (g • e.1)) = _
    rw [K.smul_src, Q.smul_q]
  smul_tgt g e := by
    show Q.q (K.tgt (g • e.1)) = _
    rw [K.smul_tgt, Q.smul_q]
  base σ := Q.q (K.base σ.1)
  walk σ := (K.walk σ.1).filterMap Q.dstep
  isWalk σ := (Q.walk_dstep _ _ (K.isWalk σ.1)).1
  closed σ := by rw [(Q.walk_dstep _ _ (K.isWalk σ.1)).2, K.closed]
  smul_base g σ := by
    show Q.q (K.base (g • σ.1)) = _
    rw [K.smul_base, Q.smul_q]
  smul_walk g σ := by
    show (K.walk (g • σ.1)).filterMap Q.dstep = _
    rw [K.smul_walk, Q.filterMap_dstep_smul]

/-! ### `π₁` -/

open Classical in
/-- The quotient map on free groupoids: kept edges go to edges, deleted edges to identities. -/
noncomputable def gmap : GMap K Q.quot where
  fV := Q.q
  fE e := if h : e ∉ Q.D then
      edgeHom Q.quot ⟨e, h⟩
    else eqToHom (congrArg (vtx Q.quot) (Q.q_eq e (not_not.mp h)))

lemma gmap_fE_of_mem {e : K.E} (h : e ∉ Q.D) : Q.gmap.fE e = edgeHom Q.quot ⟨e, h⟩ := by
  classical
  simp only [gmap]; rw [dite_eq_left h]

lemma gmap_fE_of_not {e : K.E} (h : ¬ e ∉ Q.D) : Q.gmap.fE e =
    eqToHom (congrArg (vtx Q.quot) (Q.q_eq e (not_not.mp h))) := by
  classical
  simp only [gmap]; rw [dite_eq_right h]

lemma walkHom_transport (L : CombComplex G) {x y : L.V} (h : x = y) (l : List (L.E × Bool))
    (hx : IsWalk L.src L.tgt x l) (hy : IsWalk L.src L.tgt y l) :
    eqToHom (congrArg (vtx L) h) ≫ walkHom L y l hy =
      walkHom L x l hx ≫ eqToHom (congrArg (fun v => vtx L (walkEnd L.src L.tgt v l)) h) := by
  subst h; simp

lemma Fm_walkHom_aux : ∀ (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l)
    (l' : List (Q.QE × Bool)) (hl : l.filterMap Q.dstep = l')
    (h' : IsWalk Q.qsrc Q.qtgt (Q.q x) l')
    (he : vtx Q.quot (walkEnd Q.qsrc Q.qtgt (Q.q x) l') =
      vtx Q.quot (Q.q (walkEnd K.src K.tgt x l))),
    Q.gmap.Fm (walkHom K x l h) = walkHom Q.quot (Q.q x) l' h' ≫ eqToHom he
  | x, [], h, l', hl, h', he => by
    subst hl
    show Q.gmap.Fm (𝟙 (vtx K x)) = 𝟙 _ ≫ eqToHom _
    rw [Q.gmap.Fm_id, Category.id_comp]
    rfl
  | _, (e, b) :: l, ⟨rfl, h2⟩, l', hl, h', he => by
    by_cases hp : e ∉ Q.D
    · rw [List.filterMap_cons_some (Q.dstep_of_mem (p := (e, b)) hp)] at hl
      subst hl
      cases b
      · have ih := Fm_walkHom_aux _ l h2 _ rfl h'.2 (by rw [(Q.walk_dstep _ l h2).2])
        simp only [walkHom]
        erw [GMap.Fm_comp, GMap.Fm_comp, ih, eqToHom_refl, GMap.Fm_id, Category.id_comp,
          GMap.Fm_step_false, Q.gmap_fE_of_mem hp]
        have hX : ∀ h : vtx Q.quot (Q.q (stStart K.src K.tgt (e, false))) =
            vtx Q.quot (stStart Q.qsrc Q.qtgt (⟨(e, false).1, hp⟩, (e, false).2)),
            eqToHom h = 𝟙 _ := fun h => rfl
        rw [hX]
        erw [Category.id_comp]
        erw [Category.assoc]
        rfl
      · have ih := Fm_walkHom_aux _ l h2 _ rfl h'.2 (by rw [(Q.walk_dstep _ l h2).2])
        simp only [walkHom]
        erw [GMap.Fm_comp, GMap.Fm_comp, ih, eqToHom_refl, GMap.Fm_id, Category.id_comp,
          GMap.Fm_step_true, Q.gmap_fE_of_mem hp]
        have hX : ∀ h : vtx Q.quot (Q.q (stStart K.src K.tgt (e, true))) =
            vtx Q.quot (stStart Q.qsrc Q.qtgt (⟨(e, true).1, hp⟩, (e, true).2)),
            eqToHom h = 𝟙 _ := fun h => rfl
        rw [hX]
        erw [Category.id_comp]
        erw [Category.assoc]
        rfl
    · rw [List.filterMap_cons_none (Q.dstep_of_not (p := (e, b)) hp)] at hl
      have hq : Q.q (stStart K.src K.tgt (e, b)) = Q.q (stEnd K.src K.tgt (e, b)) := by
        have := Q.q_eq e (not_not.mp hp)
        cases b
        · exact this.symm
        · exact this
      have h'' : IsWalk Q.qsrc Q.qtgt (Q.q (stEnd K.src K.tgt (e, b))) l' := hq ▸ h'
      have ih := Fm_walkHom_aux _ l h2 l' hl h'' (by rw [← hq]; exact he)
      have hstep : Q.gmap.Fm (stepHom K (e, b)) = eqToHom (congrArg (vtx Q.quot) hq) := by
        cases b
        · rw [GMap.Fm_step_false, Q.gmap_fE_of_not hp]; exact ginv_eqToHom _
        · rw [GMap.Fm_step_true, Q.gmap_fE_of_not hp]; rfl
      simp only [walkHom]
      erw [GMap.Fm_comp, GMap.Fm_comp, ih, eqToHom_refl, GMap.Fm_id, Category.id_comp, hstep,
        ← Category.assoc, walkHom_transport Q.quot hq l' h' h'', Category.assoc, eqToHom_trans]
      rfl

/-- The image of a walk is the walk with the deleted edges removed. -/
lemma Fm_walkHom (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l) :
    Q.gmap.Fm (walkHom K x l h) =
      walkHom Q.quot (Q.q x) (l.filterMap Q.dstep) (Q.walk_dstep x l h).1 ≫
        eqToHom (congrArg (vtx Q.quot) (Q.walk_dstep x l h).2) :=
  Q.Fm_walkHom_aux x l h _ rfl _ _

/-- The quotient map respects the relations. -/
lemma respectsRels (v₀ : K.V) : Q.gmap.RespectsRels v₀ := by
  intro σ
  unfold loop
  rw [GMap.Fm_comp, GMap.Fm_eqToHom _ (K.closed σ)]
  by_cases hσ : σ ∉ Q.DF
  · rw [Q.Fm_walkHom]
    refine killed_of_eq (killed_loop (K' := Q.quot) ⟨σ, hσ⟩) ?_
    unfold loop
    erw [Category.assoc, eqToHom_trans]
    rfl
  · have hnil : (K.walk σ).filterMap Q.dstep = [] := List.filterMap_eq_nil_iff.mpr fun p hp =>
      Q.dstep_of_not (not_not.mpr (Q.walk_DF σ (not_not.mp hσ) p hp))
    have hend := (Q.walk_dstep _ _ (K.isWalk σ)).2
    rw [hnil] at hend
    rw [Q.Fm_walkHom_aux _ _ _ [] hnil trivial (congrArg (vtx Q.quot) hend)]
    refine killed_of_eq (killed_id _) ?_
    erw [Category.assoc, eqToHom_trans]
    show 𝟙 _ = 𝟙 _ ≫ _
    erw [Category.id_comp]
    rfl

/-- **`π₁(K) → π₁(K/Q)` is onto** if `K` is acyclic (hence connected), `q` is onto, and the
fibres of `q` are connected through deleted edges. -/
theorem pi1_surjective (hK : K.Acyclic) (v₀ : K.V) (hqs : Function.Surjective Q.q)
    (hfib : ∀ x x', Q.q x = Q.q x' → Graph.conn K.src K.tgt Q.D x x') :
    Function.Surjective (Q.gmap.pi1Hom (Q.respectsRels v₀)) := by
  refine Q.gmap.pi1Hom_surjective_of_lifts _ hqs (hom_of_acyclic hK v₀) ?_ ?_
  · intro x x' hxx
    obtain ⟨h, q, hq⟩ := exists_trivial_hom_of_conn Q.gmap (Es := Q.D)
      (fun e he => ⟨Q.q_eq e he, Q.gmap_fE_of_not (not_not.mpr he)⟩) (hfib x x' hxx)
    exact ⟨q, hq⟩
  · intro e'
    refine ⟨K.src e'.1, K.tgt e'.1, edgeHom K e'.1, rfl, rfl, ?_⟩
    rw [GMap.Fm_edge, Q.gmap_fE_of_mem e'.2]
    have h1 : ∀ h : vtx Q.quot (Q.q (K.src e'.1)) = vtx Q.quot (Q.quot.src e'),
        eqToHom h = 𝟙 _ := fun _ => rfl
    have h2 : ∀ h : vtx Q.quot (Q.quot.tgt e') = vtx Q.quot (Q.q (K.tgt e'.1)),
        eqToHom h = 𝟙 _ := fun _ => rfl
    erw [h1, h2]
    erw [Category.id_comp, Category.comp_id]

/-! ### Chains -/

open Classical in
/-- The image of a cell under the quotient chain map. -/
noncomputable def pcell : ∀ n, K.S n → (Q.quot.S n →₀ ℤ)
  | 0 => fun _ => 0
  | 1 => fun _ => single PUnit.unit 1
  | 2 => fun v => single (Q.q v) 1
  | 3 => fun e => if h : e ∉ Q.D then single (⟨e, h⟩ : Q.QE) 1 else 0
  | 4 => fun σ => if h : σ ∉ Q.DF then single (⟨σ, h⟩ : Q.QF) 1 else 0
  | _ + 5 => fun _ => 0

/-- **The quotient chain map.** -/
noncomputable def proj (n : ℕ) : (K.S n →₀ ℤ) →ₗ[ℤ] (Q.quot.S n →₀ ℤ) :=
  linearCombination ℤ (Q.pcell n)

lemma proj_single (n : ℕ) (s : K.S n) (c : ℤ) : Q.proj n (single s c) = c • Q.pcell n s := by
  rw [proj, linearCombination_single]

lemma proj3_single_of_mem (e : K.E) (h : e ∉ Q.D) (c : ℤ) :
    Q.proj 3 (single e c) = single (⟨e, h⟩ : Q.QE) c := by
  rw [proj_single]; simp only [pcell]; rw [dite_eq_left h, smul_single, smul_eq_mul, mul_one]

lemma proj3_single_of_not (e : K.E) (h : ¬ e ∉ Q.D) (c : ℤ) : Q.proj 3 (single e c) = 0 := by
  rw [proj_single]; simp only [pcell]; rw [dite_eq_right h, smul_zero]

lemma proj4_single_of_mem (σ : K.F) (h : σ ∉ Q.DF) (c : ℤ) :
    Q.proj 4 (single σ c) = single (⟨σ, h⟩ : Q.QF) c := by
  rw [proj_single]; simp only [pcell]; rw [dite_eq_left h, smul_single, smul_eq_mul, mul_one]

lemma proj4_single_of_not (σ : K.F) (h : ¬ σ ∉ Q.DF) (c : ℤ) : Q.proj 4 (single σ c) = 0 := by
  rw [proj_single]; simp only [pcell]; rw [dite_eq_right h, smul_zero]

lemma proj_three_walkChain : ∀ l : List (K.E × Bool),
    Q.proj 3 (walkChain l) = walkChain (l.filterMap Q.dstep)
  | [] => by simp [walkChain]
  | p :: l => by
    rw [walkChain, map_add, proj_three_walkChain l]
    by_cases hp : p.1 ∉ Q.D
    · rw [List.filterMap_cons_some (Q.dstep_of_mem hp), walkChain]
      congr 1
      rcases p with ⟨e, b⟩
      have h1 := Q.proj3_single_of_mem e hp 1
      cases b <;> simp [h1]
    · rw [List.filterMap_cons_none (Q.dstep_of_not hp)]
      rcases p with ⟨e, b⟩
      have h1 := Q.proj3_single_of_not e hp 1
      cases b <;> simp [h1]

lemma filterMap_dstep_eq_nil {σ : K.F} (hσ : σ ∈ Q.DF) : (K.walk σ).filterMap Q.dstep = [] :=
  List.filterMap_eq_nil_iff.mpr fun p hp =>
    Q.dstep_of_not (not_not.mpr (Q.walk_DF σ hσ p hp))

/-- `π` is a chain map. -/
lemma proj_comm : ∀ n (x : K.S (n + 1) →₀ ℤ),
    Q.quot.d n (Q.proj (n + 1) x) = Q.proj n (K.d n x) := by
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
      change _ = Q.proj 2 (CDCompact.Tree.bd K.src K.tgt (single e c))
      rw [CDCompact.Tree.bd_single, map_zsmul, map_sub, proj_single, proj_single]
      simp only [pcell, one_smul]
      by_cases he : e ∉ Q.D
      · rw [dite_eq_left he]
        change c • CDCompact.Tree.bd Q.qsrc Q.qtgt (single _ 1) = _
        rw [CDCompact.Tree.bd_single, one_smul]
      · rw [dite_eq_right he, map_zero, smul_zero, Q.q_eq e (not_not.mp he), sub_self,
          smul_zero]
    | 3, σ =>
      rw [d_three_single, map_zsmul, Q.proj_three_walkChain]
      simp only [pcell]
      by_cases hσ : σ ∉ Q.DF
      · rw [dite_eq_left hσ, d_three_single, one_smul]
      · rw [dite_eq_right hσ, map_zero, smul_zero, Q.filterMap_dstep_eq_nil (not_not.mp hσ),
          walkChain, smul_zero]
    | _ + 4, s => simp

lemma proj_surj (hqs : Function.Surjective Q.q) (n : ℕ) (z : Q.quot.S n →₀ ℤ) :
    ∃ x, Q.proj n x = z := by
  have hit : ∀ s' : Q.quot.S n, ∃ s, Q.pcell n s = single s' 1 := by
    intro s'
    match n, s' with
    | 0, s' => exact isEmptyElim (α := PEmpty) s'
    | 1, s' => exact ⟨PUnit.unit, rfl⟩
    | 2, w => obtain ⟨v, rfl⟩ := hqs w; exact ⟨v, rfl⟩
    | 3, e => exact ⟨e.1, by simp only [pcell]; rw [dite_eq_left e.2]⟩
    | 4, σ => exact ⟨σ.1, by simp only [pcell]; rw [dite_eq_left σ.2]⟩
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

lemma proj1_eq (x : PUnit →₀ ℤ) : Q.proj 1 x = x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy]
  | single u c => rw [proj_single]; simp [pcell]

lemma proj2_eq (x : K.V →₀ ℤ) : Q.proj 2 x = mapDomain Q.q x := by
  induction x using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, hx, hy, mapDomain_add]
  | single v c => rw [proj_single, mapDomain_single]; simp [pcell]

lemma proj3_apply (c : K.E →₀ ℤ) (e : Q.QE) : Q.proj 3 c e = c e.1 := by
  classical
  induction c using Finsupp.induction_linear with
  | zero => simp
  | add x y hx hy => rw [map_add, Finsupp.add_apply, hx, hy, Finsupp.add_apply]
  | single e' n =>
    by_cases h : e' ∉ Q.D
    · rw [Q.proj3_single_of_mem e' h, single_apply, single_apply]
      congr 1
      exact propext ⟨fun h' => by rw [← h'], fun h' => Subtype.ext h'⟩
    · rw [Q.proj3_single_of_not e' h, single_apply, ite_eq_right, Finsupp.zero_apply]
      rintro rfl; exact h e.2

/-- **Acyclicity of the quotient** from the kernel condition: boundaries in `ker π` bound in
`ker π`. -/
theorem acyclic_quot (hK : K.Acyclic) (hqs : Function.Surjective Q.q)
    (hKC : ∀ m (z : K.S (m + 1) →₀ ℤ), Q.proj m (K.d m z) = 0 →
      ∃ y, Q.proj (m + 1) y = 0 ∧ K.d m y = K.d m z) : Q.quot.Acyclic := by
  intro m z' _ hz'
  obtain ⟨z, rfl⟩ := Q.proj_surj hqs (m + 1) z'
  have h1 : Q.proj m (K.d m z) = 0 := by rw [← proj_comm]; exact hz'
  obtain ⟨y, hy, hdy⟩ := hKC m z h1
  obtain ⟨w, -, hw⟩ := hK m (z - y) Submodule.mem_top (by
    change K.d m (z - y) = 0
    rw [map_sub, hdy, sub_self])
  refine ⟨Q.proj (m + 2) w, Submodule.mem_top, ?_⟩
  change Q.quot.d (m + 1) _ = _
  rw [proj_comm]
  change Q.proj (m + 1) (K.d (m + 1) w) = _
  rw [hw, map_sub, hy, sub_zero]

end QuotData

end CDCompact.Comb.CombComplex
