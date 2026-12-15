/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThBase
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThWit4L2

/-!
# `Th` in dimension `248`: no witness-free simple quotient of `K4` (abelian layers + relative witness)

Part 6 of `Th/ThFour.lean`. `K4 = ⟨b, e, s, u⟩ = 2⁹.L₃(2)` (order `86016`).
* Abelian layers: `N1 = ⟨L1⟩` (order `16`) and `N2 = ⟨L1 ∪ L2⟩ = O₂(K4)` (order `512`) are normal
  in `K4` (`ABN`/`ABNB`: every generator of `K4` and its inverse conjugate every layer generator
  into the layer, `Subgroup.normal_closure_of_closure_eq_top`), `L1` commutes and `L2` commutes modulo `N1` (`ABC`). So
  `N1`, then `N2`, are killed by every witness-free simple quotient (`killsWitnessFree_of_abelian_layer`).
* Relative witness over `N2`: `c, t` with `c⁴, t², t c t⁻¹ c ∈ N2` (`ABM`), `r³ = 1`, and every
  generator of `K4` is a product of conjugates of `c²` (resp. of `r^{±1}`) times elements of `N2`
  (`RELC2`, `RELR`). So `K4` is killed (`killsWitnessFree_of_witness_rel`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Th248

open TauCeti TauCeti.Sporadic

namespace W4

theorem Cc_4_K : Cc_4 ∈ KU4 := by
  rw [Cc_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X1_K4) (inv_mem X1_K4)) (inv_mem X1_K4)) (inv_mem X4_K4)) (inv_mem X2_K4)

theorem T_4_K : T_4 ∈ KU4 := by
  rw [T_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X1_K4) (inv_mem X1_K4)) (X4_K4)) (X1_K4)) (X1_K4)

theorem R_4_K : R_4 ∈ KU4 := by
  rw [R_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K4) (inv_mem X3_K4)) (X1_K4)) (inv_mem X3_K4)) (inv_mem X2_K4)) (inv_mem X4_K4)) (inv_mem X2_K4)) (inv_mem X1_K4)

theorem Y_4_1_1_K : Y_4_1_1 ∈ KU4 := by
  rw [Y_4_1_1_eq]
  exact X3_K4

theorem Y_4_1_2_K : Y_4_1_2 ∈ KU4 := by
  rw [Y_4_1_2_eq]
  exact mul_mem (mul_mem (X1_K4) (X3_K4)) (inv_mem X1_K4)

theorem Y_4_1_3_K : Y_4_1_3 ∈ KU4 := by
  rw [Y_4_1_3_eq]
  exact mul_mem (mul_mem (inv_mem X1_K4) (X3_K4)) (X1_K4)

theorem Y_4_1_4_K : Y_4_1_4 ∈ KU4 := by
  rw [Y_4_1_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2_K4) (X4_K4)) (X4_K4)) (inv_mem X2_K4)) (inv_mem X4_K4)) (inv_mem X4_K4)

theorem Y_4_2_1_K : Y_4_2_1 ∈ KU4 := by
  rw [Y_4_2_1_eq]
  exact X2_K4

theorem Y_4_2_2_K : Y_4_2_2 ∈ KU4 := by
  rw [Y_4_2_2_eq]
  exact mul_mem (X4_K4) (X4_K4)

theorem Y_4_2_3_K : Y_4_2_3 ∈ KU4 := by
  rw [Y_4_2_3_eq]
  exact mul_mem (mul_mem (X4_K4) (X2_K4)) (X4_K4)

theorem Y_4_2_4_K : Y_4_2_4 ∈ KU4 := by
  rw [Y_4_2_4_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X1_K4) (X2_K4)) (X4_K4)) (inv_mem X1_K4)) (X1_K4)) (X2_K4)) (X4_K4)) (inv_mem X1_K4)

theorem Y_4_2_5_K : Y_4_2_5 ∈ KU4 := by
  rw [Y_4_2_5_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X2_K4) (inv_mem X1_K4)) (X4_K4)) (X1_K4)) (X2_K4)) (inv_mem X1_K4)) (X4_K4)) (X1_K4)

def y411 : ↥KU4 := ⟨Y_4_1_1, Y_4_1_1_K⟩
def y412 : ↥KU4 := ⟨Y_4_1_2, Y_4_1_2_K⟩
def y413 : ↥KU4 := ⟨Y_4_1_3, Y_4_1_3_K⟩
def y414 : ↥KU4 := ⟨Y_4_1_4, Y_4_1_4_K⟩
def y421 : ↥KU4 := ⟨Y_4_2_1, Y_4_2_1_K⟩
def y422 : ↥KU4 := ⟨Y_4_2_2, Y_4_2_2_K⟩
def y423 : ↥KU4 := ⟨Y_4_2_3, Y_4_2_3_K⟩
def y424 : ↥KU4 := ⟨Y_4_2_4, Y_4_2_4_K⟩
def y425 : ↥KU4 := ⟨Y_4_2_5, Y_4_2_5_K⟩
def c : ↥KU4 := ⟨Cc_4, Cc_4_K⟩
def t : ↥KU4 := ⟨T_4, T_4_K⟩
def r : ↥KU4 := ⟨R_4, R_4_K⟩
/-- The generators of `K4`, as elements of `↥KU4`. -/
def G4 : Set ↥KU4 := ((↑) : ↥KU4 → U) ⁻¹' {X1, X2, X3, X4}
theorem closure_G4 : Subgroup.closure G4 = ⊤ :=
  Subgroup.closure_closure_coe_preimage (k := ({X1, X2, X3, X4} : Set U))
/-- The generators of the first abelian layer. -/
def L1 : Set ↥KU4 := {y411, y412, y413, y414}
/-- The generators of the second abelian layer. -/
def L2 : Set ↥KU4 := {y421, y422, y423, y424, y425}
/-- `N1 = ⟨L1⟩` (order `16`). -/
def N1 : Subgroup ↥KU4 := Subgroup.closure L1
/-- `N2 = ⟨L1 ∪ L2⟩ = O₂(K4)` (order `512`). -/
def N2 : Subgroup ↥KU4 := Subgroup.closure (L1 ∪ L2)
abbrev N0U : Subgroup U := (⊥ : Subgroup ↥KU4).map KU4.subtype
abbrev N1U : Subgroup U := N1.map KU4.subtype
abbrev N2U : Subgroup U := N2.map KU4.subtype

