/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Cells
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic
import CDCompact.Shared.AlgebraicTopology.Smith.Cellular
import TauCeti.Topology.CWComplex.Classical.Cylinder
import TauCeti.Topology.CWComplex.Classical.Subcomplex

/-!
# Relative `G`-CW complexes and the equivariant cylinder

Uniqueness up to `G`-homotopy rel `A` in OS Prop. A.6 is the existence statement applied to the
cylinder `C × I`, relative to `C × {0, 1} ∪ A × I`, with the diagonal action. This file sets up
the relative notions and the cylinder.

* `IsAdmissibleRel G C D`: for a relative CW complex `(C, D)` with an action of `G` on `↥C`, the
  base `D` is invariant, each `g` is continuous, `g` permutes the relative open cells of each
  dimension, and fixes pointwise every relative open cell it maps to itself.
* `relCellSmul`, `relCellAction`, `relCellStab`: the induced action on relative cells and the cell
  isotropy; `fix_closedCell` (the isotropy fixes the closed cell pointwise) and
  `stabilizer_eq_relCellStab`.
* `CharEquivariantRel hadm`: `g • map n j x = map n (g • j) x` on the closed ball.
* `isAdmissibleRel_subcomplex`, `charEquivariantRel_subcomplex`: an admissible, char-equivariant
  `G`-CW complex `C` relative to an invariant subcomplex `A` (TauCeti `Subcomplex.relCWComplex`,
  cells = cells of `C` not in `A`); `relCellSmul_subcomplex` identifies the cell action.
* `cylAction`: the diagonal action `g • (x, t) = (g • x, t)` on `↥(C ×ˢ univ)`; `cylHomeo`, the
  equivariant homeomorphism `↥(C ×ˢ univ) ≃ₜ ↥C × I`; `cylIncl t` (the slice `C × {t}`).
* `isAdmissibleRel_cylinder`, `charEquivariantRel_cylinder`: the cylinder `relCWComplexCylinder`
  is again an admissible char-equivariant relative `G`-CW complex, and `relCellStab_cylinder`: the
  isotropy of the cylinder cell on `j` is the isotropy of `j`.
-/

open Set Metric Topology Topology.RelCWComplex unitInterval TauCeti

namespace CDCompact.Equivariant

/-! ### Relative admissible actions -/

section Rel

variable {X : Type} [TopologicalSpace X]

