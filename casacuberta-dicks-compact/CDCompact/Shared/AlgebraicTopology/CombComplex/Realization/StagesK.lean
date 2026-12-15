/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.CombComplex.Realization.Stages

/-!
# Collapsing `N` onto `K`

* Stage A: remove `(τ σ, t₀ σ)`, `t₀ σ` the first fan triangle of `σ`.
* Stage B: remove the fan triangles with their spokes, the collar triangles with ring and collar
  edges, and the squares `ρ e` with the middle segments (triangular, by rank).
* Stage C: remove the last spoke with the center, collar edges with ring vertices, and outer
  segments with edge points (triangular, by rank).

What remains is `K` over `S`: `exactOn_YN_iff_KK`.
-/

open Finsupp TauCeti CDCompact.Comb.Realization

noncomputable section

namespace CDCompact.Comb.CombComplex

variable {G : Type} [Group G] {K : CombComplex G} (S : K.Coll)

open TV

/-! ### Values of oriented simplices -/

lemma os2_apply_eq_zero {x y z : K.TV} {c : AbstractSimplicialComplex.RealizationCell K.tri 2}
    (h : c.1.1 ≠ {x, y, z}) : os2 K.tri x y z c = 0 :=
  Finsupp.notMem_support_iff.mp fun hc => h (support_os2_sub hc)

lemma os2_apply_self_sq {x y z : K.TV} (h : ({x, y, z} : Finset K.TV) ∈ K.tri) (hxy : x ≠ y)
    (hxz : x ≠ z) (hyz : y ≠ z) :
    os2 K.tri x y z (cell2 K.tri h hxy hxz hyz) * os2 K.tri x y z (cell2 K.tri h hxy hxz hyz) = 1 := by
  rw [os2_eq h hxy hxz hyz, single_eq_same]
  unfold sgn; split_ifs <;> norm_num

