/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.EvenChar.Torus
import CDCompact.Shared.GroupTheory.Subgroup.Involution

/-!
# The discrete-series character of degree `q − 1` of `SL₂(q)`, `q` even

`F` is a finite field of characteristic `2`, `q = |F|`, `G = SL₂(F)` (`= PSL₂(F)`, the centre is
trivial), `U = unipSL F` (upper unitriangular, order `q`, every nontrivial element an involution),
`T' = nsT δ` (nonsplit torus, cyclic of order `q + 1`, `Torus.lean`). For a nontrivial additive
character `ψ` of `F` (giving the linear character `ψ_U(u) = ψ(u₀₁)` of `U`) and a linear
character `β` of `T'` with `β² ≠ 1`, put ([Dornhoff, §38])

  `θ = Ind_U^G ψ_U − Ind_{T'}^G β`.

Values (`theta_one`, `theta_unip`, `theta_nsT`, `theta_eq_zero`):
* `θ(1) = q(q² − 1)/q − q(q² − 1)/(q + 1) = q − 1`;
* `θ(u) = −1` for `u ∈ U ∖ 1`: `k⁻¹ u k ∈ U` iff `k` is upper triangular, and then
  `(k⁻¹ u k)₀₁ = u₀₁ k₁₁²`; squaring is a bijection of `F^×`, so `Ind ψ_U (u) = Σ_{s ≠ 0} ψ(s) = −1`;
  `Ind β (u) = 0` (orders: `u² = 1`, `|T'|` odd);
* `θ(b) = −(β(b) + β(b)⁻¹)` for `b ∈ T' ∖ 1` (TI formula, `nsT_conj_iff`);
* `θ(g) = 0` unless `g² = 1` or `g^{q+1} = 1` (no conjugate lies in `U` or `T'`).

**Norm** (`theta_norm`), by Frobenius reciprocity only (no class table):
`⟨θ, θ⟩ = ⟨ψ_U, θ|_U⟩_U − ⟨β, θ|_{T'}⟩_{T'} = q/q − 0 = 1`, using `Σ_U ψ_U = 0` and
`Σ_{T'} β² = 0`. Since `θ(1) = q − 1 > 0`, `θ` is an irreducible character (`theta_mem_blocksIrr`).
Every involution is conjugate into `U` (`exists_conj_mem_unipSL`), so `θ = −1` on involutions.
-/

open Matrix CFSG CFSG.PSL2Table CFSG.TwoRankLowerBound.Helpers
open scoped MatrixGroups

namespace CDCompact.EvenChar

section Generic

variable {G : Type} [Group G]

theorem orderOf_conj' (g k : G) : orderOf (k⁻¹ * g * k) = orderOf g := by
  have : k⁻¹ * g * k = MulAut.conj k⁻¹ g := by simp [MulAut.conj_apply]
  rw [this, MulEquiv.orderOf_eq]

end Generic

variable {F : Type} [Field F] [Fintype F] [DecidableEq F] [CharP F 2]

omit [Fintype F] [DecidableEq F] in
theorem mul_self_of_mem_unipSL {u : SL(2, F)} (hu : u ∈ unipSL F) : u * u = 1 := by
  obtain ⟨h1, h2, h3⟩ := hu
  apply SL_ext <;> simp [mul_apply_SL, h1, h2, h3] <;> char2_close

