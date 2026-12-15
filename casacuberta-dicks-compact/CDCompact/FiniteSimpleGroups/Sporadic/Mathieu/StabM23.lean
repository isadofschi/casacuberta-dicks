/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.M24
import TauCeti.GroupTheory.SpecificGroups.Sporadic.Mathieu.TwentyThree.Basic

/-!
# The point stabilizer of `M₂₄` is (TauCeti's permutation model of) `M₂₃`

The bijection `f23 : Fin 23 ≃ {x : Fin 24 // x ≠ 0}`, `i ↦ pi23 i`, was found offline: it
conjugates the ATLAS generators `M23.a`, `M23.b` into `M24`. Their extensions (fixing `0`) are
checked by `decide` to be explicit products of the tables of `D24` (sifts through the transversal
of `M24` from level `1` on). So `extendDomain` embeds `M23` into `Stab_{M24}(0)`, which has
`244823040 / 24 = 10200960 = |M23|` elements by orbit–stabilizer (`M24` is transitive).
-/

namespace CDCompact.Mathieu

open TauCeti.Sporadic Equiv MulAction

/-- The image of `i ∈ Fin 23` in `Fin 24 ∖ {0}`. -/
def pi23 : Fin 23 → Fin 24 :=
  ![3, 5, 2, 17, 1, 14, 18, 6, 8, 21, 22, 4, 20, 19, 7, 9, 11, 15, 10, 12, 23, 13, 16]

/-- The inverse of `pi23` (junk value at `0`). -/
def pi23inv : Fin 24 → Fin 23 :=
  ![0, 4, 2, 0, 11, 1, 7, 14, 8, 15, 18, 16, 19, 21, 5, 17, 22, 3, 6, 13, 12, 9, 10, 20]

theorem pi23_ne_zero : ∀ i, pi23 i ≠ 0 := by decide

/-- The bijection `Fin 23 ≃ Fin 24 ∖ {0}` along which `M23` sits in `Stab_{M24}(0)`. -/
def f23 : Fin 23 ≃ {x : Fin 24 // x ≠ 0} where
  toFun i := ⟨pi23 i, pi23_ne_zero i⟩
  invFun x := pi23inv x.1
  left_inv := by intro i; revert i; decide
  right_inv := by intro x; revert x; decide

theorem extendDomain_M23_a :
    M23.a.extendDomain f23 =
      D24.g4 * D24.g2 * (D24.g3 * D24.h3) * (D24.h4 * D24.g4) * D24.k5⁻¹ * D24.g6 := by
  decide +kernel

theorem extendDomain_M23_b :
    M23.b.extendDomain f23 =
      D24.g1 * (D24.h5⁻¹ * D24.g2⁻¹) * D24.h3⁻¹ * (D24.g4⁻¹ * D24.g5⁻¹ * D24.g4) * D24.k5 := by
  decide +kernel

/-- **The point stabilizer of `M₂₄` is isomorphic to the permutation model `M₂₃`.** -/
theorem stabilizer_M24_mulEquiv_M23 : Nonempty (stabilizer M24 (0 : Fin 24) ≃* M23) := by
  obtain ⟨-, -, hg1, -, hg2, -, hg3, hh3, hg4, hh4, hg5, hh5, hk5, hg6⟩ := D24.tables_mem
  have : IsPretransitive M24 (Fin 24) := is_one_pretransitive_iff.1 <| by
    have := D24.isMultiplyPretransitive_five
    exact isMultiplyPretransitive_of_le (n := 5) (by norm_num) (by simp)
  refine nonempty_mulEquiv_of_extendDomain M23_def f23 ?_ ?_ _ ?_ ?_
  · rw [extendDomain_M23_a]
    exact mul_mem (mul_mem (mul_mem (mul_mem (mul_mem hg4 hg2) (mul_mem hg3 hh3))
      (mul_mem hh4 hg4)) (inv_mem hk5)) hg6
  · rw [extendDomain_M23_b]
    exact mul_mem (mul_mem (mul_mem (mul_mem hg1 (mul_mem (inv_mem hh5) (inv_mem hg2)))
      (inv_mem hh3)) (mul_mem (mul_mem (inv_mem hg4) (inv_mem hg5)) hg4)) hk5
  · intro g hg
    rw [mem_stabilizer_iff]
    exact hg 0 (by simp)
  · have h := natCard_stabilizer_mul (G := M24) (0 : Fin 24)
    rw [card_M24, Nat.card_eq_fintype_card (α := Fin 24), Fintype.card_fin] at h
    rw [card_M23]
    omega

end CDCompact.Mathieu
