/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.Witness
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.M22Four
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Simple
import CDCompact.Shared.GroupTheory.Perm.Diagonal
import CDCompact.FiniteSimpleGroups.Sporadic.MathieuCarriers
import CDCompact.FiniteSimpleGroups.Data.FourSubgroup
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.HigmanSims
import TauCeti.GroupTheory.SpecificGroups.CFSG.Sporadic.Presentation

/-!
# A four-subgroup family for `HS` ([AS, (6.13)])

`P = ⟨A, B⟩ ≤ Perm (Fin 100)`: the Higman–Sims group on `100` points, with `A, B` satisfying the
thirteen relators of TauCeti's `hsPresentation` (ATLAS standard generators). Hence the presented
carrier `SporadicName.HS.Group` maps onto `P` (`exists_surjective_HS`).

The point stabilizers `K i` at `0, 1, 2, 3` form a `FourSubgroupData P`:
* `K1 ≅ M₂₂`: `K1` is the image of TauCeti's presented `M₂₂` (its three relators checked in
  `Perm (Fin 100)`), which is simple (`m22CarrierIso`, `isSimpleGroup_M22`), so `K1 ≅ M22`
  (`Perm.nonempty_mulEquiv_range_of_isSimpleGroup`), of order `443520`, with no witness-free simple quotient;
* `K i = g i K1 (g i)⁻¹` fixes `i`, so `K i ≠ ⊤`;
* twelve elements of the triple intersections generate `A` and `B`.

Data: found with GAP. All checks `decide +kernel`.
-/

namespace CDCompact.HS100

open TauCeti TauCeti.Sporadic Equiv MulAction Mathieu.D22
open scoped commutatorElement

/-- The standard generator `a` of `HS` (class `2A`) on `100` points. -/
def A : Perm (Fin 100) where
  toFun := ![87, 1, 19, 47, 90, 22, 29, 48, 8, 68, 85, 59, 70, 77, 39, 71, 30, 69, 18, 2, 20, 58, 5, 23, 24, 36, 34, 65, 28, 6, 16, 97, 32, 75, 26, 35, 25, 52, 38, 14, 89, 41, 57, 43, 86, 54, 74, 3, 7, 82, 78, 79, 37, 53, 45, 55, 56, 42, 21, 11, 60, 83, 96, 72, 66, 27, 64, 95, 9, 17, 12, 15, 63, 93, 46, 33, 76, 13, 50, 51, 98, 81, 49, 61, 91, 10, 44, 0, 92, 40, 4, 84, 88, 73, 94, 67, 62, 31, 80, 99]
  invFun := ![87, 1, 19, 47, 90, 22, 29, 48, 8, 68, 85, 59, 70, 77, 39, 71, 30, 69, 18, 2, 20, 58, 5, 23, 24, 36, 34, 65, 28, 6, 16, 97, 32, 75, 26, 35, 25, 52, 38, 14, 89, 41, 57, 43, 86, 54, 74, 3, 7, 82, 78, 79, 37, 53, 45, 55, 56, 42, 21, 11, 60, 83, 96, 72, 66, 27, 64, 95, 9, 17, 12, 15, 63, 93, 46, 33, 76, 13, 50, 51, 98, 81, 49, 61, 91, 10, 44, 0, 92, 40, 4, 84, 88, 73, 94, 67, 62, 31, 80, 99]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- The standard generator `b` of `HS` (class `5A`) on `100` points. -/
def B : Perm (Fin 100) where
  toFun := ![48, 3, 85, 37, 35, 32, 72, 54, 22, 79, 6, 52, 70, 74, 16, 94, 57, 49, 7, 26, 30, 36, 42, 17, 83, 1, 89, 99, 38, 41, 47, 64, 76, 53, 29, 88, 31, 55, 46, 84, 61, 2, 92, 8, 45, 24, 87, 40, 12, 9, 18, 11, 93, 66, 95, 25, 60, 97, 80, 10, 68, 20, 59, 28, 90, 0, 82, 14, 15, 27, 65, 44, 62, 78, 19, 98, 75, 86, 91, 23, 73, 51, 96, 71, 69, 34, 4, 63, 77, 13, 21, 58, 43, 81, 56, 50, 33, 67, 5, 39]
  invFun := ![65, 25, 41, 1, 86, 98, 10, 18, 43, 49, 59, 51, 48, 89, 67, 68, 14, 23, 50, 74, 61, 90, 8, 79, 45, 55, 19, 69, 63, 34, 20, 36, 5, 96, 85, 4, 21, 3, 28, 99, 47, 29, 22, 92, 71, 44, 38, 30, 0, 17, 95, 81, 11, 33, 7, 37, 94, 16, 91, 62, 56, 40, 72, 87, 31, 70, 53, 97, 60, 84, 12, 83, 6, 80, 13, 76, 32, 88, 73, 9, 58, 93, 66, 24, 39, 2, 77, 46, 35, 26, 64, 78, 42, 52, 15, 54, 82, 57, 75, 27]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- Image of `M22.a` in the stabilizer of `0`. -/
def k1 : Perm (Fin 100) where
  toFun := ![0, 79, 65, 3, 11, 29, 43, 7, 28, 71, 52, 4, 38, 41, 14, 84, 31, 57, 76, 46, 92, 35, 94, 98, 48, 93, 67, 83, 8, 5, 30, 16, 32, 77, 59, 21, 61, 37, 12, 40, 39, 13, 60, 6, 44, 53, 19, 47, 24, 49, 66, 51, 10, 45, 54, 55, 69, 17, 58, 34, 42, 36, 62, 81, 90, 2, 50, 26, 68, 56, 70, 9, 80, 74, 73, 99, 18, 33, 95, 1, 72, 63, 85, 27, 15, 82, 89, 87, 88, 86, 64, 91, 20, 25, 22, 78, 97, 96, 23, 75]
  invFun := ![0, 79, 65, 3, 11, 29, 43, 7, 28, 71, 52, 4, 38, 41, 14, 84, 31, 57, 76, 46, 92, 35, 94, 98, 48, 93, 67, 83, 8, 5, 30, 16, 32, 77, 59, 21, 61, 37, 12, 40, 39, 13, 60, 6, 44, 53, 19, 47, 24, 49, 66, 51, 10, 45, 54, 55, 69, 17, 58, 34, 42, 36, 62, 81, 90, 2, 50, 26, 68, 56, 70, 9, 80, 74, 73, 99, 18, 33, 95, 1, 72, 63, 85, 27, 15, 82, 89, 87, 88, 86, 64, 91, 20, 25, 22, 78, 97, 96, 23, 75]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

