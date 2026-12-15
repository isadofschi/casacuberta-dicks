/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Basic
import CDCompact.Shared.Geometry.Lie.LieAlgCentralizer
import CDCompact.Shared.Geometry.Lie.CentralizerUnitary

/-!
# Centralizers of representations ([SC25, §7]): definitions

The dimension of a centralizer `C_𝔾(ρ₀(H))` and the complex commutant of a matrix representation.

| [SC25] | theorem | shape |
|---|---|---|
| Lemma 7.5 + Rem. 7.4 | `dimCommutant` (`CD/Lie/DimCommutant.lean`) | complex commutant |

## Source

[SC25, §7]: the dimension of a centralizer and the complex commutant (Lemma 7.5, Rem. 7.4). These
definitions are used for both [SC25, Theorem B] and [PSC25, Props. 4.2, 7.1, 7.2].
-/

open scoped Manifold ContDiff
open MulAction

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace CDCompact.Comb

noncomputable section

variable {G : Type} [Group G]

/-- The dimension of the centralizer `C_𝔾(ρ₀(H))`, as the dimension of its Lie algebra (the model
space of the closed subgroup, `ClosedSubgroup.Model`). -/
def dimCent {E H 𝔾 : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
    [TopologicalSpace H] (I : ModelWithCorners ℝ E H) [TopologicalSpace 𝔾] [ChartedSpace H 𝔾]
    [Group 𝔾] [LieGroup I ∞ 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾) (L : Subgroup G) : ℕ :=
  Module.finrank ℝ (ClosedSubgroup.Model I (Subgroup.centralizer (ρ₀ '' (L : Set G))))

/-- The complex commutant `{A | A ρ(g) = ρ(g) A for all g}` of a matrix representation. -/
def commutant {n : ℕ} (ρ : G →* U n) : Submodule ℂ (Matrix (Fin n) (Fin n) ℂ) :=
  ⨅ g : G, LinearMap.ker (LinearMap.mulRight ℂ (ρ g : Matrix (Fin n) (Fin n) ℂ) -
    LinearMap.mulLeft ℂ (ρ g : Matrix (Fin n) (Fin n) ℂ))

end

end CDCompact.Comb
