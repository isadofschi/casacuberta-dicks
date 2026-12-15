/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenConcrete.Basic

/-!
# Subfield subgroups `SU₃(2^j) ≤ SU₃(2^k)`, `k/j` odd

`fixF m = {x ∈ K | x^(2^m) = x}` (`|fixF m| = 2^m` for `m ∣ 2k`). For `j ∣ k` with `k/j` odd, the
involution `σ = (x ↦ x^(2^k))` restricts to `x ↦ x^(2^j)` on `F₀ = fixF (2j)`, so the antidiagonal
`SU₃(F₀)` embeds into `SUJ K 2 k` (`embSU`); its image `subSU j` is the set of elements with all
entries in `F₀` (`mem_subSU`), of order `|SU₃(2^j)|`, and contains the centre.
-/

open TauCeti Matrix CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits CDCompact.SU3

noncomputable section

namespace CDCompact.U3EvenConcrete

variable {K : Type} [Field K] [Finite K] [CharP K 2] {k : ℕ}

local notation "σ" => unitaryInvolution K 2 k

variable (K) in
/-- `{x | x^(2^m) = x}`. -/
def fixF (m : ℕ) : Subfield K := (iterateFrobenius K 2 m).eqLocusField (RingHom.id K)

theorem mem_fixF {m : ℕ} {x : K} : x ∈ fixF K m ↔ x ^ 2 ^ m = x := by
  show iterateFrobenius K 2 m x = x ↔ _
  rw [iterateFrobenius_def]

theorem pow_two_pow_mul_eq {m : ℕ} {x : K} (hx : x ^ 2 ^ m = x) (t : ℕ) : x ^ 2 ^ (m * t) = x := by
  induction t with
  | zero => simp
  | succ t ih => rw [Nat.mul_succ, pow_add, pow_mul, ih, hx]

theorem fixF_mono {m m' : ℕ} (h : m ∣ m') : fixF K m ≤ fixF K m' := by
  obtain ⟨t, rfl⟩ := h
  intro x hx
  rw [mem_fixF] at hx ⊢
  exact pow_two_pow_mul_eq hx t

variable (hF : Nat.card K = (2 ^ k) ^ 2)

