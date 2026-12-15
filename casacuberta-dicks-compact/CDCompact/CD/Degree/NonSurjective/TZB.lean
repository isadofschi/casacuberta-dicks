/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Degree.NonSurjective.TZA

/-!
# [SC25, Prop. 10.1]: `T` is not surjective; the output form (generic Lie group)

Continuation of `CDCompact.CD.Degree.NonSurjective.TZA`: smooth structures on `M_S` and `H`, smoothness of `T` and of
the action, dimension count, `tzT_not_surjective` and `exists_insertions_not_surjective`.

## Source

[SC25, Prop. 10.1], continued.
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.ClosedSubgroup Module

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

variable {G : Type} [Group G] {D : BrownData.{0, 0, 0} G}

/-! ### Smooth structure and non-surjectivity of `T` ([SC25, Prop. 10.1]) -/

section Smooth

variable [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] {ρ₀ : G →* 𝔾}
variable {SX : Finset D.E} {η₀ : D.E} {v₁ : D.V}

noncomputable instance instFintypeTZE : Fintype (TZE SX η₀) := Fintype.ofFinite _

noncomputable instance instFintypeTZV : Fintype (TZV v₁) := Fintype.ofFinite _

variable (I ρ₀ SX η₀) in
/-- The model with corners of `M_S`. -/
abbrev tzModel := ModelWithCorners.pi fun e : TZE SX η₀ => 𝓘(ℝ, EdgeModel I ρ₀ e.1)

variable (I ρ₀ v₁) in
/-- The model with corners of `H`. -/
abbrev tzHModel := ModelWithCorners.pi fun v : TZV v₁ => 𝓘(ℝ, VertexModel I ρ₀ v.1)

theorem contMDiff_tzExt_apply (e : D.E) : ContMDiff (tzModel I ρ₀ SX η₀) 𝓘(ℝ, EdgeModel I ρ₀ e) ∞
    (fun σ : TZM ρ₀ SX η₀ => tzExt σ e) := by
  by_cases h : e ∈ SX ∧ e ≠ η₀
  · have hf : (fun σ : TZM ρ₀ SX η₀ => tzExt σ e) = fun σ => σ ⟨e, h⟩ :=
      funext fun σ => tzExt_of_mem σ h
    have := contMDiff_apply (Ii := fun e : TZE SX η₀ => 𝓘(ℝ, EdgeModel I ρ₀ e.1))
      (Mi := fun e : TZE SX η₀ => D.edgeCentralizer ρ₀ e.1) (n := ∞)
      (i := (⟨e, h⟩ : TZE SX η₀))
    exact hf ▸ this
  · have hf : (fun σ : TZM ρ₀ SX η₀ => tzExt σ e) = fun _ => 1 :=
      funext fun σ => tzExt_of_not σ h
    exact hf ▸ contMDiff_const

theorem contMDiff_tzExt : ContMDiff (tzModel I ρ₀ SX η₀) (moduliModel D I ρ₀) ∞
    (tzExt : TZM ρ₀ SX η₀ → D.Moduli ρ₀) :=
  contMDiff_pi_iff.2 fun e => contMDiff_tzExt_apply e

/-- `T` is smooth. -/
theorem contMDiff_tzT (ηx : D.E) :
    ContMDiff (tzModel I ρ₀ SX η₀) I ∞ (tzT ηx : TZM ρ₀ SX η₀ → 𝔾) :=
  (contMDiff_repr_apply (I := I) (D := D) (ρ₀ := ρ₀) (D.x ηx)).comp contMDiff_tzExt

/-- The coordinates of `M_S`, as `𝔾`-valued maps, are smooth. -/
theorem contMDiff_TZM_coord (e : TZE SX η₀) :
    ContMDiff (tzModel I ρ₀ SX η₀) I ∞
      (fun σ : TZM ρ₀ SX η₀ => ((σ e : D.edgeCentralizer ρ₀ e.1) : 𝔾)) :=
  (contMDiff_edge_subtypeVal (I := I) (ρ₀ := ρ₀) e.1).comp
    (contMDiff_apply (Ii := fun e : TZE SX η₀ => 𝓘(ℝ, EdgeModel I ρ₀ e.1))
      (Mi := fun e : TZE SX η₀ => D.edgeCentralizer ρ₀ e.1) (n := ∞) (i := e))

