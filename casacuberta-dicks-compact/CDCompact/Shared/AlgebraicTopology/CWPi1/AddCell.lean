/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CWPi1.Subcomplex
import CDCompact.Shared.AlgebraicTopology.CWPi1.Whisker
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic
import TauCeti.Topology.CWComplex.Classical.Skeleton.Compression
import TauCeti.Topology.CWComplex.Classical.Skeleton.Basic

/-!
# Growing a subcomplex one cell at a time

For a subcomplex `F` of a relative CW complex `C` and a cell `i` whose boundary lies in `F`,
`Topology.RelCWComplex.Subcomplex.insertCell F i _` is the subcomplex `F ∪ closedCell i`; it is
obtained from `F` by adding the single cell `i` (`insertCell_addsCell`). This file collects the
facts needed to grow a subcomplex `A` to the whole complex:

* counting: adding a cell of dimension `n` raises the number of `n`-cells of `F ∖ A` by one
  (`ncard_addsCell_self`, `ncard_addsCell_of_ne`);
* path connectedness is preserved (`isPathConnected_insertCell`);
* the ends of `1`-cells (`map_one_mem_skeletonLT_one`), and the vertex+edge step as a
  whisker (`bijective_map_insertCell_vertexEdge`);
* the forest step: if some `0`- or `1`-cell is missing from `F ⊇ A` and `C` is path connected,
  some `1`-cell outside `F` has an end in `F` (`exists_edge_of_notMem`).
-/

open Metric Set Topology

namespace Topology.RelCWComplex.Subcomplex

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]

/-! ### Inserting a cell -/

/-- `F ∪ closedCell n i`, for a cell `i` whose boundary lies in `F`, as a subcomplex. -/
def insertCell (F : Subcomplex C) {n : ℕ} (i : cell C n) (hfr : cellFrontier n i ⊆ F) :
    Subcomplex C :=
  RelCWComplex.Subcomplex.mk' C ((F : Set X) ∪ closedCell n i)
    (fun m ↦ {j | j ∈ F.I m ∨ (⟨m, j⟩ : Σ m, cell C m) = ⟨n, i⟩})
    (by
      rintro m ⟨j, hj | hj⟩
      · exact (F.closedCell_subset_of_mem hj).trans subset_union_left
      · obtain ⟨rfl, h⟩ := Sigma.mk.inj_iff.1 hj
        cases h
        exact subset_union_right)
    (by
      apply subset_antisymm
      · refine union_subset (F.base_subset.trans subset_union_left) (iUnion₂_subset ?_)
        rintro m ⟨j, hj | hj⟩
        · exact (F.openCell_subset_of_mem hj).trans subset_union_left
        · obtain ⟨rfl, h⟩ := Sigma.mk.inj_iff.1 hj
          cases h
          exact (openCell_subset_closedCell _ _).trans subset_union_right
      · -- Every point of `F` or of the closed cell lies in an open cell of the new family.
        have hF : (F : Set X) ⊆ D ∪ ⋃ (m : ℕ)
            (j : {j : cell C m | j ∈ F.I m ∨ (⟨m, j⟩ : Σ m, cell C m) = ⟨n, i⟩}),
            openCell m (j : cell C m) := by
          intro x hx
          rw [← F.union] at hx
          rcases hx with hx | hx
          · exact .inl hx
          · obtain ⟨m, j, hj⟩ := mem_iUnion₂.1 hx
            exact .inr (mem_iUnion₂.2 ⟨m, ⟨j.1, Or.inl j.2⟩, hj⟩)
        refine union_subset hF ?_
        rw [← cellFrontier_union_openCell_eq_closedCell]
        refine union_subset (hfr.trans hF) fun x hx ↦ ?_
        exact .inr (mem_iUnion₂.2 ⟨n, ⟨i, Or.inr rfl⟩, hx⟩))

theorem coe_insertCell (F : Subcomplex C) {n : ℕ} (i : cell C n) (hfr : cellFrontier n i ⊆ F) :
    (insertCell F i hfr : Set X) = (F : Set X) ∪ closedCell n i :=
  rfl

