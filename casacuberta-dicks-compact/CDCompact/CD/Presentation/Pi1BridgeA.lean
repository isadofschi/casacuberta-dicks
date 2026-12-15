/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Presentation.ToGGraph
import CDCompact.Cited.Brown.TwoCells
import CDCompact.Shared.AlgebraicTopology.CombComplex.ActWalk
import CDCompact.CD.Moduli.Defs

/-!
# The `π₁` bridge, part A: free groupoids of `K` and of `K.GV`

The graph of `K : CombComplex G` carries two quivers: `K.quiver` on `K.V` (arrows the subtypes
`{e // src e = x ∧ tgt e = y}`) and `GV.instQuiver` on `K.GV` (the same arrows, `ULift`ed). The
free groupoids are isomorphic: `toGV`, `ofGV`, mutually inverse on morphisms
(`ofGV_toGV_map`, `toGV_ofGV_map`).

* (P1) `graphPi1Equiv K v : graphPi1 K v ≃* IsGGraph.pi1 (V := K.GV) v`, natural for the
  `G`-action (`toGV_map_actGMap`: the comb action `actGMap g` becomes Brown's `pathSMul g`).
* Abelian edge sums `xs K X m` of a morphism of the free groupoid of `K.GV`, for any
  `X : K.E → A` (`A` additive commutative): a functor to `SingleObj (Multiplicative A)`.
  Computed on walks of `K` (`xs_toGV_walkHom`, `xs_toGV_loop`) and on Brown's edge words
  (`xs_word_hom`, for `X` equivariant w.r.t. an action `act : G → A →+ A`).

## Source

Auxiliary to this formalization: identification of two models of the fundamental groupoid, needed
for `Presentation/Pi1Bridge.lean`.
-/

open CategoryTheory Quiver IsGGraph

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

/-! ### The two free groupoids -/

/-- Edges of `K` into the free groupoid of `K.GV`. -/
noncomputable def toGVPre : K.V ⥤q Quiver.FreeGroupoid K.GV where
  obj x := vertex (V := K.GV) x
  map {x y} f := (Quiver.FreeGroupoid.of K.GV).map
    (show @Quiver.Hom K.GV _ x y from ULift.up f)

/-- **The free groupoid of `K` maps to that of `K.GV`.** -/
noncomputable def toGV : Quiver.FreeGroupoid K.V ⥤ Quiver.FreeGroupoid K.GV :=
  Quiver.FreeGroupoid.lift (toGVPre K)

/-- Edges of `K.GV` into the free groupoid of `K`. -/
noncomputable def ofGVPre : K.GV ⥤q Quiver.FreeGroupoid K.V where
  obj x := vtx K x
  map {x y} f := (Quiver.FreeGroupoid.of K.V).map (show @Quiver.Hom K.V K.quiver x y from f.down)

/-- The free groupoid of `K.GV` maps to that of `K`. -/
noncomputable def ofGV : Quiver.FreeGroupoid K.GV ⥤ Quiver.FreeGroupoid K.V :=
  Quiver.FreeGroupoid.lift (ofGVPre K)

variable {K}

lemma toGV_of {x y : K.V} (f : x ⟶ y) :
    (toGV K).map ((Quiver.FreeGroupoid.of K.V).map f) =
      (Quiver.FreeGroupoid.of K.GV).map (show @Quiver.Hom K.GV _ x y from ULift.up f) :=
  Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec (toGVPre K)) f

lemma ofGV_of {x y : K.GV} (f : x ⟶ y) :
    (ofGV K).map ((Quiver.FreeGroupoid.of K.GV).map f) =
      (Quiver.FreeGroupoid.of K.V).map (show @Quiver.Hom K.V K.quiver x y from f.down) :=
  Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec (ofGVPre K)) f

lemma toGV_edgeHom (e : K.E) :
    (toGV K).map (edgeHom K e) = (Quiver.FreeGroupoid.of K.GV).map
      (show @Quiver.Hom K.GV _ (K.src e) (K.tgt e) from ULift.up ⟨e, rfl, rfl⟩) :=
  toGV_of _

