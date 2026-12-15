/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Cylinder
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.HomotopyAPI
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Basic
import CDCompact.Shared.AlgebraicTopology.Smith.Theorem
import TauCeti.Topology.CWComplex.Classical.Extension

/-!
# Equivariant extension and homotopy for `G`-CW complexes

* `exists_gMap_extension_rel`: the **equivariant extension lemma** for an admissible relative
  `G`-CW complex `(C, D)` with equivariant characteristic maps (`CharEquivariantRel`). If for every
  relative `n`-cell `j` every map `S^{n-1} → Y^{G_j}` is nullhomotopic, every `G`-map `D → Y`
  extends to a `G`-map `C → Y`. The extension is built skeleton by skeleton: on a chosen
  representative `r` of each orbit of `n`-cells the attaching map lands in `Y^{G_r}` (the isotropy
  fixes the closed cell pointwise) and is extended over the ball inside `Y^{G_r}`; on the cell
  `g • r` one uses `g •` of that extension (`exists_gStage_succ`).
* `gHomotopicRel_of_rel`: uniqueness up to `G`-homotopy rel `D`, from the extension lemma on the
  cylinder `C × I` relative to `C × {0, 1} ∪ D × I`.
* `exists_gMap_extension_of_charEquivariant`, `gHomotopicRel_of_charEquivariant`: the same for an
  admissible `G`-CW complex with equivariant characteristic maps, relative to an invariant
  subcomplex; `subcomplexReparam`, `subcomplexReoriented`, `mem_cellStab_reoriented_iff` let one
  pass to the reoriented CW structure (`Smith.reoriented`, same cells), which has equivariant
  characteristic maps.
-/

open Set Metric Topology Topology.RelCWComplex unitInterval TauCeti

namespace CDCompact.Equivariant

/-- Evaluating a map on `Unit × S` at equal points. -/
lemma apply_unit_congr {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y] {S : Set X}
    (f : C(Unit × S, Y)) {x x' : X} (hx : x ∈ S) (hx' : x' ∈ S) (h : x = x') :
    f ((), ⟨x, hx⟩) = f ((), ⟨x', hx'⟩) := by
  subst h; rfl

/-! ### The equivariant extension lemma for relative complexes -/

section Core

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]
  {C D : Set X} [hCD : RelCWComplex C D] [MulAction G C] (hadm : IsAdmissibleRel G C D)
  {Y : Type} [TopologicalSpace Y] [MulAction G Y] [ContinuousConstSMul G Y]

include hadm in
/-- The skeleta of an admissible relative `G`-CW complex are invariant. -/
lemma smul_mem_skeletonLT (g : G) (n : ℕ) (x : C)
    (hx : (x : X) ∈ (skeletonLT C (n : ℕ∞) : Set X)) :
    ((g • x : C) : X) ∈ (skeletonLT C (n : ℕ∞) : Set X) := by
  induction n generalizing x with
  | zero =>
    have h0 : (skeletonLT C ((0 : ℕ) : ℕ∞) : Set X) = D := skeletonLT_zero_eq_base
    rw [h0] at hx ⊢
    exact hadm.smul_base g x hx
  | succ n ih =>
    by_cases h : ∃ j : cell C n, (x : X) ∈ openCell n j
    · obtain ⟨j, hj⟩ := h
      rw [Nat.cast_succ]
      exact openCell_subset_skeletonLT n (relCellSmul hadm g j) (relCellSmul_spec hadm g j x hj)
    · exact skeletonLT_mono (by exact_mod_cast n.le_succ)
        (ih x (mem_skeletonLT_of_forall_notMem_openCell n hx (not_exists.1 h)))

/-- A map on (`Unit ×`) the `n`-skeleton is equivariant. -/
def IsGStage (n : ℕ) (f : C(Unit × (skeletonLT C (n : ℕ∞) : Set X), Y)) : Prop :=
  ∀ (g : G) (x : C) (hx : (x : X) ∈ (skeletonLT C (n : ℕ∞) : Set X)),
    f ((), ⟨((g • x : C) : X), smul_mem_skeletonLT hadm g n x hx⟩) = g • f ((), ⟨x, hx⟩)

