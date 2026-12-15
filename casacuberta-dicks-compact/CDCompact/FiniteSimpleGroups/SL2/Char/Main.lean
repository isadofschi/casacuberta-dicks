/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.SL2.Char.Borel
import CDCompact.Shared.AlgebraicTopology.GCW.Defs
import CDCompact.FiniteSimpleGroups.Data.Groups

/-!
# `sl2CharExt`: the faithful character of degree `(q − 1)/2` of `SL₂(q)`, `q ≡ 5 mod 8`

Proof of `CDCompact.sl2CharExt` ([Dornhoff,
Thm. 38.1], [PSC25, Prop. 4.1 (v)]).

Route (no class table of `SL₂`, no Gauss sums): `η = Ind_{ZU}^G λ − Ind_{N'}^G λ₁` on `SL₂(F)`
(`Character.lean`), where `ZU = {±1}·U`, `λ(±unip t) = ±ψ(t)`, `N' = N(T')` the normalizer of the
nonsplit torus and `λ₁` a linear character of `N'` with `λ₁(−1) = −1` (`Subgroups.lean`). Its
norm is `1` by Frobenius reciprocity on `ZU` and `N'` alone, and `η(1) = (q − 1)/2`, so `η` is
irreducible. (In terms of the character table: `Ind_{ZU} λ` is the sum of the faithful
`ψ`-generic irreducibles and `Ind_{N'} λ₁ = ½ Ind_{T'} β₀` the sum of the faithful principal and
discrete series; the difference is the `ψ`-generic half of `θ_{β₀}`.)

* `eta_sub_one`, `eta_odd`, `eta_even` (`Values.lean`): the torus values;
* `η(−1) = −(q − 1)/2`, so `ρ(−1) = −1` for any unitary `ρ` affording `η`
  (`unitary_eq_neg_one_of_trace`: `‖ρ(−1) + 1‖²_F = 2n + 2 Re tr ρ(−1) = 0`);
* the Borel clause (`Borel.lean`): via Dickson, the support of `η` on `B` is a conjugate of `ZU`,
  and `Σ_{ZU} |η|² = q(q − 1)`.
-/

open Matrix CFSG CFSG.PSL2Table
open scoped MatrixGroups ComplexOrder

namespace CDCompact

namespace SL2Char

/-- A unitary matrix of trace `−n` is `−1`. -/
theorem unitary_eq_neg_one_of_trace {n : ℕ} (A : U n)
    (h : Matrix.trace (A : Matrix (Fin n) (Fin n) ℂ) = -(n : ℂ)) :
    (A : Matrix (Fin n) (Fin n) ℂ) = -1 := by
  set M : Matrix (Fin n) (Fin n) ℂ := A.1 with hM
  have hu : star M * M = 1 := Matrix.mem_unitaryGroup_iff'.mp A.2
  rw [Matrix.star_eq_conjTranspose] at hu
  have h0 : Matrix.trace ((M + 1)ᴴ * (M + 1)) = 0 := by
    rw [Matrix.conjTranspose_add, Matrix.conjTranspose_one, add_mul, mul_add, mul_add, hu,
      Matrix.trace_add, Matrix.trace_add, Matrix.trace_add, Matrix.mul_one, Matrix.one_mul,
      Matrix.one_mul, Matrix.trace_conjTranspose, h, Matrix.trace_one]
    simp
  have := Matrix.trace_conjTranspose_mul_self_eq_zero_iff.mp h0
  exact eq_neg_of_add_eq_zero_left this

end SL2Char