/-- Image of `M22.b` in the stabilizer of `0`. -/
def k2 : Perm (Fin 100) where
  toFun := ![0, 54, 92, 6, 38, 82, 3, 77, 47, 39, 91, 9, 8, 76, 80, 96, 22, 84, 72, 20, 19, 16, 65, 93, 58, 48, 12, 86, 52, 29, 64, 57, 71, 1, 94, 36, 51, 46, 70, 49, 40, 81, 99, 31, 66, 35, 13, 26, 30, 11, 4, 45, 32, 24, 56, 15, 33, 75, 68, 7, 74, 61, 89, 63, 25, 21, 44, 67, 53, 55, 50, 28, 87, 18, 95, 43, 37, 85, 78, 60, 17, 5, 41, 88, 14, 59, 97, 73, 83, 42, 90, 10, 23, 2, 34, 79, 69, 98, 27, 62]
  invFun := ![0, 33, 93, 6, 50, 81, 3, 59, 12, 11, 91, 49, 26, 46, 84, 55, 21, 80, 73, 20, 19, 65, 16, 92, 53, 64, 47, 98, 71, 29, 48, 43, 52, 56, 94, 45, 35, 76, 4, 9, 40, 82, 89, 75, 66, 51, 37, 8, 25, 39, 70, 36, 28, 68, 1, 69, 54, 31, 24, 85, 79, 61, 99, 63, 30, 22, 44, 67, 58, 96, 38, 32, 18, 87, 60, 57, 13, 7, 78, 95, 14, 41, 5, 88, 17, 77, 27, 72, 83, 62, 90, 10, 2, 23, 34, 74, 15, 86, 97, 42]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

theorem k1_eq : k1 = A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * B * A⁻¹ * B * B * A * B * A * B⁻¹ * A * B * A * B⁻¹ * A * B⁻¹ * A * B⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A * B⁻¹ * A * B * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B * A⁻¹ * B⁻¹ * A⁻¹ * B * A * B⁻¹ * A * B⁻¹ * A * B * B * A * B⁻¹ * A * B * A * B⁻¹ * B⁻¹ * B⁻¹ * A * B⁻¹ * B⁻¹ * A * B * B * A * B * A * B * B * A * B⁻¹ * B⁻¹ * A * B * B * A * B⁻¹ := by decide +kernel

theorem k2_eq : k2 = B * B * A * B⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * B * A⁻¹ * B * B * A⁻¹ * B * B * B * A * B * A * B * B * A * B⁻¹ * B⁻¹ * A * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B * A⁻¹ * B * B * A * B⁻¹ * A * B⁻¹ * A⁻¹ * B * A⁻¹ * B⁻¹ * A⁻¹ * B * B * A⁻¹ * B⁻¹ := by decide +kernel

/-- `g0` sends `0` to `0`. -/
def g0 : Perm (Fin 100) := 1

/-- `g1` sends `0` to `1`. -/
def g1 : Perm (Fin 100) := B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B * A⁻¹ * B⁻¹ * A * B * A * B * B * A * B * A⁻¹ * B * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A * B⁻¹ * A * B * A * B * A⁻¹ * B * B * A⁻¹ * B * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * B⁻¹ * A * B⁻¹ * B⁻¹ * A * B * B * A * B * A * B * B * A * B⁻¹ * B⁻¹ * A * B * B * A * B⁻¹

/-- `g2` sends `0` to `2`. -/
def g2 : Perm (Fin 100) := A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B * A⁻¹ * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * B * B * B * A * B⁻¹ * B⁻¹ * A * B * B * A * B⁻¹ * B⁻¹ * A * B * B * B * A * B⁻¹ * B⁻¹ * A * B

/-- `g3` sends `0` to `3`. -/
def g3 : Perm (Fin 100) := B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * A⁻¹ * B⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B * B * A * B⁻¹ * A * B * A * B⁻¹ * B⁻¹ * A * B * A * B * A * A * B * B * A * B * A⁻¹ * B * B * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A⁻¹ * A⁻¹ * B⁻¹ * B⁻¹ * A * B * B * A * B⁻¹ * B⁻¹ * A * B⁻¹ * A * B⁻¹ * B⁻¹ * A * B * B * A * B * A * B

/-- The Higman–Sims group on `100` points. -/
def P : Subgroup (Perm (Fin 100)) := Subgroup.closure {A, B}

theorem A_mem : A ∈ P := Subgroup.subset_closure (by simp)

theorem B_mem : B ∈ P := Subgroup.subset_closure (by simp)