/-- A chosen representative of the orbit of a relative cell. -/
noncomputable def cellRep {n : ℕ} (j : cell C n) : cell C n :=
  letI := relCellAction hadm n
  (Quotient.mk (MulAction.orbitRel G (cell C n)) j).out

omit [T2Space X] in
lemma exists_relCellSmul_cellRep {n : ℕ} (j : cell C n) :
    ∃ g : G, relCellSmul hadm g (cellRep hadm j) = j := by
  let _ := relCellAction hadm n
  obtain ⟨g, hg⟩ := Quotient.mk_out (s := MulAction.orbitRel G (cell C n)) j
  have hg' : g • j = (Quotient.mk (MulAction.orbitRel G (cell C n)) j).out := hg
  refine ⟨g⁻¹, ?_⟩
  show g⁻¹ • (Quotient.mk (MulAction.orbitRel G (cell C n)) j).out = j
  rw [← hg', inv_smul_smul]

omit [T2Space X] in
lemma cellRep_relCellSmul (g : G) {n : ℕ} (j : cell C n) :
    cellRep hadm (relCellSmul hadm g j) = cellRep hadm j := by
  let _ := relCellAction hadm n
  show (Quotient.mk (MulAction.orbitRel G (cell C n)) (g • j)).out =
    (Quotient.mk (MulAction.orbitRel G (cell C n)) j).out
  rw [Quotient.sound (s := MulAction.orbitRel G (cell C n)) (a := g • j) (b := j) ⟨g, rfl⟩]

/-- An element carrying the representative `cellRep j` to `j`. -/
noncomputable def cellElt {n : ℕ} (j : cell C n) : G :=
  Classical.choose (exists_relCellSmul_cellRep hadm j)

omit [T2Space X] in
lemma cellElt_spec {n : ℕ} (j : cell C n) :
    relCellSmul hadm (cellElt hadm j) (cellRep hadm j) = j :=
  Classical.choose_spec (exists_relCellSmul_cellRep hadm j)

/-- **Equivariant extension over the `n`-cells.** -/
theorem exists_gStage_succ (hc : CharEquivariantRel hadm) {n : ℕ}
    (hsph : ∀ (j : cell C n)
      (φ : C(sphere (0 : Fin n → ℝ) 1, fixedPts G (Y := Y) (relCellStab hadm j))),
      φ.Nullhomotopic)
    (f : C(Unit × (skeletonLT C (n : ℕ∞) : Set X), Y)) (hf : IsGStage hadm n f) :
    ∃ F : C(Unit × (skeletonLT C ((n + 1 : ℕ) : ℕ∞) : Set X), Y), IsGStage hadm (n + 1) F ∧
      ∀ (z : Unit) (x : X) (hx : x ∈ (skeletonLT C (n : ℕ∞) : Set X)),
        F (z, ⟨x, skeletonLT_mono (by exact_mod_cast n.le_succ) hx⟩) = f (z, ⟨x, hx⟩) := by
  have hmC : ∀ (r : cell C n) (y : Fin n → ℝ), y ∈ closedBall (0 : Fin n → ℝ) 1 →
      map n r y ∈ C :=
    fun r y hy => closedCell_subset_complex n r ⟨y, hy, rfl⟩
  -- The attaching map of `r` lands in the fixed points of the isotropy of `r`.
  have hfr : ∀ (r : cell C n) (y : Fin n → ℝ) (hy : y ∈ sphere (0 : Fin n → ℝ) 1),
      f ((), ⟨map n r y, cellFrontier_subset_skeletonLT n r ⟨y, hy, rfl⟩⟩) ∈
        fixedPts G (Y := Y) (relCellStab hadm r) := by
    intro r y hy h hh
    have hx := hmC r y (sphere_subset_closedBall hy)
    have hfx := fix_closedCell hadm hh ⟨map n r y, hx⟩ ⟨y, sphere_subset_closedBall hy, rfl⟩
    exact (hf h ⟨map n r y, hx⟩ (cellFrontier_subset_skeletonLT n r ⟨y, hy, rfl⟩)).symm.trans
      (apply_unit_congr f _ _ (congrArg Subtype.val hfx))
  -- Extend it over the ball inside the fixed points.
  have hext : ∀ r : cell C n, ∃ E : C(closedBall (0 : Fin n → ℝ) 1,
      fixedPts G (Y := Y) (relCellStab hadm r)),
      ∀ (y : closedBall (0 : Fin n → ℝ) 1) (hy : (y : Fin n → ℝ) ∈ sphere (0 : Fin n → ℝ) 1),
        (E y : Y) = f ((), ⟨map n r y, cellFrontier_subset_skeletonLT n r ⟨y, hy, rfl⟩⟩) := by
    intro r
    let φ : C(sphere (0 : Fin n → ℝ) 1, fixedPts G (Y := Y) (relCellStab hadm r)) :=
      ⟨fun y => ⟨_, hfr r y y.2⟩, Continuous.subtype_mk (f.continuous.comp
        (continuous_const.prodMk (((continuousOn n r).comp_continuous continuous_subtype_val
          fun y ↦ sphere_subset_closedBall y.2).subtype_mk _))) _⟩
    obtain ⟨E, hE⟩ := (φ.nullhomotopic_iff_exists_extension_closedBall).1 (hsph r φ)
    exact ⟨E, fun y hy => congrArg Subtype.val (hE ⟨y, hy⟩)⟩
  choose E hE using hext
  -- Translate over the orbits.
  let K : cell C n → C(Unit × closedBall (0 : Fin n → ℝ) 1, Y) := fun j =>
    ⟨fun p => cellElt hadm j • (E (cellRep hadm j) p.2 : Y),
      (continuous_const_smul _).comp
        (continuous_subtype_val.comp ((E _).continuous.comp continuous_snd))⟩
  have hK : ∀ j (z : Unit) (y : closedBall (0 : Fin n → ℝ) 1)
      (hy : (y : Fin n → ℝ) ∈ sphere (0 : Fin n → ℝ) 1),
      K j (z, y) = f (z, ⟨map n j y, cellFrontier_subset_skeletonLT n j ⟨y, hy, rfl⟩⟩) := by
    intro j z y hy
    have hx := hmC (cellRep hadm j) y y.2
    show cellElt hadm j • (E (cellRep hadm j) y : Y) = _
    rw [hE _ y hy]
    refine (hf (cellElt hadm j) ⟨_, hx⟩
      (cellFrontier_subset_skeletonLT n _ ⟨y, hy, rfl⟩)).symm.trans ?_
    exact apply_unit_congr f _ _ ((hc _ n _ y y.2 hx).trans (by rw [cellElt_spec]))
  obtain ⟨F, hF₁, hF₂⟩ := exists_continuousMap_prod_skeletonLT_succ f K hK
  refine ⟨F, fun g x hx => ?_, hF₁⟩
  by_cases h : ∃ j : cell C n, (x : X) ∈ openCell n j
  · obtain ⟨j, hj⟩ := h
    obtain ⟨y, hxy⟩ : ∃ y : closedBall (0 : Fin n → ℝ) 1, map n j y = x :=
      ⟨⟨(map n j).symm x, ball_subset_closedBall (map_symm_mem_ball n hj)⟩,
        (map n j).right_inv (by rw [target_map_eq_openCell]; exact hj)⟩
    have hxC : map n j y ∈ C := hmC j y y.2
    have hgx : ((g • x : C) : X) = map n (relCellSmul hadm g j) y := by
      have e : x = ⟨map n j y, hxC⟩ := Subtype.ext hxy.symm
      rw [e]; exact hc g n j y y.2 hxC
    have h1 : F ((), ⟨(x : X), hx⟩) = K j ((), y) :=
      (apply_unit_congr F _ _ hxy.symm).trans (hF₂ j () y)
    rw [h1]
    refine (apply_unit_congr F _ _ hgx).trans ((hF₂ _ () y).trans ?_)
    show cellElt hadm (relCellSmul hadm g j) • (E (cellRep hadm (relCellSmul hadm g j)) y : Y) =
      g • cellElt hadm j • (E (cellRep hadm j) y : Y)
    have hr := cellRep_relCellSmul hadm g j
    have hsp1 := cellElt_spec hadm j
    have hsp2 := cellElt_spec hadm (relCellSmul hadm g j)
    generalize cellElt hadm (relCellSmul hadm g j) = a at hsp2 ⊢
    generalize cellElt hadm j = b at hsp1 ⊢
    generalize cellRep hadm (relCellSmul hadm g j) = r' at hr hsp2 ⊢
    subst hr
    generalize cellRep hadm j = r at hsp1 hsp2 ⊢
    have hk : a⁻¹ * g * b ∈ relCellStab hadm r := by
      rw [mem_relCellStab_iff, relCellSmul_mul, relCellSmul_mul, hsp1, ← hsp2,
        ← relCellSmul_mul, inv_mul_cancel, relCellSmul_one]
    have hfix : (a⁻¹ * g * b) • (E r y : Y) = E r y := (E r y).2 _ hk
    calc a • (E r y : Y) = a • ((a⁻¹ * g * b) • (E r y : Y)) := by rw [hfix]
      _ = g • b • (E r y : Y) := by rw [smul_smul, smul_smul]; simp [mul_assoc]
  · have hxn := mem_skeletonLT_of_forall_notMem_openCell n hx (not_exists.1 h)
    have hgn := smul_mem_skeletonLT hadm g n x hxn
    exact (hF₁ () _ hgn).trans ((hf g x hxn).trans (congrArg (g • ·) (hF₁ () _ hxn).symm))

variable {hadm} in
/-- The successive equivariant extensions over the skeleta. -/
noncomputable def gExtSeq (hc : CharEquivariantRel hadm)
    (hsph : ∀ (n : ℕ) (j : cell C n)
      (φ : C(sphere (0 : Fin n → ℝ) 1, fixedPts G (Y := Y) (relCellStab hadm j))),
      φ.Nullhomotopic)
    (f : C(Unit × (skeletonLT C ((0 : ℕ) : ℕ∞) : Set X), Y)) (hf : IsGStage hadm 0 f) :
    (j : ℕ) → {F : C(Unit × (skeletonLT C ((0 + j : ℕ) : ℕ∞) : Set X), Y) //
      IsGStage hadm (0 + j) F}
  | 0 => ⟨f, hf⟩
  | j + 1 =>
    ⟨(exists_gStage_succ hadm hc (hsph (0 + j)) (gExtSeq hc hsph f hf j).1
      (gExtSeq hc hsph f hf j).2).choose,
     (exists_gStage_succ hadm hc (hsph (0 + j)) (gExtSeq hc hsph f hf j).1
      (gExtSeq hc hsph f hf j).2).choose_spec.1⟩

lemma gExtSeq_succ_apply (hc : CharEquivariantRel hadm)
    (hsph : ∀ (n : ℕ) (j : cell C n)
      (φ : C(sphere (0 : Fin n → ℝ) 1, fixedPts G (Y := Y) (relCellStab hadm j))),
      φ.Nullhomotopic)
    (f : C(Unit × (skeletonLT C ((0 : ℕ) : ℕ∞) : Set X), Y)) (hf : IsGStage hadm 0 f)
    (j : ℕ) (z : Unit) (x : X) (hx : x ∈ (skeletonLT C ((0 + j : ℕ) : ℕ∞) : Set X)) :
    (gExtSeq hc hsph f hf (j + 1)).1
        (z, ⟨x, skeletonLT_mono (by exact_mod_cast (0 + j).le_succ) hx⟩) =
      (gExtSeq hc hsph f hf j).1 (z, ⟨x, hx⟩) :=
  (exists_gStage_succ hadm hc (hsph (0 + j)) (gExtSeq hc hsph f hf j).1
    (gExtSeq hc hsph f hf j).2).choose_spec.2 z x hx

/-- **Equivariant extension lemma** ([OS02, Prop. A.6], existence, relative form). Let `(C, D)` be
an admissible relative `G`-CW complex with equivariant characteristic maps, and `Y` a `G`-space
such that for every relative `n`-cell `j` every map `S^{n-1} → Y^{G_j}` is nullhomotopic. Then
every `G`-map `D → Y` extends to a `G`-map `C → Y`. -/
theorem exists_gMap_extension_rel (hc : CharEquivariantRel hadm)
    (hsph : ∀ (n : ℕ) (j : cell C n)
      (φ : C(sphere (0 : Fin n → ℝ) 1, fixedPts G (Y := Y) (relCellStab hadm j))),
      φ.Nullhomotopic)
    (f : C(D, Y)) (hf : ∀ (g : G) (x : C) (hx : (x : X) ∈ D),
      f ⟨((g • x : C) : X), hadm.smul_base g x hx⟩ = g • f ⟨x, hx⟩) :
    ∃ F : C(C, Y), IsGMap G F ∧ ∀ (x : C) (hx : (x : X) ∈ D), F x = f ⟨x, hx⟩ := by
  have h0 : (skeletonLT C ((0 : ℕ) : ℕ∞) : Set X) = D := skeletonLT_zero_eq_base
  let f₀ : C(Unit × (skeletonLT C ((0 : ℕ) : ℕ∞) : Set X), Y) :=
    (f.comp ⟨Set.inclusion h0.le, continuous_inclusion h0.le⟩).comp ⟨Prod.snd, continuous_snd⟩
  have hf₀ : IsGStage hadm 0 f₀ := fun g x hx => hf g x (h0.le hx)
  obtain ⟨Φ, hΦ⟩ := exists_continuousMap_prod_complex_of_skeletonLT (k := 0)
    (fun j => (gExtSeq hc hsph f₀ hf₀ j).1) (gExtSeq_succ_apply hadm hc hsph f₀ hf₀)
  refine ⟨Φ.comp ⟨fun x => ((), x), by fun_prop⟩, fun g x => ?_, fun x hx => ?_⟩
  · obtain ⟨j, hj⟩ := exists_mem_skeletonLT_add 0 x.2
    have hgj := smul_mem_skeletonLT hadm g (0 + j) x hj
    exact (hΦ j () _ hgj).trans (((gExtSeq hc hsph f₀ hf₀ j).2 g x hj).trans
      (congrArg (g • ·) (hΦ j () _ hj).symm))
  · exact hΦ 0 () x (h0.ge hx)

end Core

/-! ### Uniqueness up to `G`-homotopy, relative form -/

section Uniq

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]
  {C D : Set X} [hCD : RelCWComplex C D] [MulAction G C] (hadm : IsAdmissibleRel G C D)
  {Y : Type} [TopologicalSpace Y] [MulAction G Y] [ContinuousConstSMul G Y]

