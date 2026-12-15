/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.OS.S4.Thm41.PGroup
import CDCompact.CD.Reduction.DefsLemma37

/-!
# The `1`-skeleton of an admissible `G`-complex is a `G`-graph (`existsOneSkeletonModel`)

For an admissible action of `G` on a CW complex `C`, take the edges to be the `1`-cells, with the
induced action (`cellAction`). The endpoints of `e` are `ψ_e(-1)` and `ψ_e(+1)`, where `ψ` are the
equivariantly re-chosen characteristic maps (`Smith.psi`). Then:
* `g ∘ ψ_e = ψ_{g e}` (`Smith.smul_psi`), so the endpoint maps are equivariant;
* the frontier of a `1`-cell is `ψ_e(S⁰) = {ψ_e(-1), ψ_e(1)}` (`cellFrontier_eq_psi_sphere`);
* these points lie in the `0`-skeleton, so they are vertices.

`existsOneSkeletonModel`: the `1`-skeleton is a `G`-graph. Together with Segev's theorem this leaves
only the cyclic Lefschetz theorem (`IsAdmissibleAction.exists_fixedPoint_of_isCyclic`) for [SC25,
Lemma 3.7].

## Source

A standard fact, used for [SC25, Lemma 3.7].
-/

open Set Metric Topology Topology.RelCWComplex

namespace CDCompact

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
  {G : Type} [Group G] [MulAction G C] (hadm : IsAdmissibleAction G C)

namespace OneSkeleton

open Smith

/-- The frontier of a cell is the image of the sphere under the re-chosen map. -/
lemma cellFrontier_eq_psi_sphere {n : ℕ} (j : cell C n) :
    cellFrontier n j = psi hadm j '' sphere 0 1 := by
  apply Subset.antisymm
  · intro y hy
    have hcl : y ∈ closedCell n j := cellFrontier_subset_closedCell n j hy
    rw [← psi_image_closedBall hadm j] at hcl
    obtain ⟨x, hx, rfl⟩ := hcl
    refine ⟨x, ?_, rfl⟩
    rcases (mem_closedBall_zero_iff.mp hx).lt_or_eq with h | h
    · exfalso
      have : psi hadm j x ∈ openCell n j := by
        rw [← psi_image_ball hadm j]; exact mem_image_of_mem _ (mem_ball_zero_iff.mpr h)
      exact Set.disjoint_left.mp (disjoint_openCell_cellFrontier n j) this hy
    · exact mem_sphere_zero_iff_norm.mpr h
  · exact psi_image_sphere hadm j

/-- The two points of `S⁰ ⊆ ℝ¹`. -/
def ptM : Fin 1 → ℝ := fun _ => -1
/-- The two points of `S⁰ ⊆ ℝ¹`. -/
def ptP : Fin 1 → ℝ := fun _ => 1

lemma sphere_one : sphere (0 : Fin 1 → ℝ) 1 = {ptM, ptP} := by
  ext x
  simp only [mem_sphere_zero_iff_norm, mem_insert_iff, mem_singleton_iff, ptM, ptP]
  rw [Pi.norm_def]
  constructor
  · intro h
    have h0 : ‖x 0‖₊ = 1 := by
      have : (Finset.univ.sup fun b => ‖x b‖₊) = ‖x 0‖₊ := by
        rw [show (Finset.univ : Finset (Fin 1)) = {0} from rfl, Finset.sup_singleton]
      rw [this] at h; exact_mod_cast h
    have : |x 0| = 1 := by
      have := congrArg (fun r : NNReal => (r : ℝ)) h0
      simpa [Real.norm_eq_abs] using this
    rcases abs_eq (zero_le_one) |>.mp this with h1 | h1
    · right; funext i; rw [Subsingleton.elim i 0]; exact h1
    · left; funext i; rw [Subsingleton.elim i 0]; exact h1
  · rintro (rfl | rfl) <;>
    · rw [show (Finset.univ : Finset (Fin 1)) = {0} from rfl, Finset.sup_singleton]
      simp [ptM, ptP]

lemma ptM_mem : ptM ∈ closedBall (0 : Fin 1 → ℝ) 1 :=
  sphere_subset_closedBall (sphere_one ▸ Or.inl rfl)
lemma ptP_mem : ptP ∈ closedBall (0 : Fin 1 → ℝ) 1 :=
  sphere_subset_closedBall (sphere_one ▸ Or.inr rfl)

