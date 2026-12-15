/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.B.BPaths

/-!
# The Baby Monster: an element of order 7, with no model

* collapse: if two adjacent generators are equal, all eleven are (`eq_of_eq_of_cox` along the
  tree, `t_eq_t_one_of`); then the adjoined relator `(t₄ t₃ t₂ t₅ t₆ t₇ t₈)⁹ = 1` reads
  `s⁶³ = s = 1`, so `G = 1` (`subsingleton_of`);
* `g7 = phi (finRotate 7)` (path `0-1-2-3-4-5`) has `g7 ^ 7 = 1`. If `g7 = 1` then `phi` kills
  the commutator `[c, s₁] = s₂ s₁` (`c = finRotate 7`), so `t₁ = t₂` and `G = 1`. Hence
  `orderOf g7 = 7` as soon as `G` is nontrivial (`orderOf_g7`).
-/

namespace CDCompact.BabyM

open Equiv TauCeti TauCeti.Sporadic TauCeti.BraidGroup CoxeterFamily

/-- Evaluates Coxeter entries of the `Y₄₃₃` diagram. -/
macro "b_cox_decide" : tactic =>
  `(tactic| (simp only [cox, BabyMonster.coxeterMatrix_apply, BabyMonster.edges_eq] <;> decide))

/-- If `t₁ = t₂` then all eleven generators are equal. -/
theorem t_eq_t_one_of (h : t 1 = t 2) (x : Fin 11) : t x = t 1 := by
  have h0 : t 1 = t 0 := eq_of_eq_of_cox t_cox (y := 2) h (by b_cox_decide) (by b_cox_decide)
  have h3 : t 2 = t 3 :=
    eq_of_eq_of_cox t_cox (y := 1) h.symm (by b_cox_decide) (by b_cox_decide)
  have h4 : t 3 = t 4 :=
    eq_of_eq_of_cox t_cox (y := 2) h3.symm (by b_cox_decide) (by b_cox_decide)
  have h5 : t 4 = t 5 :=
    eq_of_eq_of_cox t_cox (y := 3) h4.symm (by b_cox_decide) (by b_cox_decide)
  have h6 : t 5 = t 6 :=
    eq_of_eq_of_cox t_cox (y := 4) h5.symm (by b_cox_decide) (by b_cox_decide)
  have h7 : t 6 = t 7 :=
    eq_of_eq_of_cox t_cox (y := 5) h6.symm (by b_cox_decide) (by b_cox_decide)
  have h8 : t 4 = t 8 :=
    eq_of_eq_of_cox t_cox (y := 3) h4.symm (by b_cox_decide) (by b_cox_decide)
  have h9 : t 8 = t 9 :=
    eq_of_eq_of_cox t_cox (y := 4) h8.symm (by b_cox_decide) (by b_cox_decide)
  have h10 : t 9 = t 10 :=
    eq_of_eq_of_cox t_cox (y := 8) h9.symm (by b_cox_decide) (by b_cox_decide)
  have a2 : t 2 = t 1 := h.symm
  have a3 : t 3 = t 1 := h3.symm.trans a2
  have a4 : t 4 = t 1 := h4.symm.trans a3
  have a5 : t 5 = t 1 := h5.symm.trans a4
  have a6 : t 6 = t 1 := h6.symm.trans a5
  have a7 : t 7 = t 1 := h7.symm.trans a6
  have a8 : t 8 = t 1 := h8.symm.trans a4
  have a9 : t 9 = t 1 := h9.symm.trans a8
  have a10 : t 10 = t 1 := h10.symm.trans a9
  fin_cases x
  exacts [h0.symm, rfl, a2, a3, a4, a5, a6, a7, a8, a9, a10]

/-- If `t₁ = t₂` then `G` is trivial. -/
theorem eq_one_of (h : t 1 = t 2) (z : G) : z = 1 := by
  have hall := t_eq_t_one_of h
  have hs2 : t 1 * t 1 = 1 := mul_self t_cox 1
  have e := t_extraOne
  rw [hall 4, hall 3, hall 2, hall 5, hall 6, hall 7, hall 8] at e
  simp only [hs2, one_mul] at e
  have h1 : t 1 = 1 := by
    rw [← e, show (9 : ℕ) = 2 * 4 + 1 from rfl, pow_succ, pow_mul, pow_two, hs2, one_pow,
      one_mul]
  have hz : z ∈ Subgroup.closure (Set.range t) := closure_t ▸ Subgroup.mem_top z
  rw [Subgroup.closure_eq_bot_iff.2] at hz
  · exact hz
  · rintro _ ⟨i, rfl⟩
    exact (hall i).trans h1

/-! ### The element of order 7 -/

/-- `φ(c)`, `c = finRotate 7`, on the path `0-1-2-3-4-5`. -/
noncomputable def g7 : G := phi (finRotate 7)

theorem g7_pow : g7 ^ 7 = 1 := by
  rw [g7, ← map_pow]
  have : (finRotate 7) ^ 7 = 1 := by decide
  rw [this, map_one]

/-- `[c, s₁] = s₂ s₁` in `S₇`. -/
theorem finRotate_comm :
    finRotate 7 * transposition (1 : Fin (7 - 1)) * (finRotate 7)⁻¹ *
      transposition (1 : Fin (7 - 1)) =
      transposition (2 : Fin (7 - 1)) * transposition (1 : Fin (7 - 1)) := by
  decide

theorem t_one_eq_of (hg : g7 = 1) : t 1 = t 2 := by
  have h := congrArg phi finRotate_comm
  simp only [map_mul, map_inv] at h
  rw [show phi (finRotate 7) = 1 from hg] at h
  simp only [phi, pathHom_transposition, inv_one, mul_one, one_mul] at h
  have h' : t 2 * t 1 = 1 := by
    have h1 : t (pLong 1) * t (pLong 1) = 1 := mul_self t_cox _
    rw [h1] at h
    exact h.symm
  rw [eq_inv_of_mul_eq_one_left h', inv_eq t_cox]

/-- **`G` has an element of order 7** once it is nontrivial. -/
theorem orderOf_g7 (hG : Nontrivial G) : orderOf g7 = 7 := by
  have : Fact (Nat.Prime 7) := ⟨by norm_num⟩
  refine orderOf_eq_prime g7_pow fun h1 => ?_
  obtain ⟨z, hz⟩ := exists_ne (1 : G)
  exact hz (eq_one_of (t_one_eq_of h1) z)

end CDCompact.BabyM
