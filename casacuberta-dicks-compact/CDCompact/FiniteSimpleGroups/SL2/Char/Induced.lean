/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.SL2.Char.Subgroups

/-!
# The induced characters `A = Ind_{ZU} λ` and `J = Ind_{N'} λ₁` on `SL₂(F)`

Setting (`Setup F`): `F` finite, `q = |F| ≡ 1 mod 4`, `ν` a non-square, `ι² = −1`, `ψ` a primitive
additive character, `p` the characteristic. `λ = zuChar ψ`, `λ₁ = lam1` (`Subgroups.lean`).

Values proved here:
* `A(1) = (q² − 1)/2`, `A(unip t) = ½ Σ_{a ∈ F^×} ψ(t a²)` for `t ≠ 0` (`k⁻¹ (unip t) k ∈ ZU` iff
  `k₁₀ = 0`, and then `k⁻¹ (unip t) k = unip (t k₁₁²)`), `A(−g) = −A(g)`, and `A(g) = 0` unless
  the order of `g` divides `2q`.
* `J(1) = q(q − 1)/2`, `J(−g) = −J(g)`; `J(t) = λ₁(t)` for `t ∈ T' ∖ {±1}` (**TI**: `k⁻¹ t k ∈ N'`
  forces `k ∈ N'`: comparing traces and determinants, `k` commutes or anticommutes with
  `M = !![0, ν; 1, 0]`); `J(y) = 0` for `y ∈ N' ∖ T'` (there is `j` with `j⁻¹ y j = y⁻¹`, namely
  `j = (α + β y) M` with `α² + β² = −ν⁻¹`, and `λ₁(x⁻¹) = −λ₁(x)` whenever `x² = −1`, so left
  multiplication by `j` changes the sign of every term of the induction sum).
-/

open Matrix CFSG CFSG.PSL2Table CFSG.TwoRankLowerBound.Helpers
open scoped MatrixGroups

namespace CDCompact.SL2Char

section Generic

variable {G : Type} [Group G] [Fintype G]

