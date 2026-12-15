/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.StagesB

/-!
# Stage C of the collapse of `N` onto `K`

Remove, by rank: the last spoke `{c, r₀}` with the center `c` (rank `0`); the collar edges
`{r_k, b_k}` (or `{r_k, base}` for an empty walk) with the ring vertices `r_k` (rank `1`); the
outer segments `{src, e₀}`, `{e₁, tgt}` with the edge points (rank `2`).
-/

open Finsupp TauCeti CDCompact.Comb.Realization

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G}

open TV

variable (K) in
/-- The outer vertex of the collar edge at `r_k`. -/
def yv (σ : K.F) (k : ℕ) : K.TV := if (K.walk σ).length = 0 then v (K.base σ) else K.bpt σ k

lemma rv_ne_yv (σ σ' : K.F) (j k : ℕ) : K.rv σ j ≠ K.yv σ' k := by
  unfold yv; split_ifs
  · exact (v_ne_rv _ _ _).symm
  · exact fun h => bpt_ne_rv _ _ _ _ h.symm

lemma yv_ne_ctr (σ σ' : K.F) (k : ℕ) : K.yv σ k ≠ ctr σ' := by
  unfold yv; split_ifs
  · simp
  · exact bpt_ne_ctr _ _ _

lemma r0_mem {σ : K.F} {k : ℕ} (hk : k < K.nr σ) :
    ({K.rv σ k, K.yv σ k} : Finset K.TV) ∈ K.tri := by
  unfold yv; split_ifs with hw
  · have := K.diskGen_mem hk (by rw [K.diskGen_of_eq hw]; simp :
      ({K.rv σ k, K.rv σ (k + 1), v (K.base σ)} : Finset K.TV) ∈ K.diskGen σ k)
    exact (pair_mem_of_triple this).2.1
  · exact (pair_mem_of_triple (tri3_mem hk hw)).2.2

/-- The collar edge `{r_k, b_k}` (or `{r_k, base}`). -/
def r0C {σ : K.F} {k : ℕ} (hk : k < K.nr σ) : AbstractSimplicialComplex.RealizationCell K.tri 1 :=
  cell1 K.tri (r0_mem hk) (rv_ne_yv σ σ k k)

/-- The outer segment `{src, e₀}`. -/
def seg0C (e : K.E) : AbstractSimplicialComplex.RealizationCell K.tri 1 :=
  cell1 K.tri (K.isSeg_src e).mem (K.isSeg_src e).ne
/-- The outer segment `{e₁, tgt}`. -/
def seg1C (e : K.E) : AbstractSimplicialComplex.RealizationCell K.tri 1 :=
  cell1 K.tri (K.isSeg_tgt e).mem (K.isSeg_tgt e).ne

lemma r0C_val {σ : K.F} {k : ℕ} (hk : k < K.nr σ) : (r0C hk).1.1 = {K.rv σ k, K.yv σ k} := rfl
lemma seg0C_val (e : K.E) : (seg0C e).1.1 = {v (K.src e), ep e 0} := rfl
lemma seg1C_val (e : K.E) : (seg1C e).1.1 = {ep e 1, v (K.tgt e)} := rfl

lemma nr_pos (σ : K.F) : 0 < K.nr σ := by have := K.three_le_nr σ; omega

variable (S : K.Coll)

/-- The pairs removed in stage C. -/
inductive IC
  | c (σ : K.F) (hσ : σ ∈ S.F')
  | r (σ : K.F) (k : ℕ) (hσ : σ ∈ S.F') (hk : k < K.nr σ)
  | e0 (e : K.E) (he : e ∈ S.E')
  | e1 (e : K.E) (he : e ∈ S.E')

variable {S}

/-- The vertex `0`-cell. -/
abbrev vc (w : K.TV) : AbstractSimplicialComplex.RealizationCell K.tri 0 :=
  AbstractSimplicialComplex.RealizationCell.vertex K.tri w

/-- The `1`-cell of a pair. -/
def IC.a : IC S → K.NA 3
  | .c σ _ => Sum.inl (spokeC (nr_pos σ))
  | .r _ _ _ hk => Sum.inl (r0C hk)
  | .e0 e _ => Sum.inl (seg0C e)
  | .e1 e _ => Sum.inl (seg1C e)

/-- The `0`-cell of a pair. -/
def IC.b : IC S → K.NA 2
  | .c σ _ => vc (ctr σ)
  | .r σ k _ _ => vc (K.rv σ k)
  | .e0 e _ => vc (ep e 0)
  | .e1 e _ => vc (ep e 1)

/-- The rank of a pair. -/
def IC.rank : IC S → ℕ
  | .c .. => 0
  | .r .. => 1
  | .e0 .. => 2
  | .e1 .. => 2

lemma vc_inj {w w' : K.TV} (h : vc w = vc w') : w = w' := by
  have := congrArg (fun c : AbstractSimplicialComplex.RealizationCell K.tri 0 => c.1.1) h
  simpa using this

theorem IC.b_inj : Function.Injective (IC.b (S := S)) := by
  intro i j h
  rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩ <;>
  rcases j with ⟨σ', hσ'⟩ | ⟨σ', k', hσ', hk'⟩ | ⟨e', he'⟩ | ⟨e', he'⟩ <;>
  have hw := vc_inj h <;> (try simp only [rv] at hw) <;> simp at hw
  · subst hw; rfl
  · obtain ⟨rfl, h2⟩ := hw
    rw [Nat.mod_eq_of_lt hk, Nat.mod_eq_of_lt hk'] at h2
    subst h2; rfl
  · subst hw; rfl
  · subst hw; rfl

theorem IC.a_inj : Function.Injective (IC.a (S := S)) := by
  intro i j h
  rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩ <;>
  rcases j with ⟨σ', hσ'⟩ | ⟨σ', k', hσ', hk'⟩ | ⟨e', he'⟩ | ⟨e', he'⟩ <;>
  simp only [IC.a, Sum.inl.injEq] at h <;>
  have hv := congrArg (fun c => c.1.1) h <;>
  simp only [spokeC_val, r0C_val, seg0C_val, seg1C_val] at hv
  · obtain ⟨rfl, -⟩ := spoke_set_inj (nr_pos σ) (nr_pos σ') hv; rfl
  · exact (not_mem_of_eq (w := ctr σ) (by simp) hv fun h => by
      rcases mem2 h with h | h
      · exact rv_ne_ctr _ _ _ h.symm
      · exact yv_ne_ctr _ _ _ h.symm).elim
  · exact (not_mem_of_eq (w := ctr σ) (by simp) hv fun h => by
      rcases mem2 h with h | h <;> simp at h).elim
  · exact (not_mem_of_eq (w := ctr σ) (by simp) hv fun h => by
      rcases mem2 h with h | h <;> simp at h).elim
  · exact (not_mem_of_eq (w := ctr σ') (by simp) hv.symm fun h => by
      rcases mem2 h with h | h
      · exact rv_ne_ctr _ _ _ h.symm
      · exact yv_ne_ctr _ _ _ h.symm).elim
  · rcases mem2 (hv ▸ (by simp : K.rv σ k ∈ ({K.rv σ k, K.yv σ k} : Finset K.TV))) with h0 | h0
    · obtain ⟨rfl, rfl⟩ := rv_eq_rv_lt hk hk' h0; rfl
    · exact absurd h0 (rv_ne_yv _ _ _ _)
  · exact (not_mem_of_eq (w := K.rv σ k) (by simp) hv fun h => by
      rcases mem2 h with h | h
      · exact v_ne_rv _ _ _ h.symm
      · exact ep_ne_rv _ _ _ _ h.symm).elim
  · exact (not_mem_of_eq (w := K.rv σ k) (by simp) hv fun h => by
      rcases mem2 h with h | h
      · exact ep_ne_rv _ _ _ _ h.symm
      · exact v_ne_rv _ _ _ h.symm).elim
  · exact (not_mem_of_eq (w := ctr σ') (by simp) hv.symm fun h => by
      rcases mem2 h with h | h <;> simp at h).elim
  · exact (not_mem_of_eq (w := K.rv σ' k') (by simp) hv.symm fun h => by
      rcases mem2 h with h | h
      · exact v_ne_rv _ _ _ h.symm
      · exact ep_ne_rv _ _ _ _ h.symm).elim
  · rcases mem2 (hv ▸ (by simp : (ep e 0 : K.TV) ∈ ({v (K.src e), ep e 0} : Finset K.TV)))
      with h0 | h0 <;> simp at h0
    subst h0; rfl
  · rcases mem2 (hv ▸ (by simp : (ep e 0 : K.TV) ∈ ({v (K.src e), ep e 0} : Finset K.TV)))
      with h0 | h0 <;> simp at h0
  · exact (not_mem_of_eq (w := ctr σ') (by simp) hv.symm fun h => by
      rcases mem2 h with h | h <;> simp at h).elim
  · exact (not_mem_of_eq (w := K.rv σ' k') (by simp) hv.symm fun h => by
      rcases mem2 h with h | h
      · exact ep_ne_rv _ _ _ _ h.symm
      · exact v_ne_rv _ _ _ h.symm).elim
  · rcases mem2 (hv ▸ (by simp : (ep e 1 : K.TV) ∈ ({ep e 1, v (K.tgt e)} : Finset K.TV)))
      with h0 | h0 <;> simp at h0
  · rcases mem2 (hv ▸ (by simp : (ep e 1 : K.TV) ∈ ({ep e 1, v (K.tgt e)} : Finset K.TV)))
      with h0 | h0 <;> simp at h0
    subst h0; rfl

/-! ### Stage C incidences -/

lemma pair_sub_triple {s : Finset K.TV} {a b c x : K.TV} (hs : s ⊆ {a, b, c}) (h2 : s.card = 2)
    (hx : x ∈ s) : ∃ y, y ≠ x ∧ (y = a ∨ y = b ∨ y = c) ∧ s = {x, y} := by
  obtain ⟨p, q, hpq, rfl⟩ := Finset.card_eq_two.mp h2
  rcases mem2 hx with rfl | rfl
  · exact ⟨q, hpq.symm, mem3 (hs (by simp)), rfl⟩
  · exact ⟨p, hpq, mem3 (hs (by simp)), Finset.pair_comm _ _⟩

lemma mem_of_nd2_ne {s : AbstractSimplicialComplex.RealizationCell K.tri 1} {w : K.TV}
    (h : K.nd2 (Sum.inl s) (vc w) ≠ 0) : w ∈ s.1.1 := by
  have := subset_of_boundary_ne (m := 0) h
  simpa using this

lemma nd2_inr_vc {e : K.E} {w : K.TV} (h : K.nd2 (Sum.inr e) (vc w) ≠ 0) :
    w = v (K.tgt e) ∨ w = v (K.src e) := by
  classical
  simp only [nd2, os0, Finsupp.sub_apply, single_apply] at h
  by_contra hn
  push Not at hn
  apply h
  have h1 : ¬ vc (v (K.tgt e)) = vc w := fun e => hn.1 (vc_inj e).symm
  have h2 : ¬ vc (v (K.src e)) = vc w := fun e => hn.2 (vc_inj e).symm
  simp [h1, h2]

lemma sq_vc (s : AbstractSimplicialComplex.RealizationCell K.tri 1) {w : K.TV} (h : w ∈ s.1.1) :
    K.nd 2 (single (Sum.inl s) 1) (vc w) * K.nd 2 (single (Sum.inl s) 1) (vc w) = 1 := by
  rw [nd2_single]
  exact boundary_single_apply_sq s (vc w) (by simpa using h)

lemma mem_Y2K_3 {s : AbstractSimplicialComplex.RealizationCell K.tri 1}
    (hc : (Sum.inl s : K.NA 3) ∈ Y2K S 3) :
    S.Over s.1.1 ∧ ∀ j : IB S, j.b ≠ Sum.inl s := by
  change _ ∈ rem (Y1K S) 3 _ _ 3 at hc
  rw [rem_n] at hc
  have h1 := hc.1
  change _ ∈ rem (YN S) 4 _ _ 3 at h1
  rw [rem_ne (by omega) (by omega)] at h1
  exact ⟨h1, fun j hj => hc.2 ⟨j, hj⟩⟩

lemma ep_not_mem_seg1 (e : K.E) : (ep e 0 : K.TV) ∉ ({ep e 1, v (K.tgt e)} : Finset K.TV) := by simp
lemma ep_not_mem_seg0 (e : K.E) : (ep e 1 : K.TV) ∉ ({v (K.src e), ep e 0} : Finset K.TV) := by simp

/-- An outer segment through `eᵢ` that is not removed in stage B is the pair cell itself. -/
lemma seg_case {s : AbstractSimplicialComplex.RealizationCell K.tri 1} {e e'' : K.E} {ι : Fin 2}
    (he : e ∈ S.E') (hs : s.1.1 ∈ K.edgeGen e'') (hw : (ep e ι : K.TV) ∈ s.1.1)
    (hnb : ∀ j : IB S, j.b ≠ Sum.inl s) :
    (ι = 0 ∧ s = seg0C e) ∨ (ι = 1 ∧ s = seg1C e) := by
  have hee := K.eq_of_ep_mem_edgeGen hs hw
  subst hee
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at hs
  rcases hs with hs | hs | hs
  · rw [hs] at hw
    rcases mem2 hw with h | h
    · simp at h
    · simp only [ep.injEq, true_and] at h; subst h
      exact Or.inl ⟨rfl, cell_eq_of_val hs⟩
  · exact absurd (show (IB.mid e he : IB S).b = Sum.inl s from
      congrArg Sum.inl (cell_eq_of_val (by rw [midC_val, hs]))) (hnb (IB.mid e he))
  · rw [hs] at hw
    rcases mem2 hw with h | h
    · simp only [ep.injEq, true_and] at h; subst h
      exact Or.inr ⟨rfl, cell_eq_of_val hs⟩
    · simp at h

lemma yv_of_ne {σ : K.F} (hw : (K.walk σ).length ≠ 0) (k : ℕ) : K.yv σ k = K.bpt σ k := by
  simp [yv, hw]
lemma yv_of_eq {σ : K.F} (hw : (K.walk σ).length = 0) (k : ℕ) : K.yv σ k = v (K.base σ) := by
  simp [yv, hw]
lemma xv_of_eq {σ : K.F} (hw : (K.walk σ).length = 0) (k : ℕ) : K.xv σ k = v (K.base σ) := by
  simp [xv, hw]

lemma b_ne_of {j : IB S} {s : AbstractSimplicialComplex.RealizationCell K.tri 1}
    (hnb : ∀ j : IB S, j.b ≠ Sum.inl s) (h : (match j.b with | Sum.inl c => c.1.1 | _ => ∅) = s.1.1)
    (hj : ∃ c, j.b = Sum.inl c) : False := by
  obtain ⟨c, hc⟩ := hj
  rw [hc] at h
  exact hnb j (by rw [hc]; exact congrArg Sum.inl (cell_eq_of_val h))

/-- Edges through an edge point that survive stage B. -/
lemma epair_case {s : AbstractSimplicialComplex.RealizationCell K.tri 1} {e : K.E} {ι : Fin 2}
    (he : e ∈ S.E') (hov : S.Over s.1.1) (hw : (ep e ι : K.TV) ∈ s.1.1)
    (hnb : ∀ j : IB S, j.b ≠ Sum.inl s) :
    (ι = 0 ∧ s = seg0C e) ∨ (ι = 1 ∧ s = seg1C e) ∨
      ∃ σ'' j, ∃ _ : σ'' ∈ S.F', ∃ hj : j < K.nr σ'', s = r0C hj := by
  rcases K.edge_cases s.1.2 s.2 with ⟨e'', hs⟩ | ⟨σ'', k'', hk'', t, ht, hst⟩
  · rcases seg_case he hs hw hnb with h | h
    · exact Or.inl h
    · exact Or.inr (Or.inl h)
  · have hj := Nat.mod_lt (k'' + 1) (nr_pos σ'')
    rcases diskGen_cases ht with hT | hT | ⟨hw'', hT⟩ <;> rw [hT] at hst
    · exact absurd (hst hw) (ep_not_mem_fan _ _ _ _)
    · by_cases hw0 : (K.walk σ'').length = 0
      · rw [xv_of_eq hw0] at hst
        rcases mem3 (hst hw) with h | h | h
        · exact absurd h (ep_ne_rv _ _ _ _)
        · exact absurd h (ep_ne_rv _ _ _ _)
        · simp at h
      · rw [xv_of_ne hw0] at hst
        obtain ⟨y, hyx, hy, hsy⟩ := pair_sub_triple hst s.2 hw
        have hx : (ep e ι : K.TV) = K.bpt σ'' (k'' + 1) := by
          rcases mem3 (hst hw) with h | h | h
          · exact absurd h (ep_ne_rv _ _ _ _)
          · exact absurd h (ep_ne_rv _ _ _ _)
          · exact h
        rcases hy with rfl | rfl | rfl
        · exact (hnb (IB.col σ'' k'' (F_of_over_rv (j := k'') hov (by rw [hsy]; simp)) hw0 hk'') (congrArg Sum.inl
            (cell_eq_of_val (by rw [colC_val, hsy, hx, Finset.pair_comm])))).elim
        · refine Or.inr (Or.inr ⟨σ'', _, F_of_over_rv (j := k'' + 1) hov (by rw [hsy]; simp), hj, cell_eq_of_val ?_⟩)
          rw [r0C_val, hsy, hx, yv_of_ne hw0, K.bpt_mod σ'' hw0, K.rv_mod, Finset.pair_comm]
        · exact absurd hx.symm hyx
    · obtain ⟨y, hyx, hy, hsy⟩ := pair_sub_triple hst s.2 hw
      rcases mem3 (hst hw) with h | h | h
      · exact absurd h (ep_ne_rv _ _ _ _)
      · rcases hy with rfl | rfl | rfl
        · refine Or.inr (Or.inr ⟨σ'', k'', F_of_over_rv (j := k'') hov (by rw [hsy]; simp), hk'', cell_eq_of_val ?_⟩)
          rw [r0C_val, hsy, h, yv_of_ne hw'', Finset.pair_comm]
        · exact absurd h.symm hyx
        · have hseg := K.isSeg_bpt σ'' (by simpa using hw'') k''
          obtain ⟨e3, he3⟩ := hseg
          rw [← h, ← hsy] at he3
          rcases seg_case he he3 hw hnb with h' | h'
          · exact Or.inl h'
          · exact Or.inr (Or.inl h')
      · rcases hy with rfl | rfl | rfl
        · exact (hnb (IB.col σ'' k'' (F_of_over_rv (j := k'') hov (by rw [hsy]; simp)) hw'' hk'') (congrArg Sum.inl
            (cell_eq_of_val (by rw [colC_val, hsy, h, Finset.pair_comm])))).elim
        · have hseg := K.isSeg_bpt σ'' (by simpa using hw'') k''
          obtain ⟨e3, he3⟩ := hseg
          rw [← h, Finset.pair_comm, ← hsy] at he3
          rcases seg_case he he3 hw hnb with h' | h'
          · exact Or.inl h'
          · exact Or.inr (Or.inl h')
        · exact absurd h.symm hyx

variable (S) in
/-- **The stage C incidences.** -/
theorem stageC_coeff (c : K.NA 3) (hc : c ∈ Y2K S 3) (i : IC S) (hci : c ≠ i.a)
    (hne : K.nd2 c i.b ≠ 0) : ∃ j : IC S, c = j.a ∧ j.rank < i.rank := by
  rcases c with s | e''
  · obtain ⟨hov, hnb⟩ := mem_Y2K_3 hc
    rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩
    · -- the center
      have hw : (ctr σ : K.TV) ∈ s.1.1 := mem_of_nd2_ne hne
      rcases K.edge_cases s.1.2 s.2 with ⟨e'', hs⟩ | ⟨σ'', k'', hk'', t, ht, hst⟩
      · have := K.not_mem_edgeGen_of_key hs hw; simp [key] at this
      · obtain ⟨rfl, hT⟩ := K.eq_of_ctr_mem (σ' := σ) ht (hst hw)
        rw [hT] at hst
        obtain ⟨y, hyx, hy, hsy⟩ := pair_sub_triple hst s.2 hw
        rcases hy with rfl | rfl | rfl
        · exact absurd rfl hyx
        · by_cases hk0 : k'' = 0
          · subst hk0
            exact absurd (congrArg Sum.inl (cell_eq_of_val (by rw [hsy, spokeC_val]))) hci
          · exact (hnb (IB.fan σ'' k'' hσ (by omega) hk'')
              (congrArg Sum.inl (cell_eq_of_val (by rw [spokeC_val, hsy])))).elim
        · have hj := Nat.mod_lt (k'' + 1) (nr_pos σ'')
          have hsj : s.1.1 = {ctr σ'', K.rv σ'' ((k'' + 1) % K.nr σ'')} := by rw [hsy, K.rv_mod]
          by_cases hj0 : (k'' + 1) % K.nr σ'' = 0
          · rw [hj0] at hsj
            exact absurd (congrArg Sum.inl (cell_eq_of_val (by rw [hsj, spokeC_val]))) hci
          · exact (hnb (IB.fan σ'' _ hσ (by omega) hj)
              (congrArg Sum.inl (cell_eq_of_val (by rw [spokeC_val, hsj])))).elim
    · -- a ring vertex
      have hw : K.rv σ k ∈ s.1.1 := mem_of_nd2_ne hne
      rcases K.edge_cases s.1.2 s.2 with ⟨e'', hs⟩ | ⟨σ'', k'', hk'', t, ht, hst⟩
      · have := K.not_mem_edgeGen_of_key hs hw; rw [key_rv] at this; omega
      · have hσσ := K.eq_of_rv_mem (σ := σ) (k := k) ht (hst hw)
        subst hσσ
        have hring : ∀ j, j < K.nr σ'' → s.1.1 = {K.rv σ'' j, K.rv σ'' (j + 1)} → False :=
          fun j hj h => hnb (IB.rg σ'' j hσ hj) (congrArg Sum.inl (cell_eq_of_val (by rw [ringC_val, h])))
        have hcol : ∀ (hw' : (K.walk σ'').length ≠ 0) j, j < K.nr σ'' →
            s.1.1 = {K.rv σ'' j, K.bpt σ'' (j + 1)} → False :=
          fun hw' j hj h => hnb (IB.col σ'' j hσ hw' hj)
            (congrArg Sum.inl (cell_eq_of_val (by rw [colC_val, h])))
        have hself : s.1.1 = {K.rv σ'' k, K.yv σ'' k} → False := fun h =>
          hci (congrArg Sum.inl (cell_eq_of_val (by rw [h, r0C_val])))
        rcases diskGen_cases ht with hT | hT | ⟨hw'', hT⟩ <;> rw [hT] at hst
        · obtain ⟨y, hyx, hy, hsy⟩ := pair_sub_triple hst s.2 hw
          rcases hy with rfl | rfl | rfl
          · by_cases hk0 : k = 0
            · subst hk0
              exact ⟨IC.c σ'' hσ, congrArg Sum.inl (cell_eq_of_val (by
                rw [hsy, spokeC_val, Finset.pair_comm])), by simp [IC.rank]⟩
            · exact (hnb (IB.fan σ'' k hσ (by omega) hk)
                (congrArg Sum.inl (cell_eq_of_val (by rw [spokeC_val, hsy, Finset.pair_comm])))).elim
          · rcases mem_fan_of_rv (hst hw) with h | h
            · exact absurd h.symm hyx
            · exact (hring k'' hk'' (by rw [hsy, h, Finset.pair_comm])).elim
          · rcases mem_fan_of_rv (hst hw) with h | h
            · exact (hring k'' hk'' (by rw [hsy, h])).elim
            · exact absurd h.symm hyx
        · obtain ⟨y, hyx, hy, hsy⟩ := pair_sub_triple hst s.2 hw
          rcases hy with rfl | rfl | rfl
          · rcases mem_tri2_of_rv (hst hw) with h | h
            · exact absurd h.symm hyx
            · exact (hring k'' hk'' (by rw [hsy, h, Finset.pair_comm])).elim
          · rcases mem_tri2_of_rv (hst hw) with h | h
            · exact (hring k'' hk'' (by rw [hsy, h])).elim
            · exact absurd h.symm hyx
          · by_cases hw0 : (K.walk σ'').length = 0
            · exact (hself (by rw [hsy, xv_of_eq hw0, yv_of_eq hw0])).elim
            · rcases mem_tri2_of_rv (hst hw) with h | h
              · obtain ⟨-, rfl⟩ := rv_eq_rv_lt hk hk'' h
                exact (hcol hw0 k hk (by rw [hsy, xv_of_ne hw0])).elim
              · obtain ⟨-, hkk⟩ := rv_eq_rv_succ hk h
                exact (hself (by rw [hsy, xv_of_ne hw0, yv_of_ne hw0, ← K.bpt_mod σ'' hw0 (k'' + 1),
                  ← hkk])).elim
        · obtain ⟨-, rfl⟩ := rv_eq_rv_lt hk hk'' (rv_mem_tri3 hk'' (hst hw))
          obtain ⟨y, hyx, hy, hsy⟩ := pair_sub_triple hst s.2 hw
          rcases hy with rfl | rfl | rfl
          · exact absurd rfl hyx
          · exact (hself (by rw [hsy, yv_of_ne hw''])).elim
          · exact (hcol hw'' k hk hsy).elim
    · -- the first edge point
      have hw : (ep e 0 : K.TV) ∈ s.1.1 := mem_of_nd2_ne hne
      rcases epair_case he hov hw hnb with ⟨-, h⟩ | ⟨h, -⟩ | ⟨σ'', j, hσ'', hj, h⟩
      · exact absurd (congrArg Sum.inl h) hci
      · exact absurd h (by decide)
      · exact ⟨IC.r σ'' j hσ'' hj, congrArg Sum.inl h, by simp [IC.rank]⟩
    · -- the second edge point
      have hw : (ep e 1 : K.TV) ∈ s.1.1 := mem_of_nd2_ne hne
      rcases epair_case he hov hw hnb with ⟨h, -⟩ | ⟨-, h⟩ | ⟨σ'', j, hσ'', hj, h⟩
      · exact absurd h (by decide)
      · exact absurd (congrArg Sum.inl h) hci
      · exact ⟨IC.r σ'' j hσ'' hj, congrArg Sum.inl h, by simp [IC.rank]⟩
  · rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩ <;>
      rcases nd2_inr_vc hne with h | h <;> simp [rv] at h

/-! ### Stage C -/

lemma Y2K_2 : Y2K S 2 = YN S 2 := by
  change rem (Y1K S) 3 _ _ 2 = _
  rw [rem_ne (by omega) (by omega)]
  change rem (YN S) 4 _ _ 2 = _
  rw [rem_ne (by omega) (by omega)]

lemma Y2K_3_sub {c : K.NA 3} (hc : c ∈ Y2K S 3) : c ∈ YN S 3 := by
  change c ∈ rem (Y1K S) 3 _ _ 3 at hc
  rw [rem_n] at hc
  have h1 := hc.1
  change c ∈ rem (YN S) 4 _ _ 3 at h1
  rwa [rem_ne (by omega) (by omega)] at h1

lemma rv_not_mem_seg0 (e : K.E) (σ : K.F) (j : ℕ) :
    K.rv σ j ∉ ({v (K.src e), ep e 0} : Finset K.TV) := fun h => by
  rcases mem2 h with h | h
  · exact v_ne_rv _ _ _ h.symm
  · exact ep_ne_rv _ _ _ _ h.symm
lemma rv_not_mem_seg1 (e : K.E) (σ : K.F) (j : ℕ) :
    K.rv σ j ∉ ({ep e 1, v (K.tgt e)} : Finset K.TV) := fun h => by
  rcases mem2 h with h | h
  · exact ep_ne_rv _ _ _ _ h.symm
  · exact v_ne_rv _ _ _ h.symm

/-- The stage C cells are not removed in stage B. -/
lemma IC.a_ne_b (i : IC S) (j : IB S) : j.b ≠ i.a := by
  intro h
  rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩ <;>
  rcases j with ⟨σ', k', hσ', h1', hk'⟩ | ⟨σ', k', hσ', hk'⟩ | ⟨σ', k', hσ', hw', hk'⟩ | ⟨e', he'⟩ <;>
  simp only [IC.a, IB.b, Sum.inl.injEq] at h <;>
  have hv := congrArg (fun c => c.1.1) h <;>
  simp only [spokeC_val, ringC_val, colC_val, midC_val, r0C_val, seg0C_val, seg1C_val] at hv
  · obtain ⟨-, h⟩ := spoke_set_inj hk' (nr_pos σ) hv; omega
  · exact not_mem_of_eq (w := ctr σ) (by simp) hv.symm ctr_not_mem_ring
  · exact not_mem_of_eq (w := ctr σ) (by simp) hv.symm ctr_not_mem_col
  · exact not_mem_of_eq (w := ctr σ) (by simp) hv.symm (ctr_not_mem_mid _)
  · exact not_mem_of_eq (w := ctr σ') (by simp) hv fun h => by
      rcases mem2 h with h | h
      · exact rv_ne_ctr _ _ _ h.symm
      · exact yv_ne_ctr _ _ _ h.symm
  · have r : ∀ j, K.rv σ' j ∈ ({K.rv σ k, K.yv σ k} : Finset K.TV) → K.rv σ' j = K.rv σ k :=
      fun j hj => by
        rcases mem2 hj with hj | hj
        · exact hj
        · exact absurd hj (rv_ne_yv _ _ _ _)
    exact K.rv_ne_rv_succ σ' k' ((r k' (hv ▸ by simp)).trans (r (k' + 1) (hv ▸ by simp)).symm)
  · rcases mem2 (hv ▸ (by simp : K.rv σ' k' ∈ ({K.rv σ' k', K.bpt σ' (k' + 1)} : Finset K.TV)))
      with h0 | h0
    · obtain ⟨rfl, rfl⟩ := rv_eq_rv_lt hk' hk h0
      rcases mem2 (hv ▸ (by simp : K.bpt σ' (k' + 1) ∈ ({K.rv σ' k', K.bpt σ' (k' + 1)} : Finset K.TV)))
        with h1 | h1
      · exact bpt_ne_rv _ _ _ _ h1
      · rw [yv_of_ne hw'] at h1
        exact absurd h1.symm (K.isSeg_bpt σ' (by simpa using hw') k').ne
    · exact absurd h0 (rv_ne_yv _ _ _ _)
  · exact not_mem_of_eq (w := K.rv σ k) (by simp) hv.symm (rv_not_mem_mid _ _)
  · exact not_mem_of_eq (w := K.rv σ' k') (by simp) hv (rv_not_mem_seg0 _ _ _)
  · exact not_mem_of_eq (w := K.rv σ' k') (by simp) hv (rv_not_mem_seg0 _ _ _)
  · exact not_mem_of_eq (w := K.rv σ' k') (by simp) hv (rv_not_mem_seg0 _ _ _)
  · exact not_mem_of_eq (w := v (K.src e)) (by simp) hv.symm (by simp)
  · exact not_mem_of_eq (w := K.rv σ' k') (by simp) hv (rv_not_mem_seg1 _ _ _)
  · exact not_mem_of_eq (w := K.rv σ' k') (by simp) hv (rv_not_mem_seg1 _ _ _)
  · exact not_mem_of_eq (w := K.rv σ' k') (by simp) hv (rv_not_mem_seg1 _ _ _)
  · exact not_mem_of_eq (w := v (K.tgt e)) (by simp) hv.symm (by simp)

lemma IC.a_mem (i : IC S) : i.a ∈ Y2K S 3 := by
  change _ ∈ rem (Y1K S) 3 _ _ 3
  rw [rem_n]
  refine ⟨?_, fun ⟨j, hj⟩ => IC.a_ne_b i j hj⟩
  change _ ∈ rem (YN S) 4 _ _ 3
  rw [rem_ne (by omega) (by omega)]
  rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩
  · show S.Over (spokeC (nr_pos σ)).1.1
    rw [spokeC_val]
    exact (S.over_diskGen hσ (k := 0) (t := {ctr σ, K.rv σ 0, K.rv σ (0 + 1)})
      (by unfold diskGen; split_ifs <;> simp)).mono S (by simp [Finset.insert_subset_iff])
  · show S.Over (r0C hk).1.1
    rw [r0C_val]
    unfold yv; split_ifs with hw
    · exact (S.over_diskGen hσ (k := k) (t := {K.rv σ k, K.rv σ (k + 1), v (K.base σ)})
        (by rw [K.diskGen_of_eq hw]; simp)).mono S (by simp [Finset.insert_subset_iff])
    · exact (S.over_diskGen hσ (k := k) (t := {K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)})
        (by rw [K.diskGen_of_ne hw]; simp)).mono S (by simp [Finset.insert_subset_iff])
  · exact S.over_edgeGen he (by simp [seg0C_val, edgeGen])
  · exact S.over_edgeGen he (by simp [seg1C_val, edgeGen])

lemma IC.b_mem (i : IC S) : i.b ∈ Y2K S 2 := by
  rw [Y2K_2]
  intro w hw
  rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩ <;>
    simp only [IC.b, vc, AbstractSimplicialComplex.RealizationCell.vertex_val,
      Finset.mem_singleton] at hw <;> subst hw <;> first | exact hσ | exact he

variable (S) in
/-- The family after stage C. -/
abbrev Y3K : ∀ n, Set (K.NA n) :=
  rem (Y2K S) 2 (Set.range (IC.b (S := S))) (Set.range (IC.a (S := S)))

variable (S) in
/-- **Stage C.** -/
def stageC : TriCollapse K.nd 2 (Y2K S) (Y3K S) :=
  TriCollapse.ofRem (Y := Y2K S) (n := 2) K.nd (IC S) IC.a IC.b IC.rank 3
    (fun i => by rcases i <;> simp [IC.rank]) IC.a_inj IC.b_inj K.nd_nd IC.a_mem IC.b_mem
    (fun i => by
      rcases i with ⟨σ, hσ⟩ | ⟨σ, k, hσ, hk⟩ | ⟨e, he⟩ | ⟨e, he⟩
      · exact sq_vc _ (by simp [spokeC_val])
      · exact sq_vc _ (by simp [r0C_val])
      · exact sq_vc _ (by simp [seg0C_val])
      · exact sq_vc _ (by simp [seg1C_val]))
    (fun c hc => by
      rw [nd2_single, Y2K_2]; exact nd2_supp S (Y2K_3_sub hc))
    (fun c hc i hci hne => stageC_coeff S c hc i hci (by rwa [nd2_single] at hne))

end CDCompact.Comb.CombComplex
