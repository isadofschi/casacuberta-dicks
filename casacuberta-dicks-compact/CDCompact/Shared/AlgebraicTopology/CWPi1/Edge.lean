/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CWPi1.OneCell
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.Topology.Clopen
import Mathlib.Tactic.Group

/-!
# Attaching a 1-cell to a path-connected base adds a free generator

Let `C` be a relative CW complex over a path-connected base `D` (in a Hausdorff space) whose only
cell is the `1`-cell `i` (`Topology.RelCWComplex.IsOneCell i`); both ends of the cell lie in `D`.
Then
```
π₁(D, y) ∗ ℤ ≃* π₁(C, y),
```
the first factor mapping by the inclusion, and the generator of `ℤ = FreeGroup Unit` going to the
loop `δa ⬝ e ⬝ δb⁻¹` (`IsOneCell.edgeLoop`), where `e` is the cell from its end `aD = map (-1)` to
its end `bD = map 1` and `δa`, `δb` are any paths in `D` from `y` to the two ends
(`IsOneCell.edgeMulEquiv`, `IsOneCell.edgeMulEquiv_inl`, `IsOneCell.edgeMulEquiv_inr`).

## Proof

The cover of `C` by `nbhd` (the complement of the inner half of the cell, which retracts onto `D`)
and the open cell has a disconnected overlap: two half-open intervals. Gluing at the level of
fundamental groupoids (`TauCeti.FundamentalGroupoid.glueTwo`) needs no connectedness, and gives a
homomorphism `Ψ : π₁(C, y) →* π₁(D, y) ∗ ℤ`: the retraction on `nbhd`, and on the open cell the
coboundary of the function which is a suitable element `wR` on the half near `bD` and `1`
elsewhere. Both functors factor through the side `Bool` of the overlap, so they agree there.
* `Ψ` is a left inverse of `Φ : π₁(D) ∗ ℤ → π₁(C)`: on `π₁(D)` because the retraction fixes `D`,
  and on the generator by cutting the cell into three intervals; `wR` is chosen so that the
  result is the generator.
* `Φ ∘ Ψ` is conjugation by a fixed element (`FundamentalGroupoid.map_functorHom_glueTwo`): the
  glued functor followed by `Φ` is a conjugation functor, being one on `nbhd` (by naturality of
  the radial deformation) and on the open cell (a direct computation with the characteristic
  map). So `Φ` is surjective.
-/

open CategoryTheory Metric Set Topology unitInterval

noncomputable section

namespace Topology.RelCWComplex.IsOneCell

open FundamentalGroupoid

/-! ### The interval `Fin 1 → ℝ` -/

/-- The point `s` of `Fin 1 → ℝ`. -/
def pt (s : ℝ) : Fin 1 → ℝ := fun _ ↦ s

theorem norm_pt (s : ℝ) : ‖pt s‖ = |s| := by
  change ‖(fun _ : Fin 1 ↦ s)‖ = |s|
  rw [pi_norm_const, Real.norm_eq_abs]

theorem eq_pt (y : Fin 1 → ℝ) : y = pt (y 0) := by
  funext k
  fin_cases k
  rfl

theorem norm_eq_abs_zero (y : Fin 1 → ℝ) : ‖y‖ = |y 0| := by
  conv_lhs => rw [eq_pt y]
  exact norm_pt _

theorem inv_norm_smul_pt_of_neg {c : ℝ} (hc : c < 0) : ‖pt c‖⁻¹ • pt c = pt (-1) := by
  rw [norm_pt, abs_of_neg hc]
  funext k
  simp only [pt, Pi.smul_apply, smul_eq_mul]
  rw [inv_mul_eq_div, div_neg, div_self hc.ne]

theorem inv_norm_smul_pt_of_pos {c : ℝ} (hc : 0 < c) : ‖pt c‖⁻¹ • pt c = pt 1 := by
  rw [norm_pt, abs_of_pos hc]
  funext k
  simp only [pt, Pi.smul_apply, smul_eq_mul]
  exact inv_mul_cancel₀ hc.ne'

