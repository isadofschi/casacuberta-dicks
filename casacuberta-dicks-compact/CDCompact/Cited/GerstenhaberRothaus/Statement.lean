/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.GroupTheory.Coprod.Basic
import Mathlib.GroupTheory.FreeGroup.Basic
import Mathlib.LinearAlgebra.Matrix.Determinant.Basic

/-!
# Gerstenhaber–Rothaus for `U(m)`: words

The exponent sum `exponentSum` and the evaluation `evalWord` of words of `U(m) ∗ F(n)`, used in
the statement of Gerstenhaber–Rothaus for `U(m)`, the theorem
`gerstenhaberRothausU` in `Cited/GerstenhaberRothaus/Main.lean`.
-/

namespace CDCompact

/-- The exponent sum of the free generator `j` in a word of `U(m) ∗ F(n)`. -/
noncomputable def exponentSum {m n : ℕ} (w : Monoid.Coprod (U m) (FreeGroup (Fin n)))
    (j : Fin n) : ℤ :=
  (Multiplicative.toAdd (Monoid.Coprod.lift (1 : U m →* Multiplicative (Fin n → ℤ))
    (FreeGroup.lift fun i => Multiplicative.ofAdd (Pi.single i (1 : ℤ))) w)) j

/-- Evaluate a word of `U(m) ∗ F(n)` at `x : Fin n → U(m)`. -/
def evalWord {m n : ℕ} (x : Fin n → U m) : Monoid.Coprod (U m) (FreeGroup (Fin n)) →* U m :=
  Monoid.Coprod.lift (MonoidHom.id _) (FreeGroup.lift x)

end CDCompact
