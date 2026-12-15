/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.Geometry.Manifold.Degree.Basic
import TauCeti.Geometry.Manifold.Orientation.Pullback
import TauCeti.Geometry.Manifold.RegularValue

/-!
# Transporting fibre counts along diffeomorphisms

Let `α : M₁ ≃ₘ⟮I₁, I⟯ M` and `β : N ≃ₘ⟮J, J₁⟯ N₁` be diffeomorphisms (the models may differ
arbitrarily) and `f : M → N` differentiable. With the pulled-back orientations
`pullOr o α` on `M₁` and `pullOr o' β.symm` on `N₁`, the conjugate `β ∘ f ∘ α` has

* the same orientation signs (`orientationSign_transport`),
* the same regular points and values (`isRegularPoint_transport`, `isRegularValue_transport`),
* the same signed fibre counts (`degreeAtRegularValue_transport`).
-/

open Set Function Module
open scoped Manifold ContDiff
open TauCeti TauCeti.Manifold.Orientation

namespace CDCompact.Degree

variable {E₁ H₁ M₁ E H M E' H' N E₁' H₁' N₁ : Type*}
  [NormedAddCommGroup E₁] [NormedSpace ℝ E₁] [FiniteDimensional ℝ E₁] [TopologicalSpace H₁]
  {I₁ : ModelWithCorners ℝ E₁ H₁} [TopologicalSpace M₁] [ChartedSpace H₁ M₁] [IsManifold I₁ ∞ M₁]
  [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [TopologicalSpace H]
  {I : ModelWithCorners ℝ E H} [TopologicalSpace M] [ChartedSpace H M] [IsManifold I ∞ M]
  [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E'] [TopologicalSpace H']
  {J : ModelWithCorners ℝ E' H'} [TopologicalSpace N] [ChartedSpace H' N] [IsManifold J ∞ N]
  [NormedAddCommGroup E₁'] [NormedSpace ℝ E₁'] [FiniteDimensional ℝ E₁'] [TopologicalSpace H₁']
  {J₁ : ModelWithCorners ℝ E₁' H₁'} [TopologicalSpace N₁] [ChartedSpace H₁' N₁]
  [IsManifold J₁ ∞ N₁]
  {ι : Type*} [Fintype ι]

/-- A diffeomorphism is regular at every point. -/
theorem isRegularPoint_diffeomorph {X Y : Type*} {EX HX EY HY : Type*}
    [NormedAddCommGroup EX] [NormedSpace ℝ EX] [TopologicalSpace HX]
    {A : ModelWithCorners ℝ EX HX} [TopologicalSpace X] [ChartedSpace HX X] [IsManifold A ∞ X]
    [NormedAddCommGroup EY] [NormedSpace ℝ EY] [TopologicalSpace HY]
    {B : ModelWithCorners ℝ EY HY} [TopologicalSpace Y] [ChartedSpace HY Y] [IsManifold B ∞ Y]
    (Φ : X ≃ₘ⟮A, B⟯ Y) (x : X) : IsRegularPoint A B Φ x :=
  (Φ.isInvertible_mfderiv (x := x) (by simp)).surjective

/-- Pull an orientation back along a diffeomorphism. -/
noncomputable def pullOr (o : Manifold.Orientation I M ι) (α : M₁ ≃ₘ⟮I₁, I⟯ M)
    (hι : Fintype.card ι = finrank ℝ E₁) : Manifold.Orientation I₁ M₁ ι :=
  o.pullback (α.contMDiff.of_le (by simp)) (fun x => α.isInvertible_mfderiv (x := x) (by simp)) hι

theorem isOrientationPreservingAt_pullOr (o : Manifold.Orientation I M ι)
    (α : M₁ ≃ₘ⟮I₁, I⟯ M) (hι : Fintype.card ι = finrank ℝ E₁) (x : M₁) :
    IsOrientationPreservingAt (pullOr o α hι) o α x :=
  isOrientationPreservingAt_pullback _ _ _ _ x

/-- The diffeomorphism `β` preserves orientation from `o'` to `pullOr o' β.symm`. -/
theorem isOrientationPreservingAt_of_pullOr_symm (o' : Manifold.Orientation J N ι)
    (β : N ≃ₘ⟮J, J₁⟯ N₁) (hι' : Fintype.card ι = finrank ℝ E₁') (y : N) :
    IsOrientationPreservingAt o' (pullOr o' β.symm hι') β y := by
  have h := isOrientationPreservingAt_pullOr o' β.symm hι' (β y)
  have h' : IsOrientationPreservingAt (pullOr o' β.symm hι') o' β.symm (β.symm.symm y) := h
  have := h'.diffeomorph_symm (by simp)
  exact this

variable (o : Manifold.Orientation I M ι) (o' : Manifold.Orientation J N ι)
  (α : M₁ ≃ₘ⟮I₁, I⟯ M) (β : N ≃ₘ⟮J, J₁⟯ N₁)
  (hι : Fintype.card ι = finrank ℝ E₁) (hι' : Fintype.card ι = finrank ℝ E₁')

theorem orientationSign_transport {f : M → N} (hf : MDifferentiable I J f) (x : M₁) :
    orientationSign (pullOr o α hι) (pullOr o' β.symm hι') (β ∘ f ∘ α) x =
      orientationSign o o' f (α x) := by
  have hα : MDifferentiableAt I₁ I α x := α.mdifferentiable (by simp) x
  have hβ : MDifferentiableAt J J₁ β (f (α x)) := β.mdifferentiable (by simp) _
  have hfα : MDifferentiableAt I₁ J (f ∘ α) x := (hf (α x)).comp x hα
  rw [orientationSign_comp (o' := o') (g := β) (f := f ∘ α) hβ hfα,
    orientationSign_comp (o' := o) (g := f) (f := α) (hf (α x)) hα,
    orientationSign_of_isOrientationPreservingAt (isOrientationPreservingAt_pullOr o α hι x),
    orientationSign_of_isOrientationPreservingAt
      (isOrientationPreservingAt_of_pullOr_symm o' β hι' _)]
  simp

omit [FiniteDimensional ℝ E₁] [FiniteDimensional ℝ E] [FiniteDimensional ℝ E']
  [FiniteDimensional ℝ E₁'] in
theorem isRegularPoint_transport (f : M → N) (x : M₁) :
    IsRegularPoint I₁ J₁ (β ∘ f ∘ α) x ↔ IsRegularPoint I J f (α x) := by
  constructor
  · intro h
    have e : f = β.symm ∘ (β ∘ f ∘ α) ∘ α.symm := by
      funext z; simp
    rw [e]
    refine IsRegularPoint.comp (isRegularPoint_diffeomorph β.symm _) (IsRegularPoint.comp ?_
      (isRegularPoint_diffeomorph α.symm _))
    simpa using h
  · intro h
    exact IsRegularPoint.comp (isRegularPoint_diffeomorph β _)
      (IsRegularPoint.comp h (isRegularPoint_diffeomorph α _))

omit [FiniteDimensional ℝ E₁] [FiniteDimensional ℝ E] [FiniteDimensional ℝ E']
  [FiniteDimensional ℝ E₁'] in
theorem isRegularValue_transport (f : M → N) (y : N) :
    IsRegularValue I₁ J₁ (β ∘ f ∘ α) (β y) ↔ IsRegularValue I J f y := by
  constructor
  · intro h x hx
    have := h (α.symm x) (by simp [hx])
    rwa [isRegularPoint_transport α β, Diffeomorph.apply_symm_apply] at this
  · intro h x hx
    exact (isRegularPoint_transport α β f x).2 (h _ (β.injective hx))

theorem degreeAtRegularValue_transport {f : M → N} (hf : MDifferentiable I J f) (y : N) :
    degreeAtRegularValue (pullOr o α hι) (pullOr o' β.symm hι') (β ∘ f ∘ α) (β y) =
      degreeAtRegularValue o o' f y := by
  unfold degreeAtRegularValue
  refine finsum_mem_eq_of_bijOn α ⟨?_, α.injective.injOn, ?_⟩ ?_
  · intro x hx
    exact β.injective hx
  · intro x hx
    refine ⟨α.symm x, ?_, by simp⟩
    show β (f (α (α.symm x))) = β y
    rw [Diffeomorph.apply_symm_apply]
    exact congrArg β hx
  · intro x _
    exact orientationSign_transport o o' α β hι hι' hf x

end CDCompact.Degree
