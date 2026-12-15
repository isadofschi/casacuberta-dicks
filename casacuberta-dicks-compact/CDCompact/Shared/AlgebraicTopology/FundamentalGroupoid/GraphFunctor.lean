/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.Topology.CWComplex.Classical.Skeleton.Neighborhood
import TauCeti.Topology.CWComplex.Classical.OpenCells
import TauCeti.Topology.CWComplex.Classical.Zero
import TauCeti.AlgebraicTopology.FundamentalGroupoid.Pushout
import CDCompact.Shared.AlgebraicTopology.FundamentalGroupoid.Codiscrete

/-!
# A functor from the fundamental groupoid of a CW graph to a free groupoid

Let `C` be a CW complex, `Y = skeletonLT C 2` its `1`-skeleton and `Y⁰ = skeletonLT C 1` its
vertices. Fix a groupoid `D`, objects `vt v` for the vertices and morphisms
`ed e : vt (e(-1)) ⟶ vt (e(+1))` for the `1`-cells (`e(±1)` the endpoints under the
characteristic map). We build a functor `Ψ : Π(Y) ⥤ D` with `Ψ(class of the path along e) = ed e`.

`Ψ` is glued (groupoid van Kampen, `TauCeti.FundamentalGroupoid.glueTwo`) from two codiscrete
functors (`FundamentalGroupoid/Codiscrete.lean`):
* on `U = skeletonNeighborhood C 1` (vertices and the outer halves of the edges), labelled by the
  endpoint retraction `r : U → Y⁰` (locally constant, since `Y⁰` is discrete);
* on `W = Y \ Y⁰` (the open edges), labelled by the edge containing a point; a point on the
  positive side of its edge carries the morphism `ed e`.
On `U ∩ W` the side of a point is locally constant, and both functors send all paths to
identities.
-/

open Set Metric Topology Topology.RelCWComplex CategoryTheory

namespace CDCompact.Bridge.Graph

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-- The `1`-skeleton. -/
abbrev Y (C : Set X) [CWComplex C] : Set X := (skeletonLT C ((1 + 1 : ℕ) : ℕ∞) : Set X)
/-- The `0`-skeleton (the vertices). -/
abbrev P0 (C : Set X) [CWComplex C] : Set X := (skeletonLT C ((1 : ℕ) : ℕ∞) : Set X)

/-- The two endpoints `±1` of the interval `[-1, 1] = closedBall 0 1 ⊆ ℝ¹`. -/
def pt (b : Bool) : Fin 1 → ℝ := fun _ => if b then 1 else -1

lemma norm_pt (b : Bool) : ‖pt b‖ = 1 := by
  show ‖(fun _ : Fin 1 => if b then (1 : ℝ) else -1)‖ = 1
  rw [pi_norm_const]; cases b <;> simp

lemma norm_fin_one (y : Fin 1 → ℝ) : ‖y‖ = |y 0| := by
  have : y = fun _ => y 0 := funext fun i => by rw [Subsingleton.elim i 0]
  rw [this, pi_norm_const, Real.norm_eq_abs]

/-- The endpoint `e(±1)` of an edge, as a vertex. -/
def endP (e : cell C 1) (b : Bool) : P0 C :=
  ⟨map 1 e (pt b), cellFrontier_subset_skeletonLT 1 e
    ⟨pt b, mem_sphere_zero_iff_norm.mpr (norm_pt b), rfl⟩⟩

/-- The endpoint retraction of the `1`-skeleton (TauCeti). -/
noncomputable abbrev r : C(Y C, Y C) := TauCeti.skeletonNeighborhoodEndpoint C 1

/-- The neighbourhood of the vertices. -/
def U (C : Set X) [CWComplex C] : Set (Y C) := {x | (x : X) ∈ TauCeti.skeletonNeighborhood C 1}
/-- The open edges. -/
def W (C : Set X) [CWComplex C] : Set (Y C) := {x | (x : X) ∉ P0 C}

lemma isClosed_P0 : IsClosed (P0 C) := by
  have h := TauCeti.isClosed_skeletonLT_union_iUnion_closedCell (C := C) 1 ∅
  simp only [mem_empty_iff_false, iUnion_of_empty, iUnion_empty, union_empty] at h
  exact h

lemma isOpen_W : IsOpen (W C) :=
  (isClosed_P0.preimage continuous_subtype_val).isOpen_compl

lemma interior_U_union_interior_W : interior (U C) ∪ interior (W C) = univ := by
  refine eq_univ_of_forall fun x => ?_
  by_cases hx : (x : X) ∈ P0 C
  · exact Or.inl (TauCeti.skeletonLT_subset_interior_skeletonNeighborhood (C := C) 1 hx)
  · right; rw [isOpen_W.interior_eq]; exact hx

lemma exists_edge {x : Y C} (hx : x ∈ W C) : ∃ e : cell C 1, (x : X) ∈ openCell 1 e := by
  have h : (x : X) ∈ (skeletonLT C ((1 + 1 : ℕ) : ℕ∞) : Set X) \ skeletonLT C ((1 : ℕ) : ℕ∞) :=
    ⟨x.2, hx⟩
  rw [TauCeti.skeletonLT_succ_diff_skeletonLT] at h
  exact mem_iUnion.mp h

/-- The edge containing a point of `W`. -/
noncomputable def edgeOf {x : Y C} (hx : x ∈ W C) : cell C 1 := Classical.choose (exists_edge hx)

lemma mem_edgeOf {x : Y C} (hx : x ∈ W C) : (x : X) ∈ openCell 1 (edgeOf hx) :=
  Classical.choose_spec (exists_edge hx)

