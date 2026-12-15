/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.EdgePathProof
import CDCompact.CD.RegularPoint.LinCombFixed
import CDCompact.CD.Dimension.CentralizerDim
import CDCompact.CD.RegularPoint.Defs

/-!
# Proof of [SC25, Prop. 9.2] (`regularPointOfSteps`, `k = 0`)

By `wordDifferentialEdgePath`, `d_𝟙 W = -∑ εᵢ Ad(ρ₀ aᵢ) ∘ d C_{eᵢ}`. Applying the identity
`1 = ∑ εᵢ aᵢ N(G_{eᵢ}) x_{eᵢ}` through the adjoint representation, every `X ∈ T_1 𝔾` is
`∑ εᵢ Ad(ρ₀ aᵢ) Yᵢ` with `Yᵢ = N(G_{eᵢ}) x_{eᵢ} X` fixed by `Ad(ρ₀ G_{eᵢ})`, hence (by
`lieAlgebraOfCentralizer`) in the image of `d C_{eᵢ}`.

## Source

[SC25, Prop. 9.2], case `k = 0`.
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.Comb BrownData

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

open TauCeti in
set_option maxHeartbeats 1600000 in
/-- **[SC25, Prop. 9.2] (case `k = 0`), general form.** Let `G` be finite and
`ω = (a₁e₁^{ε₁}, …, aₙeₙ^{εₙ})` a closed edge word at `v₀` admitting a **fixed-point combination**
`1 = ∑ᵢ εᵢ aᵢ N(G_{eᵢ}) x_{eᵢ}` in `ℤ[G]`. This is the conclusion of
`linearCombinationFixedPoints` when attaching a free orbit of 2-cells along `ω` gives an acyclic
complex. Then `𝟙` is a regular point of `W = ρ_·(i(ω)) : M → 𝔾`, for **every** `ρ₀`.