/-- A point of the frontier of a `1`-cell is a vertex. -/
lemma mem_vertexSet_of_mem_cellFrontier {e : cell C 1} {y : X} (hy : y ∈ cellFrontier 1 e) :
    ∃ h : y ∈ C, (⟨y, h⟩ : C) ∈ vertexSet C := by
  obtain ⟨i, hi⟩ := exists_vertex_of_mem_skeletonLT_one
    (cellFrontier_subset_skeletonLT (C := C) 1 e hy)
  rw [openCell_zero_eq_singleton] at hi
  refine ⟨closedCell_subset_complex 1 e (cellFrontier_subset_closedCell 1 e hy), i, ?_⟩
  exact Subtype.ext hi

/-- The endpoint `ψ_e(p)` as a vertex. -/
noncomputable def endpt (e : cell C 1) (p : Fin 1 → ℝ) (hp : p ∈ sphere (0 : Fin 1 → ℝ) 1) :
    vertices hadm :=
  have hy : psi hadm e p ∈ cellFrontier 1 e :=
    cellFrontier_eq_psi_sphere hadm e ▸ mem_image_of_mem _ hp
  ⟨⟨psi hadm e p, (mem_vertexSet_of_mem_cellFrontier hy).1⟩,
    (mem_vertexSet_of_mem_cellFrontier hy).2⟩

lemma endpt_val (e : cell C 1) (p : Fin 1 → ℝ) (hp : p ∈ sphere (0 : Fin 1 → ℝ) 1) :
    (((endpt hadm e p hp : vertices hadm) : C) : X) = psi hadm e p := rfl

lemma smul_endpt (g : G) (e : cell C 1) (p : Fin 1 → ℝ) (hp : p ∈ sphere (0 : Fin 1 → ℝ) 1) :
    endpt hadm (cellSmul hadm g e) p hp = g • endpt hadm e p hp := by
  apply Subtype.ext; apply Subtype.ext
  rw [endpt_val]
  exact (smul_psi hadm g e (sphere_subset_closedBall hp)).symm

end OneSkeleton

open OneSkeleton Smith in
/-- **The `1`-skeleton of an admissible `G`-complex is a `G`-graph.** -/
noncomputable def oneSkeletonModel : OneSkeletonModel hadm :=
  letI : MulAction G (cell C 1) := cellAction hadm 1
  have hM : ptM ∈ sphere (0 : Fin 1 → ℝ) 1 := sphere_one ▸ Or.inl rfl
  have hP : ptP ∈ sphere (0 : Fin 1 → ℝ) 1 := sphere_one ▸ Or.inr rfl
  { E := cell C 1
    act := cellAction hadm 1
    s := fun e => endpt hadm e ptM hM
    t := fun e => endpt hadm e ptP hP
    s_smul := fun g e => smul_endpt hadm g e ptM hM
    t_smul := fun g e => smul_endpt hadm g e ptP hP
    cellOf := id
    cellOf_bijective := Function.bijective_id
    cellFrontier_eq := fun e => by
      change cellFrontier 1 e = _
      rw [cellFrontier_eq_psi_sphere hadm e, sphere_one, image_insert_eq, image_singleton]
      rfl
    smul_closedCell := fun g e => by
      change closedCell 1 (cellSmul hadm g e) = Subtype.val '' ((fun x : C => g • x) ''
        (Subtype.val ⁻¹' closedCell 1 e))
      rw [← psi_image_closedBall hadm (cellSmul hadm g e), ← psi_image_closedBall hadm e]
      ext y
      constructor
      · rintro ⟨x, hx, rfl⟩
        refine ⟨g • ⟨psi hadm e x, psi_mem hadm e hx⟩, ⟨_, ⟨x, hx, rfl⟩, rfl⟩, ?_⟩
        exact smul_psi hadm g e hx
      · rintro ⟨_, ⟨z, ⟨x, hx, hxz⟩, rfl⟩, rfl⟩
        have hz : z = ⟨psi hadm e x, psi_mem hadm e hx⟩ := Subtype.ext hxz.symm
        subst hz
        exact ⟨x, hx, (smul_psi hadm g e hx).symm⟩ }

/-- **The 1-skeleton is a `G`-graph.** -/
theorem existsOneSkeletonModel :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C),
      Nonempty (OneSkeletonModel hadm) :=
  fun _ _ _ _ _ _ _ _ _ _ hadm => ⟨oneSkeletonModel hadm⟩

end CDCompact
