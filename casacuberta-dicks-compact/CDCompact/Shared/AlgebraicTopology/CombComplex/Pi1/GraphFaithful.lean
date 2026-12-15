/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.CombComplex.Model.Model

/-!
# T1: the graph functor `Ψ₁` is faithful

For a CW complex `C` with `1`-skeleton `Y = Graph.Y C`, the graph functor
`Graph.Ψ vt ed : Π(Y) ⥤ D` is glued from codiscrete functors on `U` (vertices plus the outer
halves of the edges) and `W` (the open edges).

We take `D = Π(Y)` itself, with `vt' p = p` (a vertex as a point of `Y`) and
`ed' e = ` the class of the edge path, and obtain `Ψ' : Π(Y) ⥤ Π(Y)`. We show that `Ψ'` is
naturally isomorphic to the identity (`Pi1.isoΨ'`): the component at `x` is the class of the
straight path in the edge of `x` from `x` to the vertex `objP x` (constant at vertices).
Naturality is checked on `U` (via the deformation `skeletonNeighborhoodHomotopy` onto the
discrete vertex set) and on `W` (all paths lie in a single closed edge, read through the
coordinate `pY e : ℝ → Y`, and `ℝ` is simply connected), and glued by the uniqueness half of
the groupoid van Kampen theorem (`TauCeti.FundamentalGroupoid.eq_glueTwo`).

Any graph functor `Ψ vt ed` into a groupoid `D` admitting a functor `L : D ⥤ Π(Y)` with
`L (vt p) = p`, `L (ed e) = [edge path of e]` therefore satisfies `Ψ vt ed ⋙ L ≅ 𝟭`; in particular
it is faithful (`Pi1.faithful_of_lift`). For `D` the free groupoid on the `1`-skeleton,
`L` is the free-groupoid lift (`Pi1.lift₁`), whence `Ψ₁_faithful`. We also show
`lift₁ ⋙ Ψ₁ ≅ 𝟭`, so `Ψ₁` is an equivalence of groupoids (`Ψ₁_isEquivalence`).
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory CDCompact CDCompact.Bridge
  CDCompact.Bridge.Graph unitInterval

noncomputable section

namespace CDCompact.Bridge

namespace Pi1

/-! ### Path classes -/

section PathClasses

variable {Z : Type*} [TopologicalSpace Z]

/-- The class of a path, as a morphism of the fundamental groupoid. -/
abbrev ph {a b : Z} (γ : Path a b) : FundamentalGroupoid.mk a ⟶ FundamentalGroupoid.mk b :=
  FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)

lemma ph_trans {a b c : Z} (p : Path a b) (q : Path b c) : ph p ≫ ph q = ph (p.trans q) := rfl

lemma ph_refl (a : Z) : ph (Path.refl a) = 𝟙 _ := rfl

lemma ph_cast {a b a' b' : Z} (γ : Path a b) (ha : a' = a) (hb : b' = b) :
    ph (γ.cast ha hb) = eqToHom (by rw [ha]) ≫ ph γ ≫ eqToHom (by rw [hb]) := by
  subst ha hb
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id]
  rfl

lemma eqToHom_eq_ph {a b : Z} (h : FundamentalGroupoid.mk a = FundamentalGroupoid.mk b) :
    eqToHom h = ph ((Path.refl b).cast (congrArg FundamentalGroupoid.as h) rfl) := by
  have hab : a = b := congrArg FundamentalGroupoid.as h
  subst hab
  rfl

lemma inv_ph {a b : Z} (γ : Path a b) : inv (ph γ) = ph γ.symm := by
  rw [← Groupoid.inv_eq_inv]
  rfl

/-- A path which is pointwise constant has the class of an `eqToHom`. -/
lemma ph_const {a b : Z} (δ : Path a b) (c : Z) (hδ : ∀ t, δ t = c) :
    ∃ h : FundamentalGroupoid.mk a = FundamentalGroupoid.mk b, ph δ = eqToHom h := by
  obtain rfl : a = c := δ.source ▸ hδ 0
  obtain rfl : b = a := δ.target ▸ hδ 1
  refine ⟨rfl, ?_⟩
  have : δ = Path.refl _ := Path.ext (funext hδ)
  rw [this]
  rfl

end PathClasses

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-! ### Points and paths on a closed edge -/

/-- A vertex, as a point of the `1`-skeleton. -/
def ι (p : P0 C) : Y C :=
  ⟨p.1, TauCeti.skeletonNeighborhood_subset_skeletonLT_succ C 1
    (TauCeti.skeletonLT_subset_skeletonNeighborhood 1 p.2)⟩

/-- The real endpoint `±1` of a side. -/
abbrev sgn (b : Bool) : ℝ := if b then 1 else -1

lemma pY_sgn (e : cell C 1) (b : Bool) : pY e (sgn b) = ι (endP e b) :=
  Subtype.ext (pY_pt e b)

/-- The straight path between two reals. -/
def segR (a b : ℝ) : Path a b where
  toFun t := (1 - (t : ℝ)) * a + t * b
  continuous_toFun := by fun_prop
  source' := by simp
  target' := by simp

