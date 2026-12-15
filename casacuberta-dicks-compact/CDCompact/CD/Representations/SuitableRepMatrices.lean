/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Representations.Matrices
import Mathlib.LinearAlgebra.Dimension.Constructions
import Mathlib.LinearAlgebra.Matrix.Diagonal

/-!
# [SC25, Prop. 7.10] (ii)–(v): the matrix computations

In every case of [SC25, Prop. 7.10] the data have the same block shape.  With `J` an involution
(the antidiagonal permutation matrix in the paper), `J₂ₙ = [[0, J], [J, 0]]` (`J2 J`) and
`M = c [[I, J], [I, -J]]` (`Mmat c J`, `2c² = 1`):

* `ρ(y) = J₂ₙ ⊕ (-I)`, `A = M ⊕ I`, and `ρ(y) = A⁻¹ ((Iₙ ⊕ -Iₙ) ⊕ -I) A`;
* `C = A⁻¹ P A` with `P = (Iₙ ⊕ J) ⊕ I`, so `AC = PA`;
* `Cent(ρ(G_{v₁}))` consists of the elements `(D ⊕ JDJ) ⊕ B` of `Cent(ρ(G_{η₀}))`.

(The case `q ≡ 3 mod 8` puts the extra block first instead of last; it is the same computation.)

This file proves, for arbitrary blocks `D`, `B` (no unitarity, no eigenvalue assumptions):

* `blockDiag_comm_J2_iff`: a block-diagonal `D₁ ⊕ D₂` commutes with `J₂ₙ` iff `D₂ = J D₁ J`.
  This identifies `Cent(ρ(G_{v₁}))` inside `Cent(ρ(G_{η₀}))`.
* `conj_comm_rhoY` (iii): if `W` commutes with `(Iₙ ⊕ -Iₙ) ⊕ -I`, then `Aᵀ W A` commutes with
  `ρ(y)`.  Diagonal `W` (as for `Cent(ρ(G_{η₀})) = U(1)^{q-1}`) qualify: `diagonal_comm_E`.
* `C_comm_rhoY` (iv): `C = Aᵀ P A` commutes with `ρ(y)`.
* `PA_comm` (v): `AC = PA` commutes with every `(D ⊕ JDJ) ⊕ B`.

## Source

[SC25, Prop. 7.10]: the matrix computations.
-/

open Matrix

namespace CDCompact

variable {R : Type*} [CommRing R]
variable {n o : Type*} [Fintype n] [DecidableEq n] [Fintype o] [DecidableEq o]

/-- A block-diagonal matrix `D₁ ⊕ D₂` commutes with `J₂ₙ = [[0, J], [J, 0]]` iff `D₂ = J D₁ J`. -/
theorem blockDiag_comm_J2_iff (J D₁ D₂ : Matrix n n R) (hJ : J * J = 1) :
    fromBlocks D₁ 0 0 D₂ * J2 J = J2 J * fromBlocks D₁ 0 0 D₂ ↔ D₂ = J * D₁ * J := by
  simp only [J2, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul, add_zero, zero_add,
    fromBlocks_inj, true_and, and_true]
  constructor
  · rintro ⟨h1, -⟩
    calc D₂ = (J * J) * D₂ := by rw [hJ, Matrix.one_mul]
      _ = J * (J * D₂) := by rw [Matrix.mul_assoc]
      _ = J * D₁ * J := by rw [← h1, Matrix.mul_assoc]
  · rintro rfl
    refine ⟨?_, ?_⟩
    · rw [← Matrix.mul_assoc, ← Matrix.mul_assoc, hJ, Matrix.one_mul]
    · rw [Matrix.mul_assoc, Matrix.mul_assoc, hJ, Matrix.mul_one]

/-- `ρ(y) = J₂ₙ ⊕ (-I)`. -/
def rhoY (J : Matrix n n R) : Matrix ((n ⊕ n) ⊕ o) ((n ⊕ n) ⊕ o) R := fromBlocks (J2 J) 0 0 (-1)

/-- `E = (Iₙ ⊕ -Iₙ) ⊕ (-I)`, the diagonal form of `ρ(y)`. -/
def Emat : Matrix ((n ⊕ n) ⊕ o) ((n ⊕ n) ⊕ o) R := fromBlocks Dpm 0 0 (-1)

/-- `A = M ⊕ I`. -/
def Amat (c : R) (J : Matrix n n R) : Matrix ((n ⊕ n) ⊕ o) ((n ⊕ n) ⊕ o) R :=
  fromBlocks (Mmat c J) 0 0 1

/-- `P = (Iₙ ⊕ J) ⊕ I`, so that `C = A⁻¹ P A` and `AC = PA`. -/
def Pmat (J : Matrix n n R) : Matrix ((n ⊕ n) ⊕ o) ((n ⊕ n) ⊕ o) R :=
  fromBlocks (fromBlocks 1 0 0 J) 0 0 1

/-- The general element `(D ⊕ JDJ) ⊕ B` of `Cent(ρ(G_{v₁}))`. -/
def Zmat (J D : Matrix n n R) (B : Matrix o o R) : Matrix ((n ⊕ n) ⊕ o) ((n ⊕ n) ⊕ o) R :=
  fromBlocks (fromBlocks D 0 0 (J * D * J)) 0 0 B

