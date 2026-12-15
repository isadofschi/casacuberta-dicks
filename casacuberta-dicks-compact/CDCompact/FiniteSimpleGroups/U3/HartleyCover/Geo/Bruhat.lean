/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Defs
import CDCompact.FiniteSimpleGroups.U3.SU3.Omega

/-!
# Bruhat-lite for `SU₃(2^k)` (G0.1, G0.2, G0.5)

In `SUJ K 2 k` (characteristic `2`, `|K| = q²`):

* `wJ`: the antidiagonal matrix `J` (it lies in `SUJ` since `det J = -1 = 1`); `wJ_mul_self`;
* `uElt a b h`: the unipotent `u(a,b) = !![1,a,b;0,1,σa;0,0,1]` (`h : b + σb + σa·a = 0`), `uElt_mem_unip`,
  `eq_uElt_of_mem_unip`, `mx_uElt_mul` (`u(a,b) u(a',b') = u(a+a', b+b'+a·σa')`);
* **G0.5** `mx_sq_of_mem_unip`: `u(a,b)² = t(a·σa)`; `sq_eq_one_of_mem_unip_iff`, `pow_four_of_mem_unip`;
* **G0.1** `bruhat`: `x ∉ B → ∃ u ∈ Q, ∃ b ∈ B, x = u·w·b`;
* **G0.2** `borel_inf_conj_wJ_le_torus`, `card_borel_inf_conjS_dvd` (`x ∉ B → |B ∩ xBx⁻¹| ∣ q² − 1`) and in
  `PSUJ`: `odd_card_M1E_inf_conjS` (`g ∉ M1E → |M1E ∩ g M1E g⁻¹|` odd);
* `conjS_proj`: `conjugateBy (proj x) (H Z/Z) = (conjugateBy x H) Z/Z`.
-/

