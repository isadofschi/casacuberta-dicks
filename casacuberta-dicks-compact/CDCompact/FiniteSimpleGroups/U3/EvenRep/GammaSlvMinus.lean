/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.GammaSlvMinusAux

/-!
# `U₃(2^k)`: Frattini argument in `M3` and arithmetic, group theory

`gs_frattini` (an element of `M3` of order `3` is inverted by an element of even order of `M3`),
`gs_k_odd_of_sub`, `gs_three_of_M3`, `gs_isSolvable_zpowers`.

The connectivity of `Γ_x` in the case `r ∤ q + 1` (`gs_minus`) is in
`OS/S6/U3EvenRep/GammaSlvMinus.lean`.
-/

open Subgroup (card_conjugateBy conjugateBy mem_conjugateBy)
open scoped MatrixGroups
open CDCompact.RankOne CDCompact.ReeRep PSL2

set_option linter.unusedSectionVars false
set_option warn.classDefReducibility false

namespace CDCompact.U3EvenRep

attribute [local instance] gsFT gsDE

variable {G : Type} [Group G] {k : ℕ} (S : U3EvenStd G k)
include S

theorem gs_frattini (hk : Even k) {g x : G} (hx : x ∈ conjugateBy g S.M3) (h3 : orderOf x = 3) :
    ∃ u ∈ conjugateBy g S.M3, 2 ∣ orderOf u ∧ u * x * u⁻¹ = x⁻¹ := by
  have ho : orderOf (g⁻¹ * x * g) = 3 := by
    have := orderOf_conj g⁻¹ x; rw [inv_inv] at this; rw [this, h3]
  obtain ⟨u, hu, h2, hux⟩ := gs_frattini_one S hk (mem_conjugateBy.mp hx) ho
  refine ⟨g * u * g⁻¹, gs_conj_mem_conjS.mpr hu, by rw [orderOf_conj]; exact h2, ?_⟩
  calc g * u * g⁻¹ * x * (g * u * g⁻¹)⁻¹ = g * (u * (g⁻¹ * x * g) * u⁻¹) * g⁻¹ := by group
    _ = g * (g⁻¹ * x * g)⁻¹ * g⁻¹ := by rw [hux]
    _ = x⁻¹ := by group

/-! ### Arithmetic -/

lemma gs_k_odd_of_sub (h1 : IsU3SubIndex k 1) : Odd k := by
  have hp : k.Prime := by have := h1.2.1; rwa [Nat.div_one] at this
  have h2 : k ≠ 2 := by have := h1.2.2; rwa [Nat.div_one] at this
  exact hp.odd_of_ne_two h2

lemma gs_three_of_M3 {g x : G} (hx : x ∈ conjugateBy g S.M3) (hp : (orderOf x).Prime)
    (hodd : Odd (orderOf x)) (hr : ¬ orderOf x ∣ 2 ^ k + 1) : orderOf x = 3 := by
  have h1 : orderOf x ∣ 6 * (2 ^ k + 1) ^ 2 := by
    rw [← S.card_M3]
    have := Subgroup.orderOf_dvd_natCard _ hx
    rw [card_conjugateBy] at this
    exact this.mul_right _
  rcases (Nat.Prime.dvd_mul hp).mp h1 with h | h
  · rcases (Nat.Prime.dvd_mul hp).mp (show orderOf x ∣ 2 * 3 from h) with h' | h'
    · have := (Nat.prime_dvd_prime_iff_eq hp Nat.prime_two).mp h'
      rw [this] at hodd
      exact absurd even_two (Nat.not_even_iff_odd.mpr hodd)
    · exact (Nat.prime_dvd_prime_iff_eq hp Nat.prime_three).mp h'
  · exact absurd (hp.dvd_of_dvd_pow h) hr

lemma gs_isSolvable_zpowers (x : G) : Group.IsSolvable (Subgroup.zpowers x) :=
  Group.isSolvable_of_comm fun a b => by
    obtain ⟨m, hm⟩ := Subgroup.mem_zpowers_iff.mp a.2
    obtain ⟨n, hn⟩ := Subgroup.mem_zpowers_iff.mp b.2
    exact Subtype.ext (by
      simp only [Subgroup.coe_mul]; rw [← hm, ← hn]; exact (Commute.zpow_zpow_self x m n).eq)

end CDCompact.U3EvenRep
