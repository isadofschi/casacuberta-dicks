/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.Topology
import CDCompact.Shared.Geometry.Lie.ClosedSubgroupLie
import CDCompact.Shared.Geometry.Lie.PiLieGroup
import CDCompact.Shared.Geometry.Manifold.Quotient.Statement
import CDCompact.Shared.Geometry.Manifold.Quotient.Main
import CDCompact.Shared.Geometry.Manifold.Quotient.Orient

/-!
# The smooth moduli ([SC25, Thms. 5.2 and 5.3], smooth part)

Let `𝔾` be a finite-dimensional real Lie group (model `I`), Hausdorff. By Cartan's closed-subgroup
theorem (`CDCompact.ClosedSubgroup`), every centralizer `C_𝔾(ρ₀(G_e))` is a Lie group, so:

* the moduli `M = ∏_e C_𝔾(ρ₀(G_e))` is a manifold and a Lie group (product structure,
  `CDCompact.instLieGroupPi`);
* the gauge group `ℋ`, a closed subgroup of the Lie group `∏_v C_𝔾(ρ₀(G_v))`, is a Lie group;
* the gauge action `ℋ × M → M` is smooth (`BrownData.instContMDiffSMulGauge`);
* **every word induces a smooth map** `W : M → 𝔾` (`BrownData.contMDiff_repr_apply`; the smoothness
  clause of [SC25, Thm. 5.2]).

From the quotient manifold theorem (`QMT.quotientManifoldTheorem`) we derive
[SC25, Thm. 5.3] (iii)–(v) for `𝔾` compact (`BrownData.quotientModuli_smooth`): `M̄ = M/ℋ` is a
smooth manifold of dimension `dim M - dim ℋ` with `p` a submersion and every `W̄` is smooth; from
the separate orientability clause (`QMT.quotientOrientable`), `M̄` is orientable when `M` is and `ℋ` is
connected (`BrownData.quotientModuli_orientable`).

## Source

[SC25, Thms. 5.2 and 5.3], smooth part, for any compact Lie group.
-/

open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

open CDCompact CDCompact.ClosedSubgroup

variable {G : Type} [Group G] {D : BrownData.{0, 0, 0} G} [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] {ρ₀ : G →* 𝔾}

/-! ### Manifold structures -/

variable (I ρ₀) in
/-- The model space of `C_𝔾(ρ₀(G_e))`: its Lie algebra. -/
abbrev EdgeModel (e : D.E) : Type := Model I (D.edgeCentralizer ρ₀ e)

variable (I ρ₀) in
/-- The model space of `C_𝔾(ρ₀(G_v))`: its Lie algebra. -/
abbrev VertexModel (v : D.V) : Type := Model I (D.vertexCentralizer ρ₀ v)

/-! The normed structures of the model spaces are cached as instances: synthesizing them from
TauCeti's induced norm on left-invariant derivations is expensive. -/

noncomputable instance instNormedAddCommGroupEdgeModel (e : D.E) :
    NormedAddCommGroup (EdgeModel I ρ₀ e) := inferInstance

noncomputable instance instNormedSpaceEdgeModel (e : D.E) :
    NormedSpace ℝ (EdgeModel I ρ₀ e) := inferInstance

noncomputable instance instNormedAddCommGroupVertexModel (v : D.V) :
    NormedAddCommGroup (VertexModel I ρ₀ v) := inferInstance

noncomputable instance instNormedSpaceVertexModel (v : D.V) :
    NormedSpace ℝ (VertexModel I ρ₀ v) := inferInstance

noncomputable instance (e : D.E) :
    ChartedSpace (EdgeModel I ρ₀ e) (D.edgeCentralizer ρ₀ e) :=
  chartedSpace I (isClosed_edgeCentralizer e)

instance (e : D.E) : IsManifold 𝓘(ℝ, EdgeModel I ρ₀ e) ∞ (D.edgeCentralizer ρ₀ e) :=
  isManifold I (isClosed_edgeCentralizer e)

