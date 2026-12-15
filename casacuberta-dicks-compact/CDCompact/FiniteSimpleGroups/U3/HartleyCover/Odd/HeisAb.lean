/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.HeisMat

/-!
# (N-c), abelian preimage

`x₀ ∈ Ẽ` acts on the orthonormal triple `B = [w | x₀ w | x₀² w]` as the cyclic shift. If `Ẽ`
centralizes `x₀`, every `y ∈ Ẽ` is a circulant in the basis `B`, hence diagonal in the Fourier basis
`fᵢ = B (1, λᵢ², λᵢ)` (`λ ∈ {1, ω, ω²}`). The weight trichotomy (`listed_of_weights`) applies; in the
`1 + 1 + 1` case `N(E)` permutes the lines `fᵢ`, which form an orthonormal frame if `σ ω = ω²` (`M3`),
while for `σ ω = ω` the line `f₀` is the only anisotropic one (`M1`/`M2`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

include hF in
theorem exists_cube_root : ∃ ω : K, ω ^ 2 + ω + 1 = 0 := by
  have h3 : 3 ∣ Nat.card Kˣ := by
    rw [CFSG.ClassicalGroups.Unitary.card_units_of_card hF, ← pow_mul, mul_comm, pow_mul]
    simpa using Nat.sub_dvd_pow_sub_pow 4 1 k
  haveI : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  obtain ⟨w, hw⟩ := exists_prime_orderOf_dvd_card' 3 h3
  have hw3 : (w : K) ^ 3 = 1 := by
    rw [← Units.val_pow_eq_pow_val, ← hw, pow_orderOf_eq_one, Units.val_one]
  have hw1 : (w : K) ≠ 1 := by
    intro h1
    have : w = 1 := Units.ext h1
    rw [this, orderOf_one] at hw
    norm_num at hw
  refine ⟨w, ?_⟩
  have : ((w : K) - 1) * ((w : K) ^ 2 + w + 1) = 0 := by linear_combination hw3
  rcases mul_eq_zero.mp this with h | h
  · exact absurd (sub_eq_zero.mp h) hw1
  · exact h

/-- `σ ω ∈ {ω, ω + 1}`. -/
theorem sigma_omega {ω : K} (hω : ω ^ 2 + ω + 1 = 0) : σ ω = ω ∨ σ ω = ω + 1 := by
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  have hs : σ ω ^ 2 + σ ω + 1 = 0 := by
    have := congrArg σ hω
    simpa [map_add, map_pow] using this
  have : (σ ω - ω) * (σ ω - (ω + 1)) = 0 := by
    linear_combination hs - hω + (-(σ ω) * ω - σ ω + ω ^ 2 + ω) * h2
  rcases mul_eq_zero.mp this with h | h
  · exact Or.inl (sub_eq_zero.mp h)
  · exact Or.inr (sub_eq_zero.mp h)

theorem binv_mul_of_mul {B Binv X C : Matrix (Fin 3) (Fin 3) K} (h1 : B * Binv = 1)
    (h2 : Binv * B = 1) (h : X * B = B * C) : Binv * X = C * Binv := by
  calc Binv * X = Binv * X * (B * Binv) := by rw [h1, Matrix.mul_one]
    _ = Binv * (X * B) * Binv := by simp only [Matrix.mul_assoc]
    _ = C * Binv := by rw [h, ← Matrix.mul_assoc, h2, Matrix.one_mul]

/-- The Fourier vectors `(1, λ², λ)` for `λ = 1, ω, ω²`. -/
def fou (ω : K) (i : Fin 3) : Fin 3 → K := ![1, (![1, ω, ω ^ 2] i) ^ 2, ![1, ω, ω ^ 2] i]

omit [Finite K] [CharP K 2] in
theorem lam_cube {ω : K} (hω3 : ω ^ 3 = 1) (i : Fin 3) : (![1, ω, ω ^ 2] i) ^ 3 = 1 := by
  fin_cases i
  · simp
  · simpa using hω3
  · simp only [Fin.reduceFinMk, Matrix.cons_val]
    rw [← pow_mul, show 2 * 3 = 3 * 2 by rfl, pow_mul, hω3, one_pow]

theorem fou_linIndep {B : Matrix (Fin 3) (Fin 3) K} (hB : conjTr σ B * antidiag 3 * B = 1)
    {ω : K} (hω : ω ^ 2 + ω + 1 = 0) : LinearIndependent K (fun i => B *ᵥ fou ω i) := by
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  set W : Matrix (Fin 3) (Fin 3) K := !![1, 1, 1; 1, ω, ω ^ 2; 1, ω ^ 2, ω]
  have hW : W * colMat (fou ω) = 1 := by
    ext i j
    fin_cases i <;> fin_cases j <;>
      simp [W, colMat, fou, Matrix.mul_apply, Fin.sum_univ_three, Matrix.one_apply] <;> grind
  have hfe : (fun i => B *ᵥ fou ω i) = fun i => (B * colMat (fou ω)) *ᵥ Pi.single i 1 := by
    funext i
    rw [← mulVec_mulVec, colMat_mulVec_single]
  rw [hfe]
  refine linIndep_cols (N := W * (conjTr σ B * antidiag 3)) ?_
  rw [Matrix.mul_assoc, ← Matrix.mul_assoc _ B, gram_inv_mul hB, Matrix.one_mul, hW]

include hF hk in
/-- **(N-c), abelian case.** -/
theorem listed_of_centralizes {E : Subgroup (PSUJ K 2 k)} (hE : E ≠ ⊥) {x₀ : SUJ K 2 k}
    {w : Fin 3 → K} (h00 : formJ K 2 k w w = 1) (h01 : formJ K 2 k w (mx x₀ *ᵥ w) = 0)
    (h02 : formJ K 2 k w (mx x₀ *ᵥ (mx x₀ *ᵥ w)) = 0)
    (h3 : mx x₀ *ᵥ (mx x₀ *ᵥ (mx x₀ *ᵥ w)) = w)
    (hcomm : ∀ y, proj K 2 k y ∈ E → mx y * mx x₀ = mx x₀ * mx y) :
    Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k))) := by
  have h3' : mx x₀ *ᵥ (mx x₀ *ᵥ (mx x₀ *ᵥ w)) = (1 : K) • w := by rw [one_smul, h3]
  set B := colMat (trip (mx x₀) w)
  have hB : conjTr σ B * antidiag 3 * B = 1 := gram_trip x₀ h3' h00 h01 h02
  set Binv := conjTr σ B * antidiag 3
  have hBB : Binv * B = 1 := gram_inv_mul hB
  have hBB' : B * Binv = 1 := mul_gram_inv hB
  have hXB : mx x₀ * B = B * cyc 1 := mul_colMat_trip _ _ h3'
  have hBX : Binv * mx x₀ = cyc 1 * Binv := binv_mul_of_mul hBB' hBB hXB
  obtain ⟨ω, hω⟩ := exists_cube_root hF
  have hω3 : ω ^ 3 = 1 := (zeta_facts hω).1
  set f : Fin 3 → Fin 3 → K := fun i => B *ᵥ fou ω i
  have hf : LinearIndependent K f := fou_linIndep hB hω
  set eig : SUJ K 2 k → Fin 3 → K := fun y i =>
    (Binv * mx y * B) 0 0 + (Binv * mx y * B) 1 0 * ![1, ω, ω ^ 2] i +
      (Binv * mx y * B) 2 0 * (![1, ω, ω ^ 2] i) ^ 2
  have heig : ∀ y, proj K 2 k y ∈ E → ∀ i, mx y *ᵥ f i = eig y i • f i := by
    intro y hy i
    set M := Binv * mx y * B
    have hMC : M * cyc 1 = (1 : K) • (cyc 1 * M) := by
      rw [one_smul]
      calc M * cyc 1 = Binv * mx y * (B * cyc 1) := by simp only [M, Matrix.mul_assoc]
        _ = Binv * (mx x₀ * mx y) * B := by
            rw [← hXB, ← Matrix.mul_assoc, Matrix.mul_assoc Binv, hcomm y hy]
        _ = cyc 1 * M := by
            simp only [M, ← Matrix.mul_assoc, hBX]
    have hYB : mx y * B = B * M := by
      simp only [M, ← Matrix.mul_assoc, hBB', Matrix.one_mul]
    have he := circ_eig hMC (lam_cube hω3 i)
    simp only [f]
    rw [mulVec_mulVec, hYB, ← mulVec_mulVec]
    show B *ᵥ (M *ᵥ ![1, (![1, ω, ω ^ 2] i) ^ 2, ![1, ω, ω ^ 2] i]) = _
    rw [he, mulVec_smul] <;> rfl
  refine listed_of_weights hF hk hE hf heig fun hdist => ?_
  have hN : Subgroup.normalizer (E : Set (PSUJ K 2 k)) ≤
      Subgroup.normalizer (E : Set (PSUJ K 2 k)) := le_rfl
  have hperm := fun {n : SUJ K 2 k} (hn : proj K 2 k n ∈ _) i =>
    permutes_of_weights hN hf heig hdist (n := n) hn i
  have hform : ∀ i j, formJ K 2 k (f i) (f j) =
      σ (fou ω i 0) * fou ω j 0 + σ (fou ω i 1) * fou ω j 1 + σ (fou ω i 2) * fou ω j 2 :=
    fun i j => formJ_gram hB _ _
  rcases sigma_omega (k := k) hω with hs | hs
  · -- `σ ω = ω`: `f₀` is the unique anisotropic line
    have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
    have hf0 : formJ K 2 k (f 0) (f 0) = 1 := by
      rw [hform]; simp [fou]; grind
    have hf1 : formJ K 2 k (f 1) (f 1) = 0 := by
      rw [hform]; simp [fou, map_pow, hs]; grind
    have hf2 : formJ K 2 k (f 2) (f 2) = 0 := by
      rw [hform]; simp [fou, map_pow, hs]; grind
    refine listed_of_fixesLine hF hk (hf.ne_zero 0) fun n hn => ?_
    obtain ⟨j, c, hc⟩ := hperm hn 0
    have key := formJ_mulVec n (f 0) (f 0)
    rw [hc, formJ_smul, hf0] at key
    have hfz : ∀ j, j ≠ 0 → formJ K 2 k (f j) (f j) = 0 := by
      intro j hj
      fin_cases j
      · exact absurd rfl hj
      · exact hf1
      · exact hf2
    by_cases hj0 : j = 0
    · subst hj0; exact ⟨c, hc⟩
    · rw [hfz j hj0, mul_zero] at key; exact absurd key zero_ne_one
  · -- `σ ω = ω + 1`: an orthonormal frame
    have hon : ∀ i j, formJ K 2 k (f i) (f j) = if i = j then 1 else 0 := by
      intro i j
      rw [hform]
      fin_cases i <;> fin_cases j <;> simp [fou, map_pow, hs] <;> grind
    exact Or.inr (Or.inr (Or.inl (le_conjS_M3E_of_frame hF f (fun i => by simp [hon])
      (fun i j hij => by simp [hon, hij]) fun n hn i => hperm hn i)))

end CDCompact.HartleyCover
