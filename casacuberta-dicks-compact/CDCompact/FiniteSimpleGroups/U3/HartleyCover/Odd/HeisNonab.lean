/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.HeisAb
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Subfield.M4Listed

/-!
# (N-c), Heisenberg preimage

Let `x₀, y ∈ Ẽ` with `y x₀ = ζ x₀ y`, `ζ ≠ 1`. Then `ζ` is a primitive cube root of unity with
`σ ζ = ζ²`, so `k` is odd. `v = w + x₀ w + x₀² w` is fixed by `x₀`; the vectors `v, y v, y² v` are
eigenvectors of `x₀` (eigenvalues `1, ζ², ζ`), hence an orthonormal triple, and in the basis
`B = [v | y v | y² v]` we have `x₀ = D = diag(1, ζ², ζ)`, `y = C` (cyclic shift). Every `e ∈ Ẽ`
commutes with `x₀` and `y` up to cube roots of unity, so `B⁻¹ e B` has entries in `𝔽₄`
(`pow_four_of_twisted`), and the `𝔽₄`-span of `B⁻¹ Ẽ B` contains every matrix unit
(`single_mem_span`). SN1 (`sn1_of_span`) puts `B⁻¹ N(E)~ B` into `K^× · M₃(𝔽₄)`, and with
`A = B · frameP ∈ GU` (`frameP, frameR ∈ M₃(𝔽₄)` since `omg = ω`) `listed_of_conj_scalarSub`
(`f = 1`) gives `M4E`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

omit [Finite K] [CharP K 2] in
theorem matIn_mul {F₀ : Subfield K} {A B : Matrix (Fin 3) (Fin 3) K} (hA : MatIn F₀ A)
    (hB : MatIn F₀ B) : MatIn F₀ (A * B) := fun i j => by
  rw [Matrix.mul_apply]
  exact sum_mem fun l _ => mul_mem (hA i l) (hB l j)

omit [Finite K] [CharP K 2] in
/-- Transport of a twisted commutation relation to the basis `B`. -/
theorem conj_rel {B Binv Z T X : Matrix (Fin 3) (Fin 3) K} {c : K} (hZB : Z * B = B * T)
    (hBZ : Binv * Z = T * Binv) (hrel : X * Z = c • (Z * X)) :
    (Binv * X * B) * T = c • (T * (Binv * X * B)) := by
  calc (Binv * X * B) * T = Binv * (X * Z) * B := by
        rw [Matrix.mul_assoc, ← hZB]; simp only [Matrix.mul_assoc]
    _ = c • (Binv * (Z * X) * B) := by rw [hrel, Matrix.mul_smul, Matrix.smul_mul]
    _ = c • (T * (Binv * X * B)) := by
        rw [← Matrix.mul_assoc Binv, hBZ]; simp only [Matrix.mul_assoc]

omit [Finite K] [CharP K 2] in
theorem conj_mul_conj {B Binv : Matrix (Fin 3) (Fin 3) K} (h : B * Binv = 1)
    (P Q : Matrix (Fin 3) (Fin 3) K) :
    (Binv * P * B) * (Binv * Q * B) = Binv * (P * Q) * B := by
  calc (Binv * P * B) * (Binv * Q * B) = Binv * P * (B * Binv) * Q * B := by
        simp only [Matrix.mul_assoc]
    _ = _ := by rw [h, Matrix.mul_one]; simp only [Matrix.mul_assoc]

variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hF in
theorem matIn_frameR (homg : omg hF ∈ fixF K (2 * 1)) : MatIn (fixF K (2 * 1)) (frameR hF) := by
  intro i j
  fin_cases i <;> fin_cases j <;> simp [frameR] <;>
    first | exact homg | exact add_mem homg (one_mem _)

