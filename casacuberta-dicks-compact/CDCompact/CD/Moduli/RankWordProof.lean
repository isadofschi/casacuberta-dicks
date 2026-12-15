/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Lie.LieCalculus
import CDCompact.Shared.Geometry.Lie.PiDeriv
import CDCompact.CD.Moduli.Defs

/-!
# Proof of [SC25, Lemma 5.8] (`rankWordMaps`)

The set `S` of `γ ∈ Γ` with `ρ(p)(γ) = 1` and `d_p ρ(·)(γ) v = 0` whenever all `d_p ρ(·)(wᵢ) v = 0`
is a normal subgroup (product rule (ii), (iv), (iii)) containing the `wᵢ` and all commutators of
elements of `N` (product rule (v)), hence containing `⟪w⟫^Γ [N, N]`.

## Source

[SC25, Lemma 5.8], in the stronger form `ker d_p W ≤ ker d_p X`.
-/

open scoped Manifold ContDiff

attribute [local instance] LieGroup.minSmoothness_of_isRCLikeNormedField

namespace CDCompact

/-- **[SC25, Lemma 5.8], rank of word maps.** Let `ρ : M → Hom(Γ, 𝔾)` be a family of
representations with every `z ↦ ρ(z)(γ)` smooth, `N ⊴ Γ`, and `p ∈ M` with `ρ(p)(N) = 1`. For
`w₀, …, w_{k-1} ∈ N` and `x_j ∈ ⟪w⟫^Γ [N, N]`, the map `X = (ρ(·)(x_j))_j : M → 𝔾^k` satisfies
`d_p X = A ∘ d_p W` for a linear `A`; equivalently `ker d_p W ≤ ker d_p X`, so
`rk d_p W ≥ rk d_p X`.

