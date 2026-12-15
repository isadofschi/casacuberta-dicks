/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Subfield.Arith
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Subfield.SN1

/-!
# SN2: an element of `SU₃(q)` that is a scalar multiple of an `F₀`-matrix lies in `M4E j`

`proj_mem_M4E_of_scalar`: for `IsU3SubIndex k j`, `F₀ = fixF (2j)`, `q₀ = 2^j`, if `c • x ∈ M₃(F₀)`
(`c ≠ 0`) then `proj x ∈ M4E j`. Proof (SN2):
1. `z = σ(c) c ∈ F₀` (from the `(0,2)` unitarity equation), `σ z = z`, so `z^{q₀-1} = 1`; rescale `c` by
   `e ∈ F₀` with `e^{q₀+1} = z⁻¹`: now `c ∈ μ_{q+1}`.
2. `c³ = det (c x) ∈ F₀ ∩ μ_{q+1} ⊆ μ_{q₀+1}`.
3. Outside the `PGU` case, `q + 1 = (q₀+1) r` with `gcd(3, r) = 1`, so `c ∈ μ_{q₀+1} ⊆ F₀` and `x ∈ subSU`.
4. In the `PGU` case (`k/j = d = 3`), `ω = λ^{q₀+1}` is a primitive cube root of unity (`λ = pguRoot`), and
   `c^{q₀+1} ∈ {1, ω, ω²}`; so `c λ^i ∈ μ_{q₀+1}` for some `i ≤ 2`, and `δ^{-i} x ∈ subSU`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)

local notation "σ" => unitaryInvolution K 2 k

