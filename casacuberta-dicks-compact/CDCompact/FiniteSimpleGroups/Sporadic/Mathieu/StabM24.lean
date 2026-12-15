/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.M24
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyTwo.Basic

/-!
# The two-point stabilizer of `M₂₄` is `M₂₂`

The bijection `f24 : Fin 22 ≃ {x : Fin 24 // x ≠ 0 ∧ x ≠ 1}`, `i ↦ pi24 i`, was found offline: it
conjugates the ATLAS generators `M22.a`, `M22.b` into `M24`. Their extensions (fixing `0`, `1`)
are checked by `decide` to be explicit products of the tables of `D24` (sifts through the
transversal of `M24` from level `2` on). So `extendDomain` embeds `M22` into
`Stab_{M24}(0) ⊓ Stab_{M24}(1)`, which has `244823040 / (24 · 23) = 443520 = |M22|` elements by
orbit–stabilizer on ordered pairs (`M24` is `2`-transitive).
-/

namespace CDCompact.Mathieu

open TauCeti.Sporadic Equiv MulAction

/-- The image of `i ∈ Fin 22` in `Fin 24 ∖ {0, 1}`. -/
def pi24 : Fin 22 → Fin 24 :=
  ![4, 11, 18, 8, 12, 6, 17, 7, 2, 10, 22, 14, 16, 20, 9, 15, 13, 19, 3, 5, 23, 21]

/-- The inverse of `pi24` (junk values at `0`, `1`). -/
def pi24inv : Fin 24 → Fin 22 :=
  ![0, 0, 8, 18, 0, 19, 5, 7, 3, 14, 9, 1, 4, 16, 11, 15, 12, 6, 2, 17, 13, 21, 10, 20]

theorem pi24_ne : ∀ i, pi24 i ≠ 0 ∧ pi24 i ≠ 1 := by decide

/-- The bijection `Fin 22 ≃ Fin 24 ∖ {0, 1}` along which `M22` sits in the two-point stabilizer. -/
def f24 : Fin 22 ≃ {x : Fin 24 // x ≠ 0 ∧ x ≠ 1} where
  toFun i := ⟨pi24 i, pi24_ne i⟩
  invFun x := pi24inv x.1
  left_inv := by intro i; revert i; decide
  right_inv := by intro x; revert x; decide

theorem extendDomain_M22_a :
    M22.a.extendDomain f24 =
      D24.g4 * D24.g2⁻¹ * (D24.k5 * D24.g3) * D24.g4 * (D24.h5 * D24.g5) * D24.g6⁻¹ := by
  decide +kernel

theorem extendDomain_M22_b :
    M22.b.extendDomain f24 =
      D24.g4⁻¹ * D24.g3⁻¹ * (D24.h5 * D24.g4) * (D24.k5⁻¹ * D24.g5⁻¹) * D24.g6 := by
  decide +kernel

/-- **The two-point stabilizer of `M₂₄` is isomorphic to `M₂₂`.** -/
theorem stabilizer_inf_M24_mulEquiv :
    Nonempty ((stabilizer M24 (0 : Fin 24) ⊓ stabilizer M24 (1 : Fin 24) : Subgroup M24) ≃* M22) := by
  obtain ⟨-, -, -, -, hg2, -, hg3, -, hg4, -, hg5, hh5, hk5, hg6⟩ := D24.tables_mem
  have : IsMultiplyPretransitive M24 (Fin 24) 2 := by
    have := D24.isMultiplyPretransitive_five
    exact isMultiplyPretransitive_of_le (n := 5) (by norm_num) (by simp)
  refine nonempty_mulEquiv_of_extendDomain M22.M22_def f24 ?_ ?_ _ ?_ ?_
  · rw [extendDomain_M22_a]
    exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem hg4 (inv_mem hg2)) (mul_mem hk5 hg3)) hg4)
      (mul_mem hh5 hg5)) (inv_mem hg6)
  · rw [extendDomain_M22_b]
    exact mul_mem (mul_mem (mul_mem (mul_mem (inv_mem hg4) (inv_mem hg3)) (mul_mem hh5 hg4))
      (mul_mem (inv_mem hk5) (inv_mem hg5))) hg6
  · intro g hg
    rw [Subgroup.mem_inf, mem_stabilizer_iff, mem_stabilizer_iff]
    exact ⟨hg 0 (by simp), hg 1 (by simp)⟩
  · have h := natCard_stabilizer_inf_mul (G := M24) (X := Fin 24) (x := 0) (y := 1) (by decide)
    rw [card_M24, Fintype.card_fin] at h
    rw [card_M22]
    omega

end CDCompact.Mathieu
