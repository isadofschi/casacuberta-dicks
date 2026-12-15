/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CWPi1.OneCell
import CDCompact.Shared.AlgebraicTopology.CWPi1.GroupoidGlue
import TauCeti.AlgebraicTopology.UniversalCover.Circle.FundamentalGroup
import TauCeti.Topology.CWComplex.Classical.Skeleton.Compression
import Mathlib.Analysis.SpecialFunctions.Complex.Circle

/-!
# Attaching a 2-cell kills its attaching loop

Let `C` be a relative CW complex over a path-connected base `D` (in a Hausdorff space) whose only
cell is the `2`-cell `i` (`Topology.RelCWComplex.IsOneCell i`). Then the inclusion `D → C` induces
an isomorphism
```
π₁(D, y) ⧸ ⟨⟨[δ ⬝ ∂i ⬝ δ⁻¹]⟩⟩ ≃* π₁(C, y),
```
where `∂i` is the attaching loop of the cell (`IsOneCell.attachingLoop`: the characteristic map on
the boundary square of `Fin 2 → ℝ`, parametrized by the circle) and `δ` is any path in `D` from
`y` to its basepoint (`IsOneCell.twoCellMulEquiv`, `IsOneCell.twoCellMulEquiv_mk`).

## Proof

* The relator dies in `C`: the attaching loop is the image under the characteristic map of a loop
  in the contractible space `Fin 2 → ℝ`.
* The inclusion is surjective on `π₁`: loops compress into the `1`-skeleton, which is `D`
  (`TauCeti.exists_path_homotopic_skeletonLT`).
* A left inverse `π₁(C, y) →* π₁(D, y) ⧸ N` is glued (`TauCeti.FundamentalGroupoid.glueTwo`) from
  the cover of `C` by `nbhd` (the complement of the inner half of the cell, retracting onto `D`)
  and the open cell. On `nbhd` it is the retraction followed by `π₁(D) → π₁(D) ⧸ N` (through the
  conjugation functor); on the open cell it is the coboundary of a function. They agree on the
  overlap because the retraction of the overlap factors through the attaching map of the circle,
  and every loop in the circle is a power of the generator, which goes into `N`.
-/

open CategoryTheory Metric Set Topology unitInterval

noncomputable section


namespace Topology.RelCWComplex.IsOneCell

open FundamentalGroupoid

/-! ### The circle and the boundary of the square -/

/-- The coordinates of a complex number, as a vector in `Fin 2 → ℝ`. -/
def complexVec (z : ℂ) : Fin 2 → ℝ := ![z.re, z.im]

theorem continuous_complexVec : Continuous complexVec := by
  refine continuous_pi fun k ↦ ?_
  fin_cases k
  · exact Complex.continuous_re
  · exact Complex.continuous_im

/-- The complex number with coordinates `y 0` and `y 1`. -/
def vecComplex (y : Fin 2 → ℝ) : ℂ := (y 0 : ℂ) + (y 1 : ℂ) * Complex.I

theorem continuous_vecComplex : Continuous vecComplex := by
  unfold vecComplex; fun_prop

theorem complexVec_vecComplex (y : Fin 2 → ℝ) : complexVec (vecComplex y) = y := by
  ext k; fin_cases k <;> simp [complexVec, vecComplex]

theorem vecComplex_ne_zero {y : Fin 2 → ℝ} (hy : y ≠ 0) : vecComplex y ≠ 0 := by
  intro h0
  apply hy
  rw [← complexVec_vecComplex y, h0]
  ext k; fin_cases k <;> simp [complexVec]

theorem complexVec_ne_zero (w : Circle) : complexVec (w : ℂ) ≠ 0 := by
  intro h0
  have h1 : (w : ℂ) = 0 := by
    apply Complex.ext
    · simpa [complexVec] using congrFun h0 0
    · simpa [complexVec] using congrFun h0 1
  simp at h1

theorem complexVec_smul (a : ℝ) (z : ℂ) : complexVec ((a : ℂ) * z) = a • complexVec z := by
  ext k; fin_cases k <;> simp [complexVec]

/-- The circle mapped radially onto the unit sphere `{‖y‖ = 1}` of `Fin 2 → ℝ` (a square, for
the sup norm). -/
noncomputable def circleToSphere : C(Circle, Fin 2 → ℝ) where
  toFun w := ‖complexVec w‖⁻¹ • complexVec w
  continuous_toFun := by
    have hc : Continuous fun w : Circle ↦ complexVec w :=
      continuous_complexVec.comp continuous_subtype_val
    exact ((continuous_norm.comp hc).inv₀ fun w ↦ norm_ne_zero_iff.2 (complexVec_ne_zero w)).smul
      hc