open Subgroup (conjugateBy mem_conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

/-! ### Conjugation commutes with `proj` -/

theorem conjS_proj (x : SUJ K 2 k) (H : Subgroup (SUJ K 2 k)) :
    conjugateBy (proj K 2 k x) (H.map (proj K 2 k)) = (conjugateBy x H).map (proj K 2 k) := by
  simp only [conjugateBy, Subgroup.map_map]
  congr 1
/-! ### `w = J` -/

/-- The antidiagonal matrix. -/
def wMat : Matrix (Fin 3) (Fin 3) K := !![0, 0, 1; 0, 1, 0; 1, 0, 0]

omit [Finite K] in
theorem det_wMat : (wMat : Matrix (Fin 3) (Fin 3) K).det = 1 := by
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  simp [wMat, Matrix.det_fin_three]
  linear_combination -h2

theorem wMat_mem : Matrix.GeneralLinearGroup.mkOfDetNeZero (wMat : Matrix (Fin 3) (Fin 3) K)
    (by rw [det_wMat]; exact one_ne_zero) ∈ SUJ K 2 k :=
  mem_SUJ_of _ det_wMat fun i j => by
    fin_cases i <;> fin_cases j <;> simp [wMat]

variable (K k) in
/-- `w = J ∈ SUJ`. -/
def wJ : SUJ K 2 k := ⟨_, wMat_mem⟩

@[simp] theorem mx_wJ : mx (wJ K k) = wMat := rfl

theorem wJ_mul_self : wJ K k * wJ K k = 1 := by
  apply mx_injective
  rw [mx_mul, mx_one, mx_wJ]
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp [wMat, Matrix.mul_apply, Fin.sum_univ_three]

theorem wJ_inv : (wJ K k)⁻¹ = wJ K k := inv_eq_of_mul_eq_one_right wJ_mul_self

theorem mx_wJ_conj (z : SUJ K 2 k) (i j : Fin 3) :
    mx (wJ K k * z * wJ K k) i j = mx z (Fin.rev i) (Fin.rev j) := by
  rw [mx_mul_apply, mx_mul_apply, mx_mul_apply, mx_mul_apply]
  fin_cases i <;> fin_cases j <;> simp [wMat]

/-! ### Unipotent elements `u(a, b)` -/

variable (k) in
/-- `u(a, b)`. -/
def uMat (a b : K) : Matrix (Fin 3) (Fin 3) K := !![1, a, b; 0, 1, σ a; 0, 0, 1]

theorem det_uMat (a b : K) : (uMat k a b).det = 1 := by
  simp [uMat, Matrix.det_fin_three]

variable (hF : Nat.card K = (2 ^ k) ^ 2)

include hF in
theorem uMat_mem {a b : K} (h : b + σ b + σ a * a = 0) :
    Matrix.GeneralLinearGroup.mkOfDetNeZero (uMat k a b)
      (by rw [det_uMat]; exact one_ne_zero) ∈ SUJ K 2 k := by
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  refine mem_SUJ_of _ (det_uMat a b) fun i j => ?_
  have hs' := σσ' a hF
  have h' : b + iterateFrobenius K 2 k b + iterateFrobenius K 2 k a * a = 0 := h
  simp only [Matrix.GeneralLinearGroup.val_mkOfDetNeZero, uMat]
  fin_cases i <;> fin_cases j <;> simp [hs'] <;>
    first
    | linear_combination h'
    | linear_combination (σ a) * h2
    | linear_combination a * h2
    | linear_combination (iterateFrobenius K 2 k a) * h2

/-- `u(a, b) ∈ SUJ`. -/
def uElt {a b : K} (h : b + σ b + σ a * a = 0) : SUJ K 2 k := ⟨_, uMat_mem hF h⟩

@[simp] theorem mx_uElt {a b : K} (h : b + σ b + σ a * a = 0) : mx (uElt hF h) = uMat k a b := rfl

theorem uElt_mem_unip {a b : K} (h : b + σ b + σ a * a = 0) : uElt hF h ∈ unip K 2 k := by
  refine ⟨?_, ?_, ?_⟩ <;> simp [uMat]

omit [Finite K] in
theorem neg_eq_self (c : K) : -c = c := CharTwo.neg_eq c

include hF in
theorem unip_cond {x : SUJ K 2 k} (hx : x ∈ unip K 2 k) :
    mx x 0 2 + σ (mx x 0 2) + σ (mx x 0 1) * mx x 0 1 = 0 :=
  (mx_of_mem_unip hF hx).2.2.2.2

include hF in
theorem eq_uElt_of_mem_unip {x : SUJ K 2 k} (hx : x ∈ unip K 2 k) :
    x = uElt hF (unip_cond hF hx) := by
  obtain ⟨h11, h22, h21, h12, -⟩ := mx_of_mem_unip hF hx
  apply mx_injective
  rw [mx_uElt]
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;>
    simp [uMat, h11, h22, h21, h12, hx.1, hx.2.1, hx.2.2, neg_eq_self]

theorem uMat_mul (a b a' b' : K) :
    uMat k a b * uMat k a' b' = uMat k (a + a') (b + b' + a * σ a') := by
  refine Matrix.ext fun i j => ?_
  fin_cases i <;> fin_cases j <;> simp [uMat, Matrix.mul_apply, Fin.sum_univ_three] <;> ring

include hF in
/-- **G0.5** `u(a,b)² = t(a·σa)`. -/
theorem mx_sq_of_mem_unip {x : SUJ K 2 k} (hx : x ∈ unip K 2 k) :
    mx (x ^ 2) = uMat k 0 (mx x 0 1 * σ (mx x 0 1)) := by
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  have e := eq_uElt_of_mem_unip hF hx
  rw [pow_two, mx_mul]
  conv_lhs => rw [e]
  rw [mx_uElt, uMat_mul]
  congr 1
  · linear_combination (mx x 0 1) * h2
  · linear_combination (mx x 0 2) * h2

theorem σ_mul_self_eq_zero {a : K} (h : a * σ a = 0) : a = 0 := by
  rcases mul_eq_zero.mp h with h | h
  · exact h
  · exact (map_eq_zero_iff _ (unitaryInvolution K 2 k).injective).mp h

include hF in
theorem sq_eq_one_of_mem_unip_iff {x : SUJ K 2 k} (hx : x ∈ unip K 2 k) :
    x ^ 2 = 1 ↔ mx x 0 1 = 0 := by
  constructor
  · intro h
    have e := congrFun (congrFun (mx_sq_of_mem_unip hF hx) 0) 2
    rw [h, mx_one] at e
    simp [uMat] at e
    exact e
  · intro h
    apply mx_injective
    rw [mx_sq_of_mem_unip hF hx, h, zero_mul, mx_one]
    refine Matrix.ext fun i j => ?_
    fin_cases i <;> fin_cases j <;> simp [uMat]

include hF in
theorem pow_four_of_mem_unip {x : SUJ K 2 k} (hx : x ∈ unip K 2 k) : x ^ 4 = 1 := by
  have hx2 : x ^ 2 ∈ unip K 2 k := (unip K 2 k).pow_mem hx 2
  have : (x ^ 2) ^ 2 = 1 := (sq_eq_one_of_mem_unip_iff hF hx2).2 (by
    rw [mx_sq_of_mem_unip hF hx]; simp [uMat])
  rw [← this, ← pow_mul]

/-! ### G0.1 Bruhat-lite -/

theorem col_ne_of_not_mem_borel {x : SUJ K 2 k} (hx : x ∉ borel K 2 k) : mx x 2 0 ≠ 0 := by
  intro h20
  apply hx
  refine ⟨?_, h20⟩
  have h := unitary_entry x 0 0
  simp only [h20, mul_zero, map_zero, zero_mul, zero_add, add_zero, rev0] at h
  simp only [show ((0 : Fin 3) = 2) ↔ False by decide, ite_false] at h
  exact σ_mul_self_eq_zero (by rw [mul_comm]; exact h)

include hF in
/-- **G0.1** `G̃ = B ∪ Q w B`. -/
theorem bruhat {x : SUJ K 2 k} (hx : x ∉ borel K 2 k) :
    ∃ u ∈ unip K 2 k, ∃ b ∈ borel K 2 k, x = u * wJ K k * b := by
  have hc := col_ne_of_not_mem_borel hx
  set c := mx x 2 0
  set a := σ (mx x 1 0 / c)
  set b := mx x 0 0 / c
  have hσc : σ c ≠ 0 := (map_ne_zero _).mpr hc
  have hab : b + σ b + σ a * a = 0 := by
    have h := unitary_entry x 0 0
    simp only [rev0, show ((0 : Fin 3) = 2) ↔ False by decide, ite_false] at h
    simp only [a, b, σσ _ hF, map_div₀]
    field_simp
    linear_combination h
  refine ⟨uElt hF hab, uElt_mem_unip hF hab, (uElt hF hab * wJ K k)⁻¹ * x, ?_, by group⟩
  rw [← isoLine_eq_iff]
  apply Subtype.ext
  simp only [isoLine]
  rw [Submodule.span_singleton_eq_span_singleton]
  refine ⟨Units.mk0 c hc, funext fun i => ?_⟩
  rw [Pi.smul_apply, mx_mulVec_e0, mx_mulVec_e0, Units.smul_def, smul_eq_mul, Units.val_mk0,
    mx_mul_apply, mx_uElt, mx_wJ]
  fin_cases i <;> simp [uMat, wMat, a, b, σσ' _ hF] <;> (try field_simp) <;> (try rfl)

/-! ### G0.2 -/

/-- `B ∩ wBw⁻¹ ≤ T`. -/
theorem borel_inf_conj_wJ_le_torus :
    borel K 2 k ⊓ conjugateBy (wJ K k) (borel K 2 k) ≤ torus K 2 k := by
  rintro y ⟨hy, hyw⟩
  replace hyw := mem_conjugateBy.mp hyw
  rw [wJ_inv] at hyw
  have e : ∀ i j, mx (wJ K k * y * wJ K k) i j = mx y (Fin.rev i) (Fin.rev j) := mx_wJ_conj y
  have h1 := hyw.1
  have h2 := hyw.2
  have h3 := borel_entry21 hyw.1 hyw.2
  have h4 := borel_entry21 hy.1 hy.2
  have h5 := hy.1
  have h6 := hy.2
  rw [e] at h1 h2 h3
  simp only [rev0, rev1, rev2] at h1 h2 h3
  intro i j hij
  fin_cases i <;> fin_cases j <;> simp_all

include hF in
/-- **G0.2** `x ∉ B → |B ∩ xBx⁻¹| ∣ q² − 1`. -/
theorem card_borel_inf_conjS_dvd {x : SUJ K 2 k} (hx : x ∉ borel K 2 k) :
    Nat.card ↥(borel K 2 k ⊓ conjugateBy x (borel K 2 k)) ∣ (2 ^ k) ^ 2 - 1 := by
  obtain ⟨u, hu, b, hb, rfl⟩ := bruhat hF hx
  set f := (MulAut.conj u⁻¹).toMonoidHom
  have hle : (borel K 2 k ⊓ conjugateBy (u * wJ K k * b) (borel K 2 k)).map f ≤ torus K 2 k := by
    refine le_trans ?_ borel_inf_conj_wJ_le_torus
    rintro _ ⟨y, ⟨hy, hy'⟩, rfl⟩
    have hub := unip_le_borel hu
    replace hy' := mem_conjugateBy.mp hy'
    refine ⟨?_, mem_conjugateBy.mpr ?_⟩
    · simp only [f, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv]
      exact (borel K 2 k).mul_mem ((borel K 2 k).mul_mem ((borel K 2 k).inv_mem hub) hy) hub
    · rw [wJ_inv]
      simp only [f, MulEquiv.coe_toMonoidHom, MulAut.conj_apply, inv_inv]
      have : wJ K k * (u⁻¹ * y * u) * wJ K k =
          b * ((u * wJ K k * b)⁻¹ * y * (u * wJ K k * b)) * b⁻¹ := by
        nth_rewrite 1 [← wJ_inv (K := K) (k := k)]; group
      rw [this]
      exact (borel K 2 k).mul_mem ((borel K 2 k).mul_mem hb hy') ((borel K 2 k).inv_mem hb)
  rw [← card_torus hF, ← Subgroup.card_map_of_injective (f := f) (MulAut.conj u⁻¹).injective]
  exact Subgroup.card_dvd_of_le hle

omit [Field K] [Finite K] [CharP K 2] in
theorem odd_sq_sub_one (hk : 1 ≤ k) : Odd ((2 ^ k) ^ 2 - 1) := by
  have he : Even ((2 ^ k) ^ 2) :=
    (Nat.even_pow.mpr ⟨Nat.even_pow.mpr ⟨even_two, by omega⟩, two_ne_zero⟩)
  exact Nat.Even.sub_odd (Nat.one_le_iff_ne_zero.mpr (by positivity)) he odd_one

variable (hk : 2 ≤ k)

include hF hk in
/-- **G0.2 in `PSUJ`**: for `g ∉ M1E`, `M1E ∩ g M1E g⁻¹` has odd order. -/
theorem odd_card_M1E_inf_conjS {g : PSUJ K 2 k} (hg : g ∉ M1E K k) :
    Odd (Nat.card ↥(M1E K k ⊓ conjugateBy g (M1E K k))) := by
  obtain ⟨x, rfl⟩ := proj_surjective g
  have hx : x ∉ borel K 2 k := fun h => hg ⟨x, h, rfl⟩
  have hker : (proj K 2 k).ker ≤ borel K 2 k := by
    rw [ker_proj]; exact center_le_borel hF (two_pow_ne_two hk)
  rw [conjS_proj, ← map_inf_of_ker_le_left _ hker]
  exact (odd_sq_sub_one (by omega)).of_dvd_nat
    ((Subgroup.card_map_dvd _ _).trans (card_borel_inf_conjS_dvd hF hx))

end CDCompact.HartleyCover
