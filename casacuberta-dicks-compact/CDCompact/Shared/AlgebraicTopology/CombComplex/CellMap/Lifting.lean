/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.Comp
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.CoveringLift
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps
import CDCompact.Shared.CategoryTheory.FreeGroupoid

/-!
# S5: the lifting criterion for combinatorial coverings

Let `p : Kt → K` be a covering (`CellMap.IsCovering`) and `f : Z → K` a cell map out of a simply
connected complex. A lift of one vertex extends uniquely to a lift `f' : Z → Kt` of `f`.

The rest lives in the namespace `CDCompact.Comb.Lifting`.

* Unique lifting of edges and 2-cells (`CellMap.liftS`, `liftT`, `liftF`) is in `CoveringLift.lean`;
  the fibre `CellMap.Fib` too.
* **Walks.** `exists_lift`: every edge walk of `K` from `p w` lifts to a walk of `Kt` from `w`;
  `walk_unique` (`walk_unique_back`): a walk of `Kt` is determined by its start (end) and its
  projection; `red_lift`: a free
  reduction of the projection lifts to a free reduction of the walk, keeping the end point.
* **Fibre transport.** `TrObj p` is a groupoid with one object per vertex of `K` whose morphisms
  `x ⟶ y` are the bijections `p.Fib x ≃ p.Fib y` between fibres. Every edge of `K` gives the
  bijection "lift the edge and take its other end" (`edgeEquiv`). For a cell map `f : Z → K` this
  gives a functor `trF hp f` from the free groupoid of `Z` (`Quiver.FreeGroupoid.lift`), and
  `trV hp f q w` transports a point `w` of the fibre over `f x` along `q : vtx x ⟶ vtx y`.
  `trV_walkHom`: transport along a walk is the end of the lifted image walk.
* `trF_loop`: attaching loops of `Z` act trivially (a 2-cell that `f` keeps lifts to a closed
  2-cell; a collapsed one has a freely trivial image, whose lifts are closed by `red_lift`).
* `trF_indep`: if `π₁(Z) = 1`, transport depends only on the end points.
* `liftingCriterion`: the theorem.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb

namespace Lifting

open CDCompact.Comb.CellMap (liftS liftS_src liftS_proj liftS_eq liftT liftT_tgt liftT_proj liftT_eq liftF liftF_base
  liftF_proj liftF_eq)

variable {Γ Γ' Γ'' : Type} [Group Γ] [Group Γ'] [Group Γ'']

/-! ### Lifting walks (cell lifts `liftS`, `liftT`, `liftF`: `CoveringLift.lean`) -/

section Cells

