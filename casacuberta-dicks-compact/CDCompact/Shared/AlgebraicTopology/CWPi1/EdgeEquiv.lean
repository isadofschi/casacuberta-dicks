/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CWPi1.Edge

/-!
# Attaching a 1-cell with both ends in a path-connected base: the isomorphism

This file finishes `CDCompact/Shared/AlgebraicTopology/CWPi1/Edge.lean`: the homomorphism
`IsOneCell.edgeHom : π₁(D, y) ∗ ℤ →* π₁(C, y)` is surjective, hence an isomorphism
(`IsOneCell.edgeMulEquiv`).

Surjectivity comes from `FundamentalGroupoid.map_functorHom_glueTwo`: the glued left inverse
followed by `edgeHom` is conjugation by a fixed element. The required morphisms `τZ x` from the
basepoint to every point `x` of `C` are the tracks of the radial deformation on `nbhd`, and on the
inner half of the cell the image under the characteristic map of a segment from `-3/4`. The
compatibility on the open cell is a computation with `IsOneCell.charHom`, in three cases: the inner
half, the outer half near `aD`, and the outer half near `bD`.
-/

open CategoryTheory Metric Set Topology unitInterval

noncomputable section

namespace Topology.RelCWComplex.IsOneCell

open FundamentalGroupoid

/-! ### Groupoid identities -/

section Algebra

variable {G : Type*} [Groupoid G]

theorem alg_cell {z A B CA CB X0 : G} (Ta : z ⟶ A) (Tb : z ⟶ B) (Ea : A ⟶ CA) (Eb : B ⟶ CB)
    (cAB : CA ⟶ CB) (cA : CA ⟶ X0) (cB : CB ⟶ X0) (T0 : z ⟶ X0) (hc : cAB ≫ cB = cA) :
    Ta ≫ (Ea ≫ cAB ≫ Groupoid.inv Eb) ≫ Groupoid.inv Tb =
      (Ta ≫ Ea ≫ cA ≫ Groupoid.inv T0) ≫ Groupoid.inv (Tb ≫ Eb ≫ cB ≫ Groupoid.inv T0) := by
  rw [← hc]
  simp [Groupoid.inv_eq_inv]

theorem alg_cell' {z A B CA CB X0 X0' : G} (Ta : z ⟶ A) (Tb : z ⟶ B) (Ea : A ⟶ CA)
    (Eb : B ⟶ CB) (cAB : CA ⟶ CB) (cA : CA ⟶ X0) (cB : CB ⟶ X0) (E0 : X0 ⟶ X0') (T0 : z ⟶ X0')
    (hc : cAB ≫ cB = cA) :
    Ta ≫ (Ea ≫ cAB ≫ Groupoid.inv Eb) ≫ Groupoid.inv Tb =
      (Ta ≫ Ea ≫ cA ≫ E0 ≫ Groupoid.inv T0) ≫
        Groupoid.inv (Tb ≫ Eb ≫ cB ≫ E0 ≫ Groupoid.inv T0) := by
  rw [← hc]
  simp [Groupoid.inv_eq_inv]

