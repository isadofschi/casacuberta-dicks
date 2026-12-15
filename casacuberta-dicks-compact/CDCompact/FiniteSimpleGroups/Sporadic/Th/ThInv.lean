/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Th.ThBase

/-!
# `Th` in dimension `248`: the members are proper

Part 2 of `Th/ThFour.lean`: an invariant of each member, checked on its generators, which some
generator of `ThM` violates: `KU1` normalizes `⟨t⟩` (order `3`) and `s` does not; `KU2`
centralizes `Z = a` and `b` does not; `KU3` normalizes `⟨s⟩` (order `7`) and `e` does not; `KU4`
fixes the row vector `v4` (`Pv4`) and `a` does not. For the cyclic groups, `g x g⁻¹` failing to
commute with the generator `x` shows that `g` is not in the normalizer.

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Th248

open TauCeti TauCeti.Sporadic

/-- The single-row matrix of the vector `v4` fixed by `K4`. -/
def Pv4 : BitMatrix 248 := BitMatrix.ofNat 248 0xcb9cd0207debaa8c5830adae3068d024a77d535d7af20466120a0b8734c913

/-- `⟨t⟩`, cyclic of order `3`. -/
abbrev TU : Subgroup U := Subgroup.closure ({T1} : Set U)

theorem T1_TU : T1 ∈ TU := Subgroup.subset_closure (Set.mem_singleton _)

/-- `⟨s⟩`, cyclic of order `7`. -/
abbrev SU7 : Subgroup U := Subgroup.closure ({S1} : Set U)

theorem S1_SU7 : S1 ∈ SU7 := Subgroup.subset_closure (Set.mem_singleton _)

theorem X2_inv1 : X2 ∈ Subgroup.normalizer (TU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X2 * T1 * X2⁻¹ = T1 by decide +kernel]
    exact T1_TU
  · rintro _ rfl
    rw [show X2⁻¹ * T1 * X2 = T1 by decide +kernel]
    exact T1_TU

theorem X3_inv1 : X3 ∈ Subgroup.normalizer (TU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X3 * T1 * X3⁻¹ = T1 by decide +kernel]
    exact T1_TU
  · rintro _ rfl
    rw [show X3⁻¹ * T1 * X3 = T1 by decide +kernel]
    exact T1_TU

theorem X4_inv1 : X4 ∈ Subgroup.normalizer (TU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X4 * T1 * X4⁻¹ = T1 * T1 by decide +kernel]
    exact mul_mem (T1_TU) (T1_TU)
  · rintro _ rfl
    rw [show X4⁻¹ * T1 * X4 = T1 * T1 by decide +kernel]
    exact mul_mem (T1_TU) (T1_TU)

theorem X5_inv1 : X5 ∈ Subgroup.normalizer (TU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X5 * T1 * X5⁻¹ = T1 by decide +kernel]
    exact T1_TU
  · rintro _ rfl
    rw [show X5⁻¹ * T1 * X5 = T1 by decide +kernel]
    exact T1_TU

theorem X6_inv1 : X6 ∈ Subgroup.normalizer (TU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X6 * T1 * X6⁻¹ = T1 by decide +kernel]
    exact T1_TU
  · rintro _ rfl
    rw [show X6⁻¹ * T1 * X6 = T1 by decide +kernel]
    exact T1_TU

theorem X7_inv1 : X7 ∈ Subgroup.normalizer (TU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X7 * T1 * X7⁻¹ = T1 by decide +kernel]
    exact T1_TU
  · rintro _ rfl
    rw [show X7⁻¹ * T1 * X7 = T1 by decide +kernel]
    exact T1_TU

theorem X8_inv1 : X8 ∈ Subgroup.normalizer (TU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X8 * T1 * X8⁻¹ = T1 by decide +kernel]
    exact T1_TU
  · rintro _ rfl
    rw [show X8⁻¹ * T1 * X8 = T1 by decide +kernel]
    exact T1_TU

theorem KU1_le_inv : KU1 ≤ Subgroup.normalizer (TU : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X2_inv1, X3_inv1, X4_inv1, X5_inv1, X6_inv1, X7_inv1, X8_inv1])

theorem X1_inv2 : X1 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X1 * Z = Z * X1 by decide +kernel)

theorem X3_inv2 : X3 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X3 * Z = Z * X3 by decide +kernel)

theorem X4_inv2 : X4 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X4 * Z = Z * X4 by decide +kernel)

theorem X5_inv2 : X5 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X5 * Z = Z * X5 by decide +kernel)

theorem X6_inv2 : X6 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X6 * Z = Z * X6 by decide +kernel)

theorem X7_inv2 : X7 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X7 * Z = Z * X7 by decide +kernel)

theorem X8_inv2 : X8 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X8 * Z = Z * X8 by decide +kernel)

theorem KU2_le_inv : KU2 ≤ Subgroup.centralizer {Z} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv2, X3_inv2, X4_inv2, X5_inv2, X6_inv2, X7_inv2, X8_inv2])

theorem X1_inv3 : X1 ∈ Subgroup.normalizer (SU7 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X1 * S1 * X1⁻¹ = S1 by decide +kernel]
    exact S1_SU7
  · rintro _ rfl
    rw [show X1⁻¹ * S1 * X1 = S1 by decide +kernel]
    exact S1_SU7