lemma edgeOf_eq {x : Y C} (hx : x ∈ W C) {e : cell C 1} (he : (x : X) ∈ openCell 1 e) :
    edgeOf hx = e := by
  by_contra h
  have := disjoint_openCell_of_ne (C := C) (n := 1) (m := 1) (i := edgeOf hx) (j := e)
    (by simp [h])
  exact Set.disjoint_left.mp this (mem_edgeOf hx) he

lemma mem_W_of_mem_openCell {x : Y C} {e : cell C 1} (he : (x : X) ∈ openCell 1 e) :
    x ∈ W C := fun h => TauCeti.notMem_skeletonLT_of_mem_openCell (C := C) 1 he h

/-- The coordinate of a point of an open edge. -/
noncomputable def coord {x : Y C} (hx : x ∈ W C) : ℝ := TauCeti.openCellChart 1 (edgeOf hx) x 0

/-- The side of a point of an open edge: `true` if its coordinate is positive. -/
noncomputable def side {x : Y C} (hx : x ∈ W C) : Bool := decide (0 < coord hx)

lemma map_coord {x : Y C} (hx : x ∈ W C) :
    map 1 (edgeOf hx) (TauCeti.openCellChart 1 (edgeOf hx) x) = x := by
  rw [TauCeti.openCellChart_apply]
  exact TauCeti.map_map_symm 1 (mem_edgeOf hx)

lemma norm_chart_lt {x : Y C} (hx : x ∈ W C) :
    ‖TauCeti.openCellChart 1 (edgeOf hx) x‖ < 1 :=
  mem_ball_zero_iff.mp (TauCeti.map_symm_mem_ball 1 (mem_edgeOf hx))

lemma half_le_norm_chart {x : Y C} (hx : x ∈ W C) (hU : x ∈ U C) :
    (2 : ℝ)⁻¹ ≤ ‖TauCeti.openCellChart 1 (edgeOf hx) x‖ := by
  rw [← TauCeti.map_mem_skeletonNeighborhood_iff (edgeOf hx) (norm_chart_lt hx).le, map_coord]
  exact hU

lemma coord_ne_zero {x : Y C} (hx : x ∈ W C) (hU : x ∈ U C) : coord hx ≠ 0 := by
  intro h
  have := half_le_norm_chart hx hU
  rw [norm_fin_one] at this
  simp only [coord] at h
  rw [h] at this; norm_num at this

/-! ### The endpoint retraction on the outer halves of the edges -/

lemma radialPush_fin_one {y : Fin 1 → ℝ} (hy : (2 : ℝ)⁻¹ ≤ ‖y‖) :
    TauCeti.radialPush 2⁻¹ 1 y = pt (decide (0 < y 0)) := by
  rw [norm_fin_one] at hy
  rw [TauCeti.radialPush_one, TauCeti.radialRetraction_def, norm_fin_one]
  have h0 : y 0 ≠ 0 := by intro h; rw [h] at hy; norm_num at hy
  have hpos : 0 < |y 0| := abs_pos.mpr h0
  have hmin : min 1 (2⁻¹ / |y 0|) = 2⁻¹ / |y 0| :=
    min_eq_right (by rw [div_le_one hpos]; exact hy)
  rw [hmin]
  funext i
  rw [Subsingleton.elim i 0]
  simp only [Pi.smul_apply, smul_eq_mul, pt]
  rcases lt_or_gt_of_ne h0 with h | h
  · rw [abs_of_neg h]
    simp only [not_lt.mpr h.le, decide_false, Bool.false_eq_true, if_false]
    field_simp
  · rw [abs_of_pos h]
    simp only [h, decide_true, if_true]
    field_simp

lemma r_eq_of_mem_W {x : Y C} (hx : x ∈ W C) (hU : x ∈ U C) :
    ((r x : Y C) : X) = map 1 (edgeOf hx) (pt (side hx)) := by
  have hH := TauCeti.skeletonNeighborhoodHomotopy_map (C := C) (n := 1) 1 (edgeOf hx)
    (norm_chart_lt hx).le x (map_coord hx).symm
  rw [ContinuousMap.Homotopy.apply_one] at hH
  rw [hH, radialPush_fin_one (half_le_norm_chart hx hU)]
  rfl

lemma r_mem {x : Y C} (hU : x ∈ U C) : ((r x : Y C) : X) ∈ P0 C :=
  TauCeti.skeletonNeighborhoodEndpoint_mem x hU

/-! ### The two codiscrete functors -/

variable {D : Type} [Groupoid D] (vt : P0 C → D)

open Classical in
/-- The object of a point: its vertex, or the endpoint on its side of its edge. -/
noncomputable def obj (x : Y C) : D :=
  if h : x ∈ W C then vt (endP (edgeOf h) (side h)) else vt ⟨x, not_not.mp h⟩

lemma obj_of_mem_W {x : Y C} (h : x ∈ W C) : obj vt x = vt (endP (edgeOf h) (side h)) := by
  classical
  rw [obj, dif_pos h]

lemma obj_of_mem_P0 {x : Y C} (h : (x : X) ∈ P0 C) : obj vt x = vt ⟨x, h⟩ := by
  classical
  rw [obj, dif_neg (show ¬ x ∈ W C from not_not.mpr h)]

