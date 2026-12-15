/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Coord.Lift

/-!
# (H1) steps 3–4: `ρ(t₀(1))` and `Φ(J₀)`

* `cB_tOne`: `ρ(t₀(1)) = t(e)` with `e = α(1)·σ(α(1))` (`u₀(1,·)² = t₀(1)`).
* `exists_W` (trace lemma): `Φ(J₀ t₀(1) J₀) = proj(J t(e') J)`; the element `t(e)·J t(e') J` has order 3
  mod `Z` (it is `Φ(x₀)`), so the `(0,2)` entry `e(1 + e e')²` of its cube vanishes and `e e' = 1`. Since
  `J₀ = t₀(1)·J₀ t₀(1) J₀·t₀(1)`, `Φ(J₀) = proj Y` with `Y = antidiag(e, 1, e⁻¹)`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)
variable {K₀ : Type} [Field K₀] [Finite K₀] [CharP K₀ 2] {f : ℕ}
variable (hF₀ : Nat.card K₀ = (2 ^ f) ^ 2)
variable (hk : 2 ≤ k)

local notation "σ" => unitaryInvolution K 2 k
local notation "σ₀" => unitaryInvolution K₀ 2 f

variable {Φ : SUJ K₀ 2 f →* PSUJ K 2 k}

theorem mx_tOne : mx (tOne hF₀) = uMat f 0 1 := rfl

theorem tOne_mul_self : tOne hF₀ * tOne hF₀ = 1 := by
  rw [← pow_two]
  exact (sq_eq_one_of_mem_unip_iff hF₀ (tOne_mem_unip hF₀)).2 (by simp [mx_tOne, uMat])

theorem uA_one_sq : uA hF₀ 1 * uA hF₀ 1 = tOne hF₀ := by
  have := mx_sq_of_mem_unip hF₀ (uA_mem hF₀ 1)
  rw [pow_two, uA_01, one_mul, map_one] at this
  exact mx_injective (this.trans (mx_tOne hF₀).symm)

/-- `e = α(1)·σ(α(1))`. -/
def eN (hP : Placed K₀ f Φ) : K := α hF₀ hP 1 * σ (α hF₀ hP 1)

include hF hk in
theorem cB_tOne (hP : Placed K₀ f Φ) : cB hP (tOne hF₀) = eN hF₀ hP := by
  rw [← uA_one_sq, cB_sq hF hF₀ hk hP (uA_mem hF₀ 1), uA_01]; rfl

include hF hk in
theorem eN_ne (hf : 2 ≤ f) (hP : Placed K₀ f Φ) : eN hF₀ hP ≠ 0 :=
  mul_ne_zero (α_one_ne hF hF₀ hk hf hP) ((map_ne_zero _).2 (α_one_ne hF hF₀ hk hf hP))

include hF hk in
theorem mx_lift_tOne (hP : Placed K₀ f Φ) :
    mx (lift hP (tOne hF₀)) = uMat k 0 (eN hF₀ hP) := by
  rw [mx_eq_uMat hF (lift_spec hP (tOne_mem_unip hF₀)).1]
  have h0 := cA_eq_zero hF hF₀ hk hP (tOne_mem_unip hF₀) (by simp [mx_tOne, uMat])
  have h1 := cB_tOne hF hF₀ hk hP
  rw [cA] at h0; rw [cB] at h1
  rw [h0, h1]

theorem wJ_eq_tOne : wJ K₀ f = tOne hF₀ * (wJ K₀ f * tOne hF₀ * wJ K₀ f) * tOne hF₀ := by
  have h2 : (2 : K₀) = 0 := CharTwo.two_eq_zero
  apply mx_injective
  simp only [mx_mul, mx_tOne, mx_wJ]
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [uMat, wMat, Matrix.mul_apply, Fin.sum_univ_three] <;> first | rfl | linear_combination h2 | linear_combination -h2

