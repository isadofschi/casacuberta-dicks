/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Co1.Co1Base

/-!
# `Co₁` in dimension `24`: the members are proper

Part 4 of `Co1/Co1Four.lean`: an invariant of each member, checked on its generators, which the
generator `a` violates: `KU1` fixes the vector `v4` (`Pv4`, `G1 = 2¹¹:M₂₄ = Stab(v4)`); `KU2`
centralizes the `2A` involution `Z`; `KU3` normalizes `V = ⟨V1, V2⟩ ≅ 2²` and `KU4` normalizes
`U = ⟨U1, …, U4⟩ ≅ 2⁴` (both elementary abelian, so `a V1 a⁻¹` resp. `a U1 a⁻¹` failing to
commute with `V1` resp. `U2` shows that `a` normalizes neither).

Data: generated tables (found with GAP and checked independently there).
-/

namespace CDCompact.Co124

open TauCeti TauCeti.Sporadic

/-- The single-row matrix of the fixed vector `v4` of `G1 = 2¹¹:M₂₄`. -/
def Pv4 : BitMatrix 24 := BitMatrix.ofNat 24 0x11ab39

/-- A basis element `V1` of the `2²` subgroup `V = ⟨z, …⟩` (trio octads). -/
@[irreducible] def V1 : U :=
  ⟨BitMatrix.ofNat 24 0xd7730400000e242ed7dff42905efaac4719c1d5dde2a150c4af6b228a9f5bab274a6179350420f68c9af3ce3ef43788c6c09ebf81e627df7cbb522258f36a7ebb0a9d1a5ce772c5,
    BitMatrix.ofNat 24 0xd7730400000e242ed7dff42905efaac4719c1d5dde2a150c4af6b228a9f5bab274a6179350420f68c9af3ce3ef43788c6c09ebf81e627df7cbb522258f36a7ebb0a9d1a5ce772c5, by decide +kernel, by decide +kernel⟩

/-- A basis element `V2` of the `2²` subgroup `V = ⟨z, …⟩` (trio octads). -/
@[irreducible] def V2 : U :=
  ⟨BitMatrix.ofNat 24 0x1d70004000000c3ce45544a48d2660283ce42fabd49de730686f70f5df70a93a84b15ce4a43c49ef2794852460af2294312ea07c00ad92b46912d69d9b491809fd5d81f5f68d4c08,
    BitMatrix.ofNat 24 0x1d70004000000c3ce45544a48d2660283ce42fabd49de730686f70f5df70a93a84b15ce4a43c49ef2794852460af2294312ea07c00ad92b46912d69d9b491809fd5d81f5f68d4c08, by decide +kernel, by decide +kernel⟩

/-- A basis element `U1` of the `2⁴` subgroup `U ⊇ V` (sextet octads). -/
@[irreducible] def U1 : U :=
  ⟨BitMatrix.ofNat 24 0xeca730419730062d5d9c2f42718efa17ee21242d5d614faa9ed653c6e52f5e149773b18b8ff56a80c3d85c738fe08972c2275c4a8a2dd69906671f61e7d8a1217d82a1ba5c495844,
    BitMatrix.ofNat 24 0xeca730419730062d5d9c2f42718efa17ee21242d5d614faa9ed653c6e52f5e149773b18b8ff56a80c3d85c738fe08972c2275c4a8a2dd69906671f61e7d8a1217d82a1ba5c495844, by decide +kernel, by decide +kernel⟩

/-- A basis element `U2` of the `2⁴` subgroup `U ⊇ V` (sextet octads). -/
@[irreducible] def U2 : U :=
  ⟨BitMatrix.ofNat 24 0xe39730419730951b495b4688fd9f42406965b68c791dbb0e0fafed9c1dc140a40b58c26bee69c85b7e8105785eb72593ea8c2627fe1503a8caa1ca3e74eeb576d163b3c9ff92e51d,
    BitMatrix.ofNat 24 0xe39730419730951b495b4688fd9f42406965b68c791dbb0e0fafed9c1dc140a40b58c26bee69c85b7e8105785eb72593ea8c2627fe1503a8caa1ca3e74eeb576d163b3c9ff92e51d, by decide +kernel, by decide +kernel⟩