include hF in
/-- `|fixF m| = 2^m` for `m ∣ 2k`. -/
theorem card_fixF {m : ℕ} (hm : m ∣ 2 * k) : Nat.card (fixF K m) = 2 ^ m := by
  classical
  have h1 : 1 ≤ 2 ^ m := Nat.one_le_two_pow
  set n := 2 ^ m - 1 with hn
  have hμ : Nat.card (rootsOfUnity n K) = n := by
    have : rootsOfUnity n K = (powMonoidHom n : Kˣ →* Kˣ).ker := by
      ext u; simp [mem_rootsOfUnity]
    rw [this, IsCyclic.card_powMonoidHom_ker, CFSG.ClassicalGroups.Unitary.card_units_of_card hF]
    apply Nat.gcd_eq_right
    obtain ⟨t, ht⟩ := hm
    have : (2 ^ k) ^ 2 = (2 ^ m) ^ t := by rw [← pow_mul, ← pow_mul, mul_comm k, ht]
    rw [this]
    simpa using Nat.sub_dvd_pow_sub_pow (2 ^ m) 1 t
  have e : Option (rootsOfUnity n K) ≃ fixF K m :=
    { toFun := fun u => match u with
        | none => 0
        | some u => ⟨(u : Kˣ), by
            rw [mem_fixF, show 2 ^ m = n + 1 by omega, pow_succ]
            have := (mem_rootsOfUnity' n (u : Kˣ)).1 u.2
            rw [this, one_mul]⟩
      invFun := fun x => if h : (x : K) = 0 then none else
        some ⟨Units.mk0 x h, by
          rw [mem_rootsOfUnity']
          have hx := mem_fixF.1 x.2
          rw [show 2 ^ m = n + 1 by omega, pow_succ] at hx
          simpa [h] using (mul_left_eq_self₀.1 hx)⟩
      left_inv := fun u => by
        rcases u with _ | u
        · simp
        · simp [u.1.ne_zero]
      right_inv := fun x => by
        by_cases h : (x : K) = 0
        · simp only [h, dif_pos]; exact Subtype.ext h.symm
        · simp only [h, dif_neg, not_false_eq_true]; rfl }
  rw [← Nat.card_congr e, Finite.card_option, hμ]
  omega

/-! ### `σ` on the subfield -/

include hF in
/-- `σ` restricted to `fixF (2j)` is `x ↦ x^(2^j)` when `k/j` is odd. -/
theorem σ_of_mem_fixF {j : ℕ} (hj : j ∣ k) (hodd : Odd (k / j)) {x : K} (hx : x ∈ fixF K (2 * j)) :
    σ x = x ^ 2 ^ j := by
  rw [σ_pow]
  obtain ⟨t, ht⟩ := hodd
  have hk : k = 2 * j * t + j := by
    obtain ⟨c, rfl⟩ := hj
    rcases Nat.eq_zero_or_pos j with h0 | hpos
    · subst h0; simp
    · rw [Nat.mul_div_cancel_left _ hpos] at ht; subst ht; ring
  rw [hk, pow_add, pow_mul, pow_two_pow_mul_eq (mem_fixF.1 hx)]

theorem σ_eq_self_of_mem_fixF {j : ℕ} (hj : j ∣ k) {x : K} (hx : x ∈ fixF K j) : σ x = x := by
  rw [σ_pow]
  obtain ⟨t, rfl⟩ := hj
  exact pow_two_pow_mul_eq (mem_fixF.1 hx) t

/-! ### The embedding `SU₃(F₀) ↪ SU₃(K)` -/

instance charP_fixF (m : ℕ) : CharP (fixF K m) 2 := Subfield.charP _ 2

variable {j : ℕ} (hj : j ∣ k) (hodd : Odd (k / j))

include hF hj in
theorem card_F0 : Nat.card (fixF K (2 * j)) = (2 ^ j) ^ 2 := by
  rw [card_fixF hF (Nat.mul_dvd_mul_left 2 hj), ← pow_mul, mul_comm]

include hF hj hodd in
theorem σ₀_coe (a : fixF K (2 * j)) :
    ((unitaryInvolution (fixF K (2 * j)) 2 j a : fixF K (2 * j)) : K) = σ (a : K) := by
  rw [unitaryInvolution_apply, σ_of_mem_fixF hF hj hodd a.2]
  rfl

include hF hj hodd in
/-- `SU₃(F₀) → SU₃(K)`. -/
def embSU : SUJ (fixF K (2 * j)) 2 j →* SUJ K 2 k where
  toFun A := ⟨Matrix.GeneralLinearGroup.map (fixF K (2 * j)).subtype A, by
    refine mem_SUJ_of _ ?_ fun a b => ?_
    · show ((mx A).map (fixF K (2 * j)).subtype).det = 1
      rw [← RingHom.mapMatrix_apply, ← RingHom.map_det, det_mx A, map_one]
    · have h := congrArg (fun c : fixF K (2 * j) => (c : K)) (unitary_entry A a b)
      simp only [Subfield.coe_add, Subfield.coe_mul, σ₀_coe hF hj hodd] at h
      show σ ((mx A 0 a : fixF K (2 * j)) : K) * ((mx A 2 b : fixF K (2 * j)) : K) +
        σ ((mx A 1 a : fixF K (2 * j)) : K) * ((mx A 1 b : fixF K (2 * j)) : K) +
        σ ((mx A 2 a : fixF K (2 * j)) : K) * ((mx A 0 b : fixF K (2 * j)) : K) = _
      rw [h]
      split_ifs <;> rfl⟩
  map_one' := Subtype.ext (map_one _)
  map_mul' A B := Subtype.ext (map_mul _ _ _)

theorem mx_embSU (A : SUJ (fixF K (2 * j)) 2 j) (a b : Fin 3) :
    mx (embSU hF hj hodd A) a b = ((mx A a b : fixF K (2 * j)) : K) := rfl

theorem embSU_injective : Function.Injective (embSU hF hj hodd) := by
  intro A B h
  apply mx_injective
  ext a b
  have := congrArg (fun x => mx x a b) h
  simp only [mx_embSU] at this
  exact this

variable (K) in
/-- `SU₃(2^j)`: the elements of `SUJ K 2 k` with entries in `F₀ = fixF (2j)`. -/
def subSU : Subgroup (SUJ K 2 k) := (embSU hF hj hodd).range

theorem mem_subSU {x : SUJ K 2 k} :
    x ∈ subSU K hF hj hodd ↔ ∀ a b, mx x a b ∈ fixF K (2 * j) := by
  constructor
  · rintro ⟨A, rfl⟩ a b
    rw [mx_embSU]; exact (mx A a b).2
  · intro h
    let B : Matrix (Fin 3) (Fin 3) (fixF K (2 * j)) := fun a b => ⟨mx x a b, h a b⟩
    have hB : B.map (fixF K (2 * j)).subtype = mx x := rfl
    have hdet : B.det = 1 := by
      apply (fixF K (2 * j)).subtype_injective
      rw [map_one, RingHom.map_det, RingHom.mapMatrix_apply, hB, det_mx]
    let A : GL (Fin 3) (fixF K (2 * j)) :=
      Matrix.GeneralLinearGroup.mkOfDetNeZero B (by rw [hdet]; exact one_ne_zero)
    have hA : A ∈ SUJ (fixF K (2 * j)) 2 j := by
      refine mem_SUJ_of _ hdet fun a b => ?_
      apply Subtype.ext
      simp only [Subfield.coe_add, Subfield.coe_mul, σ₀_coe hF hj hodd]
      show σ (mx x 0 a) * mx x 2 b + σ (mx x 1 a) * mx x 1 b + σ (mx x 2 a) * mx x 0 b = _
      rw [unitary_entry x a b]
      split_ifs <;> rfl
    exact ⟨⟨A, hA⟩, mx_injective (by ext a b; rfl)⟩

theorem card_subSU (hk1 : 1 ≤ j) :
    Nat.card (subSU K hF hj hodd) = (2 ^ j) ^ 3 * ((2 ^ j) ^ 2 - 1) * ((2 ^ j) ^ 3 + 1) := by
  rw [subSU, MonoidHom.range_eq_map, Subgroup.card_map_of_injective (embSU_injective hF hj hodd),
    Subgroup.card_top, card_SUJ (card_F0 hF hj)]

theorem center_le_subSU (hq : 2 ^ k ≠ 2) : Subgroup.center (SUJ K 2 k) ≤ subSU K hF hj hodd := by
  intro z hz
  obtain ⟨c, hc⟩ := (mem_center_iff hF hq).1 hz
  have hsc := (scalar_mem_SUJ_iff c).1 (hc ▸ z.2)
  have hc3 : (c : K) ^ 3 = 1 := by rw [← Units.val_pow_eq_pow_val, hsc.1, Units.val_one]
  have hcF : (c : K) ∈ fixF K (2 * j) := by
    rw [mem_fixF]
    obtain ⟨t, ht⟩ : 3 ∣ 2 ^ (2 * j) - 1 := by
      rw [pow_mul]; simpa using Nat.sub_dvd_pow_sub_pow 4 1 j
    have h1 : 1 ≤ 2 ^ (2 * j) := Nat.one_le_two_pow
    rw [show 2 ^ (2 * j) = 3 * t + 1 by omega, pow_succ, pow_mul, hc3, one_pow, one_mul]
  rw [mem_subSU]
  intro a b
  simp only [mx, hc, Matrix.GeneralLinearGroup.coe_scalar, Matrix.scalar_apply,
    Matrix.diagonal_apply]
  split_ifs
  · exact hcF
  · exact zero_mem _

end CDCompact.U3EvenConcrete
