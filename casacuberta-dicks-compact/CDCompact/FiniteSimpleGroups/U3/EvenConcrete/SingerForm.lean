/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Basic
import CFSG.ClassicalGroups.UnitaryFlag.WittBasis

/-!
# The Singer model: `𝔽_{q⁶}` as a hermitian space over `𝔽_{q²}`

`L / K` is an extension of degree `3` of finite fields of characteristic `2`, `|K| = q²`, `q = 2^k`,
so `|L| = q⁶`. On `L` the form `B(x, y) = Tr_{L/K}(x^{q³} y)` is `σ`-sesquilinear (`σ = x ↦ x^q` on
`K`), hermitian (`singerForm_isSymm`) and nondegenerate (`singerForm_separatingLeft`); it is
invariant under multiplication by `λ` with `λ^{q³+1} = 1` and under the `K`-Frobenius `x ↦ x^{q²}`.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3
open CFSG.LocalAnalysis.ComponentInitial

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}
variable (hF : Nat.card K = (2 ^ k) ^ 2)
variable {L : Type} [Field L] [Finite L] [CharP L 2] [Algebra K L] (hL : Module.finrank K L = 3)

/-- `q^a`. -/
abbrev pq (k a : ℕ) : ℕ := (2 ^ k) ^ a

include hF hL in
theorem card_L : Nat.card L = pq k 6 := by
  have := Fintype.ofFinite K
  have := Fintype.ofFinite L
  rw [Nat.card_eq_fintype_card, Module.card_eq_pow_finrank (K := K) (V := L), hL,
    ← Nat.card_eq_fintype_card, hF, ← pow_mul]

include hF hL in
theorem pow_pq_six (x : L) : x ^ pq k 6 = x := by
  have := Fintype.ofFinite L
  rw [← card_L hF hL, Nat.card_eq_fintype_card]
  exact FiniteField.pow_card x

include hF hL in
theorem pow_pq_add_six (x : L) (a : ℕ) : x ^ pq k (a + 6) = x ^ pq k a := by
  rw [pq, pow_add, mul_comm, pow_mul, ← pq, pow_pq_six hF hL]

theorem pow_pq_pow (x : L) (a b : ℕ) : (x ^ pq k a) ^ pq k b = x ^ pq k (a + b) := by
  rw [← pow_mul, pq, pq, pq, ← pow_add]

theorem pow_pq_add (x y : L) (a : ℕ) : (x + y) ^ pq k a = x ^ pq k a + y ^ pq k a := by
  rw [pq, ← pow_mul]
  exact add_pow_char_pow x y 2 (k * a)

theorem pow_pq_zero (x : L) : x ^ pq k 0 = x := by simp [pq]

include hF in
theorem algebraMap_pow_pq_two (c : K) : (algebraMap K L c) ^ pq k 2 = algebraMap K L c := by
  have := Fintype.ofFinite K
  rw [← map_pow, pq, ← hF, Nat.card_eq_fintype_card, FiniteField.pow_card]

include hF in
theorem algebraMap_pow_pq_three (c : K) :
    (algebraMap K L c) ^ pq k 3 = algebraMap K L (unitaryInvolution K 2 k c) := by
  rw [unitaryInvolution_apply, map_pow, show pq k 3 = pq k (2 + 1) from rfl, ← pow_pq_pow,
    algebraMap_pow_pq_two hF]
  simp [pq]

include hF hL in
/-- `Tr_{L/K}(z) = z + z^{q²} + z^{q⁴}`. -/
theorem trace_eq (z : L) : algebraMap K L (Algebra.trace K L z) =
    z + z ^ pq k 2 + z ^ pq k 4 := by
  rw [FiniteField.algebraMap_trace_eq_sum_pow, hL, hF]
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, pow_one, pq,
    ← pow_mul]
  ring_nf

/-- `x ↦ x^{q³}` as a ring hom. -/
def psiL : L →+* L :=
  iterateFrobenius L 2 (3 * k)

theorem psiL_apply (x : L) : psiL (L := L) (k := k) x = x ^ pq k 3 := by
  rw [psiL, iterateFrobenius_def, pq, ← pow_mul, mul_comm]