/-- A basis element `U3` of the `2⁴` subgroup `U ⊇ V` (sextet octads). -/
@[irreducible] def U3 : U :=
  ⟨BitMatrix.ofNat 24 0x6f773041973046f29d372efa645688f9854564f29dff8d6edbbc8faf7c670b1325028f1bcb59e1ac612bf7235043131b3de7018843ba35dcaf0aa4053db6ee086a6d2f44917400e9,
    BitMatrix.ofNat 24 0x6f773041973046f29d372efa645688f9854564f29dff8d6edbbc8faf7c670b1325028f1bcb59e1ac612bf7235043131b3de7018843ba35dcaf0aa4053db6ee086a6d2f44917400e9, by decide +kernel, by decide +kernel⟩

/-- A basis element `U4` of the `2⁴` subgroup `U ⊇ V` (sextet octads). -/
@[irreducible] def U4 : U :=
  ⟨BitMatrix.ofNat 24 0x1d70004000000c3ce45544a48d2660283ce42fabd49de730686f70f5df70a93a84b15ce4a43c49ef2794852460af2294312ea07c00ad92b46912d69d9b491809fd5d81f5f68d4c08,
    BitMatrix.ofNat 24 0x1d70004000000c3ce45544a48d2660283ce42fabd49de730686f70f5df70a93a84b15ce4a43c49ef2794852460af2294312ea07c00ad92b46912d69d9b491809fd5d81f5f68d4c08, by decide +kernel, by decide +kernel⟩

/-- `V`, elementary abelian of order `4`. -/
abbrev VU : Subgroup U := Subgroup.closure ({V1, V2} : Set U)

theorem V1_V : V1 ∈ VU := Subgroup.subset_closure (Set.mem_insert _ _)

theorem V2_V : V2 ∈ VU := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_singleton _))

/-- `U`, elementary abelian of order `16`. -/
abbrev UU : Subgroup U := Subgroup.closure ({U1, U2, U3, U4} : Set U)

theorem U1_UU : U1 ∈ UU := Subgroup.subset_closure (Set.mem_insert _ _)

theorem U2_UU : U2 ∈ UU := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert _ _))

theorem U3_UU : U3 ∈ UU := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert _ _)))

theorem U4_UU : U4 ∈ UU := Subgroup.subset_closure (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_insert_of_mem _ (Set.mem_singleton _))))

theorem X5_inv1 : X5 ∈ fixL Pv4 := by
  show Pv4 * (X5 : BitMatrix 24) = Pv4
  decide +kernel

theorem X6_inv1 : X6 ∈ fixL Pv4 := by
  show Pv4 * (X6 : BitMatrix 24) = Pv4
  decide +kernel

theorem X7_inv1 : X7 ∈ fixL Pv4 := by
  show Pv4 * (X7 : BitMatrix 24) = Pv4
  decide +kernel

theorem X8_inv1 : X8 ∈ fixL Pv4 := by
  show Pv4 * (X8 : BitMatrix 24) = Pv4
  decide +kernel

theorem X9_inv1 : X9 ∈ fixL Pv4 := by
  show Pv4 * (X9 : BitMatrix 24) = Pv4
  decide +kernel

theorem X10_inv1 : X10 ∈ fixL Pv4 := by
  show Pv4 * (X10 : BitMatrix 24) = Pv4
  decide +kernel

theorem X11_inv1 : X11 ∈ fixL Pv4 := by
  show Pv4 * (X11 : BitMatrix 24) = Pv4
  decide +kernel

theorem X12_inv1 : X12 ∈ fixL Pv4 := by
  show Pv4 * (X12 : BitMatrix 24) = Pv4
  decide +kernel

theorem KU1_le_inv : KU1 ≤ fixL Pv4 :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X5_inv1, X6_inv1, X7_inv1, X8_inv1, X9_inv1, X10_inv1, X11_inv1, X12_inv1])

theorem X1_inv2 : X1 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X1 * Z = Z * X1 by decide +kernel)

theorem X2_inv2 : X2 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X2 * Z = Z * X2 by decide +kernel)

theorem X3_inv2 : X3 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X3 * Z = Z * X3 by decide +kernel)

