/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.RepresentationTheory.ProjectiveLattice.Rational
import Mathlib.RingTheory.Flat.Basic

/-!
# Projective `ℤ[G]`-lattices are commensurable with free lattices

Let `G` be a finite group and `P` a finitely generated projective `ℤ[G]`-module, so that
`ℚ ⊗ P ≅ ℚ[G]ʳ` (`Representation.exists_equiv_ofModule'_pi_of_projective`). Clearing denominators
in both directions gives `ℤ[G]`-linear maps `g : ℤ[G]ʳ → P` and `k : P → ℤ[G]ʳ` whose composites
are multiplication by the same positive integer `m`.

## Main results

* `Representation.exists_linearMap_pi_nsmul`: an equivariant map from `ℤ[G]ᵃ` to a rational
  representation becomes integral after multiplication by a positive integer.
* `Representation.exists_linearMap_pi_comp_eq_nsmul`: `g ∘ k = m` and `k ∘ g = m`.
-/

open scoped MonoidAlgebra TensorProduct

namespace Representation

section Clear

variable {G : Type*} [Group G]

/-- Every element of `ℚ[G]` has a positive integer multiple with integer coefficients. -/
theorem exists_natCast_smul_eq_mapRingHom (a : MonoidAlgebra ℚ G) :
    ∃ N : ℕ, 0 < N ∧ ∃ c : MonoidAlgebra ℤ G,
      (N : ℚ) • a = MonoidAlgebra.mapRingHom G (Int.castRingHom ℚ) c := by
  induction a using MonoidAlgebra.induction_linear with
  | zero => exact ⟨1, one_pos, 0, by simp⟩
  | add a b ha hb =>
    obtain ⟨N₁, hN₁, c₁, hc₁⟩ := ha
    obtain ⟨N₂, hN₂, c₂, hc₂⟩ := hb
    refine ⟨N₁ * N₂, Nat.mul_pos hN₁ hN₂, N₂ • c₁ + N₁ • c₂, ?_⟩
    have hc : ((N₁ * N₂ : ℕ) : ℚ) • (a + b) =
        (N₂ : ℚ) • ((N₁ : ℚ) • a) + (N₁ : ℚ) • ((N₂ : ℚ) • b) := by
      simp only [Nat.cast_mul, smul_add, smul_smul, mul_comm]
    rw [hc, hc₁, hc₂, map_add, map_nsmul, map_nsmul, Nat.cast_smul_eq_nsmul ℚ,
      Nat.cast_smul_eq_nsmul ℚ]
  | single h q =>
    refine ⟨q.den, q.den_pos, MonoidAlgebra.single h q.num, ?_⟩
    rw [MonoidAlgebra.smul_single', mul_comm, Rat.mul_den_eq_num,
      MonoidAlgebra.mapRingHom_single, eq_intCast]

/-- Every vector of `ℚ[G]ʳ` has a positive integer multiple with integer coefficients. -/
theorem exists_natCast_smul_eq_mapRingHom_pi {r : ℕ} (v : Fin r → MonoidAlgebra ℚ G) :
    ∃ N : ℕ, 0 < N ∧ ∃ c : Fin r → MonoidAlgebra ℤ G,
      (N : ℚ) • v = fun i ↦ MonoidAlgebra.mapRingHom G (Int.castRingHom ℚ) (c i) := by
  choose Nf hNf cf hcf using fun i ↦ exists_natCast_smul_eq_mapRingHom (v i)
  refine ⟨∏ i, Nf i, Finset.prod_pos fun i _ ↦ hNf i, fun i ↦ ((∏ j, Nf j) / Nf i) • cf i, ?_⟩
  funext i
  have hdvd : Nf i ∣ ∏ j, Nf j := Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
  have hc : ((∏ j, Nf j : ℕ) : ℚ) = (((∏ j, Nf j) / Nf i : ℕ) : ℚ) * (Nf i : ℚ) := by
    rw [← Nat.cast_mul, Nat.div_mul_cancel hdvd]
  rw [Pi.smul_apply, hc, mul_smul, hcf, map_nsmul, Nat.cast_smul_eq_nsmul ℚ]

