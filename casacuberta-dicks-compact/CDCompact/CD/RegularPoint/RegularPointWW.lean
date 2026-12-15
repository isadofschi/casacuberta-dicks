/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.RankWordProof
import CDCompact.Shared.Geometry.Lie.PiDeriv
import CDCompact.CD.RegularPoint.Defs

/-!
# Proof of [SC25, Prop. 9.3] (`regularPointWW`)

From `rankWordMaps` at `p = 𝟙`: `ker d W ≤ ker d X`; if `d X` is onto the finite-dimensional space
`E^k` then so is `d W` (rank–nullity).

## Source

[SC25, Prop. 9.3, Cor. 9.4].
-/

open scoped Manifold ContDiff
open CDCompact

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G) [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

open TauCeti in
/-- **[SC25, Prop. 9.3], general form.** Let `w, x : Fin k → Γ` with `w i ∈ N = ker φ` and
`x j ∈ ⟪w⟫^Γ [N, N]`. If `𝟙` is a regular point of `X = (ρ_τ(x_j))_j : M → 𝔾^k`, it is one of
`W = (ρ_τ(w_j))_j`.

Proof route: `rankWordMaps` at `p = 𝟙` (`ρ_𝟙 = ρ₀ ∘ φ` kills `N`, `repr_one`), with
`contMDiff_repr_apply`. -/
theorem regularPointWW :
    ∀ (k : ℕ) (w x : Fin k → D.Γ), (∀ i, w i ∈ D.φ.ker) →
      (∀ j, x j ∈ Subgroup.normalClosure (Set.range w) ⊔ ⁅D.φ.ker, D.φ.ker⁆) →
      IsRegularPoint (moduliModel D I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
          (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (x j)) 1 →
        IsRegularPoint (moduliModel D I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
          (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (w j)) 1 := by
  intro k w x hw hx hX
  have hker := rankWordMaps D.Γ E H I 𝔾 (∀ e : D.E, EdgeModel I ρ₀ e) (ModelPi fun e : D.E => EdgeModel I ρ₀ e)
    (moduliModel D I ρ₀) (D.Moduli ρ₀) (fun τ => D.repr ρ₀ τ)
    (fun γ => contMDiff_repr_apply γ) D.φ.ker inferInstance 1
    (fun γ hγ => by
      rw [repr_one]
      exact MonoidHom.mem_ker.2 (by simp [MonoidHom.mem_ker.1 hγ])) k w x hw hx
  have hXs : Function.Surjective (mfderiv (moduliModel D I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
      (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (x j)) 1) := hX
  show Function.Surjective (mfderiv (moduliModel D I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
      (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (w j)) 1)
  set f := dM (moduliModel D I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
    (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (w j)) 1 with hf
  set g := dM (moduliModel D I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
    (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (x j)) 1 with hg
  have h1 := LinearMap.finrank_range_add_finrank_ker f.toLinearMap
  have h2 := LinearMap.finrank_range_add_finrank_ker g.toLinearMap
  have h3 : Module.finrank ℝ (LinearMap.ker f.toLinearMap) ≤
      Module.finrank ℝ (LinearMap.ker g.toLinearMap) := Submodule.finrank_mono hker
  have h4 : LinearMap.range g.toLinearMap = ⊤ := LinearMap.range_eq_top.2 hXs
  have h5 : LinearMap.range f.toLinearMap = ⊤ := by
    apply Submodule.eq_top_of_finrank_eq
    have := Submodule.finrank_le (LinearMap.range f.toLinearMap)
    rw [h4, finrank_top] at h2
    omega
  exact LinearMap.range_eq_top.1 h5

open TauCeti in
/-- **[SC25, Cor. 9.4], general form.** For any quotient manifold structure on `M̄` (with `p`
a submersion and `W̄` smooth), regularity of `W` at `𝟙` gives regularity of `W̄` at `𝟙̄ = p(𝟙)`.

Proof route: `W = W̄ ∘ p`, the chain rule, and `QuotientManifoldData.contMDiff_iff` for the
smoothness of `W̄`. -/
theorem regularPointWWbar :
    ∀ d : QuotientManifoldData 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) (D.Gauge ρ₀)
        (D.Moduli ρ₀),
      letI := d.chartedSpace
      ∀ (k : ℕ) (w : Fin k → D.Γ),
        IsRegularPoint (moduliModel D I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
            (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (w j)) 1 →
          IsRegularPoint 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e))
            (ModelWithCorners.pi fun _ : Fin k => I)
            (fun x : D.ModuliBar ρ₀ => fun j => (WBar (w j) x : 𝔾)) (moduliBarMk 1) := by
  intro d
  letI := d.chartedSpace
  intro k w hW
  have hsm : ContMDiff 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e))
      (ModelWithCorners.pi fun _ : Fin k => I) ∞
      (fun x : D.ModuliBar ρ₀ => fun j => (WBar (w j) x : 𝔾)) := by
    refine (d.contMDiff_iff (ModelWithCorners.pi fun _ : Fin k => I) _).2 ?_
    exact contMDiff_pi_iff.2 fun j => contMDiff_repr_apply (w j)
  have hmk : ContMDiff (moduliModel D I ρ₀)
      𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)) ∞
      (moduliBarMk : D.Moduli ρ₀ → D.ModuliBar ρ₀) :=
    (d.contMDiff_iff 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)) id).1 contMDiff_id
  have hcomp := mfderiv_comp (1 : D.Moduli ρ₀) ((hsm.mdifferentiable (by simp)) (moduliBarMk 1))
    ((hmk.mdifferentiable (by simp)) 1)
  have hW' : Function.Surjective (mfderiv (moduliModel D I ρ₀) (ModelWithCorners.pi fun _ : Fin k => I)
      (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (w j)) 1) := hW
  have e : ((fun x : D.ModuliBar ρ₀ => fun j => (WBar (w j) x : 𝔾)) ∘ moduliBarMk) =
      (fun τ : D.Moduli ρ₀ => fun j => D.repr ρ₀ τ (w j)) := rfl
  rw [e] at hcomp
  rw [hcomp] at hW'
  exact Function.Surjective.of_comp hW'

end

end BrownData
