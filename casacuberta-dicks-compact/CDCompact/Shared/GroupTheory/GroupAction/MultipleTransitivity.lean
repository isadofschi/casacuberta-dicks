/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib

/-!
# Pointwise stabilizers in multiply transitive actions

* `exists_smul_eq_of_injective`: in an `n`-pretransitive action, any two injective `n`-tuples
  are related by a group element.
* `fixingSubgroup_le_sup_fixingSubgroup_insert`: if `a ≠ b` lie outside `T` and the pointwise
  stabilizers `G_(T ∪ p)` (for `p ∉ T`) are transitive on the points outside `T ∪ p`, then
  `G_(T) ≤ G_(T ∪ a) ⊔ G_(T ∪ b)`.
* `exists_mem_fixingSubgroup_insert_smul_eq`: in a `4`-transitive action, `G_(T ∪ p)` is
  transitive on the complement of `T ∪ p` whenever `|T| ≤ 2`.
* `iSup_fixingSubgroup_image_ne_eq_top`: in a `4`-transitive action on at least `5` points, the
  pointwise stabilizers of the four `3`-subsets of four distinct points generate `G`.
-/

open Set

namespace MulAction

variable {G S : Type*} [Group G] [MulAction G S]

theorem exists_smul_eq_of_injective {n : ℕ} [IsMultiplyPretransitive G S n] (x y : Fin n → S)
    (hx : Function.Injective x) (hy : Function.Injective y) : ∃ g : G, ∀ i, g • x i = y i := by
  obtain ⟨g, hg⟩ := exists_smul_eq G (⟨x, hx⟩ : Fin n ↪ S) ⟨y, hy⟩
  refine ⟨g, fun i => ?_⟩
  have := congrArg (fun f : Fin n ↪ S => f i) hg
  simpa [Function.Embedding.smul_apply] using this