/-- **Character of degree `(q − 1)/2` of `SL₂(q)`, `q = pᵏ ≡ 5 mod 8`, `q > 5`** ([Dornhoff,
Thm. 38.1]; [PSC25, Prop. 4.1 (v)]), for every `Ĝ ≅ SL₂(q)`. Clauses: irreducibility
`Σ_g |χ(g)|² = |Ĝ|`; irreducibility on every subgroup of order `q(q − 1)` (the Borel subgroups);
`ρ = −1` on the elements of order `2`; `χ = 0` on the elements `≠ 1` of order `≠ 2` dividing
`q − 1`; `χ = −1` on the elements `≠ 1` of odd order dividing `q + 1`; `χ = 1` on the elements of
even order `≠ 2` dividing `q + 1`. -/
theorem sl2CharExt :
    ∀ (Ĝ : Type) [Group Ĝ] [Fintype Ĝ] (p k : ℕ), p ^ k % 8 = 5 → 5 < p ^ k → IsSL2 Ĝ p k →
      ∃ ρ : Ĝ →* U ((p ^ k - 1) / 2),
        (∑ g : Ĝ, ‖utr (ρ g)‖ ^ 2 = (Fintype.card Ĝ : ℝ)) ∧
        (∀ B : Subgroup Ĝ, Nat.card B = p ^ k * (p ^ k - 1) →
          ∑ᶠ b : B, ‖utr (ρ b)‖ ^ 2 = (Nat.card B : ℝ)) ∧
        (∀ g : Ĝ, orderOf g = 2 →
          (ρ g : Matrix (Fin ((p ^ k - 1) / 2)) (Fin ((p ^ k - 1) / 2)) ℂ) = -1) ∧
        (∀ g : Ĝ, g ≠ 1 → orderOf g ≠ 2 → orderOf g ∣ p ^ k - 1 → utr (ρ g) = 0) ∧
        (∀ g : Ĝ, g ≠ 1 → orderOf g ∣ p ^ k + 1 → Odd (orderOf g) → utr (ρ g) = -1) ∧
        (∀ g : Ĝ, orderOf g ≠ 2 → orderOf g ∣ p ^ k + 1 → Even (orderOf g) → utr (ρ g) = 1) := by
  intro Ĝ _ _ p k hq5 hq hG
  obtain ⟨hp, ⟨e⟩⟩ := hG
  haveI : Fact p.Prime := ⟨hp⟩
  set q := p ^ k with hqdef
  have hk0 : k ≠ 0 := by rintro rfl; simp [q] at hq
  have hp2 : p ≠ 2 := by rintro rfl; have : 2 ∣ q := dvd_pow_self 2 hk0; omega
  letI : Fintype (GaloisField p k) := Fintype.ofFinite _
  classical
  set F := GaloisField p k
  have hcard : Fintype.card F = q := by
    rw [← Nat.card_eq_fintype_card, GaloisField.card p k hk0]
  have hF : ringChar F ≠ 2 := by rw [ringChar.eq F p]; exact hp2
  obtain ⟨ν, hν⟩ := FiniteField.exists_nonsquare hF
  obtain ⟨ι, hι⟩ := (isSquare_neg_one_iff_mod_four hF).mpr (by omega)
  obtain ⟨ψ, hψ1⟩ := (AddChar.exists_apply_ne_zero (a := (1 : F))).mpr one_ne_zero
  have hψ : ψ.IsPrimitive := AddChar.IsPrimitive.of_ne_one (fun h => hψ1 (by rw [h]; rfl))
  let S : SL2Char.Setup F :=
    { hF := hF, h4 := by omega, ν := ν, hν := hν, ι := ι, hι := hι.symm, ψ := ψ, hψ := hψ,
      p := p, hp := hp, hpF := CharP.cast_eq_zero F p,
      hpq := by rw [hcard]; exact dvd_pow_self p hk0 }
  set χ := SL2Char.eta S with hχ
  have hmem : χ ∈ BlocksIrr SL(2, F) := SL2Char.eta_mem_blocksIrr S
  have hm : ((Fintype.card F : ℂ) - 1) / 2 = (((q - 1) / 2 : ℕ) : ℂ) := by
    rw [hcard, Nat.cast_div (by omega) (by norm_num), Nat.cast_sub (by omega)]
    push_cast; ring
  have h1 : χ 1 = (((q - 1) / 2 : ℕ) : ℂ) := by rw [hχ, SL2Char.eta_one, hm]
  obtain ⟨ρ0, hρ0⟩ := exists_unitary_of_mem_blocksIrr hmem h1
  have hnormsq : ∀ z : ℂ, z * starRingEnd ℂ z = ((‖z‖ ^ 2 : ℝ) : ℂ) := fun z => by
    rw [Complex.mul_conj, Complex.normSq_eq_norm_sq]
  refine ⟨ρ0.comp e.toMonoidHom, ?_, ?_, ?_, ?_, ?_, ?_⟩
  · -- `Σ |χ|² = |Ĝ|`
    have hn := CFSG.DirectProduct.blocksInnerProduct_self_of_mem hmem
    simp only [CFSG.BlocksInnerProduct] at hn
    have hsum : ∑ x : SL(2, F), χ x * starRingEnd ℂ (χ x) = Nat.card SL(2, F) := by
      have hc : (Nat.card SL(2, F) : ℂ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
      field_simp at hn
      linear_combination hn
    have hsumR : ∑ x : SL(2, F), ‖χ x‖ ^ 2 = (Nat.card SL(2, F) : ℝ) := by
      simp only [hnormsq] at hsum
      exact_mod_cast hsum
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0, MulEquiv.coe_toMonoidHom]
    show ∑ x, ‖χ (e x)‖ ^ 2 = _
    rw [Fintype.sum_equiv e.toEquiv (fun x => ‖χ (e x)‖ ^ 2) (fun x => ‖χ x‖ ^ 2) (fun _ => rfl),
      show (Fintype.card Ĝ : ℝ) = Nat.card SL(2, F) by
        rw [← Nat.card_eq_fintype_card, Nat.card_congr e.toEquiv]]
    convert hsumR
  · -- the Borel clause
    intro B hB
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0, MulEquiv.coe_toMonoidHom]
    let H : Subgroup SL(2, F) := B.map e.toMonoidHom
    let eB : B ≃* H := B.equivMapOfInjective e.toMonoidHom e.injective
    have hBH : Nat.card B = Nat.card H := Nat.card_congr eB.toEquiv
    have hfs : (∑ᶠ b : B, ‖χ (e b)‖ ^ 2) = ∑ᶠ h : H, ‖χ h‖ ^ 2 :=
      finsum_comp_equiv eB.toEquiv (f := fun h : H => ‖χ h‖ ^ 2)
    rw [hfs, hBH, finsum_eq_sum_of_fintype]
    have hHc : Nat.card H = Fintype.card F * (Fintype.card F - 1) := by rw [← hBH, hB, hcard]
    have hsum := SL2Char.borel_sum_eta S (k := k) hcard hq5 (show 13 ≤ p ^ k by omega) H hHc
    simp only [hnormsq] at hsum
    have hR : ∑ h : H, ‖χ h‖ ^ 2 = (Fintype.card F : ℝ) * ((Fintype.card F : ℝ) - 1) := by
      exact_mod_cast hsum
    rw [hR, hHc, Nat.cast_mul, Nat.cast_sub Fintype.card_pos]
    push_cast; ring
  · -- `ρ = −1` on the involution
    intro g hg
    have hg' : orderOf (e g) = 2 := by rwa [MulEquiv.orderOf_eq]
    have heg : e g = -1 := by
      rcases SL2Char.eq_one_or_neg_one_of_orderOf_dvd_two S.h2 (dvd_of_eq hg') with h | h
      · rw [h, orderOf_one] at hg'; omega
      · exact h
    apply SL2Char.unitary_eq_neg_one_of_trace
    show utr (ρ0 (e g)) = _
    rw [hρ0, heg, hχ, SL2Char.eta_neg_one, hm]
  · intro g hg1 hg2 hgo
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0, MulEquiv.coe_toMonoidHom]
    refine SL2Char.eta_sub_one S (by simpa using hg1) (by rwa [MulEquiv.orderOf_eq]) ?_
    rw [hcard, MulEquiv.orderOf_eq]; exact hgo
  · intro g hg1 hgo hodd
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0, MulEquiv.coe_toMonoidHom]
    refine SL2Char.eta_odd S (by simpa using hg1) ?_ (by rwa [MulEquiv.orderOf_eq])
    rw [hcard, MulEquiv.orderOf_eq]; exact hgo
  · intro g hg2 hgo hev
    simp only [MonoidHom.coe_comp, Function.comp_apply, hρ0, MulEquiv.coe_toMonoidHom]
    refine SL2Char.eta_even S (by rwa [MulEquiv.orderOf_eq]) ?_ (by rwa [MulEquiv.orderOf_eq])
    rw [hcard, MulEquiv.orderOf_eq]; exact hgo

end CDCompact
