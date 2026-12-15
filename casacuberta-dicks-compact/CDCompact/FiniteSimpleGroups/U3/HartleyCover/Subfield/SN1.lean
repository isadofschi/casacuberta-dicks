/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib.Data.Matrix.Basis
import Mathlib.LinearAlgebra.Matrix.GeneralLinearGroup.Defs
import Mathlib.Algebra.Field.Subfield.Basic
import Mathlib.LinearAlgebra.Span.Defs

/-!
# SN1: scalar descent of a matrix normalizing `M_n(F₀)` ((H1) subfield lemmas)

If `N E_ab N⁻¹ ∈ M_n(F₀)` for all matrix units `E_ab`, then `c • N ∈ M_n(F₀)` for a nonzero scalar `c`.

Proof (no Frobenius or Hilbert 90 needed): `(N E_ab M)_{ij} = N_{ia} M_{bj}`. Fix a nonzero entry
`N_{i₀a₀}` and a nonzero entry `M_{bj}` of `M = N⁻¹`; then
`N_{ia} / N_{i₀a₀} = (N E_ab M)_{ij} / (N E_{a₀b} M)_{i₀j} ∈ F₀`, so `c = N_{i₀a₀}⁻¹` works.

Corollary `sn1_of_span`: the same conclusion when `N S N⁻¹ ⊆ M_n(F₀)` for a set `S` whose `F₀`-span
contains every `E_ab` (conjugation is `F₀`-linear and `M_n(F₀)` is an `F₀`-submodule).
-/

open Matrix

namespace CDCompact.HartleyCover

variable {K : Type*} [Field K] {n : Type*} [Fintype n] [DecidableEq n]

/-- `M ∈ M_n(F₀)`: all entries lie in `F₀`. -/
def MatIn (F₀ : Subfield K) (M : Matrix n n K) : Prop := ∀ i j, M i j ∈ F₀

theorem mul_single_mul_apply (N M : Matrix n n K) (a b i j : n) :
    (N * single a b (1 : K) * M) i j = N i a * M b j := by
  rw [Matrix.mul_apply, Finset.sum_eq_single b]
  · rw [mul_single_apply_same, mul_one]
  · intro x _ hx
    rw [mul_single_apply_of_ne _ _ _ _ _ hx, zero_mul]
  · intro h; exact absurd (Finset.mem_univ b) h

omit [DecidableEq n] in
/-- **SN1, entry form.** If all products `N_{ia} M_{bj}` lie in `F₀` and `M ≠ 0`, then some nonzero
multiple of `N` has all entries in `F₀`. -/
theorem sn1_entries {F₀ : Subfield K} {N M : Matrix n n K} (hM : M ≠ 0)
    (h : ∀ a b i j, N i a * M b j ∈ F₀) : ∃ c : K, c ≠ 0 ∧ MatIn F₀ (c • N) := by
  by_cases hN : ∃ i a, N i a ≠ 0
  · obtain ⟨i₀, a₀, h₀⟩ := hN
    obtain ⟨b, j, hbj⟩ : ∃ b j, M b j ≠ 0 := by
      by_contra hc
      push Not at hc
      exact hM (Matrix.ext hc)
    refine ⟨(N i₀ a₀)⁻¹, inv_ne_zero h₀, fun i a => ?_⟩
    have e : (N i₀ a₀)⁻¹ * N i a = N i a * M b j * (N i₀ a₀ * M b j)⁻¹ := by
      field_simp
    rw [Matrix.smul_apply, smul_eq_mul, e]
    exact mul_mem (h a b i j) (inv_mem (h a₀ b i₀ j))
  · push Not at hN
    refine ⟨1, one_ne_zero, fun i a => ?_⟩
    rw [Matrix.smul_apply, hN i a, smul_zero]
    exact zero_mem _

/-- **SN1.** If `N E_ab N⁻¹ ∈ M_n(F₀)` for all matrix units `E_ab`, then `c • N ∈ M_n(F₀)` for some
`c ≠ 0`. -/
theorem sn1 {F₀ : Subfield K} (N : GL n K)
    (h : ∀ a b, MatIn F₀ ((N : Matrix n n K) * single a b (1 : K) * ((N⁻¹ : GL n K) : Matrix n n K))) :
    ∃ c : K, c ≠ 0 ∧ MatIn F₀ (c • (N : Matrix n n K)) := by
  by_cases hn : IsEmpty n
  · exact ⟨1, one_ne_zero, fun i => isEmptyElim i⟩
  · rw [not_isEmpty_iff] at hn
    have hM : ((N⁻¹ : GL n K) : Matrix n n K) ≠ 0 := by
      intro h0
      have : ((N⁻¹ * N : GL n K) : Matrix n n K) = 1 := by rw [inv_mul_cancel]; rfl
      rw [Matrix.GeneralLinearGroup.coe_mul, h0, Matrix.zero_mul] at this
      obtain ⟨i⟩ := hn
      have := congrFun (congrFun this i) i
      simp at this
    refine sn1_entries hM fun a b i j => ?_
    rw [← mul_single_mul_apply]
    exact h a b i j

/-- The `F₀`-submodule of matrices `X` with `A X B ∈ M_n(F₀)`. -/
def conjMatSub (F₀ : Subfield K) (A B : Matrix n n K) : Submodule F₀ (Matrix n n K) where
  carrier := {X | MatIn F₀ (A * X * B)}
  zero_mem' := fun i j => by simp [zero_mem]
  add_mem' := fun {X Y} hX hY i j => by
    rw [Matrix.mul_add, Matrix.add_mul, Matrix.add_apply]
    exact add_mem (hX i j) (hY i j)
  smul_mem' := fun c X hX i j => by
    have e : A * (c • X) * B = (c : K) • (A * X * B) := by
      rw [Subfield.smul_def, Matrix.mul_smul, Matrix.smul_mul]
    show (A * (c • X) * B) i j ∈ F₀
    rw [e, Matrix.smul_apply, smul_eq_mul]
    exact mul_mem c.2 (hX i j)

/-- **SN1 for spanning sets.** If `N S N⁻¹ ⊆ M_n(F₀)` and the `F₀`-span of `S` contains every matrix
unit, then `c • N ∈ M_n(F₀)` for some `c ≠ 0`. -/
theorem sn1_of_span {F₀ : Subfield K} (S : Set (Matrix n n K))
    (hS : ∀ a b, single a b (1 : K) ∈ Submodule.span F₀ S) (N : GL n K)
    (h : ∀ s ∈ S, MatIn F₀ ((N : Matrix n n K) * s * ((N⁻¹ : GL n K) : Matrix n n K))) :
    ∃ c : K, c ≠ 0 ∧ MatIn F₀ (c • (N : Matrix n n K)) :=
  sn1 N fun a b =>
    (Submodule.span_le (p := conjMatSub F₀ _ _)).2 (fun s hs => h s hs) (hS a b)

end CDCompact.HartleyCover
