/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.RepresentationTheory.ProjectiveLattice.Trace
import Mathlib.RepresentationTheory.Character
import Mathlib.RepresentationTheory.Invariants
import Mathlib.RepresentationTheory.Maschke
import TauCeti.RepresentationTheory.AsModule
import TauCeti.RepresentationTheory.BaseChange
import TauCeti.RepresentationTheory.Semisimple

/-!
# Rationalizations of projective `ℤ[G]`-lattices are free

Let `G` be a finite group and `P` a finitely generated projective `ℤ[G]`-module. Then
`ℚ ⊗[ℤ] P` is a free `ℚ[G]`-module, of rank `r = rank_ℤ P / |G|` (Swan, *Induced representations
and projective modules*, Theorem 8.1).

The character of `ℚ ⊗ P` vanishes off the identity
(`Representation.trace_ofModule'_int_eq_zero_of_ne_one`), so it is `rank_ℤ P / |G|` times the
regular character. The dimension `r` of the invariants is the average of the character, which is
`rank_ℤ P / |G|`; so `rank_ℤ P = r |G|`, and `ℚ ⊗ P` and `ℚ[G]ʳ` have the same character. Both are
semisimple (Maschke), hence equivalent.

The `ℚ[G]`-module `ℚ ⊗[ℤ] P` is written as `((ofModule' P).baseChange ℚ).asModule`: the
representation of `G` on `P`, with scalars extended to `ℚ`, read as a `ℚ[G]`-module.

## Main results

* `Representation.character_ofModule'_pi_monoidAlgebra`: the character of `k[G]ʳ`.
* `Representation.character_baseChange_rat_ofModule'`: the character of `ℚ ⊗ P`.
* `Representation.exists_equiv_ofModule'_pi_of_projective`: `ℚ ⊗ P ≅ ℚ[G]ʳ` as representations,
  with `r * |G| = rank_ℤ P`.
* `Representation.exists_linearEquiv_pi_of_projective`: the same as `ℚ[G]`-modules.
* `Representation.exists_injective_linearMap_pi_of_projective`: clearing denominators, an
  injective `ℤ[G]`-linear map `ℤ[G]ʳ → P` with `rank_ℤ P = r * |G|`.
-/

open scoped MonoidAlgebra TensorProduct

namespace Representation

section Regular

variable (k : Type*) [Field k] {G : Type*} [Group G] [Fintype G] [DecidableEq G]

