/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.Trace
import CDCompact.Shared.RepresentationTheory.TIInduction

/-!
# The irreducible characters of `S` over `ε`

`S = {u(a,b)}` (Sylow `2` of `Sz(q)`), seen as the subgroup `SB = S ⊓ B` of `B` (to induce to
`B` later). `u(a,b) u(c,d) = u(a+c, b+d+ac^θ)`, `Z = Z(S) = {u(0,b)}`, `ρ = u(1,0)`,
`ρ² = u(0,1)`, `u(c,0) u(a,b) u(c,0)⁻¹ = u(a, b + ac^θ + ca^θ)`.

**`exists_psi`**: there is an irreducible character `ψ` of `S` with
`ψ(u(a,b)) = ε(b)ψ(1)` for `a = 0`, `= cε(b)ψ(1)` for `a = 1` (`c² = −1`), `= 0` otherwise, and
`2ψ(1) = r`. Route (no Weil representation, no Lagrangian): `ψ` is an irreducible constituent of
`Ind_Z^S ε`; `Z` is central, so `ψ = ψ(1)ε` on `Z` (Schur + orthogonality on `Z`); `ρ` is central
modulo `ker ε` (its commutators are `u(0, c + c^θ)`), so it acts by a scalar `c` with
`c² = ε(1) = −1`; for `a ∉ {0,1}` conjugation by some `u(c,0)` multiplies `u(a,b)` by a central
`u(0,x)` with `ε(x) = −1` (`exists_ε_eq_neg_one`), so `ψ(u(a,b)) = 0`; the norm gives
`2qψ(1)² = q²`.
-/

open CDCompact.Suzuki CFSG CFSG.TwoRankLowerBound.Helpers CDCompact.TIInduction
open scoped BigOperators Classical

noncomputable section

namespace CDCompact.SuzukiChar

variable {n : ℕ}

/-! ### `S` inside `B` -/

/-- `S` as a subgroup of `B`. -/
abbrev SB (n : ℕ) : Subgroup ↥(B n) := (S n).subgroupOf (B n)

/-- `u(a, b)` as an element of `B`. -/
def uB (a b : Fq n) : ↥(B n) := ⟨u n a b, u_mem_B a b⟩

/-- `h(κ)` as an element of `B`. -/
def hB (κ : (Fq n)ˣ) : ↥(B n) := ⟨h n κ, h_mem_B κ⟩

theorem uB_mem (a b : Fq n) : uB a b ∈ SB n := Subgroup.mem_subgroupOf.mpr (u_mem_S a b)

/-- `u(a, b)` as an element of `S ≤ B`. -/
def uS (a b : Fq n) : ↥(SB n) := ⟨uB a b, uB_mem a b⟩

@[simp] theorem coe_uS (a b : Fq n) : ((uS a b : ↥(B n)) : G n) = u n a b := rfl
@[simp] theorem coe_uS' (a b : Fq n) : ((uS a b : ↥(B n))) = uB a b := rfl
@[simp] theorem coe_uB (a b : Fq n) : ((uB a b : ↥(B n)) : G n) = u n a b := rfl
@[simp] theorem coe_hB (κ : (Fq n)ˣ) : ((hB κ : ↥(B n)) : G n) = h n κ := rfl

theorem uS_mul (a b c d : Fq n) :
    uS a b * uS c d = uS (a + c) (b + d + a * c ^ 2 ^ (n + 1)) :=
  Subtype.ext (Subtype.ext (u_mul_u a b c d))

theorem uS_inj {a b c d : Fq n} : uS a b = uS c d ↔ a = c ∧ b = d := by
  rw [← u_inj]
  exact ⟨fun h => congrArg (fun x : ↥(SB n) => ((x : ↥(B n)) : G n)) h,
    fun h => Subtype.ext (Subtype.ext h)⟩

@[simp] theorem uS_zero_zero : uS (0 : Fq n) 0 = 1 :=
  Subtype.ext (Subtype.ext u_zero_zero)

