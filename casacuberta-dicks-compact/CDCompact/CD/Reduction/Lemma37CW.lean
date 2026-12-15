/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.LefschetzCW
import CDCompact.OS.S5.OrbitCW
import CDCompact.CD.Reduction.DefsLemma37
import CDCompact.OS.S4.Thm41.Core
import CDCompact.CD.Reduction.OneSkeleton
import CDCompact.CD.Reduction.Lemma37Bridges

/-!
# [SC25, Lemma 3.7] for CW complexes

`cd1Lemma37`: in a finite `2`-dimensional acyclic `G`-CW complex with reduced `1`-skeleton,
vertex stabilizers are incomparable. Assembled from Segev ([OS02, Thm. 4.1]), the cyclic Lefschetz
fixed point theorem (`IsAdmissibleAction.exists_fixedPoint_of_isCyclic`), the `G`-graph model of
the `1`-skeleton and the bridges of `Lemma37Bridges.lean`.

## Source

[SC25, Lemma 3.7], CW form.
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact

open MulAction in
/-- **[SC25, Lemma 3.7]**, from Segev ([OS02, Thm. 4.1],
`Segev.segevAcyclicFixedSet`), cyclic Lefschetz
(`IsAdmissibleAction.exists_fixedPoint_of_isCyclic`), the `G`-graph model of the `1`-skeleton
(`existsOneSkeletonModel`) and the bridges `fixedEdgePaths`, `fixedVertexOfNonempty`,
`forestCriterion`, via the combinatorial core `IncomparableStabilizers.stab_le_stab_imp_eq`. -/
theorem cd1Lemma37 :
    ∀ (G : Type) [Group G] [Finite G] (X : Type) [TopologicalSpace X] [T2Space X] (C : Set X)
      [CWComplex C] [RelCWComplex.Finite C] [MulAction G C],
      IsAdmissibleAction G C → DimLE C 2 → IsAcyclic C → IsReducedOneSkeleton G C →
      ∀ i j : cell C 0,
        MulAction.stabilizer G (cellVertex C i) ≤ MulAction.stabilizer G (cellVertex C j) →
          i = j := by
  intro G _ _ X _ _ C _ _ _ hadm hdim hacyc hred i j hij
  have hSegH : ∀ H : Subgroup G, (fixedSet H C).Nonempty → IsAcyclic (fixedSet H C) := by
    intro H hne
    exact isAcyclic_fixedSet hadm hdim hacyc H hne
  obtain ⟨M⟩ := existsOneSkeletonModel G X C hadm
  let vi : vertices hadm := ⟨cellVertex C i, i, rfl⟩
  let vj : vertices hadm := ⟨cellVertex C j, j, rfl⟩
  have hfixed_of_le : ∀ (H : Subgroup G) (u : vertices hadm), H ≤ stabilizer G u →
      ((u : C) : X) ∈ fixedSet H C := by
    intro H u hu
    rw [stabilizer_vertices] at hu
    exact ⟨u, fun h hh => hu hh, rfl⟩
  -- (a) connected fixed subgraphs
  have hC : IncomparableStabilizers.FixedConnected (G := G) M.s M.t := by
    intro H u v hu hv
    exact fixedEdgePaths G X C hadm M H u v hu hv
      (hSegH H ⟨_, hfixed_of_le H u hu⟩)
  -- (c) no star-forest edges
  have hR : IncomparableStabilizers.NoForestEdges (G := G) M.s M.t := by
    intro e horb
    exact ⟨fun heq => hred (M.cellOf e) (forestCriterion G X C hadm M e horb (Or.inl heq)),
      fun heq => hred (M.cellOf e) (forestCriterion G X C hadm M e horb (Or.inr heq))⟩
  -- (b) normalizer elements fix a vertex
  have hL : IncomparableStabilizers.NormalizerFixes G (vertices hadm) := by
    intro u g hg
    rw [stabilizer_vertices] at hg ⊢
    set N : Subgroup G := stabilizer G (u : C) with hNdef
    let K : Subgroup G := Subgroup.normalizer (N : Set G)
    have hgK : g ∈ K := hg
    have hNK : N ≤ K := Subgroup.le_normalizer
    let hadmK := hadm.restrict K
    let N' : Subgroup K := N.subgroupOf K
    have : N'.Normal := Subgroup.normal_in_normalizer
    let Z : Subgroup (K ⧸ N') := Subgroup.zpowers ((⟨g, hgK⟩ : K) : K ⧸ N')
    have hadmZ := (isAdmissibleAction_quotient (hadm := hadmK) (N := N')).restrict Z
    have hacycN : IsAcyclic (fixedSub hadmK N') := by
      change IsAcyclic (fixedSet N' C)
      rw [fixedSet_subgroupOf hNK]
      exact hSegH N ⟨_, (u : C), fun h hh => hh, rfl⟩
    obtain ⟨x, hx⟩ := hadmZ.exists_fixedPoint_of_isCyclic hacycN
    have hgx : ((⟨g, hgK⟩ : K) : K ⧸ N') • x = x := hx ⟨_, Subgroup.mem_zpowers _⟩
    rw [mk_smul_fixedSub] at hgx
    set y : C := toC x
    have hgy : g • y = y := by
      have := congrArg toC hgx
      rwa [toC_smul] at this
    have hNy : ∀ h ∈ N, h • y = y := fun h hh =>
      toC_fixed x ⟨h, hNK hh⟩ (Subgroup.mem_subgroupOf.mpr hh)
    obtain ⟨w, hw⟩ := fixedVertexOfNonempty G X C hadm (stabilizer G y) ⟨_, y, fun h hh => hh, rfl⟩
    refine ⟨⟨cellVertex C w, w, rfl⟩, ?_, Subtype.ext (hw g hgy)⟩
    rw [stabilizer_vertices]
    intro h hh
    exact hw h (hNy h hh)
  have hcore := IncomparableStabilizers.stab_le_stab_imp_eq (G := G) (V := vertices hadm)
    (E := M.E) M.s_smul M.t_smul hC hL hR vi vj
    (by rwa [stabilizer_vertices, stabilizer_vertices])
  have h1 : cellVertex C i = cellVertex C j := congrArg Subtype.val hcore
  apply closedCell_zero_injective C
  rw [closedCell_zero_eq_singleton, closedCell_zero_eq_singleton]
  exact congrArg (fun z : C => ({(z : X)} : Set X)) h1

end CDCompact