variable {K : CombComplex Γ'} {Kt : CombComplex Γ''} {p : CellMap Kt K} (hp : p.IsCovering)
include hp
/-! ### Lifting walks -/

/-- Every walk of `K` from `p w` lifts to a walk of `Kt` from `w`. -/
lemma exists_lift : ∀ (w : Kt.V) (L : List (K.E × Bool)), IsWalk K.src K.tgt (p.fV w) L →
    ∃ L' : List (Kt.E × Bool), IsWalk Kt.src Kt.tgt w L' ∧ L'.map (mapStep p.fE) = L
  | _, [], _ => ⟨[], trivial, rfl⟩
  | w, (e, true) :: L, h => by
    have h1 : K.src e = p.fV w := h.1
    have h2 : K.tgt e = p.fV (Kt.tgt (liftS hp w e h1)) := by
      rw [← p.tgt_fE, liftS_proj]
    obtain ⟨L', h', hm⟩ := exists_lift (Kt.tgt (liftS hp w e h1)) L (by rw [← h2]; exact h.2)
    refine ⟨(liftS hp w e h1, true) :: L', ⟨liftS_src hp w e h1, h'⟩, ?_⟩
    rw [List.map_cons, hm]
    congr 1
    exact Prod.ext (liftS_proj hp w e h1) rfl
  | w, (e, false) :: L, h => by
    have h1 : K.tgt e = p.fV w := h.1
    have h2 : K.src e = p.fV (Kt.src (liftT hp w e h1)) := by
      rw [← p.src_fE, liftT_proj]
    obtain ⟨L', h', hm⟩ := exists_lift (Kt.src (liftT hp w e h1)) L (by rw [← h2]; exact h.2)
    refine ⟨(liftT hp w e h1, false) :: L', ⟨liftT_tgt hp w e h1, h'⟩, ?_⟩
    rw [List.map_cons, hm]
    congr 1
    exact Prod.ext (liftT_proj hp w e h1) rfl

/-- Two walks of `Kt` with the same start and the same projection are equal. -/
lemma walk_unique : ∀ (w : Kt.V) (L₁ L₂ : List (Kt.E × Bool)), IsWalk Kt.src Kt.tgt w L₁ →
    IsWalk Kt.src Kt.tgt w L₂ → L₁.map (mapStep p.fE) = L₂.map (mapStep p.fE) → L₁ = L₂
  | _, [], [], _, _, _ => rfl
  | _, [], _ :: _, _, _, h => absurd h (by simp)
  | _, _ :: _, [], _, _, h => absurd h (by simp)
  | w, (e₁, b₁) :: L₁, (e₂, b₂) :: L₂, h₁, h₂, h => by
    obtain ⟨hh, hL⟩ := List.cons_eq_cons.mp h
    obtain ⟨he, hb⟩ : p.fE e₁ = p.fE e₂ ∧ b₁ = b₂ := Prod.ext_iff.mp hh
    subst hb
    have hee : e₁ = e₂ := by
      cases b₁
      · have h2 : Kt.tgt e₂ = w := h₂.1
        exact (hp.liftTgt w (p.fE e₂) (by rw [p.tgt_fE, h2])).unique ⟨h₁.1, he⟩ ⟨h2, rfl⟩
      · have h2 : Kt.src e₂ = w := h₂.1
        exact (hp.liftSrc w (p.fE e₂) (by rw [p.src_fE, h2])).unique ⟨h₁.1, he⟩ ⟨h2, rfl⟩
    subst hee
    rw [walk_unique _ L₁ L₂ h₁.2 h₂.2 hL]

/-- A step of `Kt` is determined by its end point and its projection. -/
lemma step_unique_back {q₁ q₂ : Kt.E × Bool} (hm : mapStep p.fE q₁ = mapStep p.fE q₂)
    (he : stEnd Kt.src Kt.tgt q₁ = stEnd Kt.src Kt.tgt q₂) : q₁ = q₂ := by
  rcases q₁ with ⟨e₁, b₁⟩
  rcases q₂ with ⟨e₂, b₂⟩
  simp only [mapStep, Prod.mk.injEq] at hm
  obtain ⟨hm, rfl⟩ := hm
  cases b₁
  · simp only [stEnd, Bool.false_eq_true, ↓reduceIte] at he
    have h := hp.liftSrc (Kt.src e₁) (p.fE e₁) (p.src_fE e₁)
    rw [h.unique ⟨rfl, rfl⟩ ⟨he.symm, hm.symm⟩]
  · simp only [stEnd, ↓reduceIte] at he
    have h := hp.liftTgt (Kt.tgt e₁) (p.fE e₁) (p.tgt_fE e₁)
    rw [h.unique ⟨rfl, rfl⟩ ⟨he.symm, hm.symm⟩]


/-- Two lifts of the same walk with the same end have the same start (and coincide). -/
lemma walk_unique_back : ∀ (l₁ l₂ : List (Kt.E × Bool)) (x₁ x₂ : Kt.V),
    IsWalk Kt.src Kt.tgt x₁ l₁ → IsWalk Kt.src Kt.tgt x₂ l₂ →
    l₁.map (mapStep p.fE) = l₂.map (mapStep p.fE) →
    walkEnd Kt.src Kt.tgt x₁ l₁ = walkEnd Kt.src Kt.tgt x₂ l₂ → x₁ = x₂ ∧ l₁ = l₂
  | [], l₂, x₁, x₂, _, _, hm, he => by
    have : l₂ = [] := List.map_eq_nil_iff.1 hm.symm
    subst this
    exact ⟨he, rfl⟩
  | q₁ :: r₁, [], _, _, _, _, hm, _ => by simp at hm
  | q₁ :: r₁, q₂ :: r₂, x₁, x₂, h₁, h₂, hm, he => by
    simp only [List.map_cons, List.cons.injEq] at hm
    obtain ⟨h1, h2⟩ := walk_unique_back r₁ r₂ _ _ h₁.2 h₂.2 hm.2 he
    have hq := step_unique_back hp hm.1 h1
    subst hq h2
    exact ⟨h₁.1.symm.trans h₂.1, rfl⟩


/-- One free reduction step of the projection lifts. -/
lemma step_lift {L L₁ : List (K.E × Bool)} (hs : FreeGroup.Red.Step L L₁) (w : Kt.V)
    (L' : List (Kt.E × Bool)) (hw : IsWalk Kt.src Kt.tgt w L') (hm : L'.map (mapStep p.fE) = L) :
    ∃ L'' : List (Kt.E × Bool), FreeGroup.Red.Step L' L'' ∧ L''.map (mapStep p.fE) = L₁ ∧
      IsWalk Kt.src Kt.tgt w L'' ∧
      walkEnd Kt.src Kt.tgt w L'' = walkEnd Kt.src Kt.tgt w L' := by
  cases hs with
  | @not A B x b =>
  obtain ⟨A', R, rfl, hA, hR⟩ := List.map_eq_append_iff.mp hm
  obtain ⟨⟨e1, b1⟩, R1, rfl, h1, hR1⟩ := List.map_eq_cons_iff.mp hR
  obtain ⟨⟨e2, b2⟩, B', rfl, h2, hB⟩ := List.map_eq_cons_iff.mp hR1
  obtain ⟨h1e, h1b⟩ : p.fE e1 = x ∧ b1 = b := Prod.ext_iff.mp h1
  obtain ⟨h2e, h2b⟩ : p.fE e2 = x ∧ b2 = !b := Prod.ext_iff.mp h2
  subst h1b h2b
  rw [isWalk_append] at hw
  obtain ⟨hwA, hw'⟩ := hw
  have hw1 : stStart Kt.src Kt.tgt (e1, b1) = walkEnd Kt.src Kt.tgt w A' := hw'.1
  have hw2 : stStart Kt.src Kt.tgt (e2, !b1) = stEnd Kt.src Kt.tgt (e1, b1) := hw'.2.1
  have hwB : IsWalk Kt.src Kt.tgt (stEnd Kt.src Kt.tgt (e2, !b1)) B' := hw'.2.2
  have hee : e2 = e1 := by
    cases b1
    · have h2' : Kt.src e2 = Kt.src e1 := hw2
      exact (hp.liftSrc (Kt.src e1) (p.fE e1) (p.src_fE e1)).unique
        ⟨h2', h2e.trans h1e.symm⟩ ⟨rfl, rfl⟩
    · have h2' : Kt.tgt e2 = Kt.tgt e1 := hw2
      exact (hp.liftTgt (Kt.tgt e1) (p.fE e1) (p.tgt_fE e1)).unique
        ⟨h2', h2e.trans h1e.symm⟩ ⟨rfl, rfl⟩
  subst hee
  have hend : stEnd Kt.src Kt.tgt (e2, !b1) = walkEnd Kt.src Kt.tgt w A' := by
    rw [← hw1]; cases b1 <;> rfl
  refine ⟨A' ++ B', FreeGroup.Red.Step.not, by rw [List.map_append, hA, hB], ?_, ?_⟩
  · rw [isWalk_append]
    exact ⟨hwA, hend ▸ hwB⟩
  · rw [walkEnd_append, walkEnd_append, ← hend]
    rfl

/-- A free reduction of the projection of a walk lifts to a free reduction of the walk, with the
same end point. -/
lemma red_lift {L M : List (K.E × Bool)} (hr : FreeGroup.Red L M) :
    ∀ (w : Kt.V) (L' : List (Kt.E × Bool)), IsWalk Kt.src Kt.tgt w L' →
      L'.map (mapStep p.fE) = L →
      ∃ M' : List (Kt.E × Bool), FreeGroup.Red L' M' ∧ M'.map (mapStep p.fE) = M ∧
        IsWalk Kt.src Kt.tgt w M' ∧
        walkEnd Kt.src Kt.tgt w M' = walkEnd Kt.src Kt.tgt w L' := by
  unfold FreeGroup.Red at hr
  induction hr using Relation.ReflTransGen.head_induction_on with
  | refl => exact fun w L' hw hm => ⟨L', FreeGroup.Red.refl, hm, hw, rfl⟩
  | head hs _ ih =>
    intro w L' hw hm
    obtain ⟨L'', hs', hm', hw', he'⟩ := step_lift hp hs w L' hw hm
    obtain ⟨M', hr', hmM, hwM, heM⟩ := ih w L'' hw' hm'
    exact ⟨M', Relation.ReflTransGen.head hs' hr', hmM, hwM, heM.trans he'⟩

/-- A lift of a freely trivial walk is closed. -/
lemma walkEnd_of_red_nil {L : List (K.E × Bool)} (hr : FreeGroup.Red L []) (w : Kt.V)
    (L' : List (Kt.E × Bool)) (hw : IsWalk Kt.src Kt.tgt w L')
    (hm : L'.map (mapStep p.fE) = L) : walkEnd Kt.src Kt.tgt w L' = w := by
  obtain ⟨M', _, hmM, _, heM⟩ := red_lift hp hr w L' hw hm
  rw [List.map_eq_nil_iff] at hmM
  subst hmM
  exact heM.symm

/-- A lift of a freely trivial walk freely reduces to the empty walk. -/
lemma red_nil_of_lift {L : List (K.E × Bool)} (hr : FreeGroup.Red L []) (w : Kt.V)
    (L' : List (Kt.E × Bool)) (hw : IsWalk Kt.src Kt.tgt w L')
    (hm : L'.map (mapStep p.fE) = L) : FreeGroup.Red L' [] := by
  obtain ⟨M', hr', hmM, _, _⟩ := red_lift hp hr w L' hw hm
  rw [List.map_eq_nil_iff] at hmM
  subst hmM
  exact hr'

end Cells

/-! ### The fibre-transport groupoid -/

section Transport

variable {K : CombComplex Γ'} {Kt : CombComplex Γ''}

/-- Objects of the fibre-transport groupoid: the vertices of `K`. -/
structure TrObj (_p : CellMap Kt K) where
  /-- The underlying vertex of `K`. -/
  v : K.V

instance trGpd (p : CellMap Kt K) : Groupoid (TrObj p) where
  Hom x y := p.Fib x.v ≃ p.Fib y.v
  id _ := Equiv.refl _
  comp f g := f.trans g
  id_comp f := Equiv.refl_trans f
  comp_id f := Equiv.trans_refl f
  assoc f g h := Equiv.trans_assoc f g h
  inv f := f.symm
  inv_comp f := Equiv.symm_trans_self f
  comp_inv f := Equiv.self_trans_symm f

variable {p : CellMap Kt K}

/-- Apply a morphism of the transport groupoid to a point of a fibre. -/
def app {a b : TrObj p} (A : a ⟶ b) (w : p.Fib a.v) : p.Fib b.v :=
  (show p.Fib a.v ≃ p.Fib b.v from A) w

lemma app_comp {a b c : TrObj p} (A : a ⟶ b) (B : b ⟶ c) (w : p.Fib a.v) :
    app (A ≫ B) w = app B (app A w) := rfl

lemma app_id (a : TrObj p) (w : p.Fib a.v) : app (𝟙 a) w = w := rfl

lemma hom_ext {a b : TrObj p} {A B : a ⟶ b} (h : ∀ w, app A w = app B w) : A = B :=
  Equiv.ext h

variable (hp : p.IsCovering)

/-- Transport along an edge of `K`: lift the edge and take its other end. -/
noncomputable def edgeEquiv (e : K.E) {x y : K.V} (hx : K.src e = x) (hy : K.tgt e = y) :
    p.Fib x ≃ p.Fib y where
  toFun w := ⟨Kt.tgt (liftS hp w.1 e (hx.trans w.2.symm)), by
    rw [← p.tgt_fE, liftS_proj, hy]⟩
  invFun w := ⟨Kt.src (liftT hp w.1 e (hy.trans w.2.symm)), by
    rw [← p.src_fE, liftT_proj, hx]⟩
  left_inv w := Subtype.ext (by
    show Kt.src (liftT hp _ e _) = w.1
    rw [liftT_eq hp _ rfl (liftS_proj hp _ _ _)]
    exact liftS_src hp _ _ _)
  right_inv w := Subtype.ext (by
    show Kt.tgt (liftS hp _ e _) = w.1
    rw [liftS_eq hp _ rfl (liftT_proj hp _ _ _)]
    exact liftT_tgt hp _ _ _)

variable {Z : CombComplex Γ} (f : CellMap Z K)

/-- The prefunctor on the graph of `Z`: an edge goes to transport along its image. -/
noncomputable def trPre : Z.V ⥤q TrObj p where
  obj z := ⟨f.fV z⟩
  map {x y} a := edgeEquiv hp (f.fE a.1) (by rw [f.src_fE, a.2.1]) (by rw [f.tgt_fE, a.2.2])

/-- **The transport functor** of `f`, from the free groupoid of `Z`. -/
noncomputable def trF : Quiver.FreeGroupoid Z.V ⥤ TrObj p :=
  Quiver.FreeGroupoid.lift (trPre hp f)

/-- Transport of a point of the fibre over `f x` along `q : vtx x ⟶ vtx y`. -/
noncomputable def trV {x y : Z.V} (q : vtx Z x ⟶ vtx Z y) (w : p.Fib (f.fV x)) :
    p.Fib (f.fV y) :=
  app (a := ⟨f.fV x⟩) (b := ⟨f.fV y⟩) ((trF hp f).map q) w

lemma trV_def {x y : Z.V} (q : vtx Z x ⟶ vtx Z y) (A : (⟨f.fV x⟩ : TrObj p) ⟶ ⟨f.fV y⟩)
    (hA : (trF hp f).map q = A) (w : p.Fib (f.fV x)) : trV hp f q w = app A w := by
  subst hA; rfl

lemma trV_comp {x y z : Z.V} (q : vtx Z x ⟶ vtx Z y) (r : vtx Z y ⟶ vtx Z z)
    (w : p.Fib (f.fV x)) : trV hp f (q ≫ r) w = trV hp f r (trV hp f q w) :=
  (trV_def hp f (q ≫ r) _ ((trF hp f).map_comp q r) w).trans rfl

lemma trV_id (x : Z.V) (w : p.Fib (f.fV x)) : trV hp f (𝟙 (vtx Z x)) w = w :=
  (trV_def hp f _ (𝟙 _) ((trF hp f).map_id _) w).trans rfl

lemma trV_eqToHom {x y : Z.V} (h : x = y) (w : p.Fib (f.fV x)) :
    (trV hp f (eqToHom (congrArg (vtx Z) h)) w).1 = w.1 := by
  subst h
  rw [eqToHom_refl, trV_id]

lemma trF_edge (e : Z.E) :
    (trF hp f).map (edgeHom Z e) = (trPre hp f).map (⟨e, rfl, rfl⟩ : Z.src e ⟶ Z.tgt e) :=
  Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec (trPre hp f)) _

lemma trV_edge (e : Z.E) (w : p.Fib (f.fV (Z.src e))) :
    (trV hp f (edgeHom Z e) w).1 =
      Kt.tgt (liftS hp w.1 (f.fE e) ((f.src_fE e).trans w.2.symm)) :=
  (congrArg Subtype.val (trV_def hp f _ _ (trF_edge hp f e) w)).trans rfl

lemma trV_edge_inv (e : Z.E) (w : p.Fib (f.fV (Z.tgt e))) :
    (trV hp f (Groupoid.inv (edgeHom Z e)) w).1 =
      Kt.src (liftT hp w.1 (f.fE e) ((f.tgt_fE e).trans w.2.symm)) :=
  (congrArg Subtype.val (trV_def hp f _ (Groupoid.inv ((trPre hp f).map
    (⟨e, rfl, rfl⟩ : Z.src e ⟶ Z.tgt e)))
    ((map_ginv (trF hp f) (edgeHom Z e)).trans (congrArg Groupoid.inv (trF_edge hp f e))) w)).trans
    rfl

/-- **Transport along a walk** is the end of a lift of its image. -/
lemma trV_walkHom : ∀ (x : Z.V) (l : List (Z.E × Bool)) (h : IsWalk Z.src Z.tgt x l)
    (w : p.Fib (f.fV x)) (L : List (Kt.E × Bool)), IsWalk Kt.src Kt.tgt w.1 L →
    L.map (mapStep p.fE) = l.map (mapStep f.fE) →
    (trV hp f (walkHom Z x l h) w).1 = walkEnd Kt.src Kt.tgt w.1 L
  | x, [], h, w, L, _, hm => by
    have hL : L = [] := List.map_eq_nil_iff.mp hm
    subst hL
    exact congrArg Subtype.val (trV_id hp f x w)
  | x, (e, b) :: l, h, w, L, hL, hm => by
    obtain ⟨⟨e', b'⟩, L', rfl, hq, hm'⟩ := List.map_eq_cons_iff.mp hm
    obtain ⟨hqe, hqb⟩ : p.fE e' = f.fE e ∧ b' = b := Prod.ext_iff.mp hq
    subst hqb
    have hw0 := trV_eqToHom hp f h.1.symm w
    show (trV hp f (eqToHom _ ≫ stepHom Z (e, b') ≫ walkHom Z _ l h.2) w).1 = _
    rw [trV_comp, trV_comp]
    cases b'
    · set w₁ := trV hp f (eqToHom (congrArg (vtx Z) h.1.symm)) w
      have hstep : (trV hp f (stepHom Z (e, false)) w₁).1 = Kt.src e' := by
        refine (trV_edge_inv hp f e w₁).trans ?_
        rw [liftT_eq hp _ (hL.1.trans hw0.symm) hqe]
      rw [trV_walkHom _ l h.2 _ L' (by rw [hstep]; exact hL.2) hm', hstep]
      rfl
    · set w₁ := trV hp f (eqToHom (congrArg (vtx Z) h.1.symm)) w
      have hstep : (trV hp f (stepHom Z (e, true)) w₁).1 = Kt.tgt e' := by
        refine (trV_edge hp f e w₁).trans ?_
        rw [liftS_eq hp _ (hL.1.trans hw0.symm) hqe]
      rw [trV_walkHom _ l h.2 _ L' (by rw [hstep]; exact hL.2) hm', hstep]
      rfl

/-- Attaching loops of `Z` act trivially on the fibres. -/
lemma trV_loop (σ : Z.F) (w : p.Fib (f.fV (Z.base σ))) : trV hp f (loop Z σ) w = w := by
  apply Subtype.ext
  unfold loop
  rw [trV_comp, trV_eqToHom hp f (Z.closed σ)]
  have hw : IsWalk K.src K.tgt (p.fV w.1) ((Z.walk σ).map (mapStep f.fE)) := by
    rw [w.2]
    exact isWalk_map_of f.fV f.fE f.src_fE f.tgt_fE _ _ (Z.isWalk σ)
  cases hσ : f.fF σ with
  | none =>
    obtain ⟨L, hL, hm⟩ := exists_lift hp w.1 _ hw
    rw [trV_walkHom hp f _ _ _ w L hL hm]
    exact walkEnd_of_red_nil hp (f.collapse σ hσ) w.1 L hL hm
  | some τ =>
    have hb : K.base τ = p.fV w.1 := by rw [f.base_fF σ τ hσ, w.2]
    set σ' := liftF hp w.1 τ hb
    have hbase : Kt.base σ' = w.1 := liftF_base hp _ _ _
    have hL : IsWalk Kt.src Kt.tgt w.1 (Kt.walk σ') := hbase ▸ Kt.isWalk σ'
    have hm : (Kt.walk σ').map (mapStep p.fE) = (Z.walk σ).map (mapStep f.fE) := by
      rw [← p.walk_fF σ' τ (liftF_proj hp _ _ _), f.walk_fF σ τ hσ]
    rw [trV_walkHom hp f _ _ _ w _ hL hm]
    have := Kt.closed σ'
    rw [hbase] at this
    exact this

/-- Attaching loops of `Z` act trivially on the fibres (as morphisms). -/
lemma trF_loop (σ : Z.F) : (trF hp f).map (loop Z σ) = 𝟙 _ :=
  hom_ext fun w => trV_loop hp f σ w

/-- **Independence of the path.** If `π₁(Z, z₀) = 1`, transport from `z₀` depends only on the end
point. -/
lemma trF_indep (hZ : ∀ v₀ : Z.V, Subsingleton (pi1 Z v₀)) {z₀ z : Z.V}
    (q₁ q₂ : vtx Z z₀ ⟶ vtx Z z) : (trF hp f).map q₁ = (trF hp f).map q₂ := by
  have := hZ z₀
  let ℓ : graphPi1 Z z₀ := q₁ ≫ Groupoid.inv q₂
  have hℓ : ℓ ∈ rels Z z₀ :=
    (QuotientGroup.eq_one_iff ℓ).mp (Subsingleton.elim _ _)
  have hker : rels Z z₀ ≤ (IsGGraph.EndHom.map (trF hp f) (vtx Z z₀)).ker := by
    refine Subgroup.normalClosure_le_normal ?_
    rintro r ⟨σ, c, rfl⟩
    have h : (trF hp f).map (c ≫ loop Z σ ≫ Groupoid.inv c) = 𝟙 _ := by
      rw [Functor.map_comp, Functor.map_comp, trF_loop, map_ginv, Category.id_comp,
        Groupoid.comp_inv]
    exact MonoidHom.mem_ker.mpr h
  have h1 : (trF hp f).map (q₁ ≫ Groupoid.inv q₂) = 𝟙 _ := MonoidHom.mem_ker.mp (hker hℓ)
  rw [Functor.map_comp, map_ginv] at h1
  calc (trF hp f).map q₁
      = ((trF hp f).map q₁ ≫ Groupoid.inv ((trF hp f).map q₂)) ≫ (trF hp f).map q₂ := by
        rw [Category.assoc, Groupoid.inv_comp, Category.comp_id]
    _ = (trF hp f).map q₂ := by rw [h1, Category.id_comp]

end Transport

/-! ### The lift -/

section Lift

variable {K : CombComplex Γ'} {Kt : CombComplex Γ''} {p : CellMap Kt K} (hp : p.IsCovering)
  {Z : CombComplex Γ} (f : CellMap Z K) {z₀ : Z.V} (hc : ∀ z, Nonempty (vtx Z z₀ ⟶ vtx Z z))
  {v : Kt.V} (hv : p.fV v = f.fV z₀)

/-- The lifted vertex map: transport `v` along a chosen path from `z₀`. -/
noncomputable def lV (z : Z.V) : Kt.V := (trV hp f (hc z).some ⟨v, hv⟩).1

lemma lV_proj (z : Z.V) : p.fV (lV hp f hc hv z) = f.fV z := (trV hp f (hc z).some ⟨v, hv⟩).2

lemma lV_eq (hZ : ∀ v₀ : Z.V, Subsingleton (pi1 Z v₀)) {z : Z.V} (q : vtx Z z₀ ⟶ vtx Z z) :
    (trV hp f q ⟨v, hv⟩).1 = lV hp f hc hv z := by
  unfold lV
  exact congrArg Subtype.val ((trV_def hp f q _ (trF_indep hp f hZ q (hc z).some) _).trans rfl)

/-- The lifted edge map. -/
noncomputable def lE (e : Z.E) : Kt.E :=
  liftS hp (lV hp f hc hv (Z.src e)) (f.fE e) (by rw [f.src_fE, lV_proj])

lemma lE_proj (e : Z.E) : p.fE (lE hp f hc hv e) = f.fE e := liftS_proj hp _ _ _

lemma lE_src (e : Z.E) : Kt.src (lE hp f hc hv e) = lV hp f hc hv (Z.src e) :=
  liftS_src hp _ _ _

lemma lE_tgt (hZ : ∀ v₀ : Z.V, Subsingleton (pi1 Z v₀)) (e : Z.E) :
    Kt.tgt (lE hp f hc hv e) = lV hp f hc hv (Z.tgt e) := by
  have h := lV_eq hp f hc hv hZ ((hc (Z.src e)).some ≫ edgeHom Z e)
  rw [trV_comp, trV_edge] at h
  exact h

open Classical in
/-- The lift of a 2-cell `τ` of `K` based at `w`, if `τ` is based at `p w`. -/
noncomputable def liftFO (w : Kt.V) (τ : K.F) : Option Kt.F :=
  if h : K.base τ = p.fV w then some (liftF hp w τ h) else none

/-- The lifted 2-cell map. -/
noncomputable def lF (σ : Z.F) : Option Kt.F :=
  (f.fF σ).bind (liftFO hp (lV hp f hc hv (Z.base σ)))

lemma lF_base_ok {σ : Z.F} {τ : K.F} (hσ : f.fF σ = some τ) :
    K.base τ = p.fV (lV hp f hc hv (Z.base σ)) := by
  rw [f.base_fF σ τ hσ, lV_proj]

lemma lF_some {σ : Z.F} {τ : K.F} (hσ : f.fF σ = some τ) :
    lF hp f hc hv σ = some (liftF hp _ τ (lF_base_ok hp f hc hv hσ)) := by
  unfold lF liftFO
  rw [hσ, Option.bind_some, dite_eq_left (lF_base_ok hp f hc hv hσ)]

lemma lF_none {σ : Z.F} (hσ : f.fF σ = none) : lF hp f hc hv σ = none := by
  unfold lF
  rw [hσ, Option.bind_none]

lemma lF_eq_some {σ : Z.F} {σ'' : Kt.F} (h : lF hp f hc hv σ = some σ'') :
    ∃ (τ : K.F) (hσ : f.fF σ = some τ), σ'' = liftF hp _ τ (lF_base_ok hp f hc hv hσ) := by
  obtain ⟨τ, hσ⟩ : ∃ τ, f.fF σ = some τ := by
    cases hσ' : f.fF σ with
    | none => rw [lF_none hp f hc hv hσ'] at h; cases h
    | some τ => exact ⟨τ, rfl⟩
  rw [lF_some hp f hc hv hσ] at h
  exact ⟨τ, hσ, (Option.some.inj h).symm⟩

lemma isWalk_lE (hZ : ∀ v₀ : Z.V, Subsingleton (pi1 Z v₀)) (σ : Z.F) :
    IsWalk Kt.src Kt.tgt (lV hp f hc hv (Z.base σ)) ((Z.walk σ).map (mapStep (lE hp f hc hv))) :=
  isWalk_map_of (lV hp f hc hv) (lE hp f hc hv) (lE_src hp f hc hv) (lE_tgt hp f hc hv hZ) _ _
    (Z.isWalk σ)

lemma map_lE (l : List (Z.E × Bool)) :
    (l.map (mapStep (lE hp f hc hv))).map (mapStep p.fE) = l.map (mapStep f.fE) := by
  rw [List.map_map, mapStep_comp]
  congr 2
  funext e
  exact lE_proj hp f hc hv e

/-- **The lift** `f' : Z → Kt`. -/
noncomputable def liftMap (hZ : ∀ v₀ : Z.V, Subsingleton (pi1 Z v₀)) : CellMap Z Kt where
  fV := lV hp f hc hv
  fE := lE hp f hc hv
  fF := lF hp f hc hv
  src_fE := lE_src hp f hc hv
  tgt_fE := lE_tgt hp f hc hv hZ
  base_fF σ σ'' h := by
    obtain ⟨τ, hσ, rfl⟩ := lF_eq_some hp f hc hv h
    exact liftF_base hp _ _ _
  walk_fF σ σ'' h := by
    obtain ⟨τ, hσ, rfl⟩ := lF_eq_some hp f hc hv h
    refine walk_unique hp (lV hp f hc hv (Z.base σ)) _ _ ?_ (isWalk_lE hp f hc hv hZ σ) ?_
    · have := Kt.isWalk (liftF hp _ τ (lF_base_ok hp f hc hv hσ))
      rwa [liftF_base] at this
    · rw [map_lE, ← p.walk_fF _ τ (liftF_proj hp _ _ _), f.walk_fF σ τ hσ]
  collapse σ h := by
    have hσ : f.fF σ = none := by
      cases hσ : f.fF σ with
      | none => rfl
      | some τ => rw [lF_some hp f hc hv hσ] at h; cases h
    exact red_nil_of_lift hp (f.collapse σ hσ) _ _ (isWalk_lE hp f hc hv hZ σ)
      (map_lE hp f hc hv _)

lemma liftMap_isComp (hZ : ∀ v₀ : Z.V, Subsingleton (pi1 Z v₀)) :
    CellMap.IsComp f (liftMap hp f hc hv hZ) p where
  fV z := (lV_proj hp f hc hv z).symm
  fE e := (lE_proj hp f hc hv e).symm
  fF σ := by
    show f.fF σ = (lF hp f hc hv σ).bind p.fF
    cases hσ : f.fF σ with
    | none => rw [lF_none hp f hc hv hσ]; rfl
    | some τ => rw [lF_some hp f hc hv hσ, Option.bind_some, liftF_proj]

lemma liftMap_base (hZ : ∀ v₀ : Z.V, Subsingleton (pi1 Z v₀)) :
    (liftMap hp f hc hv hZ).fV z₀ = v := by
  have h := lV_eq hp f hc hv hZ (𝟙 (vtx Z z₀))
  rw [trV_id] at h
  exact h.symm

/-- Any lift agrees with transport along every path. -/
lemma trV_of_lift (f'' : CellMap Z Kt) (hc'' : CellMap.IsComp f f'' p) :
    ∀ {x y : Z.V} (q : vtx Z x ⟶ vtx Z y) (w : p.Fib (f.fV x)), w.1 = f''.fV x →
      (trV hp f q w).1 = f''.fV y := by
  intro x y q
  refine Quiver.FreeGroupoid.induction_on
    (motive := fun {x y} q => ∀ w : p.Fib (f.fV x), w.1 = f''.fV x → (trV hp f q w).1 = f''.fV y)
    ?_ ?_ ?_ q
  · intro x w hw
    rw [trV_id]; exact hw
  · intro x y z q a ih w hw
    obtain ⟨e, rfl, rfl⟩ := a
    have h1 := ih w hw
    rw [trV_comp]
    refine (trV_edge hp f e _).trans ?_
    rw [liftS_eq hp _ ((f''.src_fE e).trans h1.symm) (hc''.fE e).symm]
    exact f''.tgt_fE e
  · intro x y z q a ih w hw
    obtain ⟨e, rfl, rfl⟩ := a
    have h1 := ih w hw
    rw [trV_comp]
    refine (trV_edge_inv hp f e _).trans ?_
    rw [liftT_eq hp _ ((f''.tgt_fE e).trans h1.symm) (hc''.fE e).symm]
    exact f''.src_fE e

lemma lift_unique (f'' : CellMap Z Kt) (hc'' : CellMap.IsComp f f'' p) (h0 : f''.fV z₀ = v) :
    f''.fV = lV hp f hc hv ∧ f''.fE = lE hp f hc hv ∧ f''.fF = lF hp f hc hv := by
  have hV : f''.fV = lV hp f hc hv := funext fun z =>
    (trV_of_lift hp f f'' hc'' (hc z).some ⟨v, hv⟩ h0.symm).symm
  refine ⟨hV, funext fun e => ?_, funext fun σ => ?_⟩
  · refine (liftS_eq hp _ ?_ (hc''.fE e).symm).symm
    rw [f''.src_fE, hV]
  · have hF := hc''.fF σ
    cases hσ : f.fF σ with
    | none =>
      rw [lF_none hp f hc hv hσ]
      rw [hσ] at hF
      cases hs : f''.fF σ with
      | none => rfl
      | some s =>
        rw [hs, Option.bind_some] at hF
        exact absurd hF.symm (hp.noCollapse s)
    | some τ =>
      rw [lF_some hp f hc hv hσ]
      rw [hσ] at hF
      cases hs : f''.fF σ with
      | none => rw [hs] at hF; cases hF
      | some s =>
        rw [hs, Option.bind_some] at hF
        congr 1
        refine (liftF_eq hp _ ?_ hF.symm).symm
        rw [f''.base_fF σ s hs, hV]

end Lift

end Lifting

open Lifting in
/-- **S5 (lifting criterion).** A map from a simply connected complex lifts uniquely through a
covering once the lift of one vertex is prescribed. Collapsed cells lift because a freely trivial
walk lifts to a closed walk. -/
theorem liftingCriterion :
    ∀ (Γ Γ' Γ'' : Type) [Group Γ] [Group Γ'] [Group Γ''] (Z : CombComplex Γ)
      (K : CombComplex Γ') (K' : CombComplex Γ'') (p : CellMap K' K) (f : CellMap Z K),
      p.IsCovering → SimplyConnected Z → ∀ (z₀ : Z.V) (v : K'.V), p.fV v = f.fV z₀ →
        ∃ f' : CellMap Z K', CellMap.IsComp f f' p ∧ f'.fV z₀ = v ∧
          ∀ f'' : CellMap Z K', CellMap.IsComp f f'' p → f''.fV z₀ = v →
            f''.fV = f'.fV ∧ f''.fE = f'.fE ∧ f''.fF = f'.fF := by
  intro Γ Γ' Γ'' _ _ _ Z K Kt p f hp hZ z₀ v hv
  have hc : ∀ z, Nonempty (vtx Z z₀ ⟶ vtx Z z) := fun z => hZ.1.2 z₀ z
  refine ⟨liftMap hp f hc hv hZ.2, liftMap_isComp hp f hc hv hZ.2, liftMap_base hp f hc hv hZ.2,
    fun f'' hc'' h0 => lift_unique hp f hc hv f'' hc'' h0⟩

end CDCompact.Comb
