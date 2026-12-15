/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.Topology.CWComplex.Classical.Skeleton.Neighborhood
import TauCeti.Topology.CWComplex.Classical.OpenCells
import Mathlib.Analysis.Convex.Contractible
import Mathlib.AlgebraicTopology.FundamentalGroupoid.SimplyConnected
import CDCompact.Shared.AlgebraicTopology.CWPi1.GroupoidGlue

/-!
# Relative CW complexes with a single cell

A relative CW complex `C` over `D` *has the single cell* `i : cell C n`
(`Topology.RelCWComplex.IsOneCell i`) if `i` is its only cell. Then `C = D ∪ openCell n i`, the
`(n-1)`-skeleton is `D` and the `n`-skeleton is `C`. This file packages, on the space `C` itself,
the data used to compute `π₁(C)` from `π₁(D)` by gluing:

* `IsOneCell.nbhd`: `C` minus the inner half of the open cell, a neighbourhood of `D`;
* `IsOneCell.cellSet`: the open cell, an open subset of `C`;
* their interiors cover `C` (`IsOneCell.interior_nbhd_union_interior_cellSet`);
* `IsOneCell.deform`: the radial deformation of `C`, which fixes `D`, keeps `nbhd` inside itself
  and ends with a retraction `IsOneCell.retr : nbhd → D`;
* `IsOneCell.retrHomotopy`: the homotopy in `C` from the inclusion of `nbhd` to the retraction;
* `IsOneCell.charMap`: the characteristic map of the cell, extended radially to all of
  `Fin n → ℝ`, as a map into `C`. Images of homotopic-rel-endpoints paths agree
  (`IsOneCell.charMap_homotopic`), because `Fin n → ℝ` is simply connected.

All of this comes from TauCeti's skeletal neighbourhoods `TauCeti.skeletonNeighborhood` and
their deformation `TauCeti.skeletonNeighborhoodHomotopy`, applied to the single cell.
-/

open Metric Set Topology unitInterval

namespace Topology.RelCWComplex

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]

/-- `C` is obtained from `D` by attaching the single `n`-cell `i`: there are no other cells. -/
structure IsOneCell {n : ℕ} (i : cell C n) : Prop where
  isEmpty_cell : ∀ m, m ≠ n → IsEmpty (cell C m)
  eq_cell : ∀ j : cell C n, j = i

namespace IsOneCell

variable {n : ℕ} {i : cell C n} (h : IsOneCell i)
include h

theorem coe_skeletonLT_self : (skeletonLT C n : Set X) = D := by
  rw [coe_skeletonLT]
  refine union_eq_left.2 (iUnion₂_subset fun m hm ↦ ?_)
  have : IsEmpty (cell C m) := h.isEmpty_cell m (by rintro rfl; exact lt_irrefl _ hm)
  simp

omit [T2Space X] in
theorem base_subset : D ⊆ C := base_subset_complex

theorem mem_base_or_mem_openCell {x : X} (hx : x ∈ C) : x ∈ D ∨ x ∈ openCell n i := by
  rw [← union_iUnion_openCell_eq_complex (C := C)] at hx
  rcases hx with hx | hx
  · exact .inl hx
  · obtain ⟨m, hm⟩ := mem_iUnion.1 hx
    obtain ⟨j, hj⟩ := mem_iUnion.1 hm
    by_cases hmn : m = n
    · subst hmn
      exact .inr (h.eq_cell j ▸ hj)
    · have : IsEmpty (cell C m) := h.isEmpty_cell m hmn
      exact isEmptyElim j

theorem coe_skeletonLT_succ : (skeletonLT C ((n + 1 : ℕ) : ℕ∞) : Set X) = C := by
  refine subset_antisymm (skeletonLT C _).subset_complex fun x hx ↦ ?_
  rcases h.mem_base_or_mem_openCell hx with hx | hx
  · exact (skeletonLT C _).base_subset hx
  · have := openCell_subset_skeletonLT (C := C) n i hx
    simpa using this

