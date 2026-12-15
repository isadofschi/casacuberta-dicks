/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.WalkOps

/-!
# Every cycle of a connected graph is the chain of one closed walk

Let `Es` be a set of edges and `P v` a walk in `Es` from a base vertex `v₀` to `v`, for every
endpoint `v` of an edge of `Es`. Every `1`-cycle `z` supported on `Es` is the chain of a single
closed walk at `v₀` in `Es` (`exists_closedWalk_of_cycle`).

* For each edge `e`, `loopW e = P (src e) · e · (P (tgt e))⁻¹` is a closed walk at `v₀`.
* `pw l n` repeats `l` `n` times, reversed if `n < 0`; its chain is `n • chain l`.
* `l = ∏_e pw (loopW e) (z e)` has chain `z - Φ (∂ z) = z`, where `Φ v = chain (P v)`.

This supplies attaching walks of `2`-cells.
-/

open Finsupp

namespace CDCompact.Comb

variable {V E : Type} {src tgt : E → V}

/-- `l` repeated `n` times. -/
def rep (l : List (E × Bool)) : ℕ → List (E × Bool)
  | 0 => []
  | n + 1 => l ++ rep l n

lemma walkChain_rep (l : List (E × Bool)) : ∀ n, walkChain (rep l n) = (n : ℤ) • walkChain l
  | 0 => by simp [rep, walkChain]
  | n + 1 => by
    rw [rep, walkChain_append, walkChain_rep l n]
    push_cast
    rw [add_smul, one_smul, add_comm]

/-- A closed walk at `x`. -/
def IsClosedAt (src tgt : E → V) (x : V) (l : List (E × Bool)) : Prop :=
  IsWalk src tgt x l ∧ walkEnd src tgt x l = x

lemma isClosedAt_append {x : V} {l₁ l₂ : List (E × Bool)} (h₁ : IsClosedAt src tgt x l₁)
    (h₂ : IsClosedAt src tgt x l₂) : IsClosedAt src tgt x (l₁ ++ l₂) := by
  refine ⟨(isWalk_append x l₁ l₂).mpr ⟨h₁.1, ?_⟩, ?_⟩
  · rw [h₁.2]; exact h₂.1
  · rw [walkEnd_append, h₁.2, h₂.2]

lemma isClosedAt_nil (x : V) : IsClosedAt src tgt x ([] : List (E × Bool)) := ⟨trivial, rfl⟩

lemma isClosedAt_rep {x : V} {l : List (E × Bool)} (h : IsClosedAt src tgt x l) :
    ∀ n, IsClosedAt src tgt x (rep l n)
  | 0 => isClosedAt_nil x
  | n + 1 => isClosedAt_append h (isClosedAt_rep h n)

lemma isClosedAt_rev {x : V} {l : List (E × Bool)} (h : IsClosedAt src tgt x l) :
    IsClosedAt src tgt x (rev l) := by
  have := isWalk_rev x l h.1
  rw [h.2] at this
  exact this

/-- `l` repeated `n` times, reversed if `n < 0`. -/
def pw (l : List (E × Bool)) (n : ℤ) : List (E × Bool) :=
  if 0 ≤ n then rep l n.toNat else rep (rev l) (-n).toNat

lemma walkChain_pw (l : List (E × Bool)) (n : ℤ) : walkChain (pw l n) = n • walkChain l := by
  unfold pw
  split_ifs with h
  · rw [walkChain_rep, Int.toNat_of_nonneg h]
  · rw [walkChain_rep, walkChain_rev, Int.toNat_of_nonneg (by omega), smul_neg, neg_smul, neg_neg]

lemma isClosedAt_pw {x : V} {l : List (E × Bool)} (h : IsClosedAt src tgt x l) (n : ℤ) :
    IsClosedAt src tgt x (pw l n) := by
  unfold pw
  split_ifs
  · exact isClosedAt_rep h _
  · exact isClosedAt_rep (isClosedAt_rev h) _

lemma mem_rep {l : List (E × Bool)} {p : E × Bool} : ∀ {n}, p ∈ rep l n → p ∈ l
  | n + 1, h => by
    rcases List.mem_append.mp h with h | h
    · exact h
    · exact mem_rep h

lemma mem_rev {l : List (E × Bool)} {p : E × Bool} (h : p ∈ rev l) : p.1 ∈ l.map Prod.fst := by
  simp only [rev, List.mem_reverse, List.mem_map] at h
  obtain ⟨q, hq, rfl⟩ := h
  exact List.mem_map.mpr ⟨q, hq, rfl⟩

lemma mem_pw {l : List (E × Bool)} {n : ℤ} {p : E × Bool} (h : p ∈ pw l n) :
    p.1 ∈ l.map Prod.fst := by
  unfold pw at h
  split_ifs at h
  · exact List.mem_map.mpr ⟨p, mem_rep h, rfl⟩
  · exact mem_rev (mem_rep h)

lemma walkChain_flatMap {α : Type} (f : α → List (E × Bool)) :
    ∀ L : List α, walkChain (L.flatMap f) = (L.map fun a => walkChain (f a)).sum
  | [] => by simp [walkChain]
  | a :: L => by
    rw [List.flatMap_cons, walkChain_append, walkChain_flatMap f L, List.map_cons, List.sum_cons]

lemma isClosedAt_flatMap {α : Type} {x : V} (f : α → List (E × Bool))
    (hf : ∀ a, IsClosedAt src tgt x (f a)) : ∀ L : List α, IsClosedAt src tgt x (L.flatMap f)
  | [] => isClosedAt_nil x
  | a :: L => by
    rw [List.flatMap_cons]
    exact isClosedAt_append (hf a) (isClosedAt_flatMap f hf L)