/-- Membership in `P` of a word in `A, B`. -/
local macro "P_mem" : tactic => `(tactic| simp only [mul_mem_cancel_right A_mem,
  mul_mem_cancel_right B_mem, mul_mem_cancel_right (inv_mem A_mem),
  mul_mem_cancel_right (inv_mem B_mem), A_mem, B_mem, inv_mem A_mem, inv_mem B_mem, one_mem])

/-! ### The presentation of `HS` holds in `P` -/

/-- The images of the presentation generators. -/
def img (i : Fin SporadicName.HS.presentation.generatorCount) : Perm (Fin 100) :=
  if (i : ℕ) = 0 then A else B

/-- **The thirteen relators of `HS` hold for `A, B`.** -/
theorem relators_hold : ∀ t ∈ SporadicName.HS.presentation.transcribed,
    FreeGroup.lift img t.toFreeGroup = 1 := by
  suffices key : ∀ Q : GroupPresentation, Q = hsPresentation → ∀ t ∈ Q.transcribed,
      FreeGroup.lift (fun i : Fin Q.generatorCount ↦ if (i : ℕ) = 0 then A else B)
        t.toFreeGroup = 1 from
    key _ SporadicName.presentation_HS
  rintro Q rfl
  simp only [hsPresentation_transcribed, List.mem_cons, List.not_mem_nil, or_false,
    forall_eq_or_imp, forall_eq, Relator.lift_toFreeGroup, Relator.eval_mul, Relator.eval_pow,
    Relator.eval_inv, Relator.eval_gen, Relator.eval_comm, commutatorElement_def, one_ne_zero,
    ↓reduceIte]
  decide +kernel

theorem closure_img : Subgroup.closure (Set.range img) = P := by
  have h : SporadicName.HS.presentation.generatorCount = 2 := by
    rw [SporadicName.presentation_HS]
    simp
  congr 1
  ext σ
  simp only [Set.mem_range, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨i, rfl⟩
    by_cases hi : (i : ℕ) = 0 <;> simp [img, hi]
  · rintro (rfl | rfl)
    · exact ⟨⟨0, by omega⟩, by simp [img]⟩
    · exact ⟨⟨1, by omega⟩, by simp [img]⟩

/-- **The presented carrier of `HS` maps onto `P`.** -/
theorem exists_surjective_HS : ∃ f : SporadicName.HS.Group →* P, Function.Surjective f :=
  SporadicName.HS.presentation.exists_surjective_of_closure_range_eq ⟨img, relators_hold⟩
    closure_img

instance : Nontrivial P := ⟨⟨⟨A, A_mem⟩, 1, fun h ↦ by
  have := congrArg Subtype.val h
  revert this
  decide +kernel⟩⟩

/-! ### The point stabilizer `K1 ≅ M₂₂` -/

/-- The image of TauCeti's `M22.imageA` under `a ↦ k1`, `b ↦ k2`. -/
def iA : Perm (Fin 100) :=
  k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹

/-- The image of TauCeti's `M22.imageB = a * b`. -/
def iB : Perm (Fin 100) := k1 * k2

/-- The images of the presentation generators of `M₂₂` in the stabilizer of `0`. -/
def imgM (i : Fin SporadicName.M22.presentation.generatorCount) : Perm (Fin 100) :=
  if (i : ℕ) = 0 then iA else iB

/-- **The three relators of `M₂₂` hold for `iA, iB`.** -/
theorem relatorsM : ∀ t ∈ SporadicName.M22.presentation.transcribed,
    FreeGroup.lift imgM t.toFreeGroup = 1 := by
  suffices key : ∀ Q : GroupPresentation, Q = m22Presentation → ∀ t ∈ Q.transcribed,
      FreeGroup.lift (fun i : Fin Q.generatorCount ↦ if (i : ℕ) = 0 then iA else iB)
        t.toFreeGroup = 1 from
    key _ SporadicName.presentation_M22
  rintro Q rfl
  simp only [m22Presentation_transcribed, List.mem_cons, List.not_mem_nil, or_false,
    forall_eq_or_imp, forall_eq, Relator.lift_toFreeGroup, Relator.eval_mul, Relator.eval_pow,
    Relator.eval_inv, Relator.eval_gen, one_ne_zero, ↓reduceIte]
  unfold iA iB
  decide +kernel

/-- The presented `M₂₂` mapped into `Perm (Fin 100)`. -/
def ψ : SporadicName.M22.Group →* Perm (Fin 100) :=
  SporadicName.M22.presentation.homEquiv.symm ⟨imgM, relatorsM⟩

/-- The stabilizer of `0`: the image of `ψ`. -/
def K1 : Subgroup (Perm (Fin 100)) := ψ.range

theorem K1_eq : K1 = Subgroup.closure {iA, iB} := by
  rw [K1, ψ, GroupPresentation.range_homEquiv_symm]
  have h : SporadicName.M22.presentation.generatorCount = 2 := by
    rw [SporadicName.presentation_M22]
    simp
  congr 1
  ext σ
  simp only [Set.mem_range, Set.mem_insert_iff, Set.mem_singleton_iff]
  constructor
  · rintro ⟨i, rfl⟩
    by_cases hi : (i : ℕ) = 0 <;> simp [imgM, hi]
  · rintro (rfl | rfl)
    · exact ⟨⟨0, by omega⟩, by simp [imgM]⟩
    · exact ⟨⟨1, by omega⟩, by simp [imgM]⟩

theorem iA_mem : iA ∈ K1 := K1_eq ▸ Subgroup.subset_closure (by simp)

theorem iB_mem : iB ∈ K1 := K1_eq ▸ Subgroup.subset_closure (by simp)

theorem k1_eq_i : k1 = iA⁻¹ * iB⁻¹ * iA⁻¹ * iB * iA⁻¹ * iA⁻¹ * iB * iA * iA := by
  unfold iA iB
  decide +kernel

theorem k2_eq_i : k2 = k1 * iB := by
  unfold iB
  decide +kernel

theorem k1_mem : k1 ∈ K1 := by
  rw [k1_eq_i]
  simp only [mul_mem_cancel_right iA_mem, mul_mem_cancel_right iB_mem,
    mul_mem_cancel_right (inv_mem iA_mem), mul_mem_cancel_right (inv_mem iB_mem), inv_mem iA_mem]

theorem k2_mem : k2 ∈ K1 := by
  rw [k2_eq_i]
  exact mul_mem k1_mem iB_mem

/-- Membership in `K1` of a word in `k1, k2`. -/
local macro "k_mem" : tactic => `(tactic| simp only [mul_mem_cancel_right k1_mem,
  mul_mem_cancel_right k2_mem, mul_mem_cancel_right (inv_mem k1_mem),
  mul_mem_cancel_right (inv_mem k2_mem), k1_mem, k2_mem, inv_mem k1_mem, inv_mem k2_mem, one_mem])

theorem K1_ne_bot : K1 ≠ ⊥ := by
  intro h
  have : iB ∈ (⊥ : Subgroup (Perm (Fin 100))) := h ▸ iB_mem
  rw [Subgroup.mem_bot] at this
  revert this
  unfold iB
  decide +kernel

/-- **`K1 ≅ M₂₂`**: the presented `M₂₂` is simple (it is the simple permutation model, by
`m22CarrierIso` and `isSimpleGroup_M22`), so its nontrivial image `K1` is isomorphic to it. -/
theorem nonempty_K1_equiv : Nonempty (K1 ≃* M22) := by
  obtain ⟨e22⟩ := m22CarrierIso
  have : IsSimpleGroup M22 := TauCeti.Sporadic.isSimpleGroup_M22
  have : IsSimpleGroup SporadicName.M22.Group := e22.isSimpleGroup
  obtain ⟨eK⟩ := Perm.nonempty_mulEquiv_range_of_isSimpleGroup ψ K1_ne_bot
  exact ⟨eK.symm.trans e22⟩

theorem K1_le_stab : ∀ k ∈ K1, k 0 = 0 := by
  intro k hk
  have : K1 ≤ MulAction.stabilizer (Perm (Fin 100)) (0 : Fin 100) := by
    rw [K1_eq, Subgroup.closure_le]
    rintro x (rfl | rfl) <;> simp only [SetLike.mem_coe, MulAction.mem_stabilizer_iff,
      Perm.smul_def] <;> decide +kernel
  simpa [MulAction.mem_stabilizer_iff, Perm.smul_def] using this hk

