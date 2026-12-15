/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.FiniteSimpleGroups.Suzuki.Char.Character

/-!
# Sums of class functions over the partition of `Sz(q)`

`partition_sum`: for a class function `F` of `G = Sz(q)` vanishing on the nonidentity elements of
odd order with a fixed point (the conjugates of `T^#`),
`Σ_G F = F(1) + (q²+1)(Σ_S F − F(1)) + Σ_{covA₊} F + Σ_{covA₋} F`
(every nonidentity element lies in exactly one Sylow `2`-subgroup, or is fixed-point-free and then
lies in exactly one of `covA₊`, `covA₋`; there are `q² + 1` Sylow `2`-subgroups, all conjugate
to `S`).
-/

open CDCompact.Suzuki CDCompact.Suzuki.Points CDCompact.Suzuki.Ovoid
open scoped BigOperators Classical

noncomputable section

namespace CDCompact.SuzukiChar

variable {n : ℕ}

theorem sum_S_eq {M : Type*} [AddCommMonoid M] (F : G n → M) :
    ∑ g : G n, (if g ∈ S n then F g else 0) = ∑ a : Fq n, ∑ b : Fq n, F (u n a b) := by
  rw [← Finset.sum_filter, ← Fintype.sum_prod_type']
  refine (Finset.sum_bij (fun p _ => u n p.1 p.2) (fun p _ => ?_) (fun p _ p' _ h => ?_)
    (fun g hg => ?_) (fun p _ => rfl)).symm
  · exact Finset.mem_filter.mpr ⟨Finset.mem_univ _, u_mem_S _ _⟩
  · exact Prod.ext (u_inj.mp h).1 (u_inj.mp h).2
  · obtain ⟨a, b, hab⟩ := mem_S.mp (Finset.mem_filter.mp hg).2
    exact ⟨(a, b), Finset.mem_univ _, hab⟩

theorem not_fpf_of_mem_sylow {g : G n} {Q : Sylow 2 (G n)} (hg : g ∈ Q) : ¬ IsFPF g :=
  fun h => h Q (mem_nz.mp (le_nz Q hg))

theorem not_conj_plus_minus (hn : 1 ≤ n) (D : ToriData n) : ¬ ∃ x : G n, D.Am = Subgroup.conjugateBy x D.Ap := by
  rintro ⟨x, hx⟩
  have h := congrArg (fun H : Subgroup (G n) => Nat.card H) hx
  rw [card_cnj, D.card_Ap, D.card_Am] at h
  have hr0 : 0 < 2 ^ (n + 1) := by positivity
  have hrq := r_lt_q hn
  omega

/-- **The partition sum.** -/
theorem partition_sum (hn : 1 ≤ n) (D : ToriData n) (F : G n → ℂ)
    (hF : ∀ x g : G n, F (g * x * g⁻¹) = F x)
    (hT : ∀ g : G n, g ≠ 1 → (¬ ∃ Q : Sylow 2 (G n), g ∈ Q) → ¬ IsFPF g → F g = 0) :
    ∑ g : G n, F g = F 1 + ((2 ^ (2 * n + 1) : ℂ) ^ 2 + 1) *
      (∑ a : Fq n, ∑ b : Fq n, F (u n a b) - F 1) +
      ∑ g ∈ Finset.univ.filter (· ∈ covA D.Ap), F g +
      ∑ g ∈ Finset.univ.filter (· ∈ covA D.Am), F g := by
  have hG := isSz hn
  have hdisj := D.isAniso_Ap.disjoint_covA hG D.isAniso_Am (not_conj_plus_minus hn D)
  have hcovp : ∀ g, g ∈ covA D.Ap → IsFPF g := fun g hg => D.isAniso_Ap.covA_subset hG hg
  have hcovm : ∀ g, g ∈ covA D.Am → IsFPF g := fun g hg => D.isAniso_Am.covA_subset hG hg
  have hfpf1 : ∀ g : G n, IsFPF g → g ≠ 1 := fun g hg => ((fpf_iff hG).mp hg).1
  -- pointwise decomposition
  have hpt : ∀ g : G n, F g = (if g = 1 then F g else 0) +
      (if g ≠ 1 ∧ ∃ Q : Sylow 2 (G n), g ∈ Q then F g else 0) +
      (if g ∈ covA D.Ap then F g else 0) + (if g ∈ covA D.Am then F g else 0) := by
    intro g
    by_cases h1 : g = 1
    · subst h1
      have hp : (1 : G n) ∉ covA D.Ap := fun h => hfpf1 1 (hcovp 1 h) rfl
      have hm : (1 : G n) ∉ covA D.Am := fun h => hfpf1 1 (hcovm 1 h) rfl
      simp [hp, hm]
    by_cases hQ : ∃ Q : Sylow 2 (G n), g ∈ Q
    · obtain ⟨Q, hQ'⟩ := hQ
      have hp : g ∉ covA D.Ap := fun h => not_fpf_of_mem_sylow hQ' (hcovp g h)
      have hm : g ∉ covA D.Am := fun h => not_fpf_of_mem_sylow hQ' (hcovm g h)
      simp [h1, hp, hm, show ∃ Q : Sylow 2 (G n), g ∈ Q from ⟨Q, hQ'⟩]
    by_cases hf : IsFPF g
    · rcases mem_cj_plus_or_minus D.classes hf with ⟨x, hx⟩ | ⟨x, hx⟩
      · have hp : g ∈ covA D.Ap := by
          rw [← D.isAniso_Ap.covA_cnj hG x, (D.isAniso_Ap.conj x).mem_covA_iff hG]
          refine ⟨hf, 1, ?_⟩
          rw [Subgroup.conjugateBy_one]
          exact ((D.isAniso_Ap.conj x).eq_centralizer hG hx (hfpf1 g hf)).symm
        have hm : g ∉ covA D.Am := fun h => Set.disjoint_left.mp hdisj hp h
        simp [h1, hQ, hp, hm]
      · have hm : g ∈ covA D.Am := by
          rw [← D.isAniso_Am.covA_cnj hG x, (D.isAniso_Am.conj x).mem_covA_iff hG]
          refine ⟨hf, 1, ?_⟩
          rw [Subgroup.conjugateBy_one]
          exact ((D.isAniso_Am.conj x).eq_centralizer hG hx (hfpf1 g hf)).symm
        have hp : g ∉ covA D.Ap := fun h => Set.disjoint_left.mp hdisj h hm
        simp [h1, hQ, hp, hm]
    · have hodd : Odd (orderOf g) := by
        rcases twoPow_or_odd hG g with ⟨k, hk⟩ | hodd
        · exact absurd (exists_sylow_of_twoPow hk) hQ
        · exact hodd
      have hp : g ∉ covA D.Ap := fun h => hf (hcovp g h)
      have hm : g ∉ covA D.Am := fun h => hf (hcovm g h)
      rw [hT g h1 hQ hf]
      simp [h1, hQ, hp, hm]
  rw [Finset.sum_congr rfl fun g _ => hpt g]
  simp only [Finset.sum_add_distrib, Finset.sum_ite_eq', Finset.mem_univ, ↓reduceIte,
    ← Finset.sum_filter]
  congr 3
  -- the `2`-elements
  have hsyl : ∀ g : G n, (if g ≠ 1 ∧ ∃ Q : Sylow 2 (G n), g ∈ Q then F g else 0) =
      ∑ Q : Sylow 2 (G n), (if g ≠ 1 ∧ g ∈ Q then F g else 0) := by
    intro g
    by_cases h : g ≠ 1 ∧ ∃ Q : Sylow 2 (G n), g ∈ Q
    · obtain ⟨h1, Q, hQ⟩ := h
      rw [ite_eq_left ⟨h1, Q, hQ⟩, Finset.sum_eq_single Q]
      · rw [ite_eq_left ⟨h1, hQ⟩]
      · intro Q' _ hne
        rw [ite_eq_right]
        rintro ⟨-, hQ'⟩
        exact hne (partition_unique_sylow hG hQ' hQ h1)
      · intro h; exact absurd (Finset.mem_univ Q) h
    · rw [ite_eq_right h]
      symm
      refine Finset.sum_eq_zero fun Q _ => ?_
      rw [ite_eq_right]
      rintro ⟨h1, hQ⟩
      exact h ⟨h1, Q, hQ⟩
  rw [Finset.sum_filter, Finset.sum_congr rfl fun g _ => hsyl g, Finset.sum_comm]
  have hQS : ∀ Q : Sylow 2 (G n), ∑ g : G n, (if g ≠ 1 ∧ g ∈ Q then F g else 0) =
      ∑ a : Fq n, ∑ b : Fq n, F (u n a b) - F 1 := by
    intro Q
    obtain ⟨x, hx⟩ := MulAction.exists_smul_eq (G n) (sylowS hn) Q
    rw [← hx]
    have e : ∑ g : G n, (if g ≠ 1 ∧ g ∈ x • sylowS hn then F g else 0) =
        ∑ g : G n, (if g ≠ 1 ∧ g ∈ S n then F g else 0) := by
      refine (Fintype.sum_equiv (MulAut.conj x).toEquiv _ _ (fun g => ?_)).symm
      simp only [MulEquiv.toEquiv_eq_coe, EquivLike.coe_coe, MulAut.conj_apply]
      have hmem : x * g * x⁻¹ ∈ x • sylowS hn ↔ g ∈ S n := by
        rw [mem_sylow_smul]
        simp [mul_assoc]; rfl
      have hne : x * g * x⁻¹ ≠ 1 ↔ g ≠ 1 := by
        constructor
        · intro h e; apply h; rw [e]; group
        · intro h e; apply h
          calc g = x⁻¹ * (x * g * x⁻¹) * x := by group
            _ = 1 := by rw [e]; group
      simp only [hmem, hne, hF]
    rw [e]
    have e2 : ∀ g : G n, (if g ≠ 1 ∧ g ∈ S n then F g else 0) =
        (if g ∈ S n then F g else 0) - (if g = 1 then F g else 0) := by
      intro g
      by_cases h1 : g = 1
      · subst h1; simp [(S n).one_mem]
      · simp [h1]
    rw [Finset.sum_congr rfl fun g _ => e2 g, Finset.sum_sub_distrib, sum_S_eq,
      Finset.sum_ite_eq', ite_eq_left (Finset.mem_univ _)]
  rw [Finset.sum_congr rfl fun Q _ => hQS Q, Finset.sum_const, Finset.card_univ, nsmul_eq_mul,
    ← Nat.card_eq_fintype_card, card_sylow hG]
  push_cast
  ring

end CDCompact.SuzukiChar

end
