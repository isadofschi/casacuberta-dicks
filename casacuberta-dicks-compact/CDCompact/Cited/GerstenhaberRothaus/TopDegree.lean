/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Cited.GerstenhaberRothaus.Defs
import CDCompact.Shared.AlgebraicTopology.GroupManifold.TopDegree
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Noncompact
import TauCeti.AlgebraicTopology.Cohomology.UniversalCoefficient

/-!
# Gerstenhaber–Rothaus: top degree

For a compact Hausdorff topological group `K` modelled on `E` with `finrank ℝ E = N`:
* `HQ_top_ne_zero`: `H^N(K; ℚ) ≠ 0` (from `H_N(K; ℚ) ≠ 0` and the universal coefficient
  isomorphism `H^N ≅ Hom(H_N, ℚ)`);
* `HQ_top_compl_isZero`: `H^N(K ∖ {y}; ℚ) = 0` for `K` preconnected (the top homology of a proper
  open subset of a connected manifold vanishes);
* `surjective_of_surjective_pb_top`: a self-map of a nontrivial connected such `K` that is onto on
  rational cohomology in every positive degree is onto: otherwise it factors through `K ∖ {y}`.
-/

open CategoryTheory Limits MonoidalCategory Module Set

namespace CDCompact.GR

variable {K : Type} [TopologicalSpace K] [T2Space K] [Group K] [IsTopologicalGroup K]
  {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [ChartedSpace E K]
  {N : ℕ}

/-- `ℚ` as the tensor unit of `ModuleCat ℚ` is projective (needed by the Kronecker equivalence). -/
theorem projective_tensorUnitQ : Module.Projective ℚ (𝟙_ (ModuleCat.{0} ℚ)) :=
  inferInstanceAs (Module.Projective ℚ ℚ)

attribute [local instance] projective_tensorUnitQ

/-- **G5b.** `H^N(K; ℚ) ≠ 0` for a compact group manifold of dimension `N`. -/
theorem HQ_top_ne_zero [CompactSpace K] (hN : finrank ℝ E = N) :
    ¬ IsZero (HQ (TopCat.of K) N) := by
  intro hZ
  apply GroupManifold.singularHomology_top_ne_zero_of_group (K := K) hN
  let H := ((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℚ) N).obj
    (𝟙_ (ModuleCat.{0} ℚ))).obj (TopCat.of K)
  have e := (TopCat.of K).singularKroneckerEquivOfProjectiveHomology
    (𝟙_ (ModuleCat.{0} ℚ)) (𝟙_ (ModuleCat.{0} ℚ)) N
  have hsub : Subsingleton (H ⟶ 𝟙_ (ModuleCat.{0} ℚ)) :=
    haveI := ModuleCat.isZero_iff_subsingleton.1 hZ; e.symm.toEquiv.subsingleton
  refine ModuleCat.isZero_iff_subsingleton.2 ⟨fun a b => ?_⟩
  rw [← sub_eq_zero]
  by_contra hne
  obtain ⟨φ, hφ⟩ := Projective.exists_dual_ne_zero ℚ (V := H) hne
  have := congrArg (fun g : H ⟶ 𝟙_ (ModuleCat.{0} ℚ) => g.hom (a - b))
    (hsub.elim (ModuleCat.ofHom φ) 0)
  exact hφ (this.trans rfl)

omit [Group K] [IsTopologicalGroup K] in
/-- **G5c.** `H^N(K ∖ {y}; ℚ) = 0` for a connected manifold `K` of dimension `N`. -/
theorem HQ_top_compl_isZero [PreconnectedSpace K] (hN : finrank ℝ E = N) (y : K) :
    IsZero (HQ (TopCat.of ({y}ᶜ : Set K)) N) := by
  have hH := TauCeti.isZero_singularHomology_of_isOpen_ne_univ (E := E)
    (𝟙_ (ModuleCat.{0} ℚ)) hN (U := ({y}ᶜ : Set K)) isOpen_compl_singleton
    (fun h => by have := congrArg (y ∈ ·) h; simp at this) (le_refl N)
  have e := (TopCat.of ({y}ᶜ : Set K)).singularKroneckerEquivOfProjectiveHomology
    (𝟙_ (ModuleCat.{0} ℚ)) (𝟙_ (ModuleCat.{0} ℚ)) N
  have : Subsingleton (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℚ) N).obj
      (𝟙_ (ModuleCat.{0} ℚ))).obj (TopCat.of ({y}ᶜ : Set K)) ⟶ 𝟙_ (ModuleCat.{0} ℚ)) :=
    ⟨hH.eq_of_src⟩
  exact ModuleCat.isZero_iff_subsingleton.2 e.toEquiv.subsingleton

/-- **G5d.** A self-map of a nontrivial compact connected group manifold that is onto on rational
cohomology in every positive degree is onto. -/
theorem surjective_of_surjective_pb_top [CompactSpace K] [PreconnectedSpace K] [Nontrivial K]
    (hN : finrank ℝ E = N) (f : C(K, K))
    (hf : ∀ d, 0 < d → Function.Surjective (pb (TopCat.ofHom f) d)) :
    Function.Surjective f := by
  -- `N > 0`: a zero-dimensional connected manifold is a point
  have hN0 : 0 < N := by
    rcases Nat.eq_zero_or_pos N with h0 | h0
    · exfalso
      have : Subsingleton E := Module.finrank_zero_iff.1 (hN.trans h0)
      have : DiscreteTopology K := ChartedSpace.discreteTopology (H := E) K
      obtain ⟨a, b, hab⟩ := exists_pair_ne K
      exact hab (continuous_id.isConst_of_preconnectedSpace a b)
    · exact h0
  intro y
  by_contra hy
  push Not at hy
  let g : TopCat.of K ⟶ TopCat.of ({y}ᶜ : Set K) :=
    TopCat.ofHom ⟨fun x => ⟨f x, hy x⟩, by fun_prop⟩
  let i : TopCat.of ({y}ᶜ : Set K) ⟶ TopCat.of K :=
    TopCat.ofHom ⟨Subtype.val, continuous_subtype_val⟩
  have hfac : TopCat.ofHom f = g ≫ i := rfl
  have hzero : ∀ z, pb (TopCat.ofHom f) N z = 0 := by
    intro z
    rw [hfac, pb, TopCat.singularCohomologyMap_comp]
    have h0 : (TopCat.singularCohomologyMap (R := 𝟙_ (ModuleCat.{0} ℚ)) (k := ℚ)
        (M := 𝟙_ (ModuleCat.{0} ℚ)) i N).hom z = 0 :=
      (ModuleCat.isZero_iff_subsingleton.1 (HQ_top_compl_isZero hN y)).elim _ _
    simp [h0]
  apply HQ_top_ne_zero (K := K) hN
  refine ModuleCat.isZero_iff_subsingleton.2 ⟨fun a b => ?_⟩
  obtain ⟨a', rfl⟩ := hf N hN0 a
  obtain ⟨b', rfl⟩ := hf N hN0 b
  rw [hzero, hzero]

end CDCompact.GR