theorem X4_inv2 : X4 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X4 * Z = Z * X4 by decide +kernel)

theorem X8_inv2 : X8 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X8 * Z = Z * X8 by decide +kernel)

theorem X9_inv2 : X9 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X9 * Z = Z * X9 by decide +kernel)

theorem X10_inv2 : X10 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X10 * Z = Z * X10 by decide +kernel)

theorem X11_inv2 : X11 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X11 * Z = Z * X11 by decide +kernel)

theorem X12_inv2 : X12 ∈ Subgroup.centralizer {Z} :=
  Subgroup.mem_centralizer_singleton_iff.2 (show X12 * Z = Z * X12 by decide +kernel)

theorem KU2_le_inv : KU2 ≤ Subgroup.centralizer {Z} :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv2, X2_inv2, X3_inv2, X4_inv2, X8_inv2, X9_inv2, X10_inv2, X11_inv2, X12_inv2])

theorem X1_inv3 : X1 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X1 * V1 * X1⁻¹ = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X1 * V2 * X1⁻¹ = V2 by decide +kernel]
      exact V2_V
  · rintro _ (rfl | rfl)
    · rw [show X1⁻¹ * V1 * X1 = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X1⁻¹ * V2 * X1 = V2 by decide +kernel]
      exact V2_V

theorem X2_inv3 : X2 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X2 * V1 * X2⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X2 * V2 * X2⁻¹ = V2 by decide +kernel]
      exact V2_V
  · rintro _ (rfl | rfl)
    · rw [show X2⁻¹ * V1 * X2 = V1 by decide +kernel]
      exact V1_V
    · rw [show X2⁻¹ * V2 * X2 = V2 by decide +kernel]
      exact V2_V

theorem X3_inv3 : X3 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X3 * V1 * X3⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X3 * V2 * X3⁻¹ = V2 by decide +kernel]
      exact V2_V
  · rintro _ (rfl | rfl)
    · rw [show X3⁻¹ * V1 * X3 = V1 by decide +kernel]
      exact V1_V
    · rw [show X3⁻¹ * V2 * X3 = V2 by decide +kernel]
      exact V2_V

theorem X4_inv3 : X4 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X4 * V1 * X4⁻¹ = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X4 * V2 * X4⁻¹ = V2 by decide +kernel]
      exact V2_V
  · rintro _ (rfl | rfl)
    · rw [show X4⁻¹ * V1 * X4 = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X4⁻¹ * V2 * X4 = V2 by decide +kernel]
      exact V2_V

theorem X5_inv3 : X5 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X5 * V1 * X5⁻¹ = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X5 * V2 * X5⁻¹ = V2 by decide +kernel]
      exact V2_V
  · rintro _ (rfl | rfl)
    · rw [show X5⁻¹ * V1 * X5 = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X5⁻¹ * V2 * X5 = V2 by decide +kernel]
      exact V2_V

theorem X6_inv3 : X6 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X6 * V1 * X6⁻¹ = V1 by decide +kernel]
      exact V1_V
    · rw [show X6 * V2 * X6⁻¹ = V2 by decide +kernel]
      exact V2_V
  · rintro _ (rfl | rfl)
    · rw [show X6⁻¹ * V1 * X6 = V1 by decide +kernel]
      exact V1_V
    · rw [show X6⁻¹ * V2 * X6 = V2 by decide +kernel]
      exact V2_V

theorem X7_inv3 : X7 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X7 * V1 * X7⁻¹ = V2 by decide +kernel]
      exact V2_V
    · rw [show X7 * V2 * X7⁻¹ = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
  · rintro _ (rfl | rfl)
    · rw [show X7⁻¹ * V1 * X7 = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X7⁻¹ * V2 * X7 = V1 by decide +kernel]
      exact V1_V

theorem X11_inv3 : X11 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X11 * V1 * X11⁻¹ = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X11 * V2 * X11⁻¹ = V2 by decide +kernel]
      exact V2_V
  · rintro _ (rfl | rfl)
    · rw [show X11⁻¹ * V1 * X11 = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X11⁻¹ * V2 * X11 = V2 by decide +kernel]
      exact V2_V

