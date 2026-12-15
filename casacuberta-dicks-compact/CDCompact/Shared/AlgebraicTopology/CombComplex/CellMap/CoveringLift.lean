/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.CellMap.GMap
import CDCompact.Shared.CategoryTheory.FreeGroupoid

/-!
# Path lifting through a combinatorial covering

Let `p : K' → K` be a covering (`CellMap.IsCovering`). We lift morphisms of the free groupoid of
`K` to morphisms of the free groupoid of `K'`, functorially.

* `LiftObj p` is a category with one object per vertex of `K`. A morphism `v ⟶ w` assigns to every
  point `x` of the fibre over `v` a point `y` of the fibre over `w` and a morphism
  `vtx x ⟶ vtx y` of the free groupoid of `K'`.
* Unique lifts of cells: `liftS`, `liftT` (edges leaving / entering a vertex), `liftF` (2-cells), with
  `_src`/`_tgt`/`_base`, `_proj` and uniqueness `_eq` lemmas. (Also used by `Lifting.lean`.)
* An edge `e` of `K` gives an isomorphism `edgeIso hp e` of `LiftObj p`: lift `e` at every point of
  the fibre over its source. Its inverse lifts `e` backwards at the fibre over its target.
* `liftFun hp : FreeGroupoid K.V ⥤ Core (LiftObj p)` is the induced functor. Then
  `liftHom hp q x` is the lift of `q : vtx v ⟶ vtx w` starting at `x`: an end point over `w` and a
  morphism of `K'`.

Main results:
* `toGMap_Fm_liftHom`: the lift projects to `q` (up to `eqToHom`s).
* `liftHom_Fm`: lifting the projection of a morphism `ℓ` of `K'` at its source gives back `ℓ`.
* `toGMap_Fm_injective`: the projection is faithful (injective on each hom-set).
-/

open CategoryTheory CDCompact.Comb CDCompact.Comb.CombComplex

namespace CDCompact.Comb.CellMap

variable {G G' : Type} [Group G] [Group G'] {K' : CombComplex G'} {K : CombComplex G}

