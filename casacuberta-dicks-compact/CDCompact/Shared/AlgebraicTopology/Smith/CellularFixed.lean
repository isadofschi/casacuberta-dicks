/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Theorem
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge
import CDCompact.Shared.AlgebraicTopology.Smith.SubcomplexChains

/-!
# Fixed sets and fixed parts of the cellular complex

For an admissible action with equivariant characteristic maps (`CharEquivariant`):
* `subCells_fixedSubcomplex_eq_fixOf`: the cells of the fixed subcomplex `X^P` are the `P`-fixed
  cells of the cellular permutation complex;
* `fixExact_of_isAcyclic`, `OSChain.isAcyclic_of_fixExact`: `X^P` is acyclic iff the `P`-fixed part
  of the cellular complex is exact (via cellular = singular homology, `exact_cd_iff`).
-/

open Set Topology Topology.RelCWComplex TauCeti Finsupp

namespace CDCompact.Smith

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X}
  {G : Type} [Group G] [MulAction G C]

section Generic

variable [CWComplex C] (hadm : IsAdmissibleAction G C) (hc : CharEquivariant hadm)

lemma subCells_fixedSubcomplex_eq_fixOf (P : Subgroup G) (n : ℕ) :
    subCells (fixedSubcomplex hadm P) n = (cellPermComplex hadm ℤ hc).FixOf (P : Set G) n := by
  match n with
  | 0 => ext s; exact isEmptyElim (α := PEmpty) s
  | 1 =>
    rw [subCells_one]
    ext s; exact ⟨fun _ h _ => rfl, fun _ => trivial⟩
  | n + 2 =>
    rw [subCells_fixedSubcomplex]
    ext s
    exact (mem_fixedCells_iff' (hadm := hadm)).trans Iff.rfl

/-- An acyclic fixed set gives an exact fixed part. -/
lemma fixExact_of_isAcyclic (P : Subgroup G) (h : IsAcyclic (CDCompact.fixedSet P C)) :
    (cellPermComplex hadm ℤ hc).FixExact (P : Set G) := by
  intro m
  have hE := (exact_cd_iff ℤ (Y := (fixedSubcomplex hadm P : Set X))).mpr h m
  rw [exactAt_subcomplex_iff] at hE
  simpa only [subCells_fixedSubcomplex_eq_fixOf hadm hc] using hE

end Generic

end CDCompact.Smith

namespace CDCompact.OSChain

open CDCompact.Smith

section Topo

variable {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
  {G : Type} [Group G] [MulAction G C] {hadm : IsAdmissibleAction G C} (hc : CharEquivariant hadm)

/-- An exact fixed part of the cellular complex gives an acyclic fixed set. -/
lemma isAcyclic_of_fixExact (P : Subgroup G)
    (h : (cellPermComplex hadm ℤ hc).FixExact (P : Set G)) :
    IsAcyclic (CDCompact.fixedSet P C) := by
  refine (exact_cd_iff ℤ (Y := (fixedSubcomplex hadm P : Set X))).mp fun m => ?_
  rw [exactAt_subcomplex_iff]
  simpa only [subCells_fixedSubcomplex_eq_fixOf hadm hc] using h m

end Topo

end CDCompact.OSChain