theorem X12_inv3 : X12 ∈ Subgroup.normalizer (VU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl)
    · rw [show X12 * V1 * X12⁻¹ = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X12 * V2 * X12⁻¹ = V2 by decide +kernel]
      exact V2_V
  · rintro _ (rfl | rfl)
    · rw [show X12⁻¹ * V1 * X12 = V1 * V2 by decide +kernel]
      exact mul_mem (V1_V) (V2_V)
    · rw [show X12⁻¹ * V2 * X12 = V2 by decide +kernel]
      exact V2_V

theorem KU3_le_inv : KU3 ≤ Subgroup.normalizer (VU : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv3, X2_inv3, X3_inv3, X4_inv3, X5_inv3, X6_inv3, X7_inv3, X11_inv3, X12_inv3])

theorem X1_inv4 : X1 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X1 * U1 * X1⁻¹ = U2 by decide +kernel]
      exact U2_UU
    · rw [show X1 * U2 * X1⁻¹ = U1 by decide +kernel]
      exact U1_UU
    · rw [show X1 * U3 * X1⁻¹ = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X1 * U4 * X1⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X1⁻¹ * U1 * X1 = U2 by decide +kernel]
      exact U2_UU
    · rw [show X1⁻¹ * U2 * X1 = U1 by decide +kernel]
      exact U1_UU
    · rw [show X1⁻¹ * U3 * X1 = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X1⁻¹ * U4 * X1 = U4 by decide +kernel]
      exact U4_UU

theorem X2_inv4 : X2 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X2 * U1 * X2⁻¹ = U1 * U2 * U3 by decide +kernel]
      exact mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)
    · rw [show X2 * U2 * X2⁻¹ = U2 * U4 by decide +kernel]
      exact mul_mem (U2_UU) (U4_UU)
    · rw [show X2 * U3 * X2⁻¹ = U3 * U4 by decide +kernel]
      exact mul_mem (U3_UU) (U4_UU)
    · rw [show X2 * U4 * X2⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X2⁻¹ * U1 * X2 = U1 * U2 * U3 by decide +kernel]
      exact mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)
    · rw [show X2⁻¹ * U2 * X2 = U2 * U4 by decide +kernel]
      exact mul_mem (U2_UU) (U4_UU)
    · rw [show X2⁻¹ * U3 * X2 = U3 * U4 by decide +kernel]
      exact mul_mem (U3_UU) (U4_UU)
    · rw [show X2⁻¹ * U4 * X2 = U4 by decide +kernel]
      exact U4_UU

theorem X3_inv4 : X3 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X3 * U1 * X3⁻¹ = U1 by decide +kernel]
      exact U1_UU
    · rw [show X3 * U2 * X3⁻¹ = U3 by decide +kernel]
      exact U3_UU
    · rw [show X3 * U3 * X3⁻¹ = U2 by decide +kernel]
      exact U2_UU
    · rw [show X3 * U4 * X3⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X3⁻¹ * U1 * X3 = U1 by decide +kernel]
      exact U1_UU
    · rw [show X3⁻¹ * U2 * X3 = U3 by decide +kernel]
      exact U3_UU
    · rw [show X3⁻¹ * U3 * X3 = U2 by decide +kernel]
      exact U2_UU
    · rw [show X3⁻¹ * U4 * X3 = U4 by decide +kernel]
      exact U4_UU

theorem X4_inv4 : X4 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X4 * U1 * X4⁻¹ = U3 by decide +kernel]
      exact U3_UU
    · rw [show X4 * U2 * X4⁻¹ = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X4 * U3 * X4⁻¹ = U1 by decide +kernel]
      exact U1_UU
    · rw [show X4 * U4 * X4⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X4⁻¹ * U1 * X4 = U3 by decide +kernel]
      exact U3_UU
    · rw [show X4⁻¹ * U2 * X4 = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X4⁻¹ * U3 * X4 = U1 by decide +kernel]
      exact U1_UU
    · rw [show X4⁻¹ * U4 * X4 = U4 by decide +kernel]
      exact U4_UU

