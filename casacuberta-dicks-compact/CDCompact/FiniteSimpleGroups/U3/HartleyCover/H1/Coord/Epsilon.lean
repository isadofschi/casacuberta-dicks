/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.H1.Coord.Semilinear

/-!
# (H1) steps 7–8: the `(0,2)` coordinate

Given `α = c·ι` (`c = α(1)`, `ι` a ring hom with `σ ∘ ι = ι ∘ σ₀`) and `e = c·σ(c)`:
* `cB_eq_of_01`: if `u₀₁ = 0` then `ρ(u)₀₂ = e·ι(u₀₂)` (write `u = u₀(a')²` with `N₀(a') = u₀₂`);
* `ε(u) = ρ(u)₀₂ + e·ι(u₀₂)` is additive on `Q₀` and depends only on `u₀₁`; for `λ ∈ μ_{q₀+1}` with
  `λ³ ≠ 1` it is invariant under `a ↦ λ³a`, hence `ε = 0` (`cB_eq`).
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
variable (hf : 2 ≤ f) (hP : Placed K₀ f Φ) (ι : K₀ →+* K)
  (hι : ∀ a, α hF₀ hP a = α hF₀ hP 1 * ι a) (hσι : ∀ x : K₀, unitaryInvolution K 2 k (ι x) = ι (unitaryInvolution K₀ 2 f x))

