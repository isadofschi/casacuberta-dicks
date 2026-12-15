/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Reduction.DefsLemma37
import CDCompact.Shared.AlgebraicTopology.GCW.FixedSubcomplex
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge
import CDCompact.CD.Reduction.Lemma37Assembly

/-!
# Bridges for [SC25, Lemma 3.7]

* `fixedVertexOfNonempty`: a nonempty fixed set `C^H` of an admissible
  action contains a vertex fixed by `H`.  The fixed set is the subcomplex `fixedSubcomplex`; a
  nonempty CW complex has a `0`-cell (`CDCompact.Smith.nonempty_iff_cell_zero`), and a `0`-cell of
  the fixed subcomplex is a `0`-cell of `C` fixed pointwise by `H`.

## Source

CW-to-graph bridges used to apply the argument of [SC25, Lemma 3.7] to CW complexes. They are
standard facts.
-/

open Set Topology Topology.RelCWComplex TauCeti

namespace CDCompact

/-- **A nonempty fixed set contains a fixed vertex**. -/
theorem fixedVertexOfNonempty :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C], IsAdmissibleAction G C →
      ∀ H : Subgroup G, (fixedSet H C).Nonempty →
        ∃ i : cell C 0, ∀ h ∈ H, h • cellVertex C i = cellVertex C i := by
  intro G _ _ X _ _ C _ _ _ hadm H hne
  let E := fixedSubcomplex hadm H
  have hE : (E : Set X).Nonempty := hne
  obtain ⟨⟨i, hi⟩⟩ := (Smith.nonempty_iff_cell_zero (Y := (E : Set X))).1 hE
  refine ⟨i, fun h hh => ?_⟩
  have hv : ((cellVertex C i : C) : X) ∈ openCell 0 i := by
    rw [openCell_zero_eq_singleton]; rfl
  exact hi h hh _ hv

/-! ### Fixed edge paths -/

section EdgePaths

variable {G : Type} [Group G] {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}
  [CWComplex C] [MulAction G C] {hadm : IsAdmissibleAction G C}

omit [T2Space X] in
lemma cellVertex_mem_openCell (i : cell C 0) : ((cellVertex C i : C) : X) ∈ openCell 0 i := by
  rw [openCell_zero_eq_singleton]; rfl