lemma ctr_not_mem_tri23 {σ σ' : K.F} {k : ℕ} :
    (ctr σ' : K.TV) ∉ ({K.rv σ k, K.rv σ (k + 1), K.bpt σ (k + 1)} : Finset K.TV) ∧
    (ctr σ' : K.TV) ∉ ({K.rv σ k, K.bpt σ k, K.bpt σ (k + 1)} : Finset K.TV) ∧
    (ctr σ' : K.TV) ∉ ({K.rv σ k, K.rv σ (k + 1), v (K.base σ)} : Finset K.TV) := by
  have h1 : ∀ j, (ctr σ' : K.TV) ≠ K.rv σ j := fun j => by simp [rv]
  have h2 : ∀ j, (ctr σ' : K.TV) ≠ K.bpt σ j := fun j h => by
    have := K.key_fst_bpt_le σ j; rw [← h] at this; simp [key] at this
  refine ⟨?_, ?_, ?_⟩ <;> simp only [Finset.mem_insert, Finset.mem_singleton, not_or] <;>
    exact ⟨h1 _, by first | exact h1 _ | exact h2 _, by first | exact h2 _ | simp⟩

lemma nd4_inl (σ : K.F) (t : AbstractSimplicialComplex.RealizationCell K.tri 2) :
    K.nd4 σ (Sum.inl t) = K.disk σ t := by
  classical
  simp only [nd4, Finsupp.sub_apply, mapDomain_inl_inl, rho_apply_inl, single_apply,
    reduceCtorEq, ↓reduceIte, sub_zero]

/-- A cell in the support of `disk σ` is a disk triangle of `σ`. -/
lemma mem_diskGen_of_mem_support_disk {σ : K.F}
    {t : AbstractSimplicialComplex.RealizationCell K.tri 2} (ht : t ∈ (K.disk σ).support) :
    ∃ k < K.nr σ, t.1.1 ∈ K.diskGen σ k := by
  classical
  have hsub := Finsupp.support_finsetSum ht
  simp only [Finset.mem_biUnion, Finset.mem_range] at hsub
  obtain ⟨k, hk, hk'⟩ := hsub
  refine ⟨k, hk, ?_⟩
  have h3 := Finsupp.support_add hk'
  rw [Finset.mem_union] at h3
  rcases h3 with h3 | h3
  · have h4 := Finsupp.support_sub h3
    rw [Finset.mem_union] at h4
    rcases h4 with h4 | h4
    · rw [support_os2_sub h4]; unfold diskGen; split_ifs <;> simp
    · unfold tri2 at h4
      split_ifs at h4 with hw
      · rw [support_os2_sub h4, K.diskGen_of_eq hw]; simp
      · rw [support_os2_sub h4, K.diskGen_of_ne hw]; simp
  · unfold tri3 at h3
    split_ifs at h3 with hw
    · simp at h3
    · rw [support_os2_sub h3, K.diskGen_of_ne hw]; simp

/-! ### The first fan triangle -/

lemma t0_mem (σ : K.F) : ({ctr σ, K.rv σ 0, K.rv σ (0 + 1)} : Finset K.TV) ∈ K.tri :=
  K.diskGen_mem (σ := σ) (k := 0) (by have := K.three_le_nr σ; omega) (by unfold diskGen; split_ifs <;> simp)

/-- The first fan triangle `t₀ σ = {c, r₀, r₁}`. -/
def t0 (σ : K.F) : AbstractSimplicialComplex.RealizationCell K.tri 2 :=
  cell2 K.tri (t0_mem σ) (K.ctr_ne_rv σ 0) (K.ctr_ne_rv σ (0 + 1)) (K.rv_ne_rv_succ σ 0)

lemma t0_val (σ : K.F) : (t0 σ).1.1 = {ctr σ, K.rv σ 0, K.rv σ (0 + 1)} := rfl

lemma rv_lt {σ : K.F} {k : ℕ} (hk : k < K.nr σ) {j : ℕ} (h : K.rv σ j = K.rv σ k) :
    j % K.nr σ = k := by
  have := K.rv_inj h; rwa [Nat.mod_eq_of_lt hk] at this

lemma tri1_t0 (σ : K.F) {k : ℕ} (hk : k < K.nr σ) (hk0 : k ≠ 0) : K.tri1 σ k (t0 σ) = 0 := by
  apply os2_apply_eq_zero
  rw [t0_val]
  intro h
  have h3 := K.three_le_nr σ
  have hr0 : K.rv σ 0 ∈ ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) := h ▸ by simp
  have hr1 : K.rv σ (0 + 1) ∈ ({ctr σ, K.rv σ k, K.rv σ (k + 1)} : Finset K.TV) := h ▸ by simp
  simp only [Finset.mem_insert, Finset.mem_singleton] at hr0 hr1
  have hm : ∀ j, j % K.nr σ = (j % K.nr σ) := fun _ => rfl
  rcases hr0 with h0 | h0 | h0
  · exact K.ctr_ne_rv σ 0 h0.symm
  · have := K.rv_inj h0; rw [Nat.zero_mod, Nat.mod_eq_of_lt hk] at this; exact hk0 this.symm
  · have e0 := K.rv_inj h0
    rw [Nat.zero_mod] at e0
    have hkn : k + 1 = K.nr σ := by
      rcases Nat.lt_or_ge (k + 1) (K.nr σ) with hl | hl
      · rw [Nat.mod_eq_of_lt hl] at e0; omega
      · omega
    rcases hr1 with h1 | h1 | h1
    · exact K.ctr_ne_rv σ _ h1.symm
    · have := K.rv_inj h1
      rw [Nat.mod_eq_of_lt (by omega : 0 + 1 < K.nr σ), Nat.mod_eq_of_lt hk] at this; omega
    · have := K.rv_inj h1
      rw [Nat.mod_eq_of_lt (by omega : 0 + 1 < K.nr σ), hkn, Nat.mod_self] at this; omega

lemma disk_t0 (σ : K.F) : K.disk σ (t0 σ) = K.tri1 σ 0 (t0 σ) := by
  rw [disk, Finsupp.finsetSum_apply, Finset.sum_eq_single 0]
  · have h2 : K.tri2 σ 0 (t0 σ) = 0 := by
      unfold tri2; split_ifs <;> apply os2_apply_eq_zero <;> rw [t0_val] <;> intro h <;>
        [exact (ctr_not_mem_tri23 (σ := σ) (σ' := σ) (k := 0)).2.2 (h ▸ by simp);
         exact (ctr_not_mem_tri23 (σ := σ) (σ' := σ) (k := 0)).1 (h ▸ by simp)]
    have h3 : K.tri3 σ 0 (t0 σ) = 0 := by
      unfold tri3; split_ifs
      · rfl
      · apply os2_apply_eq_zero; rw [t0_val]; intro h
        exact (ctr_not_mem_tri23 (σ := σ) (σ' := σ) (k := 0)).2.1 (h ▸ by simp)
    rw [Finsupp.add_apply, Finsupp.sub_apply, h2, h3, sub_zero, add_zero]
  · intro k hk hk0
    have hk' := Finset.mem_range.mp hk
    have h2 : K.tri2 σ k (t0 σ) = 0 := by
      unfold tri2; split_ifs <;> apply os2_apply_eq_zero <;> rw [t0_val] <;> intro h <;>
        [exact (ctr_not_mem_tri23 (σ := σ) (σ' := σ) (k := k)).2.2 (h ▸ by simp);
         exact (ctr_not_mem_tri23 (σ := σ) (σ' := σ) (k := k)).1 (h ▸ by simp)]
    have h3 : K.tri3 σ k (t0 σ) = 0 := by
      unfold tri3; split_ifs
      · rfl
      · apply os2_apply_eq_zero; rw [t0_val]; intro h
        exact (ctr_not_mem_tri23 (σ := σ) (σ' := σ) (k := k)).2.1 (h ▸ by simp)
    rw [Finsupp.add_apply, Finsupp.sub_apply, h2, h3, sub_zero, add_zero, tri1_t0 σ hk' hk0]
  · intro h; exact absurd (Finset.mem_range.mpr (by have := K.three_le_nr σ; omega)) h

lemma disk_t0_sq (σ : K.F) : K.disk σ (t0 σ) * K.disk σ (t0 σ) = 1 := by
  rw [disk_t0]; exact os2_apply_self_sq _ _ _ _

lemma disk_t0_ne {σ σ' : K.F} (h : σ' ≠ σ) : K.disk σ' (t0 σ) = 0 := by
  by_contra hne
  obtain ⟨k, -, hk⟩ := mem_diskGen_of_mem_support_disk (Finsupp.mem_support_iff.mpr hne)
  rw [t0_val] at hk
  exact h (K.eq_of_ctr_mem hk (by simp)).1

lemma t0_inj {σ σ' : K.F} (h : t0 σ = t0 σ') : σ = σ' := by
  have hv := congrArg (fun c : AbstractSimplicialComplex.RealizationCell K.tri 2 => c.1.1) h
  simp only [t0_val] at hv
  have : (ctr σ : K.TV) ∈ ({ctr σ', K.rv σ' 0, K.rv σ' (0 + 1)} : Finset K.TV) := hv ▸ by simp
  simp only [Finset.mem_insert, Finset.mem_singleton] at this
  rcases this with h | h | h
  · simpa using h
  · exact absurd h (by simp [rv])
  · exact absurd h (by simp [rv])

/-! ### Stage A -/

/-- Stage A: remove `(τ σ, t₀ σ)`. -/
def stageA : TriCollapse K.nd 4 (YN S)
    (rem (YN S) 4 (Set.range fun σ : S.F' => (Sum.inl (t0 σ.1) : K.NA 4))
      (Set.range fun σ : S.F' => (σ.1 : K.NA 5))) :=
  TriCollapse.ofRem (Y := YN S) (n := 4) K.nd S.F' (fun σ => (σ.1 : K.NA 5))
    (fun σ => Sum.inl (t0 σ.1))
    (fun _ => 0) 1 (fun _ => Nat.zero_lt_one) (fun x y h => Subtype.ext h)
    (fun x y h => Subtype.ext (t0_inj (by simp only [Sum.inl.injEq] at h; exact h))) K.nd_nd
    (fun σ => σ.2)
    (fun σ => S.over_diskGen σ.2 (k := 0) (t := {ctr σ.1, K.rv σ.1 0, K.rv σ.1 (0 + 1)})
      (by unfold diskGen; split_ifs <;> simp))
    (fun σ => by
      show K.nd 4 (single σ.1 1) (Sum.inl (t0 σ.1)) * K.nd 4 (single σ.1 1) (Sum.inl (t0 σ.1)) = 1
      rw [nd4_single, nd4_inl]; exact disk_t0_sq _)
    (fun c hc => by rw [nd4_single]; exact nd4_supp S hc)
    (fun c hc i hci hne => by
      exfalso; apply hne
      rw [nd4_single, nd4_inl]
      exact disk_t0_ne hci)

/-- The family after stage A. -/
abbrev Y1K : ∀ n, Set (K.NA n) :=
  rem (YN S) 4 (Set.range fun σ : S.F' => (Sum.inl (t0 σ.1) : K.NA 4))
    (Set.range fun σ : S.F' => (σ.1 : K.NA 5))

end CDCompact.Comb.CombComplex
