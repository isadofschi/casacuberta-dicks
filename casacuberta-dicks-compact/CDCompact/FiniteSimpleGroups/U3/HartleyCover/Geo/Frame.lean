/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.HartleyCover.Geo.Lines

/-!
# Orthogonal frames (G0.6 frames, G0.7)

`le_conjS_M3E_of_frame`: if `H̃` permutes the lines of an orthogonal frame `w₀, w₁, w₂` of `K³`
(`h(wᵢ, wᵢ) ≠ 0`, `h(wᵢ, wⱼ) = 0` for `i ≠ j`), then `H` lies in a conjugate of `M3E`.

Proof: normalize `uᵢ = lᵢ wᵢ` with `h(uᵢ, uᵢ) = 1`; `B = [u₀ u₁ u₂]` has `B* J B = 1`, so
`G = B · diag(δ⁻¹, 1, 1) · P` (`P = frameP`, `P* P = J`, `δ = det (B P)`) lies in `SUJ` and maps the
frame `R eᵢ` of `m3t` (`R = P⁻¹`) to multiples of the `uᵢ`; hence `G⁻¹ H̃ G ≤ m3t`.
-/

open Subgroup (conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)

local notation "σ" => unitaryInvolution K 2 k

/-- The matrix with columns `u 0, u 1, u 2`. -/
def colMat (u : Fin 3 → Fin 3 → K) : Matrix (Fin 3) (Fin 3) K := Matrix.of fun r c => u c r

omit [Finite K] [CharP K 2] in
theorem colMat_mulVec_single (u : Fin 3 → Fin 3 → K) (i : Fin 3) :
    colMat u *ᵥ Pi.single i 1 = u i := by
  funext l
  rw [mulVec_single_one]
  rfl

theorem gram_colMat {u : Fin 3 → Fin 3 → K}
    (hu : ∀ i j, formJ K 2 k (u i) (u j) = if i = j then 1 else 0) :
    conjTr σ (colMat u) * antidiag 3 * colMat u = 1 := by
  ext i j
  rw [SU3.gram_apply, Matrix.one_apply]
  have := hu i j
  rw [formJ_apply] at this
  simpa [colMat] using this

theorem det_conjTr (A : Matrix (Fin 3) (Fin 3) K) : (conjTr σ A).det = σ A.det := by
  rw [conjTr, det_transpose]
  exact ((σ : K →+* K).map_det A).symm

omit [Finite K] in
theorem det_antidiag3 : (antidiag 3 : Matrix (Fin 3) (Fin 3) K).det = 1 := by
  have : (antidiag 3 : Matrix (Fin 3) (Fin 3) K) = wMat := by
    ext i j; fin_cases i <;> fin_cases j <;> rfl
  rw [this, det_wMat]

theorem norm_det_of_gram {A : Matrix (Fin 3) (Fin 3) K}
    (h : conjTr σ A * antidiag 3 * A = antidiag 3) : σ A.det * A.det = 1 := by
  have := congrArg Matrix.det h
  rw [det_mul, det_mul, det_conjTr, det_antidiag3, mul_one] at this
  exact this

include hF in
theorem frameR_mul_P : frameR hF * (frameP hF : Matrix (Fin 3) (Fin 3) K) = 1 :=
  mul_eq_one_comm.mp (frameP_mul_R hF)

/-- `σ` on the diagonal entries `![δ⁻¹, 1, 1]`. -/
def dvec (δ : K) : Fin 3 → K := ![δ⁻¹, 1, 1]

theorem conjTr_diag_mul (δ : K) (hδ : σ δ * δ = 1) :
    conjTr σ (diagonal (dvec δ)) * diagonal (dvec δ) = 1 := by
  have key : (iterateFrobenius K 2 k δ)⁻¹ = δ := inv_eq_of_mul_eq_one_right hδ
  have hδ0 : δ ≠ 0 := by rintro rfl; simp at hδ
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [conjTr, dvec, Matrix.mul_apply, diagonal_apply] <;>
    (try (rw [key]; exact mul_inv_cancel₀ hδ0))