/-- The straight path from `pt s` to `pt t`. -/
def segPath (s t : ℝ) : Path (pt s) (pt t) where
  toFun u := fun _ ↦ (1 - (u : ℝ)) * s + u * t
  continuous_toFun := continuous_pi fun _ ↦ by fun_prop
  source' := by funext; simp [pt]
  target' := by funext; simp [pt]

theorem segPath_apply (s t : ℝ) (u : I) : segPath s t u = pt ((1 - (u : ℝ)) * s + u * t) := rfl

theorem segPath_mem_Icc {s t : ℝ} (hst : s ≤ t) (u : I) :
    (1 - (u : ℝ)) * s + u * t ∈ Icc s t := by
  have h0 := u.2.1
  have h1 := u.2.2
  constructor <;> nlinarith

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]
  {i : cell C 1} (h : IsOneCell i)

/-! ### The ends of the cell and the edge loop -/

/-- The end `map (pt s)`, `|s| = 1`, of the cell, as a point of `D`. -/
def endPt (s : ℝ) (hs : |s| = 1) : D :=
  ⟨h.charMap (pt s), by
    rw [h.coe_charMap_of_norm_le (by rw [norm_pt, hs])]
    exact h.map_mem_base_of_norm_eq_one (by rw [norm_pt, hs])⟩

/-- The end `map (-1)` of the cell. -/
def aD : D := h.endPt (-1) (by norm_num)

/-- The end `map 1` of the cell. -/
def bD : D := h.endPt 1 (by norm_num)

/-- The cell, as a path in `C` from `aD` to `bD`. -/
def edgePath : Path (h.baseIncl h.aD) (h.baseIncl h.bD) :=
  (segPath (-1) 1).map h.charMap.continuous

theorem pathHom_edgePath : pathHom h.edgePath = h.charHom (pt (-1)) (pt 1) :=
  h.pathHom_map_charMap _

variable {y : D}

/-- The loop `δa ⬝ e ⬝ δb⁻¹` through the cell `e`, closed up by paths `δa`, `δb` in `D` from `y`
to the ends of the cell. -/
def edgeLoop (δa : Path y h.aD) (δb : Path y h.bD) : FundamentalGroup C (h.baseIncl y) :=
  FundamentalGroup.fromPath (pathHom (((δa.map h.baseIncl.continuous).trans h.edgePath).trans
    (δb.map h.baseIncl.continuous).symm))

theorem edgeLoop_eq (δa : Path y h.aD) (δb : Path y h.bD) :
    h.edgeLoop δa δb = End.of ((FundamentalGroupoid.map h.baseIncl).map (pathHom δa) ≫
      h.charHom (pt (-1)) (pt 1) ≫
        Groupoid.inv ((FundamentalGroupoid.map h.baseIncl).map (pathHom δb))) := by
  rw [← pathHom_edgePath]
  ext
  change pathHom (((δa.map h.baseIncl.continuous).trans h.edgePath).trans
    (δb.map h.baseIncl.continuous).symm) =
    pathHom (δa.map h.baseIncl.continuous) ≫ pathHom h.edgePath ≫
      pathHom (δb.map h.baseIncl.continuous).symm
  rw [← Category.assoc]
  rfl

/-! ### The two sides of the overlap -/

theorem half_le_abs_cellCoord (u : ↥(h.nbhd ∩ h.cellSet)) :
    (2 : ℝ)⁻¹ ≤ |h.cellCoord ⟨u.1, u.2.2⟩ 0| := by
  rw [← norm_eq_abs_zero]
  exact h.le_norm_cellCoord u.2.1

