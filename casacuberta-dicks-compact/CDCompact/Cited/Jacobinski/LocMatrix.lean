/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.Algebra.Matrix.BaseChange

/-!
# Jacobinski: completion of a matrix algebra

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

`locMatrix v : 𝒪_v ⊗[ℤ] Matrix n n B ≃+* Matrix n n (𝒪_v ⊗[ℤ] B)`, entrywise, where
`𝒪_v = v.adicCompletionIntegers ℚ`. It is TauCeti's `matrixCoeffBaseChangeAlgEquiv` over `ℤ`.
-/

open scoped TensorProduct
open IsDedekindDomain

noncomputable section

namespace CDCompact.Jacobinski

/-- Completing a matrix algebra at `v` is entrywise completion. -/
def locMatrix (v : HeightOneSpectrum ℤ) {B : Type*} [Ring B] [Algebra ℚ B]
    {n : Type*} [Fintype n] [DecidableEq n] :
    v.adicCompletionIntegers ℚ ⊗[ℤ] Matrix n n B ≃+* Matrix n n (v.adicCompletionIntegers ℚ ⊗[ℤ] B) :=
  (TauCeti.Algebra.matrixCoeffBaseChangeAlgEquiv ℤ (v.adicCompletionIntegers ℚ) n B).toRingEquiv

@[simp]
theorem locMatrix_tmul_apply (v : HeightOneSpectrum ℤ) {B : Type*} [Ring B] [Algebra ℚ B]
    {n : Type*} [Fintype n] [DecidableEq n] (s : v.adicCompletionIntegers ℚ) (M : Matrix n n B)
    (i j : n) : locMatrix v (s ⊗ₜ M) i j = s ⊗ₜ[ℤ] M i j :=
  TauCeti.Algebra.matrixCoeffBaseChangeAlgEquiv_tmul_apply _ _ _ _ _ _ _ _

/-- On the image of `B`, `locMatrix` is entrywise `includeRight`. -/
@[simp]
theorem locMatrix_one_tmul (v : HeightOneSpectrum ℤ) {B : Type*} [Ring B] [Algebra ℚ B]
    {n : Type*} [Fintype n] [DecidableEq n] (M : Matrix n n B) :
    locMatrix v ((1 : v.adicCompletionIntegers ℚ) ⊗ₜ M) =
      M.map (Algebra.TensorProduct.includeRight : B →ₐ[ℤ] v.adicCompletionIntegers ℚ ⊗[ℤ] B) := by
  ext i j
  simp

end CDCompact.Jacobinski
