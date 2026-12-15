/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.LinearAlgebra.Matrix.GeneralLinearGroup.Elementary
import TauCeti.RingTheory.IntegralOrder.Ideles.Basic

/-!
# Jacobinski: the statement `ElemCancel`

Provenance (`Cited/Jacobinski/`). The modules here prove a special case of [Jac, Thm. 4.1]
(H. Jacobinski, *Genera and decompositions of lattices over orders*, Acta Math. 121 (1968)):
rank-one cancellation of locally free (in particular stably free) lattices over a `ℤ`-order in a
finite-dimensional `ℚ`-algebra with no noncommutative `1 × 1` division-algebra block (such
algebras satisfy the Eichler condition). The proof formalized is an idelic argument in the style of
Fröhlich and Swan, not Jacobinski's genus-theoretic one.

Only the definition, so that `Assembly.lean` can import it independently of the
K₁ reduction `CDCompact.Jacobinski.rankOneCancel_of_elemCancel` (`ElemCancel.lean`).
-/

open scoped TensorProduct RestrictedProduct
open IsDedekindDomain TauCeti.OrderIdeles

namespace CDCompact.Jacobinski

/-- **Elementary cancellation**. If a finite idele `β` of `Λ` has
`diag(β_v, 1, …, 1) ∈ E_{k+1}(𝒪_v ⊗[ℤ] B)` at every finite place `v` (for one fixed `k`), then
`β = principal(b) · u` with `u` a unit idele. The local hypothesis has the form consumed by `Blocks.lean`
(`CDCompact.Jacobinski.locMatrix_blockProj_mem_elementarySubgroup`, with `k₀ = 0`). -/
def ElemCancel {B : Type*} [Ring B] [Algebra ℚ B] (Λ : Subalgebra ℤ B)
    (hΛ : Submodule.span ℚ (Λ : Set B) = ⊤) : Prop :=
  ∀ (β : FiniteIdeles ℚ Λ) (k : ℕ),
    (∀ v : HeightOneSpectrum ℤ,
      ∃ g ∈ TauCeti.elementarySubgroup (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B),
        (g : Matrix (Fin (k + 1)) (Fin (k + 1)) (v.adicCompletionIntegers ℚ ⊗[ℤ] B)) =
          Matrix.diagonal (Pi.mulSingle 0 (β v : v.adicCompletionIntegers ℚ ⊗[ℤ] B))) →
    ∃ (b : Bˣ) (u : FiniteIdeles ℚ Λ), u ∈ unitIdeles ℚ Λ ∧ β = principal ℚ Λ hΛ b * u

end CDCompact.Jacobinski
