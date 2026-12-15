/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.EdgePathAnalytic
import CDCompact.Cited.Brown.EdgePath

/-!
# Proof of [SC25, Thm. 5.7], paper form (`wordDifferentialEdgePath`)

For `γ ∈ Γ` put `V_γ(τ) = ρ_τ(γ) ρ₀(φ γ)⁻¹`, so `V_γ(𝟙) = 1` and
`d V_{γδ} = d V_γ + Ad(ρ₀ φ γ) ∘ d V_δ`. Along Brown's word `i(ω)` this gives, by induction on `ω`,
`d V_{iBrown ω} = -∑ εᵢ Ad(ρ₀ aᵢ) ∘ dC_{eᵢ} + Ad(ρ₀ b) ∘ dTau_v`, with `(v, b)` the representative
data of the vertex reached; at a closed word `v = v₀` and `dTau_{v₀} = 0`.

## Source

[SC25, Thm. 5.7] (paper form, along Brown's edge words), for any Lie group.
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.ClosedSubgroup

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G) [Fintype D.E] [Fintype D.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

/-- `V_γ(τ) = ρ_τ(γ) ρ₀(φ γ)⁻¹`. -/
def Vg (γ : D.Γ) (τ : D.Moduli ρ₀) : 𝔾 := D.repr ρ₀ τ γ * (ρ₀ (D.φ γ))⁻¹

/-- `d_1 V_γ`. -/
def dV (γ : D.Γ) : (∀ e : D.E, EdgeModel I ρ₀ e) →L[ℝ] E :=
  dM (moduliModel D I ρ₀) I (D.Vg ρ₀ γ) 1

theorem Vg_one (γ : D.Γ) : D.Vg ρ₀ γ 1 = 1 := by simp [Vg, repr_one]

theorem contMDiff_Vg (γ : D.Γ) : ContMDiff (moduliModel D I ρ₀) I ∞ (D.Vg ρ₀ γ) :=
  (contMDiff_repr_apply _).mul contMDiff_const

theorem mdiff_Vg (γ : D.Γ) : MDifferentiableAt (moduliModel D I ρ₀) I (D.Vg ρ₀ γ) 1 :=
  ((contMDiff_Vg D I ρ₀ γ).mdifferentiable (by simp)) 1

theorem dV_mul (γ δ : D.Γ) : D.dV I ρ₀ (γ * δ) = D.dV I ρ₀ γ + (Ad I (ρ₀ (D.φ γ))).comp (D.dV I ρ₀ δ) := by
  have e : D.Vg ρ₀ (γ * δ) = fun τ => D.Vg ρ₀ γ τ * (ρ₀ (D.φ γ) * D.Vg ρ₀ δ τ * (ρ₀ (D.φ γ))⁻¹) :=
    funext fun τ => by simp only [Vg, map_mul]; group
  unfold dV
  have hg : MDifferentiableAt (moduliModel D I ρ₀) I
      (fun τ : D.Moduli ρ₀ => ρ₀ (D.φ γ) * D.Vg ρ₀ δ τ * (ρ₀ (D.φ γ))⁻¹) 1 :=
    (mdiffAt_mulRight (I := I) (ρ₀ (D.φ γ))⁻¹ _).comp _
      ((mdiffAt_mulLeft (I := I) (ρ₀ (D.φ γ)) _).comp _ (mdiff_Vg D I ρ₀ δ))
  rw [e, mfderiv_mul_one (mdiff_Vg D I ρ₀ γ) hg (Vg_one D ρ₀ γ) (by simp [Vg_one]),
    dM_conj_comp _ (mdiff_Vg D I ρ₀ δ) (Vg_one D ρ₀ δ)]

theorem dV_one : D.dV I ρ₀ 1 = 0 := by
  unfold dV
  have : D.Vg ρ₀ 1 = fun _ => (1 : 𝔾) := funext fun τ => by simp [Vg]
  rw [this]; exact mfderiv_const

theorem dV_iota (v : D.V) (a : D.Gv v) :
    D.dV I ρ₀ (D.ι v a) = -D.dTau I ρ₀ v + (Ad I (ρ₀ (a : G))).comp (D.dTau I ρ₀ v) := by
  have : D.Vg ρ₀ (D.ι v a) = fun τ : D.Moduli ρ₀ =>
      (D.tauV ρ₀ τ v)⁻¹ * ρ₀ (a : G) * D.tauV ρ₀ τ v * (ρ₀ (a : G))⁻¹ := by
    funext τ; simp [Vg]
  unfold dV; rw [this]; exact dR_iota D I ρ₀ v _

theorem dV_x (e : D.E) :
    D.dV I ρ₀ (D.x e) = -D.dTau I ρ₀ (D.src e) - D.dC I ρ₀ e +
      (Ad I (ρ₀ (D.g e))).comp (D.dTau I ρ₀ (D.tgt e)) := by
  have : D.Vg ρ₀ (D.x e) = fun τ : D.Moduli ρ₀ =>
      (D.tauV ρ₀ τ (D.src e))⁻¹ * ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾)⁻¹ * ρ₀ (D.g e) *
        D.tauV ρ₀ τ (D.tgt e) * (ρ₀ (D.g e))⁻¹ := by
    funext τ; simp [Vg]
  unfold dV; rw [this]; exact dR_xfwd D I ρ₀ _ _ e _

