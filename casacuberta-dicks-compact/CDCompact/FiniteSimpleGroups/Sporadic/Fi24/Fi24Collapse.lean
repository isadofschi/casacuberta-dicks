/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Fi24.Fi24Paths

/-!
# Fi₂₄′: an element of order 11 in `D = [A, A]`, with no model

* `closure_y`: the Schreier generators `y x = a x` (`x ≠ a`) generate `D`, through TauCeti's
  identification `fi24PrimeGroupMulEquivCommutator` of `D` with the `Fi₂₄′` presentation;
* collapse: if two adjacent generators are equal, all twelve are (`eq_of_eq_of_cox`: `x = y`,
  `(x z)³ = 1`, `(y z)² = 1` give `x = z`), so `D = 1`;
* `g11 = phi (finRotate 11)` (the long path `l-k-a-b-c-d-e-f-g-j`) is even and `g11 ^ 11 = 1`.
  If `g11 = 1` then `phi` kills the commutator `[c, s₁] = s₂ s₁` (`c = finRotate 11`), so
  `a = k` and `D = 1`. Hence `orderOf g11 = 11` as soon as `D` is nontrivial (`orderOf_g11`).
-/

namespace CDCompact.Fi24

open Equiv TauCeti TauCeti.Sporadic TauCeti.BraidGroup

theorem s_mul_s_mem (x : Fin 12) : s 0 * s x ∈ D := by
  rw [mem_D_iff, map_mul, fi24ParityHom_of, fi24ParityHom_of]
  decide

/-- The Schreier generator `y x = a x` of `D`. -/
def y (x : Fin 12) : D := ⟨s 0 * s x, s_mul_s_mem x⟩

@[simp] theorem coe_y (x : Fin 12) : (y x : A) = s 0 * s x := rfl

/-- **The Schreier generators generate `D`** (TauCeti's identification of `D` with the `Fi₂₄′`
presentation sends the presentation generators to the `y x`). -/
theorem closure_y : Subgroup.closure (Set.range fun i : Fin 11 => y i.succ) = ⊤ := by
  rw [eq_top_iff]
  rintro z -
  obtain ⟨w, rfl⟩ := fi24PrimeGroupMulEquivCommutator.surjective z
  have hw : w ∈ Subgroup.closure (Set.range PresentedGroup.of) := by
    rw [PresentedGroup.closure_range_of]; trivial
  induction hw using Subgroup.closure_induction with
  | mem x hx =>
    obtain ⟨k, rfl⟩ := hx
    refine Subgroup.subset_closure ⟨Fin.cast (by simp) k, Subtype.ext ?_⟩
    exact (coe_fi24PrimeGroupMulEquivCommutator_of (Fin.cast (by simp) k)).symm
  | one => rw [map_one]; exact one_mem _
  | mul a b _ _ ha hb => rw [map_mul]; exact mul_mem ha hb
  | inv a _ ha => rw [map_inv]; exact inv_mem ha

/-! ### Collapse -/

