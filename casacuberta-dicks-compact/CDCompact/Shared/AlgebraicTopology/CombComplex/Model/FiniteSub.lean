/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.Topology.CWComplex.Classical.CompactSupport
import CDCompact.Shared.AlgebraicTopology.CWComplex.Basic

/-!
# finite path-connected subcomplexes

In a path-connected CW complex `C`, every finite set of cells lies in a finite path-connected
subcomplex (`exists_finite_connected_subcomplex`). No dimension bound is needed.

Method. A set `J` of cells is *closed* (`CellClosed`) when the closed cell of each member lies in
the union of the open cells of `J` (`cellUnion J`); then `cellUnion J` is a subcomplex
(`subOf`). Every cell lies in a finite closed `J` with `cellUnion J` path connected
(`exists_closure`, induction on the dimension: the frontier is covered by finitely many lower
closed cells, by `CWComplex.cellFrontier_subset_finite_closedCell`; keep those that meet it). A
compact path-connected `K ⊆ C` meets finitely many open cells
(`TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact`); the union of their closures is a
finite closed `J` with `K ⊆ cellUnion J` path connected (`exists_closed_of_isCompact`). For the
main statement take for `K` the union of paths from a base point to a point of each given cell.
-/

open Set Topology Topology.RelCWComplex

noncomputable section

namespace CDCompact.Bridge

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]

/-- The union of the open cells of a set of cells. -/
def cellUnion (J : Set (Σ n, cell C n)) : Set X := ⋃ d ∈ J, openCell d.1 d.2

/-- A set of cells is closed: every closed cell of a member lies in the union of its open cells. -/
def CellClosed (J : Set (Σ n, cell C n)) : Prop :=
  ∀ d ∈ J, closedCell d.1 d.2 ⊆ cellUnion J

lemma openCell_subset_cellUnion {J : Set (Σ n, cell C n)} {d : Σ n, cell C n} (hd : d ∈ J) :
    openCell d.1 d.2 ⊆ cellUnion J :=
  subset_biUnion_of_mem (u := fun d : Σ n, cell C n => openCell d.1 d.2) hd

lemma cellUnion_mono {J J' : Set (Σ n, cell C n)} (h : J ⊆ J') : cellUnion J ⊆ cellUnion J' :=
  biUnion_subset_biUnion_left h

lemma closedCell_subset_cellUnion {J : Set (Σ n, cell C n)} (hJ : CellClosed J)
    {d : Σ n, cell C n} (hd : d ∈ J) : closedCell d.1 d.2 ⊆ cellUnion J := hJ d hd

lemma mem_cellUnion {J : Set (Σ n, cell C n)} {x : X} :
    x ∈ cellUnion J ↔ ∃ d ∈ J, x ∈ openCell d.1 d.2 := by
  simp only [cellUnion, mem_iUnion, exists_prop]

/-- The subcomplex of a closed set of cells. -/
def subOf (J : Set (Σ n, cell C n)) (hJ : CellClosed J) : CWComplex.Subcomplex C :=
  CWComplex.Subcomplex.mk' C (cellUnion J) (fun n => {i | (⟨n, i⟩ : Σ n, cell C n) ∈ J})
    (fun n i => hJ ⟨n, i⟩ i.2)
    (by
      apply Subset.antisymm
      · exact iUnion_subset fun n => iUnion_subset fun j => openCell_subset_cellUnion j.2
      · intro x hx
        obtain ⟨d, hd, hx⟩ := mem_cellUnion.mp hx
        exact mem_iUnion.mpr ⟨d.1, mem_iUnion.mpr ⟨⟨d.2, hd⟩, hx⟩⟩)

@[simp] lemma coe_subOf (J : Set (Σ n, cell C n)) (hJ : CellClosed J) :
    (subOf J hJ : Set X) = cellUnion J := rfl

@[simp] lemma subOf_I (J : Set (Σ n, cell C n)) (hJ : CellClosed J) (n : ℕ) :
    (subOf J hJ).I n = {i | (⟨n, i⟩ : Σ n, cell C n) ∈ J} := rfl

/-! ### Path connectivity helpers -/

omit [T2Space X] in
/-- A path-connected set together with path-connected sets meeting it is path connected. -/
lemma isPathConnected_union_iUnion {K : Set X} (hK : IsPathConnected K) {ι : Type*}
    (U : ι → Set X) (hU : ∀ i, IsPathConnected (U i)) (hmeet : ∀ i, (U i ∩ K).Nonempty) :
    IsPathConnected (K ∪ ⋃ i, U i) := by
  obtain ⟨x, hx, hxK⟩ := hK
  refine ⟨x, Or.inl hx, fun {y} hy => ?_⟩
  rcases hy with hy | hy
  · exact (hxK hy).mono subset_union_left
  · obtain ⟨i, hi⟩ := mem_iUnion.mp hy
    obtain ⟨k, hkU, hkK⟩ := hmeet i
    have h1 : JoinedIn (K ∪ ⋃ i, U i) x k := (hxK hkK).mono subset_union_left
    have h2 : JoinedIn (K ∪ ⋃ i, U i) k y :=
      ((hU i).joinedIn k hkU y hi).mono
        (subset_union_of_subset_right (subset_iUnion U i) K)
    exact h1.trans h2

