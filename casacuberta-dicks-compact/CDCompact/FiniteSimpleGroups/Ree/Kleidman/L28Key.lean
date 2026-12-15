/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Key Lemma, matrix form, in Axiom's coordinates

The `7`-dimensional short module of Axiom's `G₂(K)` is spanned by the positions
`S7 = (1, 3, 6, 7, 10, 11, 13)` of the `14`-dimensional `RootModule` (`L28Rep.lean`). In that basis
the prime-field generators `u₀`, `n`, `u₁` have the `𝔽₃` matrices `U0z`, `Nz`, `U1z` below; `f` (word
`lf = u₀u₀nu₀nu₀nu₀` of `Eight.lean`, order `7`) is `Fz`, and `w` (a word of length `11` in `u₀, n`;
an involution inverting `f`) is `Wz`. All tables use balanced entries `-1, 0, 1`.

**Key Lemma** (`key_matrix`). Let `K` be a field of characteristic `3` and `C ∈ M₇(K)` with
`C f = f C`, `(C w)² = 1` and `(n C w)³ = 1`. Then `C = f²`.

Proof.
* `f` is cyclic, with cyclic vector `e₁`: `Q = (fⁱ e₁)ᵢ` is invertible over `𝔽₃` (`Qinvz`). Hence
  `C = ∑ tᵢ fⁱ` with `t = Q⁻¹ (C e₁)` (`eq_sum_of_comm`).
* `S = C w` has the explicit linear entries `SmL t`. From `S² = 1`, `n² = 1` and `(nS)³ = 1` we get
  `nSnS = Sn`. The ideal of the entries of `S² - 1` and `nSnS - Sn` contains `t₃+t₅`, `t₂-1`, `t₁+t₄`,
  `t₀+t₆`, `t₆⁴`, `t₆²-t₅-t₆`, `t₅t₆+t₄-t₆` (Singular `lift` over `𝔽₃`, lifted to `ℤ` with an extra
  multiple of `3`). So `t = (0,0,1,0,0,0,0)`.
-/

namespace CDCompact.ReeKleidman.L28

open Matrix

/-- `u₀` on the short module (balanced `𝔽₃` entries). -/
def U0z : Matrix (Fin 7) (Fin 7) (ZMod 3) :=
  !![1, 0, 0, 0, 0, 0, 1;
    0, 1, 0, 0, 0, 1, 0;
    0, 0, 1, 1, 0, 0, 1;
    0, 0, 0, 1, 0, 0, 0;
    -1, 0, 0, 0, 1, 1, 1;
    0, 0, 0, 0, 0, 1, 0;
    0, 0, 0, 0, 0, 0, 1]

/-- `n` on the short module. -/
def Nz : Matrix (Fin 7) (Fin 7) (ZMod 3) :=
  !![-1, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 1, 0, 0, 0;
    0, 0, 0, 0, 0, -1, 0;
    0, 1, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 1;
    0, 0, -1, 0, 0, 0, 0;
    0, 0, 0, 0, 1, 0, 0]

/-- `u₁` on the short module. -/
def U1z : Matrix (Fin 7) (Fin 7) (ZMod 3) :=
  !![1, 0, 0, 0, 0, -1, 0;
    0, 1, 0, 0, 0, 0, 1;
    -1, 0, 1, 0, 0, -1, 0;
    0, 0, 0, 1, 0, 0, -1;
    0, 1, 0, -1, 1, 0, 1;
    0, 0, 0, 0, 0, 1, 0;
    0, 0, 0, 0, 0, 0, 1]

/-- `f` (word `lf`). -/
def Fz : Matrix (Fin 7) (Fin 7) (ZMod 3) :=
  !![0, 1, -1, -1, 1, 1, -1;
    0, 0, 1, 0, 1, 1, 1;
    0, -1, 1, 1, 0, -1, 0;
    1, 0, 0, 0, -1, 0, -1;
    -1, -1, 1, -1, 1, 1, 1;
    0, 0, 1, 0, -1, -1, 1;
    1, -1, -1, -1, -1, -1, -1]

/-- `w` (word `lw`), an involution inverting `f`. -/
def Wz : Matrix (Fin 7) (Fin 7) (ZMod 3) :=
  !![0, -1, 0, 1, 0, 1, 1;
    1, 0, -1, -1, 1, 0, 1;
    -1, 1, -1, 0, 1, 0, 1;
    -1, 0, -1, 0, -1, -1, 1;
    1, 1, -1, 1, -1, -1, -1;
    0, 1, 1, 1, 1, -1, 1;
    0, -1, -1, 1, 1, -1, -1]

/-- inverse of the cyclic-basis matrix `Q = (f^i e_1)_i`. -/
def Qinvz : Matrix (Fin 7) (Fin 7) (ZMod 3) :=
  !![-1, 1, 0, -1, 1, -1, 1;
    0, 0, -1, 0, -1, 0, 1;
    0, 0, 0, 1, -1, 1, 1;
    1, 0, 0, -1, 0, -1, 1;
    -1, 0, 0, -1, 0, 1, -1;
    -1, 0, 0, 1, -1, 0, 0;
    -1, 0, 1, -1, -1, 1, -1]

