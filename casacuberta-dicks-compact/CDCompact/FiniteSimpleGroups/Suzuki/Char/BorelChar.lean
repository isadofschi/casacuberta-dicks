/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.Unipotent

/-!
# The character `η = Ind_S^B ψ` of the Borel subgroup

`B = T S`, `B = {h(κ) u(a,b)}` (`eB`), `h(κ)⁻¹ u(a,b) h(κ) = u(sa(κ) a, b/sb(κ))`. With `ψ` from
`exists_psi`, `η = Ind_S^B ψ` satisfies (`exists_eta`):
* `η` is irreducible (`⟨η, η⟩_B = ⟨ψ, η|_S⟩_S = 2ψ(1)²/q = 1`), of degree `(q−1)r/2`;
* `η = 0` off `S`, `η(u(0,b)) = −r/2` for `b ≠ 0` (involutions), `η(ρ) = cψ(1)` with `c² = −1`
  (so `η ≠ η̄`);
* `ζ`-property: a class function `f` of `B` orthogonal to `η` and `η̄` has `Σ_b f(u(0,b)) ε(b) = 0`
  (`ψ + ψ̄ = r ε` on `Z` and `0` elsewhere on `S`).
No classification of the irreducible characters of `B` is needed.
-/

open CDCompact.Suzuki CFSG CFSG.TwoRankLowerBound.Helpers CDCompact.TIInduction
open scoped BigOperators Classical

noncomputable section

namespace CDCompact.SuzukiChar

variable {n : ℕ}

/-! ### Field helpers -/

theorem sum_units_eq {M : Type*} [AddCommGroup M] (g : Fq n → M) :
    ∑ μ : (Fq n)ˣ, g μ = ∑ x : Fq n, g x - g 0 := by
  rw [← Finset.add_sum_erase Finset.univ g (Finset.mem_univ 0), add_sub_cancel_left,
    Finset.sum_subtype (Finset.univ.erase (0 : Fq n)) (p := fun x => x ≠ 0)
      (fun x => by simp)]
  exact Fintype.sum_equiv unitsEquivNeZero _ _ (fun _ => rfl)

/-- `μ ↦ μ^θ` permutes the units. -/
noncomputable def thetaUnits (n : ℕ) : (Fq n)ˣ ≃ (Fq n)ˣ :=
  Equiv.ofBijective (fun μ => Units.mk0 ((μ : Fq n) ^ 2 ^ (n + 1)) (pow_ne_zero _ μ.ne_zero))
    (by
      refine (Finite.injective_iff_bijective).mp ?_
      intro μ ν h
      have := congrArg Units.val h
      simp only [Units.val_mk0] at this
      exact Units.ext (theta_bijective.1 this))

theorem theta_unit_eq_one {μ : (Fq n)ˣ} (h : (μ : Fq n) ^ 2 ^ (n + 1) = 1) : μ = 1 := by
  apply Units.ext
  apply theta_bijective.1
  simp only [h, Units.val_one, one_pow]

theorem theta_div_sq_eq_one (hn : 1 ≤ n) {μ : (Fq n)ˣ}
    (h : (μ : Fq n) ^ 2 ^ (n + 1) / (μ : Fq n) ^ 2 = 1) : μ = 1 := by
  let e := powCoprime (coprime_card_units_theta_sub_two hn)
  have hsplit : 2 ^ (n + 1) = (2 ^ (n + 1) - 2) + 2 := by
    have : 2 ≤ 2 ^ (n + 1) := by
      calc 2 = 2 ^ 1 := by norm_num
        _ ≤ 2 ^ (n + 1) := Nat.pow_le_pow_right (by norm_num) (by omega)
    omega
  have hne : (μ : Fq n) ^ 2 ≠ 0 := pow_ne_zero _ μ.ne_zero
  have h1 : e μ = e 1 := by
    apply Units.ext
    change ((μ ^ (2 ^ (n + 1) - 2) : (Fq n)ˣ) : Fq n) = ((1 ^ (2 ^ (n + 1) - 2) : (Fq n)ˣ) : Fq n)
    rw [one_pow, Units.val_one, Units.val_pow_eq_pow_val]
    rw [hsplit, pow_add, mul_div_assoc, div_self hne, mul_one] at h
    exact h
  exact e.injective h1

