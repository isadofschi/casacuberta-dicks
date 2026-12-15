/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.AlgebraicTopology.Cellular.EdgeIncidence
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic

/-!
# The boundary of a `1`-cell

In a CW complex, a point of the `0`-skeleton lies in an open `0`-cell
(`exists_vertex_of_mem_skeletonLT_one`), which is unique (`RelCWComplex.eq_of_mem_openCell`).
Hence the cellular boundary of a `1`-cell is a difference of two `0`-cells
(`cellularBoundaryColumn_zero_eq`, from `TauCeti.cellularIncidence_zero`).
-/

open Set Topology Topology.RelCWComplex TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X]

section Edge

variable {Y : Set X} [CWComplex Y]

lemma exists_vertex_of_mem_skeletonLT_one {x : X} (hx : x ∈ skeletonLT Y ((1 : ℕ) : ℕ∞)) :
    ∃ i : cell Y 0, x ∈ openCell 0 i := by
  obtain ⟨m, hm, j, hj⟩ := CWComplex.mem_skeletonLT_iff.mp hx
  have hm' : m < 1 := by exact_mod_cast hm
  obtain rfl : m = 0 := by omega
  exact ⟨j, hj⟩

/-- **The boundary of a `1`-cell is a difference of two `0`-cells.** -/
lemma cellularBoundaryColumn_zero_eq (e : cell Y 1) :
    ∃ a b : cell Y 0, cellularBoundaryColumn Y ℤ 0 e = single a 1 - single b 1 := by
  classical
  obtain ⟨a, ha⟩ := exists_vertex_of_mem_skeletonLT_one (cellAttachingMap e sphereMinus).2
  obtain ⟨b, hb⟩ := exists_vertex_of_mem_skeletonLT_one (cellAttachingMap e spherePlus).2
  refine ⟨a, b, ?_⟩
  ext i
  rw [cellularBoundaryColumn_apply, cellularIncidence_zero]
  have hA : ((cellAttachingMap e sphereMinus : skeletonObj Y 1) : X) ∈ openCell 0 i ↔ a = i :=
    ⟨fun h => RelCWComplex.eq_of_mem_openCell ha h, fun h => h ▸ ha⟩
  have hB : ((cellAttachingMap e spherePlus : skeletonObj Y 1) : X) ∈ openCell 0 i ↔ b = i :=
    ⟨fun h => RelCWComplex.eq_of_mem_openCell hb h, fun h => h ▸ hb⟩
  simp only [hA, hB, Finsupp.sub_apply, single_apply]

end Edge

end CDCompact.Smith
