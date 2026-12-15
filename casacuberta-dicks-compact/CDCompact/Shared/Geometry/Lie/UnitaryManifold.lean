/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.ULModel
import CDCompact.Shared.Geometry.Lie.PiLieGroup
import TauCeti.Geometry.Manifold.Algebra.LieGroup

/-!
# `U(m)` and its powers as Lie groups

`U m = Matrix.unitaryGroup (Fin m) ℂ` gets charts pulled back along the continuous multiplicative
equivalence `ULmulHomeo m : U m ≃ₜ* UL m`, making it a Lie group modelled on `ULModel m`
(`ULieGroup`); `Fin n → U m` is then a manifold modelled on `UPiModel n m = Fin n → ULModel m`
(`UPiIsManifold`). The charts are scoped instances in `CDCompact.UInst`.
-/

open scoped Manifold ContDiff Matrix

namespace CDCompact

attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField
open scoped Matrix.Norms.Operator

/-- The continuous multiplicative equivalence `U m ≃ₜ* UL m`. -/
def ULmulHomeo (m : ℕ) : U m ≃ₜ* UL m :=
  { ULEquiv m with
    continuous_toFun := continuous_ULEquiv m
    continuous_invFun := continuous_ULEquiv_symm m }

/-- Charts on `U m`, pulled back from `UL m`. -/
noncomputable def UChartedSpace (m : ℕ) : ChartedSpace (ULModel m) (U m) :=
  letI := ULChartedSpace m
  (ULmulHomeo m).toHomeomorph.pullbackChartedSpace (H := ULModel m)

theorem ULieGroup (m : ℕ) :
    letI := UChartedSpace m
    LieGroup (ULI m) ∞ (U m) := by
  letI := ULChartedSpace m
  haveI := ULLieGroup m
  exact (ULmulHomeo m).lieGroup_pullbackChartedSpace

noncomputable section
namespace UInst
scoped instance instNACG (m : ℕ) : NormedAddCommGroup (ULModel m) := inferInstance
scoped instance instNS (m : ℕ) : NormedSpace ℝ (ULModel m) := inferInstance
scoped instance instFD (m : ℕ) : FiniteDimensional ℝ (ULModel m) := inferInstance
scoped instance instTS (m : ℕ) : TopologicalSpace (ULModel m) := inferInstance
scoped instance instACG (m : ℕ) : AddCommGroup (ULModel m) := inferInstance
scoped instance instMod (m : ℕ) : Module ℝ (ULModel m) := inferInstance
scoped instance instSNACG (m : ℕ) : SeminormedAddCommGroup (ULModel m) := inferInstance
scoped instance instUCS (m : ℕ) : ChartedSpace (ULModel m) (U m) := UChartedSpace m
end UInst
open scoped UInst

/-- The model of `Fin n → U m`. -/
abbrev UPiModel (n m : ℕ) : Type := Fin n → ULModel m

example (n m : ℕ) : ChartedSpace (ModelPi fun _ : Fin n => ULModel m) (Fin n → U m) := inferInstance
example (n m : ℕ) : ChartedSpace (UPiModel n m) (Fin n → U m) := piChartedSpace _ _
example (n m : ℕ) : NormedAddCommGroup (UPiModel n m) := inferInstance
example (n m : ℕ) : NormedSpace ℝ (UPiModel n m) := inferInstance
example (n m : ℕ) : FiniteDimensional ℝ (UPiModel n m) := inferInstance
example (n m : ℕ) : Module.finrank ℝ (UPiModel n m) = n * m ^ 2 := by
  rw [Module.finrank_pi_fintype]
  simp [finrank_ULModel]
/-- Charts on `Fin n → U m`, modelled on `Fin n → ULModel m`. -/
def UPiChartedSpace (n m : ℕ) : ChartedSpace (UPiModel n m) (Fin n → U m) := piChartedSpace _ _

namespace UInst
scoped instance instUPiCS (n m : ℕ) : ChartedSpace (UPiModel n m) (Fin n → U m) :=
  UPiChartedSpace n m
end UInst

theorem UPiIsManifold (n m : ℕ) :
    IsManifold (ModelWithCorners.pi fun _ : Fin n => ULI m) ∞ (Fin n → U m) := by
  haveI := ULieGroup m
  infer_instance

end

end CDCompact
