/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.Brown.Topological
import CDCompact.CD.Statement.UnitaryRep
import CDCompact.Shared.AlgebraicTopology.GCW.Acyclic
import CDCompact.CD.Moduli.Moduli
import Mathlib.GroupTheory.Commutator.Basic
import Mathlib.GroupTheory.QuotientGroup.Basic
import CDCompact.Shared.GroupTheory.Subgroup.MulEquiv

/-!
# Consequences of Brown's theorem used in [SC25, Theorem A] and [PSC25, Thm C]

These are the steps of [SC25, §5 and proof of Theorem A] built on Brown's presentation
(`Cited/Brown/`; [Br] K. S. Brown, *Presentations for groups acting on simply-connected
complexes*, JPAA 32 (1984)) and on the moduli (`CD/Moduli/Moduli.lean`).

* (D1) `ker_eq_wRel_sup_commutator`: if `π₁(X)` is perfect (`H₁(X) = 0`), then
  `N = ⟪w⟫^Γ · [N, N]`.
* (D2) `repBar`, `repBar_eq_one_iff`: a representation `ρ` of `Γ` killing the `w_j = i(ω_j)`
  descends to `π₁(X)`, and the descended representation is nontrivial iff `ρ` is not
  *universal* (`N ⊄ ker ρ`, [SC25, Def. 5.4]); `isUniversal_iff_factors`: universal iff `ρ`
  factors through `φ`.
* (D3) `exists_ne_one_of_repr`: the case `ρ = ρ_τ` of the moduli of [SC25, §5].
* `brown_topological`: Brown's theorem for a `G`-CW complex `C` in the form of [SC25, Theorem A]
  (`π₁(C) ≅ N/⟪w⟫^Γ`, given `π₁(C) ≅ Pi1Comb` as a hypothesis, and (D1) via `IsAcyclic.commutator_eq_top`).
* `hasNontrivialUnitaryRep_of_repr`: the last step of [SC25, proof of Theorem A] and of
  [PSC25, Thm C], in exactly the shape of `CDCompact.HasNontrivialUnitaryRep`.

## Source

[SC25, §5 and proof of Theorem A]; [PSC25, §5] uses the same steps for the `Ĝ`-action.
-/

universe u v w s t

open CategoryTheory Quiver

set_option backward.isDefEq.respectTransparency false

namespace BrownData

variable {G : Type*} [Group G] (D : BrownData G) {H : Type*} [Group H]

/-- A representation of `Γ` is **universal** if it kills `N = ker φ` ([SC25, Def. 5.4]). -/
def IsUniversal (ρ : D.Γ →* H) : Prop := D.φ.ker ≤ ρ.ker

/-- Universal means factoring through `φ`. -/
theorem isUniversal_iff_factors (hφ : Function.Surjective D.φ) (ρ : D.Γ →* H) :
    D.IsUniversal ρ ↔ ∃ ρ' : G →* H, ρ'.comp D.φ = ρ := by
  constructor
  · intro h
    let e := QuotientGroup.quotientKerEquivOfSurjective D.φ hφ
    refine ⟨(QuotientGroup.lift D.φ.ker ρ h).comp e.symm.toMonoidHom, MonoidHom.ext fun γ => ?_⟩
    have : e.symm (D.φ γ) = QuotientGroup.mk γ := by
      rw [MulEquiv.symm_apply_eq]; rfl
    simp [this]
  · rintro ⟨ρ', rfl⟩ n hn
    rw [MonoidHom.mem_ker, MonoidHom.comp_apply, (MonoidHom.mem_ker).mp hn, map_one]

end BrownData

namespace IsGGraph.Choices

variable {G : Type u} {X : Type v} [Group G] [Quiver.{w} X]
  [MulAction G X] [MulAction G (Edges X)] [IsGGraph G X]
variable (c : Choices.{u, v, w, s, t} G X) {J : Type*} (ω : J → pi1 (V := X) c.basepoint)

/-! ### (D1) Perfectness -/

