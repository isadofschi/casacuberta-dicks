/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PGL2.Basic

/-!
# The invariant `τ(A) = tr(A)² / det(A)` on `2 × 2` matrices

For `A ∈ M₂(F)` put `τ(A) = tr(A)² / det(A)`.

* `tau_smul`, `tau_mul_inv_conj`, `tau_eq_of_mk_eq`: `τ` is invariant under nonzero scalars and
  conjugation, hence a function on `PGL₂(F)` (`tauPGL`, `tauPGL_mk`);
* **Frobenius lemma** (`tau_pow_eq_of_pow_mem_range_scalar`, `tau_pow_eq_of_orderOf`): if
  `char F = p` and `[A]^m = 1` in `PGL₂(F)` with `m ∣ p`, `m ∣ p^j - 1` or `m ∣ p^j + 1`, then
  `τ(A)^{p^j} = τ(A)`. Proof: `A + adj A = tr(A) · 1` with `A`, `adj A` commuting, so
  `add_pow_char_pow_of_commute` gives `tr(A^{p^j}) = tr(A)^{p^j}`; then `A^{p^j} ∈ F^× A^{±1}`, or
  `A^p` scalar (so `τ^p = 4` and `τ = 4`);
* **small orders** (`coeff_*_eq_zero_of_*`, `tau_*`): for non-scalar `A` with `A^m` scalar,
  `c_m(t, d) = 0` where `c₂ = t`, `c₃ = t² - d`, `c₄ = t (t² - 2d)`, `c₅ = t⁴ - 3t²d + d²`
  (`t = tr A`, `d = det A`); so `τ = 0`, `τ = 1`, `τ ∈ {0, 2}`, `τ² - 3τ + 1 = 0` respectively.
-/

open Matrix
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace PGLTwo

variable {F : Type*} [Field F]

/-- `τ(A) = tr(A)² / det(A)`. -/
def tau (A : Matrix (Fin 2) (Fin 2) F) : F := A.trace ^ 2 / A.det

/-! ### Invariance -/

theorem tau_smul (A : Matrix (Fin 2) (Fin 2) F) {c : F} (hc : c ≠ 0) : tau (c • A) = tau A := by
  unfold tau
  rw [trace_smul, det_smul, Fintype.card_fin, smul_eq_mul]
  by_cases hd : A.det = 0
  · rw [hd]; simp
  field_simp