/-- An admissible action on a relative CW complex `(C, D)`: continuous, preserving the base,
permuting the relative open cells of each dimension, and fixing pointwise every relative open cell
that it maps to itself. -/
structure IsAdmissibleRel (G : Type*) [Group G] (C D : Set X) [hCD : RelCWComplex C D]
    [hact : MulAction G C] : Prop where
  continuous_smul : ∀ g : G, Continuous fun x : C => g • x
  smul_base : ∀ (g : G) (x : C), (x : X) ∈ D → ((g • x : C) : X) ∈ D
  smul_openCell : ∀ (g : G) (n : ℕ) (i : cell C n), ∃ j : cell C n,
    ∀ x : C, (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n j
  fix_of_smul_openCell : ∀ (g : G) (n : ℕ) (i : cell C n) (x : C),
    (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n i → g • x = x

variable {G : Type} [Group G] {C D : Set X} [hCD : RelCWComplex C D] [hact : MulAction G C]

lemma eq_of_maps_openCell {n : ℕ} {g : G} {i j j' : cell C n}
    (hj : ∀ x : C, (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n j)
    (hj' : ∀ x : C, (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n j') :
    j = j' := by
  obtain ⟨x, hx⟩ := exists_mem_openCell n i
  have := eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨_, hj x hx, hj' x hx⟩)
  exact eq_of_heq (Sigma.mk.inj this).2

variable (hadm : IsAdmissibleRel G C D)

/-- `g • i`: the relative cell onto which `g` carries the open cell `i`. -/
noncomputable def relCellSmul (g : G) {n : ℕ} (i : cell C n) : cell C n :=
  Classical.choose (hadm.smul_openCell g n i)

lemma relCellSmul_spec (g : G) {n : ℕ} (i : cell C n) :
    ∀ x : C, (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n (relCellSmul hadm g i) :=
  Classical.choose_spec (hadm.smul_openCell g n i)

lemma relCellSmul_eq {g : G} {n : ℕ} {i j : cell C n}
    (h : ∀ x : C, (x : X) ∈ openCell n i → ((g • x : C) : X) ∈ openCell n j) :
    relCellSmul hadm g i = j :=
  eq_of_maps_openCell (relCellSmul_spec hadm g i) h

/-- The induced action on relative `n`-cells. -/
@[instance_reducible] noncomputable def relCellAction (n : ℕ) : MulAction G (cell C n) where
  smul g i := relCellSmul hadm g i
  one_smul i := relCellSmul_eq hadm (fun x hx => by rwa [one_smul])
  mul_smul g h i := relCellSmul_eq hadm (fun x hx => by
    rw [mul_smul]; exact relCellSmul_spec hadm g _ _ (relCellSmul_spec hadm h i x hx))

lemma relCellSmul_one {n : ℕ} (i : cell C n) : relCellSmul hadm (1 : G) i = i :=
  (relCellAction hadm n).one_smul i

lemma relCellSmul_mul (g h : G) {n : ℕ} (i : cell C n) :
    relCellSmul hadm (g * h) i = relCellSmul hadm g (relCellSmul hadm h i) :=
  (relCellAction hadm n).mul_smul g h i

/-- The isotropy group of a relative cell. -/
noncomputable def relCellStab {n : ℕ} (j : cell C n) : Subgroup G :=
  @MulAction.stabilizer G (cell C n) _ (relCellAction hadm n) j

lemma mem_relCellStab_iff {n : ℕ} {g : G} {j : cell C n} :
    g ∈ relCellStab hadm j ↔ relCellSmul hadm g j = j := Iff.rfl

variable [T2Space X]

/-- The isotropy of a relative cell fixes its closed cell pointwise. -/
lemma fix_closedCell {g : G} {n : ℕ} {j : cell C n} (hg : g ∈ relCellStab hadm j) (x : C)
    (hx : (x : X) ∈ closedCell n j) : g • x = x := by
  rw [mem_relCellStab_iff] at hg
  have hcl : IsClosed {y : C | g • y = y} := isClosed_eq (hadm.continuous_smul g) continuous_id
  have hsub : (Subtype.val ⁻¹' openCell n j : Set C) ⊆ {y : C | g • y = y} := fun y hy =>
    hadm.fix_of_smul_openCell g n j y hy (by have := relCellSmul_spec hadm g j y hy; rwa [hg] at this)
  have hclo : closure (Subtype.val ⁻¹' openCell n j : Set C) = Subtype.val ⁻¹' closedCell n j := by
    rw [Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image,
      Subtype.image_preimage_coe, inter_eq_right.mpr (openCell_subset_complex n j),
      closure_openCell_eq_closedCell]
  exact closure_minimal hsub hcl (by rw [hclo]; exact hx)

/-- Points of an open relative cell have the isotropy of the cell as stabilizer. -/
lemma stabilizer_eq_relCellStab {n : ℕ} {j : cell C n} {x : C} (hx : (x : X) ∈ openCell n j) :
    MulAction.stabilizer G x = relCellStab hadm j := by
  ext g
  rw [MulAction.mem_stabilizer_iff, mem_relCellStab_iff]
  constructor
  · intro h
    refine (relCellSmul_eq hadm (j := j) fun y hy => ?_)
    have h1 := relCellSmul_spec hadm g j x hx
    rw [h] at h1
    have : (⟨n, relCellSmul hadm g j⟩ : Σ n, cell C n) = ⟨n, j⟩ :=
      eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨x, h1, hx⟩)
    rw [← eq_of_heq (Sigma.mk.inj this).2]
    exact relCellSmul_spec hadm g j y hy
  · intro h
    exact hadm.fix_of_smul_openCell g n j x hx (by
      have := relCellSmul_spec hadm g j x hx
      rwa [h] at this)

/-- The action carries the characteristic maps of the relative cells to characteristic maps. -/
def CharEquivariantRel : Prop :=
  ∀ (g : G) (n : ℕ) (j : cell C n) (x : Fin n → ℝ), x ∈ closedBall 0 1 →
    ∀ hxC : map n j x ∈ C, ((g • (⟨map n j x, hxC⟩ : C) : C) : X) = map n (relCellSmul hadm g j) x

end Rel

/-! ### A `G`-CW complex relative to an invariant subcomplex -/

section Subcomplex

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]
  {C : Set X} [CWComplex C] [MulAction G C] (hadm : IsAdmissibleAction G C)
  (A : CWComplex.Subcomplex C) (hA : IsInvariantSubcomplex G A)

include hadm hA in
lemma cellSmul_notMem_subcomplex (g : G) {n : ℕ} {i : cell C n} (hi : i ∉ A.I n) :
    Smith.cellSmul hadm g i ∉ A.I n := by
  intro hj
  obtain ⟨x, hx⟩ := exists_mem_openCell n i
  have hgx : ((g • x : C) : X) ∈ (A : Set X) :=
    CWComplex.Subcomplex.openCell_subset_of_mem A hj (Smith.cellSmul_spec hadm g i x hx)
  have := hA g⁻¹ _ hgx
  rw [inv_smul_smul] at this
  exact Set.disjoint_left.mp (CWComplex.Subcomplex.disjoint_openCell_subcomplex_of_notMem A hi)
    hx this

include hadm hA in
/-- An admissible `G`-CW complex is an admissible relative `G`-CW complex relative to an invariant
subcomplex. -/
theorem isAdmissibleRel_subcomplex :
    IsAdmissibleRel G C (A : Set X) (hCD := A.relCWComplex) := by
  refine IsAdmissibleRel.mk (hCD := A.relCWComplex) hadm.continuous_smul
    (fun g x hx => hA g x hx) (fun g n i => ?_)
    (fun g n i x hx hgx => hadm.fix_of_smul_openCell g n i.1 x hx hgx)
  exact ⟨⟨Smith.cellSmul hadm g i.1, cellSmul_notMem_subcomplex hadm A hA g i.2⟩,
    fun x hx => Smith.cellSmul_spec hadm g i.1 x hx⟩

include hA in
/-- The relative cell action is the cell action of `C`. -/
lemma relCellSmul_subcomplex (g : G) {n : ℕ} (i : @cell X _ C A A.relCWComplex n) :
    (A.relCWComplexCellEquiv n
        (relCellSmul (hCD := A.relCWComplex) (isAdmissibleRel_subcomplex hadm A hA) g i) :
        cell C n) = Smith.cellSmul hadm g (A.relCWComplexCellEquiv n i : cell C n) := by
  have h1 := relCellSmul_spec (hCD := A.relCWComplex) (isAdmissibleRel_subcomplex hadm A hA) g i
  exact (Smith.cellSmul_eq hadm (fun x hx => h1 x hx)).symm

include hA in
lemma relCellStab_subcomplex {n : ℕ} (i : @cell X _ C A A.relCWComplex n) :
    relCellStab (hCD := A.relCWComplex) (isAdmissibleRel_subcomplex hadm A hA) i =
      cellStab hadm (A.relCWComplexCellEquiv n i : cell C n) := by
  ext g
  rw [mem_relCellStab_iff (hCD := A.relCWComplex), mem_cellStab_iff,
    ← relCellSmul_subcomplex hadm A hA g i]
  exact ⟨fun h => by rw [h], fun h => (A.relCWComplexCellEquiv n).injective (Subtype.ext h)⟩

include hA in
lemma charEquivariantRel_subcomplex (hc : Smith.CharEquivariant hadm) :
    CharEquivariantRel (hCD := A.relCWComplex) (isAdmissibleRel_subcomplex hadm A hA) := by
  intro g n j x hx hxC
  have := relCellSmul_subcomplex hadm A hA g j
  exact (hc g n (A.relCWComplexCellEquiv n j : cell C n) x hx hxC).trans (by rw [← this]; rfl)

end Subcomplex

/-! ### The diagonal action on the cylinder -/

section CylAction

variable {X : Type} [TopologicalSpace X] {G : Type} [Group G] {C : Set X} [MulAction G C]

/-- The diagonal action `g • (x, t) = (g • x, t)` on the cylinder `↥(C ×ˢ univ)`. -/
@[reducible] def cylAction : MulAction G (C ×ˢ (univ : Set I) : Set (X × I)) where
  smul g p := ⟨(((g • (⟨p.1.1, p.2.1⟩ : C) : C) : X), p.1.2), Subtype.prop _, mem_univ _⟩
  one_smul _ := Subtype.ext (Prod.ext (congrArg Subtype.val (one_smul G _)) rfl)
  mul_smul g h _ := Subtype.ext (Prod.ext (congrArg Subtype.val (mul_smul g h _)) rfl)

attribute [local instance] cylAction

@[simp] lemma cyl_smul_fst (g : G) (p : (C ×ˢ (univ : Set I) : Set (X × I))) :
    (g • p : (C ×ˢ (univ : Set I) : Set (X × I))).1.1 = ((g • (⟨p.1.1, p.2.1⟩ : C) : C) : X) :=
  rfl

@[simp] lemma cyl_smul_snd (g : G) (p : (C ×ˢ (univ : Set I) : Set (X × I))) :
    (g • p : (C ×ˢ (univ : Set I) : Set (X × I))).1.2 = p.1.2 := rfl

lemma cyl_smul_val (g : G) (y : X × I) (hy : y ∈ C ×ˢ (univ : Set I)) (hyC : y.1 ∈ C) :
    ((g • (⟨y, hy⟩ : (C ×ˢ (univ : Set I) : Set (X × I))) : _) : X × I) =
      (((g • (⟨y.1, hyC⟩ : C) : C) : X), y.2) := rfl

/-- Cylinder points are pairs: `↥(C ×ˢ univ) ≃ₜ ↥C × I`. -/
def cylHomeo : (C ×ˢ (univ : Set I) : Set (X × I)) ≃ₜ C × I where
  toFun p := (⟨p.1.1, p.2.1⟩, p.1.2)
  invFun q := ⟨(q.1.1, q.2), q.1.2, mem_univ _⟩
  left_inv _ := rfl
  right_inv _ := rfl
  continuous_toFun := ((continuous_fst.comp continuous_subtype_val).subtype_mk _).prodMk
    (continuous_snd.comp continuous_subtype_val)
  continuous_invFun := ((continuous_subtype_val.comp continuous_fst).prodMk continuous_snd).subtype_mk _

@[simp] lemma cylHomeo_apply (p : (C ×ˢ (univ : Set I) : Set (X × I))) :
    cylHomeo p = (⟨p.1.1, p.2.1⟩, p.1.2) := rfl

@[simp] lemma cylHomeo_symm_apply (q : C × I) :
    (cylHomeo (C := C)).symm q = ⟨(q.1.1, q.2), q.1.2, mem_univ _⟩ := rfl

/-- `cylHomeo` is equivariant for the action `g • (x, t) = (g • x, t)` on `↥C × I`. -/
lemma cylHomeo_smul (g : G) (p : (C ×ˢ (univ : Set I) : Set (X × I))) :
    cylHomeo (g • p) = (g • (cylHomeo p).1, (cylHomeo p).2) := rfl

lemma cylHomeo_symm_smul (g : G) (x : C) (t : I) :
    (cylHomeo (C := C)).symm (g • x, t) = g • (cylHomeo (C := C)).symm (x, t) := rfl

/-- The slice `C × {t}` of the cylinder. -/
def cylIncl (t : I) : C(C, (C ×ˢ (univ : Set I) : Set (X × I))) :=
  ⟨fun x => ⟨(x.1, t), x.2, mem_univ _⟩,
    ((continuous_subtype_val.prodMk continuous_const).subtype_mk _)⟩

@[simp] lemma cylIncl_apply (t : I) (x : C) :
    cylIncl t x = ⟨((x : X), t), x.2, mem_univ _⟩ := rfl

/-- The diagonal action restricts to the given action on each slice `C × {t}`. -/
lemma smul_cylIncl (g : G) (t : I) (x : C) : g • cylIncl t x = cylIncl t (g • x) := rfl

lemma continuous_cyl_smul (hg : ∀ g : G, Continuous fun x : C => g • x) (g : G) :
    Continuous fun p : (C ×ˢ (univ : Set I) : Set (X × I)) => g • p := by
  have : (fun p : (C ×ˢ (univ : Set I) : Set (X × I)) => g • p) =
      (cylHomeo (C := C)).symm ∘ (Prod.map (fun x : C => g • x) id) ∘ cylHomeo := rfl
  rw [this]
  exact (cylHomeo (C := C)).symm.continuous.comp (((hg g).prodMap continuous_id).comp
    cylHomeo.continuous)

end CylAction

/-! ### The cylinder is an admissible relative `G`-CW complex -/

section Cylinder

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]
  {C D : Set X} [RelCWComplex C D] [MulAction G C] (hadm : IsAdmissibleRel G C D)

attribute [local instance] cylAction relCWComplexCylinder

lemma init_mem_closedBall {n : ℕ} {x : Fin (n + 1) → ℝ}
    (hx : x ∈ closedBall (0 : Fin (n + 1) → ℝ) 1) :
    Fin.init x ∈ closedBall (0 : Fin n → ℝ) 1 := by
  rw [mem_closedBall_zero_iff] at hx ⊢
  refine (pi_norm_le_iff_of_nonneg zero_le_one).2 fun k => ?_
  exact (norm_le_pi_norm x k.castSucc).trans hx

include hadm in
lemma cyl_smul_mem_openCell (g : G) {n : ℕ}
    (i : @cell (X × I) _ (C ×ˢ univ) _ (relCWComplexCylinder C D) (n + 1))
    (p : (C ×ˢ (univ : Set I) : Set (X × I)))
    (hp : (p : X × I) ∈ @openCell (X × I) _ (C ×ˢ univ) _ (relCWComplexCylinder C D) (n + 1) i) :
    ((g • p : (C ×ˢ (univ : Set I) : Set (X × I))) : X × I) ∈
      @openCell (X × I) _ (C ×ˢ univ) _ (relCWComplexCylinder C D) (n + 1)
        ((cellCylinderEquiv n).symm (relCellSmul hadm g (cellCylinderEquiv n i))) := by
  rw [openCell_relCWComplexCylinder] at hp ⊢
  rw [Equiv.apply_symm_apply]
  exact ⟨relCellSmul_spec hadm g _ ⟨p.1.1, p.2.1⟩ hp.1, hp.2⟩

include hadm in
/-- **The cylinder on an admissible relative `G`-CW complex, with the diagonal action, is an
admissible relative `G`-CW complex.** -/
theorem isAdmissibleRel_cylinder :
    IsAdmissibleRel G (C ×ˢ (univ : Set I)) (C ×ˢ {0, 1} ∪ D ×ˢ univ)
      (hCD := relCWComplexCylinder C D) := by
  refine ⟨continuous_cyl_smul hadm.continuous_smul, fun g p hp => ?_, fun g n i => ?_,
    fun g n i p hp hgp => ?_⟩
  · rcases hp with ⟨h1, h2⟩ | ⟨h1, h2⟩
    · exact Or.inl ⟨Subtype.prop _, h2⟩
    · exact Or.inr ⟨hadm.smul_base g ⟨p.1.1, p.2.1⟩ h1, h2⟩
  · cases n with
    | zero => exact isEmptyElim i
    | succ n => exact ⟨_, fun p hp => cyl_smul_mem_openCell hadm g i p hp⟩
  · cases n with
    | zero => exact isEmptyElim i
    | succ n =>
      rw [openCell_relCWComplexCylinder] at hp hgp
      have := hadm.fix_of_smul_openCell g n (cellCylinderEquiv n i) ⟨p.1.1, p.2.1⟩ hp.1 hgp.1
      exact Subtype.ext (Prod.ext (congrArg Subtype.val this) rfl)

/-- The cell action on the cylinder is the cell action on `C`, shifted up one dimension. -/
lemma relCellSmul_cylinder (g : G) {n : ℕ}
    (i : @cell (X × I) _ (C ×ˢ univ) _ (relCWComplexCylinder C D) (n + 1)) :
    cellCylinderEquiv n (relCellSmul (isAdmissibleRel_cylinder hadm) g i) =
      relCellSmul hadm g (cellCylinderEquiv n i) := by
  rw [relCellSmul_eq (isAdmissibleRel_cylinder hadm) (cyl_smul_mem_openCell hadm g i),
    Equiv.apply_symm_apply]

/-- **Isotropy of cylinder cells.** The stabilizer of the cylinder cell on `j` is the stabilizer
of `j`. -/
lemma relCellStab_cylinder {n : ℕ}
    (i : @cell (X × I) _ (C ×ˢ univ) _ (relCWComplexCylinder C D) (n + 1)) :
    relCellStab (isAdmissibleRel_cylinder hadm) i = relCellStab hadm (cellCylinderEquiv n i) := by
  ext g
  rw [mem_relCellStab_iff, mem_relCellStab_iff, ← relCellSmul_cylinder hadm g i]
  exact (cellCylinderEquiv n).injective.eq_iff.symm

/-- The cylinder on a char-equivariant relative `G`-CW complex is char-equivariant. -/
theorem charEquivariantRel_cylinder (hc : CharEquivariantRel hadm) :
    CharEquivariantRel (isAdmissibleRel_cylinder hadm) := by
  intro g n
  cases n with
  | zero => intro i; exact isEmptyElim i
  | succ n =>
    intro i x hx hxC
    have key : relCellSmul (isAdmissibleRel_cylinder hadm) g i =
        (cellCylinderEquiv n).symm (relCellSmul hadm g (cellCylinderEquiv n i)) := by
      rw [← relCellSmul_cylinder hadm g i, Equiv.symm_apply_apply]
    have hm := map_relCWComplexCylinder_apply i x
    have h1 : map n (cellCylinderEquiv n i) (Fin.init x) ∈ C := by
      have := hxC.1; rwa [hm] at this
    have e : (⟨(map (n + 1) i x).1, hxC.1⟩ : C) = ⟨_, h1⟩ :=
      Subtype.ext (show (map (n + 1) i x).1 = _ by rw [hm])
    rw [key, cyl_smul_val g _ hxC hxC.1, e, hc g n _ (Fin.init x) (init_mem_closedBall hx) h1]
    simp only [map_relCWComplexCylinder_apply, Equiv.apply_symm_apply]

end Cylinder

end CDCompact.Equivariant