attribute [local instance] cylAction relCWComplexCylinder

omit [T2Space X] in
lemma cylBase_fst_mem {p : X × I} (hp : p ∈ (C ×ˢ {0, 1} ∪ D ×ˢ univ : Set (X × I))) :
    p.1 ∈ C :=
  hp.elim (fun h => h.1) (fun h => base_subset_complex h.1)

/-- The map `F₀` on `C × [0, 1/2]`, `F₁` on `C × (1/2, 1]`, as a function. -/
noncomputable def cylBaseFun (F₀ F₁ : C(C, Y)) (p : X × I) (hp : p.1 ∈ C) : Y :=
  if (p.2 : ℝ) ≤ 1 / 2 then F₀ ⟨p.1, hp⟩ else F₁ ⟨p.1, hp⟩

omit [T2Space X] [MulAction G Y] [ContinuousConstSMul G Y] in
/-- The map on `C × {0, 1} ∪ D × I` given by `F₀` on `C × 0`, `F₁` on `C × 1`, and
`F₀ = F₁` on `D × I`. -/
noncomputable def cylBaseMap (F₀ F₁ : C(C, Y)) (h : ∀ x : C, (x : X) ∈ D → F₀ x = F₁ x) :
    C((C ×ˢ {0, 1} ∪ D ×ˢ univ : Set (X × I)), Y) where
  toFun p := cylBaseFun F₀ F₁ p.1 (cylBase_fst_mem p.2)
  continuous_toFun := by
    have hp : Continuous fun p : (C ×ˢ {0, 1} ∪ D ×ˢ univ : Set (X × I)) =>
        (⟨(p : X × I).1, cylBase_fst_mem p.2⟩ : C) :=
      (continuous_fst.comp continuous_subtype_val).subtype_mk _
    refine Continuous.if_le (F₀.continuous.comp hp) (F₁.continuous.comp hp)
      (continuous_subtype_val.comp (continuous_snd.comp continuous_subtype_val))
      continuous_const fun p hp' => ?_
    rcases p.2 with ⟨-, h01⟩ | ⟨hD, -⟩
    · exfalso
      rcases h01 with h0 | h1
      · have : ((p : X × I).2 : ℝ) = 0 := by rw [h0]; rfl
        rw [this] at hp'; norm_num at hp'
      · have : ((p : X × I).2 : ℝ) = 1 := by rw [Set.mem_singleton_iff.1 h1]; rfl
        rw [this] at hp'; norm_num at hp'
    · exact h ⟨_, cylBase_fst_mem p.2⟩ hD