include hF in
/-- **G0.6 (frames)** An orthonormal frame `u` is the image of the frame of `m3t` under some
`g ∈ SUJ`, up to scalars: `g (R eᵢ) = dᵢ uᵢ`, `dᵢ ≠ 0`. -/
theorem exists_SUJ_frame {u : Fin 3 → Fin 3 → K}
    (hu : ∀ i j, formJ K 2 k (u i) (u j) = if i = j then 1 else 0) :
    ∃ g : SUJ K 2 k, ∃ d : Fin 3 → K, (∀ i, d i ≠ 0) ∧
      ∀ i, mx g *ᵥ (frameR hF *ᵥ Pi.single i 1) = d i • u i := by
  set B := colMat u
  set P : Matrix (Fin 3) (Fin 3) K := ((frameP hF : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K)
  have hB := gram_colMat hu
  have hP : conjTr σ P * P = antidiag 3 := frameP_gram hF
  have hG0 : conjTr σ (B * P) * antidiag 3 * (B * P) = antidiag 3 := by
    rw [conjTr_mul]
    calc conjTr σ P * conjTr σ B * antidiag 3 * (B * P)
        = conjTr σ P * (conjTr σ B * antidiag 3 * B) * P := by simp only [Matrix.mul_assoc]
      _ = antidiag 3 := by rw [hB, Matrix.mul_one, hP]
  set δ := (B * P).det
  have hδ := norm_det_of_gram hG0
  have hδ0 : δ ≠ 0 := by
    intro h
    simp only [show (B * P).det = 0 from h, mul_zero] at hδ
    exact zero_ne_one hδ
  set D := diagonal (dvec δ)
  set G := B * D * P
  have hgram : conjTr σ G * antidiag 3 * G = antidiag 3 := by
    simp only [G, conjTr_mul]
    calc conjTr σ P * (conjTr σ D * conjTr σ B) * antidiag 3 * (B * D * P)
        = conjTr σ P * (conjTr σ D * (conjTr σ B * antidiag 3 * B) * D) * P := by
          simp only [Matrix.mul_assoc]
      _ = antidiag 3 := by rw [hB, Matrix.mul_one, conjTr_diag_mul δ hδ, Matrix.mul_one, hP]
  have hdet : G.det = 1 := by
    simp only [G, det_mul, D, det_diagonal, Fin.prod_univ_three, dvec]
    have : δ = B.det * P.det := det_mul _ _
    simp only [Matrix.cons_val_zero, Matrix.cons_val_one, Matrix.cons_val_two, Matrix.head_cons,
      Matrix.tail_cons, mul_one]
    rw [mul_right_comm, ← this, mul_inv_cancel₀ hδ0]
  refine ⟨⟨Matrix.GeneralLinearGroup.mkOfDetNeZero G (by rw [hdet]; exact one_ne_zero),
    hdet, hgram⟩, dvec δ, ?_, fun i => ?_⟩
  · intro i; fin_cases i <;> simp [dvec, hδ0]
  · change G *ᵥ (frameR hF *ᵥ Pi.single i 1) = _
    rw [mulVec_mulVec]
    have : G * frameR hF = B * D := by
      simp only [G, Matrix.mul_assoc]
      rw [show P * frameR hF = 1 from frameP_mul_R hF, Matrix.mul_one]
    rw [this]
    funext l
    rw [mulVec_single_one, Pi.smul_apply, smul_eq_mul, Matrix.mul_diagonal]
    simp only [B, colMat, Matrix.of_apply]
    ring

include hF in
/-- **G0.7 (frames)** If `H̃` permutes the lines of an orthogonal frame, `H` lies in a conjugate of
`M3E`. -/
theorem le_conjS_M3E_of_frame {H : Subgroup (PSUJ K 2 k)} (w : Fin 3 → Fin 3 → K)
    (hnd : ∀ i, formJ K 2 k (w i) (w i) ≠ 0)
    (horth : ∀ i j, i ≠ j → formJ K 2 k (w i) (w j) = 0)
    (hH : ∀ x : SUJ K 2 k, proj K 2 k x ∈ H → ∀ i, ∃ j, ∃ c : K, mx x *ᵥ w i = c • w j) :
    ∃ g, H ≤ conjugateBy g (M3E K k hF) := by
  have hl : ∀ i, ∃ l : K, σ l * l = (formJ K 2 k (w i) (w i))⁻¹ := fun i =>
    CFSG.ClassicalGroups.Unitary.exists_norm_eq_of_fixed hF
      (by rw [map_inv₀, formJ_self_fixed _ hF]) (inv_ne_zero (hnd i))
  choose l hl using hl
  have hl0 : ∀ i, l i ≠ 0 := fun i h => by
    have := hl i
    rw [h, mul_zero] at this
    exact inv_ne_zero (hnd i) this.symm
  set u : Fin 3 → Fin 3 → K := fun i => l i • w i with hudef
  have hu : ∀ i j, formJ K 2 k (u i) (u j) = if i = j then 1 else 0 := by
    intro i j
    simp only [u, formJ_smul]
    split_ifs with h
    · subst h; rw [hl, inv_mul_cancel₀ (hnd i)]
    · rw [horth i j h, mul_zero]
  obtain ⟨g, d, hd0, hg⟩ := exists_SUJ_frame hF hu
  refine ⟨proj K 2 k g, le_conjS_of_conj g fun x hx => ?_⟩
  rw [mem_m3t, mem_mon]
  intro i
  obtain ⟨j, c, hc⟩ := hH x hx i
  refine ⟨j, fun m hm => ?_⟩
  have hxu : mx x *ᵥ (d i • u i) = (d i * l i * c * (l j)⁻¹) • u j := by
    simp only [u, mulVec_smul, hc, smul_smul]
    congr 1
    field_simp [hl0 j]
  have hginv : mx g⁻¹ *ᵥ u j = (d j)⁻¹ • (frameR hF *ᵥ Pi.single j 1) := by
    have h1 := congrArg (mx g⁻¹ *ᵥ ·) (hg j)
    rw [mulVec_mulVec, ← mx_mul, inv_mul_cancel, mx_one, one_mulVec, mulVec_smul] at h1
    rw [h1, smul_smul, inv_mul_cancel₀ (hd0 j), one_smul]
  have hcol : um (frameΦ hF (g⁻¹ * x * g)) *ᵥ Pi.single i 1 =
      (d i * l i * c * (l j)⁻¹ * (d j)⁻¹) • Pi.single j 1 := by
    rw [um_frameΦ, mx_mul, mx_mul]
    simp only [Matrix.mul_assoc, ← mulVec_mulVec]
    rw [hg i, hxu, mulVec_smul, hginv, mulVec_smul, mulVec_smul, smul_smul, mulVec_mulVec,
      frameP_mul_R hF, one_mulVec]
  have := congrFun hcol m
  rw [mulVec_single_one] at this
  rw [this]
  simp [hm]

end CDCompact.HartleyCover
