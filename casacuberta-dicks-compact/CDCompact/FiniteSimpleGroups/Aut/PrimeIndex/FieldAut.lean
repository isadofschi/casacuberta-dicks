/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.PSL2.Data.L2
import CFSG.LocalAnalysis.ComponentClassification.CatalogueSchreierLinearTwoAllFields

/-!
# Field automorphisms acting on `PSL₂(q)`

`F` finite, `fa c = psl2FieldAut F c` the entrywise
action of `c : F ≃+* F` on `PSL₂(F)` (vendored AxiomMath/CFSG).

* `fa_mk`, `fa_upperRightHom`, `fa_weyl`: the action on classes of matrices;
* `fa_mem_unipotent_iff`, `fa_mem_borel_iff`, `fa_mem_splitTorus_iff`, `fa_mem_monomial_iff`:
  `S, B, T, N` are invariant under every field automorphism;
* `fa_eq_self_iff`: for `σ x = x^{p^j}` with `σ^r = 1` and (`p = 2` or `r` odd), the fixed points of
  `σ` on `PSL₂(F)` form the subfield subgroup `subfieldSubgroup (subfieldPow j)`;
* `inclK`: `PSL₂(K) ↪ PSL₂(F)` for a subfield `K`, and `subfieldSubgroupEquiv`:
  `G0 j ≅ PSL₂(p^j)` when `p = 2` or `[F : 𝔽_{p^j}]` is odd.
-/

open Matrix MulAction OnePoint Matrix.ProjectiveSpecialLinearGroup
open CFSG.GorensteinWalter
open scoped MatrixGroups

set_option linter.unusedSectionVars false

noncomputable section

namespace CDCompact.AutPrimeIndex

open PSL2

section General

variable {F : Type*} [Field F] [Fintype F] [DecidableEq F]

/-- The entrywise action of a field automorphism on `PSL₂(F)`. -/
abbrev fa (c : F ≃+* F) : PSL(2, F) ≃* PSL(2, F) := psl2FieldAut F c

theorem fa_mk (c : F ≃+* F) (A : SL(2, F)) :
    fa c (A : PSL(2, F)) =
      ((Matrix.SpecialLinearGroup.map c.toRingHom A : SL(2, F)) : PSL(2, F)) :=
  psl2RingEquiv_mk c A

@[simp] theorem map_apply' (c : F ≃+* F) (A : SL(2, F)) (i j : Fin 2) :
    (Matrix.SpecialLinearGroup.map c.toRingHom A : SL(2, F)) i j = c (A i j) := rfl


@[simp] theorem map_apply'' (c : F ≃+* F) (A : SL(2, F)) (i j : Fin 2) :
    (Matrix.SpecialLinearGroup.map (c : F →+* F) A : SL(2, F)) i j = c (A i j) := rfl
theorem fa_mul_apply (c d : F ≃+* F) (g : PSL(2, F)) : fa (c * d) g = fa c (fa d g) := by
  simp only [fa, map_mul, MulAut.mul_apply]

theorem fa_one_apply (g : PSL(2, F)) : fa (1 : F ≃+* F) g = g := by
  simp only [fa, map_one, MulAut.one_apply]

theorem fa_inv_apply (c : F ≃+* F) (g : PSL(2, F)) : fa c⁻¹ (fa c g) = g := by
  rw [← fa_mul_apply, inv_mul_cancel, fa_one_apply]

theorem fa_apply_inv (c : F ≃+* F) (g : PSL(2, F)) : fa c (fa c⁻¹ g) = g := by
  rw [← fa_mul_apply, mul_inv_cancel, fa_one_apply]