lemma obj_eq_of_mem_U {x : Y C} (hU : x ∈ U C) : obj vt x = vt ⟨r x, r_mem hU⟩ := by
  by_cases h : x ∈ W C
  · rw [obj_of_mem_W vt h]
    congr 1
    exact Subtype.ext (r_eq_of_mem_W h hU).symm
  · have hx : (x : X) ∈ P0 C := not_not.mp h
    rw [obj_of_mem_P0 vt hx]
    apply congrArg vt
    apply Subtype.ext
    show (x : X) = ((TauCeti.skeletonNeighborhoodEndpoint C 1 x : Y C) : X)
    rw [TauCeti.skeletonNeighborhoodEndpoint_apply_of_mem x hx]

instance : DiscreteTopology (P0 C) := TauCeti.zeroSkeletonDiscreteTopology (C := C)

/-- The label on `U`: the endpoint retraction. -/
noncomputable def κU (x : U C) : P0 C := ⟨r x.1, r_mem x.2⟩

lemma isLocallyConstant_κU : IsLocallyConstant (κU (C := C)) :=
  (IsLocallyConstant.iff_continuous _).mpr <| Continuous.subtype_mk
    (continuous_subtype_val.comp (r.continuous.comp continuous_subtype_val)) _

/-- The codiscrete functor on `U`. -/
noncomputable def FU : FundamentalGroupoid (U C) ⥤ D :=
  codisc κU isLocallyConstant_κU vt (fun x => obj vt x.1)
    (fun x => eqToHom (obj_eq_of_mem_U vt x.2).symm)

/-- The label on `W`: the edge. -/
noncomputable def κW (x : W C) : cell C 1 := edgeOf x.2

lemma isLocallyConstant_κW : IsLocallyConstant (κW (C := C)) := by
  refine IsLocallyConstant.iff_isOpen_fiber.mpr fun e => ?_
  have hset : κW ⁻¹' {e} = (Subtype.val ⁻¹' (Subtype.val ⁻¹' openCell 1 e : Set (Y C)) :
      Set (W C)) := by
    ext x
    simp only [mem_preimage, mem_singleton_iff, κW]
    exact ⟨fun h => h ▸ mem_edgeOf x.2, fun h => edgeOf_eq x.2 h⟩
  rw [hset]
  exact (TauCeti.isOpen_preimage_val_openCell (C := C) 1 subset_rfl e).preimage
    continuous_subtype_val

variable (ed : ∀ e : cell C 1, vt (endP e false) ⟶ vt (endP e true))

/-- From the negative endpoint to the endpoint on a side. -/
noncomputable def sideHom (e : cell C 1) : ∀ s : Bool, vt (endP e false) ⟶ vt (endP e s)
  | false => 𝟙 _
  | true => ed e

/-- The codiscrete functor on `W`. -/
noncomputable def FW : FundamentalGroupoid (W C) ⥤ D :=
  codisc κW isLocallyConstant_κW (fun e => vt (endP e false)) (fun x => obj vt x.1)
    (fun x => sideHom vt ed (κW x) (side x.2) ≫ eqToHom (obj_of_mem_W vt x.2).symm)

/-! ### Agreement on `U ∩ W` -/

/-- Edge and side, on `U ∩ W`. -/
noncomputable def μ (z : (U C ∩ W C : Set (Y C))) : cell C 1 × Bool := (edgeOf z.2.2, side z.2.2)

lemma isLocallyConstant_μ : IsLocallyConstant (μ (C := C)) := by
  refine IsLocallyConstant.iff_isOpen_fiber.mpr fun ⟨e, s⟩ => ?_
  let T : Set (Fin 1 → ℝ) := if s then {y | 0 < y 0} else {y | y 0 < 0}
  have hT : IsOpen T := by
    by_cases hs : s
    · simp only [T, hs, if_true]; exact isOpen_lt continuous_const (continuous_apply 0)
    · simp only [T, hs, if_false]; exact isOpen_lt (continuous_apply 0) continuous_const
  have hset : μ ⁻¹' {(e, s)} = (Subtype.val ⁻¹'
      ((TauCeti.openCellChart 1 e).source ∩ TauCeti.openCellChart 1 e ⁻¹' T) :
        Set (U C ∩ W C : Set (Y C))) := by
    ext z
    have hU := z.2.1
    have hW := z.2.2
    simp only [mem_preimage, mem_singleton_iff, μ, Prod.mk.injEq, mem_inter_iff,
      TauCeti.openCellChart_source]
    constructor
    · rintro ⟨he, hs⟩
      have hc := coord_ne_zero hW hU
      simp only [side, coord, he] at hs hc
      refine ⟨he ▸ mem_edgeOf hW, ?_⟩
      subst hs
      by_cases h : 0 < (TauCeti.openCellChart 1 e) z 0
      · simp [T, h]
      · simp [T, h, lt_of_le_of_ne (not_lt.mp h) hc]
    · rintro ⟨hz, hzT⟩
      have he := edgeOf_eq hW hz
      refine ⟨he, ?_⟩
      simp only [side, coord, he]
      cases s
      · simp only [T, Bool.false_eq_true, if_false, mem_preimage, mem_setOf_eq] at hzT
        simp [not_lt.mpr hzT.le]
      · simp only [T, if_true, mem_preimage, mem_setOf_eq] at hzT
        simp [hzT]
  rw [hset]
  exact ((TauCeti.openCellChart 1 e).isOpen_inter_preimage hT).preimage continuous_subtype_val

