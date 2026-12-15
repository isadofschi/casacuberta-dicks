/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Basic
import CDCompact.FiniteSimpleGroups.PSL2.Basic

/-!
# `M2L ≅ SL₂(q) = PSL₂(q)` (characteristic `2`)

On the hyperbolic plane `⟨e₀, e₂⟩` the form has Gram matrix `!![0, 1; 1, 0]`, which is alternating in
characteristic `2`. Hence for `B` of determinant `1` both `Bᵀ J B = J` and `B̄ᵀ J B = J`, so the unitary
condition reads `B̄ = B`: `m2l ≅ SL₂(𝔽_q)` *literally* (`m2lEquiv`), where `𝔽_q` is the fixed field of
`σ`, identified with `GaloisField 2 k`.

* `embL φ hφ : SL(2, F) →* SUJ K 2 k`, `B ↦ !![φ B₀₀, 0, φ B₀₁; 0, 1, 0; φ B₁₀, 0, φ B₁₁]` for any
  `φ : F →+* K` with `σ ∘ φ = φ`; `m2lEquiv : m2l ≃* SL(2, F)` when `φ` is onto the fixed field;
* `card_m2l`: `|m2l| = q(q² - 1)`; `card_m2l_inf_borel`: `|m2l ∩ B| = q(q - 1)`;
* `m2l_inf_center`: `m2l ∩ Z = 1`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open scoped MatrixGroups

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

/-- In `m2l`, the four block entries are fixed by `σ`. -/
theorem m2l_σ_fixed {x : SUJ K 2 k} (hx : x ∈ m2l K k) :
    σ (mx x 0 0) = mx x 0 0 ∧ σ (mx x 0 2) = mx x 0 2 ∧ σ (mx x 2 0) = mx x 2 0 ∧
      σ (mx x 2 2) = mx x 2 2 := by
  obtain ⟨h01, h21, h11⟩ := hx
  have h10 := stabMid_entry10 h01 h21
  have h12 := stabMid_entry12 h01 h21
  have E00 := ue x 0 0
  have E02 := ue x 0 2
  have E20 := ue x 2 0
  have E22 := ue x 2 2
  have D := det_mx x
  rw [det_three] at D
  simp only [h01, h21, h11, h10, h12, map_zero, map_one, zero_mul, mul_zero, add_zero, zero_add,
    one_mul, mul_one, sub_zero, zero_sub, rev0, rev2] at E00 E02 E20 E22 D
  simp only [show ((0 : Fin 3) = 2) ↔ False by decide, show ((2 : Fin 3) = 0) ↔ False by decide,
    ite_false, ite_true] at E00 E02 E20 E22
  have h2 : (2 : K) = 0 := two_eq_zero'
  set a := mx x 0 0
  set b := mx x 0 2
  set c := mx x 2 0
  set d := mx x 2 2
  refine ⟨?_, ?_, ?_, ?_⟩
  · linear_combination σ a * D - a * E02 - b * E00 + (a * b * σ c + σ a + σ a * b * c - a) * h2
  · linear_combination σ b * D - b * E20 - a * E22 + (a * b * σ d + σ b + σ b * b * c - b) * h2
  · linear_combination σ c * D - c * E02 - d * E00 + (c * d * σ a + σ c + σ c * c * b - c) * h2
  · linear_combination σ d * D - d * E20 - c * E22 + (c * d * σ b + σ d + σ d * c * b - d) * h2

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]
  (φ : F →+* K) (hφ : ∀ x, unitaryInvolution K 2 k (φ x) = φ x)

/-- The block matrix of `B ∈ SL₂(F)`. -/
def embMat (B : SL(2, F)) : Matrix (Fin 3) (Fin 3) K :=
  !![φ (B 0 0), 0, φ (B 0 1); 0, 1, 0; φ (B 1 0), 0, φ (B 1 1)]

theorem det_embMat (B : SL(2, F)) : (embMat φ B).det = 1 := by
  have h := B.2
  rw [Matrix.det_fin_two] at h
  rw [embMat, Matrix.det_fin_three]
  simp only [Matrix.of_apply, Matrix.cons_val', Matrix.cons_val_zero, Matrix.cons_val_one,
    Matrix.cons_val_two, Matrix.empty_val', Matrix.cons_val_fin_one, Matrix.head_cons,
    Matrix.head_fin_const]
  have := congrArg φ h
  rw [map_sub, map_mul, map_mul, map_one] at this
  simp
  linear_combination this