/-- The side of a point of the overlap: `true` near `bD`, `false` near `aD`. -/
def side : C(↥(h.nbhd ∩ h.cellSet), Bool) where
  toFun := Set.boolIndicator {u | 0 < h.cellCoord ⟨u.1, u.2.2⟩ 0}
  continuous_toFun := by
    rw [continuous_boolIndicator_iff_isClopen]
    have hc : Continuous fun u : ↥(h.nbhd ∩ h.cellSet) ↦ h.cellCoord ⟨u.1, u.2.2⟩ 0 :=
      (continuous_apply 0).comp (h.continuous_cellCoord.comp
        (continuous_subtype_val.subtype_mk _))
    refine ⟨?_, isOpen_lt continuous_const hc⟩
    have e : {u : ↥(h.nbhd ∩ h.cellSet) | 0 < h.cellCoord ⟨u.1, u.2.2⟩ 0} =
        {u | 0 ≤ h.cellCoord ⟨u.1, u.2.2⟩ 0} := by
      ext u
      simp only [mem_setOf_eq]
      refine ⟨le_of_lt, fun h0 ↦ lt_of_le_of_ne h0 fun he ↦ ?_⟩
      have := h.half_le_abs_cellCoord u
      rw [← he, abs_zero] at this
      norm_num at this
    rw [e]
    exact isClosed_le continuous_const hc

theorem side_eq_true_iff (u : ↥(h.nbhd ∩ h.cellSet)) :
    h.side u = true ↔ 0 < h.cellCoord ⟨u.1, u.2.2⟩ 0 := by
  change Set.boolIndicator _ u = true ↔ _
  rw [Set.boolIndicator]
  split_ifs with hu <;> simpa using hu

/-- The ends of the cell, indexed by the sides. -/
def endpt : C(Bool, D) := ⟨fun s ↦ if s then h.bD else h.aD, continuous_of_discreteTopology⟩

