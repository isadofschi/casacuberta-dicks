/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.Algebra.Module.StablyFree
import CDCompact.Shared.RepresentationTheory.ProjectiveLattice.Trace

/-!
# Stably free `ℤ[G]`-modules and `ℤ`-ranks

Let `G` be a finite group.
* `MonoidAlgebra.finrank_int_pi`: `rank_ℤ ℤ[G]ⁿ = n |G|`.
* `MonoidAlgebra.finrank_int_add_of_prod_linearEquiv`: if `P × ℤ[G]^(a) ≅ ℤ[G]^(κ)`, then
  `rank_ℤ P + a |G| = |κ| |G|`.
* `MonoidAlgebra.free_finite_int_of_prod_linearEquiv`: a summand `P` in `P × ℤ[G]ᵏ ≅ ℤ[G]ᵏ⁺ʳ` is
  a free `ℤ`-module of finite rank.
* `MonoidAlgebra.exists_prod_linearEquiv_of_isStablyFree`: a finitely generated stably free
  `ℤ[G]`-module `P` satisfies `P × ℤ[G]ᵏ ≅ ℤ[G]ᵏ⁺ʳ` for some `k` and `r`.
-/

namespace MonoidAlgebra

variable {G : Type*} [Group G] [Finite G]

variable (G) in
theorem finrank_int_pi (n : ℕ) :
    Module.finrank ℤ (Fin n → MonoidAlgebra ℤ G) = n * Nat.card G := by
  have : Fintype G := Fintype.ofFinite G
  rw [Module.finrank_pi_fintype, Module.finrank_eq_card_basis (MonoidAlgebra.basis G ℤ),
    Finset.sum_const, Finset.card_univ, Fintype.card_fin, smul_eq_mul, Nat.card_eq_fintype_card]

/-- **`ℤ`-ranks in a stable isomorphism.** If `P × ℤ[W]ᵃ ≅ ℤ[W]^κ`, then
`rank_ℤ P + a |W| = |κ| |W|`. -/
theorem finrank_int_add_of_prod_linearEquiv {W : Type} [Group W] [Finite W] (P : Type)
    [AddCommGroup P] [Module (MonoidAlgebra ℤ W) P] (a : ℕ) (κ : Type) [Finite κ]
    (e : (P × (Fin a →₀ MonoidAlgebra ℤ W)) ≃ₗ[MonoidAlgebra ℤ W] (κ →₀ MonoidAlgebra ℤ W)) :
    Module.finrank ℤ P + a * Nat.card W = Nat.card κ * Nat.card W := by
  have : Fintype κ := Fintype.ofFinite κ
  have : Fintype W := Fintype.ofFinite W
  let s : (κ →₀ MonoidAlgebra ℤ W) →ₗ[MonoidAlgebra ℤ W] P :=
    LinearMap.fst _ _ _ ∘ₗ e.symm.toLinearMap
  let i : P →ₗ[MonoidAlgebra ℤ W] (κ →₀ MonoidAlgebra ℤ W) :=
    e.toLinearMap ∘ₗ LinearMap.inl _ _ _
  have hsi : s ∘ₗ i = LinearMap.id := by
    ext x
    simp [s, i]
  have : Module.Finite (MonoidAlgebra ℤ W) P :=
    Module.Finite.of_surjective s fun x => ⟨i x, LinearMap.congr_fun hsi x⟩
  have : Module.Projective (MonoidAlgebra ℤ W) P := Module.Projective.of_split i s hsi
  have : Module.Finite ℤ P := .trans (MonoidAlgebra ℤ W) P
  have : Module.Projective ℤ P := .trans ℤ (MonoidAlgebra ℤ W) P
  have hW : Module.finrank ℤ (MonoidAlgebra ℤ W) = Nat.card W := by
    rw [Module.finrank_eq_card_basis (MonoidAlgebra.basis W ℤ), Nat.card_eq_fintype_card]
  have h := (e.restrictScalars ℤ).finrank_eq
  rw [Module.finrank_prod, Module.finrank_finsupp, Module.finrank_finsupp, hW,
    Fintype.card_fin] at h
  rw [h, Nat.card_eq_fintype_card (α := κ)]