omit [T2Space X] [MulAction G Y] [ContinuousConstSMul G Y] in
lemma cylBaseMap_apply (F₀ F₁ : C(C, Y)) (h : ∀ x : C, (x : X) ∈ D → F₀ x = F₁ x)
    (p : X × I) (hp : p ∈ (C ×ˢ {0, 1} ∪ D ×ˢ univ : Set (X × I))) :
    cylBaseMap F₀ F₁ h ⟨p, hp⟩ = cylBaseFun F₀ F₁ p (cylBase_fst_mem hp) := rfl

/-- **Uniqueness up to `G`-homotopy rel `D`** ([OS02, Prop. A.6], relative form). If for every
relative `n`-cell `j` every map `S^n → Y^{G_j}` is nullhomotopic, two `G`-maps `C → Y` agreeing
on `D` are `G`-homotopic relative to `D`. -/
theorem gHomotopicRel_of_rel (hc : CharEquivariantRel hadm)
    (hsph : ∀ (n : ℕ) (j : cell C n)
      (φ : C(sphere (0 : Fin (n + 1) → ℝ) 1, fixedPts G (Y := Y) (relCellStab hadm j))),
      φ.Nullhomotopic)
    (F₀ F₁ : C(C, Y)) (h₀ : IsGMap G F₀) (h₁ : IsGMap G F₁)
    (h : ∀ x : C, (x : X) ∈ D → F₀ x = F₁ x) :
    GHomotopicRel G F₀ F₁ {x : C | (x : X) ∈ D} := by
  obtain ⟨Φ, hΦ, hΦB⟩ := exists_gMap_extension_rel (isAdmissibleRel_cylinder hadm)
    (charEquivariantRel_cylinder hadm hc) (fun n => by
      cases n with
      | zero => intro j; exact isEmptyElim j
      | succ n =>
        intro j
        rw [relCellStab_cylinder hadm j]
        exact hsph n _) (cylBaseMap F₀ F₁ h) (fun g p hp => by
      rw [cylBaseMap_apply, cylBaseMap_apply]
      unfold cylBaseFun
      have e : (((g • p : (C ×ˢ (univ : Set I) : Set (X × I))) : X × I).2 : ℝ) =
          ((p : X × I).2 : ℝ) := rfl
      rw [e]
      split_ifs
      · exact h₀ g _
      · exact h₁ g _)
  have hmem : ∀ (x : C) (t : I), ((x : X), t) ∈ (C ×ˢ (univ : Set I) : Set (X × I)) :=
    fun x _ => ⟨x.2, mem_univ _⟩
  let H : ContinuousMap.Homotopy F₀ F₁ :=
    { toFun := fun q => Φ ⟨((q.2 : X), q.1), hmem q.2 q.1⟩
      continuous_toFun := Φ.continuous.comp
        (((continuous_subtype_val.comp continuous_snd).prodMk continuous_fst).subtype_mk _)
      map_zero_left := fun x => by
        refine (hΦB ⟨((x : X), 0), hmem x 0⟩ (Or.inl ⟨x.2, Or.inl rfl⟩)).trans ?_
        show (if ((0 : I) : ℝ) ≤ 1 / 2 then F₀ ⟨(x : X), x.2⟩ else F₁ ⟨(x : X), x.2⟩) = F₀ x
        exact ite_eq_left_of_eq_true _ _ (eq_true (show ((0 : I) : ℝ) ≤ 1 / 2 by norm_num))
      map_one_left := fun x => by
        refine (hΦB ⟨((x : X), 1), hmem x 1⟩ (Or.inl ⟨x.2, Or.inr (Set.mem_singleton _)⟩)).trans ?_
        show (if ((1 : I) : ℝ) ≤ 1 / 2 then F₀ ⟨(x : X), x.2⟩ else F₁ ⟨(x : X), x.2⟩) = F₁ x
        exact ite_eq_right_of_eq_false _ _ (eq_false (show ¬ ((1 : I) : ℝ) ≤ 1 / 2 by norm_num)) }
  refine ⟨GHomotopy.mk' H fun t g x => hΦ g ⟨((x : X), t), hmem x t⟩, fun t x hx => ?_⟩
  show Φ ⟨((x : X), t), hmem x t⟩ = F₀ x
  refine (hΦB _ (Or.inr ⟨hx, mem_univ _⟩)).trans ?_
  show (if ((t : I) : ℝ) ≤ 1 / 2 then F₀ ⟨(x : X), x.2⟩ else F₁ ⟨(x : X), x.2⟩) = F₀ x
  split_ifs
  · rfl
  · exact (h x hx).symm