theorem X5_inv4 : X5 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X5 * U1 * X5⁻¹ = U2 by decide +kernel]
      exact U2_UU
    · rw [show X5 * U2 * X5⁻¹ = U1 by decide +kernel]
      exact U1_UU
    · rw [show X5 * U3 * X5⁻¹ = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X5 * U4 * X5⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X5⁻¹ * U1 * X5 = U2 by decide +kernel]
      exact U2_UU
    · rw [show X5⁻¹ * U2 * X5 = U1 by decide +kernel]
      exact U1_UU
    · rw [show X5⁻¹ * U3 * X5 = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X5⁻¹ * U4 * X5 = U4 by decide +kernel]
      exact U4_UU

theorem X6_inv4 : X6 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X6 * U1 * X6⁻¹ = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X6 * U2 * X6⁻¹ = U2 by decide +kernel]
      exact U2_UU
    · rw [show X6 * U3 * X6⁻¹ = U3 by decide +kernel]
      exact U3_UU
    · rw [show X6 * U4 * X6⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X6⁻¹ * U1 * X6 = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X6⁻¹ * U2 * X6 = U2 by decide +kernel]
      exact U2_UU
    · rw [show X6⁻¹ * U3 * X6 = U3 by decide +kernel]
      exact U3_UU
    · rw [show X6⁻¹ * U4 * X6 = U4 by decide +kernel]
      exact U4_UU

theorem X7_inv4 : X7 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X7 * U1 * X7⁻¹ = U1 * U2 by decide +kernel]
      exact mul_mem (U1_UU) (U2_UU)
    · rw [show X7 * U2 * X7⁻¹ = U1 by decide +kernel]
      exact U1_UU
    · rw [show X7 * U3 * X7⁻¹ = U1 * U4 by decide +kernel]
      exact mul_mem (U1_UU) (U4_UU)
    · rw [show X7 * U4 * X7⁻¹ = U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (U2_UU) (U3_UU)) (U4_UU)
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X7⁻¹ * U1 * X7 = U2 by decide +kernel]
      exact U2_UU
    · rw [show X7⁻¹ * U2 * X7 = U1 * U2 by decide +kernel]
      exact mul_mem (U1_UU) (U2_UU)
    · rw [show X7⁻¹ * U3 * X7 = U1 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (U1_UU) (U3_UU)) (U4_UU)
    · rw [show X7⁻¹ * U4 * X7 = U2 * U3 by decide +kernel]
      exact mul_mem (U2_UU) (U3_UU)

theorem X8_inv4 : X8 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X8 * U1 * X8⁻¹ = U3 by decide +kernel]
      exact U3_UU
    · rw [show X8 * U2 * X8⁻¹ = U1 by decide +kernel]
      exact U1_UU
    · rw [show X8 * U3 * X8⁻¹ = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X8 * U4 * X8⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X8⁻¹ * U1 * X8 = U2 by decide +kernel]
      exact U2_UU
    · rw [show X8⁻¹ * U2 * X8 = U1 * U2 * U3 * U4 by decide +kernel]
      exact mul_mem (mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)) (U4_UU)
    · rw [show X8⁻¹ * U3 * X8 = U1 by decide +kernel]
      exact U1_UU
    · rw [show X8⁻¹ * U4 * X8 = U4 by decide +kernel]
      exact U4_UU

theorem X9_inv4 : X9 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X9 * U1 * X9⁻¹ = U1 by decide +kernel]
      exact U1_UU
    · rw [show X9 * U2 * X9⁻¹ = U2 by decide +kernel]
      exact U2_UU
    · rw [show X9 * U3 * X9⁻¹ = U3 by decide +kernel]
      exact U3_UU
    · rw [show X9 * U4 * X9⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X9⁻¹ * U1 * X9 = U1 by decide +kernel]
      exact U1_UU
    · rw [show X9⁻¹ * U2 * X9 = U2 by decide +kernel]
      exact U2_UU
    · rw [show X9⁻¹ * U3 * X9 = U3 by decide +kernel]
      exact U3_UU
    · rw [show X9⁻¹ * U4 * X9 = U4 by decide +kernel]
      exact U4_UU

