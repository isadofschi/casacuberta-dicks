/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.RingTheory.ReducedNorm.Basic
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary

/-!
# The reduced norm on `M_r(A)` versus on `A`

For a finite-dimensional central simple `K`-algebra `A` and `r ≥ 1` (Reiner, *Maximal orders*,
§33):

* `Algebra.reducedNorm_eq_one_of_isNilpotent`: unipotent elements have reduced norm `1`;
* `Matrix.reducedNorm_one_add_single`: elementary matrices `1 + c • E_{ij}` (`i ≠ j`, `c ∈ A`)
  have reduced norm `1`;
* `Matrix.reducedNorm_diagonal`: `nr(diag(a₁, …, a_r)) = ∏ nr(aᵢ)`;
* `Matrix.reducedNorm_diagonal_update_one`, `Matrix.reducedNorm_diagonal_mulSingle`:
  `nr(diag(1, …, a, …, 1)) = nr(a)`;
* `Matrix.reducedNorm_of_mem_elementarySubgroup`: `nr = 1` on TauCeti's
  `elementarySubgroup (Fin r) A ≤ GL (Fin r) A` (the form produced by
  `GLₙ = Eₙ · GL₁`, `CDCompact/Shared/RingTheory/StableRange/Matrix.lean`).

All are proved from the characterization "monic, `d`-th power = left-regular characteristic
polynomial" (`Algebra.IsReducedCharpoly`), without choosing a splitting field.

## References

* I. Reiner, *Maximal orders*, London Mathematical Society Monographs 5, Academic Press, 1975.
-/

open Polynomial

namespace Algebra

variable {K : Type*} [Field K] {A : Type*} [Ring A] [Algebra K A] [FiniteDimensional K A]

/-- A unipotent element has reduced characteristic polynomial `(X - 1) ^ d`. -/
theorem isReducedCharpoly_of_isNilpotent [Algebra.IsCentral K A] [IsSimpleRing A] {a : A}
    (ha : IsNilpotent (a - 1)) :
    IsReducedCharpoly K A a ((X - 1) ^ TauCeti.Algebra.deg K A) := by
  refine ⟨by simpa using (monic_X_sub_C (1 : K)).pow (TauCeti.Algebra.deg K A), ?_⟩
  have hn : IsNilpotent (LinearMap.mulLeft K a - 1) := by
    have := ha.map (Algebra.lmul K A)
    rwa [map_sub, map_one] at this
  rw [lmulCharpoly, LinearMap.charpoly_eq_X_sub_one_pow_of_isNilpotent hn,
    ← TauCeti.Algebra.deg_sq K A, ← pow_mul, sq]

/-- **Unipotent elements have reduced norm `1`.** -/
theorem reducedNorm_eq_one_of_isNilpotent [Algebra.IsCentral K A] [IsSimpleRing A] {a : A}
    (ha : IsNilpotent (a - 1)) : reducedNorm K A a = 1 := by
  rw [(isReducedCharpoly_of_isNilpotent ha).reducedNorm_eq, coeff_zero_eq_eval_zero, eval_pow,
    eval_sub, eval_X, eval_one, ← mul_pow]
  simp

end Algebra

namespace Matrix

open Algebra

variable {K : Type*} [Field K] {A : Type*} [Ring A] [Algebra K A] [FiniteDimensional K A]

/-- **Elementary matrices have reduced norm `1`**: `nr(1 + c • E_{ij}) = 1` for `i ≠ j`. -/
theorem reducedNorm_one_add_single [Algebra.IsCentral K A] [IsSimpleRing A] {r : ℕ} [NeZero r]
    {i j : Fin r} (hij : i ≠ j) (c : A) :
    reducedNorm K (Matrix (Fin r) (Fin r) A) (1 + Matrix.single i j c) = 1 := by
  apply reducedNorm_eq_one_of_isNilpotent
  refine ⟨2, ?_⟩
  rw [add_sub_cancel_left, sq, Matrix.single_mul_single_of_ne (h := hij.symm)]