/-- `γ` runs on the closed edge `e`, with real coordinate a path from `α` to `β`. -/
def IsOn (e : cell C 1) {a b : Y C} (γ : Path a b) (α β : ℝ) : Prop :=
  ∃ F : Path α β, ∀ t, γ t = pY e (F t)

lemma isOn_trans {e : cell C 1} {a b c : Y C} {γ : Path a b} {δ : Path b c} {α β β' : ℝ}
    (h₁ : IsOn e γ α β) (h₂ : IsOn e δ β β') : IsOn e (γ.trans δ) α β' := by
  obtain ⟨F, hF⟩ := h₁
  obtain ⟨G, hG⟩ := h₂
  refine ⟨F.trans G, fun t => ?_⟩
  simp only [Path.trans_apply]
  split_ifs
  · exact hF _
  · exact hG _

lemma isOn_cast {e : cell C 1} {a b a' b' : Y C} {γ : Path a b} {α β : ℝ} (ha : a' = a)
    (hb : b' = b) (h : IsOn e γ α β) : IsOn e (γ.cast ha hb) α β := by
  obtain ⟨F, hF⟩ := h
  exact ⟨F, fun t => hF t⟩

lemma isOn_symm {e : cell C 1} {a b : Y C} {γ : Path a b} {α β : ℝ} (h : IsOn e γ α β) :
    IsOn e γ.symm β α := by
  obtain ⟨F, hF⟩ := h
  exact ⟨F.symm, fun t => hF _⟩

lemma isOn_refl (e : cell C 1) {a : Y C} (α : ℝ) (ha : a = pY e α) :
    IsOn e (Path.refl a) α α :=
  ⟨Path.refl α, fun _ => ha⟩

lemma isOn_map (e : cell C 1) {α β : ℝ} (F : Path α β) :
    IsOn e (F.map (continuous_pY e)) α β :=
  ⟨F, fun _ => rfl⟩

lemma isOn_seg (e : cell C 1) (α β : ℝ) : IsOn e (seg e α β) α β :=
  ⟨segR α β, fun _ => rfl⟩

lemma isOn_edgePath (e : cell C 1) : IsOn e (edgePath e) (-1) 1 :=
  isOn_trans (isOn_seg e _ _) (isOn_trans (isOn_seg e _ _) (isOn_seg e _ _))

lemma isOn_edgePath' (e : cell C 1) : IsOn e (edgePath e) (sgn false) (sgn true) :=
  isOn_edgePath e

lemma isOn_refl_pY (e : cell C 1) (α : ℝ) : IsOn e (Path.refl (pY e α)) α α :=
  isOn_refl e α rfl

/-- **Paths on a closed edge with the same real endpoints are homotopic** (`ℝ` is simply
connected). -/
lemma ph_eq_of_isOn {e : cell C 1} {a b : Y C} {γ₁ γ₂ : Path a b} {α β : ℝ}
    (h₁ : IsOn e γ₁ α β) (h₂ : IsOn e γ₂ α β) : ph γ₁ = ph γ₂ := by
  obtain ⟨F₁, hF₁⟩ := h₁
  obtain ⟨F₂, hF₂⟩ := h₂
  have ha : a = pY e α := by simpa using hF₁ 0
  have hb : b = pY e β := by simpa using hF₁ 1
  have e₁ : γ₁ = (F₁.map (continuous_pY e)).cast ha hb := Path.ext (funext hF₁)
  have e₂ : γ₂ = (F₂.map (continuous_pY e)).cast ha hb := Path.ext (funext hF₂)
  rw [e₁, e₂, ph_cast, ph_cast]
  congr 2
  exact Quotient.sound ((SimplyConnectedSpace.paths_homotopic F₁ F₂).map
    ⟨pY e, continuous_pY e⟩)

/-- A point of an open edge, in coordinates. -/
lemma pY_chart {e : cell C 1} {z : Y C} (hz : (z : X) ∈ openCell 1 e) :
    z = pY e (TauCeti.openCellChart 1 e z 0) ∧ |TauCeti.openCellChart 1 e z 0| < 1 := by
  have hb : ‖TauCeti.openCellChart 1 e z‖ < 1 :=
    mem_ball_zero_iff.mp (TauCeti.map_symm_mem_ball 1 hz)
  have hb' : |TauCeti.openCellChart 1 e z 0| < 1 := by rwa [norm_fin_one] at hb
  refine ⟨Subtype.ext ?_, hb'⟩
  have hc : cpt (TauCeti.openCellChart 1 e z 0) = TauCeti.openCellChart 1 e z := by
    funext i
    rw [Subsingleton.elim i 0]
    exact clamp_of (by linarith [neg_abs_le (TauCeti.openCellChart 1 e z 0)])
      (by linarith [le_abs_self (TauCeti.openCellChart 1 e z 0)])
  show (z : X) = map 1 e (cpt _)
  rw [hc, TauCeti.openCellChart_apply]
  exact (TauCeti.map_map_symm 1 hz).symm

/-! ### The graph functor into `Π(Y)` -/

/-- The vertex objects of `Π(Y)`. -/
abbrev vt' (p : P0 C) : FundamentalGroupoid (Y C) := FundamentalGroupoid.mk (ι p)

/-- The class of the edge path. -/
def ed' (e : cell C 1) : vt' (endP e false) ⟶ vt' (endP e true) :=
  ph ((edgePath e).cast (pY_sgn e false).symm (pY_sgn e true).symm)

/-- The graph functor `Π(Y) ⥤ Π(Y)` sending each edge to its own class. -/
abbrev Ψy : FundamentalGroupoid (Y C) ⥤ FundamentalGroupoid (Y C) := Ψ (C := C) vt' ed'

lemma isOn_refl_ι (e : cell C 1) (b : Bool) : IsOn e (Path.refl (ι (endP e b))) (sgn b) (sgn b) :=
  isOn_refl e _ (pY_sgn e b).symm

open Classical in
/-- The component at `x`: the straight path to the vertex on the side of `x`. -/
def cmp (x : Y C) : FundamentalGroupoid.mk x ⟶ (Ψy (C := C)).obj (FundamentalGroupoid.mk x) :=
  if h : x ∈ W C then
    ph (((segR (coord h) (sgn (side h))).map (continuous_pY (edgeOf h))).cast
        (pY_chart (mem_edgeOf h)).1 rfl) ≫
      eqToHom (by rw [Ψ_obj, obj_of_mem_W vt' h, pY_sgn])
  else eqToHom (by rw [Ψ_obj, obj_of_mem_P0 vt' (not_not.mp h)]; rfl)

lemma cmp_W {x : Y C} (h : x ∈ W C) (e : cell C 1) (he : edgeOf h = e) :
    ∃ hob, cmp x = ph (((segR (TauCeti.openCellChart 1 e x 0) (sgn (side h))).map
        (continuous_pY e)).cast (pY_chart (he ▸ mem_edgeOf h)).1 rfl) ≫ eqToHom hob := by
  subst he
  exact ⟨_, by rw [cmp, dif_pos h]; rfl⟩

lemma edgeOf_congr {x x' : Y C} (h : x = x') (hx : x ∈ W C) (hx' : x' ∈ W C) :
    edgeOf hx = edgeOf hx' := by
  subst h; rfl

lemma edgeOf_const {x y : Y C} (γ : Path x y) (hγ : ∀ t, γ t ∈ W C) (t : I) :
    edgeOf (hγ t) = edgeOf (hγ 0) := by
  have hc : Continuous fun s : I => (⟨γ s, hγ s⟩ : W C) := γ.continuous.subtype_mk _
  exact (isLocallyConstant_κW.comp_continuous hc).apply_eq_of_preconnectedSpace t 0

lemma isOn_of_W {x y : Y C} (γ : Path x y) (hγ : ∀ t, γ t ∈ W C) (e : cell C 1)
    (he : ∀ t, edgeOf (hγ t) = e) :
    IsOn e γ (TauCeti.openCellChart 1 e x 0) (TauCeti.openCellChart 1 e y 0) := by
  have hmem : ∀ t, ((γ t : Y C) : X) ∈ openCell 1 e := fun t => he t ▸ mem_edgeOf (hγ t)
  have hcont : Continuous fun t => TauCeti.openCellChart 1 e (γ t) 0 :=
    (continuous_apply 0).comp ((TauCeti.openCellChart 1 e).continuousOn.comp_continuous
      γ.continuous fun t => hmem t)
  exact ⟨{ toFun := fun t => TauCeti.openCellChart 1 e (γ t) 0
           continuous_toFun := hcont
           source' := by simp
           target' := by simp }, fun t => (pY_chart (hmem t)).1⟩

lemma sideConj {D : Type} [Groupoid D] (vt : P0 C → D)
    (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true))
    {e₁ e₂ e : cell C 1} (h₁ : e₁ = e) (h₂ : e₂ = e) (s₁ s₂ : Bool) {P Q a b : D}
    (hP : P = a) (ha : vt (endP e₁ s₁) = a) (hm : vt (endP e₁ false) = vt (endP e₂ false))
    (hb : vt (endP e₂ s₂) = b) (hQ : b = Q) :
    ∃ (k₁ : P = vt (endP e s₁)) (k₂ : vt (endP e s₂) = Q),
      eqToHom hP ≫ (inv (sideHom vt ed e₁ s₁ ≫ eqToHom ha) ≫ eqToHom hm ≫
        sideHom vt ed e₂ s₂ ≫ eqToHom hb) ≫ eqToHom hQ =
      eqToHom k₁ ≫ inv (sideHom vt ed e s₁) ≫ sideHom vt ed e s₂ ≫ eqToHom k₂ := by
  subst h₁ h₂ ha hb hP hQ
  exact ⟨rfl, rfl, by simp⟩

lemma Ψy_map_W {x y : Y C} (γ : Path x y) (hγ : ∀ t, γ t ∈ W C) (hx : x ∈ W C) (hy : y ∈ W C)
    (e : cell C 1) (he : edgeOf hx = e) (he' : edgeOf hy = e) :
    ∃ k₁ k₂, (Ψy (C := C)).map (ph γ) = eqToHom k₁ ≫ inv (sideHom vt' ed' e (side hx)) ≫
      sideHom vt' ed' e (side hy) ≫ eqToHom k₂ := by
  rw [Ψ_map_W vt' ed' γ hγ]
  exact sideConj _ _ he he' _ _ _ _ _ _ _

lemma natW_core (e : cell C 1) {x y : Y C} (γ : Path x y) {cx cy : ℝ}
    (hγ : IsOn e γ cx cy) (hx : x = pY e cx) (hy : y = pY e cy) (s s' : Bool)
    {P Q : FundamentalGroupoid (Y C)}
    (hob₁ : FundamentalGroupoid.mk (pY e (sgn s)) = P)
    (hob₂ : FundamentalGroupoid.mk (pY e (sgn s')) = Q)
    (k₁ : P = vt' (endP e s)) (k₂ : vt' (endP e s') = Q) :
    ph γ ≫ ph (((segR cy (sgn s')).map (continuous_pY e)).cast hy rfl) ≫ eqToHom hob₂ =
      (ph (((segR cx (sgn s)).map (continuous_pY e)).cast hx rfl) ≫ eqToHom hob₁) ≫
        eqToHom k₁ ≫ inv (sideHom vt' ed' e s) ≫ sideHom vt' ed' e s' ≫ eqToHom k₂ := by
  subst hob₁ hob₂
  cases s <;> cases s' <;>
    simp only [sideHom_false, sideHom_true, IsIso.inv_id, Category.id_comp, Category.comp_id,
      Category.assoc, ed', inv_ph, eqToHom_eq_ph, ph_trans] <;>
    apply ph_eq_of_isOn (e := e) (α := cx) <;>
    repeat' (first
      | with_reducible exact hγ
      | with_reducible exact isOn_map _ _
      | with_reducible exact isOn_edgePath' _
      | with_reducible exact isOn_refl_pY _ _
      | with_reducible exact isOn_refl_ι _ _
      | with_reducible apply isOn_trans
      | with_reducible apply isOn_cast
      | with_reducible apply isOn_symm)

lemma natW {x y : Y C} (γ : Path x y) (hγ : ∀ t, γ t ∈ W C) :
    ph γ ≫ cmp y = cmp x ≫ (Ψy (C := C)).map (ph γ) := by
  have hx : x ∈ W C := γ.source ▸ hγ 0
  have hy : y ∈ W C := γ.target ▸ hγ 1
  have hall : ∀ t, edgeOf (hγ t) = edgeOf hx := fun t =>
    (edgeOf_const γ hγ t).trans (edgeOf_congr γ.source (hγ 0) hx)
  have he' : edgeOf hy = edgeOf hx := (edgeOf_congr γ.target.symm hy (hγ 1)).trans (hall 1)
  obtain ⟨hob₁, h1⟩ := cmp_W hx (edgeOf hx) rfl
  obtain ⟨hob₂, h2⟩ := cmp_W hy (edgeOf hx) he'
  obtain ⟨k₁, k₂, h3⟩ := Ψy_map_W γ hγ hx hy (edgeOf hx) rfl he'
  rw [h1, h2, h3]
  exact natW_core (edgeOf hx) γ (isOn_of_W γ hγ (edgeOf hx) hall) _ _ (side hx) (side hy)
    hob₁ hob₂ k₁ k₂

/-! ### Naturality on `U` -/

/-- The deformation of the `1`-skeleton onto the vertices (on `U`). -/
abbrev Hh : (ContinuousMap.id (Y C)).Homotopy (r (C := C)) :=
  TauCeti.skeletonNeighborhoodHomotopy C 1

/-- The trajectory of a point under the deformation. -/
def Hev (x : Y C) : Path x (r x) := ((Hh (C := C)).evalAt x).cast rfl rfl

lemma ph_Hev_nat {x y : Y C} (γ : Path x y) :
    ph γ ≫ ph (Hev y) = ph (Hev x) ≫ ph (γ.map (r (C := C)).continuous) := by
  show Path.Homotopic.Quotient.mk _ = Path.Homotopic.Quotient.mk _
  rw [Path.Homotopic.Quotient.eq]
  exact Path.Homotopic.map_trans_evalAt (Hh (C := C)) γ

lemma r_const {x y : Y C} (γ : Path x y) (hγ : ∀ t, γ t ∈ Graph.U C) (t : I) : r (γ t) = r x := by
  have hc : Continuous fun s : I => (⟨γ s, hγ s⟩ : Graph.U C) := γ.continuous.subtype_mk _
  have h1 := (isLocallyConstant_κU.comp_continuous hc).apply_eq_of_preconnectedSpace t 0
  have h2 := congrArg Subtype.val h1
  simp only [Function.comp_apply, κU] at h2
  rw [γ.source] at h2
  exact Subtype.ext h2

lemma Ψ_map_U_eq {D : Type} [Groupoid D] (vt : P0 C → D)
    (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true)) {x y : Y C} (γ : Path x y)
    (hγ : ∀ t, γ t ∈ Graph.U C) : ∃ h, (Ψ vt ed).map (ph γ) = eqToHom h := by
  rw [Ψ_map_U vt ed γ hγ, FU_map]
  exact ⟨_, by rw [eqToHom_trans, eqToHom_trans]⟩

lemma isOn_Hev {x : Y C} (hW : x ∈ W C) (hU : x ∈ Graph.U C) :
    IsOn (edgeOf hW) (Hev x) (TauCeti.openCellChart 1 (edgeOf hW) x 0) (sgn (side hW)) := by
  refine ⟨segR _ _, fun t => Subtype.ext ?_⟩
  show (((Hh (C := C)) (t, x) : Y C) : X) = map 1 (edgeOf hW) (cpt _)
  rw [TauCeti.skeletonNeighborhoodHomotopy_map t (edgeOf hW) (norm_chart_lt hW).le x
    (map_coord hW).symm]
  congr 1
  set y := TauCeti.openCellChart 1 (edgeOf hW) x with hy
  have h1 := radialPush_fin_one (half_le_norm_chart hW hU)
  have h2 : TauCeti.radialPush 2⁻¹ t y =
      (1 - (t : ℝ)) • y + (t : ℝ) • TauCeti.radialPush 2⁻¹ 1 y := by
    simp [TauCeti.radialPush]
  have hlt : |y 0| < 1 := by
    have := norm_chart_lt hW
    rwa [norm_fin_one] at this
  rw [h2, h1]
  funext i
  rw [Subsingleton.elim i 0]
  have ht0 := t.2.1
  have ht1 := t.2.2
  have hs : side hW = decide (0 < y 0) := rfl
  rw [hs]
  simp only [Pi.add_apply, Pi.smul_apply, smul_eq_mul, pt, cpt, segR, Path.coe_mk_mk]
  rcases abs_lt.mp hlt with ⟨hl, hr⟩
  have hsg : sgn (decide (0 < y 0)) = 1 ∨ sgn (decide (0 < y 0)) = -1 := by
    cases decide (0 < y 0) <;> simp
  rw [clamp_of] <;> rcases hsg with h | h <;> rw [h] <;> nlinarith

lemma cmp_U {x : Y C} (hU : x ∈ Graph.U C) : ∃ h, cmp x = ph (Hev x) ≫ eqToHom h := by
  by_cases hW : x ∈ W C
  · obtain ⟨hob, hσ⟩ := cmp_W hW (edgeOf hW) rfl
    rw [hσ]
    have hr : r x = pY (edgeOf hW) (sgn (side hW)) := by
      apply Subtype.ext
      rw [r_eq_of_mem_W hW hU]
      show map 1 (edgeOf hW) (pt (side hW)) = map 1 (edgeOf hW) (cpt _)
      congr 1
      funext i
      cases side hW <;> simp [cpt, pt, clamp, sgn]
    have key : ph (((segR (TauCeti.openCellChart 1 (edgeOf hW) x 0) (sgn (side hW))).map
        (continuous_pY (edgeOf hW))).cast (pY_chart (mem_edgeOf hW)).1 rfl) =
        ph ((Hev x).cast rfl hr.symm) :=
      ph_eq_of_isOn (isOn_cast _ _ (isOn_map _ _)) (isOn_cast _ _ (isOn_Hev hW hU))
    rw [key, ph_cast]
    exact ⟨_, by rw [eqToHom_refl, Category.id_comp, Category.assoc, eqToHom_trans]⟩
  · have hx : (x : X) ∈ P0 C := not_not.mp hW
    have hσ : ∃ h, cmp x = eqToHom h := ⟨_, by rw [cmp, dif_neg hW]⟩
    obtain ⟨h0, hσ⟩ := hσ
    obtain ⟨h1, hH⟩ := ph_const (Hev x) x fun t =>
      TauCeti.skeletonNeighborhoodHomotopy_apply_of_mem t x hx
    rw [hσ, hH]
    exact ⟨h1.symm.trans h0, by rw [eqToHom_trans]⟩

lemma natU {x y : Y C} (γ : Path x y) (hγ : ∀ t, γ t ∈ Graph.U C) :
    ph γ ≫ cmp y = cmp x ≫ (Ψy (C := C)).map (ph γ) := by
  have hx : x ∈ Graph.U C := γ.source ▸ hγ 0
  have hy : y ∈ Graph.U C := γ.target ▸ hγ 1
  obtain ⟨h1, e1⟩ := cmp_U hx
  obtain ⟨h2, e2⟩ := cmp_U hy
  obtain ⟨h3, e3⟩ := Ψ_map_U_eq vt' ed' γ hγ
  obtain ⟨h4, e4⟩ := ph_const (γ.map (r (C := C)).continuous) (r x) fun t => r_const γ hγ t
  rw [e1, e2, e3, ← Category.assoc, ph_Hev_nat, e4]
  simp

/-! ### Gluing: `Ψy ≅ 𝟭` -/

/-- `Ψy` conjugated by the components `σ`. -/
abbrev Kf : FundamentalGroupoid (Y C) ⥤ FundamentalGroupoid (Y C) where
  obj a := a
  map {a b} p := cmp a.as ≫ (Ψy (C := C)).map p ≫ inv (cmp b.as)
  map_id a := by
    rw [CategoryTheory.Functor.map_id, Category.id_comp]
    exact IsIso.hom_inv_id _
  map_comp p q := by simp

lemma Kf_restrict_U :
    FundamentalGroupoid.map (ContinuousMap.subtypeVal (Graph.U C)) ⋙ Kf =
      FundamentalGroupoid.map (ContinuousMap.subtypeVal (Graph.U C)) := by
  refine CategoryTheory.Functor.ext (fun _ => rfl) fun a b p => ?_
  obtain ⟨a⟩ := a
  obtain ⟨b⟩ := b
  change Path.Homotopic.Quotient a b at p
  revert p
  refine Path.Homotopic.Quotient.ind fun γ => ?_
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id, Functor.comp_map]
  have h := natU (γ.map continuous_subtype_val) (fun t => (γ t).2)
  show cmp _ ≫ (Ψy (C := C)).map (ph (γ.map continuous_subtype_val)) ≫ inv (cmp _) =
    ph (γ.map continuous_subtype_val)
  rw [← Category.assoc, ← h]
  simp

lemma Kf_restrict_W :
    FundamentalGroupoid.map (ContinuousMap.subtypeVal (W C)) ⋙ Kf =
      FundamentalGroupoid.map (ContinuousMap.subtypeVal (W C)) := by
  refine CategoryTheory.Functor.ext (fun _ => rfl) fun a b p => ?_
  obtain ⟨a⟩ := a
  obtain ⟨b⟩ := b
  change Path.Homotopic.Quotient a b at p
  revert p
  refine Path.Homotopic.Quotient.ind fun γ => ?_
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id, Functor.comp_map]
  have h := natW (γ.map continuous_subtype_val) (fun t => (γ t).2)
  show cmp _ ≫ (Ψy (C := C)).map (ph (γ.map continuous_subtype_val)) ≫ inv (cmp _) =
    ph (γ.map continuous_subtype_val)
  rw [← Category.assoc, ← h]
  simp

lemma compatUW :
    FundamentalGroupoid.map (ContinuousMap.inclusion (inter_subset_left : Graph.U C ∩ W C ⊆ Graph.U C)) ⋙
        FundamentalGroupoid.map (ContinuousMap.subtypeVal (Graph.U C)) =
      FundamentalGroupoid.map (ContinuousMap.inclusion (inter_subset_right : Graph.U C ∩ W C ⊆ W C)) ⋙
        FundamentalGroupoid.map (ContinuousMap.subtypeVal (W C)) := by
  rw [← FundamentalGroupoid.map_comp, ← FundamentalGroupoid.map_comp]
  rfl

lemma Kf_eq : (Kf (C := C)) = 𝟭 _ := by
  rw [TauCeti.FundamentalGroupoid.eq_glueTwo interior_U_union_interior_W _ _ compatUW
      Kf_restrict_U Kf_restrict_W,
    ← TauCeti.FundamentalGroupoid.eq_glueTwo interior_U_union_interior_W _ _ compatUW
      (Functor.comp_id _) (Functor.comp_id _)]

lemma cmp_nat {a b : FundamentalGroupoid (Y C)} (p : a ⟶ b) :
    p ≫ cmp b.as = cmp a.as ≫ (Ψy (C := C)).map p := by
  have h := Functor.congr_hom (Kf_eq (C := C)) p
  simp only [Kf, Functor.id_obj, Functor.id_map, eqToHom_refl, Category.id_comp,
    Category.comp_id] at h
  conv_lhs => rw [← h]
  simp

/-- **`Ψy ≅ 𝟭`.** -/
def isoΨy : 𝟭 (FundamentalGroupoid (Y C)) ≅ Ψy (C := C) :=
  NatIso.ofComponents (fun a => asIso (cmp a.as)) fun p => by simpa using cmp_nat p

/-! ### Consequences for an arbitrary graph functor -/

lemma comp_eq_Ψy {D : Type} [Groupoid D] (vt : P0 C → D)
    (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true))
    (L : D ⥤ FundamentalGroupoid (Y C)) (hvt : ∀ p, L.obj (vt p) = vt' p)
    (hed : ∀ e, L.map (ed e) = eqToHom (hvt _) ≫ ed' e ≫ eqToHom (hvt _).symm) :
    Ψ vt ed ⋙ L = Ψy (C := C) :=
  (Ψ_comp vt ed L).trans (Ψ_congr hvt hed)

/-- **A graph functor admitting a lift of the edge paths is faithful.** -/
theorem faithful_of_lift {D : Type} [Groupoid D] (vt : P0 C → D)
    (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true))
    (L : D ⥤ FundamentalGroupoid (Y C)) (hL : Ψ vt ed ⋙ L = Ψy (C := C)) :
    (Ψ vt ed).Faithful := by
  haveI : (Ψ vt ed ⋙ L).Faithful := by
    rw [hL]
    exact Functor.Faithful.of_iso isoΨy
  exact Functor.Faithful.of_comp _ L

/-! ### Generalities on free groupoids and groupoids -/

lemma lift_map_of {V : Type*} [Quiver V] {V' : Type*} [Groupoid V'] (φ : V ⥤q V') {x y : V}
    (f : x ⟶ y) :
    (Quiver.FreeGroupoid.lift φ).map ((Quiver.FreeGroupoid.of V).map f) = φ.map f := by
  have h : (Quiver.FreeGroupoid.lift φ).map ((Quiver.FreeGroupoid.of V).map f) =
      𝟙 (φ.obj x) ≫ φ.map f := rfl
  rw [h, Category.id_comp]

lemma nat_inv {D : Type*} [Groupoid D] {a b a' b' : D} (f : a ⟶ b) (g : a' ⟶ b') (u : a' ⟶ a)
    (w : b' ⟶ b) (h : g ≫ w = u ≫ f) : inv g ≫ u = w ≫ inv f := by
  rw [IsIso.inv_comp_eq, ← Category.assoc, h, Category.assoc, IsIso.hom_inv_id,
    Category.comp_id]

lemma conj_eq2 {D : Type*} [Category D] {a₀ a₁ a b b₁ b₂ : D} (f : a ⟶ b) (p₀ : a₀ = a₁)
    (p₁ : a₁ = a) (q₁ : b = b₁) (q₂ : b₁ = b₂) (q₃ : b₂ = b) (p' : a₀ = a) :
    eqToHom p₀ ≫ ((eqToHom p₁ ≫ f ≫ eqToHom q₁) ≫ eqToHom q₂) ≫ eqToHom q₃ =
      eqToHom p' ≫ f := by
  subst p₀ p₁ q₁ q₂
  simp

lemma objP_ι (p : P0 C) : Model.objP (ι p) = p := by
  have h : ¬ (ι p ∈ W C) := fun h => h p.2
  unfold Model.objP
  rw [dif_neg h]
  rfl

end Pi1

/-! ### The free groupoid of the `1`-skeleton -/

open Pi1 Model

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
  {G : Type} [Group G] [MulAction G C] (Q : EqCW G C)

lemma zeroCellEquiv_vOf (p : P0 C) : TauCeti.zeroCellEquiv C (vOf p) = p :=
  Equiv.apply_symm_apply _ _

lemma vt'_src (e : cell C 1) (v : cell C 0) (h : vOf (endP e false) = v) :
    vt' (TauCeti.zeroCellEquiv C v) = vt' (endP e false) := by
  subst h
  rw [zeroCellEquiv_vOf]

lemma vt'_tgt (e : cell C 1) (v : cell C 0) (h : vOf (endP e true) = v) :
    vt' (TauCeti.zeroCellEquiv C v) = vt' (endP e true) := by
  subst h
  rw [zeroCellEquiv_vOf]

/-- The edge paths, as a prefunctor on the `1`-skeleton graph. -/
def liftPre : (M₁ Q).V ⥤q FundamentalGroupoid (Y C) where
  obj v := vt' (TauCeti.zeroCellEquiv C v)
  map {v w} f := eqToHom (vt'_src f.1 v f.2.1) ≫ ed' f.1 ≫ eqToHom (vt'_tgt f.1 w f.2.2).symm

/-- **The inverse of `Ψ₁`**: vertices to vertices, edges to edge paths. -/
def lift₁ : Quiver.FreeGroupoid (M₁ Q).V ⥤ FundamentalGroupoid (Y C) :=
  Quiver.FreeGroupoid.lift (liftPre Q)

lemma lift₁_obj (v : (M₁ Q).V) :
    (lift₁ Q).obj (Comb.CombComplex.vtx (M₁ Q) v) = vt' (TauCeti.zeroCellEquiv C v) := rfl

lemma lift₁_map_edgeHom (e : cell C 1) :
    ∃ h₁ h₂, (lift₁ Q).map (Comb.CombComplex.edgeHom (M₁ Q) e) =
      eqToHom h₁ ≫ ed' e ≫ eqToHom h₂ :=
  ⟨_, _, lift_map_of (liftPre Q) _⟩

/-- `Ψ₁ ⋙ lift₁ = Ψy`. -/
theorem Ψ₁_comp_lift₁ : Ψ₁ Q ⋙ lift₁ Q = Ψy (C := C) := by
  refine comp_eq_Ψy (vt Q) (fun e => Comb.CombComplex.edgeHom (M₁ Q) e) (lift₁ Q)
    (fun p => by
      show vt' (TauCeti.zeroCellEquiv C (vOf p)) = vt' p
      rw [zeroCellEquiv_vOf]) fun e => ?_
  obtain ⟨h₁, h₂, h⟩ := lift₁_map_edgeHom Q e
  exact h

/-- **The unit: `𝟭 ≅ Ψ₁ ⋙ lift₁`.** -/
def unitIso₁ : 𝟭 (FundamentalGroupoid (Y C)) ≅ Ψ₁ Q ⋙ lift₁ Q :=
  isoΨy ≪≫ eqToIso (Ψ₁_comp_lift₁ Q).symm

/-- **T1: `Ψ₁` is faithful.** Two paths in the `1`-skeleton with the same image in the free
groupoid are homotopic in the `1`-skeleton. -/
theorem Ψ₁_faithful : (Ψ₁ Q).Faithful :=
  faithful_of_lift (vt Q) (fun e => Comb.CombComplex.edgeHom (M₁ Q) e) (lift₁ Q)
    (Ψ₁_comp_lift₁ Q)

/-- T1, path form. -/
theorem Ψ₁_map_injective {x y : Y C}
    {p q : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y}
    (h : (Ψ₁ Q).map p = (Ψ₁ Q).map q) : p = q :=
  haveI := Ψ₁_faithful Q
  (Ψ₁ Q).map_injective h

lemma Ψ₁_lift₁_vtx (v : cell C 0) :
    (Ψ₁ Q).obj ((lift₁ Q).obj (Comb.CombComplex.vtx (M₁ Q) v)) = Comb.CombComplex.vtx (M₁ Q) v := by
  have h1 := Ψ_obj (vt Q) (fun e => Comb.CombComplex.edgeHom (M₁ Q) e)
    (ι (TauCeti.zeroCellEquiv C v))
  rw [obj_eq_objP, objP_ι] at h1
  refine h1.trans ?_
  show Comb.CombComplex.vtx (M₁ Q) (vOf _) = _
  rw [vOf, Equiv.symm_apply_apply]

lemma Ψ₁_lift₁_obj (v : Quiver.FreeGroupoid (M₁ Q).V) : (Ψ₁ Q).obj ((lift₁ Q).obj v) = v := by
  obtain ⟨v⟩ := v
  exact Ψ₁_lift₁_vtx Q v

lemma counit_gen (e : cell C 1) :
    (lift₁ Q ⋙ Ψ₁ Q).map (Comb.CombComplex.edgeHom (M₁ Q) e) ≫ eqToHom (Ψ₁_lift₁_obj Q _) =
      eqToHom (Ψ₁_lift₁_obj Q _) ≫ Comb.CombComplex.edgeHom (M₁ Q) e := by
  obtain ⟨h₁, h₂, h⟩ := lift₁_map_edgeHom Q e
  obtain ⟨k₁, k₂, hΨ⟩ := Ψ_map_edgePath (vt Q) (fun e => Comb.CombComplex.edgeHom (M₁ Q) e) e
  rw [Functor.comp_map, h, ed', ph_cast]
  simp only [Functor.map_comp, eqToHom_map]
  erw [hΨ]
  simp only [Category.assoc, eqToHom_trans, eqToHom_trans_assoc]
  exact conj_eq2 (D := Quiver.FreeGroupoid (M₁ Q).V) _ _ _ _ _ _ _

lemma counit_nat {a b : Quiver.FreeGroupoid (M₁ Q).V} (f : a ⟶ b) :
    (lift₁ Q ⋙ Ψ₁ Q).map f ≫ eqToHom (Ψ₁_lift₁_obj Q b) =
      eqToHom (Ψ₁_lift₁_obj Q a) ≫ f := by
  refine Quiver.FreeGroupoid.hom_rec (V := (M₁ Q).V)
    (motive := fun {a b : Quiver.FreeGroupoid (M₁ Q).V} (f : a ⟶ b) => (lift₁ Q ⋙ Ψ₁ Q).map f ≫ eqToHom (Ψ₁_lift₁_obj Q b) =
      eqToHom (Ψ₁_lift₁_obj Q a) ≫ f) ?_ ?_ ?_ ?_ f
  · intro x y f
    obtain ⟨e, rfl, rfl⟩ := f
    exact counit_gen Q e
  · intro x y f
    obtain ⟨e, rfl, rfl⟩ := f
    rw [Functor.map_inv]
    exact nat_inv _ _ _ _ (counit_gen Q e)
  · intro x
    simp
  · intro x y z f g hf hg
    rw [Functor.map_comp, Category.assoc, hg, ← Category.assoc, hf, Category.assoc]

/-- **The counit: `lift₁ ⋙ Ψ₁ ≅ 𝟭`.** -/
def counitIso₁ : lift₁ Q ⋙ Ψ₁ Q ≅ 𝟭 (Quiver.FreeGroupoid (M₁ Q).V) :=
  NatIso.ofComponents (fun v => eqToIso (Ψ₁_lift₁_obj Q v)) fun f => by
    simpa using counit_nat Q f

/-- **`Ψ₁` is an equivalence** `Π(X¹) ≌ FreeGroupoid (M₁ Q)`, with inverse `lift₁`. -/
def equivΨ₁ : FundamentalGroupoid (Y C) ≌ Quiver.FreeGroupoid (M₁ Q).V :=
  CategoryTheory.Equivalence.mk (Ψ₁ Q) (lift₁ Q) (unitIso₁ Q) (counitIso₁ Q)

theorem Ψ₁_isEquivalence : (Ψ₁ Q).IsEquivalence :=
  (equivΨ₁ Q).isEquivalence_functor

/-- `Ψ₁` undoes `lift₁`, up to the canonical identification of objects. -/
theorem Ψ₁_map_lift₁ {a b : Quiver.FreeGroupoid (M₁ Q).V} (f : a ⟶ b) :
    (Ψ₁ Q).map ((lift₁ Q).map f) =
      eqToHom (Ψ₁_lift₁_obj Q a) ≫ f ≫ eqToHom (Ψ₁_lift₁_obj Q b).symm := by
  have h := (comp_eqToHom_iff _ _ _).mp (counit_nat Q f)
  rw [Functor.comp_map] at h
  rw [h, Category.assoc]

end CDCompact.Bridge
