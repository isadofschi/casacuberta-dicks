/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Degree.NonSurjective.EnlargedGaugeA

/-!
# The enlarged gauge: smoothness, dimensions, non-surjectivity (generic Lie group)

Continuation of `CDCompact.CD.Degree.NonSurjective.EnlargedGaugeA`. Smooth structures on `M = ∏_{e ∈ SX} C(ρ₀ G_e)` and
`H = ∏_{v ≠ v₀} C(ρ₀ L_v)`, smoothness of `T` and of the action, the dimension count, and

* `egT_not_surjective`: `T` is not onto when `dim M < dim 𝔾 + dim H`;
* `deformX_one_not_surjective`: `τ ↦ deformX ρ₀ 1 1 η τ = ρ_τ(x_η)` is not onto;
* `exists_not_surjective_enlarged`: the output form of `CriterionHyp.degree`.

Dimension hypotheses: `hdim` (as in `TZB`): `∑_{SX} dim C(G_e) − ∑_V dim C(G_v) + dim C(G_{v₀}) =
dim 𝔾`, and `hlt`: `0 < ∑_{v ≠ v₀} (dim C(L_v) − dim C(G_v))`.

## Source

As `EnlargedGaugeA`: the generic form of [PSC25, Props. 7.1, 7.2]. As for [SC25, Prop. 10.1],
non-surjectivity comes from rank and Sard rather than from the quotient `M/H`.
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.ClosedSubgroup Module

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

variable {G : Type} [Group G] {D : BrownData.{0, 0, 0} G}

section Smooth

variable [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] {ρ₀ : G →* 𝔾}
variable {SX : Finset D.E} {L : D.V → Subgroup G}

noncomputable instance instFintypeEGE : Fintype (EGE SX) := Fintype.ofFinite _

noncomputable instance instFintypeEGV : Fintype (EGV D) := Fintype.ofFinite _

omit [Fintype D.E] [Fintype D.V] in
lemma isClosed_egCent (L : D.V → Subgroup G) (v : D.V) :
    IsClosed (egCent ρ₀ L v : Set 𝔾) :=
  Set.isClosed_centralizer _

variable (I ρ₀) in
/-- The model space of `C(ρ₀ L_v)`. -/
abbrev EGVModel (L : D.V → Subgroup G) (v : D.V) : Type := Model I (egCent ρ₀ L v)

noncomputable instance instNormedAddCommGroupEGVModel (v : D.V) :
    NormedAddCommGroup (EGVModel I ρ₀ L v) := inferInstance

noncomputable instance instNormedSpaceEGVModel (v : D.V) :
    NormedSpace ℝ (EGVModel I ρ₀ L v) := inferInstance

noncomputable instance (v : D.V) :
    ChartedSpace (EGVModel I ρ₀ L v) (egCent ρ₀ L v) :=
  chartedSpace I (isClosed_egCent L v)

instance (v : D.V) : IsManifold 𝓘(ℝ, EGVModel I ρ₀ L v) ∞ (egCent ρ₀ L v) :=
  isManifold I (isClosed_egCent L v)

instance (v : D.V) : LieGroup 𝓘(ℝ, EGVModel I ρ₀ L v) ∞ (egCent ρ₀ L v) :=
  lieGroup I (isClosed_egCent L v)

omit [Fintype D.E] [Fintype D.V] in
lemma contMDiff_egCent_subtypeVal (v : D.V) :
    ContMDiff 𝓘(ℝ, EGVModel I ρ₀ L v) I ∞ (fun x : egCent ρ₀ L v => (x : 𝔾)) :=
  contMDiff_subtypeVal I (isClosed_egCent L v)

variable (I ρ₀ SX) in
/-- The model with corners of `M`. -/
abbrev egModel := ModelWithCorners.pi fun e : EGE SX => 𝓘(ℝ, EdgeModel I ρ₀ e.1)

variable (I ρ₀ L) in
/-- The model with corners of `H`. -/
abbrev egHModel := ModelWithCorners.pi fun v : EGV D => 𝓘(ℝ, EGVModel I ρ₀ L v.1)

