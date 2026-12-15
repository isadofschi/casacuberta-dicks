/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Geometry.Manifold.RankSard
import CDCompact.CD.Degree.DegZero
import CDCompact.CD.Lie.DefsCentralizer

/-!
# [SC25, Props. 10.1–10.2]: the maps `T` and `Z` (generic part)

Fix Brown data `D`, a Lie group `𝔾` and `ρ₀ : G →* 𝔾`. Let `η₀ : v₀ → v₁` be the tree edge out of
the root, `η₁` a tree edge out of `v₁`, and `ηx` a non-tree edge whose source lies below `η₁`
(`Desc η₁`) and whose target is `v₀` or lies below `η₁`. Let `SX` be a finite set of edges
containing all tree edges and `ηx` (the edges of the OS graph `X`; the free edges of the big complex
are *not* in `SX`).

* `tzIns v₁ a c`: the insertion `a` at `v₀`, `(a c)⁻¹` at `v₁`, `1` elsewhere. With it
  `deformX (tzIns) (tzIns) ηx` is the paper's map `Z` of [SC25, Table 7] (right-multiplied by the
  constant `a` when `tgt ηx = v₀`).
* `tzPoint`: `τ ↦ τ̂` (`τ̂_{η₀} = 1`, `τ̂_{η₁} = τ_{η₁} (ac)⁻¹ τ_{η₀} a`), with
  `deformX = X_{ηx}(τ̂) · b` (`deformX_tzIns_eq`).
* `tzT`: the map `T` on `M_S = ∏_{e ∈ SX, e ≠ η₀} C(ρ₀ G_e)`, namely `σ ↦ ρ_{ext σ}(x_ηx)`.
  It is invariant under the free action (`tzAct`) of `H = ∏_{v ≠ v₀, v₁} C(ρ₀ G_v)` by the gauge
  formula, both are smooth, and `dim M_S − dim H < dim 𝔾`, so `T` is not onto
  (`tzT_not_surjective`, by `RankSard.not_surjective_of_invariant_of_free`).
* `exists_insertions_not_surjective`: the output form used by the criterion.

This file holds the algebra (insertions, `τ̂`, `M_S`, `H`, the action, freeness, invariance);
the smooth structures, `tzT_not_surjective` and `exists_insertions_not_surjective` are in
`Degree/NonSurjective/TZB.lean`, the `UL m` instantiation in `Degree/NonSurjective/TZ.lean`.

The dimension hypothesis is
`∑_{e ∈ SX} dim C(ρ₀ G_e) − ∑_v dim C(ρ₀ G_v) + dim C(ρ₀ G_{v₀}) = dim 𝔾`, i.e. the moduli of the
subgraph with edge set `SX` has `dim M_X − dim ℋ = dim 𝔾`.

## Source

[SC25, Props. 10.1–10.2], for an arbitrary Lie group and tree shape. Non-surjectivity comes from
rank and Sard for an invariant map (`Shared/Geometry/Manifold/RankSard.lean`); the quotient `M/H`
of the paper is not formed.
-/

open scoped Manifold ContDiff
open CDCompact CDCompact.ClosedSubgroup Module

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField
attribute [local instance] ContMDiffMul.boundarylessManifold

namespace BrownData

noncomputable section

/-! ### Descendants of a tree edge -/

variable {G : Type} [Group G]

/-- `Desc η₁ v`: the tree path from the root to `v` passes through the tree edge `η₁`. -/
inductive Desc (D : BrownData.{0, 0, 0} G) (η₁ : D.E) : D.V → Prop
  | base {v : D.V} : D.par v = some η₁ → Desc D η₁ v
  | step {v : D.V} {e : D.E} : D.par v = some e → Desc D η₁ (D.src e) → Desc D η₁ v

variable {D : BrownData.{0, 0, 0} G}

theorem Desc.depth_lt {η₁ : D.E} {v : D.V} (h : D.Desc η₁ v) :
    D.depth (D.src η₁) < D.depth v := by
  induction h with
  | base h => exact D.depth_lt h
  | step h _ ih => exact lt_trans ih (D.depth_lt h)

/-! ### Algebra -/

section Algebra

variable {𝔾 : Type} [Group 𝔾] {ρ₀ : G →* 𝔾}

