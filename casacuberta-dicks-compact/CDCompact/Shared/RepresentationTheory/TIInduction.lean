/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.CharacterTheory.Blocks.NormTwo
import CFSG.CharacterTheory.Blocks.BrauerInduction
import CFSG.CharacterTheory.TwoRankLowerBound.CentralCharacterParity
import CFSG.CharacterTheory.TwoRankLowerBound.InductionPairing
import CFSG.CharacterTheory.Wreathed.CentralSL2.CharacterTools
import CFSG.CharacterTheory.DirectProductCharacters

/-!
# Generic character tools: scalars, Bessel, TI induction

Finite groups, characters as functions `X → ℂ` in the vendored `BlocksIrr`/`BlocksVChar`
language (`BlocksInnerProduct f g = |X|⁻¹ Σ f · conj g`).

* `blocksIrr_mul_eq`: if `g x g⁻¹ = x k` with `k` central and `ψ(k) = ψ(1)` for all `g`, then
  `ψ(x g) ψ(1) = ψ(x) ψ(g)` for an irreducible `ψ` (Schur: `x` acts by a scalar). With `x`
  central (`k = 1`): `blocksIrr_mul_central`.
* `exists_blocksIrr_inner_ne_zero`: a nonzero virtual character has an irreducible constituent.
* `bessel`: `Σ_{ψ ∈ s} ⟨f, ψ⟩² ≤ ⟨f, f⟩` over a finite set of irreducibles.
* `inducedFunction_eq_sum_of_TI`: the value of `Ind_H^X β` at `a ∈ H` when every `g` with
  `g⁻¹ a g ∈ H` lies in a subgroup `M ≤ N(H)` (TI situation).
* small lemmas: `inducedFunction_one`, `inducedFunction_eq_zero_of_normal`, `conj_inducedFunction`,
  linearity of `BlocksInnerProduct`, `bip_conj_conj`.
-/

open CFSG CFSG.TwoRankLowerBound.Helpers
open scoped BigOperators

namespace CDCompact.TIInduction

variable {X : Type} [Group X]

/-! ### Scalars (Schur) -/

theorem rep_scalar_of_commute {V : Type*} [AddCommGroup V] [Module ℂ V] [FiniteDimensional ℂ V]
    (ρ : Representation ℂ X V) [ρ.IsIrreducible] (x : X) (hx : ∀ g, ρ x * ρ g = ρ g * ρ x) :
    ∃ c : ℂ, ρ x = c • (1 : Module.End ℂ V) := by
  let intertwiner : ρ.IntertwiningMap ρ :=
    { toLinearMap := ρ x
      isIntertwining' := by
        intro g
        change ρ x * ρ g = ρ g * ρ x
        exact hx g }
  obtain ⟨c, hc⟩ :=
    Representation.IsIrreducible.algebraMap_intertwiningMap_bijective_of_isAlgClosed.2 intertwiner
  refine ⟨c, ?_⟩
  have hequal := congrArg Representation.IntertwiningMap.toLinearMap hc
  rw [Representation.IntertwiningMap.algebraMap_apply,
    Representation.IntertwiningMap.toLinearMap_smul] at hequal
  have hone : (1 : ρ.IntertwiningMap ρ).toLinearMap = (1 : Module.End ℂ V) := by
    ext v
    exact congrFun (Representation.IntertwiningMap.coe_one ρ) v
  rw [hone] at hequal
  exact hequal.symm