end Uniq

/-! ### Absolute complexes relative to an invariant subcomplex -/

section Abs

variable {X : Type} [TopologicalSpace X] [T2Space X] {G : Type} [Group G]
  {C : Set X} [hCW : CWComplex C] [MulAction G C]
  {Y : Type} [TopologicalSpace Y] [MulAction G Y] [ContinuousConstSMul G Y]

/-- Extension for a char-equivariant admissible `G`-CW complex relative to an invariant
subcomplex. -/
theorem exists_gMap_extension_of_charEquivariant (hadm : IsAdmissibleAction G C)
    (hc : Smith.CharEquivariant hadm) (A : CWComplex.Subcomplex C)
    (hA : IsInvariantSubcomplex G A)
    (hsph : ∀ (n : ℕ) (j : cell C n), j ∉ A.I n →
      ∀ φ : C(sphere (0 : Fin n → ℝ) 1, fixedPts G (Y := Y) (cellStab hadm j)),
        φ.Nullhomotopic)
    (f : C((A : Set X), Y)) (hf : @IsGMap G _ _ _ _ _ (subAction A hA) _ f) :
    ∃ F : C(C, Y), IsGMap G F ∧ ∀ z : (A : Set X), F (subToC A z) = f z := by
  obtain ⟨F, hF, hFA⟩ := exists_gMap_extension_rel (hCD := A.relCWComplex)
    (isAdmissibleRel_subcomplex hadm A hA) (charEquivariantRel_subcomplex hadm A hA hc)
    (fun n j => by
      rw [relCellStab_subcomplex hadm A hA j]
      exact hsph n _ j.2) f (fun g x hx => hf g ⟨x, hx⟩)
  exact ⟨F, hF, fun z => hFA (subToC A z) z.2⟩