/-- Evaluates Coxeter entries of the source diagram. -/
macro "cox_decide" : tactic =>
  `(tactic| (simp only [cox, fi24AutomorphismCoxeterMatrix_apply, fi24AutomorphismEdges_def] <;>
    decide))

/-- **Propagation**: `x = y`, `(x z)³ = 1` and `(y z)² = 1` give `x = z`. -/
theorem eq_of_eq_of_cox {x y z : Fin 12} (hxy : s x = s y) (h3 : cox x z = 3)
    (h2 : cox y z = 2) : s x = s z := by
  have e3 := s_mul_s_pow x z
  rw [h3] at e3
  have e2 := s_mul_s_pow y z
  rw [h2, ← hxy] at e2
  have h1 : s x * s z = 1 := by
    have := pow_succ (s x * s z) 2
    rw [e3, e2, one_mul] at this
    exact this.symm
  calc s x = s x * (s z * s z) := by rw [s_mul_self, mul_one]
    _ = s z := by rw [← mul_assoc, h1, one_mul]

/-- If `a = k` then all twelve generators are equal. -/
theorem s_eq_s_zero_of (h : s 0 = s 10) (x : Fin 12) : s x = s 0 := by
  have hl : s 10 = s 11 := eq_of_eq_of_cox (y := 0) h.symm (by cox_decide) (by cox_decide)
  have hb : s 0 = s 1 := eq_of_eq_of_cox (y := 10) h (by cox_decide) (by cox_decide)
  have hc : s 1 = s 2 := eq_of_eq_of_cox (y := 0) hb.symm (by cox_decide) (by cox_decide)
  have hd : s 2 = s 3 := eq_of_eq_of_cox (y := 1) hc.symm (by cox_decide) (by cox_decide)
  have he : s 3 = s 4 := eq_of_eq_of_cox (y := 2) hd.symm (by cox_decide) (by cox_decide)
  have hh : s 3 = s 7 := eq_of_eq_of_cox (y := 2) hd.symm (by cox_decide) (by cox_decide)
  have hi : s 7 = s 8 := eq_of_eq_of_cox (y := 3) hh.symm (by cox_decide) (by cox_decide)
  have hf : s 4 = s 5 := eq_of_eq_of_cox (y := 3) he.symm (by cox_decide) (by cox_decide)
  have hg : s 5 = s 6 := eq_of_eq_of_cox (y := 4) hf.symm (by cox_decide) (by cox_decide)
  have hj : s 6 = s 9 := eq_of_eq_of_cox (y := 5) hg.symm (by cox_decide) (by cox_decide)
  fin_cases x
  · rfl
  · exact hb.symm
  · exact (hb.trans hc).symm
  · exact (hb.trans (hc.trans hd)).symm
  · exact (hb.trans (hc.trans (hd.trans he))).symm
  · exact (hb.trans (hc.trans (hd.trans (he.trans hf)))).symm
  · exact (hb.trans (hc.trans (hd.trans (he.trans (hf.trans hg))))).symm
  · exact (hb.trans (hc.trans (hd.trans hh))).symm
  · exact (hb.trans (hc.trans (hd.trans (hh.trans hi)))).symm
  · exact (hb.trans (hc.trans (hd.trans (he.trans (hf.trans (hg.trans hj)))))).symm
  · exact h.symm
  · exact (h.trans hl).symm

/-- If `a = k` then `D = 1`. -/
theorem D_bot_of (h : s 0 = s 10) : (⊤ : Subgroup D) = ⊥ := by
  rw [← closure_y, Subgroup.closure_eq_bot_iff]
  rintro _ ⟨i, rfl⟩
  refine Subtype.ext ?_
  simp only [coe_y, OneMemClass.coe_one]
  rw [s_eq_s_zero_of h i.succ, s_mul_self]

/-! ### The element of order 11 -/

/-- `φ(c)`, `c = finRotate 11`, on the long path `l-k-a-b-c-d-e-f-g-j`. -/
noncomputable def g11 : A := phi (finRotate 11)

theorem g11_mem : g11 ∈ D := by
  rw [mem_D_iff, g11, phi, parity_pathHom]
  have h : Perm.sign (finRotate 11) = 1 := (sign_finRotate 11).trans (by norm_num)
  rw [h, map_one]

theorem g11_pow : g11 ^ 11 = 1 := by
  rw [g11, ← map_pow]
  have : (finRotate 11) ^ 11 = 1 := by decide
  rw [this, map_one]

/-- `[c, s₁] = s₂ s₁` in `S₁₁`. -/
theorem finRotate_comm :
    finRotate 11 * transposition (1 : Fin (11 - 1)) * (finRotate 11)⁻¹ *
      transposition (1 : Fin (11 - 1)) =
      transposition (2 : Fin (11 - 1)) * transposition (1 : Fin (11 - 1)) := by
  decide

theorem s_zero_eq_of_g11 (hg : g11 = 1) : s 0 = s 10 := by
  have h := congrArg phi finRotate_comm
  simp only [map_mul, map_inv] at h
  rw [show phi (finRotate 11) = 1 from hg] at h
  simp only [phi, pathHom_transposition, inv_one, mul_one] at h
  have h' : s 0 * s 10 = 1 := by
    have h1 : s (qLong 1) * s (qLong 1) = 1 := s_mul_self _
    rw [one_mul, h1] at h
    exact h.symm
  rw [eq_inv_of_mul_eq_one_left h', s_inv]

/-- `g11` as an element of `D`. -/
noncomputable def g11D : D := ⟨g11, g11_mem⟩

/-- **`D` has an element of order 11** once it is nontrivial. -/
theorem orderOf_g11 (hD : Nontrivial D) : orderOf g11D = 11 := by
  have : Fact (Nat.Prime 11) := ⟨by norm_num⟩
  refine orderOf_eq_prime (Subtype.ext ?_) ?_
  · simp only [g11D, SubgroupClass.coe_pow, OneMemClass.coe_one]
    exact g11_pow
  · intro h1
    have hg : g11 = 1 := congrArg Subtype.val h1
    exact bot_ne_top (D_bot_of (s_zero_eq_of_g11 hg)).symm

end CDCompact.Fi24