/-- **Schur.** If every conjugate of `x` is `x` times a central `k` with `ψ(k) = ψ(1)`, then `x`
acts by a scalar in the representation of `ψ`, so `ψ(x g) ψ(1) = ψ(x) ψ(g)`. -/
theorem blocksIrr_mul_eq {ψ : X → ℂ} (hψ : ψ ∈ BlocksIrr X) {x : X}
    (hx : ∀ g : X, ∃ k ∈ Subgroup.center X, ψ k = ψ 1 ∧ g * x * g⁻¹ = x * k) (g : X) :
    ψ (x * g) * ψ 1 = ψ x * ψ g := by
  obtain ⟨V, i1, i2, i3, ρ, hirr, rfl⟩ := hψ
  have := hirr
  let data : FiniteComplexRepresentation X := ⟨V, ρ⟩
  have hdim : ρ.character 1 ≠ 0 := irreducible_character_degree_ne_zero data hirr
  have hchar : ∀ y : X, ρ.character y = LinearMap.trace ℂ V (ρ y) := fun _ => rfl
  -- central `k` with `ψ(k) = ψ(1)` acts trivially
  have hk : ∀ k ∈ Subgroup.center X, ρ.character k = ρ.character 1 → ρ k = 1 := by
    intro k hkc hk1
    obtain ⟨c, hc⟩ := irreducible_central_element_is_scalar ρ k hkc
    have h1 : ρ.character k = c * ρ.character 1 := by
      rw [hchar k, hc, map_smul, smul_eq_mul, hchar 1, map_one ρ]
    rw [hk1] at h1
    have hc1 : c = 1 := by
      have := mul_right_cancel₀ hdim (h1.symm.trans (one_mul _).symm)
      exact this
    rw [hc, hc1, one_smul]
  have hcomm : ∀ g, ρ x * ρ g = ρ g * ρ x := by
    intro g
    obtain ⟨k, hkc, hk1, hgx⟩ := hx g
    have hρk := hk k hkc hk1
    have e : ρ g * ρ x * ρ g⁻¹ = ρ x := by
      rw [← map_mul ρ, ← map_mul ρ, hgx, map_mul ρ, hρk, mul_one]
    calc ρ x * ρ g = (ρ g * ρ x * ρ g⁻¹) * ρ g := by rw [e]
      _ = ρ g * ρ x := by rw [mul_assoc, ← map_mul ρ g⁻¹ g, inv_mul_cancel, map_one ρ, mul_one]
  obtain ⟨c, hc⟩ := rep_scalar_of_commute ρ x hcomm
  have hxg : ρ.character (x * g) = c * ρ.character g := by
    rw [hchar, map_mul, hc, smul_mul_assoc, one_mul, map_smul, smul_eq_mul, hchar]
  have hx1 : ρ.character x = c * ρ.character 1 := by
    rw [hchar x, hc, map_smul, smul_eq_mul, hchar 1, map_one ρ]
  rw [hxg, hx1]
  ring

/-- Central elements act by scalars: `ψ(z g) ψ(1) = ψ(z) ψ(g)`. -/
theorem blocksIrr_mul_central {ψ : X → ℂ} (hψ : ψ ∈ BlocksIrr X) {z : X}
    (hz : z ∈ Subgroup.center X) (g : X) : ψ (z * g) * ψ 1 = ψ z * ψ g :=
  blocksIrr_mul_eq hψ (fun h => ⟨1, Subgroup.one_mem _, rfl, by
    rw [mul_one, Subgroup.mem_center_iff.mp hz h, mul_assoc, mul_inv_cancel, mul_one]⟩) g

theorem blocksIrr_one_ne_zero {ψ : X → ℂ} (hψ : ψ ∈ BlocksIrr X) : ψ 1 ≠ 0 := by
  intro h
  have := blocksIrr_identity_re_pos ⟨ψ, hψ⟩
  simp only [h, Complex.zero_re, lt_irrefl] at this

/-- The degree of an irreducible character is a positive natural number. -/
theorem blocksIrr_one_eq_nat {ψ : X → ℂ} (hψ : ψ ∈ BlocksIrr X) :
    ∃ d : ℕ, 0 < d ∧ ψ 1 = d := by
  obtain ⟨V, i1, i2, i3, ρ, hirr, rfl⟩ := hψ
  refine ⟨Module.finrank ℂ V, ?_, Representation.char_one ρ⟩
  have := blocksIrr_identity_re_pos ⟨ρ.character, ⟨V, i1, i2, i3, ρ, hirr, rfl⟩⟩
  simp only [Representation.char_one, Complex.natCast_re] at this
  exact_mod_cast this

/-! ### Inner products -/

section Inner

variable [Fintype X]

theorem bip_add_left (f g h : X → ℂ) :
    BlocksInnerProduct (f + g) h = BlocksInnerProduct f h + BlocksInnerProduct g h := by
  simp only [BlocksInnerProduct, Pi.add_apply, add_mul, Finset.sum_add_distrib, mul_add]

theorem bip_sub_left (f g h : X → ℂ) :
    BlocksInnerProduct (f - g) h = BlocksInnerProduct f h - BlocksInnerProduct g h := by
  simp only [BlocksInnerProduct, Pi.sub_apply, sub_mul, Finset.sum_sub_distrib, mul_sub]

theorem bip_add_right (f g h : X → ℂ) :
    BlocksInnerProduct f (g + h) = BlocksInnerProduct f g + BlocksInnerProduct f h := by
  simp only [BlocksInnerProduct, Pi.add_apply, map_add, mul_add, Finset.sum_add_distrib]

