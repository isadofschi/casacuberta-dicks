/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.RegularPoint.RegularPointProof
import CDCompact.Shared.Geometry.Lie.PiDeriv
import CDCompact.Shared.Geometry.Lie.LieAlgCentralizer

/-!
# Regular points of several closed edge words

Generalization of `regularPointOfSteps` to a finite family of closed edge words: if every
`Z : Fin k → T_1 𝔾` is `(∑ εᵢ Ad(ρ₀ aᵢ) Yᵢ)_j` with `Y_e` fixed by `Ad(ρ₀ G_e)`, then `𝟙` is a
regular point of `τ ↦ (ρ_τ(w_j))_j`.

## Source

The Lean statement generalizes [SC25, Prop. 9.2] to several closed edge words. It yields the regular
point
of [SC25, Props. 9.2–9.3, Cor. 9.4] and of [PSC25, Lemma 6.3] directly for the word maps, without
the rank lemma [SC25, Lemma 5.8].
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.Comb BrownData TauCeti

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace IsGGraph.Choices

noncomputable section

open CategoryTheory Quiver

variable {G : Type} {X : Type} [Group G] [Quiver.{1} X] [MulAction G X] [MulAction G (Edges X)]
  [IsGGraph G X] (c : Choices.{0, 0, 1, 0, 0} G X)