theorem Y_4_1_1_N1 : Y_4_1_1 ∈ N1U := ⟨y411, Subgroup.subset_closure (Set.mem_insert _ _), rfl⟩

theorem Y_4_1_1_N2 : Y_4_1_1 ∈ N2U := ⟨y411, Subgroup.subset_closure (Or.inl (Set.mem_insert _ _)), rfl⟩

theorem Y_4_1_2_N1 : Y_4_1_2 ∈ N1U := ⟨y412, Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _)), rfl⟩

theorem Y_4_1_2_N2 : Y_4_1_2 ∈ N2U := ⟨y412, Subgroup.subset_closure (Or.inl (Set.mem_insert_of_mem _ (Set.mem_insert _ _))), rfl⟩

theorem Y_4_1_3_N1 : Y_4_1_3 ∈ N1U := ⟨y413, Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))), rfl⟩

theorem Y_4_1_3_N2 : Y_4_1_3 ∈ N2U := ⟨y413, Subgroup.subset_closure (Or.inl (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))), rfl⟩

theorem Y_4_1_4_N1 : Y_4_1_4 ∈ N1U := ⟨y414, Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))), rfl⟩

theorem Y_4_1_4_N2 : Y_4_1_4 ∈ N2U := ⟨y414, Subgroup.subset_closure (Or.inl (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _))))), rfl⟩

theorem Y_4_2_1_N2 : Y_4_2_1 ∈ N2U := ⟨y421, Subgroup.subset_closure (Or.inr (Set.mem_insert _ _)), rfl⟩

theorem Y_4_2_2_N2 : Y_4_2_2 ∈ N2U := ⟨y422, Subgroup.subset_closure (Or.inr (Set.mem_insert_of_mem _ (Set.mem_insert _ _))), rfl⟩

theorem Y_4_2_3_N2 : Y_4_2_3 ∈ N2U := ⟨y423, Subgroup.subset_closure (Or.inr (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))), rfl⟩

theorem Y_4_2_4_N2 : Y_4_2_4 ∈ N2U := ⟨y424, Subgroup.subset_closure (Or.inr (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _))))), rfl⟩

theorem Y_4_2_5_N2 : Y_4_2_5 ∈ N2U := ⟨y425, Subgroup.subset_closure (Or.inr (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _)))))), rfl⟩

theorem cm_y411_y412 : y411 * y412 * y411⁻¹ * y412⁻¹ ∈ (⊥ : Subgroup ↥KU4) := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_1_1 * Y_4_1_2 * Y_4_1_1⁻¹ * Y_4_1_2⁻¹ ∈ N0U
  rw [cmeq_y411_y412]
  exact one_mem _

theorem cm_y411_y413 : y411 * y413 * y411⁻¹ * y413⁻¹ ∈ (⊥ : Subgroup ↥KU4) := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_1_1 * Y_4_1_3 * Y_4_1_1⁻¹ * Y_4_1_3⁻¹ ∈ N0U
  rw [cmeq_y411_y413]
  exact one_mem _

theorem cm_y411_y414 : y411 * y414 * y411⁻¹ * y414⁻¹ ∈ (⊥ : Subgroup ↥KU4) := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_1_1 * Y_4_1_4 * Y_4_1_1⁻¹ * Y_4_1_4⁻¹ ∈ N0U
  rw [cmeq_y411_y414]
  exact one_mem _

theorem cm_y412_y413 : y412 * y413 * y412⁻¹ * y413⁻¹ ∈ (⊥ : Subgroup ↥KU4) := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_1_2 * Y_4_1_3 * Y_4_1_2⁻¹ * Y_4_1_3⁻¹ ∈ N0U
  rw [cmeq_y412_y413]
  exact one_mem _

theorem cm_y412_y414 : y412 * y414 * y412⁻¹ * y414⁻¹ ∈ (⊥ : Subgroup ↥KU4) := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_1_2 * Y_4_1_4 * Y_4_1_2⁻¹ * Y_4_1_4⁻¹ ∈ N0U
  rw [cmeq_y412_y414]
  exact one_mem _

theorem cm_y413_y414 : y413 * y414 * y413⁻¹ * y414⁻¹ ∈ (⊥ : Subgroup ↥KU4) := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_1_3 * Y_4_1_4 * Y_4_1_3⁻¹ * Y_4_1_4⁻¹ ∈ N0U
  rw [cmeq_y413_y414]
  exact one_mem _

theorem cm_y421_y422 : y421 * y422 * y421⁻¹ * y422⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_1 * Y_4_2_2 * Y_4_2_1⁻¹ * Y_4_2_2⁻¹ ∈ N1U
  rw [cmeq_y421_y422]
  exact Y_4_1_4_N1

theorem cm_y421_y423 : y421 * y423 * y421⁻¹ * y423⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_1 * Y_4_2_3 * Y_4_2_1⁻¹ * Y_4_2_3⁻¹ ∈ N1U
  rw [cmeq_y421_y423]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_4_N1)

theorem cm_y421_y424 : y421 * y424 * y421⁻¹ * y424⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_1 * Y_4_2_4 * Y_4_2_1⁻¹ * Y_4_2_4⁻¹ ∈ N1U
  rw [cmeq_y421_y424]
  exact mul_mem (Y_4_1_2_N1) (Y_4_1_4_N1)

theorem cm_y421_y425 : y421 * y425 * y421⁻¹ * y425⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_1 * Y_4_2_5 * Y_4_2_1⁻¹ * Y_4_2_5⁻¹ ∈ N1U
  rw [cmeq_y421_y425]
  exact mul_mem (Y_4_1_3_N1) (Y_4_1_4_N1)

theorem cm_y422_y423 : y422 * y423 * y422⁻¹ * y423⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_2 * Y_4_2_3 * Y_4_2_2⁻¹ * Y_4_2_3⁻¹ ∈ N1U
  rw [cmeq_y422_y423]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_4_N1)

