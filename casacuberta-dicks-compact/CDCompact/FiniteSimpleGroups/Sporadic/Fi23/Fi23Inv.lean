/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Base
import CDCompact.FiniteSimpleGroups.Sporadic.Fi23.Fi23Lit22

/-!
# `Fi₂₃` in dimension `253`: the members are proper

Part 2 of `Fi23/Fi23Four.lean`: an invariant of each member, checked on its generators, which some
generator of `Fi23M` violates: `KU1` normalizes `⟨V1⟩ = O₃(K1)`, `V1 = h i`, and `KU2` normalizes
`⟨V2⟩ = O₃(K2)`, `V2 = g j` (`NORMF`/`NORMB`); `Cd`, resp. `Cf`, conjugates `V1`, resp.
`V2`, to an element not commuting with it, so it does not normalize `⟨V1⟩`, resp. `⟨V2⟩`; `KU3`
centralizes the involution `Z3 = j` and `KU4` the involution `Z4 = i`, and `Cg`, resp.
`Ch`, does not.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Fi23253

open TauCeti TauCeti.Sporadic

/-- `⟨V1⟩ = O₃(K1)` (cyclic of order `3`). -/
abbrev VC1 : Subgroup U := Subgroup.closure {V1}

theorem V1_VC1 : V1 ∈ VC1 := Subgroup.subset_closure (Set.mem_singleton _)

theorem X5_inv1 : X5 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X5_V1]
    exact V1_VC1
  · rintro _ rfl
    rw [normb_X5_V1]
    exact V1_VC1

theorem X6_inv1 : X6 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X6_V1]
    exact V1_VC1
  · rintro _ rfl
    rw [normb_X6_V1]
    exact V1_VC1

theorem X7_inv1 : X7 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X7_V1]
    exact V1_VC1
  · rintro _ rfl
    rw [normb_X7_V1]
    exact V1_VC1

theorem X8_inv1 : X8 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X8_V1]
    exact mul_mem (V1_VC1) (V1_VC1)
  · rintro _ rfl
    rw [normb_X8_V1]
    exact mul_mem (V1_VC1) (V1_VC1)

theorem X9_inv1 : X9 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X9_V1]
    exact mul_mem (V1_VC1) (V1_VC1)
  · rintro _ rfl
    rw [normb_X9_V1]
    exact mul_mem (V1_VC1) (V1_VC1)

theorem X10_inv1 : X10 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X10_V1]
    exact V1_VC1
  · rintro _ rfl
    rw [normb_X10_V1]
    exact V1_VC1

theorem KU1_le_inv : KU1 ≤ Subgroup.normalizer (VC1 : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X5_inv1, X6_inv1, X7_inv1, X8_inv1, X9_inv1, X10_inv1])

theorem Cd_notin1 : Cd ∉ Subgroup.normalizer (VC1 : Set U) := by
  intro h
  have h1 : Cd * V1 * Cd⁻¹ ∈ VC1 := (Subgroup.mem_normalizer_iff.1 h V1).1 V1_VC1
  have h2 : VC1 ≤ Subgroup.centralizer {V1} := (Subgroup.closure_le _).2 (by
    rintro _ rfl
    exact Subgroup.mem_centralizer_singleton_iff.2 rfl)
  exact nvbad_Cd_V1_V1 (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))

theorem KU1_ne : Cd ∉ KU1 := fun h ↦ Cd_notin1 (KU1_le_inv h)

/-- `⟨V2⟩ = O₃(K2)` (cyclic of order `3`). -/
abbrev VC2 : Subgroup U := Subgroup.closure {V2}

theorem V2_VC2 : V2 ∈ VC2 := Subgroup.subset_closure (Set.mem_singleton _)

theorem X1_inv2 : X1 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X1_V2]
    exact V2_VC2
  · rintro _ rfl
    rw [normb_X1_V2]
    exact V2_VC2

theorem X2_inv2 : X2 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X2_V2]
    exact V2_VC2
  · rintro _ rfl
    rw [normb_X2_V2]
    exact V2_VC2