theorem norm_circleToSphere (w : Circle) : ‖circleToSphere w‖ = 1 := by
  change ‖‖complexVec w‖⁻¹ • complexVec w‖ = 1
  rw [norm_smul, norm_inv, norm_norm, inv_mul_cancel₀ (norm_ne_zero_iff.2 (complexVec_ne_zero w))]

/-- The direction of a nonzero vector of `Fin 2 → ℝ`, as a point of the circle. -/
noncomputable def dir (y : Fin 2 → ℝ) (hy : y ≠ 0) : Circle :=
  ⟨vecComplex y / ‖vecComplex y‖, by
    simp [Submonoid.unitSphere, vecComplex_ne_zero hy]⟩

theorem coe_dir (y : Fin 2 → ℝ) (hy : y ≠ 0) :
    (dir y hy : ℂ) = vecComplex y / ‖vecComplex y‖ := rfl

theorem circleToSphere_dir (y : Fin 2 → ℝ) (hy : y ≠ 0) :
    circleToSphere (dir y hy) = ‖y‖⁻¹ • y := by
  have hz : ‖vecComplex y‖ ≠ 0 := norm_ne_zero_iff.2 (vecComplex_ne_zero hy)
  have hv : complexVec (dir y hy : ℂ) = ‖vecComplex y‖⁻¹ • y := by
    rw [coe_dir, div_eq_inv_mul, ← Complex.ofReal_inv, complexVec_smul, complexVec_vecComplex]
  change ‖complexVec (dir y hy : ℂ)‖⁻¹ • complexVec (dir y hy : ℂ) = _
  rw [hv, norm_smul, norm_inv, norm_norm, smul_smul]
  congr 1
  field_simp

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]
  {i : cell C 2} (h : IsOneCell i)

/-! ### The attaching map -/

/-- The attaching map of the `2`-cell, read on the circle: a map into `D`. -/
noncomputable def attach : C(Circle, D) :=
  ⟨fun w ↦ ⟨h.charMap (circleToSphere w), by
      rw [h.coe_charMap_of_norm_le (norm_circleToSphere w).le]
      exact h.map_mem_base_of_norm_eq_one (norm_circleToSphere w)⟩, by fun_prop⟩

theorem baseIncl_comp_attach : h.baseIncl.comp h.attach = h.charMap.comp circleToSphere := rfl

/-- The attaching loop of the `2`-cell, based at `attach 1`. -/
noncomputable def attachingLoop : Path (h.attach 1) (h.attach 1) :=
  Circle.expLoop.map h.attach.continuous

/-- The relator of the `2`-cell at `y`: the class of the attaching loop conjugated by a path `δ`
in `D` from `y` to `attach 1`, that is of `δ ⬝ attachingLoop ⬝ δ⁻¹`. -/
noncomputable def relator {y : D} (δ : Path y (h.attach 1)) : FundamentalGroup D y :=
  FundamentalGroup.fromPath (pathHom ((δ.trans h.attachingLoop).trans δ.symm))

theorem relator_eq {y : D} (δ : Path y (h.attach 1)) :
    h.relator δ = End.of (pathHom δ ≫ pathHom h.attachingLoop ≫ Groupoid.inv (pathHom δ)) := by
  ext
  change pathHom ((δ.trans h.attachingLoop).trans δ.symm) =
    pathHom δ ≫ pathHom h.attachingLoop ≫ pathHom δ.symm
  rw [← Category.assoc]
  rfl

/-- The attaching loop is nullhomotopic in `C`. -/
theorem map_attachingLoop :
    (FundamentalGroupoid.map h.baseIncl).map (pathHom h.attachingLoop) = 𝟙 _ := by
  change pathHom (h.attachingLoop.map h.baseIncl.continuous) = _
  have e : h.attachingLoop.map h.baseIncl.continuous =
      (Circle.expLoop.map circleToSphere.continuous).map h.charMap.continuous := by
    ext t; rfl
  rw [e]
  refine (Quotient.sound (h.charMap_homotopic _ (Path.refl _))).trans ?_
  rfl

theorem map_relator {y : D} (δ : Path y (h.attach 1)) :
    FundamentalGroup.map h.baseIncl y (h.relator δ) = 1 := by
  rw [relator_eq]
  ext
  change (FundamentalGroupoid.map h.baseIncl).map
    (pathHom δ ≫ pathHom h.attachingLoop ≫ Groupoid.inv (pathHom δ)) = 𝟙 _
  rw [Functor.map_comp, Functor.map_comp, map_attachingLoop, Category.id_comp,
    Groupoid.inv_eq_inv, Functor.map_inv, IsIso.hom_inv_id]

