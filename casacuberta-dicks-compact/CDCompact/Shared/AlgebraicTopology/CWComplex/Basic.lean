/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Topology.CWComplex.Classical.Basic
import Mathlib.Analysis.Normed.Module.Convex
import Mathlib.Analysis.Convex.PathConnected

/-!
# Basic facts about the cells of a CW complex

* `RelCWComplex.nonempty_openCell`, `RelCWComplex.exists_mem_openCell`: open cells are nonempty;
* `RelCWComplex.isPreconnected_openCell`, `RelCWComplex.isPreconnected_closedCell`,
  `RelCWComplex.isPathConnected_closedCell`: open cells are preconnected, closed cells are path
  connected (images of balls);
* `RelCWComplex.eq_of_mem_openCell`: two open cells of the same dimension sharing a point are
  equal;
* `CWComplex.exists_openCell_of_mem`: every point of a CW complex lies in an open cell;
* `CWComplex.notMem_skeleton_one_of_mem_openCell`: open cells of dimension `≥ 2` miss the
  `1`-skeleton.
-/

open Set Metric

namespace Topology

namespace RelCWComplex

variable {X : Type*} [TopologicalSpace X] {C D : Set X} [RelCWComplex C D]

theorem nonempty_openCell (n : ℕ) (i : cell C n) : (openCell n i).Nonempty :=
  ⟨_, map_zero_mem_openCell n i⟩

theorem exists_mem_openCell (n : ℕ) (i : cell C n) : ∃ x : C, (x : X) ∈ openCell n i :=
  ⟨⟨map n i 0, openCell_subset_complex n i (map_zero_mem_openCell n i)⟩,
    map_zero_mem_openCell n i⟩

theorem isPreconnected_openCell (n : ℕ) (i : cell C n) : IsPreconnected (openCell n i) := by
  change IsPreconnected (map (C := C) n i '' ball 0 1)
  exact (convex_ball _ _).isPreconnected.image _
    ((RelCWComplex.continuousOn n i).mono ball_subset_closedBall)

theorem isPreconnected_closedCell (n : ℕ) (i : cell C n) : IsPreconnected (closedCell n i) := by
  change IsPreconnected (map (C := C) n i '' closedBall 0 1)
  exact (convex_closedBall _ _).isPreconnected.image _ (RelCWComplex.continuousOn n i)

theorem isPathConnected_closedCell (n : ℕ) (i : cell C n) : IsPathConnected (closedCell n i) :=
  ((convex_closedBall (0 : Fin n → ℝ) 1).isPathConnected
    ⟨0, mem_closedBall_self zero_le_one⟩).image' (RelCWComplex.continuousOn n i)

theorem eq_of_mem_openCell {n : ℕ} {j j' : cell C n} {x : X} (h : x ∈ openCell n j)
    (h' : x ∈ openCell n j') : j = j' := by
  have : (⟨n, j⟩ : Σ n, cell C n) = ⟨n, j'⟩ :=
    eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨x, h, h'⟩)
  exact eq_of_heq (Sigma.mk.inj this).2

end RelCWComplex

namespace CWComplex

open RelCWComplex

variable {X : Type*} [TopologicalSpace X] {C : Set X} [CWComplex C]

theorem exists_openCell_of_mem {x : X} (hx : x ∈ C) :
    ∃ (n : ℕ) (i : cell C n), x ∈ openCell n i := by
  rw [← CWComplex.iUnion_openCell_eq_complex (C := C)] at hx
  simpa only [mem_iUnion] using hx

/-- A point of an open `n`-cell with `n ≥ 2` is not in the `1`-skeleton. -/
theorem notMem_skeleton_one_of_mem_openCell [T2Space X] {n : ℕ} (hn : 2 ≤ n) {i : cell C n}
    {x : X}
    (hx : x ∈ openCell n i) : x ∉ (skeleton C 1 : Set X) := by
  intro hs
  rw [SetLike.mem_coe, CWComplex.mem_skeletonLT_iff] at hs
  obtain ⟨m, hm, j, hj⟩ := hs
  have := eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨x, hj, hx⟩)
  have hmn : m = n := (Sigma.mk.inj this).1
  have hm2 : (m : ℕ∞) < 2 := by rwa [one_add_one_eq_two] at hm
  have hm' : m < 2 := by exact_mod_cast hm2
  omega

end CWComplex

end Topology