instance (e : D.E) : LieGroup 𝓘(ℝ, EdgeModel I ρ₀ e) ∞ (D.edgeCentralizer ρ₀ e) :=
  lieGroup I (isClosed_edgeCentralizer e)

noncomputable instance (v : D.V) :
    ChartedSpace (VertexModel I ρ₀ v) (D.vertexCentralizer ρ₀ v) :=
  chartedSpace I (isClosed_vertexCentralizer v)

instance (v : D.V) : IsManifold 𝓘(ℝ, VertexModel I ρ₀ v) ∞ (D.vertexCentralizer ρ₀ v) :=
  isManifold I (isClosed_vertexCentralizer v)

instance (v : D.V) : LieGroup 𝓘(ℝ, VertexModel I ρ₀ v) ∞ (D.vertexCentralizer ρ₀ v) :=
  lieGroup I (isClosed_vertexCentralizer v)

variable (D I ρ₀) in
/-- The model with corners of the moduli `M`: the product of the Lie algebras of the
`C_𝔾(ρ₀(G_e))`. -/
abbrev moduliModel : ModelWithCorners ℝ (∀ e : D.E, EdgeModel I ρ₀ e)
    (ModelPi fun e : D.E => EdgeModel I ρ₀ e) :=
  ModelWithCorners.pi fun e : D.E => 𝓘(ℝ, EdgeModel I ρ₀ e)

variable (D I ρ₀) in
/-- The model with corners of `∏_v C_𝔾(ρ₀(G_v))`. -/
abbrev vertexProdModel : ModelWithCorners ℝ (∀ v : D.V, VertexModel I ρ₀ v)
    (ModelPi fun v : D.V => VertexModel I ρ₀ v) :=
  ModelWithCorners.pi fun v : D.V => 𝓘(ℝ, VertexModel I ρ₀ v)

variable (D I ρ₀) in
/-- The model space of the gauge group: its Lie algebra inside that of `∏_v C_𝔾(ρ₀(G_v))`. -/
abbrev GaugeModel : Type :=
  Model (vertexProdModel D I ρ₀) (D.gaugeSubgroup ρ₀)

noncomputable instance instNormedAddCommGroupGaugeModel :
    NormedAddCommGroup (GaugeModel D I ρ₀) := inferInstance

noncomputable instance instNormedSpaceGaugeModel :
    NormedSpace ℝ (GaugeModel D I ρ₀) := inferInstance

noncomputable instance : ChartedSpace (GaugeModel D I ρ₀) (D.Gauge ρ₀) :=
  chartedSpace (vertexProdModel D I ρ₀) isClosed_gaugeSubgroup

instance : IsManifold 𝓘(ℝ, GaugeModel D I ρ₀) ∞ (D.Gauge ρ₀) :=
  isManifold (vertexProdModel D I ρ₀) isClosed_gaugeSubgroup

instance : LieGroup 𝓘(ℝ, GaugeModel D I ρ₀) ∞ (D.Gauge ρ₀) :=
  lieGroup (vertexProdModel D I ρ₀) isClosed_gaugeSubgroup

/-! ### Smoothness of coordinates, of the action and of the word maps -/

omit [Fintype D.E] [Fintype D.V] in
lemma contMDiff_edge_subtypeVal (e : D.E) :
    ContMDiff 𝓘(ℝ, EdgeModel I ρ₀ e) I ∞ (fun x : D.edgeCentralizer ρ₀ e => (x : 𝔾)) :=
  contMDiff_subtypeVal I (isClosed_edgeCentralizer e)

omit [Fintype D.E] [Fintype D.V] in
lemma contMDiff_vertex_subtypeVal (v : D.V) :
    ContMDiff 𝓘(ℝ, VertexModel I ρ₀ v) I ∞ (fun x : D.vertexCentralizer ρ₀ v => (x : 𝔾)) :=
  contMDiff_subtypeVal I (isClosed_vertexCentralizer v)