/-- `y^{q₀²-1} = 1 ⇒ y ∈ F₀`. -/
theorem mem_fixF_of_pow_sq {j : ℕ} {y : K} (h : y ^ ((2 ^ j - 1) * (2 ^ j + 1)) = 1) :
    y ∈ fixF K (2 * j) := by
  rw [mem_fixF]
  have e : 2 ^ (2 * j) = (2 ^ j - 1) * (2 ^ j + 1) + 1 := by
    obtain ⟨t, ht⟩ := Nat.exists_eq_add_of_le (Nat.one_le_two_pow (n := j))
    rw [pow_mul', ht]
    simp only [Nat.add_sub_cancel_left]
    ring
  rw [e, pow_succ, h, one_mul]

/-- `y^{q₀+1} = 1 ⇒ y ∈ F₀`. -/
theorem mem_fixF_of_pow {j : ℕ} {y : K} (h : y ^ (2 ^ j + 1) = 1) : y ∈ fixF K (2 * j) :=
  mem_fixF_of_pow_sq (by rw [pow_mul', h, one_pow])

omit [Finite K] [CharP K 2] in
theorem det_mem_of_matIn {F₀ : Subfield K} {M : Matrix (Fin 3) (Fin 3) K} (h : MatIn F₀ M) :
    M.det ∈ F₀ := by
  rw [Matrix.det_apply]
  refine sum_mem fun s _ => ?_
  rw [Units.smul_def]
  exact zsmul_mem (prod_mem fun i _ => h _ _) _

section
variable {j : ℕ} (hj : j ∣ k) (hodd : Odd (k / j))

include hF hj hodd in
theorem σ_mem_fixF {y : K} (hy : y ∈ fixF K (2 * j)) : σ y ∈ fixF K (2 * j) := by
  rw [σ_of_mem_fixF hF hj hodd hy]; exact pow_mem hy _

include hF hj hodd in
/-- `y ∈ F₀`, `y^{q+1} = 1` ⇒ `y^{q₀+1} = 1`. -/
theorem pow_q0_succ_of_mem {y : K} (hy : y ∈ fixF K (2 * j)) (hn : y ^ (2 ^ k + 1) = 1) :
    y ^ (2 ^ j + 1) = 1 := by
  have h1 : σ y * y = 1 := by rw [σ_pow, ← pow_succ]; exact hn
  rwa [σ_of_mem_fixF hF hj hodd hy, ← pow_succ] at h1

omit [CharP K 2] in
include hF hj in
theorem sq_sub_one_dvd_card_units :
    (2 ^ j - 1) * (2 ^ j + 1) ∣ Nat.card Kˣ := by
  rw [CFSG.ClassicalGroups.Unitary.card_units_of_card hF]
  obtain ⟨p, rfl⟩ := hj
  have e1 : (2 ^ j - 1) * (2 ^ j + 1) = (2 ^ j) ^ 2 - 1 := by
    obtain ⟨t, ht⟩ := Nat.exists_eq_add_of_le (Nat.one_le_two_pow (n := j))
    rw [ht]; simp only [Nat.add_sub_cancel_left]
    have : (1 + t) ^ 2 = t * (1 + t + 1) + 1 := by ring
    rw [this, Nat.add_sub_cancel]
  have e2 : (2 ^ (j * p)) ^ 2 = ((2 ^ j) ^ 2) ^ p := by
    rw [← pow_mul, ← pow_mul, ← pow_mul]; congr 1; ring
  rw [e1, e2]
  simpa using Nat.sub_dvd_pow_sub_pow ((2 ^ j) ^ 2) 1 p

end

/-- **SN2.** If `c • x ∈ M₃(F₀)` with `c ≠ 0`, `F₀ = fixF (2j)`, `IsU3SubIndex k j`, then
`proj x ∈ M4E j`. -/
theorem proj_mem_M4E_of_scalar {j : ℕ} (h : IsU3SubIndex k j) (x : SUJ K 2 k) {c : K} (hc : c ≠ 0)
    (hx : MatIn (fixF K (2 * j)) (c • mx x)) : proj K 2 k x ∈ M4E K k hF j := by
  have hj := h.1
  have hodd := subIdx_odd h
  set F₀ := fixF K (2 * j) with hF₀
  have hy : ∀ a b, c * mx x a b ∈ F₀ := fun a b => by
    have := hx a b; rwa [Matrix.smul_apply, smul_eq_mul] at this
  have hσF : ∀ {y : K}, y ∈ F₀ → σ y ∈ F₀ := fun hy => σ_mem_fixF hF hj hodd hy
  -- step 1: `z = σ c * c ∈ F₀`
  have e02 : σ (mx x 0 0) * mx x 2 2 + σ (mx x 1 0) * mx x 1 2 + σ (mx x 2 0) * mx x 0 2 = 1 := by
    have := unitary_entry x 0 2
    rwa [if_pos (by decide)] at this
  have hz : σ c * c ∈ F₀ := by
    have e : σ c * c = σ (c * mx x 0 0) * (c * mx x 2 2) + σ (c * mx x 1 0) * (c * mx x 1 2) +
        σ (c * mx x 2 0) * (c * mx x 0 2) := by
      simp only [map_mul]
      linear_combination (-(σ c * c)) * e02
    rw [e]
    exact add_mem (add_mem (mul_mem (hσF (hy 0 0)) (hy 2 2)) (mul_mem (hσF (hy 1 0)) (hy 1 2)))
      (mul_mem (hσF (hy 2 0)) (hy 0 2))
  have hσc : σ c ≠ 0 := (map_ne_zero σ).2 hc
  set z := σ c * c with hzdef
  have hz0 : z ≠ 0 := mul_ne_zero hσc hc
  have hzσ : σ z = z := by
    rw [hzdef, map_mul, unitaryInvolution_involutive hF, mul_comm]
  have hzq : z ^ 2 ^ j = z := by rw [← σ_of_mem_fixF hF hj hodd hz]; exact hzσ
  have hz1 : (Units.mk0 z hz0)⁻¹ ^ (2 ^ j - 1) = 1 := by
    rw [inv_pow, inv_eq_one]
    apply Units.ext
    rw [Units.val_pow_eq_pow_val, Units.val_mk0, Units.val_one]
    have hpos : 2 ^ j ≠ 0 := by positivity
    have := pow_sub_one_mul hpos z
    rw [hzq] at this
    exact mul_eq_right₀ hz0 |>.1 this
  obtain ⟨e, he1, he2⟩ := exists_pow_eq_of_pow_eq_one (G := Kˣ)
    (by have := Nat.one_lt_two_pow (n := j) (subIdx_pos h).ne'; omega)
    (sq_sub_one_dvd_card_units hF hj) hz1
  have heF : (e : K) ∈ F₀ := mem_fixF_of_pow_sq (by rw [← Units.val_pow_eq_pow_val, he1, Units.val_one])
  have he2' : (e : K) ^ (2 ^ j + 1) * z = 1 := by
    rw [← Units.val_pow_eq_pow_val, he2]
    simp [hz0]
  -- the rescaled scalar `c' = c e ∈ μ_{q+1}`
  set c' := c * e with hc'def
  have hc'0 : c' ≠ 0 := mul_ne_zero hc e.ne_zero
  have hy' : ∀ a b, c' * mx x a b ∈ F₀ := fun a b => by
    rw [show c' * mx x a b = (e : K) * (c * mx x a b) by ring]
    exact mul_mem heF (hy a b)
  have hN : c' ^ (2 ^ k + 1) = 1 := by
    rw [pow_succ, ← σ_pow, hc'def, map_mul, σ_of_mem_fixF hF hj hodd heF]
    linear_combination he2'
  -- step 2: `c'^3 ∈ F₀`, so `c'^{3(q₀+1)} = 1`
  have hdet : c' ^ 3 ∈ F₀ := by
    have hM : MatIn F₀ (c' • mx x) := fun a b => by
      rw [Matrix.smul_apply, smul_eq_mul]; exact hy' a b
    have := det_mem_of_matIn hM
    rwa [Matrix.det_smul, det_mx, mul_one, Fintype.card_fin] at this
  have h3m : c' ^ (3 * (2 ^ j + 1)) = 1 := by
    rw [pow_mul]
    exact pow_q0_succ_of_mem hF hj hodd hdet (by rw [← pow_mul, mul_comm, pow_mul, hN, one_pow])
  by_cases h3 : k / j = 3 ∧ u3d (2 ^ k) = 3
  · -- step 4: the `PGU` case
    rw [M4E_of_pgu hF h h3]
    obtain ⟨hl1, hl3, hlF⟩ := pguRoot_spec hF h h3
    set l := pguRoot hF h h3
    have hl1' : (l : K) ^ (2 ^ k + 1) = 1 := by
      rw [← Units.val_pow_eq_pow_val, hl1, Units.val_one]
    have hl3m : ((l : K) ^ 3) ^ (2 ^ j + 1) = 1 :=
      pow_q0_succ_of_mem hF hj hodd hl3 (by rw [← pow_mul, mul_comm, pow_mul, hl1', one_pow])
    set ω := (l : K) ^ (2 ^ j + 1) with hωdef
    have hω3 : ω ^ 3 = 1 := by rw [hωdef, ← pow_mul, mul_comm, pow_mul]; exact hl3m
    have hω1 : ω ≠ 1 := fun e => hlF (mem_fixF_of_pow e)
    have hωs : ω ^ 2 + ω + 1 = 0 := by
      have : (ω - 1) * (ω ^ 2 + ω + 1) = 0 := by linear_combination hω3
      rcases mul_eq_zero.1 this with h0 | h0
      · exact absurd (sub_eq_zero.1 h0) hω1
      · exact h0
    set ρ := c' ^ (2 ^ j + 1) with hρdef
    have hρ3 : ρ ^ 3 = 1 := by rw [hρdef, ← pow_mul, mul_comm]; exact h3m
    have hprod : (ρ - 1) * (ρ - ω) * (ρ - ω ^ 2) = 0 := by
      linear_combination hρ3 - ρ ^ 2 * hωs + ρ * ω * hωs - hω3
    have key : ∃ i : ℕ, (c' * (l : K) ^ i) ^ (2 ^ j + 1) = 1 := by
      have hpow : ∀ i : ℕ, (c' * (l : K) ^ i) ^ (2 ^ j + 1) = ρ * ω ^ i := fun i => by
        rw [mul_pow, hρdef, hωdef, ← pow_mul, ← pow_mul, mul_comm i]
      rcases mul_eq_zero.1 hprod with h01 | h2
      · rcases mul_eq_zero.1 h01 with h0 | h1
        · exact ⟨0, by rw [hpow, sub_eq_zero.1 h0]; simp⟩
        · exact ⟨2, by rw [hpow, sub_eq_zero.1 h1, ← pow_succ']; exact hω3⟩
      · exact ⟨1, by rw [hpow, sub_eq_zero.1 h2, pow_one, ← pow_succ]; exact hω3⟩
    obtain ⟨i, hi⟩ := key
    have hci : c' * (l : K) ^ i ∈ F₀ := mem_fixF_of_pow hi
    have hl0 : (l : K) ≠ 0 := l.ne_zero
    set δ := pguδ hF h h3
    have hroot : ((l ^ i)⁻¹ : Kˣ) ^ (2 ^ k + 1) = 1 := by
      rw [inv_pow, ← pow_mul, mul_comm, pow_mul, hl1, one_pow, inv_one]
    have hmem : (δ ^ i)⁻¹ * x ∈ subSU K hF h.1 (subIdx_odd h) := by
      rw [mem_subSU]
      intro a b
      rw [show δ = diagElt hF l from rfl, ← diagElt_pow, ← diagElt_inv, mx_mul,
        mx_diagElt_of_root hF hroot, Matrix.diagonal_mul]
      have hxab : mx x a b = c'⁻¹ * (c' * mx x a b) := by field_simp
      have hv : (((l ^ i)⁻¹ : Kˣ) : K) = ((l : K) ^ i)⁻¹ := by push_cast; rfl
      rw [hv, hxab]
      fin_cases a
      · simp only [Fin.zero_eta, Fin.isValue, Matrix.cons_val_zero]
        rw [show ((l : K) ^ i)⁻¹ * (c'⁻¹ * (c' * mx x 0 b)) =
          (c' * (l : K) ^ i)⁻¹ * (c' * mx x 0 b) by field_simp]
        exact mul_mem (inv_mem hci) (hy' 0 b)
      · simp only [Fin.mk_one, Fin.isValue, Matrix.cons_val_one, Matrix.cons_val_zero]
        rw [show ((l : K) ^ i)⁻¹⁻¹ ^ 2 * (c'⁻¹ * (c' * mx x 1 b)) =
          ((l : K) ^ 3) ^ i * ((c' * (l : K) ^ i)⁻¹ * (c' * mx x 1 b)) by field_simp; ring]
        exact mul_mem (pow_mem hl3 i) (mul_mem (inv_mem hci) (hy' 1 b))
      · simp only [Fin.reduceFinMk, Fin.isValue, Matrix.cons_val]
        rw [show ((l : K) ^ i)⁻¹ * (c'⁻¹ * (c' * mx x 2 b)) =
          (c' * (l : K) ^ i)⁻¹ * (c' * mx x 2 b) by field_simp]
        exact mul_mem (inv_mem hci) (hy' 2 b)
    have hx' : x = δ ^ i * ((δ ^ i)⁻¹ * x) := by group
    refine Subgroup.mem_map_of_mem _ ?_
    rw [hx']
    exact Subgroup.mul_mem _ (Subgroup.mem_sup_right (Subgroup.pow_mem _ (Subgroup.mem_zpowers δ) i))
      (Subgroup.mem_sup_left hmem)
  · -- step 3: `gcd(3, r) = 1`
    obtain ⟨r, hr, hcop⟩ := coprime_ratio h h3
    have hm : c' ^ (2 ^ j + 1) = 1 :=
      pow_eq_one_of_coprime h3m (by rw [← hr]; exact hN) hcop
    have hc'F : c' ∈ F₀ := mem_fixF_of_pow hm
    have hxF : x ∈ subSU K hF h.1 (subIdx_odd h) := by
      rw [mem_subSU]
      intro a b
      have : mx x a b = c'⁻¹ * (c' * mx x a b) := by field_simp
      rw [this]
      exact mul_mem (inv_mem hc'F) (hy' a b)
    exact subSU_map_le_M4E hF h (Subgroup.mem_map_of_mem _ hxF)

end CDCompact.HartleyCover
