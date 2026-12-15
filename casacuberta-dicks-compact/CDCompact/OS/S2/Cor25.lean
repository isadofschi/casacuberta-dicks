/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S2.Lemma26

/-!
# [OS02, Cor. 2.5], combinatorially

`osCor25`: for a separating family `F` of subgroups of a finite group `G`,
`∑_{H ∈ F} i_F(H) / [G : N(H)] = 1`.

[OS02] deduce this from Lemma 2.4 applied to a finite H-universal `(G, F)`-complex `X`
(Prop. 1.9) together with `χ(X/G) = 1` (Smith theory). No complex is needed. Write
`a(K) = 1 − χ(N(F_{>K})) = [N(K):K] i_F(K)`. For `g ∈ G` the set `F_{∋g} = {K ∈ F | g ∈ K}` is
upward closed in `F` and has minimum `⟨g⟩` (cyclic, hence in `F`), so by the nerve formula
`1 = χ(N(F_{∋g})) = ∑_{K ∈ F, g ∈ K} a(K)`. Summing over `g`:
`|G| = ∑_{K ∈ F} |K| a(K)`, and `|K| a(K) / |G| = a(K) / [G:K] = i_F(K) / [G:N(K)]`.

Only `⊥ ∈ F` and the solvable-extension axiom (for `⊥ ◁ ⟨g⟩`) are used.
-/

open Finset CDCompact.Nerve

namespace CDCompact

variable {G : Type} [Group G] [Finite G]

omit [Finite G] in
/-- Cyclic subgroups lie in a separating family. -/
lemma IsSeparatingFamily.zpowers_mem {F : Set (Subgroup G)} (hF : IsSeparatingFamily F) (g : G) :
    Subgroup.zpowers g ∈ F := by
  obtain ⟨H, hH⟩ := hF.nonempty
  have hbot : (⊥ : Subgroup G) ∈ F := hF.le_mem H hH ⊥ bot_le
  refine hF.ext_mem ⊥ hbot _ bot_le ?_ ?_
  · rw [Subgroup.bot_subgroupOf]
    infer_instance
  · have : IsMulCommutative (Subgroup.zpowers g) := inferInstance
    have : (⊥ : Subgroup G).subgroupOf (Subgroup.zpowers g) |>.Normal := by
      rw [Subgroup.bot_subgroupOf]; infer_instance
    exact Group.isSolvable_of_comm fun a b => by
      induction a using QuotientGroup.induction_on
      induction b using QuotientGroup.induction_on
      exact congrArg _ (IsMulCommutative.is_comm.comm _ _)

