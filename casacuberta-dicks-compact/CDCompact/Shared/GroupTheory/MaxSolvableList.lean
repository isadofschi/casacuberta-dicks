/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.GroupTheory.SubgroupConj
import CDCompact.Shared.GroupTheory.MaxSolvable
import CDCompact.Shared.GroupTheory.Subgroup.Card

/-!
# Maximal solvable subgroups from a conjugacy-form subgroup list

Let `M : Fin n → Subgroup G` be a list of subgroups of a finite group `G` such that
* each `M i` is solvable,
* every solvable subgroup of `G` lies in a conjugate of some `M i`,
* no `M i` lies in a conjugate of `M j` for `j ≠ i` (`SolvList`).

Then the `M i` are maximal solvable, every maximal solvable subgroup is conjugate to some `M i`,
and the `M i` are pairwise nonconjugate (`SolvList.isMaxSolvable`, `SolvList.cover_maxSolv`,
`SolvList.nonconj`).

Intersections of maximal solvable subgroups reduce to intersections of one listed subgroup or
candidate with one conjugate of a listed subgroup (`InterList`, `InterList.inter`): a set of
subgroups that contains all maximal solvables and is closed under `· ⊓ L` for `L` maximal
solvable contains every intersection of a nonempty family of maximal solvables
(`Subgroup.sInf_induction_of_isMaxSolvable`).
-/

open Subgroup (conjugateBy conjugateBy_bot conjugateBy_conjugateBy_inv conjugateBy_eq_of_le_conjugateBy conjugateBy_inf conjugateBy_mul conjugateBy_one)
open Subgroup (IsMaxSolvable isMaxSolvable_conjugateBy)

namespace CDCompact.MaxSolvable


variable {G : Type} [Group G]

/-! ### Lists of maximal solvable representatives -/

/-- **Conjugacy-form list of maximal solvable representatives.** -/
structure SolvList {n : ℕ} (M : Fin n → Subgroup G) : Prop where
  /-- each listed subgroup is solvable -/
  solv : ∀ i, Group.IsSolvable (M i)
  /-- every solvable subgroup lies in a conjugate of a listed one -/
  cover : ∀ S : Subgroup G, Group.IsSolvable S → ∃ i g, S ≤ conjugateBy g (M i)
  /-- `M i` lies in no conjugate of a different `M j` -/
  not_le : ∀ i j (g : G), i ≠ j → ¬ M i ≤ conjugateBy g (M j)

/-- The `cover` field from a Dickson-type list: every subgroup lies in a conjugate of some `M i`
or is nonsolvable. -/
lemma cover_of_or {n : ℕ} {M : Fin n → Subgroup G}
    (h : ∀ H : Subgroup G, (∃ i g, H ≤ conjugateBy g (M i)) ∨ ¬ Group.IsSolvable H) :
    ∀ S : Subgroup G, Group.IsSolvable S → ∃ i g, S ≤ conjugateBy g (M i) :=
  fun S hS => (h S).resolve_right (not_not.mpr hS)

/-- The `cover` field from the maximal solvable subgroups alone (finite `G`). -/
lemma cover_of_isMaxSolvable [Finite G] {n : ℕ} {M : Fin n → Subgroup G}
    (h : ∀ L : Subgroup G, IsMaxSolvable L → ∃ i g, L ≤ conjugateBy g (M i)) :
    ∀ S : Subgroup G, Group.IsSolvable S → ∃ i g, S ≤ conjugateBy g (M i) := by
  intro S hS
  obtain ⟨L, hSL, hL⟩ := Subgroup.exists_isMaxSolvable_ge hS
  obtain ⟨i, g, hi⟩ := h L hL
  exact ⟨i, g, hSL.trans hi⟩

namespace SolvList

variable [Finite G] {n : ℕ} {M : Fin n → Subgroup G} (hM : SolvList M)
include hM

/-- `M i ≤ g M j g⁻¹` forces `i = j` and equality. -/
lemma eq_of_le_cj {i j : Fin n} {g : G} (h : M i ≤ conjugateBy g (M j)) : i = j ∧ conjugateBy g (M j) = M i := by
  have hij : i = j := by
    by_contra hne
    exact hM.not_le i j g hne h
  subst hij
  exact ⟨rfl, conjugateBy_eq_of_le_conjugateBy h⟩