/-- `A` is orthogonal. -/
theorem Amat_transpose_mul (c : R) (hc : 2 * (c * c) = 1) (J : Matrix n n R) (hJ : J * J = 1)
    (hJt : Jᵀ = J) : (Amat (o := o) c J)ᵀ * Amat c J = 1 := by
  have h : (Mmat c J)ᵀ * Mmat c J = 1 := mul_eq_one_comm.mp (M_mul_transpose_M c hc J hJ hJt)
  simp [Amat, fromBlocks_transpose, fromBlocks_multiply, h, fromBlocks_one]

/-- `A ρ(y) = E A`, i.e. `ρ(y) = A⁻¹ E A`. -/
theorem Amat_mul_rhoY (c : R) (J : Matrix n n R) (hJ : J * J = 1) :
    Amat c J * rhoY (o := o) J = Emat * Amat c J := by
  simp [Amat, rhoY, Emat, fromBlocks_multiply, M_mul_J_eq c J hJ]

/-- Conjugation by an orthogonal `A` preserves commuting with `E` resp. `ρ(y) = Aᵀ E A`. -/
theorem conj_comm_rhoY (c : R) (hc : 2 * (c * c) = 1) (J : Matrix n n R) (hJ : J * J = 1)
    (hJt : Jᵀ = J) (W : Matrix ((n ⊕ n) ⊕ o) ((n ⊕ n) ⊕ o) R) (hW : W * Emat = Emat * W) :
    (Amat c J)ᵀ * W * Amat c J * rhoY J = rhoY J * ((Amat c J)ᵀ * W * Amat c J) := by
  have hA := Amat_transpose_mul (o := o) c hc J hJ hJt
  have hrho : rhoY (o := o) J = (Amat c J)ᵀ * Emat * Amat c J := by
    rw [Matrix.mul_assoc, ← Amat_mul_rhoY c J hJ, ← Matrix.mul_assoc, hA, Matrix.one_mul]
  -- `A Aᵀ = 1` as well, since `A` is square
  have hA' : Amat c J * (Amat (o := o) c J)ᵀ = 1 := mul_eq_one_comm.mp hA
  rw [hrho]
  simp only [Matrix.mul_assoc]
  rw [← Matrix.mul_assoc (Amat c J) (Amat c J)ᵀ, hA', Matrix.one_mul,
    ← Matrix.mul_assoc (Amat c J) (Amat c J)ᵀ, hA', Matrix.one_mul, ← Matrix.mul_assoc W,
    hW, Matrix.mul_assoc]

/-- Diagonal matrices commute with `E`; so (iii) applies to `Cent(ρ(G_{η₀})) = U(1)^{q-1}`. -/
theorem diagonal_comm_E (w : (n ⊕ n) ⊕ o → R) :
    diagonal w * Emat = Emat * diagonal w := by
  have : (Emat : Matrix ((n ⊕ n) ⊕ o) ((n ⊕ n) ⊕ o) R) =
      diagonal (Sum.elim (Sum.elim 1 (-1)) (-1)) := by
    ext ((i | i) | i) ((j | j) | j) <;>
      first
      | (by_cases h : i = j <;> simp [Emat, Dpm, h])
      | simp [Emat, Dpm]
  rw [this, diagonal_mul_diagonal, diagonal_mul_diagonal]
  congr 1
  funext i
  exact mul_comm _ _

/-- (iv): `C = Aᵀ P A` commutes with `ρ(y)`. -/
theorem C_comm_rhoY (c : R) (hc : 2 * (c * c) = 1) (J : Matrix n n R) (hJ : J * J = 1)
    (hJt : Jᵀ = J) :
    (Amat c J)ᵀ * Pmat J * Amat c J * rhoY (o := o) J =
      rhoY J * ((Amat c J)ᵀ * Pmat J * Amat c J) :=
  conj_comm_rhoY c hc J hJ hJt _ (by simp [Pmat, Emat, Dpm, fromBlocks_multiply])

/-- (v): `AC = PA` commutes with every `(D ⊕ JDJ) ⊕ B`, for arbitrary blocks `D`, `B`. -/
theorem PA_comm (c : R) (J D : Matrix n n R) (B : Matrix o o R) (hJ : J * J = 1) :
    Pmat J * Amat c J * Zmat J D B = Zmat J D B * (Pmat J * Amat c J) := by
  have hJ' : ∀ X : Matrix n n R, J * (J * X) = X := fun X => by
    rw [← Matrix.mul_assoc, hJ, Matrix.one_mul]
  simp only [Pmat, Amat, Zmat, Mmat, fromBlocks_multiply, Matrix.mul_zero, Matrix.zero_mul,
    add_zero, zero_add, Matrix.one_mul, Matrix.mul_one, fromBlocks_smul]
  refine fromBlocks_inj.mpr ⟨fromBlocks_inj.mpr ⟨?_, ?_, ?_, ?_⟩, rfl, rfl, rfl⟩ <;>
    simp [Matrix.mul_assoc, hJ, hJ']

end CDCompact
