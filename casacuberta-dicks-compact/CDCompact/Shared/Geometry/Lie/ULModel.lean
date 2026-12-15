/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.UnitaryLie

/-!
# The model space of the Lie group `UL m`

* `ULModel m`: the model space of `UL m` (the Lie algebra of the unitary subgroup of `GL_m(ℂ)`),
  and `ULI m = 𝓘(ℝ, ULModel m)`;
* `finrank_ULModel`: `dim_ℝ 𝔲(m) = m²`.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact

noncomputable section

open Module

/-- The model with corners of `UL m`. -/
abbrev ULModel (m : ℕ) : Type :=
  ClosedSubgroup.Model 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (ULsub m)

/-- The model with corners `𝓘(ℝ, ULModel m)`. -/
abbrev ULI (m : ℕ) : ModelWithCorners ℝ (ULModel m) (ULModel m) := 𝓘(ℝ, ULModel m)

/-! ### The model space of `UL m` -/

section ModelDim

attribute [local instance 100] LieRing.ofAssociativeRing

/-- `dim_ℝ 𝔲(m) = m²`: the model space of `UL m` is the Lie algebra of the unitary subgroup, i.e. the
skew-Hermitian matrices. -/
theorem finrank_ULModel (m : ℕ) : finrank ℝ (ULModel m) = m ^ 2 := by
  rw [← finrank_skewAdjoint m]
  let e := (TauCeti.Lie.unitsLieAlgebraLieEquiv (R := Matrix (Fin m) (Fin m) ℂ)).toLinearEquiv
  have hmap : (ClosedSubgroup.lieSub 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (ULsub m)).map
      (e : _ →ₗ[ℝ] Matrix (Fin m) (Fin m) ℂ) = skewAdjoint.submodule ℝ _ := by
    ext x
    rw [Submodule.mem_map_equiv]
    exact TauCeti.Lie.unitsLieAlgebraLieEquiv_symm_mem_lieSubalgebraOfSubgroup_iff_mem_skewAdjoint x
  rw [← hmap]
  exact (LinearEquiv.finrank_map_eq e _).symm

end ModelDim

end

end CDCompact