lemma contMDiff_gauge_subtypeVal :
    ContMDiff 𝓘(ℝ, GaugeModel D I ρ₀) (vertexProdModel D I ρ₀) ∞
      (fun α : D.Gauge ρ₀ => (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v)) :=
  contMDiff_subtypeVal (vertexProdModel D I ρ₀) isClosed_gaugeSubgroup

omit [Fintype D.V] in
lemma contMDiff_moduli_apply (e : D.E) :
    ContMDiff (moduliModel D I ρ₀) 𝓘(ℝ, EdgeModel I ρ₀ e) ∞ (fun τ : D.Moduli ρ₀ => τ e) :=
  contMDiff_apply

omit [Fintype D.V] in
lemma contMDiff_coord_comp (e : D.E) : ContMDiff (moduliModel D I ρ₀) I ∞
    ((fun x : D.edgeCentralizer ρ₀ e => (x : 𝔾)) ∘ (fun τ : D.Moduli ρ₀ => τ e)) :=
  ContMDiff.comp (contMDiff_edge_subtypeVal e) (contMDiff_moduli_apply e)

omit [Fintype D.V] in
lemma contMDiff_coord (e : D.E) :
    ContMDiff (moduliModel D I ρ₀) I ∞ fun τ : D.Moduli ρ₀ => ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) :=
  contMDiff_coord_comp e

omit [Fintype D.E] in
lemma contMDiff_vertexProd_apply (v : D.V) :
    ContMDiff (vertexProdModel D I ρ₀) 𝓘(ℝ, VertexModel I ρ₀ v) ∞
      (fun β : ∀ v : D.V, D.vertexCentralizer ρ₀ v => β v) :=
  contMDiff_apply

lemma contMDiff_gauge_coord_comp (v : D.V) : ContMDiff 𝓘(ℝ, GaugeModel D I ρ₀) I ∞
    ((fun x : D.vertexCentralizer ρ₀ v => (x : 𝔾)) ∘
      ((fun β : ∀ v : D.V, D.vertexCentralizer ρ₀ v => β v) ∘
        (fun α : D.Gauge ρ₀ => (α : ∀ v : D.V, D.vertexCentralizer ρ₀ v)))) :=
  ContMDiff.comp (contMDiff_vertex_subtypeVal v)
    (ContMDiff.comp (contMDiff_vertexProd_apply v) contMDiff_gauge_subtypeVal)

lemma contMDiff_gauge_coord (v : D.V) :
    ContMDiff 𝓘(ℝ, GaugeModel D I ρ₀) I ∞
      fun α : D.Gauge ρ₀ => ((α.1 v : D.vertexCentralizer ρ₀ v) : 𝔾) :=
  contMDiff_gauge_coord_comp v

/-- The model of `ℋ × M`. -/
abbrev prodModel := (𝓘(ℝ, GaugeModel D I ρ₀)).prod (moduliModel D I ρ₀)

lemma contMDiff_inv_fst : ContMDiff (prodModel (D := D) (I := I) (ρ₀ := ρ₀)) 𝓘(ℝ, GaugeModel D I ρ₀) ∞
    ((fun α : D.Gauge ρ₀ => α⁻¹) ∘ (Prod.fst : D.Gauge ρ₀ × D.Moduli ρ₀ → D.Gauge ρ₀)) :=
  ContMDiff.comp (contMDiff_inv 𝓘(ℝ, GaugeModel D I ρ₀) ∞) contMDiff_fst

lemma contMDiff_inv_coord_comp (v : D.V) : ContMDiff (prodModel (D := D) (I := I) (ρ₀ := ρ₀)) I ∞
    ((fun α : D.Gauge ρ₀ => ((α.1 v : D.vertexCentralizer ρ₀ v) : 𝔾)) ∘
      ((fun α : D.Gauge ρ₀ => α⁻¹) ∘ (Prod.fst : D.Gauge ρ₀ × D.Moduli ρ₀ → D.Gauge ρ₀))) :=
  ContMDiff.comp (contMDiff_gauge_coord v) contMDiff_inv_fst

