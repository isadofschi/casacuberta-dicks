/-
Copyright (c) 2026 Iván Sadofschi Costa. All rights reserved.
Released under Apache 2.0 license as described in the file LICENSE.
Authors: Iván Sadofschi Costa, Claude (Anthropic)
-/
import CDCompact.Shared.AlgebraicTopology.Smith.Abstract
import CDCompact.Shared.AlgebraicTopology.Smith.Permutation
import CDCompact.Shared.LinearAlgebra.Finsupp.Supported

/-!
# The staircase lemma: complexes filtered by columns with exact diagonal parts are exact

Let `d` be a differential on `S n →₀ ℤ` and `col : S n → ℕ` a column function such that `d`
does not increase columns (`hd`). Suppose the diagonal parts are exact in the following sense
(`hdiag`): every chain `z` in column `c` whose boundary lies in columns `< c` is, modulo
columns `< c`, the boundary of a chain in column `c`. Then the complex is exact
(`exact_of_columns`): a cycle is killed column by column, from the top.
-/

open Finsupp CDCompact.Smith

namespace CDCompact.OS5

variable {S : ℕ → Type} (d : ∀ n, (S (n + 1) →₀ ℤ) →ₗ[ℤ] (S n →₀ ℤ)) (col : ∀ n, S n → ℕ)

/-- Cells in columns `≤ c`, `= c`, `< c`. -/
def colLE (c : ℕ) (n : ℕ) : Set (S n) := {s | col n s ≤ c}
def colEQ (c : ℕ) (n : ℕ) : Set (S n) := {s | col n s = c}
def colLT (c : ℕ) (n : ℕ) : Set (S n) := {s | col n s < c}

variable {d col}

lemma d_mem_colLE
    (hd : ∀ n (s : S (n + 1)), d n (single s 1) ∈ supported ℤ ℤ (colLE col (col (n + 1) s) n))
    {n c : ℕ} {z : S (n + 1) →₀ ℤ} (hz : z ∈ supported ℤ ℤ (colLE col c (n + 1))) :
    d n z ∈ supported ℤ ℤ (colLE col c n) := by
  refine map_mem_of_supported (X := colLE col c (n + 1)) _ _ (fun s hs => ?_) _ hz
  exact supported_mono (fun t (ht : t ∈ colLE col (col (n + 1) s) n) =>
    (show col n t ≤ c from (show col n t ≤ col (n + 1) s from ht).trans hs)) (hd n s)

/-- **The staircase lemma.** -/
theorem exact_of_columns (dd : ∀ n x, d n (d (n + 1) x) = 0)
    (hd : ∀ n (s : S (n + 1)), d n (single s 1) ∈ supported ℤ ℤ (colLE col (col (n + 1) s) n))
    (hdiag : ∀ n c (z : S (n + 1) →₀ ℤ), z ∈ supported ℤ ℤ (colEQ col c (n + 1)) →
      d n z ∈ supported ℤ ℤ (colLT col c n) →
      ∃ w ∈ supported ℤ ℤ (colEQ col c (n + 2)), d (n + 1) w - z ∈ supported ℤ ℤ (colLT col c (n + 1)))
    (m : ℕ) : ExactAt (C := fun n => S n →₀ ℤ) d (fun _ => ⊤) m := by
  classical
  have key : ∀ c (z : S (m + 1) →₀ ℤ), z ∈ supported ℤ ℤ (colLE col c (m + 1)) → d m z = 0 →
      ∃ w, d (m + 1) w = z := by
    intro c
    induction c using Nat.strong_induction_on with
    | _ c ih =>
    intro z hz hdz
    have hsplit : z.filter (fun s => col (m + 1) s = c) + z.filter (fun s => ¬ col (m + 1) s = c)
        = z := filter_add_filter_not _ _
    set zc := z.filter (fun s => col (m + 1) s = c)
    set zl := z.filter (fun s => ¬ col (m + 1) s = c)
    have hzc_mem : zc ∈ supported ℤ ℤ (colEQ col c (m + 1)) := filter_mem_supported_setOf _ z
    have hzl_mem : zl ∈ supported ℤ ℤ (colLT col c (m + 1)) := by
      rw [mem_supported]; intro s hs
      obtain ⟨h1, h2⟩ := Finset.mem_filter.mp hs
      exact lt_of_le_of_ne ((mem_supported _ _).mp hz h1) h2
    have hdzl : d m zl ∈ supported ℤ ℤ (colLT col c m) := by
      rcases c with _ | c'
      · have : zl = 0 := by
          have he : colLT col 0 (m + 1) = ∅ := Set.eq_empty_of_forall_notMem fun s hs =>
            Nat.not_lt_zero _ hs
          rw [he, supported_empty] at hzl_mem
          exact (Submodule.mem_bot ℤ).mp hzl_mem
        rw [this, map_zero]; exact zero_mem _
      · have := d_mem_colLE hd (c := c') (supported_mono (fun s hs =>
          (Nat.lt_succ_iff.mp hs : col (m + 1) s ≤ c')) hzl_mem)
        exact supported_mono (fun s hs =>
          (Nat.lt_succ_of_le hs : col m s < c' + 1)) this
    have hdzc : d m zc ∈ supported ℤ ℤ (colLT col c m) := by
      have : d m zc = -d m zl := by
        rw [eq_neg_iff_add_eq_zero, ← map_add, hsplit, hdz]
      rw [this]
      exact neg_mem hdzl
    obtain ⟨w, -, hdw⟩ := hdiag m c zc hzc_mem hdzc
    have hz' : z - d (m + 1) w ∈ supported ℤ ℤ (colLT col c (m + 1)) := by
      have : z - d (m + 1) w = zl - (d (m + 1) w - zc) := by rw [← hsplit]; abel
      rw [this]; exact sub_mem hzl_mem hdw
    have hdz' : d m (z - d (m + 1) w) = 0 := by rw [map_sub, hdz, dd, sub_zero]
    rcases c with _ | c'
    · have : z - d (m + 1) w = 0 := by
        have he : colLT col 0 (m + 1) = ∅ := Set.eq_empty_of_forall_notMem fun s hs =>
          Nat.not_lt_zero _ hs
        rw [he, supported_empty] at hz'
        exact (Submodule.mem_bot ℤ).mp hz'
      exact ⟨w, (sub_eq_zero.mp this).symm⟩
    · obtain ⟨w', hw'⟩ := ih c' (Nat.lt_succ_self c') _ (supported_mono
        (fun s hs => (Nat.lt_succ_iff.mp hs : col (m + 1) s ≤ c')) hz')
        hdz'
      exact ⟨w + w', by rw [map_add, hw']; abel⟩
  intro z _ hz
  obtain ⟨w, hw⟩ := key (z.support.sup (col (m + 1))) z (by
    rw [mem_supported]; intro s hs
    exact Finset.le_sup (f := col (m + 1)) hs) hz
  exact ⟨w, Submodule.mem_top, hw⟩

end CDCompact.OS5