include hF in
theorem matIn_frameP (homg : omg hF ∈ fixF K (2 * 1)) :
    MatIn (fixF K (2 * 1)) ((frameP hF : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) := by
  intro i j
  fin_cases i <;> fin_cases j <;> simp [frameP, Matrix.GeneralLinearGroup.val_mkOfDetNeZero] <;>
    first | exact homg | exact add_mem homg (one_mem _)

include hF hk in
/-- **(N-c), Heisenberg case.** -/
theorem listed_of_heis {E : Subgroup (PSUJ K 2 k)} (hEA : IsElemAbelian 3 E) {x₀ y : SUJ K 2 k}
    (hx₀ : proj K 2 k x₀ ∈ E) (hy : proj K 2 k y ∈ E)
    {w : Fin 3 → K} (h00 : formJ K 2 k w w = 1) (h01 : formJ K 2 k w (mx x₀ *ᵥ w) = 0)
    (h02 : formJ K 2 k w (mx x₀ *ᵥ (mx x₀ *ᵥ w)) = 0)
    (h3 : mx x₀ *ᵥ (mx x₀ *ᵥ (mx x₀ *ᵥ w)) = w) (hny : mx y * mx x₀ ≠ mx x₀ * mx y) :
    Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k))) := by
  set X := mx x₀
  set Y := mx y
  -- the basis `B₀` of `x₀`
  have h3' : X *ᵥ (X *ᵥ (X *ᵥ w)) = (1 : K) • w := by rw [one_smul, h3]
  set B₀ := colMat (trip X w)
  have hB₀ : conjTr σ B₀ * antidiag 3 * B₀ = 1 := gram_trip x₀ h3' h00 h01 h02
  have hXB₀ : X * B₀ = B₀ * cyc 1 := mul_colMat_trip _ _ h3'
  -- `ζ`
  obtain ⟨ζ, hζ3, hζq, hyx⟩ := comm_scalar hF hk hEA hy hx₀
  have hζ1 : ζ ≠ 1 := by rintro rfl; rw [one_smul] at hyx; exact hny hyx
  have hζ : ζ ^ 2 + ζ + 1 = 0 := by
    have : (ζ - 1) * (ζ ^ 2 + ζ + 1) = 0 := by linear_combination hζ3
    exact (mul_eq_zero.mp this).resolve_left (sub_ne_zero.mpr hζ1)
  obtain ⟨-, h12, h1, h21⟩ := zeta_facts hζ
  have hpow : ζ ^ 2 ^ k = ζ ^ 2 := by
    have hq' : ζ ^ 2 ^ k * ζ = 1 := by rw [← pow_succ]; exact hζq
    linear_combination ζ ^ 2 * hq' - ζ ^ 2 ^ k * hζ3
  have hσζ : σ ζ = ζ ^ 2 := by rw [unitaryInvolution_apply, hpow]
  have hodd : Odd k := by
    rcases Nat.even_or_odd k with ⟨m, hm⟩ | h
    · exfalso
      have hmod : 2 ^ k % 3 = 1 := by
        rw [hm, ← two_mul, pow_mul]; norm_num [Nat.pow_mod]
      have : ζ ^ 2 ^ k = ζ := by
        rw [← Nat.div_add_mod (2 ^ k) 3, hmod, pow_add, pow_mul, hζ3, one_pow, one_mul, pow_one]
      exact h21 (hpow.symm.trans this)
    · exact h
  -- `v`
  set v := B₀ *ᵥ ![1, 1, 1]
  have hXv : X *ᵥ v = (1 : K) • v := by
    rw [one_smul, mulVec_mulVec, hXB₀, ← mulVec_mulVec]
    congr 1
    ext r; fin_cases r <;> simp [cyc, mulVec, dotProduct, Fin.sum_univ_three]
  have hvv : formJ K 2 k v v = 1 := by
    rw [formJ_gram hB₀]; simp; grind
  have hXY : X * Y = ζ ^ 2 • (Y * X) := by
    rw [hyx, smul_smul, ← pow_succ, hζ3, one_smul]
  have step : ∀ {u : Fin 3 → K} {μ : K}, X *ᵥ u = μ • u → X *ᵥ (Y *ᵥ u) = (ζ ^ 2 * μ) • (Y *ᵥ u) := by
    intro u μ hu
    rw [mulVec_mulVec, hXY, smul_mulVec, ← mulVec_mulVec, hu, mulVec_smul, smul_smul]
  have hXYv := step hXv
  have hXYYv := step hXYv
  have hv1 : formJ K 2 k v (Y *ᵥ v) = 0 :=
    formJ_eq_zero_of_eig x₀ hXv hXYv (by rw [map_one]; intro h; grind)
  have hv2 : formJ K 2 k v (Y *ᵥ (Y *ᵥ v)) = 0 :=
    formJ_eq_zero_of_eig x₀ hXv hXYYv (by rw [map_one]; intro h; grind)
  -- the basis `B = [v | y v | y² v]`
  obtain ⟨s, hs⟩ := cube_scalar hF hk hEA hy v
  have hs1 := corner_eq_one y hs hvv hv1 hv2
  have hB : conjTr σ (colMat (trip Y v)) * antidiag 3 * colMat (trip Y v) = 1 :=
    gram_trip y hs hvv hv1 hv2
  set B := colMat (trip Y v)
  have hGU : conjTr σ (B * (frameP hF : Matrix (Fin 3) (Fin 3) K)) * antidiag 3 *
      (B * (frameP hF : Matrix (Fin 3) (Fin 3) K)) = antidiag 3 := by
    rw [conjTr_mul]
    calc conjTr σ (frameP hF : Matrix (Fin 3) (Fin 3) K) * conjTr σ B * antidiag 3 *
          (B * (frameP hF : Matrix (Fin 3) (Fin 3) K))
        = conjTr σ (frameP hF : Matrix (Fin 3) (Fin 3) K) * (conjTr σ B * antidiag 3 * B) *
          (frameP hF : Matrix (Fin 3) (Fin 3) K) := by simp only [Matrix.mul_assoc]
      _ = antidiag 3 := by rw [hB, Matrix.mul_one, frameP_gram hF]
  set Binv := conjTr σ B * antidiag 3
  have hBB : Binv * B = 1 := gram_inv_mul hB
  have hBB' : B * Binv = 1 := mul_gram_inv hB
  clear_value Binv
  have hYB : Y * B = B * cyc 1 := by
    have := mul_colMat_trip Y v hs
    rwa [hs1] at this
  set D : Matrix (Fin 3) (Fin 3) K := diagonal ![1, ζ ^ 2, ζ]
  have hXB : X * B = B * D := by
    have col : ∀ j, X *ᵥ trip Y v j = (![1, ζ ^ 2, ζ] j) • trip Y v j := by
      intro j
      fin_cases j
      · exact hXv
      · show X *ᵥ (Y *ᵥ v) = ζ ^ 2 • (Y *ᵥ v)
        rw [hXYv, mul_one]
      · show X *ᵥ (Y *ᵥ (Y *ᵥ v)) = ζ • (Y *ᵥ (Y *ᵥ v))
        rw [hXYYv, mul_one, ← pow_add]
        congr 1
        linear_combination ζ * hζ3
    ext i j
    rw [mul_colMat_apply, col j, Matrix.mul_diagonal]
    simp [B, colMat, mul_comm]
  have hBX : Binv * X = D * Binv := binv_mul_of_mul hBB' hBB hXB
  have hBY : Binv * Y = cyc 1 * Binv := binv_mul_of_mul hBB' hBB hYB
  -- entries in `𝔽₄`
  set F₀ := fixF K (2 * 1)
  have hMat : ∀ e, proj K 2 k e ∈ E → MatIn F₀ (Binv * mx e * B) := by
    intro e he
    obtain ⟨α, -, -, hα⟩ := comm_scalar hF hk hEA he hx₀
    obtain ⟨β, hβ, -, hβ'⟩ := comm_scalar hF hk hEA he hy
    have hdet : (Binv * mx e * B).det = 1 := by
      rw [det_mul, det_mul, det_mx, mul_one, ← det_mul, hBB, det_one]
    have h4 := pow_four_of_twisted hζ hβ (conj_rel hYB hBY hβ') (conj_rel hXB hBX hα) hdet
    intro i j
    rw [mem_fixF, show 2 ^ (2 * 1) = 4 by norm_num]
    exact h4 i j
  have hζF : ζ ∈ F₀ := by
    rw [mem_fixF, show 2 ^ (2 * 1) = 4 by norm_num]
    linear_combination ζ * hζ3
  -- SN1
  set S : Set (Matrix (Fin 3) (Fin 3) K) := {M | ∃ e, proj K 2 k e ∈ E ∧ M = Binv * mx e * B}
  have hXi : ∀ i : ℕ, B * D ^ i = X ^ i * B := fun i =>
    (show SemiconjBy B D X from hXB.symm).pow_right i
  have hYj : ∀ j : ℕ, B * cyc 1 ^ j = Y ^ j * B := fun j =>
    (show SemiconjBy B (cyc 1) Y from hYB.symm).pow_right j
  have hS : ∀ i j : ℕ, D ^ i * cyc 1 ^ j ∈ S := by
    intro i j
    refine ⟨x₀ ^ i * y ^ j, ?_, ?_⟩
    · rw [map_mul, map_pow, map_pow]
      exact E.mul_mem (E.pow_mem hx₀ i) (E.pow_mem hy j)
    · rw [mx_mul, mx_pow, mx_pow]
      calc D ^ i * cyc 1 ^ j = Binv * (B * D ^ i) * cyc 1 ^ j := by
            rw [← Matrix.mul_assoc, hBB, Matrix.one_mul]
        _ = Binv * (X ^ i * Y ^ j) * B := by
            rw [hXi]; simp only [Matrix.mul_assoc]; rw [hYj]
  have hspan := single_mem_span hζF hζ hS
  set U : GL (Fin 3) K := ⟨B, Binv, hBB', hBB⟩
  have hN : Subgroup.normalizer (E : Set (PSUJ K 2 k)) ≤
      Subgroup.normalizer (E : Set (PSUJ K 2 k)) := le_rfl
  have hsn : ∀ n : SUJ K 2 k, proj K 2 k n ∈ Subgroup.normalizer (E : Set (PSUJ K 2 k)) →
      ∃ c : K, c ≠ 0 ∧ MatIn F₀ (c • (Binv * mx n * B)) := by
    intro n hn
    have := sn1_of_span S hspan (U⁻¹ * (n : GL (Fin 3) K) * U) ?_
    · exact this
    rintro s ⟨e, he, rfl⟩
    have hinv : (U⁻¹ * (n : GL (Fin 3) K) * U)⁻¹ = U⁻¹ * ((n⁻¹ : SUJ K 2 k) : GL (Fin 3) K) * U := by
      simp [_root_.mul_inv_rev, mul_assoc]
    rw [hinv]
    show MatIn F₀ ((Binv * mx n * B) * (Binv * mx e * B) * (Binv * mx n⁻¹ * B))
    rw [conj_mul_conj hBB', conj_mul_conj hBB', ← mx_mul, ← mx_mul]
    exact hMat _ (proj_conj_mem' hN hn he)
  -- the `GU` element `A = B · frameP`
  have hA : U * frameP hF ∈ GUJ K k := by
    rw [mem_GUJ]
    exact hGU
  have homg : omg hF ∈ F₀ := omg_mem_F4 hF (omg_cube hF ⟨ζ, hζ, by rw [hσζ]; grind⟩)
  refine listed_of_conj_scalarSub hF hk _ (f := 1) (one_dvd k) (by rw [Nat.div_one]; exact hodd)
    (by omega) ⟨_, hA⟩ fun n hn => ?_
  obtain ⟨c, hc0, hc⟩ := hsn n hn
  refine ⟨c, hc0, ?_⟩
  have e : ((U * frameP hF)⁻¹ * (n : GL (Fin 3) K) * (U * frameP hF) : GL (Fin 3) K) =
      (frameP hF)⁻¹ * (U⁻¹ * (n : GL (Fin 3) K) * U) * frameP hF := by group
  show MatIn F₀ (c • (((U * frameP hF)⁻¹ * (n : GL (Fin 3) K) * (U * frameP hF) : GL (Fin 3) K) :
    Matrix (Fin 3) (Fin 3) K))
  rw [e]
  have hval : (((frameP hF)⁻¹ * (U⁻¹ * (n : GL (Fin 3) K) * U) * frameP hF : GL (Fin 3) K) :
      Matrix (Fin 3) (Fin 3) K) =
      frameR hF * (Binv * mx n * B) * (frameP hF : Matrix (Fin 3) (Fin 3) K) := by
    simp only [Units.val_mul]
    rw [frameP_inv hF]
    rfl
  rw [hval, show c • (frameR hF * (Binv * mx n * B) * (frameP hF : Matrix (Fin 3) (Fin 3) K)) =
    frameR hF * (c • (Binv * mx n * B)) * (frameP hF : Matrix (Fin 3) (Fin 3) K) by
    rw [Matrix.mul_smul, Matrix.smul_mul]]
  exact matIn_mul (matIn_mul (matIn_frameR hF homg) hc) (matIn_frameP hF homg)

end CDCompact.HartleyCover
