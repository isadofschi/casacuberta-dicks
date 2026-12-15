/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.CoveringLift

/-!
# The combinatorial universal cover: construction

Fix a complex `K` and a base vertex `v₀`. Let `N = rels K v₀` be the normal closure of the attaching
loops in the vertex group `graphPi1 K v₀`.

* `Pt K v₀ v`: morphisms `c : vtx v₀ ⟶ vtx v` of the free groupoid, modulo `c ~ c'` iff
  `c ≫ c'⁻¹ ∈ N`. Morphisms `q : vtx v ⟶ vtx w` act on the right (`act q`).
* `cover K v₀ : CombComplex PUnit`: vertices `Σ v, Pt v`, edges `Σ e, Pt (src e)`, 2-cells
  `Σ σ, Pt (base σ)`. The edge `(e, [c])` runs from `(src e, [c])` to `(tgt e, [c ≫ e])`. The
  2-cell `(σ, [c])` is attached along the lift of `walk σ` from `(base σ, [c])` (`liftWalk`); it
  closes up because `c ≫ loop σ ≫ c⁻¹ ∈ N`.
* `proj K v₀ : CellMap (cover K v₀) K` forgets the class, and is a covering when `K` is
  connected (`proj_isCovering`).
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

noncomputable section

namespace CasacubertaDicks.Comb.UCover

variable {Γ : Type} [Group Γ] (K : CombComplex Γ) (v₀ : K.V)