lemma ofGV_toGV_of {x y : K.V} (f : x ⟶ y) :
    (ofGV K).map ((toGV K).map ((Quiver.FreeGroupoid.of K.V).map f)) =
      (Quiver.FreeGroupoid.of K.V).map f := by
  exact (congrArg (fun q => (ofGV K).map q) (toGV_of f)).trans (ofGV_of _)

lemma toGV_ofGV_of {x y : K.GV} (f : x ⟶ y) :
    (toGV K).map ((ofGV K).map ((Quiver.FreeGroupoid.of K.GV).map f)) =
      (Quiver.FreeGroupoid.of K.GV).map f := by
  exact (congrArg (fun q => (toGV K).map q) (ofGV_of f)).trans (toGV_of _)

lemma ofGV_toGV_map {x y : K.V} (m : vtx K x ⟶ vtx K y) :
    (ofGV K).map ((toGV K).map m) = m := by
  induction m using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    rw [CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id]; rfl
  | pos p f ih =>
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, ih]
    congr 1
  | neg p f ih =>
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, ih]
    congr 1

lemma toGV_ofGV_map {x y : K.GV} (m : vertex (V := K.GV) x ⟶ vertex y) :
    (toGV K).map ((ofGV K).map m) = m := by
  induction m using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    rw [CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id]; rfl
  | pos p f ih =>
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, ih]
    congr 1
  | neg p f ih =>
    rw [CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, ih]
    congr 1

variable (K) in
/-- **(P1) The vertex groups of the two free groupoids agree.** -/
noncomputable def graphPi1Equiv (v : K.V) : graphPi1 K v ≃* IsGGraph.pi1 (V := K.GV) v where
  toFun m := ((toGV K).map (m : vtx K v ⟶ vtx K v) : vertex (V := K.GV) v ⟶ vertex v)
  invFun m := ((ofGV K).map (m : vertex (V := K.GV) v ⟶ vertex v) : vtx K v ⟶ vtx K v)
  left_inv m := ofGV_toGV_map (m : vtx K v ⟶ vtx K v)
  right_inv m := toGV_ofGV_map (m : vertex (V := K.GV) v ⟶ vertex v)
  map_mul' a b := (toGV K).map_comp (b : vtx K v ⟶ vtx K v) (a : vtx K v ⟶ vtx K v)

lemma graphPi1Equiv_apply (v : K.V) (m : graphPi1 K v) :
    graphPi1Equiv K v m = ((toGV K).map (m : vtx K v ⟶ vtx K v) : IsGGraph.pi1 (V := K.GV) v) := rfl

lemma graphPi1Equiv_symm_apply (v : K.V) (m : IsGGraph.pi1 (V := K.GV) v) :
    (graphPi1Equiv K v).symm m = ((ofGV K).map (m : vertex (V := K.GV) v ⟶ vertex v) :
      graphPi1 K v) := rfl

/-- Naturality of `graphPi1Equiv` for conjugation by a path. -/
lemma graphPi1Equiv_conj {v w : K.V} (p : vtx K v ⟶ vtx K w) (m : graphPi1 K v) :
    graphPi1Equiv K w ((Groupoid.inv p ≫ (m : vtx K v ⟶ vtx K v) ≫ p : vtx K w ⟶ vtx K w)) =
      ((Groupoid.inv ((toGV K).map p) ≫ graphPi1Equiv K v m ≫ (toGV K).map p :
        vertex (V := K.GV) w ⟶ vertex w) : IsGGraph.pi1 (V := K.GV) w) := by
  change (toGV K).map (Groupoid.inv p ≫ (m : vtx K v ⟶ vtx K v) ≫ p) =
    Groupoid.inv ((toGV K).map p) ≫ (toGV K).map (m : vtx K v ⟶ vtx K v) ≫ (toGV K).map p
  exact ((toGV K).map_comp _ _).trans (congrArg₂ (· ≫ ·) (map_ginv (toGV K) p)
    ((toGV K).map_comp _ _))

/-! ### Naturality for the `G`-action -/

