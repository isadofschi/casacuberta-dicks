/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Interval
import CDCompact.CD.Reduction.Lemma37Bridges
import CDCompact.CD.Reduction.OneSkeleton
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic

/-!
# The `1`-skeleton of an acyclic finite CW complex is path connected

For a finite classical CW complex `C` that is acyclic, `fixedEdgePaths` (applied to the trivial
action of `Unit` and `H = ⊥`) joins any two vertices by an edge path; each edge is the image of
the unit interval (`edgePath`), hence a topological path inside the `1`-skeleton. Every point of
the `1`-skeleton lies in a closed cell of dimension `≤ 1`, so is joined to a vertex.

* `pathConnectedSpace_skeleton_one` : `PathConnectedSpace (skeleton C 1)`.
* `pathConnectedSpace_of_dimLE_one` : an acyclic finite complex of dimension `≤ 1` is path
  connected.

## Source

A standard fact, used for [SC25, §3].
-/

open Set Metric Topology Topology.RelCWComplex

namespace CDCompact.Equivariant

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

private lemma trivialAdmissible (C : Set X) [CWComplex C] : IsAdmissibleAction Unit C where
  continuous_smul _ := continuous_id
  smul_openCell _ _ i := ⟨i, fun _ hx => hx⟩
  fix_of_smul_openCell _ _ _ _ _ _ := rfl

private lemma closedCell_one_subset_skeleton (j : cell C 1) :
    closedCell 1 j ⊆ (skeleton C 1 : Set X) := by
  simpa using closedCell_subset_skeleton 1 j

private lemma closedCell_zero_subset_skeleton_one (i : cell C 0) :
    closedCell 0 i ⊆ (skeleton C 1 : Set X) :=
  (closedCell_subset_skeleton 0 i).trans (by exact_mod_cast skeleton_mono (by norm_num))

private lemma cellVertex_mem_closedCell_zero (i : cell C 0) :
    ((cellVertex C i : C) : X) ∈ closedCell 0 i := by
  rw [closedCell_zero_eq_singleton]; rfl

