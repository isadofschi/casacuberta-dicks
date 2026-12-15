/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import TauCeti.RingTheory.StableRange
import TauCeti.RingTheory.Jacobson.Finite
import CDCompact.Shared.RingTheory.StableRange.Jacobson

/-!
# Semisimple and semilocal rings have stable range one

* `Module.End K V` for a finite-dimensional vector space over a division ring has `sr ≤ 1`
  (linear algebra: complements and rank–nullity).
* Hence `Matrix n n D` (`D` a division ring), arbitrary products of rings of `sr ≤ 1`, and so
  (Wedderburn–Artin) every semisimple ring has `sr ≤ 1`.
* By lifting along the Jacobson radical: a ring `R` with `R ⧸ J(R)` semisimple has `sr ≤ 1`;
  in particular Artinian rings, and module-finite algebras over a commutative local ring
  (e.g. `ℤ_[p][G]` for a finite group `G`).

## Main results

* `TauCeti.hasStableRangeLE_one_moduleEnd`
* `TauCeti.hasStableRangeLE_one_matrix`
* `TauCeti.hasStableRangeLE_pi`
* `TauCeti.hasStableRangeLE_one_of_isSemisimpleRing`
* `TauCeti.hasStableRangeLE_one_of_isSemisimpleRing_quotient_jacobson`
* `TauCeti.hasStableRangeLE_one_of_isArtinianRing`
* `TauCeti.isSemisimpleRing_quotient_jacobson_of_moduleFinite`
* `TauCeti.hasStableRangeLE_one_of_moduleFinite_isLocalRing`
-/

namespace TauCeti

open _root_.Module

section End

variable {K V : Type*} [DivisionRing K] [AddCommGroup V] [Module K V] [FiniteDimensional K V]

/-- Core linear algebra: if `a₀ b₀ + a₁ b₁ = 1` in `End_K V`, there is `c` with `a₀ + a₁ c`
invertible. -/
theorem exists_isUnit_add_mul_of_moduleEnd (a₀ a₁ b₀ b₁ : Module.End K V)
    (hab : a₀ * b₀ + a₁ * b₁ = 1) : ∃ c : Module.End K V, IsUnit (a₀ + a₁ * c) := by
  set N := LinearMap.ker a₀
  obtain ⟨N', hN⟩ := N.exists_isCompl
  obtain ⟨Q, hQ⟩ := (LinearMap.range a₀).exists_isCompl
  -- projection onto `Q` along `range a₀`
  let π : V →ₗ[K] Q := Q.projectionOnto (LinearMap.range a₀) hQ.symm
  have hπa : ∀ x, π (a₀ x) = 0 := fun x ↦
    Submodule.projectionOnto_apply_right hQ.symm ⟨a₀ x, LinearMap.mem_range_self a₀ x⟩
  have hsurj : LinearMap.range (π ∘ₗ a₁) = ⊤ := by
    rw [eq_top_iff]
    rintro q -
    refine ⟨b₁ q, ?_⟩
    have h1 : (q : V) = a₀ (b₀ q) + a₁ (b₁ q) := by
      have := congrArg (fun f : Module.End K V ↦ f q) hab
      simpa using this.symm
    have h2 : π (q : V) = q := Submodule.projectionOnto_apply_left hQ.symm q
    have h3 := congrArg π h1
    rw [h2, map_add, hπa, zero_add] at h3
    exact h3.symm
  obtain ⟨σ, hσ⟩ := (π ∘ₗ a₁).exists_rightInverse_of_surjective hsurj
  have hrank : finrank K N = finrank K Q := by
    have h1 : finrank K (LinearMap.range a₀) + finrank K N = finrank K V :=
      LinearMap.finrank_range_add_finrank_ker a₀
    have h2 : finrank K (LinearMap.range a₀) + finrank K Q = finrank K V :=
      Submodule.finrank_add_eq_of_isCompl hQ
    omega
  let θ : N ≃ₗ[K] Q := LinearEquiv.ofFinrankEq N Q hrank
  let pN : V →ₗ[K] N := N.projectionOnto N' hN
  let c : Module.End K V := σ ∘ₗ (θ : N →ₗ[K] Q) ∘ₗ pN
  refine ⟨c, ?_⟩
  rw [Module.End.isUnit_iff]
  have hinj : Function.Injective (a₀ + a₁ * c) := by
    rw [← LinearMap.ker_eq_bot, Submodule.eq_bot_iff]
    intro x hx
    rw [LinearMap.mem_ker] at hx
    have hx' : a₀ x + a₁ (σ (θ (pN x))) = 0 := by simpa [c] using hx
    have hπ := congrArg π hx'
    have hσx : π (a₁ (σ (θ (pN x)))) = θ (pN x) :=
      congrArg (fun g : Q →ₗ[K] Q ↦ g (θ (pN x))) hσ
    rw [map_add, hπa, zero_add, hσx, map_zero] at hπ
    have hpN : pN x = 0 := θ.injective (by rw [hπ, map_zero])
    have hxN' : x ∈ N' := by
      rw [← Submodule.ker_projectionOnto hN]
      exact hpN
    have hxN : x ∈ N := by
      rw [LinearMap.mem_ker]
      simpa [hpN] using hx'
    exact (Submodule.disjoint_def.mp hN.disjoint) x hxN hxN'
  exact ⟨hinj, LinearMap.injective_iff_surjective.mp hinj⟩

