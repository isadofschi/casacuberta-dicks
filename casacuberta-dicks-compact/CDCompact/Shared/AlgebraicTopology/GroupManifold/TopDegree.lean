/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.AlgebraicTopology.Singular.LocalHomology.Compact

/-!
# Top rational homology of a compact group manifold

Let `K` be a compact Hausdorff topological group which is a topological manifold modelled on a
finite-dimensional real normed space `E` with `finrank ℝ E = N`. Then `H_N(K; ℚ) ≠ 0`
(`CDCompact.singularHomology_top_ne_zero_of_group`).

Proof (group orientability). Fix a generator `α₁` of the local homology `H_N(K, K ∖ 1; ℚ)` and
translate it: `α g := (L_g)_* α₁ ∈ H_N(K, K ∖ g)`. Near `1` this family is the family of
restrictions of one class `β₀ ∈ H_N(K, K ∖ D)` (`D` a compact chart ball around `1`): for `v` in a
path-connected neighbourhood `P` of `1` with `P⁻¹ P ⊆ D`, a path `γ` from `1` to `v` in `P` gives a
homotopy `L_{γ τ}` from `id` to `L_v` which never moves a point outside `D` onto `v`, so
`(L_v)_* = restriction` on `H_N(K, K ∖ D) → H_N(K, K ∖ v)`. Near any other point translate by
`L_x`. Gluing (`TauCeti.existsUnique_localHomologyRestriction_eq_of_isCompact` at `A = univ`) gives
a class of `H_N(K, K ∖ K) = H_N(K)` restricting to `α₁ ≠ 0` at `1`.

Neither connectedness nor smoothness is used.
-/

open CategoryTheory Limits Set Topology Module TauCeti

namespace CDCompact

namespace GroupManifold

variable {K : Type} [TopologicalSpace K] [Group K] [IsTopologicalGroup K]

/-- Left translation by `g`, as a continuous map. -/
def leftTransl (g : K) : C(K, K) := ⟨(g * ·), by fun_prop⟩

@[simp] lemma leftTransl_apply (g x : K) : leftTransl g x = g * x := rfl

lemma leftTransl_preimage_singleton (g y : K) : leftTransl g ⁻¹' {y} = {g⁻¹ * y} := by
  ext x; simp [eq_inv_mul_iff_mul_eq]

lemma leftTransl_one : leftTransl (1 : K) = ContinuousMap.id K := by
  ext x; simp

lemma leftTransl_comp (g h : K) : (leftTransl g).comp (leftTransl h) = leftTransl (g * h) := by
  ext x; simp [mul_assoc]

lemma leftTransl_comp_inv_mul (x y : K) :
    (leftTransl x).comp (leftTransl (x⁻¹ * y)) = leftTransl y := by
  rw [leftTransl_comp, mul_inv_cancel_left]

/-- The homotopy `L_{γ τ}` from `L_1` to `L_v` along a path `γ` from `1` to `v`. -/
def translHomotopy {v : K} (γ : Path (1 : K) v) : (leftTransl (1 : K)).Homotopy (leftTransl v) where
  toFun p := γ p.1 * p.2
  continuous_toFun := by fun_prop
  map_zero_left x := by simp
  map_one_left x := by simp

local notation "Qc" => ModuleCat.of ℚ ℚ

omit [Group K] [IsTopologicalGroup K] in
/-- Equal maps give equal maps of local homology (any preimage proofs). -/
lemma localHomologyMap_congr' {L : Type} [TopologicalSpace L] {j₁ j₂ : C(K, L)} (hj : j₁ = j₂)
    {S : Set K} {T : Set L} (h₁ : j₁ ⁻¹' T ⊆ S) (h₂ : j₂ ⁻¹' T ⊆ S) (n : ℕ) :
    localHomologyMap Qc j₁ h₁ n = localHomologyMap Qc j₂ h₂ n := by
  subst hj; rfl

