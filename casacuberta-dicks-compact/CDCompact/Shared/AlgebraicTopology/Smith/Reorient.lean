/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.GCW.Defs

/-!
# Reparametrizing the characteristic maps of a CW complex

A CW structure is determined, as far as cellular homology goes, by its characteristic maps.
For the Smith-theory glue we want an admissible action to carry characteristic maps to
characteristic maps exactly. Then it permutes the cellular basis without signs
(`TauCeti.cellularChainGroupMap_cellularChainBasis`).

`CDCompact.Smith.CWComplex.reparam` replaces the characteristic maps by new ones with the same
open cells, closed cells and cell frontiers. All the axioms transfer, because they only involve
these sets.
-/

open Set Metric Topology Topology.RelCWComplex

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}

/-- Data for a reparametrization: new characteristic maps with the same open cells, closed cells
and frontiers. -/
structure ReparamData (C : Set X) [CWComplex C] where
  ψ : ∀ n (i : cell C n), PartialEquiv (Fin n → ℝ) X
  source_eq : ∀ n i, (ψ n i).source = ball 0 1
  continuousOn : ∀ n i, ContinuousOn (ψ n i) (closedBall 0 1)
  continuousOn_symm : ∀ n i, ContinuousOn (ψ n i).symm (ψ n i).target
  image_ball : ∀ n i, ψ n i '' ball 0 1 = openCell n i
  image_closedBall : ∀ n i, ψ n i '' closedBall 0 1 = closedCell n i
  image_sphere : ∀ n i, ψ n i '' sphere 0 1 ⊆ cellFrontier n i

/-- **The reparametrized CW structure.** Same cells, characteristic maps `ψ`. -/
@[reducible] def CWComplex.reparam [CWComplex C] (R : ReparamData C) : CWComplex C where
  cell := cell C
  map := R.ψ
  source_eq := R.source_eq
  continuousOn := R.continuousOn
  continuousOn_symm := R.continuousOn_symm
  pairwiseDisjoint' := by
    intro a _ b _ hab
    simp only [Function.onFun, R.image_ball]
    exact CWComplex.pairwiseDisjoint (mem_univ a) (mem_univ b) hab
  mapsTo' n i := by
    obtain ⟨I, hI⟩ := CWComplex.cellFrontier_subset_finite_closedCell n i
    refine ⟨I, ?_⟩
    rw [mapsTo_iff_image_subset]
    refine (R.image_sphere n i).trans (hI.trans ?_)
    simp only [R.image_closedBall]
    exact subset_rfl
  closed' A hAC h := by
    rw [CWComplex.closed C A hAC]
    intro n j
    simpa [R.image_closedBall] using h n j
  union' := by
    simp only [R.image_closedBall]
    exact CWComplex.union

lemma disjoint_openCell_cellFrontier [CWComplex C] (n : ℕ) (i : cell C n) :
    Disjoint (openCell n i) (cellFrontier n i) :=
  ((disjoint_skeletonLT_openCell (n := (n : ℕ∞)) le_rfl).mono_left
    (cellFrontier_subset_skeletonLT n i)).symm

/-! ### The action of an admissible group on cells -/

section Action

variable {G : Type*} [Group G] [CWComplex C] [MulAction G C]

/-- The open cell `i` as a subset of `C`. -/
def ocell (n : ℕ) (i : cell C n) : Set C := Subtype.val ⁻¹' openCell n i

/-- The closed cell `i` as a subset of `C`. -/
def ccell (n : ℕ) (i : cell C n) : Set C := Subtype.val ⁻¹' closedCell n i

lemma ocell_nonempty (n : ℕ) (i : cell C n) : (ocell n i : Set C).Nonempty :=
  ⟨⟨map n i 0, openCell_subset_complex n i (map_zero_mem_openCell n i)⟩,
    map_zero_mem_openCell n i⟩