theorem mem_skeletonLT_succ (x : C) : (x : X) ∈ (skeletonLT C ((n + 1 : ℕ) : ℕ∞) : Set X) := by
  rw [h.coe_skeletonLT_succ]; exact x.2

theorem openCell_subset : openCell n i ⊆ C := openCell_subset_complex n i

theorem map_mem_base_of_norm_eq_one {y : Fin n → ℝ} (hy : ‖y‖ = 1) : map n i y ∈ D := by
  have := cellFrontier_subset_skeletonLT n i ⟨y, mem_sphere_zero_iff_norm.2 hy, rfl⟩
  rwa [h.coe_skeletonLT_self] at this

theorem map_mem_of_norm_le_one {y : Fin n → ℝ} (hy : ‖y‖ ≤ 1) : map n i y ∈ C :=
  closedCell_subset_complex n i ⟨y, mem_closedBall_zero_iff.2 hy, rfl⟩

/-- The skeleton `skeletonLT C (n + 1)` is `C`. -/
def skeletonHomeomorph : (skeletonLT C ((n + 1 : ℕ) : ℕ∞) : Set X) ≃ₜ C :=
  Homeomorph.setCongr h.coe_skeletonLT_succ

/-! ### The radial deformation -/

/-- The radial deformation of `C`, `TauCeti.skeletonNeighborhoodHomotopy` read on `C`. -/
noncomputable def deform : C(I × C, C) :=
  (h.skeletonHomeomorph : C(_, C)).comp
    ((TauCeti.skeletonNeighborhoodHomotopy C n).toContinuousMap.comp
      (ContinuousMap.prodMap (ContinuousMap.id I) (h.skeletonHomeomorph.symm : C(C, _))))

theorem coe_deform (t : I) (x : C) :
    (h.deform (t, x) : X) = (TauCeti.skeletonNeighborhoodHomotopy C n
      (t, ⟨x, h.mem_skeletonLT_succ x⟩) : X) :=
  rfl

@[simp]
theorem deform_zero (x : C) : h.deform (0, x) = x := by
  apply Subtype.ext
  rw [coe_deform]
  exact congrArg Subtype.val
    ((TauCeti.skeletonNeighborhoodHomotopy C n).apply_zero ⟨x, h.mem_skeletonLT_succ x⟩)

theorem deform_of_mem_base (t : I) {x : C} (hx : (x : X) ∈ D) : h.deform (t, x) = x := by
  apply Subtype.ext
  rw [coe_deform, TauCeti.skeletonNeighborhoodHomotopy_apply_of_mem]
  rw [h.coe_skeletonLT_self]; exact hx

theorem coe_deform_map (t : I) {x : C} {y : Fin n → ℝ} (hy : ‖y‖ ≤ 1) (hx : (x : X) = map n i y) :
    (h.deform (t, x) : X) = map n i (TauCeti.radialPush 2⁻¹ t y) := by
  rw [coe_deform, TauCeti.skeletonNeighborhoodHomotopy_map t i hy]
  exact hx

/-! ### The neighbourhood of the base and the open cell -/

omit h in
/-- `C` minus the inner half of the open cell: `TauCeti.skeletonNeighborhood C n` in `C`. -/
noncomputable def nbhd (_ : IsOneCell i) : Set C := Subtype.val ⁻¹' TauCeti.skeletonNeighborhood C n

omit h in
/-- The open cell, as a subset of `C`. -/
def cellSet (_ : IsOneCell i) : Set C := Subtype.val ⁻¹' openCell n i

theorem base_subset_nbhd {x : C} (hx : (x : X) ∈ D) : x ∈ h.nbhd :=
  TauCeti.skeletonLT_subset_skeletonNeighborhood n (h.coe_skeletonLT_self.symm ▸ hx)