theorem tau_mul_inv_conj (A : Matrix (Fin 2) (Fin 2) F) (B : GL (Fin 2) F) :
    tau ((B : Matrix (Fin 2) (Fin 2) F) * A * ((B⁻¹ : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F)) =
      tau A := by
  unfold tau
  have hBB : ((B⁻¹ : GL (Fin 2) F) : Matrix (Fin 2) (Fin 2) F) * (B : Matrix (Fin 2) (Fin 2) F) =
      1 := by rw [← Units.val_mul, inv_mul_cancel, Units.val_one]
  rw [trace_mul_cycle, hBB, one_mul, det_mul, det_mul, mul_comm, ← mul_assoc, ← det_mul, hBB,
    det_one, one_mul]

/-- `τ` is constant on fibres of `GL₂ → PGL₂`. -/
theorem tau_eq_of_mk_eq {A B : GL (Fin 2) F} (h : PGLTwo.mk A = PGLTwo.mk B) :
    tau (A : Matrix (Fin 2) (Fin 2) F) = tau (B : Matrix (Fin 2) (Fin 2) F) := by
  have h1 : PGLTwo.mk (A⁻¹ * B) = 1 := by rw [map_mul, map_inv, h, inv_mul_cancel]
  obtain ⟨c, hc⟩ := Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mp
    (Matrix.ProjGenLinGroup.mk_eq_one.mp h1)
  have hB : (B : Matrix (Fin 2) (Fin 2) F) = c • (A : Matrix (Fin 2) (Fin 2) F) := by
    have : B = A * (A⁻¹ * B) := by group
    rw [this, Units.val_mul, ← hc, scalar_apply, ← smul_one_eq_diagonal, mul_smul_comm, mul_one]
  have hc0 : c ≠ 0 := by
    rintro rfl
    have := (A⁻¹ * B).det_ne_zero
    rw [← hc] at this
    simp at this
  rw [hB, tau_smul _ hc0]

open Classical in
/-- `τ` on `PGL₂(F)`. -/
def tauPGL (g : PGL(2, F)) : F :=
  tau ((Matrix.ProjGenLinGroup.mk_surjective g).choose : Matrix (Fin 2) (Fin 2) F)

theorem tauPGL_mk (A : GL (Fin 2) F) : tauPGL (PGLTwo.mk A) = tau (A : Matrix (Fin 2) (Fin 2) F) :=
  tau_eq_of_mk_eq (Matrix.ProjGenLinGroup.mk_surjective (PGLTwo.mk A)).choose_spec

theorem tauPGL_conj (g h : PGL(2, F)) : tauPGL (h * g * h⁻¹) = tauPGL g := by
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective g
  obtain ⟨B, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective h
  rw [← map_inv, ← map_mul, ← map_mul, tauPGL_mk, tauPGL_mk, Units.val_mul, Units.val_mul,
    tau_mul_inv_conj]

/-! ### Scalars in `PGL₂` -/

theorem pow_mem_range_scalar_of_mk_pow {A : GL (Fin 2) F} {m : ℕ} (h : PGLTwo.mk A ^ m = 1) :
    (A : Matrix (Fin 2) (Fin 2) F) ^ m ∈ Set.range (scalar (Fin 2)) := by
  rw [← map_pow] at h
  rw [← Units.val_pow_eq_pow_val]
  exact Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mp
    (Matrix.ProjGenLinGroup.mk_eq_one.mp h)

theorem notMem_range_scalar_of_mk_ne_one {A : GL (Fin 2) F} (h : PGLTwo.mk A ≠ 1) :
    (A : Matrix (Fin 2) (Fin 2) F) ∉ Set.range (scalar (Fin 2)) := fun hA =>
  h (Matrix.ProjGenLinGroup.mk_eq_one.mpr
    (Matrix.GeneralLinearGroup.mem_center_iff_val_mem_range_scalar.mpr hA))

private lemma pow_mem_range_scalar_of_dvd {A : Matrix (Fin 2) (Fin 2) F} {m n : ℕ} (hmn : m ∣ n)
    (h : A ^ m ∈ Set.range (scalar (Fin 2))) : A ^ n ∈ Set.range (scalar (Fin 2)) := by
  obtain ⟨k, rfl⟩ := hmn
  obtain ⟨μ, hμ⟩ := h
  exact ⟨μ ^ k, by rw [map_pow, hμ, pow_mul]⟩

private lemma scalar_eq_smul (μ : F) : scalar (Fin 2) μ = μ • (1 : Matrix (Fin 2) (Fin 2) F) := by
  rw [scalar_apply, smul_one_eq_diagonal]

/-! ### The Frobenius lemma -/

section Frobenius

variable {p : ℕ} [hp : Fact p.Prime] [CharP F p]

theorem add_adjugate_fin_two (A : Matrix (Fin 2) (Fin 2) F) :
    A + adjugate A = A.trace • (1 : Matrix (Fin 2) (Fin 2) F) := by
  rw [adjugate_fin_two, trace_fin_two]
  ext i j
  fin_cases i <;> fin_cases j <;> simp [add_comm]

theorem trace_adjugate_fin_two (A : Matrix (Fin 2) (Fin 2) F) : (adjugate A).trace = A.trace := by
  rw [adjugate_fin_two, trace_fin_two, trace_fin_two]
  simp [add_comm]

/-- `tr(A^{p^j}) = tr(A)^{p^j}` in characteristic `p`. -/
theorem trace_pow_char_pow (A : Matrix (Fin 2) (Fin 2) F) (j : ℕ) :
    (A ^ p ^ j).trace = A.trace ^ p ^ j := by
  have hc : Commute A (adjugate A) := (mul_adjugate A).trans (adjugate_mul A).symm
  have h := add_pow_char_pow_of_commute (p := p) (n := j) hc
  rw [add_adjugate_fin_two, smul_pow, one_pow, ← adjugate_pow, add_adjugate_fin_two] at h
  have := congrFun (congrFun h 0) 0
  simpa using this.symm

private lemma tau_pow_of_eq_smul (A : Matrix (Fin 2) (Fin 2) F) (hd : A.det ≠ 0) (j : ℕ) (μ : F)
    (h : A ^ p ^ j = μ • A) : tau A ^ p ^ j = tau A := by
  have h1 : A.trace ^ p ^ j = μ * A.trace := by
    rw [← trace_pow_char_pow, h, trace_smul, smul_eq_mul]
  have h2 : A.det ^ p ^ j = μ ^ 2 * A.det := by
    rw [← det_pow, h, det_smul, Fintype.card_fin]
  unfold tau
  have hdn : A.det ^ p ^ j ≠ 0 := pow_ne_zero _ hd
  rw [div_pow, ← pow_mul, mul_comm 2, pow_mul, div_eq_div_iff hdn hd]
  linear_combination A.det * (A.trace ^ p ^ j + μ * A.trace) * h1 - A.trace ^ 2 * h2

private lemma tau_pow_of_mul_eq_smul (A : Matrix (Fin 2) (Fin 2) F) (hd : A.det ≠ 0) (j : ℕ)
    (μ : F) (h : A ^ p ^ j * A = μ • (1 : Matrix (Fin 2) (Fin 2) F)) :
    tau A ^ p ^ j = tau A := by
  have hadj : A.det • A ^ p ^ j = μ • adjugate A := by
    have := congrArg (· * adjugate A) h
    simp only [mul_assoc, mul_adjugate, smul_mul_assoc, one_mul, mul_smul_comm, mul_one] at this
    exact this
  have h1 : A.trace ^ p ^ j * A.det = μ * A.trace := by
    have := congrArg Matrix.trace hadj
    rw [trace_smul, trace_smul, trace_pow_char_pow, trace_adjugate_fin_two, smul_eq_mul,
      smul_eq_mul] at this
    linear_combination this
  have h2 : A.det ^ p ^ j * A.det = μ ^ 2 := by
    have := congrArg Matrix.det h
    rwa [det_mul, det_pow, det_smul, det_one, Fintype.card_fin, mul_one] at this
  unfold tau
  have hdn : A.det ^ p ^ j ≠ 0 := pow_ne_zero _ hd
  rw [div_pow, ← pow_mul, mul_comm 2, pow_mul, div_eq_div_iff hdn hd]
  apply mul_right_cancel₀ hd
  linear_combination (A.trace ^ p ^ j * A.det + μ * A.trace) * h1 - A.trace ^ 2 * h2

private lemma natCast_pow_char_pow (n j : ℕ) : (n : F) ^ p ^ j = n := by
  induction j with
  | zero => simp
  | succ j ih =>
    rw [pow_succ, pow_mul, ih]
    have := map_natCast (frobenius F p) n
    rwa [frobenius_def] at this

private lemma tau_eq_four_of_pow_p (A : Matrix (Fin 2) (Fin 2) F) (hd : A.det ≠ 0) (μ : F)
    (h : A ^ p = μ • (1 : Matrix (Fin 2) (Fin 2) F)) : tau A = 4 := by
  have h1 : A.trace ^ p = 2 * μ := by
    have := trace_pow_char_pow (p := p) A 1
    rw [pow_one, h, trace_smul, trace_one, Fintype.card_fin, smul_eq_mul] at this
    rw [← this]; push_cast; ring
  have h2 : A.det ^ p = μ ^ 2 := by
    rw [← det_pow, h, det_smul, det_one, Fintype.card_fin, mul_one]
  have hμ : μ ≠ 0 := by
    rintro rfl
    rw [zero_pow two_ne_zero] at h2
    exact hd (pow_eq_zero_iff hp.out.ne_zero |>.mp h2)
  have hτ : tau A ^ p = (4 : ℕ) := by
    unfold tau
    rw [div_pow, ← pow_mul, mul_comm 2, pow_mul, h1, h2]
    field_simp
    push_cast; ring
  have h4 : ((4 : ℕ) : F) ^ p = (4 : ℕ) := by simpa using natCast_pow_char_pow (F := F) (p := p) 4 1
  have := frobenius_inj F p (show frobenius F p (tau A) = frobenius F p ((4 : ℕ) : F) by
    rw [frobenius_def, frobenius_def, hτ, h4])
  rw [this]; norm_num

/-- **Frobenius lemma** (matrix form). If `char F = p`, `det A ≠ 0`, `A^m` is scalar and `m ∣ p`,
`m ∣ p^j - 1` or `m ∣ p^j + 1`, then `τ(A)^{p^j} = τ(A)`. -/
theorem tau_pow_eq_of_pow_mem_range_scalar (A : Matrix (Fin 2) (Fin 2) F) (hd : A.det ≠ 0)
    (j : ℕ) {m : ℕ} (hm : m ∣ p ∨ m ∣ p ^ j - 1 ∨ m ∣ p ^ j + 1)
    (hA : A ^ m ∈ Set.range (scalar (Fin 2))) : tau A ^ p ^ j = tau A := by
  have hpj : 1 ≤ p ^ j := Nat.one_le_pow _ _ hp.out.pos
  rcases hm with hm | hm | hm
  · obtain ⟨μ, hμ⟩ := pow_mem_range_scalar_of_dvd hm hA
    rw [tau_eq_four_of_pow_p A hd μ (by rw [← hμ, scalar_eq_smul])]
    exact_mod_cast natCast_pow_char_pow (F := F) (p := p) 4 j
  · obtain ⟨μ, hμ⟩ := pow_mem_range_scalar_of_dvd hm hA
    apply tau_pow_of_eq_smul A hd j μ
    rw [show p ^ j = p ^ j - 1 + 1 by omega, pow_succ, ← hμ, scalar_eq_smul, smul_mul_assoc,
      one_mul]
  · obtain ⟨μ, hμ⟩ := pow_mem_range_scalar_of_dvd hm hA
    apply tau_pow_of_mul_eq_smul A hd j μ
    rw [← pow_succ, ← hμ, scalar_eq_smul]

/-- **Frobenius lemma** (`PGL₂` form): if the class of `A ∈ GL₂(F)` has order dividing `p`,
`p^j - 1` or `p^j + 1`, then `τ(A)^{p^j} = τ(A)`. -/
theorem tau_pow_eq_of_orderOf (A : GL (Fin 2) F) (j : ℕ)
    (hm : orderOf (PGLTwo.mk A) ∣ p ∨ orderOf (PGLTwo.mk A) ∣ p ^ j - 1 ∨
      orderOf (PGLTwo.mk A) ∣ p ^ j + 1) :
    tau (A : Matrix (Fin 2) (Fin 2) F) ^ p ^ j = tau (A : Matrix (Fin 2) (Fin 2) F) :=
  tau_pow_eq_of_pow_mem_range_scalar _ A.det_ne_zero j hm
    (pow_mem_range_scalar_of_mk_pow (pow_orderOf_eq_one _))

/-- `PGL₂` form of the Frobenius lemma for `tauPGL`. -/
theorem tauPGL_pow_eq_of_orderOf (g : PGL(2, F)) (j : ℕ)
    (hm : orderOf g ∣ p ∨ orderOf g ∣ p ^ j - 1 ∨ orderOf g ∣ p ^ j + 1) :
    tauPGL g ^ p ^ j = tauPGL g := by
  obtain ⟨A, rfl⟩ := Matrix.ProjGenLinGroup.mk_surjective g
  rw [tauPGL_mk]
  exact tau_pow_eq_of_orderOf A j hm

end Frobenius

/-! ### Small orders -/

section Small

/-- If `M = a A + b` is scalar and `A` is not, then `a = 0`. -/
theorem coeff_eq_zero_of_scalar {A M : Matrix (Fin 2) (Fin 2) F} {a b : F}
    (hA : A ∉ Set.range (scalar (Fin 2))) (hM : M ∈ Set.range (scalar (Fin 2)))
    (h : M = a • A + b • (1 : Matrix (Fin 2) (Fin 2) F)) : a = 0 := by
  by_contra ha
  obtain ⟨μ, hμ⟩ := hM
  apply hA
  refine ⟨(μ - b) / a, ?_⟩
  have e : ∀ i j, M i j = a * A i j + b * (1 : Matrix (Fin 2) (Fin 2) F) i j := fun i j => by
    rw [h]; simp
  have e01 := e 0 1
  have e10 := e 1 0
  have e00 := e 0 0
  have e11 := e 1 1
  rw [← hμ] at e01 e10 e00 e11
  simp at e01 e10 e00 e11
  have h00 : A 0 0 = (μ - b) / a := by rw [eq_div_iff ha]; linear_combination -e00
  have h11 : A 1 1 = (μ - b) / a := by rw [eq_div_iff ha]; linear_combination -e11
  have h01 : A 0 1 = 0 := e01.resolve_left ha
  have h10 : A 1 0 = 0 := e10.resolve_left ha
  ext i j
  fin_cases i <;> fin_cases j <;> simp [h00, h11, h01, h10]

variable (A : Matrix (Fin 2) (Fin 2) F)

theorem pow_two_fin_two : A ^ 2 = A.trace • A + (-A.det) • (1 : Matrix (Fin 2) (Fin 2) F) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two, trace_fin_two, det_fin_two] <;> ring

