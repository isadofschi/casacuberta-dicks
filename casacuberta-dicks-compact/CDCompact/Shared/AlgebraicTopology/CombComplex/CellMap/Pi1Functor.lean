/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.GMap

/-!
# `π₁`-functoriality of cell maps

Builds on `CellMap/GMap.lean` (`CellMap.toGMap`, the free-groupoid functor of a cell map).

* `wh_red`, `wh_eq_eqToHom_of_red_nil`: the morphism of a walk depends only on its free reduction;
  a freely trivial closed walk gives an identity.
* `CellMap.respectsRels`: **every** cell map (collapsed cells allowed) respects the relations, so it
  induces `CellMap.pi1Hom f v₀ : π₁(K, v₀) →* π₁(K', f v₀)`.
* `gFm_Fm_of_retract`: if `p ∘ t = id` on the graph (free-groupoid maps), then `p_* ∘ t_*` is the
  identity of the free groupoid, up to the `eqToHom`s coming from `p (t x) = x`.
* `subsingleton_pi1_of_gretract` (graph maps), `CellMap.subsingleton_pi1_of_retract`: a graph-level section `t` of a cell map `p` whose target
  side `π₁(K')` is trivial forces `π₁(K)` trivial. (No condition on `t` and 2-cells.)
* `CellMap.connected_of_surjective`: images of connected complexes under vertex-surjective cell
  maps are connected.
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb

/-! ### Free reduction of walks -/

section Cancel

variable {V E : Type} {src tgt : E → V}

lemma isWalk_cancel (e : E) (b : Bool) (L₂ : List (E × Bool)) :
    ∀ (L₁ : List (E × Bool)) (x : V), IsWalk src tgt x (L₁ ++ (e, b) :: (e, !b) :: L₂) →
      IsWalk src tgt x (L₁ ++ L₂) ∧
        walkEnd src tgt x (L₁ ++ (e, b) :: (e, !b) :: L₂) = walkEnd src tgt x (L₁ ++ L₂)
  | [], x, h => by
    obtain ⟨h1, _, h3⟩ := h
    have hx : stEnd src tgt (e, !b) = x := by rw [← h1]; cases b <;> rfl
    exact ⟨hx ▸ h3, by show walkEnd src tgt (stEnd src tgt (e, !b)) L₂ = _; rw [hx]; rfl⟩
  | p :: L₁, x, h => by
    obtain ⟨h1, h2⟩ := h
    obtain ⟨ih1, ih2⟩ := isWalk_cancel e b L₂ L₁ _ h2
    exact ⟨⟨h1, ih1⟩, ih2⟩

end Cancel

section Red

variable {G : Type} [Group G] {K : CombComplex G}

