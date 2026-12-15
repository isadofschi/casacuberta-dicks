/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Odd.Embed

/-!
# (N-b): `E` inside a conjugate of the torus `T̄` or of the frame torus `D̄₃`

* `formJ_mulVec`: `SUJ` preserves the form;
* `eq_bot_of_weights_eq`: if `Ẽ` acts by scalars on a basis with equal weights, `E = ⊥`;
* `listed_of_weights`: the trichotomy `3 equal / 2 + 1 / 1 + 1 + 1` for a diagonalized `Ẽ`, given what
  the pattern `1 + 1 + 1` yields;
* `listed_of_le_Tbar`: `E ≠ ⊥`, `E ≤ ḡ T̄ ḡ⁻¹` ⇒ `N(E)` is listed (`M1` or `M2`);
* `listed_of_le_D3bar`: `E ≠ ⊥`, `E ≤ ḡ D̄₃ ḡ⁻¹` ⇒ `N(E)` is listed (`M1`, `M2` or `M3`).
-/

open Subgroup (conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

local notation "σ" => unitaryInvolution K 2 k

/-- `SUJ` preserves the form. -/
theorem formJ_mulVec (x : SUJ K 2 k) (v w : Fin 3 → K) :
    formJ K 2 k (mx x *ᵥ v) (mx x *ᵥ w) = formJ K 2 k v w := by
  have hx : conjTr σ (mx x) * antidiag 3 * mx x = antidiag 3 := x.2.2
  have h1 : (fun i => σ ((mx x *ᵥ v) i)) = (mx x).map σ *ᵥ fun i => σ (v i) := by
    funext i
    simp [mulVec, dotProduct, map_sum]
  show (fun i => σ ((mx x *ᵥ v) i)) ⬝ᵥ (antidiag 3 *ᵥ (mx x *ᵥ w)) =
    (fun i => σ (v i)) ⬝ᵥ (antidiag 3 *ᵥ w)
  rw [h1, ← vecMul_transpose, ← dotProduct_mulVec, mulVec_mulVec, mulVec_mulVec]
  change (fun i => σ (v i)) ⬝ᵥ ((conjTr σ (mx x) * antidiag 3 * mx x) *ᵥ w) = _
  rw [hx]

omit [Finite K] [CharP K 2] in
theorem linIndep_cols {M N : Matrix (Fin 3) (Fin 3) K} (h : N * M = 1) :
    LinearIndependent K (fun i => M *ᵥ Pi.single i 1) := by
  have hinj : Function.Injective (Matrix.mulVecLin M) := by
    intro v w hvw
    have := congrArg (N *ᵥ ·) hvw
    simpa [Matrix.mulVecLin_apply, mulVec_mulVec, h] using this
  have := (Pi.basisFun K (Fin 3)).linearIndependent.map' (Matrix.mulVecLin M)
    (LinearMap.ker_eq_bot.mpr hinj)
  simpa [Function.comp_def] using this

/-- All weights equal on `Ẽ` forces `E = ⊥`. -/
theorem eq_bot_of_weights_eq {E : Subgroup (PSUJ K 2 k)} {f : Fin 3 → Fin 3 → K}
    (hf : LinearIndependent K f) {eig : SUJ K 2 k → Fin 3 → K}
    (heig : ∀ x, proj K 2 k x ∈ E → ∀ i, mx x *ᵥ f i = eig x i • f i)
    (hall : ∀ x, proj K 2 k x ∈ E → ∀ i, eig x i = eig x 0) : E = ⊥ := by
  rw [eq_bot_iff]
  intro e he
  obtain ⟨x, rfl⟩ := proj_surjective e
  have hv : ∀ v, mx x *ᵥ v = eig x 0 • v := by
    intro v
    rw [← (fBasis hf).sum_repr v, mulVec_sum, Finset.smul_sum]
    refine Finset.sum_congr rfl fun j _ => ?_
    rw [mulVec_smul, fBasis_apply, heig x he j, hall x he j, smul_comm]
  have hs : mx x = Matrix.scalar (Fin 3) (eig x 0) := by
    ext i j
    have := congrFun (hv (Pi.single j 1)) i
    rw [mulVec_single_one] at this
    rw [this, Matrix.scalar_apply, Matrix.diagonal_apply]
    simp [Pi.single_apply]
  have hz := scalar_mem_center hs
  rw [Subgroup.mem_bot]
  exact (QuotientGroup.eq_one_iff x).mpr hz

include hF hk in
/-- The trichotomy for a diagonalized `Ẽ`. -/
theorem listed_of_weights {E : Subgroup (PSUJ K 2 k)} (hE : E ≠ ⊥) {f : Fin 3 → Fin 3 → K}
    (hf : LinearIndependent K f) {eig : SUJ K 2 k → Fin 3 → K}
    (heig : ∀ x, proj K 2 k x ∈ E → ∀ i, mx x *ᵥ f i = eig x i • f i)
    (h111 : (∀ i j, i ≠ j → ∃ x, proj K 2 k x ∈ E ∧ eig x i ≠ eig x j) →
      Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k)))) :
    Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k))) := by
  set N := Subgroup.normalizer (E : Set (PSUJ K 2 k))
  have hN : N ≤ Subgroup.normalizer (E : Set (PSUJ K 2 k)) := le_rfl
  have hfl : ∀ {i j l : Fin 3}, i ≠ j → i ≠ l → j ≠ l →
      (∀ x, proj K 2 k x ∈ E → eig x i = eig x j) →
      (∃ x, proj K 2 k x ∈ E ∧ eig x i ≠ eig x l) → Listed hF hk N :=
    fun hij hil hjl heq hne => listed_of_fixesLine hF hk (hf.ne_zero _)
      (fixesLine_of_weights hN hf heig hij hil hjl heq hne)
  by_cases h01 : ∀ x, proj K 2 k x ∈ E → eig x 0 = eig x 1
  · by_cases h02 : ∀ x, proj K 2 k x ∈ E → eig x 0 = eig x 2
    · exact absurd (eq_bot_of_weights_eq hf heig fun x hx i => by
        fin_cases i
        · rfl
        · exact (h01 x hx).symm
        · exact (h02 x hx).symm) hE
    · push Not at h02
      exact hfl (by decide) (by decide) (by decide) h01 h02
  · by_cases h02 : ∀ x, proj K 2 k x ∈ E → eig x 0 = eig x 2
    · push Not at h01
      exact hfl (i := 0) (j := 2) (l := 1) (by decide) (by decide) (by decide) h02 h01
    · by_cases h12 : ∀ x, proj K 2 k x ∈ E → eig x 1 = eig x 2
      · push Not at h01
        obtain ⟨x, hx, hne⟩ := h01
        exact hfl (i := 1) (j := 2) (l := 0) (by decide) (by decide) (by decide) h12
          ⟨x, hx, Ne.symm hne⟩
      · push Not at h01 h02 h12
        apply h111
        intro i j hij
        fin_cases i <;> fin_cases j
        all_goals first
          | exact absurd rfl hij
          | exact h01 | exact h02 | exact h12
          | (obtain ⟨x, hx, hne⟩ := h01; exact ⟨x, hx, Ne.symm hne⟩)
          | (obtain ⟨x, hx, hne⟩ := h02; exact ⟨x, hx, Ne.symm hne⟩)
          | (obtain ⟨x, hx, hne⟩ := h12; exact ⟨x, hx, Ne.symm hne⟩)