/-- An arrow of `K.GV` with underlying edge `e`, as the canonical arrow of `e`. -/
lemma gv_of_eq {x y : K.GV} (f : x ⟶ y) {e : K.E} (he : f.down.1 = e) (hx : x = K.src e)
    (hy : K.tgt e = y) :
    (Quiver.FreeGroupoid.of K.GV).map f = eqToHom (congrArg (vertex (V := K.GV)) hx) ≫
      (Quiver.FreeGroupoid.of K.GV).map
        (show @Quiver.Hom K.GV _ (K.src e) (K.tgt e) from ULift.up ⟨e, rfl, rfl⟩) ≫
      eqToHom (congrArg (vertex (V := K.GV)) hy) := by
  rcases f with ⟨e', h1, h2⟩
  change e' = e at he
  subst he
  subst h1 h2
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id]

lemma homOfEq_down {x y x' y' : K.GV} (f : x ⟶ y) (hx : x = x') (hy : y = y') :
    (Quiver.homOfEq f hx hy).down.1 = f.down.1 := by
  subst hx hy; rfl

lemma homSMul_down (a : G) {x y : K.GV} (f : x ⟶ y) :
    (homSMul a f).down.1 = a • f.down.1 :=
  homOfEq_down (a • Edges.mk f).hom _ _

lemma freeAct_of (g : G) {x y : K.GV} (f : x ⟶ y) :
    (freeAct (V := K.GV) g).map ((Quiver.FreeGroupoid.of K.GV).map f) =
      (Quiver.FreeGroupoid.of K.GV).map (homSMul g f) :=
  (pathSMul_eq (V := K.GV) g _).symm.trans (pathSMul_edgeToHom (V := K.GV) g f)

lemma toGV_actGMap_edge (g : G) (e : K.E) :
    (toGV K).map ((K.actGMap g).Fm (edgeHom K e)) =
      (freeAct (V := K.GV) g).map ((toGV K).map (edgeHom K e)) := by
  rw [GMap.Fm_edge, toGV_edgeHom]
  refine Eq.trans ?_ (freeAct_of g _).symm
  change (toGV K).map (eqToHom (congrArg (vtx K) (K.smul_src g e).symm) ≫ edgeHom K (g • e) ≫
    eqToHom (congrArg (vtx K) (K.smul_tgt g e))) = _
  simp only [CategoryTheory.Functor.map_comp, eqToHom_map, toGV_edgeHom]
  refine Eq.trans ?_ (gv_of_eq (homSMul g _) (homSMul_down g _) (K.smul_src g e).symm
    (K.smul_tgt g e)).symm
  rfl

/-- The comb action is Brown's action on the free groupoid. -/
lemma toGV_map_actGMap' (g : G) {x y : K.V} (m : vtx K x ⟶ vtx K y) :
    (toGV K).map ((K.actGMap g).Fm m) = (freeAct (V := K.GV) g).map ((toGV K).map m) := by
  induction m using Quiver.FreeGroupoid.induction_on with
  | nil x =>
    rw [GMap.Fm_id, CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id, CategoryTheory.Functor.map_id]
    rfl
  | pos p f ih =>
    rw [GMap.Fm_comp, CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, ih]
    congr 1
    obtain ⟨e, rfl, rfl⟩ := f
    exact toGV_actGMap_edge g e
  | neg p f ih =>
    rw [GMap.Fm_comp, CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, CategoryTheory.Functor.map_comp, ih]
    congr 1
    obtain ⟨e, rfl, rfl⟩ := f
    rw [GMap.Fm_inv, map_ginv, map_ginv, map_ginv]
    exact congrArg Groupoid.inv (toGV_actGMap_edge g e)

