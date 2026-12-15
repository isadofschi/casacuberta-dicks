/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.Ad
import CDCompact.Shared.Geometry.Lie.ULInst
import CDCompact.Shared.Geometry.Lie.ClosedSubgroupLieAlgebra
import TauCeti.Geometry.Lie.Adjoint.Units.Basic
import TauCeti.Geometry.Lie.Exponential.Units.Basic
import TauCeti.Geometry.Lie.Exponential.Units.Compatibility
import TauCeti.Geometry.Lie.Exponential.Unitary

/-!
# The Lie algebra of `UL m` inside `𝔤𝔩_m(ℂ)`

`dUL m` is the differential at `1` of the inclusion `UL m → GL_m(ℂ)`. It is injective
(`injective_dUL`), intertwines the adjoint actions (`dUL_Ad`, with `Ad` on `GL_m(ℂ)` being
conjugation, `Ad_GLm`), and its image is `𝔲(m)`, the skew-Hermitian matrices (`range_dUL`).
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator CDCompact.ULInst
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
  LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact

noncomputable section

variable (m : ℕ)

/-- The inclusion `UL m → GL_m(ℂ)`. -/
abbrev ULval : UL m → GLm m := fun x => (x : GLm m)

theorem contMDiff_ULval : ContMDiff (ULI m) 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) ∞ (ULval m) :=
  ClosedSubgroup.contMDiff_subtypeVal 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (isClosed_ULsub m)

/-- `d₁` of the inclusion `UL m → GL_m(ℂ)`. -/
def dUL : ULModel m →L[ℝ] Matrix (Fin m) (Fin m) ℂ :=
  mfderiv (ULI m) 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (ULval m) 1

theorem injective_dUL : Function.Injective (dUL m) :=
  injective_dM_subtypeVal (I := 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ)) (ULsub m) (isClosed_ULsub m)

variable {m}

/-- `Ad` on `GL_m(ℂ)` is conjugation. -/
theorem Ad_GLm (g : GLm m) (Y : Matrix (Fin m) (Fin m) ℂ) :
    Ad 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) g Y =
      (g : Matrix (Fin m) (Fin m) ℂ) * Y * ((g⁻¹ : GLm m) : Matrix (Fin m) (Fin m) ℂ) := by
  have h := TauCeti.Lie.tangentAd_units (R := Matrix (Fin m) (Fin m) ℂ) g Y
  unfold Ad
  have hf : (⇑(TauCeti.Lie.conjDiffeomorph (I := 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ)) (n := 1) g)) =
      fun h : GLm m => g * h * g⁻¹ := funext fun x => TauCeti.Lie.conjDiffeomorph_apply g x
  rw [← hf]
  exact h

/-- Naturality of `Ad` along `UL m → GL_m(ℂ)`. -/
theorem dUL_Ad (u : UL m) (X : ULModel m) :
    dUL m (Ad (ULI m) u X) = Ad 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (u : GLm m) (dUL m X) := by
  have hj : ∀ p : UL m, MDifferentiableAt (ULI m) 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) (ULval m) p :=
    fun p => ((contMDiff_ULval m).mdifferentiable (by simp)) p
  have hcu : MDifferentiableAt (ULI m) (ULI m) (fun h : UL m => u * h * u⁻¹) 1 :=
    (((contMDiff_mul_right (I := ULI m) (n := ∞) (a := u⁻¹)).mdifferentiable (by simp)) _).comp 1
      (((contMDiff_mul_left (I := ULI m) (n := ∞) (a := u)).mdifferentiable (by simp)) 1)
  have hcg : MDifferentiableAt 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ) 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ)
      (fun h : GLm m => (u : GLm m) * h * (u : GLm m)⁻¹) (ULval m 1) :=
    (((contMDiff_mul_right (I := 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ)) (n := ∞)
      (a := (u : GLm m)⁻¹)).mdifferentiable (by simp)) _).comp _
      (((contMDiff_mul_left (I := 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ)) (n := ∞)
        (a := (u : GLm m))).mdifferentiable (by simp)) _)
  have hcomm : ULval m ∘ (fun h : UL m => u * h * u⁻¹) =
      (fun h : GLm m => (u : GLm m) * h * (u : GLm m)⁻¹) ∘ ULval m := by
    funext h; simp [ULval]
  have h1 := mfderiv_comp_of_eq (y := 1) (hj 1) hcu (show u * 1 * u⁻¹ = 1 by simp)
  have h2 := mfderiv_comp_of_eq hcg (hj 1) rfl
  rw [hcomm, h2] at h1
  have h3 := congrArg (fun f => f X) h1
  rw [show u * 1 * u⁻¹ = (1 : UL m) by simp] at h3
  unfold Ad dUL
  exact h3.symm

section Exp

open TauCeti TauCeti.Lie

/-- Every skew-Hermitian matrix is in the image of `dUL`. -/
theorem mem_range_dUL_of_skew (X : Matrix (Fin m) (Fin m) ℂ) (hX : X ∈ skewAdjoint _) :
    X ∈ Set.range (dUL m) := by
  refine mem_range_dM_of_exp_mem (I := 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ)) (ULsub m)
    (isClosed_ULsub m) X fun t => ?_
  have he : mulInvariantExp (I := 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ)) (G := GLm m) (t • X) =
      TauCeti.expUnit (t • X) := by
    show mulInvariantOneParameterSubgroup (I := 𝓘(ℝ, Matrix (Fin m) (Fin m) ℂ)) (G := GLm m)
      (t • X) (Multiplicative.ofAdd 1) = _
    erw [mulInvariantOneParameterSubgroup_eq_expUnitHom]
    rw [TauCeti.expUnitHom_apply, one_smul]
    rfl
  rw [he]
  have hu := (TauCeti.forall_exp_smul_mem_unitary_iff_mem_skewAdjoint X).2 hX t
  simp only [mem_unitarySubgroup_iff, Units.unitary_eq, Submonoid.mem_comap, Units.coeHom_apply,
    TauCeti.expUnit_coe]
  exact hu

end Exp

/-- The image of `d₁(UL m → GL_m(ℂ))` is `𝔲(m)`, the skew-Hermitian matrices. -/
theorem range_dUL :
    LinearMap.range (dUL m : ULModel m →ₗ[ℝ] Matrix (Fin m) (Fin m) ℂ) =
      skewAdjoint.submodule ℝ (Matrix (Fin m) (Fin m) ℂ) := by
  symm
  apply Submodule.eq_of_le_of_finrank_eq
  · intro X hX
    obtain ⟨v, hv⟩ := mem_range_dUL_of_skew X hX
    exact ⟨v, hv⟩
  · rw [finrank_skewAdjoint, LinearMap.finrank_range_of_inj (injective_dUL m), finrank_ULModel]

end

end CDCompact
