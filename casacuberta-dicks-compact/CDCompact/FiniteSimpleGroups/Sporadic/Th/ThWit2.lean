/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThBase
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThWit2L1

/-!
# `Th` in dimension `248`: no witness-free simple quotient of `K2` (relative witness)

Part 4 of `Th/ThFour.lean`. `K2 = C(2A) = 2¹⁺⁸.A₉` (order `92897280`, centralizer of `a`).
* Layer 0 (absolute): `c0` of order `4`, inverted by the involution `t0`, `r` of order `3`, and
  `c0²` is a product of `K2`-conjugates of `r^{±1}` (`CN30`). So `H0 = ⟨⟨c0²⟩⟩` (`= O₂(K2)`, order
  `512`) is killed (`killsWitnessFree_of_witness`).
* Layer 1 (relative over `H0`): `c, t` with `c⁴, t², t c t⁻¹ c ∈ H0` (`REL0`: products of conjugates
  `Hc` of `c0²`), and every generator of `K2` is a product of conjugates of `c²` (resp. of `r^{±1}`)
  times elements of `H0` (`RELC2`, `RELR`). So `K2` is killed (`killsWitnessFree_of_witness_rel`).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Th248

open TauCeti TauCeti.Sporadic

namespace W2

theorem C0_2_K : C0_2 ∈ KU2 := by
  rw [C0_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X4_K2) (X8_K2)) (X6_K2)) (X7_K2)) (X3_K2)) (X1_K2)) (X4_K2)) (inv_mem X7_K2)) (inv_mem X5_K2)) (X4_K2)) (X1_K2)) (X3_K2)) (X1_K2)) (X4_K2)) (X1_K2)) (X8_K2)

theorem T0_2_K : T0_2 ∈ KU2 := by
  rw [T0_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X8_K2) (inv_mem X4_K2)) (X1_K2)) (inv_mem X8_K2)) (X7_K2)) (X4_K2)

theorem R_2_K : R_2 ∈ KU2 := by
  rw [R_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X8_K2) (inv_mem X1_K2)) (inv_mem X1_K2)) (inv_mem X3_K2)) (inv_mem X1_K2)) (inv_mem X7_K2)) (inv_mem X4_K2)) (inv_mem X3_K2)) (inv_mem X7_K2)) (inv_mem X4_K2)) (inv_mem X1_K2)) (inv_mem X3_K2)) (inv_mem X7_K2)) (inv_mem X6_K2)) (inv_mem X7_K2)) (inv_mem X1_K2)

theorem Cc_2_K : Cc_2 ∈ KU2 := by
  rw [Cc_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X8_K2) (X1_K2)) (X4_K2)) (inv_mem X1_K2)) (inv_mem X1_K2)) (X7_K2)) (X4_K2)) (X7_K2)) (X4_K2)

theorem T_2_K : T_2 ∈ KU2 := by
  rw [T_2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem X4_K2) (inv_mem X1_K2)) (inv_mem X1_K2)) (X5_K2)) (X7_K2)) (X4_K2)) (inv_mem X1_K2)) (inv_mem X7_K2)) (inv_mem X4_K2)) (inv_mem X8_K2)

def c0 : ↥KU2 := ⟨C0_2, C0_2_K⟩
def t0 : ↥KU2 := ⟨T0_2, T0_2_K⟩
def r : ↥KU2 := ⟨R_2, R_2_K⟩
def c : ↥KU2 := ⟨Cc_2, Cc_2_K⟩
def t : ↥KU2 := ⟨T_2, T_2_K⟩
/-- `H0 = ⟨⟨c0²⟩⟩` (`= O₂(K2) = 2¹⁺⁸`). -/
def H0 : Subgroup ↥KU2 := Subgroup.normalClosure {c0 ^ 2}
instance : H0.Normal := Subgroup.normalClosure_normal
abbrev H0U : Subgroup U := H0.map KU2.subtype
abbrev NRU : Subgroup U := (Subgroup.normalClosure {r}).map KU2.subtype
abbrev AU : Subgroup U := (Subgroup.normalClosure {c ^ 2} ⊔ H0).map KU2.subtype
abbrev BU : Subgroup U := (Subgroup.normalClosure {r} ⊔ H0).map KU2.subtype
theorem c0sq_H0 : C0SQ_2 ∈ H0U :=
  ⟨c0 ^ 2, Subgroup.subset_normalClosure (Set.mem_singleton _), by decide +kernel⟩