theorem k1_memP : k1 ∈ P := by
  rw [k1_eq]
  P_mem

theorem k2_memP : k2 ∈ P := by
  rw [k2_eq]
  P_mem

theorem K1_le_P : K1 ≤ P := by
  rw [K1_eq, Subgroup.closure_le]
  rintro x (rfl | rfl)
  · show iA ∈ P
    unfold iA
    simp only [mul_mem_cancel_right k1_memP, mul_mem_cancel_right k2_memP,
      mul_mem_cancel_right (inv_mem k1_memP), mul_mem_cancel_right (inv_mem k2_memP), k2_memP]
  · exact mul_mem k1_memP k2_memP

/-! ### The four subgroups -/

/-- `g i` sends `0` to `i`. -/
def g : Fin 4 → Perm (Fin 100) := ![g0, g1, g2, g3]

theorem g_mem (i : Fin 4) : g i ∈ P := by
  fin_cases i
  · exact one_mem _
  · show g1 ∈ P
    unfold g1
    P_mem
  · show g2 ∈ P
    unfold g2
    P_mem
  · show g3 ∈ P
    unfold g3
    P_mem

theorem moves : ∀ i : Fin 4, A (g i 0) ≠ g i 0 ∨ B (g i 0) ≠ g i 0 := by
  decide +kernel

/-- The stabilizer of `i`. -/
def Kp (i : Fin 4) : Subgroup (Perm (Fin 100)) := K1.map (MulAut.conj (g i)).toMonoidHom

theorem Kp_le (i : Fin 4) : Kp i ≤ P := by
  rintro _ ⟨k, hk, rfl⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply]
  exact mul_mem (mul_mem (g_mem i) (K1_le_P hk)) (inv_mem (g_mem i))

theorem mem_Kp (j : Fin 4) {w : Perm (Fin 100)} (hw : w ∈ K1) : g j * w * (g j)⁻¹ ∈ Kp j :=
  ⟨w, hw, by simp [MulAut.conj_apply]⟩

theorem Kp_fix (i : Fin 4) : ∀ k ∈ Kp i, k (g i 0) = g i 0 := by
  rintro _ ⟨w, hw, rfl⟩
  simp only [MulEquiv.coe_toMonoidHom, MulAut.conj_apply, Perm.mul_apply]
  rw [show (g i)⁻¹ (g i 0) = 0 from (g i).symm_apply_apply 0, K1_le_stab w hw]

/-- The four subgroups of `P`. -/
def K (i : Fin 4) : Subgroup P := (Kp i).subgroupOf P

/-- `K i ≅ M₂₂`. -/
noncomputable def equivM22 (i : Fin 4) : K i ≃* M22 :=
  (Subgroup.subgroupOfEquivOfLe (Kp_le i)).trans
    ((K1.equivMapOfInjective _ fun _ _ h ↦ (MulAut.conj (g i)).injective h).symm.trans
      nonempty_K1_equiv.some)

theorem noWitnessFreeQuotient_K (i : Fin 4) :
    ∀ (N : Subgroup (K i)) [N.Normal], ¬ IsWitnessFreeSimple (K i ⧸ N) :=
  noWitnessFreeQuotient_of_mulEquiv (equivM22 i).symm CDCompact.Mathieu.noWitnessFreeQuotient_M22

theorem K_ne_top (i : Fin 4) : K i ≠ ⊤ := by
  intro h
  rcases moves i with hA | hB
  · have : (⟨A, A_mem⟩ : P) ∈ K i := h ▸ Subgroup.mem_top _
    rw [K, Subgroup.mem_subgroupOf] at this
    exact hA (Kp_fix i _ this)
  · have : (⟨B, B_mem⟩ : P) ∈ K i := h ▸ Subgroup.mem_top _
    rw [K, Subgroup.mem_subgroupOf] at this
    exact hB (Kp_fix i _ this)

/-- The join of the triple intersections, inside `Perm (Fin 100)`. -/
def Sp : Subgroup (Perm (Fin 100)) := (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j).map P.subtype

theorem mem_Sp {h : Perm (Fin 100)} (i : Fin 4) (hK : ∀ j, j ≠ i → h ∈ Kp j) : h ∈ Sp := by
  obtain ⟨j, hj⟩ : ∃ j : Fin 4, j ≠ i := ⟨i + 1, by fin_cases i <;> decide⟩
  exact ⟨⟨h, Kp_le j (hK j hj)⟩, Subgroup.mem_iSup_of_mem i (Subgroup.mem_iInf.2 fun j ↦
    Subgroup.mem_iInf.2 fun hji ↦ Subgroup.mem_subgroupOf.2 (hK j hji)), rfl⟩