theorem retr_comp_inclusion :
    h.retr.comp (ContinuousMap.inclusion inter_subset_left) = h.endpt.comp h.side := by
  ext u
  let b : h.cellSet := ⟨u.1, u.2.2⟩
  have hb : h.charMap (h.cellCoord b) = u.1 := h.charMap_cellCoord b
  have e1 : h.deform (1, u.1) = h.charMap (‖h.cellCoord b‖⁻¹ • h.cellCoord b) := by
    calc h.deform (1, u.1) = h.deform (1, h.charMap (h.cellCoord b)) := by rw [hb]
      _ = _ := by
        rw [h.deform_charMap 1 (h.norm_cellCoord_lt b).le,
          TauCeti.radialPush_one_of_le_norm (by norm_num) (h.le_norm_cellCoord u.2.1)]
  change (h.deform (1, u.1) : X) = ((if h.side u then h.bD else h.aD : D) : X)
  rw [e1, eq_pt (h.cellCoord b)]
  by_cases hc : 0 < h.cellCoord b 0
  · rw [inv_norm_smul_pt_of_pos hc, if_pos ((h.side_eq_true_iff u).2 hc)]
    rfl
  · have hc' : h.cellCoord b 0 < 0 := by
      refine lt_of_le_of_ne (not_lt.1 hc) fun he ↦ ?_
      have := h.half_le_abs_cellCoord u
      rw [show h.cellCoord ⟨u.1, u.2.2⟩ 0 = 0 from he, abs_zero] at this
      norm_num at this
    rw [inv_norm_smul_pt_of_neg hc', if_neg (by rw [h.side_eq_true_iff u]; exact hc)]
    rfl

/-! ### The glued left inverse -/

section Glue

variable [PathConnectedSpace D] (δa : Path y h.aD) (δb : Path y h.bD)

/-- The free product `π₁(D, y) ∗ ℤ`. -/
abbrev Pi1Free (y : D) : Type _ := Monoid.Coprod (FundamentalGroup D y) (FreeGroup Unit)

/-- The conjugation functor on `Π(D)`, into `π₁(D, y) ∗ ℤ`. -/
abbrev conjE : FundamentalGroupoid D ⥤ SingleObj (Pi1Free y) :=
  conjFunctor y (basePaths y) Monoid.Coprod.inl

theorem conjE_map {a b : FundamentalGroupoid D} (p : a ⟶ b) :
    (conjE (y := y)).map p = Monoid.Coprod.inl
      (End.of (pathHom (basePaths y a.as) ≫ p ≫ Groupoid.inv (pathHom (basePaths y b.as)))) :=
  rfl

theorem conjE_map_of_base {d : D} (p : FundamentalGroupoid.mk y ⟶ FundamentalGroupoid.mk d) :
    (conjE (y := y)).map p =
      Monoid.Coprod.inl (End.of (p ≫ Groupoid.inv (pathHom (basePaths y d)))) := by
  rw [conjE, conjFunctor_map]
  congr 2
  simp only [basePaths_self]
  exact Category.id_comp _

/-- The class `δa ⬝ (basePaths aD)⁻¹`. -/
def βa : FundamentalGroup D y := End.of (pathHom δa ≫ Groupoid.inv (pathHom (basePaths y h.aD)))

/-- The class `δb ⬝ (basePaths bD)⁻¹`. -/
def βb : FundamentalGroup D y := End.of (pathHom δb ≫ Groupoid.inv (pathHom (basePaths y h.bD)))

/-- The value of the coboundary on the side of `bD`. -/
def wR : Pi1Free y :=
  Monoid.Coprod.inl (h.βa δa) * (Monoid.Coprod.inr (FreeGroup.of ()))⁻¹ *
    (Monoid.Coprod.inl (h.βb δb))⁻¹

open Classical in
/-- The function on the open cell: `wR` on the outer half near `bD`, `1` elsewhere. -/
def cellFun (b : h.cellSet) : Pi1Free y :=
  if (2 : ℝ)⁻¹ ≤ h.cellCoord b 0 then h.wR δa δb else 1

open Classical in
theorem cellFun_comp_inclusion :
    h.cellFun δa δb ∘ ContinuousMap.inclusion inter_subset_right =
      (fun s : Bool ↦ if s then h.wR δa δb else 1) ∘ h.side := by
  funext u
  have habs := h.half_le_abs_cellCoord u
  change (if (2 : ℝ)⁻¹ ≤ h.cellCoord ⟨u.1, u.2.2⟩ 0 then h.wR δa δb else 1) =
    (if h.side u then h.wR δa δb else 1)
  by_cases hc : 0 < h.cellCoord ⟨u.1, u.2.2⟩ 0
  · have h2 : (2 : ℝ)⁻¹ ≤ h.cellCoord ⟨u.1, u.2.2⟩ 0 := by rwa [abs_of_pos hc] at habs
    rw [if_pos h2, if_pos ((h.side_eq_true_iff u).2 hc)]
  · have h2 : ¬ (2 : ℝ)⁻¹ ≤ h.cellCoord ⟨u.1, u.2.2⟩ 0 :=
      fun h2 ↦ hc (lt_of_lt_of_le (by norm_num) h2)
    have hs : ¬ h.side u = true := by rw [h.side_eq_true_iff u]; exact hc
    rw [if_neg h2, if_neg hs]

theorem agree :
    FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_left) ⋙
        FundamentalGroupoid.map h.retr ⋙ conjE (y := y) =
      FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_right) ⋙
        coboundary (h.cellFun δa δb) := by
  rw [← Functor.assoc, ← FundamentalGroupoid.map_comp, retr_comp_inclusion,
    FundamentalGroupoid.map_comp, Functor.assoc, map_comp_coboundary, cellFun_comp_inclusion,
    ← map_comp_coboundary]
  exact congrArg (FundamentalGroupoid.map h.side ⋙ ·) (functor_eq_of_discrete _ _)

/-- The glued functor on the fundamental groupoid of `C`. -/
def glued : FundamentalGroupoid C ⥤ SingleObj (Pi1Free y) :=
  TauCeti.FundamentalGroupoid.glueTwo h.interior_nbhd_union_interior_cellSet
    (FundamentalGroupoid.map h.retr ⋙ conjE (y := y)) (coboundary (h.cellFun δa δb))
    (h.agree δa δb)

