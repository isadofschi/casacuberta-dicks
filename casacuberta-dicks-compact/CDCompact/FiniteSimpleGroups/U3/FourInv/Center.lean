/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CFSG.LieType.Universal.Unitary.Clause0

/-!
# The centre of `SUid σ n` is the scalars (`n ≥ 3`, `σ = x ↦ x^q`)

Read off from Axiom's `isQuasisimple_statedSU_of_card` (centre of `StatedSU` = scalars) and
`SUid_eq_statedSU`. Needed to pass from `SUid σ 3` to `PSU₃(q)`.
-/

open CFSG.ClassicalGroups.Unitary CFSG.LieType.Universal.Unitary CFSG.LieType.BorelTits
  CFSG.Assembly.LowTwoRank

namespace CDCompact.U3FourInv

variable {K : Type} [Field K] [Finite K] {p f : ℕ} [Fact p.Prime] [CharP K p] {n : ℕ}

/-- `g ∈ Z(SUid σ n)` iff `g` is a scalar matrix (`n ≥ 3`, `(n, q) ≠ (3, 2)`). -/
theorem mem_center_SUid_iff (hK : Nat.card K = (p ^ f) ^ 2) (hn : 3 ≤ n)
    (hnq : (n, p ^ f) ≠ (3, 2)) (g : SUid (unitaryInvolution K p f) n) :
    g ∈ Subgroup.center (SUid (unitaryInvolution K p f) n) ↔
      (g : GL (Fin n) K) ∈ StatedScalars (Fin n) K := by
  have hE := SUid_eq_statedSU hK n
  have hZ := (isQuasisimple_statedSU_of_card hK hn hnq).2
  rw [Subgroup.mem_center_iff]
  constructor
  · intro h
    have hg : (g : GL (Fin n) K) ∈ StatedSU n (p ^ f) K := by rw [← hE]; exact g.2
    have hc : (⟨g, hg⟩ : StatedSU n (p ^ f) K) ∈ Subgroup.center (StatedSU n (p ^ f) K) := by
      rw [Subgroup.mem_center_iff]
      intro y
      have hy : (y : GL (Fin n) K) ∈ SUid (unitaryInvolution K p f) n := by rw [hE]; exact y.2
      have e := congrArg Subtype.val (h ⟨y, hy⟩)
      exact Subtype.ext e
    rw [hZ, Subgroup.mem_subgroupOf] at hc
    exact hc
  · intro hs y
    have hc : (g : GL (Fin n) K) ∈ Subgroup.center (GL (Fin n) K) := by
      rw [Matrix.GeneralLinearGroup.center_eq_range_scalar]
      exact hs
    exact Subtype.ext (Subgroup.mem_center_iff.mp hc (y : GL (Fin n) K))

end CDCompact.U3FourInv