theorem pow_three_fin_two : A ^ 3 = (A.trace ^ 2 - A.det) • A +
    (-(A.trace * A.det)) • (1 : Matrix (Fin 2) (Fin 2) F) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two, trace_fin_two, det_fin_two] <;> ring

theorem pow_four_fin_two : A ^ 4 = (A.trace * (A.trace ^ 2 - 2 * A.det)) • A +
    (-(A.det * (A.trace ^ 2 - A.det))) • (1 : Matrix (Fin 2) (Fin 2) F) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two, trace_fin_two, det_fin_two] <;> ring

theorem pow_five_fin_two : A ^ 5 = (A.trace ^ 4 - 3 * A.trace ^ 2 * A.det + A.det ^ 2) • A +
    (-(A.det * (A.trace * (A.trace ^ 2 - 2 * A.det)))) • (1 : Matrix (Fin 2) (Fin 2) F) := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [pow_succ, Matrix.mul_apply, Fin.sum_univ_two, trace_fin_two, det_fin_two] <;> ring

variable {A}
variable (hA : A ∉ Set.range (scalar (Fin 2)))
include hA

theorem trace_eq_zero_of_pow_two (h : A ^ 2 ∈ Set.range (scalar (Fin 2))) : A.trace = 0 :=
  coeff_eq_zero_of_scalar hA h (pow_two_fin_two A)

