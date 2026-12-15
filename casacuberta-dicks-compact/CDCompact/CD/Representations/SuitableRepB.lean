/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Representations.SuitableRepA
import CDCompact.CD.Representations.SuitableRepMatrices
import CDCompact.Shared.LinearAlgebra.Matrix.Diagonal
import Mathlib.RingTheory.RootsOfUnity.PrimitiveRoots
import Mathlib.Analysis.Complex.Basic
import Mathlib.Algebra.Ring.GeomSum

/-!
# [SC25, Prop. 7.10]: the dihedral model

For `n = 2k+1` and `s ≥ 1` the model of the dihedral group `⟨x, y⟩` on
`ℂ^{(κ ⊕ κ) ⊕ s}`, `κ = Fin k × Fin s` (total dimension `n s`):

* `x ↦ aM = diag(ξ^{i+1} I_s)_{i<k} ⊕ diag(ξ^{2k-i} I_s)_{i<k} ⊕ I_s` (`ξ` a primitive `n`-th
  root of unity), so every power `ξ^j` occurs with multiplicity `s`, and the second half of the
  eigenvalues are the inverses of the first half, block by block;
* `y ↦ bM = [[0, I], [I, 0]] ⊕ δ I_s`.

This is the model of the paper (for `s = 1`, `δ = -1`: `PSL₂(2ⁿ)`; `δ = 1`: `q ≡ 3 mod 8`;
general `s`, `δ = -1`: Suzuki) up to a permutation of the basis, chosen so that the paired
eigenvalues sit in the same position of the two halves. With this ordering the involution `J`
of the paper becomes the identity, `A = c [[I, I], [I, -I]] ⊕ I_s` (`c = √2/2`), and `C = 1`
(the paper's `C = A⁻¹ (I ⊕ J ⊕ I) A` with `J = I`).

Main result: `model_suitable`, conditions (ii)–(v) for the model with `A = AM`, `C = 1`.
Also the relations and the character of the model (`aM_pow_n`, `bM_mul_bM`, `bM_aM_bM_aM`,
`trace_aM_pow`, `trace_bM_mul_aM_pow`).

## Source

[SC25, Prop. 7.10]: the dihedral model, up to a permutation of the basis.
-/

open Matrix

set_option linter.unusedSimpArgs false
set_option linter.unusedSectionVars false

namespace CDCompact

namespace DihModel

variable (k s : ℕ) (ξ δ c : ℂ)

/-- The index type `(κ ⊕ κ) ⊕ Fin s`, `κ = Fin k × Fin s`. -/
abbrev Idx := ((Fin k × Fin s) ⊕ (Fin k × Fin s)) ⊕ Fin s

/-- Eigenvalues on the first half. -/
def d1 : Fin k × Fin s → ℂ := fun p => ξ ^ ((p.1 : ℕ) + 1)
/-- Eigenvalues on the second half (`ξ^{2k-i} = ξ^{-(i+1)}`). -/
def d2 : Fin k × Fin s → ℂ := fun p => ξ ^ (2 * k - (p.1 : ℕ))

/-- All eigenvalues of `aM`. -/
def w : Idx k s → ℂ := Sum.elim (Sum.elim (d1 k s ξ) (d2 k s ξ)) 1

/-- The model of `x`. -/
def aM : Matrix (Idx k s) (Idx k s) ℂ := diagonal (w k s ξ)

/-- The model of `y`. -/
def bM : Matrix (Idx k s) (Idx k s) ℂ := fromBlocks (fromBlocks 0 1 1 0) 0 0 (δ • 1)

/-- `A = c [[I, I], [I, -I]] ⊕ I`. -/
def AM : Matrix (Idx k s) (Idx k s) ℂ := fromBlocks (c • fromBlocks 1 1 1 (-1)) 0 0 1

/-- `E = (I ⊕ -I) ⊕ δ I`, with `A bM = E A`. -/
def EM : Matrix (Idx k s) (Idx k s) ℂ := fromBlocks (fromBlocks 1 0 0 (-1)) 0 0 (δ • 1)

lemma aM_blocks : aM k s ξ =
    fromBlocks (fromBlocks (diagonal (d1 k s ξ)) 0 0 (diagonal (d2 k s ξ))) 0 0 1 := by
  rw [fromBlocks_diagonal, ← diagonal_one, fromBlocks_diagonal]
  rfl

variable {k s ξ δ c}

section Roots

variable (hξ : IsPrimitiveRoot ξ (2 * k + 1))
include hξ

lemma d1_ne_d2 (p q : Fin k × Fin s) : d1 k s ξ p ≠ d2 k s ξ q := by
  intro h
  have := hξ.pow_inj (by omega) (by omega) h
  omega

lemma d1_ne_one (p : Fin k × Fin s) : d1 k s ξ p ≠ 1 := by
  intro h
  rw [d1, ← pow_zero ξ] at h
  have := hξ.pow_inj (by omega) (by omega) h
  omega

lemma d2_ne_one (p : Fin k × Fin s) : d2 k s ξ p ≠ 1 := by
  intro h
  rw [d2, ← pow_zero ξ] at h
  have := hξ.pow_inj (by omega) (by omega) h
  omega

lemma d1_mul_d2 (p : Fin k × Fin s) : d1 k s ξ p * d2 k s ξ p = 1 := by
  rw [d1, d2, ← pow_add, show (p.1 : ℕ) + 1 + (2 * k - p.1) = 2 * k + 1 by omega]
  exact hξ.pow_eq_one

lemma w_pow_n (i : Idx k s) : w k s ξ i ^ (2 * k + 1) = 1 := by
  rcases i with (p | p) | p
  · simp only [w, Sum.elim_inl, d1]
    rw [← pow_mul, mul_comm, pow_mul, hξ.pow_eq_one, one_pow]
  · simp only [w, Sum.elim_inl, Sum.elim_inr, d2]
    rw [← pow_mul, mul_comm, pow_mul, hξ.pow_eq_one, one_pow]
  · simp [w]

lemma aM_pow_n : aM k s ξ ^ (2 * k + 1) = 1 := by
  rw [aM, diagonal_pow, ← diagonal_one]
  congr 1
  funext i
  exact w_pow_n hξ i

lemma star_w_mul_w (i : Idx k s) : star (w k s ξ i) * w k s ξ i = 1 := by
  have hn : ‖w k s ξ i‖ = 1 := Complex.norm_eq_one_of_pow_eq_one (w_pow_n hξ i) (by omega)
  have h0 : w k s ξ i ≠ 0 := by
    intro h; rw [h, norm_zero] at hn; exact zero_ne_one hn
  change (starRingEnd ℂ) (w k s ξ i) * w k s ξ i = 1
  rw [← Complex.inv_eq_conj hn, inv_mul_cancel₀ h0]

lemma aM_mem_unitary : aM k s ξ ∈ unitaryGroup (Idx k s) ℂ := by
  rw [mem_unitaryGroup_iff', aM, star_eq_conjTranspose, diagonal_conjTranspose,
    diagonal_mul_diagonal, ← diagonal_one]
  congr 1
  funext i
  exact star_w_mul_w hξ i

/-- `w` takes different values on different summands. -/
lemma w_eq_imp (i j : Idx k s) (h : w k s ξ i = w k s ξ j) :
    (∃ p q, i = Sum.inl (Sum.inl p) ∧ j = Sum.inl (Sum.inl q)) ∨
    (∃ p q, i = Sum.inl (Sum.inr p) ∧ j = Sum.inl (Sum.inr q)) ∨
    (∃ p q, i = Sum.inr p ∧ j = Sum.inr q) := by
  rcases i with (p | p) | p <;> rcases j with (q | q) | q <;>
    simp only [w, Sum.elim_inl, Sum.elim_inr, Pi.one_apply] at h
  · exact Or.inl ⟨p, q, rfl, rfl⟩
  · exact absurd h (d1_ne_d2 hξ p q)
  · exact absurd h (d1_ne_one hξ p)
  · exact absurd h.symm (d1_ne_d2 hξ q p)
  · exact Or.inr (Or.inl ⟨p, q, rfl, rfl⟩)
  · exact absurd h (d2_ne_one hξ p)
  · exact absurd h.symm (d1_ne_one hξ q)
  · exact absurd h.symm (d2_ne_one hξ q)
  · exact Or.inr (Or.inr ⟨p, q, rfl, rfl⟩)

/-- Everything commuting with `aM` is block diagonal for `(κ ⊕ κ) ⊕ Fin s`. -/
lemma blocks_of_comm (X : Matrix (Idx k s) (Idx k s) ℂ) (hX : X * aM k s ξ = aM k s ξ * X) :
    X = fromBlocks (fromBlocks X.toBlocks₁₁.toBlocks₁₁ 0 0 X.toBlocks₁₁.toBlocks₂₂) 0 0
      X.toBlocks₂₂ := by
  have h0 := (Matrix.mem_diagonalCommutant_iff (w k s ξ) X).2 hX
  have hz : ∀ i j, w k s ξ i ≠ w k s ξ j → X i j = 0 := h0
  ext ((i | i) | i) ((j | j) | j) <;>
    simp only [fromBlocks_apply₁₁, fromBlocks_apply₁₂, fromBlocks_apply₂₁, fromBlocks_apply₂₂,
      toBlocks₁₁, toBlocks₂₂, of_apply, zero_apply] <;>
    first
    | rfl
    | (apply hz; intro h; rcases w_eq_imp hξ _ _ h with ⟨_, _, h1, h2⟩ | ⟨_, _, h1, h2⟩ |
        ⟨_, _, h1, h2⟩ <;> simp_all)

end Roots

/-- `X` commuting with a block diagonal `P ⊕ Q ⊕ R` and with `bM` forces `P = Q`. -/
lemma blocks_eq_of_comm_bM (P Q : Matrix (Fin k × Fin s) (Fin k × Fin s) ℂ)
    (R : Matrix (Fin s) (Fin s) ℂ)
    (h : fromBlocks (fromBlocks P 0 0 Q) 0 0 R * bM k s δ =
      bM k s δ * fromBlocks (fromBlocks P 0 0 Q) 0 0 R) : P = Q := by
  simp only [bM, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add,
    Matrix.mul_one, Matrix.one_mul, fromBlocks_inj] at h
  exact h.1.2.1

variable (c) in
lemma AM_comm_blocks (P : Matrix (Fin k × Fin s) (Fin k × Fin s) ℂ) (R : Matrix (Fin s) (Fin s) ℂ) :
    AM k s c * fromBlocks (fromBlocks P 0 0 P) 0 0 R =
      fromBlocks (fromBlocks P 0 0 P) 0 0 R * AM k s c := by
  simp [AM, fromBlocks_multiply, Matrix.smul_mul, Matrix.mul_smul]

lemma star_AM (hc : star c = c) : star (AM k s c) = AM k s c := by
  simp [AM, star_eq_conjTranspose, fromBlocks_conjTranspose, conjTranspose_smul, hc]

lemma AM_mul_AM (hc : c * c * 2 = 1) : AM k s c * AM k s c = 1 := by
  have hF : fromBlocks (1 : Matrix (Fin k × Fin s) (Fin k × Fin s) ℂ) 1 1 (-1) *
      fromBlocks 1 1 1 (-1) = (2 : ℂ) • (1 : Matrix (Fin k × Fin s ⊕ Fin k × Fin s) (Fin k × Fin s ⊕ Fin k × Fin s) ℂ) := by
    rw [fromBlocks_multiply, ← fromBlocks_one, fromBlocks_smul]
    simp only [Matrix.one_mul, Matrix.mul_one, Matrix.mul_neg, neg_neg, add_neg_cancel,
      smul_zero, two_smul]
  rw [AM, fromBlocks_multiply]
  simp only [Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add, Matrix.mul_one,
    Matrix.smul_mul, Matrix.mul_smul, hF, smul_smul, smul_zero]
  rw [← mul_assoc, hc, one_smul, fromBlocks_one]

lemma AM_mem_unitary (hc' : star c = c) (hc : c * c * 2 = 1) :
    AM k s c ∈ unitaryGroup (Idx k s) ℂ := by
  rw [mem_unitaryGroup_iff', star_AM hc', AM_mul_AM hc]

lemma AM_mul_bM : AM k s c * bM k s δ = EM k s δ * AM k s c := by
  simp [AM, bM, EM, fromBlocks_multiply, Matrix.smul_mul, Matrix.mul_smul]

lemma bM_eq (hc : c * c * 2 = 1) : bM k s δ = AM k s c * EM k s δ * AM k s c := by
  rw [Matrix.mul_assoc, ← AM_mul_bM, ← Matrix.mul_assoc, AM_mul_AM hc, Matrix.one_mul]

lemma blocks_comm_EM (P Q : Matrix (Fin k × Fin s) (Fin k × Fin s) ℂ)
    (R : Matrix (Fin s) (Fin s) ℂ) :
    fromBlocks (fromBlocks P 0 0 Q) 0 0 R * EM k s δ =
      EM k s δ * fromBlocks (fromBlocks P 0 0 Q) 0 0 R := by
  simp [EM, fromBlocks_multiply, Matrix.smul_mul, Matrix.mul_smul]

lemma conj_comm_aux {M : Type*} [Monoid M] (A X E : M) (hA : A * A = 1) (hX : X * E = E * X) :
    A * X * A * (A * E * A) = A * E * A * (A * X * A) := by
  calc A * X * A * (A * E * A) = A * X * (A * A) * E * A := by simp only [mul_assoc]
    _ = A * (X * E) * A := by rw [hA, mul_one]; simp only [mul_assoc]
    _ = A * (E * X) * A := by rw [hX]
    _ = A * E * (A * A) * X * A := by rw [hA, mul_one]; simp only [mul_assoc]
    _ = A * E * A * (A * X * A) := by simp only [mul_assoc]

lemma bM_mul_bM (hδ : δ * δ = 1) : bM k s δ * bM k s δ = 1 := by
  rw [bM, fromBlocks_multiply, ← fromBlocks_one, ← fromBlocks_one]
  simp [fromBlocks_multiply, smul_smul, hδ]

lemma star_bM (hδ : star δ = δ) : star (bM k s δ) = bM k s δ := by
  simp [bM, star_eq_conjTranspose, fromBlocks_conjTranspose, conjTranspose_smul, hδ]

lemma bM_mem_unitary (hδ' : star δ = δ) (hδ : δ * δ = 1) :
    bM k s δ ∈ unitaryGroup (Idx k s) ℂ := by
  rw [mem_unitaryGroup_iff', star_bM hδ', bM_mul_bM hδ]

lemma bM_aM_bM_aM (hξ : IsPrimitiveRoot ξ (2 * k + 1)) (hδ : δ * δ = 1) :
    bM k s δ * aM k s ξ * bM k s δ * aM k s ξ = 1 := by
  have h12 : diagonal (d1 k s ξ) * diagonal (d2 k s ξ) = 1 := by
    rw [diagonal_mul_diagonal, ← diagonal_one]; congr 1; funext p; exact d1_mul_d2 hξ p
  have h21 : diagonal (d2 k s ξ) * diagonal (d1 k s ξ) = 1 := by
    rw [diagonal_mul_diagonal, ← diagonal_one]; congr 1; funext p
    rw [mul_comm]; exact d1_mul_d2 hξ p
  rw [aM_blocks, bM, ← fromBlocks_one, ← fromBlocks_one]
  simp [fromBlocks_multiply, smul_smul, hδ, h12, h21, -fromBlocks_diagonal]

/-- **The model satisfies (ii)–(v)** with `A = AM`, `C = 1`. -/
theorem model_suitable (hk : 1 ≤ k) (hs : 1 ≤ s) (hξ : IsPrimitiveRoot ξ (2 * k + 1))
    (hc' : star c = c) (hc : c * c * 2 = 1) :
    SuitableSets {aM k s ξ, bM k s δ} {aM k s ξ} {bM k s δ} (AM k s c) 1 where
  dim_lt := by
    apply Submodule.finrank_lt_finrank_of_lt
    refine lt_of_le_of_ne (fun X hX g hg => hX g (Or.inl hg)) fun heq => ?_
    let Z : Matrix (Idx k s) (Idx k s) ℂ := fromBlocks (fromBlocks 1 0 0 0) 0 0 0
    have hZ : Z ∈ matComm {aM k s ξ} := by
      rintro g rfl
      change Z * aM k s ξ = aM k s ξ * Z
      rw [aM_blocks]
      simp [Z, fromBlocks_multiply, -fromBlocks_diagonal]
    rw [← heq] at hZ
    have h := hZ (bM k s δ) (Or.inr rfl)
    change Z * bM k s δ = bM k s δ * Z at h
    have := congrFun (congrFun h (Sum.inl (Sum.inl (⟨0, by omega⟩, ⟨0, by omega⟩))))
      (Sum.inl (Sum.inr (⟨0, by omega⟩, ⟨0, by omega⟩)))
    simp [Z, bM, fromBlocks_multiply] at this
  conj_mem X _ hX := by
    rintro g rfl
    have hXa : X * aM k s ξ = aM k s ξ * X := hX _ rfl
    have hB := blocks_of_comm hξ X hXa
    have hXE : X * EM k s δ = EM k s δ * X := by rw [hB]; exact blocks_comm_EM _ _ _
    change _ * bM k s δ = bM k s δ * _
    rw [star_AM hc', bM_eq hc]
    exact conj_comm_aux _ _ _ (AM_mul_AM hc) hXE
  C_comm := fun g _ => Commute.one_left g
  AC_comm X _ hX := by
    have hXa : X * aM k s ξ = aM k s ξ * X := hX _ (Or.inl rfl)
    have hXb : X * bM k s δ = bM k s δ * X := hX _ (Or.inr rfl)
    have hB := blocks_of_comm hξ X hXa
    rw [hB] at hXb
    have hPQ := blocks_eq_of_comm_bM _ _ _ hXb
    rw [Matrix.mul_one]
    change AM k s c * X = X * AM k s c
    rw [hB, ← hPQ]
    exact AM_comm_blocks c _ _

end DihModel

end CDCompact
