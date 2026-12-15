/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.HeisTriple
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Subfield.SN1

/-!
# (N-c) matrix algebra

* `twisted`: `M C = β C M` (`C = cyc 1`) makes `M` a twisted circulant, determined by its first column.
* `circ_eig`: for `β = 1`, the Fourier vectors `(1, λ², λ)` (`λ³ = 1`) are eigenvectors.
* `pow_four_of_twisted`: if moreover `M D = α D M` with `D = diag(1, ζ², ζ)` and `det M = 1`, every entry
  of `M` lies in `𝔽₄` (`x⁴ = x`).
* `single_mem_span`: the `𝔽₄`-span of `{Dⁱ Cʲ}` contains every matrix unit.
-/

open Matrix

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K]

theorem twisted {M : Matrix (Fin 3) (Fin 3) K} {β : K} (h : M * cyc 1 = β • (cyc 1 * M)) :
    M 0 1 = β * M 2 0 ∧ M 1 1 = β * M 0 0 ∧ M 2 1 = β * M 1 0 ∧
    M 0 2 = β ^ 2 * M 1 0 ∧ M 1 2 = β ^ 2 * M 2 0 ∧ M 2 2 = β ^ 2 * M 0 0 := by
  have e00 : M 0 1 = β * M 2 0 := by
    simpa [Matrix.mul_apply, Fin.sum_univ_three, cyc, vecMul, dotProduct] using congrFun (congrFun h 0) 0
  have e10 : M 1 1 = β * M 0 0 := by
    simpa [Matrix.mul_apply, Fin.sum_univ_three, cyc, vecMul, dotProduct] using congrFun (congrFun h 1) 0
  have e20 : M 2 1 = β * M 1 0 := by
    simpa [Matrix.mul_apply, Fin.sum_univ_three, cyc, vecMul, dotProduct] using congrFun (congrFun h 2) 0
  have e01 : M 0 2 = β * M 2 1 := by
    simpa [Matrix.mul_apply, Fin.sum_univ_three, cyc, vecMul, dotProduct] using congrFun (congrFun h 0) 1
  have e11 : M 1 2 = β * M 0 1 := by
    simpa [Matrix.mul_apply, Fin.sum_univ_three, cyc, vecMul, dotProduct] using congrFun (congrFun h 1) 1
  have e21 : M 2 2 = β * M 1 1 := by
    simpa [Matrix.mul_apply, Fin.sum_univ_three, cyc, vecMul, dotProduct] using congrFun (congrFun h 2) 1
  exact ⟨e00, e10, e20, by linear_combination e01 + β * e20, by linear_combination e11 + β * e00,
    by linear_combination e21 + β * e10⟩

theorem circ_eig {M : Matrix (Fin 3) (Fin 3) K} (h : M * cyc 1 = (1 : K) • (cyc 1 * M)) {l : K}
    (hl : l ^ 3 = 1) :
    M *ᵥ ![1, l ^ 2, l] = (M 0 0 + M 1 0 * l + M 2 0 * l ^ 2) • ![1, l ^ 2, l] := by
  obtain ⟨h1, h2, h3, h4, h5, h6⟩ := twisted h
  have r0 : M 0 0 * 1 + M 0 1 * l ^ 2 + M 0 2 * l = (M 0 0 + M 1 0 * l + M 2 0 * l ^ 2) * 1 := by
    linear_combination l ^ 2 * h1 + l * h4
  have r1 : M 1 0 * 1 + M 1 1 * l ^ 2 + M 1 2 * l =
      (M 0 0 + M 1 0 * l + M 2 0 * l ^ 2) * l ^ 2 := by
    linear_combination l ^ 2 * h2 + l * h5 - (M 1 0 + M 2 0 * l) * hl
  have r2 : M 2 0 * 1 + M 2 1 * l ^ 2 + M 2 2 * l = (M 0 0 + M 1 0 * l + M 2 0 * l ^ 2) * l := by
    linear_combination l ^ 2 * h3 + l * h6 - M 2 0 * hl
  ext r
  fin_cases r
  · simpa [mulVec, dotProduct, Fin.sum_univ_three] using r0
  · simpa [mulVec, dotProduct, Fin.sum_univ_three] using r1
  · simpa [mulVec, dotProduct, Fin.sum_univ_three] using r2

/-- Two "eigen-relations" with distinct eigenvalues `a ≠ b` force `x y = 0`. -/
theorem pair_zero {x y a b α : K} (ha : x * 1 = α * (a * x)) (hb : y * 1 = α * (b * y))
    (hab : a ≠ b) : x * y = 0 := by
  by_contra h
  have e1 : α * a = 1 := by
    have : (α * a - 1) * (x * y) = 0 := by linear_combination (-y) * ha
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right h)
  have e2 : α * b = 1 := by
    have : (α * b - 1) * (x * y) = 0 := by linear_combination (-x) * hb
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right h)
  have hα : α ≠ 0 := by rintro rfl; simp at e1
  exact hab (mul_left_cancel₀ hα (e1.trans e2.symm))