theorem uS_zero_mul (b d : Fq n) : uS 0 b * uS 0 d = uS 0 (b + d) :=
  Subtype.ext (Subtype.ext (u_zero_mul_u_zero b d))

theorem uS_mul_zero (a b d : Fq n) : uS a b * uS 0 d = uS a (b + d) :=
  Subtype.ext (Subtype.ext (u_mul_u_zero a b d))

theorem uS_zero_inv (b : Fq n) : (uS 0 b)⁻¹ = uS 0 b := by
  apply inv_eq_of_mul_eq_one_right
  rw [uS_zero_mul, add_self, uS_zero_zero]

theorem exists_uS (x : ↥(SB n)) : ∃ a b, x = uS a b := by
  obtain ⟨a, b, hab⟩ := mem_S.mp (Subgroup.mem_subgroupOf.mp x.2)
  exact ⟨a, b, Subtype.ext (Subtype.ext hab.symm)⟩

/-- `𝔽_q × 𝔽_q ≃ S`. -/
noncomputable def eS (n : ℕ) : Fq n × Fq n ≃ ↥(SB n) :=
  Equiv.ofBijective (fun p => uS p.1 p.2)
    ⟨fun p p' h => Prod.ext (uS_inj.mp h).1 (uS_inj.mp h).2, fun x => by
      obtain ⟨a, b, rfl⟩ := exists_uS x; exact ⟨(a, b), rfl⟩⟩