theorem r_NR : R_2 ∈ NRU := ⟨r, Subgroup.subset_normalClosure (Set.mem_singleton _), rfl⟩
theorem H0U_le_AU : H0U ≤ AU := Subgroup.map_mono le_sup_right
theorem H0U_le_BU : H0U ≤ BU := Subgroup.map_mono le_sup_right
theorem cc_A : Cc_2 * Cc_2 ∈ AU :=
  ⟨c ^ 2, Subgroup.mem_sup_left (Subgroup.subset_normalClosure (Set.mem_singleton _)), by decide +kernel⟩
theorem r_B : R_2 ∈ BU :=
  ⟨r, Subgroup.mem_sup_left (Subgroup.subset_normalClosure (Set.mem_singleton _)), rfl⟩

theorem C0SQ_2_NR : C0SQ_2 ∈ NRU := by
  rw [C0SQ_2_cn30_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR)) (r_NR)) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (Subgroup.conj_mem_map_subtype (X1_K2) (r_NR))) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (Subgroup.conj_mem_map_subtype (X1_K2) (inv_mem r_NR))) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (r_NR)) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (Subgroup.conj_mem_map_subtype (X1_K2) (inv_mem r_NR))) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (Subgroup.conj_mem_map_subtype (X1_K2) (inv_mem r_NR))) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (r_NR)) (Subgroup.conj_mem_map_subtype (X1_K2) (inv_mem r_NR))) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (r_NR)) (Subgroup.conj_mem_map_subtype (X3_K2) (inv_mem r_NR))) (Subgroup.conj_mem_map_subtype (X1_K2) (inv_mem r_NR))) (inv_mem r_NR)) (Subgroup.conj_mem_map_subtype (X1_K2) (r_NR))) (inv_mem r_NR)) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (Subgroup.conj_mem_map_subtype (X1_K2) (inv_mem r_NR))) (inv_mem r_NR)) (Subgroup.conj_mem_map_subtype (X3_K2) (inv_mem r_NR))) (inv_mem r_NR)) (Subgroup.conj_mem_map_subtype (X1_K2) (inv_mem r_NR))) (r_NR)) (Subgroup.conj_mem_map_subtype (X3_K2) (inv_mem r_NR))) (inv_mem r_NR)) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (Subgroup.conj_mem_map_subtype (X1_K2) (inv_mem r_NR))) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))) (r_NR)) (Subgroup.conj_mem_map_subtype (X3_K2) (r_NR))

theorem Hc_2_2_H0 : Hc_2_2 ∈ H0U := by
  rw [Hc_2_2_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K2) (c0sq_H0)

theorem Hc_2_3_H0 : Hc_2_3 ∈ H0U := by
  rw [Hc_2_3_eq]
  exact Subgroup.conj_mem_map_subtype (X3_K2) (c0sq_H0)

theorem Hc_2_7_H0 : Hc_2_7 ∈ H0U := by
  rw [Hc_2_7_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X1_K2) (c0sq_H0)

theorem Hc_2_4_H0 : Hc_2_4 ∈ H0U := by
  rw [Hc_2_4_eq]
  exact Subgroup.conj_mem_map_subtype (X4_K2) (c0sq_H0)

theorem Cc4_2_H0 : Cc4_2 ∈ H0U := by
  rw [Cc4_2_rel0_eq]
  exact mul_mem (mul_mem (mul_mem (Hc_2_2_H0) (Hc_2_3_H0)) (Hc_2_7_H0)) (Hc_2_4_H0)

theorem Hc_2_1_H0 : Hc_2_1 ∈ H0U := by
  rw [Hc_2_1_eq]
  exact c0sq_H0

theorem Hc_2_8_H0 : Hc_2_8 ∈ H0U := by
  rw [Hc_2_8_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X1_K2) (X1_K2)) (c0sq_H0)

theorem Tsq_2_H0 : Tsq_2 ∈ H0U := by
  rw [Tsq_2_rel0_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (Hc_2_1_H0) (Hc_2_2_H0)) (Hc_2_3_H0)) (Hc_2_7_H0)) (Hc_2_8_H0)

theorem Tcc_2_H0 : Tcc_2 ∈ H0U := by
  rw [Tcc_2_rel0_eq]
  exact mul_mem (mul_mem (Hc_2_1_H0) (Hc_2_8_H0)) (Hc_2_1_H0)