theorem contMDiff_egExt_apply (e : D.E) :
    ContMDiff (egModel I ρ₀ SX) 𝓘(ℝ, EdgeModel I ρ₀ e) ∞
      (fun σ : EGM ρ₀ SX => egExt σ e) := by
  by_cases h : e ∈ SX
  · have hf : (fun σ : EGM ρ₀ SX => egExt σ e) = fun σ => σ ⟨e, h⟩ :=
      funext fun σ => egExt_of_mem σ h
    have := contMDiff_apply (Ii := fun e : EGE SX => 𝓘(ℝ, EdgeModel I ρ₀ e.1))
      (Mi := fun e : EGE SX => D.edgeCentralizer ρ₀ e.1) (n := ∞)
      (i := (⟨e, h⟩ : EGE SX))
    exact hf ▸ this
  · have hf : (fun σ : EGM ρ₀ SX => egExt σ e) = fun _ => 1 :=
      funext fun σ => by unfold egExt; exact dif_neg h
    exact hf ▸ contMDiff_const

theorem contMDiff_egExt : ContMDiff (egModel I ρ₀ SX) (moduliModel D I ρ₀) ∞
    (egExt : EGM ρ₀ SX → D.Moduli ρ₀) :=
  contMDiff_pi_iff.2 fun e => contMDiff_egExt_apply e

/-- `T` is smooth. -/
theorem contMDiff_egT (η : D.E) :
    ContMDiff (egModel I ρ₀ SX) I ∞ (egT η : EGM ρ₀ SX → 𝔾) :=
  (contMDiff_repr_apply (I := I) (D := D) (ρ₀ := ρ₀) (D.x η)).comp contMDiff_egExt

theorem contMDiff_EGM_coord (e : EGE SX) :
    ContMDiff (egModel I ρ₀ SX) I ∞
      (fun σ : EGM ρ₀ SX => ((σ e : D.edgeCentralizer ρ₀ e.1) : 𝔾)) :=
  (contMDiff_edge_subtypeVal (I := I) (ρ₀ := ρ₀) e.1).comp
    (contMDiff_apply (Ii := fun e : EGE SX => 𝓘(ℝ, EdgeModel I ρ₀ e.1))
      (Mi := fun e : EGE SX => D.edgeCentralizer ρ₀ e.1) (n := ∞) (i := e))

theorem contMDiff_EGH_coord (v : EGV D) :
    ContMDiff (egHModel I ρ₀ L) I ∞
      (fun α : EGH ρ₀ L => ((α v : egCent ρ₀ L v.1) : 𝔾)) :=
  (contMDiff_egCent_subtypeVal (I := I) (ρ₀ := ρ₀) (L := L) v.1).comp
    (contMDiff_apply (Ii := fun v : EGV D => 𝓘(ℝ, EGVModel I ρ₀ L v.1))
      (Mi := fun v : EGV D => egCent ρ₀ L v.1) (n := ∞) (i := v))

theorem contMDiff_egExtV (v : D.V) :
    ContMDiff (egHModel I ρ₀ L) I ∞ (fun α : EGH ρ₀ L => egExtV α v) := by
  by_cases h : v = D.root
  · have hf : (fun α : EGH ρ₀ L => egExtV α v) = fun _ => 1 := by
      funext α; rw [h, egExtV_root]
    exact hf ▸ contMDiff_const
  · have hf : (fun α : EGH ρ₀ L => egExtV α v) =
        fun α => ((α ⟨v, h⟩ : egCent ρ₀ L v) : 𝔾) := by
      funext α; rw [egExtV_of_ne _ h]
    exact hf ▸ contMDiff_EGH_coord (I := I) ⟨v, h⟩

theorem contMDiff_egExtV_inv_fst (v : D.V) :
    ContMDiff ((egHModel I ρ₀ L).prod (egModel I ρ₀ SX)) I ∞
      fun p : EGH ρ₀ L × EGM ρ₀ SX => egExtV p.1⁻¹ v :=
  (contMDiff_egExtV (I := I) v).comp
    ((contMDiff_inv (egHModel I ρ₀ L) ∞).comp contMDiff_fst)

theorem contMDiff_EGM_coord_snd (e : EGE SX) :
    ContMDiff ((egHModel I ρ₀ L).prod (egModel I ρ₀ SX)) I ∞
      fun p : EGH ρ₀ L × EGM ρ₀ SX => ((p.2 e : D.edgeCentralizer ρ₀ e.1) : 𝔾) :=
  (contMDiff_EGM_coord (I := I) e).comp contMDiff_snd