theorem sum_SB {M : Type*} [AddCommMonoid M] (f : ↥(SB n) → M) :
    ∑ x, f x = ∑ a : Fq n, ∑ b : Fq n, f (uS a b) := by
  rw [← Fintype.sum_prod_type']
  exact (Fintype.sum_equiv (eS n) _ _ (fun _ => rfl)).symm

theorem card_SB : Nat.card ↥(SB n) = (2 ^ (2 * n + 1)) ^ 2 := by
  rw [← Nat.card_congr (eS n), Nat.card_prod, card_Fq, sq]

theorem uS_zero_mem_center (b : Fq n) : uS 0 b ∈ Subgroup.center ↥(SB n) := by
  rw [Subgroup.mem_center_iff]
  intro g
  obtain ⟨c, d, rfl⟩ := exists_uS g
  rw [uS_mul_zero, uS_mul, zero_add, zero_mul, add_zero, add_comm d b]

/-- `u(c,0) u(a,b) u(c,0)⁻¹ = u(0, ac^θ + ca^θ) u(a,b)`. -/
theorem uS_conj (a b c : Fq n) :
    uS c 0 * uS a b * (uS c 0)⁻¹ = uS 0 (a * c ^ 2 ^ (n + 1) + c * a ^ 2 ^ (n + 1)) * uS a b := by
  apply Subtype.ext; apply Subtype.ext
  simp only [Subgroup.coe_mul, Subgroup.coe_inv, coe_uS]
  rw [u_inv, u_mul_u, u_mul_u, u_mul_u, u_inj]
  have h2 : (2 : Fq n) = 0 := two_eq_zero
  constructor
  · linear_combination c * h2
  · linear_combination (c * c ^ 2 ^ (n + 1)) * h2

/-- `u(c,d) ρ u(c,d)⁻¹ = ρ u(0, c + c^θ)`. -/
theorem ρS_conj (c d : Fq n) :
    uS c d * uS 1 0 * (uS c d)⁻¹ = uS 1 0 * uS 0 (c + c ^ 2 ^ (n + 1)) := by
  apply Subtype.ext; apply Subtype.ext
  simp only [Subgroup.coe_mul, Subgroup.coe_inv, coe_uS]
  rw [u_conj_u, u_mul_u_zero, traceθ_apply, zero_add]

/-! ### The subgroup `Z` and the character `ε` on it -/

/-- `Z = {u(0,b)}` inside `S`. -/
def ZS (n : ℕ) : Subgroup ↥(SB n) where
  carrier := {x | ∃ b, x = uS 0 b}
  one_mem' := ⟨0, uS_zero_zero.symm⟩
  mul_mem' := by
    rintro _ _ ⟨b, rfl⟩ ⟨d, rfl⟩
    exact ⟨b + d, uS_zero_mul b d⟩
  inv_mem' := by
    rintro _ ⟨b, rfl⟩
    exact ⟨b, uS_zero_inv b⟩

theorem uS_zero_mem_ZS (b : Fq n) : uS 0 b ∈ ZS n := ⟨b, rfl⟩

/-- `𝔽_q ≃ Z`. -/
noncomputable def eZ (n : ℕ) : Fq n ≃ ↥(ZS n) :=
  Equiv.ofBijective (fun b => ⟨uS 0 b, uS_zero_mem_ZS b⟩)
    ⟨fun _ _ h => (uS_inj.mp (congrArg Subtype.val h)).2, fun ⟨_, b, hb⟩ =>
      ⟨b, Subtype.ext hb.symm⟩⟩

theorem sum_ZS {M : Type*} [AddCommMonoid M] (f : ↥(ZS n) → M) :
    ∑ z, f z = ∑ b : Fq n, f ⟨uS 0 b, uS_zero_mem_ZS b⟩ :=
  (Fintype.sum_equiv (eZ n) _ _ (fun _ => rfl)).symm

theorem card_ZS : Nat.card ↥(ZS n) = 2 ^ (2 * n + 1) := by
  rw [← Nat.card_congr (eZ n), card_Fq]

/-- The `b`-coordinate of an element of `Z`. -/
noncomputable def zb (z : ↥(ZS n)) : Fq n := (eZ n).symm z

theorem zb_eZ (b : Fq n) : zb (eZ n b) = b := (eZ n).symm_apply_apply b

theorem eZ_zb (z : ↥(ZS n)) : eZ n (zb z) = z := (eZ n).apply_symm_apply z

theorem coe_eZ (b : Fq n) : ((eZ n b : ↥(ZS n)) : ↥(SB n)) = uS 0 b := rfl

/-- `ε` as a linear character of `Z`. -/
noncomputable def εZ (n : ℕ) : ↥(ZS n) →* ℂ where
  toFun z := ε n (zb z)
  map_one' := by
    have : (1 : ↥(ZS n)) = eZ n 0 := Subtype.ext (by rw [coe_eZ, uS_zero_zero]; rfl)
    rw [this, zb_eZ, ε_zero]
  map_mul' z z' := by
    rw [← eZ_zb z, ← eZ_zb z']
    have : eZ n (zb z) * eZ n (zb z') = eZ n (zb z + zb z') :=
      Subtype.ext (by
        simp only [Subgroup.coe_mul, coe_eZ]
        exact uS_zero_mul _ _)
    rw [this, zb_eZ, zb_eZ, zb_eZ, ε_add]

theorem εZ_eZ (b : Fq n) : εZ n (eZ n b) = ε n b := by
  change ε n (zb (eZ n b)) = _
  rw [zb_eZ]

/-! ### The character `ψ` -/

theorem psi_class {ψ : ↥(SB n) → ℂ} (hψ : ψ ∈ BlocksIrr ↥(SB n)) (x g : ↥(SB n)) :
    ψ (g * x * g⁻¹) = ψ x :=
  blocksVChar_isClassFunction (AddSubgroup.subset_closure hψ) x g

/-- An irreducible character of `S` lying over `ε`. -/
theorem exists_psi_over (n : ℕ) :
    ∃ ψ : ↥(SB n) → ℂ, ψ ∈ BlocksIrr ↥(SB n) ∧ ∀ b, ψ (uS 0 b) = ε n b * ψ 1 := by
  set f := inducedFunction (ZS n) (fun z => εZ n z) with hf
  have hfv : f ∈ BlocksVChar ↥(SB n) :=
    inducedFunction_mem_blocksVChar _ (AddSubgroup.subset_closure
      (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (εZ n)))
  have hf1 : f 1 ≠ 0 := by
    rw [hf, inducedFunction_one, map_one, mul_one]
    have h1 : (Nat.card ↥(SB n) : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    have h2 : (Nat.card ↥(ZS n) : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    exact div_ne_zero h1 h2
  obtain ⟨⟨ψ, hψ⟩, hne⟩ := exists_blocksIrr_inner_ne_zero hfv (fun h => hf1 (by rw [h]; rfl))
  refine ⟨ψ, hψ, ?_⟩
  simp only at hne
  rw [hf, blocksInnerProduct_inducedFunction_left _ _ _
    (blocksVChar_isClassFunction (AddSubgroup.subset_closure hψ))] at hne
  -- `ν(b) = ψ(u(0,b))/ψ(1)` is multiplicative with values `±1`
  have h10 : ψ 1 ≠ 0 := blocksIrr_one_ne_zero hψ
  have hmul : ∀ b d : Fq n, ψ (uS 0 (b + d)) * ψ 1 = ψ (uS 0 b) * ψ (uS 0 d) := by
    intro b d
    rw [← uS_zero_mul]
    exact blocksIrr_mul_central hψ (uS_zero_mem_center b) _
  set ν : Fq n → ℂ := fun b => ψ (uS 0 b) / ψ 1 with hν
  have hνmul : ∀ b d, ν (b + d) = ν b * ν d := by
    intro b d
    simp only [hν]
    field_simp
    linear_combination hmul b d
  have hν0 : ν 0 = 1 := by simp only [hν, uS_zero_zero, div_self h10]
  have hνsq : ∀ b, ν b * ν b = 1 := by
    intro b; rw [← hνmul, add_self, hν0]
  have hνpm : ∀ b, ν b = 1 ∨ ν b = -1 := by
    intro b
    have := hνsq b
    have : (ν b - 1) * (ν b + 1) = 0 := by linear_combination this
    rcases mul_eq_zero.mp this with h | h
    · exact Or.inl (sub_eq_zero.mp h)
    · exact Or.inr (eq_neg_of_add_eq_zero_left h)
  have hψν : ∀ b, ψ (uS 0 b) = ν b * ψ 1 := fun b => by simp only [hν]; field_simp
  -- the pairing
  have hsum : ∑ b : Fq n, ε n b * ν b ≠ 0 := by
    intro h0
    apply hne
    simp only [BlocksInnerProduct]
    rw [sum_ZS]
    simp only
    have : ∀ b : Fq n, εZ n ⟨uS 0 b, uS_zero_mem_ZS b⟩ *
        starRingEnd ℂ (ψ (uS 0 b)) = starRingEnd ℂ (ψ 1) * (ε n b * ν b) := by
      intro b
      have e1 : (⟨uS 0 b, uS_zero_mem_ZS b⟩ : ↥(ZS n)) = eZ n b := rfl
      rw [e1, εZ_eZ, hψν]
      rcases hνpm b with h | h <;> rw [h] <;> simp <;> ring
    simp only [this, ← Finset.mul_sum, h0, mul_zero]
  -- hence `ν = ε`
  intro b
  by_contra hb
  apply hsum
  have hb' : ν b ≠ ε n b := by
    intro h; apply hb; rw [hψν, h]
  have hprod : ε n b * ν b = -1 := by
    rcases ε_eq_or b with h | h <;> rcases hνpm b with h' | h' <;> rw [h, h'] at hb' ⊢ <;>
      simp at hb' ⊢
  have hshift : ∑ d : Fq n, ε n d * ν d = ∑ d : Fq n, ε n (d + b) * ν (d + b) :=
    (Fintype.sum_equiv (Equiv.addRight b) _ _ (fun _ => rfl)).symm
  simp only [ε_add, hνmul] at hshift
  have : ∑ d : Fq n, ε n d * ν d = (ε n b * ν b) * ∑ d : Fq n, ε n d * ν d := by
    conv_lhs => rw [hshift]
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun d _ => by ring
  rw [hprod] at this
  linear_combination this / 2

/-- **The character `ψ` of `S`.** -/
theorem exists_psi (n : ℕ) :
    ∃ ψ : ↥(SB n) → ℂ, ψ ∈ BlocksIrr ↥(SB n) ∧ 2 * ψ 1 = 2 ^ (n + 1) ∧
      ∃ c : ℂ, c * c = -1 ∧ ∀ a b : Fq n, ψ (uS a b) =
        if a = 0 then ε n b * ψ 1 else if a = 1 then c * ε n b * ψ 1 else 0 := by
  obtain ⟨ψ, hψ, hZ⟩ := exists_psi_over n
  have h10 : ψ 1 ≠ 0 := blocksIrr_one_ne_zero hψ
  -- `ρ` acts by a scalar
  have hρ : ∀ g : ↥(SB n), ψ (uS 1 0 * g) * ψ 1 = ψ (uS 1 0) * ψ g := by
    apply blocksIrr_mul_eq hψ
    intro g
    obtain ⟨c, d, rfl⟩ := exists_uS g
    refine ⟨uS 0 (c + c ^ 2 ^ (n + 1)), uS_zero_mem_center _, ?_, ρS_conj c d⟩
    rw [hZ, ε_traceθ, one_mul]
  set c := ψ (uS 1 0) / ψ 1 with hc
  have hρ' : ∀ g, ψ (uS 1 0 * g) = c * ψ g := by
    intro g
    have := hρ g
    simp only [hc]
    field_simp
    linear_combination this
  have hcc : c * c = -1 := by
    have h1 := hρ' (uS 1 0)
    rw [uS_mul, add_self, zero_add, one_mul, one_pow, zero_add, hZ, ε_one] at h1
    have h2 : ψ (uS 1 0) = c * ψ 1 := by simp only [hc]; field_simp
    rw [h2] at h1
    have := mul_right_cancel₀ h10 (h1.trans (by ring : c * (c * ψ 1) = (c * c) * ψ 1))
    linear_combination -this
  have hone : ∀ b, ψ (uS 1 b) = c * ε n b * ψ 1 := by
    intro b
    have := hρ' (uS 0 b)
    rw [uS_mul, add_zero, zero_add, zero_pow (by positivity), mul_zero, add_zero, hZ] at this
    rw [this]; ring
  -- vanishing off `C_S(ρ)`
  have hzero : ∀ a b : Fq n, a ≠ 0 → a ≠ 1 → ψ (uS a b) = 0 := by
    intro a b ha0 ha1
    obtain ⟨c', hc'⟩ := exists_ε_eq_neg_one ha0 ha1
    have hcl := psi_class hψ (uS a b) (uS c' 0)
    rw [uS_conj] at hcl
    have hcen := blocksIrr_mul_central hψ
      (uS_zero_mem_center (a * c' ^ 2 ^ (n + 1) + c' * a ^ 2 ^ (n + 1))) (uS a b)
    rw [hcl, hZ, hc'] at hcen
    have : ψ (uS a b) * ψ 1 * 2 = 0 := by linear_combination hcen
    rcases mul_eq_zero.mp this with h | h
    · rcases mul_eq_zero.mp h with h | h
      · exact h
      · exact absurd h h10
    · norm_num at h
  -- the degree from the norm
  have hval : ∀ a b : Fq n, ψ (uS a b) =
      if a = 0 then ε n b * ψ 1 else if a = 1 then c * ε n b * ψ 1 else 0 := by
    intro a b
    split_ifs with h0 h1
    · rw [h0, hZ]
    · rw [h1, hone]
    · exact hzero a b h0 h1
  refine ⟨ψ, hψ, ?_, c, hcc, hval⟩
  obtain ⟨d, hd0, hd⟩ := blocksIrr_one_eq_nat hψ
  have hnorm := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hψ
  simp only [BlocksInnerProduct] at hnorm
  rw [sum_SB] at hnorm
  have hcabs : c * starRingEnd ℂ c = 1 := by
    have h1 : Complex.normSq c = 1 := by
      have := congrArg Complex.normSq hcc
      rw [map_mul, Complex.normSq_neg, Complex.normSq_one] at this
      nlinarith [Complex.normSq_nonneg c]
    rw [Complex.mul_conj, h1, Complex.ofReal_one]
  have hεε : ∀ b, ε n b * starRingEnd ℂ (ε n b) = 1 := by
    intro b; rcases ε_eq_or b with h | h <;> rw [h] <;> simp
  have hrow : ∀ a : Fq n, ∑ b : Fq n, ψ (uS a b) * starRingEnd ℂ (ψ (uS a b)) =
      if a = 0 ∨ a = 1 then (2 ^ (2 * n + 1) : ℂ) * (d * d) else 0 := by
    intro a
    have hcard : (Finset.univ : Finset (Fq n)).card = 2 ^ (2 * n + 1) := by
      rw [Finset.card_univ, ← Nat.card_eq_fintype_card, card_Fq]
    by_cases h0 : a = 0
    · simp only [hval, h0, ↓reduceIte, true_or, map_mul, hd, map_natCast]
      have : ∀ b : Fq n, ε n b * (d : ℂ) * (starRingEnd ℂ (ε n b) * d) = d * d := by
        intro b; linear_combination (d * d : ℂ) * hεε b
      simp only [this, Finset.sum_const, hcard, nsmul_eq_mul]; push_cast; ring
    by_cases h1 : a = 1
    · simp only [hval, h1, one_ne_zero, ↓reduceIte, or_true, map_mul, hd, map_natCast]
      have : ∀ b : Fq n, c * ε n b * (d : ℂ) * (starRingEnd ℂ c * starRingEnd ℂ (ε n b) * d) =
          d * d := by
        intro b; linear_combination (d * d * (ε n b * starRingEnd ℂ (ε n b)) : ℂ) * hcabs +
          (d * d : ℂ) * hεε b
      simp only [this, Finset.sum_const, hcard, nsmul_eq_mul]; push_cast; ring
    · simp only [hval, h0, h1, ↓reduceIte, or_self, map_zero, mul_zero, Finset.sum_const_zero]
  simp only [hrow] at hnorm
  rw [Fintype.sum_eq_add 0 1 zero_ne_one (fun x hx => by simp [hx.1, hx.2])] at hnorm
  simp only [true_or, or_true, ↓reduceIte] at hnorm
  rw [card_SB] at hnorm
  have hq : (2 ^ (2 * n + 1) : ℂ) ≠ 0 := pow_ne_zero _ two_ne_zero
  push_cast at hnorm
  rw [inv_mul_eq_one₀ (pow_ne_zero _ hq)] at hnorm
  have hdd : (2 : ℂ) * (d * d) = 2 ^ (2 * n + 1) :=
    mul_left_cancel₀ hq (by linear_combination -hnorm)
  have hdn : (2 * d) * (2 * d) = 2 ^ (n + 1) * 2 ^ (n + 1) := by
    have h := r_mul_r n
    have : ((2 * d) * (2 * d) : ℂ) = ((2 ^ (n + 1) * 2 ^ (n + 1) : ℕ) : ℂ) := by
      rw [h]; push_cast; linear_combination 2 * hdd
    exact_mod_cast this
  have hdn' : 2 * d = 2 ^ (n + 1) := by
    have := Nat.mul_self_inj.mp hdn
    exact this
  rw [hd]
  exact_mod_cast hdn'

end CDCompact.SuzukiChar

end
