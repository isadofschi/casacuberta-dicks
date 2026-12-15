/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Geometry.Manifold.Algebra.LieGroup
import Mathlib.Geometry.Manifold.ContMDiff.Constructions
import TauCeti.Geometry.Manifold.IsManifold.Pi
import Mathlib.GroupTheory.FreeGroup.Basic

/-!
# Finite products of Lie groups

A finite product `∀ i, K i` of `C^n` Lie groups is a `C^n` Lie group for the product model with
corners `ModelWithCorners.pi I`. The manifold structure is TauCeti's `instIsManifoldPi`; the group
operations are smooth because each coordinate of a product or inverse is the product or inverse
of coordinates (`contMDiff_pi_iff`, `contMDiff_apply`). Consequently word maps `G^k → G` are smooth
(`contMDiff_freeGroup_lift`).

Used for the moduli `M = ∏_e C_𝔾(ρ₀(G_e))` and for `∏_v C_𝔾(ρ₀(G_v)) ⊇ ℋ`.
-/

open scoped Manifold ContDiff

namespace CDCompact

variable {𝕜 : Type*} [NontriviallyNormedField 𝕜] {ι : Type*} [Fintype ι]
  {E : ι → Type*} [∀ i, NormedAddCommGroup (E i)] [∀ i, NormedSpace 𝕜 (E i)]
  {H : ι → Type*} [∀ i, TopologicalSpace (H i)] {I : ∀ i, ModelWithCorners 𝕜 (E i) (H i)}
  {K : ι → Type*} [∀ i, TopologicalSpace (K i)] [∀ i, ChartedSpace (H i) (K i)]
  [∀ i, Group (K i)] {n : WithTop ℕ∞} [∀ i, LieGroup (I i) n (K i)]

/-- **A finite product of Lie groups is a Lie group.** -/
instance instLieGroupPi : LieGroup (ModelWithCorners.pi I) n (∀ i, K i) where
  contMDiff_mul := contMDiff_pi_iff.2 fun i =>
    (contMDiff_mul (I i) n).comp
      ((contMDiff_apply.comp contMDiff_fst).prodMk (contMDiff_apply.comp contMDiff_snd))
  contMDiff_inv := contMDiff_pi_iff.2 fun i => (contMDiff_inv (I i) n).comp contMDiff_apply

section WordMap

variable {F : Type*} [NormedAddCommGroup F] [NormedSpace 𝕜 F] {HF : Type*} [TopologicalSpace HF]
  (J : ModelWithCorners 𝕜 F HF) {G : Type*} [TopologicalSpace G] [ChartedSpace HF G] [Group G]
  [LieGroup J n G]

/-- **Word maps are smooth.** For a word `u` in `k` letters, `v ↦ u(v₀, …, v_{k-1})` is a `C^n`
map `G^k → G`. -/
theorem _root_.contMDiff_freeGroup_lift (k : ℕ) (u : FreeGroup (Fin k)) :
    ContMDiff (ModelWithCorners.pi fun _ : Fin k => J) J n
      (fun v : Fin k → G => FreeGroup.lift (fun i => v i) u) := by
  induction u using FreeGroup.induction_on with
  | one => simpa using contMDiff_const
  | of i => simpa using contMDiff_apply
  | inv_of i => simpa using contMDiff_apply.inv
  | mul a b ha hb =>
    simp only [map_mul]
    exact ha.mul hb

end WordMap

end CDCompact