theorem map_mem_nbhd_iff {x : C} {y : Fin n → ℝ} (hy : ‖y‖ ≤ 1) (hx : (x : X) = map n i y) :
    x ∈ h.nbhd ↔ (2 : ℝ)⁻¹ ≤ ‖y‖ := by
  rw [nbhd, mem_preimage, hx]
  exact TauCeti.map_mem_skeletonNeighborhood_iff i hy

theorem isOpen_cellSet : IsOpen h.cellSet :=
  TauCeti.isOpen_preimage_val_openCell n h.coe_skeletonLT_succ.symm.subset i

theorem deform_mem_nbhd (t : I) {x : C} (hx : x ∈ h.nbhd) : h.deform (t, x) ∈ h.nbhd := by
  change (h.deform (t, x) : X) ∈ TauCeti.skeletonNeighborhood C n
  rw [coe_deform]
  exact TauCeti.skeletonNeighborhoodHomotopy_mem t _ hx

theorem deform_one_mem_base {x : C} (hx : x ∈ h.nbhd) : (h.deform (1, x) : X) ∈ D := by
  have := TauCeti.skeletonNeighborhoodEndpoint_mem (C := C) (n := n)
    ⟨x, h.mem_skeletonLT_succ x⟩ hx
  rw [h.coe_skeletonLT_self] at this
  exact this