/-- The left inverse `π₁(C, y) →* π₁(D, y) ∗ ℤ`. -/
def leftInv : FundamentalGroup C (h.baseIncl y) →* Pi1Free y :=
  functorHom (h.glued δa δb) (h.baseIncl y)

theorem glued_map_baseIncl {d d' : D}
    (p : FundamentalGroupoid.mk d ⟶ FundamentalGroupoid.mk d') :
    (h.glued δa δb).map ((FundamentalGroupoid.map h.baseIncl).map p) = (conjE (y := y)).map p := by
  have e1 : (h.glued δa δb).map ((FundamentalGroupoid.map h.baseIncl).map p) =
      (h.glued δa δb).map ((FundamentalGroupoid.map (ContinuousMap.subtypeVal h.nbhd)).map
        ((FundamentalGroupoid.map h.baseInclNbhd).map p)) := by
    obtain ⟨q, rfl⟩ := Quotient.exists_rep p
    rfl
  have e2 : FundamentalGroupoid.map h.baseInclNbhd ⋙ FundamentalGroupoid.map h.retr ⋙
      conjE (y := y) = conjE := by
    rw [← Functor.assoc, ← FundamentalGroupoid.map_comp, retr_comp_baseInclNbhd,
      FundamentalGroupoid.map_id, Functor.id_comp]
  have h2 := Functor.congr_hom e2 p
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id, Functor.comp_map] at h2
  rw [e1]
  unfold glued
  rw [glueTwo_map_left, Functor.comp_map, h2]

theorem leftInv_map (g : FundamentalGroup D y) :
    h.leftInv δa δb (FundamentalGroup.map h.baseIncl y g) = Monoid.Coprod.inl g := by
  change (h.glued δa δb).map ((FundamentalGroupoid.map h.baseIncl).map g.asHom) = _
  rw [glued_map_baseIncl]
  exact conjFunctor_map_of_refl y (basePaths y) _ (basePaths_self y) g

/-- A piece of the cell on which the retraction is constant contributes nothing. -/
theorem glued_map_charHom_of_const {s t : ℝ} (hst : s ≤ t) (hs : -1 ≤ s) (ht : t ≤ 1)
    (hpos : (2 : ℝ)⁻¹ ≤ s ∨ t ≤ -2⁻¹) :
    (h.glued δa δb).map (h.charHom (pt s) (pt t)) = (1 : Pi1Free y) := by
  have hmem : ∀ u : I, ‖pt ((1 - (u : ℝ)) * s + u * t)‖ ≤ 1 ∧
      (2 : ℝ)⁻¹ ≤ ‖pt ((1 - (u : ℝ)) * s + u * t)‖ := by
    intro u
    obtain ⟨h1, h2⟩ := segPath_mem_Icc hst u
    rw [norm_pt]
    constructor
    · rw [abs_le]; constructor <;> linarith
    · rcases hpos with hp | hp
      · rw [abs_of_pos (by linarith)]; linarith
      · rw [abs_of_neg (by linarith)]; linarith
  let e := (segPath s t).map h.charMap.continuous
  have he : ∀ u, e u ∈ h.nbhd := fun u ↦ h.charMap_mem_nbhd (hmem u).1 (hmem u).2
  -- The retraction of the piece is constant.
  obtain ⟨c, hc⟩ : ∃ c : D, ∀ u, h.retr ⟨e u, he u⟩ = c := by
    rcases hpos with hp | hp
    · refine ⟨h.bD, fun u ↦ Subtype.ext ?_⟩
      have := h.baseIncl_retr_charMap (hmem u).1 (hmem u).2
      rw [inv_norm_smul_pt_of_pos (by have := (segPath_mem_Icc hst u).1; linarith)] at this
      exact congrArg (Subtype.val : C → X) this
    · refine ⟨h.aD, fun u ↦ Subtype.ext ?_⟩
      have := h.baseIncl_retr_charMap (hmem u).1 (hmem u).2
      rw [inv_norm_smul_pt_of_neg (by have := (segPath_mem_Icc hst u).2; linarith)] at this
      exact congrArg (Subtype.val : C → X) this
  rw [← h.pathHom_map_charMap (segPath s t)]
  change (h.glued δa δb).map ((FundamentalGroupoid.map (ContinuousMap.subtypeVal h.nbhd)).map
    (pathHom (pathIn e he))) = (1 : Pi1Free y)
  unfold glued
  rw [glueTwo_map_left, Functor.comp_map]
  change (conjE (y := y)).map (pathHom ((pathIn e he).map h.retr.continuous)) = (1 : Pi1Free y)
  rw [pathHom_eq_eqToHom_of_forall_eq _ c fun u ↦ hc u]
  refine (conjE_map _).trans ?_
  rw [pathHom_comp_eqToHom_comp_inv]
  show (Monoid.Coprod.inl (End.of (𝟙 _)) : Pi1Free y) = 1
  exact map_one _

theorem norm_pt_neg_three_quarters : ‖pt (-(3 / 4))‖ < 1 := by rw [norm_pt]; norm_num

theorem norm_pt_three_quarters : ‖pt (3 / 4)‖ < 1 := by rw [norm_pt]; norm_num

theorem glued_map_charHom_middle_eq :
    (h.glued δa δb).map (h.charHom (pt (-(3 / 4))) (pt (3 / 4))) =
      (h.cellFun δa δb ⟨h.charMap (pt (3 / 4)), h.charMap_mem_cellSet norm_pt_three_quarters⟩)⁻¹ *
        h.cellFun δa δb
          ⟨h.charMap (pt (-(3 / 4))), h.charMap_mem_cellSet norm_pt_neg_three_quarters⟩ := by
  have hmem : ∀ u : I, ‖pt ((1 - (u : ℝ)) * (-(3 / 4)) + u * (3 / 4))‖ < 1 := by
    intro u
    obtain ⟨h1, h2⟩ := segPath_mem_Icc (s := -(3 / 4)) (t := 3 / 4) (by norm_num) u
    rw [norm_pt, abs_lt]
    constructor <;> linarith
  let e := (segPath (-(3 / 4)) (3 / 4)).map h.charMap.continuous
  have he : ∀ u, e u ∈ h.cellSet := fun u ↦ h.charMap_mem_cellSet (hmem u)
  rw [← h.pathHom_map_charMap (segPath _ _)]
  change (h.glued δa δb).map ((FundamentalGroupoid.map (ContinuousMap.subtypeVal h.cellSet)).map
    (pathHom (pathIn e he))) = _
  unfold glued
  -- `rewrite`, not `rw`: closing this goal by `rfl` is very expensive for the kernel.
  rewrite [glueTwo_map_right, coboundary_map]
  exact congrArg₂ (fun a b ↦ a⁻¹ * b) (congrArg _ (Subtype.ext rfl)) (congrArg _ (Subtype.ext rfl))

theorem cellFun_middle :
    (h.cellFun δa δb ⟨h.charMap (pt (3 / 4)), h.charMap_mem_cellSet norm_pt_three_quarters⟩)⁻¹ *
        h.cellFun δa δb
          ⟨h.charMap (pt (-(3 / 4))), h.charMap_mem_cellSet norm_pt_neg_three_quarters⟩ =
      (h.wR δa δb)⁻¹ := by
  have v0 : h.cellFun δa δb
      ⟨h.charMap (pt (-(3 / 4))), h.charMap_mem_cellSet norm_pt_neg_three_quarters⟩ = 1 := by
    unfold cellFun
    rw [h.cellCoord_charMap norm_pt_neg_three_quarters, if_neg]
    simp only [pt]
    norm_num
  have v1 : h.cellFun δa δb
      ⟨h.charMap (pt (3 / 4)), h.charMap_mem_cellSet norm_pt_three_quarters⟩ = h.wR δa δb := by
    unfold cellFun
    rw [h.cellCoord_charMap norm_pt_three_quarters, if_pos]
    simp only [pt]
    norm_num
  rw [v0, v1, mul_one]

theorem glued_map_charHom_middle :
    (h.glued δa δb).map (h.charHom (pt (-(3 / 4))) (pt (3 / 4))) = (h.wR δa δb)⁻¹ :=
  (h.glued_map_charHom_middle_eq δa δb).trans (h.cellFun_middle δa δb)

theorem glued_map_charHom_edge :
    (h.glued δa δb).map (h.charHom (pt (-1)) (pt 1)) = (h.wR δa δb)⁻¹ := by
  rw [← h.charHom_comp (pt (-1)) (pt (-(3 / 4))) (pt 1),
    ← h.charHom_comp (pt (-(3 / 4))) (pt (3 / 4)) (pt 1), Functor.map_comp, Functor.map_comp,
    h.glued_map_charHom_of_const δa δb (s := -1) (t := -(3 / 4)) (by norm_num) (by norm_num)
      (by norm_num) (.inr (by norm_num)),
    h.glued_map_charHom_of_const δa δb (s := 3 / 4) (t := 1) (by norm_num) (by norm_num)
      (by norm_num) (.inl (by norm_num)),
    glued_map_charHom_middle]
  simp only [SingleObj.comp_as_mul, one_mul, mul_one]

theorem leftInv_edgeLoop :
    h.leftInv δa δb (h.edgeLoop δa δb) = Monoid.Coprod.inr (FreeGroup.of ()) := by
  rw [edgeLoop_eq]
  set G := h.glued δa δb
  let X : FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (h.charMap (pt (-1))) :=
    (FundamentalGroupoid.map h.baseIncl).map (pathHom δa)
  let Y : FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (h.charMap (pt 1)) :=
    (FundamentalGroupoid.map h.baseIncl).map (pathHom δb)
  let ch := h.charHom (pt (-1)) (pt 1)
  have hX : (G.map X : Pi1Free y) = Monoid.Coprod.inl (h.βa δa) := by
    change G.map ((FundamentalGroupoid.map h.baseIncl).map (pathHom δa)) = _
    rw [glued_map_baseIncl, conjE_map_of_base]; rfl
  have hY : (G.map Y : Pi1Free y) = Monoid.Coprod.inl (h.βb δb) := by
    change G.map ((FundamentalGroupoid.map h.baseIncl).map (pathHom δb)) = _
    rw [glued_map_baseIncl, conjE_map_of_base]; rfl
  have hch : (G.map ch : Pi1Free y) = (h.wR δa δb)⁻¹ := h.glued_map_charHom_edge δa δb
  have hsplit : (G.map (X ≫ ch ≫ Groupoid.inv Y) : Pi1Free y) =
      Inv.inv (α := Pi1Free y) (G.map Y) * G.map ch * G.map X := by
    rw [Functor.map_comp, Functor.map_comp, map_groupoidInv, SingleObj.comp_as_mul,
      SingleObj.comp_as_mul]
  change (G.map (X ≫ ch ≫ Groupoid.inv Y) : Pi1Free y) = _
  rw [hsplit, hX, hY, hch]
  simp only [wR]
  group

/-- The homomorphism `π₁(D, y) ∗ ℤ →* π₁(C, y)`. -/
def edgeHom : Pi1Free y →* FundamentalGroup C (h.baseIncl y) :=
  Monoid.Coprod.lift (FundamentalGroup.map h.baseIncl y) (FreeGroup.lift fun _ ↦ h.edgeLoop δa δb)

theorem leftInv_comp_edgeHom : (h.leftInv δa δb).comp (h.edgeHom δa δb) = MonoidHom.id _ := by
  apply Monoid.Coprod.hom_ext
  · refine MonoidHom.ext fun g ↦ ?_
    simp [edgeHom, leftInv_map]
  · apply FreeGroup.ext_hom
    intro a
    simp [edgeHom, leftInv_edgeLoop]

end Glue

end Topology.RelCWComplex.IsOneCell

end
