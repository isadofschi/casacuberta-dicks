/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Ly.LyBase
import CDCompact.Shared.GroupTheory.IdempotentStabilizer

/-!
# `Ly` in dimension `111`: the members are proper

Part 2 of `Ly/LyFour.lean`: an invariant of each member, checked on its generators, which some
generator of `LyM` violates: `KU1` centralizes `Z1` (of order `3`, the centre of `3.McL`) and
`Cb` does not; `KU2` normalizes `V2 = ⟨Z2⟩`, `Z2 = c₅ = [c, c^a]` (`NORMF`/`NORMB`), and
`Cd` conjugates `Z2` to an element not commuting with `Z2`, so it does not normalize `V2`;
`KU3` stabilizes the row space `W7` of the idempotent `PI` (`PI * X_k * PI = PI * X_k`; a subgroup
because `U` is finite, `unitsIdempotentStabilizer`), and `Cz` does not; `KU4` centralizes
`Z4 = a⁴` and `Cc` does not.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Ly111

open TauCeti TauCeti.Sporadic

/-- The packed units form a finite group (they embed into `GL (111, 𝔽₅)`). -/
instance : Finite U := Finite.of_injective _ LaneMatrix.toGL_injective

theorem X2_inv1 : X2 ∈ Subgroup.centralizer {Z1} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z1_X2

theorem X3_inv1 : X3 ∈ Subgroup.centralizer {Z1} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z1_X3

theorem X4_inv1 : X4 ∈ Subgroup.centralizer {Z1} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z1_X4

theorem KU1_le_inv : KU1 ≤ Subgroup.centralizer {Z1} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X2_inv1, X3_inv1, X4_inv1])

theorem Cb_notin1 : Cb ∉ Subgroup.centralizer {Z1} := fun h ↦
  commne_Z1_Cb (Subgroup.mem_centralizer_singleton_iff.1 h)

theorem KU1_ne : Cb ∉ KU1 := fun h ↦ Cb_notin1 (KU1_le_inv h)

theorem X1_inv4 : X1 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X1

theorem X2_inv4 : X2 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X2

theorem X3_inv4 : X3 ∈ Subgroup.centralizer {Z4} :=
  Subgroup.mem_centralizer_singleton_iff.2 comm_Z4_X3

theorem KU4_le_inv : KU4 ≤ Subgroup.centralizer {Z4} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X1_inv4, X2_inv4, X3_inv4])

theorem Cc_notin4 : Cc ∉ Subgroup.centralizer {Z4} := fun h ↦
  commne_Z4_Cc (Subgroup.mem_centralizer_singleton_iff.1 h)

theorem KU4_ne : Cc ∉ KU4 := fun h ↦ Cc_notin4 (KU4_le_inv h)

/-- `V2 = ⟨Z2⟩ = Z(O₅(K2))` (cyclic of order `5`). -/
abbrev VC2 : Subgroup U := Subgroup.closure {Z2}

theorem Z2_VC2 : Z2 ∈ VC2 := Subgroup.subset_closure (Set.mem_singleton _)

theorem X1_inv2 : X1 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X1_Z2]
    exact Z2_VC2
  · rintro _ rfl
    rw [normb_X1_Z2]
    exact Z2_VC2

theorem X3_inv2 : X3 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X3_Z2]
    exact mul_mem (mul_mem (Z2_VC2) (Z2_VC2)) (Z2_VC2)
  · rintro _ rfl
    rw [normb_X3_Z2]
    exact mul_mem (Z2_VC2) (Z2_VC2)

theorem X4_inv2 : X4 ∈ Subgroup.normalizer (VC2 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [normf_X4_Z2]
    exact Z2_VC2
  · rintro _ rfl
    rw [normb_X4_Z2]
    exact Z2_VC2

theorem KU2_le_inv : KU2 ≤ Subgroup.normalizer (VC2 : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X1_inv2, X3_inv2, X4_inv2])

theorem Cd_notin2 : Cd ∉ Subgroup.normalizer (VC2 : Set U) := by
  intro h
  have h1 : Cd * Z2 * Cd⁻¹ ∈ VC2 := (Subgroup.mem_normalizer_iff.1 h Z2).1 Z2_VC2
  have h2 : VC2 ≤ Subgroup.centralizer {Z2} := (Subgroup.closure_le _).2 (by
    rintro _ rfl
    exact Subgroup.mem_centralizer_singleton_iff.2 rfl)
  exact ntbad_Cd_Z2_Z2 (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))

theorem KU2_ne : Cd ∉ KU2 := fun h ↦ Cd_notin2 (KU2_le_inv h)

/-- The stabilizer of the row space `W7` of the idempotent `PI`: the units `u` with
`PI * u * PI = PI * u`. -/
abbrev SP3 : Subgroup U := unitsIdempotentStabilizer pidem_PI

theorem X1_inv3 : X1 ∈ SP3 := (mem_unitsIdempotentStabilizer _).2 invp_PI_X1

theorem X2_inv3 : X2 ∈ SP3 := (mem_unitsIdempotentStabilizer _).2 invp_PI_X2

theorem X4_inv3 : X4 ∈ SP3 := (mem_unitsIdempotentStabilizer _).2 invp_PI_X4

theorem KU3_le_inv : KU3 ≤ SP3 :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl)
    exacts [X1_inv3, X2_inv3, X4_inv3])

theorem Cz_notin3 : Cz ∉ SP3 := fun h ↦
  invpne_PI_Cz ((mem_unitsIdempotentStabilizer _).1 h)

theorem KU3_ne : Cz ∉ KU3 := fun h ↦ Cz_notin3 (KU3_le_inv h)

end CDCompact.Ly111