/-- **The interiors of `nbhd` and of the open cell cover `C`.** -/
theorem interior_nbhd_union_interior_cellSet :
    interior h.nbhd ∪ interior h.cellSet = univ := by
  refine eq_univ_of_forall fun x ↦ ?_
  rcases h.mem_base_or_mem_openCell x.2 with hx | hx
  · left
    have hK := TauCeti.isClosed_iUnion_map_closedBall (C := C) n (r := 2⁻¹) (by norm_num)
    refine interior_maximal
      (t := (Subtype.val ⁻¹' (⋃ j : cell C n, map n j '' closedBall 0 2⁻¹ : Set X) : Set C)ᶜ)
      (fun z hz ↦ ?_) (hK.preimage continuous_subtype_val).isOpen_compl ?_
    · refine TauCeti.mem_skeletonNeighborhood.2 ⟨h.mem_skeletonLT_succ z,
        fun j w hw hzw ↦ hz (mem_iUnion.2 ⟨j, w, ?_, hzw⟩)⟩
      exact mem_closedBall_zero_iff.2 hw.le
    · rintro hx'
      obtain ⟨j, w, hw, hxw⟩ := mem_iUnion.1 hx'
      refine (disjointBase n j).notMem_of_mem_left ?_ hx
      rw [← hxw]
      exact ⟨w, mem_ball_zero_iff.2 ((mem_closedBall_zero_iff.1 hw).trans_lt (by norm_num)), rfl⟩
  · right
    rw [h.isOpen_cellSet.interior_eq]
    exact hx

/-! ### The retraction of `nbhd` onto `D` -/

/-- The inclusion of `D` into `C`. -/
def baseIncl : C(D, C) := ContinuousMap.inclusion h.base_subset

/-- The inclusion of `D` into `nbhd`. -/
def baseInclNbhd : C(D, h.nbhd) :=
  ⟨fun d ↦ ⟨h.baseIncl d, h.base_subset_nbhd d.2⟩, by fun_prop⟩

/-- The retraction of `nbhd` onto `D`: the end of the radial deformation. -/
noncomputable def retr : C(h.nbhd, D) :=
  ⟨fun a ↦ ⟨h.deform (1, a), h.deform_one_mem_base a.2⟩, by fun_prop⟩

@[simp]
theorem coe_retr (a : h.nbhd) : (h.retr a : X) = h.deform (1, a) := rfl

theorem retr_baseInclNbhd (d : D) : h.retr (h.baseInclNbhd d) = d := by
  apply Subtype.ext
  rw [coe_retr]
  change ((h.deform (1, h.baseIncl d)) : X) = d
  rw [h.deform_of_mem_base 1 d.2]
  rfl

theorem retr_comp_baseInclNbhd : h.retr.comp h.baseInclNbhd = ContinuousMap.id D :=
  ContinuousMap.ext h.retr_baseInclNbhd

/-- The radial deformation, as a homotopy in `C` from the inclusion of `nbhd` to the
retraction onto `D`. -/
noncomputable def retrHomotopy :
    (ContinuousMap.subtypeVal h.nbhd).Homotopy (h.baseIncl.comp h.retr) where
  toFun p := h.deform (p.1, p.2)
  continuous_toFun := by fun_prop
  map_zero_left a := h.deform_zero a
  map_one_left _ := rfl

@[simp]
theorem retrHomotopy_apply (t : I) (a : h.nbhd) : h.retrHomotopy (t, a) = h.deform (t, a) := rfl

/-! ### The characteristic map -/

/-- The characteristic map of the cell, extended by the radial retraction to `Fin n → ℝ`, as a
map into `C`. -/
noncomputable def charMap : C(Fin n → ℝ, C) :=
  ⟨fun y ↦ ⟨TauCeti.cellRetractMap n i y, by
      rw [TauCeti.cellRetractMap_apply]
      exact h.map_mem_of_norm_le_one
        (mem_closedBall_zero_iff.1 (TauCeti.radialRetraction_mem_closedBall zero_le_one y))⟩,
    by fun_prop⟩

theorem coe_charMap (y : Fin n → ℝ) : (h.charMap y : X) = TauCeti.cellRetractMap n i y := rfl

theorem coe_charMap_of_norm_le {y : Fin n → ℝ} (hy : ‖y‖ ≤ 1) : (h.charMap y : X) = map n i y :=
  TauCeti.cellRetractMap_of_mem n i (mem_closedBall_zero_iff.2 hy)

/-- Images under `charMap` of paths with the same endpoints are homotopic. -/
theorem charMap_homotopic {a b : Fin n → ℝ} (p q : Path a b) :
    (p.map h.charMap.continuous).Homotopic (q.map h.charMap.continuous) :=
  (SimplyConnectedSpace.paths_homotopic p q).map _



/-! ### Coordinates on the open cell -/

/-- The point of the open unit ball corresponding to a point of the open cell. -/
noncomputable def cellCoord (b : h.cellSet) : Fin n → ℝ :=
  ((TauCeti.openCellHomeomorph n i).symm ⟨b.1.1, b.2⟩ : Fin n → ℝ)

theorem continuous_cellCoord : Continuous h.cellCoord := by
  unfold cellCoord
  fun_prop

theorem map_cellCoord (b : h.cellSet) : map n i (h.cellCoord b) = b.1.1 := by
  have := TauCeti.openCellHomeomorph_apply n i ((TauCeti.openCellHomeomorph n i).symm ⟨b.1.1, b.2⟩)
  rw [Homeomorph.apply_symm_apply] at this
  exact this.symm

theorem norm_cellCoord_lt (b : h.cellSet) : ‖h.cellCoord b‖ < 1 :=
  mem_ball_zero_iff.1 ((TauCeti.openCellHomeomorph n i).symm ⟨b.1.1, b.2⟩).2

theorem charMap_cellCoord (b : h.cellSet) : h.charMap (h.cellCoord b) = b.1 :=
  Subtype.ext ((h.coe_charMap_of_norm_le (h.norm_cellCoord_lt b).le).trans (h.map_cellCoord b))

theorem charMap_mem_cellSet {s : Fin n → ℝ} (hs : ‖s‖ < 1) : h.charMap s ∈ h.cellSet := by
  change (h.charMap s : X) ∈ openCell n i
  rw [h.coe_charMap_of_norm_le hs.le]
  exact ⟨s, mem_ball_zero_iff.2 hs, rfl⟩

theorem cellCoord_charMap {s : Fin n → ℝ} (hs : ‖s‖ < 1) :
    h.cellCoord ⟨h.charMap s, h.charMap_mem_cellSet hs⟩ = s := by
  have hinj := (TauCeti.openCellHomeomorph n i).injective
  have h1 : (TauCeti.openCellHomeomorph n i) ⟨s, mem_ball_zero_iff.2 hs⟩ =
      ⟨(h.charMap s : X), h.charMap_mem_cellSet hs⟩ := by
    apply Subtype.ext
    rw [TauCeti.openCellHomeomorph_apply, h.coe_charMap_of_norm_le hs.le]
  unfold cellCoord
  rw [← h1, Homeomorph.symm_apply_apply]

theorem charMap_mem_nbhd {s : Fin n → ℝ} (hs : ‖s‖ ≤ 1) (hs' : (2 : ℝ)⁻¹ ≤ ‖s‖) :
    h.charMap s ∈ h.nbhd :=
  (h.map_mem_nbhd_iff hs (h.coe_charMap_of_norm_le hs)).2 hs'

theorem le_norm_cellCoord {b : h.cellSet} (hb : b.1 ∈ h.nbhd) : (2 : ℝ)⁻¹ ≤ ‖h.cellCoord b‖ :=
  (h.map_mem_nbhd_iff (h.norm_cellCoord_lt b).le (h.map_cellCoord b).symm).1 hb

theorem mem_cellSet_of_notMem_nbhd {x : C} (hx : x ∉ h.nbhd) : x ∈ h.cellSet := by
  rcases h.mem_base_or_mem_openCell x.2 with hD | hc
  · exact absurd (h.base_subset_nbhd hD) hx
  · exact hc

theorem norm_cellCoord_lt_half {b : h.cellSet} (hb : b.1 ∉ h.nbhd) : ‖h.cellCoord b‖ < 2⁻¹ :=
  not_le.1 fun h' ↦ hb ((h.map_mem_nbhd_iff (h.norm_cellCoord_lt b).le
    (h.map_cellCoord b).symm).2 h')

/-- The radial deformation of a point `charMap s` of the closed cell. -/
theorem deform_charMap (t : I) {s : Fin n → ℝ} (hs : ‖s‖ ≤ 1) :
    h.deform (t, h.charMap s) = h.charMap (TauCeti.radialPush 2⁻¹ t s) := by
  apply Subtype.ext
  rw [h.coe_deform_map t hs (h.coe_charMap_of_norm_le hs),
    h.coe_charMap_of_norm_le (TauCeti.norm_radialPush_le_one t hs)]

/-- The retraction of a point `charMap s` of the outer half of the closed cell. -/
theorem baseIncl_retr_charMap {s : Fin n → ℝ} (hs : ‖s‖ ≤ 1) (hs' : (2 : ℝ)⁻¹ ≤ ‖s‖) :
    h.baseIncl (h.retr ⟨h.charMap s, h.charMap_mem_nbhd hs hs'⟩) = h.charMap (‖s‖⁻¹ • s) := by
  change h.deform (1, h.charMap s) = _
  rw [h.deform_charMap 1 hs, TauCeti.radialPush_one_of_le_norm (by norm_num) hs']

/-- The track of the radial deformation of a point of the open cell. -/
theorem retrHomotopy_evalAt_eq (x : h.nbhd) (hx : x.1 ∈ h.cellSet) (t : I) :
    h.retrHomotopy.evalAt x t =
      h.charMap (TauCeti.radialPush 2⁻¹ t (h.cellCoord ⟨x.1, hx⟩)) := by
  change h.deform (t, x.1) = _
  conv_lhs => rw [← h.charMap_cellCoord ⟨x.1, hx⟩]
  exact h.deform_charMap t (h.norm_cellCoord_lt _).le

/-! ### Morphisms of the fundamental groupoid through the characteristic map -/

section CharHom

open CategoryTheory FundamentalGroupoid

/-- The morphism of the fundamental groupoid of `C` from `charMap s` to `charMap s'` given by the
image of any path in `Fin n → ℝ` (they are all homotopic, `IsOneCell.pathHom_map_charMap`). -/
noncomputable def charHom (s s' : Fin n → ℝ) :
    FundamentalGroupoid.mk (h.charMap s) ⟶ FundamentalGroupoid.mk (h.charMap s') :=
  pathHom ((PathConnectedSpace.somePath s s').map h.charMap.continuous)

theorem pathHom_map_charMap {s s' : Fin n → ℝ} (q : Path s s') :
    pathHom (q.map h.charMap.continuous) = h.charHom s s' :=
  Quotient.sound (h.charMap_homotopic _ _)

theorem charHom_comp (s s' s'' : Fin n → ℝ) :
    h.charHom s s' ≫ h.charHom s' s'' = h.charHom s s'' := by
  rw [← h.pathHom_map_charMap ((PathConnectedSpace.somePath s s').trans
    (PathConnectedSpace.somePath s' s''))]
  rw [Path.map_trans]
  rfl

theorem charHom_self (s : Fin n → ℝ) : h.charHom s s = 𝟙 _ := by
  rw [← h.pathHom_map_charMap (Path.refl s)]
  rfl

theorem inv_charHom (s s' : Fin n → ℝ) : Groupoid.inv (h.charHom s s') = h.charHom s' s := by
  rw [← h.pathHom_map_charMap (PathConnectedSpace.somePath s s').symm]
  rfl

theorem charHom_comp_assoc (s s' s'' : Fin n → ℝ) {Y : FundamentalGroupoid C}
    (f : FundamentalGroupoid.mk (h.charMap s'') ⟶ Y) :
    h.charHom s s' ≫ h.charHom s' s'' ≫ f = h.charHom s s'' ≫ f := by
  rw [← Category.assoc, charHom_comp]

/-- A path in `C` which is the image under `charMap` of a map `q : I → Fin n → ℝ` is `charHom`
of the endpoints of `q`, up to the identifications of its endpoints. -/
theorem pathHom_eq_charHom {u v : C} (p : Path u v) (q : C(I, Fin n → ℝ))
    (hp : ∀ t, p t = h.charMap (q t)) :
    pathHom p = eqToHom (congrArg FundamentalGroupoid.mk (p.source.symm.trans (hp 0))) ≫
      h.charHom (q 0) (q 1) ≫
        eqToHom (congrArg FundamentalGroupoid.mk ((hp 1).symm.trans p.target)) := by
  have hu : u = h.charMap (q 0) := p.source.symm.trans (hp 0)
  have hv : v = h.charMap (q 1) := p.target.symm.trans (hp 1)
  subst hu hv
  rw [eqToHom_refl, eqToHom_refl, Category.id_comp, Category.comp_id,
    ← h.pathHom_map_charMap (⟨q, rfl, rfl⟩ : Path (q 0) (q 1))]
  congr 1
  ext t
  exact congrArg Subtype.val (hp t)

theorem pathHom_eq_charHom' {u v : C} (p : Path u v) (q : C(I, Fin n → ℝ)) {s s' : Fin n → ℝ}
    (hs : q 0 = s) (hs' : q 1 = s') (hp : ∀ t, p t = h.charMap (q t)) (hu : u = h.charMap s)
    (hv : v = h.charMap s') :
    pathHom p = eqToHom (congrArg FundamentalGroupoid.mk hu) ≫ h.charHom s s' ≫
      eqToHom (congrArg FundamentalGroupoid.mk hv.symm) := by
  subst hs hs'
  exact h.pathHom_eq_charHom p q hp

theorem charHom_congr {s₁ s₂ s₁' s₂' : Fin n → ℝ} (hs : s₁ = s₂) (hs' : s₁' = s₂') :
    h.charHom s₁ s₁' = eqToHom (by rw [hs]) ≫ h.charHom s₂ s₂' ≫ eqToHom (by rw [hs']) := by
  subst hs hs'
  simp

end CharHom

end IsOneCell

end Topology.RelCWComplex
