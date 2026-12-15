/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Degree.WordMapsThroughY
import CDCompact.CD.Degree.GoodRepCore
import CDCompact.CD.RegularPoint.Defs
import CDCompact.Shared.Geometry.Lie.PiLieGroup
import CDCompact.CD.Moduli.General
import CDCompact.Shared.Geometry.Manifold.Degree.Clauses

/-!
# A generic criterion for `deg Ȳ = 0` ([SC25, Prop. 10.3 + Cor. 10.4])

Let `c, c'` be admissible insertions. By `equivariantHomotopyToDeformation` every component
`W̄_{x_{y_j}}` of `Ȳ` is homotopic on `M̄` to the map `Z̄_j` induced by the gauge-invariant
`deformX c c' (y j)`. If one `deformX c c' (y j₀)` is not onto, then `Z̄ = (Z̄_j)_j` is not onto,
a value off its range is regular with empty fibre, so `deg Z̄ = 0` (`Degree.degreeRegularValue`) and
`deg Ȳ = deg Z̄ = 0` (`Degree.degreeHomotopyInvariant`). No product formula for the degree is used.

* `BrownData.contMDiff_tauVc`, `BrownData.contMDiff_deformX`: smoothness on `M`.
* `BrownData.degZeroY_of_insertions`: `deg Ȳ = 0`.
* `BrownData.degZeroW_of_insertions`: `deg W̄ = 0` for every `w : Fin k → Γ` (adds `Degree.degreeComp`;
  without `DegreeProd`).

## Source

The Lean statement generalizes [SC25, Prop. 10.3, Cor. 10.4]. [SC25] computes the degree using the
splitting
`M̄_k = M̄₀ × 𝔾^k`, the normalization of [SC25, Cor. 3.5], and the product and inverse rules for
degrees. Here only the non-surjectivity of one deformed edge map is used. The same statement gives
the step from `deg Ȳ₀ = 0` ([PSC25, §7]) to `deg W̄ = 0` in [PSC25, §5]; this module is
that step, for both papers.
-/

open scoped Manifold ContDiff
open CDCompact TauCeti

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G) [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

omit [Fintype D.V] in
/-- `τ ↦ tauVc τ c v` is smooth on `M`. -/
theorem contMDiff_tauVc (c : D.V → 𝔾) (v : D.V) :
    ContMDiff (moduliModel D I ρ₀) I ∞ fun τ : D.Moduli ρ₀ => D.tauVc ρ₀ τ c v := by
  induction v using D.tree_induction with
  | hroot =>
    have hfun : (fun τ : D.Moduli ρ₀ => D.tauVc ρ₀ τ c D.root) = fun _ => c D.root := by
      funext τ; exact tauVc_root τ c
    rw [hfun]
    exact contMDiff_const
  | hstep v e h ih =>
    have hfun : (fun τ : D.Moduli ρ₀ => D.tauVc ρ₀ τ c v) =
        fun τ => c v * ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) * D.tauVc ρ₀ τ c (D.src e) := by
      funext τ; exact tauVc_par τ c h
    rw [hfun]
    have hc : ContMDiff (moduliModel D I ρ₀) I ∞ fun _ : D.Moduli ρ₀ => c v := contMDiff_const
    have he : ContMDiff (moduliModel D I ρ₀) I ∞
        fun τ : D.Moduli ρ₀ => ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) := contMDiff_coord e
    have h2 : ContMDiff (moduliModel D I ρ₀) I ∞
        fun τ : D.Moduli ρ₀ => c v * ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) := hc.mul he
    exact h2.mul ih