include hF hk hf hι hσι in
theorem cB_eq_of_01 {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f) (h0 : mx u 0 1 = 0) :
    cB hP u = eN hF₀ hP * ι (mx u 0 2) := by
  have hc := unip_cond hF₀ hu
  rw [h0, map_zero, zero_mul, add_zero] at hc
  have hb : σ₀ (mx u 0 2) = mx u 0 2 := (add_eq_zero_iff_eq'.1 hc).symm
  obtain ⟨a', ha'⟩ := exists_mul_σ_eq hF₀ (by omega) hb
  have hsq : uA hF₀ a' * uA hF₀ a' = u := by
    apply mx_injective
    have := mx_sq_of_mem_unip hF₀ (uA_mem hF₀ a')
    rw [pow_two, uA_01, ha'] at this
    rw [this]; conv_rhs => rw [mx_eq_uMat hF₀ hu]
    rw [h0]
  conv_lhs => rw [← hsq]
  rw [cB_sq hF hF₀ hk hP (uA_mem hF₀ a'), uA_01, hι a', ← ha', eN, map_mul σ, hσι, map_mul ι]
  ring

/-- `ε(u) = ρ(u)₀₂ + e·ι(u₀₂)`. -/
def eps (u : SUJ K₀ 2 f) : K := cB hP u + eN hF₀ hP * ι (mx u 0 2)

include hF hk hι hσι in
theorem eps_mul {u v : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f) (hv : v ∈ unip K₀ 2 f) :
    eps hF₀ hP ι (u * v) = eps hF₀ hP ι u + eps hF₀ hP ι v := by
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  simp only [eps]
  rw [cB_mul hF hk hP hu hv, unip_mul_02 hF₀ hu hv, cA_eq_α hF hF₀ hk hP hu,
    cA_eq_α hF hF₀ hk hP hv, hι (mx u 0 1), hι (mx v 0 1), eN]
  simp only [map_add, map_mul, hσι]
  linear_combination (α hF₀ hP 1 * σ (α hF₀ hP 1) * ι (mx u 0 1) * ι (σ₀ (mx v 0 1))) * h2

include hF hk hf hι hσι in
theorem eps_of_01 {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f) (h0 : mx u 0 1 = 0) :
    eps hF₀ hP ι u = 0 := by
  rw [eps, cB_eq_of_01 hF hF₀ hk hf hP ι hι hσι hu h0]
  exact CharTwo.add_self_eq_zero _

include hF hk hf hι hσι in
theorem eps_eq_uA {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f) :
    eps hF₀ hP ι u = eps hF₀ hP ι (uA hF₀ (mx u 0 1)) := by
  have hm := Subgroup.mul_mem _ hu (uA_mem hF₀ (mx u 0 1))
  have h0 : mx (u * uA hF₀ (mx u 0 1)) 0 1 = 0 := by
    rw [unip_mul_01 hF₀ hu (uA_mem hF₀ _), uA_01]; exact CharTwo.add_self_eq_zero _
  have := eps_of_01 hF hF₀ hk hf hP ι hι hσι hm h0
  rw [eps_mul hF hF₀ hk hP ι hι hσι hu (uA_mem hF₀ _)] at this
  exact add_eq_zero_iff_eq'.1 this

include hF₀ hf in
theorem exists_root_cube_ne : ∃ l : K₀ˣ, (l : K₀) ^ (2 ^ f + 1) = 1 ∧ (l : K₀) ^ 3 ≠ 1 := by
  by_contra h
  push Not at h
  have hle : rootsOfUnity (2 ^ f + 1) K₀ ≤ rootsOfUnity 3 K₀ := by
    intro l hl
    rw [mem_rootsOfUnity] at hl ⊢
    apply Units.ext
    rw [Units.val_pow_eq_pow_val, Units.val_one]
    apply h l
    have := congrArg Units.val hl
    rwa [Units.val_pow_eq_pow_val, Units.val_one] at this
  have h1 := (Subgroup.card_le_of_le hle).trans (_root_.card_rootsOfUnity (k := 3) (R := K₀))
  rw [card_rootsOfUnity hF₀] at h1
  have : 4 ≤ 2 ^ f := by
    calc 4 = 2 ^ 2 := by norm_num
      _ ≤ 2 ^ f := Nat.pow_le_pow_right (by norm_num) hf
  omega

include hF hk hf hι hσι in
/-- **Step 8**: `ρ(u)₀₂ = e·ι(u₀₂)` on `Q₀`. -/
theorem cB_eq {u : SUJ K₀ 2 f} (hu : u ∈ unip K₀ 2 f) :
    cB hP u = eN hF₀ hP * ι (mx u 0 2) := by
  set E : K₀ → K := fun a => eps hF₀ hP ι (uA hF₀ a) with hE
  have hadd : ∀ a b, E (a + b) = E a + E b := by
    intro a b
    have hm := Subgroup.mul_mem _ (uA_mem hF₀ a) (uA_mem hF₀ b)
    have := eps_eq_uA hF hF₀ hk hf hP ι hι hσι hm
    rw [unip_mul_01 hF₀ (uA_mem hF₀ a) (uA_mem hF₀ b), uA_01, uA_01,
      eps_mul hF hF₀ hk hP ι hι hσι (uA_mem hF₀ a) (uA_mem hF₀ b)] at this
    exact this.symm
  obtain ⟨l, hl1, hl3⟩ := exists_root_cube_ne hF₀ hf
  have hσl : σ₀ (l : K₀) = (l : K₀)⁻¹ := σ_eq_inv hl1
  have hl0 := l.ne_zero
  obtain ⟨μ, hμ⟩ := exists_torus_coord hF hF₀ hk hP l
  set D := diagElt hF₀ l
  have hDu : ∀ v ∈ unip K₀ 2 f, D * v * D⁻¹ ∈ unip K₀ 2 f := fun v hv =>
    conj_mem_unip_of_borel (torus_le_borel (diagElt_mem_torus hF₀ l)) hv
  have he : eN hF₀ hP ≠ 0 := eN_ne hF hF₀ hk hf hP
  have hN : (μ : K) * σ μ = 1 := by
    have h1 := (hμ _ (tOne_mem_unip hF₀)).2
    rw [cB_eq_of_01 hF hF₀ hk hf hP ι hι hσι (hDu _ (tOne_mem_unip hF₀))
      (by rw [conjD_01]; simp [mx_tOne, uMat]), conjD_02, cB_tOne hF hF₀ hk hP] at h1
    simp only [mx_tOne, uMat, hσl] at h1
    simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_two,
      Matrix.tail_cons, Matrix.head_cons, Matrix.empty_val', Matrix.cons_val_fin_one, mul_one,
      mul_inv_cancel₀ hl0, map_one] at h1
    have := mul_right_cancel₀ he (h1.symm.trans (one_mul _).symm)
    exact this
  have htor : ∀ a, E ((l : K₀) ^ 3 * a) = E a := by
    intro a
    have hv := hDu _ (uA_mem hF₀ a)
    have e1 := eps_eq_uA hF hF₀ hk hf hP ι hι hσι hv
    rw [conjD_01, uA_01, hσl] at e1
    have e3 : (l : K₀) * l / (l : K₀)⁻¹ * a = (l : K₀) ^ 3 * a := by field_simp
    rw [e3] at e1
    show eps hF₀ hP ι (uA hF₀ _) = _
    rw [← e1]
    simp only [eps]
    rw [(hμ _ (uA_mem hF₀ a)).2, hN, one_mul, conjD_02, hσl, mul_inv_cancel₀ hl0, one_mul]
    rfl
  have hs : (1 : K₀) + (l : K₀) ^ 3 ≠ 0 := fun h => hl3 (add_eq_zero_iff_eq'.1 h).symm
  have hE0 : ∀ a, E a = 0 := by
    intro a
    have : E ((1 + (l : K₀) ^ 3) * ((1 + (l : K₀) ^ 3)⁻¹ * a)) = 0 := by
      rw [add_mul, one_mul, hadd, htor]; exact CharTwo.add_self_eq_zero _
    rwa [← mul_assoc, mul_inv_cancel₀ hs, one_mul] at this
  have := eps_eq_uA hF hF₀ hk hf hP ι hι hσι hu
  rw [show eps hF₀ hP ι (uA hF₀ (mx u 0 1)) = E (mx u 0 1) from rfl, hE0, eps] at this
  exact add_eq_zero_iff_eq'.1 this

end CDCompact.HartleyCover