/-- If `γ` is a path from `1` to `v` with `(γ τ)⁻¹ v ∈ D` for all `τ`, then left translation by `v`
on `H_n(K, K ∖ D) → H_n(K, K ∖ v)` is the restriction map. -/
lemma localHomologyMap_leftTransl_eq_restriction {D : Set K} {v : K} (hv : v ∈ D)
    (γ : Path (1 : K) v) (hγ : ∀ τ, (γ τ)⁻¹ * v ∈ D) (n : ℕ) :
    localHomologyMap Qc (leftTransl v)
        (by rw [leftTransl_preimage_singleton, inv_mul_cancel, singleton_subset_iff];
            simpa using hγ 1) n =
      localHomologyRestriction Qc (singleton_subset_iff.2 hv) n := by
  rw [← localHomologyMap_eq_of_homotopy Qc (translHomotopy γ)
      (S := D) (T := {v}) (fun τ y hy h => hy (by
        have h' : γ τ * y = v := h
        have hy' : y = (γ τ)⁻¹ * v := eq_inv_mul_of_mul_eq h'
        exact hy' ▸ hγ τ))
      (by rw [leftTransl_preimage_singleton, inv_one, one_mul, singleton_subset_iff]; exact hv)]
  rw [localHomologyMap_congr Qc leftTransl_one]
  exact localHomologyMap_id Qc _ n

variable [T2Space K]
  {E : Type} [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E] [ChartedSpace E K]

/-- **Top rational homology of a compact group manifold is nonzero.** A compact Hausdorff
topological group modelled on a finite-dimensional real normed space `E` with `finrank ℝ E = N`
has `H_N(K; ℚ) ≠ 0`. -/
theorem singularHomology_top_ne_zero_of_group [CompactSpace K] {N : ℕ}
    (hN : finrank ℝ E = N) :
    ¬ IsZero (((AlgebraicTopology.singularHomologyFunctor (ModuleCat.{0} ℚ) N).obj
      (ModuleCat.of ℚ ℚ)).obj (TopCat.of K)) := by
  intro hZ
  -- the local generator at `1`
  let e := localHomologySingletonLinearEquiv (E := E) Qc hN (LinearEquiv.refl ℚ ℚ) (1 : K)
  set α₁ := e.symm 1 with hα₁
  have hα₁0 : α₁ ≠ 0 := by
    rw [hα₁]; exact (LinearEquiv.map_ne_zero_iff _).2 one_ne_zero
  -- a compact chart ball `D` around `1`
  obtain ⟨D, hD, -, hDiso⟩ :=
    exists_isCompact_mem_nhds_isIso_localHomologyRestriction (E := E) Qc (1 : K) N
  have h1D : (1 : K) ∈ D := mem_of_mem_nhds hD
  have := hDiso 1 h1D
  let r1 := localHomologyRestriction Qc (singleton_subset_iff.2 h1D) N
  let β₀ := inv r1 α₁
  have hβ₀ : r1 β₀ = α₁ := by
    show (inv r1 ≫ r1) α₁ = α₁
    rw [IsIso.inv_hom_id]; rfl
  -- a path-connected neighbourhood `P` of `1` with `P⁻¹ P ⊆ D`
  obtain ⟨V, hVo, hV1, hVD⟩ := exists_open_nhds_one_split hD
  have hW : V ∩ (fun x : K => x⁻¹) ⁻¹' V ∈ 𝓝 (1 : K) :=
    Filter.inter_mem (hVo.mem_nhds hV1)
      (continuous_inv.continuousAt.preimage_mem_nhds (by simpa using hVo.mem_nhds hV1))
  have := ChartedSpace.locallyPathConnectedSpace E K
  obtain ⟨P, ⟨hP, hPc⟩, hPW⟩ := (path_connected_basis (1 : K)).mem_iff.1 hW
  have hPD : ∀ a ∈ P, ∀ b ∈ P, a⁻¹ * b ∈ D := fun a ha b hb =>
    hVD _ (hPW ha).2 _ (hPW hb).1
  have hPD' : P ⊆ D := fun b hb => by simpa using hPD 1 (mem_of_mem_nhds hP) b hb
  -- the translated family
  let α : ∀ g : K, (localHomology Qc ({g} : Set K) N : ModuleCat.{0} ℚ) := fun g =>
    localHomologyMap Qc (leftTransl g)
      (by rw [leftTransl_preimage_singleton, inv_mul_cancel]) N α₁
  -- near `1`, the family is the family of restrictions of `β₀`
  have hnear : ∀ v (hv : v ∈ P),
      α v = localHomologyRestriction Qc (singleton_subset_iff.2 (hPD' hv)) N β₀ := by
    intro v hv
    obtain ⟨γ, hγP⟩ := hPc.joinedIn 1 (mem_of_mem_nhds hP) v hv
    have key := localHomologyMap_leftTransl_eq_restriction (hPD' hv) γ
      (fun τ => hPD _ (hγP τ) _ hv) N
    rw [← key]
    show localHomologyMap Qc (leftTransl v) _ N α₁ = _
    rw [← hβ₀]
    exact (ConcreteCategory.comp_apply _ _ _).symm.trans (ConcreteCategory.congr_hom
      (localHomologyRestriction_comp_localHomologyMap Qc (leftTransl v)
        (singleton_subset_iff.2 h1D)
        (by rw [leftTransl_preimage_singleton, inv_mul_cancel]) N) β₀)
  -- the family is locally a single class
  have hloc : ∀ x ∈ (univ : Set K), ∃ U ∈ 𝓝[univ] x,
      ∃ β : (localHomology Qc U N : ModuleCat.{0} ℚ),
      ∀ y (hy : y ∈ U), y ∈ univ →
        localHomologyRestriction Qc (singleton_subset_iff.2 hy) N β = α y := by
    intro x _
    refine ⟨leftTransl x⁻¹ ⁻¹' P, ?_, localHomologyMap Qc (leftTransl x)
      (fun z hz => hPD' (by simpa [← mul_assoc] using hz)) N β₀, ?_⟩
    · rw [nhdsWithin_univ]
      exact (leftTransl x⁻¹).continuous.continuousAt.preimage_mem_nhds
        (by simpa using hP)
    · intro y hy _
      have hy' : x⁻¹ * y ∈ P := hy
      have hpre : leftTransl x ⁻¹' {y} ⊆ {x⁻¹ * y} := by
        rw [leftTransl_preimage_singleton]
      have e1 := ConcreteCategory.congr_hom
        (localHomologyMap_comp_localHomologyRestriction Qc (leftTransl x)
          (singleton_subset_iff.2 hy) (fun z hz => hPD' (by simpa [← mul_assoc] using hz)) N) β₀
      have e2 := ConcreteCategory.congr_hom
        (localHomologyRestriction_comp_localHomologyMap Qc (leftTransl x)
          (singleton_subset_iff.2 (hPD' hy')) hpre N) β₀
      have e3 := ConcreteCategory.congr_hom
        (localHomologyMap_comp Qc (leftTransl (x⁻¹ * y)) (leftTransl x)
          (by rw [leftTransl_preimage_singleton, inv_mul_cancel]) hpre N) α₁
      rw [ConcreteCategory.comp_apply] at e1 e2 e3
      rw [e1, ← e2, ← hnear _ hy']
      show localHomologyMap Qc (leftTransl x) _ N
          (localHomologyMap Qc (leftTransl (x⁻¹ * y)) _ N α₁) =
        localHomologyMap Qc (leftTransl y) _ N α₁
      rw [e3]
      exact ConcreteCategory.congr_hom
        (localHomologyMap_congr' (leftTransl_comp_inv_mul x y) _ _ N) α₁
  obtain ⟨γ, hγ, -⟩ :=
    existsUnique_localHomologyRestriction_eq_of_isCompact Qc hN isCompact_univ α hloc
  -- `γ ∈ H_N(K, K ∖ K) ≅ H_N(K) = 0`
  have hπ := asIso ((TopPair.ofSubset ((univ : Set (TopCat.of K))ᶜ)).singularHomologyπ Qc N)
  have hZ' : IsZero (localHomology Qc (univ : Set K) N) := hZ.of_iso hπ.symm
  have hγ0 : γ = 0 := (ModuleCat.isZero_iff_subsingleton.1 hZ').elim _ _
  have h1 := hγ 1 (mem_univ _)
  rw [hγ0, map_zero] at h1
  apply hα₁0
  have : α 1 = α₁ := by
    show localHomologyMap Qc (leftTransl (1 : K)) _ N α₁ = α₁
    rw [localHomologyMap_congr' leftTransl_one _ (by simp) N]
    refine (ConcreteCategory.congr_hom (localHomologyMap_id Qc _ N) α₁).trans ?_
    exact ConcreteCategory.congr_hom (localHomologyRestriction_refl Qc ({1} : Set K) N) α₁
  rw [← this, ← h1]

end GroupManifold

end CDCompact