open Classical in
/-- `1 = ∑_{K ∈ F, g ∈ K} (1 − χ(N(F_{>K})))`. -/
lemma sum_mem_eq_one [Fintype (Subgroup G)] {F : Set (Subgroup G)} (hF : IsSeparatingFamily F)
    (g : G) :
    ∑ K ∈ univ.filter (· ∈ F), (if g ∈ K then 1 - posetEuler (famAbove F K) else 0) = 1 := by
  set 𝓗 : Set (Subgroup G) := {K | K ∈ F ∧ g ∈ K}
  have hz := hF.zpowers_mem g
  have h1 : posetEuler 𝓗 = 1 :=
    posetEuler_set_eq_one 𝓗 fun m => exactAt_cone (P := 𝓗) (a := Subgroup.zpowers g)
      ⟨hz, Subgroup.mem_zpowers g⟩
      (fun K hK => (Subgroup.zpowers_le).mpr (show _ ∈ F ∧ g ∈ K from hK).2) m
  have e := posetEuler_upClosed F 𝓗 (fun _ h => (show _ ∈ F ∧ _ from h).1)
    (fun K hK K' hK' hle => ⟨hK', hle (show _ ∈ F ∧ g ∈ K from hK).2⟩)
  rw [h1] at e
  rw [← Finset.sum_filter, Finset.filter_filter]
  exact e.symm

open Classical in
/-- `|G| = ∑_{K ∈ F} |K| (1 − χ(N(F_{>K})))`. -/
lemma card_eq_sum_card_mul [Fintype (Subgroup G)] {F : Set (Subgroup G)}
    (hF : IsSeparatingFamily F) :
    ∑ K ∈ univ.filter (· ∈ F), (Nat.card K : ℤ) * (1 - posetEuler (famAbove F K)) =
      Nat.card G := by
  have := Fintype.ofFinite G
  have h := Finset.sum_congr (s₁ := (univ : Finset G)) rfl fun g _ => sum_mem_eq_one hF g
  rw [Finset.sum_comm, Finset.sum_const, Finset.card_univ, ← Nat.card_eq_fintype_card,
    nsmul_eq_mul, mul_one] at h
  rw [← h]
  refine Finset.sum_congr rfl fun K _ => ?_
  rw [← Finset.sum_filter, Finset.sum_const, nsmul_eq_mul, Nat.card_eq_fintype_card,
    Fintype.card_subtype]

/-- **[OS02, Cor. 2.5]**. For a separating family `F`,
`∑_{H ∈ F/conj} i_F(H) = 1`. The sum over conjugacy classes is written as the sum over `F`
divided by the size `[G : N_G(H)]` of the class.

**[OS02, Cor. 2.5]**, proved combinatorially (no H-universal complex). -/
theorem osCor25 :
    ∀ (G : Type) [Group G] [Finite G] (F : Set (Subgroup G)), IsSeparatingFamily F →
      ∑ᶠ (H : Subgroup G) (_ : H ∈ F),
        eulerIndex F H / ((Subgroup.normalizer (H : Set G)).index : ℚ) = 1 := by
  intro G _ _ F hF
  classical
  have : Finite (Subgroup G) := Subgroup.instFinite
  have := Fintype.ofFinite (Subgroup G)
  have hsum := card_eq_sum_card_mul hF
  rw [finsum_cond_eq_sum_of_cond_iff (t := univ.filter (· ∈ F)) _ (fun {K} _ => by simp)]
  have hG : (Nat.card G : ℚ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
  have hterm : ∀ K : Subgroup G, eulerIndex F K / ((Subgroup.normalizer (K : Set G)).index : ℚ) =
      ((Nat.card K : ℤ) * (1 - posetEuler (famAbove F K)) : ℤ) / (Nat.card G : ℚ) := by
    intro K
    have hidx : K.relIndex (Subgroup.normalizer (K : Set G)) *
        (Subgroup.normalizer (K : Set G)).index = K.index :=
      Subgroup.relIndex_mul_index Subgroup.le_normalizer
    have hcard : Nat.card K * K.index = Nat.card G := Subgroup.card_mul_index K
    have h1 : (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) ≠ 0 := by
      exact_mod_cast Subgroup.index_ne_zero_of_finite
        (H := K.subgroupOf (Subgroup.normalizer (K : Set G)))
    have h2 : ((Subgroup.normalizer (K : Set G)).index : ℚ) ≠ 0 := by
      exact_mod_cast Subgroup.index_ne_zero_of_finite
    have hidxQ : (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) *
        ((Subgroup.normalizer (K : Set G)).index : ℚ) = K.index := by exact_mod_cast hidx
    have hcardQ : (Nat.card K : ℚ) * (K.index : ℚ) = Nat.card G := by exact_mod_cast hcard
    rw [eulerIndex, div_div, hidxQ, ← hcardQ]
    push_cast
    have h3 : (K.index : ℚ) ≠ 0 := by rw [← hidxQ]; exact mul_ne_zero h1 h2
    have h4 : (Nat.card K : ℚ) ≠ 0 := by exact_mod_cast Nat.card_pos.ne'
    field_simp
  simp_rw [hterm]
  rw [← Finset.sum_div, div_eq_one_iff_eq hG]
  exact_mod_cast hsum

end CDCompact
