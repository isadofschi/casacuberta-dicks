/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Topology.UnitInterval
import Mathlib.Topology.Homeomorph.Lemmas

/-!
# One-cells of a classical CW complex as intervals

For a `1`-cell `j` of a CW complex `C` (Mathlib's classical `CWComplex`) we define the endpoints
`ept0 j = map 1 j (-1)` and `ept1 j = map 1 j 1` and prove:

* `cellFrontier 1 j = {ept0 j, ept1 j}` and each endpoint is (the point of) a `0`-cell;
* if `ept0 j ≠ ept1 j` then `map 1 j` is injective on `closedBall 0 1`, giving a homeomorphism
  `closedBall (0 : Fin 1 → ℝ) 1 ≃ₜ closedCell 1 j` (`closedBallHomeoClosedCell`);
* the reparametrization `edgePath j : C(unitInterval, X)`, `t ↦ map 1 j (2t-1)`, from `ept0 j`
  to `ept1 j`, with range `closedCell 1 j`, and (distinct endpoints) a homeomorphism
  `unitInterval ≃ₜ closedCell 1 j` (`edgeHomeo`).
-/

open Set Metric Topology Topology.RelCWComplex

namespace CDCompact.Equivariant

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-- The initial endpoint of a `1`-cell. -/
noncomputable def ept0 (j : cell C 1) : X := map 1 j (fun _ => -1)

/-- The terminal endpoint of a `1`-cell. -/
noncomputable def ept1 (j : cell C 1) : X := map 1 j (fun _ => 1)

lemma cellFrontier_one_eq_pair (j : cell C 1) : cellFrontier 1 j = {ept0 j, ept1 j} := by
  rw [cellFrontier_one_eq, image_pair]
  rfl

lemma ept0_mem_cellFrontier (j : cell C 1) : ept0 j ∈ cellFrontier 1 j := by
  rw [cellFrontier_one_eq_pair]; simp

lemma ept1_mem_cellFrontier (j : cell C 1) : ept1 j ∈ cellFrontier 1 j := by
  rw [cellFrontier_one_eq_pair]; simp

lemma exists_zeroCell_of_mem_cellFrontier {j : cell C 1} {p : X} (hp : p ∈ cellFrontier 1 j) :
    ∃ i : cell C 0, openCell 0 i = {p} := by
  obtain ⟨x, y, h⟩ := CWComplex.exists_cellFrontier_one_eq j
  rw [h, closedCell_zero_eq_singleton, closedCell_zero_eq_singleton] at hp
  rcases hp with hp | hp
  · exact ⟨x, by rw [openCell_zero_eq_singleton, hp]⟩
  · exact ⟨y, by rw [openCell_zero_eq_singleton, hp]⟩

lemma ept0_zeroCell (j : cell C 1) : ∃ i : cell C 0, openCell 0 i = {ept0 j} :=
  exists_zeroCell_of_mem_cellFrontier (ept0_mem_cellFrontier j)

lemma ept1_zeroCell (j : cell C 1) : ∃ i : cell C 0, openCell 0 i = {ept1 j} :=
  exists_zeroCell_of_mem_cellFrontier (ept1_mem_cellFrontier j)

lemma ept0_mem_complex (j : cell C 1) : ept0 j ∈ C :=
  cellFrontier_subset_complex 1 j (ept0_mem_cellFrontier j)

lemma ept1_mem_complex (j : cell C 1) : ept1 j ∈ C :=
  cellFrontier_subset_complex 1 j (ept1_mem_cellFrontier j)

/-- The frontier of a `1`-cell is disjoint from its open cell. -/
lemma disjoint_openCell_cellFrontier_one (j : cell C 1) :
    Disjoint (openCell 1 j) (cellFrontier 1 j) := by
  rw [Set.disjoint_left]
  intro p hp hpf
  obtain ⟨i, hi⟩ := exists_zeroCell_of_mem_cellFrontier hpf
  have hne : (⟨1, j⟩ : Σ n, cell C n) ≠ ⟨0, i⟩ := by simp
  have := disjoint_openCell_of_ne (C := C) hne
  exact Set.disjoint_left.mp this hp (by rw [hi]; rfl)

lemma sphere_one_cases (x : Fin 1 → ℝ) (hx : x ∈ sphere (0 : Fin 1 → ℝ) 1) :
    x = (fun _ => -1) ∨ x = (fun _ => 1) := by
  have h : |x 0| = 1 := by
    simpa [mem_sphere_iff_norm, Pi.norm_def] using hx
  rcases abs_eq (zero_le_one' ℝ) |>.mp h with h | h
  · right; funext i; rw [Subsingleton.elim i 0]; exact h
  · left; funext i; rw [Subsingleton.elim i 0]; exact h

/-- If the endpoints of a `1`-cell are distinct, its characteristic map is injective on the
closed ball. -/
theorem map_one_injOn (j : cell C 1) (hne : ept0 j ≠ ept1 j) :
    InjOn (map 1 j) (closedBall (0 : Fin 1 → ℝ) 1) := by
  have hinj : InjOn (map 1 j) (ball (0 : Fin 1 → ℝ) 1) := by
    rw [← source_eq 1 j]; exact (map 1 j).injOn
  have hsph : ∀ x ∈ closedBall (0 : Fin 1 → ℝ) 1, x ∉ ball (0 : Fin 1 → ℝ) 1 →
      x ∈ sphere (0 : Fin 1 → ℝ) 1 := by
    intro x hx hx'
    rw [mem_closedBall_zero_iff] at hx
    rw [mem_ball_zero_iff, not_lt] at hx'
    rw [mem_sphere_zero_iff_norm]; exact le_antisymm hx hx'
  have key : ∀ x ∈ closedBall (0 : Fin 1 → ℝ) 1, ∀ y ∈ closedBall (0 : Fin 1 → ℝ) 1,
      x ∈ ball (0 : Fin 1 → ℝ) 1 → y ∉ ball (0 : Fin 1 → ℝ) 1 → map 1 j x ≠ map 1 j y := by
    intro x _ y hy hxb hyb h
    have hy' : map 1 j y ∈ cellFrontier 1 j := ⟨y, hsph y hy hyb, rfl⟩
    have hx' : map 1 j x ∈ openCell 1 j := ⟨x, hxb, rfl⟩
    exact Set.disjoint_left.mp (disjoint_openCell_cellFrontier_one j) hx' (h ▸ hy')
  intro x hx y hy h
  by_cases hxb : x ∈ ball (0 : Fin 1 → ℝ) 1 <;> by_cases hyb : y ∈ ball (0 : Fin 1 → ℝ) 1
  · exact hinj hxb hyb h
  · exact absurd h (key x hx y hy hxb hyb)
  · exact absurd h.symm (key y hy x hx hyb hxb)
  · rcases sphere_one_cases x (hsph x hx hxb) with rfl | rfl <;>
      rcases sphere_one_cases y (hsph y hy hyb) with rfl | rfl
    · rfl
    · exact absurd h hne
    · exact absurd h.symm hne
    · rfl

lemma continuousOn_map_one (j : cell C 1) :
    ContinuousOn (map 1 j) (closedBall (0 : Fin 1 → ℝ) 1) := continuousOn 1 j

/-- The characteristic map of a `1`-cell as a map into the closed cell. -/
noncomputable def closedBallToClosedCell (j : cell C 1) :
    closedBall (0 : Fin 1 → ℝ) 1 → closedCell 1 j :=
  fun x => ⟨map 1 j x, ⟨x, x.2, rfl⟩⟩

lemma continuous_closedBallToClosedCell (j : cell C 1) :
    Continuous (closedBallToClosedCell j) := by
  refine Continuous.subtype_mk ?_ _
  exact (continuousOn_map_one j).domRestrict

lemma bijective_closedBallToClosedCell (j : cell C 1) (hne : ept0 j ≠ ept1 j) :
    Function.Bijective (closedBallToClosedCell j) := by
  constructor
  · intro x y h
    have h' : map 1 j x = map 1 j y := congrArg Subtype.val h
    exact Subtype.ext (map_one_injOn j hne x.2 y.2 h')
  · rintro ⟨p, x, hx, rfl⟩
    exact ⟨⟨x, hx⟩, rfl⟩

/-- A `1`-cell with distinct endpoints is homeomorphic to `[-1, 1]`. -/
noncomputable def closedBallHomeoClosedCell (j : cell C 1) (hne : ept0 j ≠ ept1 j) :
    closedBall (0 : Fin 1 → ℝ) 1 ≃ₜ closedCell 1 j :=
  haveI : CompactSpace (closedBall (0 : Fin 1 → ℝ) 1) :=
    isCompact_iff_compactSpace.mp (isCompact_closedBall _ _)
  (continuous_closedBallToClosedCell j).homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ (bijective_closedBallToClosedCell j hne))

@[simp] lemma closedBallHomeoClosedCell_apply (j : cell C 1) (hne : ept0 j ≠ ept1 j)
    (x : closedBall (0 : Fin 1 → ℝ) 1) :
    ((closedBallHomeoClosedCell j hne x : closedCell 1 j) : X) = map 1 j x := rfl

/-! ### Reparametrization by the unit interval -/

/-- The affine reparametrization `[0,1] → [-1,1]`. -/
def affine (t : unitInterval) : Fin 1 → ℝ := fun _ => 2 * (t : ℝ) - 1

lemma continuous_affine : Continuous affine :=
  continuous_pi fun _ => by show Continuous fun t : unitInterval => 2 * (t : ℝ) - 1; fun_prop

lemma affine_mem_closedBall (t : unitInterval) : affine t ∈ closedBall (0 : Fin 1 → ℝ) 1 := by
  obtain ⟨h0, h1⟩ := t.2
  rw [mem_closedBall_zero_iff, Pi.norm_def]
  simp only [affine, Finset.univ_unique, Fin.default_eq_zero, Finset.sup_singleton,
    coe_nnnorm, Real.norm_eq_abs]
  exact abs_le.mpr ⟨by linarith, by linarith⟩

lemma affine_injective : Function.Injective affine := by
  intro s t h
  have := congrFun h 0
  simp only [affine] at this
  exact Subtype.ext (by linarith)

/-- The edge path of a `1`-cell: `t ↦ map 1 j (2t - 1)`. -/
noncomputable def edgePath (j : cell C 1) : C(unitInterval, X) where
  toFun t := map 1 j (affine t)
  continuous_toFun :=
    (continuousOn_map_one j).comp_continuous continuous_affine affine_mem_closedBall

@[simp] lemma edgePath_apply (j : cell C 1) (t : unitInterval) :
    edgePath j t = map 1 j (affine t) := rfl

lemma edgePath_zero (j : cell C 1) : edgePath j 0 = ept0 j := by
  show map 1 j (affine 0) = map 1 j _
  congr 1; funext i; simp [affine]

lemma edgePath_one (j : cell C 1) : edgePath j 1 = ept1 j := by
  show map 1 j (affine 1) = map 1 j _
  congr 1; funext i; simp [affine]; norm_num

lemma edgePath_mem_closedCell (j : cell C 1) (t : unitInterval) :
    edgePath j t ∈ closedCell 1 j := ⟨_, affine_mem_closedBall t, rfl⟩

lemma edgePath_mem_complex (j : cell C 1) (t : unitInterval) : edgePath j t ∈ C :=
  closedCell_subset_complex 1 j (edgePath_mem_closedCell j t)

lemma range_edgePath (j : cell C 1) : Set.range (edgePath j) = closedCell 1 j := by
  apply Set.Subset.antisymm
  · rintro _ ⟨t, rfl⟩; exact edgePath_mem_closedCell j t
  · rintro _ ⟨x, hx, rfl⟩
    have hx0 : |x 0| ≤ 1 := by
      simpa [mem_closedBall_zero_iff, Pi.norm_def] using hx
    obtain ⟨h1, h2⟩ := abs_le.mp hx0
    refine ⟨⟨(x 0 + 1) / 2, by constructor <;> linarith⟩, ?_⟩
    show map 1 j (affine _) = _
    congr 1
    funext i
    rw [Subsingleton.elim i 0]
    simp [affine]
    ring

lemma edgePath_injective (j : cell C 1) (hne : ept0 j ≠ ept1 j) :
    Function.Injective (edgePath j) := fun s t h =>
  affine_injective (map_one_injOn j hne (affine_mem_closedBall s) (affine_mem_closedBall t) h)

/-- The edge path as a map into the closed cell. -/
noncomputable def edgeToClosedCell (j : cell C 1) : unitInterval → closedCell 1 j :=
  fun t => ⟨edgePath j t, edgePath_mem_closedCell j t⟩

lemma continuous_edgeToClosedCell (j : cell C 1) : Continuous (edgeToClosedCell j) :=
  Continuous.subtype_mk (edgePath j).continuous _

lemma bijective_edgeToClosedCell (j : cell C 1) (hne : ept0 j ≠ ept1 j) :
    Function.Bijective (edgeToClosedCell j) := by
  constructor
  · intro s t h
    exact edgePath_injective j hne (congrArg Subtype.val h)
  · rintro ⟨p, hp⟩
    rw [← range_edgePath] at hp
    obtain ⟨t, rfl⟩ := hp
    exact ⟨t, rfl⟩

/-- A `1`-cell with distinct endpoints is homeomorphic to the unit interval. -/
noncomputable def edgeHomeo (j : cell C 1) (hne : ept0 j ≠ ept1 j) :
    unitInterval ≃ₜ closedCell 1 j :=
  (continuous_edgeToClosedCell j).homeoOfEquivCompactToT2
    (f := Equiv.ofBijective _ (bijective_edgeToClosedCell j hne))

@[simp] lemma edgeHomeo_apply (j : cell C 1) (hne : ept0 j ≠ ept1 j) (t : unitInterval) :
    ((edgeHomeo j hne t : closedCell 1 j) : X) = edgePath j t := rfl

end CDCompact.Equivariant