variable [Fintype c.toBrownData.E] [Fintype c.toBrownData.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

set_option maxHeartbeats 1600000 in
/-- **Regular point of several closed edge words.** The Lean statement generalizes [SC25, Prop.
9.2]: if every `Z : Fin k → T_1 𝔾` is a signed sum of `Ad`-translates of `Ad(ρ₀ G_e)`-fixed vectors
along the words, then `𝟙` is a regular point of `τ ↦ (ρ_τ(w_j))_j`. Used for [SC25, Theorem B]
and, through the descent of `Ad ∘ ρ`, for [PSC25, Lemma 6.3]. -/
theorem regularPointOfWords (hfin : Finite G) {k : ℕ}
    (wd : Fin k → Word c c.basepoint)
    (h : ∀ Z : Fin k → E, ∃ Y : c.E → E,
      (∀ e, ∀ g ∈ c.toBrownData.Ge e, Ad I (ρ₀ g) (Y e) = Y e) ∧
      ∀ j, (((wd j).steps.map fun st => st.sign • Ad I (ρ₀ st.elt) (Y st.edge)).sum) = Z j) :
    IsRegularPoint (moduliModel c.toBrownData I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
      (fun τ : c.toBrownData.Moduli ρ₀ => fun j => c.toBrownData.repr ρ₀ τ (wd j).iClosed) 1 := by
  classical
  haveI : Fintype G := Fintype.ofFinite G
  show Function.Surjective (mfderiv (moduliModel c.toBrownData I ρ₀)
    (ModelWithCorners.pi fun _ : Fin k => I)
    (fun τ : c.toBrownData.Moduli ρ₀ => fun j => c.toBrownData.repr ρ₀ τ (wd j).iClosed) 1)
  intro Z0
  obtain ⟨Y, hY, hYs⟩ := h Z0
  have hu : ∀ e : c.toBrownData.E, ∃ u : EdgeModel (D := c.toBrownData) I ρ₀ e,
      dM 𝓘(ℝ, EdgeModel (D := c.toBrownData) I ρ₀ e) I
        (fun y : c.toBrownData.edgeCentralizer ρ₀ e => (y : 𝔾)) 1 u = Y e := by
    intro e
    have hS : (ρ₀ '' ((c.toBrownData.Ge e : Subgroup G) : Set G)).Finite :=
      Set.Finite.image _ (Set.toFinite _)
    have hfix : ∀ h ∈ ρ₀ '' ((c.toBrownData.Ge e : Subgroup G) : Set G),
        dM I I (fun y : 𝔾 => h * y * h⁻¹) 1 (Y e) = Y e := by
      rintro _ ⟨g, hg, rfl⟩
      show Ad I (ρ₀ g) (Y e) = Y e
      exact hY e g hg
    have h' := lieAlgebraOfCentralizer E H I 𝔾 _ hS
    exact (Set.ext_iff.1 h' (Y e)).2 hfix
  choose u hu using hu
  let W : ∀ e : c.toBrownData.E, EdgeModel (D := c.toBrownData) I ρ₀ e := fun e => u e
  have hdC : ∀ e : c.toBrownData.E, c.toBrownData.dC I ρ₀ e W = Y e := by
    intro e
    rw [← BrownData.dCoord_eq]
    exact hu e
  have hlist : ∀ l : List (Step c),
      ((l.map fun st => st.sign • c.toBrownData.adCoord I ρ₀ st.elt st.edge).sum) W =
        (l.map fun st => st.sign • Ad I (ρ₀ st.elt) (Y st.edge)).sum := by
    intro l
    induction l with
    | nil => simp only [List.map_nil, List.sum_nil]; rfl
    | cons st l ih =>
      rw [List.map_cons, List.sum_cons, List.map_cons, List.sum_cons,
        ContinuousLinearMap.add_apply, ih]
      congr 1
      erw [adCoord_eq]
      rw [ContinuousLinearMap.smul_apply, ContinuousLinearMap.comp_apply, hdC (Step.edge c st)]
  have hsm : ContMDiff (moduliModel c.toBrownData I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I) ∞
      (fun τ : c.toBrownData.Moduli ρ₀ => fun j => c.toBrownData.repr ρ₀ τ (wd j).iClosed) :=
    contMDiff_pi_iff.2 fun j => contMDiff_repr_apply (wd j).iClosed
  have hdiff := hsm.mdifferentiableAt (by simp) (x := 1)
  refine ⟨-W, ?_⟩
  funext j
  rw [mfderiv_pi_component hdiff j]
  have hword := c.wordDifferentialEdgePath I ρ₀ (wd j)
  have e1 : (mfderiv (moduliModel c.toBrownData I ρ₀) I
      (fun τ : c.toBrownData.Moduli ρ₀ => c.toBrownData.repr ρ₀ τ (wd j).iClosed) 1) =
      -(((wd j).steps.map fun st => st.sign • c.toBrownData.adCoord I ρ₀ st.elt st.edge).sum) :=
    hword
  have e2 : (fun z : c.toBrownData.Moduli ρ₀ => (fun j => c.toBrownData.repr ρ₀ z (wd j).iClosed) j)
      = fun τ : c.toBrownData.Moduli ρ₀ => c.toBrownData.repr ρ₀ τ (wd j).iClosed := rfl
  rw [e2, e1]
  have hneg : ∀ (L : (∀ e : c.toBrownData.E, EdgeModel (D := c.toBrownData) I ρ₀ e) →L[ℝ] E)
      (w : ∀ e : c.toBrownData.E, EdgeModel (D := c.toBrownData) I ρ₀ e), (-L) (-w) = L w :=
    fun L w => by rw [ContinuousLinearMap.neg_apply, L.map_neg, neg_neg]
  refine (hneg _ W).trans ?_
  rw [hlist, hYs j]

/-- The same, phrased through the representation `adRep I ρ₀` and `fixedSub`. -/
theorem regularPointOfWords' (hfin : Finite G) {k : ℕ}
    (wd : Fin k → Word c c.basepoint)
    (h : ∀ Z : Fin k → E, ∃ Y : c.E → E,
      (∀ e, Y e ∈ fixedSub (adRep I ρ₀) (c.toBrownData.Ge e)) ∧
      ∀ j, (((wd j).steps.map fun st => st.sign • adRep I ρ₀ st.elt (Y st.edge)).sum) = Z j) :
    IsRegularPoint (moduliModel c.toBrownData I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
      (fun τ : c.toBrownData.Moduli ρ₀ => fun j => c.toBrownData.repr ρ₀ τ (wd j).iClosed) 1 := by
  refine regularPointOfWords c I ρ₀ hfin wd fun Z => ?_
  obtain ⟨Y, hY, hs⟩ := h Z
  refine ⟨Y, fun e g hg => ?_, hs⟩
  have := (Submodule.mem_iInf _).1 (hY e) ⟨g, hg⟩
  have h2 := sub_eq_zero.1 (LinearMap.mem_ker.1 this)
  exact h2

end

end IsGGraph.Choices