/-! ### The overlap of the cover -/

/-- The point of the open ball corresponding to a point of the overlap. -/
noncomputable def ballCoord (u : ↥(h.nbhd ∩ h.cellSet)) : Fin 2 → ℝ :=
  ((TauCeti.openCellHomeomorph 2 i).symm ⟨u.1.1, u.2.2⟩ : Fin 2 → ℝ)

theorem continuous_ballCoord : Continuous h.ballCoord := by
  unfold ballCoord
  fun_prop

theorem map_ballCoord (u : ↥(h.nbhd ∩ h.cellSet)) : map 2 i (h.ballCoord u) = u.1.1 := by
  have := TauCeti.openCellHomeomorph_apply 2 i ((TauCeti.openCellHomeomorph 2 i).symm ⟨u.1.1, u.2.2⟩)
  rw [Homeomorph.apply_symm_apply] at this
  exact this.symm

theorem norm_ballCoord_lt (u : ↥(h.nbhd ∩ h.cellSet)) : ‖h.ballCoord u‖ < 1 :=
  mem_ball_zero_iff.1 ((TauCeti.openCellHomeomorph 2 i).symm ⟨u.1.1, u.2.2⟩).2

theorem le_norm_ballCoord (u : ↥(h.nbhd ∩ h.cellSet)) : (2 : ℝ)⁻¹ ≤ ‖h.ballCoord u‖ :=
  (h.map_mem_nbhd_iff (h.norm_ballCoord_lt u).le (h.map_ballCoord u).symm).1 u.2.1

theorem ballCoord_ne_zero (u : ↥(h.nbhd ∩ h.cellSet)) : h.ballCoord u ≠ 0 := by
  intro h0
  have := h.le_norm_ballCoord u
  rw [h0, norm_zero] at this
  norm_num at this

/-- The direction of a point of the overlap, a point of the circle. -/
noncomputable def overlapDir : C(↥(h.nbhd ∩ h.cellSet), Circle) where
  toFun u := dir (h.ballCoord u) (h.ballCoord_ne_zero u)
  continuous_toFun := by
    have hc := continuous_vecComplex.comp h.continuous_ballCoord
    refine Continuous.subtype_mk ?_ _
    refine hc.div (Complex.continuous_ofReal.comp (continuous_norm.comp hc)) fun u ↦ ?_
    simpa using vecComplex_ne_zero (h.ballCoord_ne_zero u)

/-- On the overlap, the retraction onto `D` is the attaching map of the direction. -/
theorem retr_comp_inclusion_overlapDir :
    h.retr.comp (ContinuousMap.inclusion inter_subset_left) = h.attach.comp h.overlapDir := by
  ext u
  change (h.deform (1, u.1) : X) = (h.charMap (circleToSphere (h.overlapDir u)) : X)
  rw [h.coe_deform_map 1 (h.norm_ballCoord_lt u).le (h.map_ballCoord u).symm,
    TauCeti.radialPush_one_of_le_norm (by norm_num) (h.le_norm_ballCoord u),
    h.coe_charMap_of_norm_le (norm_circleToSphere _).le]
  change _ = map 2 i (circleToSphere (dir (h.ballCoord u) (h.ballCoord_ne_zero u)))
  rw [circleToSphere_dir]

/-! ### The glued left inverse -/

section Glue

variable {y : D} (δ : Path y (h.attach 1)) [PathConnectedSpace D]

/-- The normal subgroup generated by the relator. -/
abbrev relN : Subgroup (FundamentalGroup D y) := Subgroup.normalClosure {h.relator δ}

