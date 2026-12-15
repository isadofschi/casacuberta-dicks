/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.ChainComplex.Kunneth.TensorHomotopy

/-!
# Künneth for `D = C ⊗ C̃[1]`: the data and the vanishing

Let `C` be augmented, exact except at index `k + 1` (`k ≥ 1`), with free homology
`M = HomC C.dG (k + 2)` there. `exists_homotopy_proj` on `C` gives `h`, `π`; from them:
* `ProjData`: the homotopy and projection families on both factors of `D`:
  * `B = C̃[1]`: `hB j = h (j + 1)`, with `πB` equal to `π` in dimension `k + 1`;
  * `A = C`, unaugmented: `hA i = h (i + 2)`, with `πA 0 = h 1 ∘ ε` (the augmentation, a rank-one
    projection) and `πA` equal to `π` in dimension `k`;
* `exists_projData`: they satisfy the hypotheses of `cycle_eq`;
* `homC_tensor_subsingleton`: `H(D)` vanishes outside total dimensions `k + 1` and `2k + 1`.
-/

open Finsupp CDCompact.Smith CDCompact.Smith.PermComplex

open CDCompact.ChainComplex

namespace CDCompact.Smith.PermComplex.Tensor

variable {G : Type} [Group G]

/-- Homotopy and projection families on both factors of `C ⊗ C̃[1]`, with the identities of
`cycle_eq` and the vanishing pattern of the projections. -/
structure ProjData (C : PermComplex.{0} G ℤ) (k : ℕ) where
  hA : ∀ i, (C.S (i + 2) →₀ ℤ) →ₗ[ℤ] (C.S (i + 3) →₀ ℤ)
  πA : ∀ i, (C.S (i + 2) →₀ ℤ) →ₗ[ℤ] (C.S (i + 2) →₀ ℤ)
  hB : ∀ j, ((shiftC C).S (j + 2) →₀ ℤ) →ₗ[ℤ] ((shiftC C).S (j + 3) →₀ ℤ)
  πB : ∀ j, ((shiftC C).S (j + 2) →₀ ℤ) →ₗ[ℤ] ((shiftC C).S (j + 2) →₀ ℤ)
  hA0 : ∀ x, C.d 2 (hA 0 x) = x - πA 0 x
  hAs : ∀ i x, C.d (i + 3) (hA (i + 1) x) + hA i (C.d (i + 2) x) = x - πA (i + 1) x
  hB0 : ∀ y, (shiftC C).d 2 (hB 0 y) = y - πB 0 y
  hBs : ∀ j y, (shiftC C).d (j + 3) (hB (j + 1) y) + hB j ((shiftC C).d (j + 2) y) = y - πB (j + 1) y
  hdπ : ∀ j y, (shiftC C).d (j + 2) (πB (j + 1) y) = 0
  hπd : ∀ j y, πB j ((shiftC C).d (j + 2) y) = 0
  πA_zero : ∀ i, i ≠ 0 → i ≠ k → πA i = 0
  πB_zero : ∀ j, j ≠ k + 1 → πB j = 0
  x₀ : C.S 2 →₀ ℤ
  πA0_eq : ∀ x, πA 0 x = linearCombination ℤ (fun _ => (1 : ℤ)) x • x₀
  πA_k : ∀ x, πA k x = πB (k + 1) x