/-- The fibre of `p` over `v`. -/
abbrev Fib (p : CellMap K' K) (v : K.V) : Type := {x : K'.V // p.fV x = v}

/-- Objects of the fibre-transport category: the vertices of the base. -/
structure LiftObj (p : CellMap K' K) where
  /-- The underlying vertex of the base. -/
  v : K.V

/-- Fibre transports from `v` to `w`. -/
def LiftHom (p : CellMap K' K) (v w : K.V) : Type :=
  ∀ x : p.Fib v, Σ y : p.Fib w, (vtx K' x.1 ⟶ vtx K' y.1)

instance (p : CellMap K' K) : Category (LiftObj p) where
  Hom a b := LiftHom p a.v b.v
  id _ := fun x => ⟨x, 𝟙 _⟩
  comp f g := fun x => ⟨(g (f x).1).1, (f x).2 ≫ (g (f x).1).2⟩
  id_comp f := by funext x; exact Sigma.ext rfl (heq_of_eq (Category.id_comp _))
  comp_id f := by funext x; exact Sigma.ext rfl (heq_of_eq (Category.comp_id _))
  assoc f g h := by funext x; exact Sigma.ext rfl (heq_of_eq (Category.assoc _ _ _))

lemma liftObj_comp_apply {p : CellMap K' K} {a b c : LiftObj p} (f : a ⟶ b) (g : b ⟶ c)
    (x : p.Fib a.v) : (f ≫ g) x = ⟨(g (f x).1).1, (f x).2 ≫ (g (f x).1).2⟩ := rfl

lemma liftObj_id_apply {p : CellMap K' K} (a : LiftObj p) (x : p.Fib a.v) :
    (𝟙 a : a ⟶ a) x = ⟨x, 𝟙 _⟩ := rfl

/-- Equality of points of a lifted-morphism Σ-type, through an `eqToHom`. -/
lemma sigma_fib_ext {p : CellMap K' K} {w : K.V} {a : K'.V} {y y' : p.Fib w}
    (m : vtx K' a ⟶ vtx K' y.1) (m' : vtx K' a ⟶ vtx K' y'.1) (h : y.1 = y'.1)
    (hm : m ≫ eqToHom (congrArg (vtx K') h) = m') :
    (⟨y, m⟩ : Σ y : p.Fib w, (vtx K' a ⟶ vtx K' y.1)) = ⟨y', m'⟩ := by
  obtain ⟨y, hy⟩ := y
  obtain ⟨y', hy'⟩ := y'
  dsimp only at h m m' hm
  subst h; subst hm; simp

variable {p : CellMap K' K} (hp : p.IsCovering)

/-! ### Unique lifts of edges and 2-cells -/

/-- The lift of `e` leaving `w`. -/
noncomputable def liftS (w : K'.V) (e : K.E) (h : K.src e = p.fV w) : K'.E :=
  (hp.liftSrc w e h).exists.choose

lemma liftS_src (w : K'.V) (e : K.E) (h : K.src e = p.fV w) : K'.src (liftS hp w e h) = w :=
  (hp.liftSrc w e h).exists.choose_spec.1

lemma liftS_proj (w : K'.V) (e : K.E) (h : K.src e = p.fV w) : p.fE (liftS hp w e h) = e :=
  (hp.liftSrc w e h).exists.choose_spec.2

lemma liftS_spec (w : K'.V) (e : K.E) (h : K.src e = p.fV w) :
    K'.src (liftS hp w e h) = w ∧ p.fE (liftS hp w e h) = e :=
  (hp.liftSrc w e h).exists.choose_spec

lemma liftS_eq {w : K'.V} {e : K.E} (h : K.src e = p.fV w) {e' : K'.E} (hs : K'.src e' = w)
    (he : p.fE e' = e) : liftS hp w e h = e' :=
  (hp.liftSrc w e h).unique (liftS_spec hp w e h) ⟨hs, he⟩

/-- The lift of `e` entering `w`. -/
noncomputable def liftT (w : K'.V) (e : K.E) (h : K.tgt e = p.fV w) : K'.E :=
  (hp.liftTgt w e h).exists.choose

lemma liftT_tgt (w : K'.V) (e : K.E) (h : K.tgt e = p.fV w) : K'.tgt (liftT hp w e h) = w :=
  (hp.liftTgt w e h).exists.choose_spec.1

lemma liftT_proj (w : K'.V) (e : K.E) (h : K.tgt e = p.fV w) : p.fE (liftT hp w e h) = e :=
  (hp.liftTgt w e h).exists.choose_spec.2

lemma liftT_spec (w : K'.V) (e : K.E) (h : K.tgt e = p.fV w) :
    K'.tgt (liftT hp w e h) = w ∧ p.fE (liftT hp w e h) = e :=
  (hp.liftTgt w e h).exists.choose_spec

lemma liftT_eq {w : K'.V} {e : K.E} (h : K.tgt e = p.fV w) {e' : K'.E} (hs : K'.tgt e' = w)
    (he : p.fE e' = e) : liftT hp w e h = e' :=
  (hp.liftTgt w e h).unique (liftT_spec hp w e h) ⟨hs, he⟩

/-- The lift of the 2-cell `τ` based at `w`. -/
noncomputable def liftF (w : K'.V) (τ : K.F) (h : K.base τ = p.fV w) : K'.F :=
  (hp.liftFace w τ h).exists.choose

lemma liftF_base (w : K'.V) (τ : K.F) (h : K.base τ = p.fV w) : K'.base (liftF hp w τ h) = w :=
  (hp.liftFace w τ h).exists.choose_spec.1

lemma liftF_proj (w : K'.V) (τ : K.F) (h : K.base τ = p.fV w) :
    p.fF (liftF hp w τ h) = some τ :=
  (hp.liftFace w τ h).exists.choose_spec.2

lemma liftF_eq {w : K'.V} {τ : K.F} (h : K.base τ = p.fV w) {σ : K'.F} (hs : K'.base σ = w)
    (he : p.fF σ = some τ) : liftF hp w τ h = σ :=
  (hp.liftFace w τ h).unique ⟨liftF_base hp w τ h, liftF_proj hp w τ h⟩ ⟨hs, he⟩

lemma fV_tgt_of {e' : K'.E} {e : K.E} (h : p.fE e' = e) : p.fV (K'.tgt e') = K.tgt e := by
  rw [← p.tgt_fE, h]

lemma fV_src_of {e' : K'.E} {e : K.E} (h : p.fE e' = e) : p.fV (K'.src e') = K.src e := by
  rw [← p.src_fE, h]

/-- Lifting an edge forwards, at every point of the fibre over its source. -/
noncomputable def edgeL (e : K.E) : (⟨K.src e⟩ : LiftObj p) ⟶ ⟨K.tgt e⟩ := fun x =>
  ⟨⟨K'.tgt (liftS hp x.1 e x.2.symm), fV_tgt_of (liftS_spec hp x.1 e x.2.symm).2⟩,
    eqToHom (congrArg (vtx K') (liftS_spec hp x.1 e x.2.symm).1.symm) ≫ edgeHom K' _⟩

/-- Lifting an edge backwards, at every point of the fibre over its target. -/
noncomputable def edgeLInv (e : K.E) : (⟨K.tgt e⟩ : LiftObj p) ⟶ ⟨K.src e⟩ := fun y =>
  ⟨⟨K'.src (liftT hp y.1 e y.2.symm), fV_src_of (liftT_spec hp y.1 e y.2.symm).2⟩,
    eqToHom (congrArg (vtx K') (liftT_spec hp y.1 e y.2.symm).1.symm) ≫
      Groupoid.inv (edgeHom K' _)⟩

/-- `edgeL` computed with any lift `e'`. -/
lemma edgeL_apply_of {e : K.E} (x : p.Fib (K.src e)) (e' : K'.E) (h1 : K'.src e' = x.1)
    (h2 : p.fE e' = e) :
    edgeL hp e x = ⟨⟨K'.tgt e', fV_tgt_of h2⟩, eqToHom (congrArg (vtx K') h1.symm) ≫
      edgeHom K' e'⟩ := by
  have := (liftS_eq hp x.2.symm h1 h2).symm
  subst this
  rfl

/-- `edgeLInv` computed with any lift `e'`. -/
lemma edgeLInv_apply_of {e : K.E} (y : p.Fib (K.tgt e)) (e' : K'.E) (h1 : K'.tgt e' = y.1)
    (h2 : p.fE e' = e) :
    edgeLInv hp e y = ⟨⟨K'.src e', fV_src_of h2⟩, eqToHom (congrArg (vtx K') h1.symm) ≫
      Groupoid.inv (edgeHom K' e')⟩ := by
  have := (liftT_eq hp y.2.symm h1 h2).symm
  subst this
  rfl

omit hp in
private lemma cancel_fwd {x : K'.V} (e' : K'.E) (h1 : K'.src e' = x) (h3 : K'.tgt e' = K'.tgt e') :
    ((eqToHom (congrArg (vtx K') h1.symm) ≫ edgeHom K' e') ≫
      (eqToHom (congrArg (vtx K') h3) ≫ Groupoid.inv (edgeHom K' e'))) ≫
        eqToHom (congrArg (vtx K') h1) = 𝟙 _ := by
  subst h1; simp [Groupoid.inv_eq_inv]

omit hp in
private lemma cancel_bwd {y : K'.V} (e' : K'.E) (h1 : K'.tgt e' = y) (h3 : K'.src e' = K'.src e') :
    ((eqToHom (congrArg (vtx K') h1.symm) ≫ Groupoid.inv (edgeHom K' e')) ≫
      (eqToHom (congrArg (vtx K') h3) ≫ edgeHom K' e')) ≫
        eqToHom (congrArg (vtx K') h1) = 𝟙 _ := by
  subst h1; simp [Groupoid.inv_eq_inv]

lemma edgeL_edgeLInv (e : K.E) : edgeL hp e ≫ edgeLInv hp e = 𝟙 _ := by
  funext x
  rw [liftObj_comp_apply, liftObj_id_apply]
  obtain ⟨h1, h2⟩ := liftS_spec hp x.1 e x.2.symm
  rw [edgeL_apply_of hp x _ h1 h2, edgeLInv_apply_of hp _ (liftS hp x.1 e x.2.symm) rfl h2]
  exact sigma_fib_ext _ _ h1 (cancel_fwd _ h1 rfl)

lemma edgeLInv_edgeL (e : K.E) : edgeLInv hp e ≫ edgeL hp e = 𝟙 _ := by
  funext y
  rw [liftObj_comp_apply, liftObj_id_apply]
  obtain ⟨h1, h2⟩ := liftT_spec hp y.1 e y.2.symm
  rw [edgeLInv_apply_of hp y _ h1 h2, edgeL_apply_of hp _ (liftT hp y.1 e y.2.symm) rfl h2]
  exact sigma_fib_ext _ _ h1 (cancel_bwd _ h1 rfl)

/-- The lift of an edge, as an isomorphism of `LiftObj p`. -/
noncomputable def edgeIso (e : K.E) : (⟨K.src e⟩ : LiftObj p) ≅ ⟨K.tgt e⟩ where
  hom := edgeL hp e
  inv := edgeLInv hp e
  hom_inv_id := edgeL_edgeLInv hp e
  inv_hom_id := edgeLInv_edgeL hp e

/-! ### The lifting functor -/

/-- Edge lifts as a prefunctor into the core of `LiftObj p`. -/
noncomputable def liftPre : K.V ⥤q Core (LiftObj p) where
  obj v := ⟨⟨v⟩⟩
  map {a b} f := ⟨eqToIso (congrArg (fun v => (⟨v⟩ : LiftObj p)) f.2.1.symm) ≪≫ edgeIso hp f.1 ≪≫
    eqToIso (congrArg (fun v => (⟨v⟩ : LiftObj p)) f.2.2)⟩

/-- **The path-lifting functor.** -/
noncomputable def liftFun : Quiver.FreeGroupoid K.V ⥤ Core (LiftObj p) :=
  Quiver.FreeGroupoid.lift (liftPre hp)

/-- **The lift of `q` starting at `x`**: an end point over `w`, and a morphism of `K'`. -/
noncomputable def liftHom {v w : K.V} (q : vtx K v ⟶ vtx K w) (x : p.Fib v) :
    Σ y : p.Fib w, (vtx K' x.1 ⟶ vtx K' y.1) :=
  ((liftFun hp).map q).iso.hom x

lemma liftHom_id {v : K.V} (x : p.Fib v) : liftHom hp (𝟙 (vtx K v)) x = ⟨x, 𝟙 _⟩ := by
  unfold liftHom
  rw [CategoryTheory.Functor.map_id]
  rfl

lemma liftHom_comp {u v w : K.V} (q : vtx K u ⟶ vtx K v) (r : vtx K v ⟶ vtx K w)
    (x : p.Fib u) : liftHom hp (q ≫ r) x =
      ⟨(liftHom hp r (liftHom hp q x).1).1,
        (liftHom hp q x).2 ≫ (liftHom hp r (liftHom hp q x).1).2⟩ := by
  unfold liftHom
  rw [CategoryTheory.Functor.map_comp]
  rfl

lemma liftHom_comp_of {u v w : K.V} {q : vtx K u ⟶ vtx K v} {r : vtx K v ⟶ vtx K w}
    {x : p.Fib u} {y : p.Fib v} {z : p.Fib w} {m : vtx K' x.1 ⟶ vtx K' y.1}
    {n : vtx K' y.1 ⟶ vtx K' z.1} (hq : liftHom hp q x = ⟨y, m⟩) (hr : liftHom hp r y = ⟨z, n⟩) :
    liftHom hp (q ≫ r) x = ⟨z, m ≫ n⟩ := by
  rw [liftHom_comp, hq]
  dsimp only
  rw [hr]

lemma liftHom_eqToHom {v w : K.V} (h : v = w) (x : p.Fib v) :
    liftHom hp (eqToHom (congrArg (vtx K) h)) x = ⟨⟨x.1, x.2.trans h⟩, 𝟙 _⟩ := by
  subst h
  exact liftHom_id hp x

lemma liftHom_edge (e : K.E) (x : p.Fib (K.src e)) :
    liftHom hp (edgeHom K e) x = edgeL hp e x := by
  have h : (liftFun hp).map ((Quiver.FreeGroupoid.of K.V).map
      (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)) = (liftPre hp).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e) :=
    Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec (liftPre hp)) _
  unfold liftHom
  rw [h]
  simp only [liftPre, Iso.trans_hom, eqToIso.hom, eqToHom_refl, Category.id_comp,
    Category.comp_id]
  rfl

lemma liftHom_inv_edge (e : K.E) (y : p.Fib (K.tgt e)) :
    liftHom hp (Groupoid.inv (edgeHom K e)) y = edgeLInv hp e y := by
  have h : (liftFun hp).map ((Quiver.FreeGroupoid.of K.V).map
      (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)) = (liftPre hp).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e) :=
    Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec (liftPre hp)) _
  unfold liftHom
  rw [map_ginv, h]
  change (((liftPre hp).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)).iso.inv) y = _
  simp only [liftPre, Iso.trans_inv, eqToIso.inv, eqToHom_refl, Category.id_comp,
    Category.comp_id]
  rfl

/-! ### Lifts project to the original morphism -/

lemma toGMap_Fm_edgeHom_of {e' : K'.E} {e : K.E} (he : p.fE e' = e) {a b : K'.V}
    (ha : a = K'.src e') (hb : K'.tgt e' = b) :
    p.toGMap.Fm (eqToHom (congrArg (vtx K') ha) ≫ edgeHom K' e' ≫ eqToHom (congrArg (vtx K') hb))
      = eqToHom (congrArg (vtx K) ((congrArg p.fV ha).trans (fV_src_of he))) ≫ edgeHom K e ≫
        eqToHom (congrArg (vtx K) ((fV_tgt_of he).symm.trans (congrArg p.fV hb))) := by
  subst he ha hb
  rw [GMap.Fm_comp, GMap.Fm_comp, GMap.Fm_edge, toGMap_fE]
  simp only [eqToHom_refl]
  erw [GMap.Fm_id, GMap.Fm_id]
  simp
  exact Category.comp_id _

omit [Group G] [Group G'] in
private lemma comp_chain {D : Type*} [Category D] {A A' B M C C' : D} (h0 h0' : A' = A)
    (q : A ⟶ B) (h1 : B = M) (h2 : M = B) (E : B ⟶ C) (h3 h3' : C = C') :
    (eqToHom h0 ≫ q ≫ eqToHom h1) ≫ eqToHom h2 ≫ E ≫ eqToHom h3 =
      eqToHom h0' ≫ (q ≫ E) ≫ eqToHom h3' := by
  subst h1; simp

omit [Group G] [Group G'] in
private lemma comp_chain_inv {D : Type*} [Groupoid D] {A A' B M N C P : D} (h0 h0' : A' = A)
    (q : A ⟶ B) (h1 : B = M) (h2 : M = P) (h3 : N = C) (E : C ⟶ B) (h4 : B = P) (h5 : C = N) :
    (eqToHom h0 ≫ q ≫ eqToHom h1) ≫ eqToHom h2 ≫ Groupoid.inv (eqToHom h3 ≫ E ≫ eqToHom h4) =
      eqToHom h0' ≫ (q ≫ Groupoid.inv E) ≫ eqToHom h5 := by
  subst h1 h4 h3; simp [Groupoid.inv_eq_inv]

/-- **A lift projects to the morphism it lifts.** -/
theorem toGMap_Fm_liftHom {v w : K.V} (q : vtx K v ⟶ vtx K w) :
    ∀ (x : p.Fib v) (y : p.Fib w) (m : vtx K' x.1 ⟶ vtx K' y.1), liftHom hp q x = ⟨y, m⟩ →
      p.toGMap.Fm m = eqToHom (congrArg (vtx K) x.2) ≫ q ≫ eqToHom (congrArg (vtx K) y.2.symm) := by
  induction q using Quiver.FreeGroupoid.induction_on with
  | nil a =>
    intro x y m h
    rw [liftHom_id] at h
    obtain ⟨rfl, hm⟩ := Sigma.mk.inj_iff.mp h
    obtain rfl := eq_of_heq hm
    erw [GMap.Fm_id]
    simp
    rfl
  | pos q f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    intro x y m h
    obtain ⟨⟨y1, m1⟩, h1⟩ : ∃ s, liftHom hp q x = s := ⟨_, rfl⟩
    obtain ⟨hs, hf⟩ := liftS_spec hp y1.1 e y1.2.symm
    have h2 := liftHom_comp_of hp h1 ((liftHom_edge hp e y1).trans (edgeL_apply_of hp y1 _ hs hf))
    rw [h2] at h
    obtain ⟨rfl, hm⟩ := Sigma.mk.inj_iff.mp h
    obtain rfl := eq_of_heq hm
    rw [GMap.Fm_comp, ih x y1 m1 h1]
    have := toGMap_Fm_edgeHom_of hf hs.symm (rfl : K'.tgt (liftS hp y1.1 e y1.2.symm) = _)
    simp only [eqToHom_refl, Category.comp_id] at this
    rw [this]
    exact comp_chain (D := Quiver.FreeGroupoid K.V) _ _ _ _ _ _ _ _
  | neg q f ih =>
    obtain ⟨e, rfl, rfl⟩ := f
    intro x y m h
    obtain ⟨⟨y1, m1⟩, h1⟩ : ∃ s, liftHom hp q x = s := ⟨_, rfl⟩
    obtain ⟨hs, hf⟩ := liftT_spec hp y1.1 e y1.2.symm
    have h2 := liftHom_comp_of hp h1
      ((liftHom_inv_edge hp e y1).trans (edgeLInv_apply_of hp y1 _ hs hf))
    rw [h2] at h
    obtain ⟨rfl, hm⟩ := Sigma.mk.inj_iff.mp h
    obtain rfl := eq_of_heq hm
    rw [GMap.Fm_comp, ih x y1 m1 h1, GMap.Fm_comp, GMap.Fm_inv, GMap.Fm_eqToHom _ hs.symm]
    erw [GMap.Fm_edge]
    rw [toGMap_fE_of _ hf]
    exact comp_chain_inv (D := Quiver.FreeGroupoid K.V) _ _ _ _ _ _ _ _ _

/-- Lifting the inverse of a lifted morphism. -/
lemma liftHom_inv_of {v w : K.V} {q : vtx K v ⟶ vtx K w} {x : p.Fib v} {y : p.Fib w}
    {m : vtx K' x.1 ⟶ vtx K' y.1} (h : liftHom hp q x = ⟨y, m⟩) :
    liftHom hp (Groupoid.inv q) y = ⟨x, Groupoid.inv m⟩ := by
  have hc := liftHom_comp hp q (Groupoid.inv q) x
  rw [Groupoid.comp_inv, liftHom_id, h] at hc
  dsimp only at hc
  obtain ⟨⟨z, n⟩, hz⟩ : ∃ s, liftHom hp (Groupoid.inv q) y = s := ⟨_, rfl⟩
  rw [hz] at hc
  dsimp only at hc
  obtain ⟨rfl, hn⟩ := Sigma.mk.inj_iff.mp hc
  have hn' := eq_of_heq hn
  rw [hz]
  congr 1
  rw [← Category.id_comp n, ← Groupoid.inv_comp m, Category.assoc, ← hn', Category.comp_id]

lemma liftHom_fE (e' : K'.E) :
    liftHom hp (p.toGMap.fE e') ⟨K'.src e', rfl⟩ = ⟨⟨K'.tgt e', rfl⟩, edgeHom K' e'⟩ := by
  rw [toGMap_fE]
  refine (liftHom_comp_of hp (liftHom_eqToHom hp (p.src_fE e').symm ⟨K'.src e', rfl⟩)
    (liftHom_comp_of hp
    ((liftHom_edge hp _ _).trans (edgeL_apply_of hp _ e' rfl rfl)) (liftHom_eqToHom hp (p.tgt_fE e') _))).trans ?_
  exact sigma_fib_ext _ _ rfl (by simp)

/-- **Lifting a projected morphism gives it back.** -/
theorem liftHom_Fm {a b : K'.V} (ℓ : vtx K' a ⟶ vtx K' b) :
    liftHom hp (p.toGMap.Fm ℓ) ⟨a, rfl⟩ = ⟨⟨b, rfl⟩, ℓ⟩ := by
  induction ℓ using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    erw [GMap.Fm_id]
    exact liftHom_id hp _
  | pos q f ih =>
    obtain ⟨e', rfl, rfl⟩ := f
    erw [GMap.Fm_comp, GMap.Fm_edge]
    exact liftHom_comp_of hp ih (liftHom_fE hp e')
  | neg q f ih =>
    obtain ⟨e', rfl, rfl⟩ := f
    erw [GMap.Fm_comp, GMap.Fm_inv, GMap.Fm_edge]
    exact liftHom_comp_of hp ih (liftHom_inv_of hp (liftHom_fE hp e'))

include hp in
/-- **The projection of a covering is faithful.** -/
theorem toGMap_Fm_injective {a b : K'.V} {ℓ ℓ' : vtx K' a ⟶ vtx K' b}
    (h : p.toGMap.Fm ℓ = p.toGMap.Fm ℓ') : ℓ = ℓ' := by
  have h1 := liftHom_Fm hp ℓ
  rw [h, liftHom_Fm hp ℓ'] at h1
  exact (eq_of_heq (Sigma.mk.inj_iff.mp h1).2).symm

/-- A morphism of `K'` is the lift of its projection, from its source. -/
theorem liftHom_eq_of_Fm {v w : K.V} (q : vtx K v ⟶ vtx K w) {a b : K'.V}
    (ha : p.fV a = v) (hb : p.fV b = w) (ℓ : vtx K' a ⟶ vtx K' b)
    (hℓ : p.toGMap.Fm ℓ = eqToHom (congrArg (vtx K) ha) ≫ q ≫ eqToHom (congrArg (vtx K) hb.symm)) :
    liftHom hp q ⟨a, ha⟩ = ⟨⟨b, hb⟩, ℓ⟩ := by
  subst ha hb
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id] at hℓ
  rw [← hℓ]
  exact liftHom_Fm hp ℓ

end CDCompact.Comb.CellMap