/-- **`maxSolv`**: each listed subgroup is maximal solvable. -/
theorem isMaxSolvable (i : Fin n) : IsMaxSolvable (M i) := by
  refine ⟨hM.solv i, fun S hS hSs => ?_⟩
  obtain ⟨j, g, hj⟩ := hM.cover S hSs
  obtain ⟨-, he⟩ := hM.eq_of_le_cj (hS.trans hj)
  exact le_antisymm (he ▸ hj) hS

/-- **`cover`**: every maximal solvable subgroup is conjugate to a listed one. -/
theorem cover_maxSolv (L : Subgroup G) (hL : IsMaxSolvable L) : ∃ i g, L = conjugateBy g (M i) := by
  obtain ⟨i, g, hi⟩ := hM.cover L hL.1
  exact ⟨i, g, (hL.eq_of_le (isMaxSolvable_conjugateBy (hM.isMaxSolvable i) g) hi).symm⟩

/-- **`nonconj`**: the listed subgroups are pairwise nonconjugate. -/
theorem nonconj (g : G) (i j : Fin n) (h : conjugateBy g (M i) = M j) : i = j :=
  ((hM.eq_of_le_cj h.ge).1).symm

/-- Maximal solvable subgroups are exactly the conjugates of the listed ones. -/
theorem isMaxSolvable_iff (L : Subgroup G) : IsMaxSolvable L ↔ ∃ i g, L = conjugateBy g (M i) :=
  ⟨hM.cover_maxSolv L, by rintro ⟨i, g, rfl⟩; exact isMaxSolvable_conjugateBy (hM.isMaxSolvable i) g⟩

/-- A solvable subgroup containing a conjugate of `M i` equals it. -/
theorem eq_of_cj_le {i : Fin n} {g : G} {S : Subgroup G} (hle : conjugateBy g (M i) ≤ S)
    (hS : Group.IsSolvable S) : S = conjugateBy g (M i) :=
  (isMaxSolvable_conjugateBy (hM.isMaxSolvable i) g).2 S hle hS

end SolvList

/-! ### Intersections -/

/-- The admissible intersections: `⊥`, conjugates of listed maximal solvables, conjugates of
candidates. -/
def Adm {n k : ℕ} (M : Fin n → Subgroup G) (Hc : Fin k → Subgroup G) (X : Subgroup G) : Prop :=
  X = ⊥ ∨ (∃ i g, X = conjugateBy g (M i)) ∨ ∃ j g, X = conjugateBy g (Hc j)

lemma Adm.conjugateBy {n k : ℕ} {M : Fin n → Subgroup G} {Hc : Fin k → Subgroup G} {X : Subgroup G}
    (h : Adm M Hc X) (a : G) : Adm M Hc (conjugateBy a X) := by
  rcases h with rfl | ⟨i, g, rfl⟩ | ⟨j, g, rfl⟩
  · exact Or.inl (conjugateBy_bot a)
  · exact Or.inr (Or.inl ⟨i, a * g, by rw [conjugateBy_mul]⟩)
  · exact Or.inr (Or.inr ⟨j, a * g, by rw [conjugateBy_mul]⟩)

/-- **Two-term intersection data.** Intersections of a listed maximal solvable `M i`, or of a
candidate `Hc j`, with a conjugate of a listed `M i'` that does not contain it, are trivial or
conjugate to a candidate. (Conjugating, these are all intersections `X ⊓ L` with `X` admissible
and `L` maximal solvable.) -/
structure InterList {n k : ℕ} (M : Fin n → Subgroup G) (Hc : Fin k → Subgroup G) : Prop where
  max_max : ∀ (i i' : Fin n) (g : G), ¬ M i ≤ conjugateBy g (M i') →
    M i ⊓ conjugateBy g (M i') = ⊥ ∨ ∃ (j : Fin k) (h : G), M i ⊓ conjugateBy g (M i') = conjugateBy h (Hc j)
  cand_max : ∀ (j : Fin k) (i : Fin n) (g : G), ¬ Hc j ≤ conjugateBy g (M i) →
    Hc j ⊓ conjugateBy g (M i) = ⊥ ∨ ∃ (j' : Fin k) (h : G), Hc j ⊓ conjugateBy g (M i) = conjugateBy h (Hc j')