variable {P : Type*} [AddCommGroup P] [Module (MonoidAlgebra ℤ G) P]

/-- A summand of `ℤ[G]ᵏ⁺ʳ` in a stable isomorphism is a finitely generated projective
`ℤ[G]`-module, hence a free `ℤ`-module of finite rank. -/
theorem free_finite_int_of_prod_linearEquiv (k r : ℕ)
    (h : Nonempty ((P × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
      (Fin (k + r) → MonoidAlgebra ℤ G))) :
    Module.Free ℤ P ∧ Module.Finite ℤ P := by
  obtain ⟨e⟩ := h
  let s : (Fin (k + r) → MonoidAlgebra ℤ G) →ₗ[MonoidAlgebra ℤ G] P :=
    LinearMap.fst _ _ _ ∘ₗ e.symm.toLinearMap
  let i : P →ₗ[MonoidAlgebra ℤ G] (Fin (k + r) → MonoidAlgebra ℤ G) :=
    e.toLinearMap ∘ₗ LinearMap.inl _ _ _
  have hsi : s ∘ₗ i = LinearMap.id := by
    ext x
    simp [s, i]
  have : Module.Finite (MonoidAlgebra ℤ G) P :=
    Module.Finite.of_surjective s fun x ↦ ⟨i x, LinearMap.congr_fun hsi x⟩
  have : Module.Projective (MonoidAlgebra ℤ G) P := Module.Projective.of_split i s hsi
  exact Representation.free_int_of_projective G P

variable (P) in
/-- **Stably free modules over `ℤ[G]`.** A finitely generated stably free `ℤ[G]`-module `P`
satisfies `P × ℤ[G]ᵏ ≃ ℤ[G]ᵏ⁺ʳ` for some `k` and `r`. (The inequality `k ≤ n` behind `n = k + r`
comes from `ℤ`-ranks: `rank_ℤ ℤ[G]ᵐ = m |G|`.) -/
theorem exists_prod_linearEquiv_of_isStablyFree [Module.Finite (MonoidAlgebra ℤ G) P]
    [Module.IsStablyFree (MonoidAlgebra ℤ G) P] :
    ∃ k r : ℕ, Nonempty ((P × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G]
      (Fin (k + r) → MonoidAlgebra ℤ G)) := by
  obtain ⟨N, _, _, _, _, _⟩ := Module.IsStablyFree.exist_free_prod (MonoidAlgebra ℤ G) P
  obtain ⟨k, ⟨eN⟩⟩ := Module.Free.exists_linearEquiv_fin (R := MonoidAlgebra ℤ G) (M := N)
  obtain ⟨n, ⟨eM⟩⟩ := Module.Free.exists_linearEquiv_fin (R := MonoidAlgebra ℤ G) (M := P × N)
  let E : (P × (Fin k → MonoidAlgebra ℤ G)) ≃ₗ[MonoidAlgebra ℤ G] (Fin n → MonoidAlgebra ℤ G) :=
    ((LinearEquiv.refl _ P).prodCongr eN.symm).trans eM
  have hkn : k ≤ n := by
    let j : (Fin k → MonoidAlgebra ℤ G) →+ (Fin n → MonoidAlgebra ℤ G) :=
      E.toAddEquiv.toAddMonoidHom.comp (AddMonoidHom.inr _ _)
    have hj : Function.Injective j := E.injective.comp fun x y h ↦ (Prod.ext_iff.1 h).2
    have := LinearMap.finrank_le_finrank_of_injective (f := j.toIntLinearMap) hj
    rw [finrank_int_pi, finrank_int_pi] at this
    exact Nat.le_of_mul_le_mul_right this Nat.card_pos
  refine ⟨k, n - k, ⟨E.trans (LinearEquiv.funCongrLeft _ _ (finCongr (by omega)))⟩⟩

end MonoidAlgebra