/-! ### `B` as `T × S` -/

theorem hB_mul_uB (κ : (Fq n)ˣ) (a b : Fq n) : (hB κ * uB a b : ↥(B n)) =
    ⟨h n κ * u n a b, mem_B.mpr ⟨κ, a, b, rfl⟩⟩ := rfl

/-- `𝔽_q^× × 𝔽_q × 𝔽_q ≃ B`. -/
noncomputable def eB (n : ℕ) : (Fq n)ˣ × Fq n × Fq n ≃ ↥(B n) :=
  Equiv.ofBijective (fun p => hB p.1 * uB p.2.1 p.2.2)
    ⟨fun ⟨κ, a, b⟩ ⟨μ, c, d⟩ hx => by
      obtain ⟨h1, h2, h3⟩ := h_mul_u_inj.mp (congrArg Subtype.val hx)
      exact Prod.ext h1 (Prod.ext h2 h3),
    fun ⟨x, hx⟩ => by
      obtain ⟨κ, a, b, rfl⟩ := mem_B.mp hx
      exact ⟨(κ, a, b), rfl⟩⟩

theorem sum_B {M : Type*} [AddCommMonoid M] (f : ↥(B n) → M) :
    ∑ x, f x = ∑ κ : (Fq n)ˣ, ∑ a : Fq n, ∑ b : Fq n, f (hB κ * uB a b) := by
  rw [← Fintype.sum_equiv (eB n) (fun p => f (hB p.1 * uB p.2.1 p.2.2)) f (fun _ => rfl),
    Fintype.sum_prod_type]
  exact Finset.sum_congr rfl fun κ _ => Fintype.sum_prod_type _

instance SB_normal : (SB n).Normal :=
  (Subgroup.normal_subgroupOf_iff_le_normalizer S_le_B).mpr B_le_normalizer_S

/-- The `a`-scaling of `h(κ)⁻¹ u(a,b) h(κ)`. -/
noncomputable def sa (κ : (Fq n)ˣ) : Fq n :=
  ((κ⁻¹ : (Fq n)ˣ) : Fq n) ^ 2 ^ (n + 1) / ((κ⁻¹ : (Fq n)ˣ) : Fq n) ^ 2

/-- The `b`-scaling of `h(κ)⁻¹ u(a,b) h(κ)`. -/
noncomputable def sb (κ : (Fq n)ˣ) : Fq n := ((κ⁻¹ : (Fq n)ˣ) : Fq n) ^ 2 ^ (n + 1)

theorem hB_inv_conj (κ : (Fq n)ˣ) (a b : Fq n) :
    (hB κ)⁻¹ * uB a b * hB κ = uB (sa κ * a) (b / sb κ) := by
  apply Subtype.ext
  simp only [Subgroup.coe_mul, Subgroup.coe_inv, coe_hB, coe_uB]
  have := h_conj_u κ⁻¹ a b
  rw [h_inv, inv_inv] at this
  exact this

theorem sa_ne_zero (κ : (Fq n)ˣ) : sa κ ≠ 0 :=
  div_ne_zero (pow_ne_zero _ (Units.ne_zero _)) (pow_ne_zero _ (Units.ne_zero _))

theorem sa_eq_one_iff (hn : 1 ≤ n) (κ : (Fq n)ˣ) : sa κ = 1 ↔ κ = 1 := by
  constructor
  · intro h
    have := theta_div_sq_eq_one hn h
    exact inv_eq_one.mp this
  · rintro rfl
    simp [sa]

theorem div_sb (κ : (Fq n)ˣ) (b : Fq n) : b / sb κ = b * (κ : Fq n) ^ 2 ^ (n + 1) := by
  simp only [sb, Units.val_inv_eq_inv_val, inv_pow, div_inv_eq_mul]

/-! ### Induction from `S` to `B` -/

