/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.ClosedSubgroupLie
import TauCeti.Geometry.Lie.Subgroup.Unitary.Basic
import TauCeti.Geometry.Lie.Subgroup.Unitary.Matrix
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import Mathlib.LinearAlgebra.Complex.FiniteDimensional
import TauCeti.Topology.Algebra.UnitaryGroup

/-!
# `U(m)` as a Lie group

`UL m` is the unitary subgroup of the Lie group `GL_m(ℂ)`; it is closed, so a Lie group by
`ClosedSubgroup` (Cartan). `ULEquiv : U m ≃* UL m` identifies it with `Matrix.unitaryGroup`.
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact

/-- The general linear group `GL_m(ℂ)`, a Lie group. -/
abbrev GLm (m : ℕ) : Type := (Matrix (Fin m) (Fin m) ℂ)ˣ

/-- The unitary subgroup of `GL_m(ℂ)`. -/
abbrev ULsub (m : ℕ) : Subgroup (GLm m) := unitarySubgroup (GLm m)

/-- `U(m)` as a subgroup of `GL_m(ℂ)`. -/
abbrev UL (m : ℕ) : Type := ↥(ULsub m)

theorem isClosed_ULsub (m : ℕ) : IsClosed ((ULsub m : Subgroup (GLm m)) : Set (GLm m)) :=
  TauCeti.isClosed_unitarySubgroup_units _

/-- Charts on `U(m)`. -/
noncomputable abbrev ULChartedSpace (m : ℕ) :
    ChartedSpace (ClosedSubgroup.Model 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (ULsub m)) (UL m) :=
  ClosedSubgroup.chartedSpace 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (isClosed_ULsub m)

theorem ULLieGroup (m : ℕ) :
    letI := ULChartedSpace m
    LieGroup 𝓘(ℝ, ClosedSubgroup.Model 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (ULsub m)) ∞ (UL m) :=
  ClosedSubgroup.lieGroup _ (isClosed_ULsub m)

instance (m : ℕ) : CompactSpace (UL m) := by
  exact isCompact_iff_compactSpace.mp (Matrix.GeneralLinearGroup.isCompact_unitarySubgroup (n := Fin m) (𝕜 := ℂ))

/-- The identification of `Matrix.unitaryGroup` with the unitary subgroup of `GL_m(ℂ)`. -/
def ULEquiv (m : ℕ) : U m ≃* UL m := (unitarySubgroupUnitsEquiv (M := Matrix (Fin m) (Fin m) ℂ)).symm

theorem continuous_ULEquiv (m : ℕ) : Continuous (ULEquiv m) := by
  refine Continuous.subtype_mk ?_ _
  rw [Units.continuous_iff]
  refine ⟨?_, ?_⟩
  · exact continuous_subtype_val
  · exact (continuous_star.comp continuous_subtype_val)

theorem continuous_ULEquiv_symm (m : ℕ) : Continuous (ULEquiv m).symm := by
  refine Continuous.subtype_mk ?_ _
  exact Units.continuous_val.comp continuous_subtype_val

/-- `U(m)` and the unitary subgroup of `GL_m(ℂ)` are homeomorphic (as groups). -/
def ULHomeo (m : ℕ) : U m ≃ₜ UL m where
  toEquiv := (ULEquiv m).toEquiv
  continuous_toFun := continuous_ULEquiv m
  continuous_invFun := continuous_ULEquiv_symm m


/-- Multiplication by `i` is an `ℝ`-linear equivalence between the skew-Hermitian and the Hermitian
matrices. -/
def skewEquivSelf (m : ℕ) :
    skewAdjoint (Matrix (Fin m) (Fin m) ℂ) ≃ₗ[ℝ] selfAdjoint (Matrix (Fin m) (Fin m) ℂ) where
  toFun x := ⟨Complex.I • (x : Matrix (Fin m) (Fin m) ℂ), by
    have := x.2
    rw [skewAdjoint.mem_iff] at this
    rw [selfAdjoint.mem_iff, star_smul, this, Complex.star_def, Complex.conj_I]
    simp⟩
  invFun y := ⟨-Complex.I • (y : Matrix (Fin m) (Fin m) ℂ), by
    have := y.2
    rw [selfAdjoint.mem_iff] at this
    rw [skewAdjoint.mem_iff, star_smul, this, Complex.star_def, map_neg, Complex.conj_I]
    simp⟩
  map_add' x y := by ext1; simp [smul_add]
  map_smul' c x := by
    apply Subtype.ext
    show Complex.I • (c • (x : Matrix (Fin m) (Fin m) ℂ)) = c • (Complex.I • (x : Matrix (Fin m) (Fin m) ℂ))
    exact smul_comm _ _ _
  left_inv x := by ext1; simp [smul_smul]
  right_inv y := by ext1; simp [smul_smul]

theorem finrank_skewAdjoint (m : ℕ) :
    Module.finrank ℝ (skewAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) ℂ)) = m ^ 2 := by
  haveI : Module.Finite ℝ (selfAdjoint (Matrix (Fin m) (Fin m) ℂ)) :=
    inferInstanceAs (Module.Finite ℝ (selfAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) ℂ)))
  haveI : Module.Finite ℝ (skewAdjoint (Matrix (Fin m) (Fin m) ℂ)) :=
    inferInstanceAs (Module.Finite ℝ (skewAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) ℂ)))
  have h1 := (StarModule.decomposeProdAdjoint ℝ (Matrix (Fin m) (Fin m) ℂ)).finrank_eq
  have h2 := (skewEquivSelf m).finrank_eq
  rw [Module.finrank_prod] at h1
  have h3 : Module.finrank ℝ (Matrix (Fin m) (Fin m) ℂ) = 2 * m ^ 2 := by
    rw [Module.finrank_matrix]
    simp [Complex.finrank_real_complex]
    ring
  change Module.finrank ℝ (skewAdjoint (Matrix (Fin m) (Fin m) ℂ)) = _
  have h4 : Module.finrank ℝ (selfAdjoint (Matrix (Fin m) (Fin m) ℂ)) +
      Module.finrank ℝ (skewAdjoint (Matrix (Fin m) (Fin m) ℂ)) = 2 * m ^ 2 := by
    rw [← h3, ← h1]
  omega

end CDCompact