/-! ### The torus case -/

include hF hk in
/-- **(N-b), `p ∣ q − 1`**: `E ≠ ⊥` inside a conjugate of `T̄` has a listed normalizer. -/
theorem listed_of_le_Tbar {E : Subgroup (PSUJ K 2 k)} (hE : E ≠ ⊥) {g : SUJ K 2 k}
    (hEg : E ≤ conjugateBy (proj K 2 k g) (Tbar K k)) :
    Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k))) := by
  set f : Fin 3 → Fin 3 → K := fun i => mx g *ᵥ Pi.single i 1
  have hf : LinearIndependent K f :=
    linIndep_cols (N := mx g⁻¹) (by rw [← mx_mul, inv_mul_cancel, mx_one])
  have hT : ∀ x, proj K 2 k x ∈ E → g⁻¹ * x * g ∈ torus K 2 k :=
    fun x hx => lift_le_conj (center_le_torus hF (two_pow_ne_two hk)) hEg hx
  have heig : ∀ x, proj K 2 k x ∈ E → ∀ i,
      mx x *ᵥ f i = mx (g⁻¹ * x * g) i i • f i := by
    intro x hx i
    have hy := hT x hx
    have e : mx x * mx g = mx g * mx (g⁻¹ * x * g) := by
      rw [← mx_mul, ← mx_mul]; congr 1; group
    simp only [f]
    rw [mulVec_mulVec, e, ← mulVec_mulVec, ← mulVec_smul]
    congr 1
    funext l
    rw [mulVec_single_one, Pi.smul_apply, smul_eq_mul]
    by_cases hli : l = i
    · subst hli; simp
    · rw [hy l i hli]; simp [hli]
  refine listed_of_weights hF hk hE hf heig fun hdist => ?_
  -- `1 + 1 + 1`: the unique anisotropic weight line `g e₁` is fixed
  have hN : Subgroup.normalizer (E : Set (PSUJ K 2 k)) ≤
      Subgroup.normalizer (E : Set (PSUJ K 2 k)) := le_rfl
  refine listed_of_fixesLine hF hk (hf.ne_zero 1) fun n hn => ?_
  obtain ⟨j, c, hc⟩ := permutes_of_weights hN hf heig hdist hn 1
  have hform : formJ K 2 k (f 1) (f 1) = 1 := by
    simp only [f]; rw [formJ_mulVec, formJ_apply]; simp
  fin_cases j
  · exfalso
    have := formJ_mulVec n (f 1) (f 1)
    rw [hc, formJ_smul, hform] at this
    simp only [f] at this
    rw [formJ_mulVec, formJ_apply] at this
    simp at this
  · exact ⟨c, hc⟩
  · exfalso
    have := formJ_mulVec n (f 1) (f 1)
    rw [hc, formJ_smul, hform] at this
    simp only [f] at this
    rw [formJ_mulVec, formJ_apply] at this
    simp at this

