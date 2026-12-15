/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.Groups
import CDCompact.CD.Statement.GroupListB
import CDCompact.CD.Statement.GroupListC
import CDCompact.Shared.NumberTheory.PrimePow
import CDCompact.Shared.NumberTheory.ThreePowModEight
import CDCompact.FiniteSimpleGroups.SmallIsos.PSL2FourFive
import Mathlib.Tactic.IntervalCases

/-!
# Theorems B and C cover the Oliver–Segev list

[SC25, §11, proof of Theorem A]: every group on the list of [OS02, Theorem A] (`IsOSGroup`) is on
the
list of [SC25, Theorem B] (`IsThmBGroup`) or of [PSC25, Theorem C] (`IsThmCGroup`). Together with
`CD/Main.lean`, this is the only module that uses both [SC25] and [PSC25]; it needs only their group
lists.

* `coverage_odd`: for `q = p^k ≥ 5`, `q ≡ ±3 (mod 8)`, either `q` is on the odd part of the list
  of Theorem B (`q = 3^k` with `k ≥ 3` odd, or `q ≡ 11, 19 (mod 24)`), or `q = 5`, or `q > 5` and
  `q ≡ 5, 13 (mod 24)` (Theorem C).
* `isThmBGroup_or_isThmCGroup`: the case split for groups; `L₂(5)` goes to Theorem B through
  `PSL₂(4) ≅ PSL₂(5)` (`psl2FourFiveIso`).

## Source

[SC25, §11, proof of Theorem A].
-/

namespace CDCompact

/-- **Coverage of the case split**, odd part. -/
theorem coverage_odd {p k : ℕ} (hp : p.Prime) (h5 : 5 ≤ p ^ k)
    (h8 : p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) :
    InThmBOdd (p ^ k) ∨ p ^ k = 5 ∨ InThmC (p ^ k) := by
  set q := p ^ k with hq
  have h24 : q % 24 = 3 ∨ q % 24 = 11 ∨ q % 24 = 19 ∨ q % 24 = 5 ∨ q % 24 = 13 ∨
      q % 24 = 21 := by omega
  rcases h24 with h | h | h | h | h | h
  · -- q ≡ 3 (mod 24): q = 3^k with k odd and k ≥ 3
    have h3 : 3 ∣ q := by omega
    have hp3 : p = 3 := eq_three_of_three_dvd hp h3
    subst hp3
    have hmod := Nat.three_pow_mod_eight k
    have hodd : ¬ Even k := by
      intro he; simp [he] at hmod; omega
    have hk : 3 ≤ k := by
      by_contra hk
      interval_cases k <;> simp_all
    exact Or.inl (Or.inl ⟨k, rfl, Nat.not_even_iff_odd.mp hodd, hk⟩)
  · exact Or.inl (Or.inr (Or.inl h))
  · exact Or.inl (Or.inr (Or.inr h))
  · rcases Nat.lt_or_ge 5 q with hlt | hge
    · exact Or.inr (Or.inr ⟨hlt, Or.inl h⟩)
    · exact Or.inr (Or.inl (by omega))
  · exact Or.inr (Or.inr ⟨by omega, Or.inr h⟩)
  · -- q ≡ 21 (mod 24) is impossible: q = 3^k but 3^k ≢ 5 (mod 8)
    exfalso
    have h3 : 3 ∣ q := by omega
    have hp3 : p = 3 := eq_three_of_three_dvd hp h3
    subst hp3
    have hmod := Nat.three_pow_mod_eight k
    split_ifs at hmod <;> omega

/-- **Coverage of the case split**. -/
theorem isThmBGroup_or_isThmCGroup (G : Type) [Group G]
    (hG : IsOSGroup G) : IsThmBGroup G ∨ IsThmCGroup G := by
  rcases hG with ⟨k, hk, hG⟩ | ⟨p, k, h5, h8, hG⟩ | ⟨n, hn, hG⟩
  · exact Or.inl (Or.inl ⟨k, hk, hG⟩)
  · obtain ⟨hp, hGp⟩ := hG
    have hk : 1 ≤ k := by
      rcases Nat.eq_zero_or_pos k with rfl | h
      · simp at h5
      · exact h
    rcases coverage_odd hp h5 h8 with (⟨k', hq, hodd, hk'⟩ | h | h) | h | ⟨hlt, h⟩
    · obtain ⟨rfl, rfl⟩ := eq_of_prime_pow_eq_prime_pow hp Nat.prime_three hk hq
      exact Or.inl (Or.inr (Or.inl ⟨k, hk', hodd, hp, hGp⟩))
    · exact Or.inl (Or.inr (Or.inr (Or.inl ⟨p, k, Or.inl h, hp, hGp⟩)))
    · exact Or.inl (Or.inr (Or.inr (Or.inl ⟨p, k, Or.inr h, hp, hGp⟩)))
    · -- q = 5: `PSL₂(5) ≅ PSL₂(4)`
      obtain ⟨rfl, rfl⟩ := eq_of_prime_pow_eq_prime_pow hp Nat.prime_five hk
        (h.trans (pow_one 5).symm)
      obtain ⟨e⟩ := hGp
      obtain ⟨f⟩ := psl2FourFiveIso
      exact Or.inl (Or.inl ⟨2, le_rfl, Nat.prime_two, ⟨e.trans f.symm⟩⟩)
    · exact Or.inr ⟨p, k, hlt, h, hp, hGp⟩
  · exact Or.inl (Or.inr (Or.inr (Or.inr ⟨n, hn, hG⟩)))

end CDCompact
