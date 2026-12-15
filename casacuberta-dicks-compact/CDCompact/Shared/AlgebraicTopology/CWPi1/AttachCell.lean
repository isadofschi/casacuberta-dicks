/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CWPi1.Subcomplex
import CDCompact.Shared.AlgebraicTopology.CWPi1.TwoCell
import CDCompact.Shared.AlgebraicTopology.CWPi1.EdgeEquiv
import CDCompact.Shared.AlgebraicTopology.CWPi1.Whisker

/-!
# The fundamental group after adding one cell to a subcomplex

Let `E ≤ F` be subcomplexes of a relative CW complex in a Hausdorff space, `F` obtained from `E`
by adding the single cell `i` (`Topology.RelCWComplex.Subcomplex.AddsCell E F i`), and let `E` be
path connected. With `relOver` the CW structure of `F` relative to `E`:

* (c) `i` a `1`-cell: `π₁(E, y) ∗ ℤ ≃* π₁(F, y)`, the inclusion on `π₁(E, y)` and the generator
  going to the loop `δa ⬝ i ⬝ δb⁻¹` (`AddsCell.edgeEquiv`, `AddsCell.edgeEquiv_inl`,
  `AddsCell.edgeEquiv_inr`).
* (d) `i` a `2`-cell: `π₁(E, y) ⧸ ⟨⟨[δ ⬝ ∂i ⬝ δ⁻¹]⟩⟩ ≃* π₁(F, y)`, induced by the inclusion
  (`AddsCell.twoCellEquiv`, `AddsCell.twoCellEquiv_mk`).

For (b), adding a new vertex with an edge to `E`, see `Topology.homotopyEquivOfWhisker` in
`CDCompact/Shared/AlgebraicTopology/CWPi1/Whisker.lean`.

All statements are about the structure `relOver h.le`, which is not an instance: they are stated
under `letI := relOver h.le`.
-/

open Set

namespace Topology.RelCWComplex.Subcomplex.AddsCell

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]
  {E F : Subcomplex C}

section TwoCell

variable {i : cell C 2} (h : AddsCell E F i) [PathConnectedSpace (E : Set X)] {y : (E : Set X)}
  (δ : Path y (letI := relOver h.le; h.isOneCell.attach 1))

/-- **(d) Adding a `2`-cell to a path-connected subcomplex** kills its attaching loop `∂i`,
conjugated to `y` by a path `δ` in `E`. -/
noncomputable def twoCellEquiv :
    letI := relOver h.le
    FundamentalGroup (E : Set X) y ⧸ h.isOneCell.relN δ ≃*
      FundamentalGroup (F : Set X) (h.isOneCell.baseIncl y) :=
  letI := relOver h.le
  h.isOneCell.twoCellMulEquiv δ

theorem twoCellEquiv_mk (g : FundamentalGroup (E : Set X) y) :
    letI := relOver h.le
    h.twoCellEquiv δ (QuotientGroup.mk g) = FundamentalGroup.map h.isOneCell.baseIncl y g :=
  rfl

end TwoCell

section Edge

variable {i : cell C 1} (h : AddsCell E F i) [PathConnectedSpace (E : Set X)] {y : (E : Set X)}
  (δa : Path y (letI := relOver h.le; h.isOneCell.aD))
  (δb : Path y (letI := relOver h.le; h.isOneCell.bD))

/-- **(c) Adding a `1`-cell with both ends in a path-connected subcomplex** adds a free
generator: `π₁(E, y) ∗ ℤ ≃* π₁(F, y)`. -/
noncomputable def edgeEquiv :
    letI := relOver h.le
    IsOneCell.Pi1Free y ≃* FundamentalGroup (F : Set X) (h.isOneCell.baseIncl y) :=
  letI := relOver h.le
  h.isOneCell.edgeMulEquiv δa δb

theorem edgeEquiv_inl (g : FundamentalGroup (E : Set X) y) :
    letI := relOver h.le
    h.edgeEquiv δa δb (Monoid.Coprod.inl g) = FundamentalGroup.map h.isOneCell.baseIncl y g := by
  letI := relOver h.le
  exact h.isOneCell.edgeMulEquiv_inl δa δb g

theorem edgeEquiv_inr :
    letI := relOver h.le
    h.edgeEquiv δa δb (Monoid.Coprod.inr (FreeGroup.of ())) = h.isOneCell.edgeLoop δa δb := by
  letI := relOver h.le
  exact h.isOneCell.edgeMulEquiv_inr δa δb

end Edge

end Topology.RelCWComplex.Subcomplex.AddsCell
