/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Big
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Classify

/-!
# Collapsing `N` onto `K.tri`

For a closed sub-collection `S` of cells of `K` (vertices, edges and 2-cells closed under
endpoints, walks and base points), `YN S` is the family of cells of `N` over `S`.
* `exactOn_YN_iff_tri`: `N` over `S` is exact iff `K.tri` over `S` is (collapse `(τ σ, σ')`, then
  `(ρ e, e)`).
-/

open Finsupp TauCeti CDCompact.Comb.Realization

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] (K : CombComplex G)

open TV

/-- A closed sub-collection of the cells of `K`. -/
structure Coll where
  V' : Set K.V
  E' : Set K.E
  F' : Set K.F
  src_mem : ∀ e ∈ E', K.src e ∈ V'
  tgt_mem : ∀ e ∈ E', K.tgt e ∈ V'
  walk_mem : ∀ σ ∈ F', ∀ p ∈ K.walk σ, p.1 ∈ E'
  base_mem : ∀ σ ∈ F', K.base σ ∈ V'

variable {K} (S : K.Coll)

namespace Coll

/-- The vertices of `K.tri` over `S`. -/
def W : K.TV → Prop
  | v x => x ∈ S.V'
  | ep e _ => e ∈ S.E'
  | ring σ _ _ => σ ∈ S.F'
  | ctr σ => σ ∈ S.F'

/-- A simplex over `S`. -/
def Over (s : Finset K.TV) : Prop := ∀ w ∈ s, S.W w

