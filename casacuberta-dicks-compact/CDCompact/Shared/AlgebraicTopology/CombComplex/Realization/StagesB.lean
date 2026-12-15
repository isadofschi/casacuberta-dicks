/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.StagesK

/-!
# Stage B of the collapse of `N` onto `K`

Remove, in order of decreasing height (`IB.ht`; no global bound is needed):
* fan triangles `{c, r_k, r_{k+1}}` (`k ≥ 1`) with spokes `{c, r_k}` (height `nr σ - k + 3`);
* collar triangles `{r_k, r_{k+1}, b_{k+1}}` with ring edges `{r_k, r_{k+1}}` (height `2`);
* collar triangles `{r_k, b_k, b_{k+1}}` with collar edges `{r_k, b_{k+1}}` (height `1`);
* squares `ρ e` with middle segments `{e₀, e₁}` (height `0`).
-/

open Finsupp TauCeti CDCompact.Comb.Realization

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G}

open TV

/-! ### Index arithmetic on the ring -/

lemma succ_mod_of_lt {n k : ℕ} (hk : k < n) : (k + 1) % n = if k + 1 = n then 0 else k + 1 := by
  split_ifs with h
  · rw [h, Nat.mod_self]
  · exact Nat.mod_eq_of_lt (by omega)

/-- Two consecutive ring pairs that meet as sets are equal. -/
lemma ring_pair_eq {σ : K.F} {k k' : ℕ} (hk : k < K.nr σ) (hk' : k' < K.nr σ)
    (h0 : K.rv σ k = K.rv σ k' ∨ K.rv σ k = K.rv σ (k' + 1))
    (h1 : K.rv σ (k + 1) = K.rv σ k' ∨ K.rv σ (k + 1) = K.rv σ (k' + 1)) : k = k' := by
  have h3 := K.three_le_nr σ
  have ek := succ_mod_of_lt hk
  have ek' := succ_mod_of_lt hk'
  rcases h0 with h0 | h0
  · have := K.rv_inj h0; rwa [Nat.mod_eq_of_lt hk, Nat.mod_eq_of_lt hk'] at this
  · have e0 := K.rv_inj h0
    rw [Nat.mod_eq_of_lt hk, ek'] at e0
    rcases h1 with h1 | h1
    · have e1 := K.rv_inj h1
      rw [ek, Nat.mod_eq_of_lt hk'] at e1
      split_ifs at e0 e1 <;> omega
    · have e1 := K.rv_inj h1
      rw [ek, ek'] at e1
      split_ifs at e0 e1 <;> omega

lemma rv_eq_rv_lt {σ σ' : K.F} {k j : ℕ} (hk : k < K.nr σ) (hj : j < K.nr σ')
    (h : K.rv σ k = K.rv σ' j) : σ = σ' ∧ k = j := by
  simp only [rv, ring.injEq] at h
  obtain ⟨rfl, h⟩ := h
  exact ⟨rfl, by rwa [Nat.mod_eq_of_lt hk, Nat.mod_eq_of_lt hj] at h⟩

lemma rv_eq_rv_succ {σ σ' : K.F} {k j : ℕ} (hk : k < K.nr σ) (h : K.rv σ k = K.rv σ' (j + 1)) :
    σ = σ' ∧ k = (j + 1) % K.nr σ := by
  simp only [rv, ring.injEq] at h
  obtain ⟨rfl, h⟩ := h
  exact ⟨rfl, by rwa [Nat.mod_eq_of_lt hk] at h⟩

lemma bpt_mod (σ : K.F) (h : (K.walk σ).length ≠ 0) (j : ℕ) :
    K.bpt σ (j % K.nr σ) = K.bpt σ j := by
  simp [bpt, K.length_bnd_of_ne σ h]

/-! ### Separation of vertex kinds -/

lemma rv_ne_ctr (σ σ' : K.F) (j : ℕ) : K.rv σ j ≠ ctr σ' := by simp [rv]
lemma bpt_ne_rv (σ σ' : K.F) (j j' : ℕ) : K.bpt σ j ≠ K.rv σ' j' :=
  fun h => by have := K.key_fst_bpt_le σ j; rw [h, key_rv] at this; omega
lemma bpt_ne_ctr (σ σ' : K.F) (j : ℕ) : K.bpt σ j ≠ ctr σ' := fun h => by
  have := K.key_fst_bpt_le σ j; rw [h] at this; simp [key] at this
lemma ep_ne_rv (e : K.E) (i : Fin 2) (σ : K.F) (j : ℕ) : (ep e i : K.TV) ≠ K.rv σ j := by simp [rv]
lemma ep_ne_ctr (e : K.E) (i : Fin 2) (σ : K.F) : (ep e i : K.TV) ≠ ctr σ := by simp
lemma v_ne_rv (x : K.V) (σ : K.F) (j : ℕ) : (v x : K.TV) ≠ K.rv σ j := by simp [rv]

/-- A ring vertex of `σ` in a disk triangle of `σ''` forces `σ = σ''`. -/
lemma eq_of_rv_mem {σ σ'' : K.F} {k k'' : ℕ} {t : Finset K.TV} (ht : t ∈ K.diskGen σ'' k'')
    (hw : K.rv σ k ∈ t) : σ'' = σ := K.eq_of_ring_mem ht hw

/-! ### Faces and boundary coefficients -/

lemma boundary_single_apply_sq {m : ℕ} (t : AbstractSimplicialComplex.RealizationCell K.tri (m + 1))
    (s : AbstractSimplicialComplex.RealizationCell K.tri m) (h : s.1.1 ⊆ t.1.1) :
    OrderedSimplicialChain.boundary ℤ m (single t 1) s *
      OrderedSimplicialChain.boundary ℤ m (single t 1) s = 1 := by
  obtain ⟨j, rfl⟩ := (t.exists_face_eq_iff_subset s).mpr h
  rw [OrderedSimplicialChain.boundary_single_one, OrderedSimplicialChain.boundaryCell_apply_face,
    ← pow_add, ← two_mul, pow_mul]
  simp

lemma subset_of_boundary_ne {m : ℕ} {t : AbstractSimplicialComplex.RealizationCell K.tri (m + 1)}
    {s : AbstractSimplicialComplex.RealizationCell K.tri m}
    (h : OrderedSimplicialChain.boundary ℤ m (single t 1) s ≠ 0) : s.1.1 ⊆ t.1.1 := by
  by_contra hs
  rw [OrderedSimplicialChain.boundary_single_one] at h
  exact h (OrderedSimplicialChain.boundaryCell_apply_eq_zero_of_not_subset ℤ t s hs)

lemma nd3_inl_inl (t : AbstractSimplicialComplex.RealizationCell K.tri 2)
    (s : AbstractSimplicialComplex.RealizationCell K.tri 1) :
    K.nd3 (Sum.inl t) (Sum.inl s) = OrderedSimplicialChain.boundary ℤ 1 (single t 1) s :=
  mapDomain_inl_inl _ _

lemma nd3_rho_inl (e : K.E) (s : AbstractSimplicialComplex.RealizationCell K.tri 1) :
    K.nd3 (Sum.inr (Sum.inl e)) (Sum.inl s) = K.phiE e s := by
  classical
  simp only [nd3, Finsupp.sub_apply, mapDomain_inl_inl, single_apply, reduceCtorEq, ↓reduceIte,
    sub_zero]

lemma nd3_sigma_inl (σ : K.F) (s : AbstractSimplicialComplex.RealizationCell K.tri 1) :
    K.nd3 (Sum.inr (Sum.inr σ)) (Sum.inl s) = 0 := mapDomain_inr_inl _ _

/-- A cell in the support of `phiE e` is a segment of `e`. -/
lemma mem_edgeGen_of_phiE {e : K.E} {s : AbstractSimplicialComplex.RealizationCell K.tri 1}
    (h : K.phiE e s ≠ 0) : s.1.1 ∈ K.edgeGen e := by
  have hs := Finsupp.mem_support_iff.mpr h
  unfold phiE at hs
  have h1 := Finsupp.support_add hs
  rw [Finset.mem_union] at h1
  rcases h1 with h1 | h1
  · have h2 := Finsupp.support_add h1
    rw [Finset.mem_union] at h2
    rcases h2 with h2 | h2 <;> rw [support_os1_sub h2] <;> simp [edgeGen]
  · rw [support_os1_sub h1]; simp [edgeGen]

/-- Segments contain no ring vertices. -/
lemma rv_not_mem_edgeGen {e : K.E} {t : Finset K.TV} (ht : t ∈ K.edgeGen e) (σ : K.F) (j : ℕ) :
    K.rv σ j ∉ t := fun h => by
  have := K.not_mem_edgeGen_of_key ht h; rw [key_rv] at this; omega

lemma phiE_mid_sq (e : K.E) (h : ({ep e 0, ep e 1} : Finset K.TV) ∈ K.tri) (hne : (ep e 0 : K.TV) ≠ ep e 1) :
    K.phiE e (cell1 K.tri h hne) * K.phiE e (cell1 K.tri h hne) = 1 := by
  have e1 : os1 K.tri (v (K.src e)) (ep e 0) (cell1 K.tri h hne) = 0 :=
    Finsupp.notMem_support_iff.mp fun hc => by
      have := support_os1_sub hc
      have hm : (ep e 1 : K.TV) ∈ ({v (K.src e), ep e 0} : Finset K.TV) := by
        rw [← this]; simp [cell1]
      simp at hm
  have e3 : os1 K.tri (ep e 1) (v (K.tgt e)) (cell1 K.tri h hne) = 0 :=
    Finsupp.notMem_support_iff.mp fun hc => by
      have := support_os1_sub hc
      have hm : (ep e 0 : K.TV) ∈ ({ep e 1, v (K.tgt e)} : Finset K.TV) := by
        rw [← this]; simp [cell1]
      simp at hm
  unfold phiE
  rw [Finsupp.add_apply, Finsupp.add_apply, e1, e3, zero_add, add_zero, os1_eq h hne,
    single_eq_same]
  unfold sgn; split_ifs <;> norm_num

/-! ### The cells removed in stage B -/

variable (K) in
/-- The third vertex of the collar triangle `{r_k, r_{k+1}, X}`. -/
def xv (σ : K.F) (k : ℕ) : K.TV := if (K.walk σ).length = 0 then v (K.base σ) else K.bpt σ (k + 1)

lemma rv_ne_xv' (σ σ' : K.F) (j k : ℕ) : K.rv σ j ≠ K.xv σ' k := by
  unfold xv; split_ifs
  · exact (v_ne_rv _ _ _).symm
  · exact fun h => bpt_ne_rv _ _ _ _ h.symm

lemma rv_ne_xv (σ : K.F) (j k : ℕ) : K.rv σ j ≠ K.xv σ k := by
  unfold xv; split_ifs
  · exact K.rv_ne_v σ j _
  · exact K.rv_ne_bpt σ j _

lemma xv_ne_ctr (σ σ' : K.F) (k : ℕ) : K.xv σ k ≠ ctr σ' := by
  unfold xv; split_ifs
  · simp
  · exact bpt_ne_ctr _ _ _

lemma fan_mem {σ : K.F} {k : ℕ} (hk : k < K.nr σ) :
    ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) ∈ K.tri :=
  K.diskGen_mem hk (by unfold diskGen; split_ifs <;> simp)

lemma tri2_mem {σ : K.F} {k : ℕ} (hk : k < K.nr σ) :
    ({K.rv σ k, K.rv σ (k + 1), K.xv σ k} : Finset K.TV) ∈ K.tri :=
  K.diskGen_mem hk (by unfold diskGen xv; split_ifs <;> simp)

lemma tri3_mem {σ : K.F} {k : ℕ} (hk : k < K.nr σ) (hw : (K.walk σ).length ≠ 0) :
    ({K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)} : Finset K.TV) ∈ K.tri :=
  K.diskGen_mem hk (by rw [K.diskGen_of_ne hw]; simp)

/-- The fan triangle `{c, r_k, r_{k+1}}`. -/
def fanC {σ : K.F} {k : ℕ} (hk : k < K.nr σ) : AbstractSimplicialComplex.RealizationCell K.tri 2 :=
  cell2 K.tri (fan_mem hk) (K.ctr_ne_rv σ k) (K.ctr_ne_rv σ (k + 1)) (K.rv_ne_rv_succ σ k)
/-- The collar triangle `{r_k, r_{k+1}, X}`. -/
def tri2C {σ : K.F} {k : ℕ} (hk : k < K.nr σ) : AbstractSimplicialComplex.RealizationCell K.tri 2 :=
  cell2 K.tri (tri2_mem hk) (K.rv_ne_rv_succ σ k) (rv_ne_xv σ k k) (rv_ne_xv σ (k + 1) k)
/-- The collar triangle `{r_k, b_k, b_{k+1}}`. -/
def tri3C {σ : K.F} {k : ℕ} (hk : k < K.nr σ) (hw : (K.walk σ).length ≠ 0) :
    AbstractSimplicialComplex.RealizationCell K.tri 2 :=
  cell2 K.tri (tri3_mem hk hw) (K.rv_ne_bpt σ k k) (K.rv_ne_bpt σ k (k + 1))
    (K.isSeg_bpt σ (by simpa using hw) k).ne

/-- The spoke `{c, r_k}`. -/
def spokeC {σ : K.F} {k : ℕ} (hk : k < K.nr σ) : AbstractSimplicialComplex.RealizationCell K.tri 1 :=
  cell1 K.tri (pair_mem_of_triple (fan_mem hk)).2.2 (K.ctr_ne_rv σ k)
/-- The ring edge `{r_k, r_{k+1}}`. -/
def ringC {σ : K.F} {k : ℕ} (hk : k < K.nr σ) : AbstractSimplicialComplex.RealizationCell K.tri 1 :=
  cell1 K.tri (pair_mem_of_triple (fan_mem hk)).1 (K.rv_ne_rv_succ σ k)
/-- The collar edge `{r_k, b_{k+1}}`. -/
def colC {σ : K.F} {k : ℕ} (hk : k < K.nr σ) (hw : (K.walk σ).length ≠ 0) :
    AbstractSimplicialComplex.RealizationCell K.tri 1 :=
  cell1 K.tri (pair_mem_of_triple (tri3_mem hk hw)).2.1 (K.rv_ne_bpt σ k (k + 1))
/-- The middle segment `{e₀, e₁}`. -/
def midC (e : K.E) : AbstractSimplicialComplex.RealizationCell K.tri 1 :=
  cell1 K.tri (K.isSeg_mid e).mem (K.isSeg_mid e).ne

variable (S : K.Coll)

/-- The pairs removed in stage B. -/
inductive IB
  | fan (σ : K.F) (k : ℕ) (hσ : σ ∈ S.F') (h1 : 1 ≤ k) (hk : k < K.nr σ)
  | rg (σ : K.F) (k : ℕ) (hσ : σ ∈ S.F') (hk : k < K.nr σ)
  | col (σ : K.F) (k : ℕ) (hσ : σ ∈ S.F') (hw : (K.walk σ).length ≠ 0) (hk : k < K.nr σ)
  | mid (e : K.E) (he : e ∈ S.E')

variable {S}

/-- The `2`-cell of a pair. -/
def IB.a : IB S → K.NA 4
  | .fan _ _ _ _ hk => Sum.inl (fanC hk)
  | .rg _ _ _ hk => Sum.inl (tri2C hk)
  | .col _ _ _ hw hk => Sum.inl (tri3C hk hw)
  | .mid e _ => Sum.inr (Sum.inl e)

/-- The `1`-cell of a pair. -/
def IB.b : IB S → K.NA 3
  | .fan _ _ _ _ hk => Sum.inl (spokeC hk)
  | .rg _ _ _ hk => Sum.inl (ringC hk)
  | .col _ _ _ hw hk => Sum.inl (colC hk hw)
  | .mid e _ => Sum.inl (midC e)

/-- The height of a pair: pairs are removed in order of decreasing height. -/
def IB.ht : IB S → ℕ
  | .fan σ k _ _ _ => K.nr σ - k + 3
  | .rg .. => 2
  | .col .. => 1
  | .mid .. => 0

/-! ### Injectivity -/

section Inj

variable {σ σ' : K.F} {k k' : ℕ}

lemma mem3 {a b c w : K.TV} (h : w ∈ ({a, b, c} : Finset K.TV)) : w = a ∨ w = b ∨ w = c := by
  simpa using h

lemma mem2 {a b w : K.TV} (h : w ∈ ({a, b} : Finset K.TV)) : w = a ∨ w = b := by
  simpa using h

lemma fan_set_inj (hk : k < K.nr σ) (hk' : k' < K.nr σ')
    (h : ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) =
      {ctr σ', K.rv σ' k', K.rv σ' (k' + 1)}) : σ = σ' ∧ k = k' := by
  have hc := mem3 (h ▸ (by simp : (ctr σ : K.TV) ∈ ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset _)))
  have hσ : σ = σ' := by
    rcases hc with hc | hc | hc
    · simpa using hc
    · exact absurd hc.symm (rv_ne_ctr _ _ _)
    · exact absurd hc.symm (rv_ne_ctr _ _ _)
  subst hσ
  have h0 := mem3 (h ▸ (by simp : K.rv σ k ∈ ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset _)))
  have h1 := mem3 (h ▸ (by simp : K.rv σ (k + 1) ∈ ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset _)))
  refine ⟨rfl, ring_pair_eq hk hk' ?_ ?_⟩
  · rcases h0 with h0 | h0 | h0
    · exact absurd h0 (rv_ne_ctr _ _ _)
    · exact Or.inl h0
    · exact Or.inr h0
  · rcases h1 with h1 | h1 | h1
    · exact absurd h1 (rv_ne_ctr _ _ _)
    · exact Or.inl h1
    · exact Or.inr h1

lemma tri2_set_inj (hk : k < K.nr σ) (hk' : k' < K.nr σ')
    (h : ({K.rv σ k, K.rv σ (k + 1), K.xv σ k} : Finset K.TV) =
      {K.rv σ' k', K.rv σ' (k' + 1), K.xv σ' k'}) : σ = σ' ∧ k = k' := by
  have h0 := mem3 (h ▸ (by simp : K.rv σ k ∈ ({K.rv σ k, K.rv σ (k + 1), K.xv σ k} : Finset _)))
  have h1 := mem3 (h ▸ (by simp : K.rv σ (k + 1) ∈
    ({K.rv σ k, K.rv σ (k + 1), K.xv σ k} : Finset _)))
  have hσ : σ = σ' := by
    rcases h0 with h0 | h0 | h0
    · simpa [rv] using congrArg (fun w => match w with | ring τ _ _ => τ | _ => σ) h0
    · simpa [rv] using congrArg (fun w => match w with | ring τ _ _ => τ | _ => σ) h0
    · exact absurd h0 (rv_ne_xv' _ _ _ _)
  subst hσ
  refine ⟨rfl, ring_pair_eq hk hk' ?_ ?_⟩
  · rcases h0 with h0 | h0 | h0
    · exact Or.inl h0
    · exact Or.inr h0
    · exact absurd h0 (rv_ne_xv' _ _ _ _)
  · rcases h1 with h1 | h1 | h1
    · exact Or.inl h1
    · exact Or.inr h1
    · exact absurd h1 (rv_ne_xv' _ _ _ _)

lemma tri3_set_inj (hk : k < K.nr σ) (hk' : k' < K.nr σ')
    (h : ({K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)} : Finset K.TV) =
      {K.rv σ' k', K.bpt σ' k', K.bpt σ' (k' + 1)}) : σ = σ' ∧ k = k' := by
  have h0 := mem3 (h ▸ (by simp : K.rv σ k ∈ ({K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)} : Finset _)))
  rcases h0 with h0 | h0 | h0
  · exact rv_eq_rv_lt hk hk' h0
  · exact absurd h0.symm (bpt_ne_rv _ _ _ _)
  · exact absurd h0.symm (bpt_ne_rv _ _ _ _)

lemma ctr_not_mem_tri2 : (ctr σ' : K.TV) ∉ ({K.rv σ k, K.rv σ (k + 1), K.xv σ k} : Finset K.TV) :=
  fun h => by
    rcases mem3 h with h | h | h
    · exact rv_ne_ctr _ _ _ h.symm
    · exact rv_ne_ctr _ _ _ h.symm
    · exact xv_ne_ctr _ _ _ h.symm

lemma ctr_not_mem_tri3 : (ctr σ' : K.TV) ∉ ({K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)} : Finset K.TV) :=
  fun h => by
    rcases mem3 h with h | h | h
    · exact rv_ne_ctr _ _ _ h.symm
    · exact bpt_ne_ctr _ _ _ h.symm
    · exact bpt_ne_ctr _ _ _ h.symm

lemma rv_mem_tri3 {j : ℕ} (hk' : k' < K.nr σ')
    (h : K.rv σ j ∈ ({K.rv σ' k', K.bpt σ' k', K.bpt σ' (k' + 1)} : Finset K.TV)) :
    K.rv σ j = K.rv σ' k' := by
  rcases mem3 h with h | h | h
  · exact h
  · exact absurd h.symm (bpt_ne_rv _ _ _ _)
  · exact absurd h.symm (bpt_ne_rv _ _ _ _)

lemma tri2_ne_tri3 (hk' : k' < K.nr σ') :
    ({K.rv σ k, K.rv σ (k + 1), K.xv σ k} : Finset K.TV) ≠
      {K.rv σ' k', K.bpt σ' k', K.bpt σ' (k' + 1)} := fun h => by
  have h0 := rv_mem_tri3 hk' (h ▸ (by simp : K.rv σ k ∈ ({K.rv σ k, K.rv σ (k + 1), K.xv σ k} : Finset _)))
  have h1 := rv_mem_tri3 hk' (h ▸ (by simp : K.rv σ (k + 1) ∈
    ({K.rv σ k, K.rv σ (k + 1), K.xv σ k} : Finset _)))
  exact K.rv_ne_rv_succ σ k (h0.trans h1.symm)

lemma spoke_set_inj (hk : k < K.nr σ) (hk' : k' < K.nr σ')
    (h : ({ctr σ, K.rv σ k} : Finset K.TV) = {ctr σ', K.rv σ' k'}) : σ = σ' ∧ k = k' := by
  have hc := mem2 (h ▸ (by simp : (ctr σ : K.TV) ∈ ({ctr σ, K.rv σ k} : Finset _)))
  have hσ : σ = σ' := by
    rcases hc with hc | hc
    · simpa using hc
    · exact absurd hc.symm (rv_ne_ctr _ _ _)
  subst hσ
  rcases mem2 (h ▸ (by simp : K.rv σ k ∈ ({ctr σ, K.rv σ k} : Finset _))) with h0 | h0
  · exact absurd h0 (rv_ne_ctr _ _ _)
  · exact rv_eq_rv_lt hk hk' h0

lemma ring_set_inj (hk : k < K.nr σ) (hk' : k' < K.nr σ')
    (h : ({K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) = {K.rv σ' k', K.rv σ' (k' + 1)}) :
    σ = σ' ∧ k = k' := by
  have h0 := mem2 (h ▸ (by simp : K.rv σ k ∈ ({K.rv σ k, K.rv σ (k + 1)} : Finset _)))
  have h1 := mem2 (h ▸ (by simp : K.rv σ (k + 1) ∈ ({K.rv σ k, K.rv σ (k + 1)} : Finset _)))
  have hσ : σ = σ' := by
    rcases h0 with h0 | h0 <;>
      simpa [rv] using congrArg (fun w => match w with | ring τ _ _ => τ | _ => σ) h0
  subst hσ
  exact ⟨rfl, ring_pair_eq hk hk' h0 h1⟩

lemma col_set_inj (hk : k < K.nr σ) (hk' : k' < K.nr σ')
    (h : ({K.rv σ k, K.bpt σ (k + 1)} : Finset K.TV) = {K.rv σ' k', K.bpt σ' (k' + 1)}) :
    σ = σ' ∧ k = k' := by
  rcases mem2 (h ▸ (by simp : K.rv σ k ∈ ({K.rv σ k, K.bpt σ (k + 1)} : Finset _))) with h0 | h0
  · exact rv_eq_rv_lt hk hk' h0
  · exact absurd h0.symm (bpt_ne_rv _ _ _ _)

lemma rv_not_mem_mid (e : K.E) (j : ℕ) : K.rv σ j ∉ ({ep e 0, ep e 1} : Finset K.TV) := fun h => by
  rcases mem2 h with h | h <;> exact ep_ne_rv _ _ _ _ h.symm

lemma ctr_not_mem_ring : (ctr σ' : K.TV) ∉ ({K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) := fun h => by
  rcases mem2 h with h | h <;> exact rv_ne_ctr _ _ _ h.symm

lemma ctr_not_mem_col : (ctr σ' : K.TV) ∉ ({K.rv σ k, K.bpt σ (k + 1)} : Finset K.TV) := fun h => by
  rcases mem2 h with h | h
  · exact rv_ne_ctr _ _ _ h.symm
  · exact bpt_ne_ctr _ _ _ h.symm

lemma ctr_not_mem_mid (e : K.E) : (ctr σ' : K.TV) ∉ ({ep e 0, ep e 1} : Finset K.TV) := fun h => by
  rcases mem2 h with h | h <;> simp at h

lemma ring_ne_col (hk' : k' < K.nr σ') :
    ({K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) ≠ {K.rv σ' k', K.bpt σ' (k' + 1)} := fun h => by
  have r : ∀ j, K.rv σ j ∈ ({K.rv σ' k', K.bpt σ' (k' + 1)} : Finset K.TV) →
      K.rv σ j = K.rv σ' k' := fun j hj => by
    rcases mem2 hj with hj | hj
    · exact hj
    · exact absurd hj.symm (bpt_ne_rv _ _ _ _)
  exact K.rv_ne_rv_succ σ k ((r k (h ▸ by simp)).trans (r (k + 1) (h ▸ by simp)).symm)

lemma not_mem_of_eq {s t : Finset K.TV} {w : K.TV} (hw : w ∈ s) (h : s = t) (hn : w ∉ t) : False :=
  hn (h ▸ hw)

end Inj

lemma fanC_val {σ : K.F} {k : ℕ} (hk : k < K.nr σ) :
    (fanC hk).1.1 = {ctr σ, K.rv σ k, K.rv σ (k + 1)} := rfl
lemma tri2C_val {σ : K.F} {k : ℕ} (hk : k < K.nr σ) :
    (tri2C hk).1.1 = {K.rv σ k, K.rv σ (k + 1), K.xv σ k} := rfl
lemma tri3C_val {σ : K.F} {k : ℕ} (hk : k < K.nr σ) (hw : (K.walk σ).length ≠ 0) :
    (tri3C hk hw).1.1 = {K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)} := rfl
lemma spokeC_val {σ : K.F} {k : ℕ} (hk : k < K.nr σ) :
    (spokeC hk).1.1 = {ctr σ, K.rv σ k} := rfl
lemma ringC_val {σ : K.F} {k : ℕ} (hk : k < K.nr σ) :
    (ringC hk).1.1 = {K.rv σ k, K.rv σ (k + 1)} := rfl
lemma colC_val {σ : K.F} {k : ℕ} (hk : k < K.nr σ) (hw : (K.walk σ).length ≠ 0) :
    (colC hk hw).1.1 = {K.rv σ k, K.bpt σ (k + 1)} := rfl
lemma midC_val (e : K.E) : (midC e).1.1 = {ep e 0, ep e 1} := rfl

/-- The pairs' `2`-cells are distinct. -/
theorem IB.a_inj : Function.Injective (IB.a (S := S)) := by
  intro i j h
  rcases i with ⟨σ, k, hσ, h1, hk⟩ | ⟨σ, k, hσ, hk⟩ | ⟨σ, k, hσ, hw, hk⟩ | ⟨e, he⟩ <;>
  rcases j with ⟨σ', k', hσ', h1', hk'⟩ | ⟨σ', k', hσ', hk'⟩ | ⟨σ', k', hσ', hw', hk'⟩ | ⟨e', he'⟩ <;>
  simp only [IB.a, Sum.inl.injEq, Sum.inr.injEq, reduceCtorEq] at h
  · have hv := congrArg (fun c => c.1.1) h; simp only [fanC_val] at hv
    obtain ⟨rfl, rfl⟩ := fan_set_inj hk hk' hv; rfl
  · have hv := congrArg (fun c => c.1.1) h; simp only [fanC_val, tri2C_val] at hv
    exact (not_mem_of_eq (w := ctr σ) (by simp) hv ctr_not_mem_tri2).elim
  · have hv := congrArg (fun c => c.1.1) h; simp only [fanC_val, tri3C_val] at hv
    exact (not_mem_of_eq (w := ctr σ) (by simp) hv ctr_not_mem_tri3).elim
  · have hv := congrArg (fun c => c.1.1) h; simp only [fanC_val, tri2C_val] at hv
    exact (not_mem_of_eq (w := ctr σ') (by simp) hv.symm ctr_not_mem_tri2).elim
  · have hv := congrArg (fun c => c.1.1) h; simp only [tri2C_val] at hv
    obtain ⟨rfl, rfl⟩ := tri2_set_inj hk hk' hv; rfl
  · have hv := congrArg (fun c => c.1.1) h; simp only [tri2C_val, tri3C_val] at hv
    exact absurd hv (tri2_ne_tri3 hk')
  · have hv := congrArg (fun c => c.1.1) h; simp only [fanC_val, tri3C_val] at hv
    exact (not_mem_of_eq (w := ctr σ') (by simp) hv.symm ctr_not_mem_tri3).elim
  · have hv := congrArg (fun c => c.1.1) h; simp only [tri2C_val, tri3C_val] at hv
    exact absurd hv.symm (tri2_ne_tri3 hk)
  · have hv := congrArg (fun c => c.1.1) h; simp only [tri3C_val] at hv
    obtain ⟨rfl, rfl⟩ := tri3_set_inj hk hk' hv; rfl
  · subst h; rfl

/-- The pairs' `1`-cells are distinct. -/
theorem IB.b_inj : Function.Injective (IB.b (S := S)) := by
  intro i j h
  rcases i with ⟨σ, k, hσ, h1, hk⟩ | ⟨σ, k, hσ, hk⟩ | ⟨σ, k, hσ, hw, hk⟩ | ⟨e, he⟩ <;>
  rcases j with ⟨σ', k', hσ', h1', hk'⟩ | ⟨σ', k', hσ', hk'⟩ | ⟨σ', k', hσ', hw', hk'⟩ | ⟨e', he'⟩ <;>
  simp only [IB.b, Sum.inl.injEq] at h <;>
  have hv := congrArg (fun c => c.1.1) h <;>
  simp only [spokeC_val, ringC_val, colC_val, midC_val] at hv
  · obtain ⟨rfl, rfl⟩ := spoke_set_inj hk hk' hv; rfl
  · exact (not_mem_of_eq (w := ctr σ) (by simp) hv ctr_not_mem_ring).elim
  · exact (not_mem_of_eq (w := ctr σ) (by simp) hv ctr_not_mem_col).elim
  · exact (not_mem_of_eq (w := ctr σ) (by simp) hv (ctr_not_mem_mid _)).elim
  · exact (not_mem_of_eq (w := ctr σ') (by simp) hv.symm ctr_not_mem_ring).elim
  · obtain ⟨rfl, rfl⟩ := ring_set_inj hk hk' hv; rfl
  · exact absurd hv (ring_ne_col hk')
  · exact (not_mem_of_eq (w := K.rv σ k) (by simp) hv (rv_not_mem_mid _ k)).elim
  · exact (not_mem_of_eq (w := ctr σ') (by simp) hv.symm ctr_not_mem_col).elim
  · exact absurd hv.symm (ring_ne_col hk)
  · obtain ⟨rfl, rfl⟩ := col_set_inj hk hk' hv; rfl
  · exact (not_mem_of_eq (w := K.rv σ k) (by simp) hv (rv_not_mem_mid _ k)).elim
  · exact (not_mem_of_eq (w := ctr σ') (by simp) hv.symm (ctr_not_mem_mid _)).elim
  · exact (not_mem_of_eq (w := K.rv σ' k') (by simp) hv.symm (rv_not_mem_mid _ k')).elim
  · exact (not_mem_of_eq (w := K.rv σ' k') (by simp) hv.symm (rv_not_mem_mid _ k')).elim
  · have h0 := mem2 (hv ▸ (by simp : (ep e 0 : K.TV) ∈ ({ep e 0, ep e 1} : Finset _)))
    rcases h0 with h0 | h0
    · simp only [ep.injEq] at h0; obtain ⟨rfl, -⟩ := h0; rfl
    · simp at h0

/-! ### The stage B case analysis -/

lemma diskGen_cases {σ : K.F} {k : ℕ} {t : Finset K.TV} (ht : t ∈ K.diskGen σ k) :
    t = {ctr σ, K.rv σ k, K.rv σ (k + 1)} ∨ t = {K.rv σ k, K.rv σ (k + 1), K.xv σ k} ∨
      ((K.walk σ).length ≠ 0 ∧ t = {K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)}) := by
  unfold diskGen at ht
  split_ifs at ht with hw <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at ht
  · rcases ht with rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl (by simp [xv, hw]))
  · rcases ht with rfl | rfl | rfl
    · exact Or.inl rfl
    · exact Or.inr (Or.inl (by simp [xv, hw]))
    · exact Or.inr (Or.inr ⟨hw, rfl⟩)

lemma cell_eq_of_val {m : ℕ} {c d : AbstractSimplicialComplex.RealizationCell K.tri m}
    (h : c.1.1 = d.1.1) : c = d := AbstractSimplicialComplex.RealizationCell.ext h

lemma t0_eq_fanC (σ : K.F) (h : 0 < K.nr σ) : t0 σ = fanC h := cell_eq_of_val rfl

lemma xv_of_ne {σ : K.F} (hw : (K.walk σ).length ≠ 0) (k : ℕ) : K.xv σ k = K.bpt σ (k + 1) := by
  simp [xv, hw]

lemma ep_not_mem_fan (e : K.E) (i : Fin 2) (σ : K.F) (k : ℕ) :
    (ep e i : K.TV) ∉ ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) := fun h => by
  rcases mem3 h with h | h | h
  · simp at h
  · exact ep_ne_rv _ _ _ _ h
  · exact ep_ne_rv _ _ _ _ h

lemma bpt_not_mem_fan (σ' σ : K.F) (j k : ℕ) :
    K.bpt σ' j ∉ ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) := fun h => by
  rcases mem3 h with h | h | h
  · exact bpt_ne_ctr _ _ _ h
  · exact bpt_ne_rv _ _ _ _ h
  · exact bpt_ne_rv _ _ _ _ h

lemma mem_tri2_of_rv {σ σ' : K.F} {j k : ℕ}
    (h : K.rv σ j ∈ ({K.rv σ' k, K.rv σ' (k + 1), K.xv σ' k} : Finset K.TV)) :
    K.rv σ j = K.rv σ' k ∨ K.rv σ j = K.rv σ' (k + 1) := by
  rcases mem3 h with h | h | h
  · exact Or.inl h
  · exact Or.inr h
  · exact absurd h (rv_ne_xv' _ _ _ _)

lemma mem_fan_of_rv {σ σ' : K.F} {j k : ℕ}
    (h : K.rv σ j ∈ ({ctr σ', K.rv σ' k, K.rv σ' (k + 1)} : Finset K.TV)) :
    K.rv σ j = K.rv σ' k ∨ K.rv σ j = K.rv σ' (k + 1) := by
  rcases mem3 h with h | h | h
  · exact absurd h (rv_ne_ctr _ _ _)
  · exact Or.inl h
  · exact Or.inr h

lemma mem_Y1K_4 {t : AbstractSimplicialComplex.RealizationCell K.tri 2}
    (hc : (Sum.inl t : K.NA 4) ∈ Y1K S 4) :
    S.Over t.1.1 ∧ ∀ σ ∈ S.F', t ≠ t0 σ := by
  change _ ∈ rem (YN S) 4 _ _ 4 at hc
  rw [rem_n] at hc
  refine ⟨hc.1, fun σ hσ h => hc.2 ⟨⟨σ, hσ⟩, by rw [h]⟩⟩

lemma F_of_over_rv {σ : K.F} {j : ℕ} {T : Finset K.TV} (hT : S.Over T) (h : K.rv σ j ∈ T) :
    σ ∈ S.F' := hT _ h

lemma eq_of_ep_mem_edgeGen {e e'' : K.E} {i : Fin 2} {t : Finset K.TV} (ht : t ∈ K.edgeGen e'')
    (hw : (ep e i : K.TV) ∈ t) : e = e'' := by
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl <;> simp at hw <;> first | exact hw.1 | (rcases hw with hw | hw <;> exact hw.1)

lemma subset_of_nd3_ne {t : AbstractSimplicialComplex.RealizationCell K.tri 2}
    {s : AbstractSimplicialComplex.RealizationCell K.tri 1}
    (h : K.nd3 (Sum.inl t) (Sum.inl s) ≠ 0) : s.1.1 ⊆ t.1.1 :=
  subset_of_boundary_ne (by rwa [nd3_inl_inl] at h)

lemma edgeGen_of_nd3_rho_ne {e : K.E} {s : AbstractSimplicialComplex.RealizationCell K.tri 1}
    (h : K.nd3 (Sum.inr (Sum.inl e)) (Sum.inl s) ≠ 0) : s.1.1 ∈ K.edgeGen e :=
  K.mem_edgeGen_of_phiE (by rwa [nd3_rho_inl] at h)

lemma nd3_sigma_inl' {σ : K.F} {s : AbstractSimplicialComplex.RealizationCell K.tri 1}
    (h : K.nd3 (Sum.inr (Sum.inr σ)) (Sum.inl s) ≠ 0) : False := h (nd3_sigma_inl σ s)

variable (S) in
/-- **The stage B incidences.** -/
theorem stageB_coeff (c : K.NA 4) (hc : c ∈ Y1K S 4)
    (i : IB S) (hci : c ≠ i.a) (hne : K.nd3 c i.b ≠ 0) :
    ∃ j : IB S, c = j.a ∧ i.ht < j.ht := by
  rcases c with t | e'' | σ''
  · obtain ⟨hov, hnt0⟩ := mem_Y1K_4 hc
    obtain ⟨σ'', k'', hk'', ht⟩ := K.exists_diskGen_of_card_three t.1.2 t.2
    rcases i with ⟨σ, k, hσ, h1, hk⟩ | ⟨σ, k, hσ, hk⟩ | ⟨σ, k, hσ, hw, hk⟩ | ⟨e, he⟩ <;>
      skip <;>
      have hsub := subset_of_nd3_ne hne
    · -- fan
      rw [spokeC_val] at hsub
      obtain ⟨rfl, hT⟩ := K.eq_of_ctr_mem (σ' := σ) ht (hsub (by simp))
      rcases mem_fan_of_rv (hT ▸ hsub (by simp : K.rv σ'' k ∈ ({ctr σ'', K.rv σ'' k} : Finset _)))
        with h0 | h0
      · obtain ⟨-, rfl⟩ := rv_eq_rv_lt hk hk'' h0
        exact absurd (congrArg Sum.inl (cell_eq_of_val hT)) hci
      · obtain ⟨-, hkk⟩ := rv_eq_rv_succ hk h0
        rw [succ_mod_of_lt hk''] at hkk
        by_cases hk0 : k'' = 0
        · subst hk0
          exact absurd (cell_eq_of_val hT) (hnt0 σ'' hσ)
        · refine ⟨IB.fan σ'' k'' hσ (by omega) hk'', congrArg Sum.inl (cell_eq_of_val hT), ?_⟩
          simp only [IB.ht]; split_ifs at hkk <;> omega
    · -- ring edge
      rw [ringC_val] at hsub
      have hσ'' := K.eq_of_rv_mem (σ := σ) (k := k) ht (hsub (by simp))
      subst hσ''
      have hm0 : K.rv σ'' k ∈ t.1.1 := hsub (by simp)
      have hm1 : K.rv σ'' (k + 1) ∈ t.1.1 := hsub (by simp)
      rcases diskGen_cases ht with hT | hT | ⟨hw'', hT⟩ <;> rw [hT] at hm0 hm1
      · have hkk := ring_pair_eq hk hk'' (mem_fan_of_rv hm0) (mem_fan_of_rv hm1)
        subst hkk
        by_cases hk0 : k = 0
        · subst hk0; exact absurd (cell_eq_of_val hT) (hnt0 σ'' hσ)
        · exact ⟨IB.fan σ'' k hσ (by omega) hk, congrArg Sum.inl (cell_eq_of_val hT),
            by simp only [IB.ht]; omega⟩
      · have hkk := ring_pair_eq hk hk'' (mem_tri2_of_rv hm0) (mem_tri2_of_rv hm1)
        subst hkk
        exact absurd (congrArg Sum.inl (cell_eq_of_val hT)) hci
      · exact absurd ((rv_mem_tri3 hk'' hm0).trans (rv_mem_tri3 hk'' hm1).symm)
          (K.rv_ne_rv_succ σ'' k)
    · -- collar edge
      rw [colC_val] at hsub
      have hσ'' := K.eq_of_rv_mem (σ := σ) (k := k) ht (hsub (by simp))
      subst hσ''
      have hm0 : K.rv σ'' k ∈ t.1.1 := hsub (by simp)
      have hm1 : K.bpt σ'' (k + 1) ∈ t.1.1 := hsub (by simp)
      rcases diskGen_cases ht with hT | hT | ⟨hw'', hT⟩ <;> rw [hT] at hm0 hm1
      · exact absurd hm1 (bpt_not_mem_fan _ _ _ _)
      · rw [xv_of_ne hw] at hT hm0 hm1
        rcases mem3 hm1 with h | h | h
        · exact absurd h (bpt_ne_rv _ _ _ _)
        · exact absurd h (bpt_ne_rv _ _ _ _)
        · rcases mem3 hm0 with h0 | h0 | h0
          · obtain ⟨-, rfl⟩ := rv_eq_rv_lt hk hk'' h0
            refine ⟨IB.rg σ'' k hσ hk, congrArg Sum.inl (cell_eq_of_val ?_), by simp [IB.ht]⟩
            rw [hT, tri2C_val, xv_of_ne hw]
          · obtain ⟨-, hkk⟩ := rv_eq_rv_succ hk h0
            rw [← K.bpt_mod σ'' hw (k'' + 1), ← hkk] at h
            exact absurd h.symm (K.isSeg_bpt σ'' (by simpa using hw) k).ne
          · exact absurd h0 (fun h => bpt_ne_rv _ _ _ _ h.symm)
      · obtain ⟨-, rfl⟩ := rv_eq_rv_lt hk hk'' (rv_mem_tri3 hk'' hm0)
        exact absurd (congrArg Sum.inl (cell_eq_of_val hT)) hci
    · -- middle segment
      rw [midC_val] at hsub
      have hm0 : (ep e 0 : K.TV) ∈ t.1.1 := hsub (by simp)
      have hm1 : (ep e 1 : K.TV) ∈ t.1.1 := hsub (by simp)
      rcases diskGen_cases ht with hT | hT | ⟨hw'', hT⟩ <;> rw [hT] at hm0 hm1
      · exact absurd hm0 (ep_not_mem_fan _ _ _ _)
      · rcases mem3 hm0 with h0 | h0 | h0
        · exact absurd h0 (ep_ne_rv _ _ _ _)
        · exact absurd h0 (ep_ne_rv _ _ _ _)
        · rcases mem3 hm1 with h1 | h1 | h1
          · exact absurd h1 (ep_ne_rv _ _ _ _)
          · exact absurd h1 (ep_ne_rv _ _ _ _)
          · have := h0.trans h1.symm; simp at this
      · have hσ'' : σ'' ∈ S.F' := F_of_over_rv (j := k'') hov (by rw [hT]; simp)
        exact ⟨IB.col σ'' k'' hσ'' hw'' hk'', congrArg Sum.inl (cell_eq_of_val hT),
          by simp [IB.ht]⟩
  · rcases i with ⟨σ, k, hσ, h1, hk⟩ | ⟨σ, k, hσ, hk⟩ | ⟨σ, k, hσ, hw, hk⟩ | ⟨e, he⟩ <;>
      skip <;>
      have hs := edgeGen_of_nd3_rho_ne hne
    · exact absurd ((spokeC_val hk) ▸ hs) fun h =>
        K.rv_not_mem_edgeGen h σ k (by simp)
    · exact absurd ((ringC_val hk) ▸ hs) fun h =>
        K.rv_not_mem_edgeGen h σ k (by simp)
    · exact absurd ((colC_val hk hw) ▸ hs) fun h =>
        K.rv_not_mem_edgeGen h σ k (by simp)
    · have he := K.eq_of_ep_mem_edgeGen hs (by rw [midC_val]; simp : (ep e 0 : K.TV) ∈ (midC e).1.1)
      subst he; exact absurd rfl hci
  · rcases i with ⟨σ, k, hσ, h1, hk⟩ | ⟨σ, k, hσ, hk⟩ | ⟨σ, k, hσ, hw, hk⟩ | ⟨e, he⟩ <;>
      exact (nd3_sigma_inl' hne).elim

/-! ### Stage B -/

lemma sq_inl (t : AbstractSimplicialComplex.RealizationCell K.tri 2)
    (s : AbstractSimplicialComplex.RealizationCell K.tri 1) (h : s.1.1 ⊆ t.1.1) :
    K.nd 3 (single (Sum.inl t) 1) (Sum.inl s) * K.nd 3 (single (Sum.inl t) 1) (Sum.inl s) = 1 := by
  rw [nd3_single, nd3_inl_inl]; exact boundary_single_apply_sq t s h

lemma sq_mid (e : K.E) :
    K.nd 3 (single (Sum.inr (Sum.inl e)) 1) (Sum.inl (midC e)) *
      K.nd 3 (single (Sum.inr (Sum.inl e)) 1) (Sum.inl (midC e)) = 1 := by
  rw [nd3_single, nd3_rho_inl]; exact phiE_mid_sq e _ _

lemma IB.a_mem (i : IB S) : i.a ∈ Y1K S 4 := by
  change _ ∈ rem (YN S) 4 _ _ 4
  rw [rem_n]
  rcases i with ⟨σ, k, hσ, h1, hk⟩ | ⟨σ, k, hσ, hk⟩ | ⟨σ, k, hσ, hw, hk⟩ | ⟨e, he⟩
  · refine ⟨?_, ?_⟩
    · show S.Over (fanC hk).1.1
      rw [fanC_val]; exact S.over_diskGen hσ (k := k) (by unfold diskGen; split_ifs <;> simp)
    rintro ⟨⟨σ', hσ'⟩, h⟩
    have hv := congrArg (fun c : K.NA 4 => match c with | Sum.inl c => c.1.1 | _ => ∅) h
    simp only [t0_val, IB.a, fanC_val] at hv
    have := fan_set_inj (k := 0) (by have := K.three_le_nr σ'; omega) hk hv
    omega
  · refine ⟨?_, ?_⟩
    · show S.Over (tri2C hk).1.1
      rw [tri2C_val]; exact S.over_diskGen hσ (k := k) (by unfold diskGen xv; split_ifs <;> simp)
    rintro ⟨⟨σ', hσ'⟩, h⟩
    have hv := congrArg (fun c : K.NA 4 => match c with | Sum.inl c => c.1.1 | _ => ∅) h
    simp only [t0_val, IB.a, tri2C_val] at hv
    exact ctr_not_mem_tri2 (σ' := σ')
      (hv ▸ (by simp : (ctr σ' : K.TV) ∈ ({ctr σ', K.rv σ' 0, K.rv σ' (0 + 1)} : Finset K.TV)))
  · refine ⟨?_, ?_⟩
    · show S.Over (tri3C hk hw).1.1
      rw [tri3C_val]; exact S.over_diskGen hσ (k := k) (by rw [K.diskGen_of_ne hw]; simp)
    rintro ⟨⟨σ', hσ'⟩, h⟩
    have hv := congrArg (fun c : K.NA 4 => match c with | Sum.inl c => c.1.1 | _ => ∅) h
    simp only [t0_val, IB.a, tri3C_val] at hv
    exact ctr_not_mem_tri3 (σ' := σ')
      (hv ▸ (by simp : (ctr σ' : K.TV) ∈ ({ctr σ', K.rv σ' 0, K.rv σ' (0 + 1)} : Finset K.TV)))
  · exact ⟨he, by rintro ⟨_, h⟩; simp [IB.a] at h⟩

lemma IB.b_mem (i : IB S) : i.b ∈ Y1K S 3 := by
  change _ ∈ rem (YN S) 4 _ _ 3
  rw [rem_ne (by omega) (by omega)]
  rcases i with ⟨σ, k, hσ, h1, hk⟩ | ⟨σ, k, hσ, hk⟩ | ⟨σ, k, hσ, hw, hk⟩ | ⟨e, he⟩
  · exact (S.over_diskGen hσ (k := k) (t := {ctr σ, K.rv σ k, K.rv σ (k + 1)})
      (by unfold diskGen; split_ifs <;> simp)).mono S (by simp [spokeC_val])
  · exact (S.over_diskGen hσ (k := k) (t := {ctr σ, K.rv σ k, K.rv σ (k + 1)})
      (by unfold diskGen; split_ifs <;> simp)).mono S (by
        intro w hw; simp only [ringC_val, Finset.mem_insert, Finset.mem_singleton] at hw
        rcases hw with rfl | rfl <;> simp)
  · exact (S.over_diskGen hσ (k := k) (t := {K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)})
      (by rw [K.diskGen_of_ne hw]; simp)).mono S (by
        intro w hw; simp only [colC_val, Finset.mem_insert, Finset.mem_singleton] at hw
        rcases hw with rfl | rfl <;> simp)
  · exact S.over_edgeGen he (by simp [midC_val, edgeGen])

variable (S) in
/-- The family after stage B. -/
abbrev Y2K : ∀ n, Set (K.NA n) :=
  rem (Y1K S) 3 (Set.range (IB.b (S := S))) (Set.range (IB.a (S := S)))

variable (S) in
/-- **Stage B.** -/
def stageB : TriCollapse K.nd 3 (Y1K S) (Y2K S) :=
  TriCollapse.ofRemHt (Y := Y1K S) (n := 3) K.nd (IB S) IB.a IB.b IB.ht IB.a_inj IB.b_inj K.nd_nd
    IB.a_mem IB.b_mem
    (fun i => by
      rcases i with ⟨σ, k, hσ, h1, hk⟩ | ⟨σ, k, hσ, hk⟩ | ⟨σ, k, hσ, hw, hk⟩ | ⟨e, he⟩
      · exact sq_inl _ _ (by simp [spokeC_val, fanC_val, Finset.insert_subset_iff])
      · exact sq_inl _ _ (by simp [ringC_val, tri2C_val, Finset.insert_subset_iff])
      · exact sq_inl _ _ (by simp [colC_val, tri3C_val, Finset.insert_subset_iff])
      · exact sq_mid e)
    (fun c hc => by
      rw [nd3_single]
      have hc' : c ∈ YN S 4 := by
        change c ∈ rem (YN S) 4 _ _ 4 at hc; rw [rem_n] at hc; exact hc.1
      have := nd3_supp S hc'
      change K.nd3 c ∈ supported ℤ ℤ (rem (YN S) 4 _ _ 3)
      rwa [rem_ne (by omega) (by omega)])
    (fun c hc i hci hne => stageB_coeff S c hc i hci (by rwa [nd3_single] at hne))


end CDCompact.Comb.CombComplex
