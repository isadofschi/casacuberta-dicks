/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.FourInv.Refl

/-!
# The adjoint representation `GL₂(F) → GL₃(F)`

`adMat A` is the matrix of `X ↦ A X A⁻¹` on `sl₂(F)` in the basis
`E = [[0,1],[0,0]]`, `H = [[1,0],[0,-1]]`, `F = [[0,0],[1,0]]`:
`adMat A = (det A)⁻¹ • adPoly A` with `adPoly` quadratic in the entries.

* `adMat_mul`, `adMat_one`: `adMat` is multiplicative (unconditionally), so it induces
  `ad : GL₂(F) →* GL₃(F)` (`Units.map`);
* `det_adMat`: `det (adMat A) = 1` for `det A ≠ 0`;
* `adMat_gram`: `(adMat A)ᵀ J (adMat A) = J`, `J` the Gram matrix of `(X, Y) ↦ tr(XY)`;
* `eq_scalar_of_adMat_eq_one`: `adMat A = 1 ⇒ A` is scalar; `adMat_entries_of_eq_smul`:
  `adMat A = c • 1 ⇒ c = 1`;
* `adMat_slMat`: for `X = slMat c = [[c₁, c₀],[c₂, -c₁]]` with `det X ≠ 0`,
  `adMat X x = -x + (2 B(c,x)/B(c,c)) c`, `B` the trace form (the adjoint action of an
  invertible trace-zero matrix is the reflection in it).
-/

open Matrix

noncomputable section

namespace CDCompact.U3FourInv

variable {F : Type*} [Field F]

/-- `det A` times the adjoint action of `A` on `sl₂` in the basis `(E, H, F)`. -/
def adPoly (A : Matrix (Fin 2) (Fin 2) F) : Matrix (Fin 3) (Fin 3) F :=
  !![A 0 0 ^ 2, -(2 * A 0 0 * A 0 1), -(A 0 1 ^ 2);
     -(A 0 0 * A 1 0), A 0 0 * A 1 1 + A 0 1 * A 1 0, A 0 1 * A 1 1;
     -(A 1 0 ^ 2), 2 * A 1 0 * A 1 1, A 1 1 ^ 2]

theorem adPoly_mul (A B : Matrix (Fin 2) (Fin 2) F) : adPoly (A * B) = adPoly A * adPoly B := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [adPoly, Matrix.mul_apply, Fin.sum_univ_two, Fin.sum_univ_three] <;> ring

theorem adPoly_one : adPoly (1 : Matrix (Fin 2) (Fin 2) F) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [adPoly]

theorem det_adPoly (A : Matrix (Fin 2) (Fin 2) F) : (adPoly A).det = A.det ^ 3 := by
  simp [adPoly, Matrix.det_fin_three, Matrix.det_fin_two]
  ring

/-- The Gram matrix of the trace form `tr(XY)` on `sl₂` in the basis `(E, H, F)`. -/
def trJ : Matrix (Fin 3) (Fin 3) F := !![0, 0, 1; 0, 2, 0; 1, 0, 0]

theorem adPoly_gram (A : Matrix (Fin 2) (Fin 2) F) :
    (adPoly A)ᵀ * trJ * adPoly A = A.det ^ 2 • trJ := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [adPoly, trJ, Matrix.mul_apply, Fin.sum_univ_three, Matrix.det_fin_two] <;> ring

/-- The adjoint action of `A` on `sl₂` in the basis `(E, H, F)`. -/
def adMat (A : Matrix (Fin 2) (Fin 2) F) : Matrix (Fin 3) (Fin 3) F :=
  (A.det)⁻¹ • adPoly A

theorem adMat_mul (A B : Matrix (Fin 2) (Fin 2) F) : adMat (A * B) = adMat A * adMat B := by
  rw [adMat, adMat, adMat, adPoly_mul, det_mul, mul_inv, Matrix.smul_mul, Matrix.mul_smul,
    smul_smul]

theorem adMat_one : adMat (1 : Matrix (Fin 2) (Fin 2) F) = 1 := by
  rw [adMat, adPoly_one, det_one, inv_one, one_smul]

/-- `adMat` as a monoid homomorphism on `2 × 2` matrices. -/
def adHom : Matrix (Fin 2) (Fin 2) F →* Matrix (Fin 3) (Fin 3) F where
  toFun := adMat
  map_one' := adMat_one
  map_mul' := adMat_mul

/-- **The adjoint representation** `GL₂(F) →* GL₃(F)`. -/
def ad : GL (Fin 2) F →* GL (Fin 3) F := Units.map adHom

@[simp] theorem coe_ad (A : GL (Fin 2) F) : ((ad A : GL (Fin 3) F) : Matrix (Fin 3) (Fin 3) F) =
    adMat (A : Matrix (Fin 2) (Fin 2) F) := rfl

theorem det_adMat {A : Matrix (Fin 2) (Fin 2) F} (hA : A.det ≠ 0) : (adMat A).det = 1 := by
  rw [adMat, Matrix.det_smul, det_adPoly, Fintype.card_fin, inv_pow, inv_mul_cancel₀ (pow_ne_zero _ hA)]