lemma W_bpt {σ : K.F} (hσ : σ ∈ S.F') (k : ℕ) : S.W (K.bpt σ k) := by
  simp only [bpt, List.getD_eq_getElem?_getD]
  cases h : (K.bnd σ)[k % (K.bnd σ).length]? with
  | none => exact S.base_mem σ hσ
  | some w =>
    have hw := List.mem_of_getElem? h
    simp only [bnd, List.mem_flatMap] at hw
    obtain ⟨p, hp, hwp⟩ := hw
    have he := S.walk_mem σ hσ p hp
    unfold stepPts at hwp
    split_ifs at hwp <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at hwp <;>
      rcases hwp with rfl | rfl | rfl <;>
      first | exact he | exact S.src_mem _ he | exact S.tgt_mem _ he

lemma over_diskGen {σ : K.F} (hσ : σ ∈ S.F') {k : ℕ} {t : Finset K.TV}
    (ht : t ∈ K.diskGen σ k) : S.Over t := by
  intro w hw
  unfold diskGen at ht
  split_ifs at ht <;> simp only [List.mem_cons, List.not_mem_nil, or_false] at ht <;>
    rcases ht with rfl | rfl | rfl <;> simp only [Finset.mem_insert, Finset.mem_singleton] at hw <;>
    rcases hw with rfl | rfl | rfl <;>
    first | exact hσ | exact S.W_bpt hσ _ | exact S.base_mem σ hσ

lemma over_edgeGen {e : K.E} (he : e ∈ S.E') {t : Finset K.TV} (ht : t ∈ K.edgeGen e) :
    S.Over t := by
  intro w hw
  simp only [edgeGen, List.mem_cons, List.not_mem_nil, or_false] at ht
  rcases ht with rfl | rfl | rfl <;> simp only [Finset.mem_insert, Finset.mem_singleton] at hw <;>
    rcases hw with rfl | rfl <;> first | exact he | exact S.src_mem _ he | exact S.tgt_mem _ he

lemma Over.mono {s t : Finset K.TV} (h : S.Over t) (hst : s ⊆ t) : S.Over s :=
  fun w hw => h w (hst hw)

end Coll

/-! ### The family of `N` over `S` -/

/-- The cells of `N` over `S`. -/
def YN : ∀ n, Set (K.NA n)
  | 0 => ∅
  | 1 => Set.univ
  | 2 => {c | S.Over c.1.1}
  | 3 => {x | match x with
      | Sum.inl c => S.Over c.1.1
      | Sum.inr e => e ∈ S.E'}
  | 4 => {x | match x with
      | Sum.inl t => S.Over t.1.1
      | Sum.inr (Sum.inl e) => e ∈ S.E'
      | Sum.inr (Sum.inr σ) => σ ∈ S.F'}
  | 5 => S.F'
  | _ + 6 => ∅

/-! ### Supports -/

lemma support_os1_sub {x y : K.TV} {c : AbstractSimplicialComplex.RealizationCell K.tri 1}
    (hc : c ∈ (os1 K.tri x y).support) : c.1.1 = {x, y} := by
  unfold os1 at hc
  split_ifs at hc with h
  · have := Finsupp.support_single_subset hc
    rw [Finset.mem_singleton] at this; subst this; rfl
  · simp at hc

lemma support_os2_sub {x y z : K.TV} {c : AbstractSimplicialComplex.RealizationCell K.tri 2}
    (hc : c ∈ (os2 K.tri x y z).support) : c.1.1 = {x, y, z} := by
  unfold os2 at hc
  split_ifs at hc with h
  · have := Finsupp.support_single_subset hc
    rw [Finset.mem_singleton] at this; subst this; rfl
  · simp at hc

lemma over_of_mem_support_disk {σ : K.F} (hσ : σ ∈ S.F')
    {t : AbstractSimplicialComplex.RealizationCell K.tri 2} (ht : t ∈ (K.disk σ).support) :
    S.Over t.1.1 := by
  classical
  have hsub := Finsupp.support_finsetSum ht
  simp only [Finset.mem_biUnion, Finset.mem_range] at hsub
  obtain ⟨k, hk, hk'⟩ := hsub
  have h3 := Finsupp.support_add hk'
  rw [Finset.mem_union] at h3
  rcases h3 with h3 | h3
  · have h4 := Finsupp.support_sub h3
    rw [Finset.mem_union] at h4
    rcases h4 with h4 | h4
    · rw [support_os2_sub h4]
      exact S.over_diskGen hσ (k := k) (t := {ctr σ, K.rv σ k, K.rv σ (k + 1)})
        (by unfold diskGen; split_ifs <;> simp)
    · unfold tri2 at h4
      split_ifs at h4 with hw
      · rw [support_os2_sub h4]
        exact S.over_diskGen hσ (k := k) (by rw [K.diskGen_of_eq hw]; simp)
      · rw [support_os2_sub h4]
        exact S.over_diskGen hσ (k := k) (by rw [K.diskGen_of_ne hw]; simp)
  · unfold tri3 at h3
    split_ifs at h3 with hw
    · simp at h3
    · rw [support_os2_sub h3]
      exact S.over_diskGen hσ (k := k) (by rw [K.diskGen_of_ne hw]; simp)

lemma over_of_mem_support_phiE {e : K.E} (he : e ∈ S.E')
    {c : AbstractSimplicialComplex.RealizationCell K.tri 1} (hc : c ∈ (K.phiE e).support) :
    S.Over c.1.1 := by
  unfold phiE at hc
  have h1 := Finsupp.support_add hc
  rw [Finset.mem_union] at h1
  rcases h1 with h1 | h1
  · have h2 := Finsupp.support_add h1
    rw [Finset.mem_union] at h2
    rcases h2 with h2 | h2 <;> rw [support_os1_sub h2] <;>
      exact S.over_edgeGen he (by simp [edgeGen])
  · rw [support_os1_sub h1]; exact S.over_edgeGen he (by simp [edgeGen])

lemma over_of_mem_support_boundary {m : ℕ}
    {t : AbstractSimplicialComplex.RealizationCell K.tri (m + 1)} (ht : S.Over t.1.1)
    {s : AbstractSimplicialComplex.RealizationCell K.tri m}
    (hs : s ∈ (OrderedSimplicialChain.boundary ℤ m (single t 1)).support) : S.Over s.1.1 := by
  refine ht.mono S ?_
  by_contra h
  rw [OrderedSimplicialChain.boundary_single_one] at hs
  exact Finsupp.mem_support_iff.mp hs
    (OrderedSimplicialChain.boundaryCell_apply_eq_zero_of_not_subset ℤ t s h)

lemma walk_mem_E {σ : K.F} (hσ : σ ∈ S.F') {e : K.E} (he : e ∈ (walkChain (K.walk σ)).support) :
    e ∈ S.E' := by
  have := (Finsupp.mem_supported ℤ _).mp (K.mem_supported_walkChain (K.walk σ)) he
  obtain ⟨b, hb⟩ := this
  exact S.walk_mem σ hσ _ hb

/-! ### Values of the differential -/

lemma nd2_single (c : K.NA 3) : K.nd 2 (single c 1) = K.nd2 c := by simp [nd]
lemma nd3_single (c : K.NA 4) : K.nd 3 (single c 1) = K.nd3 c := by simp [nd]
lemma nd4_single (c : K.NA 5) : K.nd 4 (single c 1) = K.nd4 c := by simp [nd]

lemma mapDomain_inl_inr {X Y : Type} (x : X →₀ ℤ) (y : Y) :
    (inlC x : X ⊕ Y →₀ ℤ) (Sum.inr y) = 0 :=
  mapDomain_of_notMem_range _ _ (by simp)

lemma mapDomain_inr_inl {X Y : Type} (x : Y →₀ ℤ) (y : X) :
    (inrC x : X ⊕ Y →₀ ℤ) (Sum.inl y) = 0 :=
  mapDomain_of_notMem_range _ _ (by simp)

lemma mapDomain_inl_inl {X Y : Type} (x : X →₀ ℤ) (y : X) :
    (inlC x : X ⊕ Y →₀ ℤ) (Sum.inl y) = x y :=
  Finsupp.mapDomain_apply_of_injective Sum.inl_injective _ _

lemma mapDomain_inr_inr {X Y : Type} (x : Y →₀ ℤ) (y : Y) :
    (inrC x : X ⊕ Y →₀ ℤ) (Sum.inr y) = x y :=
  Finsupp.mapDomain_apply_of_injective Sum.inr_injective _ _

lemma rho_apply_inl (w : K.E →₀ ℤ) (x : _) :
    lmapDomain ℤ ℤ (fun e => (Sum.inr (Sum.inl e) : K.NA 4)) w (Sum.inl x) = 0 :=
  mapDomain_of_notMem_range _ _ (by simp)

lemma rho_apply_inr_inr (w : K.E →₀ ℤ) (σ : K.F) :
    lmapDomain ℤ ℤ (fun e => (Sum.inr (Sum.inl e) : K.NA 4)) w (Sum.inr (Sum.inr σ)) = 0 :=
  mapDomain_of_notMem_range _ _ (by simp)

open Classical in
lemma nd4_inr_inr (σ σ' : K.F) :
    K.nd4 σ (Sum.inr (Sum.inr σ')) = if σ = σ' then -1 else 0 := by
  classical
  simp only [nd4, Finsupp.sub_apply, mapDomain_inl_inr, rho_apply_inr_inr, sub_zero, zero_sub,
    single_apply, Sum.inr.injEq]
  split_ifs <;> simp

/-! ### `N` collapses onto `K.tri` -/

lemma nd4_supp {σ : K.F} (hσ : σ ∈ S.F') : K.nd4 σ ∈ supported ℤ ℤ (YN S 4) := by
  classical
  rw [mem_supported]
  intro x hx
  simp only [nd4] at hx
  have h1 := Finsupp.support_sub hx
  rw [Finset.mem_union] at h1
  rcases h1 with h1 | h1
  · have h2 := Finsupp.support_sub h1
    rw [Finset.mem_union] at h2
    rcases h2 with h2 | h2
    · obtain ⟨t, ht, rfl⟩ := Finset.mem_image.mp (mapDomain_support h2)
      exact over_of_mem_support_disk S hσ ht
    · rw [Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at h2
      subst h2; exact hσ
  · obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp (mapDomain_support h1)
    exact walk_mem_E S hσ he

/-- Stage T1: remove `(τ σ, σ')`. -/
def stageT1 : TriCollapse K.nd 4 (YN S)
    (rem (YN S) 4 (Set.range fun σ : S.F' => (Sum.inr (Sum.inr σ.1) : K.NA 4))
      (Set.range fun σ : S.F' => (σ.1 : K.NA 5))) :=
  TriCollapse.ofRem (Y := YN S) (n := 4) K.nd S.F' (fun σ => (σ.1 : K.NA 5))
    (fun σ => Sum.inr (Sum.inr σ.1))
    (fun _ => 0) 1 (fun _ => Nat.zero_lt_one) (fun x y h => Subtype.ext h)
    (fun x y h => Subtype.ext (by simp only [Sum.inr.injEq] at h; exact h)) K.nd_nd
    (fun σ => σ.2) (fun σ => σ.2)
    (fun σ => by
      show K.nd 4 (single σ.1 1) (Sum.inr (Sum.inr σ.1)) * K.nd 4 (single σ.1 1) (Sum.inr (Sum.inr σ.1)) = 1
      rw [nd4_single, nd4_inr_inr]; simp)
    (fun c hc => by rw [nd4_single]; exact nd4_supp S hc)
    (fun c hc i hci hne => by
      exfalso; apply hne
      rw [nd4_single, nd4_inr_inr]
      split_ifs with h
      · exact absurd h hci
      · rfl)

lemma nd3_supp {c : K.NA 4} (hc : c ∈ YN S 4) : K.nd3 c ∈ supported ℤ ℤ (YN S 3) := by
  classical
  rw [mem_supported]
  intro x hx
  rcases c with t | e | σ
  · simp only [nd3] at hx
    obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp (mapDomain_support hx)
    exact over_of_mem_support_boundary S hc hs
  · simp only [nd3] at hx
    have h1 := Finsupp.support_sub hx
    rw [Finset.mem_union] at h1
    rcases h1 with h1 | h1
    · obtain ⟨s, hs, rfl⟩ := Finset.mem_image.mp (mapDomain_support h1)
      exact over_of_mem_support_phiE S hc hs
    · rw [Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at h1
      subst h1; exact hc
  · simp only [nd3] at hx
    obtain ⟨e, he, rfl⟩ := Finset.mem_image.mp (mapDomain_support hx)
    exact walk_mem_E S hc he

lemma nd2_supp {c : K.NA 3} (hc : c ∈ YN S 3) : K.nd2 c ∈ supported ℤ ℤ (YN S 2) := by
  classical
  rw [mem_supported]
  intro x hx
  rcases c with c | e
  · exact over_of_mem_support_boundary S hc hx
  · simp only [nd2, os0] at hx
    have h1 := Finsupp.support_sub hx
    rw [Finset.mem_union] at h1
    rcases h1 with h1 | h1 <;> rw [Finsupp.support_single _ one_ne_zero, Finset.mem_singleton] at h1 <;>
      subst h1 <;> intro w hw <;> simp only [AbstractSimplicialComplex.RealizationCell.vertex_val,
        Finset.mem_singleton] at hw <;> subst hw
    · exact S.tgt_mem e hc
    · exact S.src_mem e hc

open Classical in
lemma nd3_rho_inr (e e' : K.E) :
    K.nd3 (Sum.inr (Sum.inl e')) (Sum.inr e) = if e' = e then -1 else 0 := by
  simp only [nd3, Finsupp.sub_apply, mapDomain_inl_inr, zero_sub, single_apply, Sum.inr.injEq]
  split_ifs <;> simp

lemma nd3_inl_inr (t : AbstractSimplicialComplex.RealizationCell K.tri 2) (e : K.E) :
    K.nd3 (Sum.inl t) (Sum.inr e) = 0 := mapDomain_inl_inr _ _

/-- The family after stage T1. -/
abbrev Y1T : ∀ n, Set (K.NA n) :=
  rem (YN S) 4 (Set.range fun σ : S.F' => (Sum.inr (Sum.inr σ.1) : K.NA 4))
    (Set.range fun σ : S.F' => (σ.1 : K.NA 5))

/-- Stage T2: remove `(ρ e, e)`. -/
def stageT2 : TriCollapse K.nd 3 (Y1T S)
    (rem (Y1T S) 3 (Set.range fun e : S.E' => (Sum.inr e.1 : K.NA 3))
      (Set.range fun e : S.E' => (Sum.inr (Sum.inl e.1) : K.NA 4))) :=
  TriCollapse.ofRem (Y := Y1T S) (n := 3) K.nd S.E' (fun e => Sum.inr (Sum.inl e.1))
    (fun e => Sum.inr e.1)
    (fun _ => 0) 1 (fun _ => Nat.zero_lt_one)
    (fun x y h => Subtype.ext (by simp only [Sum.inr.injEq, Sum.inl.injEq] at h; exact h))
    (fun x y h => Subtype.ext (by simp only [Sum.inr.injEq] at h; exact h)) K.nd_nd
    (fun e => by
      show _ ∈ rem (YN S) 4 _ _ 4
      rw [rem_n]
      exact ⟨e.2, by rintro ⟨σ, h⟩; simp at h⟩)
    (fun e => by
      show _ ∈ rem (YN S) 4 _ _ 3
      rw [rem_ne (by omega) (by omega)]; exact e.2)
    (fun e => by
      show K.nd 3 (single _ 1) (Sum.inr e.1) * K.nd 3 (single _ 1) (Sum.inr e.1) = 1
      rw [nd3_single, nd3_rho_inr]; simp)
    (fun c hc => by
      have hc' : c ∈ YN S 4 := by
        change c ∈ rem (YN S) 4 _ _ 4 at hc
        rw [rem_n] at hc; exact hc.1
      rw [nd3_single]
      have := nd3_supp S hc'
      change K.nd3 c ∈ supported ℤ ℤ (rem (YN S) 4 _ _ 3)
      rwa [rem_ne (by omega) (by omega)])
    (fun c hc i hci hne => by
      exfalso; apply hne
      change c ∈ rem (YN S) 4 _ _ 4 at hc
      rw [rem_n] at hc
      rw [nd3_single]
      rcases c with t | e' | σ
      · exact nd3_inl_inr t _
      · rw [nd3_rho_inr]
        split_ifs with h
        · exact absurd (by rw [h]) hci
        · rfl
      · exact absurd ⟨⟨σ, hc.1⟩, rfl⟩ hc.2)

/-- The cells of `K.tri` over `S`, as cells of `N`. -/
def TT : ∀ n, Set (K.NA n)
  | 0 => ∅
  | 1 => Set.univ
  | 2 => {c | S.Over c.1.1}
  | 3 => {x | match x with
      | Sum.inl c => S.Over c.1.1
      | Sum.inr _ => False}
  | 4 => {x | match x with
      | Sum.inl t => S.Over t.1.1
      | Sum.inr _ => False}
  | 5 => ∅
  | _ + 6 => ∅

lemma rem_T2_eq : rem (Y1T S) 3 (Set.range fun e : S.E' => (Sum.inr e.1 : K.NA 3))
    (Set.range fun e : S.E' => (Sum.inr (Sum.inl e.1) : K.NA 4)) = TT S := by
  funext k
  match k with
  | 0 => rfl
  | 1 => rfl
  | 2 => rfl
  | 3 =>
    rw [rem_n]
    change rem (YN S) 4 _ _ 3 \ _ = _
    rw [rem_ne (by omega) (by omega)]
    ext x; rcases x with c | e
    · simp [YN, TT]
    · simp only [YN, TT, Set.mem_sdiff, Set.mem_ofPred_eq, Set.mem_range, Subtype.exists,
        Sum.inr.injEq, exists_prop, exists_eq_right, and_not_self]
  | 4 =>
    change rem (Y1T S) 3 _ _ (3 + 1) = _
    rw [rem_n1]
    change rem (YN S) 4 _ _ 4 \ _ = _
    rw [rem_n]
    ext x; rcases x with t | e | σ
    · simp [YN, TT]
    · simp only [YN, TT, Set.mem_sdiff, Set.mem_ofPred_eq, Set.mem_range, Subtype.exists,
        Sum.inr.injEq, Sum.inl.injEq, exists_prop, exists_eq_right, and_not_self, reduceCtorEq,
        exists_false, not_false_eq_true, and_true]
    · simp only [YN, TT, Set.mem_sdiff, Set.mem_ofPred_eq, Set.mem_range, Subtype.exists,
        Sum.inr.injEq, exists_prop, exists_eq_right, and_not_self, reduceCtorEq,
        exists_false, not_false_eq_true, and_true]
  | 5 =>
    rw [rem_ne (by omega) (by omega)]
    change rem (YN S) 4 _ _ (4 + 1) = _
    rw [rem_n1]
    ext σ
    simp only [YN, TT, Set.mem_sdiff, Set.mem_range, Subtype.exists, exists_prop,
      exists_eq_right, and_not_self, Set.mem_empty_iff_false]
  | k + 6 =>
    rw [rem_ne (by omega) (by omega)]
    change rem (YN S) 4 _ _ (k + 6) = _
    rw [rem_ne (by omega) (by omega)]
    rfl

/-- **`N` over `S` is exact iff `K.tri` over `S` is.** -/
theorem exactOn_YN_iff_TT : ExactOn K.nd (YN S) ↔ ExactOn K.nd (TT S) := by
  rw [(stageT1 S).exactOn_iff, (stageT2 S).exactOn_iff, rem_T2_eq]

end CDCompact.Comb.CombComplex