/-- `fⁱ w`. -/
def Bz : Fin 7 → Matrix (Fin 7) (Fin 7) (ZMod 3) :=
  ![!![0, -1, 0, 1, 0, 1, 1;
    1, 0, -1, -1, 1, 0, 1;
    -1, 1, -1, 0, 1, 0, 1;
    -1, 0, -1, 0, -1, -1, 1;
    1, 1, -1, 1, -1, -1, -1;
    0, 1, 1, 1, 1, -1, 1;
    0, -1, -1, 1, 1, -1, -1],
    !![1, -1, -1, 0, 0, 0, 0;
    0, -1, 1, 0, -1, 0, 0;
    0, 0, 1, 0, 1, 0, 0;
    -1, -1, -1, -1, 0, 0, 0;
    0, 0, 0, 0, -1, 0, 0;
    1, 1, 1, -1, -1, 1, 0;
    0, 0, 1, -1, 1, -1, -1],
    !![-1, 1, 1, 1, 1, -1, 1;
    1, 1, 0, 1, 0, 0, -1;
    1, -1, 1, 0, 0, -1, 0;
    1, -1, 1, 1, 0, 1, 1;
    1, 1, 1, -1, 1, 0, -1;
    -1, -1, 1, 0, 1, 1, -1;
    1, 0, -1, 0, 1, 0, 1],
    !![1, 0, 1, -1, 1, 1, 1;
    -1, -1, -1, -1, 0, 0, -1;
    -1, 1, 1, 0, -1, -1, 0;
    0, 0, 1, -1, -1, -1, 1;
    1, 1, 0, -1, -1, 0, 1;
    -1, -1, 1, 1, -1, 1, 0;
    1, -1, 1, 0, 1, 1, -1],
    !![-1, -1, 0, 0, -1, -1, 0;
    0, 0, 0, 0, 1, 1, 0;
    1, 0, -1, -1, -1, 0, -1;
    -1, 0, 0, 0, 1, 0, 1;
    0, 1, -1, 0, 1, 1, -1;
    0, 0, 1, 0, -1, -1, 1;
    -1, 1, 1, 1, 1, 1, 1],
    !![1, 0, 0, 0, 0, 0, -1;
    0, -1, 0, 0, 0, 1, 0;
    0, 0, 1, -1, 0, 0, -1;
    0, 0, 0, -1, 0, 0, 0;
    -1, 0, 0, 0, -1, 1, -1;
    0, 0, 0, 0, 0, 1, 0;
    0, 0, 0, 0, 0, 0, -1],
    !![-1, -1, -1, -1, -1, 0, 1;
    -1, 0, 1, -1, -1, -1, 0;
    0, 1, 1, 1, 0, 1, -1;
    -1, 0, 0, 0, 1, -1, 1;
    1, 1, 1, 0, -1, 1, 1;
    1, 0, 1, -1, 1, 1, -1;
    -1, 1, -1, -1, 1, 0, -1]]

section Poly

variable {K : Type} [Field K]

/-- The matrix `(∑ tᵢ fⁱ) w`, entries written out. -/
def SmL (t : Fin 7 → K) : Matrix (Fin 7) (Fin 7) K :=
  !![t 1 - t 2 + t 3 - t 4 + t 5 - t 6, -t 0 - t 1 + t 2 - t 4 - t 6, -t 1 + t 2 + t 3 - t 6, t 0 + t 2 - t 3 - t 6, t 2 + t 3 - t 4 - t 6, t 0 - t 2 + t 3 - t 4, t 0 + t 2 + t 3 - t 5 + t 6;
    t 0 + t 2 - t 3 - t 6, -t 1 + t 2 - t 3 - t 5, -t 0 + t 1 - t 3 + t 6, -t 0 + t 2 - t 3 - t 6, t 0 - t 1 + t 4 - t 6, t 4 + t 5 - t 6, t 0 - t 2 - t 3;
    -t 0 + t 2 - t 3 + t 4, t 0 - t 2 + t 3 + t 6, -t 0 + t 1 + t 2 + t 3 - t 4 + t 5 + t 6, -t 4 - t 5 + t 6, t 0 + t 1 - t 3 - t 4, -t 2 - t 3 + t 6, t 0 - t 4 - t 5 - t 6;
    -t 0 - t 1 + t 2 - t 4 - t 6, -t 1 - t 2, -t 0 - t 1 + t 2 + t 3, -t 1 + t 2 - t 3 - t 5, -t 0 - t 3 + t 4 + t 6, -t 0 + t 2 - t 3 - t 6, t 0 + t 2 + t 3 + t 4 + t 6;
    t 0 + t 2 + t 3 - t 5 + t 6, t 0 + t 2 + t 3 + t 4 + t 6, -t 0 + t 2 - t 4 + t 6, t 0 - t 2 - t 3, -t 0 - t 1 + t 2 - t 3 + t 4 - t 5 - t 6, -t 0 + t 4 + t 5 + t 6, -t 0 - t 2 + t 3 - t 4 - t 5 + t 6;
    t 1 - t 2 - t 3 + t 6, t 0 + t 1 - t 2 - t 3, t 0 + t 1 + t 2 + t 3 + t 4 + t 6, t 0 - t 1 + t 3 - t 6, t 0 - t 1 + t 2 - t 3 - t 4 + t 6, -t 0 + t 1 + t 2 + t 3 - t 4 + t 5 + t 6, t 0 - t 2 + t 4 - t 6;
    t 2 + t 3 - t 4 - t 6, -t 0 - t 3 + t 4 + t 6, -t 0 + t 1 - t 2 + t 3 + t 4 - t 6, t 0 - t 1 + t 4 - t 6, t 0 + t 1 + t 2 + t 3 + t 4 + t 6, -t 0 - t 1 + t 3 + t 4, -t 0 - t 1 + t 2 - t 3 + t 4 - t 5 - t 6]