include hF hk in
/-- **Trace lemma + `J₀ = t₀ t₀⁻ t₀`**: `Φ(J₀) = proj(antidiag(e, 1, e⁻¹))`. -/
theorem exists_W (hf : 2 ≤ f) (hP : Placed K₀ f Φ) :
    ∃ Y : SUJ K 2 k, Φ (wJ K₀ f) = proj K 2 k Y ∧
      mx Y = !![0, 0, eN hF₀ hP; 0, 1, 0; (eN hF₀ hP)⁻¹, 0, 0] := by
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  set W := proj K 2 k (wJ K k) with hWdef
  set W₀ := wJ K₀ f
  set t₀ := tOne hF₀
  set e := eN hF₀ hP
  have he : e ≠ 0 := eN_ne hF hF₀ hk hf hP
  have hWW : W * W = 1 := by rw [← map_mul, wJ_mul_self, map_one]
  have hW₀ : W₀ * W₀ = 1 := wJ_mul_self
  obtain ⟨v, hv, hve⟩ := Subgroup.mem_map.1 (hP.hunipm _ (tOne_mem_unip hF₀))
  have hΦ : Φ (W₀ * t₀ * W₀) = proj K 2 k (wJ K k * v * wJ K k) := by
    rw [show proj K 2 k (wJ K k * v * wJ K k) = W * proj K 2 k v * W by simp only [map_mul, hWdef], hve]
    calc Φ (W₀ * t₀ * W₀) = (W * W) * Φ (W₀ * t₀ * W₀) * (W * W) := by rw [hWW]; group
      _ = W * (W * Φ (W₀ * t₀ * W₀) * W) * W := by group
  have hv2 : v * v = 1 := by
    refine proj_injOn_unip hF hk (Subgroup.mul_mem _ hv hv) (Subgroup.one_mem _) ?_
    rw [map_mul, hve, map_one, ← hWdef]
    calc W * Φ (W₀ * t₀ * W₀) * W * (W * Φ (W₀ * t₀ * W₀) * W)
        = W * Φ (W₀ * t₀ * W₀) * (W * W) * Φ (W₀ * t₀ * W₀) * W := by group
      _ = W * Φ (W₀ * t₀ * (W₀ * W₀) * t₀ * W₀) * W := by rw [hWW]; simp only [map_mul]; group
      _ = 1 := by rw [hW₀, mul_one, mul_assoc W₀ t₀ t₀, tOne_mul_self, mul_one, hW₀, map_one,
                    mul_one, hWW]
  have hv0 : mx v 0 1 = 0 := (sq_eq_one_of_mem_unip_iff hF hv).1 (by rw [pow_two, hv2])
  set e' := mx v 0 2
  have hmv : mx v = uMat k 0 e' := by rw [mx_eq_uMat hF hv, hv0]
  set s := lift hP t₀
  have hs : mx s = uMat k 0 e := mx_lift_tOne hF hF₀ hk hP
  have hsΦ : proj K 2 k s = Φ t₀ := (lift_spec hP (tOne_mem_unip hF₀)).2
  set X := s * (wJ K k * v * wJ K k)
  have hX : proj K 2 k (X ^ 3) = 1 := by
    rw [map_pow, map_mul, hsΦ, ← hΦ, ← map_mul, ← map_pow]
    rw [show t₀ * (W₀ * t₀ * W₀) = xThree hF₀ from rfl, xThree_cube, map_one]
  have hc : X ^ 3 ∈ Subgroup.center (SUJ K 2 k) := by rw [← ker_proj]; exact hX
  obtain ⟨c, hc⟩ := (mem_center_iff hF (two_pow_ne_two hk)).1 hc
  have h02 : mx (X ^ 3) 0 2 = 0 := by
    show ((X ^ 3 : SUJ K 2 k) : GL (Fin 3) K) 0 2 = 0
    rw [hc]; simp [Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply]
  have hXm : mx X = !![1 + e * e', 0, e; 0, 1, 0; e', 0, 1] := by
    simp only [X, mx_mul, hs, hmv, mx_wJ]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [uMat, wMat, Matrix.mul_apply, Fin.sum_univ_three]
  rw [pow_succ, pow_succ, pow_one, mx_mul, mx_mul, hXm] at h02
  simp [Matrix.mul_apply, Fin.sum_univ_three] at h02
  have key : e * (1 + e * e') ^ 2 = 0 := by linear_combination h02 - e * (1 + e * e') * h2
  have hee : e * e' = 1 := by
    have := pow_eq_zero_iff (n := 2) (by norm_num) |>.1 ((mul_eq_zero.1 key).resolve_left he)
    exact (add_eq_zero_iff_eq'.1 this).symm
  have he' : e' = e⁻¹ := eq_inv_of_mul_eq_one_right hee
  refine ⟨X * s, ?_, ?_⟩
  · rw [map_mul, map_mul, hsΦ, ← hΦ, ← map_mul, ← map_mul, ← wJ_eq_tOne]
  · rw [mx_mul, hXm, hs]
    ext i j
    fin_cases i <;> fin_cases j <;> simp [uMat, Matrix.mul_apply, Fin.sum_univ_three] <;>
      first
      | exact he'
      | linear_combination hee + h2
      | linear_combination e * hee + e * h2
      | exact Or.inl (by linear_combination hee + h2)

end CDCompact.HartleyCover
