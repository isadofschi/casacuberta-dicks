/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.WordDifferentialProof
import CDCompact.Shared.Geometry.Lie.PiDeriv
import CDCompact.Shared.Geometry.Lie.Ad

/-!
# Differentials of the building blocks of word maps at the base point

`dTau v = d_1 (τ ↦ τ_v)`, `dC e = d_1 (τ ↦ τ_e)`, and the differentials at `𝟙` of the maps
`R(τ) = ρ_τ(l) ρ₀(φ l)⁻¹` for the letters `l = ι_v(a)`, `x_e`, `x_e⁻¹`, in terms of
`Ad a = d_1 (h ↦ a h a⁻¹)` (`Shared/Geometry/Lie/Ad.lean`).

## Source

Ingredients of [SC25, Thm. 5.7].
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.ClosedSubgroup

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G) [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

/-- `d_1 (τ ↦ τ_v)`. -/
def dTau (v : D.V) : (∀ e : D.E, EdgeModel I ρ₀ e) →L[ℝ] E :=
  dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ => D.tauV ρ₀ τ v) 1

/-- `d_1 (τ ↦ τ_e)`. -/
def dC (e : D.E) : (∀ e : D.E, EdgeModel I ρ₀ e) →L[ℝ] E :=
  dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ => ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾)) 1

theorem contMDiff_tauV (v : D.V) :
    ContMDiff (moduliModel D I ρ₀) I ∞ (fun τ : D.Moduli ρ₀ => D.tauV ρ₀ τ v) := by
  induction v using D.tree_induction with
  | hroot => simpa using contMDiff_const
  | hstep v e h ih =>
    have : (fun τ : D.Moduli ρ₀ => D.tauV ρ₀ τ v) =
        fun τ => ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) * D.tauV ρ₀ τ (D.src e) :=
      funext fun τ => tauV_par τ h
    rw [this]
    exact (contMDiff_coord e).mul ih

theorem mdiff_tauV (v : D.V) :
    MDifferentiableAt (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ => D.tauV ρ₀ τ v) 1 :=
  ((contMDiff_tauV D I ρ₀ v).mdifferentiable (by simp)) 1

theorem mdiff_coord (e : D.E) :
    MDifferentiableAt (moduliModel D I ρ₀) I
      (fun τ : D.Moduli ρ₀ => ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾)) 1 :=
  ((contMDiff_coord (D := D) (I := I) (ρ₀ := ρ₀) e).mdifferentiable (by simp)) 1

theorem dTau_root : D.dTau I ρ₀ D.root = 0 := by
  unfold dTau
  have : (fun τ : D.Moduli ρ₀ => D.tauV ρ₀ τ D.root) = fun _ => (1 : 𝔾) := funext fun τ => by simp
  rw [this]; exact mfderiv_const

theorem dTau_par {v : D.V} {e : D.E} (h : D.par v = some e) :
    D.dTau I ρ₀ v = D.dC I ρ₀ e + D.dTau I ρ₀ (D.src e) := by
  unfold dTau dC
  have : (fun τ : D.Moduli ρ₀ => D.tauV ρ₀ τ v) =
      fun τ => ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) * D.tauV ρ₀ τ (D.src e) :=
    funext fun τ => tauV_par τ h
  rw [this]
  exact mfderiv_mul_one (mdiff_coord D I ρ₀ e) (mdiff_tauV D I ρ₀ _) rfl (by simp)

theorem dCoord_eq (e : D.E) : D.dCoord I ρ₀ e = D.dC I ρ₀ e := by
  unfold dCoord dC
  have hv : MDifferentiableAt 𝓘(ℝ, EdgeModel I ρ₀ e) I
      (fun x : D.edgeCentralizer ρ₀ e => (x : 𝔾)) ((1 : D.Moduli ρ₀) e) :=
    ((contMDiff_edge_subtypeVal (D := D) (I := I) (ρ₀ := ρ₀) e).mdifferentiable (by simp)) _
  have ha : MDifferentiableAt (moduliModel D I ρ₀) 𝓘(ℝ, EdgeModel I ρ₀ e)
      (fun τ : D.Moduli ρ₀ => τ e) 1 := mdifferentiableAt_apply
  have h := mfderiv_comp (1 : D.Moduli ρ₀) hv ha
  have hp : mfderiv (moduliModel D I ρ₀) 𝓘(ℝ, EdgeModel I ρ₀ e)
      (fun τ : D.Moduli ρ₀ => τ e) 1 = ContinuousLinearMap.proj e :=
    ContinuousLinearMap.ext fun w => mfderiv_apply_pi e 1 w
  refine Eq.trans ?_ h.symm
  rw [hp]
  rfl

