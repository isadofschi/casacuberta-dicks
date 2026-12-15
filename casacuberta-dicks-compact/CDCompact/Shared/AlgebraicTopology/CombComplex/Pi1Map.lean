/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic
import CDCompact.Shared.CategoryTheory.FreeGroupoid

/-!
# Maps of combinatorial 2-complexes on `π₁`

A `GMap K K'` sends vertices of `K` to vertices of `K'` and each edge of `K` to a morphism of the
free groupoid of `K'` between the images of its endpoints, e.g. the morphism of an edge walk or an
identity for a collapsed edge. By freeness it extends to a functor `φ.F` of free groupoids
(`Quiver.FreeGroupoid.lift`).

* `Killed v₀' ℓ`: a loop `ℓ` of `K'` dies in `π₁(K', v₀')`, i.e. all its tethered conjugates lie
  in the normal closure of the attaching loops. Attaching loops are killed (`killed_loop`), and
  killed loops are closed under composition and conjugation.
* `φ.pi1Hom`: if the image of every attaching loop of `K` is killed, `φ` induces
  `π₁(K, v₀) →* π₁(K', φ v₀)`.
* `φ.pi1Hom_surjective_of_connectors`: surjectivity criterion. Choose connectors `c y : v₀' ⟶ y`
  with `c v₀' = 𝟙`. If every edge of `K'`, tethered by the connectors, lies in
  `range ⊔ normal closure`, then `pi1Hom` is onto. The proof is by induction on edge paths
  (`Quiver.FreeGroupoid.induction_on`), as in `Brown/Surjective`.
-/

open CategoryTheory IsGGraph

namespace CDCompact.Comb.CombComplex

variable {G G' : Type} [Group G] [Group G']

/-! ### Groupoid algebra helpers -/

section Helpers

variable {C : Type*} [Groupoid C]

/-- A loop as an element of the vertex group. -/
abbrev toEnd {x : C} (f : x ⟶ x) : EndHom x := f

lemma ginv_comp {x y z : C} (f : x ⟶ y) (g : y ⟶ z) :
    Groupoid.inv (f ≫ g) = Groupoid.inv g ≫ Groupoid.inv f := by
  simp [Groupoid.inv_eq_inv]

lemma ginv_eqToHom {x y : C} (h : x = y) : Groupoid.inv (eqToHom h) = eqToHom h.symm := by
  subst h; simp [Groupoid.inv_eq_inv]

lemma conj_cancel {x : C} (ℓ c : x ⟶ x) :
    ℓ = Groupoid.inv c ≫ (c ≫ ℓ ≫ Groupoid.inv c) ≫ c := by
  simp [Groupoid.inv_eq_inv]

lemma eq_comp_ginv_of {x y z : C} {E : x ⟶ y} {Γ : y ⟶ z} {L : x ⟶ z} (h : L = E ≫ Γ) :
    E = L ≫ Groupoid.inv Γ := by
  rw [h]; simp [Groupoid.inv_eq_inv]

lemma split_conj {a s t : C} (cs : a ⟶ s) (lp : s ⟶ s) (g : s ⟶ t) (ct : a ⟶ t) :
    cs ≫ (lp ≫ g) ≫ Groupoid.inv ct =
      (cs ≫ lp ≫ Groupoid.inv cs) ≫ (cs ≫ g ≫ Groupoid.inv ct) := by
  simp [Groupoid.inv_eq_inv]

lemma map_ginv {D : Type*} [Groupoid D] (F : C ⥤ D) {x y : C} (f : x ⟶ y) :
    F.map (Groupoid.inv f) = Groupoid.inv (F.map f) := by
  simp [Groupoid.inv_eq_inv]

end Helpers

/-! ### Killed loops -/

section Killed

variable (K' : CombComplex G') (v₀' : K'.V)