theorem adMat_gram {A : Matrix (Fin 2) (Fin 2) F} (hA : A.det ≠ 0) :
    (adMat A)ᵀ * trJ * adMat A = trJ := by
  rw [adMat, Matrix.transpose_smul, Matrix.smul_mul, Matrix.smul_mul, Matrix.mul_smul,
    adPoly_gram, smul_smul, smul_smul]
  rw [show A.det⁻¹ * A.det⁻¹ * A.det ^ 2 = 1 by field_simp, one_smul]

/-- The kernel of `adMat` consists of scalar matrices. -/
theorem eq_scalar_of_adMat_eq_one {A : Matrix (Fin 2) (Fin 2) F} (hA : A.det ≠ 0)
    (h : adMat A = 1) : A 0 1 = 0 ∧ A 1 0 = 0 ∧ A 0 0 = A 1 1 := by
  have hP : adPoly A = A.det • 1 := by
    rw [← h, adMat, smul_smul, mul_inv_cancel₀ hA, one_smul]
  have h02 := congrFun (congrFun hP 0) 2
  have h20 := congrFun (congrFun hP 2) 0
  have h00 := congrFun (congrFun hP 0) 0
  simp [adPoly, Matrix.det_fin_two] at h02 h20 h00
  refine ⟨h02, h20, ?_⟩
  rw [h02, h20, mul_zero, sub_zero, pow_two] at h00
  have ha : A 0 0 ≠ 0 := by
    intro h0; apply hA; rw [Matrix.det_fin_two, h0, h02]; ring
  exact mul_left_cancel₀ ha h00

/-- If `adMat A` is a scalar `c`, then `c = 1`. -/
theorem eq_one_of_adMat_eq_smul {A : Matrix (Fin 2) (Fin 2) F} (hA : A.det ≠ 0) {c : F}
    (h : adMat A = c • 1) : adMat A = 1 := by
  have hP : adPoly A = (A.det * c) • 1 := by
    rw [← smul_smul, ← h, adMat, smul_smul, mul_inv_cancel₀ hA, one_smul]
  have h02 := congrFun (congrFun hP 0) 2
  have h11 := congrFun (congrFun hP 1) 1
  simp [adPoly, Matrix.det_fin_two] at h02 h11
  have hc : c = 1 := by
    rw [h02, zero_mul, sub_zero] at h11
    have ha : A 0 0 * A 1 1 ≠ 0 := by
      intro h0; apply hA; rw [Matrix.det_fin_two, h02]; simpa using h0
    exact (mul_left_cancel₀ ha (by linear_combination -h11 : A 0 0 * A 1 1 * c =
      A 0 0 * A 1 1 * 1))
  rw [h, hc, one_smul]

/-- The trace-zero matrix `c₀ E + c₁ H + c₂ F`. -/
def slMat (c : Fin 3 → F) : Matrix (Fin 2) (Fin 2) F := !![c 1, c 0; c 2, -c 1]

theorem det_slMat (c : Fin 3 → F) : (slMat c).det = -(c 1 ^ 2 + c 0 * c 2) := by
  simp [slMat, Matrix.det_fin_two]
  ring


theorem adMat_scalar {c : F} (hc : c ≠ 0) : adMat (Matrix.scalar (Fin 2) c) = 1 := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [adMat, adPoly] <;> field_simp

/-- `slMat c` as an element of `GL₂` when `c₁² + c₀c₂ ≠ 0`. -/
def slGL (c : Fin 3 → F) (hc : c 1 ^ 2 + c 0 * c 2 ≠ 0) : GL (Fin 2) F :=
  GeneralLinearGroup.mkOfDetNeZero (slMat c) (by rw [det_slMat]; exact neg_ne_zero.mpr hc)

@[simp] theorem coe_slGL (c : Fin 3 → F) (hc : c 1 ^ 2 + c 0 * c 2 ≠ 0) :
    ((slGL c hc : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) = slMat c := rfl

/-- The upper unipotent `[[1, b], [0, 1]]`. -/
def unip (b : F) : GL (Fin 2) F :=
  GeneralLinearGroup.mkOfDetNeZero !![1, b; 0, 1] (by simp [Matrix.det_fin_two])

/-- The lower unipotent `[[1, 0], [c, 1]]`. -/
def lunip (c : F) : GL (Fin 2) F :=
  GeneralLinearGroup.mkOfDetNeZero !![1, 0; c, 1] (by simp [Matrix.det_fin_two])

theorem adMat_unip (b : F) :
    adMat ((unip b : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) =
      !![1, -(2 * b), -(b ^ 2); 0, 1, b; 0, 0, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [adMat, adPoly, unip, Matrix.det_fin_two]

theorem adMat_lunip (c : F) :
    adMat ((lunip c : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) =
      !![1, 0, 0; -c, 1, 0; -(c ^ 2), 2 * c, 1] := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [adMat, adPoly, lunip, Matrix.det_fin_two]

theorem unip_add (b b' : F) : unip (b + b') = unip b * unip b' := by
  ext i j
  fin_cases i <;> fin_cases j <;> simp [unip, Matrix.mul_apply, Fin.sum_univ_two, add_comm]

end CDCompact.U3FourInv