theorem cm_y422_y424 : y422 * y424 * y422⁻¹ * y424⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_2 * Y_4_2_4 * Y_4_2_2⁻¹ * Y_4_2_4⁻¹ ∈ N1U
  rw [cmeq_y422_y424]
  exact Y_4_1_2_N1

theorem cm_y422_y425 : y422 * y425 * y422⁻¹ * y425⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_2 * Y_4_2_5 * Y_4_2_2⁻¹ * Y_4_2_5⁻¹ ∈ N1U
  rw [cmeq_y422_y425]
  exact Y_4_1_3_N1

theorem cm_y423_y424 : y423 * y424 * y423⁻¹ * y424⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_3 * Y_4_2_4 * Y_4_2_3⁻¹ * Y_4_2_4⁻¹ ∈ N1U
  rw [cmeq_y423_y424]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_4_N1)

theorem cm_y423_y425 : y423 * y425 * y423⁻¹ * y425⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_3 * Y_4_2_5 * Y_4_2_3⁻¹ * Y_4_2_5⁻¹ ∈ N1U
  rw [cmeq_y423_y425]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_4_N1)

theorem cm_y424_y425 : y424 * y425 * y424⁻¹ * y425⁻¹ ∈ N1 := by
  apply Subgroup.mem_of_mem_map_subtype
  show Y_4_2_4 * Y_4_2_5 * Y_4_2_4⁻¹ * Y_4_2_5⁻¹ ∈ N1U
  rw [cmeq_y424_y425]
  exact mul_mem (Y_4_1_2_N1) (Y_4_1_3_N1)

theorem nf1_X1_y411 : X1 * Y_4_1_1 * X1⁻¹ ∈ N1U := by
  rw [nfeq1_X1_y411]
  exact Y_4_1_2_N1

theorem nf1_X1_y412 : X1 * Y_4_1_2 * X1⁻¹ ∈ N1U := by
  rw [nfeq1_X1_y412]
  exact mul_mem (Y_4_1_2_N1) (Y_4_1_3_N1)

theorem nf1_X1_y413 : X1 * Y_4_1_3 * X1⁻¹ ∈ N1U := by
  rw [nfeq1_X1_y413]
  exact Y_4_1_1_N1

theorem nf1_X1_y414 : X1 * Y_4_1_4 * X1⁻¹ ∈ N1U := by
  rw [nfeq1_X1_y414]
  exact Y_4_1_4_N1

theorem nf1_X2_y411 : X2 * Y_4_1_1 * X2⁻¹ ∈ N1U := by
  rw [nfeq1_X2_y411]
  exact Y_4_1_1_N1

theorem nf1_X2_y412 : X2 * Y_4_1_2 * X2⁻¹ ∈ N1U := by
  rw [nfeq1_X2_y412]
  exact Y_4_1_2_N1

theorem nf1_X2_y413 : X2 * Y_4_1_3 * X2⁻¹ ∈ N1U := by
  rw [nfeq1_X2_y413]
  exact Y_4_1_3_N1

theorem nf1_X2_y414 : X2 * Y_4_1_4 * X2⁻¹ ∈ N1U := by
  rw [nfeq1_X2_y414]
  exact Y_4_1_4_N1

theorem nf1_X3_y411 : X3 * Y_4_1_1 * X3⁻¹ ∈ N1U := by
  rw [nfeq1_X3_y411]
  exact Y_4_1_1_N1

theorem nf1_X3_y412 : X3 * Y_4_1_2 * X3⁻¹ ∈ N1U := by
  rw [nfeq1_X3_y412]
  exact Y_4_1_2_N1

theorem nf1_X3_y413 : X3 * Y_4_1_3 * X3⁻¹ ∈ N1U := by
  rw [nfeq1_X3_y413]
  exact Y_4_1_3_N1

theorem nf1_X3_y414 : X3 * Y_4_1_4 * X3⁻¹ ∈ N1U := by
  rw [nfeq1_X3_y414]
  exact Y_4_1_4_N1

theorem nf1_X4_y411 : X4 * Y_4_1_1 * X4⁻¹ ∈ N1U := by
  rw [nfeq1_X4_y411]
  exact Y_4_1_1_N1

theorem nf1_X4_y412 : X4 * Y_4_1_2 * X4⁻¹ ∈ N1U := by
  rw [nfeq1_X4_y412]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_3_N1)

theorem nf1_X4_y413 : X4 * Y_4_1_3 * X4⁻¹ ∈ N1U := by
  rw [nfeq1_X4_y413]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_2_N1)

theorem nf1_X4_y414 : X4 * Y_4_1_4 * X4⁻¹ ∈ N1U := by
  rw [nfeq1_X4_y414]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_4_N1)

theorem nb1_X1_y411 : X1⁻¹ * Y_4_1_1 * X1 ∈ N1U := by
  rw [nbeq1_X1_y411]
  exact Y_4_1_3_N1

theorem nb1_X1_y412 : X1⁻¹ * Y_4_1_2 * X1 ∈ N1U := by
  rw [nbeq1_X1_y412]
  exact Y_4_1_1_N1

theorem nb1_X1_y413 : X1⁻¹ * Y_4_1_3 * X1 ∈ N1U := by
  rw [nbeq1_X1_y413]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_2_N1)

theorem nb1_X1_y414 : X1⁻¹ * Y_4_1_4 * X1 ∈ N1U := by
  rw [nbeq1_X1_y414]
  exact Y_4_1_4_N1

theorem nb1_X2_y411 : X2⁻¹ * Y_4_1_1 * X2 ∈ N1U := by
  rw [nbeq1_X2_y411]
  exact Y_4_1_1_N1

theorem nb1_X2_y412 : X2⁻¹ * Y_4_1_2 * X2 ∈ N1U := by
  rw [nbeq1_X2_y412]
  exact Y_4_1_2_N1

theorem nb1_X2_y413 : X2⁻¹ * Y_4_1_3 * X2 ∈ N1U := by
  rw [nbeq1_X2_y413]
  exact Y_4_1_3_N1