/-- (D1) **If `π₁(X)` is perfect then `N = ⟪w⟫^Γ ⊔ [N, N]`** ([SC25, proof of Theorem A]:
`H₁(X) = 0` gives `N = ⟪w₀, …, w_k⟫^Γ [N, N]`). -/
theorem ker_eq_wRel_sup_commutator
    (hperf : ⁅(⊤ : Subgroup (c.Pi1Comb ω)), (⊤ : Subgroup (c.Pi1Comb ω))⁆ = ⊤) :
    c.toBrownData.φ.ker = c.wRel ω ⊔ ⁅c.toBrownData.φ.ker, c.toBrownData.φ.ker⁆ := by
  apply le_antisymm
  · intro n hn
    obtain ⟨p, rfl⟩ := c.iPres_mem_range_of_mem_ker hn
    let π := QuotientGroup.mk' (c.relLoops ω)
    have hπ : Function.Surjective π := QuotientGroup.mk'_surjective _
    have h1 : π p ∈ Subgroup.map π ⁅(⊤ : Subgroup (pi1 (V := X) c.basepoint)),
        (⊤ : Subgroup (pi1 (V := X) c.basepoint))⁆ := by
      rw [Subgroup.map_commutator, Subgroup.map_top_of_surjective π hπ, hperf]
      trivial
    rw [← Subgroup.mem_comap, Subgroup.comap_map_eq, QuotientGroup.ker_mk'] at h1
    have h2 := Subgroup.mem_map_of_mem c.iPres h1
    rw [Subgroup.map_sup, Subgroup.map_commutator, ← MonoidHom.range_eq_map,
      c.range_iPres_eq_ker_φ, c.map_relLoops ω, sup_comm] at h2
    exact h2
  · exact sup_le (c.wRel_le_ker ω) (Subgroup.commutator_le_left _ _)

/-! ### (D2) Descending representations -/

variable {H : Type*} [Group H]

theorem wRel_le_ker_of (ρ : c.toBrownData.Γ →* H) (hρ : ∀ j, ρ (c.iPres (ω j)) = 1) :
    c.wRel ω ≤ ρ.ker :=
  Subgroup.normalClosure_le_normal (by rintro _ ⟨j, rfl⟩; exact hρ j)

/-- (D2) **A representation killing the `w_j` descends to `π₁(X)`.** -/
noncomputable def repBar (ρ : c.toBrownData.Γ →* H) (hρ : ∀ j, ρ (c.iPres (ω j)) = 1) :
    c.Pi1Comb ω →* H :=
  QuotientGroup.lift (c.relLoops ω) (ρ.comp c.iPres) fun p hp =>
    c.wRel_le_ker_of ω ρ hρ ((c.iPres_mem_wRel_iff ω p).mpr hp)

@[simp] theorem repBar_mk (ρ : c.toBrownData.Γ →* H) (hρ : ∀ j, ρ (c.iPres (ω j)) = 1)
    (p : pi1 (V := X) c.basepoint) :
    c.repBar ω ρ hρ (QuotientGroup.mk p) = ρ (c.iPres p) := rfl

/-- (D2) **The descended representation is trivial iff `ρ` is universal.** -/
theorem repBar_eq_one_iff (ρ : c.toBrownData.Γ →* H) (hρ : ∀ j, ρ (c.iPres (ω j)) = 1) :
    c.repBar ω ρ hρ = 1 ↔ c.toBrownData.IsUniversal ρ := by
  constructor
  · intro h n hn
    obtain ⟨p, rfl⟩ := c.iPres_mem_range_of_mem_ker hn
    rw [MonoidHom.mem_ker, ← repBar_mk c ω ρ hρ, h, MonoidHom.one_apply]
  · intro h
    ext p
    simp only [MonoidHom.comp_apply, QuotientGroup.mk'_apply, repBar_mk, MonoidHom.one_apply]
    rw [← MonoidHom.mem_ker]
    exact h (by rw [← c.range_iPres_eq_ker_φ]; exact ⟨p, rfl⟩)

/-- (D2) **A non-universal representation killing the `w_j` gives a nontrivial representation
of `π₁(X)`.** -/
theorem exists_ne_one_of_not_isUniversal (ρ : c.toBrownData.Γ →* H)
    (hρ : ∀ j, ρ (c.iPres (ω j)) = 1) (hnu : ¬ c.toBrownData.IsUniversal ρ) :
    ∃ σ : c.Pi1Comb ω →* H, σ ≠ 1 ∧ ∀ p, σ (QuotientGroup.mk p) = ρ (c.iPres p) :=
  ⟨c.repBar ω ρ hρ, fun h => hnu ((c.repBar_eq_one_iff ω ρ hρ).mp h), fun _ => rfl⟩

/-- (D3) **The moduli step of [SC25, Theorem A]**: a point `τ` of the moduli whose `ρ_τ` kills the
`w_j` and is not universal gives a nontrivial representation of `π₁(X)`. -/
theorem exists_ne_one_of_repr {𝔾 : Type*} [Group 𝔾] (ρ₀ : G →* 𝔾)
    (τ : c.toBrownData.Moduli ρ₀) (hτ : ∀ j, c.toBrownData.repr ρ₀ τ (c.iPres (ω j)) = 1)
    (hnu : ¬ c.toBrownData.IsUniversal (c.toBrownData.repr ρ₀ τ)) :
    ∃ σ : c.Pi1Comb ω →* 𝔾, σ ≠ 1 :=
  let ⟨σ, hσ, _⟩ := c.exists_ne_one_of_not_isUniversal ω _ hτ hnu
  ⟨σ, hσ⟩

end IsGGraph.Choices

open CategoryTheory Topology IsGGraph Quiver

namespace CDCompact

variable {X : Type} [TopologicalSpace X]

/-- **Brown's theorem for the `G`-CW complex `C`, in the form of [SC25, Theorem A]**: for the
graph model and any Brown data, `π₁(C) ≅ N/⟪w⟫^Γ` and `N = ⟪w⟫^Γ ⊔ [N, N]`. -/
theorem brown_topological {G : Type} [Group G] {X : Type}
    [TopologicalSpace X] [T2Space X] {C : Set X} [CWComplex C] [MulAction G C]
    (hacyc : IsAcyclic C) (M : GraphModel G C) (c : Choices.{0, 0, 1, 0, 0} G M.V) {J : Type}
    (ω : J → pi1 (V := M.V) c.basepoint)
    (e : FundamentalGroup C (M.vtx c.basepoint) ≃* c.Pi1Comb ω) :
    Nonempty (FundamentalGroup C (M.vtx c.basepoint) ≃*
        c.toBrownData.φ.ker ⧸ (c.wRel ω).subgroupOf c.toBrownData.φ.ker) ∧
      c.toBrownData.φ.ker = c.wRel ω ⊔ ⁅c.toBrownData.φ.ker, c.toBrownData.φ.ker⁆ :=
  ⟨⟨e.trans (c.pi1CombEquiv ω)⟩,
    c.ker_eq_wRel_sup_commutator ω
      (MulEquiv.commutator_top_eq_top e
        ((commutator_def _).symm.trans (hacyc.commutator_eq_top _)))⟩

/-- **The last step of [SC25, Theorem A] / [PSC25, Thm C]**: a point `τ` of the moduli with `ρ_τ`
non-universal and killing the `w_j = i(ω_j)` gives a nontrivial unitary representation of
`π₁(C)`. -/
theorem hasNontrivialUnitaryRep_of_repr {G : Type} [Group G] {C : Set X} [MulAction G C]
    (M : GraphModel G C) (c : Choices.{0, 0, 1, 0, 0} G M.V) {J : Type}
    (ω : J → pi1 (V := M.V) c.basepoint)
    (e : FundamentalGroup C (M.vtx c.basepoint) ≃* c.Pi1Comb ω) {m : ℕ} (ρ₀ : G →* U m)
    (τ : c.toBrownData.Moduli ρ₀) (hτ : ∀ j, c.toBrownData.repr ρ₀ τ (c.iPres (ω j)) = 1)
    (hnu : ¬ c.toBrownData.IsUniversal (c.toBrownData.repr ρ₀ τ)) :
    HasNontrivialUnitaryRep C := by
  obtain ⟨σ, hσ⟩ := c.exists_ne_one_of_repr ω ρ₀ τ hτ hnu
  refine ⟨m, M.vtx c.basepoint, σ.comp e.toMonoidHom, fun h => hσ ?_⟩
  refine MonoidHom.ext fun x => ?_
  have := DFunLike.congr_fun h (e.symm x)
  simpa using this

end CDCompact