/-- **The projection data exist.** -/
theorem exists_projData (C : PermComplex.{0} G ℤ) (hA : C.IsAug) (k : ℕ) (hk : 1 ≤ k)
    (hconc : ∀ j, j ≠ k + 1 → ExactAt (C := fun n => C.S n →₀ ℤ) C.d (fun _ => ⊤) j)
    (hfree : Module.Free ℤ (HomC C.dG (k + 2))) : Nonempty (ProjData C k) := by
  have hfr : Module.Free ℤ (Hr C.d (k + 1)) := Module.Free.of_equiv (hrEquivHomC C (k + 1)).symm
  obtain ⟨h, π, hid, hidm, hdπ, hπd⟩ := exists_homotopy_proj C.dd hA.empty0 (k + 1) hconc hfr
  have hd0 : ∀ x : C.S 1 →₀ ℤ, C.d 0 x = 0 := fun x => Finsupp.ext fun a => (hA.empty0.false a).elim
  let πB : ∀ j, (C.S (j + 1) →₀ ℤ) →ₗ[ℤ] (C.S (j + 1) →₀ ℤ) := fun j =>
    if hj : j = k + 1 then (by subst hj; exact π) else 0
  let πA : ∀ i, (C.S (i + 2) →₀ ℤ) →ₗ[ℤ] (C.S (i + 2) →₀ ℤ) := fun i => match i with
    | 0 => (h 1).comp (C.d 1)
    | i + 1 => if hi : i + 1 = k then (by subst hi; exact π) else 0
  have πB_k : πB (k + 1) = π := by simp [πB]
  have πB_ne : ∀ j, j ≠ k + 1 → πB j = 0 := fun j hj => by simp [πB, hj]
  refine ⟨⟨fun i => h (i + 2), πA, fun j => h (j + 1), πB, fun x => ?_, fun i x => ?_, fun y => ?_,
    fun j y => ?_, fun j y => ?_, fun j y => ?_, fun i h0 hk' => ?_, πB_ne, h 1 (single hA.point.choose 1),
    fun x => ?_, fun x => ?_⟩⟩
  · have := hid 1 x (by omega)
    exact eq_sub_of_add_eq this
  · by_cases hi : i + 1 = k
    · subst hi
      have := hidm x
      simp only [πA, dif_pos rfl]
      exact this
    · have := hid (i + 2) x (by omega)
      simp only [πA, dif_neg hi, LinearMap.zero_apply, sub_zero]
      exact this
  · have key0 : ∀ y' : C.S 1 →₀ ℤ, C.d 1 (h 1 y') = y' - πB 0 y' := by
      intro y'
      have := hid 0 y' (by omega)
      have h0y : C.d 0 y' = 0 := Finsupp.ext fun a => (hA.empty0.false a).elim
      rw [h0y, map_zero, add_zero] at this
      rw [πB_ne 0 (by omega), LinearMap.zero_apply, sub_zero]
      exact this
    exact key0 y
  · have key : ∀ y' : C.S (j + 2) →₀ ℤ,
        C.d (j + 2) (h (j + 2) y') + h (j + 1) (C.d (j + 1) y') = y' - πB (j + 1) y' := by
      intro y'
      by_cases hj : j = k
      · subst hj
        rw [πB_k]
        exact hidm y'
      · rw [πB_ne (j + 1) (by omega), LinearMap.zero_apply, sub_zero]
        exact hid (j + 1) y' (by omega)
    exact key y
  · show C.d (j + 1) (πB (j + 1) y) = 0
    by_cases hj : j = k
    · subst hj; rw [πB_k]; exact hdπ y
    · rw [show πB (j + 1) y = 0 by rw [πB_ne (j + 1) (by omega)]; rfl, map_zero]
  · show πB j (C.d (j + 1) y) = 0
    by_cases hj : j = k + 1
    · subst hj; rw [πB_k]; exact hπd y
    · simp [πB_ne j hj]
  · obtain ⟨i', rfl⟩ : ∃ i', i = i' + 1 := ⟨i - 1, by omega⟩
    simp only [πA, dif_neg hk']
  · -- `πA 0 = h 1 ∘ ε`
    show h 1 (C.d 1 x) = _
    have hd1 : ∀ x : C.S 2 →₀ ℤ, C.d 1 x = linearCombination ℤ (fun _ => (1 : ℤ)) x • single hA.point.choose 1 := by
      intro x
      induction x using Finsupp.induction_linear with
      | zero => simp
      | add x y hx hy => rw [map_add, hx, hy, map_add, add_smul]
      | single v c =>
        rw [show single v c = c • single v (1 : ℤ) by rw [smul_single_one], map_smul,
          hA.aug v hA.point.choose, map_smul, linearCombination_single, one_smul, smul_eq_mul, mul_one]
    rw [hd1, map_smul]
  · -- both projections are `π` in the middle degree
    obtain ⟨i, rfl⟩ : ∃ i, k = i + 1 := ⟨k - 1, by omega⟩
    show πA (i + 1) x = πB (i + 1 + 1) x
    simp only [πA, πB, dif_pos rfl]

/-- **`H(C ⊗ C̃[1])` vanishes outside total dimensions `k + 1` and `2k + 1`.** -/
theorem tensor_exactAt (C : PermComplex.{0} G ℤ) {k : ℕ} (P : ProjData C k) (n : ℕ)
    (hn1 : n ≠ k + 1) (hn2 : n ≠ 2 * k + 1) :
    ExactAt (C := fun m => (tensorC C (shiftC C)).S m →₀ ℤ) (tensorC C (shiftC C)).d
      (fun _ => ⊤) (n + 1) :=
  tensorC_exactAt_of_proj (A := C) (B := shiftC C) P.hA0 P.hAs P.hB0 P.hBs P.hdπ P.hπd n
    (fun i j hij => by
      by_cases hj : j = k + 1
      · left
        exact P.πA_zero i (by omega) (by omega)
      · right; exact P.πB_zero j hj)

/-- **`kunnethPerm`, vanishing part**: `HomC D i = 0` for `i ∉ {k + 3, 2k + 3}`. -/
theorem homC_tensor_subsingleton [Finite G] (C : PermComplex.{0} G ℤ) {k : ℕ} (P : ProjData C k)
    (i : ℕ) (hi1 : i ≠ k + 3) (hi2 : i ≠ 2 * k + 3) :
    Subsingleton (HomC (tensorC C (shiftC C)).dG i) := by
  rcases i with _ | m
  · exact subsingleton_homC_of_isEmpty _ ⟨fun s => s.2⟩
  · refine (tensorC C (shiftC C)).subsingleton_homC_of_exactAt ?_
    rcases m with _ | n
    · intro z _ _
      have hz : z = 0 := Finsupp.ext fun s => (s.2 : s.1 ∈ (∅ : Set (TT C (shiftC C)))).elim
      exact ⟨0, zero_mem _, by rw [map_zero, hz]⟩
    · exact tensor_exactAt C P n (by omega) (by omega)

end CDCompact.Smith.PermComplex.Tensor