/-- `n S n`, entries written out. -/
def NSNL (t : Fin 7 → K) : Matrix (Fin 7) (Fin 7) K :=
  !![t 1 - t 2 + t 3 - t 4 + t 5 - t 6, -t 0 - t 2 + t 3 + t 6, t 0 - t 2 + t 3 - t 4, t 0 + t 1 - t 2 + t 4 + t 6, -t 0 - t 2 - t 3 + t 5 - t 6, -t 1 + t 2 + t 3 - t 6, -t 2 - t 3 + t 4 + t 6;
    t 0 + t 1 - t 2 + t 4 + t 6, -t 1 + t 2 - t 3 - t 5, t 0 - t 2 + t 3 + t 6, -t 1 - t 2, t 0 + t 2 + t 3 + t 4 + t 6, t 0 + t 1 - t 2 - t 3, -t 0 - t 3 + t 4 + t 6;
    t 1 - t 2 - t 3 + t 6, -t 0 + t 1 - t 3 + t 6, -t 0 + t 1 + t 2 + t 3 - t 4 + t 5 + t 6, -t 0 - t 1 + t 2 + t 3, -t 0 + t 2 - t 4 + t 6, t 0 + t 1 + t 2 + t 3 + t 4 + t 6, -t 0 + t 1 - t 2 + t 3 + t 4 - t 6;
    -t 0 - t 2 + t 3 + t 6, -t 0 + t 2 - t 3 - t 6, -t 4 - t 5 + t 6, -t 1 + t 2 - t 3 - t 5, t 0 - t 2 - t 3, t 0 - t 1 + t 3 - t 6, t 0 - t 1 + t 4 - t 6;
    -t 2 - t 3 + t 4 + t 6, t 0 - t 1 + t 4 - t 6, t 0 + t 1 - t 3 - t 4, -t 0 - t 3 + t 4 + t 6, -t 0 - t 1 + t 2 - t 3 + t 4 - t 5 - t 6, t 0 - t 1 + t 2 - t 3 - t 4 + t 6, t 0 + t 1 + t 2 + t 3 + t 4 + t 6;
    -t 0 + t 2 - t 3 + t 4, t 4 + t 5 - t 6, -t 2 - t 3 + t 6, -t 0 + t 2 - t 3 - t 6, -t 0 + t 4 + t 5 + t 6, -t 0 + t 1 + t 2 + t 3 - t 4 + t 5 + t 6, -t 0 - t 1 + t 3 + t 4;
    -t 0 - t 2 - t 3 + t 5 - t 6, t 0 - t 2 - t 3, t 0 - t 4 - t 5 - t 6, t 0 + t 2 + t 3 + t 4 + t 6, -t 0 - t 2 + t 3 - t 4 - t 5 + t 6, t 0 - t 2 + t 4 - t 6, -t 0 - t 1 + t 2 - t 3 + t 4 - t 5 - t 6]

/-- `n` over `K`. -/
def NL : Matrix (Fin 7) (Fin 7) K :=
  !![-1, 0, 0, 0, 0, 0, 0;
    0, 0, 0, 1, 0, 0, 0;
    0, 0, 0, 0, 0, -1, 0;
    0, 1, 0, 0, 0, 0, 0;
    0, 0, 0, 0, 0, 0, 1;
    0, 0, -1, 0, 0, 0, 0;
    0, 0, 0, 0, 1, 0, 0]