/-- Uniqueness for a char-equivariant admissible `G`-CW complex relative to an invariant
subcomplex. -/
theorem gHomotopicRel_of_charEquivariant (hadm : IsAdmissibleAction G C)
    (hc : Smith.CharEquivariant hadm) (A : CWComplex.Subcomplex C)
    (hA : IsInvariantSubcomplex G A)
    (hsph : ∀ (n : ℕ) (j : cell C n), j ∉ A.I n →
      ∀ φ : C(sphere (0 : Fin (n + 1) → ℝ) 1, fixedPts G (Y := Y) (cellStab hadm j)),
        φ.Nullhomotopic)
    (F₀ F₁ : C(C, Y)) (h₀ : IsGMap G F₀) (h₁ : IsGMap G F₁)
    (h : ∀ x : C, (x : X) ∈ (A : Set X) → F₀ x = F₁ x) :
    GHomotopicRel G F₀ F₁ {x : C | (x : X) ∈ (A : Set X)} :=
  gHomotopicRel_of_rel (hCD := A.relCWComplex) (isAdmissibleRel_subcomplex hadm A hA)
    (charEquivariantRel_subcomplex hadm A hA hc)
    (fun n j => by
      rw [relCellStab_subcomplex hadm A hA j]
      exact hsph n _ j.2) F₀ F₁ h₀ h₁ h

