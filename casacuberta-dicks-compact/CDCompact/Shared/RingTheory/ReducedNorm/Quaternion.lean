/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.RingTheory.ReducedNorm.Basic
import TauCeti.Algebra.CentralSimple.Quaternion

/-!
# Prototype: the reduced norm of the real quaternions

`nr_{ℍ/ℝ} = normSq` (`Quaternion.reducedNorm_eq_normSq`), computed from the characterization of
the reduced characteristic polynomial: the left-regular characteristic polynomial of `x` is
`(X ^ 2 - 2 re(x) X + |x|²) ^ 2`. Together with `Algebra.algebraMap_reducedNorm` this also gives
`det (e (1 ⊗ x)) = |x|²` for TauCeti's (non-explicit) splitting
`e : ℂ ⊗[ℝ] ℍ[ℝ] ≃ₐ[ℂ] M₂(ℂ)`, with no knowledge of `e`.
-/

open Polynomial TensorProduct
open scoped Quaternion

namespace Quaternion

theorem deg_real : TauCeti.Algebra.deg ℝ ℍ[ℝ] = 2 :=
  TauCeti.Algebra.deg_eq_of_finrank_eq_sq (by rw [Quaternion.finrank_eq_four]; norm_num)

/-- The reduced characteristic polynomial of a real quaternion. -/
noncomputable def redCharpoly (x : ℍ[ℝ]) : ℝ[X] := X ^ 2 - C (2 * x.re) * X + C (normSq x)

theorem toMatrix_mulLeft (x : ℍ[ℝ]) :
    LinearMap.toMatrix (QuaternionAlgebra.basisOneIJK _ _ _)
        (QuaternionAlgebra.basisOneIJK _ _ _) (LinearMap.mulLeft ℝ x) =
      !![x.re, -x.imI, -x.imJ, -x.imK;
        x.imI, x.re, -x.imK, x.imJ;
        x.imJ, x.imK, x.re, -x.imI;
        x.imK, -x.imJ, x.imI, x.re] := by
  have hb : ⇑(QuaternionAlgebra.basisOneIJK (-1 : ℝ) 0 (-1)) =
      fun i => (QuaternionAlgebra.equivTuple (-1 : ℝ) 0 (-1)).symm (Pi.single i 1) := by
    funext i
    rw [QuaternionAlgebra.basisOneIJK, Module.Basis.coe_ofEquivFun]
    rfl
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [LinearMap.toMatrix_apply, hb]

theorem isReducedCharpoly (x : ℍ[ℝ]) :
    Algebra.IsReducedCharpoly ℝ ℍ[ℝ] x (redCharpoly x) := by
  refine ⟨?_, ?_⟩
  · unfold redCharpoly
    monicity!
  · rw [deg_real, Algebra.lmulCharpoly,
      ← LinearMap.charpoly_toMatrix _ (QuaternionAlgebra.basisOneIJK _ _ _), toMatrix_mulLeft,
      Matrix.charpoly, Matrix.det_succ_row_zero, Fin.sum_univ_four]
    simp only [Matrix.det_fin_three]
    simp [Matrix.submatrix_apply, redCharpoly, normSq_def', Fin.succAbove, Fin.lt_def]
    rw [show (C (2 : ℝ)) = 2 from map_ofNat C 2]
    ring

/-- **`nr = normSq` on the real quaternions.** -/
theorem reducedNorm_eq_normSq (x : ℍ[ℝ]) : Algebra.reducedNorm ℝ ℍ[ℝ] x = normSq x := by
  rw [(isReducedCharpoly x).reducedNorm_eq, deg_real, redCharpoly]
  simp

/-- Through TauCeti's splitting `ℂ ⊗[ℝ] ℍ[ℝ] ≃ₐ[ℂ] M₂(ℂ)`: `det (e (1 ⊗ x)) = |x|²`. -/
example (x : ℍ[ℝ]) :
    (TauCeti.Quaternion.complexTensorAlgEquivMatrix (1 ⊗ₜ x)).det = ((normSq x : ℝ) : ℂ) := by
  rw [← Algebra.algebraMap_reducedNorm, reducedNorm_eq_normSq]
  rfl

end Quaternion