/-- **The comb action is Brown's action on edge paths.** -/
lemma toGV_map_actGMap (g : G) {x y : K.V} (m : vtx K x ⟶ vtx K y) :
    (toGV K).map ((K.actGMap g).Fm m) = pathSMul (V := K.GV) g ((toGV K).map m) := by
  exact (toGV_map_actGMap' g m).trans (pathSMul_eq g _).symm

/-! ### Abelian edge sums -/

section Sums

variable (K) {A : Type} [AddCommGroup A] (X : K.E → A)

/-- Edges of `K.GV` labelled by `X`. -/
noncomputable def xsPre : K.GV ⥤q CategoryTheory.SingleObj (Multiplicative A) where
  obj _ := CategoryTheory.SingleObj.star _
  map f := Multiplicative.ofAdd (X f.down.1)

/-- The edge-sum functor. -/
noncomputable def xsF : Quiver.FreeGroupoid K.GV ⥤ CategoryTheory.SingleObj (Multiplicative A) :=
  Quiver.FreeGroupoid.lift (xsPre K X)

/-- **The signed edge sum** `Σ ε X(f)` of a morphism of the free groupoid of `K.GV`. -/
noncomputable def xs {a b : Quiver.FreeGroupoid K.GV} (m : a ⟶ b) : A :=
  Multiplicative.toAdd (show Multiplicative A from (xsF K X).map m)

variable {K X}

lemma xs_comp {a b d : Quiver.FreeGroupoid K.GV} (m : a ⟶ b) (n : b ⟶ d) :
    xs K X (m ≫ n) = xs K X m + xs K X n := by
  unfold xs
  rw [CategoryTheory.Functor.map_comp]
  change Multiplicative.toAdd ((show Multiplicative A from (xsF K X).map n) *
    (show Multiplicative A from (xsF K X).map m)) = _
  rw [toAdd_mul, add_comm]

lemma xs_id (a : Quiver.FreeGroupoid K.GV) : xs K X (𝟙 a) = 0 := by
  unfold xs
  rw [CategoryTheory.Functor.map_id]
  rfl

lemma xs_inv {a b : Quiver.FreeGroupoid K.GV} (m : a ⟶ b) :
    xs K X (Groupoid.inv m) = -xs K X m := by
  have h := xs_comp (X := X) m (Groupoid.inv m)
  rw [Groupoid.comp_inv, xs_id] at h
  exact (neg_eq_of_add_eq_zero_right h.symm).symm

lemma xs_eqToHom {a b : Quiver.FreeGroupoid K.GV} (h : a = b) : xs K X (eqToHom h) = 0 := by
  subst h; exact xs_id _

lemma xs_of {x y : K.GV} (f : x ⟶ y) :
    xs K X ((Quiver.FreeGroupoid.of K.GV).map f) = X f.down.1 :=
  congrArg Multiplicative.toAdd (Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec (xsPre K X)) f)

/-- The sign of a signed edge of a walk. -/
def wsign (p : K.E × Bool) : ℤ := if p.2 then 1 else -1

lemma xs_toGV_comp {x y z : Quiver.FreeGroupoid K.V} (m : x ⟶ y) (n : y ⟶ z) :
    xs K X ((toGV K).map (m ≫ n)) = xs K X ((toGV K).map m) + xs K X ((toGV K).map n) := by
  rw [CategoryTheory.Functor.map_comp, xs_comp]

lemma xs_toGV_eqToHom {x y : Quiver.FreeGroupoid K.V} (h : x = y) :
    xs K X ((toGV K).map (eqToHom h)) = 0 := by
  rw [eqToHom_map, xs_eqToHom]

lemma xs_toGV_edgeHom (e : K.E) : xs K X ((toGV K).map (edgeHom K e)) = X e := by
  rw [toGV_edgeHom]
  exact xs_of _

lemma xs_toGV_stepHom (p : K.E × Bool) :
    xs K X ((toGV K).map (stepHom K p)) = wsign p • X p.1 := by
  rcases p with ⟨e, b⟩
  cases b
  · change xs K X ((toGV K).map (Groupoid.inv (edgeHom K e))) = _
    rw [map_ginv, xs_inv, xs_toGV_edgeHom]
    simp [wsign]
  · change xs K X ((toGV K).map (edgeHom K e)) = _
    rw [xs_toGV_edgeHom]
    simp [wsign]

lemma xs_toGV_walkHom : ∀ (x : K.V) (l : List (K.E × Bool)) (h : IsWalk K.src K.tgt x l),
    xs K X ((toGV K).map (walkHom K x l h)) = (l.map fun p => wsign p • X p.1).sum
  | x, [], h => by
    have e : xs K X ((toGV K).map (walkHom K x [] h)) =
        xs K X ((toGV K).map (𝟙 (vtx K x))) := rfl
    rw [e, CategoryTheory.Functor.map_id, xs_id]
    rfl
  | x, p :: l, h => by
    have e : xs K X ((toGV K).map (walkHom K x (p :: l) h)) =
        xs K X ((toGV K).map (eqToHom (congrArg (vtx K) h.1.symm) ≫ stepHom K p ≫
          walkHom K _ l h.2)) := rfl
    rw [e, xs_toGV_comp, xs_toGV_comp, xs_toGV_eqToHom, xs_toGV_stepHom,
      xs_toGV_walkHom _ l h.2, List.map_cons, List.sum_cons, zero_add]