theorem bip_sub_right (f g h : X → ℂ) :
    BlocksInnerProduct f (g - h) = BlocksInnerProduct f g - BlocksInnerProduct f h := by
  simp only [BlocksInnerProduct, Pi.sub_apply, map_sub, mul_sub, Finset.sum_sub_distrib]

theorem bip_smul_left (c : ℂ) (f h : X → ℂ) :
    BlocksInnerProduct (c • f) h = c * BlocksInnerProduct f h := by
  simp only [BlocksInnerProduct, Pi.smul_apply, smul_eq_mul, mul_assoc, ← Finset.mul_sum]
  ring

theorem bip_conj_symm (f h : X → ℂ) :
    starRingEnd ℂ (BlocksInnerProduct f h) = BlocksInnerProduct h f := by
  simp only [BlocksInnerProduct, map_mul, map_inv₀, map_natCast, map_sum,
    Complex.conj_conj]
  congr 1
  exact Finset.sum_congr rfl fun x _ => mul_comm _ _

/-- `⟨f̄, h̄⟩ = conj ⟨f, h⟩`. -/
theorem bip_conj_conj (f h : X → ℂ) :
    BlocksInnerProduct (fun x => starRingEnd ℂ (f x)) (fun x => starRingEnd ℂ (h x)) =
      starRingEnd ℂ (BlocksInnerProduct f h) := by
  simp only [BlocksInnerProduct, map_mul, map_inv₀, map_natCast, map_sum]

/-- A nonzero virtual character has an irreducible constituent. -/
theorem exists_blocksIrr_inner_ne_zero {f : X → ℂ} (hf : f ∈ BlocksVChar X) (h0 : f ≠ 0) :
    ∃ ψ : BlocksIrr X, BlocksInnerProduct f (ψ : X → ℂ) ≠ 0 := by
  obtain ⟨n, hn, -⟩ := blocksVChar_exists_unique_expansion hf
  by_contra h
  push Not at h
  apply h0
  have hn0 : n = 0 := by
    ext ψ
    have := blocksInnerProduct_expansion_coefficient n ψ
    rw [hn, h ψ] at this
    exact_mod_cast this.symm
  rw [← hn, hn0, map_zero]