theorem nb1_X2_y414 : X2⁻¹ * Y_4_1_4 * X2 ∈ N1U := by
  rw [nbeq1_X2_y414]
  exact Y_4_1_4_N1

theorem nb1_X3_y411 : X3⁻¹ * Y_4_1_1 * X3 ∈ N1U := by
  rw [nbeq1_X3_y411]
  exact Y_4_1_1_N1

theorem nb1_X3_y412 : X3⁻¹ * Y_4_1_2 * X3 ∈ N1U := by
  rw [nbeq1_X3_y412]
  exact Y_4_1_2_N1

theorem nb1_X3_y413 : X3⁻¹ * Y_4_1_3 * X3 ∈ N1U := by
  rw [nbeq1_X3_y413]
  exact Y_4_1_3_N1

theorem nb1_X3_y414 : X3⁻¹ * Y_4_1_4 * X3 ∈ N1U := by
  rw [nbeq1_X3_y414]
  exact Y_4_1_4_N1

theorem nb1_X4_y411 : X4⁻¹ * Y_4_1_1 * X4 ∈ N1U := by
  rw [nbeq1_X4_y411]
  exact Y_4_1_1_N1

theorem nb1_X4_y412 : X4⁻¹ * Y_4_1_2 * X4 ∈ N1U := by
  rw [nbeq1_X4_y412]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_3_N1)

theorem nb1_X4_y413 : X4⁻¹ * Y_4_1_3 * X4 ∈ N1U := by
  rw [nbeq1_X4_y413]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_2_N1)

theorem nb1_X4_y414 : X4⁻¹ * Y_4_1_4 * X4 ∈ N1U := by
  rw [nbeq1_X4_y414]
  exact mul_mem (Y_4_1_1_N1) (Y_4_1_4_N1)

theorem nf2_X1_y411 : X1 * Y_4_1_1 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y411]
  exact Y_4_1_2_N2

theorem nf2_X1_y412 : X1 * Y_4_1_2 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y412]
  exact mul_mem (Y_4_1_2_N2) (Y_4_1_3_N2)

theorem nf2_X1_y413 : X1 * Y_4_1_3 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y413]
  exact Y_4_1_1_N2

theorem nf2_X1_y414 : X1 * Y_4_1_4 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y414]
  exact Y_4_1_4_N2

theorem nf2_X1_y421 : X1 * Y_4_2_1 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y421]
  exact Y_4_2_1_N2

theorem nf2_X1_y422 : X1 * Y_4_2_2 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y422]
  exact Y_4_2_2_N2

theorem nf2_X1_y423 : X1 * Y_4_2_3 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y423]
  exact mul_mem (Y_4_2_1_N2) (Y_4_2_4_N2)

theorem nf2_X1_y424 : X1 * Y_4_2_4 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y424]
  exact mul_mem (mul_mem (mul_mem (mul_mem (Y_4_1_1_N2) (Y_4_1_4_N2)) (Y_4_2_4_N2)) (Y_4_2_2_N2)) (Y_4_2_5_N2)

theorem nf2_X1_y425 : X1 * Y_4_2_5 * X1⁻¹ ∈ N2U := by
  rw [nfeq2_X1_y425]
  exact mul_mem (Y_4_2_1_N2) (Y_4_2_3_N2)

theorem nf2_X2_y411 : X2 * Y_4_1_1 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y411]
  exact Y_4_1_1_N2

theorem nf2_X2_y412 : X2 * Y_4_1_2 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y412]
  exact Y_4_1_2_N2

theorem nf2_X2_y413 : X2 * Y_4_1_3 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y413]
  exact Y_4_1_3_N2

theorem nf2_X2_y414 : X2 * Y_4_1_4 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y414]
  exact Y_4_1_4_N2

theorem nf2_X2_y421 : X2 * Y_4_2_1 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y421]
  exact Y_4_2_1_N2

theorem nf2_X2_y422 : X2 * Y_4_2_2 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y422]
  exact mul_mem (Y_4_1_4_N2) (Y_4_2_2_N2)

theorem nf2_X2_y423 : X2 * Y_4_2_3 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y423]
  exact inv_mem Y_4_2_3_N2

theorem nf2_X2_y424 : X2 * Y_4_2_4 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y424]
  exact mul_mem (mul_mem (Y_4_1_2_N2) (Y_4_1_4_N2)) (Y_4_2_4_N2)

theorem nf2_X2_y425 : X2 * Y_4_2_5 * X2⁻¹ ∈ N2U := by
  rw [nfeq2_X2_y425]
  exact mul_mem (mul_mem (Y_4_1_3_N2) (Y_4_1_4_N2)) (Y_4_2_5_N2)

theorem nf2_X3_y411 : X3 * Y_4_1_1 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y411]
  exact Y_4_1_1_N2

theorem nf2_X3_y412 : X3 * Y_4_1_2 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y412]
  exact Y_4_1_2_N2

theorem nf2_X3_y413 : X3 * Y_4_1_3 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y413]
  exact Y_4_1_3_N2

theorem nf2_X3_y414 : X3 * Y_4_1_4 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y414]
  exact Y_4_1_4_N2

theorem nf2_X3_y421 : X3 * Y_4_2_1 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y421]
  exact Y_4_2_1_N2

theorem nf2_X3_y422 : X3 * Y_4_2_2 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y422]
  exact Y_4_2_2_N2

theorem nf2_X3_y423 : X3 * Y_4_2_3 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y423]
  exact Y_4_2_3_N2

theorem nf2_X3_y424 : X3 * Y_4_2_4 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y424]
  exact Y_4_2_4_N2

theorem nf2_X3_y425 : X3 * Y_4_2_5 * X3⁻¹ ∈ N2U := by
  rw [nfeq2_X3_y425]
  exact Y_4_2_5_N2

theorem nf2_X4_y411 : X4 * Y_4_1_1 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y411]
  exact Y_4_1_1_N2

theorem nf2_X4_y412 : X4 * Y_4_1_2 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y412]
  exact mul_mem (Y_4_1_1_N2) (Y_4_1_3_N2)