theorem Nc_2_4_A : Nc_2_4 ∈ AU := by
  rw [Nc_2_4_eq]
  exact Subgroup.conj_mem_map_subtype (X8_K2) (cc_A)

theorem Nc_2_3_A : Nc_2_3 ∈ AU := by
  rw [Nc_2_3_eq]
  exact Subgroup.conj_mem_map_subtype (X3_K2) (cc_A)

theorem Nc_2_2_A : Nc_2_2 ∈ AU := by
  rw [Nc_2_2_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K2) (cc_A)

theorem Nc_2_5_A : Nc_2_5 ∈ AU := by
  rw [Nc_2_5_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X1_K2) (X1_K2)) (cc_A)

theorem Hc_2_1_A : Hc_2_1 ∈ AU := by
  rw [Hc_2_1_eq]
  exact H0U_le_AU c0sq_H0

theorem Hc_2_3_A : Hc_2_3 ∈ AU := by
  rw [Hc_2_3_eq]
  exact Subgroup.conj_mem_map_subtype (X3_K2) (H0U_le_AU c0sq_H0)

theorem Hc_2_4_A : Hc_2_4 ∈ AU := by
  rw [Hc_2_4_eq]
  exact Subgroup.conj_mem_map_subtype (X4_K2) (H0U_le_AU c0sq_H0)

theorem Hc_2_8_A : Hc_2_8 ∈ AU := by
  rw [Hc_2_8_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X1_K2) (X1_K2)) (H0U_le_AU c0sq_H0)

theorem Hc_2_7_A : Hc_2_7 ∈ AU := by
  rw [Hc_2_7_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X1_K2) (H0U_le_AU c0sq_H0)

theorem X1_A : X1 ∈ AU := by
  rw [X1_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nc_2_4_A) (Nc_2_3_A)) (Nc_2_2_A)) (Nc_2_5_A)) (Hc_2_1_A)) (Hc_2_3_A)) (Hc_2_4_A)) (Hc_2_8_A)) (Hc_2_7_A)

theorem Nr_2_3_B : Nr_2_3 ∈ BU := by
  rw [Nr_2_3_eq]
  exact Subgroup.conj_mem_map_subtype (X3_K2) (r_B)

theorem Nr_2_1_B : Nr_2_1 ∈ BU := by
  rw [Nr_2_1_eq]
  exact r_B

theorem Nr_2_2_B : Nr_2_2 ∈ BU := by
  rw [Nr_2_2_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K2) (r_B)

theorem Hc_2_6_B : Hc_2_6 ∈ BU := by
  rw [Hc_2_6_eq]
  exact Subgroup.conj_mem_map_subtype (X8_K2) (H0U_le_BU c0sq_H0)

theorem Hc_2_8_B : Hc_2_8 ∈ BU := by
  rw [Hc_2_8_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (X1_K2) (X1_K2)) (H0U_le_BU c0sq_H0)

theorem Hc_2_4_B : Hc_2_4 ∈ BU := by
  rw [Hc_2_4_eq]
  exact Subgroup.conj_mem_map_subtype (X4_K2) (H0U_le_BU c0sq_H0)

theorem X1_B : X1 ∈ BU := by
  rw [X1_relr_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (inv_mem Nr_2_3_B) (inv_mem Nr_2_1_B)) (inv_mem Nr_2_2_B)) (Nr_2_1_B)) (inv_mem Nr_2_2_B)) (Nr_2_3_B)) (Nr_2_1_B)) (Nr_2_2_B)) (Hc_2_6_B)) (Hc_2_8_B)) (Hc_2_4_B)

theorem Nc_2_1_A : Nc_2_1 ∈ AU := by
  rw [Nc_2_1_eq]
  exact cc_A

theorem Nc_2_6_A : Nc_2_6 ∈ AU := by
  rw [Nc_2_6_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X3_K2) (X7_K2)) (X4_K2)) (inv_mem X8_K2)) (X1_K2)) (X8_K2)) (cc_A)

theorem Nc_2_7_A : Nc_2_7 ∈ AU := by
  rw [Nc_2_7_eq]
  exact Subgroup.conj_mem_map_subtype (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (X7_K2) (X4_K2)) (X3_K2)) (inv_mem X1_K2)) (X5_K2)) (X8_K2)) (cc_A)

