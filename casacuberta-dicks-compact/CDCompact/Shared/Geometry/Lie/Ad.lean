/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.LieCalculusProofs
import TauCeti.Geometry.Lie.Basic
import TauCeti.Geometry.Lie.Interior
import Mathlib.RepresentationTheory.Basic

/-!
# The adjoint action as a differential

`Ad a = d_1 (h ↦ a h a⁻¹)` for a Lie group `𝔾`, with `Ad_mul`, `Ad_one`, `Ad_cancel`, the
adjoint representation `adRep` of `Γ` along `ρ₀ : Γ →* 𝔾`, and the chain rule `dM_conj_comp` for
`z ↦ c F(z) c⁻¹` at a point where `F = 1`.
-/

open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace CDCompact

section Ad

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]

/-- `Ad a = d_1 (h ↦ a h a⁻¹)`. -/
noncomputable def Ad (I : ModelWithCorners ℝ E H) (a : 𝔾) : E →L[ℝ] E :=
  dM I I (fun h : 𝔾 => a * h * a⁻¹) 1

theorem Ad_mul (a b : 𝔾) : Ad I (a * b) = (Ad I a).comp (Ad I b) := by
  have h : (fun h : 𝔾 => a * b * h * (a * b)⁻¹) =
      (fun h : 𝔾 => a * h * a⁻¹) ∘ (fun h : 𝔾 => b * h * b⁻¹) := by
    funext h; simp [mul_assoc]
  have hb : (fun h : 𝔾 => b * h * b⁻¹) 1 = 1 := by simp
  have hc : ∀ q : 𝔾, MDifferentiableAt I I (fun h : 𝔾 => a * h * a⁻¹) q :=
    fun q => (mdiffAt_mulRight (I := I) a⁻¹ _).comp q (mdiffAt_mulLeft (I := I) a q)
  have hc' : ∀ q : 𝔾, MDifferentiableAt I I (fun h : 𝔾 => b * h * b⁻¹) q :=
    fun q => (mdiffAt_mulRight (I := I) b⁻¹ _).comp q (mdiffAt_mulLeft (I := I) b q)
  unfold Ad
  rw [h]
  refine (mfderiv_comp_of_eq (hc _) (hc' 1) hb).trans ?_
  have hb1 : b * (1 : 𝔾) * b⁻¹ = 1 := by simp
  rw [hb1]; rfl

theorem Ad_one : Ad I (1 : 𝔾) = ContinuousLinearMap.id ℝ E := by
  unfold Ad
  have : (fun h : 𝔾 => (1 : 𝔾) * h * (1 : 𝔾)⁻¹) = id := by funext h; simp
  rw [this]; exact mfderiv_id

theorem Ad_mul_apply (a b : 𝔾) (w : E) : Ad I (a * b) w = Ad I a (Ad I b w) := by
  rw [Ad_mul]; rfl

theorem Ad_cancel (x : 𝔾) (w : E) : Ad I x (Ad I x⁻¹ w) = w := by
  rw [← Ad_mul_apply, mul_inv_cancel, Ad_one]; rfl

variable (I) in
/-- The adjoint representation `Ad ∘ ρ₀` of a group `Γ` on `T_1 𝔾 = E`, for a homomorphism
`ρ₀ : Γ →* 𝔾`. -/
noncomputable def adRep {Γ : Type} [Group Γ] (ρ₀ : Γ →* 𝔾) : Representation ℝ Γ E where
  toFun g := (Ad I (ρ₀ g)).toLinearMap
  map_one' := by
    ext v
    simp [map_one, Ad_one]
  map_mul' a b := by
    ext v
    simp [map_mul, Ad_mul]

section Maps

variable {EM : Type} [NormedAddCommGroup EM] [NormedSpace ℝ EM]
  {HM : Type} [TopologicalSpace HM] {J : ModelWithCorners ℝ EM HM}
  {M : Type} [TopologicalSpace M] [ChartedSpace HM M] {F : M → 𝔾} {p : M}

theorem dM_conj_comp (c : 𝔾) (hF : MDifferentiableAt J I F p) (h1 : F p = 1) :
    dM J I (fun z => c * F z * c⁻¹) p = (Ad I c).comp (dM J I F p) := by
  have hc : ∀ q : 𝔾, MDifferentiableAt I I (fun h : 𝔾 => c * h * c⁻¹) q :=
    fun q => (mdiffAt_mulRight (I := I) c⁻¹ _).comp q (mdiffAt_mulLeft (I := I) c q)
  have : (fun z => c * F z * c⁻¹) = (fun h : 𝔾 => c * h * c⁻¹) ∘ F := rfl
  rw [this]
  unfold Ad
  refine (mfderiv_comp_of_eq (hc 1) hF h1).trans ?_
  rw [h1]; rfl

end Maps

end Ad
end CDCompact