variable (K V) in
/-- The endomorphism ring of a finite-dimensional vector space over a division ring has Bass
stable range at most `1`. -/
theorem hasStableRangeLE_one_moduleEnd : HasStableRangeLE (Module.End K V) 1 := by
  refine hasStableRangeLE_iff_exists_sum_eq_one.mpr fun a b hab ↦ ?_
  rw [Fin.sum_univ_two] at hab
  obtain ⟨c, hc⟩ := exists_isUnit_add_mul_of_moduleEnd (a 0) (a 1) (b 0) (b 1) hab
  obtain ⟨u, hu⟩ := hc
  refine ⟨fun _ ↦ c, fun _ ↦ ↑u⁻¹, ?_⟩
  simp only [Finset.univ_unique, Fin.default_eq_zero, Finset.sum_singleton]
  change (a 0 + a 1 * c) * ↑u⁻¹ = 1
  rw [← hu, Units.mul_inv]

end End

/-- A matrix ring over a division ring has Bass stable range at most `1`. -/
theorem hasStableRangeLE_one_matrix (n : Type*) [Fintype n] [DecidableEq n] (D : Type*)
    [DivisionRing D] : HasStableRangeLE (Matrix n n D) 1 := by
  let e₀ : D ≃+* Module.End Dᵐᵒᵖ Dᵐᵒᵖ :=
    (RingEquiv.opOp D).trans (RingEquiv.moduleEndSelf Dᵐᵒᵖ)
  let e : Matrix n n D ≃+* Module.End Dᵐᵒᵖ (n → Dᵐᵒᵖ) :=
    (e₀.mapMatrix (m := n)).trans (endVecRingEquivMatrixEnd ..).symm
  exact (RingEquiv.hasStableRangeLE_iff e).mpr (hasStableRangeLE_one_moduleEnd _ _)

