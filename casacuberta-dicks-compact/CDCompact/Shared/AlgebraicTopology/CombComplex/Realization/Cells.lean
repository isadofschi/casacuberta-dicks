/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import TauCeti.AlgebraicTopology.SimplicialComplex.ChainComplex

/-!
# Oriented simplices as ordered chains

For an abstract simplicial complex `K` with linearly ordered vertices, `os1 K a b` and
`os2 K a b c` are the oriented simplices `⟨a, b⟩` and `⟨a, b, c⟩` as ordered simplicial chains:
the cell spanned by the vertices, with the sign of the permutation that sorts them. They are `0`
when the vertices are not distinct or do not span a face.

* `os1_swap`, `os2_swap₁₂`, `os2_swap₂₃`: alternation.
* `boundary_os1`: `∂⟨a, b⟩ = [b] - [a]`.
* `boundary_os2`: `∂⟨a, b, c⟩ = ⟨b, c⟩ - ⟨a, c⟩ + ⟨a, b⟩`.
-/

open Finsupp

namespace CDCompact.Comb.Realization

variable {ι : Type*} [LinearOrder ι] (K : AbstractSimplicialComplex ι)

open AbstractSimplicialComplex TauCeti

/-- `1` if `a < b`, else `-1`. -/
def sgn (a b : ι) : ℤ := if a < b then 1 else -1

lemma sgn_swap {a b : ι} (h : a ≠ b) : sgn b a = -sgn a b := by
  unfold sgn
  rcases lt_or_gt_of_ne h with h' | h'
  · simp [h', not_lt.mpr h'.le]
  · simp [h', not_lt.mpr h'.le]

/-- The `1`-cell spanned by `a ≠ b`. -/
def cell1 {a b : ι} (h : ({a, b} : Finset ι) ∈ K) (hab : a ≠ b) : RealizationCell K 1 :=
  ⟨⟨{a, b}, h⟩, Finset.card_pair hab⟩

/-- The `2`-cell spanned by distinct `a, b, c`. -/
def cell2 {a b c : ι} (h : ({a, b, c} : Finset ι) ∈ K) (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) : RealizationCell K 2 :=
  ⟨⟨{a, b, c}, h⟩, by rw [Finset.card_insert_of_notMem (by simp [hab, hac]),
    Finset.card_pair hbc]⟩

open Classical in
/-- The oriented `1`-simplex `⟨a, b⟩`. -/
noncomputable def os1 (a b : ι) : OrderedSimplicialChain K ℤ 1 :=
  if h : ({a, b} : Finset ι) ∈ K ∧ a ≠ b then single (cell1 K h.1 h.2) (sgn a b) else 0

open Classical in
/-- The oriented `2`-simplex `⟨a, b, c⟩`. -/
noncomputable def os2 (a b c : ι) : OrderedSimplicialChain K ℤ 2 :=
  if h : ({a, b, c} : Finset ι) ∈ K ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c then
    single (cell2 K h.1 h.2.1 h.2.2.1 h.2.2.2) (sgn a b * sgn a c * sgn b c)
  else 0

/-- The `0`-chain of a vertex. -/
noncomputable def os0 (a : ι) : OrderedSimplicialChain K ℤ 0 := single (RealizationCell.vertex K a) 1

variable {K}

lemma os1_eq {a b : ι} (h : ({a, b} : Finset ι) ∈ K) (hab : a ≠ b) :
    os1 K a b = single (cell1 K h hab) (sgn a b) := by
  rw [os1, dite_eq_left_of_eq_true (eq_true ⟨h, hab⟩)]

lemma os2_eq {a b c : ι} (h : ({a, b, c} : Finset ι) ∈ K) (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) : os2 K a b c = single (cell2 K h hab hac hbc) (sgn a b * sgn a c * sgn b c) := by
  rw [os2, dite_eq_left_of_eq_true (eq_true ⟨h, hab, hac, hbc⟩)]