/-- Left multiplication by `diag(a₁, …, a_r)` on `M_r(A)` acts on row `i` by `aᵢ`. -/
theorem lmulCharpoly_diagonal {r : ℕ} (d : Fin r → A) :
    lmulCharpoly K (Matrix (Fin r) (Fin r) A) (Matrix.diagonal d) =
      ∏ i, lmulCharpoly K A (d i) ^ r := by
  let e : Matrix (Fin r) (Fin r) A ≃ₗ[K] (Fin r → Fin r → A) :=
    { toFun := fun X i j => X i j
      invFun := fun Y => Matrix.of fun i j => Y i j
      map_add' := fun _ _ => rfl
      map_smul' := fun _ _ => rfl
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl }
  have h : e.conj (LinearMap.mulLeft K (Matrix.diagonal d)) =
      LinearMap.pi (fun i => (LinearMap.pi (fun j =>
        (LinearMap.mulLeft K (d i)).comp (LinearMap.proj j))).comp (LinearMap.proj i)) := by
    refine LinearMap.ext fun Y => funext fun i => funext fun j => ?_
    change (Matrix.diagonal d * Matrix.of fun i j => Y i j) i j = _
    simp [Matrix.diagonal_mul]
  rw [lmulCharpoly, ← LinearEquiv.charpoly_conj e, h, LinearMap.charpoly_pi]
  simp_rw [LinearMap.charpoly_pi, Finset.prod_const, Finset.card_univ, Fintype.card_fin]
  rfl

theorem isReducedCharpoly_diagonal [Algebra.IsCentral K A] [IsSimpleRing A] {r : ℕ}
    (d : Fin r → A) :
    IsReducedCharpoly K (Matrix (Fin r) (Fin r) A) (Matrix.diagonal d)
      (∏ i, reducedCharpoly K A (d i)) := by
  refine ⟨monic_prod_of_monic _ _ fun i _ => (isReducedCharpoly_reducedCharpoly K A (d i)).1, ?_⟩
  rw [TauCeti.Algebra.deg_matrix, lmulCharpoly_diagonal, ← Finset.prod_pow]
  refine Finset.prod_congr rfl fun i _ => ?_
  rw [mul_comm, pow_mul, (isReducedCharpoly_reducedCharpoly K A (d i)).2]

/-- **`nr(diag(a₁, …, a_r)) = ∏ nr(aᵢ)`.** -/
theorem reducedNorm_diagonal [Algebra.IsCentral K A] [IsSimpleRing A] {r : ℕ} [NeZero r]
    (d : Fin r → A) :
    reducedNorm K (Matrix (Fin r) (Fin r) A) (Matrix.diagonal d) =
      ∏ i, reducedNorm K A (d i) := by
  rw [(isReducedCharpoly_diagonal d).reducedNorm_eq, TauCeti.Algebra.deg_matrix,
    coeff_zero_prod]
  simp_rw [reducedNorm_apply]
  rw [Finset.prod_mul_distrib, Finset.prod_const, Finset.card_univ, Fintype.card_fin, ← pow_mul,
    mul_comm r]

/-- **`nr(diag(1, …, a, …, 1)) = nr(a)`.** -/
theorem reducedNorm_diagonal_update_one [Algebra.IsCentral K A] [IsSimpleRing A] {r : ℕ}
    [NeZero r] (i : Fin r) (a : A) :
    reducedNorm K (Matrix (Fin r) (Fin r) A) (Matrix.diagonal (Function.update 1 i a)) =
      reducedNorm K A a := by
  rw [reducedNorm_diagonal, Finset.prod_eq_single i]
  · simp
  · intro j _ hj
    simp [Function.update_of_ne hj]
  · simp

/-- `nr(diag(1, …, a, …, 1)) = nr(a)`, in the `Pi.mulSingle` form. -/
theorem reducedNorm_diagonal_mulSingle [Algebra.IsCentral K A] [IsSimpleRing A] {r : ℕ}
    [NeZero r] (i : Fin r) (a : A) :
    reducedNorm K (Matrix (Fin r) (Fin r) A) (Matrix.diagonal (Pi.mulSingle i a)) =
      reducedNorm K A a :=
  reducedNorm_diagonal_update_one i a

/-- **The elementary subgroup lies in `SL₁(M_r(A))`.** -/
theorem reducedNorm_of_mem_elementarySubgroup [Algebra.IsCentral K A] [IsSimpleRing A] {r : ℕ}
    [NeZero r] {g : GL (Fin r) A} (hg : g ∈ TauCeti.elementarySubgroup (Fin r) A) :
    reducedNorm K (Matrix (Fin r) (Fin r) A) (g : Matrix (Fin r) (Fin r) A) = 1 := by
  have hle : TauCeti.elementarySubgroup (Fin r) A ≤
      (Units.map (reducedNorm K (Matrix (Fin r) (Fin r) A))).ker := by
    rw [TauCeti.elementarySubgroup_le_iff]
    intro i j hij a
    rw [MonoidHom.mem_ker, Units.ext_iff, Units.coe_map, Units.val_one]
    exact reducedNorm_one_add_single hij a
  have h := hle hg
  rwa [MonoidHom.mem_ker, Units.ext_iff, Units.coe_map, Units.val_one] at h

end Matrix
