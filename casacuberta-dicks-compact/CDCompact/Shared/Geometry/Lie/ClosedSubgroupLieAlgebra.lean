/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.ClosedSubgroupLie
import CDCompact.Shared.Geometry.Lie.LieCalculus
import TauCeti.Geometry.Lie.Exponential.Derivative.Basic
import TauCeti.Geometry.Lie.Functor
import TauCeti.Geometry.Lie.Subgroup.Immersion
import TauCeti.Geometry.Lie.Subgroup.Embedded

/-!
# The Lie algebra of a closed subgroup inside that of the ambient group

Let `K` be a closed subgroup of a Lie group `G`, with the Lie group structure of
`CDCompact.ClosedSubgroup`. Then

* `injective_dM_subtypeVal`: the differential at `1` of the inclusion `K → G` is injective;
* `mem_range_dM_of_exp_mem`: if the one-parameter subgroup `t ↦ exp(tX)` lies in `K`, then `X` is in
  the image of that differential;
* `ContMDiffMonoidMorphism.map_mulInvariantExp`: a smooth homomorphism `φ` intertwines the
  exponentials, `φ(exp X) = exp(d₁φ X)`.
-/

open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

open TauCeti TauCeti.Lie

section

variable {E H G : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G] [T2Space G]

/-- Naturality of the exponential: a smooth homomorphism `φ` satisfies
`φ(exp X) = exp(d₁φ X)`. -/
theorem ContMDiffMonoidMorphism.map_mulInvariantExp {E' H' G' : Type} [NormedAddCommGroup E']
    [NormedSpace ℝ E'] [FiniteDimensional ℝ E'] [TopologicalSpace H']
    {I' : ModelWithCorners ℝ E' H'} [TopologicalSpace G'] [ChartedSpace H' G'] [Group G']
    [LieGroup I' ∞ G'] [T2Space G'] (φ : ContMDiffMonoidMorphism I I' ∞ G G') (X : E) :
    φ (mulInvariantExp (I := I) (G := G) X) =
      mulInvariantExp (I := I') (G := G') (mfderiv I I' φ 1 X) := by
  let ι := leftInvariantDerivationEquivGroupLieAlgebra (I := I) (G := G)
    BoundarylessManifold.isInteriorPoint
  let D := ι.symm X
  have h1 := map_lieExp φ D
  dsimp only at h1
  have hD : lieExp D = mulInvariantExp (I := I) (G := G) X := by
    rw [lieExp_eq_mulInvariantExp]
    show mulInvariantExp (ι D) = _
    rw [show ι D = X from ι.apply_symm_apply X]
  rw [hD] at h1
  rw [h1, lieExp_eq_mulInvariantExp]
  congr 1
  have h2 := leftInvariantDerivationLieEquivGroupLieAlgebra_lieMap (I := I) (I' := I') φ D
  rw [leftInvariantDerivationLieEquivGroupLieAlgebra_apply,
    leftInvariantDerivationLieEquivGroupLieAlgebra_apply] at h2
  rw [h2]
  congr 1
  exact ι.apply_symm_apply X

end

namespace CDCompact

open TauCeti TauCeti.Lie

variable {E H G : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  [TopologicalSpace G] [ChartedSpace H G] [Group G] [LieGroup I ∞ G] [T2Space G]

/-- The differential of the inclusion of a closed subgroup is injective. -/
theorem injective_dM_subtypeVal (K : Subgroup G) (hK : IsClosed (K : Set G)) :
    letI := ClosedSubgroup.chartedSpace I hK
    Function.Injective (dM 𝓘(ℝ, ClosedSubgroup.Model I K) I (fun x : K => (x : G)) 1) := by
  letI := ClosedSubgroup.chartedSpace I hK
  letI : ContinuousMul G := continuousMul_of_contMDiffMul I ∞
  have hs := ClosedSubgroup.sliceChart_spec I hK
  let d : TauCeti.Lie.EmbeddedLieSubgroupData I K (ClosedSubgroup.Model I K) :=
    { chartedSpace := ClosedSubgroup.chartedSpace I hK
      lieGroup := ClosedSubgroup.lieGroup I hK
      contMDiff_subtypeVal := ClosedSubgroup.contMDiff_subtypeVal I hK
      isDiffImmersionAt_subtypeVal := fun k =>
        Subgroup.isDiffImmersionAt_subtypeVal_chartedSpaceOfIsSliceChart K
          (ClosedSubgroup.sliceChart I hK) hs.2.2.1 hs.2.1 hs.2.2.2.1 hs.2.2.2.2 (by simp) k }
  exact d.injective_mfderiv_subtypeVal 1

/-- If the one-parameter subgroup `t ↦ exp(tX)` stays in a closed subgroup `K`, then `X` is in the
image of the differential at `1` of the inclusion `K → G`. -/
theorem mem_range_dM_of_exp_mem (K : Subgroup G) (hK : IsClosed (K : Set G)) (X : E)
    (hmem : ∀ t : ℝ, mulInvariantExp (I := I) (G := G) (t • X) ∈ K) :
    letI := ClosedSubgroup.chartedSpace I hK
    X ∈ Set.range (dM 𝓘(ℝ, ClosedSubgroup.Model I K) I (fun x : K => (x : G)) 1) := by
  letI := ClosedSubgroup.chartedSpace I hK
  have hval : ContMDiff 𝓘(ℝ, ClosedSubgroup.Model I K) I ∞ (fun x : K => (x : G)) :=
    ClosedSubgroup.contMDiff_subtypeVal I hK
  have hvd : MDifferentiableAt 𝓘(ℝ, ClosedSubgroup.Model I K) I (fun x : K => (x : G)) 1 :=
    (hval.mdifferentiable (by simp)) 1
  let γ : ℝ → G := fun t => mulInvariantExp (I := I) (G := G) (t • X)
  let c : ℝ → K := fun t => ⟨γ t, hmem t⟩
  have hsm : ContMDiff 𝓘(ℝ, ℝ) I ∞ γ := by
    haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
    exact contMDiff_mulInvariantExp_smul (I := I) (G := G) X
  have hc : ContMDiff 𝓘(ℝ, ℝ) 𝓘(ℝ, ClosedSubgroup.Model I K) ∞ c :=
    (ClosedSubgroup.contMDiff_iff I hK c).2 hsm
  have h0 : c 0 = 1 := Subtype.ext (by
    show γ 0 = 1
    simp only [γ, zero_smul]
    exact mulInvariantExp_zero)
  have hγ : HasMFDerivAt 𝓘(ℝ, ℝ) I γ 0 ((1 : ℝ →L[ℝ] ℝ).smulRight X) :=
    hasMFDerivAt_mulInvariantExp_smul_zero (I := I) (G := G) X
  have hcd : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ClosedSubgroup.Model I K) c 0 :=
    (hc.mdifferentiable (by simp)) 0
  have hvd0 : MDifferentiableAt 𝓘(ℝ, ClosedSubgroup.Model I K) I (fun x : K => (x : G)) (c 0) := by
    rw [h0]; exact hvd
  have hcomp := mfderiv_comp (0 : ℝ) hvd0 hcd
  refine ⟨dM 𝓘(ℝ, ℝ) 𝓘(ℝ, ClosedSubgroup.Model I K) c 0 1, ?_⟩
  have e : ((fun x : K => (x : G)) ∘ c) = γ := rfl
  rw [e, hγ.mfderiv] at hcomp
  rw [h0] at hcomp
  exact (congrArg (fun L => L (1 : ℝ)) hcomp).symm.trans (one_smul ℝ X)

end CDCompact