/-- **The `1`-skeleton of an acyclic finite CW complex is path connected.** -/
theorem pathConnectedSpace_skeleton_one [RelCWComplex.Finite C] (hC : IsAcyclic C) :
    PathConnectedSpace (skeleton C 1 : Set X) := by
  classical
  have hadm : IsAdmissibleAction Unit C := trivialAdmissible C
  have hfix : fixedSet (⊥ : Subgroup Unit) C = C := by
    apply Set.Subset.antisymm (fixedSet_subset _ _)
    intro x hx
    exact ⟨⟨x, hx⟩, fun h _ => rfl, rfl⟩
  let M := oneSkeletonModel hadm
  -- edges give paths in the 1-skeleton
  have step : ∀ u v : vertices hadm,
      (@IncomparableStabilizers.Adj Unit _ M.E _ M.act M.s M.t (⊥ : Subgroup Unit) u v) →
      JoinedIn (skeleton C 1 : Set X) ((u : C) : X) ((v : C) : X) := by
    rintro u v ⟨e, -, ⟨hs, ht⟩ | ⟨hs, ht⟩⟩
    · have hu : ((u : C) : X) ∈ cellFrontier 1 (M.cellOf e) := by
        rw [M.cellFrontier_eq, ← hs]; simp
      have hv : ((v : C) : X) ∈ cellFrontier 1 (M.cellOf e) := by
        rw [M.cellFrontier_eq, ← ht]; simp
      exact ((isPathConnected_closedCell 1 _).joinedIn _
        (cellFrontier_subset_closedCell _ _ hu) _
        (cellFrontier_subset_closedCell _ _ hv)).mono (closedCell_one_subset_skeleton _)
    · have hu : ((u : C) : X) ∈ cellFrontier 1 (M.cellOf e) := by
        rw [M.cellFrontier_eq, ← ht]; simp
      have hv : ((v : C) : X) ∈ cellFrontier 1 (M.cellOf e) := by
        rw [M.cellFrontier_eq, ← hs]; simp
      exact ((isPathConnected_closedCell 1 _).joinedIn _
        (cellFrontier_subset_closedCell _ _ hu) _
        (cellFrontier_subset_closedCell _ _ hv)).mono (closedCell_one_subset_skeleton _)
  have key : ∀ u v : vertices hadm,
      JoinedIn (skeleton C 1 : Set X) ((u : C) : X) ((v : C) : X) := by
    intro u v
    have hac : IsAcyclic (fixedSet (⊥ : Subgroup Unit) C) := by rw [hfix]; exact hC
    have hpath := fixedEdgePaths Unit X C hadm M ⊥ u v bot_le bot_le hac
    induction hpath with
    | refl =>
      obtain ⟨i, hi⟩ := u.2
      refine JoinedIn.refl ?_
      rw [show ((u : C) : X) = ((cellVertex C i : C) : X) from congrArg Subtype.val hi]
      exact closedCell_zero_subset_skeleton_one i (cellVertex_mem_closedCell_zero i)
    | tail _ hbc ih => exact ih.trans (step _ _ hbc)
  obtain ⟨i0⟩ := (Smith.nonempty_iff_cell_zero (Y := C)).mp hC.1
  have hv0 : ∀ i : cell C 0, ((cellVertex C i : C) : X) ∈ (skeleton C 1 : Set X) := fun i =>
    closedCell_zero_subset_skeleton_one i (cellVertex_mem_closedCell_zero i)
  -- every point of the skeleton is joined to the base vertex
  have hjoin : ∀ y ∈ (skeleton C 1 : Set X),
      JoinedIn (skeleton C 1 : Set X) y ((cellVertex C i0 : C) : X) := by
    intro y hy
    rw [SetLike.mem_coe, mem_skeleton_iff] at hy
    rcases hy with hy | ⟨m, hm, j, hyj⟩
    · exact absurd hy (by simp)
    · have hm' : m ≤ 1 := by exact_mod_cast hm
      have hvtx : ∀ i : cell C 0, JoinedIn (skeleton C 1 : Set X)
          ((cellVertex C i : C) : X) ((cellVertex C i0 : C) : X) := fun i =>
        key (vtx hadm i) (vtx hadm i0)
      interval_cases m
      · have : y = ((cellVertex C j : C) : X) := by
          rw [openCell_zero_eq_singleton] at hyj; exact hyj
        rw [this]; exact hvtx j
      · obtain ⟨p, hp⟩ := nonempty_cellFrontier (C := C) (n := 1) one_ne_zero j
        obtain ⟨i, hi⟩ := exists_zeroCell_of_mem_cellFrontier hp
        have hpi : p = ((cellVertex C i : C) : X) := by
          rw [openCell_zero_eq_singleton] at hi
          exact (Set.singleton_eq_singleton_iff.mp hi.symm)
        have h1 := ((isPathConnected_closedCell 1 j).joinedIn _
          (openCell_subset_closedCell 1 j hyj) _
          (cellFrontier_subset_closedCell 1 j hp)).mono (closedCell_one_subset_skeleton j)
        rw [hpi] at h1
        exact h1.trans (hvtx i)
  rw [← isPathConnected_iff_pathConnectedSpace]
  exact ⟨_, hv0 i0, fun y hy => (hjoin y hy).symm⟩

/-- An acyclic finite CW complex of dimension `≤ 1` is path connected. -/
theorem pathConnectedSpace_of_dimLE_one [RelCWComplex.Finite C] (hC : IsAcyclic C)
    (hd : DimLE C 1) : PathConnectedSpace (C : Set X) := by
  have h : (skeleton C 1 : Set X) = C := by
    apply Set.Subset.antisymm (skeleton C 1).subset_complex
    intro x hx
    have hU := CWComplex.iUnion_openCell_eq_complex (C := C)
    rw [← hU] at hx
    simp only [mem_iUnion] at hx
    obtain ⟨n, j, hj⟩ := hx
    rw [SetLike.mem_coe, mem_skeleton_iff]
    refine Or.inr ⟨n, ?_, j, hj⟩
    by_contra hn
    have : 1 < n := by exact_mod_cast not_le.mp hn
    exact (hd n this).false j
  have := pathConnectedSpace_skeleton_one hC
  rw [h] at this
  exact this

end CDCompact.Equivariant