lemma sideHom_cancel {e e' : cell C 1} (he : e = e') {s s' : Bool} (hs : s = s') {a b : D}
    (ha : vt (endP e s) = a) (hb : vt (endP e' s') = b)
    (h : vt (endP e false) = vt (endP e' false)) :
    inv (sideHom vt ed e s ≫ eqToHom ha) ≫ eqToHom h ≫ sideHom vt ed e' s' ≫ eqToHom hb =
      eqToHom (by subst he hs; exact ha.symm.trans hb) := by
  subst he hs; simp

lemma FU_FW_agree :
    FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_left) ⋙ FU (C := C) vt =
      FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_right) ⋙
        FW (C := C) vt ed := by
  rw [FU, FW, map_comp_codisc, map_comp_codisc]
  refine codisc_eq_of _ _ _ _ _ _ _ _ _ fun z w γ => ?_
  have hμ := eq_of_path isLocallyConstant_μ γ
  simp only [μ, Prod.mk.injEq] at hμ
  refine Eq.trans ?_ (sideHom_cancel vt ed hμ.1 hμ.2 _ _ _).symm
  simp
  erw [eqToHom_trans, eqToHom_trans]

/-! ### The glued functor -/

/-- **The graph functor** `Ψ : Π(Y) ⥤ D`. -/
noncomputable def Ψ : FundamentalGroupoid (Y C) ⥤ D :=
  TauCeti.FundamentalGroupoid.glueTwo interior_U_union_interior_W (FU vt) (FW vt ed)
    (FU_FW_agree vt ed)

/-! ### Restricting a glued functor to a piece -/

section Restrict

variable {Z : Type*} [TopologicalSpace Z] {A B : Set Z} {D' : Type*} [Category D']
  (hC : interior A ∪ interior B = univ) (FA : FundamentalGroupoid A ⥤ D')
  (FB : FundamentalGroupoid B ⥤ D')
  (h : FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_left) ⋙ FA =
    FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_right) ⋙ FB)

lemma glueTwo_obj_left {x : Z} (hx : x ∈ A) :
    (TauCeti.FundamentalGroupoid.glueTwo hC FA FB h).obj (FundamentalGroupoid.mk x) =
      FA.obj (FundamentalGroupoid.mk ⟨x, hx⟩) :=
  Functor.congr_obj (TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_left hC FA FB h)
    (FundamentalGroupoid.mk ⟨x, hx⟩)

lemma glueTwo_obj_right {x : Z} (hx : x ∈ B) :
    (TauCeti.FundamentalGroupoid.glueTwo hC FA FB h).obj (FundamentalGroupoid.mk x) =
      FB.obj (FundamentalGroupoid.mk ⟨x, hx⟩) :=
  Functor.congr_obj (TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_right hC FA FB h)
    (FundamentalGroupoid.mk ⟨x, hx⟩)

lemma glueTwo_map_left {x y : Z} (γ : Path x y) (hγ : ∀ t, γ t ∈ A) :
    (TauCeti.FundamentalGroupoid.glueTwo hC FA FB h).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) =
      eqToHom (glueTwo_obj_left hC FA FB h (γ.source ▸ hγ 0)) ≫
        FA.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
          (γ.codRestrict (x := ⟨x, γ.source ▸ hγ 0⟩) (y := ⟨y, γ.target ▸ hγ 1⟩) hγ))) ≫
        eqToHom (glueTwo_obj_left hC FA FB h (γ.target ▸ hγ 1)).symm := by
  have hF := Functor.congr_hom
    (TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_left hC FA FB h)
    (Path.Homotopic.Quotient.mk
      (γ.codRestrict (x := ⟨x, γ.source ▸ hγ 0⟩) (y := ⟨y, γ.target ▸ hγ 1⟩) hγ) :
        FundamentalGroupoid.mk _ ⟶ FundamentalGroupoid.mk _)
  rw [Functor.comp_map] at hF
  have hp := Path.map_codRestrict (x := (⟨x, γ.source ▸ hγ 0⟩ : A))
    (y := (⟨y, γ.target ▸ hγ 1⟩ : A)) γ hγ
  have key : (Path.Homotopic.Quotient.mk γ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) =
      (FundamentalGroupoid.map (ContinuousMap.subtypeVal A)).map (Path.Homotopic.Quotient.mk
        (γ.codRestrict (x := ⟨x, γ.source ▸ hγ 0⟩) (y := ⟨y, γ.target ▸ hγ 1⟩) hγ) :
          FundamentalGroupoid.mk _ ⟶ FundamentalGroupoid.mk _) := by
    conv_lhs => rw [← hp]
    rfl
  rw [key]
  exact hF

lemma glueTwo_map_right {x y : Z} (γ : Path x y) (hγ : ∀ t, γ t ∈ B) :
    (TauCeti.FundamentalGroupoid.glueTwo hC FA FB h).map
      (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) =
      eqToHom (glueTwo_obj_right hC FA FB h (γ.source ▸ hγ 0)) ≫
        FB.map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
          (γ.codRestrict (x := ⟨x, γ.source ▸ hγ 0⟩) (y := ⟨y, γ.target ▸ hγ 1⟩) hγ))) ≫
        eqToHom (glueTwo_obj_right hC FA FB h (γ.target ▸ hγ 1)).symm := by
  have hF := Functor.congr_hom
    (TauCeti.FundamentalGroupoid.map_subtypeVal_comp_glueTwo_right hC FA FB h)
    (Path.Homotopic.Quotient.mk
      (γ.codRestrict (x := ⟨x, γ.source ▸ hγ 0⟩) (y := ⟨y, γ.target ▸ hγ 1⟩) hγ) :
        FundamentalGroupoid.mk _ ⟶ FundamentalGroupoid.mk _)
  rw [Functor.comp_map] at hF
  have hp := Path.map_codRestrict (x := (⟨x, γ.source ▸ hγ 0⟩ : B))
    (y := (⟨y, γ.target ▸ hγ 1⟩ : B)) γ hγ
  have key : (Path.Homotopic.Quotient.mk γ : FundamentalGroupoid.mk x ⟶ FundamentalGroupoid.mk y) =
      (FundamentalGroupoid.map (ContinuousMap.subtypeVal B)).map (Path.Homotopic.Quotient.mk
        (γ.codRestrict (x := ⟨x, γ.source ▸ hγ 0⟩) (y := ⟨y, γ.target ▸ hγ 1⟩) hγ) :
          FundamentalGroupoid.mk _ ⟶ FundamentalGroupoid.mk _) := by
    conv_lhs => rw [← hp]
    rfl
  rw [key]
  exact hF