theorem dR_iota (v : D.V) (c : 𝔾) :
    dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ =>
        (D.tauV ρ₀ τ v)⁻¹ * c * D.tauV ρ₀ τ v * c⁻¹) 1 =
      -D.dTau I ρ₀ v + (Ad I c).comp (D.dTau I ρ₀ v) := by
  have hT := mdiff_tauV D I ρ₀ v
  have e : (fun τ : D.Moduli ρ₀ => (D.tauV ρ₀ τ v)⁻¹ * c * D.tauV ρ₀ τ v * c⁻¹) =
      fun τ => (D.tauV ρ₀ τ v)⁻¹ * (c * D.tauV ρ₀ τ v * c⁻¹) := funext fun τ => by simp only [mul_assoc]
  have hg : MDifferentiableAt (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ => c * D.tauV ρ₀ τ v * c⁻¹) 1 :=
    (mdiffAt_mulRight (I := I) c⁻¹ _).comp _ ((mdiffAt_mulLeft (I := I) c _).comp _ hT)
  rw [e, mfderiv_mul_one (mdiffAt_inv' hT) hg (by simp) (by simp)]
  have h1 : dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ => (D.tauV ρ₀ τ v)⁻¹) 1 =
      -D.dTau I ρ₀ v := mfderiv_inv_one hT (by simp)
  rw [h1, dM_conj_comp c hT (by simp)]
  rfl

theorem dR_xfwd (s t : D.V) (e : D.E) (c : 𝔾) :
    dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ =>
        (D.tauV ρ₀ τ s)⁻¹ * ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾)⁻¹ * c * D.tauV ρ₀ τ t * c⁻¹) 1 =
      -D.dTau I ρ₀ s - D.dC I ρ₀ e + (Ad I c).comp (D.dTau I ρ₀ t) := by
  have hS := mdiff_tauV D I ρ₀ s
  have hT := mdiff_tauV D I ρ₀ t
  have hC := mdiff_coord D I ρ₀ e
  have e1 : (fun τ : D.Moduli ρ₀ => (D.tauV ρ₀ τ s)⁻¹ * ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾)⁻¹ * c *
      D.tauV ρ₀ τ t * c⁻¹) = fun τ => ((D.tauV ρ₀ τ s)⁻¹ * ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾)⁻¹) *
        (c * D.tauV ρ₀ τ t * c⁻¹) := funext fun τ => by simp only [mul_assoc]
  have hg : MDifferentiableAt (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ => c * D.tauV ρ₀ τ t * c⁻¹) 1 :=
    (mdiffAt_mulRight (I := I) c⁻¹ _).comp _ ((mdiffAt_mulLeft (I := I) c _).comp _ hT)
  have hf : MDifferentiableAt (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ =>
      (D.tauV ρ₀ τ s)⁻¹ * ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾)⁻¹) 1 :=
    mdiffAt_mul' (mdiffAt_inv' hS) (mdiffAt_inv' hC)
  rw [e1, mfderiv_mul_one hf hg (by simp) (by simp), dM_conj_comp c hT (by simp)]
  rw [mfderiv_mul_one (mdiffAt_inv' hS) (mdiffAt_inv' hC) (by simp) (by simp),
    mfderiv_inv_one hS (by simp), mfderiv_inv_one hC (by simp)]
  change -D.dTau I ρ₀ s + -D.dC I ρ₀ e + (Ad I c).comp (D.dTau I ρ₀ t) = _
  abel

theorem dR_xbwd (s t : D.V) (e : D.E) (c : 𝔾) :
    dM (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ =>
        (D.tauV ρ₀ τ t)⁻¹ * (c⁻¹ * (((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) * D.tauV ρ₀ τ s) * c⁻¹⁻¹)) 1 =
      -D.dTau I ρ₀ t + (Ad I c⁻¹).comp (D.dC I ρ₀ e + D.dTau I ρ₀ s) := by
  have hS := mdiff_tauV D I ρ₀ s
  have hT := mdiff_tauV D I ρ₀ t
  have hC := mdiff_coord D I ρ₀ e
  have hbs := mdiffAt_mul' hC hS
  have hg : MDifferentiableAt (moduliModel D I ρ₀) I (fun τ : D.Moduli ρ₀ =>
      c⁻¹ * (((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) * D.tauV ρ₀ τ s) * c⁻¹⁻¹) 1 :=
    (mdiffAt_mulRight (I := I) c⁻¹⁻¹ _).comp _ ((mdiffAt_mulLeft (I := I) c⁻¹ _).comp _ hbs)
  rw [mfderiv_mul_one (mdiffAt_inv' hT) hg (by simp) (by simp), mfderiv_inv_one hT (by simp),
    dM_conj_comp c⁻¹ hbs (by simp), mfderiv_mul_one hC hS (by simp) (by simp)]
  rfl

end

end BrownData