/-- **Bessel's inequality** for a virtual character and a finite set of irreducibles. -/
theorem bessel {f : X → ℂ} (hf : f ∈ BlocksVChar X) {N : ℤ} (hN : BlocksInnerProduct f f = N)
    (s : Finset (BlocksIrr X)) (m : BlocksIrr X → ℤ)
    (hm : ∀ ψ ∈ s, BlocksInnerProduct f (ψ : X → ℂ) = m ψ) :
    ∑ ψ ∈ s, m ψ ^ 2 ≤ N := by
  classical
  obtain ⟨n, hn, -⟩ := blocksVChar_exists_unique_expansion hf
  have hcoef : ∀ ψ ∈ s, m ψ = n ψ := by
    intro ψ hψ
    have h1 := blocksInnerProduct_expansion_coefficient n ψ
    rw [hn, hm ψ hψ] at h1
    exact_mod_cast h1
  have hnorm := blocksInnerProduct_expansion_norm n
  rw [hn, hN] at hnorm
  have hN' : N = ∑ χ ∈ n.support, n χ ^ 2 := by exact_mod_cast hnorm
  rw [hN', Finset.sum_congr rfl fun ψ hψ => by rw [hcoef ψ hψ]]
  calc ∑ ψ ∈ s, n ψ ^ 2 = ∑ ψ ∈ s.filter (· ∈ n.support), n ψ ^ 2 := by
        rw [Finset.sum_filter_of_ne]
        intro ψ _ hne
        by_contra h
        rw [Finsupp.notMem_support_iff.mp h] at hne
        exact hne (by ring)
    _ ≤ ∑ χ ∈ n.support, n χ ^ 2 := by
        apply Finset.sum_le_sum_of_subset_of_nonneg
        · intro ψ hψ; exact (Finset.mem_filter.mp hψ).2
        · intro _ _ _; positivity

/-- A virtual character of norm `1` and positive degree is irreducible. -/
theorem mem_blocksIrr_of_norm_one' {f : X → ℂ} (hf : f ∈ BlocksVChar X)
    (hn : BlocksInnerProduct f f = 1) (hpos : 0 < (f 1).re) : f ∈ BlocksIrr X := by
  obtain ⟨χ, hpos' | hneg⟩ := blocksVChar_norm_one_signed_irreducible hf hn
  · rw [hpos']
    exact χ.2
  · exfalso
    have h1 := blocksIrr_identity_re_pos χ
    rw [hneg, Pi.neg_apply, Complex.neg_re] at hpos
    linarith

/-- The pairing of two virtual characters is an integer. -/
theorem bip_int {f h : X → ℂ} (hf : f ∈ BlocksVChar X) (hh : h ∈ BlocksVChar X) :
    ∃ m : ℤ, BlocksInnerProduct f h = m :=
  blocksInnerProduct_virtual_integer hf hh

end Inner

/-! ### Induced class functions -/

section Induced

variable [Fintype X]

theorem inducedFunction_one (H : Subgroup X) (β : H → ℂ) :
    inducedFunction H β 1 = (Nat.card X : ℂ) / Nat.card H * β 1 := by
  classical
  unfold inducedFunction
  have : ∀ g : X, (if hm : g⁻¹ * 1 * g ∈ H then β ⟨g⁻¹ * 1 * g, hm⟩ else 0) = β 1 := by
    intro g
    have hm : g⁻¹ * 1 * g ∈ H := by rw [mul_one, inv_mul_cancel]; exact H.one_mem
    simp only [hm, ↓reduceDIte]
    congr 1
    exact Subtype.ext (by simp)
  simp only [this, Finset.sum_const, Finset.card_univ, nsmul_eq_mul, ← Nat.card_eq_fintype_card]
  ring

/-- Induction from a normal subgroup vanishes off it. -/
theorem inducedFunction_eq_zero_of_normal (H : Subgroup X) [H.Normal] (β : H → ℂ) {x : X}
    (hx : x ∉ H) : inducedFunction H β x = 0 := by
  apply inducedFunction_eq_zero_of_support_avoids_conjugates H (H : Set X) β
    (fun h hh => absurd h.2 hh)
  intro g hg
  apply hx
  have : g * (g⁻¹ * x * g) * g⁻¹ ∈ H := (inferInstance : H.Normal).conj_mem _ hg g
  simpa [mul_assoc] using this

/-- Complex conjugation commutes with induction. -/
theorem conj_inducedFunction (H : Subgroup X) (β : H → ℂ) (x : X) :
    starRingEnd ℂ (inducedFunction H β x) =
      inducedFunction H (fun h => starRingEnd ℂ (β h)) x := by
  classical
  unfold inducedFunction
  rw [map_mul, map_inv₀, map_natCast, map_sum]
  congr 1
  refine Finset.sum_congr rfl fun g _ => ?_
  split_ifs <;> simp

open scoped Classical in
/-- **Induction in a TI situation.** If every `g` with `g⁻¹ a g ∈ H` lies in `M ≤ N(H)`, then
`Ind_H^X β (a) = |H|⁻¹ Σ_{x ∈ M} β(x⁻¹ a x)`. -/
theorem inducedFunction_eq_sum_of_TI (H M : Subgroup X)
    (hM : M ≤ Subgroup.normalizer (H : Set X)) (β : H → ℂ) {a : X} (ha : a ∈ H)
    (hTI : ∀ g : X, g⁻¹ * a * g ∈ H → g ∈ M) :
    inducedFunction H β a = (Nat.card H : ℂ)⁻¹ * ∑ x : M,
      β ⟨(x : X)⁻¹ * a * x, by
        have hx : ((x : X))⁻¹ ∈ Subgroup.normalizer (H : Set X) := (Subgroup.normalizer (H : Set X)).inv_mem (hM x.2)
        have := (Subgroup.mem_normalizer_iff.mp hx a).mp ha
        simpa using this⟩ := by
  classical
  unfold inducedFunction
  congr 1
  rw [← subgroup_conditional_sum M]
  refine Finset.sum_congr rfl fun g _ => ?_
  by_cases hg : g ∈ M
  · have hmem : g⁻¹ * a * g ∈ H := by
      have hx : g⁻¹ ∈ Subgroup.normalizer (H : Set X) := (Subgroup.normalizer (H : Set X)).inv_mem (hM hg)
      have := (Subgroup.mem_normalizer_iff.mp hx a).mp ha
      simpa using this
    simp only [hmem, hg, ↓reduceDIte]
  · simp only [hg, ↓reduceDIte]
    split_ifs with hmem
    · exact absurd (hTI g hmem) hg
    · rfl

end Induced

end CDCompact.TIInduction