Proof route: by `wordDifferentialEdgePath`, `im d_𝟙 W = {∑ εᵢ Ad(ρ₀(aᵢ)) Xᵢ | Xᵢ ∈ T_1 C(ρ₀(G_{eᵢ}))}`
(with `Xᵢ` depending only on `eᵢ`). By `lieAlgebraOfCentralizer` the `T_1 C(ρ₀(G_e))` are the
`Ad`-fixed spaces `𝔤^{G_e}`. Letting the fixed-point combination act on `𝔤` through `Ad ∘ ρ₀`
writes every `X ∈ 𝔤` in that form, with `X_e = N(G_e) x_e X ∈ 𝔤^{G_e}`. -/
theorem regularPointOfSteps :
    Finite G →
    ∀ wd : Word c c.basepoint,
      (∃ x : c.E → MonoidAlgebra ℤ G,
        1 = (wd.steps.map fun st =>
          st.zsign • (MonoidAlgebra.of ℤ G st.elt * normElt (c.toBrownData.Ge st.edge) *
            x st.edge)).sum) →
      IsRegularPoint (moduliModel c.toBrownData I ρ₀) I
        (fun τ : c.toBrownData.Moduli ρ₀ => c.toBrownData.repr ρ₀ τ wd.iClosed) 1 := by
  intro hfin wd ⟨x, hx⟩
  classical
  haveI : Fintype G := Fintype.ofFinite G
  let ρZ : G →* Module.End ℤ E :=
    { toFun := fun g => ((Ad I (ρ₀ g)).toLinearMap).restrictScalars ℤ
      map_one' := by ext v; simp [Ad_one]
      map_mul' := fun a b => by ext v; simp [Ad_mul] }
  let Φ : MonoidAlgebra ℤ G →ₐ[ℤ] Module.End ℤ E := MonoidAlgebra.lift ℤ (Module.End ℤ E) G ρZ
  have hΦ : ∀ g : G, Φ (MonoidAlgebra.of ℤ G g) = ρZ g := fun g => by simp [Φ]
  show Function.Surjective (mfderiv (moduliModel c.toBrownData I ρ₀) I
    (fun τ : c.toBrownData.Moduli ρ₀ => c.toBrownData.repr ρ₀ τ wd.iClosed) 1)
  intro X0
  let Y : c.E → E := fun e => Φ (normElt (c.toBrownData.Ge e) * x e) X0
  have hYfix : ∀ e, ∀ h ∈ ρ₀ '' ((c.toBrownData.Ge e : Subgroup G) : Set G),
      dM I I (fun y : 𝔾 => h * y * h⁻¹) 1 (Y e) = Y e := by
    rintro e _ ⟨g, hg, rfl⟩
    show Ad I (ρ₀ g) (Y e) = Y e
    have h1 : MonoidAlgebra.of ℤ G g * (normElt (c.toBrownData.Ge e) * x e) =
        normElt (c.toBrownData.Ge e) * x e := by
      rw [← mul_assoc, of_mul_normElt _ _ hg]
    have := congrArg (fun z => Φ z X0) h1
    simp only [map_mul, hΦ] at this
    show Ad I (ρ₀ g) (Φ (normElt (c.toBrownData.Ge e) * x e) X0) = Φ (normElt (c.toBrownData.Ge e) * x e) X0
    rw [map_mul]
    exact this
  have hu : ∀ e : c.toBrownData.E, ∃ u : EdgeModel (D := c.toBrownData) I ρ₀ e,
      dM 𝓘(ℝ, EdgeModel (D := c.toBrownData) I ρ₀ e) I (fun y : c.toBrownData.edgeCentralizer ρ₀ e => (y : 𝔾)) 1 u =
        Y e := by
    intro e
    have hS : (ρ₀ '' ((c.toBrownData.Ge e : Subgroup G) : Set G)).Finite :=
      Set.Finite.image _ (Set.toFinite _)
    have h := lieAlgebraOfCentralizer E H I 𝔾 _ hS
    exact (Set.ext_iff.1 h (Y e)).2 (hYfix e)
  choose u hu using hu
  let W : ∀ e : c.toBrownData.E, EdgeModel (D := c.toBrownData) I ρ₀ e := fun e => u e
  have hdC : ∀ e : c.toBrownData.E, c.toBrownData.dC I ρ₀ e W = Y e := by
    intro e
    rw [← BrownData.dCoord_eq]
    exact hu e
  have hlist : ∀ l : List (Step c),
      ((l.map fun st => st.sign • c.toBrownData.adCoord I ρ₀ st.elt st.edge).sum) W =
        Φ ((l.map fun st => st.zsign • (MonoidAlgebra.of ℤ G st.elt *
          normElt (c.toBrownData.Ge st.edge) * x st.edge)).sum) X0 := by
    intro l
    induction l with
    | nil =>
      simp only [List.map_nil, List.sum_nil, map_zero]
      rfl
    | cons st l ih =>
      rw [List.map_cons, List.sum_cons, List.map_cons, List.sum_cons, ContinuousLinearMap.add_apply,
        map_add, ih]
      erw [LinearMap.add_apply]
      congr 1
      erw [adCoord_eq]
      rw [ContinuousLinearMap.smul_apply, ContinuousLinearMap.comp_apply,
        hdC (Step.edge c st), map_zsmul]
      have hY' : (Φ (MonoidAlgebra.of ℤ G (Step.elt c st) *
          normElt (c.toBrownData.Ge (Step.edge c st)) * x (Step.edge c st))) X0 =
          Ad I (ρ₀ (Step.elt c st)) (Y (Step.edge c st)) := by
        simp only [map_mul, hΦ, Y]
        rfl
      have hz : ∀ (n : ℤ) (f : Module.End ℤ E), (n • f) X0 = n • f X0 := fun n f => rfl
      rw [hz, hY']
      cases st <;> simp [Step.sign, Step.zsign]
  have hmain := hlist wd.steps
  have hword := c.wordDifferentialEdgePath I ρ₀ wd
  refine ⟨-W, ?_⟩
  have e1 : (mfderiv (moduliModel c.toBrownData I ρ₀) I
      (fun τ : c.toBrownData.Moduli ρ₀ => c.toBrownData.repr ρ₀ τ wd.iClosed) 1) =
      -((wd.steps.map fun st => st.sign • c.toBrownData.adCoord I ρ₀ st.elt st.edge).sum) := hword
  rw [e1]
  have hneg : ∀ (L : (∀ e : c.toBrownData.E, EdgeModel (D := c.toBrownData) I ρ₀ e) →L[ℝ] E)
      (w : ∀ e : c.toBrownData.E, EdgeModel (D := c.toBrownData) I ρ₀ e), (-L) (-w) = L w :=
    fun L w => by rw [ContinuousLinearMap.neg_apply, L.map_neg, neg_neg]
  refine (hneg _ W).trans ?_
  rw [hmain, ← hx, map_one]
  rfl

end

end IsGGraph.Choices
