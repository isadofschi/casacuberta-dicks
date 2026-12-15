/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.OS.S3.Examples.Indices

/-!
# The Oliver–Segev Example from group data

`TableData G B M Hc above` bundles `OSGroupCore` with:
* the class-graph data (`B = M i₀` adjacent to another class, class graph connected);
* the facts on the candidates `Hc j` (nontrivial, solvable, not maximal, pairwise
  non-conjugate, `Hc j < N(Hc j)` solvable);
* the **Lemma 2.6 rows** `above j`: maximal solvable subgroups `K ⊇ Hc j` with
  `K ⊓ N(Hc j) = Hc j` and `Inside (Hc j) K`, pairwise non-conjugate, and representing every
  `K` (maximal or a conjugate of a candidate) with `Hc j < K`, `K ⊓ N(Hc j) = Hc j`;
* `∑_j #(above j) = n`.

From it: `i(Hc j) = -#(above j)` (`TableData.eulerIndex_Hc`), `i(1) = 1`
(`TableData.eulerIndex_bot`), `MaxGraphConn` and `OS32Cond`, and `exampleOfData`.

Deviation from the plain statement: the index values `i(Hc j) = -c_j` and `MaxGraphConn` are not
hypotheses; they are derived from the rows (`c_j = #(above j)`) and from
the class graph.
-/

open Subgroup (conjugateBy conjugateBy_bot conjugateBy_eq_bot_iff conjugateBy_inv_conjugateBy conjugateBy_mul conjugateBy_one isSolvable_conjugateBy)
open Subgroup (IsMaxSolvable isMaxSolvable_conjugateBy)
open Set Finsupp MulAction CDCompact.Smith CDCompact.Smith.PermComplex CDCompact.Comb
  CDCompact.Nerve CDCompact.OSChain

namespace CDCompact.OSExamples


variable {G : Type} [Group G]