/-- The tethered conjugate `p ≫ ℓ ≫ p⁻¹`, as an element of the vertex group. -/
abbrev tether {x : Quiver.FreeGroupoid K'.V} (p : vtx K' v₀' ⟶ x) (ℓ : x ⟶ x) : graphPi1 K' v₀' :=
  (p ≫ ℓ ≫ Groupoid.inv p : vtx K' v₀' ⟶ vtx K' v₀')

/-- The relations of `π₁(K', v₀')`. -/
abbrev rels : Subgroup (graphPi1 K' v₀') := Subgroup.normalClosure (relSet K' v₀')

/-- `ℓ` dies in `π₁(K', v₀')`. -/
def Killed {x : Quiver.FreeGroupoid K'.V} (ℓ : x ⟶ x) : Prop :=
  ∀ p : vtx K' v₀' ⟶ x, tether K' v₀' p ℓ ∈ rels K' v₀'

variable {K' v₀'}

lemma tether_comp {x : Quiver.FreeGroupoid K'.V} (p : vtx K' v₀' ⟶ x) (ℓ₁ ℓ₂ : x ⟶ x) :
    tether K' v₀' p (ℓ₁ ≫ ℓ₂) = tether K' v₀' p ℓ₂ * tether K' v₀' p ℓ₁ := by
  change _ = (_ ≫ _ : vtx K' v₀' ⟶ vtx K' v₀')
  simp only [tether, Groupoid.inv_eq_inv, Category.assoc, IsIso.inv_hom_id_assoc]

lemma killed_loop (σ : K'.F) : Killed K' v₀' (loop K' σ) := fun p =>
  Subgroup.subset_normalClosure ⟨σ, p, rfl⟩

lemma killed_id (x : Quiver.FreeGroupoid K'.V) : Killed K' v₀' (𝟙 x) := fun p => by
  have : tether K' v₀' p (𝟙 x) = 1 := by
    change (_ : vtx K' v₀' ⟶ vtx K' v₀') = 𝟙 _
    simp only [tether, Category.id_comp, Groupoid.inv_eq_inv, IsIso.hom_inv_id]
  rw [this]; exact one_mem _

lemma killed_comp {x : Quiver.FreeGroupoid K'.V} {ℓ₁ ℓ₂ : x ⟶ x} (h₁ : Killed K' v₀' ℓ₁)
    (h₂ : Killed K' v₀' ℓ₂) : Killed K' v₀' (ℓ₁ ≫ ℓ₂) := fun p => by
  rw [tether_comp]; exact mul_mem (h₂ p) (h₁ p)

lemma killed_conj {x y : Quiver.FreeGroupoid K'.V} (q : x ⟶ y) {ℓ : y ⟶ y}
    (h : Killed K' v₀' ℓ) : Killed K' v₀' (q ≫ ℓ ≫ Groupoid.inv q) := fun p => by
  have := h (p ≫ q)
  simp only [tether, Groupoid.inv_eq_inv, IsIso.inv_comp, Category.assoc] at this ⊢
  exact this

lemma killed_inv {x : Quiver.FreeGroupoid K'.V} {ℓ : x ⟶ x} (h : Killed K' v₀' ℓ) :
    Killed K' v₀' (Groupoid.inv ℓ) := fun p => by
  have : tether K' v₀' p (Groupoid.inv ℓ) = (tether K' v₀' p ℓ)⁻¹ := by
    change _ = Groupoid.inv (_ : vtx K' v₀' ⟶ vtx K' v₀')
    simp only [tether, Groupoid.inv_eq_inv, IsIso.inv_comp, IsIso.inv_inv, Category.assoc]
  rw [this]; exact inv_mem (h p)

lemma killed_of_eq {x : Quiver.FreeGroupoid K'.V} {ℓ ℓ' : x ⟶ x} (h : Killed K' v₀' ℓ)
    (e : ℓ = ℓ') : Killed K' v₀' ℓ' := e ▸ h

/-- The loop `c y ≫ q ≫ (c z)⁻¹` at `v₀'`, for connectors `c`. -/
abbrev tl (c : ∀ y : K'.V, vtx K' v₀' ⟶ vtx K' y) {y z : K'.V} (q : vtx K' y ⟶ vtx K' z) :
    graphPi1 K' v₀' :=
  (c y ≫ q ≫ Groupoid.inv (c z) : vtx K' v₀' ⟶ vtx K' v₀')

lemma tl_id (c : ∀ y : K'.V, vtx K' v₀' ⟶ vtx K' y) (y : K'.V) : tl c (𝟙 (vtx K' y)) = 1 := by
  show (c y ≫ 𝟙 _ ≫ Groupoid.inv (c y) : vtx K' v₀' ⟶ vtx K' v₀') = 𝟙 (vtx K' v₀')
  simp [Groupoid.inv_eq_inv]

lemma tl_comp (c : ∀ y : K'.V, vtx K' v₀' ⟶ vtx K' y) {x y z : K'.V} (p : vtx K' x ⟶ vtx K' y)
    (q : vtx K' y ⟶ vtx K' z) : tl c (p ≫ q) = tl c q * tl c p := by
  show (c x ≫ (p ≫ q) ≫ Groupoid.inv (c z) : vtx K' v₀' ⟶ vtx K' v₀') =
    (c x ≫ p ≫ Groupoid.inv (c y)) ≫ (c y ≫ q ≫ Groupoid.inv (c z))
  simp [Groupoid.inv_eq_inv]

lemma tl_inv (c : ∀ y : K'.V, vtx K' v₀' ⟶ vtx K' y) {y z : K'.V} (q : vtx K' y ⟶ vtx K' z) :
    tl c (Groupoid.inv q) = (tl c q)⁻¹ := by
  show (c z ≫ Groupoid.inv q ≫ Groupoid.inv (c y) : vtx K' v₀' ⟶ vtx K' v₀') =
    Groupoid.inv (c y ≫ q ≫ Groupoid.inv (c z))
  simp [Groupoid.inv_eq_inv]

end Killed

/-! ### Maps -/

variable (K : CombComplex G) (K' : CombComplex G')

/-- A map of combinatorial 2-complexes at the level of free groupoids. -/
structure GMap where
  /-- The vertex map. -/
  fV : K.V → K'.V
  /-- The image of an edge: a morphism between the images of its endpoints. -/
  fE : ∀ e : K.E, vtx K' (fV (K.src e)) ⟶ vtx K' (fV (K.tgt e))

namespace GMap

variable {K K'} (φ : GMap K K')

/-- The edge images as a prefunctor. -/
noncomputable def pre : K.V ⥤q Quiver.FreeGroupoid K'.V where
  obj x := vtx K' (φ.fV x)
  map {x y} f := eqToHom (congrArg (fun v => vtx K' (φ.fV v)) f.2.1.symm) ≫ φ.fE f.1 ≫
    eqToHom (congrArg (fun v => vtx K' (φ.fV v)) f.2.2)

/-- The induced functor of free groupoids. -/
noncomputable def F : Quiver.FreeGroupoid K.V ⥤ Quiver.FreeGroupoid K'.V :=
  Quiver.FreeGroupoid.lift φ.pre

lemma F_obj (x : K.V) : φ.F.obj (vtx K x) = vtx K' (φ.fV x) := rfl

lemma F_edge (e : K.E) :
    φ.F.map ((Quiver.FreeGroupoid.of K.V).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)) = φ.fE e := by
  have h : φ.F.map ((Quiver.FreeGroupoid.of K.V).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)) =
      φ.pre.map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e) :=
    Prefunctor.congr_hom (Quiver.FreeGroupoid.lift_spec φ.pre) (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)
  rw [h]
  simp [pre]
  rfl

lemma F_step_true (e : K.E) : φ.F.map (stepHom K (e, true)) = φ.fE e := φ.F_edge e

lemma F_step_false (e : K.E) :
    φ.F.map (stepHom K (e, false)) = Groupoid.inv (φ.fE e) := by
  change φ.F.map (Groupoid.inv ((Quiver.FreeGroupoid.of K.V).map
    (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e))) = _
  have hinv : ∀ {a b : Quiver.FreeGroupoid K.V} (x : a ⟶ b),
      φ.F.map (Groupoid.inv x) = Groupoid.inv (φ.F.map x) := by
    intro a b x; simp [Groupoid.inv_eq_inv]
  rw [hinv, F_edge]
  rfl

/-- `φ.F.map` with endpoints written as vertices of `K'`. All `simp` normal forms use it. -/
noncomputable def Fm {x y : K.V} (f : vtx K x ⟶ vtx K y) : vtx K' (φ.fV x) ⟶ vtx K' (φ.fV y) :=
  φ.F.map f

lemma Fm_comp {x y z : K.V} (f : vtx K x ⟶ vtx K y) (g : vtx K y ⟶ vtx K z) :
    φ.Fm (f ≫ g) = φ.Fm f ≫ φ.Fm g := φ.F.map_comp f g

lemma Fm_id (x : K.V) : φ.Fm (𝟙 (vtx K x)) = 𝟙 _ := φ.F.map_id _

lemma Fm_inv {x y : K.V} (f : vtx K x ⟶ vtx K y) :
    φ.Fm (Groupoid.inv f) = Groupoid.inv (φ.Fm f) := map_ginv φ.F f

lemma Fm_eqToHom {x y : K.V} (h : x = y) :
    φ.Fm (eqToHom (congrArg (vtx K) h)) = eqToHom (congrArg (fun v => vtx K' (φ.fV v)) h) := by
  subst h; simp only [eqToHom_refl]; exact φ.Fm_id x

lemma Fm_edge (e : K.E) :
    φ.Fm ((Quiver.FreeGroupoid.of K.V).map (⟨e, rfl, rfl⟩ : K.src e ⟶ K.tgt e)) = φ.fE e :=
  φ.F_edge e

lemma Fm_step_true (e : K.E) : φ.Fm (stepHom K (e, true)) = φ.fE e := φ.F_step_true e

lemma Fm_step_false (e : K.E) : φ.Fm (stepHom K (e, false)) = Groupoid.inv (φ.fE e) :=
  φ.F_step_false e

/-- The map on vertex groups. -/
noncomputable def endMap (v₀ : K.V) : graphPi1 K v₀ →* graphPi1 K' (φ.fV v₀) :=
  EndHom.map φ.F (vtx K v₀)

lemma endMap_apply (v₀ : K.V) (ℓ : graphPi1 K v₀) :
    φ.endMap v₀ ℓ = (φ.F.map (ℓ : vtx K v₀ ⟶ vtx K v₀) : graphPi1 K' (φ.fV v₀)) := rfl

/-- The attaching loops of `K` die in `K'`. -/
def RespectsRels (v₀ : K.V) : Prop := ∀ σ : K.F, Killed K' (φ.fV v₀) (φ.Fm (loop K σ))

lemma map_rels_le {v₀ : K.V} (h : φ.RespectsRels v₀) :
    rels K v₀ ≤ (rels K' (φ.fV v₀)).comap (φ.endMap v₀) := by
  refine Subgroup.normalClosure_le_normal ?_
  rintro r ⟨σ, p, rfl⟩
  have e : φ.F.map (p ≫ loop K σ ≫ Groupoid.inv p) =
      φ.F.map p ≫ φ.F.map (loop K σ) ≫ Groupoid.inv (φ.F.map p) := by
    simp [Groupoid.inv_eq_inv]
  have := h σ (φ.F.map p)
  unfold tether at this
  refine Subgroup.mem_comap.mpr ?_
  change (φ.F.map (p ≫ loop K σ ≫ Groupoid.inv p) : graphPi1 K' (φ.fV v₀)) ∈ _
  exact (Iff.of_eq (congrArg (fun x : graphPi1 K' (φ.fV v₀) => x ∈ rels K' (φ.fV v₀)) e)).mpr
    this

/-- **The induced homomorphism of fundamental groups.** -/
noncomputable def pi1Hom {v₀ : K.V} (h : φ.RespectsRels v₀) : pi1 K v₀ →* pi1 K' (φ.fV v₀) :=
  QuotientGroup.map _ _ (φ.endMap v₀) (φ.map_rels_le h)

lemma pi1Hom_mk {v₀ : K.V} (h : φ.RespectsRels v₀) (ℓ : graphPi1 K v₀) :
    φ.pi1Hom h (QuotientGroup.mk ℓ) = QuotientGroup.mk (φ.endMap v₀ ℓ) := rfl

/-- The subgroup of loops at `φ v₀` that are images modulo the relations. -/
noncomputable abbrev imgRels (v₀ : K.V) : Subgroup (graphPi1 K' (φ.fV v₀)) :=
  (φ.endMap v₀).range ⊔ rels K' (φ.fV v₀)

lemma pi1Hom_surjective_of_imgRels {v₀ : K.V} (h : φ.RespectsRels v₀)
    (hall : ∀ ℓ : graphPi1 K' (φ.fV v₀), ℓ ∈ φ.imgRels v₀) : Function.Surjective (φ.pi1Hom h) := by
  intro x
  obtain ⟨ℓ, rfl⟩ := QuotientGroup.mk_surjective x
  have hmem := hall ℓ
  rw [← SetLike.mem_coe, Subgroup.mul_normal] at hmem
  obtain ⟨a, ⟨b, rfl⟩, n, hn, rfl⟩ := hmem
  refine ⟨QuotientGroup.mk b, ?_⟩
  rw [pi1Hom_mk]
  exact QuotientGroup.eq.mpr (by rw [inv_mul_cancel_left]; exact hn)

lemma tl_mem_of_edges {v₀ : K.V} (c : ∀ y : K'.V, vtx K' (φ.fV v₀) ⟶ vtx K' y)
    (hedge : ∀ e' : K'.E, tl c ((Quiver.FreeGroupoid.of K'.V).map
        (⟨e', rfl, rfl⟩ : K'.src e' ⟶ K'.tgt e')) ∈ φ.imgRels v₀) :
    ∀ {y z : K'.V} (q : vtx K' y ⟶ vtx K' z), tl c q ∈ φ.imgRels v₀ := by
  intro y z q
  induction q using Quiver.FreeGroupoid.induction_on with
  | nil x => rw [tl_id]; exact one_mem _
  | pos p f ih =>
    obtain ⟨e', rfl, rfl⟩ := f
    rw [tl_comp]; exact mul_mem (hedge e') ih
  | neg p f ih =>
    obtain ⟨e', rfl, rfl⟩ := f
    rw [tl_comp, tl_inv]; exact mul_mem (inv_mem (hedge e')) ih

/-- Surjectivity criterion with connectors whose base loop is an image modulo relations. -/
theorem pi1Hom_surjective_of_connectors' {v₀ : K.V} (h : φ.RespectsRels v₀)
    (c : ∀ y : K'.V, vtx K' (φ.fV v₀) ⟶ vtx K' y)
    (hc : toEnd (c (φ.fV v₀)) ∈ φ.imgRels v₀)
    (hedge : ∀ e' : K'.E, tl c ((Quiver.FreeGroupoid.of K'.V).map
        (⟨e', rfl, rfl⟩ : K'.src e' ⟶ K'.tgt e')) ∈ φ.imgRels v₀) :
    Function.Surjective (φ.pi1Hom h) := by
  refine φ.pi1Hom_surjective_of_imgRels h fun ℓ => ?_
  have key := φ.tl_mem_of_edges c hedge ℓ
  have hℓ : ℓ = toEnd (c (φ.fV v₀)) * tl c ℓ * (toEnd (c (φ.fV v₀)))⁻¹ := by
    exact conj_cancel (C := Quiver.FreeGroupoid K'.V) ℓ (c (φ.fV v₀))
  rw [hℓ]
  exact mul_mem (mul_mem hc key) (inv_mem hc)

/-- **Surjectivity from lifts.** Suppose every vertex and every edge of `K'` lifts, the fibres of
`φ` are connected by paths with trivial image, and `K` is connected. Then `π₁` is onto. -/
theorem pi1Hom_surjective_of_lifts {v₀ : K.V} (h : φ.RespectsRels v₀)
    (hV : ∀ y : K'.V, ∃ x, φ.fV x = y)
    (hC : ∀ x : K.V, Nonempty (vtx K v₀ ⟶ vtx K x))
    (hFib : ∀ (x x' : K.V) (hxx : φ.fV x = φ.fV x'), ∃ q : vtx K x ⟶ vtx K x',
      φ.Fm q = eqToHom (congrArg (vtx K') hxx))
    (hE : ∀ e' : K'.E, ∃ (x x' : K.V) (q : vtx K x ⟶ vtx K x') (hx : φ.fV x = K'.src e')
      (hx' : φ.fV x' = K'.tgt e'), φ.Fm q = eqToHom (congrArg (vtx K') hx) ≫
        (Quiver.FreeGroupoid.of K'.V).map (⟨e', rfl, rfl⟩ : K'.src e' ⟶ K'.tgt e') ≫
          eqToHom (congrArg (vtx K') hx'.symm)) :
    Function.Surjective (φ.pi1Hom h) := by
  choose xr hxr using hV
  let p : ∀ x : K.V, vtx K v₀ ⟶ vtx K x := fun x => (hC x).some
  let c : ∀ y : K'.V, vtx K' (φ.fV v₀) ⟶ vtx K' y := fun y =>
    φ.Fm (p (xr y)) ≫ eqToHom (congrArg (vtx K') (hxr y))
  refine φ.pi1Hom_surjective_of_connectors' h c ?_ ?_
  · obtain ⟨q, hq⟩ := hFib (xr (φ.fV v₀)) v₀ (hxr _)
    refine Subgroup.mem_sup_left (MonoidHom.mem_range.mpr ⟨toEnd (p (xr (φ.fV v₀)) ≫ q), ?_⟩)
    show φ.Fm (p (xr (φ.fV v₀)) ≫ q) = c (φ.fV v₀)
    rw [Fm_comp, hq]
  · intro e'
    obtain ⟨x, x', q, hx, hx', hq⟩ := hE e'
    obtain ⟨rs, hrs⟩ := hFib (xr (K'.src e')) x (by rw [hxr, hx])
    obtain ⟨rt, hrt⟩ := hFib x' (xr (K'.tgt e')) (by rw [hxr, hx'])
    refine Subgroup.mem_sup_left (MonoidHom.mem_range.mpr ⟨toEnd (p (xr (K'.src e')) ≫ rs ≫ q ≫
      rt ≫ Groupoid.inv (p (xr (K'.tgt e')))), ?_⟩)
    show φ.Fm (p (xr (K'.src e')) ≫ rs ≫ q ≫ rt ≫ Groupoid.inv (p (xr (K'.tgt e')))) =
      c (K'.src e') ≫ (Quiver.FreeGroupoid.of K'.V).map (⟨e', rfl, rfl⟩ : K'.src e' ⟶ K'.tgt e') ≫
        Groupoid.inv (c (K'.tgt e'))
    simp only [Fm_comp, Fm_inv, hrs, hq, hrt, c, ginv_comp, ginv_eqToHom,
      Category.assoc, eqToHom_trans_assoc]

/-- **Surjectivity criterion.** Let `c y : φ v₀ ⟶ y` be connectors with `c (φ v₀) = 𝟙`. If every
edge `e'` of `K'`, tethered by the connectors, is an image modulo relations, then `π₁` is onto. -/
theorem pi1Hom_surjective_of_connectors {v₀ : K.V} (h : φ.RespectsRels v₀)
    (c : ∀ y : K'.V, vtx K' (φ.fV v₀) ⟶ vtx K' y) (hc : c (φ.fV v₀) = 𝟙 _)
    (hedge : ∀ e' : K'.E, tl c ((Quiver.FreeGroupoid.of K'.V).map
        (⟨e', rfl, rfl⟩ : K'.src e' ⟶ K'.tgt e')) ∈ φ.imgRels v₀) :
    Function.Surjective (φ.pi1Hom h) := by
  refine φ.pi1Hom_surjective_of_imgRels h fun ℓ => ?_
  have key : ∀ {y z : K'.V} (q : vtx K' y ⟶ vtx K' z), tl c q ∈ φ.imgRels v₀ := by
    intro y z q
    induction q using Quiver.FreeGroupoid.induction_on with
    | nil x => rw [tl_id]; exact one_mem _
    | pos p f ih =>
      obtain ⟨e', rfl, rfl⟩ := f
      rw [tl_comp]; exact mul_mem (hedge e') ih
    | neg p f ih =>
      obtain ⟨e', rfl, rfl⟩ := f
      rw [tl_comp, tl_inv]; exact mul_mem (inv_mem (hedge e')) ih
  have hℓ : tl c ℓ = ℓ := by
    unfold tl; rw [hc]; simp [Groupoid.inv_eq_inv]
    exact Category.comp_id (ℓ : vtx K' (φ.fV v₀) ⟶ vtx K' (φ.fV v₀))
  rw [← hℓ]; exact key ℓ

end GMap

/-! ### Walk morphisms under a `GMap` -/

section WalkLemma

variable {A B : CombComplex G}

namespace GMap

/-- The image of a walk morphism under a `GMap` that maps each step `p` to the step `t p`. -/
lemma Fm_walkHom (φ : GMap A B) (t : A.E × Bool → B.E × Bool)
    (hs : ∀ p, φ.fV (stStart A.src A.tgt p) = stStart B.src B.tgt (t p))
    (he : ∀ p, φ.fV (stEnd A.src A.tgt p) = stEnd B.src B.tgt (t p))
    (hstep : ∀ p, φ.Fm (stepHom A p) = eqToHom (congrArg (vtx B) (hs p)) ≫ stepHom B (t p) ≫
      eqToHom (congrArg (vtx B) (he p).symm)) :
    ∀ (l : List (A.E × Bool)) (l' : List (B.E × Bool)) (_ : l.map t = l') (x : A.V) (x' : B.V)
      (hx : φ.fV x = x') (hA : IsWalk A.src A.tgt x l) (hB : IsWalk B.src B.tgt x' l')
      (hend : φ.fV (walkEnd A.src A.tgt x l) = walkEnd B.src B.tgt x' l'),
      φ.Fm (walkHom A x l hA) = eqToHom (congrArg (vtx B) hx) ≫ walkHom B x' l' hB ≫
        eqToHom (congrArg (vtx B) hend.symm)
  | [], l', hl, x, x', hx, hA, hB, hend => by
    subst hl
    subst hx
    show φ.Fm (𝟙 (vtx A x)) = eqToHom _ ≫ (𝟙 (vtx B (φ.fV x))) ≫ eqToHom _
    rw [GMap.Fm_id]
    simp
  | p :: l, l', hl, x, x', hx, hA, hB, hend => by
    subst hl
    subst hx
    have ih := Fm_walkHom φ t hs he hstep l (l.map t) rfl (stEnd A.src A.tgt p)
      (stEnd B.src B.tgt (t p)) (he p) hA.2 hB.2 hend
    have eA : walkHom A x (p :: l) hA = eqToHom (congrArg (vtx A) hA.1.symm) ≫ stepHom A p ≫
        walkHom A _ l hA.2 := rfl
    have eB : walkHom B (φ.fV x) (t p :: l.map t) hB = eqToHom (congrArg (vtx B) hB.1.symm) ≫
        stepHom B (t p) ≫ walkHom B _ (l.map t) hB.2 := rfl
    change φ.Fm (eqToHom (congrArg (vtx A) hA.1.symm) ≫ stepHom A p ≫ walkHom A _ l hA.2) =
      eqToHom _ ≫ (eqToHom (congrArg (vtx B) hB.1.symm) ≫ stepHom B (t p) ≫
        walkHom B _ (l.map t) hB.2) ≫ eqToHom (congrArg (vtx B) hend.symm)
    simp only [GMap.Fm_comp, GMap.Fm_eqToHom φ hA.1.symm, hstep p, ih, Category.assoc,
      eqToHom_trans_assoc, eqToHom_trans, eqToHom_refl, Category.id_comp, Category.comp_id]
    all_goals (try rfl)

/-- `Fm` commutes with conjugation by `eqToHom`s. -/
lemma Fm_eqToHom_comp_eqToHom (φ : GMap A B) {x x' y y' : A.V} (hx : x = x') (hy : y = y')
    (f : vtx A x' ⟶ vtx A y') :
    φ.Fm (eqToHom (congrArg (vtx A) hx) ≫ f ≫ eqToHom (congrArg (vtx A) hy.symm)) =
      eqToHom (congrArg (fun v => vtx B (φ.fV v)) hx) ≫ φ.Fm f ≫
        eqToHom (congrArg (fun v => vtx B (φ.fV v)) hy.symm) := by
  subst hx; subst hy; simp [GMap.Fm_id]

end GMap

end WalkLemma

end CDCompact.Comb.CombComplex
