/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Subgroups
import CDCompact.Shared.GroupTheory.Subgroup.Dihedral

/-!
# `PSL₂(q)`: involutions

* `PSL2.trace_eq_zero_of_mul_self_mem_center`: a lift `A ∈ SL₂(F)` of an involution of
  `PSL₂(F)` has trace `0` (all characteristics); conversely `PSL2.mul_self_of_trace_eq_zero`:
  trace `0` gives `A² = -1`.
* `PSL2.exists_conj_weyl_of_trace_eq_zero`: every non-central trace-zero `A ∈ SL₂(F)` is
  `SL₂(F)`-conjugate to `!![0, -1; 1, 0]` (`X = [v | A v]` with `det X = 1`, a value of a
  nondegenerate binary quadratic form).
* `PSL2.involution_conj`: **`PSL₂(q)` has one class of involutions** (`q` odd and `q` even;
  [Dornhoff, §38], [SC25, Remark one-class]).
-/

open Matrix MulAction OnePoint
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PSL2

/-! ### Trace-zero matrices -/

section Field

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- If `A² ∈ Z` and `A ∉ Z`, then `tr A = 0`. -/
theorem trace_eq_zero_of_mul_self_mem_center {A : SL(2, F)}
    (hA2 : A * A ∈ Subgroup.center SL(2, F)) (hA : A ∉ Subgroup.center SL(2, F)) :
    A 0 0 + A 1 1 = 0 := by
  by_contra htr
  apply hA
  have h01 : ((A * A : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1 = 0 ∧
      ((A * A : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 ∧
      ((A * A : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 =
        ((A * A : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 1 1 := by
    rcases mem_center_SL_iff.mp hA2 with h | h <;> rw [h] <;> simp

  rw [SL_mul_apply, SL_mul_apply, SL_mul_apply, SL_mul_apply] at h01
  obtain ⟨e01, e10, e00⟩ := h01
  have hb : A 0 1 = 0 := by
    have : A 0 1 * (A 0 0 + A 1 1) = 0 := by linear_combination e01
    exact (mul_eq_zero.mp this).resolve_right htr
  have hc : A 1 0 = 0 := by
    have : A 1 0 * (A 0 0 + A 1 1) = 0 := by linear_combination e10
    exact (mul_eq_zero.mp this).resolve_right htr
  have hd : A 0 0 = A 1 1 := by
    have : (A 0 0 - A 1 1) * (A 0 0 + A 1 1) = 0 := by linear_combination e00
    exact sub_eq_zero.mp ((mul_eq_zero.mp this).resolve_right htr)
  have hdet := SL_det A
  rw [hb, hc, ← hd] at hdet
  have hsq : A 0 0 * A 0 0 = 1 := by linear_combination hdet
  rw [mem_center_SL_iff]
  rcases mul_self_eq_one_iff.mp hsq with h | h
  · left
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hb, hc, ← hd, h]
  · right
    ext i j
    fin_cases i <;> fin_cases j <;> simp [hb, hc, ← hd, h]

/-- Trace `0` forces `A² = -1`. -/
theorem mul_self_of_trace_eq_zero {A : SL(2, F)} (htr : A 0 0 + A 1 1 = 0) : A * A = -1 := by
  have hdet := SL_det A
  have hd : A 1 1 = -A 0 0 := by linear_combination htr
  ext i j
  rw [SL_mul_apply]
  fin_cases i <;> fin_cases j <;> simp [hd] <;>
    first | ring1 | linear_combination (-1 : F) * hdet + A 0 0 * hd

/-- Every element of a finite field of characteristic `2` is a square. -/
theorem exists_sq_of_char_two (h2 : ringChar F = 2) (a : F) : ∃ b : F, b * b = a := by
  obtain ⟨b, hb⟩ := FiniteField.isSquare_of_char_two h2 a
  exact ⟨b, hb.symm⟩

theorem degree_C_mul_X_sq (c : F) (hc : c ≠ 0) :
    (Polynomial.C c * Polynomial.X ^ 2 : Polynomial F).degree = 2 :=
  (Polynomial.degree_C_mul_X_pow 2 hc).trans (by norm_num)

theorem degree_C_mul_X_sq_sub_C (c : F) (hc : c ≠ 0) (a : F) :
    (Polynomial.C c * Polynomial.X ^ 2 - Polynomial.C a : Polynomial F).degree = 2 := by
  rw [Polynomial.degree_sub_eq_left_of_degree_lt, degree_C_mul_X_sq c hc]
  rw [degree_C_mul_X_sq c hc]
  exact lt_of_le_of_lt Polynomial.degree_C_le (by decide)

/-- Every value is represented by `c x² + y²/c` (`c ≠ 0`). -/
theorem exists_c_sq_add {c : F} (hc : c ≠ 0) (a : F) :
    ∃ x y : F, c * x ^ 2 + c⁻¹ * y ^ 2 = a := by
  have hci : c * c⁻¹ = 1 := mul_inv_cancel₀ hc
  by_cases h2 : ringChar F = 2
  · obtain ⟨b, hb⟩ := exists_sq_of_char_two h2 (a * c⁻¹)
    exact ⟨b, 0, by linear_combination c * hb + a * hci⟩
  · have hodd := FiniteField.odd_card_of_char_ne_two h2
    obtain ⟨x, y, hxy⟩ := FiniteField.exists_root_sum_quadratic
      (f := Polynomial.C c * Polynomial.X ^ 2)
      (g := Polynomial.C c⁻¹ * Polynomial.X ^ 2 - Polynomial.C a)
      (degree_C_mul_X_sq c hc)
      (degree_C_mul_X_sq_sub_C _ (inv_ne_zero hc) a)
      hodd
    refine ⟨x, y, ?_⟩
    simp only [Polynomial.eval_mul, Polynomial.eval_C, Polynomial.eval_pow, Polynomial.eval_X,
      Polynomial.eval_sub] at hxy
    linear_combination hxy

theorem two_ne_zero_of_ringChar (h2 : ringChar F ≠ 2) : (2 : F) ≠ 0 := by
  intro h
  apply h2
  have := (ringChar.spec F 2).mp (by exact_mod_cast h)
  exact (Nat.prime_dvd_prime_iff_eq (CharP.char_is_prime F (ringChar F)) Nat.prime_two).mp this

theorem two_eq_zero_of_ringChar (h2 : ringChar F = 2) : (2 : F) = 0 := by
  have := (ringChar.spec F 2).mpr (by rw [h2])
  exact_mod_cast this

/-- A non-central trace-zero matrix of `SL₂(F)` is conjugate to `weylSL`. -/
theorem exists_conj_weyl_of_trace_eq_zero {A : SL(2, F)} (htr : A 0 0 + A 1 1 = 0)
    (hA : A ∉ Subgroup.center SL(2, F)) : ∃ X : SL(2, F), X * weylSL F * X⁻¹ = A := by
  obtain ⟨a, ha⟩ : ∃ a, A 0 0 = a := ⟨_, rfl⟩
  obtain ⟨b, hb⟩ : ∃ b, A 0 1 = b := ⟨_, rfl⟩
  obtain ⟨c, hc⟩ : ∃ c, A 1 0 = c := ⟨_, rfl⟩
  have hd : A 1 1 = -a := by rw [← ha]; linear_combination htr
  have hdet : -a * a - b * c = 1 := by
    have := SL_det A; rw [ha, hb, hc, hd] at this; linear_combination this
  -- a vector `(x, y)` with `c x² - 2 a x y - b y² = 1`
  have hQ : ∃ x y : F, c * x ^ 2 - 2 * a * x * y - b * y ^ 2 = 1 := by
    by_cases hc0 : c = 0
    · by_cases h2 : ringChar F = 2
      · have h2' := two_eq_zero_of_ringChar h2
        have hb0 : -b ≠ 0 := by
          intro hb0
          have hb0' : b = 0 := neg_eq_zero.mp hb0
          apply hA
          have hneg : -a = a := by
            rw [neg_eq_iff_add_eq_zero, ← two_mul, h2', zero_mul]
          rw [Matrix.SpecialLinearGroup.mem_center_iff]
          refine ⟨a, ?_, ?_⟩
          · rw [Fintype.card_fin]
            rw [hb0', hc0, hneg] at hdet
            linear_combination hdet
          · ext i j
            fin_cases i <;> fin_cases j <;> simp [Matrix.scalar_apply, ha, hb, hc, hd, hb0', hc0, hneg]
        obtain ⟨y, hy⟩ := exists_sq_of_char_two h2 (-b)⁻¹
        have hbi : -b * (-b)⁻¹ = 1 := mul_inv_cancel₀ hb0
        exact ⟨0, y, by linear_combination (-b) * hy + hbi⟩
      · have h2' := two_ne_zero_of_ringChar h2
        have ha0 : a ≠ 0 := by
          intro ha0; rw [ha0, hc0] at hdet; simp at hdet
        have hi : (2 * a) * (2 * a)⁻¹ = 1 := mul_inv_cancel₀ (mul_ne_zero h2' ha0)
        refine ⟨-(1 + b) * (2 * a)⁻¹, 1, ?_⟩
        rw [hc0]
        linear_combination (1 + b) * hi
    · obtain ⟨x', y, hxy⟩ := exists_c_sq_add hc0 1
      have hci : c * c⁻¹ = 1 := mul_inv_cancel₀ hc0
      refine ⟨x' + a * c⁻¹ * y, y, ?_⟩
      linear_combination hxy + (y ^ 2 * c⁻¹) * hdet +
        (2 * a * x' * y + a ^ 2 * y ^ 2 * c⁻¹ + b * y ^ 2) * hci
  obtain ⟨x, y, hxy⟩ := hQ
  obtain ⟨X, hX00, hX01, hX10, hX11⟩ : ∃ X : SL(2, F), X 0 0 = x ∧ X 0 1 = a * x + b * y ∧
      X 1 0 = y ∧ X 1 1 = c * x - a * y :=
    ⟨⟨!![x, a * x + b * y; y, c * x - a * y], by
      rw [det_fin_two_of]; linear_combination hxy⟩, rfl, rfl, rfl, rfl⟩
  refine ⟨X, ?_⟩
  rw [mul_inv_eq_iff_eq_mul]
  ext i j
  simp only [SL_mul_apply]
  fin_cases i <;> fin_cases j <;>
    simp [weylSL, hX00, hX01, hX10, hX11, ha, hb, hc, hd] <;>
    first | ring1 | linear_combination x * hdet | linear_combination y * hdet |
      linear_combination (-x) * hdet | linear_combination (-y) * hdet
/-- Two non-central trace-zero matrices of `SL₂(F)` are conjugate. -/
theorem exists_conj_of_trace_eq_zero {A B : SL(2, F)} (hA0 : A 0 0 + A 1 1 = 0)
    (hB0 : B 0 0 + B 1 1 = 0) (hA : A ∉ Subgroup.center SL(2, F))
    (hB : B ∉ Subgroup.center SL(2, F)) : ∃ X : SL(2, F), X * A * X⁻¹ = B := by
  obtain ⟨X, hX⟩ := exists_conj_weyl_of_trace_eq_zero hA0 hA
  obtain ⟨Y, hY⟩ := exists_conj_weyl_of_trace_eq_zero hB0 hB
  refine ⟨Y * X⁻¹, ?_⟩
  rw [← hX, ← hY]
  group

/-- **`PSL₂(q)` has one class of involutions** (all `q`). -/
theorem involution_conj {x y : PSL(2, F)} (hx : orderOf x = 2) (hy : orderOf y = 2) :
    ∃ g : PSL(2, F), g * x * g⁻¹ = y := by
  have key : ∀ z : PSL(2, F), orderOf z = 2 → ∃ A : SL(2, F), (A : PSL(2, F)) = z ∧
      A 0 0 + A 1 1 = 0 ∧ A ∉ Subgroup.center SL(2, F) := by
    intro z hz
    obtain ⟨A, rfl⟩ := QuotientGroup.mk_surjective z
    have hA : A ∉ Subgroup.center SL(2, F) := by
      intro h
      rw [← mk_eq_one_iff] at h
      rw [show (QuotientGroup.mk A : PSL(2, F)) = (A : PSL(2, F)) from rfl, h, orderOf_one] at hz
      exact absurd hz (by norm_num)
    have hA2 : A * A ∈ Subgroup.center SL(2, F) := by
      rw [← mk_eq_one_iff, QuotientGroup.mk_mul, ← sq]
      have := pow_orderOf_eq_one (QuotientGroup.mk A : PSL(2, F))
      rwa [hz] at this
    exact ⟨A, rfl, trace_eq_zero_of_mul_self_mem_center hA2 hA, hA⟩
  obtain ⟨A, rfl, hA0, hA⟩ := key x hx
  obtain ⟨B, rfl, hB0, hB⟩ := key y hy
  obtain ⟨X, hX⟩ := exists_conj_of_trace_eq_zero hA0 hB0 hA hB
  exact ⟨(X : PSL(2, F)), by rw [← hX]; rfl⟩

/-! ### Involutions of the monomial subgroup -/

/-- Every element of `N ∖ T` is an involution-type element: `x² = 1` (`q ≥ 4`). -/
theorem mul_self_of_mem_monomial (hq : 4 ≤ Fintype.card F) {x : PSL(2, F)}
    (hx : x ∈ monomial F) (hxT : x ∉ splitTorus F) : x * x = 1 :=
  Subgroup.mul_self_eq_one_of_mul_mem_of_forall_conj_eq_inv
    (fun _ ht => weyl_conj_of_mem_splitTorus ht) weyl_mul_self
    (((mem_monomial_iff' hq).mp hx).resolve_left hxT)

/-- If `|T|` is odd, all involutions of `N` are `N`-conjugate. -/
theorem involution_conj_monomial (hq : 4 ≤ Fintype.card F) (hodd : Odd (Nat.card (splitTorus F)))
    {x y : PSL(2, F)} (hx : x ∈ monomial F) (hy : y ∈ monomial F) (hx2 : orderOf x = 2)
    (hy2 : orderOf y = 2) : ∃ d ∈ monomial F, d * x * d⁻¹ = y :=
  Subgroup.exists_conj_eq_of_orderOf_eq_two_of_odd_card
    (fun _ ht => weyl_conj_of_mem_splitTorus ht)
    hodd splitTorus_le_monomial (fun _ h => (mem_monomial_iff' hq).mp h) hx hy hx2 hy2

end Field

end PSL2

end
