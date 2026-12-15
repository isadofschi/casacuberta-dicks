/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S2.Defs
import Mathlib.Order.Fin.Tuple
import CDCompact.OS.S4.Core

/-!
# [OS02, Lemma 2.4], first clause: the nerve formula

`posetEuler_eq_sum_above`: for a finite partial order `P`,
`χ(N(P)) = ∑_{x ∈ P} (1 − χ(N(P_{>x})))`.
A chain of length `n + 2` is its minimum `x` followed by a chain of length `n + 1` in `P_{>x}`
(`chainsSuccEquiv`).

`osLemma24_nerve`: if `𝓗 ⊆ F` is upward closed in `F`, then `𝓗_{>H} = F_{>H}`, and
`[N(H):H] i_F(H) = 1 − χ(N(F_{>H}))`. This is the first clause of `osLemma24`. It holds for any
finite group and any family, with no complex involved.
-/

open Finset Matrix

namespace CDCompact

section Poset

variable (P : Type) [PartialOrder P]

/-- Strict `n + 1`-chains of `P`. -/
abbrev Chains (n : ℕ) := {f : Fin (n + 1) → P // StrictMono f}

variable {P}

/-- A chain of length `n + 2` is its minimum followed by a chain above it. -/
def chainsSuccEquiv (n : ℕ) : Chains P (n + 1) ≃ Σ x : P, Chains {y : P // x < y} n where
  toFun f := ⟨f.1 0, fun i => ⟨f.1 i.succ, f.2 (Fin.succ_pos i)⟩,
    fun _ _ h => f.2 (Fin.succ_lt_succ_iff.mpr h)⟩
  invFun p := ⟨vecCons p.1 fun i => (p.2.1 i : P),
    StrictMono.vecCons (fun _ _ h => p.2.2 h) (p.2.1 0).2⟩
  left_inv f := by
    apply Subtype.ext
    funext i
    refine Fin.cases rfl (fun j => rfl) i
  right_inv p := rfl

lemma card_chains_zero [Finite P] : Nat.card (Chains P 0) = Nat.card P :=
  Nat.card_congr
    { toFun := fun f => f.1 0
      invFun := fun x => ⟨fun _ => x, fun i j h => absurd h (by
        rw [show i = j from Fin.ext ((Nat.lt_one_iff.mp i.2).trans (Nat.lt_one_iff.mp j.2).symm)]
        exact lt_irrefl _)⟩
      left_inv := fun f => Subtype.ext (funext fun i => by
        show f.1 0 = f.1 i
        rw [show i = 0 from Fin.ext (Nat.lt_one_iff.mp i.2)])
      right_inv := fun _ => rfl }

lemma card_chains_succ [Finite P] (n : ℕ) :
    Nat.card (Chains P (n + 1)) = ∑ᶠ x : P, Nat.card (Chains {y : P // x < y} n) := by
  have := Fintype.ofFinite P
  rw [Nat.card_congr (chainsSuccEquiv n), Nat.card_sigma, finsum_eq_sum_of_fintype]

lemma card_chains_eq_zero [Finite P] {n : ℕ} (h : Nat.card P < n + 1) :
    Nat.card (Chains P n) = 0 := by
  rw [Nat.card_eq_zero]
  left
  refine ⟨fun f => ?_⟩
  have := Nat.card_le_card_of_injective f.1 f.2.injective
  rw [Nat.card_fin] at this
  omega

/-- `posetEuler` with any long enough range. -/
lemma posetEuler_eq_range [Finite P] {M : ℕ} (hM : Nat.card P ≤ M) :
    posetEuler P = ∑ n ∈ range M, (-1) ^ n * (Nat.card (Chains P n) : ℤ) := by
  unfold posetEuler
  refine Finset.sum_subset (range_subset_range.mpr hM) fun n _ hn => ?_
  rw [mem_range, not_lt] at hn
  rw [card_chains_eq_zero (by omega), Nat.cast_zero, mul_zero]

/-- **The nerve formula**: `χ(N(P)) = ∑_{x ∈ P} (1 − χ(N(P_{>x})))`. -/
theorem posetEuler_eq_sum_above [Finite P] :
    posetEuler P = ∑ᶠ x : P, (1 - posetEuler {y : P // x < y}) := by
  have := Fintype.ofFinite P
  set N := Nat.card P
  have habove : ∀ x : P, Nat.card {y : P // x < y} ≤ N := fun x =>
    Finite.card_subtype_le _
  rw [posetEuler_eq_range (M := N + 1) (by omega), Finset.sum_range_succ', finsum_eq_sum_of_fintype]
  simp only [pow_zero, one_mul, card_chains_zero, card_chains_succ, finsum_eq_sum_of_fintype,
    Nat.cast_sum, Finset.mul_sum, Finset.sum_sub_distrib, Finset.sum_const, Finset.card_univ,
    nsmul_eq_mul, mul_one]
  rw [Finset.sum_comm]
  have hN : (N : ℤ) = (Fintype.card P : ℤ) := by rw [← Nat.card_eq_fintype_card]
  rw [hN, add_comm, sub_eq_add_neg, ← Finset.sum_neg_distrib]
  congr 1
  refine Finset.sum_congr rfl fun x _ => ?_
  rw [posetEuler_eq_range (habove x), ← Finset.sum_neg_distrib]
  refine Finset.sum_congr rfl fun n _ => ?_
  ring

/-- `posetEuler` is invariant under order isomorphism. -/
lemma posetEuler_congr {Q : Type} [PartialOrder Q] (e : P ≃o Q) : posetEuler P = posetEuler Q := by
  unfold posetEuler
  rw [Nat.card_congr e.toEquiv]
  refine Finset.sum_congr rfl fun n _ => ?_
  congr 2
  exact Nat.card_congr
    { toFun := fun f => ⟨e ∘ f.1, e.strictMono.comp f.2⟩
      invFun := fun f => ⟨e.symm ∘ f.1, e.symm.strictMono.comp f.2⟩
      left_inv := fun f => Subtype.ext (funext fun i => e.symm_apply_apply _)
      right_inv := fun f => Subtype.ext (funext fun i => e.apply_symm_apply _) }

end Poset

/-- **[OS02, Lemma 2.4], first clause.** If `𝓗 ⊆ F` is upward closed in `F`, then
`χ(N(𝓗)) = ∑_{H ∈ 𝓗} [N(H):H] i_F(H)`. -/
theorem osLemma24_nerve {G : Type} [Group G] [Finite G] (F 𝓗 : Set (Subgroup G)) (h𝓗F : 𝓗 ⊆ F)
    (hup : ∀ H ∈ 𝓗, ∀ K ∈ F, H ≤ K → K ∈ 𝓗) :
    (posetEuler 𝓗 : ℚ) = ∑ᶠ (H : Subgroup G) (_ : H ∈ 𝓗),
      (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) * eulerIndex F H := by
  have : Finite (Subgroup G) := Subgroup.instFinite
  rw [posetEuler_eq_sum_above, ← finsum_set_coe_eq_finsum_mem (s := 𝓗)
    (f := fun H : Subgroup G => (H.relIndex (Subgroup.normalizer (H : Set G)) : ℚ) * eulerIndex F H)]
  have := Fintype.ofFinite 𝓗
  rw [finsum_eq_sum_of_fintype, finsum_eq_sum_of_fintype]
  push_cast
  refine Finset.sum_congr rfl fun H _ => ?_
  have hidx : (H.1.relIndex (Subgroup.normalizer (H.1 : Set G)) : ℚ) ≠ 0 := by
    have : H.1.relIndex (Subgroup.normalizer (H.1 : Set G)) ≠ 0 :=
      Subgroup.index_ne_zero_of_finite (H := H.1.subgroupOf (Subgroup.normalizer (H.1 : Set G)))
    exact_mod_cast this
  rw [eulerIndex, mul_div_cancel₀ _ hidx]
  congr 2
  refine posetEuler_congr
    { toFun := fun y => ⟨y.1.1, h𝓗F y.1.2, y.2⟩
      invFun := fun K => ⟨⟨K.1, hup H.1 H.2 K.1 K.2.1 K.2.2.le⟩, K.2.2⟩
      left_inv := fun _ => rfl
      right_inv := fun _ => rfl
      map_rel_iff' := Iff.rfl }

end CDCompact
