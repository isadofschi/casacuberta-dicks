/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.Ad
import CDCompact.Shared.Geometry.Lie.ClosedSubgroupLie
import CDCompact.Shared.Geometry.Lie.LieCalculus
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import TauCeti.Geometry.Lie.Exponential.Derivative.Basic
import TauCeti.Geometry.Lie.Functor

/-!
# The Lie algebra of a centralizer ([Bourbaki, Lie III, §9 no. 3, Prop. 8]; [SC25, Prop. 4.4])

For `S ⊆ 𝔾` the image of `T_1 C_𝔾(S) → T_1 𝔾` is `{X | Ad(h) X = X for all h ∈ S}`.

* `⊆`: on `C(S)` the maps `x ↦ h x h⁻¹` and `x ↦ x` agree, so `Ad(h) ∘ d val = d val`.
* `⊇`: if `Ad(h) X = X` for all `h ∈ S` the exponential line `t ↦ exp(tX)` commutes with `S`
  (naturality of `exp` for `conj_h`), hence is a smooth curve in the closed subgroup `C(S)` whose
  velocity at `0` maps to `X`.
-/

open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace CDCompact

section Exp

open TauCeti TauCeti.Lie

variable {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  {H : Type} [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾] [T2Space 𝔾]

/-- The bundled smooth homomorphism `x ↦ h x h⁻¹`. -/
def conjMorphism (h : 𝔾) : ContMDiffMonoidMorphism I I ∞ 𝔾 𝔾 where
  toMonoidHom := (MulAut.conj h).toMonoidHom
  contMDiff_toFun := by
    have : ContMDiff I I ∞ (fun x : 𝔾 => h * x * h⁻¹) :=
      (contMDiff_const.mul contMDiff_id).mul contMDiff_const
    exact this

theorem exp_commute (X : E) (h : 𝔾)
    (hX : dM I I (fun x : 𝔾 => h * x * h⁻¹) 1 X = X) (t : ℝ) :
    h * mulInvariantExp (I := I) (G := 𝔾) (t • X) * h⁻¹ = mulInvariantExp (I := I) (G := 𝔾) (t • X) := by
  let ι := leftInvariantDerivationEquivGroupLieAlgebra (I := I) (G := 𝔾)
    BoundarylessManifold.isInteriorPoint
  let D := ι.symm X
  have h1 := map_lieExp (conjMorphism (I := I) h) (t • D)
  have hLm : lieMap (conjMorphism (I := I) h) D = D := by
    apply ι.injective
    have h2 := leftInvariantDerivationLieEquivGroupLieAlgebra_lieMap (I := I) (I' := I)
      (conjMorphism (I := I) h) D
    rw [leftInvariantDerivationLieEquivGroupLieAlgebra_apply] at h2
    rw [leftInvariantDerivationLieEquivGroupLieAlgebra_apply] at h2
    rw [h2, show ι D = X from ι.apply_symm_apply X]
    exact hX
  have hD : ∀ s : ℝ, lieExp (s • D) = mulInvariantExp (I := I) (G := 𝔾) (s • X) := by
    intro s
    rw [lieExp_eq_mulInvariantExp]
    show mulInvariantExp (ι (s • D)) = _
    rw [map_smul, show ι D = X from ι.apply_symm_apply X]
    rfl
  dsimp only at h1
  rw [map_smul, hLm, hD] at h1
  exact h1

end Exp

open TauCeti TauCeti.Lie in
/-- **Bourbaki, [SC25, Prop. 4.4]** ([Bourbaki, Lie III, §9
no. 3, Prop. 8]). For a finite set `S` in a Lie group `𝔾`, the image of
`T_1 C_𝔾(S) → T_1 𝔾` is `{X | Ad(h) X = X for all h ∈ S}`. The centralizer is a closed subgroup,
hence a Lie group modelled on its Lie algebra (`CDCompact.ClosedSubgroup`); its tangent space at
`1` sits in `T_1 𝔾 = E` as the image of the differential of the inclusion. -/
theorem lieAlgebraOfCentralizer :
    ∀ (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (𝔾 : Type) [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
      [IsTopologicalGroup 𝔾] [T2Space 𝔾] (S : Set 𝔾), S.Finite →
      letI := ClosedSubgroup.chartedSpace I (K := Subgroup.centralizer S)
        (Set.isClosed_centralizer S)
      Set.range (dM 𝓘(ℝ, ClosedSubgroup.Model I (Subgroup.centralizer S)) I
          (fun x : Subgroup.centralizer S => (x : 𝔾)) 1) =
        {X : E | ∀ h ∈ S, dM I I (fun x : 𝔾 => h * x * h⁻¹) 1 X = X} := by
  intro E _ _ _ H _ I 𝔾 _ _ _ _ _ _ S hS
  letI := ClosedSubgroup.chartedSpace I (K := Subgroup.centralizer S) (Set.isClosed_centralizer S)
  have hval : ContMDiff 𝓘(ℝ, ClosedSubgroup.Model I (Subgroup.centralizer S)) I ∞
      (fun x : Subgroup.centralizer S => (x : 𝔾)) :=
    ClosedSubgroup.contMDiff_subtypeVal I (Set.isClosed_centralizer S)
  have hvd : MDifferentiableAt 𝓘(ℝ, ClosedSubgroup.Model I (Subgroup.centralizer S)) I
      (fun x : Subgroup.centralizer S => (x : 𝔾)) 1 := (hval.mdifferentiable (by simp)) 1
  ext X
  constructor
  · rintro ⟨w, rfl⟩ h hh
    have e : (fun x : Subgroup.centralizer S => h * (x : 𝔾) * h⁻¹) =
        fun x : Subgroup.centralizer S => (x : 𝔾) := by
      funext x
      have := Subgroup.mem_centralizer_iff.1 x.2 h hh
      rw [this]; group
    have h1 := dM_conj_comp (I := I) h hvd (by simp)
    rw [e] at h1
    have := congrArg (fun L => L w) h1.symm
    exact this
  · intro hX
    let γ : ℝ → 𝔾 := fun t => mulInvariantExp (I := I) (G := 𝔾) (t • X)
    have hmem : ∀ t, γ t ∈ Subgroup.centralizer S := by
      intro t
      refine Subgroup.mem_centralizer_iff.2 fun h hh => ?_
      have := exp_commute (I := I) X h (hX h hh) t
      calc h * γ t = h * γ t * h⁻¹ * h := by group
        _ = γ t * h := by rw [this]
    let c : ℝ → Subgroup.centralizer S := fun t => ⟨γ t, hmem t⟩
    have hsm : ContMDiff 𝓘(ℝ, ℝ) I ∞ γ := by
      haveI : CompleteSpace E := FiniteDimensional.complete ℝ E
      exact contMDiff_mulInvariantExp_smul (I := I) (G := 𝔾) X
    have hc : ContMDiff 𝓘(ℝ, ℝ) 𝓘(ℝ, ClosedSubgroup.Model I (Subgroup.centralizer S)) ∞ c :=
      (ClosedSubgroup.contMDiff_iff I (Set.isClosed_centralizer S) c).2 hsm
    have h0 : c 0 = 1 := Subtype.ext (by
      show γ 0 = 1
      simp only [γ, zero_smul]
      exact mulInvariantExp_zero)
    have hγ : HasMFDerivAt 𝓘(ℝ, ℝ) I γ 0 ((1 : ℝ →L[ℝ] ℝ).smulRight X) :=
      hasMFDerivAt_mulInvariantExp_smul_zero (I := I) (G := 𝔾) X
    have hcd : MDifferentiableAt 𝓘(ℝ, ℝ) 𝓘(ℝ, ClosedSubgroup.Model I (Subgroup.centralizer S)) c 0 :=
      (hc.mdifferentiable (by simp)) 0
    have hvd0 : MDifferentiableAt 𝓘(ℝ, ClosedSubgroup.Model I (Subgroup.centralizer S)) I
        (fun x : Subgroup.centralizer S => (x : 𝔾)) (c 0) := by
      rw [h0]; exact hvd
    have hcomp := mfderiv_comp (0 : ℝ) hvd0 hcd
    refine ⟨dM 𝓘(ℝ, ℝ) 𝓘(ℝ, ClosedSubgroup.Model I (Subgroup.centralizer S)) c 0 1, ?_⟩
    have e : ((fun x : Subgroup.centralizer S => (x : 𝔾)) ∘ c) = γ := rfl
    rw [e, hγ.mfderiv] at hcomp
    rw [h0] at hcomp
    exact (congrArg (fun L => L (1 : ℝ)) hcomp).symm.trans (one_smul ℝ X)

end CDCompact