/-- The hermitian form `B(x, y) = Tr(x^{q³} y)`. -/
def singerForm (h : UnitaryFieldData 2 k K) : L →ₛₗ[h.bar] L →ₗ[K] K :=
  LinearMap.mk₂'ₛₗ h.bar (RingHom.id K) (fun x y => Algebra.trace K L (psiL (L := L) (k := k) x * y))
    (fun x x' y => by rw [map_add, add_mul, map_add])
    (fun c x y => by
      rw [Algebra.smul_def, RingHom.map_mul, psiL_apply (algebraMap K L c),
        algebraMap_pow_pq_three h.card_eq_sq,
        show unitaryInvolution K 2 k c = h.bar c by
          rw [unitaryInvolution_apply, UnitaryFieldData.bar_apply],
        mul_assoc, ← Algebra.smul_def, LinearMap.map_smul, smul_eq_mul]
      )
    (fun x y y' => by rw [mul_add, map_add])
    (fun c x y => by
      rw [Algebra.smul_def, mul_left_comm, ← Algebra.smul_def, LinearMap.map_smul]; rfl)

theorem singerForm_apply (h : UnitaryFieldData 2 k K) (x y : L) :
    singerForm h x y = Algebra.trace K L (x ^ pq k 3 * y) := by
  rw [← psiL_apply]; rfl


/-! ### Hermitian, nondegenerate, invariant -/

theorem algebraMap_bar (h : UnitaryFieldData 2 k K) (c : K) :
    algebraMap K L (h.bar c) = (algebraMap K L c) ^ pq k 1 := by
  rw [UnitaryFieldData.bar_apply, map_pow, pq, pow_one]

include hL in
theorem singerForm_isSymm (h : UnitaryFieldData 2 k K) : (singerForm (L := L) h).IsSymm := by
  have hF := h.card_eq_sq
  refine ⟨fun x y => ?_⟩
  apply (algebraMap K L).injective
  rw [algebraMap_bar, singerForm_apply, singerForm_apply, trace_eq hF hL, trace_eq hF hL,
    pow_pq_add, pow_pq_add]
  simp only [mul_pow, pow_pq_pow]
  have e1 : x ^ pq k (3 + 2 + 1) = x := by rw [show 3 + 2 + 1 = 0 + 6 by rfl, pow_pq_add_six hF hL, pow_pq_zero]
  have e2 : x ^ pq k (3 + 4 + 1) = x ^ pq k 2 := by rw [show 3 + 4 + 1 = 2 + 6 by rfl, pow_pq_add_six hF hL]
  have e3 : y ^ pq k (3 + 4) = y ^ pq k 1 := by rw [show 3 + 4 = 1 + 6 by rfl, pow_pq_add_six hF hL]
  have e4 : x ^ pq k (3 + 1) = x ^ pq k (0 + 4) := rfl
  have e5 : y ^ pq k (2 + 1) = y ^ pq k (3 + 0) := rfl
  have e6 : y ^ pq k (4 + 1) = y ^ pq k (3 + 2) := rfl
  rw [e1, e2, e3, e4, e5, e6]
  simp only [Nat.reduceAdd]
  ring

include hL in
theorem singerForm_separatingLeft (h : UnitaryFieldData 2 k K) :
    (singerForm (L := L) h).SeparatingLeft := by
  intro x hx
  by_contra hx0
  obtain ⟨z, hz⟩ := Algebra.trace_surjective (K := K) (L := L) 1
  have hx3 : x ^ pq k 3 ≠ 0 := pow_ne_zero _ hx0
  have := hx ((x ^ pq k 3)⁻¹ * z)
  rw [singerForm_apply, ← mul_assoc, mul_inv_cancel₀ hx3, one_mul, hz] at this
  exact one_ne_zero this

theorem singerForm_mul (h : UnitaryFieldData 2 k K) {l : L} (hl : l ^ (pq k 3 + 1) = 1)
    (x y : L) : singerForm h (l * x) (l * y) = singerForm h x y := by
  rw [singerForm_apply, singerForm_apply, mul_pow,
    show l ^ pq k 3 * x ^ pq k 3 * (l * y) = (l ^ (pq k 3 + 1)) * (x ^ pq k 3 * y) by ring, hl,
    one_mul]

include hL in
theorem singerForm_frob (h : UnitaryFieldData 2 k K) (x y : L) :
    singerForm h (x ^ pq k 2) (y ^ pq k 2) = singerForm h x y := by
  have hF := h.card_eq_sq
  have hz : (x ^ pq k 2) ^ pq k 3 * y ^ pq k 2 = (x ^ pq k 3 * y) ^ pq k 2 := by
    rw [mul_pow, pow_pq_pow, pow_pq_pow, Nat.add_comm]
  apply (algebraMap K L).injective
  rw [singerForm_apply, singerForm_apply, hz, trace_eq hF hL, trace_eq hF hL]
  set z := x ^ pq k 3 * y
  rw [pow_pq_pow, pow_pq_pow]
  have e : z ^ pq k (2 + 4) = z := by
    rw [show 2 + 4 = 0 + 6 by rfl, pow_pq_add_six hF hL, pow_pq_zero]
  rw [e]
  ring

/-! ### Coordinates: a Witt basis -/

open CFSG.ClassicalGroups.UnitaryFlag

/-- `Fin 3 ≃ HypIndex 1 1`, matching `antidiag 3` with `hypGram 1 1`. -/
def rJ : Fin 3 ≃ HypIndex 1 1 where
  toFun a := if a = 0 then .inl 0 else if a = 1 then .inr (.inl 0) else .inr (.inr 0)
  invFun
    | .inl _ => 0
    | .inr (.inl _) => 1
    | .inr (.inr _) => 2
  left_inv a := by fin_cases a <;> rfl
  right_inv x := by
    rcases x with i | i | i <;> fin_cases i <;> rfl

theorem hypGram_rJ (a b : Fin 3) :
    hypGram 1 1 K (rJ a) (rJ b) = (antidiag 3 : Matrix (Fin 3) (Fin 3) K) a b := by
  rw [hypGram_apply, antidiag_three_apply]
  fin_cases a <;> fin_cases b <;> simp [rJ, hypPartner]

include hL in
theorem exists_witt (h : UnitaryFieldData 2 k K) :
    ∃ w : Module.Basis (HypIndex 1 1) K L, ∀ x y, singerForm h (w x) (w y) = hypGram 1 1 K x y :=
  (hermitian_witt_basis h (singerForm_isSymm hL h) (singerForm_separatingLeft hL h) hL).1

include hL in
/-- Witt coordinates `L ≃ₗ[K] K³`. -/
def singerCoord (h : UnitaryFieldData 2 k K) : L ≃ₗ[K] (Fin 3 → K) :=
  (exists_witt hL h).choose.equivFun.trans (LinearEquiv.funCongrLeft K K rJ)

include hL in
theorem singerCoord_basis (h : UnitaryFieldData 2 k K) (i : HypIndex 1 1) :
    singerCoord hL h ((exists_witt hL h).choose i) = Pi.single (rJ.symm i) 1 := by
  ext a
  simp only [singerCoord, LinearEquiv.trans_apply, Module.Basis.equivFun_self,
    LinearEquiv.funCongrLeft_apply, LinearMap.funLeft_apply]
  by_cases ha : a = rJ.symm i
  · subst ha; simp
  · rw [Pi.single_eq_of_ne ha, if_neg]
    intro h'; apply ha; rw [h', Equiv.symm_apply_apply]

include hL in
/-- `B` in coordinates is the antidiagonal form. -/
theorem singerCoord_form (h : UnitaryFieldData 2 k K) (x y : L) :
    gramForm h (antidiag 3) (singerCoord hL h x) (singerCoord hL h y) = singerForm h x y := by
  set w := (exists_witt hL h).choose
  set e := singerCoord hL h
  let B' : L →ₛₗ[h.bar] L →ₗ[K] K := LinearMap.mk₂'ₛₗ h.bar (RingHom.id K)
    (fun x y => gramForm h (antidiag 3) (e x) (e y))
    (fun x x' y => by rw [map_add, map_add, LinearMap.add_apply])
    (fun c x y => by rw [map_smul, LinearMap.map_smulₛₗ₂])
    (fun x y y' => by rw [map_add, map_add])
    (fun c x y => by rw [map_smul, map_smul]; rfl)
  have hB : B' = singerForm h := by
    refine LinearMap.ext_basis w w fun i j => ?_
    show gramForm h (antidiag 3) (e (w i)) (e (w j)) = _
    rw [singerCoord_basis, singerCoord_basis, gramForm_single, (exists_witt hL h).choose_spec,
      ← hypGram_rJ, Equiv.apply_symm_apply, Equiv.apply_symm_apply]
  rw [← hB]; rfl

/-! ### Isometries of `(L, B)` as elements of `SUJ` -/

include hL in
/-- The matrix of a `K`-linear map in Witt coordinates. -/
def singerMat (h : UnitaryFieldData 2 k K) (T : L →ₗ[K] L) : Matrix (Fin 3) (Fin 3) K :=
  LinearMap.toMatrix' ((singerCoord hL h).toLinearMap ∘ₗ T ∘ₗ (singerCoord hL h).symm.toLinearMap)

include hL in
theorem singerMat_mulVec (h : UnitaryFieldData 2 k K) (T : L →ₗ[K] L) (v : Fin 3 → K) :
    singerMat hL h T *ᵥ v = singerCoord hL h (T ((singerCoord hL h).symm v)) := by
  rw [singerMat, LinearMap.toMatrix'_mulVec]; rfl

include hL in
theorem singerMat_comp (h : UnitaryFieldData 2 k K) (T U : L →ₗ[K] L) :
    singerMat hL h (T ∘ₗ U) = singerMat hL h T * singerMat hL h U := by
  rw [singerMat, singerMat, singerMat, ← LinearMap.toMatrix'_comp]
  congr 1
  ext v
  simp

include hL in
theorem singerMat_det (h : UnitaryFieldData 2 k K) (T : L →ₗ[K] L) :
    (singerMat hL h T).det = LinearMap.det T := by
  rw [singerMat, LinearMap.det_toMatrix', ← LinearMap.det_conj T (singerCoord hL h)]

include hL in
theorem singerMat_isometry (h : UnitaryFieldData 2 k K) (T : L →ₗ[K] L)
    (hT : ∀ x y, singerForm h (T x) (T y) = singerForm h x y) :
    conjTr (unitaryInvolution K 2 k) (singerMat hL h T) * antidiag 3 * singerMat hL h T =
      antidiag 3 := by
  have hiso : ∀ v w, gramForm h (antidiag 3) (singerMat hL h T *ᵥ v) (singerMat hL h T *ᵥ w) =
      gramForm h (antidiag 3) v w := fun v w => by
    rw [singerMat_mulVec, singerMat_mulVec, singerCoord_form, hT,
      ← singerCoord_form hL h, LinearEquiv.apply_symm_apply, LinearEquiv.apply_symm_apply]
  have := (gramForm_isometry_iff h _ _).1 hiso
  have hbar : (singerMat hL h T).map h.bar =
      (singerMat hL h T).map (unitaryInvolution K 2 k) := by
    ext a b
    simp [UnitaryFieldData.bar_apply, unitaryInvolution_apply, iterateFrobenius_def]
  rw [hbar] at this
  exact this

variable (K L) in
/-- `SU(L, B)`: `K`-linear isometries of determinant `1`. -/
def singerSU (h : UnitaryFieldData 2 k K) : Subgroup (Module.End K L)ˣ where
  carrier := {T | LinearMap.det (T : L →ₗ[K] L) = 1 ∧
    ∀ x y, singerForm h ((T : L →ₗ[K] L) x) ((T : L →ₗ[K] L) y) = singerForm h x y}
  mul_mem' {T U} hT hU := ⟨by rw [Units.val_mul, map_mul, hT.1, hU.1, one_mul],
    fun x y => by rw [Units.val_mul, Module.End.mul_apply, Module.End.mul_apply, hT.2, hU.2]⟩
  one_mem' := ⟨by simp, fun x y => rfl⟩
  inv_mem' {T} hT := ⟨by
      have := congrArg LinearMap.det (show ((T⁻¹ : (Module.End K L)ˣ) : L →ₗ[K] L) * T = 1 by
        rw [← Units.val_mul, inv_mul_cancel, Units.val_one])
      rw [map_mul, hT.1, mul_one, map_one] at this
      exact this,
    fun x y => by
      rw [← hT.2]
      congr 1 <;> rw [← Module.End.mul_apply, ← Units.val_mul, mul_inv_cancel, Units.val_one] <;> rfl⟩

include hL in
/-- `SU(L, B) → SUJ K 2 k` in Witt coordinates. -/
def singerHom (h : UnitaryFieldData 2 k K) : singerSU K L h →* SUJ K 2 k where
  toFun T := ⟨Matrix.GeneralLinearGroup.mkOfDetNeZero (singerMat hL h T.1)
      (by rw [singerMat_det, T.2.1]; exact one_ne_zero),
    ⟨by simp only [Matrix.GeneralLinearGroup.val_mkOfDetNeZero]; rw [singerMat_det, T.2.1],
      singerMat_isometry hL h _ T.2.2⟩⟩
  map_one' := by
    apply Subtype.ext; apply Units.ext
    simp only [Matrix.GeneralLinearGroup.val_mkOfDetNeZero, OneMemClass.coe_one, Units.val_one]
    have e1 : (singerCoord hL h).toLinearMap ∘ₗ (1 : Module.End K L) ∘ₗ
        (singerCoord hL h).symm.toLinearMap = LinearMap.id := by ext v; simp
    rw [singerMat, e1, LinearMap.toMatrix'_id]
  map_mul' T U := by
    apply Subtype.ext; apply Units.ext
    simp only [Matrix.GeneralLinearGroup.val_mkOfDetNeZero, Subgroup.coe_mul, Units.val_mul]
    exact singerMat_comp hL h _ _

include hL in
theorem mx_singerHom (h : UnitaryFieldData 2 k K) (T : singerSU K L h) :
    mx (singerHom hL h T) = singerMat hL h T.1 := rfl

include hL in
theorem singerHom_injective (h : UnitaryFieldData 2 k K) :
    Function.Injective (singerHom hL h) := by
  intro T U hTU
  have hm : singerMat hL h T.1 = singerMat hL h U.1 := by
    rw [← mx_singerHom, ← mx_singerHom, hTU]
  apply Subtype.ext; apply Units.ext
  apply LinearMap.ext; intro x
  have := congrArg (fun M => M *ᵥ singerCoord hL h x) hm
  simp only [singerMat_mulVec, LinearEquiv.symm_apply_apply] at this
  exact (singerCoord hL h).injective this

/-! ### Multiplications and the Frobenius -/

/-- Multiplication by `l` as a unit of `End_K(L)`. -/
def mulU (l : Lˣ) : (Module.End K L)ˣ := Units.map (Algebra.lmul K L).toRingHom.toMonoidHom l

theorem mulU_apply (l : Lˣ) (x : L) : ((mulU (K := K) l : Module.End K L) x) = (l : L) * x := rfl

theorem mulU_injective : Function.Injective (mulU (K := K) (L := L)) := by
  intro l l' h
  apply Units.ext
  have := congrArg (fun T : (Module.End K L)ˣ => (T : Module.End K L) 1) h
  simpa [mulU_apply] using this

/-- `q² − q + 1`. -/
abbrev nS (k : ℕ) : ℕ := pq k 2 - pq k 1 + 1

theorem nS_mul_succ : nS k * (pq k 1 + 1) = pq k 3 + 1 := by
  have h1 : pq k 1 ≤ pq k 2 := Nat.pow_le_pow_right (by positivity) (by norm_num)
  zify [h1]
  (try simp only [pq]); push_cast; ring

theorem nS_mul_succ' : nS k * (pq k 2 + pq k 1 + 1) = pq k 4 + pq k 2 + 1 := by
  have h1 : pq k 1 ≤ pq k 2 := Nat.pow_le_pow_right (by positivity) (by norm_num)
  zify [h1]
  (try simp only [pq]); push_cast; ring

include hF hL in
theorem algebraMap_norm (l : L) :
    algebraMap K L (Algebra.norm K l) = l ^ (pq k 4 + pq k 2 + 1) := by
  rw [FiniteField.algebraMap_norm_eq_pow_sum, hL, hF]
  congr 1
  simp only [Finset.sum_range_succ, Finset.sum_range_zero, zero_add, pow_zero, pow_one, pq,
    ← pow_mul]
  ring_nf

include hF hL in
theorem mulU_mem {l : Lˣ} (hl : l ∈ rootsOfUnity (nS k) L) (h : UnitaryFieldData 2 k K) :
    mulU l ∈ singerSU K L h := by
  rw [mem_rootsOfUnity'] at hl
  refine ⟨?_, fun x y => singerForm_mul h ?_ x y⟩
  · apply (algebraMap K L).injective
    show algebraMap K L (Algebra.norm K (l : L)) = _
    rw [algebraMap_norm hF hL, ← nS_mul_succ', pow_mul, hl, one_pow, map_one]
  · rw [← nS_mul_succ, pow_mul, hl, one_pow]

/-! ### The Frobenius `x ↦ x^{q²}` -/

/-- The `K`-Frobenius of `L`. -/
def frobL : L ≃ₐ[K] L :=
  letI := Fintype.ofFinite K
  FiniteField.frobeniusAlgEquivOfAlgebraic K L

include hF in
theorem frobL_apply (x : L) : frobL (K := K) x = x ^ pq k 2 := by
  letI := Fintype.ofFinite K
  show x ^ Fintype.card K = _
  rw [← Nat.card_eq_fintype_card, hF]

include hL in
theorem frobL_pow_three : frobL (K := K) (L := L) ^ 3 = 1 := by
  letI := Fintype.ofFinite K
  have h : orderOf (frobL (K := K) (L := L)) = 3 := by
    rw [← hL]; exact FiniteField.orderOf_frobeniusAlgEquivOfAlgebraic K L
  rw [← h]; exact pow_orderOf_eq_one _

include hL in
theorem frobL_ne_one : frobL (K := K) (L := L) ≠ 1 := by
  letI := Fintype.ofFinite K
  have h : orderOf (frobL (K := K) (L := L)) = 3 := by
    rw [← hL]; exact FiniteField.orderOf_frobeniusAlgEquivOfAlgebraic K L
  intro h1
  rw [h1, orderOf_one] at h
  norm_num at h

/-- The Frobenius as a unit of `End_K(L)`. -/
def frobU : (Module.End K L)ˣ :=
  ⟨(frobL (K := K) (L := L)).toLinearMap, (frobL (K := K) (L := L)).symm.toLinearMap,
    LinearMap.ext fun x => by simp, LinearMap.ext fun x => by simp⟩

theorem frobU_apply (x : L) : ((frobU (K := K) (L := L) : Module.End K L) x) = frobL (K := K) x := rfl

include hL in
theorem frobU_pow_three : frobU (K := K) (L := L) ^ 3 = 1 := by
  apply Units.ext; apply LinearMap.ext; intro x
  have h := congrArg (fun g : L ≃ₐ[K] L => g x) (frobL_pow_three hL)
  simp only [AlgEquiv.one_apply] at h
  rw [Units.val_pow_eq_pow_val, Module.End.pow_apply]
  simpa [frobU_apply, Function.iterate_succ, pow_succ, AlgEquiv.mul_apply] using h

/-- `det` of the Frobenius. -/
def frobDet : K := LinearMap.det (frobU (K := K) (L := L) : Module.End K L)

include hL in
theorem frobDet_cube : frobDet (K := K) (L := L) ^ 3 = 1 := by
  rw [frobDet, ← map_pow, ← Units.val_pow_eq_pow_val, frobU_pow_three hL, Units.val_one,
    map_one]

include hL in
theorem frobDet_norm (h : UnitaryFieldData 2 k K) :
    frobDet (K := K) (L := L) ^ (pq k 1 + 1) = 1 := by
  have hF := h.card_eq_sq
  set M := singerMat hL h (frobU (K := K) (L := L) : Module.End K L)
  have hiso : conjTr (unitaryInvolution K 2 k) M * antidiag 3 * M = antidiag 3 :=
    singerMat_isometry hL h _ (fun x y => by
      rw [frobU_apply, frobU_apply, frobL_apply hF, frobL_apply hF, singerForm_frob hL])
  have hdetσ : (M.map (unitaryInvolution K 2 k)).det = unitaryInvolution K 2 k M.det :=
    ((unitaryInvolution K 2 k).toRingHom.map_det M).symm
  have hd := congrArg Matrix.det hiso
  rw [Matrix.det_mul, Matrix.det_mul, conjTr, Matrix.det_transpose, hdetσ] at hd
  have hJ : (antidiag 3 : Matrix (Fin 3) (Fin 3) K).det ≠ 0 := det_antidiag_ne_zero 3
  have hM : M.det = frobDet (K := K) (L := L) := singerMat_det hL h _
  rw [hM] at hd
  have : (unitaryInvolution K 2 k) (frobDet (K := K) (L := L)) * frobDet (K := K) (L := L) = 1 := by
    apply mul_right_cancel₀ hJ
    linear_combination hd
  have e : frobDet (K := K) (L := L) ^ (pq k 1 + 1) =
      (unitaryInvolution K 2 k) (frobDet (K := K) (L := L)) * frobDet (K := K) (L := L) := by
    rw [unitaryInvolution_apply, pq, pow_one, pow_succ]
  rw [e]; exact this

/-! ### Norms of unitary scalars of `L` -/

theorem pq_le : pq k 1 ≤ pq k 2 := Nat.pow_le_pow_right (by positivity) (by norm_num)

theorem dvd_pq6 : pq k 3 + 1 ∣ pq k 6 - 1 := by
  refine ⟨pq k 3 - 1, ?_⟩
  have h1 : 1 ≤ pq k 3 := Nat.one_le_pow _ _ (by positivity)
  have h2 : 1 ≤ pq k 6 := Nat.one_le_pow _ _ (by positivity)
  zify [h1, h2]
  (try simp only [pq]); push_cast; ring

include hF hL in
theorem card_rootsOfUnity_L {n : ℕ} (hn : n ∣ pq k 3 + 1) : Nat.card (rootsOfUnity n L) = n := by
  have : rootsOfUnity n L = (powMonoidHom n : Lˣ →* Lˣ).ker := by
    ext u; simp [mem_rootsOfUnity]
  rw [this, IsCyclic.card_powMonoidHom_ker, Nat.card_units, card_L hF hL]
  exact Nat.gcd_eq_right (hn.trans dvd_pq6)

theorem pq_split : pq k 4 + pq k 2 + 1 = pq k 1 * (pq k 3 + 1) + nS k := by
  have h1 := pq_le (k := k)
  zify [h1]
  (try simp only [pq]); push_cast; ring

include hF hL in
/-- Every `d ∈ μ_{q+1}(K)` is the norm of some `β ∈ μ_{q³+1}(L)`. -/
theorem exists_norm_eq {d : K} (hd : d ^ (pq k 1 + 1) = 1) :
    ∃ b : Lˣ, b ^ (pq k 3 + 1) = 1 ∧ Algebra.norm K (b : L) = d := by
  set G₁ := rootsOfUnity (pq k 3 + 1) L
  let f : G₁ →* Kˣ := (Units.map (Algebra.norm K : L →* K)).comp G₁.subtype
  have hf : ∀ u : G₁, algebraMap K L ((f u : Kˣ) : K) = ((u : Lˣ) : L) ^ (pq k 4 + pq k 2 + 1) :=
    fun u => algebraMap_norm hF hL _
  have hu1 : ∀ u : G₁, ((u : Lˣ) : L) ^ (pq k 3 + 1) = 1 := fun u => (mem_rootsOfUnity' _ _).1 u.2
  have hrange : f.range ≤ rootsOfUnity (pq k 1 + 1) K := by
    rintro _ ⟨u, rfl⟩
    rw [mem_rootsOfUnity']
    apply (algebraMap K L).injective
    rw [map_pow, hf, ← pow_mul, map_one,
      show (pq k 4 + pq k 2 + 1) * (pq k 1 + 1) = (pq k 3 + 1) * (pq k 2 + pq k 1 + 1) by
        simp only [pq]; ring, pow_mul, hu1, one_pow]
  have hker : Nat.card f.ker = nS k := by
    rw [← card_rootsOfUnity_L hF hL (n := nS k) ⟨pq k 1 + 1, nS_mul_succ.symm⟩]
    refine Nat.card_congr
      { toFun := fun u => ⟨u.1.1, ?_⟩
        invFun := fun v => ⟨⟨v.1, ?_⟩, ?_⟩
        left_inv := fun u => rfl
        right_inv := fun v => rfl }
    · have h1 := hu1 u.1
      have h2 : ((u.1 : Lˣ) : L) ^ (pq k 4 + pq k 2 + 1) = 1 := by
        rw [← hf, (MonoidHom.mem_ker.1 u.2), Units.val_one, map_one]
      rw [mem_rootsOfUnity']
      rw [pq_split, pow_add, pow_mul', h1, one_pow, one_mul] at h2
      exact h2
    · show (v : Lˣ) ∈ rootsOfUnity (pq k 3 + 1) L
      have := (mem_rootsOfUnity' _ _).1 v.2
      rw [← Units.val_pow_eq_pow_val, ← Units.val_one] at this
      have hv := Units.ext this
      rw [mem_rootsOfUnity, ← nS_mul_succ, pow_mul, hv, one_pow]
    · rw [MonoidHom.mem_ker]
      apply Units.ext
      apply (algebraMap K L).injective
      rw [hf]
      simp only [Units.val_one, map_one]
      have := (mem_rootsOfUnity' _ _).1 v.2
      show ((v : Lˣ) : L) ^ (pq k 4 + pq k 2 + 1) = 1
      rw [← nS_mul_succ', pow_mul, this, one_pow]
  have hG : Nat.card G₁ = pq k 3 + 1 := card_rootsOfUnity_L hF hL dvd_rfl
  have hcard : Nat.card f.range = pq k 1 + 1 := by
    have h1 := Subgroup.card_eq_card_quotient_mul_card_subgroup f.ker
    rw [Nat.card_congr (QuotientGroup.quotientKerEquivRange f).toEquiv, hker, hG,
      ← nS_mul_succ, mul_comm] at h1
    exact (Nat.eq_of_mul_eq_mul_right (Nat.succ_pos _) h1).symm
  have htop : f.range = rootsOfUnity (pq k 1 + 1) K := by
    apply Subgroup.eq_of_le_of_card_ge hrange
    rw [hcard, show pq k 1 = 2 ^ k from pow_one _, card_rootsOfUnity hF]
  have hd0 : d ≠ 0 := by rintro rfl; simp at hd
  have hmem : Units.mk0 d hd0 ∈ f.range := by
    rw [htop, mem_rootsOfUnity]; exact Units.ext (by simpa using hd)
  obtain ⟨u, hu⟩ := hmem
  refine ⟨u.1, Units.ext (by rw [Units.val_pow_eq_pow_val, hu1, Units.val_one]), ?_⟩
  have := congrArg Units.val hu
  simpa [f] using this

/-! ### The Singer cycle and its normalizer in `SUJ` -/

theorem scalar_mem_center {x : SUJ K 2 k} {r : K} (hx : mx x = Matrix.scalar (Fin 3) r) :
    x ∈ Subgroup.center (SUJ K 2 k) := by
  rw [Subgroup.mem_center_iff]
  intro g
  apply mx_injective
  rw [mx_mul, mx_mul, hx, Matrix.scalar_apply]
  ext a b
  rw [Matrix.mul_diagonal, Matrix.diagonal_mul, mul_comm]

include hL in
theorem singerMat_smul_one (h : UnitaryFieldData 2 k K) (r : K) :
    singerMat hL h (r • (1 : Module.End K L)) = Matrix.scalar (Fin 3) r := by
  ext a b
  rw [singerMat, LinearMap.toMatrix'_apply]
  simp [Matrix.scalar_apply, Matrix.diagonal_apply, Pi.single_apply, eq_comm]

include hL in
/-- `μ_{q²−q+1}(L) → SU(L, B)`. -/
def muS (h : UnitaryFieldData 2 k K) : rootsOfUnity (nS k) L →* singerSU K L h where
  toFun l := ⟨mulU l.1, mulU_mem h.card_eq_sq hL l.2 h⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' a b := Subtype.ext (map_mul (Units.map (Algebra.lmul K L).toRingHom.toMonoidHom) a.1 b.1)

include hL in
/-- The twisted Frobenius `φ ∘ m_β` (`N(β) = det(φ)⁻¹`). -/
theorem exists_twisted_frob (h : UnitaryFieldData 2 k K) :
    ∃ b : Lˣ, b ^ (pq k 3 + 1) = 1 ∧ frobU (K := K) (L := L) * mulU b ∈ singerSU K L h ∧
      Algebra.norm K (b : L) = (frobDet (K := K) (L := L))⁻¹ := by
  have hF := h.card_eq_sq
  have hd := frobDet_norm hL h
  obtain ⟨b, hb, hnb⟩ := exists_norm_eq hF hL (d := (frobDet (K := K) (L := L))⁻¹)
    (by rw [inv_pow, hd, inv_one])
  have hb' : (b : L) ^ (pq k 3 + 1) = 1 := by
    rw [← Units.val_pow_eq_pow_val, hb, Units.val_one]
  refine ⟨b, hb, ⟨?_, fun x y => ?_⟩, hnb⟩
  · have hd0 : frobDet (K := K) (L := L) ≠ 0 := by
      intro h0; rw [h0] at hd; simp at hd
    rw [Units.val_mul, map_mul]
    show frobDet (K := K) (L := L) * Algebra.norm K (b : L) = 1
    rw [hnb, mul_inv_cancel₀ hd0]
  · simp only [Units.val_mul, Module.End.mul_apply, mulU_apply, frobU_apply, frobL_apply hF]
    rw [singerForm_frob hL, singerForm_mul h hb']

/-- `(φ ∘ m_β)` conjugates `m_l` to `m_{φ l}`. -/
theorem twisted_conj_mulU (b l : Lˣ) :
    (frobU (K := K) (L := L) * mulU b) * mulU l * (frobU (K := K) (L := L) * mulU b)⁻¹ =
      mulU (Units.map (frobL (K := K) (L := L)).toRingEquiv.toRingHom.toMonoidHom l) := by
  rw [mul_inv_eq_iff_eq_mul]
  apply Units.ext; apply LinearMap.ext; intro x
  simp only [Units.val_mul, Module.End.mul_apply, mulU_apply, frobU_apply, Units.coe_map]
  simp only [map_mul, MonoidHom.coe_coe, RingHom.coe_coe]
  show frobL (K := K) (b : L) * (frobL (K := K) (l : L) * frobL (K := K) x) =
    frobL (K := K) (l : L) * (frobL (K := K) (b : L) * frobL (K := K) x)
  ring

include hF hL in
theorem twisted_cube (b : Lˣ) :
    (((frobU (K := K) (L := L) * mulU b) ^ 3 : (Module.End K L)ˣ) : Module.End K L) =
      Algebra.norm K (b : L) • (1 : Module.End K L) := by
  have h3 : ∀ y : L, frobL (K := K) (frobL (K := K) (frobL (K := K) y)) = y := fun y => by
    have := congrArg (fun g : L ≃ₐ[K] L => g y) (frobL_pow_three (K := K) hL)
    simpa [pow_succ, AlgEquiv.mul_apply] using this
  have hn : algebraMap K L (Algebra.norm K (b : L)) =
      (b : L) * frobL (K := K) (b : L) * frobL (K := K) (frobL (K := K) (b : L)) := by
    rw [algebraMap_norm hF hL, frobL_apply hF, frobL_apply hF, pow_pq_pow,
      show pq k (2 + 2) = pq k 4 from rfl, pow_add, pow_add, pow_one]
    ring
  rw [Units.val_pow_eq_pow_val, pow_succ, pow_succ, pow_one]
  apply LinearMap.ext; intro x
  simp only [Module.End.mul_apply, Units.val_mul, mulU_apply, frobU_apply, LinearMap.smul_apply,
    Module.End.one_apply, Algebra.smul_def, map_mul, h3]
  show _ = (Algebra.norm K (b : L)) • x
  rw [Algebra.smul_def, hn]
  ring

include hL in
theorem mx_singerHom_scalar (h : UnitaryFieldData 2 k K) (T : singerSU K L h) {r : K}
    (hT : (T.1 : Module.End K L) = r • (1 : Module.End K L)) :
    mx (singerHom hL h T) = Matrix.scalar (Fin 3) r := by
  rw [mx_singerHom, hT, singerMat_smul_one]

include hL in
/-- **The Singer data** in `SUJ K 2 k`, from an extension `L / K` of degree `3`. -/
theorem exists_singer_L (h : UnitaryFieldData 2 k K) (hk : 2 ≤ k) :
    ∃ (S : Subgroup (SUJ K 2 k)) (c : SUJ K 2 k), IsCyclic S ∧ Nat.card S = nS k ∧
      Subgroup.center (SUJ K 2 k) ≤ S ∧ (∀ s ∈ S, c * s * c⁻¹ = s ^ pq k 2) ∧
      c ^ 3 ∈ Subgroup.center (SUJ K 2 k) ∧ c ∉ S := by
  have hF := h.card_eq_sq
  have hq : 2 ^ k ≠ 2 := by
    intro h2; have : 2 ^ 2 ≤ 2 ^ k := Nat.pow_le_pow_right (by norm_num) hk; omega
  set ρ := (singerHom hL h).comp (muS hL h)
  have hρinj : Function.Injective ρ :=
    (singerHom_injective hL h).comp (fun a b hab => Subtype.ext (mulU_injective
      (congrArg Subtype.val hab)))
  obtain ⟨b, hb, hmem, hnb⟩ := exists_twisted_frob hL h
  set T : singerSU K L h := ⟨_, hmem⟩
  refine ⟨ρ.range, singerHom hL h T, isCyclic_of_surjective ρ.rangeRestrict
    ρ.rangeRestrict_surjective, ?_, ?_, ?_, ?_, ?_⟩
  · rw [← Nat.card_congr (MonoidHom.ofInjective hρinj).toEquiv]
    exact card_rootsOfUnity_L hF hL ⟨pq k 1 + 1, nS_mul_succ.symm⟩
  · intro z hz
    obtain ⟨r, hr⟩ := (mem_center_iff hF hq).1 hz
    have hsc := (scalar_mem_SUJ_iff r).1 (hr ▸ z.2)
    have h2 : 2 ≤ pq k 1 := by
      rw [pq, pow_one]; exact le_trans (by norm_num) (Nat.pow_le_pow_right (by norm_num) hk)
    have e : nS k = (pq k 1 + 1) * (pq k 1 - 2) + 3 := by
      have h1 := pq_le (k := k)
      zify [h1, h2]; push_cast; ring
    have h3 : r ^ (pq k 1 + 1) = 1 := by rw [pq, pow_one]; exact hsc.2
    have hr' : r ^ nS k = 1 := by rw [e, pow_add, pow_mul, h3, hsc.1, one_pow, one_mul]
    set l : Lˣ := Units.map (algebraMap K L).toMonoidHom r
    have hl : l ∈ rootsOfUnity (nS k) L := by
      rw [mem_rootsOfUnity]
      show (Units.map (algebraMap K L).toMonoidHom r) ^ nS k = 1
      rw [← map_pow, hr', map_one]
    refine ⟨⟨l, hl⟩, mx_injective ?_⟩
    rw [MonoidHom.comp_apply, mx_singerHom_scalar hL h _ (r := (r : K))]
    · simp [mx, hr, Matrix.scalar_apply]
    · apply LinearMap.ext; intro x
      show (algebraMap K L (r : K)) * x = (r : K) • x
      exact (Algebra.smul_def (r : K) x).symm
  · rintro _ ⟨l, rfl⟩
    have key := twisted_conj_mulU (K := K) b l.1
    have hl' : Units.map (frobL (K := K) (L := L)).toRingEquiv.toRingHom.toMonoidHom l.1 =
        l.1 ^ pq k 2 := Units.ext (by
      simp only [Units.coe_map, MonoidHom.coe_coe, Units.val_pow_eq_pow_val]
      exact frobL_apply hF _)
    rw [hl'] at key
    have key' : T * muS hL h l * T⁻¹ = (muS hL h l) ^ pq k 2 := by
      apply Subtype.ext
      simp only [Subgroup.coe_mul, Subgroup.coe_inv, SubgroupClass.coe_pow]
      exact key.trans (map_pow _ _ _)
    show singerHom hL h T * singerHom hL h (muS hL h l) * (singerHom hL h T)⁻¹ =
      (singerHom hL h (muS hL h l)) ^ pq k 2
    rw [← MonoidHom.map_inv, ← MonoidHom.map_mul, ← MonoidHom.map_mul, key', MonoidHom.map_pow]
  · apply scalar_mem_center (r := Algebra.norm K (b : L))
    rw [← MonoidHom.map_pow, mx_singerHom]
    show singerMat hL h (((frobU * mulU b) ^ 3 : (Module.End K L)ˣ) : Module.End K L) = _
    rw [twisted_cube hF hL, singerMat_smul_one]
  · rintro ⟨l, hl⟩
    have h1 : T = muS hL h l := singerHom_injective hL h hl.symm
    have h2 := congrArg (fun T : singerSU K L h => ((T.1 : Module.End K L))) h1
    simp only [muS, MonoidHom.coe_mk, OneHom.coe_mk] at h2
    apply frobL_ne_one (K := K) hL
    ext x
    have hx := LinearMap.congr_fun h2 x
    have h1' := LinearMap.congr_fun h2 1
    simp only [T, Units.val_mul, Module.End.mul_apply, mulU_apply, frobU_apply, mul_one] at hx h1'
    rw [map_mul, h1'] at hx
    rw [AlgEquiv.one_apply]
    have hb0 : ((l : Lˣ) : L) ≠ 0 := Units.ne_zero _
    exact mul_left_cancel₀ hb0 hx

end CDCompact.U3EvenConcrete