/-- Bass stable range of an arbitrary product of rings is bounded by a uniform bound on the
factors. -/
theorem hasStableRangeLE_pi {ι : Type*} {R : ι → Type*} [∀ i, Ring (R i)] {s : ℕ}
    (h : ∀ i, HasStableRangeLE (R i) s) : HasStableRangeLE (∀ i, R i) s := by
  refine hasStableRangeLE_iff_exists_sum_eq_one.mpr fun a b hab ↦ ?_
  have hab' : ∀ i, ∑ k, a k i * b k i = 1 := fun i ↦ by
    simpa [Finset.sum_apply] using congrFun hab i
  choose c d hcd using fun i ↦
    hasStableRangeLE_iff_exists_sum_eq_one.mp (h i) (fun k ↦ a k i) (fun k ↦ b k i) (hab' i)
  refine ⟨fun k i ↦ c i k, fun k i ↦ d i k, funext fun i ↦ ?_⟩
  simpa [Finset.sum_apply] using hcd i

/-- **Semisimple rings have stable range one** (via Wedderburn–Artin). -/
theorem hasStableRangeLE_one_of_isSemisimpleRing (R : Type*) [Ring R] [IsSemisimpleRing R] :
    HasStableRangeLE R 1 := by
  obtain ⟨n, D, d, _, -, ⟨e⟩⟩ := IsSemisimpleRing.exists_ringEquiv_pi_matrix_divisionRing R
  exact (RingEquiv.hasStableRangeLE_iff e).mpr
    (hasStableRangeLE_pi fun i ↦ hasStableRangeLE_one_matrix _ _)

/-- **Semilocal rings have stable range one:** if `R ⧸ J(R)` is semisimple, `sr(R) ≤ 1`. -/
theorem hasStableRangeLE_one_of_isSemisimpleRing_quotient_jacobson (R : Type*) [Ring R]
    [IsSemisimpleRing (R ⧸ Ring.jacobson R)] : HasStableRangeLE R 1 :=
  hasStableRangeLE_quotient_jacobson_iff.mp (hasStableRangeLE_one_of_isSemisimpleRing _)

/-- Artinian rings have stable range one. -/
theorem hasStableRangeLE_one_of_isArtinianRing (R : Type*) [Ring R] [IsArtinianRing R] :
    HasStableRangeLE R 1 :=
  hasStableRangeLE_one_of_isSemisimpleRing_quotient_jacobson R

/-- A module-finite algebra `A` over a commutative local ring `S` is semilocal: `A ⧸ J(A)` is
semisimple. (No Noetherian or completeness hypothesis is needed: `𝔪_S A ⊆ J(A)` by Nakayama, and
`A ⧸ J(A)` is a finite algebra over the residue field.) -/
theorem isSemisimpleRing_quotient_jacobson_of_moduleFinite (S : Type*) [CommRing S]
    [IsLocalRing S] (A : Type*) [Ring A] [Algebra S A] [Module.Finite S A] :
    IsSemisimpleRing (A ⧸ Ring.jacobson A) := by
  set J := Ring.jacobson A
  have hB : ∀ r ∈ IsLocalRing.maximalIdeal S, algebraMap S (A ⧸ J) r = 0 := fun r hr ↦ by
    rw [← (Ideal.Quotient.mkₐ S J).commutes r, Ideal.Quotient.mkₐ_eq_mk,
      Ideal.Quotient.eq_zero_iff_mem]
    refine Ring.algebraMap_mem_jacobson ?_
    rw [← Ideal.jacobson_bot]
    exact IsLocalRing.maximalIdeal_le_jacobson ⊥ hr
  let := Ideal.Quotient.field (IsLocalRing.maximalIdeal S)
  let := Ideal.Quotient.algebraQuotientOfLEComap (R := S) (P := J) fun r hr ↦ by
    rw [Ideal.mem_comap, ← Ideal.Quotient.eq_zero_iff_mem]; exact hB r hr
  have : IsScalarTower S (S ⧸ IsLocalRing.maximalIdeal S) (A ⧸ J) := .of_algebraMap_eq' rfl
  have : Module.Finite S (A ⧸ J) :=
    .of_surjective (Ideal.Quotient.mkₐ S J).toLinearMap Ideal.Quotient.mk_surjective
  have : Module.Finite (S ⧸ IsLocalRing.maximalIdeal S) (A ⧸ J) :=
    .of_restrictScalars_finite S _ _
  have : IsArtinianRing (A ⧸ J) := .of_finite (S ⧸ IsLocalRing.maximalIdeal S) (A ⧸ J)
  exact ((Ideal.quotEquivOfEq (Ring.jacobson_quotient_jacobson A)).trans
    (RingEquiv.quotientBot _)).isSemisimpleRing

/-- A module-finite algebra over a commutative local ring has stable range one. Applies to
`MonoidAlgebra ℤ_[p] G` for finite `G`. -/
theorem hasStableRangeLE_one_of_moduleFinite_isLocalRing (S : Type*) [CommRing S]
    [IsLocalRing S] (A : Type*) [Ring A] [Algebra S A] [Module.Finite S A] :
    HasStableRangeLE A 1 :=
  have := isSemisimpleRing_quotient_jacobson_of_moduleFinite S A
  hasStableRangeLE_one_of_isSemisimpleRing_quotient_jacobson A

end TauCeti