/-! ### The frame-torus case -/

include hF in
/-- The frame `R eᵢ` of `m3t` is orthonormal. -/
theorem formJ_frameR (i j : Fin 3) :
    formJ K 2 k (frameR hF *ᵥ Pi.single i 1) (frameR hF *ᵥ Pi.single j 1) =
      if i = j then 1 else 0 := by
  have h2 : (2 : K) = 0 := CharTwo.two_eq_zero
  have ht := omg_trace hF
  have ht' : iterateFrobenius K 2 k (omg hF) = 1 + omg hF := by
    have : σ (omg hF) = 1 + omg hF := by linear_combination ht - omg hF * h2
    exact this
  rw [formJ_apply]
  simp only [mulVec_single_one]
  fin_cases i <;> fin_cases j <;> simp [frameR, ht'] <;>
    first
    | linear_combination h2
    | linear_combination (omg hF) * h2
    | linear_combination (omg hF + 1) * h2
    | linear_combination (2 * omg hF + 1) * h2 / 2

include hF hk in
/-- **(N-b), `p ∣ q + 1`**: `E ≠ ⊥` inside a conjugate of `D̄₃` has a listed normalizer. -/
theorem listed_of_le_D3bar {E : Subgroup (PSUJ K 2 k)} (hE : E ≠ ⊥) {g : SUJ K 2 k}
    (hEg : E ≤ conjugateBy (proj K 2 k g) (D3bar K k hF)) :
    Listed hF hk (Subgroup.normalizer (E : Set (PSUJ K 2 k))) := by
  set R := frameR hF
  set P : Matrix (Fin 3) (Fin 3) K := ((frameP hF : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)
  have hPR : P * R = 1 := frameP_mul_R hF
  have hRP : R * P = 1 := frameR_mul_P hF
  set f : Fin 3 → Fin 3 → K := fun i => mx g *ᵥ (R *ᵥ Pi.single i 1)
  have hf : LinearIndependent K f := by
    have hfe : f = fun i => (mx g * R) *ᵥ Pi.single i 1 := by
      funext i; simp only [f, mulVec_mulVec]
    rw [hfe]
    exact linIndep_cols (M := mx g * R) (N := P * mx g⁻¹) (by
      rw [Matrix.mul_assoc, ← Matrix.mul_assoc (mx g⁻¹), ← mx_mul, inv_mul_cancel, mx_one,
        Matrix.one_mul, hPR])
  have hD : ∀ x, proj K 2 k x ∈ E → g⁻¹ * x * g ∈ d3t K k hF :=
    fun x hx => lift_le_conj (center_le_d3t hF (two_pow_ne_two hk)) hEg hx
  have heig : ∀ x, proj K 2 k x ∈ E → ∀ i,
      mx x *ᵥ f i = um (frameΦ hF (g⁻¹ * x * g)) i i • f i := by
    intro x hx i
    have hy := (mem_d3t hF).mp (hD x hx)
    have e : mx x * mx g = mx g * mx (g⁻¹ * x * g) := by
      rw [← mx_mul, ← mx_mul]; congr 1; group
    have e2 : mx (g⁻¹ * x * g) * R = R * um (frameΦ hF (g⁻¹ * x * g)) := by
      rw [um_frameΦ, ← Matrix.mul_assoc, ← Matrix.mul_assoc, hRP, Matrix.one_mul]
    set D := um (frameΦ hF (g⁻¹ * x * g))
    have hDv : D *ᵥ Pi.single i 1 = D i i • Pi.single i 1 := by
      funext l
      rw [mulVec_single_one, Pi.smul_apply, smul_eq_mul]
      by_cases hli : l = i
      · subst hli; simp
      · rw [show D l i = 0 from hy l i hli]; simp [hli]
    simp only [f]
    calc mx x *ᵥ (mx g *ᵥ (R *ᵥ Pi.single i 1)) = (mx x * mx g * R) *ᵥ Pi.single i 1 := by
          simp only [mulVec_mulVec, Matrix.mul_assoc]
      _ = (mx g * R * D) *ᵥ Pi.single i 1 := by
          rw [e, Matrix.mul_assoc, e2, ← Matrix.mul_assoc]
      _ = mx g *ᵥ (R *ᵥ (D *ᵥ Pi.single i 1)) := by
          simp only [mulVec_mulVec, Matrix.mul_assoc]
      _ = D i i • (mx g *ᵥ (R *ᵥ Pi.single i 1)) := by
          rw [hDv, mulVec_smul, mulVec_smul]
  refine listed_of_weights hF hk hE hf heig fun hdist => ?_
  have hN : Subgroup.normalizer (E : Set (PSUJ K 2 k)) ≤
      Subgroup.normalizer (E : Set (PSUJ K 2 k)) := le_rfl
  have hform : ∀ i j, formJ K 2 k (f i) (f j) = if i = j then 1 else 0 := by
    intro i j
    simp only [f]
    rw [formJ_mulVec, formJ_frameR hF]
  refine Or.inr (Or.inr (Or.inl (le_conjS_M3E_of_frame hF f (fun i => by simp [hform])
    (fun i j hij => by simp [hform, hij]) fun n hn i => ?_)))
  exact permutes_of_weights hN hf heig hdist hn i

end CDCompact.HartleyCover