lemma wh_cancel (e : K.E) (b : Bool) (L₂ : List (K.E × Bool)) :
    ∀ (L₁ : List (K.E × Bool)) (x : K.V)
      (h : IsWalk K.src K.tgt x (L₁ ++ (e, b) :: (e, !b) :: L₂)) (z : K.V)
      (hz : walkEnd K.src K.tgt x (L₁ ++ (e, b) :: (e, !b) :: L₂) = z),
      K.wh x _ h z hz = K.wh x (L₁ ++ L₂) (isWalk_cancel e b L₂ L₁ x h).1 z
        ((isWalk_cancel e b L₂ L₁ x h).2.symm.trans hz)
  | [], x, h, z, hz => by
    have h' := h
    obtain ⟨h1, _, _⟩ := h
    subst h1
    cases b
    · have e1 := wh_cons (K := K) (e, false) ((e, true) :: L₂) h' z hz
      have e2 := wh_cons (K := K) (e, true) L₂ h'.2 z hz
      refine (e1.trans (congrArg (fun m => stepHom K (e, false) ≫ m) e2)).trans ?_
      show Groupoid.inv (edgeHom K e) ≫ edgeHom K e ≫ _ = _
      exact (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) (Groupoid.inv_comp _)).trans
        (Category.id_comp _))
    · have e1 := wh_cons (K := K) (e, true) ((e, false) :: L₂) h' z hz
      have e2 := wh_cons (K := K) (e, false) L₂ h'.2 z hz
      refine (e1.trans (congrArg (fun m => stepHom K (e, true) ≫ m) e2)).trans ?_
      show edgeHom K e ≫ Groupoid.inv (edgeHom K e) ≫ _ = _
      exact (Category.assoc _ _ _).symm.trans ((congrArg (· ≫ _) (Groupoid.comp_inv _)).trans
        (Category.id_comp _))
  | p :: L₁, x, h, z, hz => by
    have h' := h
    obtain ⟨h1, h2⟩ := h
    subst h1
    refine (wh_cons (K := K) p (L₁ ++ (e, b) :: (e, !b) :: L₂) h' z hz).trans ?_
    refine Eq.trans ?_ (wh_cons (K := K) p (L₁ ++ L₂) (isWalk_cancel e b L₂ (p :: L₁) _ h').1 z
      ((isWalk_cancel e b L₂ (p :: L₁) _ h').2.symm.trans hz)).symm
    rw [wh_cancel e b L₂ L₁ _ h'.2 z hz]

/-- The morphism of a walk only depends on its free reduction. -/
lemma wh_red {L L' : List (K.E × Bool)} (hr : FreeGroup.Red L L') :
    ∀ (x : K.V) (h : IsWalk K.src K.tgt x L) (z : K.V) (hz : walkEnd K.src K.tgt x L = z),
      ∃ (h' : IsWalk K.src K.tgt x L') (hz' : walkEnd K.src K.tgt x L' = z),
        K.wh x L h z hz = K.wh x L' h' z hz' := by
  unfold FreeGroup.Red at hr
  induction hr with
  | refl => exact fun x h z hz => ⟨h, hz, rfl⟩
  | tail _ hs ih =>
    intro x h z hz
    obtain ⟨h', hz', e⟩ := ih x h z hz
    cases hs with
    | @not L₁ L₂ a b =>
      exact ⟨(isWalk_cancel a b L₂ L₁ x h').1,
        (isWalk_cancel a b L₂ L₁ x h').2.symm.trans hz', e.trans (wh_cancel a b L₂ L₁ x h' z hz')⟩

/-- A freely trivial walk has trivial morphism. -/
lemma wh_eq_eqToHom_of_red_nil {L : List (K.E × Bool)} (hr : FreeGroup.Red L [])
    (x : K.V) (h : IsWalk K.src K.tgt x L) (z : K.V) (hz : walkEnd K.src K.tgt x L = z) :
    ∃ hxz : x = z, K.wh x L h z hz = eqToHom (congrArg (vtx K) hxz) := by
  obtain ⟨h', hz', e⟩ := wh_red hr x h z hz
  exact ⟨hz', e.trans (wh_nil' x z h' hz')⟩

end Red

namespace CellMap

variable {G G' : Type} [Group G] [Group G'] {K : CombComplex G} {K' : CombComplex G'}

/-- **Every cell map respects the relations of `π₁`.** Non-collapsed cells go to tethered
attaching loops; collapsed cells to freely trivial loops. -/
theorem respectsRels (f : CellMap K K') (v₀ : K.V) : f.toGMap.RespectsRels v₀ := by
  intro σ
  cases hσ : f.fF σ with
  | some τ =>
    rw [toGMap_Fm_loop f hσ]
    have := killed_conj (K' := K') (v₀' := f.fV v₀)
      (eqToHom (congrArg (vtx K') (f.base_fF σ τ hσ).symm)) (killed_loop τ)
    refine killed_of_eq this ?_
    rw [ginv_eqToHom]
  | none =>
    have e1 : loop K σ = K.wh _ _ (K.isWalk σ) _ (K.closed σ) := rfl
    rw [e1, toGMap_Fm_wh]
    obtain ⟨hxz, e⟩ := wh_eq_eqToHom_of_red_nil (f.collapse σ hσ) _
      (f.isWalk_map _ _ (K.isWalk σ)) _ (by rw [f.walkEnd_map, K.closed])
    rw [e, eqToHom_refl]
    exact killed_id _

/-- **The homomorphism of fundamental groups induced by a cell map.** -/
noncomputable def pi1Hom (f : CellMap K K') (v₀ : K.V) : pi1 K v₀ →* pi1 K' (f.fV v₀) :=
  f.toGMap.pi1Hom (f.respectsRels v₀)

lemma pi1Hom_mk (f : CellMap K K') (v₀ : K.V) (ℓ : graphPi1 K v₀) :
    f.pi1Hom v₀ (QuotientGroup.mk ℓ) = QuotientGroup.mk (f.toGMap.endMap v₀ ℓ) := rfl

end CellMap

/-! ### Retractions -/

section Helpers

variable {C : Type*} [Groupoid C]

private lemma conj_helper2 {P Q R S T U W X : C} (h1 : P = Q) (h2 : Q = R) (h3 : R = S)
    (f : S ⟶ T) (h4 : T = U) (h5 : U = W) (h6 : W = X) (h7 : P = S) (h8 : T = X) :
    eqToHom h1 ≫ (eqToHom h2 ≫ (eqToHom h3 ≫ f ≫ eqToHom h4) ≫ eqToHom h5) ≫ eqToHom h6 =
      eqToHom h7 ≫ f ≫ eqToHom h8 := by
  subst h1 h2 h3 h4 h5 h6; simp

private lemma pos_helper {P P' S S' R R' : C} (h1 : P' = P) (ℓ : P ⟶ S) (h2 : S = S')
    (h3 : S' = S) (g : S ⟶ R) (h4 : R = R') (h5 : P' = P) (h6 : R = R') :
    (eqToHom h1 ≫ ℓ ≫ eqToHom h2) ≫ eqToHom h3 ≫ g ≫ eqToHom h4 =
      eqToHom h5 ≫ (ℓ ≫ g) ≫ eqToHom h6 := by
  subst h1 h2 h4; simp

private lemma neg_helper {P P' S S' R R' : C} (h1 : P' = P) (ℓ : P ⟶ S) (h2 : S = S')
    (h3 : R' = R) (g : R ⟶ S) (h4 : S = S') (h5 : P' = P) (h6 : R = R') :
    (eqToHom h1 ≫ ℓ ≫ eqToHom h2) ≫ Groupoid.inv (eqToHom h3 ≫ g ≫ eqToHom h4) =
      eqToHom h5 ≫ (ℓ ≫ Groupoid.inv g) ≫ eqToHom h6 := by
  subst h1 h2 h3; simp [Groupoid.inv_eq_inv]

private lemma unconj_helper {P Q : C} (h : P = Q) (ℓ : Q ⟶ Q) :
    eqToHom h.symm ≫ (eqToHom h ≫ ℓ ≫ eqToHom h.symm) ≫ eqToHom h = ℓ := by
  subst h; simp

end Helpers

private lemma edgeHom_congr {Γ : Type} [Group Γ] (L : CombComplex Γ) {e₁ e₂ : L.E}
    (h : e₁ = e₂) : edgeHom L e₁ = eqToHom (congrArg (fun e => vtx L (L.src e)) h) ≫
      edgeHom L e₂ ≫ eqToHom (congrArg (fun e => vtx L (L.tgt e)) h.symm) := by
  subst h; simp

lemma Fm_conj {Γ Γ' : Type} [Group Γ] [Group Γ'] {A : CombComplex Γ} {B : CombComplex Γ'}
    (φ : GMap A B) {a b c d : A.V} (ha : a = b) (m : vtx A b ⟶ vtx A c) (hd : c = d) :
    φ.Fm (eqToHom (congrArg (vtx A) ha) ≫ m ≫ eqToHom (congrArg (vtx A) hd)) =
      eqToHom (congrArg (fun v => vtx B (φ.fV v)) ha) ≫ φ.Fm m ≫
        eqToHom (congrArg (fun v => vtx B (φ.fV v)) hd) := by
  subst ha hd; simp

section GRetract

variable {Γ Γ' : Type} [Group Γ] [Group Γ'] {A : CombComplex Γ} {B : CombComplex Γ'}

/-- If `p ∘ t` is the identity on the graph of `A`, `p_* ∘ t_*` is the identity of the free
groupoid (up to the `eqToHom`s from `p (t x) = x`). -/
theorem gFm_Fm_of_retract (t : GMap A B) (p : GMap B A) (hV : ∀ x, p.fV (t.fV x) = x)
    (hE : ∀ e : A.E, p.Fm (t.fE e) = eqToHom (congrArg (vtx A) (hV (A.src e))) ≫ edgeHom A e ≫
      eqToHom (congrArg (vtx A) (hV (A.tgt e))).symm) {x y : A.V} (ℓ : vtx A x ⟶ vtx A y) :
    p.Fm (t.Fm ℓ) = eqToHom (congrArg (vtx A) (hV x)) ≫ ℓ ≫
      eqToHom (congrArg (vtx A) (hV y)).symm := by
  induction ℓ using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    rw [GMap.Fm_id, GMap.Fm_id]; simp
  | pos ℓ f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_comp, GMap.Fm_comp, ih, GMap.Fm_edge, hE]
    exact pos_helper _ _ _ _ _ _ _ _
  | neg ℓ f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_comp, GMap.Fm_comp, ih, GMap.Fm_inv, GMap.Fm_inv, GMap.Fm_edge, hE]
    exact neg_helper _ _ _ _ _ _ _ _

/-- **Retract lemma for graph maps.** If `p ∘ t = id` on the graph of `A`, `p` respects the
relations and `π₁(B, t v₀)` is trivial, then `π₁(A, v₀)` is trivial. (`t` need not respect the
relations.) -/
theorem subsingleton_pi1_of_gretract (t : GMap A B) (p : GMap B A) (hV : ∀ x, p.fV (t.fV x) = x)
    (hE : ∀ e : A.E, p.Fm (t.fE e) = eqToHom (congrArg (vtx A) (hV (A.src e))) ≫ edgeHom A e ≫
      eqToHom (congrArg (vtx A) (hV (A.tgt e))).symm) (v₀ : A.V)
    (hp : p.RespectsRels (t.fV v₀)) (hB : Subsingleton (pi1 B (t.fV v₀))) :
    Subsingleton (pi1 A v₀) := by
  refine subsingleton_of_forall_eq 1 fun x => ?_
  obtain ⟨ℓ, rfl⟩ := QuotientGroup.mk_surjective x
  refine (QuotientGroup.eq_one_iff ℓ).mpr ?_
  have h1 : toGraphPi1 B (t.fV v₀) (t.Fm (ℓ : vtx A v₀ ⟶ vtx A v₀)) ∈ rels B (t.fV v₀) := by
    have h0 := @Subsingleton.elim _ hB
      (QuotientGroup.mk (s := rels B (t.fV v₀)) (toGraphPi1 B (t.fV v₀) (t.Fm ℓ))) 1
    exact (QuotientGroup.eq_one_iff (N := rels B (t.fV v₀)) _).mp h0
  have h2 : toGraphPi1 A (p.fV (t.fV v₀)) (p.Fm (t.Fm (ℓ : vtx A v₀ ⟶ vtx A v₀))) ∈
      rels A (p.fV (t.fV v₀)) := p.map_rels_le hp h1
  have h3 := mem_rels_transport A (hV v₀) _ h2
  have e : eqToHom (congrArg (vtx A) (hV v₀).symm) ≫ p.Fm (t.Fm (ℓ : vtx A v₀ ⟶ vtx A v₀)) ≫
      eqToHom (congrArg (vtx A) (hV v₀)) = ℓ := by
    have hr := gFm_Fm_of_retract t p hV hE (ℓ : vtx A v₀ ⟶ vtx A v₀)
    exact (congrArg (fun m => eqToHom (congrArg (vtx A) (hV v₀).symm) ≫ m ≫
      eqToHom (congrArg (vtx A) (hV v₀))) hr).trans (unconj_helper (congrArg (vtx A) (hV v₀)) _)
  exact Eq.mp (congrArg (· ∈ rels A v₀) (congrArg (toGraphPi1 A v₀) e)) h3

end GRetract

namespace CellMap

variable {G G' : Type} [Group G] [Group G'] {K : CombComplex G} {K' : CombComplex G'}

lemma toGMap_Fm_edge (f : CellMap K K') (e : K.E) :
    f.toGMap.Fm ((Quiver.FreeGroupoid.of K.V).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)) =
      eqToHom (congrArg (vtx K') (f.src_fE e).symm) ≫ edgeHom K' (f.fE e) ≫
        eqToHom (congrArg (vtx K') (f.tgt_fE e)) :=
  GMap.Fm_edge _ e

/-- The graph-level retract condition of `gFm_Fm_of_retract`, for cell maps with `p ∘ t = id` on
vertices and edges. -/
lemma retract_edge (t : CellMap K K') (p : CellMap K' K)
    (hV : ∀ x, p.fV (t.fV x) = x) (hE : ∀ e, p.fE (t.fE e) = e) (e : K.E) :
    p.toGMap.Fm (t.toGMap.fE e) = eqToHom (congrArg (vtx K) (hV (K.src e))) ≫ edgeHom K e ≫
      eqToHom (congrArg (vtx K) (hV (K.tgt e))).symm := by
  refine (Fm_conj p.toGMap (t.src_fE e).symm _ (t.tgt_fE e)).trans ?_
  rw [toGMap_Fm_edge p (t.fE e), edgeHom_congr K (hE e)]
  exact conj_helper2 _ _ _ _ _ _ _ _ _

/-- **Retract lemma.** If `t : K → K'` and `p : K' → K` satisfy `p ∘ t = id` on vertices and
edges and `π₁(K', t v₀)` is trivial, then `π₁(K, v₀)` is trivial. (`t` may collapse cells;
only its action on the 1-skeleton matters.) -/
theorem subsingleton_pi1_of_retract (t : CellMap K K') (p : CellMap K' K)
    (hV : ∀ x, p.fV (t.fV x) = x) (hE : ∀ e, p.fE (t.fE e) = e) (v₀ : K.V)
    (hK' : Subsingleton (pi1 K' (t.fV v₀))) : Subsingleton (pi1 K v₀) :=
  subsingleton_pi1_of_gretract t.toGMap p.toGMap hV (retract_edge t p hV hE) v₀
    (p.respectsRels _) hK'

/-- The image of a connected complex under a vertex-surjective cell map is connected. -/
theorem connected_of_surjective (f : CellMap K K') (hs : Function.Surjective f.fV)
    (hK : Connected K) : Connected K' := by
  obtain ⟨⟨v⟩, hc⟩ := hK
  refine ⟨⟨f.fV v⟩, fun a b => ?_⟩
  obtain ⟨a, rfl⟩ := hs a
  obtain ⟨b, rfl⟩ := hs b
  obtain ⟨q⟩ := hc a b
  exact ⟨f.toGMap.Fm q⟩

end CellMap

end CDCompact.Comb
