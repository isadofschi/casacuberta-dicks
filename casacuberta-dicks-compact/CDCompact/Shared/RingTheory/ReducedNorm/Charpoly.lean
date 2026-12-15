/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.LinearAlgebra.Charpoly.ToMatrix
import Mathlib.LinearAlgebra.Eigenspace.Zero
import Mathlib.FieldTheory.Galois.Basic
import Mathlib.RingTheory.UniqueFactorizationDomain.Multiplicity
import Mathlib.Algebra.Polynomial.FieldDivision
import Mathlib.Algebra.Polynomial.Lifts

/-!
# Polynomial and characteristic-polynomial lemmas for the reduced norm

Auxiliary facts used by `CDCompact.Shared.RingTheory.ReducedNorm.Basic`:

* `Polynomial.eq_of_monic_of_pow_eq`: monic `n`-th roots in `K[X]` are unique (`n ≠ 0`);
* `Polynomial.exists_monic_map_eq_of_pow_eq`: Galois descent of a monic `n`-th root of a
  polynomial defined over the base field;
* `Matrix.charpoly_blockDiagonal`, `LinearMap.charpoly_pi`: characteristic polynomial of a
  block-diagonal matrix / of a "diagonal" endomorphism of a finite product `ι → M`;
* `LinearMap.charpoly_eq_X_sub_one_pow_of_isNilpotent`: unipotent endomorphisms have
  characteristic polynomial `(X - 1) ^ finrank`.
-/

open Polynomial

namespace Polynomial

/-- **Monic `n`-th roots are unique** in `K[X]`: if `f, g` are monic and `f ^ n = g ^ n` with
`n ≠ 0`, then `f = g`. -/
theorem eq_of_monic_of_pow_eq {K : Type*} [Field K] {f g : K[X]} (hf : f.Monic) (hg : g.Monic)
    {n : ℕ} (hn : n ≠ 0) (h : f ^ n = g ^ n) : f = g := by
  have h1 : f ∣ g := (UniqueFactorizationMonoid.pow_dvd_pow_iff_dvd hn).1 (h ▸ dvd_rfl)
  have h2 : g ∣ f := (UniqueFactorizationMonoid.pow_dvd_pow_iff_dvd hn).1 (h ▸ dvd_rfl)
  exact eq_of_monic_of_associated hf hg (associated_of_dvd_dvd h1 h2)

/-- **Galois descent of monic `n`-th roots.** If `L / K` is finite Galois, `g ∈ K[X]`, and
`f ∈ L[X]` is a monic `n`-th root of `g` (`n ≠ 0`), then `f` is defined over `K`. -/
theorem exists_monic_map_eq_of_pow_eq {K L : Type*} [Field K] [Field L] [Algebra K L]
    [FiniteDimensional K L] [IsGalois K L] {g : K[X]} {f : L[X]} {n : ℕ} (hn : n ≠ 0)
    (hf : f.Monic) (h : f ^ n = g.map (algebraMap K L)) :
    ∃ f₀ : K[X], f₀.Monic ∧ f₀.map (algebraMap K L) = f := by
  have hfix : ∀ σ : L ≃ₐ[K] L, f.map (σ : L →+* L) = f := by
    intro σ
    refine eq_of_monic_of_pow_eq (hf.map _) hf hn ?_
    rw [← Polynomial.map_pow, h, Polynomial.map_map]
    congr 1
    ext x
    simp
  have hlift : f ∈ Polynomial.lifts (algebraMap K L) := by
    rw [Polynomial.lifts_iff_coeff_lifts]
    intro k
    have : f.coeff k ∈ (⊥ : IntermediateField K L) := by
      rw [IsGalois.mem_bot_iff_fixed]
      intro σ
      have := congrArg (fun p => p.coeff k) (hfix σ)
      simpa [Polynomial.coeff_map] using this
    simpa [IntermediateField.mem_bot] using this
  obtain ⟨q, hq, -, hqm⟩ := Polynomial.lifts_and_degree_eq_and_monic hlift hf
  exact ⟨q, hqm, hq⟩

end Polynomial

namespace Matrix