/-- The relation on paths from `v₀` to `v`: `c ≫ c'⁻¹ ∈ N`. -/
def Rel (v : K.V) (c c' : vtx K v₀ ⟶ vtx K v) : Prop :=
  toEnd (c ≫ Groupoid.inv c') ∈ rels K v₀

lemma rel_refl (v : K.V) (c : vtx K v₀ ⟶ vtx K v) : Rel K v₀ v c c := by
  unfold Rel
  rw [Groupoid.comp_inv]
  exact one_mem _

lemma rel_symm {v : K.V} {c c' : vtx K v₀ ⟶ vtx K v} (h : Rel K v₀ v c c') : Rel K v₀ v c' c := by
  have := inv_mem h
  unfold Rel
  convert this using 1
  change _ = Groupoid.inv (c ≫ Groupoid.inv c')
  simp [Groupoid.inv_eq_inv]

lemma rel_trans {v : K.V} {c c' c'' : vtx K v₀ ⟶ vtx K v} (h : Rel K v₀ v c c')
    (h' : Rel K v₀ v c' c'') : Rel K v₀ v c c'' := by
  have := mul_mem h' h
  unfold Rel
  convert this using 1
  change _ = (c ≫ Groupoid.inv c') ≫ (c' ≫ Groupoid.inv c'')
  simp [Groupoid.inv_eq_inv]

/-- The setoid of paths from `v₀` to `v`. -/
def setoid (v : K.V) : Setoid (vtx K v₀ ⟶ vtx K v) where
  r := Rel K v₀ v
  iseqv := ⟨rel_refl K v₀ v, rel_symm K v₀, rel_trans K v₀⟩

/-- The points of the universal cover over `v`. -/
def Pt (v : K.V) : Type := Quotient (setoid K v₀ v)

/-- The class of a path. -/
def mk {v : K.V} (c : vtx K v₀ ⟶ vtx K v) : Pt K v₀ v := Quotient.mk (setoid K v₀ v) c

variable {K v₀}

lemma mk_surjective {v : K.V} (x : Pt K v₀ v) : ∃ c, mk K v₀ c = x := Quotient.exists_rep x

lemma mk_eq_mk {v : K.V} {c c' : vtx K v₀ ⟶ vtx K v} :
    mk K v₀ c = mk K v₀ c' ↔ toEnd (c ≫ Groupoid.inv c') ∈ rels K v₀ :=
  ⟨Quotient.exact, fun h => Quotient.sound h⟩

/-- **The right action of paths on points.** -/
def act {v w : K.V} (q : vtx K v ⟶ vtx K w) : Pt K v₀ v → Pt K v₀ w :=
  Quotient.map (· ≫ q) fun c c' (h : Rel K v₀ v c c') => by
    show Rel K v₀ w (c ≫ q) (c' ≫ q)
    unfold Rel at h ⊢
    convert h using 2
    simp [Groupoid.inv_eq_inv]

lemma act_mk {v w : K.V} (q : vtx K v ⟶ vtx K w) (c : vtx K v₀ ⟶ vtx K v) :
    act q (mk K v₀ c) = mk K v₀ (c ≫ q) := rfl

lemma act_id {v : K.V} (x : Pt K v₀ v) : act (𝟙 (vtx K v)) x = x := by
  obtain ⟨c, rfl⟩ := mk_surjective x
  rw [act_mk, Category.comp_id]

lemma act_comp {u v w : K.V} (q : vtx K u ⟶ vtx K v) (r : vtx K v ⟶ vtx K w) (x : Pt K v₀ u) :
    act (q ≫ r) x = act r (act q x) := by
  obtain ⟨c, rfl⟩ := mk_surjective x
  rw [act_mk, act_mk, act_mk, Category.assoc]

lemma act_eqToHom_self {v : K.V} (h : vtx K v = vtx K v) (x : Pt K v₀ v) : act (eqToHom h) x = x :=
  act_id x

lemma act_inv_act {v w : K.V} (q : vtx K v ⟶ vtx K w) (x : Pt K v₀ v) :
    act (Groupoid.inv q) (act q x) = x := by
  rw [← act_comp, Groupoid.comp_inv, act_id]

lemma act_act_inv {v w : K.V} (q : vtx K v ⟶ vtx K w) (x : Pt K v₀ w) :
    act q (act (Groupoid.inv q) x) = x := by
  rw [← act_comp, Groupoid.inv_comp, act_id]

/-- Moving a point along an equality of vertices. -/
lemma sigma_act_eqToHom {v w : K.V} (h : v = w) (x : Pt K v₀ v) :
    (⟨w, act (eqToHom (congrArg (vtx K) h)) x⟩ : Σ v, Pt K v₀ v) = ⟨v, x⟩ := by
  subst h; rw [eqToHom_refl, act_id]

/-- A 2-cell's attaching loop acts trivially. -/
lemma act_loop (σ : K.F) (x : Pt K v₀ (K.base σ)) : act (loop K σ) x = x := by
  obtain ⟨c, rfl⟩ := mk_surjective x
  rw [act_mk, mk_eq_mk]
  apply Subgroup.subset_normalClosure
  exact ⟨σ, c, Category.assoc _ _ _⟩

variable (K v₀)

/-- Vertices of the cover. -/
abbrev CV : Type := Σ v : K.V, Pt K v₀ v
/-- Edges of the cover. -/
abbrev CE : Type := Σ e : K.E, Pt K v₀ (K.src e)
/-- 2-cells of the cover. -/
abbrev CF : Type := Σ σ : K.F, Pt K v₀ (K.base σ)

variable {K v₀}

/-- Source of an edge of the cover. -/
def csrc (e : CE K v₀) : CV K v₀ := ⟨K.src e.1, e.2⟩
/-- Target of an edge of the cover. -/
def ctgt (e : CE K v₀) : CV K v₀ := ⟨K.tgt e.1, act (edgeHom K e.1) e.2⟩

/-- The lift of a signed edge, given the point over its start. -/
def liftStep : (p : K.E × Bool) → Pt K v₀ (stStart K.src K.tgt p) → CE K v₀
  | (e, true), y => ⟨e, y⟩
  | (e, false), y => ⟨e, act (Groupoid.inv (edgeHom K e)) y⟩

lemma liftStep_fst (p : K.E × Bool) (y : Pt K v₀ (stStart K.src K.tgt p)) :
    (liftStep p y).1 = p.1 := by
  rcases p with ⟨e, b⟩; cases b <;> rfl

lemma stStart_liftStep (p : K.E × Bool) (y : Pt K v₀ (stStart K.src K.tgt p)) :
    stStart csrc ctgt (liftStep p y, p.2) = ⟨stStart K.src K.tgt p, y⟩ := by
  rcases p with ⟨e, b⟩
  cases b
  · exact congrArg (Sigma.mk (K.tgt e)) (act_act_inv (edgeHom K e) y)
  · rfl

lemma stEnd_liftStep (p : K.E × Bool) (y : Pt K v₀ (stStart K.src K.tgt p)) :
    stEnd csrc ctgt (liftStep p y, p.2) = ⟨stEnd K.src K.tgt p, act (stepHom K p) y⟩ := by
  rcases p with ⟨e, b⟩
  cases b <;> rfl

/-- **The lift of a walk** starting at the point `x` over `v`. -/
def liftWalk : ∀ (v : K.V) (_ : Pt K v₀ v) (l : List (K.E × Bool)), IsWalk K.src K.tgt v l →
    List (CE K v₀ × Bool)
  | _, _, [], _ => []
  | _, x, p :: l, h =>
    (liftStep p (act (eqToHom (congrArg (vtx K) h.1.symm)) x), p.2) ::
      liftWalk (stEnd K.src K.tgt p) (act (eqToHom (congrArg (vtx K) h.1.symm) ≫ stepHom K p) x) l
        h.2

lemma map_liftWalk : ∀ (v : K.V) (x : Pt K v₀ v) (l : List (K.E × Bool))
    (h : IsWalk K.src K.tgt v l), (liftWalk v x l h).map (mapStep Sigma.fst) = l
  | _, _, [], _ => rfl
  | _, x, p :: l, h => by
    simp only [liftWalk, List.map_cons, mapStep, liftStep_fst, map_liftWalk _ _ l h.2]

/-- **Lifted walks are walks**, ending over the end of the walk at the transported point. -/
lemma liftWalk_spec : ∀ (v : K.V) (x : Pt K v₀ v) (l : List (K.E × Bool))
    (h : IsWalk K.src K.tgt v l),
    IsWalk csrc ctgt ⟨v, x⟩ (liftWalk v x l h) ∧
      walkEnd csrc ctgt ⟨v, x⟩ (liftWalk v x l h) =
        ⟨walkEnd K.src K.tgt v l, act (walkHom K v l h) x⟩
  | _, x, [], _ => ⟨trivial, by
    show (⟨_, x⟩ : CV K v₀) = ⟨_, act (𝟙 _) x⟩
    rw [act_id]⟩
  | v, x, p :: l, h => by
    have h1 : stStart K.src K.tgt p = v := h.1
    subst h1
    have ih := liftWalk_spec _ (act (eqToHom (congrArg (vtx K) h.1.symm) ≫ stepHom K p) x) l h.2
    have hx : act (eqToHom (congrArg (vtx K) h.1.symm)) x = x := act_eqToHom_self _ x
    have he : stEnd csrc ctgt (liftStep p (act (eqToHom (congrArg (vtx K) h.1.symm)) x), p.2) =
        ⟨stEnd K.src K.tgt p, act (eqToHom (congrArg (vtx K) h.1.symm) ≫ stepHom K p) x⟩ := by
      rw [stEnd_liftStep, act_comp]
    refine ⟨⟨?_, ?_⟩, ?_⟩
    · rw [stStart_liftStep, hx]
    · rw [he]; exact ih.1
    · show walkEnd csrc ctgt (stEnd csrc ctgt _) _ = _
      rw [he, ih.2]
      simp only [walkEnd, walkHom, act_comp]

lemma liftWalk_closed (σ : K.F) (x : Pt K v₀ (K.base σ)) :
    walkEnd csrc ctgt ⟨K.base σ, x⟩ (liftWalk (K.base σ) x (K.walk σ) (K.isWalk σ)) =
      ⟨K.base σ, x⟩ := by
  rw [(liftWalk_spec _ x _ _).2]
  have := sigma_act_eqToHom (v₀ := v₀) (K.closed σ)
    (act (walkHom K (K.base σ) (K.walk σ) (K.isWalk σ)) x)
  rw [← this, ← act_comp]
  exact congrArg _ (act_loop σ x)

variable (K v₀)

/-- **The universal cover** of `K`, based at `v₀`, with the trivial action of `PUnit`. -/
abbrev cover : CombComplex PUnit where
  V := CV K v₀
  E := CE K v₀
  F := CF K v₀
  actV := CombComplex.trivAct _
  actE := CombComplex.trivAct _
  actF := CombComplex.trivAct _
  src := csrc
  tgt := ctgt
  smul_src _ _ := rfl
  smul_tgt _ _ := rfl
  base σ := ⟨K.base σ.1, σ.2⟩
  walk σ := liftWalk (K.base σ.1) σ.2 (K.walk σ.1) (K.isWalk σ.1)
  isWalk σ := (liftWalk_spec _ σ.2 _ _).1
  closed σ := liftWalk_closed σ.1 σ.2
  smul_base _ _ := rfl
  smul_walk _ _ := (List.map_id' _).symm

/-- **The covering projection.** -/
abbrev proj : CellMap (cover K v₀) K where
  fV := Sigma.fst
  fE := Sigma.fst
  fF σ := some σ.1
  src_fE _ := rfl
  tgt_fE _ := rfl
  base_fF σ τ h := by cases h; rfl
  walk_fF σ τ h := by cases h; exact (map_liftWalk _ _ _ _).symm
  collapse σ h := absurd h (Option.some_ne_none _)

/-- The base point `(v₀, [𝟙])` of the cover. -/
abbrev basePt : (cover K v₀).V := ⟨v₀, mk K v₀ (𝟙 _)⟩

variable {K v₀}

/-- **`proj` is a covering map** when `K` is connected. -/
theorem proj_isCovering (hK : ∀ v : K.V, Nonempty (vtx K v₀ ⟶ vtx K v)) :
    (proj K v₀).IsCovering where
  surjV v := ⟨⟨v, mk K v₀ (hK v).some⟩, rfl⟩
  noCollapse σ := Option.some_ne_none _
  liftSrc P e h := by
    obtain ⟨v, x⟩ := P
    change K.src e = v at h
    subst h
    refine ⟨⟨e, x⟩, ⟨rfl, rfl⟩, ?_⟩
    rintro ⟨e1, x1⟩ ⟨h1, h2⟩
    change e1 = e at h2
    subst h2
    obtain ⟨-, h1'⟩ := Sigma.mk.inj_iff.mp h1
    exact Sigma.ext rfl h1'
  liftTgt P e h := by
    obtain ⟨v, y⟩ := P
    change K.tgt e = v at h
    subst h
    refine ⟨⟨e, act (Groupoid.inv (edgeHom K e)) y⟩, ⟨?_, rfl⟩, ?_⟩
    · show (⟨K.tgt e, act (edgeHom K e) (act (Groupoid.inv (edgeHom K e)) y)⟩ : CV K v₀) = _
      rw [act_act_inv]
    rintro ⟨e1, x1⟩ ⟨h1, h2⟩
    change e1 = e at h2
    subst h2
    obtain ⟨-, h1'⟩ := Sigma.mk.inj_iff.mp h1
    rw [← eq_of_heq h1', act_inv_act]
  liftFace P τ h := by
    obtain ⟨v, x⟩ := P
    change K.base τ = v at h
    subst h
    refine ⟨⟨τ, x⟩, ⟨rfl, rfl⟩, ?_⟩
    rintro ⟨σ1, x1⟩ ⟨h1, h2⟩
    change some σ1 = some τ at h2
    cases h2
    obtain ⟨-, h1'⟩ := Sigma.mk.inj_iff.mp h1
    exact Sigma.ext rfl h1'

end CasacubertaDicks.Comb.UCover

end