theorem X3_inv2 : X3 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X3_V2]
    exact V2_VC2
  · rintro _ rfl
    rw [normb_X3_V2]
    exact V2_VC2

theorem X4_inv2 : X4 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X4_V2]
    exact V2_VC2
  · rintro _ rfl
    rw [normb_X4_V2]
    exact V2_VC2

theorem X7_inv2 : X7 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X7_V2]
    exact mul_mem (V2_VC2) (V2_VC2)
  · rintro _ rfl
    rw [normb_X7_V2]
    exact mul_mem (V2_VC2) (V2_VC2)

theorem X8_inv2 : X8 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X8_V2]
    exact V2_VC2
  · rintro _ rfl
    rw [normb_X8_V2]
    exact V2_VC2

theorem X9_inv2 : X9 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X9_V2]
    exact V2_VC2
  · rintro _ rfl
    rw [normb_X9_V2]
    exact V2_VC2

theorem X10_inv2 : X10 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X10_V2]
    exact mul_mem (V2_VC2) (V2_VC2)
  · rintro _ rfl
    rw [normb_X10_V2]
    exact mul_mem (V2_VC2) (V2_VC2)

theorem KU2_le_inv : KU2 ≤ Subgroup.normalizer (VC2 : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv2, X2_inv2, X3_inv2, X4_inv2, X7_inv2, X8_inv2, X9_inv2, X10_inv2])

theorem Cf_notin2 : Cf ∉ Subgroup.normalizer (VC2 : Set U) := by
  intro h
  have h1 : Cf * V2 * Cf⁻¹ ∈ VC2 := (Subgroup.mem_normalizer_iff.1 h V2).1 V2_VC2
  have h2 : VC2 ≤ Subgroup.centralizer {V2} := (Subgroup.closure_le _).2 (by
    rintro _ rfl
    exact Subgroup.mem_centralizer_singleton_iff.2 rfl)
  exact nvbad_Cf_V2_V2 (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))

theorem KU2_ne : Cf ∉ KU2 := fun h ↦ Cf_notin2 (KU2_le_inv h)

theorem X1_inv3 : X1 ∈ Subgroup.centralizer {Z3} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z3_X1

theorem X2_inv3 : X2 ∈ Subgroup.centralizer {Z3} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z3_X2

theorem X3_inv3 : X3 ∈ Subgroup.centralizer {Z3} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z3_X3

theorem X4_inv3 : X4 ∈ Subgroup.centralizer {Z3} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z3_X4

theorem X5_inv3 : X5 ∈ Subgroup.centralizer {Z3} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z3_X5

theorem X6_inv3 : X6 ∈ Subgroup.centralizer {Z3} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z3_X6

theorem X9_inv3 : X9 ∈ Subgroup.centralizer {Z3} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z3_X9

theorem X10_inv3 : X10 ∈ Subgroup.centralizer {Z3} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z3_X10

theorem KU3_le_inv : KU3 ≤ Subgroup.centralizer {Z3} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv3, X2_inv3, X3_inv3, X4_inv3, X5_inv3, X6_inv3, X9_inv3, X10_inv3])

theorem Cg_notin3 : Cg ∉ Subgroup.centralizer {Z3} := fun h ↦
  commne_Z3_Cg (Subgroup.mem_centralizer_singleton_iff.1 h)

theorem KU3_ne : Cg ∉ KU3 := fun h ↦ Cg_notin3 (KU3_le_inv h)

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

theorem X7_inv4 : X7 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X7

theorem X8_inv4 : X8 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X8

theorem KU4_le_inv : KU4 ≤ Subgroup.centralizer {Z4} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv4, X2_inv4, X3_inv4, X4_inv4, X5_inv4, X6_inv4, X7_inv4, X8_inv4])

theorem Ch_notin4 : Ch ∉ Subgroup.centralizer {Z4} := fun h ↦
  commne_Z4_Ch (Subgroup.mem_centralizer_singleton_iff.1 h)

theorem KU4_ne : Ch ∉ KU4 := fun h ↦ Ch_notin4 (KU4_le_inv h)

end CDCompact.Fi23253
