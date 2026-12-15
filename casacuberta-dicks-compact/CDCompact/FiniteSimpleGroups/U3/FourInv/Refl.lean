/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.ClassicalGroups.Unitary.Elements

/-!
# Unitary reflections in `SU₃`

For an anisotropic `r ∈ K³` (`herm σ r r ≠ 0`) let `t_r v = -v + (2 herm(r,v)/herm(r,r)) r`
(Axiom's convention: `herm σ x y = Σ σ(xᵢ) yᵢ`, conjugate-linear in the *first* argument). `t_r` is `+1` on `r` and `-1` on `r^⊥`, so it is unitary of determinant
`(-1)² = 1`: `t_r ∈ SUid σ 3` (`refl`). Moreover `t_r² = 1` (`refl_mul_self`),
`t_{c r} = t_r` for `c ≠ 0` (`refl_smul_left`), and `t_r, t_{r'}` commute when `r ⊥ r'`
(`refl_comm`).
-/

open Matrix CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary

noncomputable section

namespace CDCompact.U3FourInv

variable {K : Type*} [Field K] (σ : K ≃+* K) {n : ℕ}

/-- The matrix of `t_r : v ↦ -v + (2 herm(r,v)/herm(r,r)) r`. -/
def reflMat (r : Fin n → K) : Matrix (Fin n) (Fin n) K :=
  -(1 + (-(2 / herm σ r r)) • vecMulVec r (fun i => σ (r i)))

theorem reflMat_mulVec (r v : Fin n → K) :
    reflMat σ r *ᵥ v = -v + (2 / herm σ r r * herm σ r v) • r := by
  rw [reflMat, Matrix.neg_mulVec, Matrix.add_mulVec, Matrix.one_mulVec, Matrix.smul_mulVec,
    Matrix.vecMulVec_mulVec, op_smul_eq_smul, smul_smul]
  have : (fun i => σ (r i)) ⬝ᵥ v = herm σ r v := rfl
  rw [this, neg_add, ← neg_smul, neg_mul, neg_neg]

theorem reflMat_det {r : Fin 3 → K} (hr : herm σ r r ≠ 0) : (reflMat σ r).det = 1 := by
  rw [reflMat, Matrix.det_neg, ← Matrix.vecMulVec_smul, Matrix.vecMulVec_eq (Fin 1),
    Matrix.det_one_add_replicateCol_mul_replicateRow]
  have : (fun i => σ (r i)) ⬝ᵥ r = herm σ r r := rfl
  rw [smul_dotProduct, smul_eq_mul, this]
  field_simp
  simp
  ring

variable {σ}

theorem reflMat_isometry (hσ : ∀ c, σ (σ c) = c) (r : Fin n → K) (hr : herm σ r r ≠ 0)
    (x y : Fin n → K) :
    herm σ (reflMat σ r *ᵥ x) (reflMat σ r *ᵥ y) = herm σ x y := by
  rw [reflMat_mulVec, reflMat_mulVec]
  have hrr := herm_self_fixed σ hσ r
  have hxr := herm_conj σ hσ r x
  simp only [herm_add_left, herm_add_right, herm_smul_left, herm_smul_right, herm_neg_left,
    herm_neg_right, map_mul, map_div₀, hrr, map_ofNat]
  rw [hxr]
  field_simp
  ring

/-- The reflection `t_r ∈ SUid σ 3`. -/
def refl (hσ : ∀ c, σ (σ c) = c) (r : Fin 3 → K) (hr : herm σ r r ≠ 0) : SUid σ 3 :=
  mkSU σ (reflMat σ r) (reflMat_det σ hr) (reflMat_isometry hσ r hr)

variable (hσ : ∀ c, σ (σ c) = c)
include hσ

theorem refl_smul (r : Fin 3 → K) (hr : herm σ r r ≠ 0) (v : Fin 3 → K) :
    refl hσ r hr • v = -v + (2 / herm σ r r * herm σ r v) • r :=
  reflMat_mulVec σ r v

theorem refl_smul_self (r : Fin 3 → K) (hr : herm σ r r ≠ 0) : refl hσ r hr • r = r := by
  rw [refl_smul, div_mul_cancel₀ _ hr]
  module

theorem refl_smul_of_perp (r : Fin 3 → K) (hr : herm σ r r ≠ 0) {v : Fin 3 → K}
    (hv : herm σ r v = 0) : refl hσ r hr • v = -v := by
  rw [refl_smul, hv, mul_zero, zero_smul, add_zero]

theorem refl_mul_self (r : Fin 3 → K) (hr : herm σ r r ≠ 0) : refl hσ r hr * refl hσ r hr = 1 := by
  apply ext_smul
  intro v
  rw [mul_smul, refl_smul hσ r hr v, smul_add, smul_neg, smul_comm, refl_smul_self, refl_smul,
    one_smul]
  module

/-- `t_{c r} = t_r` for `c ≠ 0`. -/
theorem refl_smul_left (r : Fin 3 → K) (hr : herm σ r r ≠ 0) {c : K} (hc : c ≠ 0)
    (hcr : herm σ (c • r) (c • r) ≠ 0) : refl hσ (c • r) hcr = refl hσ r hr := by
  apply ext_smul
  intro v
  rw [refl_smul, refl_smul]
  simp only [herm_smul_left, herm_smul_right, smul_smul]
  have hσc : σ c ≠ 0 := (map_ne_zero σ).mpr hc
  congr 2
  field_simp

/-- Reflections in orthogonal vectors commute. -/
theorem refl_comm (r r' : Fin 3 → K) (hr : herm σ r r ≠ 0) (hr' : herm σ r' r' ≠ 0)
    (h : herm σ r r' = 0) : refl hσ r hr * refl hσ r' hr' = refl hσ r' hr' * refl hσ r hr := by
  have h' : herm σ r' r = 0 := herm_eq_zero_comm σ hσ h
  have key : ∀ (a b : Fin 3 → K) (ha : herm σ a a ≠ 0) (hb : herm σ b b ≠ 0),
      herm σ a b = 0 → ∀ v, refl hσ a ha • (refl hσ b hb • v) =
        v - (2 / herm σ a a * herm σ a v) • a - (2 / herm σ b b * herm σ b v) • b := by
    intro a b ha hb hab v
    rw [refl_smul hσ b hb v, smul_add, smul_neg, smul_comm (refl hσ a ha) _ b,
      refl_smul_of_perp hσ a ha hab, refl_smul]
    module
  apply ext_smul
  intro v
  rw [mul_smul, mul_smul, key r r' hr hr' h, key r' r hr' hr h']
  abel

end CDCompact.U3FourInv
