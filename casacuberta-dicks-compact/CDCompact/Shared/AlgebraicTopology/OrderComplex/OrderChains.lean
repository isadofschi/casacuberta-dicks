/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import Mathlib
import CDCompact.Shared.AlgebraicTopology.Smith.Abstract
import CDCompact.Shared.AlgebraicTopology.Smith.Permutation
import TauCeti.Algebra.BigOperators.AlternatingSum

/-!
# Chains of the order complex of a poset

For a partial order `α`, the augmented chain complex of its order complex `Δ(α)` uses the same
shifted indexing as `CDCompact.Smith.cd`:
* degree `0` is empty;
* degree `1` is the augmentation point;
* degree `n + 2` holds the strict chains `a₀ < ⋯ < aₙ` (`Chain α n`).

The boundary is the alternating sum of deleted-vertex faces (`od`). Subcomplexes `Δ(P)` for
`P ⊆ α` are the chains supported on chains inside `P` (`inP`).

**Cones** (`exactAt_cone`): if `P` has a least element `a`, then `Δ(P)` is acyclic. The cone
operator `σ ↦ a * σ` prepends `a` and kills chains already starting at `a`, and it satisfies
`∂c + c∂ = id`.

`od_od` (`∂² = 0`) is TauCeti's `sum_neg_one_pow_smul_sum_neg_one_pow_smul_eq_zero`, with
the identity `δ_{j+1} δ_i = δ_i δ_j` for `i ≤ j`.
-/

open Finsupp CDCompact.Smith

namespace CDCompact.Nerve

variable {α : Type} [PartialOrder α]

