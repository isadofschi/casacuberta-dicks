/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.UnitaryLie
import CDCompact.Shared.Geometry.Lie.CentralizerUnitary
import CDCompact.Shared.AlgebraicTopology.ExternalTopology

/-!
# Basic Lie theory for `U(m)`: `lieBasicsU`

Compactness is TauCeti's; path connectedness is the centralizer of `∅` in
`centralizersPathConnectedU`; the dimension count is `finrank_skewAdjoint`.
-/

namespace CDCompact

instance pathConnectedSpace_U (m : ℕ) : PathConnectedSpace (U m) := by
  have h := centralizersPathConnectedU m (∅ : Set (U m))
  rw [Set.centralizer_empty] at h
  exact pathConnectedSpace_iff_univ.mpr h

/-- **Basic Lie theory for `U(m)`** ([Lee, Problem 7-2], the
`U(m)` clause): `U(m)` is compact and path connected, and its Lie algebra `𝔲(m)` of skew-Hermitian
matrices has real dimension `m²`. (That `U(m)` is a Lie group is
`TauCeti.Lie.isEmbeddedLieSubgroup_unitarySubgroup`.) -/
theorem lieBasicsU :
    ∀ m : ℕ, CompactSpace (U m) ∧ PathConnectedSpace (U m) ∧
      Module.finrank ℝ (skewAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) ℂ)) = m ^ 2 :=
  fun m => ⟨inferInstance, inferInstance, finrank_skewAdjoint m⟩

instance pathConnectedSpace_UL (m : ℕ) : PathConnectedSpace (UL m) :=
  (ULHomeo m).surjective.pathConnectedSpace (ULHomeo m).continuous

end CDCompact