/-- **The character of `k[G]ʳ`**: `r * |G|` at the identity and `0` elsewhere. -/
theorem character_ofModule'_pi_monoidAlgebra (r : ℕ) (g : G) :
    (ofModule' (k := k) (G := G) (Fin r → MonoidAlgebra k G)).character g =
      if g = 1 then (r * Fintype.card G : k) else 0 := by
  rw [TauCeti.Representation.char_ofModule'_pi]
  have h : (ofModule' (k := k) (G := G) (MonoidAlgebra k G)).character g =
      if g = 1 then (Fintype.card G : k) else 0 := by
    rw [character, LinearMap.trace_eq_matrix_trace k (MonoidAlgebra.basis G k), Matrix.trace]
    simp only [Matrix.diag_apply, LinearMap.toMatrix_apply, MonoidAlgebra.basis_apply,
      TauCeti.Representation.ofModule'_apply, smul_eq_mul, MonoidAlgebra.single_mul_single,
      mul_one]
    split_ifs with hg
    · subst hg; simp
    · refine Finset.sum_eq_zero fun h _ ↦ ?_
      have : g * h ≠ h := fun e ↦ hg (by simpa using e)
      simp [MonoidAlgebra.basis, this]
  simp only [h, Finset.sum_const, Finset.card_univ, Fintype.card_fin, nsmul_eq_mul]
  split_ifs <;> simp

end Regular

variable {G : Type*} [Group G] [Finite G]
  {P : Type*} [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]
  [Module.Finite (MonoidAlgebra ℤ G) P] [Module.Projective (MonoidAlgebra ℤ G) P]

/-- **The character of `ℚ ⊗ P`** for a finitely generated projective `ℤ[G]`-module `P`:
`rank_ℤ P` at the identity and `0` elsewhere. -/
theorem character_baseChange_rat_ofModule' [DecidableEq G] (g : G) :
    ((ofModule' (k := ℤ) (G := G) P).baseChange ℚ).character g =
      if g = 1 then (Module.finrank ℤ P : ℚ) else 0 := by
  obtain ⟨_, _⟩ := free_int_of_projective G P
  split_ifs with hg
  · subst hg
    rw [char_one, Module.finrank_baseChange]
  · rw [character, baseChange_apply, LinearMap.trace_baseChange,
      trace_ofModule'_int_eq_zero_of_ne_one hg, map_zero]

/-- **Swan's Theorem 8.1, as representations.** For a finite group `G` and a finitely generated
projective `ℤ[G]`-module `P`, the representation `ℚ ⊗[ℤ] P` is equivalent to `ℚ[G]ʳ`, where
`r * |G| = rank_ℤ P`. -/
theorem exists_equiv_ofModule'_pi_of_projective :
    ∃ r : ℕ, r * Nat.card G = Module.finrank ℤ P ∧
      Nonempty (((ofModule' (k := ℤ) (G := G) P).baseChange ℚ).Equiv
        (ofModule' (k := ℚ) (G := G) (Fin r → MonoidAlgebra ℚ G))) := by
  classical
  have : Fintype G := Fintype.ofFinite G
  obtain ⟨_, _⟩ := free_int_of_projective G P
  set ρ := (ofModule' (k := ℤ) (G := G) P).baseChange ℚ
  have hχ := character_baseChange_rat_ofModule' (P := P) (G := G)
  have hcard : (Fintype.card G : ℚ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have : Invertible (Fintype.card G : ℚ) := invertibleOfNonzero hcard
  -- The dimension of the invariants is the average of the character.
  set d := Module.finrank ℚ ρ.invariants
  have hd : (d : ℚ) * Fintype.card G = Module.finrank ℤ P := by
    have htr := (isProj_averageMap ρ).trace
    rw [averageMap, GroupAlgebra.average, map_smul, map_sum, map_smul, map_sum] at htr
    simp only [asAlgebraHom_of] at htr
    have hsum : ∑ g : G, LinearMap.trace ℚ _ (ρ g) = Module.finrank ℤ P := by
      have h1 : ∀ g, LinearMap.trace ℚ _ (ρ g) = if g = 1 then (Module.finrank ℤ P : ℚ) else 0 :=
        fun g ↦ hχ g
      simp [h1]
    rw [hsum, smul_eq_mul] at htr
    rw [← htr, mul_comm, ← mul_assoc, mul_invOf_self, one_mul]
  have hdn : d * Nat.card G = Module.finrank ℤ P := by
    rw [Nat.card_eq_fintype_card]; exact_mod_cast hd
  refine ⟨d, hdn, ?_⟩
  -- `ℚ ⊗ P` and `ℚ[G]ᵈ` have the same character.
  have : NeZero (Nat.card G : ℚ) := ⟨by rw [Nat.card_eq_fintype_card]; exact hcard⟩
  have hχ' : ρ.character = (ofModule' (k := ℚ) (G := G) (Fin d → MonoidAlgebra ℚ G)).character := by
    funext g
    rw [hχ, character_ofModule'_pi_monoidAlgebra, ← hd]
  obtain ⟨φ⟩ := nonempty_equiv_of_character_eq_of_isSemisimpleRepresentation _ _ hχ'
  exact ⟨φ⟩

/-- **Swan's Theorem 8.1.** For a finite group `G` and a finitely generated projective
`ℤ[G]`-module `P`, the rationalization `ℚ ⊗[ℤ] P` is a free `ℚ[G]`-module of rank `r`, where
`r * |G| = rank_ℤ P`. -/
theorem exists_linearEquiv_pi_of_projective :
    ∃ r : ℕ, r * Nat.card G = Module.finrank ℤ P ∧
      Nonempty (((ofModule' (k := ℤ) (G := G) P).baseChange ℚ).asModule ≃ₗ[MonoidAlgebra ℚ G]
        (Fin r → MonoidAlgebra ℚ G)) := by
  obtain ⟨r, hr, ⟨φ⟩⟩ := exists_equiv_ofModule'_pi_of_projective (G := G) (P := P)
  exact ⟨r, hr, ⟨(TauCeti.Representation.asModuleLinearEquivOfEquiv φ).trans
    (TauCeti.Representation.ofModule'AsModuleEquiv _)⟩⟩

omit [Module (MonoidAlgebra ℤ G) P] [Module.Finite (MonoidAlgebra ℤ G) P]
  [Module.Projective (MonoidAlgebra ℤ G) P] in
/-- Every element of `ℚ ⊗[ℤ] P` has a positive integer multiple of the form `1 ⊗ x`. -/
theorem exists_nsmul_eq_one_tmul (t : ℚ ⊗[ℤ] P) :
    ∃ N : ℕ, 0 < N ∧ ∃ x : P, (N : ℚ) • t = (1 : ℚ) ⊗ₜ[ℤ] x := by
  induction t using TensorProduct.inductionOn with
  | tmul q y =>
    refine ⟨q.den, q.den_pos, q.num • y, ?_⟩
    rw [TensorProduct.smul_tmul', smul_eq_mul, mul_comm, Rat.mul_den_eq_num,
      ← TensorProduct.smul_tmul, zsmul_eq_mul, mul_one]
  | add t₁ t₂ h₁ h₂ =>
    obtain ⟨N₁, hN₁, x₁, hx₁⟩ := h₁
    obtain ⟨N₂, hN₂, x₂, hx₂⟩ := h₂
    refine ⟨N₁ * N₂, Nat.mul_pos hN₁ hN₂, N₂ • x₁ + N₁ • x₂, ?_⟩
    have hc : ((N₁ * N₂ : ℕ) : ℚ) • (t₁ + t₂) =
        (N₂ : ℚ) • ((N₁ : ℚ) • t₁) + (N₁ : ℚ) • ((N₂ : ℚ) • t₂) := by
      simp only [Nat.cast_mul, smul_add, smul_smul, mul_comm]
    rw [hc, hx₁, hx₂, Nat.cast_smul_eq_nsmul ℚ, Nat.cast_smul_eq_nsmul ℚ,
      ← TensorProduct.tmul_smul, ← TensorProduct.tmul_smul, ← TensorProduct.tmul_add]

/-- **Projective `ℤ[G]`-lattices contain free lattices of full rank.** For a finite group `G` and
a finitely generated projective `ℤ[G]`-module `P`, there are `r` with `rank_ℤ P = r * |G|` and an
injective `ℤ[G]`-linear map `ℤ[G]ʳ → P`. It is obtained by clearing denominators in
`ℚ[G]ʳ ≅ ℚ ⊗ P` (`Representation.exists_equiv_ofModule'_pi_of_projective`). -/
theorem exists_injective_linearMap_pi_of_projective :
    ∃ r : ℕ, Module.finrank ℤ P = r * Nat.card G ∧
      ∃ g : (Fin r → MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G] P, Function.Injective g := by
  classical
  obtain ⟨r, hr, ⟨φ⟩⟩ := exists_equiv_ofModule'_pi_of_projective (G := G) (P := P)
  refine ⟨r, hr.symm, ?_⟩
  set ρ := (ofModule' (k := ℤ) (G := G) P).baseChange ℚ
  set σ := ofModule' (k := ℚ) (G := G) (Fin r → MonoidAlgebra ℚ G)
  let L := φ.toLinearEquiv.symm
  have hL : ∀ (h : G) v, L (σ h v) = ρ h (L v) := fun h v ↦ by
    apply φ.toLinearEquiv.injective
    have e1 : ∀ w, φ.toLinearEquiv (L w) = w := φ.toLinearEquiv.apply_symm_apply
    have e2 := LinearMap.congr_fun (φ.isIntertwining' h) (L v)
    rw [e1]
    refine Eq.trans ?_ e2.symm
    change σ h v = σ h (φ.toLinearEquiv (L v))
    rw [e1]
  -- Clear the denominators of the images of the standard basis vectors.
  let e : Fin r → Fin r → MonoidAlgebra ℚ G := fun i ↦ Pi.single i 1
  choose Nf hNf xf hxf using fun i ↦ exists_nsmul_eq_one_tmul (P := P) (L (e i))
  set N := ∏ i, Nf i
  have hN : 0 < N := Finset.prod_pos fun i _ ↦ hNf i
  let y : Fin r → P := fun i ↦ (N / Nf i) • xf i
  have hy : ∀ i, (N : ℚ) • L (e i) = (1 : ℚ) ⊗ₜ[ℤ] y i := fun i ↦ by
    have hdvd : Nf i ∣ N := Finset.dvd_prod_of_mem _ (Finset.mem_univ i)
    have hc : (N : ℚ) = ((N / Nf i : ℕ) : ℚ) * (Nf i : ℚ) := by
      rw [← Nat.cast_mul, Nat.div_mul_cancel hdvd]
    rw [hc, mul_smul, hxf, Nat.cast_smul_eq_nsmul ℚ, ← TensorProduct.tmul_smul]
  let g : (Fin r → MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G] P :=
    ∑ i, LinearMap.toSpanSingleton _ _ (y i) ∘ₗ LinearMap.proj i
  have hg : ∀ c, g c = ∑ i, c i • y i := fun c ↦ by
    simp [g, LinearMap.sum_apply]
  let ψ : MonoidAlgebra ℤ G →+* MonoidAlgebra ℚ G := MonoidAlgebra.mapRingHom G (Int.castRingHom ℚ)
  -- `1 ⊗ g c = N • L (ψ c)`.
  have key : ∀ c, (1 : ℚ) ⊗ₜ[ℤ] g c = (N : ℚ) • L (fun i ↦ ψ (c i)) := by
    let F₁ : (Fin r → MonoidAlgebra ℤ G) →+ ℚ ⊗[ℤ] P :=
      (TensorProduct.mk ℤ ℚ P 1).toAddMonoidHom.comp g.toAddMonoidHom
    let F₂ : (Fin r → MonoidAlgebra ℤ G) →+ ℚ ⊗[ℤ] P :=
      (((N : ℚ) • L.toLinearMap).toAddMonoidHom).comp (AddMonoidHom.compLeft ψ.toAddMonoidHom _)
    suffices F₁ = F₂ from fun c ↦ DFunLike.congr_fun this c
    refine AddMonoidHom.functions_ext _ _ _ fun i x ↦ ?_
    induction x using MonoidAlgebra.induction_on with
    | of h =>
      simp only [F₁, F₂, AddMonoidHom.comp_apply, LinearMap.toAddMonoidHom_coe,
        TensorProduct.mk_apply, LinearMap.smul_apply,
        LinearEquiv.coe_coe, RingHom.toAddMonoidHom_eq_coe]
      have h1 : (fun j ↦ ψ ((Pi.single i (MonoidAlgebra.of ℤ G h) :
          Fin r → MonoidAlgebra ℤ G) j)) = σ h (e i) := by
        funext j
        rw [TauCeti.Representation.ofModule'_apply]
        by_cases hj : j = i
        · subst hj; simp [e, ψ]
        · simp [e, ψ, hj]
      have h2 : g (Pi.single i (MonoidAlgebra.of ℤ G h)) = ofModule' (k := ℤ) P h (y i) := by
        rw [hg, TauCeti.Representation.ofModule'_apply]
        simp [Pi.single_apply]
      change (1 : ℚ) ⊗ₜ[ℤ] g _ = (N : ℚ) • L (fun j ↦ ψ ((Pi.single i (MonoidAlgebra.of ℤ G h) :
        Fin r → MonoidAlgebra ℤ G) j))
      rw [h1, hL, ← map_smul, hy, h2, baseChange_apply,
        LinearMap.baseChange_tmul]
    | add a b ha hb =>
      rw [Pi.single_add, map_add, map_add, ha, hb]
    | smul n a ha =>
      rw [Pi.single_smul', map_zsmul, map_zsmul, ha]
  refine ⟨g, (injective_iff_map_eq_zero g).mpr fun c hc ↦ ?_⟩
  have h0 : L (fun i ↦ ψ (c i)) = 0 := by
    have := key c
    rw [hc, TensorProduct.tmul_zero, eq_comm, smul_eq_zero] at this
    exact this.resolve_left (by exact_mod_cast hN.ne')
  have h0' : (fun i ↦ ψ (c i)) = 0 := L.injective (h0.trans (map_zero L).symm)
  funext i
  have hi := congr_fun h0' i
  ext h
  have := congr_arg (fun a : MonoidAlgebra ℚ G ↦ a.coeff h) hi
  simpa [ψ] using this

end Representation