omit [T2Space X] in
lemma cellVertex_injective : Function.Injective (cellVertex C) := by
  intro i j h
  have h' : (⟨0, i⟩ : Σ n, cell C n) = ⟨0, j⟩ :=
    eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr
      ⟨_, cellVertex_mem_openCell i, h ▸ cellVertex_mem_openCell j⟩)
  exact eq_of_heq (Sigma.mk.inj h').2

omit [T2Space X] in
lemma cellVertex_not_mem_openCell_one (i : cell C 0) (j : cell C 1) :
    ((cellVertex C i : C) : X) ∉ openCell 1 j := by
  intro h
  have h' : (⟨0, i⟩ : Σ n, cell C n) = ⟨1, j⟩ :=
    eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨_, cellVertex_mem_openCell i, h⟩)
  exact absurd (congrArg Sigma.fst h') (by simp)

/-- The vertex of a `0`-cell, as an element of `vertices hadm`. -/
def vtx (hadm : IsAdmissibleAction G C) (i : cell C 0) : vertices hadm :=
  ⟨cellVertex C i, i, rfl⟩

variable (M : OneSkeletonModel hadm)

omit [T2Space X] in
/-- A vertex in the closed `1`-cell of an edge is one of its endpoints. -/
lemma cellVertex_mem_closedCell {ε : M.E} {i : cell C 0}
    (h : ((cellVertex C i : C) : X) ∈ closedCell 1 (M.cellOf ε)) :
    vtx hadm i = M.s ε ∨ vtx hadm i = M.t ε := by
  rw [← cellFrontier_union_openCell_eq_closedCell] at h
  rcases h with h | h
  · rw [M.cellFrontier_eq] at h
    rcases h with h | h
    · exact Or.inl (Subtype.ext (Subtype.ext h))
    · exact Or.inr (Subtype.ext (Subtype.ext h))
  · exact absurd h (cellVertex_not_mem_openCell_one i _)

lemma closedCell_one_injective {i j : cell C 1} (M : OneSkeletonModel hadm)
    (h : closedCell 1 i = closedCell 1 j) : i = j := by
  obtain ⟨ε, rfl⟩ := M.cellOf_bijective.2 j
  obtain ⟨x, hx⟩ := Smith.ocell_nonempty (C := C) 1 i
  have hx' : (x : X) ∈ closedCell 1 (M.cellOf ε) := h ▸ openCell_subset_closedCell 1 i hx
  rw [← cellFrontier_union_openCell_eq_closedCell] at hx'
  rcases hx' with hx' | hx'
  · exfalso
    rw [M.cellFrontier_eq] at hx'
    have : ∃ k : cell C 0, (x : X) = cellVertex C k := by
      rcases hx' with hx' | hx'
      · obtain ⟨k, hk⟩ := (M.s ε).2; exact ⟨k, hx'.trans (congrArg Subtype.val hk)⟩
      · obtain ⟨k, hk⟩ := (M.t ε).2; exact ⟨k, hx'.trans (congrArg Subtype.val hk)⟩
    obtain ⟨k, hk⟩ := this
    exact cellVertex_not_mem_openCell_one k i (hk ▸ hx)
  · have h' : (⟨1, i⟩ : Σ n, cell C n) = ⟨1, M.cellOf ε⟩ :=
      eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨_, hx, hx'⟩)
    exact eq_of_heq (Sigma.mk.inj h').2

/-- The closed `1`-cell of an edge as a subcomplex: the cells whose open cell it contains. -/
def edgeSubcomplex (ε : M.E) : CWComplex.Subcomplex C :=
  CWComplex.Subcomplex.mk' C (closedCell 1 (M.cellOf ε))
    (fun n => {i | openCell n i ⊆ closedCell 1 (M.cellOf ε)})
    (fun n i => by
      rw [← closure_openCell_eq_closedCell]
      exact closure_minimal i.2 isClosed_closedCell)
    (by
      apply subset_antisymm
      · exact iUnion_subset fun n => iUnion_subset fun i => i.2
      · intro x hx
        have hx' := hx
        rw [← cellFrontier_union_openCell_eq_closedCell] at hx'
        simp only [mem_iUnion]
        rcases hx' with hx' | hx'
        · rw [M.cellFrontier_eq] at hx'
          have : ∃ k : cell C 0, x = cellVertex C k := by
            rcases hx' with hx' | hx'
            · obtain ⟨k, hk⟩ := (M.s ε).2; exact ⟨k, hx'.trans (congrArg Subtype.val hk)⟩
            · obtain ⟨k, hk⟩ := (M.t ε).2; exact ⟨k, hx'.trans (congrArg Subtype.val hk)⟩
          obtain ⟨k, rfl⟩ := this
          refine ⟨0, ⟨k, ?_⟩, cellVertex_mem_openCell k⟩
          intro y hy
          rw [openCell_zero_eq_singleton] at hy
          rw [hy]
          exact hx
        · exact ⟨1, ⟨M.cellOf ε, openCell_subset_closedCell 1 _⟩, hx'⟩)

/-- The boundary of an edge is supported on its endpoints. -/
lemma support_boundary_edge (ε : M.E) {i : cell C 0}
    (hi : i ∈ (cellularBoundaryColumn C ℤ 0 (M.cellOf ε)).support) :
    vtx hadm i = M.s ε ∨ vtx hadm i = M.t ε := by
  have hsub := Smith.support_cellularBoundaryColumn_subset ℤ (edgeSubcomplex M ε) 0
    (j := M.cellOf ε) (show openCell 1 _ ⊆ _ from openCell_subset_closedCell 1 _)
  have hi' : openCell 0 i ⊆ closedCell 1 (M.cellOf ε) := hsub (Finset.mem_coe.2 hi)
  exact cellVertex_mem_closedCell M (hi' (cellVertex_mem_openCell i))

omit [T2Space X] in
lemma vtx_surj (x : vertices hadm) : ∃ i, vtx hadm i = x := by
  obtain ⟨k, hk⟩ := x.2
  exact ⟨k, Subtype.ext hk.symm⟩

/-- An indicator functional that is constant on the endpoints of an edge kills its boundary. -/
lemma lc_boundary_edge (ε : M.E) (R : Set (cell C 0)) [DecidablePred (· ∈ R)]
    (hR : ∀ i j, vtx hadm i = M.s ε → vtx hadm j = M.t ε → (i ∈ R ↔ j ∈ R)) :
    Finsupp.linearCombination ℤ (fun i => if i ∈ R then (1 : ℤ) else 0)
      (cellularBoundaryColumn C ℤ 0 (M.cellOf ε)) = 0 := by
  obtain ⟨iS, hS⟩ := vtx_surj (M.s ε)
  obtain ⟨iT, hT⟩ := vtx_surj (M.t ε)
  have hinj : Function.Injective (vtx hadm) := fun a b h =>
    cellVertex_injective (congrArg Subtype.val h)
  have hsupp : ∀ i ∈ (cellularBoundaryColumn C ℤ 0 (M.cellOf ε)).support, i = iS ∨ i = iT := by
    intro i hi
    rcases support_boundary_edge M ε hi with h | h
    · exact Or.inl (hinj (h.trans hS.symm))
    · exact Or.inr (hinj (h.trans hT.symm))
  have hsum := Smith.sum_cellularBoundaryColumn_zero ℤ (Y := C) (M.cellOf ε)
  rw [Finsupp.linearCombination_apply]
  by_cases hSR : iS ∈ R
  · have hTR : iT ∈ R := (hR iS iT hS hT).1 hSR
    rw [← hsum]
    refine Finset.sum_congr rfl fun i hi => ?_
    have : i ∈ R := by rcases hsupp i hi with rfl | rfl <;> assumption
    simp [this]
  · have hTR : iT ∉ R := fun h => hSR ((hR iS iT hS hT).2 h)
    refine Finset.sum_eq_zero fun i hi => ?_
    have : i ∉ R := by rcases hsupp i hi with rfl | rfl <;> assumption
    simp [this]

/-- An edge whose `1`-cell is fixed pointwise by `H` is fixed by `H`. -/
lemma edge_fixed {ε : M.E} {H : Subgroup G} (hε : M.cellOf ε ∈ fixedCells (C := C) H 1)
    {h : G} (hh : h ∈ H) : h • ε = ε := by
  apply M.cellOf_bijective.1
  apply closedCell_one_injective M
  rw [M.smul_closedCell]
  ext x
  constructor
  · rintro ⟨y, ⟨z, hz, rfl⟩, rfl⟩
    obtain ⟨z', hz', hzz⟩ := closedCell_subset_fixedSet hadm H hε hz
    have : z' = z := Subtype.ext hzz
    subst this
    change ((h • z' : C) : X) ∈ _
    rw [hz' h hh]; exact hz
  · intro hx
    have hxC := closedCell_subset_complex 1 _ hx
    obtain ⟨z', hz', hzz⟩ := closedCell_subset_fixedSet hadm H hε hx
    have : z' = ⟨x, hxC⟩ := Subtype.ext hzz
    refine ⟨⟨x, hxC⟩, ⟨⟨x, hxC⟩, hx, ?_⟩, rfl⟩
    rw [← this]; exact hz' h hh

end EdgePaths

/-- **An acyclic fixed subcomplex has a connected 1-skeleton**.
Exactness of the augmented cellular chains of `C^H` in degree `0` writes `u - v` as a boundary of
fixed `1`-cells; the indicator of the vertices reachable from `u` kills every such boundary. -/
theorem fixedEdgePaths :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C)
      (M : OneSkeletonModel hadm) (H : Subgroup G) (u v : vertices hadm),
      H ≤ MulAction.stabilizer G u → H ≤ MulAction.stabilizer G v → IsAcyclic (fixedSet H C) →
      Relation.ReflTransGen (IncomparableStabilizers.Adj M.s M.t H) u v := by
  classical
  intro G _ _ X _ _ C _ _ _ hadm M H u v hu hv hac
  obtain ⟨iu, rfl⟩ := vtx_surj u
  obtain ⟨iv, rfl⟩ := vtx_surj v
  let R : Set (cell C 0) :=
    {i | Relation.ReflTransGen (IncomparableStabilizers.Adj M.s M.t H) (vtx hadm iu) (vtx hadm i)}
  have hfix : ∀ i, H ≤ MulAction.stabilizer G (vtx hadm i) → i ∈ fixedCells (C := C) H 0 :=
    fun i hi => mem_fixedCells_of_mem hadm H (cellVertex_mem_openCell i)
      (fun h hh => congrArg Subtype.val (MulAction.mem_stabilizer_iff.1 (hi hh)))
  let Y := fixedSubcomplex hadm H
  have hiuY : iu ∈ Y.I 0 := hfix iu hu
  have hivY : iv ∈ Y.I 0 := hfix iv hv
  have hne : Nonempty (cell (Y : Set X) 0) := ⟨⟨iu, hiuY⟩⟩
  have hex := (Smith.exactAt_cd_one_iff ℤ hne).2 (hac.2 0)
  let z : cell (Y : Set X) 0 →₀ ℤ :=
    Finsupp.single ⟨iu, hiuY⟩ 1 - Finsupp.single ⟨iv, hivY⟩ 1
  have hz : Smith.cd (Y : Set X) ℤ 1 z = 0 := by
    rw [map_sub, Smith.cd_one_single, Smith.cd_one_single, sub_self]
  obtain ⟨w, -, hw⟩ := hex z Submodule.mem_top hz
  let ind : cell C 0 → ℤ := fun i => if i ∈ R then 1 else 0
  let Λ : (cell (Y : Set X) 0 →₀ ℤ) →ₗ[ℤ] ℤ :=
    (Finsupp.linearCombination ℤ ind) ∘ₗ
      (Finsupp.lmapDomain ℤ ℤ (fun i : cell (Y : Set X) 0 => (i.1 : cell C 0)))
  have hcol : ∀ e : cell (Y : Set X) 1, Λ (cellularBoundaryColumn (Y : Set X) ℤ 0 e) = 0 := by
    intro e
    change Finsupp.linearCombination ℤ ind
      (Finsupp.mapDomain Subtype.val (cellularBoundaryColumn (Y : Set X) ℤ 0 e)) = 0
    rw [← Smith.cellularBoundaryColumn_subcomplex ℤ Y 0 e]
    obtain ⟨ε, hε⟩ := M.cellOf_bijective.2 e.1
    have he : M.cellOf ε ∈ fixedCells (C := C) H 1 := hε ▸ e.2
    rw [← hε]
    refine lc_boundary_edge M ε R fun i j hi hj => ⟨fun hiR => ?_, fun hjR => ?_⟩
    · exact hiR.tail ⟨ε, fun h hh => edge_fixed M he hh, Or.inl ⟨hi.symm, hj.symm⟩⟩
    · exact hjR.tail ⟨ε, fun h hh => edge_fixed M he hh, Or.inr ⟨hi.symm, hj.symm⟩⟩
  have h1 : Λ (Smith.cd (Y : Set X) ℤ 2 w) = 0 := by
    change Λ (Finsupp.linearCombination ℤ (cellularBoundaryColumn (Y : Set X) ℤ 0) w) = 0
    rw [Finsupp.linearCombination_apply, map_finsuppSum]
    exact Finset.sum_eq_zero fun e _ => by dsimp only; rw [map_smul, hcol, smul_zero]
  have huR : iu ∈ R := Relation.ReflTransGen.refl
  rw [hw] at h1
  simp only [z, Λ, map_sub, LinearMap.comp_apply, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single, Finsupp.linearCombination_single, ind, huR, ite_true,
    smul_eq_mul, mul_one] at h1
  by_contra hvR
  have : iv ∉ R := hvR
  simp [this] at h1


/-! ### The forest criterion -/

section Forest

variable {G : Type} [Group G] {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}
  [CWComplex C] [MulAction G C] {hadm : IsAdmissibleAction G C} (M : OneSkeletonModel hadm)

/-- The model with the endpoints swapped. -/
def OneSkeletonModel.reverse : OneSkeletonModel hadm where
  E := M.E
  act := M.act
  s := M.t
  t := M.s
  s_smul := M.t_smul
  t_smul := M.s_smul
  cellOf := M.cellOf
  cellOf_bijective := M.cellOf_bijective
  cellFrontier_eq e := by rw [M.cellFrontier_eq, Set.pair_comm]
  smul_closedCell := M.smul_closedCell

omit [T2Space X] in
/-- A point of a closed edge lies in its open cell or is one of its endpoints. -/
lemma mem_closedCell_edge {ε : M.E} {x : X} (hx : x ∈ closedCell 1 (M.cellOf ε)) :
    x ∈ openCell 1 (M.cellOf ε) ∨
      ∃ k : cell C 0, x = cellVertex C k ∧ (vtx hadm k = M.s ε ∨ vtx hadm k = M.t ε) := by
  rw [← cellFrontier_union_openCell_eq_closedCell] at hx
  rcases hx with hx | hx
  · right
    rw [M.cellFrontier_eq] at hx
    rcases hx with hx | hx
    · obtain ⟨k, hk⟩ := vtx_surj (M.s ε)
      exact ⟨k, hx.trans (by rw [← hk]; rfl), Or.inl hk⟩
    · obtain ⟨k, hk⟩ := vtx_surj (M.t ε)
      exact ⟨k, hx.trans (by rw [← hk]; rfl), Or.inr hk⟩
  · exact Or.inl hx

omit [T2Space X] in
/-- A cell whose open cell meets a closed edge is the edge or one of its endpoints. -/
lemma cell_of_mem_closedCell_edge {ε : M.E} {n : ℕ} {f : cell C n} {x : X}
    (hxf : x ∈ openCell n f) (hx : x ∈ closedCell 1 (M.cellOf ε)) :
    (⟨n, f⟩ : Σ n, cell C n) = ⟨1, M.cellOf ε⟩ ∨
      ∃ k : cell C 0, (⟨n, f⟩ : Σ n, cell C n) = ⟨0, k⟩ ∧
        (vtx hadm k = M.s ε ∨ vtx hadm k = M.t ε) := by
  rcases mem_closedCell_edge M hx with hx | ⟨k, rfl, hk⟩
  · exact Or.inl (eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr ⟨_, hxf, hx⟩))
  · exact Or.inr ⟨k, eq_of_not_disjoint_openCell (Set.not_disjoint_iff.mpr
      ⟨_, hxf, cellVertex_mem_openCell k⟩), hk⟩

/-- **The boundary of an arc.** If the endpoints of an edge are distinct, its cellular boundary has
a nonzero coefficient at the source.  The closed edge is path connected, so the degree-`0`
exactness of its cellular chains writes `s - t` as a multiple of the boundary of the edge. -/
lemma boundary_edge_ne_zero (ε : M.E) (hst : M.s ε ≠ M.t ε) {i : cell C 0}
    (hi : vtx hadm i = M.s ε) : cellularBoundaryColumn C ℤ 0 (M.cellOf ε) i ≠ 0 := by
  classical
  intro h0
  obtain ⟨j, hj⟩ := vtx_surj (M.t ε)
  have hij : i ≠ j := fun h => hst (hi ▸ hj ▸ h ▸ rfl)
  let E := edgeSubcomplex M ε
  have hmem : ∀ k : cell C 0, (vtx hadm k = M.s ε ∨ vtx hadm k = M.t ε) → k ∈ E.I 0 := by
    intro k hk y hy
    rw [openCell_zero_eq_singleton] at hy
    rw [hy]
    have : ((cellVertex C k : C) : X) ∈ cellFrontier 1 (M.cellOf ε) := by
      rw [M.cellFrontier_eq]
      rcases hk with hk | hk
      · exact Or.inl (by rw [← hk]; rfl)
      · exact Or.inr (by rw [← hk]; rfl)
    exact cellFrontier_subset_closedCell 1 _ this
  have hiE := hmem i (Or.inl hi)
  have hjE := hmem j (Or.inr hj)
  have hone : ∀ f : cell (E : Set X) 1, f.1 = M.cellOf ε := by
    intro f
    obtain ⟨x, hx⟩ := Smith.ocell_nonempty (C := C) 1 f.1
    rcases cell_of_mem_closedCell_edge M hx (f.2 hx) with h | ⟨k, h, -⟩
    · exact eq_of_heq (Sigma.mk.inj h).2
    · exact absurd (congrArg Sigma.fst h) (by simp)
  have hpc : PathConnectedSpace (E : Set X) := by
    rw [← isPathConnected_iff_pathConnectedSpace]
    exact ((convex_closedBall (0 : Fin 1 → ℝ) 1).isPathConnected
      (Metric.nonempty_closedBall.2 zero_le_one)).image' (continuousOn 1 (M.cellOf ε))
  have hne : Nonempty (cell (E : Set X) 0) := ⟨⟨i, hiE⟩⟩
  have hex := (Smith.exactAt_cd_one_iff ℤ hne).2
    (ModuleCat.subsingleton_of_isZero
      (isZero_reducedSingularHomologyFunctor_zero (ModuleCat.of ℤ ℤ) (TopCat.of (E : Set X))))
  let z : cell (E : Set X) 0 →₀ ℤ :=
    Finsupp.single ⟨i, hiE⟩ 1 - Finsupp.single ⟨j, hjE⟩ 1
  have hz : Smith.cd (E : Set X) ℤ 1 z = 0 := by
    rw [map_sub, Smith.cd_one_single, Smith.cd_one_single, sub_self]
  obtain ⟨w, -, hw⟩ := hex z Submodule.mem_top hz
  let Λ : (cell (E : Set X) 0 →₀ ℤ) →ₗ[ℤ] ℤ :=
    (Finsupp.lapply i) ∘ₗ
      (Finsupp.lmapDomain ℤ ℤ (fun k : cell (E : Set X) 0 => (k.1 : cell C 0)))
  have h1 : Λ (Smith.cd (E : Set X) ℤ 2 w) = 0 := by
    change Λ (Finsupp.linearCombination ℤ (cellularBoundaryColumn (E : Set X) ℤ 0) w) = 0
    rw [Finsupp.linearCombination_apply, map_finsuppSum]
    refine Finset.sum_eq_zero fun f _ => ?_
    dsimp only
    rw [map_smul]
    change w f • (Finsupp.mapDomain Subtype.val (cellularBoundaryColumn (E : Set X) ℤ 0 f)) i = 0
    rw [← Smith.cellularBoundaryColumn_subcomplex ℤ E 0 f, hone f, h0, smul_zero]
  rw [hw] at h1
  simp only [z, Λ, map_sub, LinearMap.comp_apply, Finsupp.lmapDomain_apply,
    Finsupp.mapDomain_single, Finsupp.lapply_apply, Finsupp.single_eq_same] at h1
  simp [hij.symm] at h1

omit [T2Space X] in
/-- The orbit of a closed edge is the union of the closed edges of its translates. -/
lemma orbitSet_closedCell (ε : M.E) :
    orbitSet G C (closedCell 1 (M.cellOf ε)) = ⋃ g : G, closedCell 1 (M.cellOf (g • ε)) := by
  simp only [orbitSet, M.smul_closedCell]

variable [Finite G]

/-- The forest criterion, when `G_e = G_s`. -/
lemma isForest_of_stab_eq_s (ε : M.E) (hdist : ¬ ∃ g : G, g • M.s ε = M.t ε)
    (hstab : MulAction.stabilizer G ε = MulAction.stabilizer G (M.s ε)) :
    IsForest (orbitSet G C (closedCell 1 (M.cellOf ε))) := by
  classical
  set O := orbitSet G C (closedCell 1 (M.cellOf ε)) with hO
  have hO' : O = ⋃ g : G, closedCell 1 (M.cellOf (g • ε)) := orbitSet_closedCell M ε
  have hOcl : IsClosed O := hO' ▸ isClosed_iUnion_of_finite fun g => isClosed_closedCell
  let F : CWComplex.Subcomplex C :=
    CWComplex.Subcomplex.mk' C O (fun n => {i | openCell n i ⊆ O})
      (fun n i => by
        rw [← closure_openCell_eq_closedCell]
        exact closure_minimal i.2 hOcl)
      (by
        apply subset_antisymm
        · exact iUnion_subset fun n => iUnion_subset fun i => i.2
        · intro x hx
          have hx' := hx
          rw [hO', mem_iUnion] at hx'
          obtain ⟨g, hg⟩ := hx'
          simp only [mem_iUnion]
          rcases mem_closedCell_edge M hg with h | ⟨k, rfl, -⟩
          · exact ⟨1, ⟨M.cellOf (g • ε), fun y hy => hO' ▸ mem_iUnion.2
              ⟨g, openCell_subset_closedCell 1 _ hy⟩⟩, h⟩
          · refine ⟨0, ⟨k, fun y hy => ?_⟩, cellVertex_mem_openCell k⟩
            rw [openCell_zero_eq_singleton] at hy
            rw [hy]; exact hx)
  -- the cells of `F`
  have hcell : ∀ {n : ℕ} (f : cell C n), f ∈ F.I n →
      (∃ g : G, (⟨n, f⟩ : Σ n, cell C n) = ⟨1, M.cellOf (g • ε)⟩) ∨
        ∃ k : cell C 0, (⟨n, f⟩ : Σ n, cell C n) = ⟨0, k⟩ := by
    intro n f hf
    obtain ⟨x, hx⟩ := Smith.ocell_nonempty (C := C) n f
    have hxO : (x : X) ∈ O := hf hx
    rw [hO', mem_iUnion] at hxO
    obtain ⟨g, hg⟩ := hxO
    rcases cell_of_mem_closedCell_edge M hx hg with h | ⟨k, h, -⟩
    · exact Or.inl ⟨g, h⟩
    · exact Or.inr ⟨k, h⟩
  have hno2 : IsEmpty (cell (F : Set X) 2) := by
    refine ⟨fun f => ?_⟩
    rcases hcell f.1 f.2 with ⟨g, h⟩ | ⟨k, h⟩ <;>
      exact absurd (congrArg Sigma.fst h) (by simp)
  have hedge : ∀ f : cell (F : Set X) 1, ∃ g : G, f.1 = M.cellOf (g • ε) := by
    intro f
    rcases hcell f.1 f.2 with ⟨g, h⟩ | ⟨k, h⟩
    · exact ⟨g, eq_of_heq (Sigma.mk.inj h).2⟩
    · exact absurd (congrArg Sigma.fst h) (by simp)
  -- endpoints of translates
  have hst : ∀ g : G, M.s (g • ε) ≠ M.t (g • ε) := by
    intro g h
    rw [M.s_smul, M.t_smul] at h
    exact hdist ⟨1, by rw [one_smul]; exact smul_left_cancel g h⟩
  -- the source of a translate touches only that translate
  have honly : ∀ (g g' : G) (k : cell C 0), vtx hadm k = M.s (g • ε) →
      (vtx hadm k = M.s (g' • ε) ∨ vtx hadm k = M.t (g' • ε)) → g • ε = g' • ε := by
    intro g g' k hk h
    rw [hk, M.s_smul, M.s_smul, M.t_smul] at h
    rcases h with h | h
    · have : g'⁻¹ * g ∈ MulAction.stabilizer G (M.s ε) := by
        rw [MulAction.mem_stabilizer_iff, mul_smul, h, inv_smul_smul]
      rw [← hstab, MulAction.mem_stabilizer_iff, mul_smul, inv_smul_eq_iff] at this
      exact this
    · exact absurd ⟨g'⁻¹ * g, by rw [mul_smul, h, inv_smul_smul]⟩ hdist
  have hexact : Smith.ExactAt (C := fun m => Smith.cS (F : Set X) m →₀ ℤ) (Smith.cd (F : Set X) ℤ)
      (fun _ => ⊤) 2 := by
    intro z _ hz
    refine ⟨0, Submodule.zero_mem _, ?_⟩
    rw [map_zero]
    ext f
    obtain ⟨g, hg⟩ := hedge f
    obtain ⟨k, hk⟩ := vtx_surj (M.s (g • ε))
    let Λ : (cell (F : Set X) 0 →₀ ℤ) →ₗ[ℤ] ℤ :=
      (Finsupp.lapply k) ∘ₗ
        (Finsupp.lmapDomain ℤ ℤ (fun k : cell (F : Set X) 0 => (k.1 : cell C 0)))
    have hcol : ∀ f' : cell (F : Set X) 1,
        Λ (cellularBoundaryColumn (F : Set X) ℤ 0 f') =
          cellularBoundaryColumn C ℤ 0 f'.1 k := by
      intro f'
      change (Finsupp.mapDomain Subtype.val (cellularBoundaryColumn (F : Set X) ℤ 0 f')) k = _
      rw [← Smith.cellularBoundaryColumn_subcomplex ℤ F 0 f']
    have hother : ∀ f' : cell (F : Set X) 1, f' ≠ f →
        cellularBoundaryColumn C ℤ 0 f'.1 k = 0 := by
      intro f' hf'
      obtain ⟨g', hg'⟩ := hedge f'
      by_contra hne
      have hsupp : k ∈ (cellularBoundaryColumn C ℤ 0 (M.cellOf (g' • ε))).support := by
        rw [← hg']; exact Finsupp.mem_support_iff.2 hne
      have := honly g g' k hk (support_boundary_edge M _ hsupp)
      exact hf' (Subtype.ext (by rw [hg', hg, this]))
    have h1 := congrArg Λ hz
    change Λ (Finsupp.linearCombination ℤ (cellularBoundaryColumn (F : Set X) ℤ 0) z) = Λ 0 at h1
    rw [Finsupp.linearCombination_apply, map_finsuppSum, map_zero] at h1
    rw [Finsupp.sum, Finset.sum_eq_single f] at h1
    · rw [map_smul, hcol, smul_eq_mul, hg] at h1
      have hne := boundary_edge_ne_zero M (g • ε) (hst g) hk
      exact ((mul_eq_zero.1 h1).resolve_right hne).symm
    · intro f' _ hf'
      rw [map_smul, hcol, hother f' hf', smul_zero]
    · intro hf
      rw [Finsupp.notMem_support_iff.1 hf, zero_smul, map_zero]
  exact (Smith.exactAt_cd_succ_iff_reduced ℤ 0 (Y := (F : Set X))).1 hexact

end Forest

/-- **The forest criterion**: if the endpoints of an edge lie in
distinct orbits and its stabilizer is that of an endpoint, then each vertex in the orbit of that
endpoint meets a single edge of the orbit, so the orbit has no `1`-cycles and `H₁` vanishes by the
cellular comparison. -/
theorem forestCriterion :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C)
      (M : OneSkeletonModel hadm) (e : M.E),
      (¬ ∃ g : G, g • M.s e = M.t e) →
      (MulAction.stabilizer G e = MulAction.stabilizer G (M.s e) ∨
        MulAction.stabilizer G e = MulAction.stabilizer G (M.t e)) →
      IsForest (orbitSet G C (closedCell 1 (M.cellOf e))) := by
  intro G _ _ X _ _ C _ _ _ hadm M e hdist hstab
  rcases hstab with h | h
  · exact isForest_of_stab_eq_s M e hdist h
  · refine isForest_of_stab_eq_s M.reverse e ?_ h
    rintro ⟨g, hg⟩
    exact hdist ⟨g⁻¹, by
      change g • M.t e = M.s e at hg
      rw [← hg, inv_smul_smul]⟩


end CDCompact