/-! ### Closures of single cells -/

/-- **Every cell lies in a finite closed set of cells with path-connected union.** -/
theorem exists_closure (n : ℕ) (i : cell C n) :
    ∃ J : Set (Σ n, cell C n), J.Finite ∧ (⟨n, i⟩ : Σ n, cell C n) ∈ J ∧ CellClosed J ∧
      IsPathConnected (cellUnion J) := by
  induction n using Nat.strong_induction_on with
  | _ n ih =>
  obtain ⟨I, hI⟩ := CWComplex.cellFrontier_subset_finite_closedCell n i
  let T : Set (Σ m, cell C m) := {d | d.1 < n ∧ d.2 ∈ I d.1 ∧
    (closedCell d.1 d.2 ∩ cellFrontier n i).Nonempty}
  have hT : T.Finite := by
    refine ((Set.finite_Iio n).biUnion fun m _ => (I m).finite_toSet.image (Sigma.mk m)).subset ?_
    intro d hd
    exact mem_iUnion₂.mpr ⟨d.1, hd.1, d.2, hd.2.1, rfl⟩
  have : Finite T := hT.to_subtype
  choose J hJfin hJmem hJcl hJpc using fun t : T => ih t.1.1 t.2.1 t.1.2
  let Jt : Set (Σ m, cell C m) := {⟨n, i⟩} ∪ ⋃ t : T, J t
  have hA : ∀ t : T, cellUnion (J t) ⊆ cellUnion Jt := fun t =>
    cellUnion_mono (subset_union_of_subset_right (subset_iUnion J t) _)
  have hB : closedCell n i ⊆ cellUnion Jt := by
    rw [← cellFrontier_union_openCell_eq_closedCell]
    refine union_subset ?_ (openCell_subset_cellUnion (J := Jt) (d := ⟨n, i⟩) (Or.inl rfl))
    intro x hx
    have := hI hx
    simp only [mem_iUnion, exists_prop] at this
    obtain ⟨m, hm, j, hj, hxj⟩ := this
    let t : T := ⟨⟨m, j⟩, hm, hj, x, hxj, hx⟩
    exact hA t (hJcl t _ (hJmem t) hxj)
  have hcl : CellClosed Jt := by
    intro d hd
    rcases hd with hd | hd
    · rw [mem_singleton_iff] at hd
      subst hd
      exact hB
    · obtain ⟨t, ht⟩ := mem_iUnion.mp hd
      exact (hJcl t d ht).trans (hA t)
  have heq : cellUnion Jt = closedCell n i ∪ ⋃ t : T, cellUnion (J t) := by
    apply Subset.antisymm
    · intro x hx
      obtain ⟨d, hd, hx⟩ := mem_cellUnion.mp hx
      rcases hd with hd | hd
      · rw [mem_singleton_iff] at hd
        subst hd
        exact Or.inl (openCell_subset_closedCell _ _ hx)
      · obtain ⟨t, ht⟩ := mem_iUnion.mp hd
        exact Or.inr (mem_iUnion.mpr ⟨t, openCell_subset_cellUnion ht hx⟩)
    · exact union_subset hB (iUnion_subset hA)
  refine ⟨Jt, (finite_singleton _).union (finite_iUnion hJfin), Or.inl rfl, hcl, ?_⟩
  rw [heq]
  refine isPathConnected_union_iUnion (isPathConnected_closedCell n i) _ hJpc fun t => ?_
  obtain ⟨y, hyt, hyf⟩ := t.2.2.2
  exact ⟨y, hJcl t _ (hJmem t) hyt, cellFrontier_subset_closedCell _ _ hyf⟩

/-! ### Compact sets -/

