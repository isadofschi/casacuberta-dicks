/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.CD.Lie.DefsCentralizer
import CDCompact.Shared.RepresentationTheory.Unitary

/-!
# Proof of [SC25, Lemma 7.5 with Rem. 7.4] (`dimCommutant`)

`commutant ρ` is the space of `G`-equivariant endomorphisms of `ℂⁿ`, whose dimension is the
scalar product of the character with itself (Mathlib `scalar_product_char_eq_finrank_equivariant`).

## Source

[SC25, Lemma 7.5 with Rem. 7.4].
-/

open Matrix

namespace CDCompact.Comb


/-- **[SC25, Lemma 7.5 with Rem. 7.4].** For a unitary representation `ρ : G → U(n)` of a finite
group with character `χ`, the commutant has complex dimension `⟨χ, χ⟩ = avg_G |χ|²`.

The Lie-theoretic half of [SC25, Lemma 7.5] is not part of this statement: `dim_ℝ C_{U(n)}(ρ(G))`
is this complex dimension, because the Lie algebra of `C_{U(n)}(ρ(G))` is the skew-Hermitian part
of the commutant, a real form of it. That half needs `U(n)` as a Lie group, which is not set up in
this project yet. For the dimension count it is superseded by `centralizerDimAlternating`.

Proof route: Maschke + Schur (`ρ ≅ ⊕ ρᵢ^{nᵢ}`, commutant `≅ ∏ M_{nᵢ}(ℂ)`, which is the content of
`Matrix.finrank_diagonalCommutant` after unitary diagonalization), and character orthogonality
(Mathlib `FDRep.char_orthonormal`). -/
theorem dimCommutant :
    ∀ (G : Type) [Group G] [Fintype G] (n : ℕ) (ρ : G →* U n),
      (Module.finrank ℂ (commutant ρ) : ℂ) =
        (Fintype.card G : ℂ)⁻¹ *
          ∑ g : G, Matrix.trace (ρ g : Matrix (Fin n) (Fin n) ℂ) *
            star (Matrix.trace (ρ g : Matrix (Fin n) (Fin n) ℂ)) := by
  intro G _ _ n ρ
  classical
  let σ := Representation.ofUnitaryGroup ρ
  let X : FDRep ℂ G := FDRep.of σ
  have hX := FDRep.scalar_product_char_eq_finrank_equivariant X X
  have hu : ∀ g : G, (ρ g⁻¹ : Matrix (Fin n) (Fin n) ℂ) * (ρ g : Matrix (Fin n) (Fin n) ℂ) = 1 ∧
      (ρ g : Matrix (Fin n) (Fin n) ℂ) * (ρ g⁻¹ : Matrix (Fin n) (Fin n) ℂ) = 1 := by
    intro g
    constructor
    · have := congrArg (fun u : U n => (u : Matrix (Fin n) (Fin n) ℂ))
        (by rw [map_inv, inv_mul_cancel] : ρ g⁻¹ * ρ g = 1)
      simpa using this
    · have := congrArg (fun u : U n => (u : Matrix (Fin n) (Fin n) ℂ))
        (by rw [map_inv, mul_inv_cancel] : ρ g * ρ g⁻¹ = 1)
      simpa using this
  have hcomm : ∀ A : Matrix (Fin n) (Fin n) ℂ, A ∈ commutant ρ ↔
      ∀ g : G, A * (ρ g : Matrix (Fin n) (Fin n) ℂ) = (ρ g : Matrix (Fin n) (Fin n) ℂ) * A := by
    intro A
    simp [commutant, Submodule.mem_iInf, sub_eq_zero]
  have hinv : ∀ A : Matrix (Fin n) (Fin n) ℂ,
      Matrix.toLin' A ∈ (Representation.linHom σ σ).invariants ↔
      ∀ g : G, A * (ρ g : Matrix (Fin n) (Fin n) ℂ) = (ρ g : Matrix (Fin n) (Fin n) ℂ) * A := by
    intro A
    rw [Representation.mem_invariants]
    refine forall_congr' fun g => ?_
    have e : (Representation.linHom σ σ g) (Matrix.toLin' A) =
        Matrix.toLin' ((ρ g : Matrix (Fin n) (Fin n) ℂ) * A *
          (ρ g⁻¹ : Matrix (Fin n) (Fin n) ℂ)) := by
      simp [Representation.linHom_apply, σ, Representation.ofUnitaryGroup, Matrix.toLin'_mul]
      rfl
    rw [e, (Matrix.toLin').injective.eq_iff]
    obtain ⟨h1, h2⟩ := hu g
    constructor
    · intro h
      calc A * (ρ g : Matrix (Fin n) (Fin n) ℂ)
          = ((ρ g : Matrix (Fin n) (Fin n) ℂ) * A * (ρ g⁻¹ : Matrix (Fin n) (Fin n) ℂ)) *
              (ρ g : Matrix (Fin n) (Fin n) ℂ) := by rw [h]
        _ = (ρ g : Matrix (Fin n) (Fin n) ℂ) * A := by simp [mul_assoc, h1]
    · intro h
      calc (ρ g : Matrix (Fin n) (Fin n) ℂ) * A * (ρ g⁻¹ : Matrix (Fin n) (Fin n) ℂ)
          = A * (ρ g : Matrix (Fin n) (Fin n) ℂ) * (ρ g⁻¹ : Matrix (Fin n) (Fin n) ℂ) := by
            rw [h]
        _ = A := by rw [mul_assoc, h2, mul_one]
  have hmap : Submodule.map (Matrix.toLin' : Matrix (Fin n) (Fin n) ℂ ≃ₗ[ℂ] _).toLinearMap
      (commutant ρ) = (Representation.linHom σ σ).invariants := by
    ext f
    constructor
    · rintro ⟨A, hA, rfl⟩
      exact (hinv A).2 ((hcomm A).1 hA)
    · intro hf
      refine ⟨LinearMap.toMatrix' f, (hcomm _).2 ((hinv _).1 ?_), ?_⟩
      · rwa [Matrix.toLin'_toMatrix']
      · exact Matrix.toLin'_toMatrix' f
  have hfr : Module.finrank ℂ (commutant ρ) = Module.finrank ℂ (X ⟶ X) := by
    rw [← LinearEquiv.finrank_eq (Representation.linHom.invariantsEquivFDRepHom X X)]
    rw [← (Matrix.toLin' : Matrix (Fin n) (Fin n) ℂ ≃ₗ[ℂ] _).finrank_map_eq (commutant ρ), hmap]
    rfl
  rw [hfr, ← hX]
  have hc : ∀ g : G, X.character g = Matrix.trace (ρ g : Matrix (Fin n) (Fin n) ℂ) := by
    intro g
    simp [FDRep.character, X, σ, Representation.ofUnitaryGroup]
  have hc' : ∀ g : G, X.character g⁻¹ = star (Matrix.trace (ρ g : Matrix (Fin n) (Fin n) ℂ)) := by
    intro g
    rw [hc, map_inv]
    simp [← Unitary.star_eq_inv, Matrix.star_eq_conjTranspose, Matrix.trace_conjTranspose,
      Complex.star_def]
  have hs : ∑ g : G, X.character g * X.character g⁻¹ =
      ∑ g : G, Matrix.trace (ρ g : Matrix (Fin n) (Fin n) ℂ) *
        star (Matrix.trace (ρ g : Matrix (Fin n) (Fin n) ℂ)) :=
    Finset.sum_congr rfl fun g _ => by rw [hc' g, hc g]
  rw [hs, Nat.card_eq_fintype_card]

end CDCompact.Comb
