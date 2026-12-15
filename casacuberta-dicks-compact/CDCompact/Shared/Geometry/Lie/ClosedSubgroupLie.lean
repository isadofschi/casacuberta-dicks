/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.Geometry.Lie.Subgroup.Atlas
import TauCeti.Geometry.Lie.Subgroup.LieGroup
import TauCeti.Geometry.Lie.Subgroup.Manifold

/-!
# Closed subgroups of Lie groups as Lie groups

Cartan's closed-subgroup theorem in TauCeti (`TauCeti.Lie.exists_isSliceChart_of_isClosed_subgroup`)
gives, for a closed subgroup `K` of a finite-dimensional real Lie group `G`, a slice chart at the
identity with tangential factor the Lie algebra `𝔨 = lieSubalgebraOfSubgroup K`. This file fixes
one such chart (by choice) and packages the resulting structure on `K`:

* `CDCompact.ClosedSubgroup.chartedSpace`: charts on `K` modelled on `𝔨`;
* `isManifold`, `lieGroup`: they form a smooth atlas and `K` is a Lie group;
* `contMDiff_subtypeVal`: the inclusion `K → G` is smooth;
* `contMDiff_iff`: a map into `K` is smooth exactly when its composite with the inclusion is.

These are definitions, not instances, because they depend on the closedness proof; consumers
install them as instances on specific subgroups (the centralizers of the moduli).
-/

open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace CDCompact.ClosedSubgroup

variable {E H G : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G] [T2Space G]

/-- The Lie algebra of a finite-dimensional real Lie group is finite-dimensional. -/
instance instFiniteDimensionalLeftInvariantDerivation :
    FiniteDimensional ℝ (LeftInvariantDerivation I G) :=
  finiteDimensional_leftInvariantDerivation BoundarylessManifold.isInteriorPoint

variable (I)

/-- The Lie algebra `𝔨 ⊆ 𝔤` of a closed subgroup, as a submodule. -/
noncomputable abbrev lieSub (K : Subgroup G) : Submodule ℝ (LeftInvariantDerivation I G) :=
  (TauCeti.Lie.lieSubalgebraOfSubgroup (I := I) K).toSubmodule

/-- The model space of a closed subgroup: its Lie algebra `𝔨 ⊆ 𝔤`. -/
abbrev Model (K : Subgroup G) : Type := lieSub I K

variable {K : Subgroup G} (hK : IsClosed (K : Set G))

/-- The chosen complement of `𝔨`. -/
noncomputable def compl : Submodule ℝ (LeftInvariantDerivation I G) :=
  (TauCeti.Lie.exists_isSliceChart_of_isClosed_subgroup (I := I) hK).choose

/-- The chosen slice chart at the identity. -/
noncomputable def sliceChart : OpenPartialHomeomorph G (Model I K × compl I hK) :=
  (TauCeti.Lie.exists_isSliceChart_of_isClosed_subgroup (I := I) hK).choose_spec.choose

lemma sliceChart_spec :
    IsCompl (lieSub I K) (compl I hK) ∧ (1 : G) ∈ (sliceChart I hK).source ∧
      TauCeti.IsSliceChart (sliceChart I hK)
        ((Set.univ : Set (Model I K)) ×ˢ ({0} : Set (compl I hK))) (K : Set G) ∧
      ContMDiffOn I 𝓘(ℝ, Model I K × compl I hK) ∞ (sliceChart I hK) (sliceChart I hK).source ∧
      ContMDiffOn 𝓘(ℝ, Model I K × compl I hK) I ∞ (sliceChart I hK).symm
        (sliceChart I hK).target :=
  (TauCeti.Lie.exists_isSliceChart_of_isClosed_subgroup (I := I) hK).choose_spec.choose_spec

/-- **The charts of a closed subgroup**, translated from the chosen slice chart. -/
noncomputable abbrev chartedSpace : ChartedSpace (Model I K) K :=
  letI : ContinuousMul G := continuousMul_of_contMDiffMul I ∞
  Subgroup.chartedSpaceOfIsSliceChart K (sliceChart I hK) (sliceChart_spec I hK).2.2.1
    (sliceChart_spec I hK).2.1

theorem isManifold :
    letI := chartedSpace I hK
    IsManifold 𝓘(ℝ, Model I K) ∞ K :=
  Subgroup.isManifold_chartedSpaceOfIsSliceChart K (sliceChart I hK)
    (sliceChart_spec I hK).2.2.1 (sliceChart_spec I hK).2.1 (sliceChart_spec I hK).2.2.2.1
    (sliceChart_spec I hK).2.2.2.2

/-- **Cartan**: a closed subgroup is a Lie group. -/
theorem lieGroup :
    letI := chartedSpace I hK
    LieGroup 𝓘(ℝ, Model I K) ∞ K :=
  Subgroup.lieGroup_chartedSpaceOfIsSliceChart K (sliceChart I hK)
    (sliceChart_spec I hK).2.2.1 (sliceChart_spec I hK).2.1 (sliceChart_spec I hK).2.2.2.1
    (sliceChart_spec I hK).2.2.2.2

theorem contMDiff_subtypeVal :
    letI := chartedSpace I hK
    ContMDiff 𝓘(ℝ, Model I K) I ∞ (fun x : K => (x : G)) :=
  Subgroup.contMDiff_subtypeVal_chartedSpaceOfIsSliceChart K (sliceChart I hK)
    (sliceChart_spec I hK).2.2.1 (sliceChart_spec I hK).2.1 (sliceChart_spec I hK).2.2.2.2

/-- A map into a closed subgroup is smooth exactly when its composite with the inclusion is. -/
theorem contMDiff_iff {E₀ H₀ M : Type*} [NormedAddCommGroup E₀] [NormedSpace ℝ E₀]
    [TopologicalSpace H₀] {J : ModelWithCorners ℝ E₀ H₀} [TopologicalSpace M] [ChartedSpace H₀ M]
    (f : M → K) :
    letI := chartedSpace I hK
    ContMDiff J 𝓘(ℝ, Model I K) ∞ f ↔ ContMDiff J I ∞ ((fun x : K => (x : G)) ∘ f) :=
  Subgroup.contMDiff_iff_comp_subtypeVal_chartedSpaceOfIsSliceChart K (sliceChart I hK)
    (sliceChart_spec I hK).2.2.1 (sliceChart_spec I hK).2.1 (sliceChart_spec I hK).2.2.2.1
    (sliceChart_spec I hK).2.2.2.2 f

end CDCompact.ClosedSubgroup