lemma contMDiff_inv_coord (v : D.V) : ContMDiff (prodModel (D := D) (I := I) (ρ₀ := ρ₀)) I ∞
    fun p : D.Gauge ρ₀ × D.Moduli ρ₀ => ((p.1⁻¹.1 v : D.vertexCentralizer ρ₀ v) : 𝔾) :=
  contMDiff_inv_coord_comp v

lemma contMDiff_snd_coord_comp (e : D.E) : ContMDiff (prodModel (D := D) (I := I) (ρ₀ := ρ₀)) I ∞
    ((fun τ : D.Moduli ρ₀ => ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾)) ∘
      (Prod.snd : D.Gauge ρ₀ × D.Moduli ρ₀ → D.Moduli ρ₀)) :=
  ContMDiff.comp (contMDiff_coord e) contMDiff_snd

lemma contMDiff_snd_coord (e : D.E) : ContMDiff (prodModel (D := D) (I := I) (ρ₀ := ρ₀)) I ∞
    fun p : D.Gauge ρ₀ × D.Moduli ρ₀ => ((p.2 e : D.edgeCentralizer ρ₀ e) : 𝔾) :=
  contMDiff_snd_coord_comp e

omit [IsTopologicalGroup 𝔾] [T2Space 𝔾] [Fintype D.E] [Fintype D.V] in
/-- The shape `x ↦ g · (a x)⁻¹ · h · b x · c x` of the gauge coordinates, for any model. -/
lemma contMDiff_conj_shape {EJ HJ X : Type*} [NormedAddCommGroup EJ] [NormedSpace ℝ EJ]
    [TopologicalSpace HJ] (J : ModelWithCorners ℝ EJ HJ) [TopologicalSpace X] [ChartedSpace HJ X]
    (a b c : X → 𝔾) (g h : 𝔾) (ha : ContMDiff J I ∞ a) (hb : ContMDiff J I ∞ b)
    (hc : ContMDiff J I ∞ c) :
    ContMDiff J I ∞ fun x => g * (a x)⁻¹ * h * b x * c x :=
  (((contMDiff_const.mul ha.inv).mul contMDiff_const).mul hb).mul hc

lemma contMDiff_gaugeCoord_expanded (e : D.E) :
    ContMDiff (prodModel (D := D) (I := I) (ρ₀ := ρ₀)) I ∞
      fun p : D.Gauge ρ₀ × D.Moduli ρ₀ =>
        ρ₀ (D.g e) * ((p.1⁻¹.1 (D.tgt e) : D.vertexCentralizer ρ₀ (D.tgt e)) : 𝔾)⁻¹ *
          (ρ₀ (D.g e))⁻¹ * ((p.2 e : D.edgeCentralizer ρ₀ e) : 𝔾) *
          ((p.1⁻¹.1 (D.src e) : D.vertexCentralizer ρ₀ (D.src e)) : 𝔾) :=
  contMDiff_conj_shape (prodModel (D := D) (I := I) (ρ₀ := ρ₀))
    (fun p : D.Gauge ρ₀ × D.Moduli ρ₀ =>
      ((p.1⁻¹.1 (D.tgt e) : D.vertexCentralizer ρ₀ (D.tgt e)) : 𝔾))
    (fun p : D.Gauge ρ₀ × D.Moduli ρ₀ => ((p.2 e : D.edgeCentralizer ρ₀ e) : 𝔾))
    (fun p : D.Gauge ρ₀ × D.Moduli ρ₀ =>
      ((p.1⁻¹.1 (D.src e) : D.vertexCentralizer ρ₀ (D.src e)) : 𝔾))
    (ρ₀ (D.g e)) (ρ₀ (D.g e))⁻¹
    (contMDiff_inv_coord (D.tgt e)) (contMDiff_snd_coord e) (contMDiff_inv_coord (D.src e))

lemma contMDiff_gaugeCoord_smul (e : D.E) : ContMDiff (prodModel (D := D) (I := I) (ρ₀ := ρ₀)) I ∞
    fun p : D.Gauge ρ₀ × D.Moduli ρ₀ => gaugeCoord p.2 p.1⁻¹.1 e :=
  contMDiff_gaugeCoord_expanded e