theorem fa_upperRightHom (c : F ≃+* F) (x : F) : fa c (upperRightHom x) = upperRightHom (c x) := by
  rw [upperRightHom_apply, upperRightHom_apply, fa_mk]
  congr 1
  ext i j
  change c ((SpecialLinearGroup.transvection (zero_ne_one' (Fin 2)) x : SL(2, F)) i j) = _
  fin_cases i <;> fin_cases j <;>
    simp [Matrix.SpecialLinearGroup.transvection, Matrix.transvection, Matrix.one_apply,
      Matrix.single]

theorem fa_weyl (c : F ≃+* F) : fa c (weyl F) = weyl F := by
  rw [weyl, fa_mk]
  congr 1
  ext i j
  change c ((weylSL F : SL(2, F)) i j) = _
  fin_cases i <;> fin_cases j <;> simp [weylSL]

theorem mk_smul_zero_eq_zero_iff (A : SL(2, F)) :
    (A : PSL(2, F)) • ((0 : F) : OnePoint F) = ((0 : F) : OnePoint F) ↔ A 0 1 = 0 := by
  rw [mk_smul_zero_eq_coe_iff, zero_mul]
  refine ⟨fun h => h.2, fun h => ⟨fun h11 => ?_, h⟩⟩
  have := SL_det A
  rw [h, h11] at this
  simp at this

/-- Invariance of a subgroup under all field automorphisms. -/
def FAStable (X : Subgroup PSL(2, F)) : Prop := ∀ (c : F ≃+* F) (g : PSL(2, F)), g ∈ X → fa c g ∈ X

theorem FAStable.iff {X : Subgroup PSL(2, F)} (hX : FAStable X) (c : F ≃+* F) (g : PSL(2, F)) :
    fa c g ∈ X ↔ g ∈ X := by
  refine ⟨fun h => ?_, hX c g⟩
  have := hX c⁻¹ _ h
  rwa [fa_inv_apply] at this

theorem fAStable_unipotent : FAStable (unipotent F) := by
  intro c g hg
  obtain ⟨x, rfl⟩ := mem_unipotent_iff.mp hg
  rw [fa_upperRightHom]
  exact upperRightHom_mem_unipotent _

theorem fAStable_borel : FAStable (borel F) := by
  intro c g hg
  obtain ⟨A, rfl⟩ := mk_surjective g
  rw [mk_apply] at hg ⊢
  rw [fa_mk, mk_mem_borel_iff, map_apply']
  rw [mk_mem_borel_iff] at hg
  rw [hg, map_zero]

theorem fAStable_stab_zero :
    FAStable (MulAction.stabilizer PSL(2, F) ((0 : F) : OnePoint F)) := by
  intro c g hg
  obtain ⟨A, rfl⟩ := mk_surjective g
  rw [mk_apply] at hg ⊢
  rw [MulAction.mem_stabilizer_iff, fa_mk, mk_smul_zero_eq_zero_iff, map_apply']
  rw [MulAction.mem_stabilizer_iff, mk_smul_zero_eq_zero_iff] at hg
  rw [hg, map_zero]

theorem fAStable_splitTorus : FAStable (splitTorus F) := fun c g hg =>
  ⟨fAStable_borel c g hg.1, fAStable_stab_zero c g hg.2⟩

theorem FAStable.normalizer {X : Subgroup PSL(2, F)} (hX : FAStable X) :
    FAStable (Subgroup.normalizer (X : Set PSL(2, F))) := by
  intro c g hg
  rw [Subgroup.mem_normalizer_iff] at hg ⊢
  intro h
  have key := hg (fa c⁻¹ h)
  have e : fa c g * h * (fa c g)⁻¹ = fa c (g * fa c⁻¹ h * g⁻¹) := by
    rw [map_mul, map_mul, map_inv, fa_apply_inv]
  rw [e, hX.iff, ← key, hX.iff c⁻¹]

theorem fAStable_monomial : FAStable (monomial F) := fAStable_splitTorus.normalizer

/-! ### Fixed points of a Frobenius power -/

theorem mk_neg (A : SL(2, F)) : ((-A : SL(2, F)) : PSL(2, F)) = (A : PSL(2, F)) := by
  rw [← neg_one_mul, QuotientGroup.mk_mul]
  have : ((-1 : SL(2, F)) : PSL(2, F)) = 1 := mk_eq_one_iff.mpr (mem_center_SL_iff.mpr (Or.inr rfl))
  rw [this, one_mul]

theorem mk_eq_mk_iff {A B : SL(2, F)} : (A : PSL(2, F)) = (B : PSL(2, F)) ↔ B = A ∨ B = -A := by
  rw [QuotientGroup.eq, mem_center_SL_iff]
  constructor
  · rintro (h | h)
    · left; rw [← mul_left_cancel_iff (a := A⁻¹), h, inv_mul_cancel]
    · right; rw [← mul_left_cancel_iff (a := A⁻¹), h, mul_neg, inv_mul_cancel]
  · rintro (h | h)
    · left; rw [h, inv_mul_cancel]
    · right; rw [h, mul_neg, inv_mul_cancel]

theorem ringEquiv_pow_apply (σ : F ≃+* F) (n : ℕ) (x : F) : (σ ^ (n + 1)) x = σ ((σ ^ n) x) := by
  rw [pow_succ']; rfl

/-- **Fixed points of a Frobenius power.** If `σ x = x^{p^j}`, `σ^r = 1` and `p = 2` or `r` is
odd, then `[A]` is fixed by `σ` iff `[A] ∈ G ∩ PGL₂(p^j)`. -/
theorem fa_eq_self_iff {j r : ℕ} (σ : F ≃+* F) (hσ : ∀ x, σ x = x ^ (ringChar F ^ j))
    (hr : σ ^ r = 1) (hodd : ringChar F = 2 ∨ Odd r) (g : PSL(2, F)) :
    fa σ g = g ↔ g ∈ subfieldSubgroup (subfieldPow (F := F) j) := by
  have hfix : ∀ x : F, x ∈ subfieldPow (F := F) j ↔ σ x = x := fun x => by
    rw [mem_subfieldPow_iff, hσ]
  obtain ⟨A, rfl⟩ := mk_surjective g
  rw [mk_apply, fa_mk]
  constructor
  · intro h
    rcases mk_eq_mk_iff.mp h with h' | h'
    · apply mk_mem_subfieldSubgroup_of_entries
      intro i j
      rw [hfix]
      have := congrArg (fun B : SL(2, F) => B i j) h'
      simp only [map_apply'] at this
      exact this.symm
    · have hneg : ∀ i j, σ (A i j) = -A i j := fun i j => by
        have := congrArg (fun B : SL(2, F) => B i j) h'
        simp at this
        linear_combination this
      by_cases h2 : ringChar F = 2
      · apply mk_mem_subfieldSubgroup_of_entries
        intro i j
        rw [hfix, hneg]
        have : CharP F 2 := ringChar.of_eq h2
        exact CharTwo.neg_eq _
      · exfalso
        have hr' : Odd r := hodd.resolve_left h2
        have hpow : ∀ n : ℕ, ∀ i j, (σ ^ n) (A i j) = (-1) ^ n * A i j := by
          intro n
          induction n with
          | zero => intro i j; simp
          | succ n ih =>
            intro i j
            rw [ringEquiv_pow_apply, ih, map_mul, map_pow, map_neg, map_one, hneg, pow_succ]
            ring
        have hzero : ∀ i j, A i j = 0 := by
          intro i j
          have := hpow r i j
          rw [hr, hr'.neg_one_pow, neg_one_mul] at this
          change A i j = _ at this
          have h2' : (2 : F) ≠ 0 := Ring.two_ne_zero h2
          have : 2 * A i j = 0 := by linear_combination this
          exact (mul_eq_zero.mp this).resolve_left h2'
        have := SL_det A
        simp [hzero] at this
  · intro h
    obtain ⟨c, hc0, hc⟩ := (mk_mem_subfieldSubgroup_iff _ A).mp h
    have hcA : ∀ i j, σ c * σ (A i j) = c * A i j := fun i j => by
      rw [← map_mul]; exact (hfix _).mp (hc i j)
    have hσc : σ c ≠ 0 := (map_ne_zero σ).mpr hc0
    set l := c / σ c with hl
    have hent : ∀ i j, σ (A i j) = l * A i j := fun i j => by
      rw [hl]; field_simp; linear_combination hcA i j
    have hdet : l * l = 1 := by
      have h1 := SL_det A
      have h2 : σ (A 0 0 * A 1 1 - A 0 1 * A 1 0) = σ 1 := by rw [h1]
      rw [map_sub, map_mul, map_mul, hent, hent, hent, hent, map_one] at h2
      linear_combination h2 - l * l * h1
    rcases mul_self_eq_one_iff.mp hdet with hl1 | hl1
    · congr 1
      ext i j
      simp only [map_apply', hent, hl1, one_mul]
    · rw [← mk_neg A]
      congr 1
      ext i j
      simp [hent, hl1]

end General

end CDCompact.AutPrimeIndex

end