theorem Hc_2_2_A : Hc_2_2 ∈ AU := by
  rw [Hc_2_2_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K2) (H0U_le_AU c0sq_H0)

theorem Hc_2_6_A : Hc_2_6 ∈ AU := by
  rw [Hc_2_6_eq]
  exact Subgroup.conj_mem_map_subtype (X8_K2) (H0U_le_AU c0sq_H0)

theorem Hc_2_5_A : Hc_2_5 ∈ AU := by
  rw [Hc_2_5_eq]
  exact Subgroup.conj_mem_map_subtype (X7_K2) (H0U_le_AU c0sq_H0)

theorem X3_A : X3 ∈ AU := by
  rw [X3_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nc_2_1_A) (Nc_2_6_A)) (Nc_2_7_A)) (Nc_2_3_A)) (Nc_2_5_A)) (Nc_2_3_A)) (Nc_2_2_A)) (Nc_2_7_A)) (Nc_2_6_A)) (Hc_2_1_A)) (Hc_2_2_A)) (Hc_2_4_A)) (Hc_2_6_A)) (Hc_2_5_A)) (Hc_2_8_A)

theorem Hc_2_3_B : Hc_2_3 ∈ BU := by
  rw [Hc_2_3_eq]
  exact Subgroup.conj_mem_map_subtype (X3_K2) (H0U_le_BU c0sq_H0)

theorem Hc_2_5_B : Hc_2_5 ∈ BU := by
  rw [Hc_2_5_eq]
  exact Subgroup.conj_mem_map_subtype (X7_K2) (H0U_le_BU c0sq_H0)

theorem Hc_2_7_B : Hc_2_7 ∈ BU := by
  rw [Hc_2_7_eq]
  exact Subgroup.conj_mem_map_subtype (inv_mem X1_K2) (H0U_le_BU c0sq_H0)

theorem X3_B : X3 ∈ BU := by
  rw [X3_relr_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nr_2_1_B) (Nr_2_3_B)) (Nr_2_1_B)) (Nr_2_3_B)) (Nr_2_1_B)) (Nr_2_3_B)) (Nr_2_1_B)) (Hc_2_3_B)) (Hc_2_5_B)) (Hc_2_8_B)) (Hc_2_7_B)

theorem X4_A : X4 ∈ AU := by
  rw [X4_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nc_2_7_A) (Nc_2_2_A)) (Nc_2_7_A)) (Hc_2_1_A)) (Hc_2_4_A)) (Hc_2_5_A)) (Hc_2_7_A)) (Hc_2_8_A)

theorem Hc_2_1_B : Hc_2_1 ∈ BU := by
  rw [Hc_2_1_eq]
  exact H0U_le_BU c0sq_H0

theorem X4_B : X4 ∈ BU := by
  rw [X4_relr_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nr_2_3_B) (Nr_2_1_B)) (inv_mem Nr_2_3_B)) (Nr_2_1_B)) (inv_mem Nr_2_3_B)) (Nr_2_1_B)) (Nr_2_3_B)) (Nr_2_2_B)) (Hc_2_1_B)) (Hc_2_5_B)) (Hc_2_7_B)) (Hc_2_8_B)

theorem X5_A : X5 ∈ AU := by
  rw [X5_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (Hc_2_1_A) (Hc_2_3_A)) (Hc_2_1_A)) (Hc_2_3_A)

theorem X5_B : X5 ∈ BU := by
  rw [X5_relr_eq]
  exact mul_mem (mul_mem (mul_mem (Hc_2_1_B) (Hc_2_3_B)) (Hc_2_1_B)) (Hc_2_3_B)

theorem X6_A : X6 ∈ AU := by
  rw [X6_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (Hc_2_3_A) (Hc_2_6_A)) (Hc_2_8_A)) (Hc_2_7_A)

theorem X6_B : X6 ∈ BU := by
  rw [X6_relr_eq]
  exact mul_mem (mul_mem (mul_mem (Hc_2_3_B) (Hc_2_6_B)) (Hc_2_8_B)) (Hc_2_7_B)

