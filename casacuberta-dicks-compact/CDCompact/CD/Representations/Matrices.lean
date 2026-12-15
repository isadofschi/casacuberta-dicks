/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.LinearAlgebra.Matrix.Kronecker
import Mathlib.Data.Matrix.Block
import Mathlib.LinearAlgebra.Matrix.Permutation

/-!
# Matrix lemmas from [SC25, §7]

* `CDCompact.blockDiag_comm_scalarBlock` — [SC25, Prop. 7.3]: `X ⊕ ⋯ ⊕ X` (that is `1 ⊗ X`) commutes
  with the scalar block matrix `(λᵢⱼ I)` (that is `λ ⊗ 1`).
* `CDCompact.M_mul_J_eq` and `CDCompact.M_mul_transpose_M` — the identity
  `J₂ₙ = M₂ₙ⁻¹ (Iₙ ⊕ -Iₙ) M₂ₙ` with `M₂ₙ` orthogonal, used in [SC25, Prop. 7.10], for any
  involutive symmetric `J` (e.g. the antidiagonal permutation matrix `revJ`).
* `CDCompact.suzuki_blocks_size` — the block sizes in the Suzuki case of [SC25, Prop. 7.10] add up
  to `m = (q-1)r/2`.

## Source

[SC25, Prop. 7.3] and the matrix identities of [SC25, Prop. 7.10].
-/

open Matrix
open scoped Kronecker

namespace CDCompact

variable {R : Type*} [CommRing R]

/-- **[SC25, Prop. 7.3]** Block scalar matrices commute with scalar block matrices. -/
theorem blockDiag_comm_scalarBlock {n k : Type*} [Fintype n] [Fintype k] [DecidableEq n]
    [DecidableEq k] (X : Matrix n n R) (lam : Matrix k k R) :
    (1 ⊗ₖ X) * (lam ⊗ₖ (1 : Matrix n n R)) = (lam ⊗ₖ (1 : Matrix n n R)) * (1 ⊗ₖ X) := by
  rw [← mul_kronecker_mul, ← mul_kronecker_mul]
  simp

section JM

variable {n : Type*} [Fintype n] [DecidableEq n]

/-- The block antidiagonal matrix `J₂ₙ = [[0, J], [J, 0]]`. -/
def J2 (J : Matrix n n R) : Matrix (n ⊕ n) (n ⊕ n) R := fromBlocks 0 J J 0

/-- `Iₙ ⊕ -Iₙ`. -/
def Dpm : Matrix (n ⊕ n) (n ⊕ n) R := fromBlocks 1 0 0 (-1)

/-- `M₂ₙ = c [[I, J], [I, -J]]`, with `c = √2/2` in the paper. -/
def Mmat (c : R) (J : Matrix n n R) : Matrix (n ⊕ n) (n ⊕ n) R := c • fromBlocks 1 J 1 (-J)

/-- `M J₂ₙ = (Iₙ ⊕ -Iₙ) M`, i.e. `J₂ₙ = M⁻¹ (Iₙ ⊕ -Iₙ) M`. -/
theorem M_mul_J_eq (c : R) (J : Matrix n n R) (hJ : J * J = 1) :
    Mmat c J * J2 J = Dpm * Mmat c J := by
  simp [Mmat, J2, Dpm, fromBlocks_multiply, hJ]

/-- `M₂ₙ` is orthogonal (unitary, being real) when `2c² = 1`, `J² = 1` and `Jᵀ = J`. -/
theorem M_mul_transpose_M (c : R) (hc : 2 * (c * c) = 1) (J : Matrix n n R) (hJ : J * J = 1)
    (hJt : Jᵀ = J) : Mmat c J * (Mmat c J)ᵀ = 1 := by
  have key : fromBlocks (1 : Matrix n n R) J 1 (-J) * (fromBlocks 1 J 1 (-J))ᵀ = (2 : R) • 1 := by
    rw [fromBlocks_transpose, fromBlocks_multiply, ← fromBlocks_one, fromBlocks_smul]
    simp [hJt, hJ, two_smul]
  rw [Mmat, transpose_smul, smul_mul_smul_comm, key, smul_smul, mul_comm (c * c), hc, one_smul]

/-- The antidiagonal permutation matrix `Jₙ` on `Fin n`. -/
def revJ (n : ℕ) : Matrix (Fin n) (Fin n) R := (Fin.revPerm : Equiv.Perm (Fin n)).permMatrix R

lemma revJ_mul_self (n : ℕ) : revJ (R := R) n * revJ n = 1 := by
  rw [revJ, ← Matrix.permMatrix_mul]
  have : (Fin.revPerm : Equiv.Perm (Fin n)) * Fin.revPerm = 1 := by
    ext i; simp
  rw [this, Matrix.permMatrix_one]

lemma revJ_transpose (n : ℕ) : (revJ (R := R) n)ᵀ = revJ n := by
  rw [revJ, Matrix.transpose_permMatrix]
  congr 1

end JM

/-- **Block sizes in the Suzuki case of [SC25, Prop. 7.10].** For `q = 2^(2k+1)` and
`r = √(2q) = 2^(k+1)` we have `q/2 = 2^(2k)` and `r/2 = 2^k`, and
`m = (q-1)r/2 = (2^(2k+1) - 1)·2^k`. The blocks `I_{(q/2-1)r/2} ⊕ J_{(q/2-1)r/2} ⊕ I_{r/2}` have
total size `(2^(2k) - 1)·2^k·2 + 2^k = m`. -/
theorem suzuki_blocks_size (k : ℕ) :
    ((2 : ℤ) ^ (2 * k) - 1) * 2 ^ k * 2 + 2 ^ k = (2 ^ (2 * k + 1) - 1) * 2 ^ k := by
  have h1 : (2 : ℤ) ^ (2 * k) = 2 ^ k * 2 ^ k := by rw [two_mul, pow_add]
  have h2 : (2 : ℤ) ^ (2 * k + 1) = 2 * (2 ^ k * 2 ^ k) := by rw [pow_succ, h1, mul_comm]
  rw [h1, h2]
  ring

end CDCompact