variable (hadm : IsAdmissibleAction G C)

/-- A subcomplex for the original structure is a subcomplex for a reparametrization (same cells,
same open cells). -/
noncomputable def subcomplexReparam (R : Smith.ReparamData C) (A : CWComplex.Subcomplex C) :
    @RelCWComplex.Subcomplex X _ C ∅
      (@CWComplex.instRelCWComplex X _ C (Smith.CWComplex.reparam R)) :=
  @RelCWComplex.Subcomplex.mk X _ C ∅ (@CWComplex.instRelCWComplex X _ C
    (Smith.CWComplex.reparam R)) (A : Set X) A.I A.closed' (by
    refine Eq.trans ?_ A.union'
    congr 1
    exact iUnion_congr fun n => iUnion_congr fun j => R.image_ball n j)

/-- A subcomplex of `C`, as a subcomplex of the reoriented CW structure (same cells). -/
noncomputable def subcomplexReoriented (A : CWComplex.Subcomplex C) :
    @RelCWComplex.Subcomplex X _ C ∅ (@CWComplex.instRelCWComplex X _ C (Smith.reoriented hadm)) :=
  subcomplexReparam (Smith.reorientData hadm) A

lemma mem_cellStab_reoriented_iff {n : ℕ} (j : cell C n) (g : G) :
    g ∈ @cellStab X _ _ G _ C (Smith.reoriented hadm) _ (Smith.isAdmissible_reoriented hadm) n j ↔
      g ∈ cellStab hadm j :=
  Iff.of_eq (congrArg (· = j) (Smith.cellSmul_reoriented hadm g j))

omit [ContinuousConstSMul G Y] in
lemma nullhomotopic_of_mem_iff {Z : Type*} [TopologicalSpace Z] {S T : Subgroup G}
    (hST : ∀ g, g ∈ S ↔ g ∈ T)
    (h : ∀ φ : C(Z, fixedPts G (Y := Y) T), φ.Nullhomotopic) :
    ∀ φ : C(Z, fixedPts G (Y := Y) S), φ.Nullhomotopic := by
  rw [Subgroup.ext hST]; exact h

end Abs

end CDCompact.Equivariant