end Restrict

lemma Ψ_obj (x : Y C) : (Ψ vt ed).obj (FundamentalGroupoid.mk x) = obj vt x := by
  by_cases hx : x ∈ W C
  · exact glueTwo_obj_right _ _ _ _ hx
  · have hU : x ∈ U C :=
      TauCeti.skeletonLT_subset_skeletonNeighborhood (C := C) 1 (not_not.mp hx)
    exact glueTwo_obj_left _ _ _ _ hU

lemma Ψ_map_U {x y : Y C} (γ : Path x y) (hγ : ∀ t, γ t ∈ U C) :
    (Ψ vt ed).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) =
      eqToHom (show (Ψ vt ed).obj (FundamentalGroupoid.mk x) =
          (FU vt).obj (FundamentalGroupoid.mk ⟨x, γ.source ▸ hγ 0⟩) from
        glueTwo_obj_left _ (FU vt) (FW vt ed) (FU_FW_agree vt ed) (γ.source ▸ hγ 0)) ≫
        (FU vt).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
          (γ.codRestrict (x := ⟨x, γ.source ▸ hγ 0⟩) (y := ⟨y, γ.target ▸ hγ 1⟩) hγ))) ≫
        eqToHom (show (FU vt).obj (FundamentalGroupoid.mk ⟨y, γ.target ▸ hγ 1⟩) =
          (Ψ vt ed).obj (FundamentalGroupoid.mk y) from
          (glueTwo_obj_left _ (FU vt) (FW vt ed) (FU_FW_agree vt ed) (γ.target ▸ hγ 1)).symm) :=
  glueTwo_map_left _ _ _ _ γ hγ

lemma Ψ_map_W {x y : Y C} (γ : Path x y) (hγ : ∀ t, γ t ∈ W C) :
    (Ψ vt ed).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) =
      eqToHom (show (Ψ vt ed).obj (FundamentalGroupoid.mk x) =
          (FW vt ed).obj (FundamentalGroupoid.mk ⟨x, γ.source ▸ hγ 0⟩) from
        glueTwo_obj_right _ (FU vt) (FW vt ed) (FU_FW_agree vt ed) (γ.source ▸ hγ 0)) ≫
        (FW vt ed).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk
          (γ.codRestrict (x := ⟨x, γ.source ▸ hγ 0⟩) (y := ⟨y, γ.target ▸ hγ 1⟩) hγ))) ≫
        eqToHom (show (FW vt ed).obj (FundamentalGroupoid.mk ⟨y, γ.target ▸ hγ 1⟩) =
          (Ψ vt ed).obj (FundamentalGroupoid.mk y) from
          (glueTwo_obj_right _ (FU vt) (FW vt ed) (FU_FW_agree vt ed) (γ.target ▸ hγ 1)).symm) :=
  glueTwo_map_right _ _ _ _ γ hγ

/-! ### The path along an edge -/

/-- Clamping to `[-1, 1]`. -/
def clamp (a : ℝ) : ℝ := max (-1) (min 1 a)

lemma clamp_of {a : ℝ} (h1 : -1 ≤ a) (h2 : a ≤ 1) : clamp a = a := by
  simp [clamp, min_eq_right h2, max_eq_right h1]

lemma abs_clamp_le (a : ℝ) : |clamp a| ≤ 1 := by
  rw [abs_le]; constructor
  · exact le_max_left _ _
  · exact max_le (by norm_num) (min_le_left _ _)

/-- The point with coordinate `a` on the edge `e`. -/
def cpt (a : ℝ) : Fin 1 → ℝ := fun _ => clamp a

lemma norm_cpt (a : ℝ) : ‖cpt a‖ = |clamp a| := by
  show ‖(fun _ : Fin 1 => clamp a)‖ = _
  rw [pi_norm_const, Real.norm_eq_abs]

lemma cpt_mem (a : ℝ) : cpt a ∈ closedBall (0 : Fin 1 → ℝ) 1 :=
  mem_closedBall_zero_iff.mpr (by rw [norm_cpt]; exact abs_clamp_le a)

/-- The point with coordinate `a` on the edge `e`, in the `1`-skeleton. -/
def pY (e : cell C 1) (a : ℝ) : Y C :=
  ⟨map 1 e (cpt a), TauCeti.map_mem_skeletonLT_succ e (mem_closedBall_zero_iff.mp (cpt_mem a))⟩

lemma continuous_pY (e : cell C 1) : Continuous (pY e) := by
  refine Continuous.subtype_mk ?_ _
  refine (continuousOn 1 e).comp_continuous ?_ cpt_mem
  exact continuous_pi fun _ => continuous_const.max (continuous_const.min continuous_id)

/-- The straight segment from `a` to `b` on the edge `e`. -/
def seg (e : cell C 1) (a b : ℝ) : Path (pY e a) (pY e b) where
  toFun t := pY e ((1 - t) * a + t * b)
  continuous_toFun := (continuous_pY e).comp (by fun_prop)
  source' := by simp
  target' := by simp