/-- **Table data** for an Oliver–Segev example. -/
structure TableData (G : Type) [Group G] (B : Subgroup G) {n k : ℕ} (M : Fin n → Subgroup G)
    (Hc : Fin k → Subgroup G) (above : Fin k → Finset (Subgroup G)) : Prop where
  core : OSGroupCore G B M Hc
  /-- `B = M i₀` is adjacent in the class graph to another class -/
  B_adj : ∃ i₀ i₁ : Fin n, M i₀ = B ∧ i₁ ≠ i₀ ∧ ClassAdj M i₀ i₁
  /-- the class graph is connected -/
  classConn : ∀ i i' : Fin n, Relation.EqvGen (ClassAdj M) i i'
  Hc_ne_bot : ∀ j, Hc j ≠ ⊥
  Hc_solv : ∀ j, Group.IsSolvable (Hc j)
  Hc_not_max : ∀ j, ¬ IsMaxSolvable (Hc j)
  Hc_nonconj : ∀ (g : G) (j j' : Fin k), conjugateBy g (Hc j) = Hc j' → j = j'
  nrm_solv : ∀ j, Group.IsSolvable (Subgroup.normalizer (Hc j : Set G))
  lt_nrm : ∀ j, Hc j < Subgroup.normalizer (Hc j : Set G)
  /-- rows of Lemma 2.6: the maximal classes above `Hc j` -/
  above_max : ∀ j, ∀ K ∈ above j, IsMaxSolvable K
  above_le : ∀ j, ∀ K ∈ above j, Hc j ≤ K
  above_sn : ∀ j, ∀ K ∈ above j, K ⊓ Subgroup.normalizer (Hc j : Set G) = Hc j
  above_inside : ∀ j, ∀ K ∈ above j, Inside (Hc j) K
  above_nonconj : ∀ j, ∀ K ∈ above j, ∀ K' ∈ above j, ∀ g : G, conjugateBy g K = K' → K = K'
  above_complete : ∀ (j : Fin k) (K : Subgroup G),
    (IsMaxSolvable K ∨ ∃ (j' : Fin k) (g : G), K = conjugateBy g (Hc j')) →
    Hc j < K → K ⊓ Subgroup.normalizer (Hc j : Set G) = Hc j → ∃ K₀ ∈ above j, ∃ g : G, conjugateBy g K₀ = K
  /-- `∑ c_j = n` -/
  card_sum : ∑ j, (above j).card = n

namespace TableData

/-- The members of `SLV` that matter: maximal, conjugates of candidates, `⊥`. -/
def cls {n k : ℕ} (_M : Fin n → Subgroup G) (Hc : Fin k → Subgroup G) : Set (Subgroup G) :=
  {K | IsMaxSolvable K ∨ (∃ (j : Fin k) (g : G), K = conjugateBy g (Hc j)) ∨ K = ⊥}

lemma cls_conj {n k : ℕ} {M : Fin n → Subgroup G} {Hc : Fin k → Subgroup G} :
    ∀ K ∈ cls M Hc, ∀ g : G, conjugateBy g K ∈ cls M Hc := by
  rintro K (h | ⟨j, x, rfl⟩ | rfl) g
  · exact Or.inl (isMaxSolvable_conjugateBy h g)
  · exact Or.inr (Or.inl ⟨j, g * x, (conjugateBy_mul g x _).symm⟩)
  · exact Or.inr (Or.inr (conjugateBy_bot g))

/-- Representatives `⊥`, `M i`, `Hc j`. -/
def reps {n k : ℕ} (M : Fin n → Subgroup G) (Hc : Fin k → Subgroup G) :
    Option (Fin n ⊕ Fin k) → Subgroup G :=
  fun a => a.elim ⊥ (Sum.elim M Hc)

variable [Finite G] {B : Subgroup G} {n k : ℕ} {M : Fin n → Subgroup G}
  {Hc : Fin k → Subgroup G} {above : Fin k → Finset (Subgroup G)}
  (D : TableData G B M Hc above)
include D

lemma sep : IsSeparatingFamily (SLV G) := isSeparatingFamily_SLV D.core.not_solv

lemma cls_sub : cls M Hc ⊆ SLV G := by
  rintro K (h | ⟨j, g, rfl⟩ | rfl)
  · exact h.1
  · exact isSolvable_conjugateBy g (D.Hc_solv j)
  · exact D.sep.le_mem _ (D.sep.zpowers_mem 1) ⊥ bot_le

lemma crit_cls : ∀ K ∈ SLV G, ChainCritical (SLV G) K → K ∈ cls M Hc := by
  intro K hK hc
  by_cases hm : IsMaxSolvable K
  · exact Or.inl hm
  by_cases hb : K = ⊥
  · exact Or.inr (Or.inr hb)
  exact Or.inr (Or.inl (critical_mem_cands D.core hK hc hm hb))

/-- `i(Hc j) = -#(above j)`, from Lemma 2.6 with `aCount = 1`. -/
theorem eulerIndex_Hc (j : Fin k) :
    eulerIndex (SLV G) (Hc j) = -((above j).card : ℚ) := by
  have hF := D.sep
  have hlt : ∀ K ∈ above j, Hc j < K := fun K hK =>
    lt_of_le_of_ne (D.above_le j K hK) fun h => D.Hc_not_max j (h ▸ D.above_max j K hK)
  rw [osLemma26Crit hF (D.Hc_solv j) (D.nrm_solv j) (D.lt_nrm j) (cls M Hc) D.cls_sub
    cls_conj D.crit_cls (above j)
    (fun K hK => ⟨Or.inl (D.above_max j K hK), hlt K hK, D.above_sn j K hK⟩) ?_]
  · rw [Finset.sum_congr rfl fun K hK => by
      rw [aCount_eq_one_of_inside (D.above_le j K hK) (D.above_sn j K hK)
        (D.above_inside j K hK),
        eulerIndex_of_isMaxIn hF (isMaxIn_SLV_iff.mpr (D.above_max j K hK))]]
    simp
  · rintro K (hK | hK | rfl) hHK hKN
    · obtain ⟨K₀, hK₀, g, hg⟩ := D.above_complete j K (Or.inl hK) hHK hKN
      refine ⟨K₀, ⟨hK₀, g, hg⟩, fun K₁ ⟨hK₁, g₁, hg₁⟩ => ?_⟩
      exact (D.above_nonconj j K₀ hK₀ K₁ hK₁ (g₁⁻¹ * g)
        (by rw [conjugateBy_mul, hg, ← hg₁, conjugateBy_inv_conjugateBy])).symm
    · obtain ⟨K₀, hK₀, g, hg⟩ := D.above_complete j K (Or.inr hK) hHK hKN
      refine ⟨K₀, ⟨hK₀, g, hg⟩, fun K₁ ⟨hK₁, g₁, hg₁⟩ => ?_⟩
      exact (D.above_nonconj j K₀ hK₀ K₁ hK₁ (g₁⁻¹ * g)
        (by rw [conjugateBy_mul, hg, ← hg₁, conjugateBy_inv_conjugateBy])).symm
    · exact absurd hHK not_lt_bot

/-- `i(1) = 1 - n + ∑ c_j`; with `∑ c_j = n`, `i(1) = 1`. -/
theorem eulerIndex_bot : eulerIndex (SLV G) ⊥ = 1 := by
  have hF := D.sep
  have hMne : ∀ i, M i ≠ ⊥ := fun i h =>
    not_isMaxSolvable_bot D.core.not_solv (h ▸ D.core.maxSolv i)
  have h := osCor25Classes hF (reps M Hc) ?_ ?_ ?_
  · simp only [reps, Fintype.sum_option, Fintype.sum_sum_type, Option.elim_none,
      Option.elim_some, Sum.elim_inl, Sum.elim_inr] at h
    rw [Finset.sum_congr rfl fun i _ =>
        eulerIndex_of_isMaxIn hF (isMaxIn_SLV_iff.mpr (D.core.maxSolv i)),
      Finset.sum_congr rfl fun j _ => D.eulerIndex_Hc j, Finset.sum_neg_distrib,
      ← Nat.cast_sum, D.card_sum] at h
    simpa using h
  · rintro (_ | i | j)
    · exact D.cls_sub (Or.inr (Or.inr rfl))
    · exact (D.core.maxSolv i).1
    · exact D.Hc_solv j
  · intro K hK hc
    rcases D.crit_cls K hK hc with hm | ⟨j, g, rfl⟩ | rfl
    · obtain ⟨i, g, rfl⟩ := D.core.cover K hm
      exact ⟨some (Sum.inl i), g, rfl⟩
    · exact ⟨some (Sum.inr j), g, rfl⟩
    · exact ⟨none, 1, (conjugateBy_one _).symm⟩
  · have hmaxH : ∀ j (g : G) i, conjugateBy g (M i) ≠ Hc j := fun j g i h =>
      D.Hc_not_max j (h ▸ isMaxSolvable_conjugateBy (D.core.maxSolv i) g)
    rintro (_ | i | j) (_ | i' | j') g h <;> simp only [reps, Option.elim_none,
      Option.elim_some, Sum.elim_inl, Sum.elim_inr] at h
    · rfl
    · exact absurd (h.symm.trans (conjugateBy_bot g)) (hMne i')
    · exact absurd (h.symm.trans (conjugateBy_bot g)) (D.Hc_ne_bot j')
    · exact absurd (conjugateBy_eq_bot_iff.mp h) (hMne i)
    · rw [D.core.nonconj g i i' h]
    · exact absurd h (hmaxH j' g i)
    · exact absurd (conjugateBy_eq_bot_iff.mp h) (D.Hc_ne_bot j)
    · refine absurd ?_ (hmaxH j g⁻¹ i')
      rw [← h, conjugateBy_inv_conjugateBy]
    · rw [D.Hc_nonconj g j j' h]

omit [Finite G] in
theorem maxGraphConn : MaxGraphConn (SLV G) := by
  obtain ⟨i₀, i₁, h0, h01, hadj⟩ := D.B_adj
  exact maxGraphConn_of_coatom D.core h0 h01 hadj D.classConn

theorem os32Cond : ∀ H ∈ SLV G, H ≠ ⊥ → ChainCritical (SLV G) H → ¬ IsMaxIn (SLV G) H →
    OS32Cond (SLV G) H :=
  os32Cond_of_comm D.core D.nrm_solv

end TableData

variable [Finite G] {B : Subgroup G} {n k : ℕ} {M : Fin n → Subgroup G}
  {Hc : Fin k → Subgroup G} {above : Fin k → Finset (Subgroup G)}

/-- **`exampleOfData`** From table data, [OS02, Prop. 1.7] and [OS02, Prop. C.4]: a finite
acyclic fixed-point-free combinatorial `G`-complex `K`, H-universal for `SLV G`, whose
`1`-skeleton is an OS graph, with
* vertex stabilizers conjugate to the `M i`, one vertex orbit of type `G/M i` for each `i`;
* edge stabilizers conjugate to the `Hc j`, `#(above j)` edge orbits of type `G/Hc j`;
* free `2`-cells, exactly one orbit of them. -/
theorem exampleOfData (D : TableData G B M Hc above) :
    ∃ K : Comb.CombComplex G, Finite K.V ∧ Finite K.E ∧ Finite K.F ∧ K.Acyclic ∧
      ¬ K.HasFixedVertex ∧ K.perm.HUniv (SLV G) ∧ AllStabD K (R32s (SLV G)) ∧
      CombComplex.IsOSGraph (CombComplex.oneSkel K) ∧
      (∀ v : K.V, ∃ (i : Fin n) (g : G), stabilizer G v = conjugateBy g (M i)) ∧
      (∀ i, orbTypeCount K.perm (M i) 0 = 1) ∧
      (∀ e : K.E, ∃ (j : Fin k) (g : G), stabilizer G e = conjugateBy g (Hc j)) ∧
      (∀ j, orbTypeCount K.perm (Hc j) 1 = (above j).card) ∧
      (∀ σ : K.F, stabilizer G σ = ⊥) ∧ Nat.card (orbitRel.Quotient G K.F) = 1 := by
  have := D.core.simple
  have hG := D.core.not_solv
  have hF := D.sep
  obtain ⟨K, hV, hE, hFc, hU, hD, hA, hfix, hb, hM, hH⟩ :=
    osLemma32SimpleCounts_SLV hG D.os32Cond D.maxGraphConn D.eulerIndex_bot
  have hfree : ∀ σ : K.F, stabilizer G σ = ⊥ := fun σ => (hD 2 σ).1
  have h2 : orbTypeCount K.perm ⊥ 2 = 1 := by
    rw [D.eulerIndex_bot] at hb
    exact_mod_cast hb
  have hF1 : Nat.card (orbitRel.Quotient G K.F) = 1 := by
    rw [← CombComplex.orbTypeCount_bot_two K hfree, h2]
  refine ⟨K, hV, hE, hFc, hA, hfix, hU, hD,
    isOSGraph_oneSkel hG K hU hD (fun M h => (hM M h).1) h2, fun v => ?_,
    fun i => (hM _ (isMaxIn_SLV_iff.mpr (D.core.maxSolv i))).1, fun e => ?_, fun j => ?_,
    hfree, hF1⟩
  · exact D.core.cover _ (isMaxIn_SLV_iff.mp (hD 0 v))
  · obtain ⟨hnm, hne⟩ := hD 1 e
    have hs : stabilizer G e ∈ SLV G := hU.1 1 e
    refine critical_mem_cands D.core hs ?_ (fun h => hnm (isMaxIn_SLV_iff.mpr h)) hne
    intro hex
    have h0 := eulerIndex_eq_zero_of_not_chainCritical (fun hc => hc hex)
    have hc := (hH _ hs hne hnm).2
    rw [h0, neg_zero] at hc
    have hpos : 0 < orbTypeCount K.perm (stabilizer G e) 1 := by
      have : Finite (K.perm.S (1 + 2)) := CombComplex.perm_isFin K (1 + 2)
      rw [orbTypeCount]
      refine Nat.card_pos_iff.mpr ⟨⟨⟨Quotient.mk _ e, e, rfl, 1, ?_⟩⟩, inferInstance⟩
      show (stabilizer G e).map _ = _
      rw [map_one]
      ext x
      simp
    have : (orbTypeCount K.perm (stabilizer G e) 1 : ℚ) ≠ 0 := by exact_mod_cast hpos.ne'
    exact this hc
  · have hc := (hH (Hc j) (D.Hc_solv j) (D.Hc_ne_bot j)
      (fun h => D.Hc_not_max j (isMaxIn_SLV_iff.mp h))).2
    rw [D.eulerIndex_Hc j, neg_neg] at hc
    exact_mod_cast hc

end CDCompact.OSExamples