theorem nf2_X4_y413 : X4 * Y_4_1_3 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y413]
  exact mul_mem (Y_4_1_1_N2) (Y_4_1_2_N2)

theorem nf2_X4_y414 : X4 * Y_4_1_4 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y414]
  exact mul_mem (Y_4_1_1_N2) (Y_4_1_4_N2)

theorem nf2_X4_y421 : X4 * Y_4_2_1 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y421]
  exact mul_mem (Y_4_2_2_N2) (inv_mem Y_4_2_3_N2)

theorem nf2_X4_y422 : X4 * Y_4_2_2 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y422]
  exact Y_4_2_2_N2

theorem nf2_X4_y423 : X4 * Y_4_2_3 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y423]
  exact mul_mem (Y_4_2_2_N2) (Y_4_2_1_N2)

theorem nf2_X4_y424 : X4 * Y_4_2_4 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y424]
  exact mul_mem (mul_mem (mul_mem (Y_4_2_2_N2) (Y_4_2_1_N2)) (Y_4_2_3_N2)) (Y_4_2_5_N2)

theorem nf2_X4_y425 : X4 * Y_4_2_5 * X4⁻¹ ∈ N2U := by
  rw [nfeq2_X4_y425]
  exact mul_mem (mul_mem (mul_mem (Y_4_2_1_N2) (Y_4_2_4_N2)) (Y_4_2_2_N2)) (inv_mem Y_4_2_3_N2)

theorem nb2_X1_y411 : X1⁻¹ * Y_4_1_1 * X1 ∈ N2U := by
  rw [nbeq2_X1_y411]
  exact Y_4_1_3_N2

theorem nb2_X1_y412 : X1⁻¹ * Y_4_1_2 * X1 ∈ N2U := by
  rw [nbeq2_X1_y412]
  exact Y_4_1_1_N2

theorem nb2_X1_y413 : X1⁻¹ * Y_4_1_3 * X1 ∈ N2U := by
  rw [nbeq2_X1_y413]
  exact mul_mem (Y_4_1_1_N2) (Y_4_1_2_N2)

theorem nb2_X1_y414 : X1⁻¹ * Y_4_1_4 * X1 ∈ N2U := by
  rw [nbeq2_X1_y414]
  exact Y_4_1_4_N2

theorem nb2_X1_y421 : X1⁻¹ * Y_4_2_1 * X1 ∈ N2U := by
  rw [nbeq2_X1_y421]
  exact Y_4_2_1_N2

theorem nb2_X1_y422 : X1⁻¹ * Y_4_2_2 * X1 ∈ N2U := by
  rw [nbeq2_X1_y422]
  exact Y_4_2_2_N2

theorem nb2_X1_y423 : X1⁻¹ * Y_4_2_3 * X1 ∈ N2U := by
  rw [nbeq2_X1_y423]
  exact mul_mem (Y_4_2_1_N2) (Y_4_2_5_N2)

theorem nb2_X1_y424 : X1⁻¹ * Y_4_2_4 * X1 ∈ N2U := by
  rw [nbeq2_X1_y424]
  exact mul_mem (Y_4_2_1_N2) (Y_4_2_3_N2)

theorem nb2_X1_y425 : X1⁻¹ * Y_4_2_5 * X1 ∈ N2U := by
  rw [nbeq2_X1_y425]
  exact mul_mem (mul_mem (mul_mem (mul_mem (Y_4_1_3_N2) (Y_4_2_1_N2)) (Y_4_2_2_N2)) (Y_4_2_3_N2)) (Y_4_2_4_N2)

theorem nb2_X2_y411 : X2⁻¹ * Y_4_1_1 * X2 ∈ N2U := by
  rw [nbeq2_X2_y411]
  exact Y_4_1_1_N2

theorem nb2_X2_y412 : X2⁻¹ * Y_4_1_2 * X2 ∈ N2U := by
  rw [nbeq2_X2_y412]
  exact Y_4_1_2_N2

theorem nb2_X2_y413 : X2⁻¹ * Y_4_1_3 * X2 ∈ N2U := by
  rw [nbeq2_X2_y413]
  exact Y_4_1_3_N2

theorem nb2_X2_y414 : X2⁻¹ * Y_4_1_4 * X2 ∈ N2U := by
  rw [nbeq2_X2_y414]
  exact Y_4_1_4_N2

theorem nb2_X2_y421 : X2⁻¹ * Y_4_2_1 * X2 ∈ N2U := by
  rw [nbeq2_X2_y421]
  exact Y_4_2_1_N2

theorem nb2_X2_y422 : X2⁻¹ * Y_4_2_2 * X2 ∈ N2U := by
  rw [nbeq2_X2_y422]
  exact mul_mem (Y_4_1_4_N2) (Y_4_2_2_N2)

theorem nb2_X2_y423 : X2⁻¹ * Y_4_2_3 * X2 ∈ N2U := by
  rw [nbeq2_X2_y423]
  exact inv_mem Y_4_2_3_N2

theorem nb2_X2_y424 : X2⁻¹ * Y_4_2_4 * X2 ∈ N2U := by
  rw [nbeq2_X2_y424]
  exact mul_mem (mul_mem (Y_4_1_2_N2) (Y_4_1_4_N2)) (Y_4_2_4_N2)

theorem nb2_X2_y425 : X2⁻¹ * Y_4_2_5 * X2 ∈ N2U := by
  rw [nbeq2_X2_y425]
  exact mul_mem (mul_mem (Y_4_1_3_N2) (Y_4_1_4_N2)) (Y_4_2_5_N2)

theorem nb2_X3_y411 : X3⁻¹ * Y_4_1_1 * X3 ∈ N2U := by
  rw [nbeq2_X3_y411]
  exact Y_4_1_1_N2

theorem nb2_X3_y412 : X3⁻¹ * Y_4_1_2 * X3 ∈ N2U := by
  rw [nbeq2_X3_y412]
  exact Y_4_1_2_N2

theorem nb2_X3_y413 : X3⁻¹ * Y_4_1_3 * X3 ∈ N2U := by
  rw [nbeq2_X3_y413]
  exact Y_4_1_3_N2

