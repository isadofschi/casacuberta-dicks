/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Matrix.Diagonal
import Mathlib.LinearAlgebra.Dimension.Finrank
import Mathlib.LinearAlgebra.FiniteDimensional.Lemmas
import Mathlib.Tactic.LinearCombination

/-!
# The commutant of a diagonal matrix

* `Matrix.diagonalCommutant d`: the matrices supported on `{(i, j) | d i = d j}`;
  `Matrix.mem_diagonalCommutant_iff`: these are exactly the matrices commuting with `diagonal d`.
* `Matrix.finrank_diagonalCommutant`: its dimension is `∑_λ (mult λ)²`;
  `Matrix.finrank_diagonalCommutant_of_injective`: with pairwise distinct entries it is `n`.
-/

namespace Matrix

variable {n : Type*} [Fintype n] [DecidableEq n] {K : Type*} [Field K] [DecidableEq K]

/-- The matrices supported on `{(i, j) | d i = d j}`. -/
def diagonalCommutant (d : n → K) : Submodule K (Matrix n n K) where
  carrier := {M | ∀ i j, d i ≠ d j → M i j = 0}
  add_mem' ha hb i j h := by simp [ha i j h, hb i j h]
  zero_mem' i j _ := rfl
  smul_mem' c M hM i j h := by simp [hM i j h]

/-- `M` commutes with `diagonal d` iff it lies in `diagonalCommutant d`. -/
theorem mem_diagonalCommutant_iff (d : n → K) (M : Matrix n n K) :
    M ∈ diagonalCommutant d ↔ M * diagonal d = diagonal d * M := by
  change (∀ i j, d i ≠ d j → M i j = 0) ↔ _
  constructor
  · intro h
    ext i j
    rw [mul_diagonal, diagonal_mul]
    by_cases hij : d i = d j
    · rw [hij, mul_comm]
    · simp [h i j hij]
  · intro h i j hij
    have := congrFun (congrFun h i) j
    rw [mul_diagonal, diagonal_mul] at this
    have : (d j - d i) * M i j = 0 := by linear_combination this
    exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr (Ne.symm hij))

/-- `diagonalCommutant d ≃ₗ ({(i, j) | d i = d j} → K)`. -/
def diagonalCommutantEquiv (d : n → K) :
    diagonalCommutant d ≃ₗ[K] ({p : n × n // d p.1 = d p.2} → K) where
  toFun M p := M.1 p.1.1 p.1.2
  invFun f := ⟨of fun i j => if h : d i = d j then f ⟨(i, j), h⟩ else 0,
    fun i j h => by simp [h]⟩
  map_add' _ _ := rfl
  map_smul' _ _ := rfl
  left_inv M := by
    ext i j
    by_cases h : d i = d j
    · simp [h]
    · simp [h, M.2 i j h]
  right_inv f := by
    funext p
    simp [p.2]

omit [DecidableEq n] in
/-- **Dimension of the commutant of a diagonal matrix**: `∑_λ (mult λ)²`. -/
theorem finrank_diagonalCommutant (d : n → K) :
    Module.finrank K (diagonalCommutant d) =
      ∑ l ∈ Finset.univ.image d, (Finset.univ.filter fun i => d i = l).card ^ 2 := by
  classical
  rw [(diagonalCommutantEquiv d).finrank_eq, Module.finrank_fintype_fun_eq_card,
    Fintype.card_subtype]
  rw [Finset.card_eq_sum_card_fiberwise (f := fun p : n × n => d p.1)
    (t := Finset.univ.image d) (fun p _ => Finset.mem_image_of_mem d (Finset.mem_univ _))]
  refine Finset.sum_congr rfl fun l _ => ?_
  rw [sq, ← Finset.card_product]
  congr 1
  ext ⟨i, j⟩
  simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_product]
  constructor
  · rintro ⟨h, rfl⟩; exact ⟨rfl, h.symm⟩
  · rintro ⟨h1, h2⟩; exact ⟨h1.trans h2.symm, h1⟩

/-- With pairwise distinct eigenvalues the commutant consists of the diagonal matrices, of
dimension `n`. -/
theorem finrank_diagonalCommutant_of_injective (d : n → K) (hd : Function.Injective d) :
    Module.finrank K (diagonalCommutant d) = Fintype.card n := by
  classical
  rw [finrank_diagonalCommutant]
  rw [Finset.sum_image fun x _ y _ h => hd h]
  have : ∀ i : n, (Finset.univ.filter fun j => d j = d i).card = 1 := by
    intro i
    rw [Finset.card_eq_one]
    exact ⟨i, by ext j; simp [hd.eq_iff]⟩
  simp [this]

end Matrix