lemma lin_mem {a b lo hi : ℝ} (ha : a ∈ Icc lo hi) (hb : b ∈ Icc lo hi) (t : unitInterval) :
    (1 - (t : ℝ)) * a + t * b ∈ Icc lo hi := by
  have h0 := t.2.1
  have h1 := t.2.2
  constructor <;> nlinarith [ha.1, ha.2, hb.1, hb.2]

lemma pY_mem_U (e : cell C 1) {a : ℝ} (ha : a ∈ Icc (-1) (-2⁻¹) ∪ Icc 2⁻¹ 1) : pY e a ∈ U C := by
  have hc : clamp a = a := by
    rcases ha with h | h <;> exact clamp_of (by linarith [h.1, h.2]) (by linarith [h.1, h.2])
  show map 1 e (cpt a) ∈ TauCeti.skeletonNeighborhood C 1
  rw [TauCeti.map_mem_skeletonNeighborhood_iff e (mem_closedBall_zero_iff.mp (cpt_mem a)),
    norm_cpt, hc]
  rcases ha with h | h
  · rw [abs_of_neg (by linarith [h.2])]; linarith [h.2]
  · rw [abs_of_pos (by linarith [h.1])]; exact h.1

lemma pY_mem_openCell (e : cell C 1) {a : ℝ} (ha : |a| < 1) : (pY e a : X) ∈ openCell 1 e := by
  refine ⟨cpt a, mem_ball_zero_iff.mpr ?_, rfl⟩
  rw [norm_cpt, clamp_of (by linarith [neg_abs_le a]) (by linarith [le_abs_self a])]
  exact ha

lemma pY_mem_W (e : cell C 1) {a : ℝ} (ha : |a| < 1) : pY e a ∈ W C :=
  mem_W_of_mem_openCell (pY_mem_openCell e ha)

lemma edgeOf_pY (e : cell C 1) {a : ℝ} (ha : |a| < 1) (h : pY e a ∈ W C) : edgeOf h = e :=
  edgeOf_eq h (pY_mem_openCell e ha)

lemma side_pY (e : cell C 1) {a : ℝ} (ha : |a| < 1) (h : pY e a ∈ W C) :
    side h = decide (0 < a) := by
  have hc : clamp a = a := clamp_of (by linarith [neg_abs_le a]) (by linarith [le_abs_self a])
  simp only [side, coord, edgeOf_pY e ha h, TauCeti.openCellChart_apply]
  have hsrc : cpt a ∈ (map 1 e).source := by
    rw [source_eq]; exact mem_ball_zero_iff.mpr (by rw [norm_cpt, hc]; exact ha)
  have : (map 1 e).symm (pY e a : X) = cpt a := (map 1 e).left_inv hsrc
  rw [this]
  simp [cpt, hc]

lemma pY_pt (e : cell C 1) (b : Bool) : ((pY e (if b then 1 else -1) : Y C) : X) =
    (endP e b : X) := by
  show map 1 e (cpt _) = map 1 e (pt b)
  congr 1
  funext i
  cases b <;> simp [cpt, pt, clamp]

/-- **The path along an edge**, from `e(-1)` to `e(+1)`. -/
noncomputable def edgePath (e : cell C 1) : Path (pY e (-1)) (pY e 1) :=
  (seg e (-1) (-(3 / 4))).trans ((seg e (-(3 / 4)) (3 / 4)).trans (seg e (3 / 4) 1))

/-! ### The value of `Ψ` on an edge -/

@[simp] lemma sideHom_false (e : cell C 1) : sideHom vt ed e false = 𝟙 _ := rfl
@[simp] lemma sideHom_true (e : cell C 1) : sideHom vt ed e true = ed e := rfl

lemma FU_map {x y : FundamentalGroupoid (U C)} (p : x ⟶ y) :
    (FU vt).map p = eqToHom (show (FU vt).obj x = (FU vt).obj y from
      ((obj_eq_of_mem_U vt x.as.2).trans (congrArg vt (eq_of_hom isLocallyConstant_κU p))).trans
        (obj_eq_of_mem_U vt y.as.2).symm) := by
  simp [FU, codisc_map]
  erw [eqToHom_trans, eqToHom_trans]

lemma sideHom_cross {e1 e2 e : cell C 1} (h1 : e1 = e) (h2 : e2 = e) {s1 s2 : Bool}
    (hs1 : s1 = false) (hs2 : s2 = true) {a b : D} (ha : vt (endP e1 s1) = a)
    (hb : vt (endP e2 s2) = b) (h : vt (endP e1 false) = vt (endP e2 false)) :
    inv (sideHom vt ed e1 s1 ≫ eqToHom ha) ≫ eqToHom h ≫ sideHom vt ed e2 s2 ≫ eqToHom hb =
      eqToHom (by subst h1 hs1; exact ha.symm) ≫ ed e ≫ eqToHom (by subst h2 hs2; exact hb) := by
  subst h1 h2 hs1 hs2; simp

lemma FW_map_cross {x y : W C} (γ : Path x y) (e : cell C 1) (hx : edgeOf x.2 = e)
    (hy : edgeOf y.2 = e) (sx : side x.2 = false) (sy : side y.2 = true) :
    (FW vt ed).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ)) =
      eqToHom (show (FW vt ed).obj (FundamentalGroupoid.mk x) = vt (endP e false) by
          rw [FW, codisc_obj, obj_of_mem_W vt x.2, hx, sx]) ≫ ed e ≫
        eqToHom (show vt (endP e true) = (FW vt ed).obj (FundamentalGroupoid.mk y) by
          rw [FW, codisc_obj, obj_of_mem_W vt y.2, hy, sy]) :=
  sideHom_cross vt ed hx hy sx sy _ _ _