lemma os1_swap (a b : ι) : os1 K b a = -os1 K a b := by
  by_cases h : ({a, b} : Finset ι) ∈ K ∧ a ≠ b
  · have h' : ({b, a} : Finset ι) ∈ K := by rw [Finset.pair_comm]; exact h.1
    rw [os1_eq h' h.2.symm, os1_eq h.1 h.2, sgn_swap h.2, ← single_neg]
    congr 1
    exact RealizationCell.ext (Finset.pair_comm _ _)
  · have h' : ¬(({b, a} : Finset ι) ∈ K ∧ b ≠ a) := by
      rwa [Finset.pair_comm, ne_comm]
    rw [os1, dite_eq_right_of_eq_false (eq_false h'), os1, dite_eq_right_of_eq_false (eq_false h), neg_zero]

lemma os2_swap₁₂ (a b c : ι) : os2 K b a c = -os2 K a b c := by
  have hs : ({b, a, c} : Finset ι) = {a, b, c} := Finset.insert_comm _ _ _
  by_cases h : ({a, b, c} : Finset ι) ∈ K ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c
  · obtain ⟨h1, hab, hac, hbc⟩ := h
    rw [os2_eq (hs ▸ h1) hab.symm hbc hac, os2_eq h1 hab hac hbc, ← single_neg, sgn_swap hab]
    congr 1
    · exact RealizationCell.ext hs
    · ring
  · have h' : ¬(({b, a, c} : Finset ι) ∈ K ∧ b ≠ a ∧ b ≠ c ∧ a ≠ c) := by
      rw [hs]; tauto
    rw [os2, dite_eq_right_of_eq_false (eq_false h'), os2, dite_eq_right_of_eq_false (eq_false h), neg_zero]

lemma os2_swap₂₃ (a b c : ι) : os2 K a c b = -os2 K a b c := by
  have hs : ({a, c, b} : Finset ι) = {a, b, c} := by rw [Finset.pair_comm]
  by_cases h : ({a, b, c} : Finset ι) ∈ K ∧ a ≠ b ∧ a ≠ c ∧ b ≠ c
  · obtain ⟨h1, hab, hac, hbc⟩ := h
    rw [os2_eq (hs ▸ h1) hac hab hbc.symm, os2_eq h1 hab hac hbc, ← single_neg, sgn_swap hbc]
    congr 1
    · exact RealizationCell.ext hs
    · ring
  · have h' : ¬(({a, c, b} : Finset ι) ∈ K ∧ a ≠ c ∧ a ≠ b ∧ c ≠ b) := by
      rw [hs]; tauto
    rw [os2, dite_eq_right_of_eq_false (eq_false h'), os2, dite_eq_right_of_eq_false (eq_false h), neg_zero]

/-! ### Boundaries -/

lemma vertexEmbedding_cell1 {a b : ι} (h : ({a, b} : Finset ι) ∈ K) (hab : a < b) :
    (cell1 K h hab.ne).vertexEmbedding = ![a, b] := by
  symm
  refine Finset.orderEmbOfFin_unique _ (fun x => ?_) ?_
  · fin_cases x <;> simp [cell1]
  · refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
    fin_cases i; simpa using hab

lemma vertexEmbedding_cell2 {a b c : ι} (h : ({a, b, c} : Finset ι) ∈ K) (hab : a < b)
    (hbc : b < c) :
    (cell2 K h hab.ne (hab.trans hbc).ne hbc.ne).vertexEmbedding = ![a, b, c] := by
  symm
  refine Finset.orderEmbOfFin_unique _ (fun x => ?_) ?_
  · fin_cases x <;> simp [cell2]
  · refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
    fin_cases i
    · simpa using hab
    · simpa using hbc

/-- `∂⟨a, b⟩ = [b] - [a]` for a face `{a, b}`, `a ≠ b`. -/
theorem boundary_os1 {a b : ι} (h : ({a, b} : Finset ι) ∈ K) (hab : a ≠ b) :
    OrderedSimplicialChain.boundary ℤ 0 (os1 K a b) = os0 K b - os0 K a := by
  wlog hlt : a < b generalizing a b
  · have hba : b < a := lt_of_le_of_ne (not_lt.mp hlt) hab.symm
    have h' : ({b, a} : Finset ι) ∈ K := by rw [Finset.pair_comm]; exact h
    rw [os1_swap, map_neg, this h' hab.symm hba, neg_sub]
  have hv := vertexEmbedding_cell1 h hlt
  have h0 : (cell1 K h hab).face 0 = RealizationCell.vertex K b := by
    apply RealizationCell.ext
    rw [RealizationCell.face_val, hv]
    show ({a, b} : Finset ι).erase a = {b}
    exact Finset.erase_insert (by simpa using hab)
  have h1 : (cell1 K h hab).face (Fin.succ 0) = RealizationCell.vertex K a := by
    apply RealizationCell.ext
    rw [RealizationCell.face_val, hv]
    show ({a, b} : Finset ι).erase b = {a}
    rw [Finset.erase_insert_of_ne hab, Finset.erase_singleton]; rfl
  rw [os1_eq h hab, OrderedSimplicialChain.boundary_single, Fin.sum_univ_succ, Fin.sum_univ_succ,
    Fin.sum_univ_zero, h0, h1]
  simp [sgn, hlt, os0, sub_eq_add_neg]

lemma pair_mem_of_triple {a b c : ι} (h : ({a, b, c} : Finset ι) ∈ K) :
    ({b, c} : Finset ι) ∈ K ∧ ({a, c} : Finset ι) ∈ K ∧ ({a, b} : Finset ι) ∈ K := by
  have hsub : ∀ s : Finset ι, s.Nonempty → s ⊆ {a, b, c} → s ∈ K := fun s hs hsub =>
    K.isRelLowerSet_faces.mem_of_le h hsub hs
  refine ⟨hsub _ (by simp) ?_, hsub _ (by simp) ?_, hsub _ (by simp) ?_⟩ <;>
    intro x hx <;> simp only [Finset.mem_insert, Finset.mem_singleton] at hx ⊢ <;> tauto

lemma boundary_os2_sorted {a b c : ι} (h : ({a, b, c} : Finset ι) ∈ K) (hab : a < b)
    (hbc : b < c) :
    OrderedSimplicialChain.boundary ℤ 1 (os2 K a b c) = os1 K b c - os1 K a c + os1 K a b := by
  have hac := hab.trans hbc
  obtain ⟨hbc', hac', hab'⟩ := pair_mem_of_triple h
  have hv := vertexEmbedding_cell2 h hab hbc
  have h0 : (cell2 K h hab.ne hac.ne hbc.ne).face 0 = cell1 K hbc' hbc.ne := by
    apply RealizationCell.ext
    rw [RealizationCell.face_val, hv]
    show ({a, b, c} : Finset ι).erase a = {b, c}
    exact Finset.erase_insert (by simp [hab.ne, hac.ne])
  have h1 : (cell2 K h hab.ne hac.ne hbc.ne).face (Fin.succ 0) = cell1 K hac' hac.ne := by
    apply RealizationCell.ext
    rw [RealizationCell.face_val, hv]
    show ({a, b, c} : Finset ι).erase b = {a, c}
    rw [Finset.erase_insert_of_ne hab.ne, Finset.erase_insert (by simp [hbc.ne])]
  have h2 : (cell2 K h hab.ne hac.ne hbc.ne).face (Fin.succ (Fin.succ 0)) =
      cell1 K hab' hab.ne := by
    apply RealizationCell.ext
    rw [RealizationCell.face_val, hv]
    show ({a, b, c} : Finset ι).erase c = {a, b}
    rw [Finset.erase_insert_of_ne hac.ne, Finset.erase_insert_of_ne hbc.ne,
      Finset.erase_singleton]; rfl
  rw [os2_eq h hab.ne hac.ne hbc.ne, OrderedSimplicialChain.boundary_single, Fin.sum_univ_succ,
    Fin.sum_univ_succ, Fin.sum_univ_succ, Fin.sum_univ_zero, h0, h1, h2,
    os1_eq hbc' hbc.ne, os1_eq hac' hac.ne, os1_eq hab' hab.ne]
  simp only [sgn, hab, hac, hbc, ↓reduceIte, mul_one]
  simp
  abel

/-- The boundary formula for `⟨a, b, c⟩`. -/
def BdFormula (a b c : ι) : Prop :=
  OrderedSimplicialChain.boundary ℤ 1 (os2 K a b c) = os1 K b c - os1 K a c + os1 K a b

lemma BdFormula.swap₁₂ {a b c : ι} (h : BdFormula (K := K) a b c) : BdFormula (K := K) b a c := by
  unfold BdFormula at *
  rw [os2_swap₁₂, map_neg, h, os1_swap a b]; abel

lemma BdFormula.swap₂₃ {a b c : ι} (h : BdFormula (K := K) a b c) : BdFormula (K := K) a c b := by
  unfold BdFormula at *
  rw [os2_swap₂₃, map_neg, h, os1_swap b c]; abel

/-- `∂⟨a, b, c⟩ = ⟨b, c⟩ - ⟨a, c⟩ + ⟨a, b⟩` for a face of distinct vertices. -/
theorem boundary_os2 {a b c : ι} (h : ({a, b, c} : Finset ι) ∈ K) (hab : a ≠ b) (hac : a ≠ c)
    (hbc : b ≠ c) :
    OrderedSimplicialChain.boundary ℤ 1 (os2 K a b c) = os1 K b c - os1 K a c + os1 K a b := by
  have perm : ∀ x y z : ι, ({x, y, z} : Finset ι) = {a, b, c} →
      ({x, y, z} : Finset ι) ∈ K := fun x y z e => e ▸ h
  change BdFormula a b c
  rcases lt_or_gt_of_ne hab with h1 | h1 <;> rcases lt_or_gt_of_ne hac with h2 | h2 <;>
    rcases lt_or_gt_of_ne hbc with h3 | h3
  · exact boundary_os2_sorted h h1 h3
  · exact BdFormula.swap₂₃ (boundary_os2_sorted (perm a c b (by rw [Finset.pair_comm])) h2 h3)
  · exact absurd (h1.trans h3) (not_lt.mpr h2.le)
  · exact BdFormula.swap₂₃ (BdFormula.swap₁₂ (boundary_os2_sorted (perm c a b (by
      ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto)) h2 h1))
  · exact BdFormula.swap₁₂ (boundary_os2_sorted (perm b a c (Finset.insert_comm _ _ _)) h1 h2)
  · exact absurd (h3.trans h1) (not_lt.mpr h2.le)
  · exact BdFormula.swap₁₂ (BdFormula.swap₂₃ (boundary_os2_sorted (perm b c a (by
      ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto)) h3 h2))
  · exact BdFormula.swap₁₂ (BdFormula.swap₂₃ (BdFormula.swap₁₂ (boundary_os2_sorted
      (perm c b a (by ext x; simp only [Finset.mem_insert, Finset.mem_singleton]; tauto)) h3 h1)))

end CDCompact.Comb.Realization