/-- **Clearing denominators.** Let `ι : Q → V` be an equivariant additive map from a
`ℤ[G]`-module to a rational representation such that every vector of `V` has a positive integer
multiple in the image of `ι`. Then for every equivariant additive map `T : ℤ[G]ᵃ → V` there are
`N > 0` and a `ℤ[G]`-linear `u : ℤ[G]ᵃ → Q` with `ι ∘ u = N • T`. -/
theorem exists_linearMap_pi_nsmul {Q V : Type*} [AddCommGroup Q] [Module (MonoidAlgebra ℤ G) Q]
    [AddCommGroup V] [Module ℚ V] (ρV : Representation ℚ G V) (ι : Q →+ V)
    (hι : ∀ (h : G) q, ι (MonoidAlgebra.single h (1 : ℤ) • q) = ρV h (ι q))
    (hden : ∀ v, ∃ N : ℕ, 0 < N ∧ ∃ q, (N : ℚ) • v = ι q) {a : ℕ}
    (T : (Fin a → MonoidAlgebra ℤ G) →+ V)
    (hT : ∀ (h : G) x, T (MonoidAlgebra.single h (1 : ℤ) • x) = ρV h (T x)) :
    ∃ N : ℕ, 0 < N ∧ ∃ u : (Fin a → MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G] Q,
      ∀ x, ι (u x) = (N : ℚ) • T x := by
  classical
  let e : Fin a → Fin a → MonoidAlgebra ℤ G := fun i ↦ Pi.single i 1
  choose Nf hNf qf hqf using fun i ↦ hden (T (e i))
  set N := ∏ i, Nf i
  have hN : 0 < N := Finset.prod_pos fun i _ ↦ hNf i
  let y : Fin a → Q := fun i ↦ (N / Nf i) • qf i
  have hy : ∀ i, (N : ℚ) • T (e i) = ι (y i) := fun i ↦ by
    have hdvd : Nf i ∣ N := Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
    have hc : (N : ℚ) = ((N / Nf i : ℕ) : ℚ) * (Nf i : ℚ) := by
      rw [← Nat.cast_mul, Nat.div_mul_cancel hdvd]
    rw [hc, mul_smul, hqf, Nat.cast_smul_eq_nsmul ℚ, ← map_nsmul]
  let u : (Fin a → MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G] Q :=
    ∑ i, LinearMap.toSpanSingleton _ _ (y i) ∘ₗ LinearMap.proj i
  have hu : ∀ c, u c = ∑ i, c i • y i := fun c ↦ by
    simp [u, LinearMap.sum_apply]
  refine ⟨N, hN, u, ?_⟩
  let F₁ : (Fin a → MonoidAlgebra ℤ G) →+ V := ι.comp u.toAddMonoidHom
  let F₂ : (Fin a → MonoidAlgebra ℤ G) →+ V :=
    (DistribSMul.toAddMonoidHom V (N : ℚ)).comp T
  suffices F₁ = F₂ from fun c ↦ DFunLike.congr_fun this c
  refine AddMonoidHom.functions_ext _ _ _ fun i x ↦ ?_
  induction x using MonoidAlgebra.induction_on with
  | of h =>
    have h1 : (Pi.single i (MonoidAlgebra.of ℤ G h) : Fin a → MonoidAlgebra ℤ G) =
        MonoidAlgebra.single h (1 : ℤ) • e i := by
      rw [← Pi.single_smul', smul_eq_mul, mul_one, MonoidAlgebra.of_apply]
    have h2 : u (Pi.single i (MonoidAlgebra.of ℤ G h)) = MonoidAlgebra.single h (1 : ℤ) • y i := by
      rw [hu]
      simp [Pi.single_apply]
    change ι (u _) = (N : ℚ) • T _
    rw [h2, hι, ← hy, map_smul, h1, hT]
  | add a b ha hb =>
    rw [Pi.single_add, map_add, map_add, ha, hb]
  | smul n a ha =>
    rw [Pi.single_smul', map_zsmul, map_zsmul, ha]

end Clear

section Pair

variable {G : Type*} [Group G] [Finite G]
  {P : Type*} [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]
  [Module.Finite (MonoidAlgebra ℤ G) P] [Module.Projective (MonoidAlgebra ℤ G) P]

omit [Module (MonoidAlgebra ℤ G) P] [Module.Finite (MonoidAlgebra ℤ G) P]
  [Module.Projective (MonoidAlgebra ℤ G) P] [Finite G] in
/-- For a free `ℤ`-module `P`, the map `P → ℚ ⊗ P`, `y ↦ 1 ⊗ y`, is injective. -/
theorem one_tmul_injective [Module.Free ℤ P] :
    Function.Injective fun y : P ↦ (1 : ℚ) ⊗ₜ[ℤ] y := by
  have hf : Function.Injective (Algebra.linearMap ℤ ℚ) := fun a b h ↦ by
    simpa using h
  have := Module.Flat.rTensor_preserves_injective_linearMap (M := P) _ hf
  intro a b hab
  apply (_root_.TensorProduct.lid ℤ P).symm.injective
  apply this
  simpa using hab

/-- **Projective lattices are commensurable with free lattices.** For a finite group `G` and a
finitely generated projective `ℤ[G]`-module `P` there are `r` with `rank_ℤ P = r * |G|`, an integer
`m > 0` and `ℤ[G]`-linear maps `g : ℤ[G]ʳ → P`, `k : P → ℤ[G]ʳ` with `k ∘ g = m` and
`g ∘ k = m`. -/
theorem exists_linearMap_pi_comp_eq_nsmul :
    ∃ r : ℕ, Module.finrank ℤ P = r * Nat.card G ∧ ∃ m : ℕ, 0 < m ∧
      ∃ (g : (Fin r → MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G] P)
        (k : P →ₗ[MonoidAlgebra ℤ G] (Fin r → MonoidAlgebra ℤ G)),
        (∀ c, k (g c) = m • c) ∧ ∀ y, g (k y) = m • y := by
  classical
  obtain ⟨_, _⟩ := free_int_of_projective G P
  obtain ⟨r, hr, ⟨φ⟩⟩ := exists_equiv_ofModule'_pi_of_projective (G := G) (P := P)
  refine ⟨r, hr.symm, ?_⟩
  set ρ := (ofModule' (k := ℤ) (G := G) P).baseChange ℚ
  set σ := ofModule' (k := ℚ) (G := G) (Fin r → MonoidAlgebra ℚ G)
  let ψ : MonoidAlgebra ℤ G →+* MonoidAlgebra ℚ G := MonoidAlgebra.mapRingHom G (Int.castRingHom ℚ)
  let mapQ : (Fin r → MonoidAlgebra ℤ G) →+ (Fin r → MonoidAlgebra ℚ G) :=
    AddMonoidHom.compLeft ψ.toAddMonoidHom _
  have hmapQ : ∀ c, mapQ c = fun i ↦ ψ (c i) := fun _ ↦ rfl
  have hmapQ_inj : Function.Injective mapQ := fun c d hcd ↦ by
    funext i
    ext h
    have := congr_arg (fun a : MonoidAlgebra ℚ G ↦ a.coeff h) (congr_fun hcd i)
    simpa [mapQ, ψ] using this
  have hmapQ_smul : ∀ (h : G) c, mapQ (MonoidAlgebra.single h (1 : ℤ) • c) = σ h (mapQ c) :=
    fun h c ↦ by
      funext i
      simp [mapQ, ψ, σ, TauCeti.Representation.ofModule'_apply]
  let L := φ.toLinearEquiv.symm
  have hφ : ∀ (h : G) v, φ.toLinearEquiv (ρ h v) = σ h (φ.toLinearEquiv v) := fun h v ↦
    LinearMap.congr_fun (φ.isIntertwining' h) v
  have hL : ∀ (h : G) v, L (σ h v) = ρ h (L v) := fun h v ↦ by
    apply φ.toLinearEquiv.injective
    rw [hφ]
    simp only [L, LinearEquiv.apply_symm_apply]
  let ιP : P →+ ℚ ⊗[ℤ] P := (TensorProduct.mk ℤ ℚ P 1).toAddMonoidHom
  have hιP : ∀ y, ιP y = (1 : ℚ) ⊗ₜ[ℤ] y := fun _ ↦ rfl
  have hιP_smul : ∀ (h : G) y, ιP (MonoidAlgebra.single h (1 : ℤ) • y) = ρ h (ιP y) := fun h y ↦ by
    rw [hιP, hιP, baseChange_apply, LinearMap.baseChange_tmul,
      TauCeti.Representation.ofModule'_apply]
  have hdenP : ∀ t, ∃ N : ℕ, 0 < N ∧ ∃ y, (N : ℚ) • t = ιP y := exists_nsmul_eq_one_tmul
  -- The map `g`.
  obtain ⟨N₁, hN₁, g, hg⟩ := exists_linearMap_pi_nsmul ρ ιP hιP_smul hdenP
    ((L.toLinearMap.toAddMonoidHom).comp mapQ) fun h x ↦ by
      simp only [AddMonoidHom.comp_apply, LinearMap.toAddMonoidHom_coe, LinearEquiv.coe_coe,
        hmapQ_smul, hL]
  -- The map `k`, through a presentation `π : ℤ[G]ⁿ → P` with section `s`.
  obtain ⟨n, π, hπ⟩ := Module.Finite.exists_fin' (MonoidAlgebra ℤ G) P
  obtain ⟨s, hs⟩ := Module.projective_lifting_property π LinearMap.id hπ
  have hπs : ∀ y, π (s y) = y := fun y ↦ LinearMap.congr_fun hs y
  obtain ⟨N₂, hN₂, k', hk'⟩ := exists_linearMap_pi_nsmul σ mapQ hmapQ_smul
    exists_natCast_smul_eq_mapRingHom_pi
    ((φ.toLinearEquiv.toLinearMap.toAddMonoidHom).comp (ιP.comp π.toAddMonoidHom))
    fun h x ↦ by
      simp only [AddMonoidHom.comp_apply, LinearMap.toAddMonoidHom_coe,
        map_smul, hιP_smul]
      exact hφ h _
  have hg' : ∀ c, ιP (g c) = (N₁ : ℚ) • L (mapQ c) := fun c ↦ hg c
  have hφL : ∀ v, φ.toLinearEquiv (L v) = v := φ.toLinearEquiv.apply_symm_apply
  have hLφ : ∀ t, L (φ.toLinearEquiv t) = t := φ.toLinearEquiv.symm_apply_apply
  let k := k' ∘ₗ s
  have hk : ∀ y, mapQ (k y) = (N₂ : ℚ) • φ.toLinearEquiv (ιP y) := fun y ↦ by
    have := hk' (s y)
    simpa [k, hπs] using this
  refine ⟨N₁ * N₂, Nat.mul_pos hN₁ hN₂, g, k, fun c ↦ ?_, fun y ↦ ?_⟩
  · apply hmapQ_inj
    rw [hk, hg', map_smul, hφL, map_nsmul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, Nat.cast_mul,
      mul_comm]
  · apply one_tmul_injective
    change ιP (g (k y)) = ιP ((N₁ * N₂) • y)
    rw [hg', hk, map_smul, hLφ, map_nsmul, ← Nat.cast_smul_eq_nsmul ℚ, smul_smul, Nat.cast_mul]

end Pair

end Representation