namespace InterList

variable [Finite G] {n k : ℕ} {M : Fin n → Subgroup G} {Hc : Fin k → Subgroup G}

/-- Admissible subgroups are closed under intersection with maximal solvables. -/
theorem adm_inf (hM : SolvList M) (hI : InterList M Hc) {X L : Subgroup G} (hX : Adm M Hc X)
    (hL : IsMaxSolvable L) : Adm M Hc (X ⊓ L) := by
  obtain ⟨i', b, rfl⟩ := hM.cover_maxSolv L hL
  rcases hX with rfl | ⟨i, a, rfl⟩ | ⟨j, a, rfl⟩
  · exact Or.inl (bot_inf_eq _)
  · -- `a M i a⁻¹ ⊓ b M i' b⁻¹ = a (M i ⊓ (a⁻¹ b) M i' (a⁻¹ b)⁻¹) a⁻¹`
    have he : conjugateBy a (M i) ⊓ conjugateBy b (M i') = conjugateBy a (M i ⊓ conjugateBy (a⁻¹ * b) (M i')) := by
      rw [conjugateBy_inf, conjugateBy_mul, conjugateBy_conjugateBy_inv]
    rw [he]
    refine Adm.conjugateBy ?_ a
    by_cases hle : M i ≤ conjugateBy (a⁻¹ * b) (M i')
    · rw [inf_eq_left.mpr hle]; exact Or.inr (Or.inl ⟨i, 1, (conjugateBy_one _).symm⟩)
    · rcases hI.max_max i i' _ hle with h | ⟨j, h, hj⟩
      · exact Or.inl h
      · exact Or.inr (Or.inr ⟨j, h, hj⟩)
  · have he : conjugateBy a (Hc j) ⊓ conjugateBy b (M i') = conjugateBy a (Hc j ⊓ conjugateBy (a⁻¹ * b) (M i')) := by
      rw [conjugateBy_inf, conjugateBy_mul, conjugateBy_conjugateBy_inv]
    rw [he]
    refine Adm.conjugateBy ?_ a
    by_cases hle : Hc j ≤ conjugateBy (a⁻¹ * b) (M i')
    · rw [inf_eq_left.mpr hle]; exact Or.inr (Or.inr ⟨j, 1, (conjugateBy_one _).symm⟩)
    · rcases hI.cand_max j i' _ hle with h | ⟨j', h, hj⟩
      · exact Or.inl h
      · exact Or.inr (Or.inr ⟨j', h, hj⟩)

/-- **`inter`**: an intersection of a nonempty family of maximal solvable subgroups that is not
maximal solvable is trivial or conjugate to a candidate. -/
theorem inter (hM : SolvList M) (hI : InterList M Hc) (𝓜 : Set (Subgroup G)) (hne : 𝓜.Nonempty)
    (hmax : ∀ L ∈ 𝓜, IsMaxSolvable L) (hnot : ¬ IsMaxSolvable (sInf 𝓜)) :
    sInf 𝓜 = ⊥ ∨ ∃ (j : Fin k) (g : G), sInf 𝓜 = conjugateBy g (Hc j) := by
  have h := Subgroup.sInf_induction_of_isMaxSolvable (Adm M Hc)
    (fun L hL => Or.inr (Or.inl (hM.cover_maxSolv L hL)))
    (fun X L hX hL => hI.adm_inf hM hX hL) 𝓜 hne hmax
  rcases h with h | ⟨i, g, hi⟩ | h
  · exact Or.inl h
  · exact absurd (hi ▸ isMaxSolvable_conjugateBy (hM.isMaxSolvable i) g) hnot
  · exact Or.inr h

end InterList

end CDCompact.MaxSolvable
