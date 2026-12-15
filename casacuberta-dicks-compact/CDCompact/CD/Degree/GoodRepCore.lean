/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.RegularPoint.RegularPointWW
import CDCompact.CD.Degree.SecondPreimage
import CDCompact.CD.RegularPoint.Defs

/-!
# Proof of [SC25, Thm. 11.1], general core (`goodRepresentationCore`)

From `secondPreimageOfDegreeZero` (itself from `Degree.degreeRegularValue`).

## Source

[SC25, Thm. 11.1], general core; [PSC25, §5] concludes the same way.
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
/-- **[SC25, Thm. 11.1], general form.** Let `𝔾` be compact and connected, `M̄` carry a quotient
manifold structure, and `w : Fin k → N`. Suppose:
* `𝟙̄` is the only point of `M̄` with universal representation (`universalIsUnique`);
* `W̄ = (W̄_{w_j})_j : M̄ → 𝔾^k` has degree `0` for some orientations of equal dimension
  (e.g. by `degZeroW_of_insertions`);
* `𝟙̄` is a regular point of `W̄` (`regularPointWWbar`).

Then there is `τ̄ ≠ 𝟙̄` with `ρ̄_τ̄(w_j) = 1` for all `j`, and `ρ̄_τ̄` is not universal.

Proof route: `W̄(𝟙̄) = 1` (`repr_one`, `w_j ∈ N`); `secondPreimageOfDegreeZero` gives
`τ̄ ≠ 𝟙̄` in the fibre; uniqueness of the universal point. -/
theorem goodRepresentationCore [CompactSpace 𝔾] [ConnectedSpace 𝔾] :
    ∀ d : QuotientManifoldData 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) (D.Gauge ρ₀)
        (D.Moduli ρ₀),
      letI := d.chartedSpace
      haveI := d.isManifold
      ∀ (k n : ℕ) (w : Fin k → D.Γ), (∀ j, w j ∈ D.φ.ker) →
      (∀ τ : D.Moduli ρ₀, D.IsUniversal (D.repr ρ₀ τ) → moduliBarMk τ = moduliBarMk 1) →
      Module.finrank ℝ (QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)) = n →
      Module.finrank ℝ (Fin k → E) = n →
      ∀ (o : Manifold.Orientation 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀)
            (∀ e : D.E, EdgeModel I ρ₀ e)) (D.ModuliBar ρ₀) (Fin n))
        (o' : Manifold.Orientation (ModelWithCorners.pi fun _ : Fin k => I) (Fin k → 𝔾) (Fin n)),
        mappingDegree o o' (fun x : D.ModuliBar ρ₀ => fun j => (WBar (w j) x : 𝔾)) = 0 →
        IsRegularPoint 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e))
            (ModelWithCorners.pi fun _ : Fin k => I)
            (fun x : D.ModuliBar ρ₀ => fun j => (WBar (w j) x : 𝔾)) (moduliBarMk 1) →
        ∃ x : D.ModuliBar ρ₀, x ≠ moduliBarMk 1 ∧ (∀ j, WBar (w j) x = 1) ∧
          ¬ D.IsUniversal (reprBar x) := by
  intro d
  letI := d.chartedSpace
  haveI := d.isManifold
  intro k n w hw huniq hE hE' o o' hd0 hreg
  have hf : ContMDiff 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e))
      (ModelWithCorners.pi fun _ : Fin k => I) ∞
      (fun x : D.ModuliBar ρ₀ => fun j => (WBar (w j) x : 𝔾)) := by
    refine (d.contMDiff_iff (ModelWithCorners.pi fun _ : Fin k => I) _).2 ?_
    exact contMDiff_pi_iff.2 fun j => contMDiff_repr_apply (w j)
  obtain ⟨x', hne, hfx⟩ := secondPreimageOfDegreeZero n
    (QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)) _
    𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)) (D.ModuliBar ρ₀)
    (Fin k → E) _ (ModelWithCorners.pi fun _ : Fin k => I) (Fin k → 𝔾) hE hE' o o' _ hf hd0
    (moduliBarMk 1) hreg
  refine ⟨x', hne, fun j => ?_, ?_⟩
  · have h1 := congrFun hfx j
    have h2 : WBar (w j) (moduliBarMk 1 : D.ModuliBar ρ₀) = 1 := by
      rw [WBar_mk, repr_one]
      simp [MonoidHom.mem_ker.1 (hw j)]
    exact h1.trans h2
  · intro hU
    obtain ⟨τ, rfl⟩ := Quotient.mk_surjective x'
    exact hne (huniq τ hU)

end

end BrownData