/-- **The gauge action is smooth.** -/
instance instContMDiffSMulGauge :
    ContMDiffSMul 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) ∞ (D.Gauge ρ₀)
      (D.Moduli ρ₀) where
  contMDiff_smul := contMDiff_pi_iff.2 fun e =>
    (contMDiff_iff I (isClosed_edgeCentralizer e) _).2 (contMDiff_gaugeCoord_smul e)

omit [Fintype D.V] in
/-- **Every word induces a smooth map** `W : M → 𝔾`, `τ ↦ ρ_τ(w)` ([SC25, Thm. 5.2]). -/
theorem contMDiff_repr_apply (w : D.Γ) :
    ContMDiff (moduliModel D I ρ₀) I ∞ fun τ : D.Moduli ρ₀ => D.repr ρ₀ τ w :=
  repr_apply_of_closure id (fun f => ContMDiff (moduliModel D I ρ₀) I ∞ f)
    (fun _ => contMDiff_const) (fun _ _ hf hg => hf.mul hg) (fun _ hf => hf.inv)
    contMDiff_coord w

/-! ### The smooth quotient moduli -/

variable [CompactSpace 𝔾]

/-- **[SC25, Thm. 5.3] (iii)–(v), from the quotient manifold theorem.** For `𝔾` compact, `M̄ = M/ℋ`
carries a smooth structure of dimension `dim M - dim ℋ` for which `p : M → M̄` is a submersion,
and every `W̄` is smooth. (The model `moduliModel` is boundaryless by TauCeti's
`ModelWithCorners.pi_boundaryless`.) Orientability is `quotientModuli_orientable`. -/
theorem quotientModuli_smooth :
    ∃ d : QuotientManifoldData 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) (D.Gauge ρ₀)
        (D.Moduli ρ₀),
      letI := d.chartedSpace
      ∀ w : D.Γ, ContMDiff 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀)
          (∀ e : D.E, EdgeModel I ρ₀ e)) I ∞ (WBar w : D.ModuliBar ρ₀ → 𝔾) := by
  obtain ⟨d⟩ := QMT.quotientManifoldTheorem (GaugeModel D I ρ₀) _ 𝓘(ℝ, GaugeModel D I ρ₀)
    (∀ e : D.E, EdgeModel I ρ₀ e) _ (moduliModel D I ρ₀) (D.Gauge ρ₀) (D.Moduli ρ₀)
    (fun α τ h => (gauge_smul_eq_self_iff α τ).1 h)
  let _ := d.chartedSpace
  exact ⟨d, fun w => (d.contMDiff_iff I (WBar w)).2 (contMDiff_repr_apply w)⟩

/-- **[SC25, Thm. 5.3] (v), from the orientability clause `QMT.quotientOrientable`.** For every
quotient-manifold datum `d` on `M̄`, `M̄` is orientable when `M` is and `ℋ` is connected. -/
theorem quotientModuli_orientable
    (d : QuotientManifoldData 𝓘(ℝ, GaugeModel D I ρ₀) (moduliModel D I ρ₀) (D.Gauge ρ₀)
      (D.Moduli ρ₀)) :
    letI := d.chartedSpace
    TauCeti.Orientable (moduliModel D I ρ₀) (D.Moduli ρ₀) → ConnectedSpace (D.Gauge ρ₀) →
      TauCeti.Orientable 𝓘(ℝ, QuotientModel (GaugeModel D I ρ₀)
        (∀ e : D.E, EdgeModel I ρ₀ e)) (D.ModuliBar ρ₀) :=
  QMT.quotientOrientable (GaugeModel D I ρ₀) _ 𝓘(ℝ, GaugeModel D I ρ₀)
    (∀ e : D.E, EdgeModel I ρ₀ e) _ (moduliModel D I ρ₀) (D.Gauge ρ₀) (D.Moduli ρ₀)
    (fun α τ h => (gauge_smul_eq_self_iff α τ).1 h) d

end

end BrownData