/-- The coordinates of `H`, as `𝔾`-valued maps, are smooth. -/
theorem contMDiff_TZH_coord (v : TZV v₁) :
    ContMDiff (tzHModel I ρ₀ v₁) I ∞
      (fun α : TZH ρ₀ v₁ => ((α v : D.vertexCentralizer ρ₀ v.1) : 𝔾)) :=
  (contMDiff_vertex_subtypeVal (I := I) (ρ₀ := ρ₀) v.1).comp
    (contMDiff_apply (Ii := fun v : TZV v₁ => 𝓘(ℝ, VertexModel I ρ₀ v.1))
      (Mi := fun v : TZV v₁ => D.vertexCentralizer ρ₀ v.1) (n := ∞) (i := v))

theorem contMDiff_tzExtV_coord (v : D.V) :
    ContMDiff (tzHModel I ρ₀ v₁) I ∞
      (fun α : TZH ρ₀ v₁ => ((tzExtV α v : D.vertexCentralizer ρ₀ v) : 𝔾)) := by
  by_cases h : v ≠ D.root ∧ v ≠ v₁
  · have hf : (fun α : TZH ρ₀ v₁ => ((tzExtV α v : D.vertexCentralizer ρ₀ v) : 𝔾)) =
        fun α => ((α ⟨v, h⟩ : D.vertexCentralizer ρ₀ v) : 𝔾) := by
      funext α; rw [tzExtV_of_mem _ h]
    exact hf ▸ contMDiff_TZH_coord (I := I) ⟨v, h⟩
  · have hf : (fun α : TZH ρ₀ v₁ => ((tzExtV α v : D.vertexCentralizer ρ₀ v) : 𝔾)) =
        fun _ => 1 := by
      funext α; rw [tzExtV_of_not _ h]; rfl
    exact hf ▸ contMDiff_const

theorem contMDiff_tzExtV_inv_fst (v : D.V) :
    ContMDiff ((tzHModel I ρ₀ v₁).prod (tzModel I ρ₀ SX η₀)) I ∞
      fun p : TZH ρ₀ v₁ × TZM ρ₀ SX η₀ => ((tzExtV p.1⁻¹ v : D.vertexCentralizer ρ₀ v) : 𝔾) :=
  (contMDiff_tzExtV_coord (I := I) v).comp
    ((contMDiff_inv (tzHModel I ρ₀ v₁) ∞).comp contMDiff_fst)

theorem contMDiff_TZM_coord_snd (e : TZE SX η₀) :
    ContMDiff ((tzHModel I ρ₀ v₁).prod (tzModel I ρ₀ SX η₀)) I ∞
      fun p : TZH ρ₀ v₁ × TZM ρ₀ SX η₀ => ((p.2 e : D.edgeCentralizer ρ₀ e.1) : 𝔾) :=
  (contMDiff_TZM_coord (I := I) e).comp contMDiff_snd

theorem contMDiff_tzSmul_coord (e : TZE SX η₀) :
    ContMDiff ((tzHModel I ρ₀ v₁).prod (tzModel I ρ₀ SX η₀)) I ∞
      ((fun x : D.edgeCentralizer ρ₀ e.1 => (x : 𝔾)) ∘
        fun p : TZH ρ₀ v₁ × TZM ρ₀ SX η₀ => (p.1 • p.2) e) := by
  have hf : ((fun x : D.edgeCentralizer ρ₀ e.1 => (x : 𝔾)) ∘
      fun p : TZH ρ₀ v₁ × TZM ρ₀ SX η₀ => (p.1 • p.2) e) =
      fun p => ρ₀ (D.g e.1) * ((tzExtV p.1⁻¹ (D.tgt e.1) : D.vertexCentralizer ρ₀ _) : 𝔾)⁻¹ *
        (ρ₀ (D.g e.1))⁻¹ * ((p.2 e : D.edgeCentralizer ρ₀ e.1) : 𝔾) *
        ((tzExtV p.1⁻¹ (D.src e.1) : D.vertexCentralizer ρ₀ _) : 𝔾) := by
    funext p
    exact coe_tzAct p.2 p.1⁻¹ e
  rw [hf]
  exact contMDiff_conj_shape _ _ _ _ _ _ (contMDiff_tzExtV_inv_fst (I := I) _)
    (contMDiff_TZM_coord_snd (I := I) e) (contMDiff_tzExtV_inv_fst (I := I) _)

/-- **The action of `H` on `M_S` is smooth.** -/
instance instContMDiffSMulTZ :
    ContMDiffSMul (tzHModel I ρ₀ v₁) (tzModel I ρ₀ SX η₀) ∞ (TZH ρ₀ v₁) (TZM ρ₀ SX η₀) where
  contMDiff_smul :=
    contMDiff_pi_iff.2 fun e =>
      (contMDiff_iff I (isClosed_edgeCentralizer e.1) _).2 (contMDiff_tzSmul_coord e)

