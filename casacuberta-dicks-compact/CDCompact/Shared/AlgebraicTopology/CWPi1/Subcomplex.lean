/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CWPi1.OneCell
import TauCeti.Topology.CWComplex.Classical.Subcomplex

/-!
# Adding one cell to a subcomplex

Let `E ≤ F` be subcomplexes of a relative CW complex `C`, such that the cells of `F` are those of
`E` together with one cell `i ∉ E` (`Topology.RelCWComplex.Subcomplex.AddsCell E F i`). Then `F`
is a CW complex relative to `E` (`Topology.RelCWComplex.Subcomplex.relOver`: TauCeti's
`Subcomplex.relCWComplex` of `E` inside the CW complex `F`) whose only cell is `i`
(`Topology.RelCWComplex.Subcomplex.AddsCell.isOneCell`). So the one-cell results apply:
`Topology.RelCWComplex.IsOneCell.twoCellMulEquiv` for a `2`-cell and
`Topology.RelCWComplex.IsOneCell.edgeMulEquiv` for a `1`-cell with both ends in `E`.

The structure `relOver` is not an instance (its base is an `outParam`); use it with `letI`.
Its base `↑(ofLE h)` is `↑E` by definition, and its characteristic maps are those of `C`
(`Topology.RelCWComplex.Subcomplex.AddsCell.map_cell'`).
-/

open Set

namespace Topology.RelCWComplex.Subcomplex

variable {X : Type*} [TopologicalSpace X] [T2Space X] {C D : Set X} [RelCWComplex C D]

/-- The subcomplex `F` is obtained from the subcomplex `E` by adding the single cell `i`. -/
structure AddsCell (E F : Subcomplex C) {n : ℕ} (i : cell C n) : Prop where
  le : E ≤ F
  notMem : i ∉ E.I n
  mem_iff : ∀ m (j : cell C m), j ∈ F.I m ↔ j ∈ E.I m ∨ (⟨m, j⟩ : Σ m, cell C m) = ⟨n, i⟩

/-- The CW structure on `F` relative to a subcomplex `E ≤ F`. -/
abbrev relOver {E F : Subcomplex C} (h : E ≤ F) : RelCWComplex (F : Set X) (E : Set X) :=
  (ofLE h).relCWComplex

namespace AddsCell

variable {E F : Subcomplex C} {n : ℕ} {i : cell C n} (h : AddsCell E F i)
include h

theorem mem : i ∈ F.I n := (h.mem_iff n i).2 (.inr rfl)

/-- The added cell, as the cell of `F` relative to `E`. -/
def cell' : @cell X _ (F : Set X) (E : Set X) (relOver h.le) n :=
  ⟨⟨i, h.mem⟩, h.notMem⟩

@[simp]
theorem map_cell' : @map X _ (F : Set X) (E : Set X) (relOver h.le) n h.cell' = map n i :=
  rfl

/-- **`F` is obtained from `E` by attaching the single cell `i`.** -/
theorem isOneCell : @IsOneCell X _ (F : Set X) (E : Set X) (relOver h.le) n h.cell' := by
  letI := relOver h.le
  constructor
  · intro m hm
    refine ⟨fun j ↦ ?_⟩
    obtain ⟨⟨j, hjF⟩, hjE⟩ := j
    rcases (h.mem_iff m j).1 hjF with hj | hj
    · exact hjE hj
    · exact hm (congrArg Sigma.fst hj)
  · rintro ⟨⟨j, hjF⟩, hjE⟩
    rcases (h.mem_iff n j).1 hjF with hj | hj
    · exact absurd hj hjE
    · obtain rfl : j = i := eq_of_heq (Sigma.mk.inj hj).2
      rfl

end AddsCell

end Topology.RelCWComplex.Subcomplex