omit [Fintype F] [DecidableEq F] [CharP F 2] in
/-- The linear character `u ↦ ψ(u₀₁)` of `U`. -/
noncomputable def psiU (ψ : AddChar F ℂ) : unipSL F →* ℂ where
  toFun u := ψ (((u : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1)
  map_one' := by simp
  map_mul' u v := by
    obtain ⟨-, hu0, -⟩ := u.2
    obtain ⟨-, -, hv1⟩ := v.2
    simp only [Subgroup.coe_mul, mul_apply_SL, hu0, hv1, one_mul, mul_one]
    rw [add_comm, AddChar.map_add_eq_mul]

omit [Fintype F] [DecidableEq F] [CharP F 2] in
theorem psiU_apply (ψ : AddChar F ℂ) (u : unipSL F) :
    psiU ψ u = ψ (((u : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1) := rfl

omit [Fintype F] [DecidableEq F] [CharP F 2] in
theorem psiU_ne_one {ψ : AddChar F ℂ} (hψ : ψ ≠ 1) : psiU ψ ≠ 1 := by
  intro h
  apply hψ
  ext t
  have := congrArg (fun f : unipSL F →* ℂ => f ⟨unip t, unip_mem_unipSL t⟩) h
  simpa [psiU_apply] using this

omit [Fintype F] [DecidableEq F] [CharP F 2] in
/-- Entries of `k⁻¹ u k` for `u ∈ U`. -/
theorem conj_unipSL_entries {u : SL(2, F)} (hu : u ∈ unipSL F) (k : SL(2, F)) :
    ((k⁻¹ * u * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 1 0 =
        -(u : Matrix (Fin 2) (Fin 2) F) 0 1 * (k : Matrix (Fin 2) (Fin 2) F) 1 0 ^ 2 ∧
      ((k⁻¹ * u * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 1 =
        (u : Matrix (Fin 2) (Fin 2) F) 0 1 * (k : Matrix (Fin 2) (Fin 2) F) 1 1 ^ 2 ∧
      ((k⁻¹ * u * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 =
        1 + (u : Matrix (Fin 2) (Fin 2) F) 0 1 * (k : Matrix (Fin 2) (Fin 2) F) 1 0 *
          (k : Matrix (Fin 2) (Fin 2) F) 1 1 ∧
      ((k⁻¹ * u * k : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 1 1 =
        1 - (u : Matrix (Fin 2) (Fin 2) F) 0 1 * (k : Matrix (Fin 2) (Fin 2) F) 1 0 *
          (k : Matrix (Fin 2) (Fin 2) F) 1 1 := by
  obtain ⟨h1, h2, h3⟩ := hu
  have hd := det_entries k
  refine ⟨?_, ?_, ?_, ?_⟩ <;> simp [mul_apply_SL, Matrix.adjugate_fin_two, h1, h2, h3] <;>
    first | ring1 | linear_combination hd

/-! ### Sums over `F` -/

omit [CharP F 2] in
theorem sum_units_addChar {ψ : AddChar F ℂ} (hψ : ψ ≠ 1) :
    ∑ a : Fˣ, ψ (a : F) = -1 := by
  have h0 : ∑ x : F, ψ x = 0 := AddChar.sum_eq_zero_of_ne_one hψ
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (0 : F)), AddChar.map_zero_eq_one] at h0
  have : ∑ a : Fˣ, ψ (a : F) = ∑ x ∈ Finset.univ.erase (0 : F), ψ x := by
    refine Finset.sum_nbij' (fun a : Fˣ => (a : F))
      (fun x => if h : x = 0 then 1 else Units.mk0 x h) ?_ ?_ ?_ ?_ ?_
    · intro a _; simp
    · intro x _; simp
    · intro a _; simp
    · intro x hx
      have hx0 : x ≠ 0 := Finset.ne_of_mem_erase hx
      simp [hx0]
    · intro a _; rfl
  rw [this]
  linear_combination h0

/-- `Σ_{a ∈ F^×} ψ(t a²) = −1` for `t ≠ 0` (squaring is bijective in characteristic `2`). -/
theorem sum_units_addChar_sq {ψ : AddChar F ℂ} (hψ : ψ ≠ 1) {t : F} (ht : t ≠ 0) :
    ∑ a : Fˣ, ψ (t * (a : F) ^ 2) = -1 := by
  have hinj : Function.Injective (fun a : Fˣ => Units.mk0 t ht * a ^ 2) := by
    intro a b hab
    simp only [mul_right_inj] at hab
    exact Units.ext (eq_of_sq_eq_sq_char2 (by simpa using congrArg Units.val hab))
  have hbij := Finite.injective_iff_bijective.mp hinj
  rw [← sum_units_addChar hψ, ← hbij.sum_comp (fun e : Fˣ => ψ (e : F))]
  simp

/-! ### `Ind_U ψ_U` on `U` -/

/-- **`Ind_U^G ψ_U (u) = −1` for `u ∈ U ∖ 1`.** -/
theorem indU_apply_unip {ψ : AddChar F ℂ} (hψ : ψ ≠ 1) {u : SL(2, F)} (hu : u ∈ unipSL F)
    (hu1 : u ≠ 1) : inducedFunction (unipSL F) (psiU ψ) u = -1 := by
  classical
  set t := (u : Matrix (Fin 2) (Fin 2) F) 0 1 with htdef
  have ht : t ≠ 0 := by
    intro h
    apply hu1
    obtain ⟨h1, h2, h3⟩ := hu
    apply SL_ext <;> simp [h1, h2, h3, ← htdef, h]
  have hpt : ∀ k : SL(2, F),
      (if hmem : k⁻¹ * u * k ∈ unipSL F then psiU ψ ⟨k⁻¹ * u * k, hmem⟩ else 0) =
        if (k : Matrix (Fin 2) (Fin 2) F) 1 0 = 0 then
          ψ (t * (k : Matrix (Fin 2) (Fin 2) F) 1 1 ^ 2) else 0 := by
    intro k
    obtain ⟨e10, e01, e00, e11⟩ := conj_unipSL_entries hu k
    by_cases hk : (k : Matrix (Fin 2) (Fin 2) F) 1 0 = 0
    · have hmem : k⁻¹ * u * k ∈ unipSL F :=
        ⟨by rw [e10, hk]; ring, by rw [e00, hk]; ring, by rw [e11, hk]; ring⟩
      rw [dif_pos hmem, if_pos hk, psiU_apply]
      simp only
      rw [e01]
    · have hmem : k⁻¹ * u * k ∉ unipSL F := by
        rintro ⟨h10, -, -⟩
        rw [e10] at h10
        have : t * (k : Matrix (Fin 2) (Fin 2) F) 1 0 ^ 2 = 0 := by linear_combination -h10
        rcases mul_eq_zero.mp this with h | h
        · exact ht h
        · exact hk (pow_eq_zero_iff two_ne_zero |>.mp h)
      rw [dif_neg hmem, if_neg hk]
  unfold inducedFunction
  rw [Finset.sum_congr rfl (fun k _ => hpt k), ← Finset.sum_filter]
  have hre : ∑ k ∈ Finset.univ.filter (fun k : SL(2, F) => (k : Matrix (Fin 2) (Fin 2) F) 1 0 = 0),
      ψ (t * (k : Matrix (Fin 2) (Fin 2) F) 1 1 ^ 2) =
      ∑ x : Fˣ × F, ψ (t * (x.1 : F) ^ 2) := by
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
  rw [← Finset.mul_sum, sum_units_addChar_sq hψ ht, card_unipSL]
  have hq : (Fintype.card F : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  field_simp

/-! ### The virtual character `θ` -/

section Theta

variable (ψ : AddChar F ℂ) (δ : F) (β : nsT δ →* ℂ)

/-- `θ = Ind_U ψ_U − Ind_{T'} β`. -/
noncomputable def theta : SL(2, F) → ℂ :=
  inducedFunction (unipSL F) (psiU ψ) - inducedFunction (nsT δ) β

omit [CharP F 2] in
theorem theta_mem_blocksVChar : theta ψ δ β ∈ BlocksVChar SL(2, F) :=
  (BlocksVChar SL(2, F)).sub_mem
    (inducedFunction_mem_blocksVChar _ (AddSubgroup.subset_closure
      (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (psiU ψ))))
    (inducedFunction_mem_blocksVChar _ (AddSubgroup.subset_closure
      (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr β)))

variable {ψ δ β}

theorem two_dvd_card : 2 ∣ Fintype.card F :=
  (CharP.cast_eq_zero_iff F 2 _).mp (FiniteField.cast_card_eq_zero F)

theorem odd_card_add_one : Odd (Fintype.card F + 1) := by
  obtain ⟨k, hk⟩ := two_dvd_card (F := F)
  exact ⟨k, by omega⟩

theorem odd_card_sub_one : Odd (Fintype.card F - 1) := by
  obtain ⟨k, hk⟩ := two_dvd_card (F := F)
  have : 0 < Fintype.card F := Fintype.card_pos
  exact ⟨k - 1, by omega⟩

theorem coprime_card_sub_add : Nat.Coprime (Fintype.card F - 1) (Fintype.card F + 1) := by
  have h1 := Nat.gcd_dvd_left (Fintype.card F - 1) (Fintype.card F + 1)
  have h2 := Nat.gcd_dvd_right (Fintype.card F - 1) (Fintype.card F + 1)
  have hpos : 0 < Fintype.card F := Fintype.card_pos
  have h3 : Nat.gcd (Fintype.card F - 1) (Fintype.card F + 1) ∣ 2 := by
    have := Nat.dvd_sub h2 h1
    rwa [show Fintype.card F + 1 - (Fintype.card F - 1) = 2 by omega] at this
  rcases (Nat.dvd_prime Nat.prime_two).mp h3 with h | h
  · exact h
  · exfalso
    rw [h] at h2
    exact (Nat.not_even_iff_odd.mpr odd_card_add_one) (even_iff_two_dvd.mpr h2)

/-- `Ind_{T'} β` vanishes off the elements of order dividing `q + 1`. -/
theorem indT_eq_zero (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0) {g : SL(2, F)}
    (hg : ¬ orderOf g ∣ Fintype.card F + 1) : inducedFunction (nsT δ) β g = 0 := by
  apply inducedFunction_apply_eq_zero
  intro k hk
  apply hg
  have := Subgroup.orderOf_dvd_natCard (nsT δ) hk
  rwa [orderOf_conj', card_nsT δ hδ] at this

omit [Fintype F] [DecidableEq F] in
theorem conj_mul_self (g k : SL(2, F)) :
    (k⁻¹ * g * k) * (k⁻¹ * g * k) = k⁻¹ * (g * g) * k := by group

/-- `Ind_U ψ_U` vanishes off the elements with `g² = 1`. -/
theorem indU_eq_zero {g : SL(2, F)} (hg : g * g ≠ 1) :
    inducedFunction (unipSL F) (psiU ψ) g = 0 := by
  apply inducedFunction_apply_eq_zero
  intro k hk
  apply hg
  have := mul_self_of_mem_unipSL hk
  rw [conj_mul_self] at this
  have h2 : g * g = k * (k⁻¹ * (g * g) * k) * k⁻¹ := by group
  rw [h2, this]; group

/-- **Support of `θ`.** -/
theorem theta_eq_zero (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0) {g : SL(2, F)} (hg : g * g ≠ 1)
    (hg' : ¬ orderOf g ∣ Fintype.card F + 1) : theta ψ δ β g = 0 := by
  simp only [theta, Pi.sub_apply, indU_eq_zero hg, indT_eq_zero hδ hg', sub_zero]

theorem theta_one (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0) :
    theta ψ δ β 1 = (Fintype.card F : ℂ) - 1 := by
  simp only [theta, Pi.sub_apply, inducedFunction_apply_one, PSL2Table.card_SL, card_unipSL,
    card_nsT δ hδ, map_one, mul_one]
  have hq : (Fintype.card F : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  have hq1 : (Fintype.card F : ℂ) + 1 ≠ 0 := by exact_mod_cast Nat.succ_ne_zero (Fintype.card F)
  have hle : 1 ≤ Fintype.card F ^ 2 := Nat.one_le_pow _ _ Fintype.card_pos
  rw [Nat.cast_mul, Nat.cast_sub hle]
  push_cast
  field_simp
  ring

theorem theta_unip (hψ : ψ ≠ 1) (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0) {u : SL(2, F)}
    (hu : u ∈ unipSL F) (hu1 : u ≠ 1) : theta ψ δ β u = -1 := by
  have hT : inducedFunction (nsT δ) β u = 0 := by
    apply indT_eq_zero hδ
    intro hd
    exact hu1 (eq_one_of_mul_self_eq_one_of_orderOf_dvd_odd (mul_self_of_mem_unipSL hu) odd_card_add_one hd)
  simp only [theta, Pi.sub_apply, indU_apply_unip hψ hu hu1, hT, sub_zero]

theorem theta_nsT (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0) (b : nsT δ) (hb : b ≠ 1) :
    theta ψ δ β b = -(β b + β b⁻¹) := by
  have hb' : (b : SL(2, F)) ≠ 1 := fun h => hb (Subtype.ext h)
  have hU : inducedFunction (unipSL F) (psiU ψ) b = 0 := by
    apply indU_eq_zero
    intro h
    have := Subgroup.orderOf_dvd_natCard (nsT δ) b.2
    rw [card_nsT δ hδ] at this
    exact hb' (eq_one_of_mul_self_eq_one_of_orderOf_dvd_odd h odd_card_add_one this)
  have hT : inducedFunction (nsT δ) β b = β b + β b⁻¹ :=
    inducedFunction_apply_TI (fun x hx y hy => nsT_comm δ hx hy)
      (fun x hx => unip_one_conj_nsT δ hx) (unip_one_not_mem_nsT δ) b.2
      (nsT_conj_iff δ b.2 hb') β
  simp only [theta, Pi.sub_apply, hU, hT, zero_sub]

/-- An involution with lower-left entry `0` lies in `U`. -/
theorem mem_unipSL_of_mul_self {z : SL(2, F)} (hz : z * z = 1)
    (h10 : (z : Matrix (Fin 2) (Fin 2) F) 1 0 = 0) : z ∈ unipSL F := by
  have e00 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 0 0) hz
  have e11 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 1 1) hz
  have o00 : ((1 : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 0 0 = 1 := by simp
  have o11 : ((1 : SL(2, F)) : Matrix (Fin 2) (Fin 2) F) 1 1 = 1 := by simp
  simp only [mul_apply_SL, h10, mul_zero, add_zero, zero_mul, zero_add, o00, o11] at e00 e11
  exact ⟨h10, eq_of_sq_eq_sq_char2 (by linear_combination e00),
    eq_of_sq_eq_sq_char2 (by linear_combination e11)⟩

omit [Fintype F] [DecidableEq F] [CharP F 2] in
/-- The conjugator `!![x, -1; 1, 0]`. -/
def kx (x : F) : SL(2, F) := ⟨!![x, -1; 1, 0], by simp [Matrix.det_fin_two_of]⟩

omit [Fintype F] [DecidableEq F] [CharP F 2] in
@[simp] theorem coe_kx (x : F) : (kx x : Matrix (Fin 2) (Fin 2) F) = !![x, -1; 1, 0] := rfl

/-- **Every involution of `SL₂(F)` is conjugate into `U`.** -/
theorem exists_conj_mem_unipSL {g : SL(2, F)} (hg : g * g = 1) :
    ∃ k : SL(2, F), k⁻¹ * g * k ∈ unipSL F := by
  by_cases hs : (g : Matrix (Fin 2) (Fin 2) F) 1 0 = 0
  · exact ⟨1, by simpa using mem_unipSL_of_mul_self hg hs⟩
  · obtain ⟨x, hx⟩ := FiniteField.isSquare_of_char_two (ringChar.eq F 2)
      ((g : Matrix (Fin 2) (Fin 2) F) 0 1 / (g : Matrix (Fin 2) (Fin 2) F) 1 0)
    have hx' : (g : Matrix (Fin 2) (Fin 2) F) 1 0 * (x * x) = (g : Matrix (Fin 2) (Fin 2) F) 0 1 := by
      rw [← hx]; field_simp
    have e10 := congrArg (fun A : SL(2, F) => (A : Matrix (Fin 2) (Fin 2) F) 1 0) hg
    simp only [mul_apply_SL, SpecialLinearGroup.coe_one] at e10
    have hpu : (g : Matrix (Fin 2) (Fin 2) F) 0 0 + (g : Matrix (Fin 2) (Fin 2) F) 1 1 = 0 := by
      have : (g : Matrix (Fin 2) (Fin 2) F) 1 0 *
          ((g : Matrix (Fin 2) (Fin 2) F) 0 0 + (g : Matrix (Fin 2) (Fin 2) F) 1 1) = 0 := by
        simp at e10; linear_combination e10
      exact (mul_eq_zero.mp this).resolve_left hs
    refine ⟨kx x, mem_unipSL_of_mul_self (by rw [conj_mul_self, hg]; group) ?_⟩
    simp [mul_apply_SL, Matrix.adjugate_fin_two]
    linear_combination (norm := char2_close) hx' + x * hpu

omit [Fintype F] [DecidableEq F] [CharP F 2] in
theorem blocksInnerProduct_sub_left' {G : Type} [Group G] [Fintype G] (f g h : G → ℂ) :
    BlocksInnerProduct (f - g) h = BlocksInnerProduct f h - BlocksInnerProduct g h := by
  simp only [BlocksInnerProduct, Pi.sub_apply, sub_mul, Finset.sum_sub_distrib, mul_sub]

open scoped Classical in
/-- **`⟨θ, θ⟩ = 1`**, by Frobenius reciprocity on `U` and on `T'`. -/
theorem theta_norm (hψ : ψ ≠ 1) (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0)
    (hβ : ∑ b : nsT δ, β b ^ 2 = 0) :
    BlocksInnerProduct (theta ψ δ β) (theta ψ δ β) = 1 := by
  classical
  have hθ := theta_mem_blocksVChar ψ δ β
  have hcl := blocksVChar_isClassFunction hθ
  have hq : (Fintype.card F : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  calc BlocksInnerProduct (theta ψ δ β) (theta ψ δ β)
      = BlocksInnerProduct (inducedFunction (unipSL F) (psiU ψ) -
          inducedFunction (nsT δ) β) (theta ψ δ β) := rfl
    _ = 1 := by
      rw [blocksInnerProduct_sub_left', blocksInnerProduct_inducedFunction_left _ _ _ hcl,
        blocksInnerProduct_inducedFunction_left _ _ _ hcl]
      have hU : ∀ u : unipSL F, psiU ψ u * starRingEnd ℂ (theta ψ δ β u) =
          -psiU ψ u + if u = 1 then (Fintype.card F : ℂ) else 0 := by
        intro u
        by_cases hu : u = 1
        · subst hu
          simp [theta_one hδ]
          ring
        · have hu' : (u : SL(2, F)) ≠ 1 := fun h => hu (Subtype.ext h)
          simp [hu, theta_unip hψ hδ u.2 hu']
      have hT : ∀ b : nsT δ, β b * starRingEnd ℂ (theta ψ δ β b) =
          -1 - β b ^ 2 + if b = 1 then (Fintype.card F + 1 : ℂ) else 0 := by
        intro b
        by_cases hb : b = 1
        · subst hb
          simp [theta_one hδ]
          ring
        · have hb' : b⁻¹ ≠ 1 := inv_ne_one.mpr hb
          rw [blocksVChar_conjugate_inverse hθ, ← Subgroup.coe_inv, theta_nsT hδ _ hb', inv_inv,
            if_neg hb]
          have : β b * β b⁻¹ = 1 := by rw [← map_mul, mul_inv_cancel, map_one]
          linear_combination -this
      simp only [BlocksInnerProduct]
      rw [Finset.sum_congr rfl (fun u _ => hU u), Finset.sum_congr rfl (fun b _ => hT b)]
      rw [Finset.sum_add_distrib, Finset.sum_neg_distrib, Finset.sum_add_distrib,
        Finset.sum_sub_distrib]
      have hψs : ∑ u : unipSL F, psiU ψ u = 0 := by
        rw [← sum_hom_units_eq_zero _ (psiU_ne_one hψ)]
      have hβs : ∑ b : nsT δ, β b ^ 2 = 0 := by
        rw [← hβ]
      simp only [Finset.sum_ite_eq', Finset.mem_univ, if_true, Finset.sum_const,
        Finset.card_univ, nsmul_eq_mul, hψs, hβs]
      rw [card_unipSL, card_nsT δ hδ, Fintype.card_eq_nat_card (α := ↥(nsT δ)), card_nsT δ hδ]
      push_cast
      field_simp
      ring

open scoped Classical in
/-- **`θ` is an irreducible character** (a virtual character of norm `1` and positive degree). -/
theorem theta_mem_blocksIrr (hψ : ψ ≠ 1) (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0)
    (hβ : ∑ b : nsT δ, β b ^ 2 = 0) : theta ψ δ β ∈ BlocksIrr SL(2, F) := by
  obtain ⟨χ, h | h⟩ := blocksVChar_norm_one_signed_irreducible (theta_mem_blocksVChar ψ δ β)
    (theta_norm hψ hδ hβ)
  · rw [h]; exact χ.2
  · exfalso
    have h1 := congrFun h 1
    rw [theta_one hδ, Pi.neg_apply] at h1
    obtain ⟨V, _, _, _, ρ, -, hρ⟩ := χ.2
    rw [← hρ, Representation.char_one] at h1
    have h2 : ((Fintype.card F + Module.finrank ℂ V : ℕ) : ℂ) = ((1 : ℕ) : ℂ) := by
      push_cast; linear_combination h1
    have h3 : Fintype.card F + Module.finrank ℂ V = 1 := by exact_mod_cast h2
    have hq := Fintype.one_lt_card (α := F)
    omega

end Theta

/-! ### Existence of `δ`, `ψ`, `β` and the packaged statement -/

/-- An irreducible quadratic `X² + X + δ` exists (`s ↦ s² + s` is two-to-one). -/
theorem exists_irreducible_quadratic : ∃ δ : F, ∀ s : F, s ^ 2 + s + δ ≠ 0 := by
  have hni : ¬ Function.Injective (fun s : F => s ^ 2 + s) := by
    intro h
    have : (0 : F) = 1 := h (by simp only; linear_combination (norm := char2_close) (0 : F))
    exact zero_ne_one this
  have hns : ¬ Function.Surjective (fun s : F => s ^ 2 + s) :=
    fun hs => hni (Finite.injective_iff_surjective.mpr hs)
  obtain ⟨d, hd⟩ := not_forall.mp hns
  refine ⟨-d, fun s hs => hd ⟨s, ?_⟩⟩
  simp only
  linear_combination hs

open scoped Classical in
/-- A linear character `β` of `T'` with `Σ β² = 0`. -/
theorem exists_beta {δ : F} (hδ : ∀ s : F, s ^ 2 + s + δ ≠ 0) :
    ∃ β : nsT δ →* ℂ, ∑ b : nsT δ, β b ^ 2 = 0 := by
  classical
  letI : CommGroup (nsT δ) :=
    { (inferInstance : Group (nsT δ)) with
      mul_comm := fun a b => Subtype.ext (nsT_comm δ a.2 b.2) }
  have hcard := card_nsT δ hδ
  have hnt : Nontrivial (nsT δ) := by
    rw [← Finite.one_lt_card_iff_nontrivial, hcard]
    have := Fintype.one_lt_card (α := F)
    omega
  obtain ⟨b0, hb0⟩ := exists_ne (1 : nsT δ)
  haveI : NeZero ((Monoid.exponent (nsT δ) : ℕ) : ℂ) :=
    ⟨by exact_mod_cast Monoid.exponent_ne_zero_of_finite⟩
  obtain ⟨φ, hφ⟩ := CommGroup.exists_apply_ne_one_of_hasEnoughRootsOfUnity (nsT δ) ℂ hb0
  let β : nsT δ →* ℂ := (Units.coeHom ℂ).comp φ
  let β2 : nsT δ →* ℂ :=
    { toFun := fun b => β b ^ 2
      map_one' := by simp
      map_mul' := fun a b => by rw [map_mul, mul_pow] }
  refine ⟨β, ?_⟩
  have hne : β2 ≠ 1 := by
    intro h
    apply hφ
    obtain ⟨k, hk⟩ := two_dvd_card (F := F)
    set c := b0 ^ (k + 1) with hc
    have hpow : b0 ^ (Fintype.card F + 1) = 1 := by
      rw [← hcard]; exact pow_card_eq_one'
    have hb : c * c = b0 := by
      rw [hc, ← pow_add, show k + 1 + (k + 1) = Fintype.card F + 1 + 1 by omega, pow_succ,
        hpow, one_mul]
    have h1 := congrArg (fun f : nsT δ →* ℂ => f c) h
    simp only [β2, MonoidHom.coe_mk, OneHom.coe_mk, MonoidHom.one_apply] at h1
    apply Units.ext
    have : β b0 = 1 := by rw [← hb, map_mul, ← sq, h1]
    simpa [β] using this
  have := sum_hom_units_eq_zero β2 hne
  simpa [β2] using this

/-- **The degree `q − 1` character of `SL₂(F)`, `F` finite of characteristic `2`**, with the
values used downstream. -/
theorem exists_evenChar_SL2 :
    ∃ χ : SL(2, F) → ℂ, χ ∈ BlocksIrr SL(2, F) ∧ χ 1 = (Fintype.card F : ℂ) - 1 ∧
      (∀ g : SL(2, F), g ≠ 1 → orderOf g ∣ Fintype.card F - 1 → χ g = 0) ∧
      (∀ g : SL(2, F), orderOf g = 2 → χ g = -1) ∧
      (∀ g : SL(2, F), χ g ≠ 0 → g = 1 ∨ orderOf g = 2 ∨ orderOf g ∣ Fintype.card F + 1) := by
  obtain ⟨δ, hδ⟩ := exists_irreducible_quadratic (F := F)
  obtain ⟨ψ, hψ1⟩ := (AddChar.exists_apply_ne_zero (a := (1 : F))).mpr one_ne_zero
  have hψ : ψ ≠ 1 := fun h => hψ1 (by rw [h]; rfl)
  obtain ⟨β, hβ⟩ := exists_beta hδ
  have hirr := theta_mem_blocksIrr hψ hδ hβ
  have hcl := blocksVChar_isClassFunction (theta_mem_blocksVChar ψ δ β)
  refine ⟨theta ψ δ β, hirr, theta_one hδ, ?_, ?_, ?_⟩
  · intro g hg1 hgo
    apply theta_eq_zero hδ
    · intro h
      exact hg1 (eq_one_of_mul_self_eq_one_of_orderOf_dvd_odd h odd_card_sub_one hgo)
    · intro h
      exact hg1 (orderOf_eq_one_iff.mp (Nat.eq_one_of_dvd_coprimes coprime_card_sub_add hgo h))
  · intro g hg
    have hgg : g * g = 1 := by
      have := pow_orderOf_eq_one g
      rwa [hg, sq] at this
    obtain ⟨k, hk⟩ := exists_conj_mem_unipSL hgg
    have hk1 : k⁻¹ * g * k ≠ 1 := by
      intro h
      rw [← orderOf_conj' g k, h, orderOf_one] at hg
      omega
    have := hcl g k⁻¹
    rw [inv_inv] at this
    rw [← this]
    exact theta_unip hψ hδ hk hk1
  · intro g hg
    by_contra hcon
    push_neg at hcon
    obtain ⟨h1, h2, h3⟩ := hcon
    apply hg
    apply theta_eq_zero hδ _ h3
    intro hgg
    have hd : orderOf g ∣ 2 := orderOf_dvd_of_pow_eq_one (by rw [sq]; exact hgg)
    rcases (Nat.dvd_prime Nat.prime_two).mp hd with h | h
    · exact h1 (orderOf_eq_one_iff.mp h)
    · exact h2 h

end CDCompact.EvenChar