theorem insertCell_I (F : Subcomplex C) {n : ℕ} (i : cell C n) (hfr : cellFrontier n i ⊆ F)
    (m : ℕ) (j : cell C m) :
    j ∈ (insertCell F i hfr).I m ↔ j ∈ F.I m ∨ (⟨m, j⟩ : Σ m, cell C m) = ⟨n, i⟩ :=
  Iff.rfl

theorem le_insertCell (F : Subcomplex C) {n : ℕ} (i : cell C n) (hfr : cellFrontier n i ⊆ F) :
    F ≤ insertCell F i hfr :=
  fun _ hx ↦ .inl hx

theorem insertCell_addsCell (F : Subcomplex C) {n : ℕ} (i : cell C n)
    (hfr : cellFrontier n i ⊆ F) (hi : i ∉ F.I n) : AddsCell F (insertCell F i hfr) i :=
  ⟨le_insertCell F i hfr, hi, fun _ _ ↦ Iff.rfl⟩

/-! ### Counting cells -/

theorem ncard_addsCell_self [RelCWComplex.FiniteType C] {A E F : Subcomplex C} {n : ℕ}
    {i : cell C n} (h : AddsCell E F i) (hAE : ∀ m, A.I m ⊆ E.I m) :
    {j : cell C n | j ∈ F.I n ∧ j ∉ A.I n}.ncard =
      {j : cell C n | j ∈ E.I n ∧ j ∉ A.I n}.ncard + 1 := by
  have : _root_.Finite (cell C n) := RelCWComplex.FiniteType.finite_cell n
  have he : {j : cell C n | j ∈ F.I n ∧ j ∉ A.I n} =
      insert i {j : cell C n | j ∈ E.I n ∧ j ∉ A.I n} := by
    ext j
    simp only [mem_setOf_eq, mem_insert_iff, h.mem_iff, Sigma.mk.inj_iff, heq_iff_eq, true_and]
    constructor
    · rintro ⟨hj | rfl, hjA⟩
      · exact .inr ⟨hj, hjA⟩
      · exact .inl rfl
    · rintro (rfl | ⟨hj, hjA⟩)
      · exact ⟨.inr rfl, fun hA ↦ h.notMem (hAE n hA)⟩
      · exact ⟨.inl hj, hjA⟩
  rw [he, ncard_insert_of_notMem
    (fun hi : i ∈ {j : cell C n | j ∈ E.I n ∧ j ∉ A.I n} ↦ h.notMem hi.1) (toFinite _)]

theorem ncard_addsCell_of_ne {A E F : Subcomplex C} {n : ℕ} {i : cell C n}
    (h : AddsCell E F i) {m : ℕ} (hm : m ≠ n) :
    {j : cell C m | j ∈ F.I m ∧ j ∉ A.I m}.ncard =
      {j : cell C m | j ∈ E.I m ∧ j ∉ A.I m}.ncard := by
  congr 1
  ext j
  simp only [mem_setOf_eq, h.mem_iff]
  constructor
  · rintro ⟨hj | hj, hjA⟩
    · exact ⟨hj, hjA⟩
    · exact absurd (congrArg Sigma.fst hj) hm
  · rintro ⟨hj, hjA⟩
    exact ⟨.inl hj, hjA⟩

/-! ### Path connectedness -/

theorem nonempty_cellFrontier {n : ℕ} (hn : n ≠ 0) (i : cell C n) :
    (cellFrontier n i).Nonempty := by
  refine ⟨map n i (fun _ ↦ 1), fun _ ↦ 1, ?_, rfl⟩
  have : Nonempty (Fin n) := ⟨⟨0, Nat.pos_of_ne_zero hn⟩⟩
  rw [mem_sphere_zero_iff_norm, pi_norm_const, norm_one]