variable [Fact (EGAdm L SX)]

theorem contMDiff_egSmul_coord (e : EGE SX) :
    ContMDiff ((egHModel I ρ₀ L).prod (egModel I ρ₀ SX)) I ∞
      ((fun x : D.edgeCentralizer ρ₀ e.1 => (x : 𝔾)) ∘
        fun p : EGH ρ₀ L × EGM ρ₀ SX => (p.1 • p.2) e) := by
  have hf : ((fun x : D.edgeCentralizer ρ₀ e.1 => (x : 𝔾)) ∘
      fun p : EGH ρ₀ L × EGM ρ₀ SX => (p.1 • p.2) e) =
      fun p => ρ₀ (D.g e.1) * (egExtV p.1⁻¹ (D.tgt e.1))⁻¹ *
        (ρ₀ (D.g e.1))⁻¹ * ((p.2 e : D.edgeCentralizer ρ₀ e.1) : 𝔾) *
        egExtV p.1⁻¹ (D.src e.1) := by
    funext p
    exact coe_egAct p.2 p.1⁻¹ e
  rw [hf]
  exact contMDiff_conj_shape _ _ _ _ _ _ (contMDiff_egExtV_inv_fst (I := I) _)
    (contMDiff_EGM_coord_snd (I := I) e) (contMDiff_egExtV_inv_fst (I := I) _)

/-- **The enlarged gauge action is smooth.** -/
instance instContMDiffSMulEG :
    ContMDiffSMul (egHModel I ρ₀ L) (egModel I ρ₀ SX) ∞ (EGH ρ₀ L) (EGM ρ₀ SX) where
  contMDiff_smul :=
    contMDiff_pi_iff.2 fun e =>
      (contMDiff_iff I (isClosed_edgeCentralizer e.1) _).2 (contMDiff_egSmul_coord e)

/-! ### Dimensions -/

omit [Fact (EGAdm L SX)] in
theorem finrank_egModel :
    finrank ℝ (∀ e : EGE SX, EdgeModel I ρ₀ e.1) =
      ∑ e ∈ SX, Comb.dimCent I ρ₀ (D.Ge e) := by
  rw [Module.finrank_pi_fintype]
  exact (Finset.sum_subtype SX (fun _ => Iff.rfl)
    (fun e => Comb.dimCent I ρ₀ (D.Ge e))).symm

variable [DecidableEq D.V]

omit [Fact (EGAdm L SX)] in
theorem finrank_egHModel :
    finrank ℝ (∀ v : EGV D, EGVModel I ρ₀ L v.1) =
      ∑ v ∈ Finset.univ.erase D.root, Comb.dimCent I ρ₀ (L v) := by
  rw [Module.finrank_pi_fintype]
  exact (Finset.sum_subtype (Finset.univ.erase D.root)
    (fun x => by simp) (fun v => Comb.dimCent I ρ₀ (L v))).symm

variable [CompactSpace 𝔾]

/-- **The map `T` is not surjective** (enlarged gauge). -/
theorem egT_not_surjective {η : D.E}
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : η ∈ SX)
    (hlt : 0 < ∑ v ∈ Finset.univ.erase D.root,
      ((Comb.dimCent I ρ₀ (L v) : ℤ) - Comb.dimCent I ρ₀ (D.Gv v)))
    (hdim : ∑ e ∈ SX, (Comb.dimCent I ρ₀ (D.Ge e) : ℤ) - ∑ v, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) +
      Comb.dimCent I ρ₀ (D.Gv D.root) = finrank ℝ E) :
    ¬ Function.Surjective (egT η : EGM ρ₀ SX → 𝔾) := by
  refine RankSard.not_surjective_of_invariant_of_free (I := egModel I ρ₀ SX) (J := I)
    (IH := egHModel I ρ₀ L) (G := EGH ρ₀ L) (contMDiff_egT η) ?_
    (fun σ => eg_stabilizer_eq_bot hT σ) ?_
  · intro α σ
    rw [eg_smul_eq]
    exact egT_egAct hT hηt σ α⁻¹
  · have h1 := finrank_egModel (I := I) (ρ₀ := ρ₀) (SX := SX)
    have h2 := finrank_egHModel (I := I) (ρ₀ := ρ₀) (L := L)
    have h3 : ∑ v, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) = Comb.dimCent I ρ₀ (D.Gv D.root) +
        ∑ v ∈ Finset.univ.erase D.root, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) :=
      (Finset.add_sum_erase _ _ (Finset.mem_univ D.root)).symm
    rw [Finset.sum_sub_distrib] at hlt
    zify
    rw [h1, h2]
    push_cast
    linarith