lemma xs_toGV_loop (σ : K.F) :
    xs K X ((toGV K).map (loop K σ)) = ((K.walk σ).map fun p => wsign p • X p.1).sum := by
  have e : xs K X ((toGV K).map (loop K σ)) =
      xs K X ((toGV K).map (walkHom K (K.base σ) (K.walk σ) (K.isWalk σ) ≫
        eqToHom (congrArg (vtx K) (K.closed σ)))) := rfl
  rw [e, xs_toGV_comp, xs_toGV_eqToHom, add_zero, xs_toGV_walkHom]

/-- Tethering does not change edge sums. -/
lemma xs_conj {a b : Quiver.FreeGroupoid K.GV} (t : a ⟶ b) (ℓ : b ⟶ b) :
    xs K X (t ≫ ℓ ≫ Groupoid.inv t) = xs K X ℓ := by
  rw [xs_comp, xs_comp, xs_inv]; abel

/-! #### Brown's side -/

variable (act : G → A →+ A) (hX : ∀ (g : G) (e : K.E), X (g • e) = act g (X e))
include hX

lemma xs_pathSMul (a : G) {x y : K.GV} (p : vertex (V := K.GV) x ⟶ vertex y) :
    xs K X (pathSMul a p) = act a (xs K X p) := by
  induction p using Quiver.FreeGroupoid.induction_on with
  | nil x => rw [pathSMul_id, xs_id, xs_id, map_zero]
  | pos p f ih =>
    rw [pathSMul_comp, xs_comp, xs_comp, ih, map_add, pathSMul_edgeToHom, xs_of, xs_of,
      homSMul_down, hX]
  | neg p f ih =>
    rw [pathSMul_comp, xs_comp, xs_comp, ih, map_add, pathSMul_inv, xs_inv, xs_inv, map_neg,
      pathSMul_edgeToHom, xs_of, xs_of, homSMul_down, hX]

variable (c : Choices.{0, 0, 1, 0, 0} G K.GV)

lemma xs_edgeHom (e : c.E) : xs K X (c.edgeHom e) = X (GV.edgeVal K (c.erep e)) := by
  rw [Choices.edgeHom, xs_comp, xs_comp, xs_eqToHom, xs_eqToHom, zero_add, add_zero]
  exact xs_of _

lemma xs_stepHom (st : Choices.Step c) :
    xs K X st.hom = st.zsign • act st.elt (X (GV.edgeVal K (c.erep st.edge))) := by
  cases st with
  | fwd a e =>
    change xs K X (c.edgeStepHom a e) = (1 : ℤ) • act a (X (GV.edgeVal K (c.erep e)))
    rw [Choices.edgeStepHom, xs_comp, xs_eqToHom, add_zero, xs_pathSMul act hX, xs_edgeHom act hX c,
      one_smul]
  | bwd a e =>
    change xs K X (Groupoid.inv (c.edgeStepHom a e)) = (-1 : ℤ) • act a (X (GV.edgeVal K (c.erep e)))
    rw [xs_inv, Choices.edgeStepHom, xs_comp, xs_eqToHom, add_zero, xs_pathSMul act hX,
      xs_edgeHom act hX c, neg_one_smul]

/-- **Edge sums of Brown's edge words.** -/
theorem xs_word_hom : ∀ {x : K.GV} (wd : Choices.Word c x),
    xs K X wd.hom =
      (wd.steps.map fun st => st.zsign • act st.elt (X (GV.edgeVal K (c.erep st.edge)))).sum
  | _, .nil => by
    rw [Choices.Word.hom, xs_id]; rfl
  | _, .cons wd st h => by
    rw [Choices.Word.hom, xs_comp, xs_comp, xs_eqToHom, zero_add, xs_stepHom act hX,
      xs_word_hom wd]
    simp [Choices.Word.steps]

end Sums

end CDCompact.Comb.CombComplex