theorem isPathConnected_insertCell {F : Subcomplex C} {n : ℕ} (hn : n ≠ 0) (i : cell C n)
    (hfr : cellFrontier n i ⊆ F) (hF : IsPathConnected (F : Set X)) :
    IsPathConnected (insertCell F i hfr : Set X) := by
  obtain ⟨x, hx⟩ := nonempty_cellFrontier hn i
  exact hF.union (isPathConnected_closedCell n i)
    ⟨x, hfr hx, cellFrontier_subset_closedCell n i hx⟩

/-! ### The ends of a `1`-cell -/

/-- The end `map 1 e (fun _ ↦ s)`, `|s| = 1`, of a `1`-cell lies in the `0`-skeleton. -/
theorem map_one_mem_skeletonLT_one (e : cell C 1) {s : ℝ} (hs : |s| = 1) :
    map 1 e (fun _ ↦ s) ∈ (skeletonLT C 1 : Set X) := by
  refine cellFrontier_subset_skeletonLT 1 e ⟨fun _ ↦ s, ?_, rfl⟩
  rw [mem_sphere_zero_iff_norm, pi_norm_const, Real.norm_eq_abs, hs]

theorem cellFrontier_one_subset (e : cell C 1) :
    cellFrontier 1 e ⊆ {map 1 e (fun _ ↦ (-1 : ℝ)), map 1 e (fun _ ↦ (1 : ℝ))} := by
  rintro _ ⟨y, hy, rfl⟩
  rw [mem_sphere_zero_iff_norm] at hy
  have hy0 : |y 0| = 1 := by
    have : y = fun _ ↦ y 0 := funext fun k ↦ by fin_cases k; rfl
    rw [this, pi_norm_const, Real.norm_eq_abs] at hy
    exact hy
  have : y = fun _ ↦ y 0 := funext fun k ↦ by fin_cases k; rfl
  rcases abs_eq (zero_le_one) |>.1 hy0 with h | h
  · right; rw [this, h]; rfl
  · left; rw [this, h]

/-- A point of the `0`-skeleton outside a subcomplex `F` is a `0`-cell outside `F`. -/
theorem exists_zeroCell_of_mem_skeletonLT_one (F : Subcomplex C) {x : X}
    (hx : x ∈ (skeletonLT C 1 : Set X)) (hxF : x ∉ F) :
    ∃ v : cell C 0, v ∉ F.I 0 ∧ x ∈ openCell 0 v := by
  rcases mem_skeletonLT_iff.1 hx with hD | ⟨m, hm, j, hj⟩
  · exact absurd (F.base_subset hD) hxF
  · have hm0 : m = 0 := by exact_mod_cast Nat.lt_one_iff.1 (by exact_mod_cast hm)
    subst hm0
    exact ⟨j, fun hjF ↦ hxF (F.openCell_subset_of_mem hjF hj), hj⟩

theorem cellFrontier_zero_eq_empty' (v : cell C 0) : cellFrontier 0 v = ∅ :=
  cellFrontier_zero_eq_empty

/-! ### The `1`-skeleton -/

theorem isPreconnected_skeletonLT_two [PathConnectedSpace C] (hD : D.Nonempty) :
    IsPreconnected (skeletonLT C ((1 : ℕ) + 1) : Set X) := by
  set K : Set X := (skeletonLT C ((1 : ℕ) + 1) : Set X) with hK
  have hKC : K ⊆ C := (skeletonLT C _).subset_complex
  have hpc : PathConnectedSpace K := by
    refine ⟨⟨⟨_, (skeletonLT C _).base_subset hD.some_mem⟩⟩, fun a b ↦ ?_⟩
    exact (TauCeti.joined_skeletonLT_iff (C := C) (n := 1) one_pos hK.symm hKC).1
      (PathConnectedSpace.joined _ _)
  exact (isPathConnected_iff_pathConnectedSpace.2 hpc).isConnected.isPreconnected

theorem mem_skeletonLT_two {x : X} (hx : x ∈ (skeletonLT C ((1 : ℕ) + 1) : Set X)) :
    x ∈ D ∨ ∃ m ≤ 1, ∃ j : cell C m, x ∈ openCell m j := by
  rcases mem_skeletonLT_iff.1 hx with hD | ⟨m, hm, j, hj⟩
  · exact .inl hD
  · refine .inr ⟨m, ?_, j, hj⟩
    have : (m : ℕ∞) < 2 := by simpa [one_add_one_eq_two] using hm
    have : m < 2 := by exact_mod_cast this
    omega