variable {R : Type*} [CommRing R] {n o : Type*} [Fintype n] [DecidableEq n] [Fintype o]
  [DecidableEq o]

theorem charmatrix_blockDiagonal (M : o → Matrix n n R) :
    charmatrix (blockDiagonal M) = blockDiagonal (fun k => charmatrix (M k)) := by
  ext ⟨i, k⟩ ⟨j, k'⟩
  by_cases hk : k = k'
  · subst hk
    by_cases hij : i = j
    · subst hij; simp [blockDiagonal_apply]
    · simp [blockDiagonal_apply, hij]
  · simp [blockDiagonal_apply, hk]

/-- The characteristic polynomial of a block-diagonal matrix is the product of those of the
blocks. -/
theorem charpoly_blockDiagonal (M : o → Matrix n n R) :
    (blockDiagonal M).charpoly = ∏ k, (M k).charpoly := by
  simp only [charpoly, charmatrix_blockDiagonal, det_blockDiagonal]

end Matrix

namespace LinearMap

variable {R : Type*} [CommRing R] {ι : Type*} [Fintype ι] [DecidableEq ι] {M : Type*}
  [AddCommGroup M] [Module R M] [Module.Free R M] [Module.Finite R M]

/-- The characteristic polynomial of the "diagonal" endomorphism `(x i)ᵢ ↦ (f i (x i))ᵢ` of
`ι → M` is the product of the characteristic polynomials of the `f i`. (Charpoly version of
`LinearMap.det_pi`.) -/
theorem charpoly_pi (f : ι → M →ₗ[R] M) :
    (LinearMap.pi (fun i ↦ (f i).comp (LinearMap.proj i))).charpoly = ∏ i, (f i).charpoly := by
  classical
  let b := Module.Free.chooseBasis R M
  let B := (Pi.basis (fun _ : ι ↦ b)).reindex <|
    (Equiv.sigmaEquivProd _ _).trans (Equiv.prodComm _ _)
  rw [← LinearMap.charpoly_toMatrix _ B]
  simp_rw [← LinearMap.charpoly_toMatrix (f _) b]
  have : ((LinearMap.toMatrix B B) (LinearMap.pi fun i ↦ f i ∘ₗ LinearMap.proj i)) =
      Matrix.blockDiagonal (fun i ↦ LinearMap.toMatrix b b (f i)) := by
    ext ⟨i₁, i₂⟩ ⟨j₁, j₂⟩
    unfold B
    simp_rw [LinearMap.toMatrix_apply', Matrix.blockDiagonal_apply, Module.Basis.coe_reindex,
      Function.comp_apply, Module.Basis.repr_reindex_apply, Equiv.symm_trans_apply, Equiv.prodComm_symm,
      Equiv.prodComm_apply, Equiv.sigmaEquivProd_symm_apply, Prod.swap_prod_mk, Pi.basis_apply,
      Pi.basis_repr, LinearMap.pi_apply, LinearMap.coe_comp, Function.comp_apply,
      LinearMap.toMatrix_apply', LinearMap.coe_proj, Function.eval, Pi.single_apply]
    split_ifs with h
    · rw [h]
    · simp only [map_zero, Finsupp.coe_zero, Pi.zero_apply]
  rw [this, Matrix.charpoly_blockDiagonal]

/-- A unipotent endomorphism (`f - 1` nilpotent) has characteristic polynomial
`(X - 1) ^ finrank`. -/
theorem charpoly_eq_X_sub_one_pow_of_isNilpotent {K : Type*} [Field K] {V : Type*}
    [AddCommGroup V] [Module K V] [FiniteDimensional K V] {f : V →ₗ[K] V}
    (hf : IsNilpotent (f - 1)) : f.charpoly = (X - 1) ^ Module.finrank K V := by
  have h := LinearMap.charpoly_sub_smul f 1
  rw [one_smul, hf.charpoly_eq_X_pow_finrank] at h
  have := congrArg (fun p => p.comp (X - C 1)) h
  simp only [Polynomial.comp_assoc, X_pow_comp, map_one] at this
  simpa [Polynomial.comp_assoc] using this.symm

end LinearMap