Proof route: write `x_j = ∏ p w^{±1} p⁻¹ · ∏ [u, v]` and apply `productRule` (ii)–(v) at `p`,
where every `W_α`, `U`, `V` equals `1`. -/
theorem rankWordMaps :
    ∀ (Γ : Type) [Group Γ]
      (E : Type) [NormedAddCommGroup E] [NormedSpace ℝ E] [FiniteDimensional ℝ E]
      (H : Type) [TopologicalSpace H] (I : ModelWithCorners ℝ E H)
      (𝔾 : Type) [TopologicalSpace 𝔾] [ChartedSpace H 𝔾] [Group 𝔾] [LieGroup I ∞ 𝔾]
      (EM : Type) [NormedAddCommGroup EM] [NormedSpace ℝ EM]
      (HM : Type) [TopologicalSpace HM] (J : ModelWithCorners ℝ EM HM)
      (M : Type) [TopologicalSpace M] [ChartedSpace HM M] [IsManifold J ∞ M]
      (ρ : M → Γ →* 𝔾), (∀ γ, ContMDiff J I ∞ fun z => ρ z γ) →
      ∀ (N : Subgroup Γ), N.Normal → ∀ p : M, N ≤ (ρ p).ker →
      ∀ (k : ℕ) (w x : Fin k → Γ), (∀ i, w i ∈ N) →
        (∀ j, x j ∈ Subgroup.normalClosure (Set.range w) ⊔ ⁅N, N⁆) →
        LinearMap.ker (dM J (ModelWithCorners.pi fun _ : Fin k => I) (fun z j => ρ z (w j)) p :
            EM →ₗ[ℝ] (Fin k → E)) ≤
          LinearMap.ker (dM J (ModelWithCorners.pi fun _ : Fin k => I) (fun z j => ρ z (x j)) p :
            EM →ₗ[ℝ] (Fin k → E)) := by
  intro Γ _ E _ _ _ H _ I 𝔾 _ _ _ _ EM _ _ HM _ J M _ _ _ ρ hρ N hN p hp k w x hw hx
  haveI : IsManifold J 1 M := IsManifold.of_le (n := ∞) (by simp)
  have hd : ∀ γ : Γ, MDifferentiableAt J I (fun z => ρ z γ) p := fun γ =>
    ((hρ γ).mdifferentiable (by simp)) p
  have PR := productRule E H I 𝔾 EM HM J M
  have hN1 : ∀ γ ∈ N, ρ p γ = 1 := fun γ hγ => (MonoidHom.mem_ker).1 (hp hγ)
  let S : Subgroup Γ :=
    { carrier := {γ | ρ p γ = 1 ∧ ∀ v : EM, (∀ i, dM J I (fun z => ρ z (w i)) p v = 0) →
        dM J I (fun z => ρ z γ) p v = 0}
      one_mem' := by
        refine ⟨map_one _, fun v _ => ?_⟩
        have : (fun z => ρ z (1 : Γ)) = fun _ => (1 : 𝔾) := funext fun z => map_one _
        rw [this]
        have hc : dM J I (fun _ : M => (1 : 𝔾)) p = 0 := mfderiv_const
        rw [hc]; rfl
      mul_mem' := by
        rintro a b ⟨ha1, ha⟩ ⟨hb1, hb⟩
        refine ⟨by rw [map_mul, ha1, hb1, mul_one], fun v hv => ?_⟩
        have e := (PR _ _ p (hd a) (hd b)).2.1 ha1 hb1
        have : (fun z => ρ z (a * b)) = fun z => ρ z a * ρ z b := funext fun z => map_mul _ _ _
        rw [this, e]
        simp [ha v hv, hb v hv]
      inv_mem' := by
        rintro a ⟨ha1, ha⟩
        refine ⟨by rw [map_inv, ha1, inv_one], fun v hv => ?_⟩
        have e := (PR _ _ p (hd a) (hd a)).2.2.2.1 ha1
        have : (fun z => ρ z a⁻¹) = fun z => (ρ z a)⁻¹ := funext fun z => map_inv _ _
        rw [this, e]
        simp [ha v hv] }
  have hSn : S.Normal := by
    refine ⟨fun a ⟨ha1, ha⟩ δ => ?_⟩
    refine ⟨by rw [map_mul, map_mul, map_inv, ha1, mul_one, mul_inv_cancel], fun v hv => ?_⟩
    have e := (PR _ _ p (hd δ) (hd a)).2.2.1 ha1
    have : (fun z => ρ z (δ * a * δ⁻¹)) = fun z => ρ z δ * ρ z a * (ρ z δ)⁻¹ :=
      funext fun z => by simp [map_mul, map_inv]
    rw [this, e]
    simp [ha v hv]
  have hwS : ∀ i, w i ∈ S := fun i => ⟨hN1 _ (hw i), fun v hv => hv i⟩
  have hcomm : ⁅N, N⁆ ≤ S := by
    rw [Subgroup.commutator_def]
    refine (Subgroup.closure_le S).2 ?_
    rintro _ ⟨a, ha, b, hb, rfl⟩
    have ha1 := hN1 a ha
    have hb1 := hN1 b hb
    have e := (PR _ _ p (hd a) (hd b)).2.2.2.2 ha1 hb1
    rw [commutatorElement_def]
    refine ⟨by rw [map_mul, map_mul, map_mul, map_inv, map_inv, ha1, hb1]; simp, fun v _ => ?_⟩
    have : (fun z => ρ z (a * b * a⁻¹ * b⁻¹)) = fun z => ρ z a * ρ z b * (ρ z a)⁻¹ * (ρ z b)⁻¹ :=
      funext fun z => by simp [map_mul, map_inv]
    rw [this, e]; rfl
  have hxS : ∀ j, x j ∈ S := fun j => by
    have := hx j
    exact (sup_le (Subgroup.normalClosure_le_normal (by rintro _ ⟨i, rfl⟩; exact hwS i)) hcomm) this
  intro v hv
  have hF : MDifferentiableAt J (ModelWithCorners.pi fun _ : Fin k => I) (fun z j => ρ z (w j)) p :=
    mdifferentiableAt_pi_iff.2 fun j => hd (w j)
  have hv' : ∀ i, dM J I (fun z => ρ z (w i)) p v = 0 := fun i => by
    have := mfderiv_pi_component hF i v
    have h0 : dM J (ModelWithCorners.pi fun _ : Fin k => I) (fun z j => ρ z (w j)) p v = 0 :=
      LinearMap.mem_ker.1 hv

    exact this.symm.trans (congrFun h0 i)
  have hF' : MDifferentiableAt J (ModelWithCorners.pi fun _ : Fin k => I) (fun z j => ρ z (x j)) p :=
    mdifferentiableAt_pi_iff.2 fun j => hd (x j)
  refine LinearMap.mem_ker.2 (funext fun j => ?_)
  have := mfderiv_pi_component hF' j v
  change dM J (ModelWithCorners.pi fun _ : Fin k => I) (fun z j => ρ z (x j)) p v j = 0

  exact this.trans ((hxS j).2 v hv')

end CDCompact