include hφ in
theorem embMat_mem (B : SL(2, F)) :
    ∃ A : GL (Fin 3) K, (A : Matrix (Fin 3) (Fin 3) K) = embMat φ B ∧ A ∈ SUJ K 2 k := by
  refine ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero (embMat φ B) (by rw [det_embMat]; exact one_ne_zero),
    rfl, mem_SUJ_of _ (det_embMat φ B) fun i j => ?_⟩
  have h := B.2
  rw [Matrix.det_fin_two] at h
  have hd := congrArg φ h
  rw [map_sub, map_mul, map_mul, map_one] at hd
  have h2 : (2 : K) = 0 := two_eq_zero'
  have hφ' : ∀ x, iterateFrobenius K 2 k (φ x) = φ x := hφ
  simp only [Matrix.GeneralLinearGroup.val_mkOfDetNeZero, embMat]
  fin_cases i <;> fin_cases j <;> simp [hφ'] <;>
    first
    | linear_combination hd + (φ (B 0 1) * φ (B 1 0)) * h2
    | linear_combination (φ (B 0 0) * φ (B 1 0)) * h2
    | linear_combination (φ (B 0 1) * φ (B 1 1)) * h2

/-- `embMat φ B` as an element of `SUJ`. -/
def embGL (B : SL(2, F)) : GL (Fin 3) K :=
  Matrix.GeneralLinearGroup.mkOfDetNeZero (embMat φ B) (by rw [det_embMat]; exact one_ne_zero)

include hφ in
theorem embGL_mem (B : SL(2, F)) : embGL φ B ∈ SUJ K 2 k := by
  obtain ⟨A, hA, hmem⟩ := embMat_mem φ hφ B
  have : A = embGL φ B := Units.ext hA
  rwa [← this]

theorem embMat_mul (B C : SL(2, F)) : embMat φ (B * C) = embMat φ B * embMat φ C := by
  ext i j
  fin_cases i <;> fin_cases j <;>
    simp [embMat, Matrix.mul_apply, Fin.sum_univ_three, Fin.sum_univ_two,
      Matrix.SpecialLinearGroup.coe_mul]

/-- `SL₂(F) → SU₃(q)` on the hyperbolic plane `⟨e₀, e₂⟩`. -/
def embL : SL(2, F) →* m2l K k where
  toFun B := ⟨⟨embGL φ B, embGL_mem φ hφ B⟩, by simp [mem_m2l, mx, embGL, embMat]⟩
  map_one' := by
    apply Subtype.ext; apply Subtype.ext; apply Units.ext
    ext i j
    fin_cases i <;> fin_cases j <;> simp [embGL, embMat, Matrix.one_apply]
  map_mul' B C := by
    apply Subtype.ext; apply Subtype.ext; apply Units.ext
    exact embMat_mul φ B C

theorem mx_embL (B : SL(2, F)) : mx (embL φ hφ B : SUJ K 2 k) = embMat φ B := rfl

theorem embL_injective : Function.Injective (embL φ hφ) := by
  intro B C h
  have h' : embMat φ B = embMat φ C := by
    rw [← mx_embL φ hφ, ← mx_embL φ hφ, h]
  ext i j
  have e := congrFun (congrFun h' (![0, 2] i)) (![0, 2] j)
  fin_cases i <;> fin_cases j <;> exact φ.injective (by simpa [embMat] using e)

theorem embL_surjective (hs : ∀ y, unitaryInvolution K 2 k y = y → ∃ x, φ x = y) :
    Function.Surjective (embL φ hφ) := by
  rintro ⟨x, hx⟩
  obtain ⟨f0, f1, f2, f3⟩ := m2l_σ_fixed hx
  obtain ⟨a, ha⟩ := hs _ f0
  obtain ⟨b, hb⟩ := hs _ f1
  obtain ⟨c, hc⟩ := hs _ f2
  obtain ⟨d, hd⟩ := hs _ f3
  obtain ⟨h01, h21, h11⟩ := hx
  have h10 := stabMid_entry10 h01 h21
  have h12 := stabMid_entry12 h01 h21
  have D := det_mx x
  rw [det_three, h01, h21, h11, h10, h12] at D
  have hdet : a * d - b * c = 1 := by
    apply φ.injective
    rw [map_sub, map_mul, map_mul, map_one, ha, hb, hc, hd]
    linear_combination D
  set B : SL(2, F) := ⟨!![a, b; c, d], by rw [Matrix.det_fin_two_of]; exact hdet⟩ with hB
  refine ⟨B, ?_⟩
  apply Subtype.ext; apply mx_injective
  show embMat φ B = mx x
  ext i j
  fin_cases i <;> fin_cases j <;> simp [embMat, hB, ha, hb, hc, hd, h01, h21, h11, h10, h12]

/-- `m2l ≃* SL₂(F)` when `φ` maps onto the fixed field of `σ`. -/
def m2lEquiv (hs : ∀ y, unitaryInvolution K 2 k y = y → ∃ x, φ x = y) : SL(2, F) ≃* m2l K k :=
  MulEquiv.ofBijective (embL φ hφ) ⟨embL_injective φ hφ, embL_surjective φ hφ hs⟩

include hφ in
theorem card_m2l (hs : ∀ y, unitaryInvolution K 2 k y = y → ∃ x, φ x = y) :
    Nat.card (m2l K k) = Fintype.card F * (Fintype.card F ^ 2 - 1) := by
  rw [← Nat.card_congr (m2lEquiv φ hφ hs).toEquiv, PSL2.card_SL]

/-- The upper triangular elements of `SL₂(F)` are counted by `Fˣ × F`. -/
theorem card_SL_upper :
    Nat.card {B : SL(2, F) // B 1 0 = 0} = (Fintype.card F - 1) * Fintype.card F := by
  have e : {B : SL(2, F) // B 1 0 = 0} ≃ Fˣ × F :=
    { toFun := fun B => (Units.mk0 (B.1 0 0) (by
          intro h0
          have := B.1.2
          rw [Matrix.det_fin_two, h0, B.2] at this
          simp at this), B.1 0 1)
      invFun := fun ub => ⟨⟨!![(ub.1 : F), ub.2; 0, (ub.1 : F)⁻¹], by
          rw [Matrix.det_fin_two_of]; simp⟩, by simp⟩
      left_inv := fun B => by
        have hd := B.1.2
        rw [Matrix.det_fin_two, B.2, mul_zero, sub_zero] at hd
        apply Subtype.ext; apply Subtype.ext
        ext i j
        fin_cases i <;> fin_cases j <;> simp [B.2]
        exact (eq_inv_of_mul_eq_one_right hd).symm
      right_inv := fun ub => by ext <;> simp }
  rw [Nat.card_congr e, Nat.card_prod, Nat.card_eq_fintype_card, Nat.card_eq_fintype_card,
    Fintype.card_units]

include hφ in
theorem card_m2l_inf_borel (hs : ∀ y, unitaryInvolution K 2 k y = y → ∃ x, φ x = y) :
    Nat.card ↥(m2l K k ⊓ borel K 2 k) = (Fintype.card F - 1) * Fintype.card F := by
  rw [← card_SL_upper]
  symm
  refine Nat.card_congr
    { toFun := fun B => ⟨(embL φ hφ B.1 : SUJ K 2 k), (embL φ hφ B.1).2, by
          refine ⟨?_, ?_⟩ <;> simp [mx_embL, embMat, B.2]⟩
      invFun := fun x => ⟨(m2lEquiv φ hφ hs).symm ⟨x.1, x.2.1⟩, by
          set B := (m2lEquiv φ hφ hs).symm ⟨x.1, x.2.1⟩
          have h1 : embL φ hφ B = ⟨x.1, x.2.1⟩ := (m2lEquiv φ hφ hs).apply_symm_apply _
          have h2 : mx (embL φ hφ B : SUJ K 2 k) 2 0 = mx x.1 2 0 := by rw [h1]
          rw [mx_embL] at h2
          have h3 : mx x.1 2 0 = 0 := (Subgroup.mem_inf.mp x.2).2.2
          apply φ.injective
          rw [map_zero, ← h3, ← h2]
          simp [embMat]⟩
      left_inv := fun B => by
        apply Subtype.ext
        exact (m2lEquiv φ hφ hs).symm_apply_apply B.1
      right_inv := fun x => Subtype.ext (congrArg (fun y : m2l K k => (y : SUJ K 2 k))
        ((m2lEquiv φ hφ hs).apply_symm_apply ⟨x.1, x.2.1⟩)) }

/-! ### The fixed field of `σ` is `GaloisField 2 k` -/

section Concrete

noncomputable local instance instFintypeGF2 (n : ℕ) : Fintype (GaloisField 2 n) := Fintype.ofFinite _
noncomputable local instance instDecEqGF2 (n : ℕ) : DecidableEq (GaloisField 2 n) := Classical.decEq _

variable (hF : Nat.card K = (2 ^ k) ^ 2)

/-- `𝔽_q ≅ GaloisField 2 k`, `𝔽_q` the fixed field of `σ`. -/
def fixedEquiv : CFSG.LieType.Steinberg.fixedSubfield K 2 k ≃+* GaloisField 2 k := by
  classical
  have := Fintype.ofFinite (CFSG.LieType.Steinberg.fixedSubfield K 2 k)
  refine FiniteField.ringEquivOfCardEq ?_
  rw [← Nat.card_eq_fintype_card, ← Nat.card_eq_fintype_card,
    CFSG.LieType.Steinberg.card_fixedSubfield hF, GaloisField.card _ _ (by
      have := one_le_k hF; omega)]

/-- The embedding `GaloisField 2 k ↪ K` onto the fixed field of `σ`. -/
def phiF : GaloisField 2 k →+* K :=
  (CFSG.LieType.Steinberg.fixedSubfield K 2 k).subtype.comp (fixedEquiv hF).symm.toRingHom

theorem phiF_fixed (x : GaloisField 2 k) : unitaryInvolution K 2 k (phiF hF x) = phiF hF x :=
  CFSG.LieType.Steinberg.mem_fixedSubfield.mp ((fixedEquiv hF).symm x).2

theorem phiF_surj (y : K) (hy : unitaryInvolution K 2 k y = y) : ∃ x, phiF hF x = y :=
  ⟨fixedEquiv hF ⟨y, CFSG.LieType.Steinberg.mem_fixedSubfield.mpr hy⟩, by
    simp [phiF]⟩

/-- `SL₂(F) ≅ PSL₂(F)` in characteristic `2`. -/
def slEquivPSL (F : Type) [Field F] [Fintype F] [DecidableEq F] (h2 : ringChar F = 2) :
    SL(2, F) ≃* PSL(2, F) := by
  have hZ : Subgroup.center SL(2, F) = ⊥ := by
    rw [eq_bot_iff]
    intro A hA
    rcases PSL2.mem_center_SL_iff.mp hA with h | h
    · exact h ▸ Subgroup.one_mem _
    · rw [h, PSL2.neg_one_SL_eq_one_iff.mpr h2]; exact Subgroup.one_mem _
  exact (QuotientGroup.quotientBot.symm.trans (QuotientGroup.quotientMulEquivOfEq hZ.symm))

/-- **`M2L~ ≅ PSL₂(q)`**. -/
def m2lPSL : m2l K k ≃* PSL(2, GaloisField 2 k) :=
  (m2lEquiv (phiF hF) (phiF_fixed hF) (phiF_surj hF)).symm.trans
    (slEquivPSL _ (ringChar.eq (GaloisField 2 k) 2))

include hF in
theorem card_GF : Fintype.card (GaloisField 2 k) = 2 ^ k := by
  rw [← Nat.card_eq_fintype_card, GaloisField.card _ _ (by have := one_le_k hF; omega)]

include hF in
/-- `|M2L~| = q(q² - 1)`. -/
theorem card_m2l' : Nat.card (m2l K k) = 2 ^ k * ((2 ^ k) ^ 2 - 1) := by
  rw [card_m2l (phiF hF) (phiF_fixed hF) (phiF_surj hF), card_GF hF]

include hF in
/-- `|M2L~ ∩ B| = q(q - 1)`. -/
theorem card_m2l_inf_borel' : Nat.card ↥(m2l K k ⊓ borel K 2 k) = 2 ^ k * (2 ^ k - 1) := by
  rw [card_m2l_inf_borel (phiF hF) (phiF_fixed hF) (phiF_surj hF), card_GF hF, mul_comm]

end Concrete

end CDCompact.U3EvenConcrete