/-- Induction commutes with multiplication by a central element `z ∈ H` on which `φ` is
`c`-equivariant. -/
theorem inducedFunction_mul_central {H : Subgroup G} (φ : H → ℂ) {z : G}
    (hz : ∀ g, z * g = g * z) (hzH : z ∈ H) {c : ℂ}
    (hφ : ∀ (x : G) (hx : x ∈ H), φ ⟨z * x, H.mul_mem hzH hx⟩ = c * φ ⟨x, hx⟩) (g : G) :
    inducedFunction H φ (z * g) = c * inducedFunction H φ g := by
  classical
  unfold inducedFunction
  rw [mul_left_comm c]
  congr 1
  rw [Finset.mul_sum]
  apply Finset.sum_congr rfl
  intro k _
  have he : k⁻¹ * (z * g) * k = z * (k⁻¹ * g * k) := by
    have := hz k⁻¹
    calc k⁻¹ * (z * g) * k = (k⁻¹ * z) * g * k := by group
      _ = (z * k⁻¹) * g * k := by rw [this]
      _ = _ := by group
  by_cases hm : k⁻¹ * g * k ∈ H
  · have hm' : k⁻¹ * (z * g) * k ∈ H := by rw [he]; exact H.mul_mem hzH hm
    rw [dif_pos hm', dif_pos hm, ← hφ _ hm]
    congr 1
    exact Subtype.ext he
  · have hm' : k⁻¹ * (z * g) * k ∉ H := by
      rw [he]
      intro h
      apply hm
      simpa using H.mul_mem (H.inv_mem hzH) h
    rw [dif_neg hm', dif_neg hm, mul_zero]

end Generic

variable {F : Type} [Field F] [Fintype F] [DecidableEq F]

theorem inducedFunction_neg {H : Subgroup SL(2, F)} (φ : H → ℂ) (hH : (-1 : SL(2, F)) ∈ H)
    (hφ : ∀ (x : SL(2, F)) (hx : x ∈ H) (hx' : -x ∈ H), φ ⟨-x, hx'⟩ = -φ ⟨x, hx⟩)
    (g : SL(2, F)) : inducedFunction H φ (-g) = -inducedFunction H φ g := by
  have h := inducedFunction_mul_central φ (z := -1) (fun g => by rw [neg_one_mul, mul_neg_one])
    hH (c := -1) (fun x hx => by
      have hx' : -x ∈ H := by simpa [neg_one_mul] using H.mul_mem hH hx
      rw [neg_one_mul (φ _), ← hφ x hx hx']
      congr 1
      exact Subtype.ext (neg_one_mul x)) g
  rw [neg_one_mul] at h
  rw [h, neg_one_mul]

/-- The data fixed throughout. -/
structure Setup (F : Type) [Field F] [Fintype F] where
  hF : ringChar F ≠ 2
  h4 : Fintype.card F % 4 = 1
  ν : F
  hν : ¬ IsSquare ν
  ι : F
  hι : ι * ι = -1
  ψ : AddChar F ℂ
  hψ : ψ.IsPrimitive
  p : ℕ
  hp : p.Prime
  hpF : (p : F) = 0
  hpq : p ∣ Fintype.card F

namespace Setup

variable (S : Setup F)
include S

theorem h2 : (2 : F) ≠ 0 := Ring.two_ne_zero S.hF

theorem hν0 : S.ν ≠ 0 := ne_zero_of_not_isSquare S.hν

theorem hm1 : IsSquare (-1 : F) := ⟨S.ι, S.hι.symm⟩

theorem hq_odd : Fintype.card F % 2 = 1 := FiniteField.odd_card_of_char_ne_two S.hF

theorem hq5 : 5 ≤ Fintype.card F := by
  have h1 := Fintype.one_lt_card (α := F)
  have := S.h4
  rcases (show Fintype.card F = 1 ∨ 5 ≤ Fintype.card F by omega) with h | h
  · omega
  · exact h

theorem cop_add (d : ℕ) (hd1 : d ∣ Fintype.card F + 1) (hd2 : d ∣ 2 * Fintype.card F) : d ∣ 2 := by
  have := Nat.dvd_sub (dvd_mul_of_dvd_right hd1 2) hd2
  rwa [show 2 * (Fintype.card F + 1) - 2 * Fintype.card F = 2 by omega] at this

theorem cop_sub (d : ℕ) (hd1 : d ∣ Fintype.card F - 1) (hd2 : d ∣ 2 * Fintype.card F) : d ∣ 2 := by
  have h1 : 1 ≤ Fintype.card F := Fintype.card_pos
  have := Nat.dvd_sub hd2 (dvd_mul_of_dvd_right hd1 2)
  rwa [show 2 * Fintype.card F - 2 * (Fintype.card F - 1) = 2 by omega] at this

theorem cop_sub_add (d : ℕ) (hd1 : d ∣ Fintype.card F - 1) (hd2 : d ∣ Fintype.card F + 1) :
    d ∣ 2 := by
  have h1 : 1 ≤ Fintype.card F := Fintype.card_pos
  have := Nat.dvd_sub hd2 hd1
  rwa [show Fintype.card F + 1 - (Fintype.card F - 1) = 2 by omega] at this

theorem cop_four (d : ℕ) (hd1 : d ∣ 4) (hd2 : d ∣ 2 * Fintype.card F) : d ∣ 2 := by
  have hq := S.hq_odd
  have h := Nat.dvd_gcd hd1 hd2
  have : Nat.gcd 4 (2 * Fintype.card F) = 2 := by
    rw [show (4 : ℕ) = 2 * 2 by norm_num, Nat.gcd_mul_left]
    have : Nat.gcd 2 (Fintype.card F) = 1 :=
      (Nat.coprime_two_left.mpr (Nat.odd_iff.mpr hq))
    rw [this]
  rwa [this] at h

theorem cop_p (d : ℕ) (hd1 : d ∣ 2 * S.p) (hd2 : d ∣ 2 * (Fintype.card F + 1)) : d ∣ 2 := by
  have hc : Nat.Coprime S.p (Fintype.card F + 1) := by
    rw [Nat.Prime.coprime_iff_not_dvd S.hp]
    intro h
    have := Nat.dvd_sub h S.hpq
    rw [show Fintype.card F + 1 - Fintype.card F = 1 by omega] at this
    exact S.hp.one_lt.ne' (Nat.dvd_one.mp this)
  have h := Nat.dvd_gcd hd1 hd2
  rwa [Nat.gcd_mul_left, hc, mul_one] at h

theorem cop_p' (d : ℕ) (hd1 : d ∣ 2 * S.p) (hd2 : d ∣ Fintype.card F + 1) : d ∣ 2 :=
  S.cop_p d hd1 (dvd_mul_of_dvd_right hd2 2)

end Setup

/-! ### Elementary facts on `SL₂` -/

theorem eq_one_or_neg_one_of_orderOf_dvd_two (h2 : (2 : F) ≠ 0) {g : SL(2, F)}
    (h : orderOf g ∣ 2) : g = 1 ∨ g = -1 :=
  SL2DataProof.SL2_eq_one_or_neg_one_of_mul_self h2 g (by
    rw [← sq]; exact orderOf_dvd_iff_pow_eq_one.mp h)

theorem orderOf_neg_one_SL (h2 : (2 : F) ≠ 0) : orderOf (-1 : SL(2, F)) = 2 :=
  orderOf_eq_prime (by rw [sq]; simp) (neg_one_ne_one_SL h2)

theorem unip_pow (t : F) (n : ℕ) : unip t ^ n = unip ((n : F) * t) := by
  induction n with
  | zero => simp [unip_zero]
  | succ n ih => rw [pow_succ, ih, ← unip_add]; push_cast; ring_nf

theorem pow_two_p_unip (S : Setup F) (t : F) : unip t ^ (2 * S.p) = 1 ∧
    (-unip t) ^ (2 * S.p) = 1 := by
  have h1 : unip t ^ S.p = 1 := by rw [unip_pow, S.hpF, zero_mul, unip_zero]
  refine ⟨by rw [mul_comm, pow_mul, h1, one_pow], ?_⟩
  rw [pow_mul, neg_sq, ← pow_mul, mul_comm, pow_mul, h1, one_pow]

theorem unip_ne_pm_one {t : F} (ht : t ≠ 0) : unip t ≠ 1 ∧ unip t ≠ -1 ∧ -unip t ≠ 1 ∧
    -unip t ≠ -1 := by
  have e : ∀ A : SL(2, F), A = 1 ∨ A = -1 → (A : Matrix (Fin 2) (Fin 2) F) 0 1 = 0 := by
    rintro A (rfl | rfl) <;> simp [neg_apply_SL]
  refine ⟨fun h => ht ?_, fun h => ht ?_, fun h => ht ?_, fun h => ht ?_⟩
  · simpa using e _ (Or.inl h)
  · simpa using e _ (Or.inr h)
  · simpa [neg_apply_SL] using e _ (Or.inl h)
  · simpa [neg_apply_SL] using e _ (Or.inr h)

/-- Conjugation preserves the trace. -/
theorem trace_conj_SL (k g : SL(2, F)) :
    ((k⁻¹ * g * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 +
        ((k⁻¹ * g * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 1 1 =
      (g : Matrix (Fin 2) (Fin 2) F) 0 0 + (g : Matrix (Fin 2) (Fin 2) F) 1 1 := by
  have h : Matrix.trace ((k⁻¹ * g * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) =
      Matrix.trace (g : Matrix (Fin 2) (Fin 2) F) := by
    rw [Matrix.SpecialLinearGroup.coe_mul, Matrix.SpecialLinearGroup.coe_mul,
      Matrix.trace_mul_cycle, ← Matrix.SpecialLinearGroup.coe_mul,
      ← Matrix.SpecialLinearGroup.coe_mul, mul_inv_cancel, one_mul]
  simpa [Matrix.trace_fin_two] using h

/-! ### `A = Ind_{ZU} λ` -/

/-- `S(t) = Σ_{a ∈ F^×} ψ(t a²)`. -/
noncomputable def quadSum (ψ : AddChar F ℂ) (t : F) : ℂ := ∑ a : Fˣ, ψ (t * (a : F) ^ 2)

/-- `A = Ind_{ZU}^G λ`. -/
noncomputable def indA (S : Setup F) : SL(2, F) → ℂ :=
  inducedFunction (zuSL F) (fun x => zuChar S.h2 S.ψ x)

theorem indA_mem_blocksVChar (S : Setup F) : indA S ∈ BlocksVChar SL(2, F) :=
  inducedFunction_mem_blocksVChar _ (AddSubgroup.subset_closure
    (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (zuChar S.h2 S.ψ)))

theorem indA_one (S : Setup F) :
    indA S 1 = ((Fintype.card F : ℂ) ^ 2 - 1) / 2 := by
  unfold indA
  rw [inducedFunction_apply_one, PSL2Table.card_SL, card_zuSL S.h2, Nat.card_eq_fintype_card,
    map_one]
  have hq : (Fintype.card F : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hle : 1 ≤ Fintype.card F ^ 2 := Nat.one_le_pow _ _ Fintype.card_pos
  rw [Nat.cast_mul, Nat.cast_sub hle, Nat.cast_mul]
  push_cast
  field_simp

theorem indA_neg (S : Setup F) (g : SL(2, F)) : indA S (-g) = -indA S g :=
  inducedFunction_neg _ neg_one_mem_zuSL (fun x hx hx' => zuChar_neg S.h2 S.ψ x hx hx') g

theorem indA_eq_zero (S : Setup F) {g : SL(2, F)} (hg : ¬ orderOf g ∣ 2 * Fintype.card F) :
    indA S g = 0 := by
  apply inducedFunction_apply_eq_zero
  intro k hk
  apply hg
  have := Subgroup.orderOf_dvd_natCard (zuSL F) hk
  rwa [EvenChar.orderOf_conj', card_zuSL S.h2, Nat.card_eq_fintype_card] at this

/-- **`A(unip t) = ½ S(t)`** for `t ≠ 0`. -/
theorem indA_unip (S : Setup F) {t : F} (ht : t ≠ 0) : indA S (unip t) = quadSum S.ψ t / 2 := by
  classical
  have hpt : ∀ k : SL(2, F),
      (if hmem : k⁻¹ * unip t * k ∈ zuSL F then zuChar S.h2 S.ψ ⟨k⁻¹ * unip t * k, hmem⟩ else 0) =
        if (k : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 then
          S.ψ (t * (k : Matrix (Fin 2) (Fin 2) F) 1 1 ^ 2) else 0 := by
    intro k
    obtain ⟨e10, e01, e00, e11⟩ := EvenChar.conj_unipSL_entries (unip_mem_unipSL t) k
    simp only [coe_unip, of_apply, cons_val', cons_val_zero, cons_val_one, empty_val',
      cons_val_fin_one, head_cons] at e10 e01 e00 e11
    by_cases hk : (k : Matrix (Fin 2) (Fin 2) F) 1 0 = 0
    · have h00 : ((k⁻¹ * unip t * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 = 1 := by
        rw [e00, hk]; ring
      have hmem : k⁻¹ * unip t * k ∈ zuSL F :=
        ⟨by rw [e10, hk]; ring, by rw [e11, h00, hk]; ring⟩
      rw [dif_pos hmem, if_pos hk, zuChar_apply]
      simp only
      rw [h00, e01, sgn_one, one_mul, one_mul]
    · have hmem : k⁻¹ * unip t * k ∉ zuSL F := by
        rintro ⟨h10, -⟩
        rw [e10] at h10
        have : t * (k : Matrix (Fin 2) (Fin 2) F) 1 0 ^ 2 = 0 := by linear_combination -h10
        rcases mul_eq_zero.mp this with h | h
        · exact ht h
        · exact hk (pow_eq_zero_iff two_ne_zero |>.mp h)
      rw [dif_neg hmem, if_neg hk]
  unfold indA inducedFunction
  rw [Finset.sum_congr rfl (fun k _ => hpt k), ← Finset.sum_filter]
  have hre : ∑ k ∈ Finset.univ.filter (fun k : SL(2, F) => (k : Matrix (Fin 2) (Fin 2) F) 1 0 = 0),
      S.ψ (t * (k : Matrix (Fin 2) (Fin 2) F) 1 1 ^ 2) =
      ∑ x : Fˣ × F, S.ψ (t * (x.1 : F) ^ 2) := by
    symm
    refine Finset.sum_nbij' (fun x : Fˣ × F => borelElem x.1⁻¹ x.2)
      (fun k => (if h : (k : Matrix (Fin 2) (Fin 2) F) 1 1 = 0 then 1 else Units.mk0 _ h,
        (k : Matrix (Fin 2) (Fin 2) F) 0 1)) ?_ ?_ ?_ ?_ ?_
    · intro x _; simp
    · intro k _; simp
    · intro x _
      simp
    · intro k hk
      simp only [Finset.mem_filter, Finset.mem_univ, true_and] at hk
      have hd := det_entries k
      rw [hk, mul_zero, sub_zero] at hd
      have h11 : (k : Matrix (Fin 2) (Fin 2) F) 1 1 ≠ 0 := right_ne_zero_of_mul_eq_one hd
      apply SL_ext
      · simp [h11]; exact (eq_inv_of_mul_eq_one_left hd).symm
      · simp [h11]
      · simp [hk]
      · simp [h11]
    · intro x _
      simp
  rw [hre, Fintype.sum_prod_type]
  simp only [Finset.sum_const, Finset.card_univ, nsmul_eq_mul]
  rw [← Finset.mul_sum, card_zuSL S.h2, Nat.card_eq_fintype_card]
  unfold quadSum
  have hq : (Fintype.card F : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  push_cast
  field_simp

/-! ### `J = Ind_{N'} λ₁` -/

/-- `λ₁` on `N'`. -/
noncomputable abbrev lamS (S : Setup F) : nN S.ν →* ℂ := lam1 S.hF S.h4 S.hν S.hι

/-- `J = Ind_{N'}^G λ₁`. -/
noncomputable def indJ (S : Setup F) : SL(2, F) → ℂ :=
  inducedFunction (nN S.ν) (fun x => lamS S x)

theorem indJ_mem_blocksVChar (S : Setup F) : indJ S ∈ BlocksVChar SL(2, F) :=
  inducedFunction_mem_blocksVChar _ (AddSubgroup.subset_closure
    (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (lamS S)))

theorem indJ_one (S : Setup F) :
    indJ S 1 = (Fintype.card F : ℂ) * ((Fintype.card F : ℂ) - 1) / 2 := by
  unfold indJ
  rw [inducedFunction_apply_one, PSL2Table.card_SL, card_nN S.hF S.hν S.hι, map_one]
  have hq1 : (Fintype.card F : ℂ) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero (Fintype.card F)
  have hle : 1 ≤ Fintype.card F ^ 2 := Nat.one_le_pow _ _ Fintype.card_pos
  rw [Nat.cast_mul, Nat.cast_sub hle, Nat.cast_mul]
  push_cast
  field_simp
  ring

theorem lamS_neg (S : Setup F) (x : SL(2, F)) (hx : x ∈ nN S.ν) (hx' : -x ∈ nN S.ν) :
    lamS S ⟨-x, hx'⟩ = -lamS S ⟨x, hx⟩ := by
  have : (⟨-x, hx'⟩ : nN S.ν) = ⟨-1, nonsplitSL_le_nN _ (neg_one_mem_nonsplitSL _)⟩ * ⟨x, hx⟩ :=
    Subtype.ext (by simp)
  rw [this, map_mul, lam1_neg_one]
  ring

theorem indJ_neg (S : Setup F) (g : SL(2, F)) : indJ S (-g) = -indJ S g :=
  inducedFunction_neg _ (nonsplitSL_le_nN _ (neg_one_mem_nonsplitSL _))
    (fun x hx hx' => lamS_neg S x hx hx') g

theorem lamS_conj (S : Setup F) (n k : nN S.ν) : lamS S (k⁻¹ * n * k) = lamS S n := by
  rw [map_mul, map_mul, mul_comm, ← mul_assoc, ← map_mul, mul_inv_cancel, map_one, one_mul]

theorem lamS_sq_of_mem (S : Setup F) (n : nN S.ν) (hn : (n : SL(2, F)) ∈ nonsplitSL S.ν) :
    lamS S n * lamS S n = 1 := by
  rcases lam1_of_mem S.hF S.h4 S.hν S.hι n hn with h | h <;> rw [h] <;> norm_num

/-- **TI property of `T'` inside `N'`.** -/
theorem mem_nN_of_conj (S : Setup F) {t k : SL(2, F)} (ht : t ∈ nonsplitSL S.ν) (ht1 : t ≠ 1)
    (ht2 : t ≠ -1) (hk : k⁻¹ * t * k ∈ nN S.ν) : k ∈ nN S.ν := by
  obtain ⟨h1, h2⟩ := ht
  have hdt := det_entries t
  rw [h1, h2] at hdt
  have hc : (t : Matrix (Fin 2) (Fin 2) F) 1 0 ≠ 0 := by
    intro hc
    rw [hc] at hdt h2
    have : (t : Matrix (Fin 2) (Fin 2) F) 0 0 * (t : Matrix (Fin 2) (Fin 2) F) 0 0 = 1 := by
      linear_combination hdt
    rcases mul_self_eq_one_iff.mp this with ha | ha
    · exact ht1 (SL_ext (by simp [ha]) (by simp [h2]) (by simp [hc]) (by simp [h1, ha]))
    · exact ht2 (SL_ext (by simp [neg_apply_SL, ha]) (by simp [neg_apply_SL, h2])
        (by simp [neg_apply_SL, hc]) (by simp [neg_apply_SL, h1, ha]))
  have ha : (t : Matrix (Fin 2) (Fin 2) F) 0 0 ≠ 0 := by
    intro ha
    rw [ha] at hdt
    apply S.hν
    refine ⟨S.ι / (t : Matrix (Fin 2) (Fin 2) F) 1 0, ?_⟩
    rw [div_mul_div_comm, eq_div_iff (mul_ne_zero hc hc)]
    linear_combination -hdt + S.hι.symm
  set y := k⁻¹ * t * k with hydef
  have hky : k * y = t * k := by rw [hydef]; group
  have htr := trace_conj_SL k t
  rw [← hydef, h1] at htr
  have hdy := det_entries y
  have e : ∀ i j, ((k * y : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) i j =
      ((t * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) i j := fun i j => by rw [hky]
  have E00 := e 0 0
  have E01 := e 0 1
  have E10 := e 1 0
  have E11 := e 1 1
  simp only [mul_apply_SL, h1, h2] at E00 E01 E10 E11
  rcases hk with ⟨hy1, hy2⟩ | ⟨hy1, hy2⟩
  · rw [hy1] at htr hdy E01 E11
    rw [hy2] at hdy E01 E11
    have hya : (y : Matrix (Fin 2) (Fin 2) F) 0 0 = (t : Matrix (Fin 2) (Fin 2) F) 0 0 := by
      have : 2 * ((y : Matrix (Fin 2) (Fin 2) F) 0 0 - (t : Matrix (Fin 2) (Fin 2) F) 0 0) = 0 := by
        linear_combination htr
      have := (mul_eq_zero.mp this).resolve_left S.h2
      linear_combination this
    rw [hya] at hdy
    have hsq : ((y : Matrix (Fin 2) (Fin 2) F) 1 0 - (t : Matrix (Fin 2) (Fin 2) F) 1 0) *
        ((y : Matrix (Fin 2) (Fin 2) F) 1 0 + (t : Matrix (Fin 2) (Fin 2) F) 1 0) = 0 := by
      have : S.ν * (((y : Matrix (Fin 2) (Fin 2) F) 1 0 - (t : Matrix (Fin 2) (Fin 2) F) 1 0) *
          ((y : Matrix (Fin 2) (Fin 2) F) 1 0 + (t : Matrix (Fin 2) (Fin 2) F) 1 0)) = 0 := by
        linear_combination hdt - hdy
      exact (mul_eq_zero.mp this).resolve_left S.hν0
    rcases mul_eq_zero.mp hsq with hcy | hcy
    · have hcy' : (y : Matrix (Fin 2) (Fin 2) F) 1 0 = (t : Matrix (Fin 2) (Fin 2) F) 1 0 := by
        linear_combination hcy
      rw [hya, hcy'] at E00 E10
      left
      constructor
      · apply mul_left_cancel₀ hc
        linear_combination E10
      · apply mul_left_cancel₀ hc
        linear_combination E00
    · have hcy' : (y : Matrix (Fin 2) (Fin 2) F) 1 0 = -(t : Matrix (Fin 2) (Fin 2) F) 1 0 := by
        linear_combination hcy
      rw [hya, hcy'] at E00 E10
      right
      constructor
      · apply mul_left_cancel₀ hc
        linear_combination -E10
      · apply mul_left_cancel₀ hc
        linear_combination -E00
  · exfalso
    rw [hy1] at htr
    apply ha
    have : 2 * (t : Matrix (Fin 2) (Fin 2) F) 0 0 = 0 := by linear_combination -htr
    exact (mul_eq_zero.mp this).resolve_left S.h2

/-- **`J(t) = λ₁(t)`** on `T' ∖ {±1}`. -/
theorem indJ_of_mem (S : Setup F) {t : SL(2, F)} (ht : t ∈ nonsplitSL S.ν) (ht1 : t ≠ 1)
    (ht2 : t ≠ -1) : indJ S t = lamS S ⟨t, nonsplitSL_le_nN _ ht⟩ := by
  classical
  have htN := nonsplitSL_le_nN _ ht
  have hpt : ∀ k : SL(2, F),
      (if hmem : k⁻¹ * t * k ∈ nN S.ν then lamS S ⟨k⁻¹ * t * k, hmem⟩ else 0) =
        if k ∈ nN S.ν then lamS S ⟨t, htN⟩ else 0 := by
    intro k
    by_cases hk : k ∈ nN S.ν
    · have hmem : k⁻¹ * t * k ∈ nN S.ν := (nN S.ν).mul_mem ((nN S.ν).mul_mem
        ((nN S.ν).inv_mem hk) htN) hk
      rw [dif_pos hmem, if_pos hk]
      have := lamS_conj S ⟨t, htN⟩ ⟨k, hk⟩
      rw [← this]
      rfl
    · rw [dif_neg (fun h => hk (mem_nN_of_conj S ht ht1 ht2 h)), if_neg hk]
  unfold indJ inducedFunction
  rw [Finset.sum_congr rfl (fun k _ => hpt k), Finset.sum_ite, Finset.sum_const_zero, add_zero,
    Finset.sum_const, nsmul_eq_mul]
  have hc : (Finset.univ.filter (fun g : SL(2, F) => g ∈ nN S.ν)).card = Nat.card (nN S.ν) := by
    rw [Nat.card_eq_fintype_card, ← Fintype.card_subtype]
  rw [hc, ← mul_assoc, inv_mul_cancel₀ (Nat.cast_ne_zero.mpr Nat.card_pos.ne'), one_mul]

/-- The anticommuting element `j` for a type-2 `y`. -/
theorem exists_conj_inv_of_type2 (S : Setup F) {y : SL(2, F)}
    (hy : (y : Matrix (Fin 2) (Fin 2) F) 1 1 = -(y : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (y : Matrix (Fin 2) (Fin 2) F) 0 1 = -(S.ν * (y : Matrix (Fin 2) (Fin 2) F) 1 0)) :
    ∃ j : SL(2, F), j⁻¹ * y * j = y⁻¹ := by
  obtain ⟨h1, h2⟩ := hy
  obtain ⟨α, β, hab⟩ := exists_normForm_eq S.hF (ν := -1) (by norm_num) (-S.ν⁻¹)
  have hdy := det_entries y
  rw [h1, h2] at hdy
  set a := (y : Matrix (Fin 2) (Fin 2) F) 0 0
  set c := (y : Matrix (Fin 2) (Fin 2) F) 1 0
  have hν0 := S.hν0
  let j : SL(2, F) := ⟨!![-β * S.ν * c, S.ν * (α + β * a); α - β * a, β * S.ν * c], by
    rw [Matrix.det_fin_two_of]
    have : S.ν * (α ^ 2 + β ^ 2) = -1 := by
      rw [show α ^ 2 + β ^ 2 = -S.ν⁻¹ by linear_combination hab]
      field_simp
    linear_combination -this - β ^ 2 * S.ν * hdy⟩
  refine ⟨j, ?_⟩
  have hyj : y * j = j * y⁻¹ := by
    have hjc : (j : Matrix (Fin 2) (Fin 2) F) =
        !![-β * S.ν * c, S.ν * (α + β * a); α - β * a, β * S.ν * c] := rfl
    apply SL_ext <;> simp only [mul_apply_SL, coe_inv_SL, hjc] <;> simp [h1, h2] <;> ring
  rw [mul_assoc, hyj]
  group

/-- **`J(y) = 0`** for `y ∈ N' ∖ T'`. -/
theorem indJ_of_type2 (S : Setup F) {y : SL(2, F)}
    (hy : (y : Matrix (Fin 2) (Fin 2) F) 1 1 = -(y : Matrix (Fin 2) (Fin 2) F) 0 0 ∧
      (y : Matrix (Fin 2) (Fin 2) F) 0 1 = -(S.ν * (y : Matrix (Fin 2) (Fin 2) F) 1 0)) :
    indJ S y = 0 := by
  classical
  obtain ⟨j, hj⟩ := exists_conj_inv_of_type2 S hy
  have hyy := type2_mul_self hy
  let f : SL(2, F) → ℂ := fun k =>
    if hmem : k⁻¹ * y * k ∈ nN S.ν then lamS S ⟨k⁻¹ * y * k, hmem⟩ else 0
  have hconj : ∀ k : SL(2, F), (j * k)⁻¹ * y * (j * k) = (k⁻¹ * y * k)⁻¹ := by
    intro k
    calc (j * k)⁻¹ * y * (j * k) = k⁻¹ * (j⁻¹ * y * j) * k := by group
      _ = _ := by rw [hj]; group
  have hf : ∀ k, f (j * k) = -f k := by
    intro k
    simp only [f]
    by_cases hm : k⁻¹ * y * k ∈ nN S.ν
    · have hm' : (j * k)⁻¹ * y * (j * k) ∈ nN S.ν := by rw [hconj]; exact (nN S.ν).inv_mem hm
      rw [dif_pos hm', dif_pos hm]
      set x : nN S.ν := ⟨k⁻¹ * y * k, hm⟩
      have hxe : (⟨(j * k)⁻¹ * y * (j * k), hm'⟩ : nN S.ν) = x⁻¹ := Subtype.ext (hconj k)
      rw [hxe]
      have hxx : x * x = ⟨-1, nonsplitSL_le_nN _ (neg_one_mem_nonsplitSL _)⟩ := by
        apply Subtype.ext
        show k⁻¹ * y * k * (k⁻¹ * y * k) = -1
        calc k⁻¹ * y * k * (k⁻¹ * y * k) = k⁻¹ * (y * y) * k := by group
          _ = -1 := by rw [hyy, mul_neg_one, neg_mul, inv_mul_cancel]
      have hsq : lamS S x * lamS S x = -1 := by rw [← map_mul, hxx, lam1_neg_one]
      have hinv : lamS S x⁻¹ * lamS S x = 1 := by rw [← map_mul, inv_mul_cancel, map_one]
      linear_combination (lamS S x⁻¹) * hsq - (lamS S x) * hinv
    · have hm' : (j * k)⁻¹ * y * (j * k) ∉ nN S.ν := by
        rw [hconj]; exact fun h => hm (by simpa using (nN S.ν).inv_mem h)
      rw [dif_neg hm', dif_neg hm, neg_zero]
  have hsum : ∑ k, f k = 0 := by
    have h1 : ∑ k, f (j * k) = ∑ k, f k :=
      Fintype.sum_equiv (Equiv.mulLeft j) _ _ (fun _ => rfl)
    simp only [hf, Finset.sum_neg_distrib] at h1
    linear_combination -h1 / 2
  unfold indJ inducedFunction
  change _ * ∑ k, f k = 0
  rw [hsum, mul_zero]

theorem indJ_eq_zero (S : Setup F) {g : SL(2, F)} (hg : ∀ k : SL(2, F), k⁻¹ * g * k ∉ nN S.ν) :
    indJ S g = 0 := inducedFunction_apply_eq_zero _ hg

end CDCompact.SL2Char