theorem nb2_X3_y414 : X3⁻¹ * Y_4_1_4 * X3 ∈ N2U := by
  rw [nbeq2_X3_y414]
  exact Y_4_1_4_N2

theorem nb2_X3_y421 : X3⁻¹ * Y_4_2_1 * X3 ∈ N2U := by
  rw [nbeq2_X3_y421]
  exact Y_4_2_1_N2

theorem nb2_X3_y422 : X3⁻¹ * Y_4_2_2 * X3 ∈ N2U := by
  rw [nbeq2_X3_y422]
  exact Y_4_2_2_N2

theorem nb2_X3_y423 : X3⁻¹ * Y_4_2_3 * X3 ∈ N2U := by
  rw [nbeq2_X3_y423]
  exact Y_4_2_3_N2

theorem nb2_X3_y424 : X3⁻¹ * Y_4_2_4 * X3 ∈ N2U := by
  rw [nbeq2_X3_y424]
  exact Y_4_2_4_N2

theorem nb2_X3_y425 : X3⁻¹ * Y_4_2_5 * X3 ∈ N2U := by
  rw [nbeq2_X3_y425]
  exact Y_4_2_5_N2

theorem nb2_X4_y411 : X4⁻¹ * Y_4_1_1 * X4 ∈ N2U := by
  rw [nbeq2_X4_y411]
  exact Y_4_1_1_N2

theorem nb2_X4_y412 : X4⁻¹ * Y_4_1_2 * X4 ∈ N2U := by
  rw [nbeq2_X4_y412]
  exact mul_mem (Y_4_1_1_N2) (Y_4_1_3_N2)

theorem nb2_X4_y413 : X4⁻¹ * Y_4_1_3 * X4 ∈ N2U := by
  rw [nbeq2_X4_y413]
  exact mul_mem (Y_4_1_1_N2) (Y_4_1_2_N2)

theorem nb2_X4_y414 : X4⁻¹ * Y_4_1_4 * X4 ∈ N2U := by
  rw [nbeq2_X4_y414]
  exact mul_mem (Y_4_1_1_N2) (Y_4_1_4_N2)

theorem nb2_X4_y421 : X4⁻¹ * Y_4_2_1 * X4 ∈ N2U := by
  rw [nbeq2_X4_y421]
  exact mul_mem (Y_4_2_2_N2) (Y_4_2_3_N2)

theorem nb2_X4_y422 : X4⁻¹ * Y_4_2_2 * X4 ∈ N2U := by
  rw [nbeq2_X4_y422]
  exact Y_4_2_2_N2

theorem nb2_X4_y423 : X4⁻¹ * Y_4_2_3 * X4 ∈ N2U := by
  rw [nbeq2_X4_y423]
  exact mul_mem (Y_4_2_1_N2) (Y_4_2_2_N2)

theorem nb2_X4_y424 : X4⁻¹ * Y_4_2_4 * X4 ∈ N2U := by
  rw [nbeq2_X4_y424]
  exact mul_mem (mul_mem (mul_mem (Y_4_2_1_N2) (Y_4_2_3_N2)) (Y_4_2_5_N2)) (Y_4_2_2_N2)

theorem nb2_X4_y425 : X4⁻¹ * Y_4_2_5 * X4 ∈ N2U := by
  rw [nbeq2_X4_y425]
  exact mul_mem (mul_mem (mul_mem (Y_4_2_2_N2) (Y_4_2_1_N2)) (Y_4_2_4_N2)) (Y_4_2_3_N2)

theorem N1_conjf : ∀ g ∈ G4, ∀ y ∈ L1, g * y * g⁻¹ ∈ Subgroup.closure (L1) := by
  rintro ⟨g, hg⟩ hgS
  simp only [G4, Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff] at hgS
  rcases hgS with rfl | rfl | rfl | rfl
  · rintro _ (rfl | rfl | rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X1_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X1_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X1_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X1_y414]
  · rintro _ (rfl | rfl | rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X2_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X2_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X2_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X2_y414]
  · rintro _ (rfl | rfl | rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X3_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X3_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X3_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X3_y414]
  · rintro _ (rfl | rfl | rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X4_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X4_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X4_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nf1_X4_y414]

theorem N1_conjb : ∀ g ∈ G4, ∀ y ∈ L1, g⁻¹ * y * g ∈ Subgroup.closure (L1) := by
  rintro ⟨g, hg⟩ hgS
  simp only [G4, Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff] at hgS
  rcases hgS with rfl | rfl | rfl | rfl
  · rintro _ (rfl | rfl | rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X1_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X1_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X1_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X1_y414]
  · rintro _ (rfl | rfl | rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X2_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X2_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X2_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X2_y414]
  · rintro _ (rfl | rfl | rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X3_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X3_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X3_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X3_y414]
  · rintro _ (rfl | rfl | rfl | rfl)
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X4_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X4_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X4_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1)) nb1_X4_y414]

instance N1_normal : N1.Normal :=
  Subgroup.normal_closure_of_closure_eq_top closure_G4 N1_conjf N1_conjb

theorem N2_conjf : ∀ g ∈ G4, ∀ y ∈ L1 ∪ L2, g * y * g⁻¹ ∈ Subgroup.closure (L1 ∪ L2) := by
  rintro ⟨g, hg⟩ hgS
  simp only [G4, Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff] at hgS
  rcases hgS with rfl | rfl | rfl | rfl
  · rintro _ ((rfl | rfl | rfl | rfl) | (rfl | rfl | rfl | rfl | rfl))
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y414, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y421, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y422, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y423, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y424, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X1_y425]
  · rintro _ ((rfl | rfl | rfl | rfl) | (rfl | rfl | rfl | rfl | rfl))
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y414, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y421, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y422, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y423, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y424, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X2_y425]
  · rintro _ ((rfl | rfl | rfl | rfl) | (rfl | rfl | rfl | rfl | rfl))
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y414, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y421, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y422, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y423, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y424, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X3_y425]
  · rintro _ ((rfl | rfl | rfl | rfl) | (rfl | rfl | rfl | rfl | rfl))
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y414, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y421, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y422, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y423, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y424, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nf2_X4_y425]