variable (α) in
/-- Strict chains `a₀ < ⋯ < aₙ`. -/
abbrev Chain (n : ℕ) := {σ : Fin (n + 1) → α // StrictMono σ}

/-- Deleting the `i`-th vertex. -/
def Chain.face {n : ℕ} (σ : Chain α (n + 1)) (i : Fin (n + 2)) : Chain α n :=
  ⟨σ.1 ∘ i.succAbove, σ.2.comp (Fin.strictMono_succAbove i)⟩

/-- There are no chains with more elements than the poset. -/
lemma Chain.isEmpty_of_card_lt {n : ℕ} [Finite α] (h : Nat.card α < n + 1) :
    IsEmpty (Chain α n) :=
  ⟨fun σ => by
    have := Nat.card_le_card_of_injective σ.1 σ.2.injective
    rw [Nat.card_fin] at this
    omega⟩

variable (α) in
/-- Shifted cells of the order complex. -/
abbrev oS : ℕ → Type
  | 0 => PEmpty
  | 1 => PUnit
  | n + 2 => Chain α n

/-- The alternating boundary of one chain. -/
noncomputable def bdChain {n : ℕ} (σ : Chain α (n + 1)) : Chain α n →₀ ℤ :=
  ∑ i : Fin (n + 2), (-1 : ℤ) ^ (i : ℕ) • single (σ.face i) 1

variable (α) in
/-- The augmented boundary of the order complex. -/
noncomputable abbrev od : ∀ m, (oS α (m + 1) →₀ ℤ) →ₗ[ℤ] (oS α m →₀ ℤ)
  | 0 => 0
  | 1 => linearCombination ℤ (fun _ => single PUnit.unit 1)
  | n + 2 => linearCombination ℤ (fun σ : Chain α (n + 1) => bdChain σ)

lemma od_two_single {n : ℕ} (σ : Chain α (n + 1)) (c : ℤ) :
    od α (n + 2) (single σ c) = c • bdChain σ := by
  change linearCombination ℤ _ (single σ c) = _
  rw [linearCombination_single]

lemma od_one_single (v : Chain α 0) (c : ℤ) : od α 1 (single v c) = single PUnit.unit c := by
  change linearCombination ℤ _ (single v c) = _
  rw [linearCombination_single, smul_single_one]

lemma succAbove_comp_succAbove {n : ℕ} {i j : Fin (n + 2)} (h : i ≤ j) (k : Fin (n + 1)) :
    j.succ.succAbove (i.succAbove k) = i.castSucc.succAbove (j.succAbove k) := by
  rcases i with ⟨i, hi⟩
  rcases j with ⟨j, hj⟩
  rcases k with ⟨k, hk⟩
  simp only [Fin.le_def] at h
  simp only [Fin.succAbove, Fin.lt_def, Fin.val_succ, Fin.val_castSucc]
  split_ifs <;> simp_all [Fin.ext_iff] <;> omega

lemma face_face {n : ℕ} (σ : Chain α (n + 2)) {i j : Fin (n + 2)} (h : i ≤ j) :
    (σ.face j.succ).face i = (σ.face i.castSucc).face j := by
  apply Subtype.ext
  funext k
  simp only [Chain.face, Function.comp_apply]
  rw [succAbove_comp_succAbove h]

lemma od_od (m : ℕ) (x : oS α (m + 2) →₀ ℤ) : od α m (od α (m + 1) x) = 0 := by
  match m with
  | 0 => ext s; exact isEmptyElim s
  | 1 =>
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single σ c =>
      change od α 1 (od α 2 (single (σ : Chain α 1) c)) = 0
      rw [od_two_single, map_zsmul, bdChain, map_sum]
      simp [Fin.sum_univ_two]
  | n + 2 =>
    induction x using Finsupp.induction_linear with
    | zero => simp
    | add x y hx hy => rw [map_add, map_add, hx, hy, add_zero]
    | single σ c =>
      change od α (n + 2) (od α (n + 3) (single (σ : Chain α (n + 2)) c)) = 0
      rw [od_two_single, map_zsmul, bdChain, map_sum]
      have h := TauCeti.sum_neg_one_pow_smul_sum_neg_one_pow_smul_eq_zero
        (fun i j => single ((σ.face i).face j) (1 : ℤ)) (fun i j hij => by
          simp only [face_face σ hij])
      simp only [map_zsmul]
      have e : ∀ x : Fin (n + 3), (-1 : ℤ) ^ (x : ℕ) • od α (n + 2) (single (σ.face x) 1) =
          (-1 : ℤ) ^ (x : ℕ) • ∑ j : Fin (n + 2), (-1 : ℤ) ^ (j : ℕ) •
            single ((σ.face x).face j) (1 : ℤ) := fun x => by
        rw [od_two_single, one_smul, bdChain]
      rw [Finset.sum_congr rfl (fun x _ => e x), h, smul_zero]

/-! ### Subcomplexes `Δ(P)` -/

/-- Shifted cells lying in `P`. -/
def inP (P : Set α) : ∀ m, Set (oS α m)
  | 0 => Set.univ
  | 1 => Set.univ
  | _ + 2 => {σ | ∀ i, σ.1 i ∈ P}

lemma face_mem {P : Set α} {n : ℕ} {σ : Chain α (n + 1)} (hσ : ∀ i, σ.1 i ∈ P)
    (i : Fin (n + 2)) : ∀ k, (σ.face i).1 k ∈ P := fun _ => hσ _

lemma od_mem_inP (P : Set α) (m : ℕ) {x : oS α (m + 1) →₀ ℤ}
    (hx : x ∈ supported ℤ ℤ (inP P (m + 1))) : od α m x ∈ supported ℤ ℤ (inP P m) := by
  match m with
  | 0 => exact (mem_supported ℤ _).mpr fun s _ => Set.mem_univ s
  | 1 => exact (mem_supported ℤ _).mpr fun s _ => Set.mem_univ s
  | n + 2 =>
    refine map_mem_of_supported _ _ (fun σ hσ => ?_) x hx
    change linearCombination ℤ _ (single σ 1) ∈ supported ℤ ℤ (inP P (n + 2))
    rw [linearCombination_single, one_smul]
    change bdChain σ ∈ supported ℤ ℤ {τ : Chain α n | ∀ i, τ.1 i ∈ P}
    refine Submodule.sum_mem _ fun i _ => Submodule.smul_mem _ _ ?_
    exact single_mem_supported ℤ (1 : ℤ) (face_mem hσ i)

/-! ### Cones -/

section Cone

variable {P : Set α} {a : α}

/-- Prepending the apex. -/
def Chain.cons {n : ℕ} (a : α) (σ : Chain α n) (h : a < σ.1 0) : Chain α (n + 1) :=
  ⟨Fin.cons a σ.1, by
    refine Fin.strictMono_iff_lt_succ.mpr fun i => ?_
    refine Fin.cases ?_ (fun j => ?_) i
    · simpa using h
    · simpa [Fin.cons_succ] using σ.2 (Fin.castSucc_lt_succ (i := j))⟩

/-- The one-vertex chain. -/
def vtx (a : α) : Chain α 0 :=
  ⟨fun _ => a, fun i j hij => absurd (Subsingleton.elim (α := Fin 1) i j ▸ hij) (lt_irrefl _)⟩

open Classical in
variable (a) in
/-- The cone operator, raising degree by one. -/
noncomputable def cone : ∀ m, (oS α m →₀ ℤ) →ₗ[ℤ] (oS α (m + 1) →₀ ℤ)
  | 0 => 0
  | 1 => linearCombination ℤ (fun _ => single (vtx a) 1)
  | n + 2 => linearCombination ℤ (fun σ : Chain α n =>
      if h : a < σ.1 0 then single (Chain.cons a σ h) 1 else 0)

lemma cone_mem (ha : a ∈ P) (m : ℕ) {x : oS α m →₀ ℤ} (hx : x ∈ supported ℤ ℤ (inP P m)) :
    cone a m x ∈ supported ℤ ℤ (inP P (m + 1)) := by
  classical
  match m with
  | 0 =>
    have : x = 0 := by ext s; exact isEmptyElim s
    subst this
    rw [map_zero]
    exact zero_mem _
  | 1 =>
    refine map_mem_of_supported _ _ (fun _ _ => ?_) x hx
    change linearCombination ℤ _ (single _ 1) ∈ _
    rw [linearCombination_single, one_smul]
    exact single_mem_supported ℤ (1 : ℤ) fun _ => ha
  | n + 2 =>
    refine map_mem_of_supported _ _ (fun σ hσ => ?_) x hx
    change linearCombination ℤ _ (single σ 1) ∈ _
    rw [linearCombination_single, one_smul]
    split_ifs with h
    · refine single_mem_supported ℤ 1 fun i => ?_
      refine Fin.cases ?_ (fun j => ?_) i
      · simpa [Chain.cons] using ha
      · simpa [Chain.cons] using hσ j
    · exact zero_mem _

lemma cons_face_zero {n : ℕ} (σ : Chain α n) (h : a < σ.1 0) :
    (Chain.cons a σ h).face 0 = σ := by
  apply Subtype.ext; funext k
  simp [Chain.face, Chain.cons, Fin.succAbove_zero]

lemma cons_face_succ {n : ℕ} (σ : Chain α (n + 1)) (h : a < σ.1 0) (j : Fin (n + 2))
    (h' : a < (σ.face j).1 0) : (Chain.cons a σ h).face j.succ = Chain.cons a (σ.face j) h' := by
  apply Subtype.ext; funext k
  refine Fin.cases ?_ (fun k => ?_) k
  · simp [Chain.face, Chain.cons]
  · simp [Chain.face, Chain.cons, Fin.removeNth]

lemma cons_face_zero_eq {n : ℕ} (σ : Chain α (n + 1)) (h0 : σ.1 0 = a)
    (h : a < (σ.face 0).1 0) : Chain.cons a (σ.face 0) h = σ := by
  apply Subtype.ext; funext k
  refine Fin.cases ?_ (fun k => ?_) k
  · simp [Chain.cons, h0]
  · simp [Chain.face, Chain.cons, Fin.succAbove_zero]

lemma cone_single_pos {n : ℕ} (σ : Chain α n) (h : a < σ.1 0) :
    cone a (n + 2) (single σ 1) = single (Chain.cons a σ h) 1 := by
  classical
  change linearCombination ℤ _ (single σ 1) = _
  rw [linearCombination_single, one_smul, dite_eq_left_of_eq_true (eq_true h)]

lemma cone_single_neg {n : ℕ} (σ : Chain α n) (h : ¬ a < σ.1 0) :
    cone a (n + 2) (single σ 1) = 0 := by
  classical
  change linearCombination ℤ _ (single σ 1) = _
  rw [linearCombination_single, one_smul, dite_eq_right_of_eq_false (eq_false h)]

lemma face_zero_gt {n : ℕ} (σ : Chain α (n + 1)) (i : Fin (n + 2)) (h : a < σ.1 0) :
    a < (σ.face i).1 0 :=
  lt_of_lt_of_le h (σ.2.monotone (Fin.zero_le _))

/-- **The cone identity** `∂c + c∂ = id` on `Δ(P)`, `a` least in `P`. -/
theorem cone_identity (hleast : ∀ x ∈ P, a ≤ x) (m : ℕ)
    {x : oS α (m + 1) →₀ ℤ} (hx : x ∈ supported ℤ ℤ (inP P (m + 1))) :
    od α (m + 1) (cone a (m + 1) x) + cone a m (od α m x) = x := by
  classical
  let L : (oS α (m + 1) →₀ ℤ) →ₗ[ℤ] (oS α (m + 1) →₀ ℤ) :=
    od α (m + 1) ∘ₗ cone a (m + 1) + cone a m ∘ₗ od α m - LinearMap.id
  suffices hL : L x ∈ (⊥ : Submodule ℤ _) by
    have := (Submodule.mem_bot ℤ).mp hL
    simpa [L, sub_eq_zero] using this
  refine map_mem_of_supported L ⊥ (fun σ hσ => ?_) x hx
  rw [Submodule.mem_bot]
  simp only [L, LinearMap.sub_apply, LinearMap.add_apply, LinearMap.comp_apply, LinearMap.id_apply,
    sub_eq_zero]
  match m with
  | 0 =>
    change od α 1 (linearCombination ℤ _ (single σ 1)) + cone a 0 (od α 0 (single σ 1)) = _
    rw [linearCombination_single, one_smul, od_one_single,
      show od α 0 (single σ 1) = 0 from rfl, map_zero, add_zero]
  | 1 =>
    have hσP : σ.1 0 ∈ P := hσ 0
    by_cases h : a < σ.1 0
    · change od α 2 (cone a 2 (single (σ : Chain α 0) 1)) + cone a 1 (od α 1 (single σ 1)) = _
      rw [cone_single_pos σ h, od_two_single, one_smul, od_one_single]
      change bdChain _ + linearCombination ℤ _ (single PUnit.unit 1) = _
      rw [linearCombination_single, one_smul, bdChain, Fin.sum_univ_two]
      have h0 : (Chain.cons a σ h).face 0 = σ := cons_face_zero σ h
      have h1 : (Chain.cons a σ h).face 1 = vtx a := by
        apply Subtype.ext; funext k
        have hk : k = 0 := Subsingleton.elim (α := Fin 1) k 0
        subst hk
        simp [Chain.face, Chain.cons, vtx]
      rw [h0, h1]
      simp
    · have heq : σ.1 0 = a := ((hleast _ hσP).eq_of_not_lt h).symm
      change od α 2 (cone a 2 (single (σ : Chain α 0) 1)) + cone a 1 (od α 1 (single σ 1)) = _
      rw [cone_single_neg σ h, map_zero, zero_add, od_one_single]
      change linearCombination ℤ _ (single PUnit.unit 1) = _
      rw [linearCombination_single, one_smul]
      congr 1
      apply Subtype.ext; funext k
      have hk : k = 0 := Subsingleton.elim (α := Fin 1) k 0
      subst hk
      exact heq.symm
  | n + 2 =>
    have hσP : σ.1 0 ∈ P := hσ 0
    change od α (n + 3) (cone a (n + 3) (single (σ : Chain α (n + 1)) 1)) +
      cone a (n + 2) (od α (n + 2) (single σ 1)) = _
    rw [od_two_single, one_smul, bdChain, map_sum]
    by_cases h : a < σ.1 0
    · rw [cone_single_pos σ h, od_two_single, one_smul, bdChain, Fin.sum_univ_succ,
        cons_face_zero σ h]
      have e1 : ∀ j : Fin (n + 2), (-1 : ℤ) ^ (j.succ : ℕ) •
          single ((Chain.cons a σ h).face j.succ) (1 : ℤ) =
          - ((-1 : ℤ) ^ (j : ℕ) • single (Chain.cons a (σ.face j) (face_zero_gt σ j h)) 1) := by
        intro j
        rw [cons_face_succ σ h j (face_zero_gt σ j h), Fin.val_succ, pow_succ]
        simp
      have e2 : ∀ j : Fin (n + 2), cone a (n + 2) ((-1 : ℤ) ^ (j : ℕ) • single (σ.face j) 1) =
          (-1 : ℤ) ^ (j : ℕ) • single (Chain.cons a (σ.face j) (face_zero_gt σ j h)) 1 := by
        intro j
        rw [map_zsmul, cone_single_pos _ (face_zero_gt σ j h)]
      simp only [Fin.val_zero, pow_zero, one_smul, e1, e2, Finset.sum_neg_distrib]
      abel
    · have heq : σ.1 0 = a := ((hleast _ hσP).eq_of_not_lt h).symm
      rw [cone_single_neg σ h, map_zero, zero_add, Fin.sum_univ_succ]
      have hpos : a < (σ.face 0).1 0 := by
        rw [← heq]
        exact σ.2 (show (0 : Fin (n + 2)) < (0 : Fin (n + 2)).succAbove (0 : Fin (n + 1)) by
          rw [Fin.succAbove_zero]; exact Fin.succ_pos 0)
      have e3 : ∀ j : Fin (n + 1), cone a (n + 2) ((-1 : ℤ) ^ (j.succ : ℕ) •
          single (σ.face j.succ) 1) = 0 := by
        intro j
        rw [map_zsmul, cone_single_neg, smul_zero]
        simp [Chain.face, heq]
      rw [Finset.sum_eq_zero fun j _ => e3 j, add_zero, map_zsmul, cone_single_pos _ hpos,
        cons_face_zero_eq σ heq hpos]
      simp

/-- **Cones are acyclic.** -/
theorem exactAt_cone (ha : a ∈ P) (hleast : ∀ x ∈ P, a ≤ x) (m : ℕ) :
    ExactAt (od α) (fun n => supported ℤ ℤ (inP P n)) m := by
  intro z hz hdz
  refine ⟨cone a (m + 1) z, cone_mem ha (m + 1) hz, ?_⟩
  have := cone_identity hleast m hz
  rwa [hdz, map_zero, add_zero] at this

end Cone

end CDCompact.Nerve
