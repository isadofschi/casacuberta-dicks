/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Moduli.UniversalUnique
import CDCompact.Shared.Geometry.Lie.ULInst
import CDCompact.CD.Moduli.Defs

/-!
# The moduli theory at the Lie group `UL m`

The instance bundle for `UL m`, `toUL`, `ofUL` and path connectedness of centralizers are in
`Shared/Geometry/Lie/ULInst.lean`. Here:

* transport of the moduli along a group isomorphism `𝔾 ≃* 𝔾'`;
* `universalIsUnique_UL`;
* vertex centralizers in `UL m` and their centralizers are path connected.

## Source

The moduli theory of [SC25, §5] at `𝔾 = U(m)`, the case used in [SC25] and [PSC25].
-/

open scoped Manifold ContDiff Matrix Matrix.Norms.Operator
attribute [local instance] Matrix.linftyOpTopologicalSpace Matrix.linftyOpContinuousStar
attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact

noncomputable section

open scoped ULInst

section Demo

variable {G : Type} [Group G] (D : BrownData.{0, 0, 0} G) [Fintype D.E] [Fintype D.V] {m : ℕ}
  (ρ₀ : G →* UL m)

example : Type := D.Moduli ρ₀
example : Type := D.ModuliBar ρ₀
example := BrownData.moduliModel D (ULI m) ρ₀

end Demo

end

end CDCompact

/-! ### Transport of the moduli along a group isomorphism -/

namespace BrownData

