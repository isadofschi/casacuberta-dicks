/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.Linear

/-!
# A non-real irreducible character is constant on each anisotropic torus (C2(d))

Let `A` be an anisotropic torus of `Sz(q)`: cyclic, TI, `C(a) = A` for `a ∈ A^#`, `M = N(A)` with
`|M : A| = 4`, and some `t ∈ M` inverts `A`. Let `χ` be an irreducible character of `Sz(q)` with
`χ ≠ χ̄`. Then (`aniso_const`) `χ = δ` on `A^#` for some `δ ∈ {−1, 0, 1}`.

Proof. For characters `ζ` of `A` put `m(ζ) = ⟨χ|_A, ζ⟩`.
* `M` acts on the characters; `ζ^x = ζ` with `x ∉ A` forces `ζ = 1` (`a ↦ x⁻¹ a x a⁻¹` is onto `A`,
  by the Frobenius property `C(a) = A`).
* TI induction (`inducedFunction_eq_sum_of_TI`): for `β = ζ₁ − ζ₂` with `ζ₂` not `M`-conjugate to
  `ζ₁`, `‖Ind_A^G β‖² = |A|⁻¹ Σ_{x ∈ M} ([ζ₁ = ζ₁^x] + [ζ₂ = ζ₂^x])`; this is `2` for `ζ₁, ζ₂ ≠ 1`
  and `5` for `ζ₁ = 1`.
* `χ` is real on `A` (inverted in `M`), so `χ` and `χ̄` have the same coefficient
  `m(ζ₁) − m(ζ₂)` in `Ind β`. For norm `2`, `Ind β = ±(θ₁ − θ₂)` forces that coefficient to be `0`;
  so `m` is constant on nontrivial characters, and Fourier inversion gives `χ = m(1) − m(ζ)` on `A^#`.
* For norm `5` (`ζ₁ = 1`), Bessel against `1, χ, χ̄` gives `1 + 2δ² ≤ 5`.
-/

open CDCompact.Suzuki CDCompact.Suzuki.Ovoid CFSG CFSG.TwoRankLowerBound.Helpers
  CDCompact.TIInduction
open scoped BigOperators Classical IsMulCommutative

noncomputable section

namespace CDCompact.SuzukiChar

/-! ### Fourier analysis on a finite commutative group -/

section Fourier

variable {Y : Type} [CommGroup Y] [Fintype Y]

/-- A character of `Y` as a function on `Y`. -/
def chr (ζ : AddChar (Additive Y) ℂ) (y : Y) : ℂ := ζ (Additive.ofMul y)

omit [Fintype Y] in
theorem chr_mul (ζ : AddChar (Additive Y) ℂ) (y z : Y) : chr ζ (y * z) = chr ζ y * chr ζ z := by
  simp only [chr, ofMul_mul, AddChar.map_add_eq_mul]

omit [Fintype Y] in
theorem chr_one (ζ : AddChar (Additive Y) ℂ) : chr ζ 1 = 1 := by
  simp only [chr, ofMul_one, AddChar.map_zero_eq_one]

omit [Fintype Y] in
theorem chr_zero (y : Y) : chr (0 : AddChar (Additive Y) ℂ) y = 1 := rfl

theorem conj_chr (ζ : AddChar (Additive Y) ℂ) (y : Y) : starRingEnd ℂ (chr ζ y) = chr ζ y⁻¹ := by
  simp only [chr, ofMul_inv]
  exact (AddChar.map_neg_eq_conj ζ _).symm

/-- `ζ` as a homomorphism `Y →* ℂ`. -/
def chrHom (ζ : AddChar (Additive Y) ℂ) : Y →* ℂ where
  toFun := chr ζ
  map_one' := chr_one ζ
  map_mul' := chr_mul ζ

/-- Orthogonality: `Σ_y ζ(y) conj ξ(y) = |Y|[ζ = ξ]`. -/
theorem orthY (ζ ξ : AddChar (Additive Y) ℂ) :
    ∑ y : Y, chr ζ y * starRingEnd ℂ (chr ξ y) = if ζ = ξ then (Fintype.card Y : ℂ) else 0 := by
  have e : ∀ y : Y, chr ζ y * starRingEnd ℂ (chr ξ y) = (ζ * ξ⁻¹) (Additive.ofMul y) := by
    intro y
    rw [conj_chr]
    simp only [chr, ofMul_inv]
    rfl
  simp only [e]
  have hs : ∑ y : Y, (ζ * ξ⁻¹) (Additive.ofMul y) = ∑ x : Additive Y, (ζ * ξ⁻¹) x :=
    Fintype.sum_equiv Additive.ofMul _ _ (fun _ => rfl)
  have hcard : Fintype.card (Additive Y) = Fintype.card Y := Fintype.card_congr Additive.toMul
  rw [hs, AddChar.sum_eq_ite, hcard]
  have hiff : (ζ * ξ⁻¹ = 0) ↔ ζ = ξ := mul_inv_eq_one
  by_cases h : ζ = ξ
  · rw [ite_eq_left (hiff.mpr h), ite_eq_left h]
  · rw [ite_eq_right (mt hiff.mp h), ite_eq_right h]