/-- **`τ ↦ ρ_τ(x_η)` is not surjective** (insertions trivial). -/
theorem deformX_one_not_surjective {η : D.E}
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : η ∈ SX)
    (hlt : 0 < ∑ v ∈ Finset.univ.erase D.root,
      ((Comb.dimCent I ρ₀ (L v) : ℤ) - Comb.dimCent I ρ₀ (D.Gv v)))
    (hdim : ∑ e ∈ SX, (Comb.dimCent I ρ₀ (D.Ge e) : ℤ) - ∑ v, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) +
      Comb.dimCent I ρ₀ (D.Gv D.root) = finrank ℝ E) :
    ¬ Function.Surjective (fun τ : D.Moduli ρ₀ => D.deformX ρ₀ 1 1 η τ) := by
  have hT' := egT_not_surjective (I := I) (L := L) (ρ₀ := ρ₀) hT hηt hlt hdim
  intro hsurj
  apply hT'
  intro y
  obtain ⟨τ, hτ⟩ := hsurj y
  refine ⟨fun e : EGE SX => τ e.1, ?_⟩
  rw [egT_restrict hT hηt τ, ← hτ]
  show _ = (D.tauVc ρ₀ τ 1 (D.src η))⁻¹ * (τ η : 𝔾)⁻¹ * ρ₀ (D.g η) * D.tauVc ρ₀ τ 1 (D.tgt η)
  rw [tauVc_one, tauVc_one, repr_x]

end Smooth

/-! ### The output form -/

section Output

variable [Fintype D.E] [Fintype D.V] [DecidableEq D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] [CompactSpace 𝔾] {ρ₀ : G →* 𝔾}

/-- **Enlarged gauge, output form ([PSC25, Props. 7.1, 7.2], generic).** Let `SX` contain every tree
edge and the non-tree edge `η`, and let `L` be compatible with `SX` (`EGAdm`). If
`∑_{SX} dim C(G_e) − ∑_V dim C(G_v) + dim C(G_{v₀}) = dim 𝔾` and
`∑_{v ≠ v₀} (dim C(L_v) − dim C(G_v)) > 0`, then with the trivial (admissible) insertions,
`τ ↦ deformX ρ₀ 1 1 η τ = ρ_τ(x_η)` is not onto. The Lean statement is generic; the two
cases of [PSC25], with explicit `L` and trees, are in `Degree/NonSurjective/SL2Trees.lean`. -/
theorem exists_not_surjective_enlarged {L : D.V → Subgroup G} {SX : Finset D.E} {η : D.E}
    (hL : EGAdm L SX) (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : η ∈ SX)
    (hη : ∀ v, D.par v ≠ some η)
    (hlt : 0 < ∑ v ∈ Finset.univ.erase D.root,
      ((Comb.dimCent I ρ₀ (L v) : ℤ) - Comb.dimCent I ρ₀ (D.Gv v)))
    (hdim : ∑ e ∈ SX, (Comb.dimCent I ρ₀ (D.Ge e) : ℤ) - ∑ v, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) +
      Comb.dimCent I ρ₀ (D.Gv D.root) = finrank ℝ E) :
    ∃ (cc cc' : D.V → 𝔾) (η' : D.E), D.IsAdmissibleInsertion ρ₀ cc ∧
      D.IsAdmissibleInsertion ρ₀ cc' ∧ (∀ v, D.par v ≠ some η') ∧
      ¬ Function.Surjective (fun τ : D.Moduli ρ₀ => D.deformX ρ₀ cc cc' η' τ) := by
  haveI : Fact (EGAdm L SX) := ⟨hL⟩
  refine ⟨1, 1, η, fun _ _ => Set.one_mem_centralizer, fun _ _ => Set.one_mem_centralizer, hη,
    ?_⟩
  exact deformX_one_not_surjective (I := I) (L := L) hT hηt hlt hdim

end Output

end

end BrownData