/-- **A compact path-connected subset of `C` lies in a finite closed set of cells with
path-connected union**, containing every cell it meets. -/
theorem exists_closed_of_isCompact {K : Set X} (hK : IsCompact K) (hKC : K ⊆ C)
    (hKp : IsPathConnected K) :
    ∃ J : Set (Σ n, cell C n), J.Finite ∧ CellClosed J ∧ K ⊆ cellUnion J ∧
      (∀ a : Σ n, cell C n, (K ∩ openCell a.1 a.2).Nonempty → a ∈ J) ∧
      IsPathConnected (cellUnion J) := by
  let A : Set (Σ n, cell C n) := {a | (K ∩ openCell a.1 a.2).Nonempty}
  have hAfin : A.Finite := TauCeti.finite_setOf_nonempty_inter_openCell_of_isCompact (C := C) hK
  have : Finite A := hAfin.to_subtype
  choose J hJfin hJmem hJcl hJpc using fun a : A => exists_closure a.1.1 a.1.2
  let Jt : Set (Σ n, cell C n) := ⋃ a : A, J a
  have hA : ∀ a : A, cellUnion (J a) ⊆ cellUnion Jt := fun a =>
    cellUnion_mono (subset_iUnion J a)
  have hcl : CellClosed Jt := by
    intro d hd
    obtain ⟨a, ha⟩ := mem_iUnion.mp hd
    exact (hJcl a d ha).trans (hA a)
  have hmemA : ∀ a : Σ n, cell C n, (K ∩ openCell a.1 a.2).Nonempty → a ∈ Jt :=
    fun a ha => mem_iUnion.mpr ⟨⟨a, ha⟩, hJmem ⟨a, ha⟩⟩
  have hKsub : K ⊆ cellUnion Jt := by
    intro x hx
    have hxC := hKC hx
    rw [← CWComplex.iUnion_openCell_eq_complex (C := C)] at hxC
    simp only [mem_iUnion] at hxC
    obtain ⟨n, j, hxj⟩ := hxC
    exact openCell_subset_cellUnion (hmemA ⟨n, j⟩ ⟨x, hx, hxj⟩) hxj
  have heq : cellUnion Jt = K ∪ ⋃ a : A, cellUnion (J a) := by
    apply Subset.antisymm
    · intro x hx
      obtain ⟨d, hd, hx⟩ := mem_cellUnion.mp hx
      obtain ⟨a, ha⟩ := mem_iUnion.mp hd
      exact Or.inr (mem_iUnion.mpr ⟨a, openCell_subset_cellUnion ha hx⟩)
    · exact union_subset hKsub (iUnion_subset hA)
  refine ⟨Jt, finite_iUnion hJfin, hcl, hKsub, hmemA, ?_⟩
  rw [heq]
  refine isPathConnected_union_iUnion hKp _ hJpc fun a => ?_
  obtain ⟨x, hxK, hxa⟩ := a.2
  exact ⟨x, openCell_subset_cellUnion (hJmem a) hxa, hxK⟩

/-! ### The main statement -/

/-- In a path-connected CW complex, every finite set of cells lies in a finite
path-connected subcomplex. -/
theorem exists_finite_connected_subcomplex (hC : IsPathConnected C)
    (S : Set (Σ n, cell C n)) (hS : S.Finite) :
    ∃ E : CWComplex.Subcomplex C, (∀ c ∈ S, c.2 ∈ E.I c.1) ∧
      {c : Σ n, cell C n | c.2 ∈ E.I c.1}.Finite ∧ RelCWComplex.Finite (E : Set X) ∧
      IsPathConnected (E : Set X) := by
  have : Finite S := hS.to_subtype
  obtain ⟨x₀, hx₀, hjoin⟩ := hC
  have hy : ∀ c : S, map c.1.1 c.1.2 0 ∈ C := fun c =>
    openCell_subset_complex _ _ (map_zero_mem_openCell _ _)
  haveI : PathConnectedSpace unitInterval :=
    isPathConnected_iff_pathConnectedSpace.mp ((convex_Icc (0 : ℝ) 1).isPathConnected ⟨0, by simp⟩)
  let γ : ∀ c : S, Path x₀ (map c.1.1 c.1.2 0) := fun c => (hjoin (hy c)).somePath
  let K : Set X := {x₀} ∪ ⋃ c : S, range (γ c)
  have hKc : IsCompact K :=
    isCompact_singleton.union (isCompact_iUnion fun c => isCompact_range (γ c).continuous)
  have hKC : K ⊆ C := by
    refine union_subset (singleton_subset_iff.mpr hx₀) (iUnion_subset fun c => ?_)
    rintro _ ⟨t, rfl⟩
    exact (hjoin (hy c)).somePath_mem t
  have hKp : IsPathConnected K :=
    isPathConnected_union_iUnion (isPathConnected_singleton x₀) _
      (fun c => isPathConnected_range (γ c).continuous)
      (fun c => ⟨x₀, ⟨0, (γ c).source⟩, rfl⟩)
  obtain ⟨J, hJfin, hJcl, -, hJA, hJpc⟩ := exists_closed_of_isCompact hKc hKC hKp
  refine ⟨subOf J hJcl, fun c hc => ?_, hJfin.subset fun c hc => hc, ?_, hJpc⟩
  · refine hJA c ⟨map c.1 c.2 0, ?_, map_zero_mem_openCell _ _⟩
    exact Or.inr (mem_iUnion.mpr ⟨⟨c, hc⟩, ⟨1, (γ ⟨c, hc⟩).target⟩⟩)
  · haveI : Finite J := hJfin.to_subtype
    refine CWComplex.finite_of_finite_cells ?_
    let f : (Σ n, cell (subOf J hJcl : Set X) n) → J := fun p => ⟨⟨p.1, p.2.1⟩, p.2.2⟩
    refine Finite.of_injective f ?_
    rintro ⟨n, j, hj⟩ ⟨m, k, hk⟩ h
    have h1 : (⟨n, j⟩ : Σ n, cell C n) = ⟨m, k⟩ := congrArg Subtype.val h
    cases h1
    rfl

end CDCompact.Bridge