/-- Column orthogonality: `Σ_ζ ζ(y) = |Y|[y = 1]`. -/
theorem sum_chr (y : Y) :
    ∑ ζ : AddChar (Additive Y) ℂ, chr ζ y = if y = 1 then (Fintype.card Y : ℂ) else 0 := by
  have := AddChar.sum_apply_eq_ite (Additive.ofMul y)
  have hcard : Fintype.card (Additive Y) = Fintype.card Y := Fintype.card_congr Additive.toMul
  simp only [chr]
  rw [this, hcard]
  simp only [ofMul_eq_zero]

/-- **Fourier.** If `c(ζ) = Σ_y f(y) conj ζ(y)` is the same for all nontrivial `ζ`, then `f` is
constant on `Y ∖ 1`. -/
theorem fourier_const (f : Y → ℂ) (ζ₀ : AddChar (Additive Y) ℂ)
    (hc : ∀ ζ : AddChar (Additive Y) ℂ, ζ ≠ 0 →
      ∑ y : Y, f y * starRingEnd ℂ (chr ζ y) = ∑ y : Y, f y * starRingEnd ℂ (chr ζ₀ y))
    {y₀ : Y} (hy₀ : y₀ ≠ 1) :
    f y₀ = (Fintype.card Y : ℂ)⁻¹ * (∑ y : Y, f y - ∑ y : Y, f y * starRingEnd ℂ (chr ζ₀ y)) := by
  have hY : (Fintype.card Y : ℂ) ≠ 0 := by exact_mod_cast Fintype.card_ne_zero
  -- inversion
  have hinv : ∑ ζ : AddChar (Additive Y) ℂ, (∑ y : Y, f y * starRingEnd ℂ (chr ζ y)) * chr ζ y₀ =
      Fintype.card Y * f y₀ := by
    simp only [Finset.sum_mul]
    rw [Finset.sum_comm]
    have : ∀ y : Y, ∑ ζ : AddChar (Additive Y) ℂ, f y * starRingEnd ℂ (chr ζ y) * chr ζ y₀ =
        f y * ∑ ζ : AddChar (Additive Y) ℂ, chr ζ (y⁻¹ * y₀) := by
      intro y
      rw [Finset.mul_sum]
      refine Finset.sum_congr rfl fun ζ _ => ?_
      rw [conj_chr, chr_mul]; ring
    simp only [this, sum_chr, inv_mul_eq_one, mul_ite, mul_zero, Finset.sum_ite_eq',
      Finset.mem_univ, ↓reduceIte]
    ring
  -- split off the trivial character
  rw [← Finset.add_sum_erase _ _ (Finset.mem_univ (0 : AddChar (Additive Y) ℂ))] at hinv
  have hrest : ∑ ζ ∈ Finset.univ.erase (0 : AddChar (Additive Y) ℂ),
      (∑ y : Y, f y * starRingEnd ℂ (chr ζ y)) * chr ζ y₀ =
      (∑ y : Y, f y * starRingEnd ℂ (chr ζ₀ y)) *
        ∑ ζ ∈ Finset.univ.erase (0 : AddChar (Additive Y) ℂ), chr ζ y₀ := by
    rw [Finset.mul_sum]
    exact Finset.sum_congr rfl fun ζ hζ => by rw [hc ζ (Finset.ne_of_mem_erase hζ)]
  have hsum0 : ∑ ζ ∈ Finset.univ.erase (0 : AddChar (Additive Y) ℂ), chr ζ y₀ = -1 := by
    have := Finset.add_sum_erase Finset.univ (fun ζ : AddChar (Additive Y) ℂ => chr ζ y₀)
      (Finset.mem_univ 0)
    rw [sum_chr, ite_eq_right hy₀, chr_zero] at this
    linear_combination this
  rw [hrest, hsum0] at hinv
  simp only [chr_zero, map_one, mul_one] at hinv
  field_simp
  linear_combination -hinv

end Fourier

/-! ### A TI cyclic subgroup with a Frobenius normalizer (generic) -/

section TorusGeneric

open scoped IsMulCommutative

variable {X : Type} [Group X] [Fintype X] {A : Subgroup X} [IsMulCommutative ↥A]

/-- Conjugation `a ↦ x⁻¹ a x` on `A` by `x ∈ N(A)`. -/
def cA (x : ↥(Subgroup.normalizer (A : Set X))) (a : ↥A) : ↥A :=
  ⟨(x : X)⁻¹ * a * x, by
    have := (Subgroup.mem_normalizer_iff.mp ((Subgroup.normalizer (A : Set X)).inv_mem x.2) a).mp a.2
    simpa using this⟩

omit [Fintype X] [IsMulCommutative ↥A] in
@[simp] theorem coe_cA (x : ↥(Subgroup.normalizer (A : Set X))) (a : ↥A) :
    ((cA x a : ↥A) : X) = (x : X)⁻¹ * a * x := rfl

