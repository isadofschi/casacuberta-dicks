/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Final
import CFSG.Open.FusionDefs

/-!
# Hartley's cover theorem for `PSU₃(2^k)`: shared definitions

Shared by the files of `FiniteSimpleGroups/U3/HartleyCover/`.

* `Listed hF hk H`: the five-way disjunction of the cover statement `hartleyCover` (same argument
  conventions); `Listed.mono`.
* `GUJ K k`: the full unitary group of the antidiagonal form inside `GL₃ K` (any determinant);
  `conjSUJ A : SUJ ≃* SUJ` and `conjGU A : PSUJ ≃* PSUJ` (conjugation by `A ∈ GUJ`), with
  `conjSUJ_val`, `conjGU_proj`, `conjGU_of_mem_SUJ` (inner case).

The two parts consumed by (E): (N) `oddNormalizerListed` (`Odd/Main.lean`) and (H1)
`psu3NormalListed` (`H1/Main.lean`).
-/

open Subgroup (conjugateBy)
open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CDCompact.RankOne CDCompact.U3EvenConcrete
open scoped MatrixGroups

noncomputable section

namespace CDCompact.HartleyCover

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2) (hk : 2 ≤ k)

/-! ### `Listed` -/

/-- The five-way disjunction of `hartleyCover`: `H` lies in a conjugate of `M1E`, `M2E`, `M3E`
or `M5E`, or in an automorphic image of `M4E j` (and in a conjugate when `gcd(k/j, d) = 1`). -/
def Listed (H : Subgroup (PSUJ K 2 k)) : Prop :=
  (∃ g, H ≤ conjugateBy g (M1E K k)) ∨ (∃ g, H ≤ conjugateBy g (M2E K k)) ∨
    (∃ g, H ≤ conjugateBy g (M3E K k hF)) ∨ (∃ g, H ≤ conjugateBy g (M5E K k hF hk)) ∨
    ∃ j, IsU3SubIndex k j ∧ ∃ σ : PSUJ K 2 k ≃* PSUJ K 2 k, H.map σ.toMonoidHom ≤ M4E K k hF j ∧
      (Nat.gcd (k / j) (u3d (2 ^ k)) = 1 → ∃ g, H ≤ conjugateBy g (M4E K k hF j))

variable {hF hk} in
theorem Listed.mono {H H' : Subgroup (PSUJ K 2 k)} (h : H ≤ H') (hl : Listed hF hk H') :
    Listed hF hk H := by
  rcases hl with ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨g, hg⟩ | ⟨j, hj, σ, hσ, hc⟩
  · exact Or.inl ⟨g, h.trans hg⟩
  · exact Or.inr (Or.inl ⟨g, h.trans hg⟩)
  · exact Or.inr (Or.inr (Or.inl ⟨g, h.trans hg⟩))
  · exact Or.inr (Or.inr (Or.inr (Or.inl ⟨g, h.trans hg⟩)))
  · refine Or.inr (Or.inr (Or.inr (Or.inr ⟨j, hj, σ, (Subgroup.map_mono h).trans hσ, ?_⟩)))
    intro hd
    obtain ⟨g, hg⟩ := hc hd
    exact ⟨g, h.trans hg⟩

/-! ### `GU₃` and conjugation -/

variable (K k) in
/-- `GU₃(q)` for the antidiagonal form: `Āᵀ J A = J`, any determinant. -/
def GUJ : Subgroup (GL (Fin 3) K) where
  carrier := {A | conjTr (unitaryInvolution K 2 k) (A : Matrix (Fin 3) (Fin 3) K) * antidiag 3 *
    (A : Matrix (Fin 3) (Fin 3) K) = antidiag 3}
  mul_mem' {A B} hA hB := by
    simp only [Set.mem_ofPred_eq, Units.val_mul, conjTr_mul] at hA hB ⊢
    calc conjTr (unitaryInvolution K 2 k) (B : Matrix (Fin 3) (Fin 3) K) *
          conjTr (unitaryInvolution K 2 k) (A : Matrix (Fin 3) (Fin 3) K) * antidiag 3 *
          ((A : Matrix (Fin 3) (Fin 3) K) * (B : Matrix (Fin 3) (Fin 3) K))
        = conjTr (unitaryInvolution K 2 k) (B : Matrix (Fin 3) (Fin 3) K) *
          (conjTr (unitaryInvolution K 2 k) (A : Matrix (Fin 3) (Fin 3) K) * antidiag 3 *
            (A : Matrix (Fin 3) (Fin 3) K)) * (B : Matrix (Fin 3) (Fin 3) K) := by
          simp only [Matrix.mul_assoc]
      _ = antidiag 3 := by rw [hA, hB]
  one_mem' := by simp [conjTr_one]
  inv_mem' {A} hA := by
    simp only [Set.mem_ofPred_eq] at hA ⊢
    have hAB : (A : Matrix (Fin 3) (Fin 3) K) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) = 1 := by
      rw [← Units.val_mul, mul_inv_cancel, Units.val_one]
    have key : conjTr (unitaryInvolution K 2 k) ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) *
        (conjTr (unitaryInvolution K 2 k) (A : Matrix (Fin 3) (Fin 3) K) * antidiag 3 *
          (A : Matrix (Fin 3) (Fin 3) K)) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K) =
        conjTr (unitaryInvolution K 2 k) ((A : Matrix _ _ K) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K)) *
          antidiag 3 * ((A : Matrix _ _ K) * ((A⁻¹ : GL (Fin 3) K) : Matrix _ _ K)) := by
      rw [conjTr_mul]; simp only [Matrix.mul_assoc]
    rw [hA, hAB, conjTr_one, Matrix.one_mul, Matrix.mul_one] at key
    exact key

