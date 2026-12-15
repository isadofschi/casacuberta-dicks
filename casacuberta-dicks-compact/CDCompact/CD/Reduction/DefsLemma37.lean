/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.CD.Reduction.IncomparableStabilizers

/-!
# [SC25, Lemma 3.7] and the cyclic Lefschetz corollary: definitions

The theorems are in `CD/Reduction/` (`Lemma37CW.lean`, `OneSkeleton.lean`, `Lemma37Bridges.lean`) and
`Shared/AlgebraicTopology/Smith/LefschetzCW.lean`.

* `IsAdmissibleAction.exists_fixedPoint_of_isCyclic`: a finite
  cyclic group acting admissibly on a finite acyclic CW complex has a fixed point. This is the
  corollary of the Lefschetz fixed point
  theorem (not stated here: the Lefschetz number of a generator is `1`); it is the only
  form in which Lefschetz is used.
* `IsForest`, `IsReducedOneSkeleton`: a forest is a space with `H₁ = 0`;
  `X⁽¹⁾` is reduced if no orbit `G · e` of a closed 1-cell is a forest.
* `cd1Lemma37`: in a finite 2-dimensional acyclic `G`-complex
  with reduced 1-skeleton, stabilizers of distinct vertices are not comparable.

The combinatorial core of the proof is `CDCompact.IncomparableStabilizers.stab_le_stab_imp_eq`.

## The bridge to the combinatorial core
The vertices form a `G`-invariant set (`vertices`, proved).  The remaining inputs are the theorems
* `existsOneSkeletonModel`: the 1-skeleton is a `G`-graph (`OneSkeletonModel`): an edge type
  in bijection with the 1-cells, with equivariant endpoint maps onto the cell frontiers.
* `fixedEdgePaths`: if the fixed set `C^H` is acyclic, any two `H`-fixed vertices are joined by a
  path of `H`-fixed edges (connected CW complexes have connected 1-skeleta).
* `fixedVertexOfNonempty`: a nonempty fixed set contains a fixed vertex.
* `forestCriterion`: an edge whose endpoints lie in distinct orbits, with stabilizer equal to
  that of an endpoint, has a forest as orbit.

`CDCompact.cd1Lemma37` (in `CD/Reduction/Lemma37CW.lean`) proves [SC25, Lemma 3.7] from these,
`SegevAcyclicFixedSet` and `IsAdmissibleAction.exists_fixedPoint_of_isCyclic`.

## Source

[SC25, Lemma 3.7] and the cyclic case of the Lefschetz fixed point theorem as [SC25] uses it.
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- The point of a 0-cell, as a point of `C`. -/
def cellVertex (C : Set X) [CWComplex C] (i : cell C 0) : C :=
  ⟨map 0 i ![], closedCell_subset_complex 0 i (by rw [closedCell_zero_eq_singleton]; rfl)⟩

/-- The vertices of `C`, as a subset of `C`. -/
def vertexSet (C : Set X) [CWComplex C] : Set C := {x | ∃ i : cell C 0, x = cellVertex C i}

/-- An admissible action permutes the vertices. -/
theorem smul_mem_vertexSet {G : Type*} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) (g : G) {x : C} (hx : x ∈ vertexSet C) :
    g • x ∈ vertexSet C := by
  obtain ⟨i, rfl⟩ := hx
  obtain ⟨j, hj⟩ := hadm.smul_openCell g 0 i
  have hi : ((cellVertex C i : C) : X) ∈ openCell 0 i := by
    rw [openCell_zero_eq_singleton]; rfl
  have h := hj _ hi
  rw [openCell_zero_eq_singleton] at h
  exact ⟨j, Subtype.ext h⟩

/-- The vertices as a sub-`G`-set of `C`. -/
def vertices {G : Type*} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) : SubMulAction G C where
  carrier := vertexSet C
  smul_mem' g _ hx := smul_mem_vertexSet hadm g hx

/-- **The 1-skeleton as a `G`-graph**: edges in equivariant bijection with the 1-cells, with
endpoint maps onto the cell frontiers. -/
structure OneSkeletonModel {G : Type} [Group G] {C : Set X} [CWComplex C] [MulAction G C]
    (hadm : IsAdmissibleAction G C) where
  /-- The edges. -/
  E : Type
  [act : MulAction G E]
  /-- The two endpoints of an edge. -/
  s : E → vertices hadm
  t : E → vertices hadm
  s_smul : ∀ (g : G) (e : E), s (g • e) = g • s e
  t_smul : ∀ (g : G) (e : E), t (g • e) = g • t e
  /-- The 1-cell of an edge. -/
  cellOf : E → cell C 1
  cellOf_bijective : Function.Bijective cellOf
  cellFrontier_eq : ∀ e, cellFrontier 1 (cellOf e) = {((s e : C) : X), ((t e : C) : X)}
  smul_closedCell : ∀ (g : G) (e : E), closedCell 1 (cellOf (g • e)) =
    Subtype.val '' ((fun x : C => g • x) '' (Subtype.val ⁻¹' closedCell 1 (cellOf e)))

attribute [instance] OneSkeletonModel.act

/-- The union of the `G`-translates of `S ⊆ C`. -/
def orbitSet (G : Type*) [Group G] (C : Set X) [MulAction G C] (S : Set X) : Set X :=
  ⋃ g : G, Subtype.val '' ((fun x : C => g • x) '' (Subtype.val ⁻¹' S))

/-- A **forest**: a space with `H₁ = 0` ([SC25, §3]; used for graphs). -/
def IsForest (S : Set X) : Prop :=
  Subsingleton ((TauCeti.reducedSingularHomologyFunctor (ModuleCat.of ℤ ℤ) 1).obj (TopCat.of S))

/-- **`X⁽¹⁾` is reduced**: no orbit `G · e` of a closed 1-cell is a
forest. -/
def IsReducedOneSkeleton (G : Type*) [Group G] (C : Set X) [CWComplex C] [MulAction G C] : Prop :=
  ∀ j : cell C 1, ¬ IsForest (orbitSet G C (closedCell 1 j))

end CDCompact
