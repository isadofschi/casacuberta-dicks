/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Jacobinski: shared definitions

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

`NoDivisionComponent B`: `B` is a product of matrix algebras `M_{dᵢ}(Dᵢ)` over f.d. ℚ-division
algebras (or any f.d. ℚ-algebras) where each block has `dᵢ ≥ 2` or a commutative `Dᵢ`. For these
algebras, rank-one locally free cancellation follows from `E_n`-strong approximation alone.
-/

namespace CDCompact.Jacobinski

/-- Every block has size `≥ 2` or is commutative. -/
def NoDivisionComponent (B : Type*) [Ring B] [Algebra ℚ B] : Prop :=
  ∃ (m : ℕ) (D : Fin m → Type) (d : Fin m → ℕ) (_ : ∀ i, Ring (D i))
    (_ : ∀ i, Algebra ℚ (D i)), (∀ i, FiniteDimensional ℚ (D i)) ∧
    (∀ i, 2 ≤ d i ∨ ∀ x y : D i, x * y = y * x) ∧
    Nonempty (B ≃ₐ[ℚ] Π i, Matrix (Fin (d i)) (Fin (d i)) (D i))

end CDCompact.Jacobinski
