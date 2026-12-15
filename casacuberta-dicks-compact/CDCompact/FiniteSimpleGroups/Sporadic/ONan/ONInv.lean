/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONBase
import CDCompact.FiniteSimpleGroups.Sporadic.ONan.ONLit4

/-!
# `O'N` in dimension `154`: the members are proper

Part 2 of `ONan/ONFour.lean`: an invariant of each member, checked on its generators, which some
generator of `ONM` violates: `KU1` centralizes the involution `Z1` and `Cb` does not; `KU2`
and `KU3` normalize `V_j = ⟨Vj1, Vj2⟩ = O₃(K_j)` (elementary abelian of order `9`), and `Cc`,
resp. `Cd`, conjugates `Vj1` to an element not commuting with `Vj1`, so it does not
normalize `V_j`; `KU4` centralizes the involution `Z4` and `Ce` does not.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.ON154

open TauCeti TauCeti.Sporadic

theorem X5_inv1 : X5 ∈ Subgroup.centralizer {Z1} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z1_X5

theorem X6_inv1 : X6 ∈ Subgroup.centralizer {Z1} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z1_X6

theorem X7_inv1 : X7 ∈ Subgroup.centralizer {Z1} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z1_X7

theorem KU1_le_inv : KU1 ≤ Subgroup.centralizer {Z1} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X5_inv1, X6_inv1, X7_inv1])

theorem Cb_notin1 : Cb ∉ Subgroup.centralizer {Z1} := fun h ↦
  commne_Z1_Cb (Subgroup.mem_centralizer_singleton_iff.1 h)

theorem KU1_ne : Cb ∉ KU1 := fun h ↦ Cb_notin1 (KU1_le_inv h)

theorem X1_inv4 : X1 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X1

theorem X2_inv4 : X2 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X2

theorem X3_inv4 : X3 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X3

theorem X4_inv4 : X4 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X4

theorem X5_inv4 : X5 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X5

theorem X6_inv4 : X6 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X6

theorem KU4_le_inv : KU4 ≤ Subgroup.centralizer {Z4} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv4, X2_inv4, X3_inv4, X4_inv4, X5_inv4, X6_inv4])

theorem Ce_notin4 : Ce ∉ Subgroup.centralizer {Z4} := fun h ↦
  commne_Z4_Ce (Subgroup.mem_centralizer_singleton_iff.1 h)

theorem KU4_ne : Ce ∉ KU4 := fun h ↦ Ce_notin4 (KU4_le_inv h)

/-- `V2 = ⟨V21, V22⟩` (`= O₃(K2)`, elementary abelian of order `9`). -/
abbrev VC2 : Subgroup U := Subgroup.closure {V21, V22}

theorem V21_VC2 : V21 ∈ VC2 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem V22_VC2 : V22 ∈ VC2 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))

theorem X1_inv2 : X1 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X1_V21]
      exact mul_mem (V21_VC2) (V21_VC2)
    · rw [normf_X1_V22]
      exact mul_mem (V22_VC2) (V22_VC2)
  · rintro _ (rfl | rfl)
    · rw [normb_X1_V21]
      exact mul_mem (V21_VC2) (V21_VC2)
    · rw [normb_X1_V22]
      exact mul_mem (V22_VC2) (V22_VC2)

theorem X2_inv2 : X2 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X2_V21]
      exact mul_mem (V21_VC2) (V21_VC2)
    · rw [normf_X2_V22]
      exact mul_mem (V22_VC2) (V22_VC2)
  · rintro _ (rfl | rfl)
    · rw [normb_X2_V21]
      exact mul_mem (V21_VC2) (V21_VC2)
    · rw [normb_X2_V22]
      exact mul_mem (V22_VC2) (V22_VC2)

theorem X3_inv2 : X3 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X3_V21]
      exact V21_VC2
    · rw [normf_X3_V22]
      exact V22_VC2
  · rintro _ (rfl | rfl)
    · rw [normb_X3_V21]
      exact V21_VC2
    · rw [normb_X3_V22]
      exact V22_VC2

theorem X4_inv2 : X4 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X4_V21]
      exact V22_VC2
    · rw [normf_X4_V22]
      exact mul_mem (V21_VC2) (V21_VC2)
  · rintro _ (rfl | rfl)
    · rw [normb_X4_V21]
      exact mul_mem (V22_VC2) (V22_VC2)
    · rw [normb_X4_V22]
      exact V21_VC2

theorem X6_inv2 : X6 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X6_V21]
      exact V21_VC2
    · rw [normf_X6_V22]
      exact V22_VC2
  · rintro _ (rfl | rfl)
    · rw [normb_X6_V21]
      exact V21_VC2
    · rw [normb_X6_V22]
      exact V22_VC2

theorem X7_inv2 : X7 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X7_V21]
      exact V21_VC2
    · rw [normf_X7_V22]
      exact V22_VC2
  · rintro _ (rfl | rfl)
    · rw [normb_X7_V21]
      exact V21_VC2
    · rw [normb_X7_V22]
      exact V22_VC2