omit [Fintype X] [IsMulCommutative ↥A] in
theorem cA_mul (x : ↥(Subgroup.normalizer (A : Set X))) (a b : ↥A) :
    cA x (a * b) = cA x a * cA x b := by
  apply Subtype.ext; simp only [coe_cA, Subgroup.coe_mul]; group

omit [Fintype X] [IsMulCommutative ↥A] in
theorem cA_one (x : ↥(Subgroup.normalizer (A : Set X))) : cA x (1 : ↥A) = 1 := by
  apply Subtype.ext; simp

omit [Fintype X] [IsMulCommutative ↥A] in
theorem cA_inv_cA (x : ↥(Subgroup.normalizer (A : Set X))) (a : ↥A) : cA x (cA x⁻¹ a) = a := by
  apply Subtype.ext; simp [mul_assoc]

omit [IsMulCommutative ↥A] in
theorem cA_bij (x : ↥(Subgroup.normalizer (A : Set X))) : Function.Bijective (cA x) := by
  refine (Finite.injective_iff_bijective).mp ?_
  intro a b hab
  have := congrArg Subtype.val hab
  simp only [coe_cA] at this
  exact Subtype.ext (by simpa using this)

/-- The conjugate character `ζ^x`. -/
def cz (x : ↥(Subgroup.normalizer (A : Set X))) (ζ : AddChar (Additive ↥A) ℂ) :
    AddChar (Additive ↥A) ℂ where
  toFun y := ζ (Additive.ofMul (cA x (Additive.toMul y)))
  map_zero_eq_one' := by simp [cA_one]
  map_add_eq_mul' y z := by rw [toMul_add, cA_mul, ofMul_mul, AddChar.map_add_eq_mul]

omit [Fintype X] in
theorem chr_cz (x : ↥(Subgroup.normalizer (A : Set X))) (ζ : AddChar (Additive ↥A) ℂ) (a : ↥A) :
    chr (cz x ζ) a = chr ζ (cA x a) := rfl

omit [Fintype X] [IsMulCommutative ↥A] in
theorem cz_zero (x : ↥(Subgroup.normalizer (A : Set X))) : cz x (0 : AddChar (Additive ↥A) ℂ) = 0 := by
  ext y; rfl

omit [Fintype X] [IsMulCommutative ↥A] in
theorem cz_cz_inv (x : ↥(Subgroup.normalizer (A : Set X))) (ζ : AddChar (Additive ↥A) ℂ) :
    cz x⁻¹ (cz x ζ) = ζ := by
  ext y
  show ζ (Additive.ofMul (cA x (cA x⁻¹ (Additive.toMul y)))) = ζ y
  rw [cA_inv_cA]; rfl