/-- **`Ψ` sends the path along an edge `e` to `ed e`.** -/
theorem Ψ_map_edgePath (e : cell C 1) :
    ∃ (h1 : (Ψ vt ed).obj (FundamentalGroupoid.mk (pY e (-1))) = vt (endP e false))
      (h2 : (Ψ vt ed).obj (FundamentalGroupoid.mk (pY e 1)) = vt (endP e true)),
      (Ψ vt ed).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (edgePath e))) =
        eqToHom h1 ≫ ed e ≫ eqToHom h2.symm := by
  have hsplit : FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (edgePath e)) =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (seg e (-1) (-(3 / 4)))) ≫
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (seg e (-(3 / 4)) (3 / 4))) ≫
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (seg e (3 / 4) 1)) := rfl
  have hU1 : ∀ t, seg e (-1) (-(3 / 4)) t ∈ U C := fun t =>
    pY_mem_U e (Or.inl (lin_mem (lo := -1) (hi := -2⁻¹) ⟨le_rfl, by norm_num⟩
      ⟨by norm_num, by norm_num⟩ t))
  have hU3 : ∀ t, seg e (3 / 4) 1 t ∈ U C := fun t =>
    pY_mem_U e (Or.inr (lin_mem (lo := 2⁻¹) (hi := 1) ⟨by norm_num, by norm_num⟩
      ⟨by norm_num, le_rfl⟩ t))
  have hW2 : ∀ t, seg e (-(3 / 4)) (3 / 4) t ∈ W C := fun t => by
    have := lin_mem (lo := -(3 / 4)) (hi := 3 / 4) ⟨le_rfl, by norm_num⟩ ⟨by norm_num, le_rfl⟩ t
    exact pY_mem_W e (abs_lt.mpr ⟨by linarith [this.1], by linarith [this.2]⟩)
  have ha : |(-(3 / 4) : ℝ)| < 1 := by norm_num
  have hb : |(3 / 4 : ℝ)| < 1 := by norm_num
  have hl : (Ψ vt ed).obj (FundamentalGroupoid.mk (pY e (-1))) = vt (endP e false) := by
    have h := pY_pt e false
    simp only [Bool.false_eq_true, if_false] at h
    rw [Ψ_obj, obj_of_mem_P0 vt (by rw [h]; exact (endP e false).2)]
    exact congrArg vt (Subtype.ext h)
  have hr : (Ψ vt ed).obj (FundamentalGroupoid.mk (pY e 1)) = vt (endP e true) := by
    have h := pY_pt e true
    simp only [if_true] at h
    rw [Ψ_obj, obj_of_mem_P0 vt (by rw [h]; exact (endP e true).2)]
    exact congrArg vt (Subtype.ext h)
  refine ⟨hl, hr, ?_⟩
  have sa : ∀ h, side (x := pY e (-(3 / 4))) h = false := fun h =>
    (side_pY e ha h).trans (decide_eq_false (by norm_num))
  have sb : ∀ h, side (x := pY e (3 / 4)) h = true := fun h =>
    (side_pY e hb h).trans (decide_eq_true (by norm_num))
  rw [hsplit, Functor.map_comp, Functor.map_comp, Ψ_map_U vt ed _ hU1, Ψ_map_W vt ed _ hW2,
    Ψ_map_U vt ed _ hU3, FU_map, FU_map]
  have hx : pY e (-(3 / 4)) ∈ W C := (seg e (-(3 / 4)) (3 / 4)).source ▸ hW2 0
  have hy : pY e (3 / 4) ∈ W C := (seg e (-(3 / 4)) (3 / 4)).target ▸ hW2 1
  have hFW := FW_map_cross vt ed ((seg e (-(3 / 4)) (3 / 4)).codRestrict
    (x := ⟨_, hx⟩) (y := ⟨_, hy⟩) hW2) e (edgeOf_pY e ha hx) (edgeOf_pY e hb hy) (sa hx) (sb hy)
  rw [hFW]
  simp only [Category.assoc, eqToHom_trans_assoc, eqToHom_trans]

/-! ### Support: `Ψ` of a path only involves the edges it meets -/

lemma fromPath_mk_trans {Z : Type*} [TopologicalSpace Z] {a b c : Z} (p : Path a b)
    (q : Path b c) :
    FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (p.trans q)) =
      FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk p) ≫
        FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk q) := rfl

lemma map_fromPath_cast {Z : Type*} [TopologicalSpace Z] {D' : Type*} [Category D']
    (F : FundamentalGroupoid Z ⥤ D') {a b a' b' : Z} (q : Path.Homotopic.Quotient a b)
    (ha : a' = a) (hb : b' = b) :
    F.map (FundamentalGroupoid.fromPath (q.cast ha hb)) =
      eqToHom (by subst ha; rfl) ≫ F.map (FundamentalGroupoid.fromPath q) ≫
        eqToHom (by subst hb; rfl) := by
  subst ha hb
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id]
  induction q using Quotient.inductionOn
  rfl

section Support

variable (P : ∀ {a b : D}, (a ⟶ b) → Prop)
  (hcomp : ∀ {a b c : D} (f : a ⟶ b) (g : b ⟶ c), P f → P g → P (f ≫ g))
  (hinv : ∀ {a b : D} (f : a ⟶ b), P f → P (inv f))
  (heq : ∀ {a b : D} (h : a = b), P (eqToHom h))
include hcomp hinv heq

