/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S2.Lemma23
import CDCompact.OS.S0.NerveQuillen
import CDCompact.Shared.AlgebraicTopology.OrderComplex.Embed
import CDCompact.Shared.AlgebraicTopology.Smith.Euler

/-!
# [OS02, Lemma 2.6], sum form

* `posetEuler_eq_one_of_exact`: if the augmented order complex of a finite poset is exact, then
  `χ(N(P)) = 1`. This uses `Smith.euler_eq_zero`; the chains counted by `posetEuler` are the basis
  `Chain α n` of `oS α (n + 2)`.
* `posetEuler_set_eq_one`: the same for a subset `P ⊆ β`, with exactness read inside `Δ(β)`
  (`Nerve.exactAt_of_embed`).
* `osLemma26_sum`: let `F` be closed under subgroups, `H ∈ F` and `H < N(H) ∈ F`. Then
  `[N(H):H] i_F(H) = − ∑_{K ∈ F, H < K, N_K(H) = H} [N(K):K] i_F(K)`.
  Proof: `𝓗 = F_{≥H}` is a cone (minimum `H`), and `𝓗₀ = {K ∈ 𝓗 | N_K(H) > H}` is
  Quillen-contractible via `K ↦ K ∩ N(H)`, with `N(H) ∈ 𝓗₀`. So `χ(N(𝓗)) = χ(N(𝓗₀)) = 1`.
  Both are upward closed in `F`, so the nerve formula (Lemma 2.4, first clause) applies to each.
  Subtracting leaves the sum over `𝓗 ∖ 𝓗₀ = {K ∈ F | H ≤ K, N_K(H) = H}`.

[OS02] then group the `K` into `G`-classes, with multiplicities `a_j`; that regrouping is
bookkeeping and is not formalized.
-/

open Finsupp CDCompact.Smith CDCompact.Nerve Set

namespace CDCompact

section Poset

variable {α : Type} [PartialOrder α] [Finite α]

/-- **An exact order complex has `χ = 1`.** -/
theorem posetEuler_eq_one_of_exact
    (h : ∀ m, ExactAt (C := fun n => oS α n →₀ ℤ) (od α) (fun _ => ⊤) m) :
    posetEuler α = 1 := by
  set N := Nat.card α
  have hfin : ∀ n, Finite (oS α n) := fun n => by
    match n with
    | 0 => exact inferInstanceAs (Finite PEmpty)
    | 1 => exact inferInstanceAs (Finite PUnit)
    | n + 2 => exact inferInstanceAs (Finite (Chain α n))
  have hE : IsEmpty (oS α (N + 1 + 2)) := Chain.isEmpty_of_card_lt (by omega)
  have he := Smith.euler_eq_zero (A := oS α) (od α) (fun n x => od_od n x) h
    (inferInstanceAs (IsEmpty PEmpty)) hE
  rw [Finset.sum_range_succ', Finset.sum_range_succ'] at he
  have hshift : ∀ k, (-1 : ℤ) ^ (k + 1 + 1) * (Nat.card (oS α (k + 1 + 1)) : ℤ) =
      (-1 : ℤ) ^ k * (Nat.card (Chains α k) : ℤ) := fun k => by
    rw [show Nat.card (oS α (k + 1 + 1)) = Nat.card (Chains α k) from rfl]
    ring
  simp only [hshift] at he
  have h0 : Nat.card (oS α 0) = 0 := Nat.card_of_isEmpty (α := PEmpty)
  have h1 : Nat.card (oS α 1) = 1 := Nat.card_unique (α := PUnit)
  rw [h0, h1] at he
  rw [posetEuler_eq_range (M := N + 1 + 1) (by omega)]
  push_cast at he
  linarith

/-- **A subset with exact order complex has `χ = 1`.** -/
theorem posetEuler_set_eq_one {β : Type} [PartialOrder β] [Finite β] (P : Set β)
    (h : ∀ m, ExactAt (od β) (fun n => supported ℤ ℤ (inP P n)) m) : posetEuler P = 1 := by
  refine posetEuler_eq_one_of_exact fun m => ?_
  refine exactAt_of_embed (OrderEmbedding.subtype (· ∈ P)) m ?_
  have hr : range (OrderEmbedding.subtype (· ∈ P)) = P := Subtype.range_coe
  rw [hr]
  exact h m

