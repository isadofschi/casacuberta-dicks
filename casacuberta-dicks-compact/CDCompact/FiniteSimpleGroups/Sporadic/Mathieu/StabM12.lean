/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.M11
import CDCompact.FiniteSimpleGroups.Sporadic.Mathieu.M12

/-!
# The point stabilizer of `M₁₂` is `M₁₁`

The bijection `f12 : Fin 11 ≃ {x : Fin 12 // x ≠ 0}`, `i ↦ pi12 i`, was found offline: it
conjugates the ATLAS generators `M11.a`, `M11.b` into `M12`. Their extensions (fixing `0`) are
checked by `decide` to be explicit products of the tables of `D12` (sifts through the transversal
of `M12` from level `1` on). So `extendDomain` embeds `M11` into `Stab_{M12}(0)`, which has
`95040 / 12 = 7920 = |M11|` elements by orbit–stabilizer (`M12` is transitive).
-/

namespace CDCompact.Mathieu

open TauCeti.Sporadic Equiv MulAction

/-- The image of `i ∈ Fin 11` in `Fin 12 ∖ {0}`. -/
def pi12 : Fin 11 → Fin 12 := ![6, 1, 5, 3, 4, 7, 8, 2, 9, 10, 11]

/-- The inverse of `pi12` (junk value at `0`). -/
def pi12inv : Fin 12 → Fin 11 := ![0, 1, 7, 3, 4, 2, 0, 5, 6, 8, 9, 10]

theorem pi12_ne_zero : ∀ i, pi12 i ≠ 0 := by decide

/-- The bijection `Fin 11 ≃ Fin 12 ∖ {0}` along which `M11` sits in `Stab_{M12}(0)`. -/
def f12 : Fin 11 ≃ {x : Fin 12 // x ≠ 0} where
  toFun i := ⟨pi12 i, pi12_ne_zero i⟩
  invFun x := pi12inv x.1
  left_inv := by intro i; revert i; decide
  right_inv := by intro x; revert x; decide

theorem extendDomain_M11_a :
    M11.a.extendDomain f12 = D12.g1 * D12.g2 * (D12.h4 * D12.g3⁻¹) := by
  rw [← D11.aTable_eq]
  decide +kernel

theorem extendDomain_M11_b :
    M11.b.extendDomain f12 = D12.g3 * D12.g1 * D12.g3 * D12.g4⁻¹ := by
  rw [← D11.bTable_eq]
  decide +kernel

instance isPretransitive_M12 : IsPretransitive M12 (Fin 12) :=
  is_one_pretransitive_iff.1 <| by
    have := D12.isMultiplyPretransitive_five
    exact isMultiplyPretransitive_of_le (n := 5) (by norm_num) (by simp)

/-- **The point stabilizer of `M₁₂` is isomorphic to `M₁₁`.** -/
theorem stabilizer_M12_mulEquiv : Nonempty (stabilizer M12 (0 : Fin 12) ≃* M11) := by
  obtain ⟨-, -, hg1, -, hg2, -, hg3, -, hg4, hh4⟩ := D12.tables_mem
  refine nonempty_mulEquiv_of_extendDomain M11.M11_def f12 ?_ ?_ _ ?_ ?_
  · rw [extendDomain_M11_a]
    exact mul_mem (mul_mem hg1 hg2) (mul_mem hh4 (inv_mem hg3))
  · rw [extendDomain_M11_b]
    exact mul_mem (mul_mem (mul_mem hg3 hg1) hg3) (inv_mem hg4)
  · intro g hg
    rw [mem_stabilizer_iff]
    exact hg 0 (by simp)
  · have h := natCard_stabilizer_mul (G := M12) (0 : Fin 12)
    rw [card_M12, Nat.card_eq_fintype_card (α := Fin 12), Fintype.card_fin] at h
    rw [card_M11]
    omega

end CDCompact.Mathieu