omit hcomp hinv in
lemma sideHom_mem (e : cell C 1) (hed : P (ed e)) (s : Bool) : P (sideHom vt ed e s) := by
  cases s
  · exact heq rfl
  · exact hed

lemma Ψ_map_mem_piece {x y : Y C} (δ : Path x y) (hδ : range δ ⊆ U C ∨ range δ ⊆ W C)
    (hed : ∀ e : cell C 1, (∃ t, (δ t : X) ∈ openCell 1 e) → P (ed e)) :
    P ((Ψ vt ed).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk δ))) := by
  rcases hδ with hU | hW
  · rw [Ψ_map_U vt ed δ fun t => hU ⟨t, rfl⟩, FU_map]
    exact hcomp _ _ (heq _) (hcomp _ _ (heq _) (heq _))
  · have hW' : ∀ t, δ t ∈ W C := fun t => hW ⟨t, rfl⟩
    rw [Ψ_map_W vt ed δ hW']
    refine hcomp _ _ (heq _) (hcomp _ _ ?_ (heq _))
    have h0 : δ 0 ∈ W C := hW' 0
    have h1 : δ 1 ∈ W C := hW' 1
    have hx : x ∈ W C := δ.source ▸ h0
    have hy : y ∈ W C := δ.target ▸ h1
    have hex : P (ed (edgeOf hx)) := hed _ ⟨0, by rw [δ.source]; exact mem_edgeOf hx⟩
    have hey : P (ed (edgeOf hy)) := hed _ ⟨1, by rw [δ.target]; exact mem_edgeOf hy⟩
    exact hcomp _ _ (hinv _ (hcomp _ _ (sideHom_mem vt ed P heq _ hex _) (heq _)))
      (hcomp _ _ (heq _) (hcomp _ _ (sideHom_mem vt ed P heq _ hey _) (heq _)))

/-- **Support lemma.** If `P` is closed under composition, inverses and `eqToHom`s, and holds for
`ed e` whenever the path meets the open edge `e`, then it holds for `Ψ` of the path. -/
theorem Ψ_map_mem {x y : Y C} (γ : Path x y)
    (hed : ∀ e : cell C 1, (∃ t, (γ t : X) ∈ openCell 1 e) → P (ed e)) :
    P ((Ψ vt ed).map (FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk γ))) := by
  let V : Bool → Set (Y C) := fun b => if b then U C else W C
  obtain ⟨n, t, ht0, htn, -, ht⟩ := γ.exists_monotone_range_subpath_subset (U := V) fun s => by
    have hs := interior_U_union_interior_W (C := C) ▸ mem_univ (γ s)
    rcases hs with hs | hs
    · exact ⟨true, γ.continuous.continuousAt.preimage_mem_nhds (mem_interior_iff_mem_nhds.mp hs)⟩
    · exact ⟨false, γ.continuous.continuousAt.preimage_mem_nhds (mem_interior_iff_mem_nhds.mp hs)⟩
  have hpieces : ∀ k : Fin n, P ((Ψ vt ed).map (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk (γ.subpath (t k.castSucc) (t k.succ))))) := by
    intro k
    obtain ⟨i, hi⟩ := ht k
    refine Ψ_map_mem_piece vt ed P hcomp hinv heq _ ?_ fun e ⟨s, hs⟩ => hed e ?_
    · cases i
      · exact Or.inr hi
      · exact Or.inl hi
    · obtain ⟨u, -, hu⟩ := (Path.range_subpath γ _ _ ▸ mem_range_self s :
        (γ.subpath (t k.castSucc) (t k.succ)) s ∈ γ '' _)
      exact ⟨u, hu ▸ hs⟩
  have key : ∀ k (hk : k ≤ n), P ((Ψ vt ed).map (FundamentalGroupoid.fromPath
      (Path.Homotopic.Quotient.mk (γ.subpath (t 0) (t ⟨k, by omega⟩))))) := by
    intro k
    induction k with
    | zero =>
      intro hk
      have h0 : (⟨0, by omega⟩ : Fin (n + 1)) = 0 := Fin.mk_zero
      rw [h0, Path.subpath_self]
      have : FundamentalGroupoid.fromPath (Path.Homotopic.Quotient.mk (Path.refl (γ (t 0)))) =
          𝟙 (FundamentalGroupoid.mk (γ (t 0))) := rfl
      rw [this, CategoryTheory.Functor.map_id]
      exact heq rfl
    | succ k ih =>
      intro hk
      have h := hcomp _ _ (ih (by omega)) (hpieces ⟨k, by omega⟩)
      rw [← Functor.map_comp, ← fromPath_mk_trans] at h
      have hh := Path.Homotopic.Quotient.eq.2
        (Path.Homotopic.subpath_trans_subpath γ (t 0) (t ⟨k, by omega⟩) (t ⟨k + 1, by omega⟩))
      rw [← hh]
      exact h
  have hfin := key n le_rfl
  have hγ : ∀ (a b : unitInterval) (ha : a = 0) (hb : b = 1),
      γ = (γ.subpath a b).cast (by simp [ha]) (by simp [hb]) := by
    rintro _ _ rfl rfl
    rw [Path.subpath_zero_one]
    rfl
  have hlast : (⟨n, by omega⟩ : Fin (n + 1)) = Fin.last n := rfl
  rw [hlast] at hfin
  rw [hγ _ _ ht0 htn, Path.Homotopic.Quotient.mk_cast, map_fromPath_cast]
  exact hcomp _ _ (heq _) (hcomp _ _ hfin (heq _))

end Support

end CDCompact.Bridge.Graph