theorem X10_inv4 : X10 ∈ Subgroup.normalizer (UU : Set U) := by
  apply Subgroup.mem_normalizer_closure_of_conj_mem
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X10 * U1 * X10⁻¹ = U1 * U4 by decide +kernel]
      exact mul_mem (U1_UU) (U4_UU)
    · rw [show X10 * U2 * X10⁻¹ = U1 * U2 * U3 by decide +kernel]
      exact mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)
    · rw [show X10 * U3 * X10⁻¹ = U3 * U4 by decide +kernel]
      exact mul_mem (U3_UU) (U4_UU)
    · rw [show X10 * U4 * X10⁻¹ = U4 by decide +kernel]
      exact U4_UU
  · rintro _ (rfl | rfl | rfl | rfl)
    · rw [show X10⁻¹ * U1 * X10 = U1 * U4 by decide +kernel]
      exact mul_mem (U1_UU) (U4_UU)
    · rw [show X10⁻¹ * U2 * X10 = U1 * U2 * U3 by decide +kernel]
      exact mul_mem (mul_mem (U1_UU) (U2_UU)) (U3_UU)
    · rw [show X10⁻¹ * U3 * X10 = U3 * U4 by decide +kernel]
      exact mul_mem (U3_UU) (U4_UU)
    · rw [show X10⁻¹ * U4 * X10 = U4 by decide +kernel]
      exact U4_UU

theorem KU4_le_inv : KU4 ≤ Subgroup.normalizer (UU : Set U) :=
  (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [X1_inv4, X2_inv4, X3_inv4, X4_inv4, X5_inv4, X6_inv4, X7_inv4, X8_inv4, X9_inv4, X10_inv4])

theorem Ca_notin1 : Ca ∉ fixL Pv4 := by
  show ¬ (Pv4 * (Ca : BitMatrix 24) = Pv4)
  decide +kernel

theorem Ca_notin2 : Ca ∉ Subgroup.centralizer {Z} := fun h ↦
  absurd (Subgroup.mem_centralizer_singleton_iff.1 h) (show ¬ (Ca * Z = Z * Ca) by decide +kernel)

theorem Ca_notin3 : Ca ∉ Subgroup.normalizer (VU : Set U) := by
  intro h
  have h1 : Ca * V1 * Ca⁻¹ ∈ VU := (Subgroup.mem_normalizer_iff.1 h V1).1 V1_V
  have h2 : VU ≤ Subgroup.centralizer {V1} := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl) <;>
      exact Subgroup.mem_centralizer_singleton_iff.2 (by show _ * _ = _ * _; decide +kernel))
  exact absurd (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))
    (show ¬ (Ca * V1 * Ca⁻¹ * V1 = V1 * (Ca * V1 * Ca⁻¹)) by decide +kernel)

theorem Ca_notin4 : Ca ∉ Subgroup.normalizer (UU : Set U) := by
  intro h
  have h1 : Ca * U1 * Ca⁻¹ ∈ UU := (Subgroup.mem_normalizer_iff.1 h U1).1 U1_UU
  have h2 : UU ≤ Subgroup.centralizer {U2} := (Subgroup.closure_le _).2 (by
    rintro _ (rfl | rfl | rfl | rfl) <;>
      exact Subgroup.mem_centralizer_singleton_iff.2 (by show _ * _ = _ * _; decide +kernel))
  exact absurd (Subgroup.mem_centralizer_singleton_iff.1 (h2 h1))
    (show ¬ (Ca * U1 * Ca⁻¹ * U2 = U2 * (Ca * U1 * Ca⁻¹)) by decide +kernel)

theorem KU1_ne : Ca ∉ KU1 := fun h ↦ Ca_notin1 (KU1_le_inv h)

theorem KU2_ne : Ca ∉ KU2 := fun h ↦ Ca_notin2 (KU2_le_inv h)

theorem KU3_ne : Ca ∉ KU3 := fun h ↦ Ca_notin3 (KU3_le_inv h)

theorem KU4_ne : Ca ∉ KU4 := fun h ↦ Ca_notin4 (KU4_le_inv h)

theorem KU_ne (j : Fin 4) : Ca ∉ KU j := by
  fin_cases j
  exacts [KU1_ne, KU2_ne, KU3_ne, KU4_ne]

end CDCompact.Co124
