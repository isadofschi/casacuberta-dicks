/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.Geometry.Manifold.Orientation.Pullback
import Mathlib.Geometry.Manifold.Diffeomorph

/-!
# Quotient manifold theorem (generic part): descending and transporting orientations

Two manifold-generic tools for the orientability clause.

* `exists_orientation_of_cover`: let `f j : P → X` (`j : J`) be a family of maps that are local
  diffeomorphisms on open sets `U j`, whose images of the `U j` cover `X`, and let `o j` be
  orientations of `P`. If the derivatives of `f j` at `w ∈ U j` and of `f j'` at `w' ∈ U j'`
  carry `o j` and `o j'` to the same tangent orientation whenever `f j w = f j' w'`, then `X`
  carries an orientation for which every `f j` preserves orientation on `U j`. (A one-piece,
  non-injective version of TauCeti's `Orientation.glue`.)
* `map_eq_of_deck`: the compatibility hypothesis above, at a point where `f j' ∘ ψ = f j` near
  `w` for a deck map `ψ` that preserves `o j → o j'` at `w`.
* `isOrientationPreservingAt_congr`: orientation preservation only depends on the germ.
* `orientable_of_contMDiff_inverse`: orientability transports along a smooth map with smooth
  inverse (the pullback of an orientation along a diffeomorphism). Used to pass from the charts
  of `CDCompact.QMT.chartedSpace` to the charts of an arbitrary `QuotientManifoldData`.
-/

open Set Function Filter Module
open scoped Manifold Topology ContDiff

namespace CDCompact.QMT

noncomputable section

open TauCeti.Manifold.Orientation

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
  {X : Type*} [TopologicalSpace X] [ChartedSpace H X] [IsManifold I 1 X]
  {E' H' : Type*} [NormedAddCommGroup E'] [NormedSpace ℝ E'] [FiniteDimensional ℝ E']
  [TopologicalSpace H'] {I' : ModelWithCorners ℝ E' H'}
  {P : Type*} [TopologicalSpace P] [ChartedSpace H' P] [IsManifold I' 1 P]
  {ι : Type*} [Fintype ι] {n : WithTop ℕ∞} [NeZero n]

/-- **Orientation preservation only depends on the germ of the map.** -/
theorem isOrientationPreservingAt_congr {o : TauCeti.Manifold.Orientation I' P ι}
    {o' : TauCeti.Manifold.Orientation I X ι} {f g : P → X} {x : P}
    (hf : IsOrientationPreservingAt o o' f x) (hfg : f =ᶠ[𝓝 x] g) :
    IsOrientationPreservingAt o o' g x := by
  obtain ⟨e, he, h⟩ := hf
  have hx : f x = g x := hfg.eq_of_nhds
  have hd : (mfderiv I' I g x : E' →L[ℝ] E) = (mfderiv I' I f x : E' →L[ℝ] E) := by
    rw [hfg.symm.mfderiv_eq]
    rfl
  refine ⟨e, ?_, ?_⟩
  · exact he.trans hd.symm
  · have key : ∀ y : X, f x = y →
        _root_.Orientation.map ι e.toLinearEquiv (o.orientationAt x) =
          (o'.orientationAt y : _root_.Orientation ℝ E ι) := by
      rintro y rfl
      exact h
    exact key (g x) hx

omit [FiniteDimensional ℝ E] [IsManifold I 1 X] in
/-- **Compatibility through a deck map.** If `fy ∘ ψ = fx` near `a`, `ψ a = b` and `ψ` preserves
`ox → oy` at `a`, then the derivatives of `fx` at `a` and of `fy` at `b` carry `ox` and `oy` to
the same tangent orientation. -/
theorem map_eq_of_deck {fx fy : P → X} {ψ : P → P} {a b : P}
    {ox oy : TauCeti.Manifold.Orientation I' P ι}
    (hfx : IsLocalDiffeomorphAt I' I n fx a) (hfy : IsLocalDiffeomorphAt I' I n fy b)
    (hψa : ψ a = b) (hψ : IsOrientationPreservingAt ox oy ψ a)
    (heq : fy ∘ ψ =ᶠ[𝓝 a] fx) :
    (_root_.Orientation.map ι (hfx.mfderivToContinuousLinearEquiv (NeZero.ne n)).toLinearEquiv
        (ox.orientationAt a) : _root_.Orientation ℝ E ι) =
      _root_.Orientation.map ι (hfy.mfderivToContinuousLinearEquiv (NeZero.ne n)).toLinearEquiv
        (oy.orientationAt b) := by
  subst hψa
  obtain ⟨B, hB, hBo⟩ := hψ
  have hψd : MDifferentiableAt I' I' ψ a := mdifferentiableAt_of_isInvertible_mfderiv ⟨B, hB⟩
  have h₂ := mfderiv_comp a (hfy.mdifferentiableAt (NeZero.ne n)) hψd
  have h₃ : (mfderiv I' I fx a : E' →L[ℝ] E) = (mfderiv I' I (fy ∘ ψ) a : E' →L[ℝ] E) := by
    rw [heq.symm.mfderiv_eq]
    rfl
  have hL : ((hfx.mfderivToContinuousLinearEquiv (NeZero.ne n)).toLinearEquiv : E' ≃ₗ[ℝ] E) =
      (B.toLinearEquiv.trans (hfy.mfderivToContinuousLinearEquiv (NeZero.ne n)).toLinearEquiv :
        E' ≃ₗ[ℝ] E) := by
    ext v
    have h4 := congrArg (fun L : E' →L[ℝ] E ↦ L v) (h₃.trans h₂)
    have hBv : (B v : E') = (mfderiv I' I' ψ a : E' →L[ℝ] E') v :=
      congrArg (fun L : E' →L[ℝ] E' ↦ L v) hB
    change (mfderiv I' I fx a : E' →L[ℝ] E) v = (mfderiv I' I fy (ψ a) : E' →L[ℝ] E) (B v)
    rw [hBv]
    exact h4
  rw [← hBo, ← _root_.Orientation.map_trans]
  exact congrArg (fun L : E' ≃ₗ[ℝ] E ↦ (_root_.Orientation.map ι L (ox.orientationAt a) :
    _root_.Orientation ℝ E ι)) hL

/-- **Descending an orientation along a covering family of local diffeomorphisms.** -/
theorem exists_orientation_of_cover {J : Type*} (f : J → P → X) (U : J → Set P)
    (o : J → TauCeti.Manifold.Orientation I' P ι) (hU : ∀ j, IsOpen (U j))
    (hf : ∀ j, ∀ w ∈ U j, IsLocalDiffeomorphAt I' I n (f j) w)
    (hcov : ∀ q, ∃ j, ∃ w ∈ U j, f j w = q)
    (hcompat : ∀ j j' w w' (hw : w ∈ U j) (hw' : w' ∈ U j'), f j w = f j' w' →
      (_root_.Orientation.map ι ((hf j w hw).mfderivToContinuousLinearEquiv (NeZero.ne n)).toLinearEquiv
          ((o j).orientationAt w) : _root_.Orientation ℝ E ι) =
        _root_.Orientation.map ι
          ((hf j' w' hw').mfderivToContinuousLinearEquiv (NeZero.ne n)).toLinearEquiv
          ((o j').orientationAt w'))
    (hι : Fintype.card ι = finrank ℝ E) :
    ∃ oX : TauCeti.Manifold.Orientation I X ι,
      ∀ j, ∀ w ∈ U j, IsOrientationPreservingAt (o j) oX (f j) w := by
  classical
  choose j₀ w₀ hw₀ hfw₀ using hcov
  let ori : ∀ q : X, _root_.Orientation ℝ (TangentSpace I q) ι := fun q ↦
    (_root_.Orientation.map ι
      ((hf (j₀ q) (w₀ q) (hw₀ q)).mfderivToContinuousLinearEquiv (NeZero.ne n)).toLinearEquiv
      ((o (j₀ q)).orientationAt (w₀ q)) : _root_.Orientation ℝ E ι)
  have hkey : ∀ j w (hw : w ∈ U j),
      _root_.Orientation.map ι ((hf j w hw).mfderivToContinuousLinearEquiv (NeZero.ne n)).toLinearEquiv
        ((o j).orientationAt w) = ori (f j w) := fun j w hw ↦
    hcompat j (j₀ (f j w)) w (w₀ (f j w)) hw (hw₀ _) (hfw₀ _).symm
  let oX : TauCeti.Manifold.Orientation I X ι :=
    ofVectorBundleOrientation
      (((finBasisOfFinrankEq ℝ E hι.symm).reindex (Fintype.equivFin ι).symm).orientation) hι
      ⟨ori, fun y₀ ↦ by
        obtain ⟨j, w, hw, rfl⟩ := (⟨j₀ y₀, w₀ y₀, hw₀ y₀, hfw₀ y₀⟩ :
          ∃ j, ∃ w ∈ U j, f j w = y₀)
        exact (hf j w hw).eventually_mapOrientation_eq (o j) ori
          (Filter.eventually_of_mem ((hU j).mem_nhds hw) fun w' hw' ↦
            ⟨(hf j w' hw').mfderivToContinuousLinearEquiv (NeZero.ne n), rfl, hkey j w' hw'⟩)⟩
  refine ⟨oX, fun j w hw ↦ ?_⟩
  refine (isOrientationPreservingAt_iff_of_coe_eq _ _ _ w
    ((hf j w hw).mfderivToContinuousLinearEquiv (NeZero.ne n)) rfl).2 ?_
  rw [orientationAt_ofVectorBundleOrientation]
  exact hkey j w hw

/-- **Orientation preservation propagates over a preconnected set** on which the map is a
local diffeomorphism. -/
theorem isOrientationPreservingAt_of_isPreconnected {o : TauCeti.Manifold.Orientation I' P ι}
    {o' : TauCeti.Manifold.Orientation I X ι} {f : P → X} {S : Set P}
    (hSc : IsPreconnected S) (hf : ∀ p ∈ S, IsLocalDiffeomorphAt I' I n f p) {p₀ : P}
    (hp₀ : p₀ ∈ S) (h₀ : IsOrientationPreservingAt o o' f p₀) :
    ∀ p ∈ S, IsOrientationPreservingAt o o' f p := by
  have hn1 : (1 : WithTop ℕ∞) ≤ n := ENat.one_le_iff_ne_zero_withTop.mpr (NeZero.ne n)
  have hsm : ∀ p ∈ S, ContMDiffAt I' I 1 f p := fun p hp => (hf p hp).contMDiffAt.of_le hn1
  have hsub : S ⊆ {p | ∀ᶠ p' in 𝓝 p, IsOrientationPreservingAt o o' f p'} ∪
      {p | ∀ᶠ p' in 𝓝 p, IsOrientationReversingAt o o' f p'} := by
    intro p hp
    rcases (hf p hp).isOrientationPreservingAt_or_isOrientationReversingAt (NeZero.ne n) o o'
      with h | h
    · exact Or.inl (eventually_isOrientationPreservingAt (hsm p hp) h)
    · exact Or.inr (eventually_isOrientationReversingAt (hsm p hp) h)
  have hdisj : Disjoint {p | ∀ᶠ p' in 𝓝 p, IsOrientationPreservingAt o o' f p'}
      {p | ∀ᶠ p' in 𝓝 p, IsOrientationReversingAt o o' f p'} :=
    Set.disjoint_left.2 fun p hu hv =>
      not_isOrientationPreservingAt_and_isOrientationReversingAt _ _ _ _
        ⟨hu.self_of_nhds, hv.self_of_nhds⟩
  have hne : (S ∩ {p | ∀ᶠ p' in 𝓝 p, IsOrientationPreservingAt o o' f p'}).Nonempty :=
    ⟨p₀, hp₀, eventually_isOrientationPreservingAt (hsm p₀ hp₀) h₀⟩
  have hall := hSc.subset_left_of_subset_union isOpen_setOfPred_eventually_nhds
    isOpen_setOfPred_eventually_nhds hdisj hsub hne
  exact fun p hp => (hall hp).self_of_nhds

end

section Transport

variable {E H : Type*} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}

/-- **Orientability transports along a smooth map with a smooth inverse.** The charted-space and
manifold instances are named so that two structures on the same type can be compared. -/
theorem orientable_of_contMDiff_inverse {X Y : Type*} [TopologicalSpace X] [TopologicalSpace Y]
    [cX : ChartedSpace H X] [cY : ChartedSpace H Y] [hX : IsManifold I ∞ X]
    [hY : IsManifold I ∞ Y] (f : X → Y) (g : Y → X)
    (hf : ContMDiff I I ∞ f) (hg : ContMDiff I I ∞ g) (hgf : LeftInverse g f)
    (hfg : RightInverse g f) (h : TauCeti.Orientable I Y) : TauCeti.Orientable I X := by
  obtain ⟨⟨oY⟩⟩ := h
  let Φ : X ≃ₘ⟮I, I⟯ Y :=
    { toFun := f, invFun := g, left_inv := hgf, right_inv := hfg,
      contMDiff_toFun := hf, contMDiff_invFun := hg }
  exact ⟨⟨oY.pullback (f := f) (hf.of_le (by simp))
    (fun x ↦ Φ.isInvertible_mfderiv (by simp) (x := x)) (Fintype.card_fin _)⟩⟩

end Transport

end CDCompact.QMT