theorem alg_triv {z P P' Q R : G} (T0 : z ⟶ P) (E0 : P ⟶ P') (c1 : P' ⟶ Q) (F : Q ⟶ R)
    (Fi : R ⟶ Q) (c2 : Q ⟶ P') (Ei : P' ⟶ P) (hF : F ≫ Fi = 𝟙 _) (hc : c1 ≫ c2 = 𝟙 _)
    (hE : E0 ≫ Ei = 𝟙 _) :
    (T0 ≫ E0 ≫ c1 ≫ F) ≫ Fi ≫ c2 ≫ Ei ≫ Groupoid.inv T0 = 𝟙 _ := by
  simp only [Category.assoc]
  rw [reassoc_of% hF, reassoc_of% hc, reassoc_of% hE, Groupoid.comp_inv]

theorem alg_nbhd' {z A CA EA P0 CX0 EX0 R0 B0 : G} (Ta : z ⟶ A) (E : B0 ⟶ CA) (c1 : CA ⟶ EA)
    (F : EA ⟶ A) (c2 : CA ⟶ CX0) (Ei : CX0 ⟶ P0) (T0 : z ⟶ R0) (E0 : P0 ⟶ CX0)
    (c3 : CX0 ⟶ EX0) (F0 : EX0 ⟶ R0) (hE : Ei ≫ E0 = 𝟙 _) :
    (Ta ≫ Groupoid.inv (E ≫ c1 ≫ F)) ≫ E ≫ c2 ≫ Ei ≫
        Groupoid.inv (T0 ≫ Groupoid.inv (E0 ≫ c3 ≫ F0)) =
      Ta ≫ Groupoid.inv F ≫ (Groupoid.inv c1 ≫ c2 ≫ c3) ≫ F0 ≫ Groupoid.inv T0 := by
  simp only [Groupoid.inv_eq_inv, IsIso.inv_comp, IsIso.inv_inv, Category.assoc,
    IsIso.inv_hom_id_assoc]
  rw [reassoc_of% hE]

theorem alg_cell_full {z A B CA CB X0 X0' : G} (Ta : z ⟶ A) (Tb : z ⟶ B) (Inc : A ⟶ B)
    (Ea : A ⟶ CA) (Eb : B ⟶ CB) (cAB : CA ⟶ CB) (hI : Inc = Ea ≫ cAB ≫ Groupoid.inv Eb)
    (cA : CA ⟶ X0) (cB : CB ⟶ X0) (E0 : X0 ⟶ X0') (T0 : z ⟶ X0') (hc : cAB ≫ cB = cA) :
    Ta ≫ Inc ≫ Groupoid.inv Tb =
      (Ta ≫ Ea ≫ cA ≫ E0 ≫ Groupoid.inv T0) ≫
        Groupoid.inv (Tb ≫ Eb ≫ cB ≫ E0 ≫ Groupoid.inv T0) := by
  subst hI
  exact alg_cell' Ta Tb Ea Eb cAB cA cB E0 T0 hc

theorem alg_nbhd_full {z A CA EA P0 CX0 EX0 R0 B0 : G} (Ta : z ⟶ A) (H : B0 ⟶ A)
    (E : B0 ⟶ CA) (c1 : CA ⟶ EA) (F : EA ⟶ A) (hH : H = E ≫ c1 ≫ F) (c2 : CA ⟶ CX0)
    (Ei : CX0 ⟶ P0) (T0 : z ⟶ R0) (H0 : P0 ⟶ R0) (E0 : P0 ⟶ CX0) (c3 : CX0 ⟶ EX0)
    (F0 : EX0 ⟶ R0) (hH0 : H0 = E0 ≫ c3 ≫ F0) (hE : Ei ≫ E0 = 𝟙 _) (c : EA ⟶ EX0)
    (hc : Groupoid.inv c1 ≫ c2 ≫ c3 = c) :
    (Ta ≫ Groupoid.inv H) ≫ E ≫ c2 ≫ Ei ≫ Groupoid.inv (T0 ≫ Groupoid.inv H0) =
      Ta ≫ Groupoid.inv F ≫ c ≫ F0 ≫ Groupoid.inv T0 := by
  subst hH hH0 hc
  exact alg_nbhd' Ta E c1 F c2 Ei T0 E0 c3 F0 hE

theorem alg_inv3 {z A B : G} (Ta : z ⟶ A) (Tb : z ⟶ B) (c : A ⟶ B) (c' : B ⟶ A)
    (hc : Groupoid.inv c = c') :
    Groupoid.inv (Ta ≫ c ≫ Groupoid.inv Tb) = Tb ≫ c' ≫ Groupoid.inv Ta := by
  subst hc
  simp [Groupoid.inv_eq_inv]

theorem alg_edge' {z A B : G} (Da Ta : z ⟶ A) (Db Tb : z ⟶ B) (ch : A ⟶ B) :
    Groupoid.inv (Db ≫ Groupoid.inv Tb) ≫ Groupoid.inv (Da ≫ ch ≫ Groupoid.inv Db) ≫
        (Da ≫ Groupoid.inv Ta) = Groupoid.inv (Ta ≫ ch ≫ Groupoid.inv Tb) := by
  simp [Groupoid.inv_eq_inv]

theorem alg_edge {z A B : G} (Da Ta : z ⟶ A) (Db Tb : z ⟶ B) (ch : A ⟶ B) :
    Groupoid.inv (Db ≫ Groupoid.inv Tb) ≫ Groupoid.inv (Da ≫ ch ≫ Groupoid.inv Db) ≫
        (Da ≫ Groupoid.inv Ta) = Tb ≫ Groupoid.inv ch ≫ Groupoid.inv Ta := by
  simp [Groupoid.inv_eq_inv]

end Algebra

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]
  {i : cell C 1} (h : IsOneCell i)

/-! ### Points and morphisms on the cell -/

/-- The point `charMap (-3/4)` of the open cell. -/
abbrev x0 : C := h.charMap (pt (-(3 / 4)))

theorem x0_mem_nbhd : h.x0 ∈ h.nbhd :=
  h.charMap_mem_nbhd norm_pt_neg_three_quarters.le (by rw [norm_pt]; norm_num)

/-- `x0`, as a point of the open cell. -/
def x0c : h.cellSet := ⟨h.x0, h.charMap_mem_cellSet norm_pt_neg_three_quarters⟩

theorem cellCoord_x0c : h.cellCoord h.x0c = pt (-(3 / 4)) :=
  h.cellCoord_charMap norm_pt_neg_three_quarters

/-- The identification of a point of the open cell with the image of its coordinate. -/
theorem mk_eq_charMap (x : h.cellSet) :
    FundamentalGroupoid.mk (x : C) = FundamentalGroupoid.mk (h.charMap (h.cellCoord x)) :=
  congrArg FundamentalGroupoid.mk (h.charMap_cellCoord x).symm

/-- The retraction of a point of the outer half of the open cell. -/
theorem baseIncl_retr_cell (x : h.cellSet) (hx : x.1 ∈ h.nbhd) :
    h.baseIncl (h.retr ⟨x.1, hx⟩) = h.charMap (‖h.cellCoord x‖⁻¹ • h.cellCoord x) := by
  have hb : h.charMap (h.cellCoord x) = x.1 := h.charMap_cellCoord x
  change h.deform (1, x.1) = _
  calc h.deform (1, x.1) = h.deform (1, h.charMap (h.cellCoord x)) := by rw [hb]
    _ = _ := by
      rw [h.deform_charMap 1 (h.norm_cellCoord_lt x).le,
        TauCeti.radialPush_one_of_le_norm (by norm_num) (h.le_norm_cellCoord hx)]

theorem retrHomotopy_evalAt_cell (x : h.cellSet) (hx : x.1 ∈ h.nbhd) (t : I) :
    h.retrHomotopy.evalAt ⟨x.1, hx⟩ t =
      h.charMap (TauCeti.radialPush 2⁻¹ t (h.cellCoord x)) :=
  h.retrHomotopy_evalAt_eq ⟨x.1, hx⟩ x.2 t

/-- The track of the radial deformation of a point of the outer half of the open cell. -/
theorem pathHom_evalAt (x : h.cellSet) (hx : x.1 ∈ h.nbhd) :
    pathHom (h.retrHomotopy.evalAt ⟨x.1, hx⟩) = eqToHom (h.mk_eq_charMap x) ≫
      h.charHom (h.cellCoord x) (‖h.cellCoord x‖⁻¹ • h.cellCoord x) ≫
        eqToHom (congrArg FundamentalGroupoid.mk (h.baseIncl_retr_cell x hx).symm) := by
  have hcont : Continuous fun t : I ↦ TauCeti.radialPush 2⁻¹ t (h.cellCoord x) :=
    (TauCeti.continuous_radialPush (E := Fin 1 → ℝ) (r := 2⁻¹) (by norm_num)).comp
      (f := fun t : I ↦ (t, h.cellCoord x)) (by fun_prop)
  let q : C(I, Fin 1 → ℝ) := ⟨fun t ↦ TauCeti.radialPush 2⁻¹ t (h.cellCoord x), hcont⟩
  have hq0 : q 0 = h.cellCoord x := TauCeti.radialPush_zero _ _
  have hq1 : q 1 = ‖h.cellCoord x‖⁻¹ • h.cellCoord x :=
    TauCeti.radialPush_one_of_le_norm (by norm_num) (h.le_norm_cellCoord hx)
  exact h.pathHom_eq_charHom' (h.retrHomotopy.evalAt ⟨x.1, hx⟩) q hq0 hq1
    (h.retrHomotopy_evalAt_cell x hx) (h.charMap_cellCoord x).symm (h.baseIncl_retr_cell x hx)

/-- The image of a path in the open cell. -/
theorem map_subtypeVal_cellSet {a b : FundamentalGroupoid h.cellSet} (p : a ⟶ b) :
    (FundamentalGroupoid.map (ContinuousMap.subtypeVal h.cellSet)).map p =
      eqToHom (h.mk_eq_charMap a.as) ≫ h.charHom (h.cellCoord a.as) (h.cellCoord b.as) ≫
        Groupoid.inv (eqToHom (h.mk_eq_charMap b.as)) := by
  obtain ⟨q, rfl⟩ := Quotient.exists_rep p
  rw [Groupoid.inv_eq_inv, inv_eqToHom]
  let Q : C(I, Fin 1 → ℝ) := ⟨fun t ↦ h.cellCoord (q t), h.continuous_cellCoord.comp q.continuous⟩
  have hQ0 : Q 0 = h.cellCoord a.as := congrArg h.cellCoord q.source
  have hQ1 : Q 1 = h.cellCoord b.as := congrArg h.cellCoord q.target
  exact h.pathHom_eq_charHom' (q.map continuous_subtype_val) Q hQ0 hQ1
    (fun t ↦ (h.charMap_cellCoord (q t)).symm) (h.charMap_cellCoord a.as).symm
    (h.charMap_cellCoord b.as).symm

section Surj

variable {y : D} [PathConnectedSpace D] (δa : Path y h.aD) (δb : Path y h.bD)

variable (y) in
/-- On `nbhd`: the image of the path from `y` to the retraction, then back along the track. -/
def τA (x : h.nbhd) : FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (x : C) :=
  (FundamentalGroupoid.map h.baseIncl).map (pathHom (basePaths y (h.retr x))) ≫
    Groupoid.inv (pathHom (h.retrHomotopy.evalAt x))

variable (y) in
open Classical in
/-- Morphisms from the basepoint to every point of `C`: `τA` on `nbhd`, and through `x0` and the
characteristic map on the inner half of the cell. -/
def τZ (x : C) : FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk x :=
  if hx : x ∈ h.nbhd then h.τA y ⟨x, hx⟩ else
    h.τA y ⟨h.x0, h.x0_mem_nbhd⟩ ≫ eqToHom (h.mk_eq_charMap h.x0c) ≫
      h.charHom (h.cellCoord h.x0c) (h.cellCoord ⟨x, h.mem_cellSet_of_notMem_nbhd hx⟩) ≫
        eqToHom (h.mk_eq_charMap ⟨x, h.mem_cellSet_of_notMem_nbhd hx⟩).symm

theorem τZ_of_mem (x : C) (hx : x ∈ h.nbhd) : h.τZ y x = h.τA y ⟨x, hx⟩ := by
  unfold τZ
  rw [dif_pos hx]

theorem τZ_cell_of_notMem (x : h.cellSet) (hx : x.1 ∉ h.nbhd) :
    h.τZ y x = h.τA y ⟨h.x0, h.x0_mem_nbhd⟩ ≫ eqToHom (h.mk_eq_charMap h.x0c) ≫
      h.charHom (h.cellCoord h.x0c) (h.cellCoord x) ≫ eqToHom (h.mk_eq_charMap x).symm := by
  unfold τZ
  rw [dif_neg hx]

/-- The class of the loop through `x`, `charMap (cellCoord x)` and `x0`. -/
def θ (x : h.cellSet) : FundamentalGroup C (h.baseIncl y) :=
  End.of (h.τZ y x ≫ eqToHom (h.mk_eq_charMap x) ≫
    h.charHom (h.cellCoord x) (h.cellCoord h.x0c) ≫ eqToHom (h.mk_eq_charMap h.x0c).symm ≫
      Groupoid.inv (h.τZ y h.x0))

theorem θ_of_notMem (x : h.cellSet) (hx : x.1 ∉ h.nbhd) : h.θ (y := y) x = 1 := by
  ext
  change h.τZ y x ≫ eqToHom (h.mk_eq_charMap x) ≫
    h.charHom (h.cellCoord x) (h.cellCoord h.x0c) ≫ eqToHom (h.mk_eq_charMap h.x0c).symm ≫
      Groupoid.inv (h.τZ y h.x0) = 𝟙 _
  rw [h.τZ_cell_of_notMem x hx, h.τZ_of_mem h.x0 h.x0_mem_nbhd]
  exact alg_triv _ _ _ _ _ _ _ (eqToHom_comp_eqToHom_self _ _)
    (by rw [charHom_comp, charHom_self]) (eqToHom_comp_eqToHom_self _ _)

/-- The normal form of `θ x` on the outer half of the open cell. -/
theorem θ_of_mem (x : h.cellSet) (hx : x.1 ∈ h.nbhd) :
    h.θ (y := y) x = End.of
      ((FundamentalGroupoid.map h.baseIncl).map (pathHom (basePaths y (h.retr ⟨x.1, hx⟩))) ≫
        Groupoid.inv
          (eqToHom (congrArg FundamentalGroupoid.mk (h.baseIncl_retr_cell x hx).symm)) ≫
        h.charHom (‖h.cellCoord x‖⁻¹ • h.cellCoord x)
          (‖h.cellCoord h.x0c‖⁻¹ • h.cellCoord h.x0c) ≫
        eqToHom (congrArg FundamentalGroupoid.mk
          (h.baseIncl_retr_cell h.x0c h.x0_mem_nbhd).symm) ≫
        Groupoid.inv ((FundamentalGroupoid.map h.baseIncl).map
          (pathHom (basePaths y (h.retr ⟨h.x0, h.x0_mem_nbhd⟩))))) := by
  ext
  change h.τZ y x ≫ eqToHom (h.mk_eq_charMap x) ≫
    h.charHom (h.cellCoord x) (h.cellCoord h.x0c) ≫ eqToHom (h.mk_eq_charMap h.x0c).symm ≫
      Groupoid.inv (h.τZ y h.x0) = _
  rw [h.τZ_of_mem x hx, h.τZ_of_mem h.x0 h.x0_mem_nbhd]
  unfold τA
  exact alg_nbhd_full _ _ _ _ _ (h.pathHom_evalAt x hx) _ _ _ _ _ _ _
    (h.pathHom_evalAt h.x0c h.x0_mem_nbhd) (eqToHom_comp_eqToHom_self _ _) _
    (by rw [inv_charHom, charHom_comp_assoc, charHom_comp])

theorem retr_eq_of_neg (x : h.cellSet) (hx : x.1 ∈ h.nbhd) (hc : h.cellCoord x 0 < 0) :
    h.retr ⟨x.1, hx⟩ = h.aD := by
  have e := h.baseIncl_retr_cell x hx
  conv_rhs at e => rw [eq_pt (h.cellCoord x), inv_norm_smul_pt_of_neg hc]
  exact Subtype.ext (congrArg (Subtype.val : C → X) e)

theorem retr_eq_of_pos (x : h.cellSet) (hx : x.1 ∈ h.nbhd) (hc : 0 < h.cellCoord x 0) :
    h.retr ⟨x.1, hx⟩ = h.bD := by
  have e := h.baseIncl_retr_cell x hx
  conv_rhs at e => rw [eq_pt (h.cellCoord x), inv_norm_smul_pt_of_pos hc]
  exact Subtype.ext (congrArg (Subtype.val : C → X) e)

theorem cellCoord_x0c_neg : h.cellCoord h.x0c 0 < 0 := by
  rw [cellCoord_x0c]; simp only [pt]; norm_num

theorem inv_norm_smul_cellCoord_x0c :
    ‖h.cellCoord h.x0c‖⁻¹ • h.cellCoord h.x0c = pt (-1) := by
  rw [cellCoord_x0c]
  exact inv_norm_smul_pt_of_neg (by norm_num)

theorem θ_of_neg (x : h.cellSet) (hx : x.1 ∈ h.nbhd) (hc : h.cellCoord x 0 < 0) :
    h.θ (y := y) x = 1 := by
  rw [h.θ_of_mem x hx]
  have hex : ‖h.cellCoord x‖⁻¹ • h.cellCoord x = pt (-1) := by
    conv_lhs => rw [eq_pt (h.cellCoord x)]
    exact inv_norm_smul_pt_of_neg hc
  have hch : ∃ r, h.charHom (‖h.cellCoord x‖⁻¹ • h.cellCoord x)
      (‖h.cellCoord h.x0c‖⁻¹ • h.cellCoord h.x0c) = eqToHom r := by
    refine ⟨?_, ?_⟩
    · rw [hex, h.inv_norm_smul_cellCoord_x0c]
    · rw [h.charHom_congr hex h.inv_norm_smul_cellCoord_x0c, charHom_self, Category.id_comp,
        eqToHom_trans]
  have hr : h.retr ⟨x.1, hx⟩ = h.retr ⟨h.x0, h.x0_mem_nbhd⟩ :=
    (h.retr_eq_of_neg x hx hc).trans
      (h.retr_eq_of_neg h.x0c h.x0_mem_nbhd h.cellCoord_x0c_neg).symm
  ext
  exact conj_eqToHom_eq_id h.baseIncl (basePaths y) hr _ ⟨_, rfl⟩ _ hch _ ⟨_, rfl⟩

/-- The edge class relative to the paths `basePaths`. -/
def lam : FundamentalGroup C (h.baseIncl y) :=
  End.of (((FundamentalGroupoid.map h.baseIncl).map (pathHom (basePaths y h.aD)) :
      FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (h.charMap (pt (-1)))) ≫
    h.charHom (pt (-1)) (pt 1) ≫
      Groupoid.inv ((FundamentalGroupoid.map h.baseIncl).map (pathHom (basePaths y h.bD)) :
        FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (h.charMap (pt 1))))

theorem θ_of_pos (x : h.cellSet) (hx : x.1 ∈ h.nbhd) (hc : 0 < h.cellCoord x 0) :
    h.θ (y := y) x = (h.lam (y := y))⁻¹ := by
  rw [h.θ_of_mem x hx]
  have hex : ‖h.cellCoord x‖⁻¹ • h.cellCoord x = pt 1 := by
    conv_lhs => rw [eq_pt (h.cellCoord x)]
    exact inv_norm_smul_pt_of_pos hc
  have hch := h.charHom_congr hex h.inv_norm_smul_cellCoord_x0c
  ext
  refine (conj_eqToHom_eq h.baseIncl (basePaths y) (h.retr_eq_of_pos x hx hc)
    (h.retr_eq_of_neg h.x0c h.x0_mem_nbhd h.cellCoord_x0c_neg) _ ⟨_, rfl⟩ _
    (h.charHom (pt 1) (pt (-1))) ⟨_, _, hch⟩ _ ⟨_, rfl⟩).trans ?_
  exact (alg_inv3 _ _ _ _ (h.inv_charHom _ _)).symm

theorem edgeHom_inr :
    h.edgeHom δa δb (Monoid.Coprod.inr (FreeGroup.of ())) = h.edgeLoop δa δb := by
  simp [edgeHom]

theorem edgeHom_inl (g : FundamentalGroup D y) :
    h.edgeHom δa δb (Monoid.Coprod.inl g) = FundamentalGroup.map h.baseIncl y g := by
  simp [edgeHom]

/-- The value of `edgeHom` on the coboundary values. -/
theorem edgeHom_wR : h.edgeHom δa δb (h.wR δa δb) = (h.lam (y := y))⁻¹ := by
  let Da : FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (h.charMap (pt (-1))) :=
    (FundamentalGroupoid.map h.baseIncl).map (pathHom δa)
  let Ta : FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (h.charMap (pt (-1))) :=
    (FundamentalGroupoid.map h.baseIncl).map (pathHom (basePaths y h.aD))
  let Db : FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (h.charMap (pt 1)) :=
    (FundamentalGroupoid.map h.baseIncl).map (pathHom δb)
  let Tb : FundamentalGroupoid.mk (h.baseIncl y) ⟶ FundamentalGroupoid.mk (h.charMap (pt 1)) :=
    (FundamentalGroupoid.map h.baseIncl).map (pathHom (basePaths y h.bD))
  have hA : FundamentalGroup.map h.baseIncl y (h.βa δa) = End.of (Da ≫ Groupoid.inv Ta) := by
    ext
    change (FundamentalGroupoid.map h.baseIncl).map
      (pathHom δa ≫ Groupoid.inv (pathHom (basePaths y h.aD))) = _
    rw [Functor.map_comp, functor_map_groupoidInv]
    rfl
  have hB : FundamentalGroup.map h.baseIncl y (h.βb δb) = End.of (Db ≫ Groupoid.inv Tb) := by
    ext
    change (FundamentalGroupoid.map h.baseIncl).map
      (pathHom δb ≫ Groupoid.inv (pathHom (basePaths y h.bD))) = _
    rw [Functor.map_comp, functor_map_groupoidInv]
    rfl
  have hL : h.edgeLoop δa δb = End.of (Da ≫ h.charHom (pt (-1)) (pt 1) ≫ Groupoid.inv Db) :=
    h.edgeLoop_eq δa δb
  rw [wR, map_mul, map_mul, map_inv, map_inv, edgeHom_inl, edgeHom_inl, edgeHom_inr, hA, hB, hL]
  ext
  exact alg_edge' Da Ta Db Tb (h.charHom (pt (-1)) (pt 1))

theorem edgeHom_cellFun (x : h.cellSet) :
    h.edgeHom δa δb (h.cellFun δa δb x) = h.θ (y := y) x := by
  by_cases hx : x.1 ∈ h.nbhd
  · have habs : (2 : ℝ)⁻¹ ≤ |h.cellCoord x 0| := by
      rw [← norm_eq_abs_zero]; exact h.le_norm_cellCoord hx
    by_cases hc : 0 < h.cellCoord x 0
    · have h2 : (2 : ℝ)⁻¹ ≤ h.cellCoord x 0 := by rwa [abs_of_pos hc] at habs
      unfold cellFun
      rw [if_pos h2, h.θ_of_pos x hx hc, edgeHom_wR]
    · have hc' : h.cellCoord x 0 < 0 := by
        refine lt_of_le_of_ne (not_lt.1 hc) fun he ↦ ?_
        rw [he, abs_zero] at habs
        norm_num at habs
      have h2 : ¬ (2 : ℝ)⁻¹ ≤ h.cellCoord x 0 := fun h2 ↦ hc (lt_of_lt_of_le (by norm_num) h2)
      unfold cellFun
      rw [if_neg h2, h.θ_of_neg x hx hc', map_one]
  · have hlt := h.norm_cellCoord_lt_half hx
    have h2 : ¬ (2 : ℝ)⁻¹ ≤ h.cellCoord x 0 := by
      intro h2
      rw [norm_eq_abs_zero, abs_lt] at hlt
      linarith [hlt.2]
    unfold cellFun
    rw [if_neg h2, h.θ_of_notMem x hx, map_one]

theorem edgeHom_coboundary_eq (a b : FundamentalGroupoid h.cellSet) (p : a ⟶ b) :
    h.edgeHom δa δb ((h.cellFun δa δb b.as)⁻¹ * h.cellFun δa δb a.as) =
      End.of (h.τZ y a.as ≫ (FundamentalGroupoid.map (ContinuousMap.subtypeVal h.cellSet)).map p ≫
        Groupoid.inv (h.τZ y b.as)) := by
  rw [map_mul, map_inv, h.edgeHom_cellFun, h.edgeHom_cellFun]
  symm
  ext
  exact alg_cell_full _ _ _ _ _ _ (h.map_subtypeVal_cellSet p) _ _ _ _ (h.charHom_comp _ _ _)

/-- **`edgeHom` is surjective.** -/
theorem edgeHom_surjective : Function.Surjective (h.edgeHom δa δb) := by
  intro γ
  have key := map_functorHom_glueTwo h.interior_nbhd_union_interior_cellSet y (basePaths y)
    Monoid.Coprod.inl h.retr (h.cellFun δa δb) (h.agree δa δb) h.baseIncl (h.edgeHom δa δb)
    (Monoid.Coprod.lift_comp_inl _ _) h.retrHomotopy (h.τZ y) (fun a ↦ h.τZ_of_mem a.1 a.2)
    (h.edgeHom_coboundary_eq δa δb)
  refine ⟨h.leftInv δa δb (End.of (Groupoid.inv (h.τZ y (h.baseIncl y)) ≫ γ.asHom ≫
    h.τZ y (h.baseIncl y))), ?_⟩
  refine (key _).trans ?_
  ext
  change h.τZ y (h.baseIncl y) ≫ (Groupoid.inv (h.τZ y (h.baseIncl y)) ≫ γ.asHom ≫
    h.τZ y (h.baseIncl y)) ≫ Groupoid.inv (h.τZ y (h.baseIncl y)) = γ.asHom
  simp [Groupoid.inv_eq_inv]

/-- **Attaching a `1`-cell with both ends in a path-connected base.** If `C` is obtained from the
path-connected base `D` by attaching a single `1`-cell `e`, then `π₁(D, y) ∗ ℤ ≃* π₁(C, y)`: the
inclusion on the first factor, and the generator to the loop `δa ⬝ e ⬝ δb⁻¹`. -/
def edgeMulEquiv : Pi1Free y ≃* FundamentalGroup C (h.baseIncl y) :=
  MulEquiv.ofBijective (h.edgeHom δa δb)
    ⟨Function.LeftInverse.injective (g := h.leftInv δa δb)
      fun a ↦ DFunLike.congr_fun (h.leftInv_comp_edgeHom δa δb) a, h.edgeHom_surjective δa δb⟩

@[simp]
theorem edgeMulEquiv_inl (g : FundamentalGroup D y) :
    h.edgeMulEquiv δa δb (Monoid.Coprod.inl g) = FundamentalGroup.map h.baseIncl y g := by
  simp [edgeMulEquiv, edgeHom]

@[simp]
theorem edgeMulEquiv_inr :
    h.edgeMulEquiv δa δb (Monoid.Coprod.inr (FreeGroup.of ())) = h.edgeLoop δa δb := by
  simp [edgeMulEquiv, edgeHom]

end Surj

end Topology.RelCWComplex.IsOneCell

end