/-- `Ind_S^B φ (u(a,b)) = Σ_κ φ(u(sa(κ)a, b/sb(κ)))` for a class function `φ` of `S`. -/
theorem ind_SB_uB (φ : ↥(SB n) → ℂ) (hφ : ∀ x g : ↥(SB n), φ (g * x * g⁻¹) = φ x)
    (a b : Fq n) :
    inducedFunction (SB n) φ (uB a b) = ∑ κ : (Fq n)ˣ, φ (uS (sa κ * a) (b / sb κ)) := by
  unfold inducedFunction
  rw [sum_B, card_SB]
  have hterm : ∀ (κ : (Fq n)ˣ) (c d : Fq n),
      (if hm : (hB κ * uB c d)⁻¹ * uB a b * (hB κ * uB c d) ∈ SB n then
        φ ⟨(hB κ * uB c d)⁻¹ * uB a b * (hB κ * uB c d), hm⟩ else 0) =
      φ (uS (sa κ * a) (b / sb κ)) := by
    intro κ c d
    have e : (hB κ * uB c d)⁻¹ * uB a b * (hB κ * uB c d) =
        (((uS c d)⁻¹ * uS (sa κ * a) (b / sb κ) * ((uS c d)⁻¹)⁻¹ : ↥(SB n)) : ↥(B n)) := by
      simp only [inv_inv, Subgroup.coe_mul, Subgroup.coe_inv, coe_uS']
      rw [← hB_inv_conj]
      group
    have hm : (hB κ * uB c d)⁻¹ * uB a b * (hB κ * uB c d) ∈ SB n := by
      rw [e]; exact Subtype.mem _
    simp only [hm, ↓reduceDIte]
    rw [← hφ (uS (sa κ * a) (b / sb κ)) (uS c d)⁻¹]
    congr 1
    exact Subtype.ext e
  simp only [hterm, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Nat.card_eq_fintype_card,
    card_Fq]
  rw [Finset.mul_sum]
  refine Finset.sum_congr rfl fun κ _ => ?_
  have hq : ((2 : ℂ) ^ (2 * n + 1)) ≠ 0 := pow_ne_zero _ two_ne_zero
  push_cast
  field_simp

theorem ind_class (H : Subgroup ↥(B n)) (φ : H → ℂ) : BlocksIsClassFunction (inducedFunction H φ) :=
  fun x g => inducedFunction_conjugate H φ x g

/-! ### `η` -/

/-- **The character `η` of `B`.** -/
theorem exists_eta (hn : 1 ≤ n) :
    ∃ η : ↥(B n) → ℂ, η ∈ BlocksIrr ↥(B n) ∧
      2 * η 1 = ((2 ^ (2 * n + 1) - 1 : ℕ) : ℂ) * 2 ^ (n + 1) ∧
      (∀ x : ↥(B n), x ∉ SB n → η x = 0) ∧
      (∀ b : Fq n, b ≠ 0 → 2 * η (uB 0 b) = -2 ^ (n + 1)) ∧
      η (uB 1 0) ≠ starRingEnd ℂ (η (uB 1 0)) ∧
      (∀ f : ↥(B n) → ℂ, BlocksIsClassFunction f → BlocksInnerProduct f η = 0 →
        BlocksInnerProduct f (fun x => starRingEnd ℂ (η x)) = 0 →
        ∑ b : Fq n, f (uB 0 b) * ε n b = 0) := by
  obtain ⟨ψ, hψ, hψ1, c, hcc, hval⟩ := exists_psi n
  have hψc : ∀ x g : ↥(SB n), ψ (g * x * g⁻¹) = ψ x := fun x g => psi_class hψ x g
  obtain ⟨d, hd0, hd⟩ := blocksIrr_one_eq_nat hψ
  obtain ⟨η, hη⟩ : ∃ η, η = inducedFunction (SB n) ψ := ⟨_, rfl⟩
  have hcabs : c * starRingEnd ℂ c = 1 := by
    have h1 : Complex.normSq c = 1 := by
      have := congrArg Complex.normSq hcc
      rw [map_mul, Complex.normSq_neg, Complex.normSq_one] at this
      nlinarith [Complex.normSq_nonneg c]
    rw [Complex.mul_conj, h1, Complex.ofReal_one]
  have hcbar : starRingEnd ℂ c = -c := by
    have : c * (starRingEnd ℂ c + c) = 0 := by linear_combination hcabs + hcc
    rcases mul_eq_zero.mp this with h | h
    · exact absurd h (by intro h0; rw [h0, mul_zero] at hcc; norm_num at hcc)
    · exact eq_neg_of_add_eq_zero_left h
  have hεconj : ∀ b, starRingEnd ℂ (ε n b) = ε n b := by
    intro b; rcases ε_eq_or b with h | h <;> rw [h] <;> simp
  -- values of `η` on `S`
  have hη0 : ∀ b : Fq n, η (uB 0 b) = ψ 1 * ∑ κ : (Fq n)ˣ, ε n (b * (κ : Fq n) ^ 2 ^ (n + 1)) := by
    intro b
    rw [hη, ind_SB_uB ψ hψc, Finset.mul_sum]
    refine Finset.sum_congr rfl fun κ _ => ?_
    rw [mul_zero, hval, ite_eq_left rfl, div_sb, mul_comm]
  have hη1 : ∀ b : Fq n, η (uB 1 b) = c * ε n b * ψ 1 := by
    intro b
    rw [hη, ind_SB_uB ψ hψc]
    rw [Finset.sum_eq_single (1 : (Fq n)ˣ)]
    · rw [(sa_eq_one_iff hn 1).mpr rfl, mul_one, hval, ite_eq_right one_ne_zero, ite_eq_left rfl, div_sb,
        Units.val_one, one_pow, mul_one]
    · intro κ _ hκ
      rw [mul_one, hval, ite_eq_right (sa_ne_zero κ), ite_eq_right (mt (sa_eq_one_iff hn κ).mp hκ)]
    · intro h; exact absurd (Finset.mem_univ _) h
  -- the sum `Σ_κ ε(b κ^θ)`
  have hsumκ : ∀ b : Fq n, ∑ κ : (Fq n)ˣ, ε n (b * (κ : Fq n) ^ 2 ^ (n + 1)) =
      ∑ μ : (Fq n)ˣ, ε n (b * μ) :=
    fun b => Fintype.sum_equiv (thetaUnits n) _ _ (fun _ => rfl)
  have hsumμ : ∀ b : Fq n, ∑ μ : (Fq n)ˣ, ε n (b * μ) =
      (if b = 0 then (2 ^ (2 * n + 1) : ℂ) else 0) - 1 := by
    intro b
    rw [sum_units_eq (fun x => ε n (b * x)), sum_ε_mul, mul_zero, ε_zero]
  have hψ1' : ψ 1 = (d : ℂ) := hd
  -- irreducibility
  have hηv : η ∈ BlocksVChar ↥(B n) := hη ▸
    inducedFunction_mem_blocksVChar _ (AddSubgroup.subset_closure hψ)
  have hηcl : BlocksIsClassFunction η := hη ▸ ind_class _ _
  have hnorm : BlocksInnerProduct η η = 1 := by
    have hfr := blocksInnerProduct_inducedFunction_left (SB n) ψ η hηcl
    rw [← hη] at hfr
    rw [hfr]
    simp only [BlocksInnerProduct]
    rw [sum_SB, card_SB]
    have hrow : ∀ a : Fq n, ∑ b : Fq n, ψ (uS a b) * starRingEnd ℂ (η (uS a b)) =
        if a = 0 ∨ a = 1 then (2 ^ (2 * n + 1) : ℂ) * (d * d) else 0 := by
      intro a
      have hcard : (Finset.univ : Finset (Fq n)).card = 2 ^ (2 * n + 1) := by
        rw [Finset.card_univ, ← Nat.card_eq_fintype_card, card_Fq]
      by_cases h0 : a = 0
      · subst h0
        simp only [coe_uS', hval, ↓reduceIte, true_or, hη0, hsumκ, map_mul, map_sum, hεconj,
          hψ1', map_natCast]
        have : ∀ b : Fq n, ε n b * (d : ℂ) * ((d : ℂ) * ∑ μ : (Fq n)ˣ, ε n (b * μ)) =
            (d * d : ℂ) * ∑ μ : (Fq n)ˣ, ε n (b * (1 + μ)) := by
          intro b
          rw [Finset.mul_sum, Finset.mul_sum, Finset.mul_sum]
          refine Finset.sum_congr rfl fun μ _ => ?_
          rw [mul_add, mul_one, ε_add]; ring
        rw [Finset.sum_congr rfl fun b _ => this b, ← Finset.mul_sum, Finset.sum_comm]
        have hinner : ∀ μ : (Fq n)ˣ, ∑ b : Fq n, ε n (b * (1 + μ)) =
            if μ = 1 then (2 ^ (2 * n + 1) : ℂ) else 0 := by
          intro μ
          rw [show (fun b : Fq n => ε n (b * (1 + μ))) = fun b => ε n ((1 + (μ : Fq n)) * b) from
            funext fun b => by rw [mul_comm], sum_ε_mul]
          congr 1
          apply propext
          constructor
          · intro h
            apply Units.ext
            have : (μ : Fq n) = -1 := eq_neg_of_add_eq_zero_right h
            rw [this, CharTwo.neg_eq, Units.val_one]
          · rintro rfl; rw [Units.val_one, add_self]
        simp only [hinner, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte]
        ring
      by_cases h1 : a = 1
      · subst h1
        simp only [coe_uS', hval, one_ne_zero, ↓reduceIte, or_true, hη1, map_mul, hεconj,
          hψ1', map_natCast, hcbar]
        have : ∀ b : Fq n, c * ε n b * (d : ℂ) * (-c * ε n b * d) = d * d := by
          intro b
          have := ε_mul_self b
          linear_combination (-(d * d : ℂ) * (ε n b * ε n b)) * hcc + (d * d : ℂ) * this
        simp only [this, Finset.sum_const, hcard, nsmul_eq_mul]; push_cast; ring
      · simp only [coe_uS', hval, h0, h1, ↓reduceIte, or_self, zero_mul, Finset.sum_const_zero]
    simp only [hrow]
    rw [Fintype.sum_eq_add 0 1 zero_ne_one (fun x hx => by simp [hx.1, hx.2])]
    simp only [true_or, or_true, ↓reduceIte]
    have hdd : (2 * d : ℂ) * (2 * d) = 2 * 2 ^ (2 * n + 1) := by
      have : (2 * d : ℂ) = 2 ^ (n + 1) := by rw [← hψ1']; exact hψ1
      rw [this, ← pow_add, show n + 1 + (n + 1) = (2 * n + 1) + 1 by ring, pow_succ]; ring
    have hq : (2 ^ (2 * n + 1) : ℂ) ≠ 0 := pow_ne_zero _ two_ne_zero
    push_cast
    rw [inv_mul_eq_one₀ (pow_ne_zero _ hq)]
    linear_combination (-(2 ^ (2 * n + 1) : ℂ) / 2) * hdd
  have hηirr : η ∈ BlocksIrr ↥(B n) := by
    apply mem_blocksIrr_of_norm_one' hηv hnorm
    rw [hη, inducedFunction_one, hψ1']
    have e : ((Nat.card ↥(B n) : ℂ) / Nat.card ↥(SB n) * d) =
        ((Nat.card ↥(B n) / Nat.card ↥(SB n) * d : ℝ) : ℂ) := by push_cast; ring
    rw [e, Complex.ofReal_re]
    have hd' : (0 : ℝ) < d := by exact_mod_cast hd0
    have hB0 : (0 : ℝ) < Nat.card ↥(B n) := by exact_mod_cast Nat.card_pos
    have hS0 : (0 : ℝ) < Nat.card ↥(SB n) := by exact_mod_cast Nat.card_pos
    exact mul_pos (div_pos hB0 hS0) hd'
  refine ⟨η, hηirr, ?_, ?_, ?_, ?_, ?_⟩
  · -- degree
    rw [hη, inducedFunction_one, card_B, card_SB]
    have hq1 : 1 ≤ 2 ^ (2 * n + 1) := Nat.one_le_two_pow
    have hq : (2 ^ (2 * n + 1) : ℂ) ≠ 0 := pow_ne_zero _ two_ne_zero
    push_cast [hq1]
    field_simp
    rw [← hψ1]
    ring
  · intro x hx
    rw [hη]; exact inducedFunction_eq_zero_of_normal _ _ hx
  · intro b hb
    rw [hη0, hsumκ, hsumμ, ite_eq_right hb, zero_sub, mul_neg_one, mul_neg, hψ1]
  · rw [hη1, ε_zero, mul_one, map_mul, hcbar, hψ1']
    intro h
    have hd' : (d : ℂ) ≠ 0 := by exact_mod_cast hd0.ne'
    have : c * d * 2 = 0 := by rw [map_natCast] at h; linear_combination h
    rcases mul_eq_zero.mp this with h | h
    · rcases mul_eq_zero.mp h with h | h
      · rw [h, mul_zero] at hcc; norm_num at hcc
      · exact hd' h
    · norm_num at h
  · intro f hf h1 h2
    -- `⟨f|_S, ψ⟩ = 0` and `⟨f|_S, ψ̄⟩ = 0`
    have e1 : BlocksInnerProduct (fun x : ↥(SB n) => f x) ψ = 0 := by
      have := bip_conj_symm η f
      rw [hη, blocksInnerProduct_inducedFunction_left _ _ _ hf] at this
      rw [← bip_conj_symm, this, ← hη, h1]
    have e2 : BlocksInnerProduct (fun x : ↥(SB n) => f x) (fun x => starRingEnd ℂ (ψ x)) = 0 := by
      have hηbar : (fun x => starRingEnd ℂ (η x)) =
          inducedFunction (SB n) (fun x => starRingEnd ℂ (ψ x)) := by
        funext x; rw [hη, conj_inducedFunction]
      have := bip_conj_symm (fun x => starRingEnd ℂ (η x)) f
      rw [hηbar, blocksInnerProduct_inducedFunction_left _ _ _ hf] at this
      rw [← bip_conj_symm, this, ← hηbar, h2]
    have hsum := congrArg₂ (· + ·) e1 e2
    simp only [BlocksInnerProduct, add_zero, ← mul_add, ← Finset.sum_add_distrib] at hsum
    rw [sum_SB] at hsum
    have hrow : ∀ a : Fq n, ∑ b : Fq n, f (uS a b) * (starRingEnd ℂ (ψ (uS a b)) +
        starRingEnd ℂ (starRingEnd ℂ (ψ (uS a b)))) =
        if a = 0 then 2 * d * ∑ b : Fq n, f (uB 0 b) * ε n b else 0 := by
      intro a
      by_cases h0 : a = 0
      · subst h0
        simp only [hval, ↓reduceIte, map_mul, hεconj, hψ1', map_natCast,
          coe_uS', Finset.mul_sum]
        exact Finset.sum_congr rfl fun b _ => by ring
      by_cases h1 : a = 1
      · subst h1
        simp only [hval, one_ne_zero, ↓reduceIte, map_mul, hεconj, hψ1', map_natCast,
          hcbar, map_neg]
        exact Finset.sum_eq_zero fun b _ => by ring
      · simp only [hval, h0, h1, ↓reduceIte, map_zero, mul_zero, add_zero, Finset.sum_const_zero]
    simp only [hrow, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte] at hsum
    have hc : (Nat.card ↥(SB n) : ℂ)⁻¹ ≠ 0 := inv_ne_zero (by exact_mod_cast Nat.card_pos.ne')
    have hd' : (2 * d : ℂ) ≠ 0 := mul_ne_zero two_ne_zero (by exact_mod_cast hd0.ne')
    rcases mul_eq_zero.mp hsum with h | h
    · exact absurd h hc
    · rcases mul_eq_zero.mp h with h | h
      · exact absurd h hd'
      · exact h

end CDCompact.SuzukiChar

end
