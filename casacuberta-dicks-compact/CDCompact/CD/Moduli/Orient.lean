/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Lie.Orient
import CDCompact.CD.Moduli.Smooth
import CDCompact.CD.Moduli.General

/-!
# Orientability of the moduli

Every Lie group is orientable (`CDCompact.orientable_lieGroup`, `Shared/Geometry/Lie/Orient.lean`).
Hence the moduli `M = ∏_e C_𝔾(ρ₀(G_e))` is orientable (`BrownData.orientable_moduli`), and
`M̄ = M/ℋ` is orientable when the gauge group is connected (`BrownData.orientableModuliBar`).

## Source

[SC25, Cor. 5.4], orientability.
-/

open scoped Manifold ContDiff
open Bundle

namespace BrownData

noncomputable section

open CDCompact CDCompact.ClosedSubgroup

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

variable {G : Type} [Group G] {D : BrownData.{0, 0, 0} G} [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] {ρ₀ : G →* 𝔾}

/-- **The moduli `M = ∏_e C_𝔾(ρ₀(G_e))` is orientable** (it is a Lie group). -/
theorem orientable_moduli :
    TauCeti.Orientable (moduliModel D I ρ₀) (D.Moduli ρ₀) :=
  CDCompact.orientable_lieGroup

/-- The gauge group is path connected when all vertex centralizers are. -/
theorem connectedSpace_gauge (hv : ∀ v, IsPathConnected (D.vertexCentralizer ρ₀ v : Set 𝔾)) :
    ConnectedSpace (D.Gauge ρ₀) := by
  classical
  haveI : ∀ v, PathConnectedSpace (D.vertexCentralizer ρ₀ v) := fun v =>
    isPathConnected_iff_pathConnectedSpace.1 (hv v)
  let s : ∀ v : D.V, Set (D.vertexCentralizer ρ₀ v) :=
    fun v => if v = D.root then {1} else Set.univ
  have hs : ∀ v, IsPathConnected (s v) := by
    intro v
    by_cases h : v = D.root
    · simp only [s, h, ite_true]; exact isPathConnected_singleton _
    · simp only [s, h, ite_false]; exact isPathConnected_univ
  have heq : (D.gaugeSubgroup ρ₀ : Set (∀ v : D.V, D.vertexCentralizer ρ₀ v)) =
      Set.univ.pi s := by
    ext α
    simp only [SetLike.mem_coe, Set.mem_univ_pi, s]
    constructor
    · intro h v
      by_cases hv : v = D.root
      · subst hv; simpa using (show α D.root = 1 from h)
      · simp [hv]
    · intro h
      have := h D.root
      exact (show α D.root = 1 by simpa using this)
  have : IsPathConnected (D.gaugeSubgroup ρ₀ : Set (∀ v : D.V, D.vertexCentralizer ρ₀ v)) := by
    rw [heq]; exact IsPathConnected.pi hs
  haveI := isPathConnected_iff_pathConnectedSpace.1 this
  infer_instance

variable [CompactSpace 𝔾]

/-- **[SC25, Cor. 5.4], orientability of `M̄`, convenient form**: for any quotient-manifold datum
`d` and connected gauge group (orientability clause `QMT.quotientOrientable`). -/
theorem orientable_moduliBar_of_connected
    (d : QuotientManifoldData 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) (D.Gauge ρ₀)
      (D.Moduli ρ₀)) (hc : ConnectedSpace (D.Gauge ρ₀)) :
    letI := d.chartedSpace
    TauCeti.Orientable 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e))
      (D.ModuliBar ρ₀) :=
  D.quotientModuli_orientable d orientable_moduli hc

/-- **[SC25, Cor. 5.4], orientability.** If `𝔾` is compact and all vertex centralizers are path
connected, there is a quotient manifold structure on `M̄` (`QMT.quotientManifoldTheorem`) for
which `M̄` is orientable. (`M` is a Lie group, hence parallelizable and orientable; `ℋ` is
connected by `connectednessModuli`; apply `QMT.quotientOrientable`.) -/
theorem orientableModuliBar :
    (∀ v, IsPathConnected (D.vertexCentralizer ρ₀ v : Set 𝔾)) →
    ∃ d : QuotientManifoldData 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) (D.Gauge ρ₀)
        (D.Moduli ρ₀),
      letI := d.chartedSpace
      TauCeti.Orientable 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e))
        (D.ModuliBar ρ₀) := by
  intro hv
  obtain ⟨d, -⟩ := D.quotientModuli_smooth (I := I) (ρ₀ := ρ₀)
  exact ⟨d, D.quotientModuli_orientable d orientable_moduli (connectedSpace_gauge hv)⟩

end

end BrownData
