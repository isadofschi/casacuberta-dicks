/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.U3.EvenRep.Recursion

/-!
# `U₃(2^k)`: arithmetic of the indices and solvable coatoms, group theory

* `rb_three_mem`: an element `c ∈ M5` of order `3` lies in a conjugate of `M1` (`k` even) or of
  `M3` (`k` odd), by Sylow;
* `rb_not_solvable`: `G` is not solvable; `rb_maximal_solvable`: solvable coatoms are maximal
  solvable subgroups.

Condition (2) of [OS02, Prop. 5.11] (`cond2_max_of`, `cond2_slv_of`) is in
`OS/S6/U3EvenRep/Cond2.lean`.
-/

open Subgroup (conjugateBy)
open TauCeti CDCompact.RankOne CDCompact.ReeRep

namespace CDCompact.U3EvenRep

/-! ### Arithmetic of the indices -/

variable {G : Type} [Group G] {k : ℕ}

/-- An element of order `3` of `M5` lies in a conjugate of `M1` (`k` even) or `M3` (`k` odd). -/
lemma rb_three_mem (S : U3EvenStd G k) : ∃ c ∈ S.M5, orderOf c = 3 ∧
    ∃ g : G, c ∈ conjugateBy g S.M1 ∨ c ∈ conjugateBy g S.M3 := by
  have := std_finite S
  obtain ⟨c, hc, hc3, -⟩ := S.M5_action
  refine ⟨c, hc, hc3, ?_⟩
  have : Fact (Nat.Prime 3) := ⟨Nat.prime_three⟩
  have hQ : IsPGroup 3 (Subgroup.zpowers c) :=
    IsPGroup.zpowers_of_pow_eq_one c (by rw [← hc3]; exact pow_orderOf_eq_one c)
  by_cases hk : Even k
  · obtain ⟨g, hg⟩ := exists_conj_M1_of_three S hk hQ
    exact ⟨g, Or.inl (hg (Subgroup.mem_zpowers c))⟩
  · obtain ⟨g, hg⟩ := exists_conj_M3_of_three S (Nat.not_even_iff_odd.mp hk) hQ
    exact ⟨g, Or.inr (hg (Subgroup.mem_zpowers c))⟩

/-! ### Maximal members -/

lemma rb_not_solvable (S : U3EvenStd G k) : ¬ Group.IsSolvable G := by
  intro hs
  have := S.simple
  have hcomm := (IsSimpleGroup.comm_iff_isSolvable (G := G)).mpr hs
  have hn : S.M1.Normal := ⟨fun n hn g => by rw [hcomm g n, mul_inv_cancel_right]; exact hn⟩
  have := hn
  rcases IsSimpleGroup.eq_bot_or_eq_top_of_normal S.M1 with h | h
  · have e := S.card_M1
    rw [h, Subgroup.card_bot, one_mul] at e
    have h3 := u3_d_le_three (2 ^ k)
    have h4 := std_four_le S
    have h1 := rb_sq_sub_pos S
    have : 4 ≤ (2 ^ k) ^ 3 * ((2 ^ k) ^ 2 - 1) :=
      le_trans (by norm_num) (Nat.mul_le_mul (le_trans h4 (Nat.le_self_pow (by norm_num) _)) h1)
    omega
  · exact S.M1_coatom.1 h

lemma rb_maximal_solvable (S : U3EvenStd G k) {M : Subgroup G} (hM : IsCoatom M)
    (hs : Group.IsSolvable M) : Maximal (· ∈ {H : Subgroup G | Group.IsSolvable H}) M := by
  refine ⟨hs, ?_⟩
  intro y hy hMy
  rcases hMy.lt_or_eq with hlt | h
  · have htop := hM.2 y hlt
    rw [htop] at hy
    have : Group.IsSolvable (⊤ : Subgroup G) := hy
    exact absurd (Group.isSolvable_of_surjective (f := (Subgroup.topEquiv (G := G)).toMonoidHom)
      (Subgroup.topEquiv (G := G)).surjective) (rb_not_solvable S)
  · exact h ▸ le_rfl

end CDCompact.U3EvenRep