/-- If `a ≠ b` lie outside `T` and the pointwise stabilizers `G_(T ∪ p)` are transitive enough,
then `G_(T) ≤ G_(T ∪ a) ⊔ G_(T ∪ b)`. -/
theorem fixingSubgroup_le_sup_fixingSubgroup_insert (T : Set S) {a b d : S} (ha : a ∉ T)
    (hb : b ∉ T) (hab : a ≠ b)
    (hd : d ∉ T) (hda : d ≠ a) (hdb : d ≠ b)
    (hTr : ∀ p x y : S, p ∉ T → x ∉ T → y ∉ T → x ≠ p → y ≠ p →
      ∃ m ∈ fixingSubgroup G (insert p T), m • x = y) :
    fixingSubgroup G T ≤ fixingSubgroup G (insert a T) ⊔ fixingSubgroup G (insert b T) := by
  set M := fixingSubgroup G (insert a T) ⊔ fixingSubgroup G (insert b T)
  have hMT : M ≤ fixingSubgroup G T :=
    sup_le (fixingSubgroup_antitone _ _ (subset_insert _ _))
      (fixingSubgroup_antitone _ _ (subset_insert _ _))
  intro g hg
  have hg' := (mem_fixingSubgroup_iff G).mp hg
  have hc : g • a ∉ T := by
    intro hc
    have h2 : g • a = a := smul_left_cancel g (hg' _ hc)
    exact ha (h2 ▸ hc)
  obtain ⟨m, hmM, hma⟩ : ∃ m ∈ M, m • a = g • a := by
    by_cases hcb : g • a = b
    · obtain ⟨m1, hm1, h1⟩ := hTr b a d hb ha hd hab hdb
      obtain ⟨m2, hm2, h2⟩ := hTr a d b ha hd hb hda hab.symm
      refine ⟨m2 * m1, M.mul_mem (le_sup_left (a := fixingSubgroup G (insert a T)) hm2)
        (le_sup_right (b := fixingSubgroup G (insert b T)) hm1), ?_⟩
      rw [mul_smul, h1, h2, hcb]
    · obtain ⟨m, hm, h⟩ := hTr b a (g • a) hb ha hc hab hcb
      exact ⟨m, le_sup_right (b := fixingSubgroup G (insert b T)) hm, h⟩
  have hmT := (mem_fixingSubgroup_iff G).mp (hMT hmM)
  have hrest : m⁻¹ * g ∈ fixingSubgroup G (insert a T) := by
    rw [mem_fixingSubgroup_iff]
    rintro y (rfl | hy)
    · rw [mul_smul, ← hma, inv_smul_smul]
    · rw [mul_smul, hg' y hy, inv_smul_eq_iff, hmT y hy]
  have : g = m * (m⁻¹ * g) := by group
  rw [this]
  exact M.mul_mem hmM (le_sup_left (a := fixingSubgroup G (insert a T)) hrest)

variable [Finite S]

/-- In a `4`-transitive action on at least `4` points, `G_(T ∪ p)` is transitive on the
complement of `T ∪ p` whenever `|T| ≤ 2`. -/
theorem exists_mem_fixingSubgroup_insert_smul_eq [IsMultiplyPretransitive G S 4]
    (hS : 4 ≤ Nat.card S) (T : Finset S) (hT : T.card ≤ 2) (p x y : S) (hp : p ∉ T) (hx : x ∉ T) (hy : y ∉ T) (hxp : x ≠ p)
    (hyp : y ≠ p) : ∃ m ∈ fixingSubgroup G (insert p (T : Set S)), m • x = y := by
  classical
  interval_cases hc : T.card
  · have : IsMultiplyPretransitive G S 2 := isMultiplyPretransitive_of_le (n := 4) (by norm_num) hS
    rw [Finset.card_eq_zero] at hc
    subst hc
    obtain ⟨g, hg⟩ := exists_smul_eq_of_injective (G := G) ![p, x] ![p, y]
      (by intro i j h; fin_cases i <;> fin_cases j <;> simp_all [eq_comm])
      (by intro i j h; fin_cases i <;> fin_cases j <;> simp_all [eq_comm])
    refine ⟨g, ?_, by simpa using hg 1⟩
    rw [mem_fixingSubgroup_iff]
    intro z hz
    simp only [Finset.coe_empty, insert_empty_eq, mem_singleton_iff] at hz
    subst hz
    simpa using hg 0
  · have : IsMultiplyPretransitive G S 3 := isMultiplyPretransitive_of_le (n := 4) (by norm_num) hS
    obtain ⟨t, rfl⟩ := Finset.card_eq_one.mp hc
    simp only [Finset.mem_singleton] at hp hx hy
    obtain ⟨g, hg⟩ := exists_smul_eq_of_injective (G := G) ![t, p, x] ![t, p, y]
      (by intro i j h; fin_cases i <;> fin_cases j <;> simp_all [eq_comm])
      (by intro i j h; fin_cases i <;> fin_cases j <;> simp_all [eq_comm])
    refine ⟨g, ?_, by simpa using hg 2⟩
    rw [mem_fixingSubgroup_iff]
    intro z hz
    simp only [Finset.coe_singleton, mem_insert_iff, mem_singleton_iff] at hz
    rcases hz with rfl | rfl
    · simpa using hg 1
    · simpa using hg 0
  · obtain ⟨t, u, htu, rfl⟩ := Finset.card_eq_two.mp hc
    simp only [Finset.mem_insert, Finset.mem_singleton, not_or] at hp hx hy
    obtain ⟨g, hg⟩ := exists_smul_eq_of_injective (G := G) ![t, u, p, x] ![t, u, p, y]
      (by intro i j h; fin_cases i <;> fin_cases j <;> simp_all [eq_comm])
      (by intro i j h; fin_cases i <;> fin_cases j <;> simp_all [eq_comm])
    refine ⟨g, ?_, by simpa using hg 3⟩
    rw [mem_fixingSubgroup_iff]
    intro z hz
    simp only [Finset.coe_insert, Finset.coe_singleton, mem_insert_iff, mem_singleton_iff] at hz
    rcases hz with rfl | rfl | rfl
    · simpa using hg 2
    · simpa using hg 0
    · simpa using hg 1

/-- In a `4`-transitive action on at least `5` points, the pointwise stabilizers of the
`3`-subsets of four distinct points generate `G`. -/
theorem iSup_fixingSubgroup_image_ne_eq_top [Finite S] [IsMultiplyPretransitive G S 4]
    (hS : 5 ≤ Nat.card S) (e : Fin 4 ↪ S) :
    (⨆ i : Fin 4, fixingSubgroup G (e '' {j | j ≠ i})) = ⊤ := by
  classical
  have := Fintype.ofFinite S
  set H := fun i : Fin 4 => fixingSubgroup G (e '' {j | j ≠ i})
  have hS4 : 4 ≤ Nat.card S := by omega
  have key : ∀ k, ∀ J : Finset (Fin 4), J.card + k = 3 →
      fixingSubgroup G (e '' (J : Set (Fin 4))) ≤ ⨆ i, H i := by
    intro k
    induction k with
    | zero =>
      intro J hJ
      have hc : Jᶜ.card = 1 := by rw [Finset.card_compl]; simp at hJ ⊢; omega
      obtain ⟨i, hi⟩ := Finset.card_eq_one.mp hc
      have : (J : Set (Fin 4)) = {j | j ≠ i} := by
        ext j
        have := congrArg (j ∈ ·) hi
        simp only [Finset.mem_compl, Finset.mem_singleton, eq_iff_iff] at this
        simp only [Finset.mem_coe, mem_setOf_eq]
        tauto
      rw [this]
      exact le_iSup H i
    | succ k ih =>
      intro J hJ
      have hc : 1 < Jᶜ.card := by rw [Finset.card_compl]; simp; omega
      obtain ⟨a, ha, b, hb, hab⟩ := Finset.one_lt_card.mp hc
      rw [Finset.mem_compl] at ha hb
      set T := J.image e
      have hTJ : (T : Set S) = e '' (J : Set (Fin 4)) := Finset.coe_image
      have hTcard : T.card ≤ 2 := Finset.card_image_le.trans (by omega)
      have heJ : ∀ {c}, c ∉ J → e c ∉ T := by
        intro c hc hcT
        obtain ⟨c', hc', he⟩ := Finset.mem_image.mp hcT
        exact hc (e.injective he ▸ hc')
      -- a point outside `T ∪ {e a, e b}`
      obtain ⟨d, -, hd⟩ := Finset.exists_mem_notMem_of_card_lt_card
        (s := insert (e a) (insert (e b) T)) (t := Finset.univ (α := S)) (by
          rw [Finset.card_univ, ← Nat.card_eq_fintype_card]
          refine lt_of_le_of_lt (Finset.card_insert_le _ _) ?_
          have := Finset.card_insert_le (e b) T
          omega)
      simp only [Finset.mem_insert, not_or] at hd
      obtain ⟨hda, hdb, hdT⟩ := hd
      have hle := fixingSubgroup_le_sup_fixingSubgroup_insert (G := G) (T : Set S) (a := e a)
        (b := e b) (d := d)
        (by simpa using heJ ha) (by simpa using heJ hb) (fun h => hab (e.injective h))
        (by simpa using hdT) hda hdb
        (fun p x y hp hx hy hxp hyp => exists_mem_fixingSubgroup_insert_smul_eq hS4 T hTcard p x
          y
          (by simpa using hp) (by simpa using hx) (by simpa using hy) hxp hyp)
      rw [hTJ] at hle
      refine hle.trans (sup_le ?_ ?_)
      · rw [← image_insert_eq, ← Finset.coe_insert]
        exact ih _ (by rw [Finset.card_insert_of_notMem ha]; omega)
      · rw [← image_insert_eq, ← Finset.coe_insert]
        exact ih _ (by rw [Finset.card_insert_of_notMem hb]; omega)
  have := key 3 ∅ (by simp)
  simp only [Finset.coe_empty, image_empty] at this
  rw [eq_top_iff]
  refine le_trans ?_ this
  intro g _
  rw [mem_fixingSubgroup_iff]
  simp

end MulAction