/-- The functor on the fundamental groupoid of `D`: conjugation to `y`, then the quotient by the
relator. -/
noncomputable def conjD : FundamentalGroupoid D ⥤ SingleObj (FundamentalGroup D y ⧸ h.relN δ) :=
  conjFunctor y (basePaths y) (QuotientGroup.mk' (h.relN δ))

theorem conjD_map_attach_eq_one
    (γ : FundamentalGroupoid.mk (1 : Circle) ⟶ FundamentalGroupoid.mk 1) :
    (FundamentalGroupoid.map h.attach ⋙ h.conjD δ).map γ = 1 := by
  let f := functorHom (FundamentalGroupoid.map h.attach ⋙ h.conjD δ) (1 : Circle)
  suffices hf : f = 1 from DFunLike.congr_fun hf (End.of γ)
  let τa : FundamentalGroupoid.mk y ⟶ FundamentalGroupoid.mk (h.attach 1) :=
    pathHom (basePaths y (h.attach 1))
  have hgen : f (End.of (pathHom Circle.expLoop)) = 1 := by
    have e : f (End.of (pathHom Circle.expLoop)) =
        QuotientGroup.mk' (h.relN δ) (End.of (τa ≫ pathHom h.attachingLoop ≫ Groupoid.inv τa)) :=
      rfl
    rw [e, QuotientGroup.mk'_apply, QuotientGroup.eq_one_iff]
    -- The image of the generator is a conjugate of the relator.
    let c : FundamentalGroup D y := End.of (τa ≫ Groupoid.inv (pathHom δ))
    have hconj :
        (End.of (τa ≫ pathHom h.attachingLoop ≫ Groupoid.inv τa) : FundamentalGroup D y) =
          c⁻¹ * h.relator δ * c := by
      rw [h.relator_eq δ]
      ext
      change τa ≫ pathHom h.attachingLoop ≫ Groupoid.inv τa =
        (τa ≫ Groupoid.inv (pathHom δ)) ≫
          (pathHom δ ≫ pathHom h.attachingLoop ≫ Groupoid.inv (pathHom δ)) ≫
          Groupoid.inv (τa ≫ Groupoid.inv (pathHom δ))
      simp [Groupoid.inv_eq_inv]
    rw [hconj]
    have := (Subgroup.normalClosure_normal (s := {h.relator δ})).conj_mem _
      (Subgroup.subset_normalClosure rfl) c⁻¹
    rwa [inv_inv] at this
  refine MonoidHom.ext fun g ↦ ?_
  have hg : g ∈ Subgroup.zpowers (End.of (pathHom Circle.expLoop)) := by
    have := Circle.zpowers_fromPath_expLoop
    rw [this]; trivial
  obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.1 hg
  rw [map_zpow, hgen, one_zpow, MonoidHom.one_apply]

/-- The function on the circle of which `map attach ⋙ conjD` is the coboundary. -/
noncomputable def circleFun (w : Circle) : FundamentalGroup D y ⧸ h.relN δ :=
  (FundamentalGroupoid.map h.attach ⋙ h.conjD δ).map (X := FundamentalGroupoid.mk w) (Y := FundamentalGroupoid.mk 1)
    (pathHom (PathConnectedSpace.somePath w 1))

theorem map_attach_comp_conjD : FundamentalGroupoid.map h.attach ⋙ h.conjD δ = coboundary (h.circleFun δ) :=
  eq_coboundary_of_map_eq_one (fun w ↦ PathConnectedSpace.somePath w 1) _
    (h.conjD_map_attach_eq_one δ)

open Classical in
/-- The function on the open cell defining the glued functor there. -/
noncomputable def twoCellFun (b : h.cellSet) : FundamentalGroup D y ⧸ h.relN δ :=
  if hb : b.1 ∈ h.nbhd then h.circleFun δ (h.overlapDir ⟨b.1, hb, b.2⟩) else 1

theorem twoCellAgree :
    FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_left) ⋙ FundamentalGroupoid.map h.retr ⋙ h.conjD δ =
      FundamentalGroupoid.map (ContinuousMap.inclusion inter_subset_right) ⋙ coboundary (h.twoCellFun δ) := by
  rw [← Functor.assoc, ← FundamentalGroupoid.map_comp, retr_comp_inclusion_overlapDir,
    FundamentalGroupoid.map_comp, Functor.assoc, map_attach_comp_conjD, map_comp_coboundary,
    map_comp_coboundary]
  congr 1
  funext u
  simp only [Function.comp_apply, twoCellFun]
  split_ifs with hb
  · rfl
  · exact absurd u.2.1 hb

/-- The glued functor on the fundamental groupoid of `C`. -/
noncomputable def twoCellGlued : FundamentalGroupoid C ⥤ SingleObj (FundamentalGroup D y ⧸ h.relN δ) :=
  TauCeti.FundamentalGroupoid.glueTwo h.interior_nbhd_union_interior_cellSet
    (FundamentalGroupoid.map h.retr ⋙ h.conjD δ) (coboundary (h.twoCellFun δ)) (h.twoCellAgree δ)

/-- The left inverse `π₁(C, y) →* π₁(D, y) ⧸ N`. -/
noncomputable def twoCellLeftInv : FundamentalGroup C (h.baseIncl y) →* FundamentalGroup D y ⧸ h.relN δ :=
  functorHom (h.twoCellGlued δ) (h.baseIncl y)

theorem twoCellLeftInv_map (g : FundamentalGroup D y) :
    h.twoCellLeftInv δ (FundamentalGroup.map h.baseIncl y g) = QuotientGroup.mk g := by
  have e1 : (h.twoCellGlued δ).map ((FundamentalGroupoid.map h.baseIncl).map g.asHom) =
      (h.twoCellGlued δ).map ((FundamentalGroupoid.map (ContinuousMap.subtypeVal h.nbhd)).map
        ((FundamentalGroupoid.map h.baseInclNbhd).map g.asHom)) := by
    obtain ⟨p, hp⟩ := Quotient.exists_rep g.asHom
    rw [← hp]
    rfl
  have e2 : FundamentalGroupoid.map h.baseInclNbhd ⋙ FundamentalGroupoid.map h.retr ⋙ h.conjD δ =
      h.conjD δ := by
    rw [← Functor.assoc, ← FundamentalGroupoid.map_comp, retr_comp_baseInclNbhd,
      FundamentalGroupoid.map_id, Functor.id_comp]
  change (h.twoCellGlued δ).map ((FundamentalGroupoid.map h.baseIncl).map g.asHom) = _
  have h2 := Functor.congr_hom e2 g.asHom
  simp only [eqToHom_refl, Category.id_comp, Category.comp_id, Functor.comp_map] at h2
  rw [e1]
  unfold twoCellGlued
  rw [glueTwo_map_left, Functor.comp_map, h2]
  exact conjFunctor_map_of_refl y (basePaths y) _ (basePaths_self y) g

omit [PathConnectedSpace D] in
theorem relN_le_ker : h.relN δ ≤ (FundamentalGroup.map h.baseIncl y).ker :=
  Subgroup.normalClosure_le_normal (by rintro _ rfl; exact h.map_relator δ)

theorem twoCellLeftInv_comp_lift :
    (h.twoCellLeftInv δ).comp (QuotientGroup.lift (h.relN δ) (FundamentalGroup.map h.baseIncl y)
      (h.relN_le_ker δ)) = MonoidHom.id _ := by
  refine QuotientGroup.monoidHom_ext _ (MonoidHom.ext fun g ↦ ?_)
  simp [twoCellLeftInv_map]

end Glue

/-! ### The isomorphism -/

variable {y : D} (δ : Path y (h.attach 1)) [PathConnectedSpace D]

omit [PathConnectedSpace D] in
/-- The inclusion of `D` into `C` induces a surjection on fundamental groups: loops compress into
the `1`-skeleton, which is `D`. -/
theorem map_baseIncl_surjective : Function.Surjective (FundamentalGroup.map h.baseIncl y) := by
  intro γ
  obtain ⟨p, hp⟩ := Quotient.exists_rep γ.asHom
  have hA : (skeletonLT C ((1 : ℕ) + 1) : Set X) = D := by
    have := h.coe_skeletonLT_self
    norm_num at this ⊢
    exact this
  obtain ⟨p', hp'⟩ := TauCeti.exists_path_homotopic_skeletonLT (C := C) (n := 1) one_pos hA
    h.base_subset p
  refine ⟨.of ⟦p'⟧, ?_⟩
  ext
  change (⟦p'.map h.baseIncl.continuous⟧ : Path.Homotopic.Quotient _ _) = γ.asHom
  rw [← hp]
  exact Quotient.sound hp'

/-- **Attaching a `2`-cell.** If `C` is obtained from the path-connected base `D` by attaching a
single `2`-cell, the inclusion induces `π₁(D, y) ⧸ ⟨⟨[δ ⬝ ∂ ⬝ δ⁻¹]⟩⟩ ≃* π₁(C, y)`, where `∂` is the
attaching loop and `δ` a path in `D` from `y` to its basepoint. -/
noncomputable def twoCellMulEquiv :
    FundamentalGroup D y ⧸ h.relN δ ≃* FundamentalGroup C (h.baseIncl y) :=
  MulEquiv.ofBijective (QuotientGroup.lift (h.relN δ) (FundamentalGroup.map h.baseIncl y)
    (h.relN_le_ker δ)) ⟨Function.LeftInverse.injective (g := h.twoCellLeftInv δ)
      fun a ↦ DFunLike.congr_fun (h.twoCellLeftInv_comp_lift δ) a, by
      intro γ
      obtain ⟨g, rfl⟩ := h.map_baseIncl_surjective γ
      exact ⟨QuotientGroup.mk g, rfl⟩⟩

@[simp]
theorem twoCellMulEquiv_mk (g : FundamentalGroup D y) :
    h.twoCellMulEquiv δ (QuotientGroup.mk g) = FundamentalGroup.map h.baseIncl y g :=
  rfl

end Topology.RelCWComplex.IsOneCell

end
