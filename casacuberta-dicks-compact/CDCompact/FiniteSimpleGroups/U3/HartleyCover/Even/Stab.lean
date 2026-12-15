/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Even.Points

/-!
# A normalizer criterion for `M2E` (branch `L₂`)

`mem_M2E_of_conj_t`: if `y⁻¹ s₁ y` and `y⁻¹ s₂ y` lie in `M2LE` for an involution `s₁ = t(β)` of
`Qb` (upper transvection) and an involution `s₂` of `w Qb w` (lower transvection), then `y` fixes
`⟨e₁⟩`, i.e. `y ∈ M2E`.

Proof: lift to `SUJ`. Then `s yy = yy m z` with `m ∈ m2l` (so `m e₁ = e₁`) and `z = c·1` central, so
`yy e₁` is an eigenvector of `s`. For `s = t(β)` this forces `yy₂₁ = 0`, and for the lower transvection
`yy₀₁ = 0`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.HartleyCover.Even

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hF hk in
/-- If `y⁻¹ s y ∈ M2LE` (mod the centre), then `y e₁` is an eigenvector of `s`. -/
theorem col1_of_conj {s y : SUJ K 2 k} (h : proj K 2 k (y⁻¹ * s * y) ∈ M2LE K k) :
    ∃ c : K, ∀ i, mx (s * y) i 1 = c * mx y i 1 := by
  obtain ⟨m, hm, he⟩ := h
  have hz : m⁻¹ * (y⁻¹ * s * y) ∈ Subgroup.center (SUJ K 2 k) := by
    rw [← ker_proj, MonoidHom.mem_ker, map_mul, map_inv, ← he, inv_mul_cancel]
  obtain ⟨c, hc⟩ := (mem_center_iff hF (two_pow_ne_two hk)).mp hz
  set z := m⁻¹ * (y⁻¹ * s * y) with hzdef
  have hsy : s * y = y * m * z := by rw [hzdef]; group
  have hzm : ∀ l, mx z l 1 = if l = 1 then (c : K) else 0 := by
    intro l
    have : mx z = Matrix.scalar (Fin 3) (c : K) := by
      simp only [mx, hc]
      rfl
    rw [this]
    fin_cases l <;> simp
  obtain ⟨h01, h21, h11⟩ := hm
  refine ⟨c, fun i => ?_⟩
  rw [hsy, mx_mul_apply (y * m) z, hzm, hzm, hzm, mx_mul_apply y m i 1, h01, h21, h11]
  simp
  ring

include hF hk in
theorem mx_02_ne_zero {x : SUJ K 2 k} (hx : x ∈ unip K 2 k) (h0 : mx x 0 1 = 0)
    (h1 : proj K 2 k x ≠ 1) : mx x 0 2 ≠ 0 := by
  intro h2
  apply h1
  have : x = 1 := by
    apply mx_injective
    rw [mx_eq_t hF hx h0, h2, mx_one]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [uMat]
  rw [this, map_one]

theorem eq_zero_of_eigen {a b c β : K} (hβ : β ≠ 0) (h1 : b = c * b) (h2 : a + β * b = c * a) :
    b = 0 := by
  by_cases hc : c = 1
  · subst hc
    have : β * b = 0 := by linear_combination h2
    exact (mul_eq_zero.mp this).resolve_left hβ
  · have : (c - 1) * b = 0 := by linear_combination -h1
    exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hc)

include hF hk in
/-- **Normalizer criterion for `M2E`.** -/
theorem mem_M2E_of_conj_t {y s₁ s₂ : PSUJ K 2 k} (h₁ : s₁ ∈ Qb K k) (h₁2 : s₁ ^ 2 = 1)
    (h₁1 : s₁ ≠ 1) (h₂ : wb K k * s₂ * wb K k ∈ Qb K k) (h₂2 : s₂ ^ 2 = 1) (h₂1 : s₂ ≠ 1)
    (hy₁ : y⁻¹ * s₁ * y ∈ M2LE K k) (hy₂ : y⁻¹ * s₂ * y ∈ M2LE K k) : y ∈ M2E K k := by
  obtain ⟨yy, rfl⟩ := proj_surjective y
  -- the upper transvection
  obtain ⟨x₁, hx₁, rfl, hx₁0⟩ := lift_invol_Qb hF hk h₁ h₁2
  have hβ := mx_02_ne_zero hF hk hx₁ hx₁0 h₁1
  obtain ⟨c, hc⟩ := col1_of_conj hF hk (s := x₁) (y := yy) (by simpa using hy₁)
  have hx₁m := mx_eq_t hF hx₁ hx₁0
  have e0 := hc 0
  have e2 := hc 2
  rw [mx_mul_apply, hx₁m] at e0 e2
  simp [uMat] at e0 e2
  have hy21 : mx yy 2 1 = 0 := eq_zero_of_eigen hβ e2 e0
  -- the lower transvection
  set s' := wb K k * s₂ * wb K k with hs'
  have hs'2 : s' ^ 2 = 1 := by
    rw [hs', sq, show wb K k * s₂ * wb K k * (wb K k * s₂ * wb K k) =
      wb K k * (s₂ * (wb K k * wb K k) * s₂) * wb K k by group, wb_mul_self, mul_one, ← sq, h₂2,
      mul_one, wb_mul_self]
  have hs'1 : s' ≠ 1 := by
    intro h
    apply h₂1
    have : s₂ = wb K k * s' * wb K k := by
      rw [hs', show wb K k * (wb K k * s₂ * wb K k) * wb K k =
        (wb K k * wb K k) * s₂ * (wb K k * wb K k) by group, wb_mul_self]
      group
    rw [this, h, mul_one, wb_mul_self]
  obtain ⟨x₂, hx₂, hx₂p, hx₂0⟩ := lift_invol_Qb hF hk h₂ hs'2
  have hβ' := mx_02_ne_zero hF hk hx₂ hx₂0 (by rw [hx₂p]; exact hs'1)
  have hs₂ : s₂ = proj K 2 k (wJ K k * x₂ * wJ K k) := by
    rw [map_mul, map_mul, hx₂p, hs']
    change s₂ = wb K k * (wb K k * s₂ * wb K k) * wb K k
    rw [show wb K k * (wb K k * s₂ * wb K k) * wb K k =
      (wb K k * wb K k) * s₂ * (wb K k * wb K k) by group, wb_mul_self]
    group
  rw [hs₂] at hy₂
  obtain ⟨c', hc'⟩ := col1_of_conj hF hk (s := wJ K k * x₂ * wJ K k) (y := yy) (by simpa using hy₂)
  have hx₂m := mx_eq_t hF hx₂ hx₂0
  have f0 := hc' 0
  have f2 := hc' 2
  rw [mx_mul_apply, mx_wJ_conj, mx_wJ_conj, mx_wJ_conj, hx₂m] at f0 f2
  simp [uMat, Fin.rev] at f0 f2
  have hy01 : mx yy 0 1 = 0 :=
    eq_zero_of_eigen (a := mx yy 2 1) hβ' f0 (by linear_combination f2)
  exact ⟨yy, ⟨hy01, hy21⟩, rfl⟩

end CDCompact.HartleyCover.Even
