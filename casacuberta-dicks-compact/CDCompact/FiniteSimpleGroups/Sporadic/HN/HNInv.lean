/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNBase
import CDCompact.FiniteSimpleGroups.Sporadic.HN.HNLit4

/-!
# `HN` in dimension `133`: the members are proper

Part 2 of `HN/HNFour.lean`: an invariant of each member, checked on its generators, which some
generator of `HNM` violates: `KU1` normalizes `V1 = ⟨t⟩ = O₅(K1)` (`NORMF`/`NORMB`), and
`Cd` conjugates `t` to an element not commuting with `t`, so it does not normalize `V1`;
`KU2` and `KU3` fix the row vectors `v2`, `v3` (`fixL Pv2`, `fixL Pv3`: `Pvj * X_k = Pvj`), and
`Cb`, resp. `Cc`, does not; `KU4` centralizes the involution `Z4 = a²` and
`Ct` does not.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.HN133

open TauCeti TauCeti.Sporadic

/-- The packed matrices `u` with `m * u = m`: for `m` with one nonzero row `v`, the stabilizer
of the row vector `v`. -/
def fixL (m : LaneMatrix 5 133) : Subgroup U where
  carrier := {u | m * (u : LaneMatrix 5 133) = m}
  mul_mem' {u v} hu hv := by
    change m * ((u : LaneMatrix 5 133) * (v : LaneMatrix 5 133)) = m
    change m * (u : LaneMatrix 5 133) = m at hu
    change m * (v : LaneMatrix 5 133) = m at hv
    rw [← mul_assoc, hu, hv]
  one_mem' := by simp
  inv_mem' {u} hu := by
    change m * (u : LaneMatrix 5 133) = m at hu
    change m * ((u⁻¹ : U) : LaneMatrix 5 133) = m
    calc m * ↑u⁻¹ = m * ↑u * ↑u⁻¹ := by rw [hu]
      _ = m := by rw [mul_assoc, Units.mul_inv, mul_one]

/-- `V1 = ⟨t⟩ = O₅(K1)` (cyclic of order `5`). -/
abbrev VC1 : Subgroup U := Subgroup.closure {Ct}

theorem Ct_VC1 : Ct ∈ VC1 := Subgroup.subset_closure (Set.mem_singleton _)

theorem X3_inv1 : X3 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X3_Ct]
    exact Ct_VC1
  · rintro _ rfl
    rw [normb_X3_Ct]
    exact Ct_VC1

theorem X4_inv1 : X4 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X4_Ct]
    exact mul_mem (mul_mem (Ct_VC1) (Ct_VC1)) (Ct_VC1)
  · rintro _ rfl
    rw [normb_X4_Ct]
    exact mul_mem (Ct_VC1) (Ct_VC1)

theorem X5_inv1 : X5 ∈ Subgroup.normalizer (VC1 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X5_Ct]
    exact Ct_VC1
  · rintro _ rfl
    rw [normb_X5_Ct]
    exact Ct_VC1

theorem KU1_le_inv : KU1 ≤ Subgroup.normalizer (VC1 : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X3_inv1, X4_inv1, X5_inv1])

theorem Cd_notin1 : Cd ∉ Subgroup.normalizer (VC1 : Set U) := by
  intro h
  have h1 : Cd * Ct * Cd⁻¹ ∈ VC1 := (Subgroup.mem_normalizer_iff.1 h Ct).1 Ct_VC1
  have h2 : VC1 ≤ Subgroup.centralizer {Ct} := (Subgroup.closure_le _).2 (by
    rintro _ rfl
    exact Subgroup.mem_centralizer_singleton_iff.2 rfl)
  exact nvbad_Cd_Ct_Ct (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))

theorem KU1_ne : Cd ∉ KU1 := fun h ↦ Cd_notin1 (KU1_le_inv h)

theorem X1_inv2 : X1 ∈ fixL Pv2 := fixl_Pv2_X1

theorem X2_inv2 : X2 ∈ fixL Pv2 := fixl_Pv2_X2

theorem X4_inv2 : X4 ∈ fixL Pv2 := fixl_Pv2_X4

theorem X5_inv2 : X5 ∈ fixL Pv2 := fixl_Pv2_X5

theorem KU2_le_inv : KU2 ≤ fixL Pv2 :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [X1_inv2, X2_inv2, X4_inv2, X5_inv2])

theorem Cb_notin2 : Cb ∉ fixL Pv2 := fun h ↦ fixlne_Pv2_Cb h

theorem KU2_ne : Cb ∉ KU2 := fun h ↦ Cb_notin2 (KU2_le_inv h)

theorem X1_inv3 : X1 ∈ fixL Pv3 := fixl_Pv3_X1

theorem X2_inv3 : X2 ∈ fixL Pv3 := fixl_Pv3_X2

theorem X3_inv3 : X3 ∈ fixL Pv3 := fixl_Pv3_X3

theorem X5_inv3 : X5 ∈ fixL Pv3 := fixl_Pv3_X5

theorem KU3_le_inv : KU3 ≤ fixL Pv3 :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [X1_inv3, X2_inv3, X3_inv3, X5_inv3])

theorem Cc_notin3 : Cc ∉ fixL Pv3 := fun h ↦ fixlne_Pv3_Cc h

theorem KU3_ne : Cc ∉ KU3 := fun h ↦ Cc_notin3 (KU3_le_inv h)

theorem X1_inv4 : X1 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X1

theorem X2_inv4 : X2 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X2

theorem X3_inv4 : X3 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X3

theorem X4_inv4 : X4 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X4

theorem KU4_le_inv : KU4 ≤ Subgroup.centralizer {Z4} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [X1_inv4, X2_inv4, X3_inv4, X4_inv4])

theorem Ct_notin4 : Ct ∉ Subgroup.centralizer {Z4} := fun h ↦
  commne_Z4_Ct (Subgroup.mem_centralizer_singleton_iff.1 h)

theorem KU4_ne : Ct ∉ KU4 := fun h ↦ Ct_notin4 (KU4_le_inv h)

end CDCompact.HN133