theorem trace_sq_eq_det_of_pow_three (h : A ^ 3 ∈ Set.range (scalar (Fin 2))) :
    A.trace ^ 2 = A.det :=
  sub_eq_zero.mp (coeff_eq_zero_of_scalar hA h (pow_three_fin_two A))

theorem coeff_four_eq_zero (h : A ^ 4 ∈ Set.range (scalar (Fin 2))) :
    A.trace * (A.trace ^ 2 - 2 * A.det) = 0 :=
  coeff_eq_zero_of_scalar hA h (pow_four_fin_two A)

theorem coeff_five_eq_zero (h : A ^ 5 ∈ Set.range (scalar (Fin 2))) :
    A.trace ^ 4 - 3 * A.trace ^ 2 * A.det + A.det ^ 2 = 0 :=
  coeff_eq_zero_of_scalar hA h (pow_five_fin_two A)

variable (hd : A.det ≠ 0)
include hd

theorem tau_eq_zero_of_pow_two (h : A ^ 2 ∈ Set.range (scalar (Fin 2))) : tau A = 0 := by
  rw [tau, trace_eq_zero_of_pow_two hA h]; simp

theorem tau_eq_one_of_pow_three (h : A ^ 3 ∈ Set.range (scalar (Fin 2))) : tau A = 1 := by
  rw [tau, trace_sq_eq_det_of_pow_three hA h, div_self hd]

theorem tau_of_pow_four (h : A ^ 4 ∈ Set.range (scalar (Fin 2))) : tau A = 0 ∨ tau A = 2 := by
  rcases mul_eq_zero.mp (coeff_four_eq_zero hA h) with h0 | h0
  · left; rw [tau, h0]; simp
  · right; rw [tau, div_eq_iff hd]; linear_combination h0

theorem tau_of_pow_five (h : A ^ 5 ∈ Set.range (scalar (Fin 2))) :
    tau A ^ 2 - 3 * tau A + 1 = 0 := by
  have h5 := coeff_five_eq_zero hA h
  unfold tau
  field_simp
  linear_combination h5

end Small

end PGLTwo
