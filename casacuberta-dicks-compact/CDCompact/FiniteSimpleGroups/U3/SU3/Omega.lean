/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.SU3.Borel
import CFSG.ClassicalGroups.Unitary.Transitivity

/-!
# `SU₃(q)`: the isotropic points `Ω`, `|Ω| = q³ + 1`

`formJ v w = Σ σ(vᵢ) w_{2-i}` is the antidiagonal hermitian form. `isoLines` is the set `Ω` of
isotropic lines `K ∙ v` (`v ≠ 0`, `formJ v v = 0`). `isoLine x = K ∙ (x e₀)` is the orbit map at
`⟨e₀⟩`; it is onto `Ω` (`isoLine_surjective`, transitivity transported from the vendored identity
model through a Witt matrix) and `isoLine x = isoLine y ↔ x⁻¹ y ∈ borel` (`isoLine_eq_iff`), so
`|Ω| = |SU₃(q) : B| = q³ + 1` (`card_isoLines`, `index_borel`).
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits

noncomputable section

namespace CDCompact.SU3

variable {K : Type} [Field K] [Finite K] {p f : ℕ} [Fact p.Prime] [CharP K p]

local notation "σ" => unitaryInvolution K p f

variable (K p f) in
/-- The antidiagonal hermitian form `Σ σ(vᵢ) w_{2-i}`. -/
def formJ (v w : Fin 3 → K) : K :=
  CFSG.ClassicalGroups.Unitary.herm σ v ((antidiag 3 : Matrix (Fin 3) (Fin 3) K) *ᵥ w)

theorem formJ_apply (v w : Fin 3 → K) :
    formJ K p f v w = σ (v 0) * w 2 + σ (v 1) * w 1 + σ (v 2) * w 0 := by
  simp only [formJ, CFSG.ClassicalGroups.Unitary.herm_def, Fin.sum_univ_three, mulVec,
    dotProduct, antidiag_three_apply]
  simp [Fin.rev]

/-- The first basis vector `e₀`. -/
abbrev e0 : Fin 3 → K := Pi.single 0 1

variable (K p f) in
/-- `Ω`: the isotropic lines. -/
def isoLines : Set (Submodule K (Fin 3 → K)) :=
  {L | ∃ v : Fin 3 → K, v ≠ 0 ∧ formJ K p f v v = 0 ∧ L = K ∙ v}

theorem col0_ne_zero (x : SUJ K p f) : mx x *ᵥ e0 ≠ 0 := by
  intro h
  have hdet := det_mx x
  have h0 : ∀ i, mx x i 0 = 0 := fun i => by
    have := congrFun h i
    simpa [mulVec, dotProduct, Pi.single_apply] using this
  rw [det_three, h0 0, h0 1, h0 2] at hdet
  simp at hdet

theorem formJ_col0 (x : SUJ K p f) : formJ K p f (mx x *ᵥ e0) (mx x *ᵥ e0) = 0 := by
  have h := unitary_entry x 0 0
  rw [formJ_apply]
  simp only [mulVec, dotProduct, Pi.single_apply, Fin.sum_univ_three]
  simp only [Fin.isValue, ite_true, mul_one, show ((1 : Fin 3) = 0) ↔ False by decide,
    show ((2 : Fin 3) = 0) ↔ False by decide, ite_false, mul_zero, add_zero]
  rw [h]; simp [Fin.rev]

/-- The orbit map `x ↦ x ⟨e₀⟩`. -/
def isoLine (x : SUJ K p f) : isoLines K p f :=
  ⟨K ∙ (mx x *ᵥ e0), _, col0_ne_zero x, formJ_col0 x, rfl⟩

theorem mx_mulVec_e0 (x : SUJ K p f) (i : Fin 3) : (mx x *ᵥ e0) i = mx x i 0 := by
  simp [mulVec, dotProduct, Pi.single_apply]

/-- The stabilizer of `⟨e₀⟩` is `borel`. -/
theorem isoLine_eq_iff (x y : SUJ K p f) : isoLine x = isoLine y ↔ x⁻¹ * y ∈ borel K p f := by
  rw [Subtype.ext_iff]
  simp only [isoLine]
  rw [Submodule.span_singleton_eq_span_singleton]
  constructor
  · rintro ⟨u, hu⟩
    -- `y e₀ = u x e₀`, so `x⁻¹ y e₀ = u e₀`
    have hcol : ∀ i, mx y i 0 = (u : K) * mx x i 0 := fun i => by
      have := congrFun hu i
      rw [Pi.smul_apply, mx_mulVec_e0, mx_mulVec_e0, Units.smul_def, smul_eq_mul] at this
      exact this.symm
    have key : ∀ i, mx (x⁻¹ * y) i 0 = (u : K) * mx (x⁻¹ * x) i 0 := fun i => by
      rw [mx_mul_apply, mx_mul_apply, hcol 0, hcol 1, hcol 2]; ring
    rw [inv_mul_cancel, mx_one] at key
    refine ⟨?_, ?_⟩
    · rw [key 1]; simp
    · rw [key 2]; simp
  · intro hb
    have hb' := hb
    set b := x⁻¹ * y
    have hy : y = x * b := by simp [b]
    have h00 := borel_ne00 hb.1 hb.2
    refine ⟨Units.mk0 _ h00, funext fun i => ?_⟩
    rw [Pi.smul_apply, mx_mulVec_e0, mx_mulVec_e0, Units.smul_def, smul_eq_mul, Units.val_mk0]
    have e : mx y i 0 = mx (x * b) i 0 := by rw [hy]
    rw [e, mx_mul_apply x b, hb.1, hb.2]
    ring

