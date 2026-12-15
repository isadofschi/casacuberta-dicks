/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.StagesC

/-!
# `K.tri` and `K` have the same exactness over every sub-collection

After stages A, B, C what remains of `N` over `S` is `K` over `S` (`Y3K_eq`). Together with the
collapse onto `K.tri` (`exactOn_YN_iff_TT`):

**`exactOn_TT_iff_KK`**: `K.tri` over `S` is exact iff `K` over `S` is.
-/

open Finsupp TauCeti CDCompact.Comb.Realization

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G} (S : K.Coll)

open TV

/-- The cells of `K` over `S`, as cells of `N`. -/
def KK : ∀ n, Set (K.NA n)
  | 0 => ∅
  | 1 => Set.univ
  | 2 => {c | ∃ x ∈ S.V', c = vc (v x)}
  | 3 => {c | ∃ e ∈ S.E', c = Sum.inr e}
  | 4 => {c | ∃ σ ∈ S.F', c = Sum.inr (Sum.inr σ)}
  | 5 => ∅
  | _ + 6 => ∅

variable {S}

/-! ### Vertices other than those of `K` are removed -/

/-- The stage C pair of a vertex that is not a vertex of `K`. -/
lemma exists_IC_of_vertex {w : K.TV} (hw : S.W w) (hnv : ∀ x, w ≠ v x) :
    ∃ i : IC S, i.b = vc w := by
  rcases w with x | ⟨e, ι⟩ | ⟨σ, j, hj⟩ | σ
  · exact absurd rfl (hnv x)
  · fin_cases ι
    · exact ⟨IC.e0 e hw, rfl⟩
    · exact ⟨IC.e1 e hw, rfl⟩
  · refine ⟨IC.r σ j hw hj, ?_⟩
    simp only [IC.b, rv, Nat.mod_eq_of_lt hj]
  · exact ⟨IC.c σ hw, rfl⟩

lemma ne_zero_of_sq {a : ℤ} (h : a * a = 1) : a ≠ 0 := fun h0 => by simp [h0] at h

/-- A segment contains an edge point. -/
lemma exists_ep_of_edgeGen {e : K.E} {t : Finset K.TV} (ht : t ∈ K.edgeGen e) :
    ∃ w ∈ t, ∀ x, w ≠ v x := by
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl
  · exact ⟨ep e 0, by simp, fun x => by simp⟩
  · exact ⟨ep e 0, by simp, fun x => by simp⟩
  · exact ⟨ep e 1, by simp, fun x => by simp⟩

lemma nonv_of_ring_or_ctr {w : K.TV} (h : (∃ σ, w = ctr σ) ∨ ∃ σ j, w = K.rv σ j) :
    ∀ x, w ≠ v x := by
  rintro x rfl
  rcases h with ⟨σ, h⟩ | ⟨σ, j, h⟩
  · simp at h
  · exact v_ne_rv x σ j h

/-- **Every edge has a vertex that is not a vertex of `K`.** -/
lemma exists_nonv_of_edge {s : Finset K.TV} (hs : s ∈ K.tri) (h2 : s.card = 2) :
    ∃ w ∈ s, ∀ x, w ≠ v x := by
  rcases K.edge_cases hs h2 with ⟨e, he⟩ | ⟨σ, k, hk, t, ht, hst⟩
  · exact exists_ep_of_edgeGen he
  · obtain ⟨p, q, hpq, rfl⟩ := Finset.card_eq_two.mp h2
    have hp := hst (by simp : p ∈ ({p, q} : Finset K.TV))
    have hq := hst (by simp : q ∈ ({p, q} : Finset K.TV))
    have mp : p ∈ ({p, q} : Finset K.TV) := by simp
    have mq : q ∈ ({p, q} : Finset K.TV) := by simp
    rcases diskGen_cases ht with hT | hT | ⟨hw, hT⟩ <;> rw [hT] at hp hq
    · rcases mem3 hp with h | h | h
      · exact ⟨p, mp, nonv_of_ring_or_ctr (Or.inl ⟨σ, h⟩)⟩
      · exact ⟨p, mp, nonv_of_ring_or_ctr (Or.inr ⟨σ, k, h⟩)⟩
      · exact ⟨p, mp, nonv_of_ring_or_ctr (Or.inr ⟨σ, k + 1, h⟩)⟩
    · rcases mem3 hp with h | h | h
      · exact ⟨p, mp, nonv_of_ring_or_ctr (Or.inr ⟨σ, k, h⟩)⟩
      · exact ⟨p, mp, nonv_of_ring_or_ctr (Or.inr ⟨σ, k + 1, h⟩)⟩
      · rcases mem3 hq with h' | h' | h'
        · exact ⟨q, mq, nonv_of_ring_or_ctr (Or.inr ⟨σ, k, h'⟩)⟩
        · exact ⟨q, mq, nonv_of_ring_or_ctr (Or.inr ⟨σ, k + 1, h'⟩)⟩
        · exact absurd (h.trans h'.symm) hpq
    · rcases mem3 hp with h | h | h
      · exact ⟨p, mp, nonv_of_ring_or_ctr (Or.inr ⟨σ, k, h⟩)⟩
      · rcases mem3 hq with h' | h' | h'
        · exact ⟨q, mq, nonv_of_ring_or_ctr (Or.inr ⟨σ, k, h'⟩)⟩
        · exact absurd (h.trans h'.symm) hpq
        · obtain ⟨e, he⟩ := K.isSeg_bpt σ (by simpa using hw) k
          rw [← h, ← h'] at he
          exact exists_ep_of_edgeGen he
      · rcases mem3 hq with h' | h' | h'
        · exact ⟨q, mq, nonv_of_ring_or_ctr (Or.inr ⟨σ, k, h'⟩)⟩
        · obtain ⟨e, he⟩ := K.isSeg_bpt σ (by simpa using hw) k
          rw [← h, ← h', Finset.pair_comm] at he
          exact exists_ep_of_edgeGen he
        · exact absurd (h.trans h'.symm) hpq

/-! ### The identification -/

lemma Y3K_2 : Y3K S 2 = KK S 2 := by
  change rem (Y2K S) 2 _ _ 2 = _
  rw [rem_n, Y2K_2]
  ext c
  constructor
  · rintro ⟨hc, hnr⟩
    rw [AbstractSimplicialComplex.RealizationCell.eq_vertex c] at hc hnr ⊢
    set w := c.vertexEmbedding 0
    have hw : S.W w := hc w (by simp)
    by_cases hv : ∃ x, w = v x
    · obtain ⟨x, hx⟩ := hv
      exact ⟨x, by rw [hx] at hw; exact hw, by rw [hx]⟩
    · push Not at hv
      obtain ⟨i, hi⟩ := exists_IC_of_vertex hw hv
      exact absurd ⟨i, hi⟩ hnr
  · rintro ⟨x, hx, rfl⟩
    refine ⟨fun w hw => by simp at hw; subst hw; exact hx, ?_⟩
    rintro ⟨i, hi⟩
    rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩ <;>
      have := vc_inj hi <;> simp [rv] at this

variable (S) in
lemma Y3K_3_inl (s : AbstractSimplicialComplex.RealizationCell K.tri 1) :
    (Sum.inl s : K.NA 3) ∉ Y3K S 3 := by
  intro hc
  change _ ∈ rem (Y2K S) 2 _ _ 3 at hc
  rw [rem_n1] at hc
  obtain ⟨hc2, hna⟩ := hc
  obtain ⟨hov, -⟩ := mem_Y2K_3 hc2
  obtain ⟨w, hws, hwv⟩ := exists_nonv_of_edge s.1.2 s.2
  obtain ⟨i, hi⟩ := exists_IC_of_vertex (hov w hws) hwv
  obtain ⟨j, hj, -⟩ := stageC_coeff S (Sum.inl s) hc2 i (fun h => hna ⟨i, h.symm⟩) (by
    rw [hi]
    have := sq_vc s hws
    rw [nd2_single] at this
    exact ne_zero_of_sq this)
  exact hna ⟨j, hj.symm⟩

lemma Y3K_3 : Y3K S 3 = KK S 3 := by
  ext c
  rcases c with s | e
  · simp only [KK, Set.mem_ofPred_eq, Sum.inr.injEq, reduceCtorEq, and_false, exists_false, iff_false]
    exact Y3K_3_inl S s
  · change _ ∈ rem (Y2K S) 2 _ _ 3 ↔ _
    rw [rem_n1]
    change _ ∧ _ ↔ _
    constructor
    · rintro ⟨hc, -⟩
      exact ⟨e, by have := Y2K_3_sub hc; exact this, rfl⟩
    · rintro ⟨e', he', h⟩
      simp only [Sum.inr.injEq] at h; subst h
      refine ⟨?_, fun ⟨i, hi⟩ => by rcases i <;> simp [IC.a] at hi⟩
      change _ ∈ rem (Y1K S) 3 _ _ 3
      rw [rem_n]
      refine ⟨?_, fun ⟨i, hi⟩ => by rcases i <;> simp [IB.b] at hi⟩
      change _ ∈ rem (YN S) 4 _ _ 3
      rw [rem_ne (by omega) (by omega)]
      exact he'

variable (S) in
lemma Y3K_4_inl (t : AbstractSimplicialComplex.RealizationCell K.tri 2) :
    (Sum.inl t : K.NA 4) ∉ Y3K S 4 := by
  intro hc
  change _ ∈ rem (Y2K S) 2 _ _ 4 at hc
  rw [rem_ne (by omega) (by omega)] at hc
  change _ ∈ rem (Y1K S) 3 _ _ 4 at hc
  rw [rem_n1] at hc
  obtain ⟨hc1, hna⟩ := hc
  obtain ⟨hov, -⟩ := mem_Y1K_4 hc1
  obtain ⟨σ, k, hk, ht⟩ := K.exists_diskGen_of_card_three t.1.2 t.2
  have hσ : σ ∈ S.F' := by
    rcases diskGen_cases ht with hT | hT | ⟨-, hT⟩ <;>
      exact F_of_over_rv (j := k) hov (by rw [hT]; simp)
  have key : ∀ (i : IB S) (s : AbstractSimplicialComplex.RealizationCell K.tri 1),
      i.b = Sum.inl s → s.1.1 ⊆ t.1.1 → False := by
    intro i s hb hsub
    have hne : K.nd3 (Sum.inl t) i.b ≠ 0 := by
      rw [hb]
      have := sq_inl t s hsub
      rw [nd3_single] at this
      exact ne_zero_of_sq this
    obtain ⟨j, hj, -⟩ := stageB_coeff S (Sum.inl t) hc1 i
      (fun h => hna ⟨i, h.symm⟩) hne
    exact hna ⟨j, hj.symm⟩
  rcases diskGen_cases ht with hT | hT | ⟨hw, hT⟩
  · exact key (IB.rg σ k hσ hk) _ rfl (by rw [ringC_val, hT]; simp [Finset.insert_subset_iff])
  · exact key (IB.rg σ k hσ hk) _ rfl (by rw [ringC_val, hT]; simp [Finset.insert_subset_iff])
  · exact key (IB.col σ k hσ hw hk) _ rfl (by rw [colC_val, hT]; simp [Finset.insert_subset_iff])

lemma Y3K_4 : Y3K S 4 = KK S 4 := by
  ext c
  rcases c with t | e | σ
  · simp only [KK, Set.mem_ofPred_eq, Sum.inr.injEq, reduceCtorEq, and_false, exists_false, iff_false]
    exact Y3K_4_inl S t
  · simp only [KK, Set.mem_ofPred_eq, Sum.inr.injEq, reduceCtorEq, and_false, exists_false, iff_false]
    intro hc
    change _ ∈ rem (Y2K S) 2 _ _ 4 at hc
    rw [rem_ne (by omega) (by omega)] at hc
    change _ ∈ rem (Y1K S) 3 _ _ 4 at hc
    rw [rem_n1] at hc
    obtain ⟨hc1, hna⟩ := hc
    change _ ∈ rem (YN S) 4 _ _ 4 at hc1
    rw [rem_n] at hc1
    exact hna ⟨IB.mid e hc1.1, rfl⟩
  · change _ ∈ rem (Y2K S) 2 _ _ 4 ↔ _
    rw [rem_ne (by omega) (by omega)]
    change _ ∈ rem (Y1K S) 3 _ _ 4 ↔ _
    rw [rem_n1]
    change _ ∈ rem (YN S) 4 _ _ 4 ∧ _ ↔ _
    rw [rem_n]
    constructor
    · rintro ⟨⟨hσ, -⟩, -⟩; exact ⟨σ, hσ, rfl⟩
    · rintro ⟨σ', hσ', h⟩
      simp only [Sum.inr.injEq] at h; subst h
      exact ⟨⟨hσ', fun ⟨_, h⟩ => by simp at h⟩, fun ⟨i, hi⟩ => by rcases i <;> simp [IB.a] at hi⟩

/-- **After stages A, B, C, what remains of `N` over `S` is `K` over `S`.** -/
lemma Y3K_eq : Y3K S = KK S := by
  funext k
  match k with
  | 0 => rfl
  | 1 => rfl
  | 2 => exact Y3K_2
  | 3 => exact Y3K_3
  | 4 => exact Y3K_4
  | 5 =>
    change rem (Y2K S) 2 _ _ 5 = _
    rw [rem_ne (by omega) (by omega)]
    change rem (Y1K S) 3 _ _ 5 = _
    rw [rem_ne (by omega) (by omega)]
    change rem (YN S) 4 _ _ (4 + 1) = _
    rw [rem_n1]
    ext σ
    simp only [KK, Set.mem_empty_iff_false, iff_false]
    rintro ⟨h1, h2⟩
    exact h2 ⟨⟨σ, h1⟩, rfl⟩
  | k + 6 =>
    change rem (Y2K S) 2 _ _ (k + 6) = _
    rw [rem_ne (by omega) (by omega)]
    change rem (Y1K S) 3 _ _ (k + 6) = _
    rw [rem_ne (by omega) (by omega)]
    change rem (YN S) 4 _ _ (k + 6) = _
    rw [rem_ne (by omega) (by omega)]
    rfl

variable (S) in
/-- **`N` over `S` is exact iff `K` over `S` is.** -/
theorem exactOn_YN_iff_KK : ExactOn K.nd (YN S) ↔ ExactOn K.nd (KK S) := by
  rw [(stageA S).exactOn_iff, (stageB S).exactOn_iff, (stageC S).exactOn_iff,
    Y3K_eq]

variable (S) in
/-- **`K.tri` over `S` is exact iff `K` over `S` is.** -/
theorem exactOn_TT_iff_KK : ExactOn K.nd (TT S) ↔ ExactOn K.nd (KK S) := by
  rw [← exactOn_YN_iff_TT, exactOn_YN_iff_KK]

end CDCompact.Comb.CombComplex