theorem N2_conjb : ∀ g ∈ G4, ∀ y ∈ L1 ∪ L2, g⁻¹ * y * g ∈ Subgroup.closure (L1 ∪ L2) := by
  rintro ⟨g, hg⟩ hgS
  simp only [G4, Set.mem_preimage, Set.mem_insert_iff, Set.mem_singleton_iff] at hgS
  rcases hgS with rfl | rfl | rfl | rfl
  · rintro _ ((rfl | rfl | rfl | rfl) | (rfl | rfl | rfl | rfl | rfl))
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y414, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y421, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y422, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y423, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y424, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X1_y425]
  · rintro _ ((rfl | rfl | rfl | rfl) | (rfl | rfl | rfl | rfl | rfl))
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y414, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y421, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y422, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y423, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y424, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X2_y425]
  · rintro _ ((rfl | rfl | rfl | rfl) | (rfl | rfl | rfl | rfl | rfl))
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y414, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y421, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y422, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y423, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y424, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X3_y425]
  · rintro _ ((rfl | rfl | rfl | rfl) | (rfl | rfl | rfl | rfl | rfl))
    exacts [Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y411, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y412, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y413, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y414, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y421, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y422, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y423, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y424, Subgroup.mem_of_mem_map_subtype (N := Subgroup.closure (L1 ∪ L2)) nb2_X4_y425]

instance N2_normal : N2.Normal :=
  Subgroup.normal_closure_of_closure_eq_top closure_G4 N2_conjf N2_conjb

theorem hS1 : ∀ a ∈ L1, ∀ b ∈ L1, a * b * a⁻¹ * b⁻¹ ∈ (⊥ : Subgroup ↥KU4) := by
  rintro _ (rfl | rfl | rfl | rfl) _ (rfl | rfl | rfl | rfl)
  exacts [Subgroup.commutator_self_mem _, cm_y411_y412, cm_y411_y413, cm_y411_y414, Subgroup.commutator_swap_mem cm_y411_y412, Subgroup.commutator_self_mem _, cm_y412_y413, cm_y412_y414, Subgroup.commutator_swap_mem cm_y411_y413, Subgroup.commutator_swap_mem cm_y412_y413, Subgroup.commutator_self_mem _, cm_y413_y414, Subgroup.commutator_swap_mem cm_y411_y414, Subgroup.commutator_swap_mem cm_y412_y414, Subgroup.commutator_swap_mem cm_y413_y414, Subgroup.commutator_self_mem _]
theorem hS2 : ∀ a ∈ L2, ∀ b ∈ L2, a * b * a⁻¹ * b⁻¹ ∈ N1 := by
  rintro _ (rfl | rfl | rfl | rfl | rfl) _ (rfl | rfl | rfl | rfl | rfl)
  exacts [Subgroup.commutator_self_mem _, cm_y421_y422, cm_y421_y423, cm_y421_y424, cm_y421_y425, Subgroup.commutator_swap_mem cm_y421_y422, Subgroup.commutator_self_mem _, cm_y422_y423, cm_y422_y424, cm_y422_y425, Subgroup.commutator_swap_mem cm_y421_y423, Subgroup.commutator_swap_mem cm_y422_y423, Subgroup.commutator_self_mem _, cm_y423_y424, cm_y423_y425, Subgroup.commutator_swap_mem cm_y421_y424, Subgroup.commutator_swap_mem cm_y422_y424, Subgroup.commutator_swap_mem cm_y423_y424, Subgroup.commutator_self_mem _, cm_y424_y425, Subgroup.commutator_swap_mem cm_y421_y425, Subgroup.commutator_swap_mem cm_y422_y425, Subgroup.commutator_swap_mem cm_y423_y425, Subgroup.commutator_swap_mem cm_y424_y425, Subgroup.commutator_self_mem _]
/-- The first layer is abelian: `N1` is killed. -/
theorem kill1 : KillsWitnessFree N1 := by
  have := Subgroup.commutator_mem_of_mem_sup_closure (⊥ : Subgroup ↥KU4) L1 hS1
  rw [bot_sup_eq] at this
  exact killsWitnessFree_of_abelian_layer ⊥ N1 killsWitnessFree_bot this
/-- The second layer is abelian modulo `N1`: `N2` is killed. -/
theorem kill2 : KillsWitnessFree N2 := by
  have := Subgroup.commutator_mem_of_mem_sup_closure N1 L2 hS2
  rw [N1, ← Subgroup.closure_union] at this
  exact killsWitnessFree_of_abelian_layer N1 N2 kill1 this
abbrev AU : Subgroup U := (Subgroup.normalClosure {c ^ 2} ⊔ N2).map KU4.subtype
abbrev BU : Subgroup U := (Subgroup.normalClosure {r} ⊔ N2).map KU4.subtype
theorem N2U_le_AU : N2U ≤ AU := Subgroup.map_mono le_sup_right
theorem N2U_le_BU : N2U ≤ BU := Subgroup.map_mono le_sup_right
theorem cc_A : Cc_4 * Cc_4 ∈ AU :=
  ⟨c ^ 2, Subgroup.mem_sup_left (Subgroup.subset_normalClosure (Set.mem_singleton _)), by decide +kernel⟩
theorem r_B : R_4 ∈ BU :=
  ⟨r, Subgroup.mem_sup_left (Subgroup.subset_normalClosure (Set.mem_singleton _)), rfl⟩

theorem Cc4_4_N2 : Cc4_4 ∈ N2U := by
  rw [Cc4_4_abm_eq]
  exact mul_mem (mul_mem (mul_mem (Y_4_1_1_N2) (Y_4_1_2_N2)) (Y_4_1_4_N2)) (Y_4_2_4_N2)

theorem Tsq_4_N2 : Tsq_4 ∈ N2U := by
  rw [Tsq_4_abm_eq]
  exact Y_4_2_2_N2

theorem Tcc_4_N2 : Tcc_4 ∈ N2U := by
  rw [Tcc_4_abm_eq]
  exact mul_mem (Y_4_2_2_N2) (Y_4_2_5_N2)