omit [Fintype D.V] in
/-- The deformed edge map `τ ↦ deformX c c' η τ` is smooth on `M`. -/
theorem contMDiff_deformX (c c' : D.V → 𝔾) (η : D.E) :
    ContMDiff (moduliModel D I ρ₀) I ∞ (D.deformX ρ₀ c c' η) := by
  show ContMDiff (moduliModel D I ρ₀) I ∞ fun τ : D.Moduli ρ₀ =>
    (D.tauVc ρ₀ τ c (D.src η))⁻¹ * ((τ η : D.edgeCentralizer ρ₀ η) : 𝔾)⁻¹ * ρ₀ (D.g η) *
      D.tauVc ρ₀ τ c' (D.tgt η)
  exact ((((contMDiff_tauVc D I ρ₀ c _).inv.mul (contMDiff_coord η).inv).mul
    contMDiff_const).mul (contMDiff_tauVc D I ρ₀ c' _))

/-- **Degree-zero criterion for `Ȳ`.** If the edge maps `W̄_{x_{y_j}}` can be deformed (by
admissible insertions `c`, `c'`) so that one deformed component is not onto, then
`deg Ȳ = 0`. The Lean statement generalizes [SC25, Prop. 10.3, Cor. 10.4]; used for both [SC25,
Theorem B] and [PSC25, Theorem C]. -/
theorem degZeroY_of_insertions [CompactSpace 𝔾] [PathConnectedSpace 𝔾]
    (d : QuotientManifoldData 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) (D.Gauge ρ₀)
      (D.Moduli ρ₀))
    (hcc : ∀ v, IsPathConnected (Set.centralizer (D.vertexCentralizer ρ₀ v : Set 𝔾)))
    (c c' : D.V → 𝔾) (hc : D.IsAdmissibleInsertion ρ₀ c) (hc' : D.IsAdmissibleInsertion ρ₀ c')
    (k n : ℕ) (y : Fin k → D.E)
    (hns : ∃ j₀ : Fin k,
      ¬ Function.Surjective (fun τ : D.Moduli ρ₀ => D.deformX ρ₀ c c' (y j₀) τ)) :
    letI := d.chartedSpace
    haveI := d.isManifold
    Module.finrank ℝ (QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)) = n →
    Module.finrank ℝ (Fin k → E) = n →
    ∀ (o : Manifold.Orientation 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀)
          (∀ e : D.E, EdgeModel I ρ₀ e)) (D.ModuliBar ρ₀) (Fin n))
      (o' : Manifold.Orientation (ModelWithCorners.pi fun _ : Fin k => I) (Fin k → 𝔾) (Fin n)),
      mappingDegree o o' (fun x : D.ModuliBar ρ₀ => fun j => (WBar (D.x (y j)) x : 𝔾)) = 0 := by
  letI := d.chartedSpace
  haveI := d.isManifold
  intro hE hE' o o'
  let Qm := QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)
  -- `Ȳ` is smooth
  have hY : ContMDiff 𝓘(ℝ, Qm) (ModelWithCorners.pi fun _ : Fin k => I) ∞
      (fun x : D.ModuliBar ρ₀ => fun j => (WBar (D.x (y j)) x : 𝔾)) :=
    (d.contMDiff_iff (ModelWithCorners.pi fun _ : Fin k => I) _).2
      (contMDiff_pi_iff.2 fun j => contMDiff_repr_apply (D.x (y j)))
  -- the invariant homotopies `W_{x_{y_j}} ≃ deformX c c' (y j)` on `M`
  have hF := fun j : Fin k => equivariantHomotopyToDeformation (D := D) (ρ₀ := ρ₀)
    inferInstance hcc c c' hc hc' (y j)
  choose F h0 h1 hinvF using hF
  -- `deformX` is gauge invariant (time-1 slice)
  have hinv : ∀ j (α : D.Gauge ρ₀) (τ : D.Moduli ρ₀),
      D.deformX ρ₀ c c' (y j) (gaugeAct τ α) = D.deformX ρ₀ c c' (y j) τ := by
    intro j α τ
    rw [← h1 j, ← h1 j, hinvF j α τ 1]
  -- `Z̄ : M̄ → 𝔾^k`
  let Z : D.ModuliBar ρ₀ → (Fin k → 𝔾) :=
    Quotient.lift (fun τ : D.Moduli ρ₀ => fun j => D.deformX ρ₀ c c' (y j) τ) (by
      rintro a b ⟨g, rfl⟩
      funext j
      exact hinv j g⁻¹ b)
  have hZ : ContMDiff 𝓘(ℝ, Qm) (ModelWithCorners.pi fun _ : Fin k => I) ∞ Z :=
    (d.contMDiff_iff (ModelWithCorners.pi fun _ : Fin k => I) Z).2
      (contMDiff_pi_iff.2 fun j => contMDiff_deformX D I ρ₀ c c' (y j))
  -- `Ȳ ≃ Z̄`
  have hhom : ContinuousMap.Homotopic ⟨_, hY.continuous⟩ ⟨Z, hZ.continuous⟩ := by
    refine ⟨{ toFun := fun p => fun j => descendProd (F j) (hinvF j) (p.2, p.1)
              continuous_toFun := continuous_pi fun j =>
                (continuous_descendProd (F j) (F j).continuous (hinvF j)).comp
                  (continuous_snd.prodMk continuous_fst)
              map_zero_left := fun x => ?_
              map_one_left := fun x => ?_ }⟩
    · obtain ⟨τ, rfl⟩ := Quotient.mk_surjective x
      funext j
      exact h0 j τ
    · obtain ⟨τ, rfl⟩ := Quotient.mk_surjective x
      funext j
      exact h1 j τ
  -- `Z̄` is not onto
  obtain ⟨j₀, hj₀⟩ := hns
  obtain ⟨g, hg⟩ := not_forall.1 hj₀
  have hz : (fun _ : Fin k => g) ∉ Set.range Z := by
    rintro ⟨x, hx⟩
    obtain ⟨τ, rfl⟩ := Quotient.mk_surjective x
    exact hg ⟨τ, congrFun hx j₀⟩
  have hZ0 : mappingDegree o o' Z = 0 := by
    rw [Degree.degreeRegularValue n _ _ _ _ _ _ _ _ hE hE' o o' Z hZ _
      (isRegularValue_of_notMem_range hz)]
    exact degreeAtRegularValue_of_notMem_range hz
  rw [Degree.degreeHomotopyInvariant n _ _ _ _ _ _ _ _ hE hE' o o' _ Z hY hZ hhom]
  exact hZ0

/-- **Degree zero for every word map.** Under the hypotheses of `degZeroY_of_insertions`, if
moreover `y` lists the non-tree edges, every `W̄ = (W̄_{w_j})_j : M̄ → 𝔾^k` has degree `0`
(`wordMapsThroughY` and `Degree.degreeComp`). This is the degree part of [SC25, Prop. 10.5],
without the product rule for degrees, and the step of [PSC25, §5] from `deg Ȳ₀ = 0` to
`deg W̄ = 0`. -/
theorem degZeroW_of_insertions [CompactSpace 𝔾] [PathConnectedSpace 𝔾]
    (d : QuotientManifoldData 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) (D.Gauge ρ₀)
      (D.Moduli ρ₀))
    (hcc : ∀ v, IsPathConnected (Set.centralizer (D.vertexCentralizer ρ₀ v : Set 𝔾)))
    (c c' : D.V → 𝔾) (hc : D.IsAdmissibleInsertion ρ₀ c) (hc' : D.IsAdmissibleInsertion ρ₀ c')
    (k n : ℕ) (y : Fin k → D.E) (hy : ∀ e, e ∉ D.T → ∃ j, y j = e)
    (hns : ∃ j₀ : Fin k,
      ¬ Function.Surjective (fun τ : D.Moduli ρ₀ => D.deformX ρ₀ c c' (y j₀) τ)) :
    letI := d.chartedSpace
    haveI := d.isManifold
    Module.finrank ℝ (QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)) = n →
    Module.finrank ℝ (Fin k → E) = n →
    ∀ (o : Manifold.Orientation 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀)
          (∀ e : D.E, EdgeModel I ρ₀ e)) (D.ModuliBar ρ₀) (Fin n))
      (o' : Manifold.Orientation (ModelWithCorners.pi fun _ : Fin k => I) (Fin k → 𝔾) (Fin n))
      (w : Fin k → D.Γ),
      mappingDegree o o' (fun x : D.ModuliBar ρ₀ => fun j => (WBar (w j) x : 𝔾)) = 0 := by
  letI := d.chartedSpace
  haveI := d.isManifold
  intro hE hE' o o' w
  have hdeg := degZeroY_of_insertions D I ρ₀ d hcc c c' hc hc' k n y hns hE hE' o o'
  let Qm := QuotientModel (GaugeModel D I ρ₀) (∀ e : D.E, EdgeModel I ρ₀ e)
  have hsmooth : ∀ v : Fin k → D.Γ, ContMDiff 𝓘(ℝ, Qm) (ModelWithCorners.pi fun _ : Fin k => I) ∞
      (fun x : D.ModuliBar ρ₀ => fun j => (WBar (v j) x : 𝔾)) := fun v =>
    (d.contMDiff_iff (ModelWithCorners.pi fun _ : Fin k => I) _).2
      (contMDiff_pi_iff.2 fun j => contMDiff_repr_apply (v j))
  have hwm := wordMapsThroughY D ρ₀ hcc k y hy
  choose u F h0 h1 using fun j => hwm (w j)
  let ut : (Fin k → 𝔾) → (Fin k → 𝔾) := fun v j => FreeGroup.lift (fun i => v i) (u j)
  have hut : ContMDiff (ModelWithCorners.pi fun _ : Fin k => I)
      (ModelWithCorners.pi fun _ : Fin k => I) ∞ ut :=
    contMDiff_pi_iff.2 fun j => contMDiff_freeGroup_lift I k (u j)
  have hY := hsmooth (fun j => D.x (y j))
  have hcompsm : ContMDiff 𝓘(ℝ, Qm) (ModelWithCorners.pi fun _ : Fin k => I) ∞
      (ut ∘ fun x : D.ModuliBar ρ₀ => fun j => (WBar (D.x (y j)) x : 𝔾)) := hut.comp hY
  have hhom : ContinuousMap.Homotopic ⟨_, (hsmooth w).continuous⟩ ⟨_, hcompsm.continuous⟩ := by
    refine ⟨{ toFun := fun p => fun j => F j (p.2, p.1)
              continuous_toFun := continuous_pi fun j => (F j).continuous.comp
                (continuous_snd.prodMk continuous_fst)
              map_zero_left := fun x => ?_
              map_one_left := fun x => ?_ }⟩
    · funext j; exact h0 j x
    · funext j; exact h1 j x
  have e1 := Degree.degreeHomotopyInvariant n _ _ _ _ _ _ _ _ hE hE' o o' _ _ (hsmooth w) hcompsm
    hhom
  have e2 := Degree.degreeComp n _ _ _ _ _ _ _ _ _ _ _ _ hE hE' hE' o o' o' _ ut hY hut
  rw [e1, e2, hdeg, mul_zero]

end

end BrownData