/-! ### Dimensions -/

theorem finrank_tzModel (hη0 : η₀ ∈ SX) :
    (finrank ℝ (∀ e : TZE SX η₀, EdgeModel I ρ₀ e.1) : ℤ) =
      ∑ e ∈ SX, (Comb.dimCent I ρ₀ (D.Ge e) : ℤ) - Comb.dimCent I ρ₀ (D.Ge η₀) := by
  classical
  rw [Module.finrank_pi_fintype]
  push_cast
  have key : ∑ x : TZE SX η₀, (finrank ℝ (EdgeModel I ρ₀ x.1) : ℤ) =
      ∑ e ∈ SX.erase η₀, (Comb.dimCent I ρ₀ (D.Ge e) : ℤ) :=
    (Finset.sum_subtype (SX.erase η₀) (fun x => by simp [Finset.mem_erase, and_comm])
      (fun e => (Comb.dimCent I ρ₀ (D.Ge e) : ℤ))).symm
  rw [key, ← Finset.add_sum_erase SX _ hη0]
  ring

theorem finrank_tzHModel (hv : v₁ ≠ D.root) :
    (finrank ℝ (∀ v : TZV v₁, VertexModel I ρ₀ v.1) : ℤ) =
      ∑ v, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) - Comb.dimCent I ρ₀ (D.Gv D.root) -
        Comb.dimCent I ρ₀ (D.Gv v₁) := by
  classical
  rw [Module.finrank_pi_fintype]
  push_cast
  have key : ∑ x : TZV v₁, (finrank ℝ (VertexModel I ρ₀ x.1) : ℤ) =
      ∑ v ∈ (Finset.univ.erase D.root).erase v₁, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) :=
    (Finset.sum_subtype _ (fun x => by simp [Finset.mem_erase, and_comm])
      (fun v => (Comb.dimCent I ρ₀ (D.Gv v) : ℤ))).symm
  have hv' : v₁ ∈ Finset.univ.erase D.root := Finset.mem_erase.2 ⟨hv, Finset.mem_univ _⟩
  rw [key, ← Finset.add_sum_erase _ _ (Finset.mem_univ D.root),
    ← Finset.add_sum_erase _ _ hv']
  ring

variable [CompactSpace 𝔾]

/-- **[SC25, Prop. 10.1]: `T` is not surjective.** -/
theorem tzT_not_surjective {ηx : D.E} (h0 : D.par v₁ = some η₀) (hs0 : D.src η₀ = D.root)
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : ηx ∈ SX)
    (hlt : Comb.dimCent I ρ₀ (D.Gv v₁) < Comb.dimCent I ρ₀ (D.Ge η₀))
    (hdim : ∑ e ∈ SX, (Comb.dimCent I ρ₀ (D.Ge e) : ℤ) - ∑ v, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) +
      Comb.dimCent I ρ₀ (D.Gv D.root) = finrank ℝ E) :
    ¬ Function.Surjective (tzT ηx : TZM ρ₀ SX η₀ → 𝔾) := by
  have hv := tz_v₁_ne_root h0 hs0
  have hη0 : η₀ ∈ SX := hT v₁ η₀ h0
  refine RankSard.not_surjective_of_invariant_of_free (I := tzModel I ρ₀ SX η₀) (J := I)
    (IH := tzHModel I ρ₀ v₁) (G := TZH ρ₀ v₁) (contMDiff_tzT ηx) ?_
    (fun σ => tz_stabilizer_eq_bot h0 hT σ) ?_
  · intro α σ
    rw [tz_smul_eq]
    exact tzT_tzAct h0 hs0 hT hηt σ α⁻¹
  · have h1 := finrank_tzModel (I := I) (ρ₀ := ρ₀) hη0
    have h2 := finrank_tzHModel (I := I) (ρ₀ := ρ₀) hv
    have hlt' : (Comb.dimCent I ρ₀ (D.Gv v₁) : ℤ) < Comb.dimCent I ρ₀ (D.Ge η₀) := by
      exact_mod_cast hlt
    zify
    linarith

end Smooth

/-! ### The output: admissible insertions and a non-surjective deformed edge map -/

section Output

variable [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] {I : ModelWithCorners ℝ E H}
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] [CompactSpace 𝔾] {ρ₀ : G →* 𝔾}