omit [Fintype X] in
theorem cz_of_mem (x : ↥(Subgroup.normalizer (A : Set X))) (hx : (x : X) ∈ A)
    (ζ : AddChar (Additive ↥A) ℂ) : cz x ζ = ζ := by
  ext y
  show ζ (Additive.ofMul (cA x (Additive.toMul y))) = ζ y
  have : cA x (Additive.toMul y) = Additive.toMul y := by
    apply Subtype.ext
    have hc : (⟨x, hx⟩ : ↥A) * Additive.toMul y = Additive.toMul y * ⟨x, hx⟩ := mul_comm _ _
    have hc' := congrArg Subtype.val hc
    simp only [Subgroup.coe_mul] at hc'
    simp only [coe_cA]
    rw [mul_assoc, ← hc', ← mul_assoc, inv_mul_cancel, one_mul]
  rw [this]; rfl

/-- **Fixed-point-freeness on characters**: `ζ^x = ζ` with `x ∉ A` forces `ζ = 1`. -/
theorem cz_fixed (hfr : ∀ a ∈ A, a ≠ 1 → ∀ m : X, a * m = m * a → m ∈ A)
    (x : ↥(Subgroup.normalizer (A : Set X))) (hx : (x : X) ∉ A) (ζ : AddChar (Additive ↥A) ℂ)
    (hζ : cz x ζ = ζ) : ζ = 0 := by
  let comm : ↥A → ↥A := fun a => cA x a * a⁻¹
  have hcomm : Function.Injective comm := by
    intro a b hab
    by_contra hne
    have hc1 : (a * b⁻¹ : ↥A) ≠ 1 := fun h => hne (mul_inv_eq_one.mp h)
    have e : cA x (a * b⁻¹) = a * b⁻¹ := by
      have hab' : cA x a * a⁻¹ = cA x b * b⁻¹ := hab
      have hb : cA x b⁻¹ = (cA x b)⁻¹ := by
        rw [eq_inv_iff_mul_eq_one, ← cA_mul, inv_mul_cancel, cA_one]
      rw [cA_mul, hb]
      calc cA x a * (cA x b)⁻¹ = (cA x a * a⁻¹) * (a * b⁻¹) * (b * (cA x b)⁻¹) := by group
        _ = (cA x b * b⁻¹) * (a * b⁻¹) * (b * (cA x b)⁻¹) := by rw [hab']
        _ = a * b⁻¹ := by
          rw [mul_comm (cA x b * b⁻¹) (a * b⁻¹)]; group
    have hval := congrArg Subtype.val e
    simp only [coe_cA] at hval
    have hcomm' : ((a * b⁻¹ : ↥A) : X) * x = x * ((a * b⁻¹ : ↥A) : X) := by
      calc ((a * b⁻¹ : ↥A) : X) * x = x * ((x : X)⁻¹ * ((a * b⁻¹ : ↥A) : X) * x) := by group
        _ = x * ((a * b⁻¹ : ↥A) : X) := by rw [hval]
    exact hx (hfr _ (a * b⁻¹).2 (fun h => hc1 (Subtype.ext h)) _ hcomm')
  have hsurj := Finite.injective_iff_surjective.mp hcomm
  rw [AddChar.eq_zero_iff]
  intro y
  obtain ⟨a, ha⟩ := hsurj (Additive.toMul y)
  have h1 : chr ζ (cA x a) = chr ζ a := by rw [← chr_cz, hζ]
  have h2 : chr ζ (comm a) = 1 := by
    simp only [comm, chr_mul, h1]
    rw [← chr_mul, mul_inv_cancel, chr_one]
  rw [ha] at h2
  exact h2

/-- The coefficient `m(ζ) = ⟨χ|_A, ζ⟩`. -/
def mco (χ : X → ℂ) (ζ : AddChar (Additive ↥A) ℂ) : ℂ :=
  BlocksInnerProduct (fun a : ↥A => χ a) (chr ζ)

theorem mco_int {χ : X → ℂ} (hχv : χ ∈ BlocksVChar X) (ζ : AddChar (Additive ↥A) ℂ) :
    ∃ k : ℤ, mco χ ζ = k :=
  bip_int (blocksVChar_restrict A hχv) (AddSubgroup.subset_closure
    (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (chrHom ζ)))

theorem mco_cz {χ : X → ℂ} (hcl : BlocksIsClassFunction χ)
    (x : ↥(Subgroup.normalizer (A : Set X))) (ζ : AddChar (Additive ↥A) ℂ) :
    mco χ (cz x ζ) = mco χ ζ := by
  simp only [mco, BlocksInnerProduct, chr_cz]
  congr 1
  refine Fintype.sum_bijective (cA x) (cA_bij x) _ _ (fun a => ?_)
  congr 1
  have := hcl (a : X) (x : X)⁻¹
  rw [inv_inv] at this
  exact this.symm

theorem orthA (ζ ξ : AddChar (Additive ↥A) ℂ) :
    BlocksInnerProduct (chr ζ) (chr ξ) = if ζ = ξ then 1 else 0 := by
  simp only [BlocksInnerProduct]
  rw [orthY, ← Nat.card_eq_fintype_card]
  have : (Nat.card ↥A : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
  split_ifs <;> simp

/-- The TI value of `Ind_A^X (ζ₁ − ζ₂)` on `A`. -/
theorem ind_val (hTI : ∀ a ∈ A, a ≠ 1 → ∀ g : X, g⁻¹ * a * g ∈ A →
      g ∈ Subgroup.normalizer (A : Set X)) (ζ₁ ζ₂ : AddChar (Additive ↥A) ℂ) (a : ↥A) :
    inducedFunction A (chr ζ₁ - chr ζ₂) a = (Nat.card ↥A : ℂ)⁻¹ *
      ∑ x : ↥(Subgroup.normalizer (A : Set X)), (chr (cz x ζ₁) - chr (cz x ζ₂)) a := by
  by_cases h1 : (a : X) = 1
  · have ha1 : a = 1 := Subtype.ext h1
    rw [h1, inducedFunction_one]
    simp [ha1, chr_one]
  · rw [inducedFunction_eq_sum_of_TI A _ le_rfl _ a.2 (fun g hg => hTI a a.2 h1 g hg)]
    rfl

omit [IsMulCommutative ↥A] in
theorem sum_normalizer_mem (c : ℂ) :
    ∑ x : ↥(Subgroup.normalizer (A : Set X)), (if (x : X) ∈ A then c else 0) =
      Nat.card ↥A * c := by
  rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul]
  congr 1
  rw [Nat.card_eq_fintype_card]
  norm_cast
  refine Finset.card_bij (fun x hx => (⟨x, (Finset.mem_filter.mp hx).2⟩ : ↥A)) ?_ ?_ ?_
  · intro _ _; exact Finset.mem_univ _
  · intro x _ y _ hxy; exact Subtype.ext (by simpa using congrArg (fun z : ↥A => (z : X)) hxy)
  · intro a _
    exact ⟨⟨a, Subgroup.le_normalizer a.2⟩, Finset.mem_filter.mpr ⟨Finset.mem_univ _, a.2⟩, rfl⟩

/-- The norm of `Ind_A^X (ζ₁ − ζ₂)` for non-conjugate `ζ₁, ζ₂`. -/
theorem ind_norm (hTI : ∀ a ∈ A, a ≠ 1 → ∀ g : X, g⁻¹ * a * g ∈ A →
      g ∈ Subgroup.normalizer (A : Set X)) (ζ₁ ζ₂ : AddChar (Additive ↥A) ℂ)
    (hnc : ∀ x, cz x ζ₂ ≠ ζ₁) :
    BlocksInnerProduct (inducedFunction A (chr ζ₁ - chr ζ₂))
      (inducedFunction A (chr ζ₁ - chr ζ₂)) = (Nat.card ↥A : ℂ)⁻¹ *
        ∑ x : ↥(Subgroup.normalizer (A : Set X)),
          ((if cz x ζ₁ = ζ₁ then (1 : ℂ) else 0) + if cz x ζ₂ = ζ₂ then 1 else 0) := by
  have hnc' : ∀ x, cz x ζ₁ ≠ ζ₂ := by
    intro x hx
    apply hnc x⁻¹
    rw [← hx, cz_cz_inv]
  rw [blocksInnerProduct_inducedFunction_left _ _ _
    (fun g h => inducedFunction_conjugate _ _ g h)]
  have hres : (fun a : ↥A => inducedFunction A (chr ζ₁ - chr ζ₂) a) = fun a =>
      (Nat.card ↥A : ℂ)⁻¹ * ∑ x : ↥(Subgroup.normalizer (A : Set X)),
        (chr (cz x ζ₁) - chr (cz x ζ₂)) a := funext (ind_val hTI ζ₁ ζ₂)
  rw [hres]
  have hlin : BlocksInnerProduct (chr ζ₁ - chr ζ₂) (fun a : ↥A => (Nat.card ↥A : ℂ)⁻¹ *
      ∑ x : ↥(Subgroup.normalizer (A : Set X)), (chr (cz x ζ₁) - chr (cz x ζ₂)) a) =
      (Nat.card ↥A : ℂ)⁻¹ * ∑ x : ↥(Subgroup.normalizer (A : Set X)),
        BlocksInnerProduct (chr ζ₁ - chr ζ₂) (chr (cz x ζ₁) - chr (cz x ζ₂)) := by
    simp only [BlocksInnerProduct, map_mul, map_inv₀, map_natCast, map_sum, Finset.mul_sum]
    rw [Finset.sum_comm]
    refine Finset.sum_congr rfl fun x _ => Finset.sum_congr rfl fun a _ => ?_
    ring
  rw [hlin]
  congr 1
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [bip_sub_left, bip_sub_right, bip_sub_right, orthA, orthA, orthA, orthA]
  have e1 : ¬ (ζ₁ = cz x ζ₂) := fun h => hnc x h.symm
  have e2 : ¬ (ζ₂ = cz x ζ₁) := fun h => hnc' x h.symm
  rw [ite_eq_right e1, ite_eq_right e2]
  simp only [eq_comm (a := ζ₁), eq_comm (a := ζ₂)]
  ring

theorem pair {χ : X → ℂ} (hcl : BlocksIsClassFunction χ) (ζ₁ ζ₂ : AddChar (Additive ↥A) ℂ) :
    BlocksInnerProduct (inducedFunction A (chr ζ₁ - chr ζ₂)) χ =
      starRingEnd ℂ (mco χ ζ₁ - mco χ ζ₂) := by
  rw [blocksInnerProduct_inducedFunction_left _ _ _ hcl, bip_sub_left, map_sub]
  simp only [mco, bip_conj_symm]

/-- **The generic torus lemma.** -/
theorem torus_const {χ : X → ℂ} (hχ : χ ∈ BlocksIrr X)
    (hnr : χ ≠ fun g => starRingEnd ℂ (χ g))
    (hTI : ∀ a ∈ A, a ≠ 1 → ∀ g : X, g⁻¹ * a * g ∈ A → g ∈ Subgroup.normalizer (A : Set X))
    (hfr : ∀ a ∈ A, a ≠ 1 → ∀ m : X, a * m = m * a → m ∈ A)
    (hM : Nat.card ↥(Subgroup.normalizer (A : Set X)) = 4 * Nat.card ↥A)
    (hinv : ∃ t : X, ∀ a ∈ A, t * a * t⁻¹ = a⁻¹) (hnt : ∃ a : ↥A, a ≠ 1) :
    ∃ δ : ℤ, (δ = -1 ∨ δ = 0 ∨ δ = 1) ∧ ∀ a ∈ A, a ≠ 1 → χ a = δ := by
  have hχv : χ ∈ BlocksVChar X := AddSubgroup.subset_closure hχ
  have hcl := blocksVChar_isClassFunction hχv
  have hχb : (fun g => starRingEnd ℂ (χ g)) ∈ BlocksIrr X :=
    CFSG.DirectProduct.star_comp_mem_blocksIrr hχ
  have hclb : BlocksIsClassFunction (fun g => starRingEnd ℂ (χ g)) :=
    fun x g => by show starRingEnd ℂ (χ (g * x * g⁻¹)) = starRingEnd ℂ (χ x); rw [hcl]
  have hcardA : (Nat.card ↥A : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
  have hmemv : ∀ ζ₁ ζ₂ : AddChar (Additive ↥A) ℂ,
      inducedFunction A (chr ζ₁ - chr ζ₂) ∈ BlocksVChar X := by
    intro ζ₁ ζ₂
    refine inducedFunction_mem_blocksVChar _ ((BlocksVChar ↥A).sub_mem ?_ ?_) <;>
      exact AddSubgroup.subset_closure (CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (chrHom _))
  have hone : ∀ ζ₁ ζ₂ : AddChar (Additive ↥A) ℂ, inducedFunction A (chr ζ₁ - chr ζ₂) 1 = 0 := by
    intro ζ₁ ζ₂
    rw [inducedFunction_one]
    simp [chr_one]
  -- `χ` is real on `A`, so `χ̄` has the same coefficients
  have hreal : ∀ a : ↥A, starRingEnd ℂ (χ a) = χ a := by
    intro a
    obtain ⟨t, ht⟩ := hinv
    rw [blocksVChar_conjugate_inverse hχv, ← ht a a.2, hcl]
  have hmb : ∀ ζ : AddChar (Additive ↥A) ℂ, mco (fun g => starRingEnd ℂ (χ g)) ζ = mco χ ζ := by
    intro ζ
    simp only [mco]
    congr 1
    funext a
    exact hreal a
  have hmreal : ∀ ζ₁ ζ₂ : AddChar (Additive ↥A) ℂ,
      starRingEnd ℂ (mco χ ζ₁ - mco χ ζ₂) = mco χ ζ₁ - mco χ ζ₂ := by
    intro ζ₁ ζ₂
    obtain ⟨k₁, hk₁⟩ := mco_int hχv ζ₁
    obtain ⟨k₂, hk₂⟩ := mco_int hχv ζ₂
    rw [hk₁, hk₂, map_sub, map_intCast, map_intCast]
  -- (1) `m` is constant on nontrivial characters
  have hconst : ∀ ζ₁ ζ₂ : AddChar (Additive ↥A) ℂ, ζ₁ ≠ 0 → ζ₂ ≠ 0 → mco χ ζ₁ = mco χ ζ₂ := by
    intro ζ₁ ζ₂ h1 h2
    by_cases hconj : ∃ x, cz x ζ₂ = ζ₁
    · obtain ⟨x, hx⟩ := hconj
      rw [← hx, mco_cz hcl]
    push Not at hconj
    have hN : BlocksInnerProduct (inducedFunction A (chr ζ₁ - chr ζ₂))
        (inducedFunction A (chr ζ₁ - chr ζ₂)) = 2 := by
      rw [ind_norm hTI ζ₁ ζ₂ hconj]
      have : ∀ x : ↥(Subgroup.normalizer (A : Set X)),
          ((if cz x ζ₁ = ζ₁ then (1 : ℂ) else 0) + if cz x ζ₂ = ζ₂ then 1 else 0) =
          if (x : X) ∈ A then 2 else 0 := by
        intro x
        by_cases hx : (x : X) ∈ A
        · rw [cz_of_mem x hx, cz_of_mem x hx, ite_eq_left rfl, ite_eq_left rfl, ite_eq_left hx]; norm_num
        · have e1 : cz x ζ₁ ≠ ζ₁ := fun h => h1 (cz_fixed hfr x hx ζ₁ h)
          have e2 : cz x ζ₂ ≠ ζ₂ := fun h => h2 (cz_fixed hfr x hx ζ₂ h)
          rw [ite_eq_right e1, ite_eq_right e2, ite_eq_right hx, add_zero]
      simp only [this, sum_normalizer_mem]
      field_simp
    obtain ⟨θ₁, θ₂, ε, hne, hε, -, hexp⟩ :=
      blocksVChar_degree_zero_norm_two_signed_difference (hmemv ζ₁ ζ₂) hN (hone ζ₁ ζ₂)
    have hc1 := pair hcl ζ₁ ζ₂
    have hc2 := pair hclb ζ₁ ζ₂
    rw [hmb, hmb, hmreal] at hc2
    rw [hmreal] at hc1
    rw [hexp, bip_sub_left, bip_smul_left, bip_smul_left,
      CFSG.DirectProduct.blocksInnerProduct_of_mem θ₁.2 hχ,
      CFSG.DirectProduct.blocksInnerProduct_of_mem θ₂.2 hχ] at hc1
    rw [hexp, bip_sub_left, bip_smul_left, bip_smul_left,
      CFSG.DirectProduct.blocksInnerProduct_of_mem θ₁.2 hχb,
      CFSG.DirectProduct.blocksInnerProduct_of_mem θ₂.2 hχb] at hc2
    have hθ : (θ₁ : X → ℂ) ≠ θ₂ := fun h => hne (Subtype.ext h)
    by_contra hmne
    have hmne' : mco χ ζ₁ - mco χ ζ₂ ≠ 0 := sub_ne_zero.mpr hmne
    have hεne : (ε : ℂ) ≠ 0 := by rcases hε with rfl | rfl <;> norm_num
    apply hnr
    by_cases a1 : (θ₁ : X → ℂ) = χ
    · have b2 : (θ₂ : X → ℂ) ≠ χ := fun h => hθ (a1.trans h.symm)
      rw [ite_eq_left a1, ite_eq_right b2] at hc1
      by_cases c1 : (θ₁ : X → ℂ) = fun g => starRingEnd ℂ (χ g)
      · exact a1.symm.trans c1
      · exfalso
        rw [ite_eq_right c1] at hc2
        by_cases c2 : (θ₂ : X → ℂ) = fun g => starRingEnd ℂ (χ g)
        · rw [ite_eq_left c2] at hc2
          have : (2 : ℂ) * ε = 0 := by linear_combination hc1 - hc2
          rcases mul_eq_zero.mp this with h | h
          · norm_num at h
          · exact hεne h
        · rw [ite_eq_right c2] at hc2
          exact hmne' (by linear_combination -hc2)
    · rw [ite_eq_right a1] at hc1
      by_cases a2 : (θ₂ : X → ℂ) = χ
      · rw [ite_eq_left a2] at hc1
        by_cases c2 : (θ₂ : X → ℂ) = fun g => starRingEnd ℂ (χ g)
        · exact a2.symm.trans c2
        · exfalso
          rw [ite_eq_right c2] at hc2
          by_cases c1 : (θ₁ : X → ℂ) = fun g => starRingEnd ℂ (χ g)
          · rw [ite_eq_left c1] at hc2
            have : (2 : ℂ) * ε = 0 := by linear_combination hc2 - hc1
            rcases mul_eq_zero.mp this with h | h
            · norm_num at h
            · exact hεne h
          · rw [ite_eq_right c1] at hc2
            exact hmne' (by linear_combination -hc2)
      · exfalso
        rw [ite_eq_right a2] at hc1
        exact hmne' (by linear_combination -hc1)
  -- a nontrivial character of `A`
  obtain ⟨a₀, ha₀⟩ := hnt
  obtain ⟨ζ₀, hζ₀⟩ : ∃ ζ₀ : AddChar (Additive ↥A) ℂ, ζ₀ (Additive.ofMul a₀) ≠ 1 :=
    AddChar.exists_apply_ne_zero.mpr (by simpa using ha₀)
  have hζ₀0 : ζ₀ ≠ 0 := by
    intro h; apply hζ₀; rw [h]; rfl
  obtain ⟨k₀, hk₀⟩ := mco_int hχv (0 : AddChar (Additive ↥A) ℂ)
  obtain ⟨k₁, hk₁⟩ := mco_int hχv ζ₀
  refine ⟨k₀ - k₁, ?_, ?_⟩
  · -- the bound, by Bessel on `Ind (1 − ζ₀)`
    have hnc : ∀ x, cz x ζ₀ ≠ 0 := by
      intro x hx
      apply hζ₀0
      rw [← cz_cz_inv x ζ₀, hx, cz_zero]
    have hN : BlocksInnerProduct (inducedFunction A (chr 0 - chr ζ₀))
        (inducedFunction A (chr 0 - chr ζ₀)) = ((5 : ℤ) : ℂ) := by
      rw [ind_norm hTI 0 ζ₀ hnc]
      have : ∀ x : ↥(Subgroup.normalizer (A : Set X)),
          ((if cz x 0 = 0 then (1 : ℂ) else 0) + if cz x ζ₀ = ζ₀ then 1 else 0) =
          1 + if (x : X) ∈ A then 1 else 0 := by
        intro x
        rw [cz_zero, ite_eq_left rfl]
        by_cases hx : (x : X) ∈ A
        · rw [cz_of_mem x hx, ite_eq_left rfl, ite_eq_left hx]
        · have e2 : cz x ζ₀ ≠ ζ₀ := fun h => hζ₀0 (cz_fixed hfr x hx ζ₀ h)
          rw [ite_eq_right e2, ite_eq_right hx]
      simp only [this, Finset.sum_add_distrib, sum_normalizer_mem, Finset.sum_const,
        Finset.card_univ, nsmul_eq_mul, mul_one]
      rw [← Nat.card_eq_fintype_card, hM]
      field_simp
      push_cast; ring
    have hδ : BlocksInnerProduct (inducedFunction A (chr 0 - chr ζ₀)) χ = ((k₀ - k₁ : ℤ) : ℂ) := by
      rw [pair hcl, hmreal, hk₀, hk₁]; push_cast; ring
    have hδ' : BlocksInnerProduct (inducedFunction A (chr 0 - chr ζ₀))
        (fun g => starRingEnd ℂ (χ g)) = ((k₀ - k₁ : ℤ) : ℂ) := by
      rw [pair hclb, hmb, hmb, hmreal, hk₀, hk₁]; push_cast; ring
    have h1irr : (fun _ : X => (1 : ℂ)) ∈ BlocksIrr X :=
      CFSG.Wreathed.CentralSL2.monoidHom_mem_blocksIrr (1 : X →* ℂ)
    have h1pair : BlocksInnerProduct (inducedFunction A (chr 0 - chr ζ₀)) (fun _ => 1) =
        ((1 : ℤ) : ℂ) := by
      rw [blocksInnerProduct_inducedFunction_left _ _ _ (fun _ _ => rfl), bip_sub_left]
      have e1 : (fun _ : ↥A => (1 : ℂ)) = chr (0 : AddChar (Additive ↥A) ℂ) := rfl
      rw [e1, orthA, orthA, ite_eq_left rfl, ite_eq_right hζ₀0]
      norm_num
    have hχ1 : χ ≠ fun _ => 1 := by
      intro h; apply hnr; rw [h]; funext g; simp
    have hχb1 : (fun g => starRingEnd ℂ (χ g)) ≠ fun _ => 1 := by
      intro h; apply hnr; funext g
      have := congrFun h g
      have h2 : χ g = 1 := by rw [← Complex.conj_conj (χ g), this, map_one]
      rw [h2, map_one]
    have hdist : (⟨χ, hχ⟩ : BlocksIrr X) ≠ ⟨_, hχb⟩ := fun e => hnr (congrArg Subtype.val e)
    have hb := bessel (hmemv 0 ζ₀) hN {⟨χ, hχ⟩, ⟨_, hχb⟩, ⟨_, h1irr⟩}
      (fun ψ => if (ψ : X → ℂ) = (fun _ => 1) then 1 else k₀ - k₁) (by
        intro ψ hψ
        simp only [Finset.mem_insert, Finset.mem_singleton] at hψ
        rcases hψ with rfl | rfl | rfl
        · simp only [hχ1, ↓reduceIte]; exact hδ
        · simp only [hχb1, ↓reduceIte]; exact hδ'
        · simp only [↓reduceIte]; exact h1pair)
    rw [Finset.sum_insert, Finset.sum_insert, Finset.sum_singleton] at hb
    · simp only [hχ1, hχb1, ↓reduceIte] at hb
      have h3 : -1 ≤ k₀ - k₁ := by nlinarith
      have h4 : k₀ - k₁ ≤ 1 := by nlinarith
      omega
    · simp only [Finset.mem_singleton]
      intro e; exact hχb1 (congrArg Subtype.val e)
    · simp only [Finset.mem_insert, Finset.mem_singleton, not_or]
      exact ⟨hdist, fun e => hχ1 (congrArg Subtype.val e)⟩
  · -- the value, by Fourier inversion on `A`
    intro a ha h1
    have ha1 : (⟨a, ha⟩ : ↥A) ≠ 1 := fun e => h1 (congrArg Subtype.val e)
    have hfc := fourier_const (fun b : ↥A => χ b) ζ₀ (fun ζ hζ => by
      have := hconst ζ ζ₀ hζ hζ₀0
      simp only [mco, BlocksInnerProduct] at this
      exact mul_left_cancel₀ (inv_ne_zero hcardA) this) ha1
    rw [hfc]
    have e0 : ∑ b : ↥A, χ b = Nat.card ↥A * mco χ (0 : AddChar (Additive ↥A) ℂ) := by
      simp only [mco, BlocksInnerProduct, chr_zero, map_one, mul_one]
      field_simp
    have e1 : ∑ b : ↥A, χ b * starRingEnd ℂ (chr ζ₀ b) = Nat.card ↥A * mco χ ζ₀ := by
      simp only [mco, BlocksInnerProduct]
      field_simp
    rw [e0, e1, hk₀, hk₁, ← Nat.card_eq_fintype_card]
    field_simp
    push_cast; ring

end TorusGeneric

/-! ### The anisotropic tori of `Sz(q)` -/

variable {n : ℕ}

/-- **`χ` is constant on `A^#`**, with value in `{−1, 0, 1}`. -/
theorem aniso_const (hn : 1 ≤ n) {A : Subgroup (G n)} (hA : IsAniso A) {χ : G n → ℂ}
    (hχ : χ ∈ BlocksIrr (G n)) (hnr : χ ≠ fun g => starRingEnd ℂ (χ g)) :
    ∃ δ : ℤ, (δ = -1 ∨ δ = 0 ∨ δ = 1) ∧ ∀ a ∈ A, a ≠ 1 → χ a = δ := by
  have hG := isSz hn
  have := hA.isCyclic hG
  have : IsMulCommutative ↥A := ⟨⟨fun a b => Subtype.ext (commute_of_isCyclic a.2 b.2)⟩⟩
  refine torus_const hχ hnr ?_ ?_ (hA.card_normalizer_eq hG) ?_ ?_
  · intro a ha h1 g hg
    have := hA.mem_normalizer_of_conj_mem hG ha h1 (x := g⁻¹) (by rwa [inv_inv])
    simpa using (Subgroup.normalizer (A : Set (G n))).inv_mem this
  · intro a ha h1 m hm
    exact hA.mem_of_commute hG ha h1 hm
  · obtain ⟨t, -, -, ht⟩ := hA.exists_inverting hG
    exact ⟨t, ht⟩
  · have : Nontrivial ↥A := by
      have := hA.five_le_card hG
      exact Finite.one_lt_card_iff_nontrivial.mp (by omega)
    exact exists_ne 1

end CDCompact.SuzukiChar

end