theorem X7_A : X7 ∈ AU := by
  rw [X7_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nc_2_2_A) (Nc_2_6_A)) (Nc_2_1_A)) (Nc_2_7_A)) (Nc_2_1_A)) (Nc_2_6_A)) (Nc_2_4_A)) (Hc_2_1_A)) (Hc_2_3_A)) (Hc_2_4_A)) (Hc_2_7_A)) (Hc_2_8_A)

theorem Hc_2_2_B : Hc_2_2 ∈ BU := by
  rw [Hc_2_2_eq]
  exact Subgroup.conj_mem_map_subtype (X1_K2) (H0U_le_BU c0sq_H0)

theorem X7_B : X7 ∈ BU := by
  rw [X7_relr_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nr_2_1_B) (inv_mem Nr_2_2_B)) (Nr_2_1_B)) (inv_mem Nr_2_2_B)) (Nr_2_1_B)) (inv_mem Nr_2_2_B)) (Nr_2_1_B)) (Hc_2_2_B)) (Hc_2_7_B)

theorem X8_A : X8 ∈ AU := by
  rw [X8_relc2_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nc_2_2_A) (Nc_2_4_A)) (Nc_2_2_A)) (Nc_2_1_A)) (Nc_2_4_A)) (Hc_2_1_A)) (Hc_2_3_A)) (Hc_2_8_A)) (Hc_2_7_A)

theorem X8_B : X8 ∈ BU := by
  rw [X8_relr_eq]
  exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (Nr_2_2_B) (inv_mem Nr_2_3_B)) (inv_mem Nr_2_1_B)) (Nr_2_2_B)) (Nr_2_3_B)) (Nr_2_2_B)) (Nr_2_3_B)) (Hc_2_1_B)) (Hc_2_4_B)) (Hc_2_6_B)) (Hc_2_5_B)) (Hc_2_8_B)

theorem hc0 : c0 ^ 4 = 1 := by decide +kernel
theorem ht0 : t0 ^ 2 = 1 := by decide +kernel
theorem htc0 : t0 * c0 * t0⁻¹ = c0⁻¹ := by decide +kernel
theorem hr : r ^ 3 = 1 := by decide +kernel
/-- `H0 = ⟨⟨c0²⟩⟩` lies in `⟨⟨r⟩⟩` (`CN30`), so it is killed (absolute witness). -/
theorem h0 : KillsWitnessFree H0 :=
  killsWitnessFree_of_witness H0 c0 t0 r hc0 ht0 htc0 hr le_rfl
    (Subgroup.normalClosure_le_normal (by
      rintro _ rfl
      apply Subgroup.mem_of_mem_map_subtype
      rw [show (((c0 ^ 2 : ↥KU2)) : U) = C0SQ_2 by decide +kernel]
      exact C0SQ_2_NR))
theorem hc : c ^ 4 ∈ H0 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((c ^ 4 : ↥KU2) : U) = Cc4_2 by decide +kernel]
  exact Cc4_2_H0
theorem ht : t ^ 2 ∈ H0 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((t ^ 2 : ↥KU2) : U) = Tsq_2 by decide +kernel]
  exact Tsq_2_H0
theorem htc : t * c * t⁻¹ * c ∈ H0 := by
  apply Subgroup.mem_of_mem_map_subtype
  rw [show ((t * c * t⁻¹ * c : ↥KU2) : U) = Tcc_2 by decide +kernel]
  exact Tcc_2_H0
theorem hr' : r ^ 3 ∈ H0 := by
  rw [hr]
  exact one_mem _
theorem h1 : (⊤ : Subgroup ↥KU2) ≤ Subgroup.normalClosure {c ^ 2} ⊔ H0 := by
  have hle : KU2 ≤ AU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_A, X3_A, X4_A, X5_A, X6_A, X7_A, X8_A])
  exact fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
theorem h2 : (⊤ : Subgroup ↥KU2) ≤ Subgroup.normalClosure {r} ⊔ H0 := by
  have hle : KU2 ≤ BU :=
    (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_B, X3_B, X4_B, X5_B, X6_B, X7_B, X8_B])
  exact fun z _ ↦ Subgroup.mem_of_mem_map_subtype (hle z.2)
/-- **`K2` is killed** (relative witness `c, t, r` over `H0`). -/
theorem wit : KillTop ↥KU2 :=
  killTop_of_killsWitnessFree_top (killsWitnessFree_of_witness_rel H0 ⊤ h0 c t r hc ht htc hr' h1 h2)

end W2

end CDCompact.Th248