/-- **[SC25, Props. 10.1–10.2], generic form.** Let `η₀ : v₀ → v₁` be a tree edge out of the root,
`η₁` a tree edge out of `v₁`, `ηx` a non-tree edge with source below `η₁` and target `v₀` or below
`η₁`, and `SX ⊇ T ∪ {ηx}` a set of edges with `dim M_X − dim ℋ = dim 𝔾`. Given `a, c ∈ 𝔾` with
`a⁻¹ C(ρ₀ G_{η₀}) a ⊆ C(ρ₀ G_{η₁})`, `c ∈ C(ρ₀ G_{η₁})`, `a c ∈ C(C(ρ₀ G_{v₁}))` and
`dim C(ρ₀ G_{v₁}) < dim C(ρ₀ G_{η₀})`, the admissible insertion `tzIns D v₁ a c` (at both ends)
makes `deformX` at `ηx` non-surjective. -/
theorem exists_insertions_not_surjective {v₁ : D.V} {η₀ η₁ ηx : D.E} {SX : Finset D.E} {a c : 𝔾}
    (h0 : D.par v₁ = some η₀) (hs0 : D.src η₀ = D.root) (hs1 : D.src η₁ = v₁)
    (hη : ∀ v, D.par v ≠ some ηx) (hsrc : D.Desc η₁ (D.src ηx))
    (htgt : D.tgt ηx = D.root ∨ D.Desc η₁ (D.tgt ηx))
    (hT : ∀ v e, D.par v = some e → e ∈ SX) (hηt : ηx ∈ SX)
    (hconj : ∀ x ∈ D.edgeCentralizer ρ₀ η₀, a⁻¹ * x * a ∈ D.edgeCentralizer ρ₀ η₁)
    (hc : c ∈ D.edgeCentralizer ρ₀ η₁)
    (hac : a * c ∈ Set.centralizer (D.vertexCentralizer ρ₀ v₁ : Set 𝔾))
    (hlt : Comb.dimCent I ρ₀ (D.Gv v₁) < Comb.dimCent I ρ₀ (D.Ge η₀))
    (hdim : ∑ e ∈ SX, (Comb.dimCent I ρ₀ (D.Ge e) : ℤ) - ∑ v, (Comb.dimCent I ρ₀ (D.Gv v) : ℤ) +
      Comb.dimCent I ρ₀ (D.Gv D.root) = finrank ℝ E) :
    ∃ (cc cc' : D.V → 𝔾) (η : D.E), D.IsAdmissibleInsertion ρ₀ cc ∧
      D.IsAdmissibleInsertion ρ₀ cc' ∧ (∀ v, D.par v ≠ some η) ∧
      ¬ Function.Surjective (fun τ : D.Moduli ρ₀ => D.deformX ρ₀ cc cc' η τ) := by
  refine ⟨tzIns D v₁ a c, tzIns D v₁ a c, ηx, isAdmissibleInsertion_tzIns hac,
    isAdmissibleInsertion_tzIns hac, hη, ?_⟩
  have hT' := tzT_not_surjective (I := I) (η₀ := η₀) (ηx := ηx) h0 hs0 hT hηt hlt hdim
  -- the constant `b` with `Z = T(τ̂) · b`
  obtain ⟨b, hb⟩ : ∃ b : 𝔾, ∀ τ : D.Moduli ρ₀,
      D.deformX ρ₀ (tzIns D v₁ a c) (tzIns D v₁ a c) ηx τ =
        D.repr ρ₀ (tzPoint η₀ η₁ a c hconj hc τ) (D.x ηx) * b := by
    rcases htgt with ht | ht
    · exact ⟨a, fun τ =>
        (deformX_tzIns_eq (hconj := hconj) (hc := hc) h0 hs0 hs1 hη hsrc τ).1 ht⟩
    · exact ⟨1, fun τ => by
        rw [mul_one]; exact (deformX_tzIns_eq (hconj := hconj) (hc := hc) h0 hs0 hs1 hη hsrc τ).2 ht⟩
  intro hsurj
  apply hT'
  intro y
  obtain ⟨τ, hτ⟩ := hsurj (y * b)
  refine ⟨fun e : TZE SX η₀ => tzPoint η₀ η₁ a c hconj hc τ e.1, ?_⟩
  rw [tzT_restrict hT hηt _ (tzPoint_η₀ (η₁ := η₁) (a := a) (c := c) (hconj := hconj) (hc := hc) τ)]
  have := (hb τ).symm.trans hτ
  exact mul_right_cancel this

end Output

end

end BrownData