/-- `τ_v` depends only on the tree coordinates. -/
theorem tauV_congr {τ τ' : D.Moduli ρ₀}
    (h : ∀ v e, D.par v = some e → ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) = τ' e) (v : D.V) :
    D.tauV ρ₀ τ v = D.tauV ρ₀ τ' v := by
  induction v using D.tree_induction with
  | hroot => rw [tauV_root, tauV_root]
  | hstep v e hp ih => rw [tauV_par τ hp, tauV_par τ' hp, h v e hp, ih]

/-- `ρ_τ(x_η)` depends only on the tree coordinates and on `τ_η`. -/
theorem repr_x_congr {τ τ' : D.Moduli ρ₀}
    (h : ∀ v e, D.par v = some e → ((τ e : D.edgeCentralizer ρ₀ e) : 𝔾) = τ' e) (η : D.E)
    (hη : ((τ η : D.edgeCentralizer ρ₀ η) : 𝔾) = τ' η) :
    D.repr ρ₀ τ (D.x η) = D.repr ρ₀ τ' (D.x η) := by
  rw [repr_x, repr_x, tauV_congr h, tauV_congr h, hη]

open Classical in
/-- The insertion of [SC25, Table 7]: `a` at the root, `(a c)⁻¹` at `v₁`, `1` elsewhere. -/
def tzIns (D : BrownData.{0, 0, 0} G) (v₁ : D.V) (a c : 𝔾) : D.V → 𝔾 :=
  fun u => if u = D.root then a else if u = v₁ then (a * c)⁻¹ else 1

theorem tzIns_root (v₁ : D.V) (a c : 𝔾) : tzIns D v₁ a c D.root = a := by
  simp [tzIns]

theorem tzIns_v₁ {v₁ : D.V} (h : v₁ ≠ D.root) (a c : 𝔾) : tzIns D v₁ a c v₁ = (a * c)⁻¹ := by
  simp [tzIns, h]

theorem tzIns_other {v₁ u : D.V} (h0 : u ≠ D.root) (h1 : u ≠ v₁) (a c : 𝔾) :
    tzIns D v₁ a c u = 1 := by
  simp [tzIns, h0, h1]

/-- Admissibility of `tzIns`: at `v₁` it is SuitableRep (v). -/
theorem isAdmissibleInsertion_tzIns {v₁ : D.V} {a c : 𝔾}
    (hac : a * c ∈ Set.centralizer (D.vertexCentralizer ρ₀ v₁ : Set 𝔾)) :
    D.IsAdmissibleInsertion ρ₀ (tzIns D v₁ a c) := by
  intro u hu
  by_cases h1 : u = v₁
  · subst h1
    rw [tzIns_v₁ hu]
    exact Set.inv_mem_centralizer hac
  · rw [tzIns_other hu h1]
    exact Set.one_mem_centralizer

theorem tz_mem {η₀ η₁ : D.E} {a c : 𝔾}
    (hconj : ∀ x ∈ D.edgeCentralizer ρ₀ η₀, a⁻¹ * x * a ∈ D.edgeCentralizer ρ₀ η₁)
    (hc : c ∈ D.edgeCentralizer ρ₀ η₁) (τ : D.Moduli ρ₀) :
    (τ η₁ : 𝔾) * ((a * c)⁻¹ * τ η₀ * a) ∈ D.edgeCentralizer ρ₀ η₁ := by
  have : (τ η₁ : 𝔾) * ((a * c)⁻¹ * τ η₀ * a) = (τ η₁ : 𝔾) * c⁻¹ * (a⁻¹ * τ η₀ * a) := by group
  rw [this]
  exact mul_mem (mul_mem (τ η₁).2 (inv_mem hc)) (hconj _ (τ η₀).2)

open Classical in
/-- The point `τ̂` of [SC25, Prop. 10.2]: `τ̂_{η₀} = 1`, `τ̂_{η₁} = τ_{η₁} (ac)⁻¹ τ_{η₀} a`. -/
def tzPoint (η₀ η₁ : D.E) (a c : 𝔾)
    (hconj : ∀ x ∈ D.edgeCentralizer ρ₀ η₀, a⁻¹ * x * a ∈ D.edgeCentralizer ρ₀ η₁)
    (hc : c ∈ D.edgeCentralizer ρ₀ η₁) (τ : D.Moduli ρ₀) : D.Moduli ρ₀ := fun e =>
  ⟨if e = η₀ then 1 else if e = η₁ then (τ η₁ : 𝔾) * ((a * c)⁻¹ * τ η₀ * a) else τ e, by
    split_ifs with h0 h1
    · exact one_mem _
    · subst h1; exact tz_mem hconj hc τ
    · exact (τ e).2⟩

section Point

variable {η₀ η₁ : D.E} {a c : 𝔾}
    {hconj : ∀ x ∈ D.edgeCentralizer ρ₀ η₀, a⁻¹ * x * a ∈ D.edgeCentralizer ρ₀ η₁}
    {hc : c ∈ D.edgeCentralizer ρ₀ η₁}

theorem tzPoint_η₀ (τ : D.Moduli ρ₀) :
    ((tzPoint η₀ η₁ a c hconj hc τ η₀ : D.edgeCentralizer ρ₀ η₀) : 𝔾) = 1 := by
  simp [tzPoint]

theorem tzPoint_η₁ (h : η₁ ≠ η₀) (τ : D.Moduli ρ₀) :
    ((tzPoint η₀ η₁ a c hconj hc τ η₁ : D.edgeCentralizer ρ₀ η₁) : 𝔾) =
      (τ η₁ : 𝔾) * ((a * c)⁻¹ * τ η₀ * a) := by
  simp [tzPoint, h]

theorem tzPoint_other {e : D.E} (h0 : e ≠ η₀) (h1 : e ≠ η₁) (τ : D.Moduli ρ₀) :
    ((tzPoint η₀ η₁ a c hconj hc τ e : D.edgeCentralizer ρ₀ e) : 𝔾) = τ e := by
  simp [tzPoint, h0, h1]

variable {v₁ : D.V} (h0 : D.par v₁ = some η₀) (hs0 : D.src η₀ = D.root)
  (hs1 : D.src η₁ = v₁)
include h0 hs0

theorem tz_depth_root_lt : D.depth D.root < D.depth v₁ := by
  have := D.depth_lt h0; rwa [hs0] at this

theorem tz_v₁_ne_root : v₁ ≠ D.root := by
  intro h; have := tz_depth_root_lt h0 hs0; rw [h] at this; exact lt_irrefl _ this

include hs1

theorem tz_η₁_ne_η₀ : η₁ ≠ η₀ := by
  intro h; have := tz_v₁_ne_root h0 hs0; rw [← hs1, h, hs0] at this; exact this rfl

/-- Below `η₁` the inserted `τ_v` equals `τ̂_v`. -/
theorem tauVc_tzIns_of_desc (τ : D.Moduli ρ₀) {v : D.V} (hv : D.Desc η₁ v) :
    D.tauVc ρ₀ τ (tzIns D v₁ a c) v = D.tauV ρ₀ (tzPoint η₀ η₁ a c hconj hc τ) v := by
  have hr := tz_depth_root_lt h0 hs0
  have hne := tz_η₁_ne_η₀ h0 hs0 hs1
  have hv1 : D.tauVc ρ₀ τ (tzIns D v₁ a c) v₁ = (a * c)⁻¹ * τ η₀ * a := by
    rw [tauVc_par τ _ h0, hs0, tauVc_root, tzIns_v₁ (tz_v₁_ne_root h0 hs0), tzIns_root]
  have hv1' : D.tauV ρ₀ (tzPoint η₀ η₁ a c hconj hc τ) v₁ = 1 := by
    rw [tauV_par _ h0, hs0, tauV_root, tzPoint_η₀, one_mul]
  have hd : ∀ {u}, D.Desc η₁ u → u ≠ D.root ∧ u ≠ v₁ := by
    intro u hu
    have := hu.depth_lt
    rw [hs1] at this
    exact ⟨fun h => by rw [h] at this; omega, fun h => by rw [h] at this; omega⟩
  induction hv with
  | @base v hp =>
    obtain ⟨hvr, hv1n⟩ := hd (Desc.base hp)
    rw [tauVc_par τ _ hp, tauV_par _ hp, hs1, hv1, hv1', tzIns_other hvr hv1n, tzPoint_η₁ hne]
    group
  | @step v e hp hdesc ih =>
    obtain ⟨hvr, hv1n⟩ := hd (Desc.step hp hdesc)
    have hs := hd hdesc
    have he0 : e ≠ η₀ := by
      rintro rfl; exact hs.1 hs0
    have he1 : e ≠ η₁ := by
      rintro rfl; exact hs.2 hs1
    rw [tauVc_par τ _ hp, tauV_par _ hp, ih, tzIns_other hvr hv1n, tzPoint_other he0 he1, one_mul]

/-- **[SC25, Prop. 10.2], the identity `Z(τ) = T(τ̂)`** (up to the constant `b`). -/
theorem deformX_tzIns_eq {ηx : D.E} (hη : ∀ v, D.par v ≠ some ηx) (hsrc : D.Desc η₁ (D.src ηx))
    (τ : D.Moduli ρ₀) :
    (D.tgt ηx = D.root → D.deformX ρ₀ (tzIns D v₁ a c) (tzIns D v₁ a c) ηx τ =
      D.repr ρ₀ (tzPoint η₀ η₁ a c hconj hc τ) (D.x ηx) * a) ∧
    (D.Desc η₁ (D.tgt ηx) → D.deformX ρ₀ (tzIns D v₁ a c) (tzIns D v₁ a c) ηx τ =
      D.repr ρ₀ (tzPoint η₀ η₁ a c hconj hc τ) (D.x ηx)) := by
  have hη0 : ηx ≠ η₀ := by rintro rfl; exact hη v₁ h0
  have hη1 : ηx ≠ η₁ := by
    rintro rfl
    have := hsrc.depth_lt
    exact lt_irrefl _ this
  have hpt := tzPoint_other (hconj := hconj) (hc := hc) hη0 hη1 τ
  have hs := tauVc_tzIns_of_desc (hconj := hconj) (hc := hc) h0 hs0 hs1 τ hsrc
  constructor
  · intro ht
    rw [repr_x, deformX, hs, ht, tauVc_root, tzIns_root, tauV_root, hpt, mul_one]
  · intro ht
    rw [repr_x, deformX, hs,
      tauVc_tzIns_of_desc (hconj := hconj) (hc := hc) h0 hs0 hs1 τ ht, hpt]

end Point

end Algebra

/-! ### The restricted moduli `M_S`, the group `H`, and the map `T` -/

section Restricted

variable {𝔾 : Type} [Group 𝔾] {ρ₀ : G →* 𝔾}

/-- The edges of `M_S`: those of `SX` other than `η₀`. -/
abbrev TZE (SX : Finset D.E) (η₀ : D.E) : Type := {e : D.E // e ∈ SX ∧ e ≠ η₀}

/-- The vertices of `H`: those other than `v₀`, `v₁`. -/
abbrev TZV (v₁ : D.V) : Type := {v : D.V // v ≠ D.root ∧ v ≠ v₁}

variable (ρ₀) in
/-- `M_S = ∏_{e ∈ SX, e ≠ η₀} C(ρ₀ G_e)`. -/
abbrev TZM (SX : Finset D.E) (η₀ : D.E) : Type := ∀ e : TZE SX η₀, D.edgeCentralizer ρ₀ e.1

variable (ρ₀) in
/-- `H = ∏_{v ≠ v₀, v₁} C(ρ₀ G_v)`. -/
abbrev TZH (v₁ : D.V) : Type := ∀ v : TZV v₁, D.vertexCentralizer ρ₀ v.1

variable {SX : Finset D.E} {η₀ : D.E} {v₁ : D.V}

open Classical in
/-- Extension of `σ ∈ M_S` to a point of `M` by `1`. -/
def tzExt (σ : TZM ρ₀ SX η₀) : D.Moduli ρ₀ := fun e =>
  if h : e ∈ SX ∧ e ≠ η₀ then σ ⟨e, h⟩ else 1

theorem tzExt_of_mem (σ : TZM ρ₀ SX η₀) {e : D.E} (h : e ∈ SX ∧ e ≠ η₀) :
    tzExt σ e = σ ⟨e, h⟩ := by
  unfold tzExt; exact dif_pos h

theorem tzExt_of_not (σ : TZM ρ₀ SX η₀) {e : D.E} (h : ¬ (e ∈ SX ∧ e ≠ η₀)) :
    tzExt σ e = 1 := by
  unfold tzExt; exact dif_neg h

open Classical in
/-- Extension of `α ∈ H` to a family on all vertices by `1`. -/
def tzExtV (α : TZH ρ₀ v₁) : ∀ v : D.V, D.vertexCentralizer ρ₀ v := fun v =>
  if h : v ≠ D.root ∧ v ≠ v₁ then α ⟨v, h⟩ else 1

theorem tzExtV_of_mem (α : TZH ρ₀ v₁) {v : D.V} (h : v ≠ D.root ∧ v ≠ v₁) :
    tzExtV α v = α ⟨v, h⟩ := by
  unfold tzExtV; exact dif_pos h

theorem tzExtV_of_not (α : TZH ρ₀ v₁) {v : D.V} (h : ¬ (v ≠ D.root ∧ v ≠ v₁)) :
    tzExtV α v = 1 := by
  unfold tzExtV; exact dif_neg h

theorem tzExtV_root (α : TZH ρ₀ v₁) : tzExtV α D.root = 1 :=
  tzExtV_of_not α (fun h => h.1 rfl)

theorem tzExtV_v₁ (α : TZH ρ₀ v₁) : tzExtV α v₁ = 1 :=
  tzExtV_of_not α (fun h => h.2 rfl)

theorem tzExtV_mul (α β : TZH ρ₀ v₁) (v : D.V) :
    tzExtV (α * β) v = tzExtV α v * tzExtV β v := by
  by_cases h : v ≠ D.root ∧ v ≠ v₁
  · rw [tzExtV_of_mem _ h, tzExtV_of_mem _ h, tzExtV_of_mem _ h]; rfl
  · rw [tzExtV_of_not _ h, tzExtV_of_not _ h, tzExtV_of_not _ h, mul_one]

theorem tzExtV_one (v : D.V) : tzExtV (1 : TZH ρ₀ v₁) v = 1 := by
  by_cases h : v ≠ D.root ∧ v ≠ v₁
  · rw [tzExtV_of_mem _ h]; rfl
  · rw [tzExtV_of_not _ h]

/-- `α ∈ H` as an element of the gauge group. -/
def tzGauge (α : TZH ρ₀ v₁) : D.Gauge ρ₀ := ⟨tzExtV α, tzExtV_root α⟩

/-- The action of `H` on `M_S` by the gauge formula (right action). -/
def tzAct (σ : TZM ρ₀ SX η₀) (α : TZH ρ₀ v₁) : TZM ρ₀ SX η₀ := fun e =>
  ⟨gaugeCoord (tzExt σ) (tzExtV α) e.1, gaugeCoord_mem _ _ _⟩

theorem coe_tzAct (σ : TZM ρ₀ SX η₀) (α : TZH ρ₀ v₁) (e : TZE SX η₀) :
    ((tzAct σ α e : D.edgeCentralizer ρ₀ e.1) : 𝔾) =
      ρ₀ (D.g e.1) * (tzExtV α (D.tgt e.1) : 𝔾)⁻¹ * (ρ₀ (D.g e.1))⁻¹ * (σ e : 𝔾) *
        (tzExtV α (D.src e.1) : 𝔾) := by
  show gaugeCoord (tzExt σ) (tzExtV α) e.1 = _
  unfold gaugeCoord
  rw [tzExt_of_mem σ e.2]

theorem tzAct_one (σ : TZM ρ₀ SX η₀) : tzAct σ (1 : TZH ρ₀ v₁) = σ := by
  funext e
  apply Subtype.ext
  rw [coe_tzAct]
  simp [tzExtV_one]

theorem tzAct_mul (σ : TZM ρ₀ SX η₀) (α β : TZH ρ₀ v₁) :
    tzAct (tzAct σ α) β = tzAct σ (α * β) := by
  funext e
  apply Subtype.ext
  rw [coe_tzAct, coe_tzAct, coe_tzAct]
  simp only [tzExtV_mul, Subgroup.coe_mul]
  group

instance instMulActionTZ : MulAction (TZH ρ₀ v₁) (TZM ρ₀ SX η₀) where
  smul α σ := tzAct σ α⁻¹
  one_smul σ := by change tzAct σ 1⁻¹ = σ; rw [inv_one, tzAct_one]
  mul_smul a b σ := by
    change tzAct σ (a * b)⁻¹ = tzAct (tzAct σ b⁻¹) a⁻¹
    rw [mul_inv_rev, tzAct_mul]

theorem tz_smul_eq (α : TZH ρ₀ v₁) (σ : TZM ρ₀ SX η₀) : α • σ = tzAct σ α⁻¹ := rfl

variable (h0 : D.par v₁ = some η₀) (hs0 : D.src η₀ = D.root)
  (hT : ∀ v e, D.par v = some e → e ∈ SX)
include h0 hT

/-- **The action of `H` on `M_S` is free** (tree induction from `v₀` and `v₁`). -/
theorem tzAct_eq_self (σ : TZM ρ₀ SX η₀) (β : TZH ρ₀ v₁) (h : tzAct σ β = σ) : β = 1 := by
  have key : ∀ v, (tzExtV β v : 𝔾) = 1 := by
    intro v
    induction v using D.tree_induction with
    | hroot => rw [tzExtV_root]; rfl
    | hstep v e hp ih =>
      by_cases hv : v ≠ D.root ∧ v ≠ v₁
      · have he0 : e ≠ η₀ := by
          rintro rfl
          exact hv.2 ((D.par_tgt hp).symm.trans (D.par_tgt h0))
        have hc := congrArg (fun σ' => ((σ' ⟨e, hT v e hp, he0⟩ :
          D.edgeCentralizer ρ₀ e) : 𝔾)) h
        rw [coe_tzAct] at hc
        dsimp only at hc
        rw [D.par_g hp, D.par_tgt hp, ih] at hc
        simpa using hc
      · rw [tzExtV_of_not β hv]; rfl
  funext v
  apply Subtype.ext
  have := key v.1
  rw [tzExtV_of_mem β v.2] at this
  exact this

theorem tz_stabilizer_eq_bot (σ : TZM ρ₀ SX η₀) :
    MulAction.stabilizer (TZH ρ₀ v₁) σ = ⊥ := by
  ext α
  simp only [MulAction.mem_stabilizer_iff, Subgroup.mem_bot]
  constructor
  · intro h
    rw [tz_smul_eq] at h
    exact inv_eq_one.1 (tzAct_eq_self h0 hT σ _ h)
  · rintro rfl; exact one_smul _ _

include hs0

/-- `ext(σ·β)` and `(ext σ)·β` agree on `SX`. -/
theorem tzExt_tzAct (σ : TZM ρ₀ SX η₀) (β : TZH ρ₀ v₁) {e : D.E} (he : e ∈ SX) :
    ((tzExt (tzAct σ β) e : D.edgeCentralizer ρ₀ e) : 𝔾) =
      ((gaugeAct (tzExt σ) (tzGauge β) e : D.edgeCentralizer ρ₀ e) : 𝔾) := by
  rw [coe_gaugeAct]
  by_cases h : e = η₀
  · rw [h, tzExt_of_not (e := η₀) (tzAct σ β) (fun h' => h'.2 rfl)]
    show (1 : 𝔾) = gaugeCoord (tzExt σ) (tzExtV β) η₀
    unfold gaugeCoord
    rw [D.par_g h0, D.par_tgt h0, hs0, tzExtV_root, tzExtV_v₁,
      tzExt_of_not (e := η₀) σ (fun h' => h'.2 rfl)]
    simp
  · rw [tzExt_of_mem _ ⟨he, h⟩]
    rfl

/-- The map `T : M_S → 𝔾`, `σ ↦ ρ_{ext σ}(x_ηx)`. -/
def tzT (ηx : D.E) (σ : TZM ρ₀ SX η₀) : 𝔾 := D.repr ρ₀ (tzExt σ) (D.x ηx)

omit hs0 h0 hT in
theorem tzT_def (ηx : D.E) (σ : TZM ρ₀ SX η₀) : tzT ηx σ = D.repr ρ₀ (tzExt σ) (D.x ηx) := rfl

/-- **`T` is `H`-invariant.** -/
theorem tzT_tzAct {ηx : D.E} (hηt : ηx ∈ SX) (σ : TZM ρ₀ SX η₀) (β : TZH ρ₀ v₁) :
    tzT ηx (tzAct σ β) = tzT ηx σ := by
  rw [tzT_def, tzT_def, repr_x_congr (τ' := gaugeAct (tzExt σ) (tzGauge β))
    (fun v e hp => tzExt_tzAct h0 hs0 hT σ β (hT v e hp)) ηx (tzExt_tzAct h0 hs0 hT σ β hηt),
    repr_gaugeAct]

omit h0 hs0 in
/-- `T` evaluated at the restriction of a point with `τ_{η₀} = 1`. -/
theorem tzT_restrict {ηx : D.E} (hηt : ηx ∈ SX) (τ : D.Moduli ρ₀)
    (hτ : ((τ η₀ : D.edgeCentralizer ρ₀ η₀) : 𝔾) = 1) :
    tzT ηx (fun e : TZE SX η₀ => τ e.1) = D.repr ρ₀ τ (D.x ηx) := by
  have hag : ∀ e ∈ SX, ((tzExt (fun e : TZE SX η₀ => τ e.1) e :
      D.edgeCentralizer ρ₀ e) : 𝔾) = τ e := by
    intro e he
    by_cases h : e = η₀
    · rw [h, tzExt_of_not (e := η₀) _ (fun h' => h'.2 rfl)]; exact hτ.symm
    · rw [tzExt_of_mem _ ⟨he, h⟩]
  rw [tzT_def]
  exact repr_x_congr (fun v e hp => hag e (hT v e hp)) ηx (hag ηx hηt)

end Restricted

end

end BrownData