theorem base_subset_skeletonLT_two : D ⊆ (skeletonLT C ((1 : ℕ) + 1) : Set X) :=
  (skeletonLT C _).base_subset

theorem map_zero_mem_skeletonLT_two {m : ℕ} (hm : m ≤ 1) (j : cell C m) :
    map m j 0 ∈ (skeletonLT C ((1 : ℕ) + 1) : Set X) := by
  refine mem_skeletonLT_iff.2 (.inr ⟨m, ?_, j, map_zero_mem_openCell m j⟩)
  have : m < 2 := by omega
  exact_mod_cast this

/-! ### The forest step -/

/-- **A missing `0`- or `1`-cell can be reached by an edge.** Let `A ≤ F` be subcomplexes with
`A` nonempty, `C` path connected, and some cell of dimension `0` or `1` not in `F`. Then some
`1`-cell outside `F` has an end in `F`. -/
theorem exists_edge_of_notMem [RelCWComplex.Finite C] [PathConnectedSpace C]
    {A F : Subcomplex C} (hAF : A ≤ F) (hA : (A : Set X).Nonempty)
    (hmiss : (∃ v : cell C 0, v ∉ F.I 0) ∨ ∃ e : cell C 1, e ∉ F.I 1) :
    ∃ e : cell C 1, e ∉ F.I 1 ∧
      (map 1 e (fun _ ↦ (-1 : ℝ)) ∈ F ∨ map 1 e (fun _ ↦ (1 : ℝ)) ∈ F) := by
  by_contra hne
  push_neg at hne
  -- The `1`-skeleton relative to `A`.
  set K : Set X := (@skeletonLT X _ _ C A (A.relCWComplex) ((1 : ℕ) + 1) : Set X) with hK
  have hKpc : IsPreconnected K := @isPreconnected_skeletonLT_two X _ _ C A (A.relCWComplex) _ hA
  -- The closed cells of dimension `≤ 1` outside `F`.
  set G : Set X := (⋃ v : {v : cell C 0 // v ∉ F.I 0}, closedCell 0 v.1) ∪
    ⋃ e : {e : cell C 1 // e ∉ F.I 1}, closedCell 1 e.1 with hG
  have : _root_.Finite (cell C 0) := RelCWComplex.FiniteType.finite_cell 0
  have : _root_.Finite (cell C 1) := RelCWComplex.FiniteType.finite_cell 1
  have hGc : IsClosed G :=
    (isClosed_iUnion_of_finite fun _ ↦ isClosed_closedCell).union
      (isClosed_iUnion_of_finite fun _ ↦ isClosed_closedCell)
  have hdisj : Disjoint (F : Set X) G := by
    rw [hG, disjoint_union_right, disjoint_iUnion_right, disjoint_iUnion_right]
    constructor
    · rintro ⟨v, hv⟩
      rw [← cellFrontier_union_openCell_eq_closedCell, cellFrontier_zero_eq_empty, empty_union]
      exact (F.disjoint_openCell_subcomplex_of_notMem hv).symm
    · rintro ⟨e, he⟩
      rw [← cellFrontier_union_openCell_eq_closedCell, disjoint_union_right]
      refine ⟨?_, (F.disjoint_openCell_subcomplex_of_notMem he).symm⟩
      refine Set.disjoint_left.2 fun x hxF hx ↦ ?_
      rcases cellFrontier_one_subset e hx with rfl | rfl
      · exact (hne e he).1 hxF
      · exact (hne e he).2 hxF
  have hKsub : K ⊆ (F : Set X) ∪ G := by
    intro x hx
    rcases @mem_skeletonLT_two X _ _ C A (A.relCWComplex) x hx with hxA | ⟨m, hm1, j, hj⟩
    · exact .inl (hAF hxA)
    · have hj' : x ∈ openCell m (j.1 : cell C m) := hj
      by_cases hjF : (j.1 : cell C m) ∈ F.I m
      · exact .inl (F.openCell_subset_of_mem hjF hj')
      · right
        interval_cases m
        · exact .inl (mem_iUnion.2 ⟨⟨j.1, hjF⟩, openCell_subset_closedCell _ _ hj'⟩)
        · exact .inr (mem_iUnion.2 ⟨⟨j.1, hjF⟩, openCell_subset_closedCell _ _ hj'⟩)
  -- Points of `K` in `F` and in `G`.
  have hKF : (K ∩ F).Nonempty :=
    ⟨hA.some, @base_subset_skeletonLT_two X _ _ C A (A.relCWComplex) _ hA.some_mem,
      hAF hA.some_mem⟩
  have hKG : (K ∩ G).Nonempty := by
    have hcell (m : ℕ) (hm : m ≤ 1) (j : cell C m) (hjF : j ∉ F.I m) : map m j 0 ∈ K := by
      have hjA : j ∉ A.I m := fun h ↦ hjF (le_iff_I_subset.1 hAF m h)
      exact @map_zero_mem_skeletonLT_two X _ _ C A (A.relCWComplex) m hm ⟨j, hjA⟩
    rcases hmiss with ⟨v, hv⟩ | ⟨e, he⟩
    · exact ⟨_, hcell 0 zero_le_one v hv,
        .inl (mem_iUnion.2 ⟨⟨v, hv⟩, map_zero_mem_closedCell 0 v⟩)⟩
    · exact ⟨_, hcell 1 le_rfl e he,
        .inr (mem_iUnion.2 ⟨⟨e, he⟩, map_zero_mem_closedCell 1 e⟩)⟩
  obtain ⟨x, -, hxF, hxG⟩ :=
    isPreconnected_closed_iff.1 hKpc _ _ F.closed hGc hKsub hKF hKG
  exact hdisj.ne_of_mem hxF hxG rfl

/-! ### The vertex+edge step -/

theorem injOn_map_one (e : cell C 1)
    (hne : map 1 e (fun _ ↦ (-1 : ℝ)) ≠ map 1 e (fun _ ↦ (1 : ℝ))) :
    InjOn (map 1 e) (closedBall 0 1) := by
  intro y hy z hz hyz
  have hdis (w : Fin 1 → ℝ) (hw : ‖w‖ < 1) (w' : Fin 1 → ℝ) (hw' : ‖w'‖ = 1) :
      map 1 e w ≠ map 1 e w' := fun h ↦
    TauCeti.notMem_skeletonLT_of_mem_openCell 1 ⟨w, mem_ball_zero_iff.2 hw, rfl⟩
      (h ▸ cellFrontier_subset_skeletonLT 1 e ⟨w', mem_sphere_zero_iff_norm.2 hw', rfl⟩)
  have hpt (w : Fin 1 → ℝ) (hw : ‖w‖ = 1) :
      w = (fun _ ↦ (-1 : ℝ)) ∨ w = fun _ ↦ (1 : ℝ) := by
    have hw' : w = fun _ ↦ w 0 := funext fun k ↦ by fin_cases k; rfl
    rw [hw', pi_norm_const, Real.norm_eq_abs] at hw
    rcases abs_eq zero_le_one |>.1 hw with h | h
    · right; rw [hw', h]
    · left; rw [hw', h]
  rcases lt_or_eq_of_le (mem_closedBall_zero_iff.1 hy) with hy' | hy' <;>
    rcases lt_or_eq_of_le (mem_closedBall_zero_iff.1 hz) with hz' | hz'
  · exact ((TauCeti.map_eq_map_iff hy' hz').1 hyz).2
  · exact absurd hyz (hdis y hy' z hz')
  · exact absurd hyz.symm (hdis z hz' y hy')
  · rcases hpt y hy' with rfl | rfl <;> rcases hpt z hz' with rfl | rfl
    · rfl
    · exact absurd hyz hne
    · exact absurd hyz.symm hne
    · rfl

end Topology.RelCWComplex.Subcomplex
