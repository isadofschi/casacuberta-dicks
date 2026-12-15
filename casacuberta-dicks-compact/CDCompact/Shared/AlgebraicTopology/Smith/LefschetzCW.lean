/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Lefschetz
import CDCompact.Shared.AlgebraicTopology.Smith.Theorem
import CDCompact.Shared.AlgebraicTopology.Smith.Bridge

/-!
# The cyclic Lefschetz fixed point theorem for admissible actions

A finite cyclic group acting admissibly on a finite acyclic CW complex has a fixed point
(`IsAdmissibleAction.exists_fixedPoint_of_isCyclic`).

Take a generator `g`, and suppose `G` has no fixed point. A cell fixed by `g` is fixed pointwise
(`fix_ccell`), and since `g` generates `G` its points would be `G`-fixed. So `g` fixes no cell.
The augmented Lefschetz count of `g` on the cellular complex (with equivariant characteristic
maps) is then `-1`, from the augmentation cell alone. But it vanishes
(`PermComplex.lefschetz_eq_zero`).
-/

open Set Topology Topology.RelCWComplex

namespace CDCompact

open Smith

/-- **Lefschetz, cyclic case**. A finite cyclic group acting
admissibly on a finite acyclic CW complex has a fixed point. -/
theorem IsAdmissibleAction.exists_fixedPoint_of_isCyclic {G : Type} [Group G] [Finite G]
    [IsCyclic G] {X : Type} [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C]
    [RelCWComplex.Finite C] [MulAction G C] (hadm : IsAdmissibleAction G C) (hC : IsAcyclic C) :
    ∃ x : C, ∀ g : G, g • x = x := by
  classical
  obtain ⟨g, hg⟩ := IsCyclic.exists_generator (α := G)
  by_contra hno
  push Not at hno
  obtain ⟨N, hN⟩ := Filter.eventually_atTop.mp
    (RelCWComplex.FiniteDimensional.eventually_isEmpty_cell (C := C) (D := (∅ : Set X)))
  -- `g` fixes no cell
  have hcellfix : ∀ n (i : cell C n), cellSmul hadm g i ≠ i := by
    intro n i hi
    obtain ⟨x, hx⟩ := ocell_nonempty n i
    have hgx : g • x = x := fix_ccell hadm hi x (openCell_subset_closedCell n i hx)
    obtain ⟨y, hy⟩ := hno x
    obtain ⟨k, rfl⟩ := Subgroup.mem_zpowers_iff.mp (hg y)
    exact hy (MulAction.mem_stabilizer_iff.mp
      (Subgroup.zpow_mem _ (MulAction.mem_stabilizer_iff.mpr hgx) k))
  let D : PermComplex.{0} G ℤ := @cellPermComplex X _ _ C (reoriented hadm) G _ _
    (isAdmissible_reoriented hadm) ℤ _ (charEquivariant_reoriented hadm)
  letI : ∀ n, MulAction G (D.S n) := D.mulAction
  have hfin : ∀ n, Finite (D.S n) := fun n => match n with
    | 0 => inferInstanceAs (Finite PEmpty)
    | 1 => inferInstanceAs (Finite PUnit)
    | n + 2 => RelCWComplex.FiniteType.finite_cell (C := C) (D := (∅ : Set X)) n
  have hb : D.Bounded (N + 2) := by
    intro n hn
    obtain ⟨m, rfl⟩ : ∃ m, n = m + 2 := ⟨n - 2, by omega⟩
    exact hN m (by omega)
  have hex : D.Exact := (@exact_cd_iff X _ _ C (reoriented hadm) ℤ _ _).mpr hC
  have hL := D.lefschetz_eq_zero hb (inferInstanceAs (IsEmpty PEmpty)) hex g
  unfold PermComplex.lef at hL
  rw [Finset.sum_range_succ', Finset.sum_range_succ'] at hL
  have hzero : ∀ k, Nat.card {s : D.S (k + 1 + 1) // g • s = s} = 0 := by
    intro k
    rw [Nat.card_eq_zero]
    left
    constructor
    rintro ⟨s, hs⟩
    have : cellSmul hadm g s = s := by rw [← cellSmul_reoriented hadm]; exact hs
    exact hcellfix k s this
  have hone : Nat.card {s : D.S (0 + 1) // g • s = s} = 1 := by
    rw [Nat.card_eq_one_iff_unique]
    exact ⟨⟨fun a b => Subtype.ext (Subsingleton.elim (α := PUnit) _ _)⟩,
      ⟨⟨PUnit.unit, Subsingleton.elim (α := PUnit) _ _⟩⟩⟩
  have hnil : Nat.card {s : D.S 0 // g • s = s} = 0 := by
    rw [Nat.card_eq_zero]; left; constructor; rintro ⟨s, -⟩; exact isEmptyElim (α := PEmpty) s
  simp only [hzero, hone, hnil, Nat.cast_zero, Nat.cast_one, mul_zero, Finset.sum_const_zero,
    zero_add, add_zero] at hL
  norm_num at hL

end CDCompact