theorem X1_RELC2_h_4_N2 : X1_RELC2_h_4 ∈ N2U := by
  rw [X1_RELC2_h_4_abm_eq]
  exact mul_mem (mul_mem (mul_mem (Y_4_1_1_N2) (Y_4_1_2_N2)) (Y_4_2_1_N2)) (inv_mem Y_4_2_3_N2)

theorem X1_RELR_h_4_N2 : X1_RELR_h_4 ∈ N2U := by
  rw [X1_RELR_h_4_abm_eq]
  exact mul_mem (mul_mem (Y_4_1_1_N2) (Y_4_1_4_N2)) (Y_4_2_2_N2)

theorem X2_RELC2_h_4_N2 : X2_RELC2_h_4 ∈ N2U := by
  rw [X2_RELC2_h_4_abm_eq]
  exact Y_4_2_1_N2

theorem X2_RELR_h_4_N2 : X2_RELR_h_4 ∈ N2U := by
  rw [X2_RELR_h_4_abm_eq]
  exact Y_4_2_1_N2

theorem X3_RELC2_h_4_N2 : X3_RELC2_h_4 ∈ N2U := by
  rw [X3_RELC2_h_4_abm_eq]
  exact Y_4_1_1_N2

theorem X3_RELR_h_4_N2 : X3_RELR_h_4 ∈ N2U := by
  rw [X3_RELR_h_4_abm_eq]
  exact Y_4_1_1_N2

theorem X4_RELC2_h_4_N2 : X4_RELC2_h_4 ∈ N2U := by
  rw [X4_RELC2_h_4_abm_eq]
  exact mul_mem (mul_mem (Y_4_1_1_N2) (Y_4_2_5_N2)) (Y_4_2_4_N2)

theorem X4_RELR_h_4_N2 : X4_RELR_h_4 ∈ N2U := by
  rw [X4_RELR_h_4_abm_eq]
  exact mul_mem (mul_mem (Y_4_2_2_N2) (Y_4_2_1_N2)) (inv_mem Y_4_2_3_N2)

theorem Nc_4_4_A : Nc_4_4 ∈ AU := by
  rw [Nc_4_4_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X1_K4) (cc_A)

theorem Nc_4_2_A : Nc_4_2 ∈ AU := by
  rw [Nc_4_2_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K4) (cc_A)

theorem Nc_4_3_A : Nc_4_3 ∈ AU := by
  rw [Nc_4_3_eq]
  exact Subgroup.conj_mem_map_subtype (X4_K4) (cc_A)

theorem X1_A : X1 ∈ AU := by
  rw [X1_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (Nc_4_4_A) (Nc_4_2_A)) (Nc_4_3_A)) (N2U_le_AU X1_RELC2_h_4_N2)

theorem Nr_4_1_B : Nr_4_1 ∈ BU := by
  rw [Nr_4_1_eq]
  exact r_B

theorem Nr_4_2_B : Nr_4_2 ∈ BU := by
  rw [Nr_4_2_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K4) (r_B)

theorem X1_B : X1 ∈ BU := by
  rw [X1_relr_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Nr_4_1_B) (inv_mem Nr_4_2_B)) (inv_mem Nr_4_1_B)) (inv_mem Nr_4_2_B)) (inv_mem Nr_4_1_B)) (inv_mem Nr_4_2_B)) (N2U_le_BU X1_RELR_h_4_N2)

theorem X2_A : X2 ∈ AU := by
  rw [X2_relc2_eq]
  exact N2U_le_AU X2_RELC2_h_4_N2

theorem X2_B : X2 ∈ BU := by
  rw [X2_relr_eq]
  exact N2U_le_BU X2_RELR_h_4_N2

theorem X3_A : X3 ∈ AU := by
  rw [X3_relc2_eq]
  exact N2U_le_AU X3_RELC2_h_4_N2

theorem X3_B : X3 ∈ BU := by
  rw [X3_relr_eq]
  exact N2U_le_BU X3_RELR_h_4_N2

theorem Nc_4_1_A : Nc_4_1 ∈ AU := by
  rw [Nc_4_1_eq]
  exact cc_A

theorem X4_A : X4 ∈ AU := by
  rw [X4_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (Nc_4_1_A) (Nc_4_3_A)) (Nc_4_1_A)) (N2U_le_AU X4_RELC2_h_4_N2)

theorem X4_B : X4 ∈ BU := by
  rw [X4_relr_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nr_4_2_B) (Nr_4_1_B)) (Nr_4_2_B)) (Nr_4_1_B)) (inv_mem Nr_4_2_B)) (Nr_4_1_B)) (N2U_le_BU X4_RELR_h_4_N2)

theorem hc : c ^ 4 ∈ N2 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((c ^ 4 : ↥KU4) : U) = Cc4_4 by decide +kernel]
  exact Cc4_4_N2
theorem ht : t ^ 2 ∈ N2 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((t ^ 2 : ↥KU4) : U) = Tsq_4 by decide +kernel]
  exact Tsq_4_N2
theorem htc : t * c * t⁻¹ * c ∈ N2 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((t * c * t⁻¹ * c : ↥KU4) : U) = Tcc_4 by decide +kernel]
  exact Tcc_4_N2
theorem hr : r ^ 3 ∈ N2 := by
  rw [show r ^ 3 = 1 by decide +kernel]
  exact one_mem _
theorem h1 : (⊤ : Subgroup ↥KU4) ≤ Subgroup.normalClosure {c ^ 2} ⊔ N2 := by
  have hle : KU4 ≤ AU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [X1_A, X2_A, X3_A, X4_A])
  exact fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem h2 : (⊤ : Subgroup ↥KU4) ≤ Subgroup.normalClosure {r} ⊔ N2 := by
  have hle : KU4 ≤ BU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [X1_B, X2_B, X3_B, X4_B])
  exact fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
/-- **`K4` is killed** (abelian layers `N1 < N2`, then the relative witness `c, t, r` over `N2`). -/
theorem wit : KillTop ↥KU4 :=
  killTop_of_killsWitnessFree_top (killsWitnessFree_of_witness_rel N2 ⊤ kill2 c t r hc ht htc hr h1 h2)

end W4

end CDCompact.Th248