/-- The polynomial part of the Key Lemma. -/
theorem poly_part (h3 : (3 : K) = 0) (t : Fin 7 → K) (hS2 : SmL t * SmL t = 1)
    (hS3 : NSNL t * SmL t = SmL t * NL) :
    t 0 = 0 ∧ t 1 = 0 ∧ t 2 = 1 ∧ t 3 = 0 ∧ t 4 = 0 ∧ t 5 = 0 ∧ t 6 = 0 := by
  have E2 : ∀ a b, (SmL t * SmL t) a b = (1 : Matrix (Fin 7) (Fin 7) K) a b := fun a b => by
    rw [hS2]
  have E3 : ∀ a b, (NSNL t * SmL t) a b = (SmL t * (NL : Matrix (Fin 7) (Fin 7) K)) a b := fun a b => by
    rw [hS3]
  have e2_3_1 := E2 3 1
  have e2_6_3 := E2 6 3
  have e2_6_5 := E2 6 5
  have e2_6_6 := E2 6 6
  have e3_0_0 := E3 0 0
  have e3_1_0 := E3 1 0
  have e3_1_1 := E3 1 1
  have e3_2_0 := E3 2 0
  have e3_2_1 := E3 2 1
  have e3_2_2 := E3 2 2
  have e3_3_0 := E3 3 0
  have e3_3_1 := E3 3 1
  have e3_3_2 := E3 3 2
  have e3_3_3 := E3 3 3
  have e3_4_0 := E3 4 0
  have e3_4_1 := E3 4 1
  have e3_4_2 := E3 4 2
  have e3_4_3 := E3 4 3
  have e3_4_4 := E3 4 4
  have e3_5_0 := E3 5 0
  have e3_5_1 := E3 5 1
  have e3_5_2 := E3 5 2
  have e3_5_3 := E3 5 3
  have e3_5_4 := E3 5 4
  have e3_5_5 := E3 5 5
  have e3_6_0 := E3 6 0
  have e3_6_1 := E3 6 1
  have e3_6_2 := E3 6 2
  have e3_6_3 := E3 6 3
  have e3_6_4 := E3 6 4
  have e3_6_5 := E3 6 5
  have e3_6_6 := E3 6 6
  simp only [SmL, NSNL, NL, Matrix.mul_apply, Fin.sum_univ_seven, Matrix.of_apply, Matrix.cons_val, Matrix.one_apply, Fin.isValue, Fin.reduceEq, ite_true, ite_false] at e2_3_1 e2_6_3 e2_6_5 e2_6_6 e3_0_0 e3_1_0 e3_1_1 e3_2_0 e3_2_1 e3_2_2 e3_3_0 e3_3_1 e3_3_2 e3_3_3 e3_4_0 e3_4_1 e3_4_2 e3_4_3 e3_4_4 e3_5_0 e3_5_1 e3_5_2 e3_5_3 e3_5_4 e3_5_5 e3_6_0 e3_6_1 e3_6_2 e3_6_3 e3_6_4 e3_6_5 e3_6_6 
  have c0 : t 3 + t 5 = 0 := by
    linear_combination (-1) * e2_3_1
      + (-1) * e2_6_3
      + (-1) * e2_6_5
      + (1) * e3_0_0
      + (-1) * e3_1_0
      + (-1) * e3_2_1
      + (1) * e3_3_1
      + (-1) * e3_3_2
      + (-1) * e3_3_3
      + (1) * e3_4_0
      + (1) * e3_4_1
      + (1) * e3_4_2
      + (-1) * e3_4_4
      + (-1) * e3_5_1
      + (-1) * e3_5_2
      + (-1) * e3_5_4
      + (-1) * e3_5_5
      + (-1) * e3_6_0
      + (1) * e3_6_1
      + (-1) * e3_6_2
      + (-1) * e3_6_4
      + (-1) * e3_6_6
      + (5*t 0 ^ 2 + 4*t 0*t 1 - 2*t 0*t 2 - 2*t 0*t 3 - 2*t 0*t 4 + 4*t 0*t 5 + t 0*t 6 + 6*t 1 ^ 2 - 8*t 1*t 2 - 6*t 1*t 3 - 2*t 1*t 4 + t 1*t 5 + 11*t 1*t 6 + 5*t 2 ^ 2 + 4*t 2*t 3 + t 2*t 4 - 2*t 2*t 6 + 2*t 2 + 5*t 3 ^ 2 + 4*t 3*t 4 + 8*t 3*t 6 - t 3 + 10*t 4 ^ 2 + 3*t 4*t 5 - 2*t 4*t 6 + 2*t 5 ^ 2 + 4*t 5*t 6 + t 5 + 11*t 6 ^ 2 - t 6) * h3
  have c1 : t 2 - 1 = 0 := by
    linear_combination (-1) * e2_3_1
      + (1) * e2_6_5
      + (1) * e2_6_6
      + (-1) * e3_1_1
      + (-1) * e3_2_1
      + (-1) * e3_2_2
      + (1) * e3_3_1
      + (-1) * e3_3_2
      + (-1) * e3_3_3
      + (-1) * e3_4_1
      + (1) * e3_4_2
      + (-1) * e3_4_3
      + (-1) * e3_4_4
      + (5*t 0 ^ 2 - 3*t 0*t 1 + 2*t 0*t 2 + t 0*t 4 - t 0*t 5 - 2*t 0*t 6 + 5*t 1 ^ 2 + t 1*t 2 + 2*t 1*t 5 + 2*t 1*t 6 + t 2 ^ 2 + 3*t 2*t 4 - t 2*t 5 + 8*t 2*t 6 + t 2 + 6*t 3 ^ 2 + 4*t 3*t 4 + 4*t 3*t 5 - t 3 + 5*t 4 ^ 2 - t 4*t 5 - 4*t 4*t 6 + t 5 ^ 2 - t 5*t 6 + 5*t 6 ^ 2 - t 6) * h3
  have c2 : t 1 + t 4 = 0 := by
    linear_combination (-1) * e2_3_1
      + (-1) * e2_6_3
      + (1) * e2_6_5
      + (-1) * e3_0_0
      + (-1) * e3_1_0
      + (1) * e3_1_1
      + (-1) * e3_2_0
      + (1) * e3_2_1
      + (-1) * e3_2_2
      + (-1) * e3_3_0
      + (1) * e3_3_1
      + (1) * e3_3_3
      + (1) * e3_4_0
      + (1) * e3_4_1
      + (1) * e3_4_2
      + (-1) * e3_4_3
      + (-1) * e3_4_4
      + (1) * e3_5_0
      + (-1) * e3_5_1
      + (1) * e3_5_2
      + (-1) * e3_5_5
      + (-1) * e3_6_0
      + (1) * e3_6_2
      + (1) * e3_6_3
      + (-1) * e3_6_4
      + (-1) * e3_6_6
      + (2*t 0 ^ 2 - t 0*t 1 - 2*t 0*t 2 - 10*t 0*t 3 + 6*t 0*t 4 - t 0*t 5 - t 0*t 6 + 6*t 1 ^ 2 - 4*t 1*t 2 + 2*t 1*t 3 + 2*t 1*t 5 + t 1*t 6 + 3*t 2 ^ 2 - 2*t 2*t 3 - 3*t 2*t 4 + t 2*t 5 + 4*t 2*t 6 + t 3 ^ 2 + 4*t 3*t 4 + 5*t 3*t 5 + 3*t 3*t 6 - 3*t 3 + 2*t 4 ^ 2 - 2*t 4*t 5 + 5*t 4*t 6 - t 4 + 2*t 5 ^ 2 + 4*t 5*t 6 + 3*t 6 ^ 2 - 2*t 6) * h3
  have c3 : t 0 + t 6 = 0 := by
    linear_combination (-1) * e2_3_1
      + (1) * e2_6_3
      + (-1) * e2_6_5
      + (-1) * e3_0_0
      + (-1) * e3_1_0
      + (1) * e3_2_0
      + (1) * e3_2_1
      + (-1) * e3_2_2
      + (1) * e3_3_0
      + (-1) * e3_3_1
      + (-1) * e3_3_2
      + (1) * e3_3_3
      + (1) * e3_4_0
      + (-1) * e3_4_1
      + (-1) * e3_4_3
      + (-1) * e3_5_0
      + (-1) * e3_5_1
      + (1) * e3_5_2
      + (1) * e3_5_4
      + (-1) * e3_5_5
      + (-1) * e3_6_0
      + (-1) * e3_6_1
      + (-1) * e3_6_3
      + (1) * e3_6_4
      + (-1) * e3_6_6
      + (t 0*t 1 + t 0*t 2 - 5*t 0*t 3 + 2*t 0*t 4 - 2*t 0*t 5 + 3*t 1 ^ 2 - 3*t 1*t 2 + 6*t 1*t 3 - 4*t 1*t 4 + 4*t 1*t 5 - 2*t 1*t 6 + t 1 - 4*t 2 ^ 2 + 4*t 2*t 3 + 2*t 2*t 4 + 4*t 2*t 5 + 6*t 2*t 6 - 2*t 2 + 3*t 3 ^ 2 - 2*t 3*t 4 + t 3*t 5 + 8*t 3*t 6 - t 3 + 7*t 4 ^ 2 - t 4*t 5 - t 4*t 6 - t 4 + t 5 ^ 2 + 4*t 6 ^ 2 - t 6) * h3
  have c4 : t 6 ^ 4 = 0 := by
    linear_combination (t 6 + 1) * e2_3_1
      + (1 - t 6 ^ 2) * e2_6_3
      + (-t 6 ^ 2 + t 6 + 1) * e2_6_5
      + (1 - t 6 ^ 2) * e3_0_0
      + (t 6 - 1) * e3_1_0
      + (t 6 ^ 2 + t 6) * e3_1_1
      + (-t 6 ^ 2 - t 6) * e3_2_0
      + (-t 6 ^ 2) * e3_2_2
      + (-t 6 ^ 2 + t 6 - 1) * e3_3_0
      + (-t 6 ^ 2 + t 6 + 1) * e3_3_1
      + (1 - t 6 ^ 2) * e3_3_2
      + (-t 6 ^ 2 + t 6 + 1) * e3_3_3
      + (t 6 ^ 2 + t 6 - 1) * e3_4_0
      + (t 6 ^ 2 - 1) * e3_4_2
      + (t 6 ^ 2 + t 6 + 1) * e3_4_3
      + (1) * e3_4_4
      + (-t 6 ^ 2 - t 6) * e3_5_0
      + (t 6 ^ 2 + t 6 - 1) * e3_5_1
      + (t 6 ^ 2 - t 6 + 1) * e3_5_2
      + (-1) * e3_5_3
      + (-t 6 ^ 2 - t 6 - 1) * e3_5_4
      + (-t 6 ^ 2 + t 6 - 1) * e3_5_5
      + (t 6 ^ 2 + 1) * e3_6_0
      + (t 6 ^ 2 - t 6 + 1) * e3_6_1
      + (t 6) * e3_6_2
      + (-t 6 ^ 2 - t 6 - 1) * e3_6_3
      + (-1) * e3_6_4
      + (1 - t 6) * e3_6_5
      + (-t 6 ^ 2 + t 6 - 1) * e3_6_6
      + (2*t 0 ^ 2*t 6 ^ 2 - 4*t 0 ^ 2*t 6 - t 0 ^ 2 - t 0*t 1*t 6 ^ 2 - t 0*t 1*t 6 + t 0*t 1 - 6*t 0*t 2*t 6 ^ 2 - 4*t 0*t 2*t 6 + t 0*t 3*t 6 + 7*t 0*t 4*t 6 ^ 2 - 4*t 0*t 4*t 6 + 4*t 0*t 4 + t 0*t 5*t 6 ^ 2 - t 0*t 5*t 6 - 2*t 0*t 6 ^ 3 + t 0*t 6 ^ 2 - 3*t 0*t 6 + t 0 + 4*t 1 ^ 2*t 6 ^ 2 - 3*t 1 ^ 2*t 6 - 3*t 1 ^ 2 - 2*t 1*t 2*t 6 ^ 2 + 3*t 1*t 2*t 6 + 2*t 1*t 2 - t 1*t 3*t 6 ^ 2 - 4*t 1*t 3*t 6 - 2*t 1*t 3 - 3*t 1*t 4*t 6 ^ 2 + 2*t 1*t 4*t 6 - t 1*t 4 + 3*t 1*t 5*t 6 ^ 2 - 3*t 1*t 5*t 6 - 3*t 1*t 5 + 7*t 1*t 6 ^ 3 + t 1*t 6 - 2*t 1 + t 2 ^ 2*t 6 ^ 2 - 2*t 2 ^ 2*t 6 + 7*t 2 ^ 2 - 2*t 2*t 3*t 6 ^ 2 - t 2*t 4*t 6 ^ 2 - 3*t 2*t 4*t 6 + 4*t 2*t 5*t 6 ^ 2 + 2*t 2*t 5*t 6 + t 2*t 5 + 3*t 2*t 6 ^ 3 + 4*t 2*t 6 ^ 2 - 7*t 2*t 6 + t 2 + 2*t 3 ^ 2*t 6 ^ 2 - 5*t 3 ^ 2*t 6 - t 3 ^ 2 - t 3*t 4*t 6 ^ 2 + 2*t 3*t 4*t 6 + 7*t 3*t 4 + 2*t 3*t 5*t 6 ^ 2 - 6*t 3*t 5*t 6 - t 3*t 5 - t 3*t 6 ^ 3 - 7*t 3*t 6 ^ 2 + t 3*t 6 + 7*t 4 ^ 2*t 6 ^ 2 - 6*t 4 ^ 2*t 6 - t 4 ^ 2 + 2*t 4*t 5*t 6 ^ 2 - 4*t 4*t 5*t 6 + 4*t 4*t 5 - 7*t 4*t 6 ^ 3 + t 5 ^ 2*t 6 ^ 2 - 3*t 5 ^ 2*t 6 + t 5 ^ 2 + 4*t 5*t 6 ^ 3 - 4*t 5*t 6 ^ 2 + 2*t 5*t 6 - t 5 + 6*t 6 ^ 4 - 4*t 6 ^ 3 + 2*t 6 ^ 2 + 2*t 6) * h3
  have c5 : t 6 ^ 2 - t 5 - t 6 = 0 := by
    linear_combination (-1) * e2_6_3
      + (-1) * e2_6_5
      + (-1) * e3_0_0
      + (1) * e3_1_1
      + (-1) * e3_2_0
      + (-1) * e3_2_2
      + (-1) * e3_3_0
      + (-1) * e3_3_1
      + (-1) * e3_3_2
      + (-1) * e3_3_3
      + (1) * e3_4_0
      + (1) * e3_4_2
      + (1) * e3_4_3
      + (-1) * e3_5_0
      + (1) * e3_5_1
      + (1) * e3_5_2
      + (-1) * e3_5_4
      + (-1) * e3_5_5
      + (1) * e3_6_0
      + (1) * e3_6_1
      + (-1) * e3_6_3
      + (-1) * e3_6_6
      + (2*t 0 ^ 2 - t 0*t 1 - 6*t 0*t 2 + 7*t 0*t 4 + t 0*t 5 - 2*t 0*t 6 + 4*t 1 ^ 2 - 2*t 1*t 2 - t 1*t 3 - 3*t 1*t 4 + 3*t 1*t 5 + 7*t 1*t 6 + t 2 ^ 2 - 2*t 2*t 3 - t 2*t 4 + 4*t 2*t 5 + 3*t 2*t 6 + 2*t 3 ^ 2 - t 3*t 4 + 2*t 3*t 5 - t 3*t 6 - t 3 + 7*t 4 ^ 2 + 2*t 4*t 5 - 7*t 4*t 6 + t 5 ^ 2 + 4*t 5*t 6 + 6*t 6 ^ 2 - 2*t 6) * h3
  have c6 : t 5 * t 6 + t 4 - t 6 = 0 := by
    linear_combination (1) * e2_3_1
      + (1) * e2_6_3
      + (-1) * e2_6_5
      + (1) * e3_0_0
      + (1) * e3_1_0
      + (1) * e3_2_2
      + (-1) * e3_3_0
      + (-1) * e3_3_1
      + (1) * e3_3_2
      + (-1) * e3_3_3
      + (-1) * e3_4_2
      + (1) * e3_5_2
      + (-1) * e3_5_5
      + (-1) * e3_6_0
      + (1) * e3_6_1
      + (1) * e3_6_2
      + (-1) * e3_6_5
      + (-1) * e3_6_6
      + (2*t 0 ^ 2 + t 0*t 1 - 4*t 0*t 2 - 4*t 0*t 3 - 2*t 0*t 4 + 2*t 0*t 5 - 2*t 0*t 6 - t 1 ^ 2 - 3*t 1*t 2 + t 1*t 3 + 2*t 1*t 5 + t 1*t 6 + 6*t 2 ^ 2 - 2*t 2*t 3 + t 2*t 4 - 3*t 2*t 5 - 8*t 2*t 6 - t 3 ^ 2 - 3*t 3*t 4 + 2*t 3*t 5 + 2*t 3*t 6 + t 3 + 5*t 4*t 5 + 2*t 4*t 6 + t 4 + 3*t 5 ^ 2 + t 6 ^ 2 - t 6) * h3
  have h6 : t 6 = 0 := pow_eq_zero_iff (n := 4) (by norm_num) |>.mp c4
  have h5 : t 5 = 0 := by linear_combination -c5 + (t 6 - 1) * h6
  have h4 : t 4 = 0 := by linear_combination c6 - t 6 * h5 + h6
  refine ⟨?_, ?_, ?_, ?_, h4, h5, h6⟩
  · linear_combination c3 - h6
  · linear_combination c2 - h4
  · linear_combination c1
  · linear_combination c0 - h5

