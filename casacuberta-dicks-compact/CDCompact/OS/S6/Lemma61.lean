/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S6.Lemma61P3
import CDCompact.OS.S6.Lemma61P5
import CDCompact.FiniteSimpleGroups.SmallIsos.A5PSL24

/-!
# [OS02, Lemma 6.1], chain level

`osLemma61Perm`, from [OS02, Props. 5.11, 5.14] (`OS5.P511.osProp511Chain`, `osProp514Perm`) and
[OS02, Cor. 5.7] under `𝒰` (`OS5.osCor57AcyclicPerm`); `A₅ ≅ L₂(5)` (`a5PSL25Iso`) is used only
for `p = 5`, `k ≥ 2`.

* `p = 3`: if `G = L₂(3^k)` with `k` odd then `q ≡ 3 (8)`, so `F ∋ A₅` and `5 ∣ |G|`, which is
  false; hence `G₀(1) = PGL₂(3)` and Case 1 (`lemma61_p3`) applies.
* `p ≥ 5`: Case 2 (`lemma61_p5`).
-/

open scoped MatrixGroups
open TauCeti CDCompact.OS5

namespace CDCompact.RankOne

/-- For `p = 3`, `G = L₂(3^k)` forces `k` even (else `F ∋ A₅`, `5 ∣ |G|`). -/
lemma subIsPGL_three {G : Type} [Group G] [Finite G] {k : ℕ} [Fact (Nat.Prime 3)] {pgl : Bool}
    (D : L2Data G 3 k pgl) {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (hyp : ∀ H ∈ F, ¬ Group.IsSolvable H → ∀ j, 1 ≤ j → j < k →
      IsEmpty (H ≃* PSL(2, GaloisField 3 j)) ∧ IsEmpty (H ≃* PGL2 (GaloisField 3 j)))
    (hSLV : pgl = false → (3 ^ k % 8 = 3 ∨ 3 ^ k % 8 = 5) → F ≠ SLV G) :
    subIsPGL 3 k 1 pgl = true := by
  cases pgl with
  | true => rfl
  | false =>
    rcases Nat.even_or_odd k with ⟨r, hr⟩ | ⟨r, hr⟩
    · simp [subIsPGL, hr]; omega
    · exfalso
      have h8 : 3 ^ k % 8 = 3 := by
        rw [hr, pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]; norm_num
      obtain ⟨H, hHF, hHns⟩ : ∃ H ∈ F, ¬ Group.IsSolvable H := by
        by_contra hall
        push_neg at hall
        exact hSLV rfl (Or.inl h8)
          (Set.ext fun H => ⟨fun h => hall H h, fun h => mem_of_solvable hF H h⟩)
      obtain ⟨e⟩ := L2Data.nonsolvable_member D (by norm_num) hF hyp hHF hHns
      have h60 : 60 ∣ Nat.card G := by
        have := Subgroup.card_subgroup_dvd_card H
        rwa [Nat.card_congr e.toEquiv, card_A5] at this
      rcases L2Data.card_G_cases D (by norm_num) with ⟨-, hG⟩ | ⟨h, -⟩
      · have h5 : 5 ∣ 3 ^ k * (3 ^ (2 * k) - 1) := by
          rw [← hG]; exact (Dvd.dvd.mul_right (dvd_trans (by norm_num) h60) 2)
        have hcop : Nat.Coprime 5 (3 ^ k) := Nat.Coprime.pow_right k (by norm_num)
        have h5' := hcop.dvd_of_dvd_mul_left h5
        have h9 : 3 ^ (2 * k) % 5 = 4 := by
          rw [pow_mul, hr, pow_succ, pow_mul, Nat.mul_mod, Nat.pow_mod]; norm_num
        generalize 3 ^ (2 * k) = X at h5' h9
        omega
      · exact absurd h (by simp)

/-- **[OS02, Lemma 6.1]**. Let `G = L₂(q)` or `PGL₂(q)`, `q = p^k`,
`p` odd, and `F` a separating family containing no nonsolvable `L₂(q₀)` or `PGL₂(q₀)` for `q₀`
a smaller power of `p`, with `F ≠ SLV` if `G = L₂(q)` and `q ≡ ±3 (mod 8)`. Then `(G, F) ∉ 𝒰`.

**[OS02, Lemma 6.1]**, chain level, from [OS02, Props. 5.11, 5.14] and [OS02, Cor. 5.7] under `𝒰`
(and `A₅ ≅ L₂(5)`, `a5PSL25Iso`). -/
theorem osLemma61Perm :
    ∀ (G : Type) [Group G] [Finite G] (p k : ℕ) [Fact p.Prime] (pgl : Bool), p ≠ 2 →
      L2Data G p k pgl → ∀ F : Set (Subgroup G), IsSeparatingFamily F →
      (∀ H ∈ F, ¬ Group.IsSolvable H → ∀ j, 1 ≤ j → j < k →
        IsEmpty (H ≃* PSL(2, GaloisField p j)) ∧ IsEmpty (H ≃* PGL2 (GaloisField p j))) →
      (pgl = false → (p ^ k % 8 = 3 ∨ p ^ k % 8 = 5) → F ≠ SLV G) →
      ¬ OSChain.InUPerm G F := by
  intro G _ _ p k _ pgl hp2 D F hF hyp hSLV
  have hp : p.Prime := Fact.out
  rcases (show p = 3 ∨ 5 ≤ p by
    have := hp.two_le
    rcases Nat.lt_or_ge p 5 with h | h
    · interval_cases p
      · exact absurd rfl hp2
      · exact Or.inl rfl
      · exact absurd hp (by norm_num)
    · exact Or.inr h) with rfl | hp5
  · exact lemma61_p3 D (subIsPGL_three D hF hyp hSLV) hF hyp
  · exact lemma61_p5 D hp5 hF hyp hSLV

end CDCompact.RankOne