theorem pow_four_of_cube {β x : K} (hβ : β ^ 3 = 1) (hx : x = 0 ∨ x ^ 3 = 1) (a : ℕ) :
    (β ^ a * x) ^ 4 = β ^ a * x := by
  rcases hx with rfl | hx
  · simp
  · calc (β ^ a * x) ^ 4 = (β ^ 3) ^ a * β ^ a * (x ^ 3 * x) := by ring
      _ = β ^ a * x := by rw [hβ, hx]; ring

variable [CharP K 2]

theorem zeta_facts {ζ : K} (hζ : ζ ^ 2 + ζ + 1 = 0) :
    ζ ^ 3 = 1 ∧ (1 : K) ≠ ζ ^ 2 ∧ (1 : K) ≠ ζ ∧ ζ ^ 2 ≠ ζ := by
  have h3 : ζ ^ 3 = 1 := by linear_combination (ζ - 1) * hζ
  refine ⟨h3, ?_, ?_, ?_⟩
  · intro h; grind
  · intro h; grind
  · intro h; grind

/-- **Entries in `𝔽₄`.** -/
theorem pow_four_of_twisted {ζ α β : K} (hζ : ζ ^ 2 + ζ + 1 = 0) (hβ : β ^ 3 = 1)
    {M : Matrix (Fin 3) (Fin 3) K} (hC : M * cyc 1 = β • (cyc 1 * M))
    (hD : M * diagonal ![1, ζ ^ 2, ζ] = α • (diagonal ![1, ζ ^ 2, ζ] * M)) (hdet : M.det = 1) :
    ∀ i j, M i j ^ 4 = M i j := by
  obtain ⟨-, h12, h1, h21⟩ := zeta_facts hζ
  obtain ⟨e1, e2, e3, e4, e5, e6⟩ := twisted hC
  have d0 : M 0 0 * 1 = α * (1 * M 0 0) := by
    simpa [Matrix.mul_diagonal, Matrix.diagonal_mul] using congrFun (congrFun hD 0) 0
  have d1 : M 1 0 * 1 = α * (ζ ^ 2 * M 1 0) := by
    simpa [Matrix.mul_diagonal, Matrix.diagonal_mul] using congrFun (congrFun hD 1) 0
  have d2 : M 2 0 * 1 = α * (ζ * M 2 0) := by
    simpa [Matrix.mul_diagonal, Matrix.diagonal_mul] using congrFun (congrFun hD 2) 0
  have q01 := pair_zero d0 d1 h12
  have q02 := pair_zero d0 d2 h1
  have q12 := pair_zero d1 d2 h21
  rw [det_fin_three, e1, e2, e3, e4, e5, e6] at hdet
  have hp0 : M 0 0 = 0 ∨ M 0 0 ^ 3 = 1 := by
    by_cases hb : M 0 0 = 0
    · exact Or.inl hb
    right
    have z1 : M 1 0 = 0 := (mul_eq_zero.mp q01).resolve_left hb
    have z2 : M 2 0 = 0 := (mul_eq_zero.mp q02).resolve_left hb
    rw [z1, z2] at hdet
    linear_combination hdet - M 0 0 ^ 3 * hβ
  have hp1 : M 1 0 = 0 ∨ M 1 0 ^ 3 = 1 := by
    by_cases hb : M 1 0 = 0
    · exact Or.inl hb
    right
    have z0 : M 0 0 = 0 := (mul_eq_zero.mp q01).resolve_right hb
    have z2 : M 2 0 = 0 := (mul_eq_zero.mp q12).resolve_left hb
    rw [z0, z2] at hdet
    linear_combination hdet - M 1 0 ^ 3 * hβ
  have hp2 : M 2 0 = 0 ∨ M 2 0 ^ 3 = 1 := by
    by_cases hb : M 2 0 = 0
    · exact Or.inl hb
    right
    have z0 : M 0 0 = 0 := (mul_eq_zero.mp q02).resolve_right hb
    have z1 : M 1 0 = 0 := (mul_eq_zero.mp q12).resolve_right hb
    rw [z0, z1] at hdet
    linear_combination hdet - M 2 0 ^ 3 * hβ
  have hp : ∀ b, M b 0 = 0 ∨ M b 0 ^ 3 = 1 := by
    intro b
    fin_cases b
    · exact hp0
    · exact hp1
    · exact hp2
  have key : ∀ i j, ∃ a : ℕ, ∃ b, M i j = β ^ a * M b 0 := by
    intro i j
    fin_cases i <;> fin_cases j
    · exact ⟨0, 0, by simp⟩
    · exact ⟨1, 2, by simpa using e1⟩
    · exact ⟨2, 1, by simpa using e4⟩
    · exact ⟨0, 1, by simp⟩
    · exact ⟨1, 0, by simpa using e2⟩
    · exact ⟨2, 2, by simpa using e5⟩
    · exact ⟨0, 2, by simp⟩
    · exact ⟨1, 1, by simpa using e3⟩
    · exact ⟨2, 0, by simpa using e6⟩
  intro i j
  obtain ⟨a, b, hab⟩ := key i j
  rw [hab]
  exact pow_four_of_cube hβ (hp b) a

