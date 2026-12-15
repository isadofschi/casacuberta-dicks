/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Dimension.CentralizerDim
import CDCompact.Shared.Geometry.Lie.ClosedSubgroupLieAlgebra
import CDCompact.CD.Moduli.Smooth
import CDCompact.CD.Dimension.Defs
import CDCompact.Shared.Geometry.Lie.PiDeriv
import CDCompact.CD.Moduli.Defs

/-!
# Dimension of the gauge group ([SC25, Prop. 8.3], `dimModuliGauge`)

## Source

The gauge-group count in [SC25, Prop. 8.3].
-/

open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

open CDCompact CDCompact.Comb CDCompact.ClosedSubgroup TauCeti TauCeti.Lie

variable {Γ : Type} [Group Γ] (D : BrownData.{0, 0, 0} Γ) [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : Γ →* 𝔾)

/-- The image of `d₁` of the inclusion of the gauge group is `{X | X_{v₀} = 0}`. -/
theorem range_dM_gauge :
    letI := chartedSpace (vertexProdModel D I ρ₀) (isClosed_gaugeSubgroup (D := D) (ρ₀ := ρ₀))
    Set.range (dM 𝓘(ℝ, GaugeModel D I ρ₀) (vertexProdModel D I ρ₀)
      (fun α : D.Gauge ρ₀ => (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v)) 1) =
      {X | X D.root = 0} := by
  letI := chartedSpace (vertexProdModel D I ρ₀) (isClosed_gaugeSubgroup (D := D) (ρ₀ := ρ₀))
  have hval : ContMDiff 𝓘(ℝ, GaugeModel D I ρ₀) (vertexProdModel D I ρ₀) ∞
      (fun α : D.Gauge ρ₀ => (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v)) :=
    contMDiff_subtypeVal (vertexProdModel D I ρ₀) isClosed_gaugeSubgroup
  have hvd := (hval.mdifferentiable (by simp)) (1 : D.Gauge ρ₀)
  ext X
  constructor
  · rintro ⟨w, rfl⟩
    have hA : MDifferentiableAt (vertexProdModel D I ρ₀) 𝓘(ℝ, VertexModel I ρ₀ D.root)
        (fun p : ∀ v : D.V, D.vertexCentralizer ρ₀ v => p D.root)
        ((fun α : D.Gauge ρ₀ => (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v)) 1) :=
      mdifferentiableAt_apply
    have hcomp := mfderiv_comp (1 : D.Gauge ρ₀) hA hvd
    have hconst : ((fun p : ∀ v : D.V, D.vertexCentralizer ρ₀ v => p D.root) ∘
        fun α : D.Gauge ρ₀ => (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v)) =
        fun _ => (1 : D.vertexCentralizer ρ₀ D.root) := funext fun α => α.2
    rw [hconst, mfderiv_const] at hcomp
    have := congrArg (fun L => L w) hcomp
    exact ((mfderiv_apply_pi (Ii := fun v => 𝓘(ℝ, VertexModel I ρ₀ v)) D.root _ _).symm).trans
      this.symm
  · intro hX
    have hX' : X D.root = 0 := hX
    refine mem_range_dM_of_exp_mem (I := vertexProdModel D I ρ₀) (D.gaugeSubgroup ρ₀)
      isClosed_gaugeSubgroup X fun t => ?_
    let φ : ContMDiffMonoidMorphism (vertexProdModel D I ρ₀) 𝓘(ℝ, VertexModel I ρ₀ D.root) ∞
        (∀ v : D.V, D.vertexCentralizer ρ₀ v) (D.vertexCentralizer ρ₀ D.root) :=
      { toMonoidHom := Pi.evalMonoidHom _ D.root
        contMDiff_toFun := contMDiff_apply }
    have h1 := ContMDiffMonoidMorphism.map_mulInvariantExp (I := vertexProdModel D I ρ₀)
      (I' := 𝓘(ℝ, VertexModel I ρ₀ D.root)) φ (t • X)
    have h2 : mfderiv (vertexProdModel D I ρ₀) 𝓘(ℝ, VertexModel I ρ₀ D.root) φ 1 (t • X) = 0 := by
      have := mfderiv_apply_pi (Ii := fun v => 𝓘(ℝ, VertexModel I ρ₀ v)) D.root
        (1 : ∀ v : D.V, D.vertexCentralizer ρ₀ v) (t • X)
      refine this.trans ?_
      simp [hX']
      rfl
    rw [h2] at h1
    have h3 : (mulInvariantExp (I := vertexProdModel D I ρ₀) (G := ∀ v : D.V, D.vertexCentralizer ρ₀ v) (t • X)) D.root = 1 := by
      have := h1.trans mulInvariantExp_zero
      exact this
    exact h3

theorem finrank_gauge_add :
    Module.finrank ℝ (GaugeModel D I ρ₀) + Module.finrank ℝ (VertexModel I ρ₀ D.root) =
      ∑ v : D.V, Module.finrank ℝ (VertexModel I ρ₀ v) := by
  classical
  letI := chartedSpace (vertexProdModel D I ρ₀) (isClosed_gaugeSubgroup (D := D) (ρ₀ := ρ₀))
  have hinj := injective_dM_subtypeVal (I := vertexProdModel D I ρ₀) (D.gaugeSubgroup ρ₀)
    isClosed_gaugeSubgroup
  let f : GaugeModel D I ρ₀ →ₗ[ℝ] (∀ v : D.V, VertexModel I ρ₀ v) :=
    (dM 𝓘(ℝ, GaugeModel D I ρ₀) (vertexProdModel D I ρ₀)
      (fun α : D.Gauge ρ₀ => (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v)) 1).toLinearMap
  have hrange : LinearMap.range f = LinearMap.ker (LinearMap.proj D.root :
      (∀ v : D.V, VertexModel I ρ₀ v) →ₗ[ℝ] VertexModel I ρ₀ D.root) := by
    ext X
    have := Set.ext_iff.1 (range_dM_gauge D I ρ₀) X
    simp only [Set.mem_range, Set.mem_setOf_eq] at this
    simpa [LinearMap.mem_range, LinearMap.mem_ker, f] using this
  have h1 := LinearMap.finrank_range_add_finrank_ker (LinearMap.proj D.root :
      (∀ v : D.V, VertexModel I ρ₀ v) →ₗ[ℝ] VertexModel I ρ₀ D.root)
  have hsurj : LinearMap.range (LinearMap.proj D.root :
      (∀ v : D.V, VertexModel I ρ₀ v) →ₗ[ℝ] VertexModel I ρ₀ D.root) = ⊤ := by
    rw [LinearMap.range_eq_top]
    intro y
    exact ⟨Function.update 0 D.root y, by simp⟩
  rw [hsurj, finrank_top, Module.finrank_pi_fintype] at h1
  rw [← LinearMap.finrank_range_of_inj hinj, hrange]
  omega

/-- **The dimension count behind [SC25, Prop. 8.3].** `M = ∏_e C(ρ₀(G_e))` and
`ℋ = {α ∈ ∏_v C(ρ₀(G_v)) | α_{v₀} = 1}`, so

`dim M − dim ℋ = ∑_e dim C(ρ₀(G_e)) − ∑_v dim C(ρ₀(G_v)) + dim C(ρ₀(G_{v₀}))`.

Proof route: `finrank` of a product of models; `ℋ ≅ ∏_{v ≠ v₀} C(ρ₀(G_v))` as Lie groups, so its
Lie algebra is the corresponding product. -/
theorem dimModuliGauge :
    (Module.finrank ℝ (∀ e : D.E, EdgeModel I ρ₀ e) : ℤ) - Module.finrank ℝ (GaugeModel D I ρ₀) =
      ∑ e, (dimCent I ρ₀ (D.Ge e) : ℤ) - ∑ v, (dimCent I ρ₀ (D.Gv v) : ℤ) +
        dimCent I ρ₀ (D.Gv D.root) := by
  have h := finrank_gauge_add D I ρ₀
  have hE : Module.finrank ℝ (∀ e : D.E, EdgeModel I ρ₀ e) =
      ∑ e : D.E, Module.finrank ℝ (EdgeModel I ρ₀ e) := Module.finrank_pi_fintype ℝ
  rw [hE]
  have hV : ∀ v : D.V, (dimCent I ρ₀ (D.Gv v) : ℤ) = Module.finrank ℝ (VertexModel I ρ₀ v) :=
    fun v => rfl
  have hEd : ∀ e : D.E, (dimCent I ρ₀ (D.Ge e) : ℤ) = Module.finrank ℝ (EdgeModel I ρ₀ e) :=
    fun e => rfl
  simp only [hV, hEd]
  push_cast
  have h' : ((Module.finrank ℝ (GaugeModel D I ρ₀) : ℕ) : ℤ) +
      (Module.finrank ℝ (VertexModel I ρ₀ D.root) : ℤ) =
      ∑ v : D.V, (Module.finrank ℝ (VertexModel I ρ₀ v) : ℤ) := by exact_mod_cast h
  linarith

end BrownData
