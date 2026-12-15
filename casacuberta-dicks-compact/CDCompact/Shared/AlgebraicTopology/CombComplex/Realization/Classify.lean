/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Disk

/-!
# Which simplices of `K.tri` contain which vertices

* Every triangle of `K.tri` is a disk triangle (`exists_diskGen_of_card_three`); every edge is a
  segment or lies in a disk triangle (`edge_cases`).
* Vertices of a disk triangle of `σ` (`mem_diskGen_cases`), and the consequences used by the
  collapses: a ring vertex or the center of `σ` lies only in triangles of `σ`, the center only
  in fan triangles, etc.
-/

open Finset

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

open TV

/-! ### Generators -/

lemma card_le_of_gen {t : Finset K.TV} (ht : t ∈ K.Gen) : t.card ≤ 3 := by
  rcases ht with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨σ, k, -, hs⟩
  · simp
  · simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at he
    rcases he with rfl | rfl | rfl <;> exact (card_le_two).trans (by norm_num)
  · unfold diskGen at hs
    split_ifs at hs <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at hs <;>
      rcases hs with rfl | rfl | rfl <;> exact card_le_three

lemma card_le_two_of_edgeGen {e : K.E} {t : Finset K.TV} (ht : t ∈ K.edgeGen e) : t.card ≤ 2 := by
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl <;> exact card_le_two

/-- **Every triangle is a disk triangle.** -/
lemma exists_diskGen_of_card_three {s : Finset K.TV} (hs : s ∈ K.tri) (h3 : s.card = 3) :
    ∃ σ k, k < K.nr σ ∧ s ∈ K.diskGen σ k := by
  obtain ⟨-, t, ht, hst⟩ := hs
  have heq : s = t := eq_of_subset_of_card_le hst (h3 ▸ K.card_le_of_gen ht)
  subst heq
  rcases ht with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨σ, k, hk, hs⟩
  · simp at h3
  · have := K.card_le_two_of_edgeGen he; omega
  · exact ⟨σ, k, hk, hs⟩

/-- **Every edge is a segment or lies in a disk triangle.** -/
lemma edge_cases {s : Finset K.TV} (hs : s ∈ K.tri) (h2 : s.card = 2) :
    (∃ e, s ∈ K.edgeGen e) ∨ ∃ σ k, k < K.nr σ ∧ ∃ t ∈ K.diskGen σ k, s ⊆ t := by
  obtain ⟨-, t, ht, hst⟩ := hs
  rcases ht with ⟨w, rfl⟩ | ⟨e, he⟩ | ⟨σ, k, hk, ht⟩
  · have := card_le_card hst; simp at this; omega
  · left
    have heq : s = t := eq_of_subset_of_card_le hst (h2 ▸ K.card_le_two_of_edgeGen he)
    exact ⟨e, heq ▸ he⟩
  · exact Or.inr ⟨σ, k, hk, t, ht, hst⟩

/-! ### Vertices of disk triangles -/

/-- A vertex of a disk triangle of `σ` is the center, a ring vertex or a boundary vertex of `σ`. -/
lemma mem_diskGen_cases {σ : K.F} {k : ℕ} {t : Finset K.TV} (ht : t ∈ K.diskGen σ k)
    {w : K.TV} (hw : w ∈ t) :
    w = ctr σ ∨ (∃ j, w = K.rv σ j) ∨ (key w).1 ≤ 1 := by
  unfold diskGen at ht
  split_ifs at ht <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at ht <;>
    rcases ht with rfl | rfl | rfl <;> simp only [mem_insert, mem_singleton] at hw <;>
    rcases hw with rfl | rfl | rfl <;>
    first
      | exact Or.inl rfl
      | exact Or.inr (Or.inl ⟨_, rfl⟩)
      | exact Or.inr (Or.inr (K.key_fst_bpt_le _ _))
      | exact Or.inr (Or.inr (by simp [key]))

lemma rv_eq_ring {σ σ' : K.F} {j k : ℕ} {hk : k < K.nr σ'} (h : K.rv σ j = ring σ' k hk) :
    σ = σ' ∧ j % K.nr σ = k := by
  simp only [rv, ring.injEq] at h
  obtain ⟨rfl, h⟩ := h
  exact ⟨rfl, h⟩

/-- A ring vertex of `σ'` in a disk triangle of `σ` forces `σ = σ'`. -/
lemma eq_of_ring_mem {σ σ' : K.F} {k j : ℕ} {hj : j < K.nr σ'} {t : Finset K.TV}
    (ht : t ∈ K.diskGen σ k) (hw : (ring σ' j hj : K.TV) ∈ t) : σ = σ' := by
  rcases K.mem_diskGen_cases ht hw with h | ⟨i, h⟩ | h
  · exact absurd h (by simp)
  · exact (K.rv_eq_ring h.symm).1
  · simp [key] at h

/-- The center of `σ'` in a disk triangle of `σ` forces `σ = σ'` and the fan triangle. -/
lemma eq_of_ctr_mem {σ σ' : K.F} {k : ℕ} {t : Finset K.TV} (ht : t ∈ K.diskGen σ k)
    (hw : (ctr σ' : K.TV) ∈ t) : σ = σ' ∧ t = {ctr σ, K.rv σ k, K.rv σ (k + 1)} := by
  have hne : ∀ j, (ctr σ' : K.TV) ≠ K.rv σ j := fun j => by simp [rv]
  have hne' : ∀ j, (ctr σ' : K.TV) ≠ K.bpt σ j := fun j h => by
    have := K.key_fst_bpt_le σ j; rw [← h] at this; simp [key] at this
  unfold diskGen at ht
  split_ifs at ht <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at ht <;>
    rcases ht with rfl | rfl | rfl <;> simp only [mem_insert, mem_singleton] at hw
  · rcases hw with h | h | h
    · simp only [ctr.injEq] at h; exact ⟨h.symm, rfl⟩
    · exact absurd h (hne _)
    · exact absurd h (hne _)
  · rcases hw with h | h | h
    · exact absurd h (hne _)
    · exact absurd h (hne _)
    · simp at h
  · rcases hw with h | h | h
    · simp only [ctr.injEq] at h; exact ⟨h.symm, rfl⟩
    · exact absurd h (hne _)
    · exact absurd h (hne _)
  · rcases hw with h | h | h
    · exact absurd h (hne _)
    · exact absurd h (hne _)
    · exact absurd h (hne' _)
  · rcases hw with h | h | h
    · exact absurd h (hne _)
    · exact absurd h (hne' _)
    · exact absurd h (hne' _)

/-- Ring and center vertices are not on segments. -/
lemma not_mem_edgeGen_of_key {e : K.E} {t : Finset K.TV} (ht : t ∈ K.edgeGen e) {w : K.TV}
    (hw : w ∈ t) : (key w).1 ≤ 1 := by
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl <;> simp only [mem_insert, mem_singleton] at hw <;>
    rcases hw with rfl | rfl <;> simp [key]

lemma rv_mod (σ : K.F) (k : ℕ) : K.rv σ (k % K.nr σ) = K.rv σ k := by simp [rv]

lemma rv_inj {σ : K.F} {j k : ℕ} (h : K.rv σ j = K.rv σ k) : j % K.nr σ = k % K.nr σ := by
  simp only [rv, ring.injEq, true_and] at h; exact h

end CDCompact.Comb.CombComplex