/-! ### The span -/

section Span

variable {F₀ : Subfield K} {ζ : K}

theorem diag_comb (hζF : ζ ∈ F₀) (hζ : ζ ^ 2 + ζ + 1 = 0) (a : Fin 3) :
    ∃ c₀ ∈ F₀, ∃ c₁ ∈ F₀, ∃ c₂ ∈ F₀, single a a (1 : K) =
      c₀ • (1 : Matrix (Fin 3) (Fin 3) K) + c₁ • diagonal ![1, ζ ^ 2, ζ] +
        c₂ • diagonal ![1, ζ ^ 2, ζ] ^ 2 := by
  have h3 : ζ ^ 3 = 1 := by linear_combination (ζ - 1) * hζ
  have hsq : diagonal ![1, ζ ^ 2, ζ] ^ 2 = diagonal ![1, ζ, ζ ^ 2] := by
    rw [sq, diagonal_mul_diagonal]
    congr 1
    funext m
    fin_cases m <;> simp <;> grind
  rw [hsq]
  have hz2 : ζ ^ 2 ∈ F₀ := pow_mem hζF 2
  fin_cases a
  · refine ⟨1, one_mem _, 1, one_mem _, 1, one_mem _, ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.single_apply, Matrix.one_apply] <;> grind
  · refine ⟨1, one_mem _, ζ, hζF, ζ ^ 2, hz2, ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.single_apply, Matrix.one_apply] <;> grind
  · refine ⟨1, one_mem _, ζ ^ 2, hz2, ζ, hζF, ?_⟩
    ext i j
    fin_cases i <;> fin_cases j <;> simp [Matrix.single_apply, Matrix.one_apply] <;> grind

omit [CharP K 2] in
theorem single_eq_mul_cyc (a b : Fin 3) :
    ∃ j : ℕ, single a b (1 : K) = single a a (1 : K) * cyc 1 ^ j := by
  refine ⟨(![![0, 2, 1], ![1, 0, 2], ![2, 1, 0]] a b : ℕ), ?_⟩
  fin_cases a <;> fin_cases b <;> ext i j <;> fin_cases i <;> fin_cases j <;>
    simp [Matrix.single_apply, cyc, pow_succ, Matrix.mul_apply, Fin.sum_univ_three]

/-- **The `𝔽₄`-span of `{Dⁱ Cʲ}` contains every matrix unit.** -/
theorem single_mem_span (hζF : ζ ∈ F₀) (hζ : ζ ^ 2 + ζ + 1 = 0) {S : Set (Matrix (Fin 3) (Fin 3) K)}
    (hS : ∀ i j : ℕ, diagonal ![1, ζ ^ 2, ζ] ^ i * cyc 1 ^ j ∈ S) (a b : Fin 3) :
    single a b (1 : K) ∈ Submodule.span F₀ S := by
  have hsm : ∀ c ∈ F₀, ∀ s ∈ S, c • s ∈ Submodule.span F₀ S := fun c hc s hs =>
    Submodule.smul_mem _ (⟨c, hc⟩ : F₀) (Submodule.subset_span hs)
  obtain ⟨j, hj⟩ := single_eq_mul_cyc (K := K) a b
  obtain ⟨c₀, h₀, c₁, h₁, c₂, h₂, hc⟩ := diag_comb hζF hζ a
  rw [hj, hc, Matrix.add_mul, Matrix.add_mul, Matrix.smul_mul, Matrix.smul_mul, Matrix.smul_mul]
  refine Submodule.add_mem _ (Submodule.add_mem _ (hsm _ h₀ _ ?_) (hsm _ h₁ _ ?_)) (hsm _ h₂ _ ?_)
  · simpa using hS 0 j
  · simpa using hS 1 j
  · exact hS 2 j

end Span


end CDCompact.HartleyCover