theorem mem_GUJ {A : GL (Fin 3) K} :
    A ∈ GUJ K k ↔ conjTr (unitaryInvolution K 2 k) (A : Matrix (Fin 3) (Fin 3) K) * antidiag 3 *
      (A : Matrix (Fin 3) (Fin 3) K) = antidiag 3 := Iff.rfl

theorem SUJ_le_GUJ : SUJ K 2 k ≤ GUJ K k := fun _ hx => hx.2

theorem conj_mem_SUJ {A : GL (Fin 3) K} (hA : A ∈ GUJ K k) {x : GL (Fin 3) K}
    (hx : x ∈ SUJ K 2 k) : A * x * A⁻¹ ∈ SUJ K 2 k := by
  have hAi : A⁻¹ ∈ GUJ K k := (GUJ K k).inv_mem hA
  refine ⟨?_, ?_⟩
  · simp only [Units.val_mul, det_mul, hx.1, mul_one]
    rw [mul_comm, ← det_mul, ← Units.val_mul, inv_mul_cancel, Units.val_one, det_one]
  · have h3 := (GUJ K k).mul_mem ((GUJ K k).mul_mem hA (SUJ_le_GUJ hx)) hAi
    exact h3

variable (k) in
/-- Conjugation by `A ∈ GU₃` on `SU₃`. -/
def conjSUJ (A : GUJ K k) : SUJ K 2 k ≃* SUJ K 2 k where
  toFun x := ⟨A * x * (A : GL (Fin 3) K)⁻¹, conj_mem_SUJ A.2 x.2⟩
  invFun x := ⟨(A : GL (Fin 3) K)⁻¹ * x * (A : GL (Fin 3) K), by
    simpa using conj_mem_SUJ ((GUJ K k).inv_mem A.2) x.2⟩
  left_inv x := Subtype.ext (by simp [mul_assoc])
  right_inv x := Subtype.ext (by simp [mul_assoc])
  map_mul' x y := Subtype.ext (by simp [mul_assoc])

@[simp] theorem conjSUJ_val (A : GUJ K k) (x : SUJ K 2 k) :
    ((conjSUJ k A x : SUJ K 2 k) : GL (Fin 3) K) = A * x * (A : GL (Fin 3) K)⁻¹ := rfl

theorem conjSUJ_map_center (A : GUJ K k) :
    (Subgroup.center (SUJ K 2 k)).map (conjSUJ k A : SUJ K 2 k →* SUJ K 2 k) =
      Subgroup.center (SUJ K 2 k) :=
  Subgroup.characteristic_iff_map_eq.mp inferInstance (conjSUJ k A)

variable (k) in
/-- Conjugation by `A ∈ GU₃` on `PSU₃`. -/
def conjGU (A : GUJ K k) : PSUJ K 2 k ≃* PSUJ K 2 k :=
  QuotientGroup.congr _ _ (conjSUJ k A) (conjSUJ_map_center A)

theorem conjGU_proj (A : GUJ K k) (x : SUJ K 2 k) :
    conjGU k A (proj K 2 k x) = proj K 2 k (conjSUJ k A x) :=
  QuotientGroup.congr_mk _ _ _ (conjSUJ_map_center A) x

/-- For `A ∈ SU₃`, `conjGU A` is inner. -/
theorem conjGU_of_mem_SUJ (x : SUJ K 2 k) :
    conjGU k ⟨x, SUJ_le_GUJ x.2⟩ = MulAut.conj (proj K 2 k x) := by
  ext y
  induction y using QuotientGroup.induction_on with
  | H y =>
    change conjGU k _ (proj K 2 k y) = proj K 2 k x * proj K 2 k y * (proj K 2 k x)⁻¹
    rw [conjGU_proj, ← map_inv, ← map_mul, ← map_mul]
    congr 1

theorem map_conjGU_proj (A : GUJ K k) (H : Subgroup (SUJ K 2 k)) :
    (H.map (proj K 2 k)).map (conjGU k A).toMonoidHom =
      (H.map (conjSUJ k A).toMonoidHom).map (proj K 2 k) := by
  rw [Subgroup.map_map, Subgroup.map_map]
  congr 1

end CDCompact.HartleyCover
