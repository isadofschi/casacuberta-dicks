/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Equivariant.Interval
import Mathlib.Topology.CompactOpen
import Mathlib.Topology.Homotopy.Path

/-!
# Edge paths of `1`-cells and maps out of closed `1`-cells

For a `1`-cell `j` of a CW complex `C`:

* `edgePt j`, `edgePathC j`: the edge path `edgePath j` as a path in `C`;
* `edgePath_eq_cases`: two parameters with the same image under `edgePath j` are equal, or are
  the two endpoints of the interval (loops allowed);
* `isQuotientMap_edgeToClosedCell`: the closed cell is a quotient of the unit interval;
* `liftEdge`, `continuous_liftEdge`: a map `Z × I → Y` compatible with these identifications
  descends to a continuous map on `Z × closedCell 1 j` (`Z` locally compact).
-/

open Set Metric Topology Topology.RelCWComplex unitInterval

namespace CDCompact.Equivariant

section Edges

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-- A point of the edge path of a `1`-cell, as a point of `C`. -/
noncomputable def edgePt (j : cell C 1) (t : I) : C := ⟨edgePath j t, edgePath_mem_complex j t⟩

@[simp] lemma coe_edgePt (j : cell C 1) (t : I) : ((edgePt j t : C) : X) = edgePath j t := rfl

/-- The edge path of a `1`-cell as a path in `C`. -/
noncomputable def edgePathC (j : cell C 1) : Path (edgePt j 0) (edgePt j 1) where
  toFun := edgePt j
  continuous_toFun := (edgePath j).continuous.subtype_mk _
  source' := rfl
  target' := rfl

@[simp] lemma edgePathC_apply (j : cell C 1) (t : I) : edgePathC j t = edgePt j t := rfl

lemma affine_mem_ball_or (t : I) : affine t ∈ ball (0 : Fin 1 → ℝ) 1 ∨ t = 0 ∨ t = 1 := by
  obtain ⟨h0, h1⟩ := t.2
  rcases eq_or_lt_of_le h0 with h | h
  · exact Or.inr (Or.inl (Subtype.ext h.symm))
  rcases eq_or_lt_of_le h1 with h' | h'
  · exact Or.inr (Or.inr (Subtype.ext h'))
  left
  rw [mem_ball_zero_iff, Pi.norm_def]
  simp only [affine, Finset.univ_unique, Fin.default_eq_zero, Finset.sup_singleton,
    coe_nnnorm, Real.norm_eq_abs]
  exact abs_lt.mpr ⟨by linarith, by linarith⟩

lemma edgePath_mem_cellFrontier (j : cell C 1) {t : I} (ht : t = 0 ∨ t = 1) :
    edgePath j t ∈ cellFrontier 1 j := by
  rcases ht with rfl | rfl
  · rw [edgePath_zero]; exact ept0_mem_cellFrontier j
  · rw [edgePath_one]; exact ept1_mem_cellFrontier j

/-- Two parameters with the same image under the edge path are equal, or both are endpoints. -/
lemma edgePath_eq_cases (j : cell C 1) {s t : I} (hst : edgePath j s = edgePath j t) :
    s = t ∨ ((s = 0 ∨ s = 1) ∧ (t = 0 ∨ t = 1)) := by
  have hdis := disjoint_openCell_cellFrontier_one j
  rcases affine_mem_ball_or s with hs | hs <;> rcases affine_mem_ball_or t with ht | ht
  · left
    have hinj : InjOn (map 1 j) (ball (0 : Fin 1 → ℝ) 1) := by
      rw [← source_eq 1 j]; exact (map 1 j).injOn
    exact affine_injective (hinj hs ht hst)
  · have hs' : edgePath j s ∈ openCell 1 j := ⟨affine s, hs, rfl⟩
    rw [hst] at hs'
    exact absurd (edgePath_mem_cellFrontier j ht) (Set.disjoint_left.mp hdis hs')
  · have ht' : edgePath j t ∈ openCell 1 j := ⟨affine t, ht, rfl⟩
    rw [← hst] at ht'
    exact absurd (edgePath_mem_cellFrontier j hs) (Set.disjoint_left.mp hdis ht')
  · exact Or.inr ⟨hs, ht⟩

lemma surjective_edgeToClosedCell (j : cell C 1) : Function.Surjective (edgeToClosedCell j) := by
  rintro ⟨p, hp⟩
  rw [← range_edgePath] at hp
  obtain ⟨t, rfl⟩ := hp
  exact ⟨t, rfl⟩

lemma isQuotientMap_edgeToClosedCell (j : cell C 1) : IsQuotientMap (edgeToClosedCell j) :=
  IsQuotientMap.of_surjective_continuous (surjective_edgeToClosedCell j)
    (continuous_edgeToClosedCell j)

/-- A point of a closed `1`-cell outside the open cell is one of the two ends of the edge path. -/
lemma eq_edgePath_of_mem_closedCell (j : cell C 1) {x : X} (hx : x ∈ closedCell 1 j)
    (hxo : x ∉ openCell 1 j) : x = edgePath j 0 ∨ x = edgePath j 1 := by
  rw [← cellFrontier_union_openCell_eq_closedCell] at hx
  rcases hx with hx | hx
  · rw [cellFrontier_one_eq_pair] at hx
    rcases hx with hx | hx
    · left; rw [hx, edgePath_zero]
    · right; rw [Set.mem_singleton_iff] at hx; rw [hx, edgePath_one]
  · exact absurd hx hxo

/-! ### Lifting a map along the edge path -/

variable {Z Y : Type*} [TopologicalSpace Z] [TopologicalSpace Y]

open Classical in
/-- A map on `Z × closedCell 1 j` induced by a map `S` on `Z × I` along the edge path (junk
elsewhere). -/
noncomputable def liftEdge (j : cell C 1) (S : Z × I → Y) (p : Z × X) : Y :=
  if hx : ∃ t, edgePath j t = p.2 then S (p.1, hx.choose) else S (p.1, 0)

lemma liftEdge_edgePath (j : cell C 1) (S : Z × I → Y)
    (hS : ∀ z, edgePath j 0 = edgePath j 1 → S (z, 0) = S (z, 1)) (z : Z) (t : I) :
    liftEdge j S (z, edgePath j t) = S (z, t) := by
  have hx : ∃ s, edgePath j s = edgePath j t := ⟨t, rfl⟩
  rw [liftEdge, dif_pos hx]
  have e := hx.choose_spec
  rcases edgePath_eq_cases j e with h | ⟨h1, h2⟩
  · rw [h]
  · rcases h1 with h1 | h1 <;> rcases h2 with h2 | h2 <;> rw [h1] at e ⊢ <;> subst h2
    · rfl
    · exact hS z e
    · exact (hS z e.symm).symm
    · rfl

lemma continuous_liftEdge [LocallyCompactSpace Z] (j : cell C 1) (S : Z × I → Y)
    (hSc : Continuous S) (hS : ∀ z, edgePath j 0 = edgePath j 1 → S (z, 0) = S (z, 1)) :
    Continuous fun p : Z × closedCell 1 j => liftEdge j S (p.1, (p.2 : X)) := by
  refine (isQuotientMap_edgeToClosedCell j).continuous_lift_prod_right ?_
  refine hSc.congr fun p => ?_
  exact (liftEdge_edgePath j S hS p.1 p.2).symm

end Edges

end CDCompact.Equivariant