theorem KU2_le_inv : KU2 ≤ Subgroup.normalizer (VC2 : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv2, X2_inv2, X3_inv2, X4_inv2, X6_inv2, X7_inv2])

theorem Cc_notin2 : Cc ∉ Subgroup.normalizer (VC2 : Set U) := by
  intro h
  have h1 : Cc * V21 * Cc⁻¹ ∈ VC2 := (Subgroup.mem_normalizer_iff.1 h V21).1 V21_VC2
  have h2 : VC2 ≤ Subgroup.centralizer {V21} := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl)
    exacts [Subgroup.mem_centralizer_singleton_iff.2 rfl, Subgroup.mem_centralizer_singleton_iff.2 vcomm_V21_V22.symm])
  exact nvbad_Cc_V21_V21 (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))

theorem KU2_ne : Cc ∉ KU2 := fun h ↦ Cc_notin2 (KU2_le_inv h)

/-- `V3 = ⟨V31, V32⟩` (`= O₃(K3)`, elementary abelian of order `9`). -/
abbrev VC3 : Subgroup U := Subgroup.closure {V31, V32}

theorem V31_VC3 : V31 ∈ VC3 := Subgroup.subset_closure (Set.mem_insert _ _)

theorem V32_VC3 : V32 ∈ VC3 := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))

theorem X1_inv3 : X1 ∈ Subgroup.normalizer (VC3 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X1_V31]
      exact V31_VC3
    · rw [normf_X1_V32]
      exact V32_VC3
  · rintro _ (rfl | rfl)
    · rw [normb_X1_V31]
      exact V31_VC3
    · rw [normb_X1_V32]
      exact V32_VC3

theorem X2_inv3 : X2 ∈ Subgroup.normalizer (VC3 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X2_V31]
      exact V31_VC3
    · rw [normf_X2_V32]
      exact V32_VC3
  · rintro _ (rfl | rfl)
    · rw [normb_X2_V31]
      exact V31_VC3
    · rw [normb_X2_V32]
      exact V32_VC3

theorem X3_inv3 : X3 ∈ Subgroup.normalizer (VC3 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X3_V31]
      exact mul_mem (V31_VC3) (V31_VC3)
    · rw [normf_X3_V32]
      exact mul_mem (V32_VC3) (V32_VC3)
  · rintro _ (rfl | rfl)
    · rw [normb_X3_V31]
      exact mul_mem (V31_VC3) (V31_VC3)
    · rw [normb_X3_V32]
      exact mul_mem (V32_VC3) (V32_VC3)

theorem X4_inv3 : X4 ∈ Subgroup.normalizer (VC3 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X4_V31]
      exact mul_mem (V32_VC3) (V32_VC3)
    · rw [normf_X4_V32]
      exact V31_VC3
  · rintro _ (rfl | rfl)
    · rw [normb_X4_V31]
      exact V32_VC3
    · rw [normb_X4_V32]
      exact mul_mem (V31_VC3) (V31_VC3)

theorem X5_inv3 : X5 ∈ Subgroup.normalizer (VC3 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X5_V31]
      exact V31_VC3
    · rw [normf_X5_V32]
      exact V32_VC3
  · rintro _ (rfl | rfl)
    · rw [normb_X5_V31]
      exact V31_VC3
    · rw [normb_X5_V32]
      exact V32_VC3

theorem X7_inv3 : X7 ∈ Subgroup.normalizer (VC3 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [normf_X7_V31]
      exact mul_mem (V31_VC3) (V31_VC3)
    · rw [normf_X7_V32]
      exact mul_mem (V32_VC3) (V32_VC3)
  · rintro _ (rfl | rfl)
    · rw [normb_X7_V31]
      exact mul_mem (V31_VC3) (V31_VC3)
    · rw [normb_X7_V32]
      exact mul_mem (V32_VC3) (V32_VC3)

theorem KU3_le_inv : KU3 ≤ Subgroup.normalizer (VC3 : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv3, X2_inv3, X3_inv3, X4_inv3, X5_inv3, X7_inv3])

theorem Cd_notin3 : Cd ∉ Subgroup.normalizer (VC3 : Set U) := by
  intro h
  have h1 : Cd * V31 * Cd⁻¹ ∈ VC3 := (Subgroup.mem_normalizer_iff.1 h V31).1 V31_VC3
  have h2 : VC3 ≤ Subgroup.centralizer {V31} := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl)
    exacts [Subgroup.mem_centralizer_singleton_iff.2 rfl, Subgroup.mem_centralizer_singleton_iff.2 vcomm_V31_V32.symm])
  exact nvbad_Cd_V31_V31 (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))

theorem KU3_ne : Cd ∉ KU3 := fun h ↦ Cd_notin3 (KU3_le_inv h)

end CDCompact.ON154