lemma closure_ocell (n : ℕ) (i : cell C n) : closure (ocell n i : Set C) = ccell n i := by
  rw [ocell, ccell, Topology.IsInducing.subtypeVal.closure_eq_preimage_closure_image,
    Subtype.image_preimage_coe, inter_eq_right.mpr (openCell_subset_complex n i),
    closure_openCell_eq_closedCell]

variable (hadm : IsAdmissibleAction G C)
include hadm

lemma eq_of_maps_ocell {n : ℕ} {g : G} {i j j' : cell C n}
    (hj : ∀ x ∈ ocell n i, g • x ∈ ocell n j) (hj' : ∀ x ∈ ocell n i, g • x ∈ ocell n j') :
    j = j' := by
  obtain ⟨x, hx⟩ := ocell_nonempty n i
  have := eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨_, hj x hx, hj' x hx⟩)
  exact eq_of_heq (Sigma.mk.inj this).2

/-- `g • i`: the cell onto which `g` carries the open cell `i`. -/
noncomputable def cellSmul (g : G) {n : ℕ} (i : cell C n) : cell C n :=
  Classical.choose (hadm.smul_openCell g n i)

lemma cellSmul_spec (g : G) {n : ℕ} (i : cell C n) :
    ∀ x ∈ ocell n i, g • x ∈ ocell n (cellSmul hadm g i) :=
  Classical.choose_spec (hadm.smul_openCell g n i)

lemma cellSmul_eq {g : G} {n : ℕ} {i j : cell C n} (h : ∀ x ∈ ocell n i, g • x ∈ ocell n j) :
    cellSmul hadm g i = j :=
  eq_of_maps_ocell hadm (cellSmul_spec hadm g i) h

/-- The induced action on `n`-cells. -/
@[instance_reducible] noncomputable def cellAction (n : ℕ) : MulAction G (cell C n) where
  smul g i := cellSmul hadm g i
  one_smul i := cellSmul_eq hadm (fun x hx => by rwa [one_smul])
  mul_smul g h i := cellSmul_eq hadm (fun x hx => by
    rw [mul_smul]; exact cellSmul_spec hadm g _ _ (cellSmul_spec hadm h i x hx))

lemma smul_mem_ocell_iff {g : G} {n : ℕ} {i : cell C n} {x : C} :
    g • x ∈ ocell n (cellSmul hadm g i) ↔ x ∈ ocell n i := by
  refine ⟨fun hx => ?_, cellSmul_spec hadm g i x⟩
  have h1 := cellSmul_spec hadm g⁻¹ _ _ hx
  rw [inv_smul_smul] at h1
  have : cellSmul hadm g⁻¹ (cellSmul hadm g i) = i := by
    have := (cellAction hadm n).mul_smul g⁻¹ g i
    simp only [HSMul.hSMul, SMul.smul] at this
    rw [← this, inv_mul_cancel]
    exact (cellAction hadm n).one_smul i
  rwa [this] at h1

/-- A group element fixing a cell fixes its closed cell pointwise. -/
lemma fix_ccell {g : G} {n : ℕ} {i : cell C n} (hg : cellSmul hadm g i = i) :
    ∀ x ∈ ccell n i, g • x = x := by
  have hcl : IsClosed {y : C | g • y = y} := isClosed_eq (hadm.continuous_smul g) continuous_id
  have hsub : ocell n i ⊆ {y : C | g • y = y} := fun y hy =>
    hadm.fix_of_smul_openCell g n i y hy (by have := cellSmul_spec hadm g i y hy; rwa [hg] at this)
  rw [← closure_ocell]
  exact closure_minimal hsub hcl

lemma smul_mem_ccell {g : G} {n : ℕ} {i : cell C n} {x : C} (hx : x ∈ ccell n i) :
    g • x ∈ ccell n (cellSmul hadm g i) := by
  have hcont : Continuous fun y : C => g • y := hadm.continuous_smul g
  have : (fun y : C => g • y) '' closure (ocell n i) ⊆ closure (ocell n (cellSmul hadm g i)) :=
    (image_closure_subset_closure_image hcont).trans
      (closure_mono (by rintro _ ⟨y, hy, rfl⟩; exact cellSmul_spec hadm g i y hy))
  rw [closure_ocell, closure_ocell] at this
  exact this ⟨x, hx, rfl⟩

lemma cellSmul_one {n : ℕ} (i : cell C n) : cellSmul hadm (1 : G) i = i :=
  (cellAction hadm n).one_smul i

lemma cellSmul_mul (g h : G) {n : ℕ} (i : cell C n) :
    cellSmul hadm (g * h) i = cellSmul hadm g (cellSmul hadm h i) :=
  (cellAction hadm n).mul_smul g h i

lemma cellSmul_inv_eq {g : G} {n : ℕ} {i j : cell C n} (h : cellSmul hadm g i = j) :
    cellSmul hadm g⁻¹ j = i := by
  rw [← h, ← cellSmul_mul, inv_mul_cancel, cellSmul_one]

/-! ### Orbit representatives and transporting elements -/

/-- A representative of the orbit of the cell `j`. -/
noncomputable def rep {n : ℕ} (j : cell C n) : cell C n :=
  @Quotient.out _ (@MulAction.orbitRel G _ _ (cellAction hadm n))
    (@Quotient.mk _ (@MulAction.orbitRel G _ _ (cellAction hadm n)) j)

lemma rep_spec {n : ℕ} (j : cell C n) : ∃ g : G, cellSmul hadm g (rep hadm j) = j := by
  letI := cellAction hadm n
  have h := Quotient.mk_out (s := MulAction.orbitRel G (cell C n)) j
  obtain ⟨g, hg⟩ := MulAction.mem_orbit_iff.mp h
  exact ⟨g⁻¹, cellSmul_inv_eq hadm hg⟩

lemma rep_smul (g : G) {n : ℕ} (j : cell C n) : rep hadm (cellSmul hadm g j) = rep hadm j := by
  letI := cellAction hadm n
  unfold rep
  congr 1
  exact Quotient.sound (MulAction.mem_orbit_iff.mpr ⟨g, rfl⟩)

/-- An element carrying the representative to `j`. -/
noncomputable def transl {n : ℕ} (j : cell C n) : G := Classical.choose (rep_spec hadm j)

lemma transl_spec {n : ℕ} (j : cell C n) : cellSmul hadm (transl hadm j) (rep hadm j) = j :=
  Classical.choose_spec (rep_spec hadm j)

omit hadm in
lemma map_mem_complex {n : ℕ} (i : cell C n) {x : Fin n → ℝ} (hx : x ∈ closedBall 0 1) :
    map n i x ∈ C :=
  closedCell_subset_complex n i (mem_image_of_mem _ hx)

omit hadm in
lemma target_eq {n : ℕ} (i : cell C n) : (map n i).target = openCell n i := by
  rw [← PartialEquiv.image_source_eq_target, source_eq]; rfl

/-! ### The transported characteristic maps -/

open Classical in
/-- The new characteristic map of `j`: the old map of its representative, followed by the
transporting element. -/
noncomputable def psiFun {n : ℕ} (j : cell C n) (x : Fin n → ℝ) : X :=
  if hx : map n (rep hadm j) x ∈ C then ((transl hadm j • (⟨_, hx⟩ : C) : C) : X)
  else map n (rep hadm j) x

open Classical in
noncomputable def psiInv {n : ℕ} (j : cell C n) (y : X) : Fin n → ℝ :=
  if hy : y ∈ C then (map n (rep hadm j)).symm (((transl hadm j)⁻¹ • (⟨y, hy⟩ : C) : C) : X)
  else 0

lemma psiFun_eq {n : ℕ} (j : cell C n) {x : Fin n → ℝ} (hx : x ∈ closedBall 0 1) :
    psiFun hadm j x =
      ((transl hadm j • (⟨map n (rep hadm j) x, map_mem_complex (rep hadm j) hx⟩ : C) : C) : X) := by
  rw [psiFun, dite_eq_left (map_mem_complex _ hx)]

lemma psiInv_eq {n : ℕ} (j : cell C n) {y : X} (hy : y ∈ C) :
    psiInv hadm j y = (map n (rep hadm j)).symm (((transl hadm j)⁻¹ • (⟨y, hy⟩ : C) : C) : X) := by
  rw [psiInv, dite_eq_left hy]

lemma inv_transl_mem {n : ℕ} (j : cell C n) {y : C} (hy : y ∈ ocell n j) :
    (transl hadm j)⁻¹ • y ∈ ocell n (rep hadm j) := by
  have := cellSmul_spec hadm (transl hadm j)⁻¹ j y hy
  rwa [cellSmul_inv_eq hadm (transl_spec hadm j)] at this

/-- The transported characteristic map as a partial equivalence. -/
noncomputable def psi {n : ℕ} (j : cell C n) : PartialEquiv (Fin n → ℝ) X where
  toFun := psiFun hadm j
  invFun := psiInv hadm j
  source := ball 0 1
  target := openCell n j
  map_source' x hx := by
    rw [psiFun_eq hadm j (ball_subset_closedBall hx)]
    have h1 : (⟨map n (rep hadm j) x, map_mem_complex _ (ball_subset_closedBall hx)⟩ : C) ∈
        ocell n (rep hadm j) := mem_image_of_mem _ hx
    have := cellSmul_spec hadm (transl hadm j) _ _ h1
    rwa [transl_spec] at this
  map_target' y hy := by
    have hyC : y ∈ C := openCell_subset_complex n j hy
    rw [psiInv_eq hadm j hyC, ← source_eq n (rep hadm j)]
    apply PartialEquiv.map_target
    rw [target_eq]
    exact inv_transl_mem hadm j (y := ⟨y, hyC⟩) hy
  left_inv' x hx := by
    have hxC := map_mem_complex (rep hadm j) (ball_subset_closedBall hx)
    rw [psiFun_eq hadm j (ball_subset_closedBall hx), psiInv_eq hadm j (Subtype.coe_prop _)]
    simp only [Subtype.coe_eta, inv_smul_smul]
    exact PartialEquiv.left_inv _ (by rw [source_eq]; exact hx)
  right_inv' y hy := by
    have hyC : y ∈ C := openCell_subset_complex n j hy
    have hz := inv_transl_mem hadm j (y := ⟨y, hyC⟩) hy
    have htgt : (((transl hadm j)⁻¹ • (⟨y, hyC⟩ : C) : C) : X) ∈ (map n (rep hadm j)).target := by
      rw [target_eq]; exact hz
    have hsrc : psiInv hadm j y ∈ closedBall 0 1 := by
      rw [psiInv_eq hadm j hyC]
      have := (map n (rep hadm j)).map_target htgt
      rw [source_eq] at this
      exact ball_subset_closedBall this
    rw [psiFun_eq hadm j hsrc]
    have : (⟨map n (rep hadm j) (psiInv hadm j y), map_mem_complex _ hsrc⟩ : C) =
        (transl hadm j)⁻¹ • (⟨y, hyC⟩ : C) := by
      apply Subtype.ext
      show map n (rep hadm j) (psiInv hadm j y) = _
      rw [psiInv_eq hadm j hyC]
      exact PartialEquiv.right_inv _ htgt
    rw [this, smul_inv_smul]


lemma psi_apply {n : ℕ} (j : cell C n) (x : Fin n → ℝ) : psi hadm j x = psiFun hadm j x := rfl

lemma psi_continuousOn {n : ℕ} (j : cell C n) : ContinuousOn (psi hadm j) (closedBall 0 1) := by
  rw [continuousOn_iff_continuous_domRestrict]
  have hφ : Continuous ((closedBall (0 : Fin n → ℝ) 1).domRestrict (map n (rep hadm j))) :=
    continuousOn_iff_continuous_domRestrict.mp (continuousOn n (rep hadm j))
  have : (closedBall (0 : Fin n → ℝ) 1).domRestrict (psi hadm j) =
      fun x : closedBall (0 : Fin n → ℝ) 1 =>
        ((transl hadm j • (⟨map n (rep hadm j) x, map_mem_complex (rep hadm j) x.2⟩ : C) : C) : X) := by
    funext x; exact psiFun_eq hadm j x.2
  rw [this]
  exact continuous_subtype_val.comp ((hadm.continuous_smul _).comp
    (hφ.subtype_mk fun x => map_mem_complex (rep hadm j) x.2))

lemma psi_continuousOn_symm {n : ℕ} (j : cell C n) :
    ContinuousOn (psi hadm j).symm (psi hadm j).target := by
  classical
  change ContinuousOn (psiInv hadm j) (openCell n j)
  let F : X → X := fun y => if hy : y ∈ C then
      (((transl hadm j)⁻¹ • (⟨y, hy⟩ : C) : C) : X) else y
  have hF : ContinuousOn F (openCell n j) := by
    rw [continuousOn_iff_continuous_domRestrict]
    have : (openCell n j).domRestrict F = fun y : openCell n j =>
        (((transl hadm j)⁻¹ • (⟨y, openCell_subset_complex n j y.2⟩ : C) : C) : X) := by
      funext y; simp [F, dite_eq_left (openCell_subset_complex n j y.2)]
    rw [this]
    exact continuous_subtype_val.comp ((hadm.continuous_smul _).comp
      (continuous_subtype_val.subtype_mk _))
  have hmaps : MapsTo F (openCell n j) (map n (rep hadm j)).target := by
    intro y hy
    simp only [F, target_eq, dite_eq_left (openCell_subset_complex n j hy)]
    exact inv_transl_mem hadm j (y := ⟨y, openCell_subset_complex n j hy⟩) hy
  refine ((continuousOn_symm n (rep hadm j)).comp hF hmaps).congr fun y hy => ?_
  simp only [Function.comp_apply, F, dite_eq_left (openCell_subset_complex n j hy)]
  exact psiInv_eq hadm j (openCell_subset_complex n j hy)

lemma psi_image_ball {n : ℕ} (j : cell C n) : psi hadm j '' ball 0 1 = openCell n j :=
  (psi hadm j).image_source_eq_target

lemma psi_mem_ccell {n : ℕ} (j : cell C n) {x : Fin n → ℝ} (hx : x ∈ closedBall 0 1) :
    (transl hadm j • (⟨map n (rep hadm j) x, map_mem_complex (rep hadm j) hx⟩ : C)) ∈
      ccell n j := by
  have := smul_mem_ccell hadm (g := transl hadm j)
    (x := ⟨map n (rep hadm j) x, map_mem_complex (rep hadm j) hx⟩) (mem_image_of_mem _ hx)
  rwa [transl_spec] at this

lemma psi_image_closedBall {n : ℕ} (j : cell C n) :
    psi hadm j '' closedBall 0 1 = closedCell n j := by
  apply Subset.antisymm
  · rintro _ ⟨x, hx, rfl⟩
    rw [psi_apply, psiFun_eq hadm j hx]
    exact psi_mem_ccell hadm j hx
  · intro y hy
    have hyC : y ∈ C := closedCell_subset_complex n j hy
    have hz : (transl hadm j)⁻¹ • (⟨y, hyC⟩ : C) ∈ ccell n (rep hadm j) := by
      have := smul_mem_ccell hadm (g := (transl hadm j)⁻¹) (x := ⟨y, hyC⟩) hy
      rwa [cellSmul_inv_eq hadm (transl_spec hadm j)] at this
    obtain ⟨x, hx, hxz⟩ := hz
    refine ⟨x, hx, ?_⟩
    rw [psi_apply, psiFun_eq hadm j hx]
    have : (⟨map n (rep hadm j) x, map_mem_complex (rep hadm j) hx⟩ : C) =
        (transl hadm j)⁻¹ • (⟨y, hyC⟩ : C) := Subtype.ext hxz
    rw [this, smul_inv_smul]

lemma psi_image_sphere {n : ℕ} (j : cell C n) :
    psi hadm j '' sphere 0 1 ⊆ cellFrontier n j := by
  rintro _ ⟨x, hx, rfl⟩
  have hxb : x ∈ closedBall (0 : Fin n → ℝ) 1 := sphere_subset_closedBall hx
  have hcl : psi hadm j x ∈ closedCell n j :=
    psi_image_closedBall hadm j ▸ mem_image_of_mem _ hxb
  rw [← cellFrontier_union_openCell_eq_closedCell] at hcl
  refine hcl.resolve_right fun hop => ?_
  rw [psi_apply, psiFun_eq hadm j hxb] at hop
  have h1 := inv_transl_mem hadm j (y := transl hadm j • (⟨_, map_mem_complex (rep hadm j) hxb⟩ : C)) hop
  rw [inv_smul_smul] at h1
  exact Set.disjoint_left.mp (disjoint_openCell_cellFrontier n (rep hadm j)) h1
    (mem_image_of_mem _ hx)

/-- The reparametrization data of the equivariant reorientation. -/
noncomputable def reorientData : ReparamData C where
  ψ n j := psi hadm j
  source_eq _ _ := rfl
  continuousOn _ j := psi_continuousOn hadm j
  continuousOn_symm _ j := psi_continuousOn_symm hadm j
  image_ball _ j := psi_image_ball hadm j
  image_closedBall _ j := psi_image_closedBall hadm j
  image_sphere _ j := psi_image_sphere hadm j

lemma psi_mem {n : ℕ} (j : cell C n) {x : Fin n → ℝ} (hx : x ∈ closedBall 0 1) :
    psi hadm j x ∈ C :=
  closedCell_subset_complex n j (psi_image_closedBall hadm j ▸ mem_image_of_mem _ hx)

/-- **Equivariance of the new characteristic maps:** `g ∘ ψ_j = ψ_{g j}` on the closed ball. -/
theorem smul_psi (g : G) {n : ℕ} (j : cell C n) {x : Fin n → ℝ} (hx : x ∈ closedBall 0 1) :
    ((g • (⟨psi hadm j x, psi_mem hadm j hx⟩ : C) : C) : X) =
      psi hadm (cellSmul hadm g j) x := by
  have e : (⟨psi hadm j x, psi_mem hadm j hx⟩ : C) =
      transl hadm j • (⟨map n (rep hadm j) x, map_mem_complex (rep hadm j) hx⟩ : C) :=
    Subtype.ext (by show psi hadm j x = _; rw [psi_apply, psiFun_eq hadm j hx])
  rw [e, psi_apply, psiFun_eq hadm _ hx]
  have key : ∀ (r r' : cell C n), r' = r → rep hadm j = r → rep hadm (cellSmul hadm g j) = r' →
      ((g • transl hadm j • (⟨map n r x, map_mem_complex r hx⟩ : C) : C) : X) =
        ((transl hadm (cellSmul hadm g j) • (⟨map n r' x, map_mem_complex r' hx⟩ : C) : C) : X) := by
    intro r r' e hjr hgr
    subst e
    subst hjr
    set h' := transl hadm (cellSmul hadm g j)
    have hk : cellSmul hadm (h'⁻¹ * g * transl hadm j) (rep hadm j) = rep hadm j := by
      rw [cellSmul_mul, cellSmul_mul, transl_spec]
      exact cellSmul_inv_eq hadm (by have := transl_spec hadm (cellSmul hadm g j); rwa [hgr] at this)
    have hfix := fix_ccell hadm hk ⟨map n (rep hadm j) x, map_mem_complex (rep hadm j) hx⟩
      (mem_image_of_mem _ hx)
    rw [mul_smul, mul_smul, inv_smul_eq_iff] at hfix
    rw [hfix]
  exact key (rep hadm j) (rep hadm (cellSmul hadm g j)) (rep_smul hadm g j) rfl rfl

end Action

end CDCompact.Smith