universe u
variable {G : Type u} [Group G] {D : BrownData G}
variable {𝔾 𝔾' : Type*} [Group 𝔾] [Group 𝔾'] (e : 𝔾 ≃* 𝔾') (ρ₀ : G →* 𝔾)

/-- The transported representation. -/
abbrev transport : G →* 𝔾' := e.toMonoidHom.comp ρ₀

lemma mem_centralizer_image_iff (S : Set G) (x : 𝔾') :
    x ∈ Subgroup.centralizer (transport e ρ₀ '' S) ↔ e.symm x ∈ Subgroup.centralizer (ρ₀ '' S) := by
  simp only [Subgroup.mem_centralizer_iff, Set.mem_image, forall_exists_index, and_imp]
  constructor
  · intro h _ s hs rfl
    have := h (e (ρ₀ s)) s hs rfl
    apply e.injective
    simpa using this
  · intro h _ s hs rfl
    have := h (ρ₀ s) s hs rfl
    have h2 := congrArg e this
    simpa using h2

lemma mem_edgeCentralizer_transport (ed : D.E) (x : 𝔾') :
    x ∈ D.edgeCentralizer (transport e ρ₀) ed ↔ e.symm x ∈ D.edgeCentralizer ρ₀ ed :=
  mem_centralizer_image_iff e ρ₀ _ x

lemma mem_vertexCentralizer_transport (v : D.V) (x : 𝔾') :
    x ∈ D.vertexCentralizer (transport e ρ₀) v ↔ e.symm x ∈ D.vertexCentralizer ρ₀ v :=
  mem_centralizer_image_iff e ρ₀ _ x

lemma edgeCentralizer_transport (ed : D.E) :
    D.edgeCentralizer (transport e ρ₀) ed = (D.edgeCentralizer ρ₀ ed).map e.toMonoidHom := by
  ext x
  rw [mem_edgeCentralizer_transport, Subgroup.mem_map_equiv]

lemma vertexCentralizer_transport (v : D.V) :
    D.vertexCentralizer (transport e ρ₀) v = (D.vertexCentralizer ρ₀ v).map e.toMonoidHom := by
  ext x
  rw [mem_vertexCentralizer_transport, Subgroup.mem_map_equiv]

variable (D)

/-- The moduli of the transported representation is isomorphic to the original one. -/
def moduliCongr : D.Moduli ρ₀ ≃* D.Moduli (transport e ρ₀) where
  toFun τ := fun ed => ⟨e (τ ed : 𝔾), by
    rw [mem_edgeCentralizer_transport]; simpa using (τ ed).2⟩
  invFun τ := fun ed => ⟨e.symm (τ ed : 𝔾'), by
    rw [← mem_edgeCentralizer_transport e ρ₀ ed]; exact (τ ed).2 |> fun h => by simpa using h⟩
  left_inv τ := by funext ed; apply Subtype.ext; simp
  right_inv τ := by funext ed; apply Subtype.ext; simp
  map_mul' a b := by funext ed; apply Subtype.ext; simp

@[simp] lemma coe_moduliCongr (τ : D.Moduli ρ₀) (ed : D.E) :
    ((moduliCongr D e ρ₀ τ ed : D.edgeCentralizer (transport e ρ₀) ed) : 𝔾') = e (τ ed : 𝔾) := rfl

@[simp] lemma moduliCongr_one : moduliCongr D e ρ₀ 1 = 1 := map_one _

lemma tauV_moduliCongr (τ : D.Moduli ρ₀) (v : D.V) :
    D.tauV (transport e ρ₀) (moduliCongr D e ρ₀ τ) v = e (D.tauV ρ₀ τ v) := by
  induction v using D.tree_induction with
  | hroot => simp
  | hstep v ed h ih =>
    rw [tauV_par _ h, tauV_par _ h, ih, coe_moduliCongr, map_mul]

lemma repr_moduliCongr (τ : D.Moduli ρ₀) :
    D.repr (transport e ρ₀) (moduliCongr D e ρ₀ τ) = e.toMonoidHom.comp (D.repr ρ₀ τ) := by
  refine D.hom_ext (fun ed => ?_) (fun v a => ?_)
  · simp only [repr_x, MonoidHom.comp_apply, tauV_moduliCongr, coe_moduliCongr]
    simp
  · simp only [repr_ι, MonoidHom.comp_apply, tauV_moduliCongr]
    simp

lemma isUniversal_moduliCongr_iff {τ : D.Moduli ρ₀} :
    D.IsUniversal (D.repr (transport e ρ₀) (moduliCongr D e ρ₀ τ)) ↔
      D.IsUniversal (D.repr ρ₀ τ) := by
  rw [repr_moduliCongr]
  unfold IsUniversal
  have : (e.toMonoidHom.comp (D.repr ρ₀ τ)).ker = (D.repr ρ₀ τ).ker := by
    ext x; simp
  rw [this]

/-- The gauge groups correspond. -/
def gaugeCongr : D.Gauge ρ₀ ≃* D.Gauge (transport e ρ₀) where
  toFun α := ⟨fun v => ⟨e (α.1 v : 𝔾), by
    rw [mem_vertexCentralizer_transport]; simpa using (α.1 v).2⟩, by
      show (_ : D.vertexCentralizer _ D.root) = 1
      apply Subtype.ext
      have := α.2
      have h2 : α.1 D.root = 1 := this
      simp [h2]⟩
  invFun α := ⟨fun v => ⟨e.symm (α.1 v : 𝔾'), by
    rw [← mem_vertexCentralizer_transport e ρ₀ v]; exact (α.1 v).2⟩, by
      show (_ : D.vertexCentralizer _ D.root) = 1
      apply Subtype.ext
      have h2 : α.1 D.root = 1 := α.2
      simp [h2]⟩
  left_inv α := by apply Subtype.ext; funext v; apply Subtype.ext; simp
  right_inv α := by apply Subtype.ext; funext v; apply Subtype.ext; simp
  map_mul' a b := by apply Subtype.ext; funext v; apply Subtype.ext; simp

@[simp] lemma coe_gaugeCongr (α : D.Gauge ρ₀) (v : D.V) :
    (((gaugeCongr D e ρ₀ α).1 v : D.vertexCentralizer (transport e ρ₀) v) : 𝔾') =
      e (α.1 v : 𝔾) := rfl

lemma moduliCongr_gaugeAct (τ : D.Moduli ρ₀) (α : D.Gauge ρ₀) :
    moduliCongr D e ρ₀ (gaugeAct τ α) =
      gaugeAct (moduliCongr D e ρ₀ τ) (gaugeCongr D e ρ₀ α) := by
  funext ed
  apply Subtype.ext
  simp [gaugeCoord]

lemma moduliBarMk_moduliCongr_iff (τ τ' : D.Moduli ρ₀) :
    moduliBarMk (moduliCongr D e ρ₀ τ) = moduliBarMk (moduliCongr D e ρ₀ τ') ↔
      moduliBarMk τ = moduliBarMk τ' := by
  rw [moduliBarMk_eq_iff, moduliBarMk_eq_iff]
  constructor
  · rintro ⟨α, hα⟩
    refine ⟨(gaugeCongr D e ρ₀).symm α, ?_⟩
    apply (moduliCongr D e ρ₀).injective
    rw [moduliCongr_gaugeAct]
    simpa using hα
  · rintro ⟨α, hα⟩
    refine ⟨gaugeCongr D e ρ₀ α, ?_⟩
    rw [← moduliCongr_gaugeAct, hα]

end BrownData

namespace CDCompact

variable {G : Type} [Group G] {m : ℕ}

/-- **Uniqueness of the universal point at `UL m`.** -/
theorem universalIsUnique_UL (D : BrownData.{0, 0, 0} G) (ρU : G →* U m)
    (hfin : Finite G) (hφ : Function.Surjective D.φ)
    (hconj : ∀ g : G, ∃ (v : D.V) (a : G), a * g * a⁻¹ ∈ D.Gv v)
    (hirr : ∀ A : Matrix (Fin m) (Fin m) ℂ,
      (∀ g ∈ D.Gv D.root, A * (ρU g : Matrix (Fin m) (Fin m) ℂ) =
        (ρU g : Matrix (Fin m) (Fin m) ℂ) * A) →
      ∃ z : ℂ, A = z • (1 : Matrix (Fin m) (Fin m) ℂ)) :
    ∀ τ : D.Moduli (toUL ρU), D.IsUniversal (D.repr (toUL ρU) τ) →
      BrownData.moduliBarMk τ = BrownData.moduliBarMk (1 : D.Moduli (toUL ρU)) := by
  intro τ hτ
  obtain ⟨σ, rfl⟩ := (BrownData.moduliCongr D (ULEquiv m) ρU).surjective τ
  have hσ : D.IsUniversal (D.repr ρU σ) :=
    (BrownData.isUniversal_moduliCongr_iff D (ULEquiv m) ρU).1 hτ
  have h := BrownData.universalIsUnique ρU hfin hφ hconj hirr σ hσ
  have h' := (BrownData.moduliBarMk_moduliCongr_iff D (ULEquiv m) ρU σ 1).2 h
  rwa [BrownData.moduliCongr_one] at h'

/-! ### Double centralizers in `UL m` -/

theorem vertexCentralizer_UL_centralizer_isPathConnected {D : BrownData.{0, 0, 0} G}
    (ρ₀ : G →* UL m) (v : D.V) :
    IsPathConnected (Set.centralizer (D.vertexCentralizer ρ₀ v : Set (UL m))) :=
  centralizer_UL_isPathConnected _

theorem vertexCentralizer_UL_isPathConnected {D : BrownData.{0, 0, 0} G}
    (ρ₀ : G →* UL m) (v : D.V) :
    IsPathConnected (D.vertexCentralizer ρ₀ v : Set (UL m)) := by
  have := centralizer_UL_isPathConnected (ρ₀ '' (D.Gv v : Set G))
  unfold BrownData.vertexCentralizer
  exact this

end CDCompact