theorem X2_inv3 : X2 ∈ Subgroup.normalizer (SU7 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X2 * S1 * X2⁻¹ = S1 by decide +kernel]
    exact S1_SU7
  · rintro _ rfl
    rw [show X2⁻¹ * S1 * X2 = S1 by decide +kernel]
    exact S1_SU7

theorem X5_inv3 : X5 ∈ Subgroup.normalizer (SU7 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X5 * S1 * X5⁻¹ = S1 by decide +kernel]
    exact S1_SU7
  · rintro _ rfl
    rw [show X5⁻¹ * S1 * X5 = S1 by decide +kernel]
    exact S1_SU7

theorem X6_inv3 : X6 ∈ Subgroup.normalizer (SU7 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X6 * S1 * X6⁻¹ = S1 by decide +kernel]
    exact S1_SU7
  · rintro _ rfl
    rw [show X6⁻¹ * S1 * X6 = S1 by decide +kernel]
    exact S1_SU7

theorem X7_inv3 : X7 ∈ Subgroup.normalizer (SU7 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X7 * S1 * X7⁻¹ = S1 * S1 * S1 * S1 * S1 * S1 by decide +kernel]
    exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (S1_SU7) (S1_SU7)) (S1_SU7)) (S1_SU7)) (S1_SU7)) (S1_SU7)
  · rintro _ rfl
    rw [show X7⁻¹ * S1 * X7 = S1 * S1 * S1 * S1 * S1 * S1 by decide +kernel]
    exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem (S1_SU7) (S1_SU7)) (S1_SU7)) (S1_SU7)) (S1_SU7)) (S1_SU7)

theorem X8_inv3 : X8 ∈ Subgroup.normalizer (SU7 : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ rfl
    rw [show X8 * S1 * X8⁻¹ = S1 * S1 * S1 * S1 by decide +kernel]
    exact mul_mem (mul_mem (mul_mem (S1_SU7) (S1_SU7)) (S1_SU7)) (S1_SU7)
  · rintro _ rfl
    rw [show X8⁻¹ * S1 * X8 = S1 * S1 by decide +kernel]
    exact mul_mem (S1_SU7) (S1_SU7)

theorem KU3_le_inv : KU3 ≤ Subgroup.normalizer (SU7 : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv3, X2_inv3, X5_inv3, X6_inv3, X7_inv3, X8_inv3])

theorem X1_inv4 : X1 ∈ fixL Pv4 := by
  show Pv4 * (X1 : BitMatrix 248) = Pv4
  decide +kernel

theorem X2_inv4 : X2 ∈ fixL Pv4 := by
  show Pv4 * (X2 : BitMatrix 248) = Pv4
  decide +kernel

theorem X3_inv4 : X3 ∈ fixL Pv4 := by
  show Pv4 * (X3 : BitMatrix 248) = Pv4
  decide +kernel

theorem X4_inv4 : X4 ∈ fixL Pv4 := by
  show Pv4 * (X4 : BitMatrix 248) = Pv4
  decide +kernel

theorem KU4_le_inv : KU4 ≤ fixL Pv4 :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl)
    exacts [X1_inv4, X2_inv4, X3_inv4, X4_inv4])

theorem Cs_notin1 : Cs ∉ Subgroup.normalizer (TU : Set U) := by
  intro h
  have h1 : Cs * T1 * Cs⁻¹ ∈ TU := (Subgroup.mem_normalizer_iff.1 h T1).1 T1_TU
  have h2 : TU ≤ Subgroup.centralizer {T1} := (Subgroup.closure_le _).2 (by
    rintro _ rfl
    exact Subgroup.mem_centralizer_singleton_iff.2 rfl)
  exact absurd (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))
    (show ¬ (Cs * T1 * Cs⁻¹ * T1 = T1 * (Cs * T1 * Cs⁻¹)) by decide +kernel)

theorem Cb_notin2 : Cb ∉ Subgroup.centralizer {Z} := fun h ↦
  absurd (Subgroup.mem_centralizer_singleton_iff.1 h) (show ¬ (Cb * Z = Z * Cb) by decide +kernel)

theorem Ce_notin3 : Ce ∉ Subgroup.normalizer (SU7 : Set U) := by
  intro h
  have h1 : Ce * S1 * Ce⁻¹ ∈ SU7 := (Subgroup.mem_normalizer_iff.1 h S1).1 S1_SU7
  have h2 : SU7 ≤ Subgroup.centralizer {S1} := (Subgroup.closure_le _).2 (by
    rintro _ rfl
    exact Subgroup.mem_centralizer_singleton_iff.2 rfl)
  exact absurd (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))
    (show ¬ (Ce * S1 * Ce⁻¹ * S1 = S1 * (Ce * S1 * Ce⁻¹)) by decide +kernel)

theorem Ca_notin4 : Ca ∉ fixL Pv4 := by
  show ¬ (Pv4 * (Ca : BitMatrix 248) = Pv4)
  decide +kernel

theorem KU1_ne : Cs ∉ KU1 := fun h ↦ Cs_notin1 (KU1_le_inv h)

theorem KU2_ne : Cb ∉ KU2 := fun h ↦ Cb_notin2 (KU2_le_inv h)

theorem KU3_ne : Ce ∉ KU3 := fun h ↦ Ce_notin3 (KU3_le_inv h)

theorem KU4_ne : Ca ∉ KU4 := fun h ↦ Ca_notin4 (KU4_le_inv h)

end CDCompact.Th248