end Poset

/-! ### Lemma 2.6 -/

variable {G : Type} [Group G] [Finite G]

open Classical in
/-- **[OS02, Lemma 2.6], sum form.** `F` closed under subgroups, `H ∈ F` and `H < N(H) ∈ F`:
`∑_{K ∈ F, H ≤ K, N_K(H) = H} (1 − χ(N(F_{>K}))) = 0`, i.e.
`[N(H):H] i_F(H) = − ∑_{K ∈ F, H < K, N_K(H) = H} [N(K):K] i_F(K)`. -/
theorem osLemma26_sum [Fintype (Subgroup G)] (F : Set (Subgroup G))
    (hsub : ∀ K ∈ F, ∀ K' : Subgroup G, K' ≤ K → K' ∈ F) {H : Subgroup G} (hH : H ∈ F)
    (hNF : Subgroup.normalizer (H : Set G) ∈ F) (hN : H < Subgroup.normalizer (H : Set G)) :
    ∑ K ∈ Finset.univ.filter
        (fun K => K ∈ F ∧ H ≤ K ∧ K ⊓ Subgroup.normalizer (H : Set G) = H),
      (1 - posetEuler (famAbove F K)) = 0 := by
  classical
  set NH := Subgroup.normalizer (H : Set G)
  set 𝓗 : Set (Subgroup G) := {K | K ∈ F ∧ H ≤ K}
  set 𝓗₀ : Set (Subgroup G) := {K | K ∈ F ∧ H ≤ K ∧ H < K ⊓ NH}
  have hHN : H ≤ NH := Subgroup.le_normalizer
  -- both nerves have `χ = 1`
  have h1 : posetEuler 𝓗 = 1 :=
    posetEuler_set_eq_one 𝓗 fun m => exactAt_cone (P := 𝓗) (a := H)
      ⟨hH, le_rfl⟩ (fun _ h => (show _ ∈ F ∧ H ≤ _ from h).2) m
  have h0 : posetEuler 𝓗₀ = 1 := by
    refine posetEuler_set_eq_one 𝓗₀ fun m => exactAt_of_inf_mem 𝓗₀ (H₀ := NH)
      ⟨hNF, hHN, by rwa [inf_idem]⟩ (fun K hK => ?_) m
    refine ⟨hsub K hK.1 _ inf_le_left, le_inf hK.2.1 hHN, ?_⟩
    rw [inf_assoc, inf_idem]
    exact hK.2.2
  -- the nerve formula for both
  have hup1 : ∀ K ∈ 𝓗, ∀ K' ∈ F, K ≤ K' → K' ∈ 𝓗 := fun K hK K' hK' hle =>
    ⟨hK', (show H ≤ K from hK.2).trans hle⟩
  have e1 := posetEuler_upClosed F 𝓗 (fun _ h => (show _ ∈ F ∧ _ from h).1) hup1
  have e0 := posetEuler_upClosed F 𝓗₀ (fun _ h => h.1)
    (fun K hK K' hK' hle => ⟨hK', hK.2.1.trans hle, lt_of_lt_of_le hK.2.2 (inf_le_inf_right _ hle)⟩)
  rw [h1] at e1
  rw [h0] at e0
  have hsplit := Finset.sum_filter_add_sum_filter_not (Finset.univ.filter (· ∈ 𝓗)) (· ∈ 𝓗₀)
    (fun K => 1 - posetEuler (famAbove F K))
  have hA : (Finset.univ.filter (· ∈ 𝓗)).filter (· ∈ 𝓗₀) = Finset.univ.filter (· ∈ 𝓗₀) := by
    ext K
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    exact ⟨fun h => h.2, fun h => ⟨⟨h.1, h.2.1⟩, h⟩⟩
  have hB : (Finset.univ.filter (· ∈ 𝓗)).filter (fun K => K ∉ 𝓗₀) =
      Finset.univ.filter (fun K => K ∈ F ∧ H ≤ K ∧ K ⊓ NH = H) := by
    ext K
    simp only [Finset.mem_filter, Finset.mem_univ, true_and]
    constructor
    · rintro ⟨⟨hKF, hHK⟩, hK0⟩
      refine ⟨hKF, hHK, ?_⟩
      have hle : H ≤ K ⊓ NH := le_inf hHK hHN
      by_contra hne
      exact hK0 ⟨hKF, hHK, lt_of_le_of_ne hle (Ne.symm hne)⟩
    · rintro ⟨hKF, hHK, heq⟩
      refine ⟨⟨hKF, hHK⟩, fun hK0 => ?_⟩
      have h2 : H < K ⊓ NH := hK0.2.2
      rw [heq] at h2
      exact lt_irrefl H h2
  rw [hA, hB, ← e1, ← e0] at hsplit
  linarith

/-- `[N(K):K] i_F(K) = 1 − χ(N(F_{>K}))`. -/
lemma relIndex_mul_eulerIndex (F : Set (Subgroup G)) (K : Subgroup G) :
    (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) * eulerIndex F K =
      ((1 - posetEuler (famAbove F K) : ℤ) : ℚ) := by
  have hrel : (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) ≠ 0 := by
    have : K.relIndex (Subgroup.normalizer (K : Set G)) ≠ 0 :=
      Subgroup.index_ne_zero_of_finite (H := K.subgroupOf (Subgroup.normalizer (K : Set G)))
    exact_mod_cast this
  rw [eulerIndex, mul_div_cancel₀ _ hrel]
  push_cast
  ring

open Classical in
/-- **[OS02, Lemma 2.6]** in terms of `i_F`: for `F` closed under subgroups, `H ∈ F` and
`H < N(H) ∈ F`,
`[N(H):H] i_F(H) = − ∑_{K ∈ F, H < K, N_K(H) = H} [N(K):K] i_F(K)`. -/
theorem osLemma26 [Fintype (Subgroup G)] (F : Set (Subgroup G))
    (hsub : ∀ K ∈ F, ∀ K' : Subgroup G, K' ≤ K → K' ∈ F) {H : Subgroup G} (hH : H ∈ F)
    (hNF : Subgroup.normalizer (H : Set G) ∈ F) (hN : H < Subgroup.normalizer (H : Set G)) :
    (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) * eulerIndex F H =
      -∑ K ∈ Finset.univ.filter
          (fun K => K ∈ F ∧ H < K ∧ K ⊓ Subgroup.normalizer (H : Set G) = H),
        (K.relIndex (Subgroup.normalizer (K : Set G)) : ℚ) * eulerIndex F K := by
  have hs := osLemma26_sum F hsub hH hNF hN
  have hsplit : Finset.univ.filter
      (fun K => K ∈ F ∧ H ≤ K ∧ K ⊓ Subgroup.normalizer (H : Set G) = H) =
      insert H (Finset.univ.filter
        (fun K => K ∈ F ∧ H < K ∧ K ⊓ Subgroup.normalizer (H : Set G) = H)) := by
    ext K
    simp only [Finset.mem_filter, Finset.mem_univ, true_and, Finset.mem_insert]
    constructor
    · rintro ⟨hKF, hHK, heq⟩
      rcases eq_or_lt_of_le hHK with rfl | hlt
      · exact Or.inl rfl
      · exact Or.inr ⟨hKF, hlt, heq⟩
    · rintro (rfl | ⟨hKF, hlt, heq⟩)
      · exact ⟨hH, le_rfl, inf_eq_left.mpr Subgroup.le_normalizer⟩
      · exact ⟨hKF, hlt.le, heq⟩
  rw [hsplit, Finset.sum_insert (by simp)] at hs
  have hq := congrArg (fun z : ℤ => (z : ℚ)) hs
  simp only [Int.cast_add, Int.cast_sum, Int.cast_zero] at hq
  simp only [relIndex_mul_eulerIndex]
  linarith

end CDCompact