variable (src tgt) in
/-- The loop through an edge: `P (src e) · e · (P (tgt e))⁻¹`. -/
def loopW (P : V → List (E × Bool)) (e : E) : List (E × Bool) :=
  P (src e) ++ [(e, true)] ++ rev (P (tgt e))

/-- **Every cycle of a connected edge set is the chain of one closed walk.** -/
theorem exists_closedWalk_of_cycle (Es : Set E) (v₀ : V) (P : V → List (E × Bool))
    (hP : ∀ e ∈ Es, ∀ v ∈ ({src e, tgt e} : Set V),
      IsWalk src tgt v₀ (P v) ∧ walkEnd src tgt v₀ (P v) = v ∧ ∀ p ∈ P v, p.1 ∈ Es)
    (z : E →₀ ℤ) (hz : z ∈ supported ℤ ℤ Es) (hcyc : Tree.bd src tgt z = 0) :
    ∃ l : List (E × Bool), IsClosedAt src tgt v₀ l ∧ (∀ p ∈ l, p.1 ∈ Es) ∧ walkChain l = z := by
  classical
  -- the loops are closed walks at `v₀` in `Es`
  have hloop : ∀ e ∈ Es, IsClosedAt src tgt v₀ (loopW src tgt P e) := by
    intro e he
    obtain ⟨hs1, hs2, -⟩ := hP e he (src e) (by simp)
    obtain ⟨ht1, ht2, -⟩ := hP e he (tgt e) (by simp)
    have hrev := isWalk_rev v₀ (P (tgt e)) ht1
    rw [ht2] at hrev
    refine ⟨?_, ?_⟩
    · rw [loopW, List.append_assoc, isWalk_append, isWalk_append]
      refine ⟨hs1, ?_, ?_⟩
      · rw [hs2]; exact ⟨rfl, trivial⟩
      · rw [hs2]; exact hrev.1
    · rw [loopW, List.append_assoc, walkEnd_append, walkEnd_append, hs2]
      exact hrev.2
  have hloopEs : ∀ e ∈ Es, ∀ p ∈ loopW src tgt P e, p.1 ∈ Es := by
    intro e he p hp
    simp only [loopW, List.mem_append, List.mem_singleton] at hp
    rcases hp with (hp | rfl) | hp
    · exact (hP e he (src e) (by simp)).2.2 p hp
    · exact he
    · obtain ⟨q, hq, hqp⟩ := List.mem_map.mp (mem_rev hp)
      rw [← hqp]
      exact (hP e he (tgt e) (by simp)).2.2 q hq
  have hsupp : ∀ e ∈ z.support, e ∈ Es := fun e he => (mem_supported ℤ z).mp hz he
  let L := z.support.toList
  let f : E → List (E × Bool) := fun e => if e ∈ Es then pw (loopW src tgt P e) (z e) else []
  refine ⟨L.flatMap f, isClosedAt_flatMap f (fun e => ?_) L, ?_, ?_⟩
  · simp only [f]
    split_ifs with he
    · exact isClosedAt_pw (hloop e he) _
    · exact isClosedAt_nil v₀
  · intro p hp
    obtain ⟨e, -, hpe⟩ := List.mem_flatMap.mp hp
    simp only [f] at hpe
    split_ifs at hpe with he
    · obtain ⟨q, hq, hqp⟩ := List.mem_map.mp (mem_pw hpe)
      rw [← hqp]; exact hloopEs e he q hq
    · simp at hpe
  · -- the chain: `Σ_e z_e • (Φ(src e) + e - Φ(tgt e)) = z - Φ(∂ z) = z`
    let Φ : (V →₀ ℤ) →ₗ[ℤ] (E →₀ ℤ) := linearCombination ℤ fun v => walkChain (P v)
    have hloopChain : ∀ e, walkChain (loopW src tgt P e) =
        single e 1 - Φ (single (tgt e) 1 - single (src e) 1) := by
      intro e
      rw [loopW, walkChain_append, walkChain_append, walkChain_rev, map_sub,
        linearCombination_single, linearCombination_single, one_smul, one_smul]
      simp [walkChain]
      abel
    rw [walkChain_flatMap]
    have hsum : (L.map fun e => walkChain (f e)) =
        L.map fun e => z e • (single e 1 - Φ (single (tgt e) 1 - single (src e) 1)) := by
      refine List.map_congr_left fun e he => ?_
      have he' : e ∈ Es := hsupp e (Finset.mem_toList.mp he)
      simp only [f, if_pos he', walkChain_pw, hloopChain]
    rw [hsum, show L = z.support.toList from rfl, Finset.sum_map_toList]
    simp only [smul_sub, Finset.sum_sub_distrib]
    have h1 : ∑ e ∈ z.support, z e • (single e 1 : E →₀ ℤ) = z := by
      conv_rhs => rw [← Finsupp.sum_single z]
      refine Finset.sum_congr rfl fun e _ => ?_
      rw [smul_single, smul_eq_mul, mul_one]
    have h2 : ∑ e ∈ z.support, z e • Φ (single (tgt e) 1 - single (src e) 1) =
        Φ (Tree.bd src tgt z) := by
      have hb : Tree.bd src tgt z =
          ∑ e ∈ z.support, z e • (single (tgt e) 1 - single (src e) 1 : V →₀ ℤ) := by
        rw [Tree.bd, linearCombination_apply, Finsupp.sum]
      rw [hb, map_sum]
      exact Finset.sum_congr rfl fun e _ => (map_zsmul Φ _ _).symm
    rw [h1, h2, hcyc, map_zero, sub_zero]

end CDCompact.Comb