theorem dV_xinv (e : D.E) :
    D.dV I ρ₀ (D.x e)⁻¹ = -D.dTau I ρ₀ (D.tgt e) +
      (Ad I (ρ₀ (D.g e))⁻¹).comp (D.dC I ρ₀ e + D.dTau I ρ₀ (D.src e)) := by
  have : D.Vg ρ₀ (D.x e)⁻¹ = fun τ : D.Moduli ρ₀ =>
      (D.tauV ρ₀ τ (D.tgt e))⁻¹ * ((ρ₀ (D.g e))⁻¹ *
        (((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) * D.tauV ρ₀ τ (D.src e)) * (ρ₀ (D.g e))⁻¹⁻¹) := by
    funext τ; simp [Vg]; group
  unfold dV; rw [this]; exact dR_xbwd D I ρ₀ _ _ e _

end

end BrownData

namespace IsGGraph.Choices

noncomputable section


open CategoryTheory Quiver BrownData

variable {G : Type} {X : Type} [Group G] [Quiver.{1} X] [MulAction G X] [MulAction G (Edges X)]
  [IsGGraph G X] (c : Choices.{0, 0, 1, 0, 0} G X)

/-- `φ(i(ω)⁻)` is the group element of the vertex reached. -/
theorem phi_iBrown : ∀ {x : X} (wd : Word c x), c.toBrownData.φ wd.iBrown = wd.rep.elt := by
  intro x wd
  induction wd with
  | nil => simp [Word.iBrown, Word.rep]
  | cons wd st h ih =>
    subst h
    have hrep : (Word.cons wd st rfl).rep = st.tgtRep := rfl
    rw [hrep, Word.iBrown, map_mul, map_mul, ih]
    erw [BrownData.φ_ι]
    cases st with
    | fwd a e =>
      simp only [Step.xPres, Step.srcRep, Step.tgtRep]
      erw [BrownData.φ_x]
      rw [show c.toBrownData.g e = c.g e from rfl]
      group
    | bwd a e =>
      simp only [Step.xPres, Step.srcRep, Step.tgtRep, map_inv]
      erw [BrownData.φ_x]
      rw [show c.toBrownData.g e = c.g e from rfl]
      group

variable [Fintype c.toBrownData.E] [Fintype c.toBrownData.V]
variable {E H : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
  [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
variable {𝔾 : Type} [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
  [IsTopologicalGroup 𝔾] [T2Space 𝔾] (ρ₀ : G →* 𝔾)

/-- The sum `∑ εᵢ Ad(ρ₀ aᵢ) ∘ dC_{eᵢ}` over the steps of a word. -/
def Sd {x : X} (wd : Word c x) : (∀ e : c.toBrownData.E, EdgeModel I ρ₀ e) →L[ℝ] E :=
  (wd.steps.map fun st => st.sign • (Ad I (ρ₀ st.elt)).comp
    (c.toBrownData.dC I ρ₀ st.edge)).sum

set_option maxHeartbeats 800000 in
theorem dV_iBrown : ∀ {x : X} (wd : Word c x), c.toBrownData.dV I ρ₀ wd.iBrown =
    -Sd c I ρ₀ wd + (Ad I (ρ₀ wd.rep.elt)).comp (c.toBrownData.dTau I ρ₀ wd.rep.idx) := by
  intro x wd
  induction wd with
  | nil =>
    have h0 : c.toBrownData.dTau I ρ₀ c.root = 0 := BrownData.dTau_root c.toBrownData I ρ₀
    simp only [Word.iBrown, Word.rep, Sd, Word.steps, BrownData.dV_one, Ad_one, h0, List.map_nil,
      List.sum_nil, neg_zero, zero_add]
    have hr : c.repBase.idx = c.root := rfl
    rw [hr, h0, ContinuousLinearMap.comp_zero]
  | cons wd st h ih =>
    subst h
    have hb := phi_iBrown c wd
    cases st with
    | fwd a e =>
      have hrep : (Word.cons wd (Step.fwd a e) rfl).rep = (Step.fwd a e).tgtRep := rfl
      have hv : wd.rep.idx = c.src e := (c.rep_idx_eq (Step.srcRep (Step.fwd a e)) wd.rep).symm
      have hsteps : (Word.cons wd (Step.fwd a e) rfl).steps = wd.steps ++ [Step.fwd a e] := rfl
      rw [hrep, Word.iBrown, BrownData.dV_mul, BrownData.dV_mul]
      simp only [Sd, hsteps, List.map_append, List.sum_append, List.map_cons, List.map_nil,
        List.sum_cons, List.sum_nil, add_zero] at ih ⊢
      have hφι : ∀ (v : c.V) (k : c.Gv v), c.toBrownData.φ (c.toBrownData.ι v k) = (k : G) :=
        fun v k => BrownData.φ_ι c.toBrownData v k
      rw [map_mul, hb]
      erw [hφι]
      erw [ih]
      erw [BrownData.dV_iota]
      simp only [Step.xPres, Step.srcRep, Step.tgtRep, Step.sign, Step.elt, Step.edge, one_smul]
      erw [BrownData.dV_x]
      rw [hv]
      have hbh : wd.rep.elt * (wd.rep.elt⁻¹ * a) = a := by group
      simp only [show c.toBrownData.src e = c.src e from rfl, show c.toBrownData.tgt e = c.tgt e from rfl,
        show c.toBrownData.g e = c.g e from rfl]
      ext w
      simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.neg_apply,
        ContinuousLinearMap.sub_apply, ContinuousLinearMap.comp_apply, map_add, map_neg, map_sub,
        map_mul, map_inv, Ad_mul_apply, Ad_cancel]
      abel
    | bwd a e =>
      have hrep : (Word.cons wd (Step.bwd a e) rfl).rep = (Step.bwd a e).tgtRep := rfl
      have hv : wd.rep.idx = c.tgt e := (c.rep_idx_eq (Step.srcRep (Step.bwd a e)) wd.rep).symm
      have hsteps : (Word.cons wd (Step.bwd a e) rfl).steps = wd.steps ++ [Step.bwd a e] := rfl
      rw [hrep, Word.iBrown, BrownData.dV_mul, BrownData.dV_mul]
      have hS : Sd c I ρ₀ (Word.cons wd (Step.bwd a e) rfl) = Sd c I ρ₀ wd +
          (-1 : ℝ) • (Ad I (ρ₀ a)).comp (c.toBrownData.dC I ρ₀ e) := by
        simp only [Sd, hsteps, List.map_append, List.sum_append, List.map_cons, List.map_nil,
          List.sum_cons, List.sum_nil, add_zero]
        rfl
      have ih' : c.toBrownData.dV I ρ₀ wd.iBrown = -Sd c I ρ₀ wd +
          (Ad I (ρ₀ wd.rep.elt)).comp (c.toBrownData.dTau I ρ₀ wd.rep.idx) := ih
      rw [hS]
      have hφι : ∀ (v : c.V) (k : c.Gv v), c.toBrownData.φ (c.toBrownData.ι v k) = (k : G) :=
        fun v k => BrownData.φ_ι c.toBrownData v k
      rw [map_mul, hb]
      erw [hφι]
      erw [ih']
      erw [BrownData.dV_iota]
      simp only [Step.xPres, Step.srcRep, Step.tgtRep, Step.sign, Step.elt, Step.edge, one_smul]
      erw [BrownData.dV_xinv]
      rw [hv]
      have hbh : wd.rep.elt * (wd.rep.elt⁻¹ * (a * c.g e)) = a * c.g e := by group
      simp only [show c.toBrownData.src e = c.src e from rfl, show c.toBrownData.tgt e = c.tgt e from rfl,
        show c.toBrownData.g e = c.g e from rfl]
      ext w
      simp only [ContinuousLinearMap.add_apply, ContinuousLinearMap.neg_apply,
        ContinuousLinearMap.sub_apply, ContinuousLinearMap.comp_apply, ContinuousLinearMap.smul_apply, neg_smul, one_smul, map_add, map_neg, map_sub,
        map_mul, map_inv, Ad_mul_apply, Ad_cancel]
      abel

theorem adCoord_eq (a : G) (e : c.toBrownData.E) :
    c.toBrownData.adCoord I ρ₀ a e = (Ad I (ρ₀ a)).comp (c.toBrownData.dC I ρ₀ e) := by
  unfold BrownData.adCoord
  rw [BrownData.dCoord_eq]
  have := dConj_LR (I := I) (ρ₀ a)
  unfold Ad
  rw [this]

set_option maxHeartbeats 800000 in
/-- **[SC25, Thm. 5.7], the paper's form.** For a closed edge word
`ω = (a₁e₁^{ε₁}, …, aₙeₙ^{εₙ})` at `v₀`, with `w = i(ω)` (`Word.iClosed`) and `W(τ) = ρ_τ(w)`,

`d_𝟙 W = -∑ᵢ εᵢ · d_{ρ₀(aᵢ)⁻¹} L_{ρ₀(aᵢ)} ∘ d_1 R_{ρ₀(aᵢ)⁻¹} ∘ d_1 j_{eᵢ} ∘ pr_{eᵢ}`.

Proof route: Brown's formula (`Word.iClosed`, `compare_iClosed`) writes `w` as letters; apply
`wordDifferential`. The `τ_v` telescope, and the letter `x_{eᵢ}^{εᵢ}` contributes
`-εᵢ Ad(ρ₀(aᵢ)) d j_{eᵢ}`. -/
theorem wordDifferentialEdgePath :
    ∀ wd : Word c c.basepoint,
      dM (moduliModel c.toBrownData I ρ₀) I
          (fun τ : c.toBrownData.Moduli ρ₀ => c.toBrownData.repr ρ₀ τ wd.iClosed) 1 =
        -((wd.steps.map fun st => st.sign • c.toBrownData.adCoord I ρ₀ st.elt st.edge).sum) := by
  intro wd
  have hφ : c.toBrownData.φ wd.iClosed = 1 := by
    unfold Word.iClosed
    rw [map_mul, map_inv, phi_iBrown]
    erw [BrownData.φ_ι]
    show wd.rep.elt * (1⁻¹ * wd.rep.elt)⁻¹ = 1
    group
  have hf : (fun τ : c.toBrownData.Moduli ρ₀ => c.toBrownData.repr ρ₀ τ wd.iClosed) =
      c.toBrownData.Vg ρ₀ wd.iClosed := by
    funext τ; simp [BrownData.Vg, hφ]
  have hroot : wd.rep.idx = c.root := c.rep_idx_eq wd.rep c.repBase
  have hd : c.toBrownData.dV I ρ₀ wd.iClosed = -Sd c I ρ₀ wd := by
    unfold Word.iClosed
    rw [BrownData.dV_mul]
    have h0 : c.toBrownData.dTau I ρ₀ c.root = 0 := BrownData.dTau_root c.toBrownData I ρ₀
    have hT : c.toBrownData.dTau I ρ₀ wd.rep.idx = 0 := by rw [hroot]; exact h0
    have hR : c.toBrownData.dTau I ρ₀ c.repBase.idx = 0 := h0
    have hι : ∀ k : c.Gv c.repBase.idx,
        c.toBrownData.dV I ρ₀ (c.toBrownData.ι c.repBase.idx k)⁻¹ = 0 := by
      intro k
      erw [← map_inv (c.toBrownData.ι c.repBase.idx) k]
      erw [BrownData.dV_iota]
      rw [hR, ContinuousLinearMap.comp_zero, neg_zero, add_zero]
    erw [dV_iBrown, hT, hι]
    rw [ContinuousLinearMap.comp_zero, ContinuousLinearMap.comp_zero, add_zero, add_zero]
  have hS : Sd c I ρ₀ wd = (wd.steps.map fun st => st.sign • c.toBrownData.adCoord I ρ₀ st.elt st.edge).sum := by
    unfold Sd
    congr 1
    refine List.map_congr_left fun st _ => ?_
    exact congrArg (Step.sign c st • ·) (adCoord_eq c I ρ₀ _ _).symm
  rw [← hS, hf]
  exact hd

end

end IsGGraph.Choices