variable (hF : Nat.card K = (p ^ f) ^ 2)

include hF in
/-- `SU₃(q)` is transitive on `Ω`. -/
theorem isoLine_surjective : Function.Surjective (isoLine (K := K) (p := p) (f := f)) := by
  rintro ⟨L, v, hv0, hv, rfl⟩
  have hσ := CFSG.ClassicalGroups.Unitary.isUnitaryInvolution_unitaryInvolution hF
  obtain ⟨P, hP⟩ := exists_wittMatrix hF 3
  have hherm : ∀ w w' : Fin 3 → K, CFSG.ClassicalGroups.Unitary.herm σ
      ((P : Matrix (Fin 3) (Fin 3) K) *ᵥ w) ((P : Matrix (Fin 3) (Fin 3) K) *ᵥ w') =
        formJ K p f w w' := fun w w' => by
    rw [CFSG.ClassicalGroups.Unitary.herm_mulVec, hP]; rfl
  have hPinj : ∀ w : Fin 3 → K, (P : Matrix (Fin 3) (Fin 3) K) *ᵥ w = 0 → w = 0 := fun w hw => by
    have := congrArg (fun z => ((P⁻¹ : GL (Fin 3) K) : Matrix (Fin 3) (Fin 3) K) *ᵥ z) hw
    simpa [mulVec_mulVec, ← Units.val_mul] using this
  have ha0 : (P : Matrix (Fin 3) (Fin 3) K) *ᵥ e0 ≠ 0 := fun h => by
    have := hPinj _ h
    have := congrFun this 0
    simp at this
  have ha : CFSG.ClassicalGroups.Unitary.herm σ ((P : Matrix (Fin 3) (Fin 3) K) *ᵥ e0)
      ((P : Matrix (Fin 3) (Fin 3) K) *ᵥ e0) = 0 := by
    rw [hherm, formJ_apply]; simp
  obtain ⟨t, -, ht⟩ := CFSG.ClassicalGroups.Unitary.exists_mem_T_smul_eq_of_iso hσ le_rfl ha0 ha
    (fun h => hv0 (hPinj _ h)) (by rw [hherm]; exact hv)
  set x := (conjEquiv P hP).symm t
  have hx : (conjEquiv P hP x : GL (Fin 3) K) = P * x * P⁻¹ := coe_conjEquiv P hP x
  have hxt : conjEquiv P hP x = t := (conjEquiv P hP).apply_symm_apply t
  refine ⟨x, Subtype.ext ?_⟩
  simp only [isoLine]
  congr 1
  -- `x e₀ = P⁻¹ t P e₀ = P⁻¹ (P v) = v`
  rw [CFSG.ClassicalGroups.Unitary.smul_def, ← hxt, hx] at ht
  have e : (((P * x * P⁻¹ : GL (Fin 3) K)) : Matrix (Fin 3) (Fin 3) K) * (P : Matrix (Fin 3) (Fin 3) K) =
      (P : Matrix (Fin 3) (Fin 3) K) * mx x := by
    rw [← Units.val_mul, show P * (x : GL (Fin 3) K) * P⁻¹ * P = P * x by group, Units.val_mul]
  rw [mulVec_mulVec, e, ← mulVec_mulVec] at ht
  have h0 := hPinj (mx x *ᵥ e0 - v) (by rw [mulVec_sub, ht, sub_self])
  rw [sub_eq_zero.mp h0]

include hF in
/-- `|Ω| = |SU₃(q) : B|`. -/
theorem card_isoLines_eq_index : Nat.card (isoLines K p f) = (borel K p f).index := by
  rw [Subgroup.index]
  symm
  refine Nat.card_congr (Equiv.ofBijective
    (Quotient.lift (fun x => isoLine x) fun x y hxy => ?_) ⟨fun a b hab => ?_, fun L => ?_⟩)
  · exact (isoLine_eq_iff x y).2 (QuotientGroup.leftRel_apply.mp hxy)
  · induction a using QuotientGroup.induction_on
    induction b using QuotientGroup.induction_on
    exact QuotientGroup.eq.mpr ((isoLine_eq_iff _ _).1 hab)
  · obtain ⟨x, rfl⟩ := isoLine_surjective hF L
    exact ⟨QuotientGroup.mk x, rfl⟩

include hF in
theorem index_borel : (borel K p f).index = (p ^ f) ^ 3 + 1 := by
  have h := (borel K p f).card_mul_index
  rw [card_borel hF, card_SUJ hF] at h
  have hq : 1 < p ^ f := Nat.one_lt_pow (by
    rintro rfl; have := Finite.one_lt_card (α := K); rw [hF] at this; simp at this)
    (Fact.out : p.Prime).one_lt
  have hpos : 0 < (p ^ f) ^ 3 * ((p ^ f) ^ 2 - 1) := by
    have : 1 < (p ^ f) ^ 2 := one_lt_pow₀ hq (by norm_num)
    exact Nat.mul_pos (pow_pos (by omega) 3) (Nat.sub_pos_of_lt this)
  exact (Nat.eq_of_mul_eq_mul_left hpos h)

include hF in
/-- **`|Ω| = q³ + 1`**. -/
theorem card_isoLines : Nat.card (isoLines K p f) = (p ^ f) ^ 3 + 1 := by
  rw [card_isoLines_eq_index hF, index_borel hF]

end CDCompact.SU3