/-- An element fixing the points of `Y` other than `Y 0`. -/
def h1 : Perm (Fin 100) where
  toFun := ![68, 1, 2, 3, 4, 65, 6, 5, 47, 30, 19, 69, 7, 73, 63, 48, 21, 61, 25, 88, 83, 36, 85, 39, 38, 97, 22, 9, 23, 34, 96, 90, 11, 43, 95, 82, 99, 32, 57, 98, 44, 26, 35, 0, 53, 89, 49, 45, 13, 46, 17, 81, 52, 80, 14, 55, 70, 78, 31, 42, 84, 74, 77, 79, 64, 12, 58, 94, 33, 37, 56, 87, 86, 15, 50, 29, 92, 62, 24, 54, 40, 51, 59, 20, 67, 41, 72, 76, 91, 8, 66, 10, 71, 18, 60, 75, 27, 93, 28, 16]
  invFun := ![43, 1, 2, 3, 4, 7, 6, 12, 89, 27, 91, 32, 65, 48, 54, 73, 99, 50, 93, 10, 83, 16, 26, 28, 78, 18, 41, 96, 98, 75, 9, 58, 37, 68, 29, 42, 21, 69, 24, 23, 80, 85, 59, 33, 40, 47, 49, 8, 15, 46, 74, 81, 52, 44, 79, 55, 70, 38, 66, 82, 94, 17, 77, 14, 64, 5, 90, 84, 0, 11, 56, 92, 86, 13, 61, 95, 87, 62, 57, 63, 53, 51, 35, 20, 60, 22, 72, 71, 19, 45, 31, 88, 76, 97, 67, 34, 30, 25, 39, 36]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h1_Sp : h1 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h1 = g 1 * (k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h1 = g 2 * (k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h1 = g 3 * (k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 0`. -/
def h2 : Perm (Fin 100) where
  toFun := ![73, 1, 2, 3, 8, 98, 45, 66, 6, 96, 71, 50, 79, 48, 5, 68, 36, 11, 76, 91, 55, 86, 39, 12, 57, 93, 7, 30, 41, 81, 9, 65, 59, 43, 75, 69, 16, 74, 78, 90, 53, 54, 17, 13, 70, 4, 49, 47, 33, 46, 42, 29, 52, 40, 58, 20, 44, 38, 28, 35, 23, 37, 62, 22, 77, 85, 94, 14, 0, 32, 80, 97, 21, 15, 82, 34, 88, 64, 24, 60, 56, 95, 61, 83, 31, 84, 99, 10, 92, 89, 63, 25, 18, 19, 26, 51, 27, 87, 67, 72]
  invFun := ![68, 1, 2, 3, 45, 14, 8, 26, 4, 30, 87, 17, 23, 43, 67, 73, 36, 42, 92, 93, 55, 72, 63, 60, 78, 91, 94, 96, 58, 51, 27, 84, 69, 48, 75, 59, 16, 61, 57, 22, 53, 28, 50, 33, 56, 6, 49, 47, 13, 46, 11, 95, 52, 40, 41, 20, 80, 24, 54, 32, 79, 82, 62, 90, 77, 31, 7, 98, 15, 35, 44, 10, 99, 0, 37, 34, 18, 64, 38, 12, 70, 29, 74, 83, 85, 65, 21, 97, 76, 89, 39, 19, 88, 25, 66, 81, 9, 71, 5, 86]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h2_Sp : h2 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h2 = g 1 * (k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h2 = g 2 * (k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h2 = g 3 * (k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 0`. -/
def h3 : Perm (Fin 100) where
  toFun := ![23, 1, 2, 3, 29, 5, 95, 33, 34, 9, 25, 35, 60, 79, 7, 98, 86, 42, 19, 87, 20, 53, 58, 94, 38, 92, 68, 96, 26, 89, 27, 73, 50, 14, 81, 61, 72, 69, 78, 31, 70, 22, 59, 63, 36, 75, 46, 6, 54, 49, 82, 45, 55, 56, 85, 83, 21, 57, 41, 17, 67, 11, 64, 66, 77, 15, 43, 12, 28, 74, 99, 97, 44, 39, 37, 51, 88, 62, 24, 84, 16, 8, 32, 52, 13, 48, 80, 18, 91, 4, 90, 76, 10, 71, 0, 47, 30, 93, 65, 40]
  invFun := ![94, 1, 2, 3, 89, 5, 47, 14, 81, 9, 92, 61, 67, 84, 33, 65, 80, 59, 87, 18, 20, 56, 41, 0, 78, 10, 28, 30, 68, 4, 96, 39, 82, 7, 8, 11, 44, 74, 24, 73, 99, 58, 17, 66, 72, 51, 46, 95, 85, 49, 32, 75, 83, 21, 48, 52, 53, 57, 22, 42, 12, 35, 77, 43, 62, 98, 63, 60, 26, 37, 40, 93, 36, 31, 69, 45, 91, 64, 38, 13, 86, 34, 50, 55, 79, 54, 16, 19, 76, 29, 90, 88, 25, 97, 23, 6, 27, 71, 15, 70]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h3_Sp : h3 ∈ Sp := by
  refine mem_Sp 0 fun j hj ↦ ?_
  fin_cases j
  · exact absurd rfl hj
  · rw [show h3 = g 1 * (k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h3 = g 2 * (k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h3 = g 3 * (k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 1`. -/
def h4 : Perm (Fin 100) where
  toFun := ![0, 16, 2, 3, 8, 7, 6, 74, 38, 49, 91, 32, 70, 48, 5, 86, 33, 41, 93, 88, 83, 1, 56, 23, 57, 76, 50, 96, 11, 34, 46, 82, 39, 21, 29, 60, 68, 64, 47, 28, 66, 85, 77, 99, 40, 24, 27, 4, 15, 9, 12, 95, 52, 84, 22, 25, 65, 89, 80, 58, 31, 63, 59, 61, 69, 54, 67, 44, 43, 98, 26, 71, 73, 72, 14, 81, 97, 53, 78, 17, 62, 51, 35, 19, 42, 79, 13, 92, 20, 45, 94, 10, 18, 87, 90, 75, 30, 55, 37, 36]
  invFun := ![0, 21, 2, 3, 47, 14, 6, 5, 4, 49, 91, 28, 50, 86, 74, 48, 1, 79, 92, 83, 88, 33, 54, 23, 45, 55, 70, 46, 39, 34, 96, 60, 11, 16, 29, 82, 99, 98, 8, 32, 44, 17, 84, 68, 67, 89, 30, 38, 13, 9, 26, 81, 52, 77, 65, 97, 22, 24, 59, 62, 35, 63, 80, 61, 37, 56, 40, 66, 36, 64, 12, 71, 73, 72, 7, 95, 25, 42, 78, 85, 58, 75, 31, 20, 53, 41, 15, 93, 19, 57, 94, 10, 87, 18, 90, 51, 27, 76, 69, 43]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h4_Sp : h4 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h4 = g 0 * (k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h4 = g 2 * (k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h4 = g 3 * (k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 1`. -/
def h5 : Perm (Fin 100) where
  toFun := ![0, 86, 2, 3, 47, 98, 45, 42, 38, 49, 71, 50, 44, 48, 85, 21, 13, 7, 76, 25, 55, 1, 80, 90, 24, 18, 11, 30, 32, 51, 46, 35, 67, 16, 75, 31, 43, 77, 4, 12, 28, 54, 62, 36, 70, 78, 96, 8, 33, 9, 66, 34, 52, 14, 84, 87, 79, 6, 53, 65, 63, 60, 17, 82, 74, 5, 26, 40, 73, 41, 39, 10, 68, 99, 22, 29, 19, 56, 57, 37, 64, 95, 61, 92, 69, 58, 15, 97, 83, 89, 23, 91, 93, 88, 94, 81, 27, 20, 59, 72]
  invFun := ![0, 21, 2, 3, 38, 65, 57, 17, 47, 49, 71, 26, 39, 16, 53, 86, 33, 62, 25, 76, 97, 15, 74, 90, 24, 19, 66, 96, 40, 75, 27, 35, 28, 48, 51, 31, 43, 79, 8, 70, 67, 69, 7, 36, 12, 6, 30, 4, 13, 9, 11, 29, 52, 58, 41, 20, 77, 78, 85, 98, 61, 82, 42, 60, 80, 59, 50, 32, 72, 84, 44, 10, 99, 68, 64, 34, 18, 37, 45, 56, 22, 95, 63, 88, 54, 14, 1, 55, 93, 89, 23, 91, 83, 92, 94, 81, 46, 87, 5, 73]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h5_Sp : h5 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h5 = g 0 * (k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h5 = g 2 * (k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h5 = g 3 * (k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 1`. -/
def h6 : Perm (Fin 100) where
  toFun := ![0, 14, 2, 3, 8, 80, 89, 64, 38, 9, 10, 26, 40, 7, 22, 62, 85, 56, 76, 97, 55, 53, 1, 94, 75, 83, 32, 46, 66, 81, 27, 68, 11, 58, 95, 99, 82, 16, 4, 50, 44, 79, 69, 60, 12, 34, 30, 47, 42, 49, 67, 6, 91, 54, 21, 88, 86, 29, 98, 5, 72, 31, 65, 35, 13, 15, 70, 39, 61, 48, 28, 52, 43, 36, 74, 78, 92, 41, 24, 77, 59, 57, 73, 87, 84, 37, 17, 25, 20, 51, 23, 71, 18, 19, 90, 45, 96, 93, 33, 63]
  invFun := ![0, 22, 2, 3, 38, 59, 51, 13, 4, 9, 10, 32, 44, 64, 1, 65, 37, 86, 92, 93, 88, 54, 14, 90, 78, 87, 11, 30, 70, 57, 46, 61, 26, 98, 45, 63, 73, 85, 8, 67, 12, 77, 48, 72, 40, 95, 27, 47, 69, 49, 39, 89, 71, 21, 53, 20, 17, 81, 33, 80, 43, 68, 15, 99, 7, 62, 28, 50, 31, 42, 66, 91, 60, 82, 74, 24, 18, 79, 75, 41, 5, 29, 36, 25, 84, 16, 56, 83, 55, 6, 94, 52, 76, 97, 23, 34, 96, 19, 58, 35]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h6_Sp : h6 ∈ Sp := by
  refine mem_Sp 1 fun j hj ↦ ?_
  fin_cases j
  · rw [show h6 = g 0 * (k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h6 = g 2 * (k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h6 = g 3 * (k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 2`. -/
def h7 : Perm (Fin 100) where
  toFun := ![0, 1, 29, 3, 28, 89, 63, 43, 66, 71, 10, 38, 40, 15, 36, 13, 64, 82, 27, 76, 55, 98, 86, 34, 59, 87, 67, 92, 70, 23, 93, 5, 50, 33, 2, 74, 62, 37, 32, 4, 8, 51, 57, 58, 26, 85, 20, 44, 22, 52, 11, 84, 49, 45, 56, 83, 54, 17, 81, 35, 53, 78, 95, 6, 21, 48, 12, 47, 41, 69, 39, 9, 94, 90, 24, 77, 88, 99, 61, 75, 31, 7, 42, 46, 68, 60, 65, 30, 96, 80, 72, 91, 97, 25, 73, 14, 19, 18, 16, 79]
  invFun := ![0, 1, 34, 3, 39, 31, 63, 81, 40, 71, 10, 50, 66, 15, 95, 13, 98, 57, 97, 96, 46, 64, 48, 29, 74, 93, 44, 18, 4, 2, 87, 80, 38, 33, 23, 59, 14, 37, 11, 70, 12, 68, 82, 7, 47, 53, 83, 67, 65, 52, 32, 41, 49, 60, 56, 20, 54, 42, 43, 24, 85, 78, 36, 6, 16, 86, 8, 26, 84, 69, 28, 9, 90, 94, 35, 79, 19, 75, 61, 99, 89, 58, 17, 55, 51, 45, 22, 25, 76, 5, 73, 91, 27, 30, 72, 62, 88, 92, 21, 77]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h7_Sp : h7 ∈ Sp := by
  refine mem_Sp 2 fun j hj ↦ ?_
  fin_cases j
  · rw [show h7 = g 0 * (k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h7 = g 1 * (k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h7 = g 3 * (k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 2`. -/
def h8 : Perm (Fin 100) where
  toFun := ![0, 1, 75, 3, 40, 80, 53, 95, 12, 10, 9, 32, 44, 13, 43, 33, 41, 61, 25, 93, 55, 79, 72, 68, 37, 30, 4, 76, 66, 98, 92, 56, 38, 15, 22, 69, 58, 35, 50, 26, 39, 86, 78, 7, 67, 60, 83, 28, 84, 52, 11, 2, 49, 63, 31, 46, 89, 82, 81, 59, 45, 42, 36, 85, 34, 29, 70, 8, 94, 24, 47, 71, 64, 65, 74, 90, 87, 16, 17, 48, 5, 62, 57, 20, 21, 6, 77, 88, 27, 54, 51, 91, 18, 96, 99, 14, 97, 19, 73, 23]
  invFun := ![0, 1, 51, 3, 26, 80, 85, 43, 67, 10, 9, 50, 8, 13, 95, 33, 77, 78, 92, 97, 83, 84, 34, 99, 69, 18, 39, 88, 47, 65, 25, 54, 11, 15, 64, 37, 62, 24, 32, 40, 4, 16, 61, 14, 12, 60, 55, 70, 79, 52, 38, 90, 49, 6, 89, 20, 31, 82, 36, 59, 45, 17, 81, 53, 72, 73, 28, 44, 23, 35, 66, 71, 22, 98, 74, 2, 27, 86, 42, 21, 5, 58, 57, 46, 48, 63, 41, 76, 87, 56, 75, 91, 30, 19, 68, 7, 93, 96, 29, 94]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h8_Sp : h8 ∈ Sp := by
  refine mem_Sp 2 fun j hj ↦ ?_
  fin_cases j
  · rw [show h8 = g 0 * (k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h8 = g 1 * (k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h8 = g 3 * (k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k2) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 2`. -/
def h9 : Perm (Fin 100) where
  toFun := ![0, 1, 23, 3, 26, 54, 31, 84, 70, 9, 71, 38, 39, 33, 41, 13, 16, 74, 96, 27, 46, 48, 62, 90, 82, 19, 44, 25, 40, 43, 76, 45, 32, 15, 36, 57, 75, 42, 50, 47, 67, 64, 59, 51, 4, 6, 55, 12, 86, 49, 11, 29, 52, 5, 53, 20, 85, 78, 77, 37, 63, 24, 79, 89, 14, 7, 8, 28, 72, 17, 66, 91, 95, 81, 69, 34, 87, 98, 35, 22, 56, 99, 61, 83, 65, 80, 21, 30, 93, 60, 2, 10, 88, 92, 94, 68, 97, 18, 58, 73]
  invFun := ![0, 1, 90, 3, 44, 53, 45, 65, 66, 9, 91, 50, 47, 15, 64, 33, 16, 69, 97, 25, 55, 86, 79, 2, 61, 27, 4, 19, 67, 51, 87, 6, 32, 13, 75, 78, 34, 59, 11, 12, 28, 14, 37, 29, 26, 31, 20, 39, 21, 49, 38, 43, 52, 54, 5, 46, 80, 35, 98, 42, 89, 82, 22, 60, 41, 84, 70, 40, 95, 74, 8, 10, 68, 99, 17, 36, 30, 58, 57, 62, 85, 73, 24, 83, 7, 56, 48, 76, 92, 63, 23, 71, 93, 88, 94, 72, 18, 96, 77, 81]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h9_Sp : h9 ∈ Sp := by
  refine mem_Sp 2 fun j hj ↦ ?_
  fin_cases j
  · rw [show h9 = g 0 * (k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h9 = g 1 * (k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj
  · rw [show h9 = g 3 * (k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2) * (g 3)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)

/-- An element fixing the points of `Y` other than `Y 3`. -/
def h10 : Perm (Fin 100) where
  toFun := ![0, 1, 2, 19, 4, 21, 51, 98, 9, 8, 26, 32, 71, 56, 97, 88, 73, 17, 68, 90, 82, 5, 48, 60, 57, 79, 44, 6, 10, 75, 81, 15, 52, 63, 30, 59, 84, 55, 49, 70, 66, 41, 35, 86, 28, 34, 24, 47, 58, 38, 11, 95, 50, 13, 43, 74, 77, 78, 80, 83, 94, 37, 36, 14, 25, 31, 12, 39, 18, 69, 91, 40, 64, 85, 61, 89, 16, 53, 46, 72, 22, 45, 20, 42, 92, 76, 93, 3, 65, 96, 87, 67, 62, 54, 99, 27, 29, 33, 7, 23]
  invFun := ![0, 1, 2, 87, 4, 21, 27, 98, 9, 8, 28, 50, 66, 53, 63, 31, 76, 17, 68, 3, 82, 5, 80, 99, 46, 64, 10, 95, 44, 96, 34, 65, 11, 97, 45, 42, 62, 61, 49, 67, 71, 41, 83, 54, 26, 81, 78, 47, 22, 38, 52, 6, 32, 77, 93, 37, 13, 24, 48, 35, 23, 74, 92, 33, 72, 88, 40, 91, 18, 69, 39, 12, 79, 16, 55, 29, 85, 56, 57, 25, 58, 30, 20, 59, 36, 73, 43, 90, 15, 75, 19, 70, 84, 86, 60, 51, 89, 14, 7, 94]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h10_Sp : h10 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h10 = g 0 * (k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h10 = g 1 * (k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h10 = g 2 * (k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj

/-- An element fixing the points of `Y` other than `Y 3`. -/
def h11 : Perm (Fin 100) where
  toFun := ![0, 1, 2, 25, 9, 43, 75, 41, 8, 4, 40, 50, 44, 60, 56, 92, 68, 35, 16, 22, 37, 93, 99, 97, 78, 23, 39, 45, 12, 81, 51, 15, 52, 80, 89, 69, 65, 82, 49, 10, 26, 7, 42, 21, 91, 29, 24, 47, 14, 38, 32, 34, 11, 33, 86, 61, 79, 46, 87, 59, 58, 55, 36, 94, 53, 88, 70, 71, 85, 83, 67, 66, 90, 76, 20, 96, 73, 19, 57, 48, 64, 27, 74, 17, 31, 18, 54, 13, 62, 30, 63, 28, 84, 5, 72, 6, 95, 3, 98, 77]
  invFun := ![0, 1, 2, 97, 9, 93, 95, 41, 8, 4, 39, 52, 28, 87, 48, 31, 18, 83, 85, 77, 74, 43, 19, 25, 46, 3, 40, 81, 91, 45, 89, 84, 50, 53, 51, 17, 62, 20, 49, 26, 10, 7, 42, 5, 12, 27, 57, 47, 79, 38, 11, 30, 32, 64, 86, 61, 14, 78, 60, 59, 13, 55, 88, 90, 80, 36, 71, 70, 16, 35, 66, 67, 94, 76, 82, 6, 73, 99, 24, 56, 33, 29, 37, 69, 92, 68, 54, 58, 65, 34, 72, 44, 15, 21, 63, 96, 75, 23, 98, 22]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h11_Sp : h11 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h11 = g 0 * (k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2⁻¹) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h11 = g 1 * (k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h11 = g 2 * (k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj

/-- An element fixing the points of `Y` other than `Y 3`. -/
def h12 : Perm (Fin 100) where
  toFun := ![0, 1, 2, 90, 47, 86, 29, 41, 4, 9, 66, 32, 26, 14, 62, 77, 21, 42, 73, 63, 61, 54, 33, 23, 46, 31, 70, 45, 71, 34, 75, 99, 52, 65, 6, 82, 60, 17, 38, 28, 10, 98, 37, 68, 67, 95, 57, 8, 80, 49, 50, 81, 11, 48, 16, 35, 56, 24, 64, 74, 97, 83, 13, 88, 84, 22, 40, 91, 76, 59, 12, 39, 92, 93, 69, 89, 43, 79, 78, 15, 53, 96, 55, 20, 58, 5, 85, 72, 19, 30, 94, 44, 87, 18, 3, 27, 51, 36, 7, 25]
  invFun := ![0, 1, 2, 94, 8, 85, 34, 98, 47, 9, 40, 52, 70, 62, 13, 79, 54, 37, 93, 88, 83, 16, 65, 23, 57, 99, 12, 95, 39, 6, 89, 25, 11, 22, 29, 55, 97, 42, 38, 71, 66, 7, 17, 76, 91, 27, 24, 4, 53, 49, 50, 96, 32, 80, 21, 82, 56, 46, 84, 69, 36, 20, 14, 19, 58, 33, 10, 44, 43, 74, 26, 28, 87, 18, 59, 30, 68, 15, 78, 77, 48, 51, 35, 61, 64, 86, 5, 92, 63, 75, 3, 67, 72, 73, 90, 45, 81, 60, 41, 31]
  left_inv := by decide +kernel
  right_inv := by decide +kernel

set_option maxHeartbeats 2000000 in
theorem h12_Sp : h12 ∈ Sp := by
  refine mem_Sp 3 fun j hj ↦ ?_
  fin_cases j
  · rw [show h12 = g 0 * (k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2⁻¹) * (g 0)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h12 = g 1 * (k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2 * k1 * k2 * k1 * k2 * k1) * (g 1)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · rw [show h12 = g 2 * (k2 * k2 * k1 * k2 * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1 * k2⁻¹ * k1 * k2 * k1 * k2 * k1 * k2⁻¹ * k1 * k2 * k2 * k1) * (g 2)⁻¹ by decide +kernel]
    exact mem_Kp _ (by k_mem)
  · exact absurd rfl hj

theorem A_eq_h : A = h10⁻¹ * h9⁻¹ * h2⁻¹ * h10 * h11 * h1 * h2⁻¹ * h3⁻¹ := by
  decide +kernel

theorem B_eq_h : B = h2 * h3 * h1 * h11 * h10 * h6 * h11 * h1⁻¹ * h8 * h7 := by
  decide +kernel

/-- **The triple intersections generate `P`.** -/
theorem generate : (⨆ i : Fin 4, ⨅ (j : Fin 4) (_ : j ≠ i), K j) = ⊤ := by
  have hS := (show ∀ h ∈ ({h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12} :
      Set (Perm (Fin 100))), h ∈ Sp by
    simp only [Set.mem_insert_iff, Set.mem_singleton_iff]
    rintro h (rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl | rfl)
    exacts [h1_Sp, h2_Sp, h3_Sp, h4_Sp, h5_Sp, h6_Sp, h7_Sp, h8_Sp, h9_Sp, h10_Sp, h11_Sp, h12_Sp])
  have hcl : Subgroup.closure ({h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12} :
      Set (Perm (Fin 100))) ≤ Sp := (Subgroup.closure_le _).2 hS
  have hm : ∀ h ∈ ({h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11, h12} :
      Set (Perm (Fin 100))), h ∈ Subgroup.closure ({h1, h2, h3, h4, h5, h6, h7, h8, h9, h10, h11,
        h12} : Set (Perm (Fin 100))) := fun h hh ↦ Subgroup.subset_closure hh
  have hPle : P ≤ Sp := by
    refine (Subgroup.closure_le _).2 ?_
    rintro _ (rfl | rfl)
    · rw [SetLike.mem_coe, A_eq_h]
      refine hcl ?_
      simp only [mul_mem_cancel_right (hm h1 (by simp)), mul_mem_cancel_right (hm h2 (by simp)),
        mul_mem_cancel_right (hm h3 (by simp)), mul_mem_cancel_right (hm h4 (by simp)),
        mul_mem_cancel_right (hm h5 (by simp)), mul_mem_cancel_right (hm h6 (by simp)),
        mul_mem_cancel_right (hm h7 (by simp)), mul_mem_cancel_right (hm h8 (by simp)),
        mul_mem_cancel_right (hm h9 (by simp)), mul_mem_cancel_right (hm h10 (by simp)),
        mul_mem_cancel_right (hm h11 (by simp)), mul_mem_cancel_right (hm h12 (by simp)),
        mul_mem_cancel_right (inv_mem (hm h1 (by simp))), mul_mem_cancel_right (inv_mem (hm h2 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h3 (by simp))), mul_mem_cancel_right (inv_mem (hm h4 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h5 (by simp))), mul_mem_cancel_right (inv_mem (hm h6 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h7 (by simp))), mul_mem_cancel_right (inv_mem (hm h8 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h9 (by simp))), mul_mem_cancel_right (inv_mem (hm h10 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h11 (by simp))), mul_mem_cancel_right (inv_mem (hm h12 (by simp))),
        hm h1 (by simp), hm h2 (by simp), hm h3 (by simp), hm h4 (by simp), hm h5 (by simp),
        hm h6 (by simp), hm h7 (by simp), hm h8 (by simp), hm h9 (by simp), hm h10 (by simp),
        hm h11 (by simp), hm h12 (by simp), inv_mem_iff]
    · rw [SetLike.mem_coe, B_eq_h]
      refine hcl ?_
      simp only [mul_mem_cancel_right (hm h1 (by simp)), mul_mem_cancel_right (hm h2 (by simp)),
        mul_mem_cancel_right (hm h3 (by simp)), mul_mem_cancel_right (hm h4 (by simp)),
        mul_mem_cancel_right (hm h5 (by simp)), mul_mem_cancel_right (hm h6 (by simp)),
        mul_mem_cancel_right (hm h7 (by simp)), mul_mem_cancel_right (hm h8 (by simp)),
        mul_mem_cancel_right (hm h9 (by simp)), mul_mem_cancel_right (hm h10 (by simp)),
        mul_mem_cancel_right (hm h11 (by simp)), mul_mem_cancel_right (hm h12 (by simp)),
        mul_mem_cancel_right (inv_mem (hm h1 (by simp))), mul_mem_cancel_right (inv_mem (hm h2 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h3 (by simp))), mul_mem_cancel_right (inv_mem (hm h4 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h5 (by simp))), mul_mem_cancel_right (inv_mem (hm h6 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h7 (by simp))), mul_mem_cancel_right (inv_mem (hm h8 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h9 (by simp))), mul_mem_cancel_right (inv_mem (hm h10 (by simp))),
        mul_mem_cancel_right (inv_mem (hm h11 (by simp))), mul_mem_cancel_right (inv_mem (hm h12 (by simp))),
        hm h1 (by simp), hm h2 (by simp), hm h3 (by simp), hm h4 (by simp), hm h5 (by simp),
        hm h6 (by simp), hm h7 (by simp), hm h8 (by simp), hm h9 (by simp), hm h10 (by simp),
        hm h11 (by simp), hm h12 (by simp), inv_mem_iff]
  refine eq_top_iff.2 fun x _ ↦ ?_
  obtain ⟨s, hs, hsx⟩ := hPle x.2
  rwa [show s = x from Subtype.ext hsx] at hs

/-- **`HS` carries a four-subgroup family** ([AS, (6.13)]): its point stabilizers at `0, 1, 2, 3`
in the `100`-point action, each `≅ M₂₂`. -/
noncomputable def fourSubgroupData : FourSubgroupData P where
  K := K
  ne_top := K_ne_top
  noWitnessFreeQuotient := noWitnessFreeQuotient_K
  generate := generate

end CDCompact.HS100