end Poly

section Key

variable {K : Type} [Field K] (φ : ZMod 3 →+* K)

lemma map_pow' (A : Matrix (Fin 7) (Fin 7) (ZMod 3)) (k : ℕ) :
    (A ^ k).map φ = (A.map φ) ^ k := by
  rw [← RingHom.mapMatrix_apply, map_pow, RingHom.mapMatrix_apply]

lemma map_mul' (A B : Matrix (Fin 7) (Fin 7) (ZMod 3)) :
    (A * B).map φ = A.map φ * B.map φ := by
  rw [← RingHom.mapMatrix_apply, map_mul, RingHom.mapMatrix_apply, RingHom.mapMatrix_apply]

lemma map_one' : (1 : Matrix (Fin 7) (Fin 7) (ZMod 3)).map φ = 1 := by
  rw [← RingHom.mapMatrix_apply, map_one]

lemma map_eq_one {A : Matrix (Fin 7) (Fin 7) (ZMod 3)} (h : A = 1) : A.map φ = 1 := by
  rw [h, map_one']

lemma Q_mul_Qinv :
    (Matrix.of fun a (i : Fin 7) => (Fz ^ (i : ℕ)) a 1) * Qinvz = 1 := by decide +kernel

lemma Fpow_mul_W : ∀ i : Fin 7, Fz ^ (i : ℕ) * Wz = Bz i := by decide +kernel

lemma N_mul_N : Nz * Nz = 1 := by decide +kernel

lemma NL_eq : Nz.map φ = NL := by
  ext a b
  fin_cases a <;> fin_cases b <;> simp [Nz, NL]

/-- `f` is cyclic: a matrix commuting with `f` is a polynomial in `f`. -/
theorem eq_sum_of_comm (C : Matrix (Fin 7) (Fin 7) K) (hc : C * Fz.map φ = Fz.map φ * C) :
    C = ∑ i : Fin 7, (Qinvz.map φ *ᵥ fun b => C b 1) i • (Fz.map φ) ^ (i : ℕ) := by
  set F := Fz.map φ
  set Q : Matrix (Fin 7) (Fin 7) K := Matrix.of fun a (i : Fin 7) => (F ^ (i : ℕ)) a 1 with hQdef
  have hQ : Q * Qinvz.map φ = 1 := by
    have : Q = (Matrix.of fun a (i : Fin 7) => (Fz ^ (i : ℕ)) a 1).map φ := by
      ext a i
      rw [hQdef, Matrix.of_apply, Matrix.map_apply, Matrix.of_apply, ← map_pow', Matrix.map_apply]
    rw [this, ← map_mul', Q_mul_Qinv, map_one']
  set t := Qinvz.map φ *ᵥ fun b => C b 1 with htdef
  set P := ∑ i : Fin 7, t i • F ^ (i : ℕ) with hPdef
  have hcol : ∀ b, C b 1 = P b 1 := by
    intro b
    have h1 : Q *ᵥ t = fun b => C b 1 := by
      rw [htdef, Matrix.mulVec_mulVec, hQ, Matrix.one_mulVec]
    rw [← congrFun h1 b]
    simp only [Matrix.mulVec, dotProduct, Q, Matrix.of_apply, P, Matrix.sum_apply,
      Matrix.smul_apply, smul_eq_mul]
    exact Finset.sum_congr rfl fun i _ => mul_comm _ _
  have hFC : ∀ k : ℕ, C * F ^ k = F ^ k * C := fun k =>
    ((Commute.pow_right (show Commute C F from hc) k)).eq
  have hFP : ∀ k : ℕ, P * F ^ k = F ^ k * P := by
    intro k
    rw [hPdef, Finset.sum_mul, Finset.mul_sum]
    refine Finset.sum_congr rfl fun i _ => ?_
    rw [Matrix.smul_mul, Matrix.mul_smul, ← pow_add, ← pow_add, add_comm]
  have hCQ : C * Q = P * Q := by
    ext a i
    have e1 : ∀ X : Matrix (Fin 7) (Fin 7) K, (X * Q) a i = (X * F ^ (i : ℕ)) a 1 := by
      intro X; simp [Matrix.mul_apply, Q]
    rw [e1, e1, hFC, hFP, Matrix.mul_apply, Matrix.mul_apply]
    exact Finset.sum_congr rfl fun b _ => by rw [hcol]
  calc C = C * Q * Qinvz.map φ := by rw [mul_assoc, hQ, mul_one]
    _ = P := by rw [hCQ, mul_assoc, hQ, mul_one]

set_option maxHeartbeats 4000000 in
/-- `(∑ tᵢ fⁱ) w = SmL t`. -/
lemma sum_mul_W (t : Fin 7 → K) :
    (∑ i : Fin 7, t i • (Fz.map φ) ^ (i : ℕ)) * Wz.map φ = SmL t := by
  have h : ∀ i : Fin 7, (Fz.map φ) ^ (i : ℕ) * Wz.map φ = (Bz i).map φ := by
    intro i; rw [← map_pow', ← map_mul', Fpow_mul_W]
  rw [Finset.sum_mul]
  simp_rw [Matrix.smul_mul, h]
  ext a b
  simp only [Matrix.sum_apply, Matrix.smul_apply, smul_eq_mul, Fin.sum_univ_seven, Matrix.map_apply]
  fin_cases a <;> fin_cases b <;>
    simp only [SmL, Bz, Matrix.of_apply, Matrix.cons_val, Fin.isValue, Fin.zero_eta, Fin.mk_one,
      Fin.reduceFinMk, map_neg, map_one, map_zero] <;> ring

set_option maxHeartbeats 4000000 in
lemma NSN_eq (t : Fin 7 → K) : NL * SmL t * NL = NSNL t := by
  ext a b
  simp only [Matrix.mul_apply, Fin.sum_univ_seven]
  fin_cases a <;> fin_cases b <;>
    simp only [NL, SmL, NSNL, Matrix.of_apply, Matrix.cons_val, Fin.isValue, Fin.zero_eta,
      Fin.mk_one, Fin.reduceFinMk] <;> ring

/-- **Key Lemma** (form-free with `S² = 1`): `C f = f C`, `(Cw)² = 1`,
`(nCw)³ = 1` ⇒ `C = f²`. -/
theorem key_matrix (C : Matrix (Fin 7) (Fin 7) K) (hc : C * Fz.map φ = Fz.map φ * C)
    (h2 : (C * Wz.map φ) * (C * Wz.map φ) = 1)
    (h3 : (Nz.map φ * (C * Wz.map φ)) ^ 3 = 1) : C = (Fz ^ 2).map φ := by
  have hC := eq_sum_of_comm φ C hc
  set t := Qinvz.map φ *ᵥ fun b => C b 1
  have hS : C * Wz.map φ = SmL t := by rw [hC]; exact sum_mul_W φ t
  rw [hS] at h2 h3
  have hNN : NL * NL = (1 : Matrix (Fin 7) (Fin 7) K) := by
    rw [← NL_eq φ, ← map_mul', N_mul_N, map_one']
  rw [NL_eq φ] at h3
  set S := SmL t
  -- `nSnS = Sn`
  have hX : NL * S * (S * NL) = 1 := by
    rw [mul_assoc, ← mul_assoc S, h2, one_mul, hNN]
  have h3' : NSNL t * S = S * NL := by
    rw [← NSN_eq]
    calc NL * S * NL * S = (NL * S) * (NL * S) * (NL * S * (S * NL)) := by
          rw [hX, mul_one]; simp only [mul_assoc]
      _ = (NL * S) ^ 3 * (S * NL) := by rw [pow_succ, pow_succ, pow_one]; simp only [mul_assoc]
      _ = S * NL := by rw [h3, one_mul]
  have h3K : (3 : K) = 0 := by
    rw [← map_ofNat φ 3, show (3 : ZMod 3) = 0 from rfl, map_zero]
  obtain ⟨t0, t1, t2, t3, t4, t5, t6⟩ := poly_part h3K t h2 h3'
  rw [hC, Fin.sum_univ_seven, map_pow']
  simp [t0, t1, t2, t3, t4, t5, t6]

end Key

end CDCompact.ReeKleidman.L28
