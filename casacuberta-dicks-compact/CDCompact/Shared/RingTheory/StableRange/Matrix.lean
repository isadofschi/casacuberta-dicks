/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Stability
import CDCompact.Shared.RingTheory.StableRange.Semisimple

/-!
# `GLₙ(R) = Eₙ(R) · GL₁(R)` for rings of stable range one

Over a ring `R` with `HasStableRangeLE R 1` (e.g. a semisimple ring, an Artinian ring, a
module-finite algebra over a commutative local ring such as `ℤ_[p][G]`), every invertible matrix
is a product of elementary transvections and one diagonal matrix `diag(1, …, u, …, 1)`.
This is Bass's surjective stability (`TauCeti.surjective_stability`) at `s = 1`, reindexed from
`Unit ⊕ {j // j ≠ i₀}` to `ι`.

## Main results

* `TauCeti.exists_eq_diagonal_mulSingle_mul`: `g = diag(u at i₀) * e`, `e ∈ Eₙ(R)`.
* `TauCeti.exists_eq_mul_diagonal_mulSingle`: `g = e * diag(u at i₀)`, `e ∈ Eₙ(R)`.
* `TauCeti.exists_eq_mul_diagonal_mulSingle_fin`: the `Fin (n + 1)`, `i₀ = 0` form
  `g = e * diag(u, 1, …, 1)`.
-/

namespace TauCeti

open Matrix

variable {R : Type*} [Ring R] {ι : Type*} [Fintype ι] [DecidableEq ι]

/-- Over a ring of stable range one, every `g ∈ GL ι R` is `diag(1, …, u, …, 1) * e` with `u` in
position `i₀` and `e` in the elementary subgroup. -/
theorem exists_eq_diagonal_mulSingle_mul (hR : HasStableRangeLE R 1) (i₀ : ι) (g : GL ι R) :
    ∃ u : Rˣ, ∃ e ∈ elementarySubgroup ι R,
      (g : Matrix ι ι R) = diagonal (Pi.mulSingle i₀ (u : R)) * (e : Matrix ι ι R) := by
  let φ : Unit ⊕ {j // j ≠ i₀} ≃ ι :=
    (Equiv.sumComm Unit {j // j ≠ i₀}).trans (Equiv.subtypeNeSumPUnit.{0} i₀)
  obtain ⟨h, e, he, hg⟩ :=
    surjective_stability 1 hR Unit {j // j ≠ i₀} (by simp) (φ.symm.reindexGL R g)
  have hh : (h : Matrix Unit Unit R) () () * (↑h⁻¹ : Matrix Unit Unit R) () () = 1 := by
    simpa [Matrix.mul_apply] using congrFun (congrFun h.mul_inv ()) ()
  have hh' : (↑h⁻¹ : Matrix Unit Unit R) () () * (h : Matrix Unit Unit R) () () = 1 := by
    simpa [Matrix.mul_apply] using congrFun (congrFun h.inv_mul ()) ()
  let u : Rˣ := ⟨(h : Matrix Unit Unit R) () (), (↑h⁻¹ : Matrix Unit Unit R) () (), hh, hh'⟩
  refine ⟨u, φ.reindexGL R e, (φ.reindexGL_mem_elementarySubgroup_iff).mpr he, ?_⟩
  have hgφ : (g : Matrix ι ι R) =
      ((φ.symm.reindexGL R g : GL _ R) : Matrix _ _ R).submatrix φ.symm φ.symm := by
    simp [Equiv.coe_reindexGL, Matrix.submatrix_submatrix]
  have hd : fromBlocks (h : Matrix Unit Unit R) 0 0 (1 : Matrix {j // j ≠ i₀} {j // j ≠ i₀} R) =
      diagonal (Sum.elim (fun _ : Unit ↦ (u : R)) 1) := by
    rw [← Matrix.fromBlocks_diagonal, Pi.one_def, Matrix.diagonal_one]
    congr 1
  rw [hgφ, hg, Equiv.coe_reindexGL, ← Matrix.submatrix_mul_equiv _ _ _ φ.symm _, hd,
    Matrix.submatrix_diagonal_equiv]
  congr 2
  funext j
  by_cases hj : j = i₀
  · subst hj
    simp [φ]
  · have : φ.symm j = Sum.inr ⟨j, hj⟩ := by
      simp [φ, Equiv.subtypeNeSumPUnit, hj]
    simp [Function.comp_apply, this, hj]

/-- Over a ring of stable range one, every `g ∈ GL ι R` is `e * diag(1, …, u, …, 1)` with `u` in
position `i₀` and `e` in the elementary subgroup: `GLₙ(R) = Eₙ(R) · GL₁(R)`. -/
theorem exists_eq_mul_diagonal_mulSingle (hR : HasStableRangeLE R 1) (i₀ : ι) (g : GL ι R) :
    ∃ e ∈ elementarySubgroup ι R, ∃ u : Rˣ,
      (g : Matrix ι ι R) = (e : Matrix ι ι R) * diagonal (Pi.mulSingle i₀ (u : R)) := by
  obtain ⟨u, e, he, hg⟩ := exists_eq_diagonal_mulSingle_mul hR i₀ g⁻¹
  refine ⟨e⁻¹, inv_mem he, u⁻¹, ?_⟩
  have hD : diagonal (Pi.mulSingle i₀ (u : R)) * diagonal (Pi.mulSingle i₀ (↑u⁻¹ : R)) = 1 := by
    rw [diagonal_mul_diagonal, ← Matrix.diagonal_one]
    congr 1
    funext j
    by_cases hj : j = i₀
    · subst hj; simp
    · simp [hj]
  have hinv : (↑g⁻¹ : Matrix ι ι R) * ((↑e⁻¹ : Matrix ι ι R) *
      diagonal (Pi.mulSingle i₀ (↑u⁻¹ : R))) = 1 := by
    rw [hg, Matrix.mul_assoc, ← Matrix.mul_assoc (e : Matrix ι ι R), ← Units.val_mul,
      mul_inv_cancel, Units.val_one, Matrix.one_mul, hD]
  calc (g : Matrix ι ι R) = (g : Matrix ι ι R) * ((↑g⁻¹ : Matrix ι ι R) *
        ((↑e⁻¹ : Matrix ι ι R) * diagonal (Pi.mulSingle i₀ (↑u⁻¹ : R)))) := by
          rw [hinv, Matrix.mul_one]
    _ = _ := by
      rw [← Matrix.mul_assoc, ← Units.val_mul, mul_inv_cancel, Units.val_one, Matrix.one_mul]

/-- `GLₙ(R) = Eₙ(R) · diag(GL₁(R), 1, …, 1)` over a ring of stable range one, in `Fin (n + 1)`
form with the unit in the first diagonal entry. -/
theorem exists_eq_mul_diagonal_mulSingle_fin (hR : HasStableRangeLE R 1) {n : ℕ}
    (g : GL (Fin (n + 1)) R) :
    ∃ e ∈ elementarySubgroup (Fin (n + 1)) R, ∃ u : Rˣ,
      (g : Matrix (Fin (n + 1)) (Fin (n + 1)) R) =
        (e : Matrix _ _ R) * diagonal (Pi.mulSingle 0 (u : R)) :=
  exists_eq_mul_diagonal_mulSingle hR 0 g

end TauCeti
